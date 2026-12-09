/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.RetractCut
public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.ObstructionRays

/-!
# Ray spaces are retracts of their free Boolean groups

Let `S` be a nonempty subset of a densely ordered, second countable linearly ordered space `α`
without endpoints, such that the complement of `S` is dense, and let `T` be any set. The ray space
`RaySpace S T` (the subspace `S` with the left rays `{y ∈ S | y ≤ t}`, `t ∈ T`, made open) is a
retract of its free Boolean topological group (`FreeBoolean.RaySpace.exists_retraction`): a
countable dense subset of the complement of `S` provides a cut system
(`FreeBoolean.RaySpace.isCutSystem`), to which `RetractCut.lean` applies. This covers
Reznichenko's spaces `X(A]` (`FreeBoolean.exists_retraction_leftRays`) and `X[A)`
(`FreeBoolean.exists_retraction_rightRays`, over the order dual of `ℝ`) whenever `X` has dense
complement in `ℝ`.

Combined with Reznichenko's obstruction (`ObstructionRays.lean`), this gives non-`ℝ`-factorizable
products `B(LeftRays S₁ T₁) × B(RightRays S₂ T₂)`
(`FreeBoolean.not_isRFactorizableGroup_freeBoolean_rays`).

## References

* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129, Theorem 7 (version 2).
* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369
  (Theorem 1, Statement 2, proof of Theorem 5).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.FreeBoolean

universe u

variable {α : Type u} [LinearOrder α] [TopologicalSpace α] [OrderTopology α] [DenselyOrdered α]
  [NoMinOrder α] [NoMaxOrder α]

namespace RaySpace

