/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsDisjoint
public import TopologyByExample.Spaces.TaggedRowsConstant

/-!
# A countable exception set for clipping

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Data

variable {I D : Type} [LinearOrder I] (A : Data I D)


theorem avoids {P : A.Space → Prop} (h : ∀ H : Set D, H.Countable →
    ∃ x, Disjoint (A.tags x) H ∧ ¬ P x) :
    ∃ x : OmegaOne → A.Space, (∀ i, ¬ P (x i)) ∧
      Pairwise (fun i j ↦ Disjoint (A.tags (x i)) (A.tags (x j))) := by
  have small (i : OmegaOne) (t : Iio i → A.Space) :
      (⋃ j, A.tags (t j)).Countable := by
    have := (OmegaOne.countable_Iio i).to_subtype
    exact countable_iUnion fun _ ↦ (A.tags_finite _).countable
  choose f hf hp using fun i t ↦ h _ (small i t)
  let x : OmegaOne → A.Space := WellFoundedLT.fix
    fun i t ↦ f i (fun j ↦ t j.val j.property)
  have he (i : OmegaOne) : x i = f i (fun j ↦ x j.val) := by
    unfold x
    rw [WellFoundedLT.fix_eq]
  have hd (i j : OmegaOne) (hij : i < j) : Disjoint (A.tags (x j)) (A.tags (x i)) := by
    rw [he j]
    exact (hf j (fun t ↦ x t.val)).mono_right
      (subset_iUnion (fun t : Iio j ↦ A.tags (x t.val)) ⟨i, hij⟩)
  refine ⟨x, fun i ↦ ?_, fun i j hij ↦ ?_⟩
  · rw [he]
    exact hp _ _
  exact hij.lt_or_gt.elim (fun h ↦ (hd i j h).symm) (hd j i)

variable [Nonempty I] [WellFoundedLT I] {Y : Type} [TopologicalSpace Y]
  [FirstCountableTopology Y] [T1Space Y]

theorem exceptions (hl : OrdinalTail.Long I) {f : A.Space → Y} (hf : Continuous f) :
    ∃ b, ∃ H : Set D, H.Countable ∧ ∀ x, Disjoint (A.tags x) H → f x = f (A.clip b x) := by
  obtain ⟨b, hb⟩ := A.constant hl hf
  refine ⟨b, ?_⟩
  by_contra! hn
  obtain ⟨x, hx, ht⟩ := A.avoids (P := fun x ↦ f x = f (A.clip b x)) hn
  obtain ⟨c, hbc, hdis⟩ := A.simultaneous hl x ht b
  obtain ⟨K, hk, h⟩ := OrdinalTail.controls_on hf (A.lindelof_level c)
  have each (i : OmegaOne) : ∃ t ∈ K, t ∈ (x i).val \ mask D c := by
    by_contra! hno
    apply hx i
    rw [hb c hbc]
    refine h _ (A.clip_mem c _) _ fun t ht ↦ ?_
    exact ⟨fun hm ↦ ⟨hm, by_contra fun h' ↦ hno t ht ⟨hm, h'⟩⟩, And.left⟩
  choose t ht' hm using each
  let z (i : OmegaOne) : K := ⟨t i, ht' i⟩
  have hz : Function.Injective z := by
    intro i j he
    have eq : t i = t j := congrArg Subtype.val he
    exact by_contra fun h' ↦ Set.disjoint_left.mp (hdis h') (hm i) (eq.symm ▸ hm j)
  exact aleph0_lt_aleph_one.not_ge
    (omega_card.symm.trans_le ((mk_le_of_injective hz).trans hk.le_aleph0))

end Data

end TopologyByExample.TaggedRows
