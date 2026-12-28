/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnCover.Columns
public import TopologyByExample.Forcing.IndependentSplitting.Ideals
public import TopologyByExample.Forcing.IndependentSplitting.LaverPrikry
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Preserving column covers by avoiding forcing

For every positive subsequence choose the first column on which the subsequence has
a positive set of terms. Locality ensures that the row indexed by this column is a limit
along an ultrafilter disjoint from the ideal. This gives the one-step condition for
the Laver-Prikry preservation theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel IndependentSplitting Hechler Avoid CccPrecaliber

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
  {W B S X F g : ZFSet.{u}}

private theorem ColumnCover.exists_limit (hc : ColumnCover N W) (hW : W ∈ N)
    (hl : LocalColumns (aleph1In N) W) (hF : IsAssignments N (smallIdeal N B S) F)
    (hX : X ∈ N) (hXω : X ⊆ ZFSet.omega) (hXJ : X ∉ smallIdeal N B S)
    (hg : g ∈ N) (hgf : ZFSet.IsFunc X (aleph1In N) g) :
    ∃ δ ∈ aleph1In N, ∀ γ ∈ aleph1In N, ZFSet.pair δ γ ∈ W →
      ∀ Z ∈ smallIdeal N B S, ∃ j ∈ X, j ∉ Z ∧ ZFSet.pair (apply g j) γ ∈ W := by
  have hO := aleph1In_mem (M := N)
  let V := ZFSet.pairSep (fun j γ ↦ ∃ d ∈ aleph1In N, ZFSet.pair j d ∈ g ∧
    ZFSet.pair d γ ∈ W) X (aleph1In N)
  have hV : V ∈ N := pairSep_mem (by tvdef) hX hO
  have hm {j γ : ZFSet.{u}} (hj : j ∈ X) (hγ : γ ∈ aleph1In N) :
      ZFSet.pair j γ ∈ V ↔ ZFSet.pair (apply g j) γ ∈ W :=
    pair_mem_pairSep.trans ⟨fun ⟨_, _, _, _, h, h'⟩ ↦
      apply_eq_of_mem (isFunction_of_isFunc hgf) h ▸ h', fun h ↦ ⟨hj, hγ, _,
        apply_mem_codomain hgf hj, pair_apply_mem (isFunction_of_isFunc hgf)
          ((dom_eq_of_isFunc hgf).symm ▸ hj), h⟩⟩
  obtain ⟨δ, ⟨hδ, hpos⟩, hmin⟩ := ZFSet.mem_wf.has_min
    {δ | δ ∈ aleph1In N ∧ ZFSet.sep (fun j ↦ ZFSet.pair j δ ∈ V) X ∉ smallIdeal N B S}
    (exists_positive_small hX hXω hXJ hV fun D hD hDX hDi ↦
      hc.exists_often hD (fun _ h ↦ hXω (hDX h)) hDi hV fun j hj ↦
        ⟨_, apply_mem_codomain hgf (hDX hj), fun _ hγ ↦ (hm (hDX hj) hγ).mpr⟩)
  have hδN := trans hO hδ
  obtain ⟨𝒰, hu, hneg⟩ := hF.exists_ultrafilter (sep_mem_of_definable (by tvdef) hX) hpos
  refine ⟨δ, hδ, fun γ hγ hp Z hZ ↦ ?_⟩
  obtain ⟨L, hL, hLδ, h⟩ := hl δ hδ γ hγ hp
  have havoid := hL.eventually_all.mpr fun x hx ↦
    hneg (ZFSet.sep (fun j ↦ ZFSet.pair j x ∈ V) X) (by
      by_contra h
      exact hmin x ⟨mem_aleph1_trans (hLδ x hx) hδ, h⟩ (hLδ x hx))
  obtain ⟨j, ⟨hj, hjZ⟩, hjL⟩ := ((hu.and (hneg Z hZ)).and havoid).exists
  obtain ⟨hj, hp⟩ := ZFSet.mem_sep.mp hj
  exact ⟨j, hj, hjZ, h _ (apply_mem_codomain hgf hj) ((hm hj hδ).mp hp) fun x hx h' ↦
    hjL x hx (ZFSet.mem_sep.mpr ⟨hj, (hm hj (mem_aleph1_trans (hLδ x hx) hδ)).mpr h'⟩)⟩

private theorem ColumnCover.keepsStemCover (hc : ColumnCover N W) (hW : W ∈ N)
    (hl : LocalColumns (aleph1In N) W) (hF : IsAssignments N (smallIdeal N B S) F) :
    KeepsStemCover N (fun K T d ↦ MeetsColumn W d K ∨ MeetsColumn W d T)
      (smallIdeal N B S) F := by
  intro Y hY hm K w X hK hw hgood hX hXm f hf hfm hfu
  by_contra hXJ
  have hXω : X ⊆ ZFSet.omega := fun k hk ↦ ((hXm k).mp hk).1
  have hO := aleph1In_mem (M := N)
  have hKN := mem_of_mem_finSubsetsIn hO hK
  have hFN := hF.mem
  have hFS := FS_mem (N := N)
  obtain ⟨g, hg, hgf, hbad⟩ := exists_selector_of_definable (M := N) (I := X) (B := aleph1In N)
    (P := fun k d ↦ ¬ MeetsColumn W d K ∧ ∀ v ∈ FS.{u}, ZFSet.pair k v ∈ f →
      ∀ γ ∈ aleph1In N, ∀ φ ∈ F, ZFSet.pair (ZFSet.pair v φ) γ ∈ Y → ZFSet.pair d γ ∉ W)
    hX hO (by unfold MeetsColumn; tvdef) fun k hk ↦ by
      have hno := ((hXm k).mp hk).2
      unfold StemCover at hno
      push Not at hno
      obtain ⟨d, hd, h⟩ := hno
      refine ⟨d, hd, fun h' ↦ ?_, fun v _ hv γ hγ φ hφ hp h' ↦ ?_⟩
      · exact (h ∅ (empty_mem_finSubsetsIn hO)
          (fun _ h ↦ (ZFSet.notMem_empty _ h).elim)).1 h'
      · refine (h {γ} (singleton_mem_finSubsetsIn hO hγ) (fun z hz ↦ ?_)).2
          ⟨γ, ZFSet.mem_singleton.mpr rfl, h'⟩
        obtain rfl := ZFSet.mem_singleton.mp hz
        exact ⟨φ, hφ, hfu k v hv ▸ hp⟩
  obtain ⟨δ, hδ, hlim⟩ := hc.exists_limit hW hl hF hX hXω hXJ hg hgf
  obtain ⟨T, hT, hTy, hK' | hT'⟩ := hgood δ hδ
  · obtain ⟨γ, hγ, hp⟩ := hK'
    obtain ⟨j, hj, -, h⟩ := hlim γ (subset_of_mem_finSubsetsIn hO hK hγ) hp ∅ hF.empty
    exact (hbad j hj).1 ⟨γ, hγ, h⟩
  · obtain ⟨γ, hγ, hp⟩ := hT'
    obtain ⟨φ, hφ, hφγ⟩ := hTy γ hγ
    have hγo := subset_of_mem_finSubsetsIn hO hT hγ
    obtain ⟨j, hj, hjφ, h⟩ := hlim γ hγo hp _ (((hF.mem_iff φ).mp hφ).2.2 w hw)
    have hsn := snoc_mem_finSeqs hw (hXω hj)
    have hle := (pair_mem_laverLe hsn hφ hw hφ).mpr
      (.step hw (hXω hj) fun h' ↦ hjφ (ZFSet.mem_sep.mpr ⟨hXω hj, h'⟩))
    exact (hbad j hj).2 _ hsn (hfm j hj) γ hγo φ hφ
      (hm _ (ZFSet.pair_mem_prod.mpr ⟨hw, hφ⟩) _ (ZFSet.pair_mem_prod.mpr ⟨hsn, hφ⟩)
        γ hle hφγ) h

