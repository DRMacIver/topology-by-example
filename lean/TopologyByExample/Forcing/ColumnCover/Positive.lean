/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnCover.Columns
public import TopologyByExample.Forcing.IndependentSplitting.Generated
public import TopologyByExample.Forcing.IndependentSplitting.Ideals
public import TopologyByExample.Forcing.IndependentSplitting.LaverPrikry
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Preserving column covers by Laver-Prikry forcing

For every positive subsequence choose the first column on which the subsequence has
a positive set of terms. Locality ensures that the row indexed by this column is a limit
along an ultrafilter disjoint from the ideal. This gives the one-step condition for
the Laver-Prikry preservation theorem. We verify the positive-column hypothesis
both for the avoiding ideals and for the duals of ultrafilters chosen for
sequences of generated traces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel IndependentSplitting Hechler Avoid CccPrecaliber

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
  {W B S X F g J e h U : ZFSet.{u}}

/-- In a sequence of rows on a positive set of indices, some column meets
a positive set of terms. -/
@[expose] def PositiveColumns (N : Set ZFSet.{u}) [TransitiveModel N] (W J : ZFSet.{u}) : Prop :=
  ∀ X ∈ N, X ⊆ ZFSet.omega → X ∉ J → ∀ V ∈ N,
    (∀ j ∈ X, ∃ d ∈ aleph1In N, ∀ γ ∈ aleph1In N,
      ZFSet.pair j γ ∈ V ↔ ZFSet.pair d γ ∈ W) →
    ∃ δ ∈ aleph1In N, ZFSet.sep (fun j ↦ ZFSet.pair j δ ∈ V) X ∉ J

theorem ColumnCover.positive_small (hc : ColumnCover N W) :
    PositiveColumns N W (smallIdeal N B S) := by
  intro X hX hXω hXJ V hV hm
  refine exists_positive_small hX hXω hXJ hV fun D hD hDX hDi ↦
    hc.exists_often hD (fun _ h ↦ hXω (hDX h)) hDi hV fun j hj ↦ ?_
  obtain ⟨d, hd, h⟩ := hm j (hDX hj)
  exact ⟨d, hd, fun γ hγ ↦ (h γ hγ).mpr⟩

