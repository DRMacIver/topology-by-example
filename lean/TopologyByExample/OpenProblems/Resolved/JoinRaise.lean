/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClosedUnions
public import TopologyByExample.OpenProblems.Resolved.NbhdExtensor
public import TopologyByExample.OpenProblems.Resolved.JoinCoord
import TopologyByExample.OpenProblems.Resolved.Splits
import Mathlib.Tactic

/-!
# Absolute extensors and joins in finite-dimensional compacta

Let `M` be an absolute extensor for all compact metrizable spaces of dimension at most `j`, and let
`N` be nonempty. Then the join of `N` and `M` is an absolute extensor for all compact metrizable
spaces of dimension at most `j + 1`. Indeed a partial map to `N` extends to the complement of a
closed set of dimension at most `j`, and a partial map to the join is homotopic to one with
parameter one on this set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.JoinRaise

open QagtPartQ1 ClosedUnions NbhdExtensor JoinCoord

/-- The space `M` is an absolute extensor for the compact metrizable spaces of dimension less than
`j`. -/
@[expose] def Ext (j : ℕ) (M : Type) [TopologicalSpace M] : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X],
    Cut j (univ : Set X) → IsAbsExtensor X M

variable {X M N : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]
  [TopologicalSpace M] [TopologicalSpace N]

/-- The homotopy extension property. -/
theorem exists_extension_of_homotopy (hM : NbhdExt M) {F : Set X} (hF : IsClosed F)
    {H : X × I → M} (hH : ContinuousOn H (F ×ˢ univ)) {G : X → M} (hG : Continuous G)
    (h1 : ∀ x ∈ F, H (x, 1) = G x) : ∃ G' : X → M, Continuous G' ∧ ∀ x ∈ F, G' x = H (x, 0) := by
  classical
  let f : X × I → M := fun p ↦ if p.2 = 1 then G p.1 else H p
  have hfF : EqOn f H (F ×ˢ univ) := fun p hp ↦ by
    by_cases h : p.2 = 1
    · obtain ⟨x, t⟩ := p
      obtain rfl : t = 1 := h
      exact (ite_eq_left rfl).trans (h1 x hp.1).symm
    · exact ite_eq_right h
  have hf1 : EqOn f (fun p ↦ G p.1) (univ ×ˢ {1}) := fun p hp ↦ ite_eq_left hp.2
  have hA1 : IsClosed (F ×ˢ univ : Set (X × I)) := hF.prod isClosed_univ
  have hA2 : IsClosed (univ ×ˢ {1} : Set (X × I)) := isClosed_univ.prod isClosed_singleton
  obtain ⟨U, g, hU, hAU, hg, hgf⟩ := hM _ _ f (hA1.union hA2)
    ((hH.congr hfF).union_of_isClosed ((hG.comp continuous_fst).continuousOn.congr hf1) hA1 hA2)
  let O : Set X := {x | ∀ t, (x, t) ∈ U}
  have hO : IsOpen O := by
    have : O = (Prod.fst '' Uᶜ)ᶜ := by
      ext x
      simp [O]
    rw [this]
    exact (isCompact_univ.image_of_continuousOn continuousOn_id |>.isClosed |>.inter
      hU.isClosed_compl |>.isCompact.image continuous_fst |>.isClosed |> fun h ↦ by
        simpa using h.isOpen_compl)
  have hFO : F ⊆ O := fun x hx t ↦ hAU (Or.inl ⟨hx, mem_univ t⟩)
  obtain ⟨u, hu0, hu1, hu⟩ := exists_continuous_zero_one_of_isClosed hF hO.isClosed_compl
    (disjoint_left.2 fun x hx hx' ↦ hx' (hFO hx))
  let v : X → I := fun x ↦ ⟨u x, hu x⟩
  have hv : Continuous v := u.continuous.subtype_mk _
  refine ⟨fun x ↦ g (x, v x), hg.comp_continuous (continuous_id.prodMk hv) fun x ↦ ?_,
    fun x hx ↦ ?_⟩
  · by_cases hx : x ∈ O
    · exact hx _
    · refine hAU (Or.inr ⟨mem_univ _, Subtype.ext (hu1 hx)⟩)
  · have h0 : v x = 0 := Subtype.ext (hu0 hx)
    change g (x, v x) = _
    rw [h0]
    exact (hgf (Or.inl ⟨hx, mem_univ _⟩)).trans (hfF ⟨hx, mem_univ _⟩)

