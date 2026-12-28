/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Data

/-!
# Recovering the neighbourhood conditions at each label

Every basic open meeting a closed row occurs as the permitted
section of a singleton test. The limits selected by the record give
centres simultaneously for all finite supports.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
namespace Catalogue

open BasicSpace SpaceData TreePoset StageChoice

variable {I J g i j x y u z t n β α γ D F H U W A B r s c : ZFSet.{u}}

variable {T : SpaceData V}

/-- Members of the base are sets of points. -/
theorem Entry.subset (e : Entry V g i D F H) (hu : U ∈ D) : U ⊆ aleph1In V :=
  ((mem_powersetIn aleph1In_mem).mp (basic_mem e.base hu)).2

/-- Read the permitted section of a legal test. -/
theorem Data.permitted (h : Data T I g) (e : Entry V g i D F H) (hu : u ∈ T.supports)
    (hi : i ∈ u) (hb : β ∈ aleph1In V) (hz : z ∈ T.scheme.sets)
    (hr : ZFSet.pair u (ZFSet.pair β z) ∈ T.rules) :
    ∃ U ∈ D, (∃ x ∈ U, ZFSet.pair β x ∈ F) ∧ Complement (aleph1In V) i z U :=
  (e.read h.full).mp (((h.tables.2.2.1 _ hu _ hb _ hz).mp hr).2 _ hi)

/-- The singleton test supplied by a prescribed basic set meeting a row. -/
theorem Data.test (h : Data T I g) (hi : i ∈ T.I) (e : Entry V g i D F H)
    (hb : β ∈ aleph1In V) (hu : U ∈ D) (he : ∃ x ∈ U, ZFSet.pair β x ∈ F) :
    ∃ z ∈ T.scheme.sets, ZFSet.pair {i} (ZFSet.pair β z) ∈ T.rules ∧
      Complement (aleph1In V) i z U := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hv := trans sections_mem (basic_mem e.base hu)
  have hi' := singleton_mem (trans T.labels hi)
  have hs : ({i} : ZFSet.{u}) ∈ T.supports :=
    (mem_finSubsetsIn_iff T.labels).mpr ⟨fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hi, by simp⟩
  let z := ZFSet.pairSep (fun _ x ↦ x ∉ U) {i} (aleph1In V)
  have hz : z ∈ V := pairSep_mem (by zfdef) hi' h1
  have hc : Complement (aleph1In V) i z U :=
    fun _ hx ↦ pair_mem_sep.trans ((and_iff_right (ZFSet.mem_singleton.mpr rfl)).trans
      (and_iff_right hx))
  have ht : z ⊆ ZFSet.prod {i} (aleph1In V) := by
    intro t ht
    obtain ⟨j, hj, y, hy, rfl, _⟩ := ZFSet.mem_pairSep.mp ht
    exact ZFSet.pair_mem_prod.mpr ⟨hj, hy⟩
  have hz' : z ∈ T.scheme.sets := by
    refine T.scheme.mem_sets.mpr ⟨hz, fun t ht' ↦ ?_⟩
    obtain ⟨j, hj, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ht ht')
    exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_singleton.mp hj).symm ▸ hi, hy⟩
  refine ⟨z, hz', (h.tables.2.2.1 _ hs _ hb _ hz').mpr ⟨ht, fun j hj ↦ ?_⟩, hc⟩
  obtain rfl := ZFSet.mem_singleton.mp hj
  exact (e.read h.full).mpr ⟨U, hu, he, hc⟩

/-- The limit of the inner sequences is a centre in the sense of the master proof. -/
theorem Data.centre (h : Data T I g) (hi : i ∈ T.I) (e : Entry V g i D F H)
    (hb : β ∈ aleph1In V) : ∃ w ∈ aleph1In V, T.Centre i β w := by
  obtain ⟨w, hw, hwf, hn⟩ := (e.good.at_row hb).2.2
  refine ⟨w, hw, (h.core hi e hb hw).mpr hwf, ?_⟩
  intro v hv hiv z hz hz' hw' u hu hiu
  obtain ⟨U, hU, _, hc⟩ := h.permitted e hv hiv hb hz hz'
  have hwu := not_not.mp (mt (hc _ hw).mpr hw')
  obtain ⟨m, hm, ht⟩ := hn _ hU hwu
  refine ⟨m, hm, fun n hnn hmn r hr hr' x hx hm' ↦ ?_⟩
  obtain ⟨W, _, he, hc'⟩ := ((h.tables.2.2.2 _ hu _ hb _ hnn _ hr).mp hr').2 i hiu
  obtain rfl := (e.term h.full hb hnn).mp he
  exact (hc' x hx).mpr fun hx' ↦ (hc x hx).mp hm'
    (ht _ hnn hmn _ (e.good.open_mem hb hnn) (edge (e.good.at_row hb).1 hnn) hx')

/-- All neighbourhood hypotheses follow from the records. -/
theorem Data.bases (h : Data T I g) : ∀ i ∈ T.I, ∃ D, T.NeighbourhoodBase i D := by
  intro i hi
  obtain ⟨D, F, H, e⟩ := h.full.entry (h.subset hi)
  have hF := e.good.1
  refine ⟨D, trans bases_mem e.base, fun _ hu ↦ e.subset hu, e.good.2.2.1, ?_, ?_, ?_, ?_, ?_,
    ?_, fun _ hb ↦ h.centre hi e hb⟩
  · exact fun _ ha _ hb he _ hx hm ↦ (h.core hi e ha hx).mpr
      (hF.2.1 _ ha _ hb he _ hx ((h.core hi e hb hx).mp hm))
  · exact fun _ hb _ hx hm ↦ hF.2.2.1 _ hb _ hx ((h.core hi e hb hx).mp hm)
  · intro γ hg w hw hn
    obtain ⟨U, hu, hwu, h'⟩ := hF.2.2.2.1 _ hg _ hw (mt (h.core hi e hg hw).mpr hn)
    exact ⟨U, hu, hwu, fun _ hx ↦ mt (h.core hi e hg (e.subset hu hx)).mp (h' _ hx)⟩
  · intro w hw
    obtain ⟨U, hu, hwu, ht⟩ := hF.2.2.2.2 _ hw
    exact ⟨U, hu, hwu, (h.ideal hi e (basic_mem e.base hu)).mpr ht⟩
  · intro u hu hiu α ha z hz hr w hw hn
    obtain ⟨U, hu, _, hc⟩ := h.permitted e hu hiu ha hz hr
    exact ⟨U, hu, not_not.mp (mt (hc _ hw).mpr hn),
      fun _ hx hm ↦ (hc _ (e.subset hu hx)).mp hm hx⟩
  intro β hb x hx he U hu hxU
  obtain ⟨z, hz, hr, hc⟩ := h.test hi e hb hu ⟨x, hxU, (h.core hi e hb hx).mp he⟩
  exact ⟨{i}, (mem_finSubsetsIn_iff T.labels).mpr
    ⟨fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hi, by simp⟩,
    ZFSet.mem_singleton.mpr rfl, z, hz, hr, fun hm ↦ (hc _ hx).mp hm hxU,
    fun _ hy ↦ (hc _ hy).mpr⟩

end Catalogue

end TopologyByExample.Forcing.ENS
