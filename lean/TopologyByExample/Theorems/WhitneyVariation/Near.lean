/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WhitneyVariation.Nested
public import TopologyByExample.Theorems.WhitneyVariation.Value

/-!
# Upper semicontinuity at a hereditarily indecomposable fibre

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Topology TopologicalSpace Filter
open OpenProblems.Solutions.TbeOp0932

variable {X : Type*} [MetricSpace X] [CompactSpace X]
  {F K : NonemptyCompacts X} {w : NonemptyCompacts X → ℝ}

/-- A level through a marked point of `F` is unique already when nesting holds
inside `F`. Hence all solutions of the level condition for nearby pairs lie in
a prescribed neighbourhood of this level. -/
theorem near_level (hn : HasNestedSubcontinua (F : Set X)) (hw : Continuous w) (hm : StrictMono w)
    (hk : IsConnected (K : Set X)) (hsub : K ≤ F) {a : X} (ha : a ∈ K)
    {U : Set (NonemptyCompacts X)} (ho : IsOpen U) (hu : K ∈ U) :
    ∀ᶠ p : NonemptyCompacts X × X in 𝓝 (F, a),
      ∀ L : NonemptyCompacts X, L ≤ p.1 → p.2 ∈ L →
        IsConnected (L : Set X) → w L = w K → L ∈ U := by
  let D : Set ((NonemptyCompacts X × X) × NonemptyCompacts X) :=
    {p | p.2 ≤ p.1.1} ∩ {p | p.1.2 ∈ p.2} ∩
      {p | IsConnected (p.2 : Set X)} ∩ {p | w p.2 = w K} ∩ Prod.snd ⁻¹' Uᶜ
  have hd : IsClosed D :=
    ((((isClosed_le continuous_snd continuous_fst.fst).inter
      (NonemptyCompacts.isClosed_setOfPred_mem.preimage
        (continuous_fst.snd.prodMk continuous_snd))).inter
      (isClosed_connected_compacts.preimage continuous_snd)).inter
      (isClosed_eq (hw.comp continuous_snd) continuous_const)).inter
    (ho.isClosed_compl.preimage continuous_snd)
  have h : (F, a) ∉ Prod.fst '' D := by
    rintro ⟨⟨⟨G, x⟩, L⟩, ⟨⟨⟨⟨hs, hx⟩, hc⟩, he⟩, hL⟩, e⟩
    change (G, x) = (F, a) at e
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
    let _ := isCompact_iff_compactSpace.mp G.isCompact
    have hle : L ≤ K ∨ K ≤ L :=
      hn.in_range continuous_subtypeVal Subtype.val_injective
        (by rw [Subtype.range_val]; exact hs) (by rw [Subtype.range_val]; exact hsub)
        L.isCompact hc.2 K.isCompact hk.2 ⟨x, hx, ha⟩
    change w L = w K at he
    have e' : L = K := by
      rcases hle with hle | hle
      · exact hle.eq_of_not_lt fun h ↦ (hm h).ne he
      · exact (hle.eq_of_not_lt fun h ↦ (hm h).ne he.symm).symm
    exact hL (show L ∈ U by rwa [e'])
  filter_upwards [(isClosedMap_fst_of_compactSpace D hd).isOpen_compl.mem_nhds h]
    with p hp L hs hx hc he
  exact Classical.byContradiction fun hL ↦ hp ⟨(p, L), ⟨⟨⟨⟨hs, hx⟩, hc⟩, he⟩, hL⟩, rfl⟩

end TopologyByExample.FibreInterpolation
