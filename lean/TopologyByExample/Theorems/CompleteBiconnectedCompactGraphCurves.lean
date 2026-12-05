/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCompactGraphDense
public import TopologyByExample.Theorems.MillerStageCurves

/-!
# Miller local curves with finite intersections with compact obstacles

Two fused graphs in disjoint height bands extend across the complementary
intervals of a Cantor window. Their caps miss the bucket handle, so the
resulting local curve meets each prescribed closed thin obstacle only in
finitely many interpolation points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.MillerGraphs

/-- Two separated global graphs retain finite intersections with obstacles on a Cantor window. -/
theorem exists_two_compact_graphs {C : Set ℝ} (hC : IsClosed C) (hCne : C.Nonempty)
    [CompactSpace C] [ZeroDimensionalSpace C]
    (T : Set (C × ℝ)) (hTc : T.Countable) (H : Set (ℝ × ℝ)) (hH : H.Countable)
    (hdis : ∀ p ∈ T, ((p.1 : ℝ), p.2) ∉ H)
    (E : ℕ → Set (C × ℝ)) (hE : ∀ j, IsClosed (E j))
    (hthin : ∀ j (x : C), IsNowhereDense {y : ℝ | (x, y) ∈ E j})
    {c d : ℝ} (hcd : c < d)
    (hT : {p : C × ℝ | p.2 ∈ Ioo c d} ⊆ closure T) :
    ∃ F G : C(ℝ, ℝ), (∀ x, c < F x ∧ F x < G x ∧ G x < d) ∧
      (∀ p ∈ H, F p.1 ≠ p.2 ∧ G p.1 ≠ p.2) ∧
      Dense {x : C | (x, F x) ∈ T} ∧ Dense {x : C | (x, G x) ∈ T} ∧
      (∀ j, (E j ∩ range (fun x : C ↦ (x, F x))).Finite ∧
        E j ∩ range (fun x : C ↦ (x, F x)) ⊆ T) ∧
      (∀ j, (E j ∩ range (fun x : C ↦ (x, G x))).Finite ∧
        E j ∩ range (fun x : C ↦ (x, G x)) ⊆ T) := by
  let : Nonempty C := hCne.to_subtype
  let K : Set (C × ℝ) := (fun p : C × ℝ ↦ ((p.1 : ℝ), p.2)) ⁻¹' H
  have hK : K.Countable := hH.preimage (injective_stripInclusion C)
  have hKT : Disjoint K T := disjoint_left.mpr fun p hpK hpT ↦ hdis p hpT hpK
  let e : ℝ := (d - c) / 10
  have he : 0 < e := by dsimp [e]; linarith
  have hed : d = c + 10 * e := by dsimp [e]; ring
  have hlow : {p : C × ℝ | p.2 ∈ Ioo (c + 2 * e) (c + 3 * e)} ⊆ closure T := by
    intro p hp
    apply hT
    change c < p.2 ∧ p.2 < d
    constructor <;> linarith [hp.1, hp.2]
  have hhigh : {p : C × ℝ | p.2 ∈ Ioo (c + 7 * e) (c + 8 * e)} ⊆ closure T := by
    intro p hp
    apply hT
    change c < p.2 ∧ p.2 < d
    constructor <;> linarith [hp.1, hp.2]
  obtain ⟨f, hf, hfa, hfE, hfT⟩ := exists_compact_graph_in_strip T K hTc hK hKT E hE hthin
    (show c + 2 * e < c + 3 * e by linarith) hlow
  obtain ⟨g, hg, hga, hgE, hgT⟩ := exists_compact_graph_in_strip T K hTc hK hKT E hE hthin
    (show c + 7 * e < c + 8 * e by linarith) hhigh
  obtain ⟨F, hFf, hF, hFa⟩ := exists_avoiding_extension hC hCne f
    (show c + 2 * e < c + 3 * e by linarith) hf H hH
    (fun p hp hpx ↦ hfa (⟨p.1, hpx⟩, p.2) hp) he
  obtain ⟨G, hGg, hG, hGa⟩ := exists_avoiding_extension hC hCne g
    (show c + 7 * e < c + 8 * e by linarith) hg H hH
    (fun p hp hpx ↦ hga (⟨p.1, hpx⟩, p.2) hp) he
  refine ⟨F, G, ?_, (fun p hp ↦ ⟨hFa p hp, hGa p hp⟩), ?_, ?_, ?_, ?_⟩
  · intro x
    have hFx := hF x
    have hGx := hG x
    exact ⟨by linarith [hFx.1], by linarith [hFx.2, hGx.1], by linarith [hGx.2]⟩
  · simpa only [hFf] using hfT
  · simpa only [hGg] using hgT
  · simpa only [hFf] using hfE
  · simpa only [hGg] using hgE

end TopologyByExample.MillerGraphs

namespace TopologyByExample.MillerPlane

open MillerGraphs

