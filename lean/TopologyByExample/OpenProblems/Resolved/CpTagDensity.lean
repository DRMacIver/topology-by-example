/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpTagBase
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp3216

/-!
# Bidiscrete systems in a region of large density

At each stage, the preceding test pairs miss the closure of some
nonempty open patch. The preceding functions cannot separate points
of this compact closure. Otherwise the patch would inherit a small
π-base from a cube. A separating function for an indistinguishable
pair can therefore be made constant on every preceding pair.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ
open TopologyByExample.OpenProblems.Solutions.TbeOp3216

namespace TopologyByExample.OpenProblems.Resolved.CpTag

variable {X I : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

omit [T2Space X] in
private theorem small_base {V : Set X} (hv : IsOpen V)
    {J : Type} (g : X → J → unitInterval) (hg : Continuous g)
    (hi : Set.InjOn g (closure V)) :
    ∃ P, Base V P ∧ #P ≤ max ℵ₀ #J := by
  let F : closure V → J → unitInterval := fun x ↦ g x.val
  have : CompactSpace (closure V) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have he := (hg.comp (continuous_subtypeVal (p := fun x ↦ x ∈ closure V))).isClosedEmbedding
    (show Function.Injective F from fun a b h ↦ Subtype.ext (hi a.property b.property h))
  obtain ⟨B, hb, hc⟩ := exists_isTopologicalBasis_mk_eq_topWeight (J → unitInterval)
  let A (b : Set (J → unitInterval)) := V ∩ g ⁻¹' b
  let P := {s : Set X | s.Nonempty} ∩ (A '' B)
  refine ⟨P, ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨hne, b, h, rfl⟩
    exact ⟨hv.inter ((hb.isOpen h).preimage hg), hne, inter_subset_left⟩
  · rintro W hw ⟨x, hx⟩ hsub
    let z : closure V := ⟨x, subset_closure (hsub hx)⟩
    obtain ⟨_, ⟨b, h, rfl⟩, hz, hh⟩ :=
      (he.isEmbedding.isInducing.isTopologicalBasis hb).exists_subset_of_mem_open
        (show z ∈ Subtype.val ⁻¹' W from hx) (hw.preimage continuous_subtypeVal)
    refine ⟨A b, ⟨⟨x, hsub hx, hz⟩, b, h, rfl⟩, ?_⟩
    exact fun y hy ↦ hh (a := ⟨y, subset_closure hy.1⟩) hy.2
  · exact (mk_le_mk_of_subset inter_subset_right).trans
      (mk_image_le.trans (hc.trans_le (topWeight_pi_unitInterval_le
        (le_max_left _ _) (le_max_right _ _))))

private abbrev Entry (X : Type) [TopologicalSpace X] := C(X, unitInterval) × X × X

private def Good (U : Set X) {J : Type} (a : J → Entry X) (z : Entry X) : Prop :=
  (∀ x ∉ U, z.1 x = 1) ∧ z.2.1 ∈ U ∧ z.2.2 ∈ U ∧ z.1 z.2.1 ≠ z.1 z.2.2 ∧
    ∀ j, (a j).1 z.2.1 = (a j).1 z.2.2 ∧ z.1 (a j).2.1 = z.1 (a j).2.2

private theorem step (U : Set X) (ho : IsOpen U)
    (hd : ∀ D : Set X, D ⊆ U → U ⊆ closure D → #I ≤ #D)
    (hp : ∀ V : Set X, IsOpen V → V.Nonempty → V ⊆ U → ∀ P, Base V P → #I ≤ #P)
    (hI : ℵ₀ < #I) {J : Type} (hj : #J < #I) (a : J → Entry X) :
    ∃ z, Good U a z := by
  let D := (range fun j ↦ (a j).2.1) ∪ (range fun j ↦ (a j).2.2)
  have hD : #D < #I := (mk_union_le _ _).trans_lt
    (add_lt_of_lt hI.le (mk_range_le.trans_lt hj) (mk_range_le.trans_lt hj))
  have hne : ¬ U ⊆ closure (D ∩ U) :=
    fun h ↦ hD.not_ge ((hd _ inter_subset_right h).trans (mk_le_mk_of_subset inter_subset_left))
  obtain ⟨p, hpu, hpd⟩ := not_subset.mp hne
  have hopen := ho.inter (isClosed_closure (s := D ∩ U)).isOpen_compl
  obtain ⟨V, hv, hin, hout⟩ := normal_exists_closure_subset isClosed_singleton hopen
    (singleton_subset_iff.mpr (show p ∈ _ from ⟨hpu, hpd⟩))
  let g (x : X) (j : J) := (a j).1 x
  have hg : Continuous g := continuous_pi fun j ↦ (a j).1.continuous
  have hn : ¬ Set.InjOn g (closure V) := by
    intro hi
    obtain ⟨P, hb, hP⟩ := small_base hv g hg hi
    exact (max_lt hI hj).not_ge ((hp V hv ⟨p, hin (mem_singleton p)⟩
      (fun _ h ↦ (hout (subset_closure h)).1) P hb).trans hP)
  unfold Set.InjOn at hn
  push Not at hn
  obtain ⟨x, hx, y, hy, hxy, hne⟩ := hn
  obtain ⟨f, hf, hfx, hf1⟩ := CompletelyRegularSpace.completely_regular_isOpen x _
    (hopen.inter (isClosed_singleton (X := X) (x := y)).isOpen_compl)
    ⟨hout hx, hne⟩
  have hfy : f y = 1 := hf1 fun h ↦ h.2 rfl
  have he (w : X) (hw : w ∈ D) : f w = 1 :=
    hf1 fun h ↦ h.1.2 (subset_closure ⟨hw, h.1.1⟩)
  refine ⟨(⟨f, hf⟩, x, y), fun w hw ↦ hf1 fun h ↦ hw h.1.1, (hout hx).1, (hout hy).1,
    ?_, fun j ↦ ⟨congrFun hxy j, (he _ (.inl ⟨j, rfl⟩)).trans (he _ (.inr ⟨j, rfl⟩)).symm⟩⟩
  exact fun h ↦ zero_ne_one (hfx.symm.trans (h.trans hfy))

/-- Large density and large π-weight in each open subregion yield a bidiscrete system. -/
public theorem by_density (U : Set X) (ho : IsOpen U)
    (hd : ∀ D : Set X, D ⊆ U → U ⊆ closure D → #I ≤ #D)
    (hp : ∀ V : Set X, IsOpen V → V.Nonempty → V ⊆ U → ∀ P, Base V P → #I ≤ #P)
    (hI : ℵ₀ < #I) : Tags U I := by
  classical
  let K := (#I).ord.ToType
  have eq : #K = #I := by simp [K]
  let e : I ≃ K := Classical.choice (Cardinal.eq.mp eq.symm)
  have small (i : K) : #(Iio i) < #I := by simpa [K] using mk_Iio_lt i (by simp [K])
  let build (i : K) (a : ∀ j : K, j < i → Entry X) :=
    (step U ho hd hp hI (small i) (fun j ↦ a j.val j.property)).choose
  let b : K → Entry X := wellFounded_lt.fix build
  have good (i : K) : Good U (fun j : Iio i ↦ b j.val) (b i) := by
    have heq : b i = build i (fun j _ ↦ b j) := WellFounded.fix_eq _ _ _
    rw [heq]
    exact (step U ho hd hp hI (small i) (fun j ↦ b j.val)).choose_spec
  let t (i : I) : C(X, ℝ) :=
    ⟨fun x ↦ 1 - ((b (e i)).1 x : ℝ),
      continuous_const.sub (continuous_subtypeVal.comp (b (e i)).1.continuous)⟩
  refine ⟨t, ?_, fun i ↦ ?_⟩
  · intro i x hx
    simp only [t, ContinuousMap.coe_mk, (good (e i)).1 x hx, Set.Icc.coe_one, sub_self]
  · obtain ⟨-, hx, hy, hn, h⟩ := good (e i)
    refine ⟨_, hx, _, hy, ?_, fun j hj ↦ ?_⟩
    · exact fun he ↦ hn (Subtype.ext (sub_right_injective he))
    · have he : (b (e j)).1 (b (e i)).2.1 = (b (e j)).1 (b (e i)).2.2 := by
        rcases lt_or_gt_of_ne (e.injective.ne hj) with hj' | hj'
        · exact (h ⟨e j, hj'⟩).1
        · exact ((good (e j)).2.2.2.2 ⟨e i, hj'⟩).2
      exact congrArg (fun z : unitInterval ↦ (1 : ℝ) - (z : ℝ)) he

end TopologyByExample.OpenProblems.Resolved.CpTag
