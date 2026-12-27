/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.TaggedRowsFrame
public import TopologyByExample.Forcing.Examples.ThinBranchExtension
public import TopologyByExample.Forcing.Cardinals.Injection

/-!
# The collapse map and the generic rows

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open _root_.TopologyByExample.Forcing.ThinBranch

variable {M : CTM.{0}} {p : ForcingPoset M.carrier} {G : Set ZFSet.{0}}
  {I D C U K B W : ZFSet.{0}}

theorem large (hG : IsGeneric p G) (hi : I ∈ M.carrier) (hd : D ∈ M.carrier)
    (h : Blocks M.carrier I D p.P p.le) :
    ¬ HasInjectionIn (M.extend p hG).carrier D I := by
  obtain ⟨H, -, hh, ho⟩ := h
  refine selected_large hG hi hd ho fun d ↦ ⟨fun h ↦ ?_, fun h ↦ h.1⟩
  exact ⟨h, _, hG.one_mem, hh _ p.one_mem_P _ h⟩

theorem together (hG : IsGeneric p G) (hm : Increasing I D p.P p.le B)
    (hw : Selected G (ZFSet.prod D I) B W)
    {x y i j : ZFSet.{0}} (hx : ZFSet.pair x i ∈ W) (hy : ZFSet.pair y j ∈ W) :
    ∃ r ∈ p.P, Assign B r x i ∧ Assign B r y j := by
  obtain ⟨ha, s, hs, hb⟩ := (hw _).mp hx
  obtain ⟨hc, t, ht, hd⟩ := (hw _).mp hy
  obtain ⟨r, hr, hrs, hrt⟩ := hG.directed hs ht
  obtain ⟨hx, hi⟩ := ZFSet.pair_mem_prod.mp ha
  obtain ⟨hy, hj⟩ := ZFSet.pair_mem_prod.mp hc
  exact ⟨_, hG.subset hr, hm _ (hG.subset hr) _ (hG.subset hs) hrs _ hx _ hi hb,
    hm _ (hG.subset hr) _ (hG.subset ht) hrt _ hy _ hj hd⟩

theorem onto (hG : IsGeneric p G) (hc : C ∈ M.carrier) (hu : U ∈ M.carrier)
    (hk : K ∈ M.carrier) (h : Collapse M.carrier C U p.P p.le K) :
    HasInjectionIn (M.extend p hG).carrier U C := by
  have sub : M.carrier ⊆ (M.extend p hG).carrier := subset_genericExtension p hG.one_mem
  obtain ⟨A, ha, hs⟩ := selected_in hG (prod_mem hc hu) hk
  obtain ⟨hm, hf, ht, hh⟩ := h
  apply hasInjectionIn_of_hasSurjectionIn (sub hu) (sub hc)
  refine ⟨A, ha, ⟨fun z hz ↦ ((hs z).mp hz).1, ?_⟩, ?_⟩
  · intro j hj
    obtain ⟨Q, hq, hd, hg⟩ := ht _ hj
    obtain ⟨r, hr, hr'⟩ := hG.meets_dense Q hq hd
    obtain ⟨x, hx, h⟩ := hg r hr'
    have hb := (hs _).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hx⟩, r, hr, h⟩
    refine ⟨x, hb, fun y hy ↦ ?_⟩
    obtain ⟨s, hs', hy', hx'⟩ := together hG hm hs hy hb
    exact hf s hs' j hj y (ZFSet.pair_mem_prod.mp ((hs _).mp hy).1).2 x hx hy' hx'
  intro x hx
  obtain ⟨Q, hq, hd, hg⟩ := hh _ hx
  obtain ⟨r, hr, hr'⟩ := hG.meets_dense Q hq hd
  obtain ⟨j, hj, h⟩ := hg r hr'
  exact ⟨j, hj, (hs _).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hx⟩, r, hr, h⟩⟩

theorem rows (hG : IsGeneric p G) (h : Unbounded M.carrier I D p.P p.le B)
    (hw : Selected G (ZFSet.prod D I) B W) : High I D W ∧ Apart I D W := by
  obtain ⟨hm, hh, ha⟩ := h
  constructor
  · intro x hx i hi
    obtain ⟨Q, hq, hd, hg⟩ := hh _ hx _ hi
    obtain ⟨r, hr, hr'⟩ := hG.meets_dense Q hq hd
    obtain ⟨j, hj, h, h'⟩ := hg r hr'
    exact ⟨j, hj, h, (hw _).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hj⟩, r, hr, h'⟩⟩
  intro x hx y hy hne
  obtain ⟨a, h, h'⟩ := ha _ hx _ hy hne
  refine ⟨a, h, fun i hi hh hk ↦ ?_⟩
  obtain ⟨r, hr, hx', hy'⟩ := together hG hm hw hh hk
  exact h' r hr i hi hx' hy'

end TopologyByExample.Forcing.TaggedRows
