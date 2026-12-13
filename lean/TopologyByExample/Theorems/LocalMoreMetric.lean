/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Spaces.TwoLimitLattice
public import TopologyByExample.Spaces.IrrationalSlope
public import TopologyByExample.Spaces.Gustin
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.DoubleOriginPlane

/-!
# Metrizable neighbourhoods in nonmetrizable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore


variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem projected [MetrizableSpace Y] {s : Set X}
    {f : X → Y} (hf : Continuous f) (hi : InjOn f s)
    (h : ∀ x ∈ s, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 (f x), ∀ z ∈ s, f z ∈ V → z ∈ U) :
    MetrizableSpace s := by
  suffices IsEmbedding (fun x : s ↦ f x) from this.metrizableSpace
  refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    (((hf.comp continuous_subtypeVal).tendsto x).le_comap) ?_, fun a b he ↦
      Subtype.ext (hi a.property b.property he)⟩
  rw [nhds_subtype_eq_comap]
  intro t ht
  obtain ⟨U, hu, hs⟩ := mem_comap.mp ht
  obtain ⟨V, hv, hv'⟩ := h _ x.property U hu
  exact mem_comap.mpr ⟨V, hv, fun y hy ↦ hs (hv' _ y.property hy)⟩

open PointedExtension in
/-- Keep the distinguished set and just one extra point. -/
theorem pointed {D : Set ℝ} : LocallyMetrizableSpace (PointedExtension D) := by
  constructor
  intro x
  let s := insert x (toReal ⁻¹' D)
  have hs : s ∈ 𝓝 x := mem_nhds_iff'.mpr ⟨.inl rfl, univ, univ_mem, fun _ h ↦ .inr h.1⟩
  refine ⟨s, hs, projected continuous_toReal (toReal.injective.injOn) ?_⟩
  intro y _ U hU
  obtain ⟨hy, V, hv, hV⟩ := mem_nhds_iff'.mp hU
  by_cases he : y = x
  · subst y
    refine ⟨V, hv, ?_⟩
    rintro z (rfl | hz) h
    · exact hy
    · exact hV ⟨hz, h⟩
  refine ⟨V ∩ {toReal x}ᶜ, inter_mem hv
    (isClosed_singleton.compl_mem_nhds (fun e ↦ he (toReal.injective e))), ?_⟩
  rintro z (rfl | hz) h
  · exact (h.2 rfl).elim
  · exact hV ⟨hz, h.1⟩

open HalfDisc in
/-- The upper half-plane with any single axis point has its ordinary metric topology. -/
theorem half_disc : LocallyMetrizableSpace HalfDisc := by
  constructor
  intro x
  let s := insert x axisᶜ
  have hs : s ∈ 𝓝 x := by
    by_cases h : x ∈ axis
    · have he := eq_axisPt h
      refine mem_of_superset ((isOpen_insert_disc x.toPlane.1 zero_lt_one).mem_nhds
        (.inl he)) ?_
      rw [← he]
      exact insert_subset_insert fun _ hy ↦ (pos_of_mem_disc hy).ne'
    · exact mem_of_superset (isOpen_compl_axis.mem_nhds h) (subset_insert _ _)
  refine ⟨s, hs, projected continuous_toPlane toPlane_injective.injOn ?_⟩
  intro y hy U hU
  by_cases h : y ∈ axis
  · have he : y = x := hy.resolve_right (fun hn ↦ hn h)
    subst x
    obtain ⟨a, rfl⟩ : ∃ a, y = axisPt a := ⟨_, eq_axisPt h⟩
    obtain ⟨r, hr, hsub⟩ := (hasBasis_nhds_axisPt a).mem_iff.mp hU
    let V := {z : ℝ × ℝ | (z.1 - a)^2 + z.2^2 < r^2}
    have ho : IsOpen V := isOpen_lt (by fun_prop) continuous_const
    refine ⟨V, ho.mem_nhds (by simp only [V, mem_ofPred_eq, toPlane_axisPt, sub_self, ne_eq,
      OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, add_zero]; positivity), ?_⟩
    rintro z (rfl | hz) hv
    · exact hsub (.inl rfl)
    · exact hsub (.inr ⟨hv, lt_of_le_of_ne z.snd_nonneg (Ne.symm hz)⟩)
  · rw [nhds_of_ne_zero h] at hU
    obtain ⟨V, hv, hsub⟩ := mem_comap.mp hU
    exact ⟨V, hv, fun _ _ h ↦ hsub h⟩

private theorem regular_part (s : Set X)
    (h : ∀ y ∈ s, ∀ U ∈ 𝓝 y, ∃ V ∈ 𝓝 y, ∀ z ∈ s, z ∈ closure V → z ∈ U) :
    RegularSpace s := by
  apply ((regularSpace_tfae s).out 1 4).mpr
  intro y t ht
  rw [nhds_subtype_eq_comap] at ht
  obtain ⟨U, hu, hsub⟩ := mem_comap.mp ht
  obtain ⟨V, hv, hh⟩ := h _ y.property U hu
  exact ⟨_, continuous_subtypeVal.continuousAt (mem_of_superset hv subset_closure),
    isClosed_closure.preimage continuous_subtypeVal, fun z hz ↦ hsub (hh _ z.property hz)⟩

private theorem metric_countable [T2Space X] [FirstCountableTopology X] {s : Set X}
    (hc : s.Countable) (x : X)
    (h : ∀ y ∈ s, ∀ U ∈ 𝓝 y, ∃ V ∈ 𝓝 y, ∀ z ∈ s, z ≠ x → z ∈ closure V → z ∈ U) :
    MetrizableSpace s := by
  have : Countable s := hc.to_subtype
  have : RegularSpace s := by
    apply regular_part
    intro y hy U hU
    obtain ⟨V, hv, hh⟩ := h y hy U hU
    by_cases hx : x ∈ U
    · exact ⟨V, hv, fun z hz hc ↦ by
        by_cases he : z = x
        · rwa [he]
        exact hh z hz he hc⟩
    obtain ⟨A, B, ha, hb, hy', hx', hd⟩ := t2_separation
      (show y ≠ x from fun he ↦ hx (he ▸ mem_of_mem_nhds hU))
    refine ⟨V ∩ A, inter_mem hv (ha.mem_nhds hy'), fun z hz hc ↦
      hh z hz ?_ (closure_mono inter_subset_left hc)⟩
    rintro rfl
    obtain ⟨t, ht, -, ht'⟩ := mem_closure_iff.mp hc B hb hx'
    exact disjoint_left.mp hd ht' ht
  infer_instance


private theorem isolated_rest [T2Space X] [FirstCountableTopology X] {s : Set X}
    (hc : s.Countable) (x : X) (h : ∀ y ∈ s, y ≠ x → IsOpen ({y} : Set X)) :
    MetrizableSpace s := by
  apply metric_countable hc x
  intro _ _ U hu
  refine ⟨U, hu, fun z hz he hc ↦ ?_⟩
  obtain ⟨_, rfl, hd⟩ := mem_closure_iff.mp hc _ (h _ hz he) (mem_singleton _)
  exact hd

open TwoLimitLattice in
/-- Delete one of the limits to obtain a countable metrizable neighbourhood. -/
theorem lattice_metric : LocallyMetrizableSpace TwoLimitLattice := by
  constructor
  rintro (⟨m, n⟩ | i)
  · exact ⟨_, (isOpen_singleton_pt m n).mem_nhds (mem_singleton _), by infer_instance⟩
  refine ⟨_, (isOpen_limNhd i 0).mem_nhds (lim_mem_limNhd.mpr rfl), ?_⟩
  let s := limNhd i 0
  have : RegularSpace s := by
    apply regular_part
    intro y hy U hu
    have hi (z) (hz : z ∈ s) (he : z ≠ lim i) : IsOpen ({z} : Set TwoLimitLattice) := by
      cases z with
      | pt m n => exact isOpen_singleton_pt _ _
      | lim j => exact (he (congrArg lim (lim_mem_limNhd.mp hz))).elim
    by_cases he : y = lim i
    · subst y
      refine ⟨U, hu, fun z hz h ↦ ?_⟩
      by_cases hz' : z = lim i
      · exact hz'.symm ▸ mem_of_mem_nhds hu
      obtain ⟨_, rfl, hd⟩ := mem_closure_iff.mp h _ (hi z hz hz') (mem_singleton _)
      exact hd
    · exact ⟨{y}, (hi y hy he).mem_nhds (mem_singleton _), fun _ _ h ↦
        singleton_subset_iff.mpr (mem_of_mem_nhds hu) (isClosed_singleton.closure_subset_iff.mpr
          subset_rfl h)⟩
  infer_instance

open RationalExtensionPlane in
/-- The rational points together with any one point are metrizable. -/
theorem rational_plane : LocallyMetrizableSpace RationalExtensionPlane := by
  constructor
  intro x
  have ho := isOpen_preimage_insert isOpen_univ (mem_univ (toPlane x))
  refine ⟨_, ho.mem_nhds (mem_insert _ _), isolated_rest
    (((countable_rationalPoints.mono inter_subset_left).insert _).preimage toPlane.injective) x ?_⟩
  intro y hy he
  exact isOpen_singleton ((hy.resolve_left (fun h ↦ he (toPlane.injective h))).1)

open IrrationalSlope in
/-- Only one point off the axis is needed in a neighbourhood. -/
theorem irrational : LocallyMetrizableSpace IrrationalSlope := by
  constructor
  intro p
  refine ⟨nhd p 1, (isOpen_nhd _ zero_lt_one).mem_nhds (mem_nhd_self _ _),
    metric_countable (to_countable _) p ?_⟩
  intro y _ U hu
  obtain ⟨r, hr, hs⟩ := (hasBasis_nhds y).mem_iff.mp hu
  have hh := half_pos hr
  refine ⟨_, (isOpen_nhd y hh).mem_nhds (mem_nhd_self _ _), ?_⟩
  intro z hz he hc
  have h₀ := (hz.resolve_left he).1
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hc _ (isOpen_nhd z hh) (mem_nhd_self _ _)
  rw [nhd_of_y_eq_zero h₀ _ hh] at hw
  apply hs
  obtain ⟨i, hi⟩ : ∃ i, |(w.x : ℝ) - y.proj i| < r / 2 := by
    rcases hw' with rfl | ⟨-, i, hi⟩
    · exact ⟨false, by simpa [proj_of_y_eq_zero hw.1] using hh⟩
    · exact ⟨i, hi⟩
  refine .inr ⟨h₀, i, ?_⟩
  rw [abs_lt] at hi ⊢
  have hd := abs_lt.mp hw.2
  constructor <;> linarith


open Gustin in
private theorem word_closed (x : Gustin) (k : ℕ) (s : Word)
    (hc : word s ∈ closure (basic x k)) : word s ∈ basic x k := by
  let M := (trunks x).sup fun t ↦ t.toFinset.sup (fun a ↦ a.val)
  have hm {t : List ℕ+} (ht : t ∈ trunks x) {a : ℕ+} (ha : a ∈ t) : a.val ≤ M :=
    (Finset.le_sup (f := fun b : ℕ+ ↦ b.val) (List.mem_toFinset.mpr ha)).trans
      (Finset.le_sup (f := fun t : List ℕ+ ↦ t.toFinset.sup (fun b ↦ b.val)) ht)
  have h : word s ∈ basic (word s) (M + 1) :=
    ⟨s.val, by simp [trunks], [], by simp⟩
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hc _ (isOpen_basic _ _) h
  cases w with
  | inr i => cases (show satellite i = word s from hw)
  | inl w =>
    obtain ⟨t, ht, r, hr, h₁⟩ := hw'
    obtain ⟨u, hu, v, hv, h₂⟩ := hw
    have he : u = s.val := by simpa [trunks] using hu
    subst u
    refine ⟨t, ht, ?_⟩
    rcases List.append_eq_append_iff.mp (hr.symm.trans hv) with ⟨a, ha, h'⟩ | ⟨a, ha, h'⟩
    · exact ⟨a, ha, fun b hb ↦ h₁ b (by rw [h']; simp [hb])⟩
    · cases a with
      | nil => exact ⟨[], by simp [ha]⟩
      | cons b bs =>
        exact (Nat.not_succ_le_self _ ((h₂ b (by rw [h']; simp)).trans
          (hm ht (by rw [ha]; simp)))).elim

open Gustin in
/-- The word points plus one satellite have a countable regular neighbourhood base. -/
theorem gustin : LocallyMetrizableSpace Gustin := by
  constructor
  intro x
  have hx := (nhds_basis x).mem_of_mem (i := 0) trivial
  refine ⟨_, hx, metric_countable (to_countable _) x ?_⟩
  intro y _ U hu
  obtain ⟨k, -, hk⟩ := (nhds_basis y).mem_iff.mp hu
  refine ⟨_, (nhds_basis y).mem_of_mem (i := k) trivial, ?_⟩
  rintro (s | i) hz he hc
  · exact hk (word_closed y k s hc)
  · exact (he hz).elim

private theorem sheet_metric [MetrizableSpace Y] {U : Set X} {V : Set Y}
    {f : X → Y} {g : Y → X} (hf : Continuous f) (hg : ContinuousOn g V)
    (h : ∀ x ∈ U, f x ∈ V ∧ g (f x) = x) : MetrizableSpace U := by
  apply projected hf
  · exact fun x hx y hy he ↦ (h x hx).2.symm.trans ((congrArg g he).trans (h y hy).2)
  intro x hx A ha
  have hh := hg _ (h x hx).1
  rw [ContinuousWithinAt, (h x hx).2] at hh
  exact ⟨_, mem_inf_principal.mp (hh ha), fun z hz hn ↦
    (h z hz).2 ▸ hn (h z hz).1⟩

open DoubleOriginPlane in
/-- At each origin keep only the corresponding half-plane. -/
theorem double_origin : LocallyMetrizableSpace DoubleOriginPlane := by
  constructor
  intro x
  rcases eq_origin'_or_eq_pt x with rfl | ⟨z, rfl⟩
  · refine ⟨_, isOpen_lower.mem_nhds origin'_mem_lower,
      sheet_metric continuous_proj continuousOn_ptLower_lowerPlane ?_⟩
    rintro _ (rfl | ⟨z, rfl, hz⟩)
    · exact ⟨.inl rfl, by simp [ptLower]⟩
    · have hn : z ≠ 0 := fun he ↦ hz.ne (he ▸ rfl)
      exact ⟨.inr hz, by simp [ptLower, hn]⟩
  by_cases h : z = 0
  · subst z
    refine ⟨_, isOpen_upper.mem_nhds (pt_mem_upper.mpr (.inl rfl)),
      sheet_metric continuous_proj continuousOn_pt_upperPlane ?_⟩
    rintro _ ⟨z, rfl, hz⟩
    exact ⟨hz, rfl⟩
  · refine ⟨_, isOpenEmbedding_away.isOpen_range.mem_nhds
      (show pt z ∈ range away from ⟨⟨z, h⟩, rfl⟩),
      sheet_metric continuous_proj continuousOn_pt_punctured ?_⟩
    rintro _ ⟨w, rfl⟩
    exact ⟨w.property, rfl⟩


private theorem second_insert [FirstCountableTopology X] [SecondCountableTopology Y]
    {f : Y → X} (hf : IsOpenEmbedding f) (x : X) :
    SecondCountableTopology (insert x (range f) : Set X) := by
  let s := insert x (range f)
  obtain ⟨U, hu, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  let B := range U ∪ (fun V ↦ f '' V) '' countableBasis Y
  have hc : B.Countable := (countable_range _).union ((countable_countableBasis _).image _)
  refine IsTopologicalBasis.secondCountableTopology ?_
    (hc.image (fun A ↦ (Subtype.val : s → X) ⁻¹' A))
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨A, (⟨n, rfl⟩ | ⟨V, hv, rfl⟩), rfl⟩
    · exact (hu n).2.preimage continuous_subtypeVal
    · exact (hf.isOpenMap _ ((isBasis_countableBasis Y).isOpen hv)).preimage continuous_subtypeVal
  intro y t hy ht
  have hm := ht.mem_nhds hy
  rw [nhds_subtype_eq_comap] at hm
  obtain ⟨W, hw, hW⟩ := mem_comap.mp hm
  rcases y with ⟨y, rfl | ⟨z, rfl⟩⟩
  · obtain ⟨n, hn⟩ := hb.mem_iff.mp hw
    exact ⟨_, ⟨U n, .inl ⟨n, rfl⟩, rfl⟩, (hu n).1, (preimage_mono hn).trans hW⟩
  · obtain ⟨V, hv, hz, hV⟩ :=
      (isBasis_countableBasis Y).mem_nhds_iff.mp (hf.continuous.tendsto z hw)
    exact ⟨_, ⟨f '' V, .inr ⟨V, hv, rfl⟩, rfl⟩, ⟨z, hz, rfl⟩,
      (preimage_mono (image_subset_iff.mpr hV)).trans hW⟩

open Niemytzki in
/-- A countable base on the open half-plane and a countable base at a single
boundary point suffice for a metrizable neighbourhood. -/
theorem niemytzki : LocallyMetrizableSpace Niemytzki := by
  constructor
  intro x
  have h := second_insert isOpenEmbedding_ofUpper x
  rw [range_ofUpper] at h
  refine ⟨insert x axisᶜ, ?_, by infer_instance⟩
  by_cases hx : x ∈ axis
  · have he := eq_axisPt hx
    refine mem_of_superset ((isOpen_insert_disc x.toPlane.1 zero_lt_one).mem_nhds (.inl he)) ?_
    rw [← he]
    exact insert_subset_insert fun _ hy ↦ (pos_of_mem_disc hy).ne'
  · exact mem_of_superset (isOpen_compl_axis.mem_nhds hx) (subset_insert _ _)

end TopologyByExample.LocalMore
