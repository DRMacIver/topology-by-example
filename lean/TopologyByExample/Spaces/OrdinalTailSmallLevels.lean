/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailSlim
public import TopologyByExample.Spaces.OrdinalTailLimit
public import TopologyByExample.Spaces.OrdinalTailDegree

/-!
# Bounded witnesses to closure

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open Cardinals

variable {I : Type} [LinearOrder I]

theorem Slim.le (h : Slim I) (b : I) : #(Iic b) ≤ ℵ₁ := by
  rw [← Iio_union_right]
  exact (mk_union_le _ _).trans ((add_le_add (h b)
    ((countable_singleton _).le_aleph0.trans aleph0_lt_aleph_one.le)).trans_eq
      (add_eq_self aleph0_lt_aleph_one.le))

theorem Slim.level_card (h : Slim I) (b : I) : #(level b) ≤ ℵ₁ := by
  have h1 : #(level b) ≤ #(Row (span (starts b))) :=
    mk_le_of_injective (f := fun x ↦ (⟨x.val.val, x.property⟩ : Row (span (starts b))))
      (fun _ _ he ↦ Subtype.ext (Row.ext
        (congrArg (fun y : Row (span (starts b)) ↦ y.val) he)))
  have h2 : #(Row (starts b)) ≤ #(starts b) :=
    mk_le_of_injective (f := fun x ↦ (⟨x.val, x.mem⟩ : starts b))
      (fun _ _ he ↦ Row.ext (congrArg Subtype.val he))
  exact h1.trans (span_card.trans (max_le aleph0_lt_aleph_one.le
    (h2.trans (mk_image_le.trans (h.le b)))))

theorem Slim.small_order (h : Slim I) (hl : ¬Long I) : #I ≤ ℵ₁ := by
  obtain ⟨S, hs, hc⟩ := not_long hl
  have he : Set.univ ⊆ ⋃ b : S, Iic b.val := by
    intro i _
    obtain ⟨a, ha, he⟩ := hc i
    exact mem_iUnion.mpr ⟨⟨a, ha⟩, he⟩
  rw [← mk_univ (α := I)]
  exact (mk_le_mk_of_subset he).trans ((mk_iUnion_le _).trans
    (mul_le_of_le aleph0_lt_aleph_one.le hs (ciSup_le' fun b ↦ h.le b.val)))

variable [WellFoundedLT I] [Nonempty I]

theorem Slim.bounded_closure (h : Slim I) (hl : Long I) {D : Set (Space I)}
    {x : Space I} (hx : x ∈ closure D) : ∃ c : I, x ∈ closure (D ∩ level c) := by
  have app (S : Set I) (hs : S.Countable) :
      ∃ b : I, Settled x.val b ∧ ∃ y ∈ D, Agree y.val x.val (marked S) ∧ Settled y.val b := by
    obtain ⟨y, hy, hd⟩ := mem_closure_iff.mp hx _
      (box_clopen x ((hs.image (fun i ↦ (i : WithTop I))).insert ⊤)).isOpen mem_box
    obtain ⟨a, ha⟩ := settled x
    obtain ⟨b, hb⟩ := settled y
    exact ⟨max a b, ha.mono (le_max_left _ _), y, hd, hy, hb.mono (le_max_right _ _)⟩
  choose! f hf using app
  obtain ⟨c, hc⟩ := h.synchronise hl f
  refine ⟨c, mem_closure_iff.mpr fun U hu hv ↦ ?_⟩
  obtain ⟨K, hk, he⟩ := basic (hu.mem_nhds hv)
  obtain ⟨S, hs, ht, hu⟩ := hc _ (hk.preimage WithTop.coe_injective)
  obtain ⟨ha, y, hy, hb, hd⟩ := hf S hs
  have hm : Agree y.val (clip c x).val K := cut_agree (z := incl I x) hb (hd.mono hu) ht
  rw [clip_eq (ha.mono hu)] at hm
  exact ⟨y, he hm, hy, (hd.mono hu).bounded⟩

end TopologyByExample.OrdinalTail
