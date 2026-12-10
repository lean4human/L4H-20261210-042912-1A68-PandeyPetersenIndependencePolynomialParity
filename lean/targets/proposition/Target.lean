import Mathlib

open scoped BigOperators

/-- The two vertex layers of GP(n,k), with cyclic indices. -/
def PandeyParity.gp (n k : ℕ) : SimpleGraph (Bool × Fin n) :=
  SimpleGraph.fromRel fun a b =>
    (a.1 = false ∧ b.1 = false ∧ b.2.val = (a.2.val + 1) % n) ∨
    (a.1 = true ∧ b.1 = true ∧ b.2.val = (a.2.val + k) % n) ∨
    (a.1 = false ∧ b.1 = true ∧ a.2 = b.2)

instance PandeyParity.gpDecidableAdj (n k : ℕ) :
    DecidableRel (PandeyParity.gp n k).Adj := by
  unfold PandeyParity.gp
  infer_instance

/-- All independent subsets of the given finite vertex domain. -/
def PandeyParity.configurations {α : Type*} [DecidableEq α]
    (G : SimpleGraph α) [DecidableRel G.Adj] (V : Finset α) :
    Finset (Finset α) :=
  V.powerset.filter fun S => G.IsIndepSet (S : Set α)

/-- The weighted sum over independent subsets. -/
def PandeyParity.partition {α R : Type*} [DecidableEq α]
    (G : SimpleGraph α) [DecidableRel G.Adj] [CommSemiring R]
    (V : Finset α) (w : α → R) : R :=
  ∑ S ∈ PandeyParity.configurations G V, ∏ v ∈ S, w v

/-- The integer independence polynomial, weighting each selected vertex by X. -/
noncomputable def PandeyParity.independencePolynomial {α : Type*} [DecidableEq α]
    (G : SimpleGraph α) [DecidableRel G.Adj] (V : Finset α) : Polynomial ℤ :=
  PandeyParity.partition G V (fun _ => Polynomial.X)

/-- Pandey's Conjecture 4.1 over the domain of Definition 2.1. -/
def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, 3 ≤ n → 1 ≤ k → 2 * k < n →
    ((∀ z : ℂ, Polynomial.eval₂ (Int.castRingHom ℂ) z
        (PandeyParity.independencePolynomial (PandeyParity.gp n k) Finset.univ) = 0 →
          z.im = 0) ↔ Even k)
