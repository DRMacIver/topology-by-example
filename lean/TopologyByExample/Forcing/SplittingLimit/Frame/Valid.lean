/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Frame.Trace

/-!
# Rows which represent points

A finite inconsistency is already visible in the submodel. A projected row belongs
to the level at the height exactly when the trace contains a condition keeping it valid.
For a row pinned by such a condition we can read the entire branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Frame

open TransitiveModel PPointLimit PartitionTight FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {H J R θ K g p r s i j k t x U : ZFSet.{u}} (h : Frame H J P R θ K)

include h in
theorem trace_valid (hg : Trace P K g) (hi : i ∈ Model.height V K) :
    readRow (Model.height V K) g R i ∈ apply H (Model.height V K) ↔
      ∃ p ∈ g, Valid P H J R p i := by
  let a := Model.height V K
  have ha : a ∈ aleph1In V := h.model.height_mem
  have hav := trans aleph1In_mem ha
  have hiK := (ZFSet.mem_inter.mp hi).1
  have hne := h.nonempty
  constructor
  · intro hx
    let Bad p U := Fixes P R p i U ∧ ¬ ∃ j ∈ J, ZFSet.pair j U ∈ contacts V H J
    let D := ZFSet.sep (fun p ↦ Valid P H J R p i ∨
      ∃ U ∈ basic V (aleph1In V), Bad p U) P.P
    have hd : D ∈ K := sep_mem_model h.model h.conditions
      ((h.valid (.var hne 0) (.const hiK)).or (.bex (.const h.opens)
        (.and (h.fixes (.var hne 1) (.const hiK) (.var hne 0))
          (.not (.bex (.const h.plates) (.pairMem (.var hne 0) (.var hne 1) (.const h.contact)))))))
    have hde : P.IsDense D := by
      intro p hp
      by_cases hv : Valid P H J R p i
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, Or.inl hv⟩, .refl hp⟩
      unfold Valid at hv
      push Not at hv
      obtain ⟨r, hr, hl, U, hu, hf, hn⟩ := hv
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, Or.inr ⟨U, hu, hf, fun ⟨j, hj, he⟩ ↦ hn j hj he⟩⟩, hl⟩
    obtain ⟨p, hpd, hp⟩ := hg.meets D hd ZFSet.sep_subset hde
    rcases (ZFSet.mem_sep.mp hpd).2 with hv | hb
    · exact ⟨p, hp, hv⟩
    obtain ⟨U, huK, hu, hf, hn⟩ := bounded_pick h.model h.opens (A := Bad p)
      (.and (h.fixes (.const (hg.sub _ hp).1) (.const hiK) (.var hne 0))
        (.not (.bex (.const h.plates) (.pairMem (.var hne 0) (.var hne 1) (.const h.contact))))) hb
    have hu' := basic_at_height h.model hu huK
    have hh := (h.trace_hits hg hi hu').mpr ⟨p, hp, hf⟩
    obtain ⟨y, hy⟩ := h.system.branch ha hx
    obtain ⟨hy, he⟩ := mem_fibre.mp hy
    have hh' := (inter_hits (basic_support hav hu')).mp (he.symm ▸ hh)
    exact (hn ((h.system.possible_iff hu).mpr ⟨_, hy, hh'⟩)).elim
  rintro ⟨p, hp, hv⟩
  refine (h.system.closed _ ha).2 _ ((mem_powersetIn hav).mpr
    ⟨readRow_mem hav hg.mem (h.model.trans h.matrix) (h.model.trans hiK), ZFSet.sep_subset⟩) ?_
  intro U hu hh
  obtain ⟨q, hq, hf⟩ := (h.trace_hits hg hi hu).mp hh
  obtain ⟨r, hr, hrp, hrq⟩ := hg.dir _ hp _ hq
  obtain ⟨y, hy, hh⟩ := (hv.mono hrp).possible (hg.sub _ hr).2 h.system
    (basic_of_level ha hu) (hf.mono hrq)
  exact ⟨_, branch_at hy ha, (inter_hits (basic_support hav hu)).mpr hh⟩

/-- The given point satisfies every decision about this row. -/
@[expose] def Matches (P : ForcingPoset V) (R p i x : ZFSet.{u}) : Prop :=
  ∀ k ∈ aleph1In V, (On P R p i k → k ∈ x) ∧ (Off P R p i k → k ∉ x)

theorem Matches.hits (hm : Matches P R p i x) (hu : U ∈ basic V (aleph1In V))
    (hf : Fixes P R p i U) : Hits x U := by
  refine (hits_iff_bit hu).mpr fun k hk ↦ ?_
  obtain ⟨h₁, h₂⟩ := (fixes_iff hu).mp hf _ hk
  obtain ⟨h₃, h₄⟩ := hm _ (basic_support aleph1In_mem hu hk)
  exact ⟨fun hx ↦ Classical.byContradiction fun hn ↦ h₄ (h₂ hn) hx, fun h ↦ h₃ (h₁ h)⟩

theorem Matches.ne {y} (hm : Matches P R p i x) (hn : Matches P R p j y)
    (ha : Apart P R p i j) : x ≠ y := by
  rintro rfl
  obtain ⟨k, hk, ⟨hy, hy'⟩ | ⟨hy, hy'⟩⟩ := ha
  · exact (hn _ hk).2 hy' ((hm _ hk).1 hy)
  exact (hm _ hk).2 hy ((hn _ hk).1 hy')

theorem Pinned.fixes (hp : Pinned P R p i) (hm : Matches P R p i x)
    (hu : U ∈ basic V (aleph1In V)) (hh : Hits x U) : Fixes P R p i U := by
  refine (fixes_iff hu).mpr fun k hk ↦ ?_
  have hk' := basic_support aleph1In_mem hu hk
  have he := (hits_iff_bit hu).mp hh k hk
  exact ⟨fun ht ↦ (hp k hk').resolve_right fun hn ↦ (hm k hk').2 hn (he.mpr ht),
    fun ht ↦ (hp k hk').resolve_left fun hy ↦ ht (he.mp ((hm k hk').1 hy))⟩

include h in
/-- Read a pinned row directly in the model. -/
theorem pinned_point (hp : p ∈ P.P) (hi : i ∈ aleph1In V)
    (hv : Valid P H J R p i) (hf : Pinned P R p i) :
    ∃ x ∈ branches V H, Matches P R p i x := by
  let x := ZFSet.sep (On P R p i) (aleph1In V)
  have hpV := trans P.P_mem hp
  have hiV := trans aleph1In_mem hi
  have hx : x ∈ V := sep_mem_of_definable (by zfdef [h.definable_on]) aleph1In_mem
  have hm : Matches P R p i x := fun _ hk ↦
    ⟨fun hy ↦ ZFSet.mem_sep.mpr ⟨hk, hy⟩, fun hn hx ↦ (ZFSet.mem_sep.mp hx).2.not_off hp hn⟩
  refine ⟨x, h.system.closed_branches.2 _ ((mem_powersetIn aleph1In_mem).mpr
    ⟨hx, ZFSet.sep_subset⟩) ?_, hm⟩
  exact fun _ hu hh ↦ hv.possible hp h.system hu (hf.fixes hm hu hh)

end TopologyByExample.Forcing.SplittingLimit.Frame