/-- A dense sequence of points outside `S` gives a cut system on `RaySpace S T`, the left rays
being made open at the points of `T`. -/
theorem isCutSystem {S T : Set α} {d : ℕ → α} (hd : ∀ i, d i ∉ S) (hdense : Dense (range d)) :
    IsCutSystem (RaySpace.val : RaySpace S T → α) d {x | x.val ∈ T} where
  injective := val_injective
  ne i y h := hd i (h ▸ y.val_mem)
  isOpen_lt _ := isOpen_lt continuous_val continuous_const
  isOpen_gt _ := isOpen_lt continuous_const continuous_val
  sep y z h := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hdense.exists_between h
    exact ⟨i, hi.1, hi.2⟩
  isOpen_le _ hx := isOpen_setOf_val_le hx
  nhds x U hU := by
    obtain ⟨V, hV, hVU⟩ := exists_mem_nhds_subset hU
    obtain ⟨a, b, ⟨hax, hxb⟩, hab⟩ := mem_nhds_iff_exists_Ioo_subset.1 hV
    obtain ⟨_, ⟨i, rfl⟩, hai, hix⟩ := hdense.exists_between hax
    obtain ⟨_, ⟨j, rfl⟩, hxj, hjb⟩ := hdense.exists_between hxb
    refine ⟨max i j + 1, fun y hy hT => hVU y (hab ⟨?_, ?_⟩) hT⟩
    · have h := hy i (by omega)
      refine hai.trans (lt_of_le_of_ne (not_lt.1 fun h' => ?_) fun h' => hd i (h' ▸ y.val_mem))
      exact lt_asymm hix (h.1 h')
    · exact ((hy j (by omega)).2 hxj).trans hjb

omit [LinearOrder α] [OrderTopology α] [DenselyOrdered α] [NoMinOrder α] [NoMaxOrder α] in
/-- The complement of `S`, if dense, contains a dense sequence. -/
theorem exists_dense_seq_compl [SecondCountableTopology α] [Nonempty α] {S : Set α}
    (hS : Dense Sᶜ) : ∃ d : ℕ → α, (∀ i, d i ∉ S) ∧ Dense (range d) := by
  obtain ⟨t, htS, htc, htd⟩ := hS.exists_countable_dense_subset
  obtain ⟨d, rfl⟩ := htc.exists_eq_range htd.nonempty
  exact ⟨d, fun i => htS ⟨i, rfl⟩, htd⟩

variable [SecondCountableTopology α]

/-- **A ray space over a set with dense complement is a retract of its free Boolean topological
group.** -/
theorem exists_retraction {S T : Set α} (hne : S.Nonempty) (hS : Dense Sᶜ) :
    ∃ r : FreeBoolean (RaySpace S T) → RaySpace S T, Continuous r ∧ LeftInverse r ι := by
  have : Nonempty α := ⟨hne.some⟩
  have : Nonempty (RaySpace S T) := ⟨mk _ hne.some_mem⟩
  obtain ⟨d, hd, hdense⟩ := exists_dense_seq_compl hS
  exact exists_retraction_of_isCutSystem (isCutSystem (T := T) hd hdense)

/-- A ray space over a set with dense complement is a retract of its free Boolean group with the
linear topology. -/
theorem exists_retraction_linTopology {S T : Set α} (hne : S.Nonempty) (hS : Dense Sᶜ) :
    ∃ r : FreeBoolean (RaySpace S T) → RaySpace S T,
      Continuous[linTopology (RaySpace S T), _] r ∧ LeftInverse r ι := by
  have : Nonempty α := ⟨hne.some⟩
  have : Nonempty (RaySpace S T) := ⟨mk _ hne.some_mem⟩
  obtain ⟨d, hd, hdense⟩ := exists_dense_seq_compl hS
  exact exists_retraction_linTopology_of_isCutSystem (isCutSystem (T := T) hd hdense)

end RaySpace

/-! ### Left and right rays over the reals -/

section Reals

variable {S T S₁ T₁ S₂ T₂ : Set ℝ}

/-- **Reznichenko's `X(A]` is a retract of its free Boolean topological group** when `X` has
dense complement. -/
theorem exists_retraction_leftRays (hne : S.Nonempty) (hS : Dense Sᶜ) :
    ∃ r : FreeBoolean (LeftRays S T) → LeftRays S T, Continuous r ∧ LeftInverse r ι :=
  RaySpace.exists_retraction hne hS

/-- **Reznichenko's `X[A)` is a retract of its free Boolean topological group** when `X` has
dense complement. -/
theorem exists_retraction_rightRays (hne : S.Nonempty) (hS : Dense Sᶜ) :
    ∃ r : FreeBoolean (RightRays S T) → RightRays S T, Continuous r ∧ LeftInverse r ι :=
  RaySpace.exists_retraction (α := ℝᵒᵈ) hne hS

/-- `X(A]` is a continuous image of its free Boolean topological group. -/
theorem exists_continuous_surjective_leftRays (hne : S.Nonempty) (hS : Dense Sᶜ) :
    ∃ r : FreeBoolean (LeftRays S T) → LeftRays S T, Continuous r ∧ Surjective r :=
  let ⟨r, hr, hl⟩ := exists_retraction_leftRays (T := T) hne hS
  ⟨r, hr, hl.surjective⟩

/-- `X[A)` is a continuous image of its free Boolean topological group. -/
theorem exists_continuous_surjective_rightRays (hne : S.Nonempty) (hS : Dense Sᶜ) :
    ∃ r : FreeBoolean (RightRays S T) → RightRays S T, Continuous r ∧ Surjective r :=
  let ⟨r, hr, hl⟩ := exists_retraction_rightRays (T := T) hne hS
  ⟨r, hr, hl.surjective⟩

/-- **Reznichenko's non-`ℝ`-factorizable product of free Boolean groups.** If `S₁` and `S₂` have
dense complements, their intersection is uncountable, and each of its points lies in `T₁` and in
`T₂`, then `B(LeftRays S₁ T₁) × B(RightRays S₂ T₂)` is not `ℝ`-factorizable. -/
theorem not_isRFactorizableGroup_freeBoolean_rays (hS₁ : Dense S₁ᶜ) (hS₂ : Dense S₂ᶜ)
    (hS : ¬ (S₁ ∩ S₂).Countable) (hT : ∀ c ∈ S₁ ∩ S₂, c ∈ T₁ ∧ c ∈ T₂) :
    ¬ IsRFactorizableGroup (FreeBoolean (LeftRays S₁ T₁) × FreeBoolean (RightRays S₂ T₂)) := by
  have hne : (S₁ ∩ S₂).Nonempty := ne_empty_iff_nonempty.1 fun h => hS (h ▸ countable_empty)
  obtain ⟨r₁, hr₁, hs₁⟩ :=
    exists_continuous_surjective_leftRays (T := T₁) (hne.mono inter_subset_left) hS₁
  obtain ⟨r₂, hr₂, hs₂⟩ :=
    exists_continuous_surjective_rightRays (T := T₂) (hne.mono inter_subset_right) hS₂
  exact not_isRFactorizableGroup_prod_of_rays hr₁ hr₂ hs₁ hs₂ hS hT

/-- The paratopological version: under the same hypotheses,
`B(LeftRays S₁ T₁) × B(RightRays S₂ T₂)` is not `ℝ₃`-factorizable as a paratopological group. -/
theorem not_isRThreeFactorizableParatop_freeBoolean_rays (hS₁ : Dense S₁ᶜ) (hS₂ : Dense S₂ᶜ)
    (hS : ¬ (S₁ ∩ S₂).Countable) (hT : ∀ c ∈ S₁ ∩ S₂, c ∈ T₁ ∧ c ∈ T₂) :
    ¬ IsRThreeFactorizableParatop
      (FreeBoolean (LeftRays S₁ T₁) × FreeBoolean (RightRays S₂ T₂)) := by
  have hne : (S₁ ∩ S₂).Nonempty := ne_empty_iff_nonempty.1 fun h => hS (h ▸ countable_empty)
  obtain ⟨r₁, hr₁, hs₁⟩ :=
    exists_continuous_surjective_leftRays (T := T₁) (hne.mono inter_subset_left) hS₁
  obtain ⟨r₂, hr₂, hs₂⟩ :=
    exists_continuous_surjective_rightRays (T := T₂) (hne.mono inter_subset_right) hS₂
  exact not_isRThreeFactorizableParatop_prod_of_rays hr₁ hr₂ hs₁ hs₂ hS hT

end Reals

end TopologyByExample.FreeBoolean
