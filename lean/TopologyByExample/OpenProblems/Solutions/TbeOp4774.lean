/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AlexandroffDimension.AlexPoset

/-!
# TBE-OP-4774: Alexandroff `T₀`-spaces with `dim = m < n = dim_q`

We prove `QagtPartQ3.GeorgiouAlexandroffT0ExactCoveringAndQuasiDim` (Question 6.11 of the
source): for all positive integers `m < n` there is an Alexandroff `T₀`-space with covering
dimension `dim = m` and quasi covering dimension `dim_q = n`.

The space `Lvl3 m n` is the three-level partial order with `m + 1` minimal points `b i`, above
all of them `n + 1` pairwise incomparable points `a j`, and above everything a top `t`, with
the upper-set topology. Every open cover is refined by the upper closures of the `m + 1`
minimal points, all of which contain `t`, so `dim = m`. The open sets `Ici (a j)` form a finite
open family with dense union (every point lies below `t`), and any refinement with the same
union must contain each `Ici (a j)`, so `t` lies in `n + 1` of its members; and the width of
the order is `n + 1`. Hence `dim_q = n`.

The question is Question 6.11 of the survey *Dimension theory and Alexandroff topological spaces* by
D. N. Georgiou, Y. Hattori, A. C. Megaritis and F. Sereti (Questions and Answers in General Topology
42 (2024)), where it is posed for arbitrary Alexandroff `T₀`-spaces, finite ones included; the
statement was compared with that paper. The definition of `dim_q` was also compared with the
authors' earlier paper on the quasi covering dimension of finite spaces (Hacettepe Journal of
Mathematics and Statistics).
No published answer was found. The construction is the agents' own; it is not claimed as new (it may
well be known), and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.AlexPoset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4774

/-- The three-level poset: minimal points `b i`, middle points `a j`, a top `t`. -/
inductive Lvl3 (m n : ℕ) : Type
  | b : Fin (m + 1) → Lvl3 m n
  | a : Fin (n + 1) → Lvl3 m n
  | t : Lvl3 m n

namespace Lvl3

variable {m n : ℕ}

/-- The order relation of `Lvl3`. -/
def le : Lvl3 m n → Lvl3 m n → Prop
  | .b i, .b i' => i = i'
  | .b _, .a _ => True
  | .b _, .t => True
  | .a j, .a j' => j = j'
  | .a _, .t => True
  | .t, .t => True
  | _, _ => False

instance : PartialOrder (Lvl3 m n) where
  le := le
  le_refl x := by cases x <;> simp [le]
  le_trans x y z := by
    cases x <;> cases y <;> cases z <;> simp only [le] <;> intro h1 h2 <;>
      (first | trivial | (subst h1; exact h2))
  le_antisymm x y := by
    cases x <;> cases y <;> simp only [le] <;> intro h1 h2 <;>
      (first | trivial | (subst h1; rfl))

instance : TopologicalSpace (Lvl3 m n) := Topology.upperSet _
instance : Topology.IsUpperSet (Lvl3 m n) := ⟨rfl⟩

/-- The embedding of `Lvl3 m n` into `Fin (m + 1) ⊕ Fin (n + 1) ⊕ Unit`. -/
def toSum : Lvl3 m n → Fin (m + 1) ⊕ Fin (n + 1) ⊕ Unit
  | .b i => .inl i
  | .a j => .inr (.inl j)
  | .t => .inr (.inr ())

instance : Finite (Lvl3 m n) :=
  Finite.of_injective toSum fun x y h => by cases x <;> cases y <;> simp_all [toSum]

/-- Every point lies above a minimal point. -/
theorem b_zero_le (x : Lvl3 m n) : ∃ i, b i ≤ x := by
  cases x with
  | b i => exact ⟨i, le_rfl⟩
  | a j => exact ⟨0, trivial⟩
  | t => exact ⟨0, trivial⟩

/-- `t` is the top. -/
theorem le_t (x : Lvl3 m n) : x ≤ t := by
  cases x <;> trivial

end Lvl3

open Lvl3

/-- `dim (Lvl3 m n) = m`. -/
theorem dim_exact (m n : ℕ) : ExactCoveringDim m (Lvl3 m n) := by
  refine ⟨⟨t⟩, coveringDimLe_of_cover m b b_zero_le, ?_⟩
  rcases Nat.eq_zero_or_pos m with hm | hm
  · exact Or.inl hm
  refine Or.inr fun hk => ?_
  have := card_le_of_coveringDimLe hk b (fun j y hy => ?_) (fun i j h => by cases h; rfl)
    b_zero_le t fun j => le_t _
  · omega
  · cases y with
    | b i => exact congrArg b hy
    | a _ => exact hy.elim
    | t => exact hy.elim

/-- `dim_q (Lvl3 m n) = n` when `m ≤ n`. -/
theorem quasi_exact (m n : ℕ) (hmn : m ≤ n) :
    QuasiCoveringDimLe n (Lvl3 m n) ∧ (n = 0 ∨ ¬ QuasiCoveringDimLe (n - 1) (Lvl3 m n)) := by
  refine ⟨quasiCoveringDimLe_of_width n fun s hs => ?_, ?_⟩
  · let φ : Lvl3 m n → Fin (n + 1) := fun
      | .b i => ⟨i, by omega⟩
      | .a j => j
      | .t => 0
    calc s.card ≤ (Finset.univ : Finset (Fin (n + 1))).card := by
          refine Finset.card_le_card_of_injOn φ (fun _ _ => Finset.mem_univ _) ?_
          intro x hx y hy hxy
          by_contra hne
          have hcmp : ¬ (x ≤ y ∨ y ≤ x) := by
            rintro (h | h)
            · exact hs hx hy hne h
            · exact hs hy hx (Ne.symm hne) h
          apply hcmp
          cases x with
          | b i => cases y with
            | b i' =>
              have h' := congrArg Fin.val hxy
              exact absurd (congrArg b (Fin.ext (by simpa [φ] using h'))) hne
            | _ => left; trivial
          | a j => cases y with
            | b _ => right; trivial
            | a j' => exact absurd (congrArg a hxy) hne
            | t => left; trivial
          | t => right; exact le_t _
      _ = n + 1 := by simp
  · rcases Nat.eq_zero_or_pos n with hn | hn
    · exact Or.inl hn
    refine Or.inr fun hk => ?_
    have := card_le_of_quasiCoveringDimLe hk a (fun i j h => h)
      (fun y => ⟨0, t, le_t _, le_t y⟩) t fun j => le_t _
    omega

/-- Every pair `dim = m < n = dim_q` of positive integers is realised by an Alexandroff
`T₀`-space. -/
theorem proved : GeorgiouAlexandroffT0ExactCoveringAndQuasiDim := fun m n _ hmn =>
  ⟨Lvl3 m n, inferInstance, isAlexandroffSpace, inferInstance, dim_exact m n,
    (quasi_exact m n hmn.le).1, (quasi_exact m n hmn.le).2.resolve_left (by omega)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4774