/-- Avoiding forcing, including the case of the finite ideal, preserves column covers. -/
theorem ColumnCover.laver {H : Set ZFSet.{u}} (hc : ColumnCover N W) (hW : W ∈ N)
    (hl : LocalColumns (aleph1In N) W) (hF : IsAssignments N (smallIdeal N B S) F)
    (hX : IsGenExt N N' (ZFSet.prod FS F) (IndependentSplitting.laverLe F) H)
    (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H) : ColumnCover N' W := by
  have hO := aleph1In_mem (M := N)
  intro A hA hs
  obtain ⟨K, hK, hw⟩ := hX.laver_cover hH hF (C := fun K T d ↦
    MeetsColumn W d K ∨ MeetsColumn W d T) (by unfold MeetsColumn; tvdef)
    (hc.keepsStemCover hW hl hF) (fun hA hs ↦
      let ⟨K, hK, hw⟩ := hc _ hA hs
      ⟨K, hK, fun d hd ↦ (meetsColumn_finite hO hs.1).mp (hw d hd)⟩) A hA hs
  rw [hX.aleph1_eq]
  exact ⟨K, fin_up hX.subset_model hO hK, fun d hd ↦
    (meetsColumn_finite hO (hX.aleph1_eq ▸ hs.1)).mpr (hw d hd)⟩

end TopologyByExample.Forcing
