/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.TaggedRowsGeneric

/-!
# Representatives for countable assignments in the generic extension

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open _root_.TopologyByExample.Forcing.ThinBranch

variable {M : CTM.{0}} {p : ForcingPoset M.carrier} {G : Set ZFSet.{0}}
  {I D C U K B W : ZFSet.{0}}

theorem compatible_generic (hG : IsGeneric p G) {q r} (hq : q ∈ G) (hr : r ∈ G) :
    Compatible p.P p.le q r := by
  obtain ⟨s, hs, hsq, hsr⟩ := hG.directed hq hr
  exact ⟨s, hG.subset hs, hsq, hsr⟩

theorem above (hG : IsGeneric p G) (hm : Increasing I D p.P p.le B)
    (hw : Selected G (ZFSet.prod D I) B W)
    {q d i} (hq : q ∈ G) (h : ZFSet.pair d i ∈ W) :
    ∃ r ∈ G, ZFSet.pair r q ∈ p.le ∧ Assign B r d i := by
  obtain ⟨hh, s, hs, ha⟩ := (hw _).mp h
  obtain ⟨hd, hi⟩ := ZFSet.pair_mem_prod.mp hh
  obtain ⟨r, hr, hrq, hrs⟩ := hG.directed hq hs
  exact ⟨r, hr, hrq, hm _ (hG.subset hr) _ (hG.subset hs) hrs _ hd _ hi ha⟩

theorem same (hG : IsGeneric p G) (hm : Increasing I D p.P p.le B)
    (hw : Selected G (ZFSet.prod D I) B W)
    {q R S} (hq : q ∈ G) (hr : R ⊆ D) (hs : S ⊆ I)
    (h : Copies M.carrier I D p.P p.le B q R S) : Same I D W R S := by
  intro d hd
  obtain ⟨Q, hQ, hdense, ht⟩ := h _ hd
  obtain ⟨t, htg, htQ⟩ := hG.meets_dense Q hQ hdense
  obtain ⟨e, he, a, ha, hk⟩ := ht t htQ (compatible_generic hG hq htg)
  refine ⟨e, he, a, ha, fun i hi ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · obtain ⟨r, hrg, hrt, h⟩ := above hG hm hw htg h
    obtain ⟨h, hl⟩ := (hk r (hG.subset hrg) hrt i hi).mp h
    exact ⟨(hw _).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr he, hs hi⟩, r, hrg, h⟩, hl⟩
  obtain ⟨r, hrg, hrt, h'⟩ := above hG hm hw htg h.1
  exact (hw _).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hs hi⟩, r, hrg,
    (hk r (hG.subset hrg) hrt i hi).mpr ⟨h', h.2⟩⟩

theorem capture (hG : IsGeneric p G) (hi : I ∈ M.carrier) (hd : D ∈ M.carrier)
    (hcl : Closed p.P p.le M.carrier ZFSet.omega)
    (hm : Increasing I D p.P p.le B) (hw : Selected G (ZFSet.prod D I) B W)
    (h : Capturing M.carrier ZFSet.omega I D p.P p.le B) :
    Capture (M.extend p hG).carrier ZFSet.omega I D W := by
  rintro _ ⟨τ, ht, hn, rfl⟩ hf
  obtain ⟨Z, hz, hz'⟩ := assignment_relation p hd hi ht
  obtain ⟨Q, hq, hdense, hdich⟩ := h Z hz
  obtain ⟨q, hqg, hqQ⟩ := hG.meets_dense Q hq hdense
  have truth := fun d (h : d ∈ D) i (h' : i ∈ I) ↦ pair_truth p hG ht hn
    (TransitiveModel.trans hd h) (TransitiveModel.trans hi h')
  rcases hdich q hqQ with ⟨d, hdd, hbad⟩ | ⟨R, hr, hr', hcr, S, hs, hs', hcs, hc, ht⟩
  · obtain ⟨S, hs, hs', hcs, hkeep⟩ := hf _ hdd
    obtain ⟨hs, hcs⟩ := old (sigma_closed hcl) hG hi hs hs' hcs
    obtain ⟨A, ha, hd', hh⟩ := hbad S hs hs' hcs
    obtain ⟨r, hrg, hra⟩ := hG.meets_dense A ha hd'
    obtain ⟨i, hi', hn, h'⟩ := hh r hra (compatible_generic hG hqg hrg)
    exact (hn (hkeep i hi' ((truth d hdd i hi').mpr ⟨r, hrg,
      (hz' _ (hG.subset hrg) _ hdd _ hi').mp h'⟩))).elim
  have sub := subset_genericExtension p hG.one_mem
  refine ⟨R, sub hr, hr', lift_inj hG hcr, S, sub hs, hs', lift_inj hG hcs,
    ?_, same hG hm hw hqg hr' hs' ht⟩
  intro d hrd i hi' h
  obtain ⟨r, hrg, h'⟩ := (truth d (hr' hrd) i hi').mp h
  obtain ⟨s, hsg, hsq, hsr⟩ := hG.directed hqg hrg
  exact hc s (hG.subset hsg) hsq _ hrd _ hi'
    ((hz' _ (hG.subset hsg) _ (hr' hrd) _ hi').mpr (h'.mono hsr))

end TopologyByExample.Forcing.TaggedRows
