/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0088.Lifting
import all TopologyByExample.Theorems.PolishSpacesPseudoArc

/-!
# Identifying chainable hereditarily indecomposable continua

We obtain taut covering chains from small-fiber maps to the interval. The endpoint,
pattern and back-and-forth arguments of `Theorems.PolishSpacesPseudoArc` then work
on two different spaces.

The endpoint and back-and-forth proofs are adapted from the module above, originally
written by Gemini (Google's AI model) under the direction of David R. MacIver.
This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.TierS.Op0088


open TopologicalSpace PolishSpaces PseudoArcChains

noncomputable section

variable {X : Type} [MetricSpace X] [CompactSpace X]

private theorem small_value_gap (hp : IsChainableContinuum X) {ε : ℝ} (he : 0 < ε) :
    ∃ (f : X → ℝ) (n : ℕ), Continuous f ∧ range f = Icc 0 (n + 1 : ℝ) ∧
      ∀ x y, |f x - f y| ≤ 2 → dist x y < ε := by
  obtain ⟨h, hh, sh, hs⟩ := hp.2 ε he
  let v : X → ℝ := fun x ↦ (h x).val
  have cv : Continuous v := continuous_subtypeVal.comp hh
  let F := {p : X × X | ε ≤ dist p.1 p.2}
  have hF : IsCompact F :=
    (isClosed_le continuous_const (continuous_fst.dist continuous_snd)).isCompact
  have gap : ∃ δ > 0, ∀ p ∈ F, δ ≤ |v p.1 - v p.2| := by
    by_cases hn : F.Nonempty
    · obtain ⟨p, hp, hm⟩ := hF.exists_isMinOn hn
        ((cv.comp continuous_fst).sub (cv.comp continuous_snd)).abs.continuousOn
      refine ⟨|v p.1 - v p.2|, abs_pos.mpr (sub_ne_zero.mpr ?_), fun q hq ↦ hm hq⟩
      intro he
      exact (hs (h p.1) p.1 p.2 rfl (Subtype.ext he.symm)).not_ge hp
    · exact ⟨1, one_pos, fun p hp ↦ (hn ⟨p, hp⟩).elim⟩
  obtain ⟨δ, hδ, hgap⟩ := gap
  obtain ⟨n, hn⟩ := exists_nat_gt (2 / δ)
  let R := (n + 1 : ℝ)
  have hR : 0 < R := by unfold R; positivity
  refine ⟨fun x ↦ R * v x, n, continuous_const.mul cv, ?_, ?_⟩
  · ext t
    constructor
    · rintro ⟨x, rfl⟩
      exact ⟨mul_nonneg hR.le (h x).property.1, mul_le_of_le_one_right hR.le (h x).property.2⟩
    · rintro ⟨ht, ht'⟩
      obtain ⟨x, hx⟩ := sh ⟨t / R, div_nonneg ht hR.le, (div_le_one hR).mpr ht'⟩
      exact ⟨x, by simp [v, hx, mul_div_cancel₀ _ hR.ne']⟩
  · intro x y h
    rw [← mul_sub, abs_mul, abs_of_pos hR] at h
    by_contra! hxy
    have hlow := hgap (x, y) hxy
    have hb : 2 < R * δ :=
      (div_lt_iff₀ hδ).mp (hn.trans (lt_add_one _))
    exact hb.not_ge ((mul_le_mul_of_nonneg_left hlow hR.le).trans h)

private theorem fine_chains (hp : IsChainableContinuum X) {ε : ℝ} (he : 0 < ε) :
    ∃ E : TautCoverChain X, E.HasMesh ε := by
  obtain ⟨f, n, cf, hf, hm⟩ := small_value_gap hp he
  have hr (x : X) : f x ∈ Icc 0 (n + 1 : ℝ) := hf ▸ mem_range_self x
  have hs (t : ℝ) (ht : t ∈ Icc 0 (n + 1 : ℝ)) : ∃ x, f x = t := hf.ge ht
  obtain ⟨p, hp⟩ := hs 0 ⟨le_rfl, by positivity⟩
  obtain ⟨q, hq⟩ := hs _ ⟨by positivity, le_rfl⟩
  obtain ⟨C, hC, _, _, hlink⟩ := exists_tautCoverChain_of_grid cf hp hq hs hr
    (show 2 ≤ n + 2 by omega) (fun j ↦ (j.val : ℝ))
    (fun _ _ h ↦ Nat.cast_lt.mpr h) (by simp) (by simp)
  have hbounds (j : Fin C.length) (x : X) (hx : x ∈ C.link j) :
      j.val - 1 ≤ f x ∧ f x ≤ j.val + 1 := by
    obtain ⟨hlo, hhi⟩ := hlink j (subset_closure hx)
    dsimp only at hlo hhi
    constructor
    · split_ifs at hlo with h
      · rw [h]; simpa using hlo
      · rw [Nat.cast_sub (by omega : 1 ≤ j.val)] at hlo
        push_cast at hlo
        linarith
    · split_ifs at hhi with h
      · rw [h]; simpa using hhi
      · push_cast at hhi
        linarith
  exact ⟨C, fun j x hx y hy ↦ hm x y (abs_le.mpr (by
    have hx' := hbounds j x hx
    have hy' := hbounds j y hy
    constructor <;> linarith))⟩


variable [ConnectedSpace X] [Nontrivial X]

private theorem start_at (hNest : HasNestedSubcontinua X)
    (hch : IsChainableContinuum X) (p : X)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (C : TautCoverChain X),
      2 ≤ C.length ∧ C.HasMesh ε ∧
      (∀ s : Fin C.length, p ∈ C.link s → s.val = 0) ∧
      C.tipLast.Nonempty := by
  obtain ⟨q₀, hq₀p⟩ := exists_ne p
  let ε' := min ε (dist p q₀ / 2)
  have hε' : 0 < ε' := lt_min hε (half_pos (dist_pos.mpr hq₀p.symm))
  obtain ⟨E0, hE0mesh⟩ := fine_chains hch hε'
  have hproper : ∀ i : Fin E0.length, E0.link i ≠ univ := fun i h ↦ by
    have hlt := hE0mesh i p (h ▸ mem_univ p) q₀ (h ▸ mem_univ q₀)
    have hle : ε' ≤ dist p q₀ / 2 := min_le_right _ _
    linarith [dist_pos.mpr hq₀p.symm]
  obtain ⟨E, hE2, hEmesh', hW₀, hWM⟩ := E0.trim_ends _ rfl hproper
  have hEmesh : E.HasMesh ε := fun i x hx y hy ↦
    (hEmesh' ε' hE0mesh i x hx y hy).trans_le (min_le_left _ _)
  have finish : ∀ F : TautCoverChain X, (hF2 : 2 ≤ F.length) →
      F.HasMesh ε → p ∈ F.link ⟨0, by omega⟩ → F.tipLast.Nonempty →
      ∃ C : TautCoverChain X, 2 ≤ C.length ∧ C.HasMesh ε ∧
        (∀ s : Fin C.length, p ∈ C.link s → s.val = 0) ∧ C.tipLast.Nonempty := by
    intro F hF2 hFmesh hpF hFtip
    obtain ⟨C, hClen, hCsub, _, hCexcl⟩ := F.make_exclusive_zero hF2 hpF
    refine ⟨C, by omega, fun i x hx y hy ↦ hFmesh ⟨i.val, by have := i.isLt; omega⟩ x
      (hCsub i hx) y (hCsub i hy), hCexcl, ?_⟩
    obtain ⟨y, hy⟩ := hFtip
    refine ⟨y, ?_⟩
    rw [TautCoverChain.tipLast, mem_compl_iff]
    intro hmem
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp hmem
    exact hy (mem_iUnion₂.mpr
      ⟨⟨i.val, by have := i.isLt; omega⟩, by dsimp only; omega, hCsub i hyi⟩)
  by_cases hp0 : p ∈ E.link ⟨0, by omega⟩
  · exact finish E hE2 hEmesh hp0 hWM
  · by_cases hpM : p ∈ E.link ⟨E.length - 1, by omega⟩
    · have hrev_len : E.rev.length = E.length := rfl
      refine finish E.rev (by omega) (TautCoverChain.rev_hasMesh hEmesh) ?_ (by rwa [E.tipLast_rev])
      simpa [TautCoverChain.rev] using hpM
    · have hE3 : 3 ≤ E.length := by
        obtain ⟨i, hi⟩ := E.exists_mem p
        have h0 : i.val ≠ 0 := fun h ↦ hp0 ((Fin.ext h : i = ⟨0, by omega⟩) ▸ hi)
        have hl : i.val ≠ E.length - 1 :=
          fun h ↦ hpM ((Fin.ext h : i = ⟨E.length - 1, by omega⟩) ▸ hi)
        have := i.isLt; omega
      obtain ⟨V₀, hV₀o, hW₀V₀, hclV₀⟩ := exists_open_closure_subset E.isClosed_tipZero
        ((E.isOpen_link ⟨0, by omega⟩).sdiff isClosed_singleton)
        (fun x hx ↦ ⟨E.tipZero_subset_link_zero hx, fun hxp ↦ by
          have hx0 := E.tipZero_subset_link_zero hx
          rw [mem_singleton_iff.mp hxp] at hx0; exact hp0 hx0⟩)
      obtain ⟨V_M, hVMo, hWMVM, hclVM⟩ := exists_open_closure_subset E.isClosed_tipLast
        ((E.isOpen_link ⟨E.length - 1, by omega⟩).sdiff isClosed_singleton)
        (fun x hx ↦ ⟨E.tipLast_subset_link_last hx, fun hxp ↦ by
          have hxl := E.tipLast_subset_link_last hx
          rw [mem_singleton_iff.mp hxp] at hxl; exact hpM hxl⟩)
      have hpV₀c : p ∈ V₀ᶜ := fun h ↦ (hclV₀ (subset_closure h)).2 rfl
      have hpVMc : p ∈ V_Mᶜ := fun h ↦ (hclVM (subset_closure h)).2 rfl
      let A := connectedComponentIn V₀ᶜ p
      let B := connectedComponentIn V_Mᶜ p
      rcases hNest A B
          (isClosed_connectedComponentIn_of_isClosed hV₀o.isClosed_compl p).isCompact
          isPreconnected_connectedComponentIn
          (isClosed_connectedComponentIn_of_isClosed hVMo.isClosed_compl p).isCompact
          isPreconnected_connectedComponentIn
          ⟨p, mem_connectedComponentIn hpV₀c, mem_connectedComponentIn hpVMc⟩ with hAB | hBA
      · obtain ⟨F, hF2, hFmesh, hpF, _, hFtip⟩ := unfold_from_disjoint_tip
          hNest E hE3 hW₀ hWM hV₀o hW₀V₀
          (hclV₀.trans sdiff_subset) hWMVM hpV₀c (hAB.trans (connectedComponentIn_subset V_Mᶜ p))
        exact finish F hF2 (hFmesh ε hEmesh) hpF (hWM.mono hFtip)
      · have hrev_len : E.rev.length = E.length := rfl
        have hErev_cl : closure V_M ⊆ E.rev.link ⟨0, by omega⟩ := by
          simpa [TautCoverChain.rev] using hclVM.trans sdiff_subset
        obtain ⟨F, hF2, hFmesh, hpF, _, hFtip⟩ := unfold_from_disjoint_tip
          hNest E.rev (by omega) (by rwa [E.tipZero_rev])
          (by rwa [E.tipLast_rev]) hVMo (by rwa [E.tipZero_rev]) hErev_cl
          (by rwa [E.tipLast_rev]) hpVMc (hBA.trans (connectedComponentIn_subset V₀ᶜ p))
        exact finish F hF2 (hFmesh ε (TautCoverChain.rev_hasMesh hEmesh)) hpF
          ((by rwa [E.tipLast_rev] : E.rev.tipLast.Nonempty).mono hFtip)

private theorem endpoints (hNest : HasNestedSubcontinua X)
    (hch : IsChainableContinuum X) {p q : X}
    (hpq : q ∉ composant p) {ε : ℝ} (hε : 0 < ε) :
    ∃ C : TautCoverChain X,
      2 ≤ C.length ∧ C.HasMesh ε ∧
      (∀ s : Fin C.length, p ∈ C.link s → s.val = 0) ∧
      (∀ s : Fin C.length, q ∈ C.link s → s.val = C.length - 1) := by
  have hpq_ne : p ≠ q := fun h ↦ hpq (h ▸ mem_composant_self p)
  let δ := min (ε / 2) (dist p q / 4)
  have hδ : 0 < δ := lt_min (half_pos hε) (div_pos (dist_pos.mpr hpq_ne) (by norm_num))
  obtain ⟨E, hE2, hEmesh, hEp0, hEtip⟩ := start_at hNest hch p hδ
  have hp_in_0 : p ∈ E.link ⟨0, by omega⟩ := by
    obtain ⟨s, hs⟩ := E.exists_mem p
    exact (Fin.ext (hEp0 s hs) : s = ⟨0, by omega⟩) ▸ hs
  have hq_not_0 : q ∉ E.link ⟨0, by omega⟩ := fun hq0 ↦ by
    have hlt := hEmesh ⟨0, by omega⟩ p hp_in_0 q hq0
    have hle : δ ≤ dist p q / 4 := min_le_right _ _
    linarith [dist_pos.mpr hpq_ne]
  have hq_not_1 : q ∉ E.link ⟨1, by omega⟩ := fun hq1 ↦ by
    obtain ⟨z, hz0, hz1⟩ := (E.inter_nonempty ⟨0, by omega⟩ ⟨1, by omega⟩).mpr
      ⟨by dsimp only; omega, by dsimp only; omega⟩
    have h1 := hEmesh ⟨0, by omega⟩ p hp_in_0 z hz0
    have h2 := hEmesh ⟨1, by omega⟩ z hz1 q hq1
    have hle : δ ≤ dist p q / 4 := min_le_right _ _
    linarith [dist_triangle p z q, dist_pos.mpr hpq_ne]
  have hE3 : 3 ≤ E.length := by
    obtain ⟨s, hs⟩ := E.exists_mem q
    have h0 : s.val ≠ 0 := fun h ↦ hq_not_0 ((Fin.ext h : s = ⟨0, by omega⟩) ▸ hs)
    have h1 : s.val ≠ 1 := fun h ↦ hq_not_1 ((Fin.ext h : s = ⟨1, by omega⟩) ▸ hs)
    have := s.isLt; omega
  let ψ : Fin E.length → Fin (E.length - 1) := fun i ↦
    if i.val = 0 then ⟨0, by omega⟩ else ⟨i.val - 1, by have := i.isLt; omega⟩
  have hψ_walk : IsWalk ψ := fun i hi ↦ by dsimp [ψ]; split_ifs <;> dsimp only <;> omega
  have hψ_surj : Function.Surjective ψ := fun j ↦
    ⟨⟨j.val + 1, by have := j.isLt; omega⟩, by dsimp [ψ]⟩
  let E' := E.consolidate (by omega : 0 < E.length - 1) ψ hψ_walk hψ_surj
  have hE'len : E'.length = E.length - 1 := rfl
  have hE'0 : E'.link ⟨0, by omega⟩ = E.link ⟨0, by omega⟩ ∪ E.link ⟨1, by omega⟩ := by
    ext x
    simp only [E', TautCoverChain.consolidate, mem_iUnion, mem_union, exists_prop]
    constructor
    · rintro ⟨t, ht, hxt⟩
      dsimp [ψ] at ht
      by_cases h0 : t.val = 0
      · exact Or.inl ((Fin.ext h0 : t = ⟨0, by omega⟩) ▸ hxt)
      · simp only [h0, ↓reduceIte] at ht
        have h1 : t.val = 1 := by have := congrArg Fin.val ht; dsimp only at this; omega
        exact Or.inr ((Fin.ext h1 : t = ⟨1, by omega⟩) ▸ hxt)
    · rintro (h0 | h1)
      · exact ⟨⟨0, by omega⟩, by simp [ψ], h0⟩
      · exact ⟨⟨1, by omega⟩, by simp [ψ], h1⟩
  have hE'pos : ∀ (j : Fin E'.length), 1 ≤ j.val →
      E'.link j = E.link ⟨j.val + 1, by have := j.isLt; omega⟩ := by
    intro j hj
    ext x
    simp only [E', TautCoverChain.consolidate, mem_iUnion, exists_prop]
    constructor
    · rintro ⟨t, ht, hxt⟩
      dsimp [ψ] at ht
      split_ifs at ht with h0
      · have := congrArg Fin.val ht; dsimp only at this; omega
      · have : t = ⟨j.val + 1, by have := j.isLt; omega⟩ :=
          Fin.ext (by have := congrArg Fin.val ht; dsimp only at this ⊢; omega)
        exact this ▸ hxt
    · intro hx
      refine ⟨⟨j.val + 1, by have := j.isLt; omega⟩, ?_, hx⟩
      dsimp [ψ]; exact Fin.ext rfl
  have hE'mesh : E'.HasMesh ε := fun j x hx y hy ↦ by
    by_cases hj0 : j.val = 0
    · have hj_eq : j = ⟨0, by omega⟩ := Fin.ext hj0
      rw [hj_eq, hE'0] at hx hy
      obtain ⟨z, hz0, hz1⟩ := (E.inter_nonempty ⟨0, by omega⟩ ⟨1, by omega⟩).mpr
        ⟨by dsimp only; omega, by dsimp only; omega⟩
      have hδe : δ ≤ ε / 2 := min_le_left _ _
      rcases hx with hx0 | hx1 <;> rcases hy with hy0 | hy1
      · exact (hEmesh ⟨0, by omega⟩ x hx0 y hy0).trans_le (by linarith)
      · linarith [dist_triangle x z y, hEmesh ⟨0, by omega⟩ x hx0 z hz0,
          hEmesh ⟨1, by omega⟩ z hz1 y hy1]
      · linarith [dist_triangle x z y, hEmesh ⟨1, by omega⟩ x hx1 z hz1,
          hEmesh ⟨0, by omega⟩ z hz0 y hy0]
      · exact (hEmesh ⟨1, by omega⟩ x hx1 y hy1).trans_le (by linarith)
    · rw [hE'pos j (by omega)] at hx hy
      have hδe : δ ≤ ε / 2 := min_le_left _ _
      exact (hEmesh _ x hx y hy).trans_le (by linarith)
  have hp_E'0 : p ∈ E'.link ⟨0, by omega⟩ := hE'0 ▸ Or.inl hp_in_0
  have hp_not_cl1 : p ∉ closure (E'.link ⟨1, by omega⟩) := by
    rw [hE'pos ⟨1, by omega⟩ le_rfl]
    intro hp2
    have := E.taut ⟨0, by omega⟩ ⟨2, by omega⟩ ⟨p, subset_closure hp_in_0, hp2⟩
    dsimp only at this; omega
  have hq_not_E'0 : q ∉ E'.link ⟨0, by omega⟩ := by
    rw [hE'0]
    rintro (h | h)
    · exact hq_not_0 h
    · exact hq_not_1 h
  have hE'tip : E'.tipLast.Nonempty := by
    obtain ⟨y, hy⟩ := hEtip
    refine ⟨y, ?_⟩
    rw [TautCoverChain.tipLast, mem_compl_iff]
    intro hmem
    obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp hmem
    by_cases hj0 : j.val = 0
    · have hj_eq : j = ⟨0, by omega⟩ := Fin.ext hj0
      rw [hj_eq, hE'0] at hyj
      rcases hyj with h0 | h1
      · exact hy (mem_iUnion₂.mpr ⟨⟨0, by omega⟩, by dsimp only; omega, h0⟩)
      · exact hy (mem_iUnion₂.mpr ⟨⟨1, by omega⟩, by dsimp only; omega, h1⟩)
    · rw [hE'pos j (by omega)] at hyj
      exact hy (mem_iUnion₂.mpr ⟨⟨j.val + 1, by have := j.isLt; omega⟩, by dsimp only; omega, hyj⟩)
  by_cases hqM : q ∈ E'.link ⟨E'.length - 1, by omega⟩
  · have hE'rev_len : E'.rev.length = E'.length := rfl
    have hq_rev0 : q ∈ E'.rev.link ⟨0, by omega⟩ := by simpa [TautCoverChain.rev] using hqM
    obtain ⟨R, hRlen, hRsub, _, hRq⟩ := E'.rev.make_exclusive_zero (by omega) hq_rev0
    have hRrev_len : R.rev.length = R.length := rfl
    refine ⟨R.rev, by omega, TautCoverChain.rev_hasMesh (fun i x hx y hy ↦
      TautCoverChain.rev_hasMesh hE'mesh ⟨i.val, by have := i.isLt; omega⟩ x
        (hRsub i hx) y (hRsub i hy)), ?_, ?_⟩
    · intro s hs
      have hsLt : s.val < E'.length := by have := s.isLt; omega
      have hs_old : p ∈ E'.link ⟨s.val, hsLt⟩ := by
        have h1 : p ∈ R.link ⟨R.length - 1 - s.val, by omega⟩ := hs
        have h2 := hRsub ⟨R.length - 1 - s.val, by omega⟩ h1
        have hidx : E'.length - 1 - (R.length - 1 - s.val) = s.val := by omega
        simpa [TautCoverChain.rev, hidx] using h2
      by_contra hs0
      have h0s := (E'.inter_nonempty ⟨0, by omega⟩ ⟨s.val, hsLt⟩).mp ⟨p, hp_E'0, hs_old⟩
      have hs1 : s.val = 1 := by dsimp only at h0s; omega
      exact hp_not_cl1 (subset_closure ((Fin.ext (by dsimp only; omega) :
        (⟨s.val, hsLt⟩ : Fin E'.length) = ⟨1, by omega⟩) ▸ hs_old))
    · intro s hs
      have hsLt : s.val < R.length := by have := s.isLt; omega
      have h1 := hRq ⟨R.length - 1 - s.val, by omega⟩ hs
      dsimp only at h1; omega
  · have hE'3 : 3 ≤ E'.length := by
      obtain ⟨s, hs⟩ := E'.exists_mem q
      have h0 : s.val ≠ 0 := fun h ↦ hq_not_E'0 ((Fin.ext h : s = ⟨0, by omega⟩) ▸ hs)
      have hl : s.val ≠ E'.length - 1 :=
        fun h ↦ hqM ((Fin.ext h : s = ⟨E'.length - 1, by omega⟩) ▸ hs)
      have := s.isLt; omega
    obtain ⟨V_M, hVMo, hWMVM, hclVM⟩ := exists_open_closure_subset E'.isClosed_tipLast
      ((E'.isOpen_link ⟨E'.length - 1, by omega⟩).sdiff isClosed_singleton)
      (fun x hx ↦ ⟨E'.tipLast_subset_link_last hx, fun hxq ↦ by
        have hxl := E'.tipLast_subset_link_last hx
        rw [mem_singleton_iff.mp hxq] at hxl; exact hqM hxl⟩)
    have hqVMc : q ∈ V_Mᶜ := fun h ↦ (hclVM (subset_closure h)).2 rfl
    let A := connectedComponentIn V_Mᶜ q
    have hAc : IsCompact A :=
      (isClosed_connectedComponentIn_of_isClosed hVMo.isClosed_compl q).isCompact
    have hAp : p ∉ A := fun hpA ↦ hpq ⟨A, hAc, isPreconnected_connectedComponentIn, fun he ↦ by
      obtain ⟨y, hy⟩ := hE'tip
      have hyA : y ∈ A := he ▸ mem_univ y
      exact connectedComponentIn_subset V_Mᶜ q hyA (hWMVM hy), hpA,
      mem_connectedComponentIn hqVMc⟩
    have hUopen : IsOpen (E'.link ⟨0, by omega⟩ \ (A ∪ closure (E'.link ⟨1, by omega⟩))) :=
      (E'.isOpen_link _).sdiff (hAc.isClosed.union isClosed_closure)
    obtain ⟨U_p, hUpo, hpUp_sub, hclUp⟩ := exists_open_closure_subset isClosed_singleton hUopen
      (singleton_subset_iff.mpr ⟨hp_E'0, fun h ↦ h.elim hAp hp_not_cl1⟩)
    have hpUp : p ∈ U_p := hpUp_sub rfl
    have hclUp0 : closure U_p ⊆ E'.link ⟨0, by omega⟩ := hclUp.trans sdiff_subset
    have hclUp1 : Disjoint (closure U_p) (closure (E'.link ⟨1, by omega⟩)) :=
      Set.disjoint_left.mpr fun x hx1 hx2 ↦ (hclUp hx1).2 (Or.inr hx2)
    have hA_disj_Up : A ⊆ U_pᶜ := fun x hxA hxUp ↦ (hclUp (subset_closure hxUp)).2 (Or.inl hxA)
    obtain ⟨E'', hE''len, hE''mesh, _, hE''last, hE''tip0, hE''tipL⟩ :=
      E'.prepend_singleton_cap (by omega) hp_E'0 hUpo hpUp hclUp0 hclUp1
    have hE''rev_len : E''.rev.length = E''.length := rfl
    have hclVM_rev : closure V_M ⊆ E''.rev.link ⟨0, by omega⟩ := by
      have : E''.rev.link ⟨0, by omega⟩ = E'.link ⟨E'.length - 1, by omega⟩ := by
        simpa [TautCoverChain.rev] using hE''last
      rw [this]; exact hclVM.trans sdiff_subset
    obtain ⟨F, hF2, hFmesh, hqF, hFexcl, _⟩ := unfold_from_disjoint_tip
      hNest E''.rev (by omega)
      (by rw [E''.tipZero_rev, hE''tipL]; exact hE'tip)
      (by rw [E''.tipLast_rev, hE''tip0]; exact singleton_nonempty p)
      hVMo (by rw [E''.tipZero_rev, hE''tipL]; exact hWMVM) hclVM_rev
      (by rw [E''.tipLast_rev, hE''tip0]; exact singleton_subset_iff.mpr hpUp) hqVMc hA_disj_Up
    obtain ⟨G, hGlen, hGsub, _, hGq⟩ := F.make_exclusive_zero hF2 hqF
    have hGrev_len : G.rev.length = G.length := rfl
    refine ⟨G.rev, by omega, TautCoverChain.rev_hasMesh (fun i x hx y hy ↦
      hFmesh ε (TautCoverChain.rev_hasMesh (hE''mesh ε hE'mesh))
        ⟨i.val, by have := i.isLt; omega⟩ x (hGsub i hx) y (hGsub i hy)), ?_, ?_⟩
    · intro s hs
      have hsLt : s.val < G.length := by have := s.isLt; omega
      have h1 : p ∈ F.link ⟨G.length - 1 - s.val, by omega⟩ :=
        hGsub ⟨G.length - 1 - s.val, by omega⟩ hs
      have hp_tip : p ∈ E''.rev.tipLast := by rw [E''.tipLast_rev, hE''tip0]; rfl
      have h2 := hFexcl p hp_tip ⟨G.length - 1 - s.val, by omega⟩ h1
      dsimp only at h2; omega
    · intro s hs
      have hsLt : s.val < G.length := by have := s.isLt; omega
      have h1 := hGq ⟨G.length - 1 - s.val, by omega⟩ hs
      dsimp only at h1; omega

private theorem map_chains {Y Z : Type*} [MetricSpace Y]
    [MetricSpace Z] [CompactSpace Z]
    (C : ℕ → TautCoverChain Y) (D : ℕ → TautCoverChain Z)
    (hlen : ∀ m, (C m).length = (D m).length)
    (hDmesh : ∀ m, (D m).HasMesh (1 / (m + 1 : ℝ)))
    (r : ∀ m, Fin (C (m + 1)).length → Fin (C m).length)
    (hCref : ∀ m (j : Fin (C (m + 1)).length),
      closure ((C (m + 1)).link j) ⊆ (C m).link (r m j))
    (hDref : ∀ m (j : Fin (C (m + 1)).length),
      closure ((D (m + 1)).link (finCongr (hlen (m + 1)) j)) ⊆
        (D m).link (finCongr (hlen m) (r m j))) :
    ∃ f : Y → Z, Continuous f ∧
      (∀ m x, f x ∈ ⋃ (i : Fin (C m).length), ⋃ (_ : x ∈ (C m).link i),
        closure ((D m).link (finCongr (hlen m) i))) ∧
      (∀ x y, (∀ m, y ∈ ⋃ (i : Fin (C m).length), ⋃ (_ : x ∈ (C m).link i),
        closure ((D m).link (finCongr (hlen m) i))) → y = f x) := by
  let K : ℕ → Y → Set Z := fun m x ↦
    ⋃ (i : Fin (C m).length), ⋃ (_ : x ∈ (C m).link i),
      closure ((D m).link (finCongr (hlen m) i))
  have hK_closed : ∀ m x, IsClosed (K m x) := fun m x ↦
    isClosed_iUnion_of_finite fun i ↦ isClosed_iUnion_of_finite fun _ ↦ isClosed_closure
  have hK_nonempty : ∀ m x, (K m x).Nonempty := fun m x ↦ by
    obtain ⟨i, hi⟩ := (C m).exists_mem x
    obtain ⟨y, hy⟩ := (D m).nonempty_link (finCongr (hlen m) i)
    exact ⟨y, mem_iUnion₂.mpr ⟨i, hi, subset_closure hy⟩⟩
  have hK_anti : ∀ x, Antitone (fun m ↦ K m x) := fun x ↦ antitone_nat_of_succ_le fun m y hy ↦ by
    obtain ⟨j, hxj, hyj⟩ := mem_iUnion₂.mp hy
    exact mem_iUnion₂.mpr ⟨r m j, hCref m j (subset_closure hxj),
      subset_closure (hDref m j hyj)⟩
  have hK_diam : ∀ m x y₁ y₂, y₁ ∈ K m x → y₂ ∈ K m x → dist y₁ y₂ ≤ 2 / (m + 1 : ℝ) := by
    intro m x y₁ y₂ hy₁ hy₂
    obtain ⟨i₁, hxi₁, hyi₁⟩ := mem_iUnion₂.mp hy₁
    obtain ⟨i₂, hxi₂, hyi₂⟩ := mem_iUnion₂.mp hy₂
    have hadj := ((C m).inter_nonempty i₁ i₂).mp ⟨x, hxi₁, hxi₂⟩
    obtain ⟨z, hz₁, hz₂⟩ := ((D m).inter_nonempty (finCongr (hlen m) i₁)
      (finCongr (hlen m) i₂)).mpr hadj
    have h1 := dist_le_of_mem_closure_hasMesh (hDmesh m _) hyi₁ hz₁
    have h2 := dist_le_of_mem_closure_hasMesh (hDmesh m _) hyi₂ hz₂
    rw [dist_comm] at h2
    have h2m : (1 : ℝ) / (m + 1 : ℝ) + 1 / (m + 1 : ℝ) = 2 / (m + 1 : ℝ) := by ring
    linarith [dist_triangle y₁ z y₂]
  have hex : ∀ x : Y, ∃ y : Z, ∀ m : ℕ, y ∈ K m x := fun x ↦ by
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun m ↦ K m x) (fun m ↦ hK_anti x (Nat.le_succ m)) (fun m ↦ hK_nonempty m x)
      (hK_closed 0 x).isCompact (fun m ↦ hK_closed m x)
    exact ⟨y, mem_iInter.mp hy⟩
  choose f hf using hex
  have huniq : ∀ x y, (∀ m, y ∈ K m x) → y = f x := by
    intro x y hy
    apply eq_of_dist_eq_zero
    by_contra hne
    have hpos : 0 < dist y (f x) := lt_of_le_of_ne dist_nonneg (Ne.symm hne)
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (half_pos hpos)
    have hle := hK_diam m x y (f x) (hy m) (hf x m)
    have h2m : (2 : ℝ) / (m + 1 : ℝ) = 2 * (1 / (m + 1 : ℝ)) := by ring
    linarith
  have hcont : Continuous f := by
    rw [Metric.continuous_iff]
    intro x₀ ε hε
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (show (0 : ℝ) < ε / 4 by linarith)
    obtain ⟨i, hxi⟩ := (C m).exists_mem x₀
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp ((C m).isOpen_link i) x₀ hxi
    refine ⟨δ, hδ, fun x hx ↦ ?_⟩
    have hxi' : x ∈ (C m).link i := hball hx
    obtain ⟨i₀, hxi₀, hfi₀⟩ := mem_iUnion₂.mp (hf x₀ m)
    obtain ⟨i₁, hxi₁, hfi₁⟩ := mem_iUnion₂.mp (hf x m)
    have hadj0 := ((C m).inter_nonempty i i₀).mp ⟨x₀, hxi, hxi₀⟩
    have hadj1 := ((C m).inter_nonempty i i₁).mp ⟨x, hxi', hxi₁⟩
    obtain ⟨z₀, hz₀i, hz₀0⟩ := ((D m).inter_nonempty (finCongr (hlen m) i)
      (finCongr (hlen m) i₀)).mpr hadj0
    obtain ⟨z₁, hz₁i, hz₁1⟩ := ((D m).inter_nonempty (finCongr (hlen m) i)
      (finCongr (hlen m) i₁)).mpr hadj1
    have hd0 := dist_le_of_mem_closure_hasMesh (hDmesh m _) hfi₀ hz₀0
    have hd1 := dist_le_of_mem_closure_hasMesh (hDmesh m _) hfi₁ hz₁1
    have hdz := hDmesh m (finCongr (hlen m) i) z₁ hz₁i z₀ hz₀i
    have htri1 := dist_triangle (f x) z₁ (f x₀)
    have htri2 := dist_triangle z₁ z₀ (f x₀)
    rw [dist_comm] at hd0
    linarith
  exact ⟨f, hcont, fun m x ↦ hf x m, huniq⟩

private theorem match_chains {Y Z : Type*} [MetricSpace Y] [CompactSpace Y]
    [MetricSpace Z] [CompactSpace Z]
    (C : ℕ → TautCoverChain Y) (D : ℕ → TautCoverChain Z)
    (hlen : ∀ m, (C m).length = (D m).length)
    (hCmesh : ∀ m, (C m).HasMesh (1 / (m + 1 : ℝ)))
    (hDmesh : ∀ m, (D m).HasMesh (1 / (m + 1 : ℝ)))
    (r : ∀ m, Fin (C (m + 1)).length → Fin (C m).length)
    (hCref : ∀ m (j : Fin (C (m + 1)).length),
      closure ((C (m + 1)).link j) ⊆ (C m).link (r m j))
    (hDref : ∀ m (j : Fin (C (m + 1)).length),
      closure ((D (m + 1)).link (finCongr (hlen (m + 1)) j)) ⊆
        (D m).link (finCongr (hlen m) (r m j)))
    {p q : Y} {p' q' : Z}
    (hp : ∀ m (s : Fin (C m).length), p ∈ (C m).link s → s.val = 0)
    (hq : ∀ m (s : Fin (C m).length), q ∈ (C m).link s → s.val = (C m).length - 1)
    (hp' : ∀ m (s : Fin (D m).length), p' ∈ (D m).link s → s.val = 0)
    (hq' : ∀ m (s : Fin (D m).length), q' ∈ (D m).link s → s.val = (D m).length - 1) :
    ∃ h : Y ≃ₜ Z, h p = p' ∧ h q = q' := by
  obtain ⟨f, hf_cont, hf_mem, hf_uniq⟩ :=
    map_chains C D hlen hDmesh r hCref hDref
  let r' : ∀ m, Fin (D (m + 1)).length → Fin (D m).length :=
    fun m j ↦ finCongr (hlen m) (r m (finCongr (hlen (m + 1)).symm j))
  have hDref' : ∀ m (j : Fin (D (m + 1)).length),
      closure ((D (m + 1)).link j) ⊆ (D m).link (r' m j) := fun m j ↦ by
    have h := hDref m (finCongr (hlen (m + 1)).symm j)
    simpa [r'] using h
  have hCref' : ∀ m (j : Fin (D (m + 1)).length),
      closure ((C (m + 1)).link (finCongr (hlen (m + 1)).symm j)) ⊆
        (C m).link (finCongr (hlen m).symm (r' m j)) := fun m j ↦ by
    have h := hCref m (finCongr (hlen (m + 1)).symm j)
    simpa [r'] using h
  obtain ⟨g, hg_cont, hg_mem, hg_uniq⟩ :=
    map_chains D C (fun m ↦ (hlen m).symm) hCmesh r' hDref' hCref'
  have hgf : ∀ x, g (f x) = x := fun x ↦ by
    symm
    apply hg_uniq (f x) x
    intro m
    obtain ⟨j, hxj, hfj⟩ := mem_iUnion₂.mp (hf_mem (m + 1) x)
    refine mem_iUnion₂.mpr ⟨finCongr (hlen m) (r m j), hDref m j hfj, ?_⟩
    simpa using subset_closure (hCref m j (subset_closure hxj))
  have hfg : ∀ y, f (g y) = y := fun y ↦ by
    symm
    apply hf_uniq (g y) y
    intro m
    obtain ⟨j, hyj, hgj⟩ := mem_iUnion₂.mp (hg_mem (m + 1) y)
    refine mem_iUnion₂.mpr ⟨finCongr (hlen m).symm (r' m j), hCref' m j hgj, ?_⟩
    simpa using subset_closure (hDref' m j (subset_closure hyj))
  let h : Y ≃ₜ Z :=
    { toFun := f
      invFun := g
      left_inv := hgf
      right_inv := hfg
      continuous_toFun := hf_cont
      continuous_invFun := hg_cont }
  refine ⟨h, ?_, ?_⟩
  · symm
    apply hf_uniq p p'
    intro m
    obtain ⟨s, hs⟩ := (C m).exists_mem p
    obtain ⟨t, ht⟩ := (D m).exists_mem p'
    have hst : finCongr (hlen m) s = t := Fin.ext (by
      change s.val = t.val; rw [hp m s hs, hp' m t ht])
    exact mem_iUnion₂.mpr ⟨s, hs, hst ▸ subset_closure ht⟩
  · symm
    apply hf_uniq q q'
    intro m
    obtain ⟨s, hs⟩ := (C m).exists_mem q
    obtain ⟨t, ht⟩ := (D m).exists_mem q'
    have hst : finCongr (hlen m) s = t := Fin.ext (by
      change s.val = t.val; rw [hq m s hs, hq' m t ht, hlen m])
    exact mem_iUnion₂.mpr ⟨s, hs, hst ▸ subset_closure ht⟩

/-- Data carried at stage `m` of the back-and-forth construction between `(p, q)` and `(p', q')`. -/
private structure Stage (p q : X) (p' q' : PseudoArcConstruction.Space) (m : ℕ) where
  C : TautCoverChain X
  D : TautCoverChain PseudoArcConstruction.Space
  len_ge : 2 ≤ C.length
  len_eq : C.length = D.length
  C_mesh : C.HasMesh (1 / (m + 1 : ℝ))
  D_mesh : D.HasMesh (1 / (m + 1 : ℝ))
  p_excl : ∀ s : Fin C.length, p ∈ C.link s → s.val = 0
  q_excl : ∀ s : Fin C.length, q ∈ C.link s → s.val = C.length - 1
  p'_excl : ∀ s : Fin D.length, p' ∈ D.link s → s.val = 0
  q'_excl : ∀ s : Fin D.length, q' ∈ D.link s → s.val = D.length - 1

/-- Base stage (`m = 0`) of the back-and-forth construction: equalize lengths of two mesh-`< 1`
endpoint chains by monotone subdivision. -/
private theorem initial (hNest : HasNestedSubcontinua X)
    (hch : IsChainableContinuum X) {p q : X} {p' q' : PseudoArcConstruction.Space}
    (hpq : q ∉ composant p) (hp'q' : q' ∉ composant p') :
    Nonempty (Stage p q p' q' 0) := by
  obtain ⟨C0, hC02, hC0m, hC0p, hC0q⟩ :=
    endpoints hNest hch hpq (by norm_num : (0 : ℝ) < 1)
  obtain ⟨D0, hD02, hD0m, hD0p, hD0q⟩ :=
    exists_tautCoverChain_endpoints hp'q' (by norm_num : (0 : ℝ) < 1)
  let M := max C0.length D0.length
  have hM2 : 2 ≤ M := le_trans hC02 (le_max_left _ _)
  let sC : Fin M → Fin C0.length := fun i ↦ ⟨min i.val (C0.length - 1), by omega⟩
  have hsC_mono : Monotone sC := fun a b hab ↦ by
    change min a.val (C0.length - 1) ≤ min b.val (C0.length - 1)
    have : a.val ≤ b.val := hab; omega
  have hsC_walk : IsWalk sC := fun i hi ↦ by dsimp [sC]; omega
  obtain ⟨C, hClen, hCp, hCq, hCsub⟩ := C0.exists_monotone_subdivision hC02 hC0p hC0q hM2 sC
    hsC_mono hsC_walk (by simp [sC]) (by dsimp [sC]; omega)
  let sD : Fin M → Fin D0.length := fun i ↦ ⟨min i.val (D0.length - 1), by omega⟩
  have hsD_mono : Monotone sD := fun a b hab ↦ by
    change min a.val (D0.length - 1) ≤ min b.val (D0.length - 1)
    have : a.val ≤ b.val := hab; omega
  have hsD_walk : IsWalk sD := fun i hi ↦ by dsimp [sD]; omega
  obtain ⟨D, hDlen, hDp, hDq, hDsub⟩ := D0.exists_monotone_subdivision hD02 hD0p hD0q hM2 sD
    hsD_mono hsD_walk (by simp [sD]) (by dsimp [sD]; omega)
  refine ⟨⟨C, D, by omega, by omega, ?_, ?_, hCp, hCq, hDp, hDq⟩⟩
  · intro i x hx y hy
    have h1 := hC0m _ x (hCsub i (subset_closure hx)) y (hCsub i (subset_closure hy))
    simpa using h1
  · intro i x hx y hy
    have h1 := hD0m _ x (hDsub i (subset_closure hx)) y (hDsub i (subset_closure hy))
    simpa using h1

/-- Inductive step (`m → m + 1`) of the back-and-forth construction: refine `C`, realize in `D`,
then refine `D'`, realize in `C'`. -/
private theorem step_exists (hNest : HasNestedSubcontinua X)
    (hch : IsChainableContinuum X) {p q : X} {p' q' : PseudoArcConstruction.Space}
    (hpq : q ∉ composant p) (hp'q' : q' ∉ composant p') {m : ℕ}
    (S : Stage p q p' q' m) :
    ∃ (S' : Stage p q p' q' (m + 1))
      (r : Fin S'.C.length → Fin S.C.length),
      (∀ j : Fin S'.C.length, closure (S'.C.link j) ⊆ S.C.link (r j)) ∧
      (∀ j : Fin S'.C.length,
        closure (S'.D.link (finCongr S'.len_eq j)) ⊆
          S.D.link (finCongr S.len_eq (r j))) := by
  have hchain_pq : ∀ ε > 0, ∃ E : TautCoverChain X, E.HasMesh ε ∧
      (∀ s : Fin E.length, p ∈ E.link s → s.val = 0) ∧
      (∀ s : Fin E.length, q ∈ E.link s → s.val = E.length - 1) := fun ε hε ↦ by
    obtain ⟨E, _, h1, h2, h3⟩ := endpoints hNest hch hpq hε; exact ⟨E, h1, h2, h3⟩
  have hchain_p'q' : ∀ ε > 0, ∃ E : TautCoverChain PseudoArcConstruction.Space, E.HasMesh ε ∧
      (∀ s : Fin E.length, p' ∈ E.link s → s.val = 0) ∧
      (∀ s : Fin E.length, q' ∈ E.link s → s.val = E.length - 1) := fun ε hε ↦ by
    obtain ⟨E, _, h1, h2, h3⟩ := exists_tautCoverChain_endpoints hp'q' hε; exact ⟨E, h1, h2, h3⟩
  let μ : ℝ := 1 / ((m + 1 : ℕ) + 1 : ℝ)
  have hμ : 0 < μ := by dsimp [μ]; positivity
  -- Half-step 1: refine S.C to C' of mesh < min μ δ_C, realize pattern in S.D to get D'.
  obtain ⟨δC, hδC, hrefC⟩ := S.C.exists_fine_refinement_walk
  obtain ⟨C', hC'2, hC'm, hC'p, hC'q⟩ :=
    endpoints hNest hch hpq (lt_min hμ hδC)
  have hC'm_μ : C'.HasMesh μ := fun i x hx y hy ↦ (hC'm i x hx y hy).trans_le (min_le_left _ _)
  have hC'm_δ : C'.HasMesh δC := fun i x hx y hy ↦ (hC'm i x hx y hy).trans_le (min_le_right _ _)
  obtain ⟨r₁, hr₁_walk, hr₁_sub, hr₁_uniq⟩ := hrefC C' hC'm_δ
  have hr₁_0 : (r₁ ⟨0, by omega⟩).val = 0 := by
    obtain ⟨s, hs⟩ := C'.exists_mem p
    have hs0 : s = ⟨0, by omega⟩ := Fin.ext (hC'p s hs)
    have h0 := hr₁_uniq p s ⟨0, by have := S.len_ge; omega⟩ hs
      (fun t ht ↦ Fin.ext (S.p_excl t ht))
    rw [← hs0, h0]
  have hr₁_last : (r₁ ⟨C'.length - 1, by omega⟩).val = S.C.length - 1 := by
    obtain ⟨s, hs⟩ := C'.exists_mem q
    have hsl : s = ⟨C'.length - 1, by omega⟩ := Fin.ext (hC'q s hs)
    have hl := hr₁_uniq q s ⟨S.C.length - 1, by have := S.len_ge; omega⟩ hs
      (fun t ht ↦ Fin.ext (S.q_excl t ht))
    rw [← hsl, hl]
  let r₁D : Fin C'.length → Fin S.D.length := fun j ↦ finCongr S.len_eq (r₁ j)
  obtain ⟨D', hD'len, hD'p', hD'q', hD'sub⟩ :=
    TautCoverChain.exists_pattern_realization PseudoArcConstruction.hasNestedSubcontinua hchain_p'q'
      (C'.length - S.D.length) S.D (by have := S.len_ge; have := S.len_eq; omega)
      S.p'_excl S.q'_excl hC'2 r₁D rfl hr₁_walk hr₁_0 (by
        change (r₁ ⟨C'.length - 1, by omega⟩).val = S.D.length - 1
        rw [hr₁_last, S.len_eq])
  -- Half-step 2: refine D' to D'' of mesh < min μ δ_D', realize pattern in C' to get C''.
  obtain ⟨δD', hδD', hrefD'⟩ := D'.exists_fine_refinement_walk
  obtain ⟨D'', hD''2, hD''m, hD''p', hD''q'⟩ :=
    exists_tautCoverChain_endpoints hp'q' (lt_min hμ hδD')
  have hD''m_μ : D''.HasMesh μ := fun i x hx y hy ↦ (hD''m i x hx y hy).trans_le (min_le_left _ _)
  have hD''m_δ : D''.HasMesh δD' := fun i x hx y hy ↦
    (hD''m i x hx y hy).trans_le (min_le_right _ _)
  obtain ⟨r₂, hr₂_walk, hr₂_sub, hr₂_uniq⟩ := hrefD' D'' hD''m_δ
  have hr₂_0 : (r₂ ⟨0, by omega⟩).val = 0 := by
    obtain ⟨s, hs⟩ := D''.exists_mem p'
    have hs0 : s = ⟨0, by omega⟩ := Fin.ext (hD''p' s hs)
    have h0 := hr₂_uniq p' s ⟨0, by omega⟩ hs (fun t ht ↦ Fin.ext (hD'p' t ht))
    rw [← hs0, h0]
  have hr₂_last : (r₂ ⟨D''.length - 1, by omega⟩).val = D'.length - 1 := by
    obtain ⟨s, hs⟩ := D''.exists_mem q'
    have hsl : s = ⟨D''.length - 1, by omega⟩ := Fin.ext (hD''q' s hs)
    have hl := hr₂_uniq q' s ⟨D'.length - 1, by omega⟩ hs (fun t ht ↦ Fin.ext (hD'q' t ht))
    rw [← hsl, hl]
  let r₂C : Fin D''.length → Fin C'.length := fun j ↦ finCongr hD'len (r₂ j)
  obtain ⟨C'', hC''len, hC''p, hC''q, hC''sub⟩ :=
    TautCoverChain.exists_pattern_realization hNest hchain_pq
      (D''.length - C'.length) C' hC'2 hC'p hC'q hD''2 r₂C rfl hr₂_walk hr₂_0 (by
        change (r₂ ⟨D''.length - 1, by omega⟩).val = C'.length - 1
        rw [hr₂_last, hD'len])
  have hC''m_μ : C''.HasMesh μ := fun j x hx y hy ↦
    hC'm_μ _ x (hC''sub j (subset_closure hx)) y (hC''sub j (subset_closure hy))
  let S' : Stage p q p' q' (m + 1) :=
    ⟨C'', D'', by omega, hC''len, hC''m_μ, hD''m_μ, hC''p, hC''q, hD''p', hD''q'⟩
  let r : Fin S'.C.length → Fin S.C.length := fun j ↦ r₁ (r₂C (finCongr hC''len j))
  refine ⟨S', r, ?_, ?_⟩
  · intro j
    have hjLt : j.val < C''.length := j.isLt
    have hsub := hC''sub j
    have heq : (⟨j.val, by omega⟩ : Fin D''.length) = finCongr hC''len j := rfl
    exact hsub.trans (subset_closure.trans (heq ▸ hr₁_sub (r₂C ⟨j.val, by omega⟩)))
  · intro j
    have h1 : closure (D''.link (finCongr hC''len j)) ⊆ D'.link (r₂ (finCongr hC''len j)) :=
      hr₂_sub (finCongr hC''len j)
    have hr2lt : (r₂ (finCongr hC''len j)).val < C'.length := by
      have := (r₂ (finCongr hC''len j)).isLt; omega
    have h2 : D'.link (r₂ (finCongr hC''len j)) ⊆
        S.D.link (r₁D ⟨(r₂ (finCongr hC''len j)).val, hr2lt⟩) :=
      subset_closure.trans (hD'sub (r₂ (finCongr hC''len j)))
    have hidx : r₁D ⟨(r₂ (finCongr hC''len j)).val, hr2lt⟩ = finCongr S.len_eq (r j) := by
      apply Fin.ext; rfl
    exact h1.trans (hidx ▸ h2)

private theorem between
    (hNest : HasNestedSubcontinua X)
    (hch : IsChainableContinuum X) {p q : X} {p' q' : PseudoArcConstruction.Space}
    (hpq : q ∉ composant p) (hp'q' : q' ∉ composant p') :
    ∃ h : X ≃ₜ PseudoArcConstruction.Space,
      h p = p' ∧ h q = q' := by
  let S0 : Stage p q p' q' 0 := Classical.choice (initial hNest hch hpq hp'q')
  let step : ∀ m, Stage p q p' q' m → Stage p q p' q' (m + 1) :=
    fun _ S ↦ Classical.choose (step_exists hNest hch hpq hp'q' S)
  let S : ∀ m, Stage p q p' q' m := Nat.rec S0 step
  have hstep : ∀ m, ∃ r : Fin (S (m + 1)).C.length → Fin (S m).C.length,
      (∀ j, closure ((S (m + 1)).C.link j) ⊆ (S m).C.link (r j)) ∧
      (∀ j, closure ((S (m + 1)).D.link (finCongr (S (m + 1)).len_eq j)) ⊆
        (S m).D.link (finCongr (S m).len_eq (r j))) := fun m ↦
    Classical.choose_spec (step_exists hNest hch hpq hp'q' (S m))
  choose r hCref hDref using hstep
  exact match_chains (fun m ↦ (S m).C) (fun m ↦ (S m).D)
    (fun m ↦ (S m).len_eq) (fun m ↦ (S m).C_mesh) (fun m ↦ (S m).D_mesh) r hCref hDref
    (fun m ↦ (S m).p_excl) (fun m ↦ (S m).q_excl) (fun m ↦ (S m).p'_excl) (fun m ↦ (S m).q'_excl)

omit [CompactSpace X] [Nontrivial X] in
private theorem indecomp (h : HasNestedSubcontinua X) : IndecomposableSpace X := by
  intro A B ca pa cb pb hu
  by_contra! hn
  obtain ⟨a, ha⟩ := (ne_univ_iff_exists_notMem _).mp hn.1
  obtain ⟨b, hb⟩ := (ne_univ_iff_exists_notMem _).mp hn.2
  have hcov : univ ⊆ A ∪ B := hu.ge
  have ha' := (hcov (mem_univ a)).resolve_left ha
  have hb' := (hcov (mem_univ b)).resolve_right hb
  obtain ⟨x, _, hx⟩ := isPreconnected_closed_iff.mp isPreconnected_univ
    A B ca.isClosed cb.isClosed hcov ⟨b, mem_univ b, hb'⟩ ⟨a, mem_univ a, ha'⟩
  exact (h A B ca pa cb pb ⟨x, hx⟩).elim (fun h ↦ hb (h hb')) (fun h ↦ ha (h ha'))

omit [ConnectedSpace X] [CompactSpace X] [Nontrivial X] in
/-- Bing's identification of a nondegenerate hereditarily indecomposable chainable
metric continuum with the pseudo-arc. -/
theorem bing (hi : IsHereditarilyIndecomposable X) (hc : IsChainableContinuum X) :
    Nonempty (X ≃ₜ PseudoArcConstruction.Space) := by
  have : CompactSpace X := hi.1.2.1
  have : ConnectedSpace X := hi.1.2.2.1
  have : Nontrivial X := hi.1.1
  have hn := nested_of_hi hi
  obtain ⟨p⟩ := (inferInstance : Nonempty X)
  obtain ⟨q, hq⟩ := (ne_univ_iff_exists_notMem _).mp ((indecomp hn).composant_ne_univ p)
  obtain ⟨p'⟩ := (inferInstance : Nonempty PseudoArcConstruction.Space)
  obtain ⟨q', hq'⟩ :=
    (ne_univ_iff_exists_notMem _).mp (pseudoArc_indecomposable.composant_ne_univ p')
  obtain ⟨e, _, _⟩ := between hn hc hq hq'
  exact ⟨e⟩

end

end TopologyByExample.OpenProblems.TierS.Op0088