omit [CompactSpace X] in
/-- A partial map extends to the complement of a closed set of smaller dimension. -/
theorem exists_off_partition [Nonempty N] (hN : NbhdExt N) {k : ℕ} (hX : Cut (k + 1) (univ : Set X))
    {F : Set X} (hF : IsClosed F) {φ : X → N} (hφ : ContinuousOn φ F) :
    ∃ (D : Set X) (φ' : X → N), IsClosed D ∧ Cut k D ∧ Disjoint D F ∧ ContinuousOn φ' Dᶜ ∧
      EqOn φ' φ F := by
  classical
  obtain ⟨W, g, hW, hFW, hg, hgf⟩ := hN _ _ φ hF hφ
  obtain ⟨P, Q, hP, hQ, hPQ, hPW, hQF, hD⟩ := hX F Wᶜ hF hW.isClosed_compl
    (disjoint_left.2 fun x hx hx' ↦ hx' (hFW hx))
  have hPQ' : ∀ x, x ∈ P ∨ x ∈ Q := fun x ↦ hPQ (mem_univ x)
  have hPW' : P ⊆ W := fun x hx ↦ not_not.1 (disjoint_left.1 hPW hx)
  rw [univ_inter] at hD
  refine ⟨P ∩ Q, fun x ↦ if x ∈ Q then Classical.arbitrary N else g x, hP.inter hQ, hD,
    hQF.mono_left inter_subset_right, ?_, fun x hx ↦
      (ite_eq_right (disjoint_right.1 hQF hx)).trans (hgf hx)⟩
  have h : (P ∩ Q)ᶜ = Qᶜ ∪ Pᶜ := by rw [compl_inter, union_comm]
  rw [h]
  refine ContinuousOn.union_of_isOpen ?_ ?_ hQ.isOpen_compl hP.isOpen_compl
  · exact (hg.mono fun x hx ↦ hPW' ((hPQ' x).resolve_right hx)).congr fun x hx ↦ ite_eq_right hx
  · exact (continuousOn_const (c := Classical.arbitrary N)).congr fun x hx ↦
      ite_eq_left ((hPQ' x).resolve_left hx)

/-- Nonempty neighbourhood extensors are absolute extensors in dimension zero. -/
theorem ext_one [Nonempty N] (hN : NbhdExt N) : Ext 1 N := by
  intro X _ _ _ hX F hF f hf
  classical
  let φ : X → N := fun x ↦ if hx : x ∈ F then f ⟨x, hx⟩ else Classical.arbitrary N
  have hφ : ∀ x : F, φ x = f x := fun x ↦ dite_eq_left x.property
  obtain ⟨D, g, -, hD, -, hg, hgφ⟩ := exists_off_partition hN hX hF (φ := φ) (by
    rw [continuousOn_iff_continuous_domRestrict]
    convert hf using 1
    exact funext hφ)
  obtain rfl : D = ∅ := hD
  rw [compl_empty, continuousOn_univ] at hg
  exact ⟨g, hg, fun x ↦ (hgφ x.property).trans (hφ x)⟩

theorem Ext.closed {j : ℕ} (h : Ext j M) {D : Set X} (hD : IsClosed D) (hj : Cut j D) :
    IsAbsExtensor D M := by
  have := isCompact_iff_compactSpace.1 hD.isCompact
  exact h D (Splits.cut_preimage (S := univ) hD.isClosedEmbedding_subtypeVal (by
    rwa [image_univ, Subtype.range_coe]))

/-- The parameter one half is stretched to one, and one quarter to zero. -/
noncomputable def stretch (t : I) : I := projIcc 0 1 zero_le_one (4 * (t : ℝ) - 1)

theorem continuous_stretch : Continuous stretch := by
  unfold stretch
  fun_prop

theorem stretch_eq_one {t : I} (h : 1 / 2 ≤ (t : ℝ)) : stretch t = 1 :=
  projIcc_of_right_le _ (by linarith)

theorem stretch_eq_zero {t : I} (h : (t : ℝ) ≤ 1 / 4) : stretch t = 0 :=
  projIcc_of_le_left _ (by linarith)

/-- If each partial map to `N` extends to the complement of a closed set for which `M` is an
absolute extensor, then the join of `N` and `M` is an absolute extensor. -/
theorem isAbsExtensor_join [CompactSpace N] [CompactSpace M] [Nonempty N] [Nonempty M]
    (hN : NbhdExt N) (hM : NbhdExt M)
    (h : ∀ (F : Set X) (φ : X → N), IsClosed F → ContinuousOn φ F → ∃ (D : Set X) (φ' : X → N),
      IsClosed D ∧ IsAbsExtensor D M ∧ Disjoint D F ∧ ContinuousOn φ' Dᶜ ∧ EqOn φ' φ F) :
    IsAbsExtensor X (TopJoin N M) := by
  intro F hF f hf
  classical
  let n₀ := Classical.arbitrary N
  let m₀ := Classical.arbitrary M
  let f' : X → TopJoin N M := fun x ↦ if hx : x ∈ F then f ⟨x, hx⟩ else mk n₀ m₀ 0
  have hf' : ∀ x : F, f' x = f x := fun x ↦ dite_eq_left x.property
  have hfc : ContinuousOn f' F := by
    rw [continuousOn_iff_continuous_domRestrict]
    convert hf using 1
    exact funext hf'
  let t : X → I := fun x ↦ par (f' x)
  let φ : X → N := fun x ↦ left n₀ (f' x)
  let ψ : X → M := fun x ↦ right m₀ (f' x)
  have ht : ContinuousOn t F := continuous_par.comp_continuousOn hfc
  have hφ : ContinuousOn φ (F ∩ {x | t x ≠ 1}) :=
    (continuousOn_left n₀).comp (hfc.mono inter_subset_left) fun x hx ↦ hx.2
  have hψ : ContinuousOn ψ (F ∩ {x | t x ≠ 0}) :=
    (continuousOn_right m₀).comp (hfc.mono inter_subset_left) fun x hx ↦ hx.2
  have hcl : ∀ s : Set ℝ, IsClosed s → IsClosed (F ∩ {x | (t x : ℝ) ∈ s}) := fun s hs ↦
    (continuous_subtypeVal.comp_continuousOn ht).preimage_isClosed_of_isClosed hF hs
  have hφ₀ : ContinuousOn φ (F ∩ {x | (t x : ℝ) ∈ Iic (1 / 2)}) :=
    hφ.mono fun x hx ↦ ⟨hx.1, fun h1 ↦ by
      have h2 : (t x : ℝ) ≤ 1 / 2 := hx.2
      rw [h1] at h2
      norm_num at h2⟩
  obtain ⟨D, φ', hD, hDM, hDF, hφ', hφφ⟩ := h _ φ (hcl _ isClosed_Iic) hφ₀
  have hDt : ∀ x ∈ D, x ∈ F → 1 / 2 < (t x : ℝ) := fun x hx hxF ↦
    not_le.1 fun h ↦ disjoint_left.1 hDF hx ⟨hxF, h⟩
  have h0 : ∀ x, 1 / 4 ≤ (t x : ℝ) → t x ≠ 0 := fun x hx h ↦ by
    rw [h] at hx
    norm_num at hx
  -- the second coordinate
  let F₁ := F ∩ {x | (t x : ℝ) ∈ Ici (1 / 4)}
  have hF₁ : IsClosed F₁ := hcl _ isClosed_Ici
  have hψF₁ : ContinuousOn ψ F₁ := hψ.mono fun x hx ↦ ⟨hx.1, h0 x hx.2⟩
  obtain ⟨g, hg, hgψ⟩ := hDM (Subtype.val ⁻¹' F₁)
    (hF₁.preimage continuous_subtypeVal) (fun x ↦ ψ x.val.val)
    (hψF₁.comp_continuous (continuous_subtypeVal.comp continuous_subtypeVal) fun x ↦ x.property)
  let ψ₁ : X → M := fun x ↦ if hx : x ∈ D then g ⟨x, hx⟩ else ψ x
  have hψ₁D : ∀ x : D, ψ₁ x = g x := fun x ↦ dite_eq_left x.property
  have hψ₁F : EqOn ψ₁ ψ F₁ := fun x hx ↦ by
    by_cases hxD : x ∈ D
    · exact (hψ₁D ⟨x, hxD⟩).trans (hgψ ⟨⟨x, hxD⟩, hx⟩)
    · exact dite_eq_right hxD
  obtain ⟨O, ψ', hO, hDO, hψ', hψψ⟩ := hM _ _ ψ₁ (hD.union hF₁)
    (ContinuousOn.union_of_isClosed (by
      rw [continuousOn_iff_continuous_domRestrict]
      convert hg using 1
      exact funext hψ₁D) (hψF₁.congr hψ₁F) hD hF₁)
  -- the parameter
  let T₀ : X → I := fun x ↦ if x ∈ D then 1 else if x ∈ F then stretch (t x) else 0
  have hT₀D : ∀ x ∈ D, T₀ x = 1 := fun x hx ↦ ite_eq_left hx
  have hT₀F : ∀ x ∈ F, T₀ x = stretch (t x) := fun x hx ↦ by
    by_cases hxD : x ∈ D
    · rw [hT₀D x hxD, stretch_eq_one (hDt x hxD hx).le]
    · exact (ite_eq_right hxD).trans (ite_eq_left hx)
  have hT₀O : ∀ x ∈ Oᶜ, T₀ x = 0 := fun x hx ↦ by
    have hxD : x ∉ D := fun h ↦ hx (hDO (Or.inl h))
    by_cases hxF : x ∈ F
    · rw [hT₀F x hxF, stretch_eq_zero (not_lt.1 fun h ↦ hx (hDO (Or.inr ⟨hxF, h.le⟩)))]
    · exact (ite_eq_right hxD).trans (ite_eq_right hxF)
  obtain ⟨T, hT, hTT⟩ := exists_interval_extension ((hD.union hF).union hO.isClosed_compl)
    (t := T₀) (((continuousOn_const.congr hT₀D).union_of_isClosed
      ((continuous_stretch.comp_continuousOn ht).congr hT₀F) hD hF).union_of_isClosed
      (continuousOn_const.congr hT₀O) (hD.union hF) hO.isClosed_compl)
  let G : X → TopJoin N M := fun x ↦ mk (φ' x) (ψ' x) (T x)
  have hG : Continuous G := by
    rw [← continuousOn_univ]
    refine continuousOn_mk hT.continuousOn (fun x _ hx ↦ ?_) fun x _ hx ↦ ?_
    · have hxD : x ∈ Dᶜ := fun h ↦ hx ((hTT (Or.inl (Or.inl h))).trans (hT₀D x h))
      exact (hφ'.continuousAt (hD.isOpen_compl.mem_nhds hxD)).continuousWithinAt
    · have hxO : x ∈ O := not_not.1 fun h ↦ hx ((hTT (Or.inr h)).trans (hT₀O x h))
      exact (hψ'.continuousAt (hO.mem_nhds hxO)).continuousWithinAt
  -- the homotopy
  let H : X × I → TopJoin N M := fun p ↦ mk (φ p.1) (ψ p.1)
    (projIcc 0 1 zero_le_one ((1 - p.2 : ℝ) * t p.1 + p.2 * stretch (t p.1)))
  have key : ∀ p : X × I, (t p.1 = 1 → projIcc (0 : ℝ) 1 zero_le_one
      ((1 - p.2 : ℝ) * t p.1 + p.2 * stretch (t p.1)) = 1) ∧
      (t p.1 = 0 → projIcc (0 : ℝ) 1 zero_le_one
      ((1 - p.2 : ℝ) * t p.1 + p.2 * stretch (t p.1)) = 0) := fun p ↦ by
    constructor <;> intro h
    · rw [h, stretch_eq_one (by norm_num)]
      exact projIcc_of_right_le _ (by simp)
    · rw [h, stretch_eq_zero (by norm_num)]
      exact projIcc_of_le_left _ (by simp)
  have ht' : ContinuousOn (fun p : X × I ↦ t p.1) (F ×ˢ univ) :=
    ht.comp continuousOn_fst fun p hp ↦ hp.1
  have hH : ContinuousOn H (F ×ˢ univ) := by
    refine continuousOn_mk ?_ (fun p hp hne ↦ ?_) fun p hp hne ↦ ?_
    · refine continuous_projIcc.comp_continuousOn ?_
      have h2 := continuous_subtypeVal.comp_continuousOn ht'
      have h3 := continuous_subtypeVal.comp_continuousOn (continuous_stretch.comp_continuousOn ht')
      have h4 : ContinuousOn (fun p : X × I ↦ (p.2 : ℝ)) (F ×ˢ univ) := by fun_prop
      exact ((continuousOn_const.sub h4).mul h2).add (h4.mul h3)
    · have h5 : t p.1 ≠ 1 := fun h ↦ hne ((key p).1 h)
      have h6 := hφ p.1 ⟨hp.1, h5⟩
      have h7 : ContinuousWithinAt φ F p.1 := h6.mono_of_mem_nhdsWithin
        (Filter.inter_mem self_mem_nhdsWithin
          ((ht p.1 hp.1).eventually (isOpen_ne.mem_nhds h5)))
      exact h7.comp continuousWithinAt_fst fun p hp ↦ hp.1
    · have h5 : t p.1 ≠ 0 := fun h ↦ hne ((key p).2 h)
      have h6 := hψ p.1 ⟨hp.1, h5⟩
      have h7 : ContinuousWithinAt ψ F p.1 := h6.mono_of_mem_nhdsWithin
        (Filter.inter_mem self_mem_nhdsWithin
          ((ht p.1 hp.1).eventually (isOpen_ne.mem_nhds h5)))
      exact h7.comp continuousWithinAt_fst fun p hp ↦ hp.1
  have : Nonempty (TopJoin N M) := ⟨mk n₀ m₀ 0⟩
  obtain ⟨G', hG', hGH⟩ := exists_extension_of_homotopy (nbhdExt_join hN hM) hF hH hG
    fun x hx ↦ by
      have h2 : T x = stretch (t x) := (hTT (Or.inl (Or.inr hx))).trans (hT₀F x hx)
      have h3 : projIcc (0 : ℝ) 1 zero_le_one
          ((1 - (1 : I) : ℝ) * t x + (1 : I) * stretch (t x)) = stretch (t x) := by
        simp
      change mk (φ x) (ψ x) _ = mk (φ' x) (ψ' x) (T x)
      rw [h3, h2]
      have h4 : (t x : ℝ) ≤ 1 / 2 → φ' x = φ x := fun h ↦ hφφ ⟨hx, h⟩
      have h5 : 1 / 4 ≤ (t x : ℝ) → ψ' x = ψ x := fun h ↦
        (hψψ (Or.inr ⟨hx, h⟩)).trans (hψ₁F ⟨hx, h⟩)
      rcases le_total (t x : ℝ) (1 / 4) with h | h
      · rw [h4 (h.trans (by norm_num)), stretch_eq_zero h]
        exact mk_zero _ _ _
      · rw [h5 h]
        rcases le_total (t x : ℝ) (1 / 2) with h' | h'
        · rw [h4 h']
        · rw [stretch_eq_one h']
          exact mk_one _ _ _
  refine ⟨G', hG', fun x ↦ (hGH x x.property).trans ?_⟩
  rw [← hf' x]
  have h3 : projIcc (0 : ℝ) 1 zero_le_one
      ((1 - (0 : I) : ℝ) * t x + (0 : I) * stretch (t x)) = t x := by simp
  change mk (φ x) (ψ x) _ = _
  rw [h3]
  exact mk_left_right n₀ m₀ (f' x)

/-- Joining with a nonempty space raises the dimension by one. -/
theorem Ext.join [CompactSpace N] [CompactSpace M] [Nonempty N] [Nonempty M] (hN : NbhdExt N)
    (hM : NbhdExt M) {j : ℕ} (h : Ext j M) : Ext (j + 1) (TopJoin N M) := by
  intro X _ _ _ hX
  refine isAbsExtensor_join hN hM fun F φ hF hφ ↦ ?_
  obtain ⟨D, φ', hD, hDj, h1, h2, h3⟩ := exists_off_partition hN hX hF hφ
  exact ⟨D, φ', hD, h.closed hD hDj, h1, h2, h3⟩

end TopologyByExample.OpenProblems.Resolved.JoinRaise