/-- An actual local Miller curve avoids countably many points and meets every thin closed
carrier obstacle in finitely many prescribed points. -/
theorem exists_localCurve_compact {δ : Set carrier} (hδc : δ.Countable)
    {H : Set (ℝ × ℝ)} (hH : H.Countable)
    (hδH : Disjoint ((Subtype.val : carrier → ℝ × ℝ) '' δ) H)
    (K : ℕ → Set (ℝ × ℝ)) (hKc : ∀ j, IsClosed (K j))
    (hKK : ∀ j, K j ⊆ carrier)
    (hthin : ∀ j (x : cantorSet), IsNowhereDense {y : ℝ | ((x : ℝ), y) ∈ K j})
    (x : cantorSet) {l r c d : ℝ} (hl : l < (x : ℝ)) (hr : (x : ℝ) < r)
    (hc : -1 ≤ c) (hcd : c < d) (hd : d ≤ 1)
    (hδ : ∀ p : carrier, p.val ∈ Ioo l r ×ˢ Ioo c d → p ∈ closure δ) :
    ∃ J : LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' δ),
      Disjoint J.curve H ∧ J.curve ⊆ Ioo l r ×ˢ Ioo c d ∧
      ∀ j, (J.curve ∩ K j).Finite ∧
        J.curve ∩ K j ⊆ (Subtype.val : carrier → ℝ × ℝ) '' δ := by
  obtain ⟨a, b, hla, hax, hxb, hbr, ha, hb, haH, hbH, hxC⟩ :=
    exists_cantorWindow x.property hl hr (hH.image Prod.fst)
  let C := cantorWindow a b
  let Δ := (Subtype.val : carrier → ℝ × ℝ) '' δ
  let incl : C × ℝ → ℝ × ℝ := fun p ↦ ((p.1 : ℝ), p.2)
  let T := incl ⁻¹' Δ
  let E (j : ℕ) := incl ⁻¹' K j
  let : CompactSpace C := isCompact_iff_compactSpace.mp (isCompact_cantorWindow a b)
  let : ZeroDimensionalSpace C := zeroDimensionalSpace_cantorWindow a b
  have hT : {p : C × ℝ | p.2 ∈ Ioo c d} ⊆ closure T := by
    intro p hp
    exact local_trace_in_window ha hb (fun z hz ↦
      ⟨hla.trans_le hz.2.1, hz.2.2.trans_lt hbr⟩) hc hd hδ hp
  have hE (j : ℕ) : IsClosed (E j) :=
    (hKc j).preimage ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)
  have hEt (j : ℕ) (z : C) : IsNowhereDense {y : ℝ | (z, y) ∈ E j} :=
    hthin j ⟨z, z.property.1⟩
  obtain ⟨F, G, hFG, havoid, hFT, hGT, hFE, hGE⟩ :=
    exists_two_compact_graphs (isCompact_cantorWindow a b).isClosed ⟨x, hxC⟩
      T ((hδc.image Subtype.val).preimage (injective_stripInclusion C)) H hH
      (fun p hp ↦ hδH.notMem_of_mem_left hp) E hE hEt hcd hT
  let hfg : ∀ z, F z < G z := fun z ↦ (hFG z).2.1
  have hJsub : graphCurve F G hfg a b ⊆ Icc a b ×ˢ Ioo c d := by
    intro p hp
    obtain ⟨hx, hy⟩ := graphCurve_bounds F G hfg hp
    exact ⟨hx, lt_of_lt_of_le (hFG p.1).1 hy.1, lt_of_le_of_lt hy.2 (hFG p.1).2.2⟩
  let J : LocalCurve Δ := ⟨a, b, F, G, hfg, ha, hb, ⟨x, hxC⟩,
    fun p hp ↦ ⟨lt_of_le_of_lt hc (hJsub hp).2.1,
      lt_of_lt_of_le (hJsub hp).2.2 hd⟩, hFT, hGT⟩
  refine ⟨J, ?_, ?_, ?_⟩
  · apply disjoint_left.mpr
    intro p hpJ hpH
    have hpa : p.1 ≠ a := fun he ↦ haH ⟨p, hpH, he⟩
    have hpb : p.1 ≠ b := fun he ↦ hbH ⟨p, hpH, he⟩
    rcases ((mem_graphCurve_iff_of_ne_caps F G hfg hpa hpb).mp hpJ).2 with h | h
    · exact (havoid p hpH).1 h.symm
    · exact (havoid p hpH).2 h.symm
  · intro p hp
    have h := hJsub hp
    exact ⟨⟨hla.trans_le h.1.1, h.1.2.trans_lt hbr⟩, h.2⟩
  · intro j
    let S := (E j ∩ range (fun z : C ↦ (z, F z))) ∪
      (E j ∩ range (fun z : C ↦ (z, G z)))
    have hSf : S.Finite := (hFE j).1.union (hGE j).1
    have hST : S ⊆ T := union_subset (hFE j).2 (hGE j).2
    have hsub : J.curve ∩ K j ⊆ incl '' S := by
      intro p hp
      have hbound := hJsub hp.1
      have hpc : p.1 ∈ cantorSet := fst_mem_cantorSet (hKK j hp.2)
        ⟨hc.trans hbound.2.1.le, hbound.2.2.le.trans hd⟩
      have hpC : p.1 ∈ C := ⟨hpc, hbound.1⟩
      have hpi := cantorWindow_subset_Ioo ha hb hpC
      rcases ((mem_graphCurve_iff_of_ne_caps F G hfg
        (ne_of_gt hpi.1) (ne_of_lt hpi.2)).mp hp.1).2 with hpF | hpG
      · refine ⟨(⟨p.1, hpC⟩, p.2), Or.inl ⟨hp.2, ?_⟩, rfl⟩
        exact ⟨⟨p.1, hpC⟩, Prod.ext rfl hpF.symm⟩
      · refine ⟨(⟨p.1, hpC⟩, p.2), Or.inr ⟨hp.2, ?_⟩, rfl⟩
        exact ⟨⟨p.1, hpC⟩, Prod.ext rfl hpG.symm⟩
    refine ⟨(hSf.image incl).subset hsub, ?_⟩
    intro p hp
    obtain ⟨q, hq, rfl⟩ := hsub hp
    exact hST hq

end TopologyByExample.MillerPlane
