/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SymmetricCharts
import all TopologyByExample.Theorems.DendriteContraction
import TopologyByExample.Theorems.PathToArc
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Tactic

/-!
# Recognition of rays

Let `Z` be a connected and locally path connected separable metrizable space in which every arc
through a point is a neighbourhood of the point. If some point `y` of `Z` is not an inner point of
an arc, then `Z` has a dense open subset homeomorphic to `[0, ∞)` (`exists_ray`): any two arcs from
`y` are comparable, and a function which increases along these arcs embeds `Z` in the line.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {Z : Type} [TopologicalSpace Z]

/-- The point is not an inner point of an arc. -/
@[expose] public def IsEnd (y : Z) : Prop :=
  ∀ J : ℝ → Z, Continuous J → Function.Injective J → J 0 ≠ y

/-- An injective parametrization of an open interval can be extended to the line. -/
public theorem exists_line_of_injOn {f : ℝ → Z} {a b t : ℝ} (ht : t ∈ Ioo a b)
    (hf : ContinuousOn f (Ioo a b)) (hi : InjOn f (Ioo a b)) :
    ∃ J : ℝ → Z, Continuous J ∧ Function.Injective J ∧ J 0 = f t ∧ range J ⊆ f '' Ioo a b := by
  obtain ⟨g, hg, hgi, hg0, hgr⟩ := exists_shrink (g := fun s : ℝ ↦ s) continuous_id
    (fun _ _ h ↦ h) t (isOpen_Ioo.mem_nhds ht)
  have h1 : ∀ s, g s ∈ Ioo a b := fun s ↦ (hgr (mem_range_self s)).2
  refine ⟨f ∘ g, hf.comp_continuous hg h1, fun s s' h ↦ hgi (hi (h1 s) (h1 s') h),
    congrArg f hg0, ?_⟩
  rintro _ ⟨s, rfl⟩
  exact ⟨g s, h1 s, rfl⟩

/-- A simple closed curve is open, so it does not meet the set of the ends. -/
theorem noSimpleClosedCurve_of_isEnd [T2Space Z] [PreconnectedSpace Z]
    (ho : ∀ z : Z, Ordinary z) {y : Z} (hy : IsEnd y) : NoSimpleClosedCurve Z := by
  intro e he
  have key : ∀ c : Circle, ∃ J : ℝ → Z, Continuous J ∧ Function.Injective J ∧ J 0 = e c ∧
      range J ⊆ range e := by
    intro c
    obtain ⟨J, h1, h2, h3, h4⟩ := exists_line_of_injOn (f := fun t : ℝ ↦ e (c * Circle.exp t))
      (a := -1) (b := 1) (t := 0) (by norm_num) (by fun_prop) (by
        intro s hs t ht h
        have h1 := mul_left_cancel (he h)
        have hπ : 3 < Real.pi := Real.pi_gt_three
        rw [← Circle.arg_exp (x := s) (by linarith [hs.1]) (by linarith [hs.2]), h1,
          Circle.arg_exp (x := t) (by linarith [ht.1]) (by linarith [ht.2])])
    refine ⟨J, h1, h2, by simpa using h3, h4.trans ?_⟩
    rintro _ ⟨t, -, rfl⟩
    exact mem_range_self _
  have h1 : IsOpen (range e) := isOpen_iff_mem_nhds.2 (by
    rintro _ ⟨c, rfl⟩
    obtain ⟨J, hJ, hJi, hJ0, hJr⟩ := key c
    exact mem_of_superset (ho _ J hJ hJi hJ0) hJr)
  have h2 : range e = univ :=
    IsClopen.eq_univ ⟨(isCompact_range e.continuous).isClosed, h1⟩ (range_nonempty e)
  obtain ⟨c, rfl⟩ : y ∈ range e := h2 ▸ mem_univ y
  obtain ⟨J, hJ, hJi, hJ0, -⟩ := key c
  exact hy J hJ hJi hJ0

