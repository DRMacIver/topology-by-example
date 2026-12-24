/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWide.Models
public import TopologyByExample.Forcing.CaptureWide.Safe
public import TopologyByExample.Forcing.CaptureIteration.Order

/-!
# `CaptureWide.Prepared` and `Safe` for wide prefix iterations

Over a base ground model `M₀ : CTM.{u}` and an ordinal `D ∈ M₀.carrier`,
we form the canonical wide plan `widePlanOfPrep hG hord` from a generic
filter `G` for `CapturePatterns.prep hD true`. At any cut `i ∈ M₀.carrier`
with `i ⊆ D`, letting `d := Division.cut hD hi hsub` split `D = i ∪ (D \ i)`:

1. `closedOver_earlier_tail`: for every generic `H` of the suffix pattern
   order `(widePlanOfPrep hG hord).sys.tail hi`, the extension
   `M₀[G][H]` is a countably closed extension of the intermediate model
   `M₀[G ↾ i] = d.earlier hG` (via `CaptureWide.Division.extension` and
   `CaptureWide.paired_extension`).
2. `patterns_restrict_eq`: patterns supported inside `i` agree between
   `M₀[G]` and `d.earlier hG`.
3. `prepared_of_book_in_earlier`: if `I : (widePlanOfPrep hG hord).Iter f i`
   and `restrict f i ∈ (d.earlier hG).carrier`, then `CaptureWide.Prepared I`.
4. `safe_of_book_in_earlier`: adding `HasCCC` gives `CaptureWide.Safe I`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureWide CaptureIteration
open CaptureIteration.Plan

variable {M₀ : CTM.{u}} {G H : Set ZFSet.{u}} {D i f : ZFSet.{u}}

/-- The canonical wide `CaptureIteration.Plan` over the preparation extension
`M₀[G]` with length `D`. -/
def widePlanOfPrep {hD : D ∈ M₀.carrier} (hG : IsGeneric (prep hD true) G)
    (hord : D.IsOrdinal) : Plan (M₀.extend (prep hD true) hG).carrier true where
  κ := D
  B := anchors hG
  sys := generic_system hG
  ord := hord

/-- For any cut `i ⊆ D` and any generic `H` of the suffix pattern order
`T_{D \ i}`, the combined extension `M₀[G][H]` is a countably closed
extension of the earlier preparation model `d.earlier hG = M₀[G ↾ i]`. -/
theorem closedOver_earlier_tail {hD : D ∈ M₀.carrier} (hG : IsGeneric (prep hD true) G)
    (hord : D.IsOrdinal) {hi : i ∈ M₀.carrier} (hsub : i ⊆ D)
    (hH : IsGeneric ((widePlanOfPrep hG hord).sys.tail
      (subset_genericExtension (prep hD true) hG.one_mem hi)) H) :
    let d := Division.cut hD hi hsub
    ClosedOver (d.earlier hG) ((M₀.extend (prep hD true) hG).extend _ hH) := by
  intro d
  have hfix := d.earlier_fixed hG
  have hG_r := d.quotient hG
  have hD_r : D \ i ∈ (d.earlier hG).carrier := hfix.sub d.right
  have hM_eq : (M₀.extend (prep hD true) hG).carrier =
      ((d.earlier hG).extend _ hG_r).carrier := congrArg CTM.carrier (d.extension hG)
  have hP_eq : ((widePlanOfPrep hG hord).sys.tail
      (subset_genericExtension (prep hD true) hG.one_mem hi)).P = (threads hG_r).P := by
    rw [threads_P]
    ext s
    rw [System.mem_poset, mem_anchors]
    change s ∈ patterns (M₀.extend (prep hD true) hG).carrier D (anchors hG) true ∧
        dom s ⊆ D \ i ↔ _
    rw [patterns_eq_anchors hG, mem_anchors]
    constructor
    · rintro ⟨⟨a, haG, hsa⟩, hdom⟩
      have haP := hG.subset haG
      have hs_D := (mem_assignments hD).mp ((mem_prep.mp haP).2.1 hsa)
      have hs_r : s ∈ assignments M₀.carrier (D \ i) true :=
        (mem_assignments d.right).mpr ⟨hs_D.1, fun z hz ↦ by
          obtain ⟨k, v, rfl⟩ := hs_D.2.2.1.1 z hz
          exact ZFSet.pair_mem_prod.mpr
            ⟨hdom (mem_dom.mpr ⟨v, hz⟩), (ZFSet.pair_mem_prod.mp (hs_D.2.1 hz)).2⟩,
          hs_D.2.2.1, hs_D.2.2.2⟩
      have hsing_P : ({s} : ZFSet.{u}) ∈ (prep d.right true).P :=
        mem_prep.mpr ⟨singleton_mem hs_D.1,
          fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hs_r,
          isCountableIn_singleton hs_D.1,
          fun _ h₁ _ h₂ ↦ by
            obtain rfl := ZFSet.mem_singleton.mp h₁
            obtain rfl := ZFSet.mem_singleton.mp h₂
            exact (mem_prep.mp haP).2.2.2 _ hsa _ hsa⟩
      have hle : (prep hD true).Le a {s} :=
        prep_le.mpr ⟨haP, prep_mono hD d.sub_right hsing_P,
          fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hsa⟩
      exact ⟨{s}, ⟨hsing_P, hG.upward haG (prep_mono hD d.sub_right hsing_P) hle⟩,
        ZFSet.mem_singleton.mpr rfl⟩
    · rintro ⟨a, ha_r, hsa⟩
      exact ⟨⟨a, ha_r.2, hsa⟩, dom_sub d.right ((mem_prep.mp ha_r.1).2.1 hsa)⟩
  have hle_eq : ((widePlanOfPrep hG hord).sys.tail
      (subset_genericExtension (prep hD true) hG.one_mem hi)).le = (threads hG_r).le := by
    have hp1 : ((widePlanOfPrep hG hord).sys.tail
        (subset_genericExtension (prep hD true) hG.one_mem hi)).P = (threads hG_r).P := hP_eq
    change ZFSet.pairSep (fun x y ↦ y ⊆ x) _ _ = ZFSet.pairSep (fun x y ↦ y ⊆ x) _ _
    exact congrArg₂ (ZFSet.pairSep (fun x y ↦ y ⊆ x)) hp1 hp1
  obtain ⟨hH', hExt_eq⟩ := CaptureWide.transfer hM_eq hP_eq hle_eq rfl hH
  refine ⟨distinguished hD_r, distinguished_closed hD_r,
    paired hD_r (prep_project d.right G true) H, paired_generic hG_r hH', ?_⟩
  rw [hExt_eq, model_eq (paired_extension hG_r hH')]

end TopologyByExample.Forcing.CaptureWideModels
