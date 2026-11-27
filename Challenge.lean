/-
The definitions follow the 2025 Formal Conjectures Authors' #308 statement,
licensed under Apache-2.0, with renamed namespace and revised documentation.
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Rat.Defs
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Order.Interval.Set.Defs

/-!
# Erdős Problem #308 at every height

Fix a positive integer `N`. Take the positive integers obtained by summing
distinct unit fractions whose denominators lie in `{1, …, N}`. This set
is an initial segment of the positive integers.

This is the all-height variant in Formal Conjectures. See Erdős and Graham,
*Old and New Problems and Results in Combinatorial Number Theory* (1980), p. 39.
-/

@[expose] public section

namespace Erdos308Palomar

/-- Whether distinct unit fractions with denominators at most `N` sum to `k`. -/
def IsRepresentable (N k : ℕ) : Prop :=
  ∃ A ⊆ Finset.Icc 1 N, ∑ n ∈ A, (1 : ℚ) / n = k

/-- The positive integers representable at height `N`. -/
def representable (N : ℕ) : Set ℕ := {k | 0 < k ∧ IsRepresentable N k}

/-- At every positive height, the positive representable integers form an initial segment. -/
theorem all_N : ∀ N ≥ 1, ∃ m, representable N = Set.Icc 1 m := by
  sorry

end Erdos308Palomar
