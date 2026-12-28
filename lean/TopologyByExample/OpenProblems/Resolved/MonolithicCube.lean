/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Resolved.MonolithicCaliber
import TopologyByExample.OpenProblems.Resolved.MonolithicRows
import Mathlib.Tactic.Choose

/-!
# A monotonically monolithic space of caliber ℵ₁ without a countable network

TBE-OP-2736, Problem 14 of V. V. Tkachuk, *Sixteen years of Cp-theory*,
Questions and Answers in General Topology 35 (2017).

The rows of `MonolithicRows` form a nonseparable cube subspace in
which every bounded set of rows is closed and discrete. For bounded
sets the singletons therefore give the required external network.

For unbounded sets we use the block colouring in Deklan Webster's
solution of TBE-OP-0838, applied to singleton blocks. Given a target
row x, take a row y above x from the unbounded set. A pair in that
same set can be chosen with the colour coding x below y. Thus one
can assign finitely many singletons to each finite set of rows, so
that the finite subsets of any unbounded set give all singletons.

Caliber follows from separability of the small projections. The
construction makes no assumption on cardinal arithmetic.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology
open TopologyByExample.OpenProblems.Solutions.TbeOp0838
open TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Resolved.MonolithicCube

private theorem colouring :
    ∃ c : Index → Index → Ix M, ∀ S : Set Index, (∀ a, ∃ x ∈ S, a < x) →
      ∀ γ, ∃ y ∈ S, ∃ z ∈ S, c y z = γ := by
  obtain ⟨c, hc⟩ := exists_block_color
  refine ⟨c, fun S hs γ ↦ ?_⟩
  let R (A : Set Index) := ∃ x ∈ S, A = {x}
  have small : ∀ A, R A → A.Countable := by
    rintro _ ⟨x, _, rfl⟩
    exact countable_singleton _
  have high : ∀ a, ∃ A, R A ∧ ∀ x ∈ A, a < x := by
    intro a
    obtain ⟨x, hx, hax⟩ := hs a
    exact ⟨{x}, ⟨x, hx, rfl⟩, by simpa only [forall_mem_singleton] using hax⟩
  obtain ⟨_, _, ⟨y, hy, rfl⟩, ⟨z, hz, rfl⟩, he⟩ := hc R small high γ
  exact ⟨y, hy, z, hz, (he y rfl z rfl).2⟩

private theorem monolithic (t : TopologicalSpace Index)
    (h : ∀ S : Set Index, ∀ x ∈ @closure Index t S, x ∉ S →
      ∀ a, ∃ y ∈ S, a < y) :
    @QagtPartQ2.IsMonotonicallyMonolithic Index t := by
  classical
  obtain ⟨c, hc⟩ := colouring
  let decode (x : Index) (γ : Ix M) := {y | ∃ h : y < x, code x ⟨y, h⟩ = γ}
  let N (F : Finset Index) : Set (Set Index) :=
    range (fun x : F ↦ {x.val}) ∪
    range (fun p : F × F × F ↦ decode p.1.val (c p.2.1.val p.2.2.val))
  refine ⟨N, fun _ ↦ (countable_range _).union (countable_range _),
    fun S x hx U _ hU ↦ ⟨{x}, ?_, rfl, singleton_subset_iff.mpr hU⟩⟩
  by_cases hm : x ∈ S
  · let F : Finset Index := {x}
    have hf : (F : Set Index) ⊆ S := by
      simpa only [F, Finset.coe_singleton, singleton_subset_iff] using hm
    exact mem_iUnion.mpr ⟨⟨F, hf⟩, .inl ⟨⟨x, Finset.mem_singleton_self x⟩, rfl⟩⟩
  have hu := h S x hx hm
  obtain ⟨y, hy, hxy⟩ := hu x
  obtain ⟨a, ha, b, hb, he⟩ := hc S hu (code y ⟨x, hxy⟩)
  let F : Finset Index := {y, a, b}
  have hf : (F : Set Index) ⊆ S := by
    simp only [F, Finset.coe_insert, Finset.coe_singleton, insert_subset_iff, singleton_subset_iff]
    exact ⟨hy, ha, hb⟩
  let p : F × F × F := (⟨y, by simp [F]⟩, ⟨a, by simp [F]⟩, ⟨b, by simp [F]⟩)
  refine mem_iUnion.mpr ⟨⟨F, hf⟩, .inr ⟨p, ?_⟩⟩
  change decode y (c a b) = {x}
  rw [he]
  ext t
  constructor
  · rintro ⟨ht, ht'⟩
    exact congrArg Subtype.val ((code y).injective ht')
  · rintro rfl
    exact ⟨hxy, rfl⟩

private theorem no_network (t : TopologicalSpace Index)
    (h : ∀ b : Index, ∃ U : Set Index, @IsOpen Index t U ∧ U.Nonempty ∧
      ∀ x ∈ U, b ≤ x) :
    ¬ @HasCountableNetwork Index t := by
  rintro ⟨N, hn, hit⟩
  let A := {V ∈ N | V.Nonempty}
  have : Countable A := (hn.mono (sep_subset _ _)).to_subtype
  choose x hx using fun V : A ↦ V.property.2
  obtain ⟨b, hb⟩ := gt_countable (countable_range x)
  obtain ⟨U, ho, ⟨y, hy⟩, hu⟩ := h b
  obtain ⟨V, hv, hm, hsub⟩ := hit U ho y hy
  let a : A := ⟨V, hv, y, hm⟩
  exact (hb (x a) (mem_range_self a)).not_ge (hu _ (hsub (hx a)))

/-- TBE-OP-2736 fails in ZFC. -/
public theorem disproved : ¬ TkachukMonotonicallyMonolithicCaliberAlephOneCosmic := by
  intro h
  obtain ⟨r, marker, hs⟩ := rows
  let : TopologicalSpace Index := TopologicalSpace.induced r inferInstance
  have hi : IsInducing r := ⟨rfl⟩
  let V (a b : Index) := {x | r x (a, b) = true}
  have ho (a b) : IsOpen (V a b) := (isOpen_discrete ({true} : Set Bool)).preimage
    ((continuous_apply (a, b)).comp hi.continuous)
  have inj : Function.Injective r := by
    intro x y he
    apply (marker (max x y) y x (le_max_left _ _)).mp
    rw [he]
    exact (marker _ y y (le_max_right _ _)).mpr rfl
  have ht : T35Space Index := (show IsEmbedding r from ⟨hi, inj⟩).t35Space
  have hm : QagtPartQ2.IsMonotonicallyMonolithic Index := by
    apply monolithic
    intro S x hx hn a
    have ha := le_max_right a x
    obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp hx _ (ho _ x) ((marker _ _ _ ha).mpr rfl)
    refine ⟨y, hys, lt_of_not_ge fun hya ↦ hn ?_⟩
    exact (marker _ _ _ (hya.trans (le_max_left a x))).mp hy ▸ hys
  refine no_network _ ?_ (h Index ht hm (caliber r hi hs))
  intro b
  refine ⟨V b b, ho b b, ⟨b, (marker _ _ _ le_rfl).mpr rfl⟩, fun x hx ↦ ?_⟩
  exact le_of_not_gt fun hlt ↦ hlt.ne ((marker _ _ _ hlt.le).mp hx)

end TopologyByExample.OpenProblems.Resolved.MonolithicCube