/-- It suffices that a sequence of generated traces with no positive column can be
recovered in a smaller model with the ultrafilter property. -/
theorem ColumnCover.positive_dual_of (hc : ColumnCover N W) (hW : W ∈ N)
    (hgen : ∀ d ∈ aleph1In N, GeneratedTrace (aleph1In N) e h d {γ | ZFSet.pair d γ ∈ W})
    (hu : IsUltraBase N' U) (hsub : N' ⊆ N) (h1 : aleph1In N' = aleph1In N)
    (hstat : ∀ S ∈ N', IsStationaryIn N' S → IsStationaryIn N S)
    (ha : ∀ ξ ∈ aleph1In N, ∀ Y ∈ N, Y ⊆ ZFSet.prod ZFSet.omega (aleph1In N) →
      (∀ j ∈ ZFSet.omega.{u}, ∃ d ∈ ξ,
        GeneratedTrace (aleph1In N) e h d {γ | ZFSet.pair j γ ∈ Y}) →
      (¬∃ β ∈ aleph1In N, ∃ D ∈ U, ∀ j ∈ D, ZFSet.pair j β ∈ Y) →
      Y ∈ N' ∧ HasAlternatives N' e h U) :
    PositiveColumns N W (dualIdeal N U) := by
  intro X hX hXω hXJ V hV hm
  have hw := omega_mem (M := N)
  have hO := aleph1In_mem (M := N)
  have h0 := empty_mem N
  let Y := ZFSet.pairSep (fun j γ ↦ (j ∈ X ∧ ZFSet.pair j γ ∈ V) ∨
    (j ∉ X ∧ ZFSet.pair ∅ γ ∈ W)) ZFSet.omega (aleph1In N)
  have hY : Y ∈ N := pairSep_mem (by zfdef) hw hO
  obtain ⟨ξ, hξ, hξb⟩ := exists_countable_bound hw isCountableIn_omega
    (R := fun j d ↦ ∀ γ ∈ aleph1In N, ZFSet.pair j γ ∈ Y ↔ ZFSet.pair d γ ∈ W)
    (by zfdef) fun j hj ↦ by
      by_cases hjX : j ∈ X
      · obtain ⟨d, hd, h⟩ := hm j hjX
        exact ⟨d, hd, fun γ hγ ↦ pair_mem_pairSep.trans (by simp [hj, hγ, hjX, h γ hγ])⟩
      exact ⟨∅, zero_mem_aleph1, fun γ hγ ↦ pair_mem_pairSep.trans (by simp [hj, hγ, hjX])⟩
  have hrow (j : ZFSet.{u}) (hj : j ∈ ZFSet.omega.{u}) :
      ∃ d ∈ ξ, GeneratedTrace (aleph1In N) e h d {γ | ZFSet.pair j γ ∈ Y} ∧
        ∀ γ ∈ aleph1In N, ZFSet.pair j γ ∈ Y ↔ ZFSet.pair d γ ∈ W := by
    obtain ⟨d, hd, h⟩ := hξb j hj
    have ht := hgen d (mem_aleph1_trans hd hξ)
    have he : {γ | ZFSet.pair j γ ∈ Y} = {γ | ZFSet.pair d γ ∈ W} := Set.ext fun γ ↦
      ⟨fun hγ ↦ (h γ (pair_mem_pairSep.mp hγ).2.1).mp hγ, fun hγ ↦
        (h γ (ht.trace.subset hγ)).mpr hγ⟩
    exact ⟨d, hd, he.symm ▸ ht, h⟩
  have hseq : IsTraceSeq N' e h ZFSet.omega Y := by
    refine ⟨fun j hj ↦ h1.symm ▸ (hrow j hj).choose_spec.2.1.trace, fun j hj ↦ ?_⟩
    obtain ⟨d, hd, ht, -⟩ := hrow j hj
    exact ⟨d, ht.self (mem_aleph1_trans hd hξ)⟩
  have hlim : ∃ β ∈ aleph1In N, ∃ D ∈ U, ∀ j ∈ D, ZFSet.pair j β ∈ Y := by
    by_contra hn
    obtain ⟨hy, halt⟩ := ha ξ hξ Y hY Filling.pairSep_subset
      (fun j hj ↦ (hrow j hj).imp fun d hd ↦ ⟨hd.1, hd.2.1⟩) hn
    apply hn
    rw [← h1]
    refine halt.exists_limit hu hy hseq fun S hS hSs ↦ ?_
    have hSs := hstat S hS hSs
    have hS := hsub hS
    -- Trim the stationary set above the seeds, so every intersection is a strike.
    have hξN := trans hO hξ
    obtain ⟨K, hK, hk⟩ := hc _ (sep_mem_of_definable (by zfdef) hS) (hSs.above hξ)
    have heq : finSubsetsIn N (aleph1In N) = finSubsetsIn N' (aleph1In N') := by
      rw [← h1, finSubsetsIn_eq_of_subset hsub aleph1In_mem]
    refine ⟨K, heq ▸ hK, fun j hj ↦ ?_⟩
    obtain ⟨d, hd, ht, hr⟩ := hrow j hj
    rcases hk d (mem_aleph1_trans hd hξ) with ⟨γ, hγ, hp⟩ | ⟨γ, hγ, hp⟩
    · exact .inl ⟨γ, hγ, (hr γ (subset_of_mem_finSubsetsIn hO hK hγ)).mpr hp⟩
    obtain ⟨hγS, hξγ⟩ := ZFSet.mem_sep.mp hγ
    exact .inr ⟨γ, hγS, ((ht γ).mp ((hr γ (hSs.1 hγS)).mpr hp)).2.resolve_left fun he ↦
      ZFSet.mem_asymm (he ▸ hd) hξγ⟩
  obtain ⟨β, hβ, D, hD, hd⟩ := hlim
  refine ⟨β, hβ, fun h ↦ ?_⟩
  obtain ⟨-, D', hD', h'⟩ := mem_dualIdeal.mp h
  obtain ⟨A, hA, h₁, h₂⟩ := hu.directed D hD D' hD'
  refine hXJ (mem_dualIdeal.mpr ⟨⟨hX, hXω⟩, A, hA, fun j hj hjX ↦
    h' j (h₂ hj) (ZFSet.mem_sep.mpr ⟨hjX, ?_⟩)⟩)
  exact ((pair_mem_pairSep.mp (hd j (h₁ hj))).2.2.resolve_right (fun h ↦ h.1 hjX)).2

/-- Use the ultrafilter property in the current model. -/
theorem ColumnCover.positive_dual (hc : ColumnCover N W) (hW : W ∈ N)
    (hgen : ∀ d ∈ aleph1In N, GeneratedTrace (aleph1In N) e h d {γ | ZFSet.pair d γ ∈ W})
    (hu : IsUltraBase N U) (ha : HasAlternatives N e h U) :
    PositiveColumns N W (dualIdeal N U) :=
  hc.positive_dual_of hW hgen hu (fun _ h ↦ h) rfl (fun _ _ h ↦ h)
    fun _ _ _ hY _ _ _ ↦ ⟨hY, ha⟩

private theorem PositiveColumns.exists_limit (hc : PositiveColumns N W J) (hW : W ∈ N)
    (hl : LocalColumns (aleph1In N) W) (hF : IsAssignments N J F)
    (hX : X ∈ N) (hXω : X ⊆ ZFSet.omega) (hXJ : X ∉ J)
    (hg : g ∈ N) (hgf : ZFSet.IsFunc X (aleph1In N) g) :
    ∃ δ ∈ aleph1In N, ∀ γ ∈ aleph1In N, ZFSet.pair δ γ ∈ W →
      ∀ Z ∈ J, ∃ j ∈ X, j ∉ Z ∧ ZFSet.pair (apply g j) γ ∈ W := by
  have hO := aleph1In_mem (M := N)
  let V := ZFSet.pairSep (fun j γ ↦ ∃ d ∈ aleph1In N, ZFSet.pair j d ∈ g ∧
    ZFSet.pair d γ ∈ W) X (aleph1In N)
  have hV : V ∈ N := pairSep_mem (by zfdef) hX hO
  have hm {j γ : ZFSet.{u}} (hj : j ∈ X) (hγ : γ ∈ aleph1In N) :
      ZFSet.pair j γ ∈ V ↔ ZFSet.pair (apply g j) γ ∈ W :=
    pair_mem_pairSep.trans ⟨fun ⟨_, _, _, _, h, h'⟩ ↦
      apply_eq_of_mem (isFunction_of_isFunc hgf) h ▸ h', fun h ↦ ⟨hj, hγ, _,
        apply_mem_codomain hgf hj, pair_apply_mem (isFunction_of_isFunc hgf)
          ((dom_eq_of_isFunc hgf).symm ▸ hj), h⟩⟩
  obtain ⟨δ, ⟨hδ, hpos⟩, hmin⟩ := ZFSet.mem_wf.has_min
    {δ | δ ∈ aleph1In N ∧ ZFSet.sep (fun j ↦ ZFSet.pair j δ ∈ V) X ∉ J}
    (hc X hX hXω hXJ V hV fun j hj ↦ ⟨_, apply_mem_codomain hgf hj, fun _ hγ ↦ hm hj hγ⟩)
  have hδN := trans hO hδ
  obtain ⟨𝒰, hu, hneg⟩ := hF.exists_ultrafilter (sep_mem_of_definable (by zfdef) hX) hpos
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

private theorem PositiveColumns.keepsStemCover (hc : PositiveColumns N W J) (hW : W ∈ N)
    (hl : LocalColumns (aleph1In N) W) (hF : IsAssignments N J F) :
    KeepsStemCover N (fun K T d ↦ MeetsColumn W d K ∨ MeetsColumn W d T) J F := by
  intro Y hY hm K w X hK hw hgood hX hXm f hf hfm hfu
  by_contra hXJ
  have hXω : X ⊆ ZFSet.omega := fun k hk ↦ ((hXm k).mp hk).1
  have hO := aleph1In_mem (M := N)
  have hKN := mem_of_mem_finSubsetsIn hO hK
  have hFN := hF.mem
  have hFS := natSeqs_mem (V := N)
  obtain ⟨g, hg, hgf, hbad⟩ := exists_selector_of_definable (M := N) (I := X) (B := aleph1In N)
    (P := fun k d ↦ ¬ MeetsColumn W d K ∧ ∀ v ∈ natSeqs.{u}, ZFSet.pair k v ∈ f →
      ∀ γ ∈ aleph1In N, ∀ φ ∈ F, ZFSet.pair (ZFSet.pair v φ) γ ∈ Y → ZFSet.pair d γ ∉ W)
    hX hO (by unfold MeetsColumn; zfdef) fun k hk ↦ by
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

/-- Laver-Prikry forcing preserves covers of matrices with positive columns. -/
theorem ColumnCover.laver_of_positive {H : Set ZFSet.{u}} (hc : ColumnCover N W) (hW : W ∈ N)
    (hl : LocalColumns (aleph1In N) W) (hF : IsAssignments N J F) (hp : PositiveColumns N W J)
    (hX : IsGenExt N N' (ZFSet.prod natSeqs F) (IndependentSplitting.laverLe F) H)
    (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H) : ColumnCover N' W := by
  have hO := aleph1In_mem (M := N)
  intro A hA hs
  obtain ⟨K, hK, hw⟩ := hX.laver_cover hH hF (C := fun K T d ↦
    MeetsColumn W d K ∨ MeetsColumn W d T) (by unfold MeetsColumn; zfdef)
    (hp.keepsStemCover hW hl hF) (fun hA hs ↦
      let ⟨K, hK, hw⟩ := hc _ hA hs
      ⟨K, hK, fun d hd ↦ (meetsColumn_finite hO hs.1).mp (hw d hd)⟩) A hA hs
  rw [hX.aleph1_eq]
  exact ⟨K, fin_up hX.subset_model hO hK, fun d hd ↦
    (meetsColumn_finite hO (hX.aleph1_eq ▸ hs.1)).mpr (hw d hd)⟩

/-- Avoiding forcing, including the case of the finite ideal, preserves column covers. -/
theorem ColumnCover.laver {H : Set ZFSet.{u}} (hc : ColumnCover N W) (hW : W ∈ N)
    (hl : LocalColumns (aleph1In N) W) (hF : IsAssignments N (smallIdeal N B S) F)
    (hX : IsGenExt N N' (ZFSet.prod natSeqs F) (IndependentSplitting.laverLe F) H)
    (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H) : ColumnCover N' W :=
  hc.laver_of_positive hW hl hF hc.positive_small hX hH

end TopologyByExample.Forcing
