import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.Ring.Idempotent

universe w

/-- An outer inverse that commutes with the input and has nilpotent remainder. -/
def GolovanovProblem101.FD {R : Type w} [Ring R] (x y : R) : Prop :=
  (y * x) * y = y ∧ x * y = y * x ∧ IsNilpotent (x - (x * y) * x)

/-- The finite Drazin inverse of an element with a finite Drazin witness. -/
noncomputable def GolovanovProblem101.drazin {R : Type w} [Ring R]
    (x : R) (h : ∃ y, GolovanovProblem101.FD x y) : R :=
  Classical.choose h

/-- Golovanov, Problem 10.1, with the characterization stated as three tests. -/
def wishpool_target_prop : Prop :=
  ∀ (R : Type w) [Ring R] (a c u v b : R)
      (hab : (a + c) * b = 1) (hba : b * (a + c) = 1)
      (ha : GolovanovProblem101.FD a u) (hc : GolovanovProblem101.FD c v),
    let p := a * u
    let r := c * v
    let z := r - p
    let nₐ := a - p * a
    let nc := c - r * c
    let t := a - a * b * a
    let P := c * b * nₐ * b * c + a * b * nc * b * a
    (∃ ht : ∃ y, GolovanovProblem101.FD t y,
      GolovanovProblem101.drazin t ht =
        GolovanovProblem101.drazin a ⟨u, ha⟩ + GolovanovProblem101.drazin c ⟨v, hc⟩) ↔
      a * b * z = z * b * a ∧ z * b * z = 0 ∧ IsNilpotent P