/-- Two arcs from an end are comparable. -/
theorem comparable [T2Space Z] [LocallyPathConnectedSpace Z] [InjectivelyPathConnectedSpace Z]
    (hZ : NoSimpleClosedCurve Z) (ho : ∀ z : Z, Ordinary z) {y : Z} (hy : IsEnd y) (x x' : Z) :
    x ∈ arcHull y x' ∨ x' ∈ arcHull y x := by
  by_cases hxy : x = y
  · exact Or.inl (hxy ▸ left_mem_arcHull _ _)
  by_cases hxy' : x' = y
  · exact Or.inr (hxy' ▸ left_mem_arcHull _ _)
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path y x (Ne.symm hxy)
  obtain ⟨p', hp'⟩ := InjectivelyPathConnectedSpace.exists_injective_path y x' (Ne.symm hxy')
  rw [← range_eq_arcHull hZ p hp, ← range_eq_arcHull hZ p' hp']
  -- the last point of the second arc in the first one
  have hC : IsClosed (p' ⁻¹' range p) := (isCompact_range p.continuous).isClosed.preimage
    p'.continuous
  obtain ⟨t', ⟨t, ht⟩, hmax⟩ := hC.isCompact.exists_isGreatest ⟨0, 0, by simp⟩
  by_contra hcon
  push Not at hcon
  have ht1 : t ≠ 1 := by
    rintro rfl
    rw [p.target] at ht
    exact hcon.1 ⟨t', ht.symm⟩
  have ht1' : t' ≠ 1 := by
    rintro rfl
    rw [p'.target] at ht
    exact hcon.2 ⟨t, ht⟩
  by_cases h0 : t' = 0
  · -- the two arcs form an arc through `y`
    subst h0
    have hcp : Continuous fun s : ℝ ↦ p (projIcc 0 1 zero_le_one (-s)) :=
      p.continuous.comp (continuous_projIcc.comp continuous_neg)
    have hcp' : Continuous fun s : ℝ ↦ p' (projIcc 0 1 zero_le_one s) :=
      p'.continuous.comp continuous_projIcc
    have hne : ∀ s s' : ℝ, s ≤ 0 → 0 < s' → s' < 1 →
        p (projIcc 0 1 zero_le_one (-s)) ≠ p' (projIcc 0 1 zero_le_one s') := by
      intro s s' _ hs' hs1 h
      have h1 : projIcc 0 1 zero_le_one s' ≤ (0 : I) := hmax ⟨_, h⟩
      rw [projIcc_of_mem zero_le_one ⟨hs'.le, hs1.le⟩] at h1
      exact absurd (show s' ≤ 0 from h1) (not_le.2 hs')
    obtain ⟨J, h1, h2, h3, -⟩ := exists_line_of_injOn (a := -1) (b := 1) (t := 0)
      (f := fun s : ℝ ↦ if s ≤ 0 then p (projIcc 0 1 zero_le_one (-s)) else
        p' (projIcc 0 1 zero_le_one s)) (by norm_num)
      (hcp.if_le hcp' continuous_id continuous_const (by
        rintro s rfl
        simp)).continuousOn (by
        intro s hs s' hs' h
        dsimp only at h
        split_ifs at h with h1 h2 h2
        · have h3 := hp h
          rw [projIcc_of_mem zero_le_one ⟨by linarith, by linarith [hs.1]⟩,
            projIcc_of_mem zero_le_one ⟨by linarith, by linarith [hs'.1]⟩, Subtype.mk.injEq] at h3
          linarith
        · exact (hne s s' h1 (not_le.1 h2) hs'.2 h).elim
        · exact (hne s' s h2 (not_le.1 h1) hs.2 h.symm).elim
        · have h3 := hp' h
          rwa [projIcc_of_mem zero_le_one ⟨(not_le.1 h1).le, hs.2.le⟩,
            projIcc_of_mem zero_le_one ⟨(not_le.1 h2).le, hs'.2.le⟩, Subtype.mk.injEq] at h3)
    exact hy J h1 h2 (by simpa using h3)
  -- otherwise the second arc leaves the first one at an inner point
  have ht0 : t ≠ 0 := by
    rintro rfl
    exact h0 (hp' (ht.symm.trans (p.source.trans p'.source.symm)))
  have htI : (t : ℝ) ∈ Ioo (0 : ℝ) 1 :=
    ⟨lt_of_le_of_ne t.property.1 fun h ↦ ht0 (Subtype.ext h.symm),
      lt_of_le_of_ne t.property.2 fun h ↦ ht1 (Subtype.ext h)⟩
  obtain ⟨J, h1, h2, h3, h4⟩ := exists_line_of_injOn (f := fun s ↦ p (projIcc 0 1 zero_le_one s))
    htI (p.continuous.comp continuous_projIcc).continuousOn (by
      intro s hs s' hs' h
      have h3 := hp h
      rwa [projIcc_of_mem zero_le_one ⟨hs.1.le, hs.2.le⟩,
        projIcc_of_mem zero_le_one ⟨hs'.1.le, hs'.2.le⟩, Subtype.mk.injEq] at h3)
  have h5 : range p ∈ 𝓝 (p' t') := by
    refine mem_of_superset (ho _ J h1 h2 ?_) (h4.trans ?_)
    · rw [h3, ← ht]
      exact congrArg p (projIcc_val zero_le_one t)
    · rintro _ ⟨s, -, rfl⟩
      exact mem_range_self _
  have h6 : (𝓝[>] t').NeBot :=
    nhdsGT_neBot_of_exists_gt ⟨1, lt_of_le_of_ne t'.property.2 ht1'⟩
  obtain ⟨s, hs1, hs2⟩ := h6.nonempty_of_mem (inter_mem
    (mem_nhdsWithin_of_mem_nhds (p'.continuous.continuousAt.preimage_mem_nhds h5))
    self_mem_nhdsWithin)
  exact absurd (hmax hs1) (not_le.2 hs2)

/-- The half-line embeds onto each half-open interval. -/
theorem exists_halfLine {m M : ℝ} (hm : m < M) :
    ∃ g : Ici (0 : ℝ) → ℝ, IsEmbedding g ∧ range g = Ico m M := by
  have hpos : ∀ s : Ici (0 : ℝ), (0 : ℝ) < 1 + s := fun s ↦ by
    have : (0 : ℝ) ≤ s := s.property
    linarith
  let g : Ici (0 : ℝ) → ℝ := fun s ↦ M - (M - m) / (1 + s)
  have hr : range g = Ico m M := by
    ext t
    constructor
    · rintro ⟨s, rfl⟩
      have h1 : (0 : ℝ) ≤ s := s.property
      constructor
      · have : (M - m) / (1 + s) ≤ M - m := div_le_self (by linarith) (by linarith)
        dsimp only [g]
        linarith
      · have : 0 < (M - m) / (1 + s) := div_pos (by linarith) (hpos s)
        dsimp only [g]
        linarith
    · rintro ⟨h1, h2⟩
      have h3 : 0 < M - t := by linarith
      refine ⟨⟨(M - m) / (M - t) - 1, ?_⟩, ?_⟩
      · rw [mem_Ici, sub_nonneg, one_le_div h3]
        linarith
      · dsimp only [g]
        have h4 : M - m ≠ 0 := (sub_pos.2 hm).ne'
        rw [add_sub_cancel, div_div_cancel₀ h4, sub_sub_cancel]
  have hmono : StrictMono g := fun s s' h ↦ by
    have h1 : (s : ℝ) < s' := h
    have h2 : (M - m) / (1 + s') < (M - m) / (1 + s) :=
      div_lt_div_of_pos_left (by linarith) (hpos s) (by linarith)
    dsimp only [g]
    linarith
  exact ⟨g, hmono.isEmbedding_of_ordConnected (hr ▸ ordConnected_Ico), hr⟩

/-- **Recognition of rays.** -/
public theorem exists_ray [MetrizableSpace Z] [SeparableSpace Z] [ConnectedSpace Z] [Nontrivial Z]
    [LocallyPathConnectedSpace Z] (ho : ∀ z : Z, Ordinary z) {y : Z} (hy : IsEnd y) :
    ∃ r : Ici (0 : ℝ) → Z, IsEmbedding r ∧ Dense (range r) ∧ IsOpen (range r) := by
  let := metrizableSpaceMetric Z
  have : PathConnectedSpace Z := pathConnectedSpace_iff_connectedSpace.2 inferInstance
  have : InjectivelyPathConnectedSpace Z := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  have hZ := noSimpleClosedCurve_of_isEnd ho hy
  obtain ⟨q, hq⟩ := exists_dense_seq Z
  let μ : Z → ℝ := arcMeasure q y
  have hμc : Continuous μ := continuous_arcMeasure hZ y q
  have hμm : ∀ {x x' : Z}, x ∈ arcHull y x' → μ x ≤ μ x' := fun h ↦ arcMeasure_mono hZ y q h
  have hμs : ∀ {x x' : Z}, x ∈ arcHull y x' → x ≠ x' → μ x < μ x' := fun h h' ↦
    arcMeasure_strictMono hZ y q hq h h'
  have hcmp := comparable hZ ho hy
  have hμi : Function.Injective μ := fun x x' h ↦ by
    by_contra hne
    rcases hcmp x x' with h1 | h1
    · exact (hμs h1 hne).ne h
    · exact (hμs h1 (Ne.symm hne)).ne h.symm
  have hle : ∀ {x x' : Z}, μ x < μ x' → x ∈ arcHull y x' := fun {x x'} h ↦
    (hcmp x x').resolve_right fun h1 ↦ (hμm h1).not_gt h
  -- the function is an embedding
  have key : ∀ (x : Z) (K : Set Z) (O : Set ℝ), IsCompact K → IsOpen O → μ x ∈ O →
      (∀ z, μ z ∈ O → z ∈ K) → comap μ (𝓝 (μ x)) ≤ 𝓝 x := by
    intro x K O hK hO hx hOK U hU
    have h1 : IsCompact (K \ interior U) := hK.diff isOpen_interior
    have h2 : IsClosed (μ '' (K \ interior U)) := (h1.image hμc).isClosed
    refine ⟨O \ μ '' (K \ interior U), (hO.sdiff h2).mem_nhds ⟨hx, ?_⟩, fun z hz ↦ ?_⟩
    · rintro ⟨z, hz, h⟩
      exact hz.2 (hμi h ▸ mem_interior_iff_mem_nhds.2 hU)
    · by_contra hzU
      exact hz.2 ⟨z, ⟨hOK z hz.1, fun h ↦ hzU (interior_subset h)⟩, rfl⟩
  have hμe : IsEmbedding μ := by
    refine ⟨isInducing_iff_nhds.2 fun x ↦ le_antisymm (map_le_iff_le_comap.1 hμc.continuousAt) ?_,
      hμi⟩
    by_cases h : ∃ x', μ x < μ x'
    · obtain ⟨x', hx'⟩ := h
      exact key x (arcHull y x') (Iio (μ x')) (isCompact_arcHull hZ _ _) isOpen_Iio hx'
        fun z hz ↦ hle hz
    · push Not at h
      refine key x (arcHull y x) univ (isCompact_arcHull hZ _ _) isOpen_univ trivial fun z _ ↦ ?_
      rcases hcmp z x with h1 | h1
      · exact h1
      · rw [hμi (le_antisymm (h z) (hμm h1))]
        exact right_mem_arcHull _ _
  have hmin : ∀ z, μ y ≤ μ z := fun z ↦ hμm (left_mem_arcHull _ _)
  have hoc : OrdConnected (range μ) := (isPreconnected_range hμc).ordConnected
  -- lifting an embedding of the half-line
  have lift : ∀ g : Ici (0 : ℝ) → ℝ, IsEmbedding g → range g ⊆ range μ →
      ∃ r : Ici (0 : ℝ) → Z, IsEmbedding r ∧ range r = μ ⁻¹' range g := by
    intro g hg hgμ
    choose r hr using fun s ↦ hgμ (mem_range_self s)
    have h1 : μ ∘ r = g := funext hr
    have h2 : Continuous r := hμe.continuous_iff.2 (h1 ▸ hg.continuous)
    refine ⟨r, .of_comp h2 hμc (h1 ▸ hg), Subset.antisymm ?_ ?_⟩
    · rintro _ ⟨s, rfl⟩
      exact ⟨s, (hr s).symm⟩
    · rintro z ⟨s, hs⟩
      exact ⟨s, hμi ((hr s).trans hs)⟩
  by_cases hb : BddAbove (range μ)
  · obtain ⟨z, hz⟩ := exists_ne y
    have h1 : ∀ z, μ z ≤ sSup (range μ) := fun z ↦ le_csSup hb (mem_range_self z)
    have hm : μ y < sSup (range μ) := (hμs (left_mem_arcHull y z) hz.symm).trans_le (h1 z)
    obtain ⟨g, hg, hgr⟩ := exists_halfLine hm
    obtain ⟨r, hr, hrr⟩ := lift g hg (by
      rw [hgr]
      rintro t ⟨h2, h3⟩
      obtain ⟨_, ⟨z, rfl⟩, h4⟩ := exists_lt_of_lt_csSup (range_nonempty μ) h3
      exact hoc.out (mem_range_self y) (mem_range_self z) ⟨h2, h4.le⟩)
    have h2 : range r = μ ⁻¹' Iio (sSup (range μ)) := by
      rw [hrr, hgr]
      ext z
      exact ⟨fun h ↦ h.2, fun h ↦ ⟨hmin z, h⟩⟩
    refine ⟨r, hr, ?_, h2 ▸ isOpen_Iio.preimage hμc⟩
    by_cases h3 : ∃ x, μ x = sSup (range μ)
    · obtain ⟨x, hx⟩ := h3
      refine (dense_compl_singleton x).mono fun z hz ↦ ?_
      rw [h2]
      exact lt_of_le_of_ne (h1 z) fun h ↦ hz (hμi (h.trans hx.symm))
    · push Not at h3
      rw [h2, show μ ⁻¹' Iio (sSup (range μ)) = univ from
        eq_univ_of_forall fun z ↦ lt_of_le_of_ne (h1 z) (h3 z)]
      exact dense_univ
  · obtain ⟨r, hr, hrr⟩ := lift (fun s ↦ μ y + s)
      ((Homeomorph.addLeft (μ y)).isEmbedding.comp .subtypeVal) (by
        rintro _ ⟨s, rfl⟩
        rw [not_bddAbove_iff] at hb
        obtain ⟨_, ⟨z, rfl⟩, hz⟩ := hb (μ y + s)
        have : (0 : ℝ) ≤ s := s.property
        exact hoc.out (mem_range_self y) (mem_range_self z) ⟨by linarith, hz.le⟩)
    have h2 : range r = univ := by
      rw [hrr]
      exact eq_univ_of_forall fun z ↦ ⟨⟨μ z - μ y, sub_nonneg.2 (hmin z)⟩, by simp⟩
    exact ⟨r, hr, h2 ▸ dense_univ, h2 ▸ isOpen_univ⟩

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
