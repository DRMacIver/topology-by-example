/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Theorems.TinyBundle063
public import TopologyByExample.Theorems.TinyBundle042
public import TopologyByExample.Theorems.CountableOpenOrbits
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.TinyBundle035
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OrderExtra

/-!
# `TopologyByExample.Theorems.LeafBundle007`

Sparse DAG bundle of 14 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ButterflyNotSigmaLocallyFiniteKNetwork
section _Consolidated_001

/-!
# The butterfly space has no `σ`-locally finite `k`-network

In a first countable space with a `k`-network whose members are closed and which is the union of an
increasing sequence of families, every neighbourhood of a point contains one of the form
`⋃ {N | x ∈ N ⊆ U}` over a single level.  In the butterfly space, applied to the bow-ties, this
level is the same for uncountably many axis points; local finiteness at a condensation point and a
right limit point then gives a contradiction.

This file was written by Claude (Anthropic's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatW1

section General

variable {X : Type*} [TopologicalSpace X]

/-- Each point has a neighbourhood meeting only finitely many members of the family. -/
def LFam (𝒞 : Set (Set X)) : Prop :=
  ∀ x, ∃ O ∈ 𝓝 x, {N | N ∈ 𝒞 ∧ (N ∩ O).Nonempty}.Finite

theorem lFam_of_locallyFinite {B : Set (Set X)} (h : LocallyFinite (fun b : B ↦ (b : Set X))) :
    LFam B := fun x ↦ by
  obtain ⟨O, hO, hfin⟩ := h x
  refine ⟨O, hO, (hfin.image Subtype.val).subset ?_⟩
  rintro N ⟨hN, hne⟩
  exact ⟨⟨N, hN⟩, hne, rfl⟩

theorem lFam_closure {B : Set (Set X)} (h : LFam B) : LFam (closure '' B) := fun x ↦ by
  obtain ⟨O, hO, hfin⟩ := h x
  refine ⟨interior O, interior_mem_nhds.mpr hO, (hfin.image closure).subset ?_⟩
  rintro M ⟨⟨N, hN, rfl⟩, hne⟩
  refine ⟨N, ⟨hN, ?_⟩, rfl⟩
  have := (closure_inter_open_nonempty_iff isOpen_interior).mp hne
  exact this.mono (inter_subset_inter_right _ interior_subset)

theorem lFam_biUnion {𝒞 : ℕ → Set (Set X)} (h : ∀ k, LFam (𝒞 k)) (n : ℕ) :
    LFam (⋃ k ∈ Iic n, 𝒞 k) := fun x ↦ by
  choose O hO hfin using fun k ↦ h k x
  refine ⟨⋂ k ∈ Iic n, O k, (Filter.biInter_mem (finite_Iic n)).mpr fun k _ ↦ hO k, ?_⟩
  refine ((finite_Iic n).biUnion fun k _ ↦ hfin k).subset ?_
  rintro N ⟨hN, y, hyN, hyO⟩
  obtain ⟨k, hk, hNk⟩ := mem_iUnion₂.mp hN
  refine mem_iUnion₂.mpr ⟨k, hk, hNk, y, hyN, ?_⟩
  exact mem_iInter₂.mp hyO k hk

/-- Some level of a closed increasing `k`-network gives a neighbourhood of `x` inside `U`. -/
theorem exists_level_mem_nhds [FirstCountableTopology X] (C : ℕ → Set (Set X))
    (hmono : Monotone C) (hcl : ∀ n, ∀ N ∈ C n, IsClosed N)
    (hk : IsKNetwork (⋃ n, C n)) {x : X} {U : Set X} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ m, ⋃₀ {N | N ∈ C m ∧ x ∈ N ∧ N ⊆ U} ∈ 𝓝 x := by
  by_contra hcon
  push Not at hcon
  obtain ⟨V, hV⟩ := (𝓝 x).exists_antitone_basis
  have hex : ∀ k, ∃ y, y ∈ V k ∩ U ∧ y ∉ ⋃₀ {N | N ∈ C k ∧ x ∈ N ∧ N ⊆ U} := fun k ↦ by
    by_contra h
    push Not at h
    exact hcon k (mem_of_superset (inter_mem (hV.mem_of_mem trivial) (hU.mem_nhds hx)) fun y hy ↦
      h y hy)
  choose y hyV hyF using hex
  have hlim : Tendsto y atTop (𝓝 x) := hV.tendsto fun k ↦ (hyV k).1
  have hK : IsCompact (insert x (range y)) := hlim.isCompact_insert_range
  obtain ⟨F, hFk, hFfin, hKF, hFU⟩ := hk _ hK U hU
    (insert_subset hx (range_subset_iff.mpr fun k ↦ (hyV k).2))
  obtain ⟨N, hNF, hNinf⟩ : ∃ N ∈ F, {k | y k ∈ N}.Infinite := by
    by_contra h
    push Not at h
    have hfin : (⋃ N ∈ F, {k | y k ∈ N}).Finite :=
      hFfin.biUnion fun N hN ↦ h N hN
    refine infinite_univ (hfin.subset fun k _ ↦ ?_)
    obtain ⟨N, hN, hyN⟩ := mem_sUnion.mp (hKF (mem_insert_of_mem _ (mem_range_self k)))
    exact mem_iUnion₂.mpr ⟨N, hN, hyN⟩
  have hfreq : ∃ᶠ k in atTop, y k ∈ N := Nat.frequently_atTop_iff_infinite.mpr hNinf
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hFk hNF)
  have hxN : x ∈ N := (hcl j N hj).mem_of_frequently_of_tendsto hfreq hlim
  obtain ⟨k, hkN, hjk⟩ := (hfreq.and_eventually (eventually_ge_atTop j)).exists
  have hNU : N ⊆ U := (subset_sUnion_of_mem hNF).trans hFU
  exact hyF k (mem_sUnion.mpr ⟨N, ⟨hmono hjk hj, hxN, hNU⟩, hkN⟩)

end General

open Butterfly in
/-- **The butterfly space has no `σ`-locally finite `k`-network.** -/
theorem not_sigmaLocallyFiniteKNetwork_butterfly : ¬ SigmaLocallyFiniteKNetwork Butterfly := by
  intro h
  obtain ⟨B, hk, hlf⟩ := h.out
  -- closed, increasing levels
  let C : ℕ → Set (Set Butterfly) := fun n ↦ ⋃ k ∈ Iic n, closure '' B k
  have hmono : Monotone C := fun m n hmn ↦
    iUnion₂_mono' fun k hk ↦ ⟨k, hk.trans hmn, subset_rfl⟩
  have hcl : ∀ n, ∀ N ∈ C n, IsClosed N := fun n N hN ↦ by
    obtain ⟨k, -, M, -, rfl⟩ := by simpa only [C, mem_iUnion₂] using hN
    exact isClosed_closure
  have hCk : IsKNetwork (⋃ n, C n) := by
    intro K hK U hU hKU
    obtain ⟨V, hVo, hKV, hVU⟩ := hK.exists_isOpen_closure_subset (hU.mem_nhdsSet.2 hKU)
    obtain ⟨F, hFB, hFfin, hKF, hFV⟩ := hk K hK V hVo hKV
    refine ⟨closure '' F, ?_, hFfin.image _, ?_, ?_⟩
    · rintro _ ⟨N, hN, rfl⟩
      obtain ⟨k, hk'⟩ := mem_iUnion.mp (hFB hN)
      exact mem_iUnion.mpr ⟨k, mem_iUnion₂.mpr ⟨k, mem_Iic.mpr le_rfl, N, hk', rfl⟩⟩
    · refine hKF.trans ?_
      rintro y hy
      obtain ⟨N, hN, hyN⟩ := mem_sUnion.mp hy
      exact mem_sUnion.mpr ⟨closure N, ⟨N, hN, rfl⟩, subset_closure hyN⟩
    · refine sUnion_subset ?_
      rintro _ ⟨N, hN, rfl⟩
      exact (closure_mono ((subset_sUnion_of_mem hN).trans hFV)).trans hVU
  have hLF : ∀ n, LFam (C n) := fun n ↦
    lFam_biUnion (fun k ↦ lFam_closure (lFam_of_locallyFinite (hlf k))) n
  -- the level for each axis point
  let U : ℝ → Set Butterfly := fun x ↦ insert (axisPt x) (wings x 1)
  have hUo : ∀ x, IsOpen (U x) := fun x ↦ isOpen_insert_wings x one_pos
  have hex : ∀ x : ℝ, ∃ m, ⋃₀ {N | N ∈ C m ∧ axisPt x ∈ N ∧ N ⊆ U x} ∈ 𝓝 (axisPt x) := fun x ↦
    exists_level_mem_nhds C hmono hcl hCk (hUo x) (mem_insert _ _)
  choose m hm using hex
  obtain ⟨m₀, hm₀⟩ : ∃ m₀, ¬ (m ⁻¹' {m₀}).Countable := by
    by_contra! hc
    have : (univ : Set ℝ) ⊆ ⋃ n : ℕ, m ⁻¹' {n} := fun x _ ↦ mem_iUnion.mpr ⟨m x, rfl⟩
    exact not_countable_univ ((countable_iUnion hc).mono this)
  set S : Set ℝ := m ⁻¹' {m₀} with hS
  let Fam : ℝ → Set (Set Butterfly) := fun x ↦ {N | N ∈ C m₀ ∧ axisPt x ∈ N ∧ N ⊆ U x}
  have hFam : ∀ x ∈ S, ⋃₀ Fam x ∈ 𝓝 (axisPt x) := fun x hx ↦ by
    have hx' : m x = m₀ := hx
    simpa only [Fam, ← hx'] using hm x
  -- a condensation point
  obtain ⟨x₀, hx₀S, hx₀⟩ : ∃ x₀ ∈ S, ∀ O ∈ 𝓝 x₀, ¬ (S ∩ O).Countable := by
    by_contra! hcon
    choose! O hO hOc using hcon
    obtain ⟨t, hts, htc, hSt⟩ := TopologicalSpace.countable_cover_nhdsWithin (s := S) (f := O)
      fun x hx ↦ mem_nhdsWithin_of_mem_nhds (hO x hx)
    have hcount : (⋃ x ∈ t, S ∩ O x).Countable :=
      htc.biUnion fun x hx ↦ hOc x (hts hx)
    refine hm₀ (hcount.mono fun y hy ↦ ?_)
    obtain ⟨x, hxt, hyx⟩ := mem_iUnion₂.mp (hSt hy)
    exact mem_iUnion₂.mpr ⟨x, hxt, hy, hyx⟩
  -- local finiteness at the condensation point
  obtain ⟨O, hO, hfin⟩ := hLF m₀ (axisPt x₀)
  obtain ⟨ε, hε, hεO⟩ := (hasBasis_nhds_axisPt x₀).mem_iff.mp hO
  let R : Set ℝ := {x | x ∈ S ∧ axisPt x ∈ O}
  have hRsub : S ∩ Ioo (x₀ - ε) (x₀ + ε) ⊆ R := by
    rintro x ⟨hxS, hx1, hx2⟩
    refine ⟨hxS, hεO ?_⟩
    by_cases hxx : x = x₀
    · exact Or.inl (by rw [hxx])
    · refine Or.inr ?_
      have hpos : 0 < |x - x₀| := abs_pos.mpr (sub_ne_zero.mpr hxx)
      simp only [wings, mem_ofPred_eq, toPlane_axisPt]
      refine ⟨abs_lt.mpr ⟨by linarith, by linarith⟩, ?_⟩
      positivity
  have hRunc : ¬ R.Countable := fun hc ↦
    hx₀ _ (Ioo_mem_nhds (by linarith) (by linarith)) (hc.mono hRsub)
  have hFamA : ∀ x ∈ R, Fam x ∈ 𝒫 {N | N ∈ C m₀ ∧ (N ∩ O).Nonempty} := fun x hx N hN ↦
    ⟨hN.1, axisPt x, ⟨hN.2.1, hx.2⟩⟩
  obtain ⟨𝒢, -, h𝒢⟩ : ∃ 𝒢 ∈ 𝒫 {N | N ∈ C m₀ ∧ (N ∩ O).Nonempty},
      ¬ {x | x ∈ R ∧ Fam x = 𝒢}.Countable := by
    by_contra! hc
    refine hRunc ((hfin.powerset.countable.biUnion hc).mono fun x hx ↦ ?_)
    exact mem_iUnion₂.mpr ⟨Fam x, hFamA x hx, hx, rfl⟩
  set S' : Set ℝ := {x | x ∈ R ∧ Fam x = 𝒢} with hS'
  -- a right limit point
  obtain ⟨x, hxS', hx⟩ : ∃ x ∈ S', 𝓝[S' ∩ Ioi x] x ≠ ⊥ := by
    by_contra! hc
    have hcount : {x ∈ S' | 𝓝[S' ∩ Ioi x] x = ⊥}.Countable :=
      countable_setOfPred_isolated_right_within
    exact h𝒢 (hcount.mono fun y (hy : y ∈ S') ↦
      show y ∈ S' ∧ 𝓝[S' ∩ Ioi y] y = ⊥ from ⟨hy, hc y hy⟩)
  have hxS : x ∈ S := hxS'.1.1
  have hnhds : ⋃₀ 𝒢 ∈ 𝓝 (axisPt x) := hxS'.2 ▸ hFam x hxS
  obtain ⟨δ, hδ, hδb⟩ := (hasBasis_nhds_axisPt x).mem_iff.mp hnhds
  have : (𝓝[S' ∩ Ioi x] x).NeBot := ⟨hx⟩
  obtain ⟨y, hy⟩ := Filter.nonempty_of_mem (inter_mem_nhdsWithin (S' ∩ Ioi x)
    (Iio_mem_nhds (show x < x + δ by linarith)))
  have hyS' : y ∈ S' := hy.1.1
  have hxy : x < y := hy.1.2
  replace hy : y < x + δ := hy.2
  have hxy' : 0 < y - x := sub_pos.2 hxy
  have hprod : 0 < δ * (y - x) := mul_pos hδ hxy'
  set t := δ * (y - x) / 2 with ht_def
  have ht : 0 < t := by positivity
  have htlt : t < δ * (y - x) := by linarith
  have h0 : (0 : ℝ) ≤ (y, t).2 := ht.le
  have hmem : ofPlane (y, t) ∈ ⋃₀ 𝒢 := by
    refine hδb (Or.inr ?_)
    simp only [wings, mem_ofPred_eq, toPlane_ofPlane h0, abs_of_pos hxy']
    exact ⟨by linarith, htlt⟩
  have hsub : ⋃₀ 𝒢 ⊆ U y := by
    rw [← hyS'.2]
    exact sUnion_subset fun N hN ↦ hN.2.2
  rcases hsub hmem with h | ⟨-, h⟩
  · have := congrArg (fun p : Butterfly ↦ p.toPlane.2) h
    simp only [toPlane_ofPlane h0, toPlane_axisPt] at this
    linarith
  · simp only [toPlane_ofPlane h0, sub_self, abs_zero, mul_zero] at h
    linarith

end TopologyByExample.SatW1

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CofiniteConnected
section _Consolidated_002

/-!
# Connectedness of the cofinite-point extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofinitePoint

variable {X : Type*} [TopologicalSpace X]

/-- A continuous real function agrees with its value at the new point
outside a countable set. -/
theorem countable_range (f : C(CofinitePoint X, ℝ)) : (range f).Countable := by
  have h := countable_compl_ker (((f.continuous.tendsto point).mono_left cofinite_le).le_comap)
  rw [ker_comap, ker_nhds] at h
  refine ((h.image f).insert (f point)).mono ?_
  rintro _ ⟨x, rfl⟩
  by_cases he : f x = f point
  · exact Or.inl he
  exact Or.inr ⟨x, he, rfl⟩

/-- On these extensions connectedness forces every real-valued continuous function
to be constant. -/
theorem stronglyConnected [PreconnectedSpace (CofinitePoint X)] :
    StronglyConnectedSpace (CofinitePoint X) where
  apply_eq_apply f x y :=
    (countable_range f).isTotallyDisconnected _ subset_rfl (isPreconnected_range f.continuous)
      (mem_range_self x) (mem_range_self y)

/-- The original space is dense when infinite. -/
theorem dense_base [Infinite X] : DenseRange (base : X → CofinitePoint X) := by
  intro x
  rw [mem_closure_iff]
  intro U ho hx
  obtain ⟨a, ha⟩ := trace_nonempty ho ⟨x, hx⟩
  exact ⟨base a, ha, mem_range_self _⟩

/-- Adding the point preserves connectedness for infinite spaces. -/
theorem preconnected [Infinite X] [PreconnectedSpace X] :
    PreconnectedSpace (CofinitePoint X) := by
  rw [preconnectedSpace_iff_univ, ← (dense_base (X := X)).closure_range]
  exact (isPreconnected_range openEmbedding.continuous).closure

/-- An isolated old point stays isolated. -/
theorem isolated [HasIsolatedPoint X] : HasIsolatedPoint (CofinitePoint X) := by
  obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  exact ⟨base x, by simpa only [image_singleton] using openEmbedding.isOpenMap _ hx⟩

/-- In the infinite case every isolated point comes from the old space. -/
theorem reflectIsolated [Infinite X] (h : HasIsolatedPoint (CofinitePoint X)) :
    HasIsolatedPoint X := by
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  obtain ⟨a, ha⟩ := trace_nonempty hx (singleton_nonempty x)
  rw [← show base a = x from ha] at hx
  exact ⟨a, by simpa [Set.preimage_singleton] using openEmbedding.continuous.isOpen_preimage _ hx⟩

/-- The singleton consisting of the extra point is closed. -/
theorem hasClosedPoint : HasClosedPoint (CofinitePoint X) :=
  ⟨point, isOpen_compl_iff.mp ⟨by
    rw [show base ⁻¹' ({point}ᶜ : Set (CofinitePoint X)) = univ by ext; simp]
    exact isOpen_univ, by simp⟩⟩

/-- The countable chain condition is unchanged. -/
theorem ccc_iff :
    (∀ S : Set (Set (CofinitePoint X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) ↔
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) := by
  refine ⟨ccc_of_isOpenEmbedding openEmbedding, fun h S hs hd ↦ ?_⟩
  have hc := countable_setOf_preimage_nonempty_of_ccc openEmbedding.continuous h
    (fun s h ↦ (hs s h).1) hd
  refine (hc.insert {point}).mono fun s h ↦ ?_
  by_cases hx : (base ⁻¹' s).Nonempty
  · exact Or.inr ⟨h, hx⟩
  left
  have eq (x : CofinitePoint X) (hxs : x ∈ s) : x = point := by
    cases x with
    | point => rfl
    | base x => exact (hx ⟨x, hxs⟩).elim
  obtain ⟨x, hxs⟩ := (hs _ h).2
  exact Subset.antisymm (fun x hx ↦ eq x hx) (singleton_subset_iff.mpr (eq x hxs ▸ hxs))

private theorem sep_of_range {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [SeparableSpace A] {f : A → B} (hf : Continuous f) (hs : (range f)ᶜ.Subsingleton) :
    SeparableSpace B := by
  apply isSeparable_univ_iff.mp
  rw [← union_compl_self (range f)]
  exact (isSeparable_range hf).union hs.countable.isSeparable

omit [TopologicalSpace X] in
private theorem small_complement : (range (base : X → CofinitePoint X))ᶜ.Subsingleton := by
  rintro (_ | x) hx (_ | y) hy <;> simp_all

/-- The countable dense set only needs one more point. -/
theorem separable_iff : SeparableSpace (CofinitePoint X) ↔ SeparableSpace X :=
  ⟨fun _ ↦ openEmbedding.separableSpace, fun _ ↦
    sep_of_range openEmbedding.continuous small_complement⟩

/-- Hereditary separability is unchanged. -/
theorem hereditarilySeparable_iff :
    HereditarilySeparableSpace (CofinitePoint X) ↔ HereditarilySeparableSpace X := by
  constructor
  · intro h
    refine ⟨fun S ↦ ?_⟩
    let f : S → CofinitePoint X := fun x ↦ base x.val
    have he : IsEmbedding f := openEmbedding.isEmbedding.comp IsEmbedding.subtypeVal
    have := h.out (range f)
    exact (Homeomorph.separableSpace_iff he.toHomeomorph).mpr inferInstance
  · intro h
    refine ⟨fun S ↦ ?_⟩
    let f : (base ⁻¹' S) → S := fun x ↦ ⟨base x.val, x.property⟩
    have := h.out (base ⁻¹' S)
    refine sep_of_range (f := f)
      ((openEmbedding.continuous.comp continuous_subtypeVal).subtype_mk _) ?_
    have mem (x : S) (hx : x ∈ (range f)ᶜ) : x.val ∈ (range base)ᶜ := by
      rintro ⟨a, ha⟩
      exact hx ⟨⟨a, show base a ∈ S by rw [ha]; exact x.property⟩, Subtype.ext ha⟩
    exact fun x hx y hy ↦ Subtype.ext (small_complement (mem x hx) (mem y hy))

/-- An arbitrary subspace consists of a subspace of the original space
and at most one extra point. -/
theorem hereditarilyLindelof_iff :
    HereditarilyLindelofSpace (CofinitePoint X) ↔ HereditarilyLindelofSpace X := by
  constructor
  · intro h
    exact ⟨fun S _ ↦ openEmbedding.isEmbedding.isLindelof_iff.mpr
      (HereditarilyLindelofSpace.isLindelof _)⟩
  intro h
  refine ⟨fun S _ ↦ ?_⟩
  have ht := (HereditarilyLindelofSpace.isLindelof (base ⁻¹' S)).image openEmbedding.continuous
  have he : S = base '' (base ⁻¹' S) ∪ (S ∩ {point}) := by
    ext x
    cases x <;> simp
  rw [he]
  exact ht.union ((finite_singleton _).subset inter_subset_right).isCompact.isLindelof

/-- With no isolated points in a T₁ space, no nonempty open set is finite.
Thus there is no clopen piece avoiding the new point. -/
theorem preconnected_of_no_isolated [T1Space X] (h : ¬ HasIsolatedPoint X) :
    PreconnectedSpace (CofinitePoint X) := by
  have empty (S : Set (CofinitePoint X)) (hs : IsClopen S) (hp : point ∉ S) : S = ∅ := by
    have hf : S.Finite := by simpa only [compl_compl] using hs.compl.isOpen.2 hp
    have : T1Space (CofinitePoint X) := t1Space_iff.mpr inferInstance
    apply eq_empty_iff_forall_notMem.mpr
    rintro (_ | x) hx
    · exact hp hx
    have ho := hs.isOpen.sdiff (hf.sdiff (t := {base x})).isClosed
    rw [sdiff_sdiff_right_self, inter_eq_self_of_subset_right (singleton_subset_iff.mpr hx)] at ho
    exact h ⟨x, by simpa [Set.preimage_singleton] using
      openEmbedding.continuous.isOpen_preimage _ ho⟩
  apply preconnectedSpace_iff_clopen.mpr
  intro S hs
  by_cases hp : point ∈ S
  · exact Or.inr (compl_empty_iff.mp (empty _ hs.compl (not_not.mpr hp)))
  exact Or.inl (empty S hs hp)

/-- Every injection of the naturals into the extension tends to its added point. -/
theorem tendsto_point {f : ℕ → CofinitePoint X} (hf : Function.Injective f) :
    Tendsto f atTop (𝓝 point) := by
  rw [← Nat.cofinite_eq_atTop]
  exact hf.tendsto_cofinite.mono_right cofinite_le

/-- The new point always admits injective sequences in the infinite case. -/
theorem hasSequence [Infinite X] : HasNontrivialConvergentSequence (CofinitePoint X) :=
  let e := Infinite.natEmbedding X
  let hi := (openEmbedding (X := X)).injective.comp e.injective
  ⟨base ∘ e, point, hi, tendsto_point hi⟩

private theorem point_seq {A : Set (CofinitePoint X)} (ha : point ∈ closure A) :
    point ∈ seqClosure A := by
  rcases A.finite_or_infinite with h | h
  · have he : A = ⋃ a ∈ A, ({a} : Set (CofinitePoint X)) := by ext; simp only [biUnion_of_singleton]
    rw [he, h.closure_biUnion] at ha
    obtain ⟨x, hx⟩ := mem_iUnion.mp ha
    obtain ⟨hxA, hx⟩ := mem_iUnion.mp hx
    exact ⟨fun _ ↦ x, fun _ ↦ hxA, tendsto_const_nhds.mono_right
      (specializes_iff_mem_closure.mpr hx)⟩
  let e := h.natEmbedding A
  exact ⟨fun n ↦ (e n).val, fun n ↦ (e n).property,
    tendsto_point (Subtype.val_injective.comp e.injective)⟩

/-- Every closure point can be reached by a sequence exactly when this holds on the base. -/
theorem frechet_iff : FrechetUrysohnSpace (CofinitePoint X) ↔ FrechetUrysohnSpace X := by
  refine ⟨fun _ ↦ openEmbedding.isEmbedding.isInducing.frechetUrysohnSpace, fun _ ↦ ⟨?_⟩⟩
  rintro A (_ | x) hx
  · exact point_seq hx
  have ht : x ∈ closure (base ⁻¹' A) :=
    openEmbedding.isOpenMap.preimage_closure_subset_closure_preimage hx
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.mp ht
  exact ⟨base ∘ u, hu, (openEmbedding.continuous.tendsto x).comp hlim⟩

/-- Countable tightness is unchanged. -/
theorem tight_iff : CountablyTightSpace (CofinitePoint X) ↔ CountablyTightSpace X := by
  constructor
  · intro h
    refine ⟨fun A x hx ↦ ?_⟩
    rw [openEmbedding.isEmbedding.closure_eq_preimage_closure_image] at hx
    obtain ⟨C, hC, hc, hx⟩ := h.out _ _ hx
    refine ⟨base ⁻¹' C,
      (preimage_mono hC).trans (preimage_image_eq _ (openEmbedding (X := X)).injective).subset,
      hc.preimage (openEmbedding (X := X)).injective, ?_⟩
    exact openEmbedding.isOpenMap.preimage_closure_subset_closure_preimage hx
  intro h
  constructor
  rintro A (_ | x) hx
  · obtain ⟨u, hu, ht⟩ := point_seq hx
    exact ⟨range u, range_subset_iff.mpr hu, Set.countable_range _,
      mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n)⟩
  obtain ⟨C, hC, hc, hx⟩ := h.out (base ⁻¹' A) x
    (openEmbedding.isOpenMap.preimage_closure_subset_closure_preimage hx)
  exact ⟨base '' C, image_subset_iff.mpr hC, hc.image _,
    image_closure_subset_closure_image openEmbedding.continuous ⟨x, hx, rfl⟩⟩

/-- The cofinite-point extension preserves and reflects sequentiality. -/
theorem sequential_iff : SequentialSpace (CofinitePoint X) ↔ SequentialSpace X := by
  constructor
  · intro h
    constructor
    intro A ha
    have hc : IsSeqClosed (insert point (base '' A)) := by
      intro u x hu hx
      cases x with
      | point => exact mem_insert _ _
      | base x =>
        obtain ⟨N, hN⟩ := eventually_atTop.1
          (hx.eventually (openEmbedding.isOpen_range.eventually_mem (mem_range_self x)))
        have step (n : ℕ) : ∃ a ∈ A, base a = u (n + N) := by
          rcases hu (n + N) with e | e
          · obtain ⟨y, hy⟩ := hN (n + N) (by omega)
            exact (show base y ≠ point by simp) (hy.trans e) |>.elim
          exact e
        choose v hv he using step
        have ht : Tendsto v atTop (𝓝 x) := by
          rw [openEmbedding.isEmbedding.isInducing.tendsto_nhds_iff]
          simpa only [Function.comp_def, he] using hx.comp (tendsto_add_atTop_nat N)
        exact Or.inr ⟨x, ha hv ht, rfl⟩
    have he : base ⁻¹' insert point (base '' A) = A := by
      ext x
      simp only [mem_preimage, mem_insert_iff, reduceCtorEq, mem_image, base.injEq,
          exists_eq_right, false_or]
    exact he ▸ hc.isClosed.preimage openEmbedding.continuous
  intro h
  constructor
  intro A ha
  rw [← closure_subset_iff_isClosed]
  rintro (_ | x) hx
  · obtain ⟨u, hu, ht⟩ := point_seq hx
    exact ha hu ht
  have hc := (ha.preimage openEmbedding.continuous.seqContinuous).isClosed
  exact hc.closure_subset (openEmbedding.isOpenMap.preimage_closure_subset_closure_preimage hx)

/-- The new point is isolated over a finite space. -/
theorem isolatedPoint_of_finite (h : Finite X) : HasIsolatedPoint (CofinitePoint X) := by
  have : Finite (CofinitePoint X) := finite_iff.mpr h
  refine ⟨point, ?_, fun _ ↦ Set.toFinite _⟩
  rw [show base ⁻¹' ({point} : Set (CofinitePoint X)) = ∅ by ext; simp]
  exact isOpen_empty

end TopologyByExample.CofinitePoint

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompactLocalInfiniteOrder
section _Consolidated_003

/-!
# Infinite orbits in strongly locally homogeneous compact metrizable spaces

Represent a homeomorphism by the pair of its forward and inverse maps. The space
of such pairs is complete. At any nonisolated point, the homeomorphisms with no
positive return through a given time form a dense open set. Baire's theorem then
gives a homeomorphism with no positive return at all.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Metric TopologicalSpace

namespace TopologyByExample.HomeoGroups

section Pairs

variable {X : Type*} [MetricSpace X] [CompactSpace X]

private def pairs (X : Type*) [MetricSpace X] : Set (C(X, X) × C(X, X)) :=
  {q | ∀ x, q.2 (q.1 x) = x ∧ q.1 (q.2 x) = x}

private theorem closed_pairs : IsClosed (pairs X) := by
  unfold pairs
  simp only [ofPred_forall, ofPred_and]
  exact isClosed_iInter fun x ↦
    (isClosed_eq (continuous_snd.eval (continuous_fst.eval continuous_const))
      continuous_const).inter
      (isClosed_eq (continuous_fst.eval (continuous_snd.eval continuous_const)) continuous_const)

private def asHomeo (p : pairs X) : X ≃ₜ X :=
  ⟨⟨p.val.1, p.val.2, fun x ↦ (p.property x).1, fun x ↦ (p.property x).2⟩,
    p.val.1.continuous, p.val.2.continuous⟩

private def asPair (f : X ≃ₜ X) : pairs X :=
  ⟨(f.toContinuousMap, f.symm.toContinuousMap),
    fun x ↦ ⟨f.symm_apply_apply x, f.apply_symm_apply x⟩⟩

private def avoids (p : X) (n : ℕ) : Set (pairs X) :=
  {q | ∀ i ∈ Icc 1 n, (asHomeo q : X → X)^[i] p ≠ p}

private theorem open_avoids (p : X) (n : ℕ) : IsOpen (avoids p n) := by
  have hc (i : ℕ) : Continuous (fun q : pairs X ↦ (asHomeo q : X → X)^[i] p) := by
    induction i with
    | zero => exact continuous_const
    | succ i ih =>
      simp only [Function.iterate_succ_apply']
      exact (continuous_fst.comp continuous_subtypeVal).eval ih
  unfold avoids
  simp only [ofPred_forall]
  exact (finite_Icc _ _).isOpen_biInter fun i _ ↦ isOpen_ne_fun (hc i) continuous_const

private theorem close_of_support {p : X} {ε : ℝ} (hε : 0 < ε)
    (f k : X ≃ₜ X) {U : Set X}
    (hU : U ⊆ ball p (ε / 2) ∩ f.symm ⁻¹' ball (f.symm p) (ε / 2))
    (hfix : ∀ z ∉ U, k z = z) : dist (asPair (f.trans k)) (asPair f) < ε := by
  have small {a b c : X} (ha : a ∈ ball c (ε / 2)) (hb : b ∈ ball c (ε / 2)) :
      dist a b < ε :=
    calc
      dist a b ≤ dist a c + dist b c := dist_triangle_right _ _ _
      _ < ε / 2 + ε / 2 := add_lt_add ha hb
      _ = ε := add_halves _
  have bound (z : X) : dist (k z) z < ε ∧ dist (f.symm (k z)) (f.symm z) < ε := by
    by_cases hz : z ∈ U
    · have hk : k z ∈ U := by
        by_contra hn
        exact hn (by rw [k.injective (hfix _ hn)]; exact hz)
      exact ⟨small (hU hk).1 (hU hz).1, small (hU hk).2 (hU hz).2⟩
    · simp only [hfix z hz, dist_self, hε, and_self]
  rw [Subtype.dist_eq, Prod.dist_eq, max_lt_iff]
  refine ⟨(ContinuousMap.dist_lt_iff hε).mpr fun z ↦ (bound (f z)).1,
    (ContinuousMap.dist_lt_iff hε).mpr fun z ↦ ?_⟩
  change dist (f.symm (k.symm z)) (f.symm z) < ε
  simpa only [k.apply_symm_apply, dist_comm] using (bound (k.symm z)).2

private theorem dense_avoids [StronglyLocallyHomogeneousSpace X] {p : X}
    (hp : ¬IsOpen ({p} : Set X)) (n : ℕ) : Dense (avoids p n) := by
  induction n with
  | zero =>
    have h : avoids p 0 = univ := by simp only [avoids, nonpos_iff_eq_zero, one_ne_zero,
        not_false_eq_true, Icc_eq_empty, mem_empty_iff_false, ne_eq, IsEmpty.forall_iff,
        implies_true, ofPred_true]
    exact h.symm ▸ dense_univ
  | succ n ih =>
    apply dense_iff_inter_open.mpr
    intro O hO hne
    obtain ⟨q, hqO, hq⟩ := dense_iff_inter_open.mp ih O hO hne
    let f := asHomeo q
    let A := (fun i : ℕ ↦ (f : X → X)^[i] p) '' Icc 1 n
    have hpA : p ∉ A := by
      rintro ⟨i, hi, he⟩
      exact hq i hi he
    by_cases hret : (f : X → X)^[n + 1] p = p
    · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hO q hqO
      let W := ball p (ε / 2) ∩ f.symm ⁻¹' ball (f.symm p) (ε / 2)
      have ho : IsOpen (W \ A) := (isOpen_ball.inter (isOpen_ball.preimage
        f.symm.continuous)).sdiff ((finite_Icc _ _).image _).isClosed
      have hpW : p ∈ W \ A :=
        ⟨⟨mem_ball_self (half_pos hε), mem_ball_self (half_pos hε)⟩, hpA⟩
      obtain ⟨U, hU, hpu, hsub, hm⟩ := StronglyLocallyHomogeneousSpace.out p _ ho hpW
      obtain ⟨r, hr, hrp⟩ : ∃ r ∈ U, r ≠ p := by
        by_contra! h
        exact hp ((Subset.antisymm (show U ⊆ {p} from fun z hz ↦ h z hz)
          (singleton_subset_iff.mpr hpu)) ▸ hU)
      obtain ⟨k, hk, hfix⟩ := hm p hpu r hr
      refine ⟨asPair (f.trans k), hball (close_of_support hε f k
        (fun z hz ↦ (hsub hz).1) hfix), ?_⟩
      have same (m : ℕ) (hle : m ≤ n) :
          (f.trans k : X → X)^[m] p = (f : X → X)^[m] p := by
        induction m with
        | zero => rfl
        | succ m ih =>
          rw [Function.iterate_succ_apply', ih (by omega), Function.iterate_succ_apply',
            Homeomorph.trans_apply]
          apply hfix
          intro hz
          exact (hsub hz).2 ⟨m + 1, ⟨by omega, hle⟩, Function.iterate_succ_apply' _ _ _⟩
      intro i hi
      change (f.trans k : X → X)^[i] p ≠ p
      rcases Nat.eq_or_lt_of_le hi.2 with rfl | hlt
      · rw [Function.iterate_succ_apply', same n le_rfl, Homeomorph.trans_apply,
          ← Function.iterate_succ_apply' (f : X → X) n p, hret, hk]
        exact hrp
      · rw [same i (by omega)]
        exact hq i ⟨hi.1, by omega⟩
    · refine ⟨q, hqO, fun i hi ↦ ?_⟩
      rcases Nat.eq_or_lt_of_le hi.2 with rfl | hlt
      · exact hret
      · exact hq i ⟨hi.1, by omega⟩

end Pairs

/-- A nonisolated point of a compact metrizable strongly locally homogeneous space
has an infinite orbit under a single homeomorphism. -/
theorem exists_homeomorph_no_return {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] [StronglyLocallyHomogeneousSpace X] {p : X}
    (hp : ¬IsOpen ({p} : Set X)) :
    ∃ f : X ≃ₜ X, ∀ n : ℕ, 0 < n → (f : X → X)^[n] p ≠ p := by
  let := metrizableSpaceMetric X
  have : IsClosed (pairs X) := closed_pairs
  have : CompleteSpace (pairs X) := IsClosed.completeSpace_coe
  have : Nonempty (pairs X) := ⟨asPair (Homeomorph.refl X)⟩
  obtain ⟨q, hq⟩ := (dense_iInter_of_isOpen (open_avoids p) (dense_avoids hp)).nonempty
  exact ⟨asHomeo q, fun n hn ↦ mem_iInter.mp hq n n ⟨hn, le_rfl⟩⟩

/-- An infinite compact metrizable strongly locally homogeneous space admits a
homeomorphism of infinite order. -/
theorem not_torsion_of_infinite_compact_metrizable_slh {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [MetrizableSpace X] [StronglyLocallyHomogeneousSpace X] [Infinite X] :
    ¬TorsionHomeomorphismGroup X := by
  obtain ⟨p, hp⟩ : ∃ p : X, ¬IsOpen ({p} : Set X) := by
    by_contra! h
    have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr h
    have : Finite X := finite_of_compact_of_discrete
    exact _root_.not_finite X
  obtain ⟨f, hf⟩ := exists_homeomorph_no_return hp
  intro h
  obtain ⟨n, hn, he⟩ := h.out f
  exact hf n hn (congrFun he p)

/-- A compact metrizable strongly locally homogeneous space with torsion homeomorphism
group is finite. -/
theorem finite_of_compact_metrizable_slh_torsion {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [MetrizableSpace X] [StronglyLocallyHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] : Finite X := by
  by_contra h
  have : Infinite X := ⟨h⟩
  exact not_torsion_of_infinite_compact_metrizable_slh (X := X) inferInstance

end TopologyByExample.HomeoGroups

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompletelyNormalConnectedScattered
section _Consolidated_004

/-!
# Strong connectedness of completely normal, connected, scattered spaces

This file proves in ZFC that every completely normal, connected, scattered topological space is
strongly connected.

The proof defines the open set `U` of points possessing an open neighbourhood on which every
continuous real-valued function is constant. By Urysohn's lemma and connectedness, `U` contains no
nonempty closed subset of `X` whenever `U ≠ univ`. If `U ≠ univ`, scatteredness supplies a point
`p ∈ Uᶜ` isolated in `Uᶜ`, and complete normality applied to the separated pair `{p}` and
`Oᶜ \ closure {p}` yields an open neighbourhood `W` of `p` with `closure W ⊆ U ∪ closure {p}`.
Any continuous `g : C(X, ℝ)` taking a value `g z ≠ g p` at some `z ∈ W` would produce the nonempty
closed subset `closure W ∩ g ⁻¹' {g z} ⊆ U`, a contradiction. Hence `p ∈ U`, forcing `U = univ`,
so every continuous real-valued function on `X` is locally constant and thus constant.

## Main statements

* `stronglyConnectedSpace_of_completelyNormalSpace_preconnectedSpace_scatteredSpace`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a completely normal space, every open neighbourhood `O` of a point `p` contains an open
neighbourhood `W` of `p` with `closure W ⊆ O ∪ closure {p}`. -/
private theorem exists_open_closure_subset_union_closure_singleton [CompletelyNormalSpace X]
    {p : X} {O : Set X} (hO : IsOpen O) (hpO : p ∈ O) :
    ∃ W : Set X, IsOpen W ∧ p ∈ W ∧ W ⊆ O ∧ closure W ⊆ O ∪ closure ({p} : Set X) := by
  let A : Set X := Oᶜ \ closure ({p} : Set X)
  have hdisjAp : Disjoint (closure A) ({p} : Set X) := by
    rw [Set.disjoint_singleton_right]
    intro hpcl
    obtain ⟨a, haO, haA⟩ := mem_closure_iff.mp hpcl O hO hpO
    exact haA.1 haO
  have hdisjpA : Disjoint A (closure ({p} : Set X)) := by
    rw [Set.disjoint_left]
    intro a haA
    exact haA.2
  obtain ⟨G, W₀, hG, hW₀, hAG, hpW₀, hGW₀⟩ :=
    separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal hdisjAp hdisjpA)
  let W : Set X := W₀ ∩ O
  refine ⟨W, hW₀.inter hO, ⟨hpW₀ (mem_singleton p), hpO⟩, inter_subset_right, ?_⟩
  intro y hycl
  by_cases hyO : y ∈ O
  · exact Or.inl hyO
  · right
    by_contra hyncl
    have hyG : y ∈ G := hAG ⟨hyO, hyncl⟩
    obtain ⟨w, hwG, hwW⟩ := mem_closure_iff.mp hycl G hG hyG
    exact hGW₀.le_bot ⟨hwG, hwW.1⟩

/-- Every completely normal, connected, scattered space is strongly connected. -/
theorem stronglyConnectedSpace_of_completelyNormalSpace_preconnectedSpace_scatteredSpace
    [CompletelyNormalSpace X] [PreconnectedSpace X] [ScatteredSpace X] :
    StronglyConnectedSpace X := by
  let U : Set X :=
    {x : X | ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∀ g : C(X, ℝ), ∀ y ∈ V, g y = g x}
  have hU_open : IsOpen U := by
    rw [isOpen_iff_forall_mem_open]
    intro x ⟨V, hV, hxV, hVc⟩
    refine ⟨V, fun y hyV ↦ ⟨V, hV, hyV, fun g z hzV ↦ (hVc g z hzV).trans (hVc g y hyV).symm⟩,
      hV, hxV⟩
  have hno_closed : ∀ K : Set X, IsClosed K → K.Nonempty → K ⊆ U → U = univ := by
    intro K hK hKne hKU
    by_contra hUne
    have hUc_ne : Uᶜ.Nonempty := nonempty_compl.mpr hUne
    have hdisj : Disjoint K Uᶜ := disjoint_compl_right.mono_left hKU
    obtain ⟨g, hg0, hg1, -⟩ :=
      exists_continuous_zero_one_of_isClosed hK hU_open.isClosed_compl hdisj
    let C : Set X := g ⁻¹' {0}
    have hC_closed : IsClosed C := isClosed_singleton.preimage g.continuous
    have hC_open : IsOpen C := by
      rw [isOpen_iff_forall_mem_open]
      intro y hyC
      have hyU : y ∈ U := by
        by_contra hyUc
        have h1 : g y = 1 := hg1 hyUc
        have h0 : g y = 0 := hyC
        norm_num [h0] at h1
      obtain ⟨V, hV, hyV, hVc⟩ := hyU
      refine ⟨V, fun z hzV ↦ ?_, hV, hyV⟩
      change g z = 0
      exact (hVc g z hzV).trans hyC
    rcases isClopen_iff.mp ⟨hC_closed, hC_open⟩ with hemp | huniv
    · obtain ⟨k, hkK⟩ := hKne
      have hkC : k ∈ C := hg0 hkK
      rw [hemp] at hkC
      exact hkC
    · obtain ⟨q, hqUc⟩ := hUc_ne
      have hqC : q ∈ C := huniv.symm ▸ mem_univ q
      have h1 : g q = 1 := hg1 hqUc
      have h0 : g q = 0 := hqC
      norm_num [h0] at h1
  have hU_univ : U = univ := by
    by_contra hUne
    obtain ⟨p, hpUc, V, hV, hVUc⟩ :=
      scatteredSpace_iff_exists_isolated.mp ‹_› Uᶜ (nonempty_compl.mpr hUne)
    obtain ⟨O, hOV, hOo, hpO⟩ := mem_nhds_iff.mp hV
    have hOsub : O ⊆ U ∪ {p} := by
      intro y hyO
      by_cases hyU : y ∈ U
      · exact Or.inl hyU
      · exact Or.inr (mem_singleton_iff.mp (hVUc ⟨hOV hyO, hyU⟩))
    obtain ⟨W, hWo, hpW, hWO, hWcl⟩ :=
      exists_open_closure_subset_union_closure_singleton hOo hpO
    have hWconst : ∀ g : C(X, ℝ), ∀ z ∈ W, g z = g p := by
      intro g z hzW
      by_contra hne
      let K : Set X := closure W ∩ g ⁻¹' {g z}
      have hK_closed : IsClosed K :=
        isClosed_closure.inter (isClosed_singleton.preimage g.continuous)
      have hK_ne : K.Nonempty := ⟨z, subset_closure hzW, rfl⟩
      have hK_sub : K ⊆ U := by
        intro y ⟨hycl, hyg⟩
        rcases hWcl hycl with hyO | hyclp
        · rcases hOsub hyO with hyU | rfl
          · exact hyU
          · exact (hne hyg.symm).elim
        · have hclp_sub : closure ({p} : Set X) ⊆ g ⁻¹' {g p} :=
            closure_minimal (singleton_subset_iff.mpr rfl)
              (isClosed_singleton.preimage g.continuous)
          have hgp : g y = g p := hclp_sub hyclp
          exact (hne (hyg.symm.trans hgp)).elim
      exact hUne (hno_closed K hK_closed hK_ne hK_sub)
    exact hpUc ⟨W, hWo, hpW, hWconst⟩
  refine ⟨fun g x y ↦ ?_⟩
  have hloc : IsLocallyConstant g := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro a
    have haU : a ∈ U := hU_univ.symm ▸ mem_univ a
    obtain ⟨V, hV, haV, hVc⟩ := haU
    filter_upwards [hV.mem_nhds haV] with b hbV
    exact hVc g b hbV
  exact hloc.apply_eq_of_isPreconnected isPreconnected_univ (mem_univ x) (mem_univ y)

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.CountableClopenComponents
section _Consolidated_005

/-!
# Components under a countable group with open orbits

An orbit has a minimal nonempty clopen subset by countability and compactness
for clopen covers. Homogeneity then gives a clopen neighbourhood that is
connected at each point. Another clopen cover argument yields finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set CdhLocallyCompact

variable {X : Type*} [TopologicalSpace X] [CountableHomeomorphismGroup X]

private theorem exists_connected_clopen [HomogeneousSpace X] [Nonempty X] :
    ∃ U : Set X, IsClopen U ∧ IsConnected U := by
  classical
  by_contra! h
  have := homogeneous_countableHomeo_countable (X := X)
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let C := {U : Set X // IsClopen U ∧ U.Nonempty}
  have step (n : ℕ) (U : C) : ∃ V : C, V.val ⊆ U.val ∧ e n ∉ V.val := by
    obtain ⟨a, b, ha, hb, hna, hnb, hd, hab⟩ := U.property.1.not_isPreconnected_iff.mp
      (fun hp ↦ h U.val U.property.1 ⟨U.property.2, hp⟩)
    by_cases hx : e n ∈ a
    · exact ⟨⟨b, hb, hnb⟩, hab.symm ▸ subset_union_right, disjoint_left.mp hd hx⟩
    exact ⟨⟨a, ha, hna⟩, hab.symm ▸ subset_union_left, hx⟩
  choose nextStep hs hm using step
  let U : ℕ → C := Nat.rec ⟨univ, isClopen_univ, univ_nonempty⟩ nextStep
  have hu : Antitone (fun n ↦ (U n).val) := antitone_nat_of_succ_le fun n ↦ hs n (U n)
  choose r hr using he
  obtain ⟨t, ht⟩ := finite_clopen_subcover (fun x ↦ (U (r x + 1)).valᶜ)
    (fun x ↦ (U (r x + 1)).property.1.compl)
    (fun x hx ↦ hm (r x) (U (r x)) (mem_of_eq_of_mem (hr x) hx))
  obtain ⟨x, hx⟩ := (U (t.sup (fun z ↦ r z + 1))).property.2
  obtain ⟨z, hz, hn⟩ := mem_iUnion₂.mp (ht (mem_univ x))
  exact hn (hu (Finset.le_sup (f := fun z ↦ r z + 1) hz) hx)

private theorem component_clopen [HomogeneousSpace X] (x : X) :
    IsClopen (connectedComponent x) := by
  have : Nonempty X := ⟨x⟩
  obtain ⟨U, hu, hc⟩ := exists_connected_clopen (X := X)
  obtain ⟨y, hy⟩ := hc.nonempty
  obtain ⟨e, rfl⟩ := HomogeneousSpace.out y x
  have he : IsClopen (e '' U) := ⟨e.isClosedMap _ hu.isClosed, e.isOpenMap _ hu.isOpen⟩
  have hx := mem_image_of_mem e hy
  have eq := Subset.antisymm (he.connectedComponent_subset hx)
    ((hc.image e e.continuous.continuousOn).subset_connectedComponent hx)
  rwa [eq]

variable [OpenOrbitsSpace X]

private theorem orbit_components (p : X) :
    (connectedComponent '' orbit p).Finite ∧ ∀ y ∈ orbit p, IsClopen (connectedComponent y) := by
  have ho : IsClopen (orbit p) :=
    CdhOrbits.isClopen_of_invariant (fun e _ ↦ (map_mem_orbit_iff e).symm)
  have := countableHomeo_of_isClopen ho
  have := CdhOrbits.homogeneous_orbit p
  have h (x : orbit p) : IsOpen (Subtype.val '' connectedComponent x) :=
    ho.isOpen.isOpenMap_subtypeVal _ (component_clopen x).isOpen
  have hs (x : orbit p) : Subtype.val '' connectedComponent x ⊆ connectedComponent x.val :=
    continuous_subtypeVal.image_connectedComponent_subset x
  constructor
  · obtain ⟨s, hs'⟩ := finite_clopen_subcover connectedComponent
      (component_clopen (X := orbit p)) (fun _ ↦ mem_connectedComponent)
    refine (s.finite_toSet.image (fun x ↦ connectedComponent x.val)).subset ?_
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp (hs' (mem_univ (⟨y, hy⟩ : orbit p)))
    exact ⟨x, hx, connectedComponent_eq (hs x (mem_image_of_mem _ hyx))⟩
  intro y hy
  refine ⟨isClosed_connectedComponent, isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_⟩
  let w : orbit p := ⟨z, ho.connectedComponent_subset hy hz⟩
  rw [connectedComponent_eq hz]
  exact ⟨_, hs w, h w, mem_image_of_mem _ (mem_connectedComponent (x := w))⟩

/-- A countable homeomorphism group with open orbits gives finitely many clopen components. -/
theorem finite_clopen_components_of_countableHomeo_openOrbits :
    (range (connectedComponent : X → Set X)).Finite ∧
      ∀ x : X, IsClopen (connectedComponent x) := by
  obtain ⟨s, hs, hcov⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (finitelyManyOrbits_of_countableHomeo_openOrbits (X := X))
  refine ⟨(hs.biUnion (fun p _ ↦ (orbit_components p).1)).subset ?_,
    fun x ↦ (orbit_components x).2 x (mem_orbit_self x)⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨p, hp, hx⟩ := hcov x
  exact mem_iUnion₂.mpr ⟨p, hp, mem_image_of_mem _ hx⟩

/-- A totally disconnected space with countable homeomorphism group and open orbits is finite. -/
theorem finite_of_countableHomeo_openOrbits_totallyDisconnected [TotallyDisconnectedSpace X] :
    Finite X := by
  have : DiscreteTopology X := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    rw [← connectedComponent_eq_singleton]
    exact (finite_clopen_components_of_countableHomeo_openOrbits.2 x).isOpen
  exact discrete_countableHomeo_finite

end TopologyByExample.HomeoGroups

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.EarringArcs
section _Consolidated_006

/-!
# Arc-connected neighbourhoods in the Hawaiian earring

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Metric Filter

namespace TopologyByExample.HawaiianEarring

open Earring

private theorem injectivelyPathConnectedSpace_left {δ : ℝ} (hδ : 0 < δ) :
    InjectivelyPathConnectedSpace {p : HawaiianEarring | p.val.1 < δ} := by
  let B := {p : HawaiianEarring | p.val.1 < δ}
  let o : B := ⟨origin, hδ⟩
  suffices h : ∀ y : B, ArcJoined o y from ⟨fun a b ↦ (h a).symm.trans (h b)⟩
  intro y
  obtain ⟨n, hn⟩ := mem_iUnion.mp y.val.property
  obtain ⟨σ, hσ, he⟩ := exists_arc hn
  have hx := fst_mem_Icc hn
  let f : Icc 0 y.val.val.1 → B := fun t ↦
    ⟨⟨arc (radius n) σ t, mem_iUnion.mpr ⟨n, arc_mem_circle hσ ⟨t.property.1,
      t.property.2.trans hx.2⟩⟩⟩, t.property.2.trans_lt y.property⟩
  have hf : Continuous f :=
    (((continuous_arc _ _).comp continuous_subtypeVal).subtype_mk _).subtype_mk _
  have hi : Function.Injective f := fun a b h ↦ Subtype.ext
    (congrArg (fun z : B ↦ z.val.val.1) h)
  let a : Icc 0 y.val.val.1 := ⟨0, le_rfl, hx.1⟩
  let b : Icc 0 y.val.val.1 := ⟨_, hx.1, le_rfl⟩
  have hab : ArcJoined a b :=
    (injectivelyPathConnectedSpace_of_convex (convex_Icc
        (0 : ℝ) y.val.val.1)).exists_injective_path a b
  have h := hab.map hf hi
  have ho : f a = o := Subtype.ext (Subtype.ext (arc_zero _ _))
  have hy : f b = y := Subtype.ext (Subtype.ext he.symm)
  rwa [ho, hy] at h

private noncomputable def circleChart (n : ℕ) (r : ℝ) : HawaiianEarring :=
  ⟨lineMap n r, mem_iUnion.mpr ⟨n, lineMap_mem_circle n r⟩⟩

private theorem inv_chart (n : ℕ) (r : ℝ) :
    inversion (circleChart n r) = (((n : ℝ) + 1) / 2, r) :=
  inversion_inversion (fun h ↦ by
    have he := congrArg Prod.fst h
    change ((n : ℝ) + 1) / 2 = 0 at he
    linarith [Nat.cast_nonneg (α := ℝ) n])

private theorem chart_ne_zero (n : ℕ) (r : ℝ) : (circleChart n r).val ≠ (0, 0) := by
  intro h
  have he := congrArg Prod.fst (inv_chart n r)
  rw [h] at he
  simp only [inversion, zero_pow, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
    add_zero, div_zero] at he
  linarith [Nat.cast_nonneg (α := ℝ) n]

private theorem isOpenEmbedding_circleChart (n : ℕ) : IsOpenEmbedding (circleChart n) := by
  have hf : Continuous (circleChart n) := (continuous_lineMap n).subtype_mk _
  have hi : Function.Injective (circleChart n) := by
    intro a b h
    have he := congrArg (fun z : HawaiianEarring ↦ (inversion z).2) h
    simpa only [inv_chart] using he
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap hf hi ?_
  intro A hA
  rw [isOpen_iff_mem_nhds]
  rintro z ⟨r, hr, rfl⟩
  have hn0 := chart_ne_zero n r
  have hc : ContinuousAt (fun p : HawaiianEarring ↦ inversion p.val) (circleChart n r) :=
    (continuousAt_inversion hn0).comp continuous_subtypeVal.continuousAt
  let c := ((n : ℝ) + 1) / 2
  have ht : ∀ᶠ z : HawaiianEarring in 𝓝 (circleChart n r),
      z.val ≠ (0, 0) ∧ (inversion z).1 ∈ ball c (1 / 4) ∧ (inversion z).2 ∈ A := by
    apply Filter.Eventually.and ((isOpen_ne.preimage continuous_subtypeVal).mem_nhds hn0)
    apply Filter.Eventually.and
    · apply hc.fst.preimage_mem_nhds
      rw [inv_chart]
      exact ball_mem_nhds _ (by norm_num)
    · apply hc.snd.preimage_mem_nhds
      rw [inv_chart]
      exact hA.mem_nhds hr
  filter_upwards [ht] with z hz
  obtain ⟨m, hm⟩ := mem_iUnion.mp z.property
  have hclose := hz.2.1
  rw [mem_ball, inversion_fst hm hz.1, Real.dist_eq, abs_lt] at hclose
  have hm' : (m : ℝ) < n + 1 := by dsimp only [c] at hclose; linarith
  have hn' : (n : ℝ) < m + 1 := by dsimp only [c] at hclose; linarith
  have hm'' : m < n + 1 := by exact_mod_cast hm'
  have hn'' : n < m + 1 := by exact_mod_cast hn'
  have : m = n := by omega
  subst m
  exact ⟨_, hz.2.2, Subtype.ext (eq_lineMap hm hz.1).symm⟩

/-- The Hawaiian earring is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace HawaiianEarring
    := by
  let : LocallyInjectivelyPathConnectedSpace ℝ
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
  refine ⟨fun p U hU hp ↦ ?_⟩
  by_cases h : p.val = (0, 0)
  · obtain ⟨V, hV, hVU⟩ := (mem_nhds_subtype _ _ _).mp (hU.mem_nhds hp)
    rw [h] at hV
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hV
    let δ := min ε (ε ^ 2 / 2)
    have hδ : 0 < δ := lt_min hε (by positivity)
    refine ⟨_, isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const,
      by simpa [h] using hδ, ?_, injectivelyPathConnectedSpace_left hδ⟩
    intro y hy
    have hscale : 2 * δ ≤ ε ^ 2 := by
      have := min_le_right ε (ε ^ 2 / 2)
      dsimp only [δ]
      linarith
    exact hVU (hball (dist_zero_lt y.property hε (min_le_left _ _) hscale hy))
  · obtain ⟨n, hn⟩ := mem_iUnion.mp p.property
    have he : p = circleChart n (inversion p).2 := Subtype.ext (eq_lineMap hn h)
    exact he ▸ LocallyInjectivelyPathConnectedSpace.exists_open_image
        (isOpenEmbedding_circleChart n)
      (inversion p).2 hU (he ▸ hp)

end TopologyByExample.HawaiianEarring

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.LocallyOneEuclideanConnected
section _Consolidated_007

/-!
# Locally 1-Euclidean spaces are locally connected

A space in which every point has a chart onto an open subset of the real line is locally connected:
the images of small intervals under the inverse of a chart form a base of connected neighbourhoods.

## Main statements

* `TopologyByExample.locallyConnectedSpace_of_charts`: a locally 1-Euclidean space is locally
  connected.

## Tags

locally Euclidean, locally connected

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A locally 1-Euclidean space is locally connected. -/
theorem locallyConnectedSpace_of_charts (h : LocalModels.Charts X ℝ) : LocallyConnectedSpace X := by
  choose e he using fun x : X ↦
    (h.out x : ∃ e : OpenPartialHomeomorph X ℝ, x ∈ e.source)
  refine locallyConnectedSpace_of_connected_bases
    (fun x s ↦ (e x).symm '' s)
    (fun x (s : Set ℝ) ↦ (IsOpen s ∧ e x x ∈ s ∧ IsConnected s) ∧ s ⊆ (e x).target)
    (fun x ↦ ?_) fun x s hs ↦ ?_
  · have hy : e x x ∈ (e x).target := (e x).map_source (he x)
    have hb := ((LocallyConnectedSpace.open_connected_basis (e x x)).restrict_subset
      ((e x).open_target.mem_nhds hy)).map (e x).symm
    rwa [(e x).symm.map_nhds_eq hy, (e x).left_inv (he x)] at hb
  · exact hs.1.2.2.isPreconnected.image _ ((e x).continuousOn_symm.mono hs.2)

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.OnePointCompactificationRealTvsArcs
section _Consolidated_008

/-!
# Local connectedness by embedded arcs of one-point compactifications of real TVSs

If `E` is a Hausdorff real topological vector space that is not locally compact, then its
one-point compactification `OnePoint E` is locally connected by embedded arcs.

* At finite points `x : E`, balanced open neighbourhoods of `0` translate to star-shaped open
  neighbourhoods of `x` in `E` (open in `OnePoint E`), which are connected by embedded arcs
  using one or two line segments.
* At `∞`, every open neighbourhood `U = (E \ C) ∪ {∞}` (with `C ⊆ E` compact) is itself
  connected by embedded arcs: because `E` is not locally compact, from any `p ∉ C` there is a
  ray `{p + s • v : s ≥ 0}` avoiding `C`. Such a ray together with `∞` is an embedded arc in
  `OnePoint E`. Two finite points of `U` are joined either by two segments in `E \ C` (if their
  rays meet) or by the concatenation of their two rays through `∞` (if their rays are disjoint).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology OnePoint

namespace TopologyByExample.SatW1

section RealTVS

variable {E : Type*} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E]
  [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

omit [IsTopologicalAddGroup E] in
/-- Every neighbourhood of `0` in a real topological vector space contains a balanced open
neighbourhood of `0`. -/
private theorem exists_balanced_open_nhds {U : Set E} (hU : U ∈ 𝓝 (0 : E)) :
    ∃ B : Set E, IsOpen B ∧ (0 : E) ∈ B ∧ B ⊆ U ∧
      ∀ r : ℝ, |r| ≤ 1 → ∀ x ∈ B, r • x ∈ B := by
  have hcont : ContinuousAt (fun p : ℝ × E ↦ p.1 • p.2) (0, 0) :=
    continuous_smul.continuousAt
  have hpre : (fun p : ℝ × E ↦ p.1 • p.2) ⁻¹' U ∈ 𝓝 ((0 : ℝ), (0 : E)) := by
    apply hcont
    simpa only [zero_smul] using hU
  rw [nhds_prod_eq, Filter.mem_prod_iff] at hpre
  obtain ⟨A, hA, V, hV, hAV⟩ := hpre
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.mp hA
  obtain ⟨W, hWV, hWo, h0W⟩ := mem_nhds_iff.mp hV
  let B : Set E := ⋃ (r : ℝ) (_ : 0 < |r| ∧ |r| < δ), (fun x : E ↦ r • x) '' W
  refine ⟨B, ?_, ?_, ?_, ?_⟩
  · refine isOpen_iUnion fun r ↦ isOpen_iUnion fun hr ↦ ?_
    have hr0 : r ≠ 0 := abs_pos.mp hr.1
    exact (Homeomorph.smulOfNeZero r hr0).isOpenMap W hWo
  · refine mem_iUnion.mpr ⟨δ / 2, mem_iUnion.mpr ⟨⟨by
      rw [abs_of_pos (half_pos hδ)]; exact half_pos hδ,
      by rw [abs_of_pos (half_pos hδ)]; exact half_lt_self hδ⟩, 0, h0W, smul_zero _⟩⟩
  · rintro y hy
    obtain ⟨r, hr⟩ := mem_iUnion.mp hy
    obtain ⟨hrb, w, hwW, rfl⟩ := mem_iUnion.mp hr
    have hrA : r ∈ A := hball (by simpa [Metric.mem_ball, Real.dist_eq] using hrb.2)
    exact hAV (show (r, w) ∈ A ×ˢ V from ⟨hrA, hWV hwW⟩)
  · intro a ha x hx
    by_cases ha0 : a = 0
    · subst ha0
      rw [zero_smul]
      exact mem_iUnion.mpr ⟨δ / 2, mem_iUnion.mpr ⟨⟨by
        rw [abs_of_pos (half_pos hδ)]; exact half_pos hδ,
        by rw [abs_of_pos (half_pos hδ)]; exact half_lt_self hδ⟩, 0, h0W, smul_zero _⟩⟩
    · obtain ⟨r, hr⟩ := mem_iUnion.mp hx
      obtain ⟨⟨hr1, hr2⟩, w, hwW, rfl⟩ := mem_iUnion.mp hr
      refine mem_iUnion.mpr ⟨a * r, mem_iUnion.mpr ⟨⟨?_, ?_⟩, w, hwW, mul_smul a r w⟩⟩
      · rw [abs_mul]
        exact mul_pos (abs_pos.mpr ha0) hr1
      · rw [abs_mul]
        calc |a| * |r| ≤ 1 * |r| := mul_le_mul_of_nonneg_right ha (abs_nonneg r)
          _ = |r| := one_mul _
          _ < δ := hr2

/-- A closed line segment `[a, b]` inside `S` gives an injective path from `a` to `b`. -/
private theorem exists_injective_path_segment {S : Set E} {a b : E}
    (ha : a ∈ S) (hb : b ∈ S) (hab : a ≠ b)
    (hseg : ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • a + t • b ∈ S) :
    ∃ γ : Path (⟨a, ha⟩ : S) ⟨b, hb⟩, Function.Injective γ := by
  let f : unitInterval → S := fun t ↦ ⟨(1 - t.val) • a + t.val • b, hseg t.val t.property⟩
  have hf : Continuous f :=
    (((continuous_const.sub continuous_subtypeVal).smul continuous_const).add
      (continuous_subtypeVal.smul continuous_const)).subtype_mk _
  refine ⟨⟨⟨f, hf⟩, Subtype.ext (by simp [f]), Subtype.ext (by simp [f])⟩, fun s t hst ↦ ?_⟩
  have hval : (1 - s.val) • a + s.val • b = (1 - t.val) • a + t.val • b :=
    congrArg Subtype.val hst
  have hdiff : (s.val - t.val) • (b - a) = 0 := by
    have h1 : (s.val - t.val) • (b - a) =
        ((1 - s.val) • a + s.val • b) - ((1 - t.val) • a + t.val • b) := by module
    rw [h1, hval, sub_self]
  rcases smul_eq_zero.mp hdiff with h0 | h0
  · exact Subtype.ext (sub_eq_zero.mp h0)
  · exact False.elim (hab (sub_eq_zero.mp h0).symm)

/-- If a subset `S` of a Hausdorff real TVS contains the two closed segments `[x₀, a]` and
`[x₀, b]`, then `a` and `b` (when distinct) are joined by an embedded arc in `S`. -/
private theorem exists_embedded_arc_two_segments [T2Space E] {S : Set E}
    {x₀ a b : E} (ha : a ∈ S) (hb : b ∈ S) (hab : a ≠ b)
    (hsegA : ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • x₀ + t • a ∈ S)
    (hsegB : ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • x₀ + t • b ∈ S) :
    ∃ γ : Path (⟨a, ha⟩ : S) ⟨b, hb⟩, IsEmbedding γ := by
  suffices h : ∃ γ : Path (⟨a, ha⟩ : S) ⟨b, hb⟩, Function.Injective γ by
    obtain ⟨γ, hγ⟩ := h
    exact ⟨γ, (γ.continuous.isClosedEmbedding hγ).isEmbedding⟩
  by_cases hax : a = x₀
  · subst hax; exact exists_injective_path_segment ha hb hab hsegB
  · by_cases hbx : b = x₀
    · subst hbx
      refine exists_injective_path_segment ha hb hab fun t ht ↦ ?_
      have := hsegA (1 - t) ⟨sub_nonneg.mpr ht.2, sub_le_self 1 ht.1⟩
      simpa only [add_comm, sub_sub_cancel] using this
    · by_cases hcol : ∃ c : ℝ, 0 < c ∧ b - x₀ = c • (a - x₀)
      · obtain ⟨c, hcpos, hc⟩ := hcol
        have hcne : c ≠ 1 := by
          intro h1
          rw [h1, one_smul] at hc
          exact hab (sub_left_injective hc).symm
        let g : unitInterval → E := fun t ↦ x₀ + ((1 - t.val) + t.val * c) • (a - x₀)
        have hgS : ∀ t : unitInterval, g t ∈ S := fun t ↦ by
          set lam : ℝ := (1 - t.val) + t.val * c
          have hlam_pos : 0 < lam := by
            have ht0 := t.property.1
            have ht1 := t.property.2
            by_cases h : t.val = 0
            · simp only [h, sub_zero, zero_mul, add_zero, zero_lt_one, lam]
            · have : 0 < t.val := lt_of_le_of_ne ht0 (Ne.symm h)
              nlinarith
          by_cases hlam1 : lam ≤ 1
          · have hmem := hsegA lam ⟨hlam_pos.le, hlam1⟩
            have heq : g t = (1 - lam) • x₀ + lam • a := by
              change x₀ + lam • (a - x₀) = (1 - lam) • x₀ + lam • a
              module
            rw [heq]
            exact hmem
          · have h1lt : 1 < (1 - t.val) + t.val * c := not_le.mp hlam1
            have hlam_le_c : lam ≤ c := by
              change (1 - t.val) + t.val * c ≤ c
              have ht0 := t.property.1
              have ht1 := t.property.2
              have hc1 : 1 < c := by nlinarith
              nlinarith
            have hdiv : lam / c ∈ Icc (0 : ℝ) 1 :=
              ⟨div_nonneg hlam_pos.le hcpos.le, (div_le_one hcpos).mpr hlam_le_c⟩
            have hmem := hsegB (lam / c) hdiv
            have heq : g t = (1 - lam / c) • x₀ + (lam / c) • b := by
              change x₀ + lam • (a - x₀) = (1 - lam / c) • x₀ + (lam / c) • b
              have h1 : (lam / c) • (b - x₀) = lam • (a - x₀) := by
                rw [hc, smul_smul, div_mul_cancel₀ _ hcpos.ne']
              rw [← h1]
              module
            rw [heq]
            exact hmem
        let f : unitInterval → S := fun t ↦ ⟨g t, hgS t⟩
        have hf : Continuous f :=
          (continuous_const.add
            (((continuous_const.sub continuous_subtypeVal).add
              (continuous_subtypeVal.mul continuous_const)).smul continuous_const)).subtype_mk _
        refine ⟨⟨⟨f, hf⟩, Subtype.ext ?_, Subtype.ext ?_⟩, fun s t hst ↦ ?_⟩
        · change x₀ + ((1 - (0 : ℝ)) + 0 * c) • (a - x₀) = a
          simp only [sub_zero, zero_mul, add_zero, one_smul, add_sub_cancel]
        · change x₀ + ((1 - (1 : ℝ)) + 1 * c) • (a - x₀) = b
          simp only [sub_self, one_mul, zero_add, ← hc, add_sub_cancel]
        · have hval : g s = g t := congrArg Subtype.val hst
          have hdiff : ((s.val - t.val) * (c - 1)) • (a - x₀) = 0 := by
            have h1 : ((s.val - t.val) * (c - 1)) • (a - x₀) = g s - g t := by
              dsimp only [g]
              module
            rw [h1, hval, sub_self]
          rcases smul_eq_zero.mp hdiff with h0 | h0
          · rcases mul_eq_zero.mp h0 with hst' | hc1
            · exact Subtype.ext (sub_eq_zero.mp hst')
            · exact False.elim (hcne (sub_eq_zero.mp hc1))
          · exact False.elim (hax (sub_eq_zero.mp h0))
      · let g : unitInterval → E := fun t ↦
          if t.val ≤ 1 / 2 then (2 * t.val) • x₀ + (1 - 2 * t.val) • a
          else (2 - 2 * t.val) • x₀ + (2 * t.val - 1) • b
        have hg_cont : Continuous g := by
          refine Continuous.if_le
            (((continuous_const.mul continuous_subtypeVal).smul continuous_const).add
              ((continuous_const.sub (continuous_const.mul continuous_subtypeVal)).smul
                continuous_const))
            (((continuous_const.sub (continuous_const.mul continuous_subtypeVal)).smul
              continuous_const).add
              (((continuous_const.mul continuous_subtypeVal).sub continuous_const).smul
                continuous_const))
            continuous_subtypeVal continuous_const fun t ht ↦ ?_
          rw [ht]
          norm_num
        have hgS : ∀ t : unitInterval, g t ∈ S := fun t ↦ by
          dsimp only [g]
          split_ifs with h
          · have := hsegA (1 - 2 * t.val) ⟨by linarith, by linarith [t.property.1]⟩
            have heq : (2 * t.val) • x₀ + (1 - 2 * t.val) • a =
                (1 - (1 - 2 * t.val)) • x₀ + (1 - 2 * t.val) • a := by module
            rw [heq]
            exact this
          · have := hsegB (2 * t.val - 1) ⟨by linarith, by linarith [t.property.2]⟩
            have heq : (2 - 2 * t.val) • x₀ + (2 * t.val - 1) • b =
                (1 - (2 * t.val - 1)) • x₀ + (2 * t.val - 1) • b := by module
            rw [heq]
            exact this
        let f : unitInterval → S := fun t ↦ ⟨g t, hgS t⟩
        have hf : Continuous f := hg_cont.subtype_mk _
        refine ⟨⟨⟨f, hf⟩, Subtype.ext ?_, Subtype.ext ?_⟩, fun s t hst ↦ ?_⟩
        · change g 0 = a
          simp only [one_div, Icc.coe_zero, inv_nonneg, Nat.ofNat_nonneg, ↓reduceIte, mul_zero,
              zero_smul, sub_zero, one_smul, zero_add, g]
        · change g 1 = b
          have h1 : ¬ ((1 : ℝ) ≤ 1 / 2) := by norm_num
          have hcoe : (1 : unitInterval).val = 1 := rfl
          simp only [g, hcoe, h1, ↓reduceIte]
          norm_num
        · have hval : g s = g t := congrArg Subtype.val hst
          by_cases hs : s.val ≤ 1 / 2 <;> by_cases ht : t.val ≤ 1 / 2
          · simp only [g, hs, ht, ↓reduceIte] at hval
            have hdiff : (2 * (t.val - s.val)) • (a - x₀) = 0 := by
              have h1 : (2 * (t.val - s.val)) • (a - x₀) =
                  ((2 * s.val) • x₀ + (1 - 2 * s.val) • a) -
                  ((2 * t.val) • x₀ + (1 - 2 * t.val) • a) := by module
              rw [h1, hval, sub_self]
            rcases smul_eq_zero.mp hdiff with h0 | h0
            · exact Subtype.ext (by linarith)
            · exact False.elim (hax (sub_eq_zero.mp h0))
          · simp only [g, hs, ht, ↓reduceIte] at hval
            have ht' : 1 / 2 < t.val := not_le.mp ht
            have hrel : (2 * t.val - 1) • (b - x₀) = (1 - 2 * s.val) • (a - x₀) := by
              have h1 : (2 * t.val - 1) • (b - x₀) - (1 - 2 * s.val) • (a - x₀) =
                  ((2 - 2 * t.val) • x₀ + (2 * t.val - 1) • b) -
                  ((2 * s.val) • x₀ + (1 - 2 * s.val) • a) := by module
              rw [← hval, sub_self] at h1
              exact sub_eq_zero.mp h1
            by_cases hs' : s.val = 1 / 2
            · rw [hs'] at hrel
              have h0 : (2 * t.val - 1) • (b - x₀) = 0 := by simpa only [smul_eq_zero, one_div,
                  ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, mul_inv_cancel₀, sub_self,
                  zero_smul] using hrel
              rcases smul_eq_zero.mp h0 with h1 | h1
              · linarith
              · exact False.elim (hbx (sub_eq_zero.mp h1))
            · have hslt : s.val < 1 / 2 := lt_of_le_of_ne hs hs'
              refine False.elim (hcol ⟨(1 - 2 * s.val) / (2 * t.val - 1),
                div_pos (by linarith) (by linarith), ?_⟩)
              have h2 : (2 * t.val - 1) ≠ 0 := by linarith
              calc b - x₀ = (2 * t.val - 1)⁻¹ • ((2 * t.val - 1) • (b - x₀)) := by
                    rw [smul_smul, inv_mul_cancel₀ h2, one_smul]
                _ = (2 * t.val - 1)⁻¹ • ((1 - 2 * s.val) • (a - x₀)) := by rw [hrel]
                _ = ((1 - 2 * s.val) / (2 * t.val - 1)) • (a - x₀) := by
                    rw [smul_smul, div_eq_inv_mul]
          · simp only [g, hs, ht, ↓reduceIte] at hval
            have hs' : 1 / 2 < s.val := not_le.mp hs
            have hrel : (2 * s.val - 1) • (b - x₀) = (1 - 2 * t.val) • (a - x₀) := by
              have h1 : (2 * s.val - 1) • (b - x₀) - (1 - 2 * t.val) • (a - x₀) =
                  ((2 - 2 * s.val) • x₀ + (2 * s.val - 1) • b) -
                  ((2 * t.val) • x₀ + (1 - 2 * t.val) • a) := by module
              rw [hval, sub_self] at h1
              exact sub_eq_zero.mp h1
            by_cases ht' : t.val = 1 / 2
            · rw [ht'] at hrel
              have h0 : (2 * s.val - 1) • (b - x₀) = 0 := by simpa only [smul_eq_zero, one_div,
                  ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, mul_inv_cancel₀, sub_self,
                  zero_smul] using hrel
              rcases smul_eq_zero.mp h0 with h1 | h1
              · linarith
              · exact False.elim (hbx (sub_eq_zero.mp h1))
            · have htlt : t.val < 1 / 2 := lt_of_le_of_ne ht ht'
              refine False.elim (hcol ⟨(1 - 2 * t.val) / (2 * s.val - 1),
                div_pos (by linarith) (by linarith), ?_⟩)
              have h2 : (2 * s.val - 1) ≠ 0 := by linarith
              calc b - x₀ = (2 * s.val - 1)⁻¹ • ((2 * s.val - 1) • (b - x₀)) := by
                    rw [smul_smul, inv_mul_cancel₀ h2, one_smul]
                _ = (2 * s.val - 1)⁻¹ • ((1 - 2 * t.val) • (a - x₀)) := by rw [hrel]
                _ = ((1 - 2 * t.val) / (2 * s.val - 1)) • (a - x₀) := by
                    rw [smul_smul, div_eq_inv_mul]
          · simp only [g, hs, ht, ↓reduceIte] at hval
            have hdiff : (2 * (s.val - t.val)) • (b - x₀) = 0 := by
              have h1 : (2 * (s.val - t.val)) • (b - x₀) =
                  ((2 - 2 * s.val) • x₀ + (2 * s.val - 1) • b) -
                  ((2 - 2 * t.val) • x₀ + (2 * t.val - 1) • b) := by module
              rw [h1, hval, sub_self]
            rcases smul_eq_zero.mp hdiff with h0 | h0
            · exact Subtype.ext (by linarith)
            · exact False.elim (hbx (sub_eq_zero.mp h0))

/-- In a Hausdorff real TVS that is not locally compact, from any point outside a compact set
there is a nonzero direction whose ray misses the compact set. -/
private theorem exists_ray_disjoint_compact [T2Space E] (hnlc : ¬ LocallyCompactSpace E)
    {C : Set E} (hC : IsCompact C) {p : E} (hp : p ∉ C) :
    ∃ v : E, v ≠ 0 ∧ ∀ s : ℝ, 0 ≤ s → p + s • v ∉ C := by
  by_cases hCe : C = ∅
  · subst hCe
    have hnt : Nontrivial E := by
      by_contra h
      rw [not_nontrivial_iff_subsingleton] at h
      exact hnlc inferInstance
    obtain ⟨v, hv⟩ := exists_ne (0 : E)
    exact ⟨v, hv, fun _ _ h ↦ h⟩
  · obtain ⟨c₀, hc₀⟩ := Set.ne_empty_iff_nonempty.mp hCe
    by_contra hcon
    push Not at hcon
    let C' : Set E := (fun x ↦ x - p) '' C
    have hC' : IsCompact C' := hC.image (continuous_id.sub continuous_const)
    have h0C' : (0 : E) ∉ C' := by
      rintro ⟨c, hc, hcp⟩
      exact hp (sub_eq_zero.mp hcp ▸ hc)
    obtain ⟨B, hBo, h0B, hBC', hBbal⟩ :=
      exists_balanced_open_nhds (hC'.isClosed.isOpen_compl.mem_nhds h0C')
    let K : Set E := (fun q : ℝ × E ↦ q.1 • q.2) '' (Icc (0 : ℝ) 1 ×ˢ C')
    have hKcomp : IsCompact K := (isCompact_Icc.prod hC').image continuous_smul
    have hBK : B ⊆ K := by
      intro y hyB
      by_cases hy0 : y = 0
      · subst hy0
        exact ⟨(0, c₀ - p), ⟨⟨le_rfl, zero_le_one⟩, ⟨c₀, hc₀, rfl⟩⟩, zero_smul ℝ _⟩
      · obtain ⟨s, hs0, hsC⟩ := hcon y hy0
        have hsC' : s • y ∈ C' := ⟨p + s • y, hsC, by simp only [add_sub_cancel_left]⟩
        have hspos : 0 < s := by
          rcases lt_or_eq_of_le hs0 with h | h
          · exact h
          · subst h; rw [zero_smul] at hsC'; exact False.elim (h0C' hsC')
        have hsgt : 1 < s := by
          by_contra hle
          push Not at hle
          have hmem : s • y ∈ B := hBbal s (by rw [abs_of_pos hspos]; exact hle) y hyB
          exact hBC' hmem hsC'
        refine ⟨(s⁻¹, s • y), ⟨⟨inv_nonneg.mpr hspos.le, inv_le_one_of_one_le₀ hsgt.le⟩, hsC'⟩, ?_⟩
        dsimp only
        rw [smul_smul, inv_mul_cancel₀ hspos.ne', one_smul]
    have hKnhds : K ∈ 𝓝 (0 : E) := mem_of_superset (hBo.mem_nhds h0B) hBK
    have : WeaklyLocallyCompactSpace E :=
      ⟨fun x ↦ ⟨(Homeomorph.addLeft x) '' K, hKcomp.image (continuous_const.add continuous_id), by
        simpa using (Homeomorph.addLeft x).isOpenMap.image_mem_nhds hKnhds⟩⟩
    exact hnlc inferInstance

/-- In a Hausdorff real TVS, a nonzero ray `{p + s • v : s ≥ 0}` eventually leaves every compact
set. -/
private theorem eventually_ray_not_mem_compact [T2Space E] {p v : E} (hv : v ≠ 0)
    {K : Set E} (hK : IsCompact K) :
    ∃ M : ℝ, 0 < M ∧ ∀ s : ℝ, M < s → p + s • v ∉ K := by
  let K' : Set E := (fun x ↦ x - p) '' K
  have hK' : IsCompact K' := hK.image (continuous_id.sub continuous_const)
  have hU : ({v}ᶜ : Set E) ∈ 𝓝 (0 : E) := isClosed_singleton.isOpen_compl.mem_nhds hv.symm
  have hcover : ∀ x ∈ K', ∃ δ : ℝ, 0 < δ ∧ ∃ W : Set E, IsOpen W ∧ x ∈ W ∧
      ∀ r : ℝ, |r| < δ → ∀ y ∈ W, r • y ≠ v := by
    intro x _
    have hpre : (fun q : ℝ × E ↦ q.1 • q.2) ⁻¹' {v}ᶜ ∈ 𝓝 ((0 : ℝ), x) := by
      apply continuous_smul.continuousAt
      simpa only [zero_smul] using hU
    rw [nhds_prod_eq, Filter.mem_prod_iff] at hpre
    obtain ⟨A, hA, V, hV, hAV⟩ := hpre
    obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.mp hA
    obtain ⟨W, hWV, hWo, hxW⟩ := mem_nhds_iff.mp hV
    refine ⟨δ, hδ, W, hWo, hxW, fun r hr y hyW ↦ ?_⟩
    have hrA : r ∈ A := hball (by simpa [Metric.mem_ball, Real.dist_eq] using hr)
    exact hAV (show (r, y) ∈ A ×ˢ V from ⟨hrA, hWV hyW⟩)
  choose! δ hδ W hWo hxW hW using hcover
  obtain ⟨F, hcov⟩ := hK'.elim_finite_subcover (fun x : K' ↦ W x.val)
    (fun x ↦ hWo x.val x.property) fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxW x hx⟩
  by_cases hFe : F.Nonempty
  · let δ₀ : ℝ := F.inf' hFe (fun x : K' ↦ δ x.val)
    have hδ₀ : 0 < δ₀ := (Finset.lt_inf'_iff hFe).mpr fun x _ ↦ hδ x.val x.property
    refine ⟨1 / δ₀, one_div_pos.mpr hδ₀, fun s hs hmem ↦ ?_⟩
    have hspos : 0 < s := (one_div_pos.mpr hδ₀).trans hs
    have hmem' : s • v ∈ K' := ⟨p + s • v, hmem, by simp only [add_sub_cancel_left]⟩
    obtain ⟨x, hxF, hxW'⟩ := mem_iUnion₂.mp (hcov hmem')
    have hinv_lt : |s⁻¹| < δ x.val := by
      rw [abs_of_pos (inv_pos.mpr hspos)]
      calc s⁻¹ < δ₀ := (inv_lt_comm₀ hspos hδ₀).mpr (by simpa only [one_div] using hs)
        _ ≤ δ x.val := Finset.inf'_le (fun y : K' ↦ δ y.val) hxF
    have hne := hW x.val x.property s⁻¹ hinv_lt (s • v) hxW'
    rw [smul_smul, inv_mul_cancel₀ hspos.ne', one_smul] at hne
    exact hne rfl
  · rw [Finset.not_nonempty_iff_eq_empty] at hFe
    refine ⟨1, zero_lt_one, fun s _ hmem ↦ ?_⟩
    have hmem' : s • v ∈ K' := ⟨p + s • v, hmem, by simp only [add_sub_cancel_left]⟩
    have := hcov hmem'
    simp only [hFe, Finset.notMem_empty, iUnion_of_empty, iUnion_empty, mem_empty_iff_false] at this

/-- In a Hausdorff real TVS, every nonzero ray `{p + s • v : s ≥ 0}` is closed. -/
private theorem isClosed_ray [T2Space E] (p : E) {v : E} (hv : v ≠ 0) :
    IsClosed ((fun s : ℝ ↦ p + s • v) '' Ici (0 : ℝ)) := by
  let f : ℝ → E := fun s ↦ p + s • v
  have hf : Continuous f := continuous_const.add (continuous_id.smul continuous_const)
  rw [← closure_subset_iff_isClosed]
  intro x hx
  have hpre : (fun q : E × E ↦ q.1 + q.2) ⁻¹' {v}ᶜ ∈ 𝓝 ((0 : E), (0 : E)) := by
    apply continuous_add.continuousAt
    simpa only [add_zero] using isClosed_singleton.isOpen_compl.mem_nhds hv.symm
  rw [nhds_prod_eq, Filter.mem_prod_iff] at hpre
  obtain ⟨U₁, hU₁, U₂, hU₂, hU₁₂⟩ := hpre
  obtain ⟨B, hBo, h0B, hBU, hBbal⟩ := exists_balanced_open_nhds (inter_mem hU₁ hU₂)
  let N : Set E := (fun y ↦ x + y) '' B
  have hNo : IsOpen N := (Homeomorph.addLeft x).isOpenMap B hBo
  have hxN : x ∈ N := ⟨0, h0B, add_zero x⟩
  obtain ⟨y₁, hy₁N, ⟨s₁, hs₁, rfl⟩⟩ := mem_closure_iff.mp hx N hNo hxN
  have hsub : N ∩ f '' Ici (0 : ℝ) ⊆ f '' Icc (0 : ℝ) (s₁ + 1) := by
    rintro _ ⟨⟨b, hbB, hbx⟩, ⟨s, hs0, rfl⟩⟩
    obtain ⟨b₁, hb₁B, hb₁x⟩ := hy₁N
    have hlt : |s - s₁| < 1 := by
      by_contra hge
      push Not at hge
      have hne : s - s₁ ≠ 0 := by
        intro h0; rw [h0, abs_zero] at hge; linarith
      have hinv1 : |(s - s₁)⁻¹| ≤ 1 := by
        rw [abs_inv]; exact inv_le_one_of_one_le₀ hge
      have hinv2 : |-(s - s₁)⁻¹| ≤ 1 := by
        rw [abs_neg]; exact hinv1
      have h1 : (s - s₁)⁻¹ • b ∈ U₁ := (hBU (hBbal _ hinv1 b hbB)).1
      have h2 : (-(s - s₁)⁻¹) • b₁ ∈ U₂ := (hBU (hBbal _ hinv2 b₁ hb₁B)).2
      have hsum : (s - s₁)⁻¹ • b + (-(s - s₁)⁻¹) • b₁ = v := by
        have hb_eq : b = f s - x := eq_sub_of_add_eq' hbx
        have hb₁_eq : b₁ = f s₁ - x := eq_sub_of_add_eq' hb₁x
        have hdiff : b - b₁ = (s - s₁) • v := by
          rw [hb_eq, hb₁_eq]
          dsimp only [f]
          module
        calc (s - s₁)⁻¹ • b + (-(s - s₁)⁻¹) • b₁
            = (s - s₁)⁻¹ • (b - b₁) := by module
          _ = (s - s₁)⁻¹ • ((s - s₁) • v) := by rw [hdiff]
          _ = v := by rw [smul_smul, inv_mul_cancel₀ hne, one_smul]
      exact hU₁₂ (show (_, _) ∈ U₁ ×ˢ U₂ from ⟨h1, h2⟩) hsum
    exact ⟨s, ⟨hs0, by linarith [(abs_lt.mp hlt).2]⟩, rfl⟩
  have hcl : IsClosed (f '' Icc (0 : ℝ) (s₁ + 1)) := (isCompact_Icc.image hf).isClosed
  have hxcl : x ∈ closure (f '' Icc (0 : ℝ) (s₁ + 1)) := by
    rw [mem_closure_iff]
    intro O hOo hxO
    obtain ⟨z, hz, hzO⟩ := mem_closure_iff.mp hx (O ∩ N) (hOo.inter hNo) ⟨hxO, hxN⟩
    exact ⟨z, hz.1, hsub ⟨hz.2, hzO⟩⟩
  rw [hcl.closure_eq] at hxcl
  obtain ⟨s, hs, rfl⟩ := hxcl
  exact ⟨s, hs.1, rfl⟩

/-- Around any point on a nonzero line `s ↦ p + s • v` in a Hausdorff real TVS, there is an open
neighbourhood in `E` whose preimage on the line lies inside any prescribed open interval. -/
private theorem exists_open_nhds_ray_param [T2Space E] (p : E) {v : E} (hv : v ≠ 0)
    (s₀ : ℝ) {η : ℝ} (hη : 0 < η) :
    ∃ W : Set E, IsOpen W ∧ p + s₀ • v ∈ W ∧ ∀ s : ℝ, p + s • v ∈ W → |s - s₀| < η := by
  have hne : η • v ≠ 0 := smul_ne_zero hη.ne' hv
  obtain ⟨B, hBo, h0B, hBsub, hBbal⟩ :=
    exists_balanced_open_nhds (isClosed_singleton.isOpen_compl.mem_nhds hne.symm)
  let W : Set E := (fun y ↦ (p + s₀ • v) + y) '' B
  refine ⟨W, (Homeomorph.addLeft (p + s₀ • v)).isOpenMap B hBo, ⟨0, h0B, add_zero _⟩, ?_⟩
  rintro s ⟨b, hbB, hbeq⟩
  by_contra hge
  push Not at hge
  have hdiff_ne : s - s₀ ≠ 0 := by
    intro h0; rw [h0, abs_zero] at hge; linarith
  have hb_eq : b = (s - s₀) • v := by
    have h1 : b = (p + s • v) - (p + s₀ • v) := eq_sub_of_add_eq' hbeq
    rw [h1]
    module
  have hle : |η / (s - s₀)| ≤ 1 := by
    rw [abs_div, abs_of_pos hη]
    exact (div_le_one (hη.trans_le hge)).mpr hge
  have hmem : (η / (s - s₀)) • b ∈ B := hBbal _ hle b hbB
  rw [hb_eq, smul_smul, div_mul_cancel₀ _ hdiff_ne] at hmem
  exact hBsub hmem rfl

/-- Helper: a ray `p + (t / (1 - t)) • v` (for `t < 1`) together with `∞` at `t = 1` is an
embedded arc in `OnePoint E`. -/
private theorem exists_embedded_arc_ray_to_infty [T2Space E] (p : E) {v : E} (hv : v ≠ 0) :
    ∃ γ : Path (p : OnePoint E) ∞, IsEmbedding γ ∧
      ∀ t : unitInterval, t.val < 1 → γ t = (p + (t.val / (1 - t.val)) • v : E) := by
  let f : unitInterval → OnePoint E := fun t ↦
    if t.val < 1 then (p + (t.val / (1 - t.val)) • v : E) else ∞
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro t
    by_cases ht : t.val < 1
    · have hopen : IsOpen {s : unitInterval | s.val < 1} :=
        isOpen_lt continuous_subtypeVal continuous_const
      have hcont_on : ContinuousOn (fun s : unitInterval ↦
          (p + (s.val / (1 - s.val)) • v : OnePoint E)) {s : unitInterval | s.val < 1} := by
        refine continuous_coe.comp_continuousOn ?_
        refine continuousOn_const.add ?_
        refine ContinuousOn.smul ?_ continuousOn_const
        refine continuous_subtypeVal.continuousOn.div
          (continuousOn_const.sub continuous_subtypeVal.continuousOn) fun s hs ↦ ?_
        exact sub_ne_zero.mpr (ne_of_gt hs)
      have heq : f =ᶠ[𝓝 t] fun s : unitInterval ↦ (p + (s.val / (1 - s.val)) • v : OnePoint E) :=
        Filter.eventuallyEq_of_mem (hopen.mem_nhds ht) fun s hs ↦ by
          change (if s.val < 1 then _ else _) = _
          simp only [show s.val < 1 from hs, ↓reduceIte]
      exact (hcont_on.continuousAt (hopen.mem_nhds ht)).congr heq.symm
    · have ht1 : t = 1 := Subtype.ext (le_antisymm t.property.2 (not_lt.mp ht))
      subst ht1
      rw [ContinuousAt, show f 1 = ∞ by simp [f]]
      rw [tendsto_nhds]
      intro U hUo hUinf
      have hK : IsCompact (((↑) ⁻¹' U : Set E)ᶜ) := ((isOpen_iff_of_mem hUinf).mp hUo).2
      obtain ⟨M, hM, hMray⟩ := eventually_ray_not_mem_compact (p := p) hv hK
      have hlt : M / (1 + M) < 1 := by
        rw [div_lt_one (by linarith)]
        linarith
      refine mem_of_superset ((isOpen_lt continuous_const continuous_subtypeVal).mem_nhds hlt)
        fun s hs ↦ ?_
      change M / (1 + M) < s.val at hs
      change f s ∈ U
      by_cases hs1 : s.val < 1
      · simp only [f, hs1, ↓reduceIte]
        have hgt : M < s.val / (1 - s.val) := by
          rw [lt_div_iff₀ (by linarith)]
          have h1 : M < s.val * (1 + M) := (div_lt_iff₀ (by linarith)).mp hs
          linarith
        exact not_not.mp (hMray _ hgt)
      · simp only [f, hs1, ↓reduceIte]
        exact hUinf
  have hf_inj : Function.Injective f := by
    intro a b hab
    by_cases ha : a.val < 1 <;> by_cases hb : b.val < 1
    · simp only [f, ha, hb, ↓reduceIte] at hab
      have hval := OnePoint.coe_injective hab
      have hdiff : (a.val / (1 - a.val) - b.val / (1 - b.val)) • v = 0 := by
        have h1 : (a.val / (1 - a.val) - b.val / (1 - b.val)) • v =
            (p + (a.val / (1 - a.val)) • v) - (p + (b.val / (1 - b.val)) • v) := by module
        rw [h1, hval, sub_self]
      have hrat : a.val / (1 - a.val) = b.val / (1 - b.val) :=
        sub_eq_zero.mp ((smul_eq_zero.mp hdiff).resolve_right hv)
      have h1a : 1 - a.val ≠ 0 := by linarith
      have h1b : 1 - b.val ≠ 0 := by linarith
      rw [div_eq_div_iff h1a h1b] at hrat
      exact Subtype.ext (by linarith)
    · simp only [f, ha, hb, ↓reduceIte] at hab
      exact False.elim (OnePoint.coe_ne_infty _ hab)
    · simp only [f, ha, hb, ↓reduceIte] at hab
      exact False.elim (OnePoint.coe_ne_infty _ hab.symm)
    · exact Subtype.ext (le_antisymm a.property.2 (not_lt.mp ha) |>.trans
        (le_antisymm b.property.2 (not_lt.mp hb)).symm)
  have hf_ind : IsInducing f := by
    rw [isInducing_iff_nhds]
    intro t
    refine le_antisymm hf_cont.continuousAt.tendsto.le_comap ?_
    intro U hU
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
    rw [Filter.mem_comap]
    by_cases ht : t.val < 1
    · let s₀ := t.val / (1 - t.val)
      have hcont_inv : ContinuousAt (fun s : ℝ ↦ s / (1 + s)) s₀ :=
        continuousAt_id.div (continuousAt_const.add continuousAt_id) (by
          have : 0 ≤ s₀ := div_nonneg t.property.1 (by linarith)
          linarith)
      have hinv_eq : s₀ / (1 + s₀) = t.val := by
        have h1t : 1 - t.val ≠ 0 := by linarith
        dsimp only [s₀]
        field_simp
        ring
      obtain ⟨η, hη, hηball⟩ := Metric.continuousAt_iff.mp hcont_inv ε hε
      obtain ⟨W, hWo, hs₀W, hWparam⟩ := exists_open_nhds_ray_param p hv s₀ hη
      refine ⟨((↑) : E → OnePoint E) '' W,
        (isOpenEmbedding_coe.isOpenMap W hWo).mem_nhds ?_, fun r hr ↦ hball ?_⟩
      · simp only [f, ht, ↓reduceIte]
        exact mem_image_of_mem _ hs₀W
      · change f r ∈ ((↑) : E → OnePoint E) '' W at hr
        by_cases hr1 : r.val < 1
        · simp only [f, hr1, ↓reduceIte] at hr
          obtain ⟨w, hwW, hweq⟩ := hr
          have hw : p + (r.val / (1 - r.val)) • v ∈ W := OnePoint.coe_injective hweq ▸ hwW
          have hdist : dist (r.val / (1 - r.val)) s₀ < η := by
            rw [Real.dist_eq]; exact hWparam _ hw
          have hlt := hηball hdist
          have hreq : (r.val / (1 - r.val)) / (1 + r.val / (1 - r.val)) = r.val := by
            have h1r : 1 - r.val ≠ 0 := by linarith
            field_simp
            ring
          rw [hreq, hinv_eq] at hlt
          simpa only [Metric.mem_ball, Subtype.dist_eq, gt_iff_lt] using hlt
        · simp only [f, hr1, ↓reduceIte] at hr
          obtain ⟨w, -, hweq⟩ := hr
          exact False.elim (OnePoint.coe_ne_infty w hweq)
    · have ht1 : t = 1 := Subtype.ext (le_antisymm t.property.2 (not_lt.mp ht))
      subst ht1
      let t₀ : ℝ := max 0 (1 - ε / 2)
      have ht₀_lt : t₀ < 1 := max_lt zero_lt_one (by linarith)
      let K : Set E := (fun s : ℝ ↦ p + s • v) '' Icc 0 (t₀ / (1 - t₀))
      have hKcomp : IsCompact K :=
        isCompact_Icc.image (continuous_const.add (continuous_id.smul continuous_const))
      let W : Set (OnePoint E) := (((↑) : E → OnePoint E) '' K)ᶜ
      have hWo : IsOpen W := by
        rw [isOpen_iff_of_mem (by simp [W])]
        have hpre : (((↑) : E → OnePoint E) ⁻¹' W)ᶜ = K := by
          ext x; simp only [preimage_compl, compl_compl, mem_preimage, mem_image,
              OnePoint.coe_injective.eq_iff, exists_eq_right, W]
        rw [hpre]
        exact ⟨hKcomp.isClosed, hKcomp⟩
      refine ⟨W, hWo.mem_nhds (by simp [W, f]), fun r hr ↦ hball ?_⟩
      change f r ∈ W at hr
      by_cases hr1 : r.val < 1
      · simp only [f, hr1, ↓reduceIte] at hr
        have hrgt : t₀ < r.val := by
          by_contra hle
          push Not at hle
          apply hr
          refine ⟨p + (r.val / (1 - r.val)) • v, ⟨r.val / (1 - r.val),
            ⟨div_nonneg r.property.1 (by linarith), ?_⟩, rfl⟩, rfl⟩
          rw [div_le_div_iff₀ (by linarith) (by linarith)]
          nlinarith
        have hcoe : (1 : unitInterval).val = 1 := rfl
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hcoe,
          abs_of_neg (by linarith [r.property.2])]
        have : 1 - ε / 2 ≤ t₀ := le_max_right _ _
        linarith
      · have hr_eq : r = 1 := Subtype.ext (le_antisymm r.property.2 (not_lt.mp hr1))
        subst hr_eq
        exact Metric.mem_ball_self hε
  refine ⟨⟨⟨f, hf_cont⟩, ?_, ?_⟩, ⟨hf_ind, hf_inj⟩, fun t ht ↦ by
    change f t = _
    simp only [f, ht, ↓reduceIte]⟩
  · change f 0 = (p : OnePoint E)
    simp only [unitInterval.coe_lt_one, zero_lt_one, ↓reduceIte, Icc.coe_zero, sub_zero, div_one,
        zero_smul, add_zero, f]
  · change f 1 = ∞
    simp only [unitInterval.coe_lt_one, lt_self_iff_false, ↓reduceIte, f]

/-- Helper: two disjoint rays `p + s • v_p` and `q + s • v_q` (`s ≥ 0`) concatenate through `∞`
to form an embedded arc from `p` to `q` in `OnePoint E`. -/
private theorem exists_embedded_arc_two_rays_via_infty [T2Space E]
    (p q : E) {vp vq : E} (hvp : vp ≠ 0) (hvq : vq ≠ 0)
    (hdisj : Disjoint ((fun s : ℝ ↦ p + s • vp) '' Ici (0 : ℝ))
      ((fun s : ℝ ↦ q + s • vq) '' Ici (0 : ℝ))) :
    ∃ γ : Path (p : OnePoint E) (q : OnePoint E), IsEmbedding γ ∧
      (∀ t : unitInterval, t.val < 1 / 2 → γ t = (p + (2 * t.val / (1 - 2 * t.val)) • vp : E)) ∧
      (∀ t : unitInterval, t.val = 1 / 2 → γ t = ∞) ∧
      (∀ t : unitInterval, 1 / 2 < t.val →
        γ t = (q + (2 * (1 - t.val) / (2 * t.val - 1)) • vq : E)) := by
  obtain ⟨γp, hγp_emb, hγp_eq⟩ := exists_embedded_arc_ray_to_infty p hvp
  obtain ⟨γq, hγq_emb, hγq_eq⟩ := exists_embedded_arc_ray_to_infty q hvq
  let h₁ : unitInterval → unitInterval := fun t ↦
    ⟨min 1 (2 * t.val), le_min zero_le_one (by linarith [t.property.1]), min_le_left _ _⟩
  let h₂ : unitInterval → unitInterval := fun t ↦
    ⟨min 1 (2 * (1 - t.val)), le_min zero_le_one (by linarith [t.property.2]), min_le_left _ _⟩
  have hh₁ : Continuous h₁ :=
    (continuous_const.min (continuous_const.mul continuous_subtypeVal)).subtype_mk _
  have hh₂ : Continuous h₂ :=
    (continuous_const.min
      (continuous_const.mul (continuous_const.sub continuous_subtypeVal))).subtype_mk _
  let f : unitInterval → OnePoint E := fun t ↦
    if t.val ≤ 1 / 2 then γp (h₁ t) else γq (h₂ t)
  have hf_cont : Continuous f := by
    refine Continuous.if_le (γp.continuous.comp hh₁) (γq.continuous.comp hh₂)
      continuous_subtypeVal continuous_const fun t ht ↦ ?_
    have h1 : h₁ t = 1 := Subtype.ext (by simp [h₁, ht])
    have h2 : h₂ t = 1 := Subtype.ext (by simp [h₂, ht]; norm_num)
    rw [h1, h2, γp.target, γq.target]
  have hf_lt : ∀ t : unitInterval, t.val < 1 / 2 →
      f t = (p + (2 * t.val / (1 - 2 * t.val)) • vp : E) := fun t ht ↦ by
    have h1val : (h₁ t).val = 2 * t.val := min_eq_right (by linarith)
    have h1lt : (h₁ t).val < 1 := by linarith
    simp only [f, ht.le, ↓reduceIte]
    rw [hγp_eq (h₁ t) h1lt, h1val]
  have hf_eq : ∀ t : unitInterval, t.val = 1 / 2 → f t = ∞ := fun t ht ↦ by
    have h1 : h₁ t = 1 := Subtype.ext (by simp [h₁, ht])
    simp only [f, ht.le, ↓reduceIte, h1, γp.target]
  have hf_gt : ∀ t : unitInterval, 1 / 2 < t.val →
      f t = (q + (2 * (1 - t.val) / (2 * t.val - 1)) • vq : E) := fun t ht ↦ by
    have h2val : (h₂ t).val = 2 * (1 - t.val) := min_eq_right (by linarith)
    have h2lt : (h₂ t).val < 1 := by linarith
    simp only [f, not_le.mpr ht, ↓reduceIte]
    rw [hγq_eq (h₂ t) h2lt, h2val]
    have hsub : 1 - 2 * (1 - t.val) = 2 * t.val - 1 := by ring
    rw [hsub]
  have hf_inj : Function.Injective f := by
    intro a b hab
    rcases lt_trichotomy a.val (1 / 2) with ha | ha | ha <;>
    rcases lt_trichotomy b.val (1 / 2) with hb | hb | hb
    · have h2 := congrArg Subtype.val (hγp_emb.injective
        (by simpa only [f, ha.le, hb.le, ↓reduceIte] using hab))
      exact Subtype.ext (by
        have ha' : (h₁ a).val = 2 * a.val := min_eq_right (by linarith)
        have hb' : (h₁ b).val = 2 * b.val := min_eq_right (by linarith); linarith)
    · rw [hf_lt a ha, hf_eq b hb] at hab; exact absurd hab (OnePoint.coe_ne_infty _)
    · rw [hf_lt a ha, hf_gt b hb] at hab
      exact absurd (⟨_, div_nonneg (by linarith [b.property.2]) (by linarith),
        (OnePoint.coe_injective hab).symm⟩) (disjoint_left.mp hdisj
        ⟨_, div_nonneg (by linarith [a.property.1]) (by linarith), rfl⟩)
    · rw [hf_eq a ha, hf_lt b hb] at hab; exact absurd hab.symm (OnePoint.coe_ne_infty _)
    · exact Subtype.ext (ha.trans hb.symm)
    · rw [hf_eq a ha, hf_gt b hb] at hab; exact absurd hab.symm (OnePoint.coe_ne_infty _)
    · rw [hf_gt a ha, hf_lt b hb] at hab
      exact absurd (⟨_, div_nonneg (by linarith [a.property.2]) (by linarith),
        OnePoint.coe_injective hab⟩) (disjoint_left.mp hdisj
        ⟨_, div_nonneg (by linarith [b.property.1]) (by linarith), rfl⟩)
    · rw [hf_gt a ha, hf_eq b hb] at hab; exact absurd hab (OnePoint.coe_ne_infty _)
    · have h2 := congrArg Subtype.val (hγq_emb.injective
        (by simpa only [f, not_le.mpr ha, not_le.mpr hb, ↓reduceIte] using hab))
      exact Subtype.ext (by
        have ha' : (h₂ a).val = 2 * (1 - a.val) := min_eq_right (by linarith)
        have hb' : (h₂ b).val = 2 * (1 - b.val) := min_eq_right (by linarith); linarith)
  have hf_ind : IsInducing f := by
    rw [isInducing_iff_nhds]
    intro t
    refine le_antisymm hf_cont.continuousAt.tendsto.le_comap ?_
    intro U hU
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
    rw [Filter.mem_comap]
    rcases lt_trichotomy t.val (1 / 2) with ht | ht | ht
    · -- t < 1/2: intersect γp's open neighbourhood with the complement of the closed ray R_q
      let Rp : Set E := (fun s : ℝ ↦ p + s • vp) '' Ici (0 : ℝ)
      let Rq : Set E := (fun s : ℝ ↦ q + s • vq) '' Ici (0 : ℝ)
      have hRq_cl : IsClosed Rq := isClosed_ray q hvq
      have h1val : (h₁ t).val = 2 * t.val := min_eq_right (by linarith)
      have h1_ball : Metric.ball (h₁ t) (min (2 * ε) (1 - 2 * t.val)) ∈ 𝓝 (h₁ t) :=
        Metric.ball_mem_nhds _ (lt_min (by linarith) (by linarith))
      rw [hγp_emb.isInducing.nhds_eq_comap, Filter.mem_comap] at h1_ball
      obtain ⟨V₁, hV₁nhds, hV₁sub⟩ := h1_ball
      have hft_not_Rq : p + (2 * t.val / (1 - 2 * t.val)) • vp ∉ Rq :=
        disjoint_left.mp hdisj
          ⟨2 * t.val / (1 - 2 * t.val), div_nonneg (by linarith [t.property.1]) (by linarith), rfl⟩
      let V₂ : Set (OnePoint E) := ((↑) : E → OnePoint E) '' Rqᶜ
      have hV₂o : IsOpen V₂ := isOpenEmbedding_coe.isOpenMap _ hRq_cl.isOpen_compl
      have hV₂nhds : V₂ ∈ 𝓝 (f t) := by
        rw [hf_lt t ht]
        exact hV₂o.mem_nhds (mem_image_of_mem _ hft_not_Rq)
      have hV₁nhds' : V₁ ∈ 𝓝 (f t) := by
        have : f t = γp (h₁ t) := by simp only [f, ht.le, ↓reduceIte]
        rw [this]
        exact hV₁nhds
      refine ⟨V₁ ∩ V₂, inter_mem hV₁nhds' hV₂nhds, fun r ⟨hr1, hr2⟩ ↦ hball ?_⟩
      rcases lt_trichotomy r.val (1 / 2) with hr | hr | hr
      · have hfr : γp (h₁ r) ∈ V₁ := by
          rwa [show f r = γp (h₁ r) by simp only [f, hr.le, ↓reduceIte]] at hr1
        have hdist := hV₁sub hfr
        have hr1val : (h₁ r).val = 2 * r.val := min_eq_right (by linarith)
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hr1val, h1val] at hdist
        have hlt : |2 * r.val - 2 * t.val| < 2 * ε := hdist.trans_le (min_le_left _ _)
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        rw [show 2 * r.val - 2 * t.val = 2 * (r.val - t.val) by ring,
          abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at hlt
        linarith
      · rw [hf_eq r hr] at hr2
        obtain ⟨w, -, hweq⟩ := hr2; exact absurd hweq (OnePoint.coe_ne_infty w)
      · rw [hf_gt r hr] at hr2
        obtain ⟨w, hw, hweq⟩ := hr2
        exact False.elim (hw (OnePoint.coe_injective hweq ▸
          ⟨_, div_nonneg (by linarith [r.property.2]) (by linarith), rfl⟩))
    · have hε' : 0 < min (2 * ε) 1 := lt_min (by linarith) zero_lt_one
      have hp_nhds : Metric.ball (1 : unitInterval) (min (2 * ε) 1) ∈ 𝓝 (1 : unitInterval) :=
        Metric.ball_mem_nhds _ hε'
      have hq_nhds := hp_nhds
      rw [hγp_emb.isInducing.nhds_eq_comap, γp.target, Filter.mem_comap] at hp_nhds
      rw [hγq_emb.isInducing.nhds_eq_comap, γq.target, Filter.mem_comap] at hq_nhds
      obtain ⟨Vp, hVp, hVpsub⟩ := hp_nhds
      obtain ⟨Vq, hVq, hVqsub⟩ := hq_nhds
      refine ⟨Vp ∩ Vq, ?_, fun r ⟨hrp, hrq⟩ ↦ hball ?_⟩
      · rw [hf_eq t ht]; exact inter_mem hVp hVq
      · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, ht]
        rcases lt_trichotomy r.val (1 / 2) with hr | hr | hr
        · have hfr : γp (h₁ r) ∈ Vp := by
            rwa [show f r = γp (h₁ r) by simp only [f, hr.le, ↓reduceIte]] at hrp
          have hdist := hVpsub hfr
          have hr1val : (h₁ r).val = 2 * r.val := min_eq_right (by linarith)
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq,
            show (1 : unitInterval).val = 1 from rfl, hr1val] at hdist
          have hlt : |2 * r.val - 1| < 2 * ε := hdist.trans_le (min_le_left _ _)
          rw [show 2 * r.val - 1 = 2 * (r.val - 1 / 2) by ring,
            abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at hlt
          linarith
        · rw [hr, sub_self, abs_zero]; exact hε
        · have hfr : γq (h₂ r) ∈ Vq := by
            rwa [show f r = γq (h₂ r) by simp only [f, not_le.mpr hr, ↓reduceIte]] at hrq
          have hdist := hVqsub hfr
          have hr2val : (h₂ r).val = 2 * (1 - r.val) := min_eq_right (by linarith)
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq,
            show (1 : unitInterval).val = 1 from rfl, hr2val] at hdist
          have hlt : |2 * (1 - r.val) - 1| < 2 * ε := hdist.trans_le (min_le_left _ _)
          rw [show 2 * (1 - r.val) - 1 = -(2 * (r.val - 1 / 2)) by ring,
            abs_neg, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at hlt
          linarith
    · -- t > 1/2: symmetric, intersect γq's neighbourhood with complement of closed ray R_p
      let Rp : Set E := (fun s : ℝ ↦ p + s • vp) '' Ici (0 : ℝ)
      have hRp_cl : IsClosed Rp := isClosed_ray p hvp
      have h2val : (h₂ t).val = 2 * (1 - t.val) := min_eq_right (by linarith)
      have h2_ball : Metric.ball (h₂ t) (min (2 * ε) (2 * t.val - 1)) ∈ 𝓝 (h₂ t) :=
        Metric.ball_mem_nhds _ (lt_min (by linarith) (by linarith))
      rw [hγq_emb.isInducing.nhds_eq_comap, Filter.mem_comap] at h2_ball
      obtain ⟨V₁, hV₁nhds, hV₁sub⟩ := h2_ball
      have hft_not_Rp : q + (2 * (1 - t.val) / (2 * t.val - 1)) • vq ∉ Rp :=
        disjoint_right.mp hdisj
          ⟨2 * (1 - t.val) / (2 * t.val - 1),
            div_nonneg (by linarith [t.property.2]) (by linarith), rfl⟩
      let V₂ : Set (OnePoint E) := ((↑) : E → OnePoint E) '' Rpᶜ
      have hV₂o : IsOpen V₂ := isOpenEmbedding_coe.isOpenMap _ hRp_cl.isOpen_compl
      have hV₂nhds : V₂ ∈ 𝓝 (f t) := by
        rw [hf_gt t ht]
        exact hV₂o.mem_nhds (mem_image_of_mem _ hft_not_Rp)
      have hV₁nhds' : V₁ ∈ 𝓝 (f t) := by
        have : f t = γq (h₂ t) := by simp only [f, not_le.mpr ht, ↓reduceIte]
        rw [this]
        exact hV₁nhds
      refine ⟨V₁ ∩ V₂, inter_mem hV₁nhds' hV₂nhds, fun r ⟨hr1, hr2⟩ ↦ hball ?_⟩
      rcases lt_trichotomy r.val (1 / 2) with hr | hr | hr
      · rw [hf_lt r hr] at hr2
        obtain ⟨w, hw, hweq⟩ := hr2
        exact False.elim (hw (OnePoint.coe_injective hweq ▸
          ⟨_, div_nonneg (by linarith [r.property.1]) (by linarith), rfl⟩))
      · rw [hf_eq r hr] at hr2
        obtain ⟨w, -, hweq⟩ := hr2
        exact False.elim (OnePoint.coe_ne_infty w hweq)
      · have hfr : γq (h₂ r) ∈ V₁ := by
          rwa [show f r = γq (h₂ r) by simp only [f, not_le.mpr hr, ↓reduceIte]] at hr1
        have hdist := hV₁sub hfr
        have hr2val : (h₂ r).val = 2 * (1 - r.val) := min_eq_right (by linarith)
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hr2val, h2val] at hdist
        have hlt : |2 * (1 - r.val) - 2 * (1 - t.val)| < 2 * ε :=
          hdist.trans_le (min_le_left _ _)
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        have hrew : 2 * (1 - r.val) - 2 * (1 - t.val) = -(2 * (r.val - t.val)) := by ring
        rw [hrew, abs_neg, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at hlt
        linarith
  refine ⟨⟨⟨f, hf_cont⟩, ?_, ?_⟩, ⟨hf_ind, hf_inj⟩, hf_lt, hf_eq, hf_gt⟩
  · change f 0 = (p : OnePoint E)
    rw [hf_lt 0 (by norm_num)]
    simp only [Icc.coe_zero, mul_zero, sub_zero, div_one, zero_smul, add_zero]
  · change f 1 = (q : OnePoint E)
    rw [hf_gt 1 (by norm_num)]
    simp only [Icc.coe_one, sub_self, mul_zero, mul_one, zero_div, zero_smul, add_zero]

/-- Helper: reverse an embedded path. -/
private theorem isEmbedding_path_symm {Y : Type*} [TopologicalSpace Y] {a b : Y}
    {γ : Path a b} (hγ : IsEmbedding γ) : IsEmbedding γ.symm := by
  have hcont : Continuous (unitInterval.symm : unitInterval → unitInterval) :=
    (continuous_const.sub continuous_subtypeVal).subtype_mk _
  let hsymm : Homeomorph unitInterval unitInterval :=
    { toFun := unitInterval.symm
      invFun := unitInterval.symm
      left_inv := unitInterval.symm_symm
      right_inv := unitInterval.symm_symm
      continuous_toFun := hcont
      continuous_invFun := hcont }
  have heq : (γ.symm : unitInterval → Y) = γ ∘ hsymm := funext fun t ↦ Path.symm_apply γ t
  rw [heq]
  exact hγ.comp hsymm.isEmbedding

/-- Lift an embedded path in `Y` whose image lies in `U` to an embedded path in the subtype `U`. -/
private theorem lift_embedded_path {Y : Type*} [TopologicalSpace Y] {U : Set Y}
    {a b : U} {γ : Path a.val b.val} (hγ : IsEmbedding γ) (hU : ∀ t, γ t ∈ U) :
    ∃ γ' : Path a b, IsEmbedding γ' := by
  let γ' : Path a b :=
    { toFun := fun t ↦ ⟨γ t, hU t⟩
      continuous_toFun := γ.continuous.subtype_mk hU
      source' := Subtype.ext γ.source
      target' := Subtype.ext γ.target }
  exact ⟨γ', IsEmbedding.of_comp γ'.continuous continuous_subtypeVal hγ⟩

/-- The one-point compactification of a non-locally-compact Hausdorff real TVS is locally
connected by embedded arcs. -/
private theorem local_onePoint_tvs [T2Space E] (hnlc : ¬ LocallyCompactSpace E) :
    LocallyArcConnectedSpace (OnePoint E) := by
  refine ⟨fun z U hUo hzU ↦ ?_⟩
  cases z with
  | coe x =>
    have hU0 : ((↑) : E → OnePoint E) ⁻¹' U ∈ 𝓝 x :=
      (hUo.preimage continuous_coe).mem_nhds hzU
    have hU0' : (fun y ↦ x + y) ⁻¹' (((↑) : E → OnePoint E) ⁻¹' U) ∈ 𝓝 (0 : E) := by
      have hcont : ContinuousAt (fun y : E ↦ x + y) 0 :=
        (continuous_const.add continuous_id).continuousAt
      apply hcont
      simpa only [add_zero] using hU0
    obtain ⟨B, hBo, h0B, hBsub, hBbal⟩ := exists_balanced_open_nhds hU0'
    let V₀ : Set E := (fun y ↦ x + y) '' B
    have hV₀o : IsOpen V₀ := (Homeomorph.addLeft x).isOpenMap B hBo
    have hxV₀ : x ∈ V₀ := ⟨0, h0B, add_zero x⟩
    have hV₀sub : ((↑) : E → OnePoint E) '' V₀ ⊆ U := by
      rintro _ ⟨_, ⟨b, hbB, rfl⟩, rfl⟩
      exact hBsub hbB
    have hV₀star : ∀ y ∈ V₀, ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • x + t • y ∈ V₀ := by
      rintro _ ⟨b, hbB, rfl⟩ t ⟨ht0, ht1⟩
      refine ⟨t • b, hBbal t (by rw [abs_of_nonneg ht0]; exact ht1) b hbB, ?_⟩
      module
    have hV₀conn : ArcConnectedSpace V₀ := by
      refine ⟨fun a b hab ↦ ?_⟩
      exact exists_embedded_arc_two_segments a.property b.property
        (fun h ↦ hab (Subtype.ext h)) (hV₀star a.val a.property) (hV₀star b.val b.property)
    let e : V₀ ≃ₜ (((↑) : E → OnePoint E) '' V₀) :=
      isOpenEmbedding_coe.isEmbedding.homeomorphImage V₀
    exact ⟨((↑) : E → OnePoint E) '' V₀, isOpenEmbedding_coe.isOpenMap V₀ hV₀o,
      mem_image_of_mem _ hxV₀, hV₀sub, (EmbeddedArcs.connected_iff e).mp hV₀conn⟩
  | infty =>
    -- U itself is connected by embedded arcs!
    let C : Set E := (((↑) : E → OnePoint E) ⁻¹' U)ᶜ
    have hCcomp : IsCompact C := ((isOpen_iff_of_mem hzU).mp hUo).2
    refine ⟨U, hUo, hzU, Subset.rfl, ⟨fun u w huw ↦ ?_⟩⟩
    rcases u with ⟨u, huU⟩
    rcases w with ⟨w, hwU⟩
    cases u with
    | infty =>
      cases w with
      | infty => exact False.elim (huw rfl)
      | coe q =>
        have hqC : q ∉ C := fun h ↦ h hwU
        obtain ⟨vq, hvq, hrayQ⟩ := exists_ray_disjoint_compact hnlc hCcomp hqC
        obtain ⟨γ, hγ_emb, hγ_eq⟩ := exists_embedded_arc_ray_to_infty q hvq
        have hγU : ∀ t : unitInterval, γ t ∈ U := fun t ↦ by
          by_cases ht : t.val < 1
          · rw [hγ_eq t ht]
            exact not_not.mp (hrayQ _ (div_nonneg t.property.1 (by linarith)))
          · have ht1 : t = 1 := Subtype.ext (le_antisymm t.property.2 (not_lt.mp ht))
            rw [ht1, γ.target]
            exact hzU
        exact lift_embedded_path (isEmbedding_path_symm hγ_emb) fun t ↦ hγU (unitInterval.symm t)
    | coe p =>
      cases w with
      | infty =>
        have hpC : p ∉ C := fun h ↦ h huU
        obtain ⟨vp, hvp, hrayP⟩ := exists_ray_disjoint_compact hnlc hCcomp hpC
        obtain ⟨γ, hγ_emb, hγ_eq⟩ := exists_embedded_arc_ray_to_infty p hvp
        have hγU : ∀ t : unitInterval, γ t ∈ U := fun t ↦ by
          by_cases ht : t.val < 1
          · rw [hγ_eq t ht]
            exact not_not.mp (hrayP _ (div_nonneg t.property.1 (by linarith)))
          · have ht1 : t = 1 := Subtype.ext (le_antisymm t.property.2 (not_lt.mp ht))
            rw [ht1, γ.target]
            exact hzU
        exact lift_embedded_path hγ_emb hγU
      | coe q =>
        have hpq : p ≠ q := fun h ↦ huw (Subtype.ext (congrArg OnePoint.some h))
        have hpC : p ∉ C := fun h ↦ h huU
        have hqC : q ∉ C := fun h ↦ h hwU
        obtain ⟨vp, hvp, hrayP⟩ := exists_ray_disjoint_compact hnlc hCcomp hpC
        obtain ⟨vq, hvq, hrayQ⟩ := exists_ray_disjoint_compact hnlc hCcomp hqC
        let Rp : Set E := (fun s : ℝ ↦ p + s • vp) '' Ici (0 : ℝ)
        let Rq : Set E := (fun s : ℝ ↦ q + s • vq) '' Ici (0 : ℝ)
        by_cases hdisj : Disjoint Rp Rq
        · obtain ⟨γ, hγ_emb, hlt, heq, hgt⟩ :=
            exists_embedded_arc_two_rays_via_infty p q hvp hvq hdisj
          refine lift_embedded_path hγ_emb fun t ↦ ?_
          rcases lt_trichotomy t.val (1 / 2) with ht | ht | ht
          · rw [hlt t ht]
            exact not_not.mp (hrayP _ (div_nonneg (by linarith [t.property.1]) (by linarith)))
          · rw [heq t ht]
            exact hzU
          · rw [hgt t ht]
            exact not_not.mp (hrayQ _ (div_nonneg (by linarith [t.property.2]) (by linarith)))
        · rw [Set.not_disjoint_iff] at hdisj
          obtain ⟨x₀, ⟨s₀, hs₀, hx₀p⟩, ⟨t₀, ht₀, hx₀q⟩⟩ := hdisj
          have hsegP : ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • x₀ + t • p ∈ Cᶜ := fun t ⟨ht1, ht2⟩ ↦ by
            have heq : (1 - t) • x₀ + t • p = p + ((1 - t) * s₀) • vp := by
              rw [← hx₀p]; module
            rw [heq]
            exact hrayP _ (mul_nonneg (sub_nonneg.mpr ht2) hs₀)
          have hsegQ : ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • x₀ + t • q ∈ Cᶜ := fun t ⟨ht1, ht2⟩ ↦ by
            have heq : (1 - t) • x₀ + t • q = q + ((1 - t) * t₀) • vq := by
              rw [← hx₀q]; module
            rw [heq]
            exact hrayQ _ (mul_nonneg (sub_nonneg.mpr ht2) ht₀)
          obtain ⟨γ₀, hγ₀_emb⟩ := exists_embedded_arc_two_segments hpC hqC hpq hsegP hsegQ
          let γ : Path (p : OnePoint E) (q : OnePoint E) :=
            (γ₀.map continuous_subtypeVal).map continuous_coe
          have hγ_emb : IsEmbedding γ :=
            isOpenEmbedding_coe.isEmbedding.comp (IsEmbedding.subtypeVal.comp hγ₀_emb)
          exact lift_embedded_path hγ_emb fun t ↦ not_not.mp (γ₀ t).property

end RealTVS

/-- The one-point compactification of a non-locally-compact Hausdorff real topological vector space
is locally connected by embedded arcs. -/
theorem locallyArcConnected_onePoint_of_realVectorTopologySpace
    {X : Type*} [TopologicalSpace X] [h : RealVectorTopologySpace X] [T2Space X]
    (hnlc : ¬ LocallyCompactSpace X) :
    LocallyArcConnectedSpace (OnePoint X) := by
  obtain ⟨_, _, _, _⟩ := h.out
  exact local_onePoint_tvs hnlc

end TopologyByExample.SatW1

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.OnePointDispersion
section _Consolidated_009

/-!
# Dispersion at infinity in a one-point compactification

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped OnePoint

namespace TopologyByExample

/-- A connected one-point compactification of a totally disconnected space has a dispersion
point at infinity. -/
theorem hasDispersionPoint_onePoint {X : Type*} [TopologicalSpace X]
    [PreconnectedSpace (OnePoint X)] [TotallyDisconnectedSpace X] :
    HasDispersionPoint (OnePoint X) :=
  { ‹PreconnectedSpace (OnePoint X)› with exists_point := ⟨∞, by
      rw [OnePoint.compl_infty]
      exact OnePoint.isOpenEmbedding_coe.isEmbedding.isTotallyDisconnected_range.mpr
        inferInstance⟩ }

end TopologyByExample

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.OpenExtensionArcObstruction
section _Consolidated_010

/-!
# Arc-connectedness obstruction for the open extension

If `X` is totally path disconnected, then its open extension `OpenExtension X` is not arc
connected. Indeed, if `γ : I → OpenExtension X` is an injective path, then `γ ⁻¹' (range some)` is
an open subset of `I` whose complement contains at most one point, so it contains a nondegenerate
closed subinterval on which `γ` factors continuously into `X`, forcing `γ` to be constant there.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample

namespace OpenExtension

/-- The open extension of a totally path-disconnected space is not arc connected. -/
theorem not_injectivelyPathConnectedSpace_of_totallyPathDisconnectedSpace {X : Type*}
    [TopologicalSpace X]
    [Nonempty X] [TotallyPathDisconnectedSpace X] :
    ¬InjectivelyPathConnectedSpace (OpenExtension X) := by
  intro hac
  obtain ⟨x₀⟩ := ‹Nonempty X›
  have hne : (OpenExtension.point : OpenExtension X) ≠ OpenExtension.some x₀ := by
    intro h
    cases h
  obtain ⟨γ, hγ_inj⟩ := hac.exists_injective_path _ _ hne
  have hγ_cont : Continuous γ := γ.continuous
  have hval_ne : (γ 0 : OpenExtension X) = OpenExtension.point := γ.source
  have hmem_range : ∀ t : I, t ≠ 0 → γ t ∈ range (OpenExtension.some : X → OpenExtension X) := by
    intro t ht0
    cases h : γ t with
    | point => exact False.elim (ht0 (hγ_inj (h.trans hval_ne.symm)))
    | coe x => exact ⟨x, rfl⟩
  have hsub_range : ∀ t : I, (1 : ℝ) / 2 ≤ t.val →
      γ t ∈ range (OpenExtension.some : X → OpenExtension X) := by
    intro t ht
    apply hmem_range t
    intro ht0
    have : (t : ℝ) = 0 := congrArg Subtype.val ht0
    linarith
  let seg : I → I := fun s ↦ ⟨((1 : ℝ) + s.val) / 2, by
    constructor <;> linarith [s.property.1, s.property.2]⟩
  have hseg_cont : Continuous seg :=
    Continuous.subtype_mk ((continuous_const.add continuous_subtypeVal).div_const 2) _
  have hseg_ge : ∀ s : I, (1 : ℝ) / 2 ≤ (seg s).val := fun s ↦ by
    change (1 : ℝ) / 2 ≤ (1 + s.val) / 2
    linarith [s.property.1]
  let g : I → X := fun s ↦ (hsub_range (seg s) (hseg_ge s)).choose
  have hsome_g : ∀ s : I, OpenExtension.some (g s) = γ (seg s) :=
    fun s ↦ (hsub_range (seg s) (hseg_ge s)).choose_spec
  have hg_cont : Continuous g := by
    rw [OpenExtension.isOpenEmbedding_some.isInducing.continuous_iff]
    have heq : (OpenExtension.some ∘ g) = (γ ∘ seg) := funext hsome_g
    rw [heq]
    exact hγ_cont.comp hseg_cont
  have hg_const : g 0 = g 1 := by
    have hp : Joined (g 0) (g 1) := ⟨⟨⟨g, hg_cont⟩, rfl, rfl⟩⟩
    exact TotallyPathDisconnectedSpace.eq_of_joined _ _ hp
  have hγ_eq : γ (seg 0) = γ (seg 1) := by
    rw [← hsome_g 0, ← hsome_g 1, hg_const]
  have hseg_eq : seg 0 = seg 1 := hγ_inj hγ_eq
  have hval_eq : ((seg 0 : I) : ℝ) = ((seg 1 : I) : ℝ) := congrArg Subtype.val hseg_eq
  change ((1 : ℝ) + 0) / 2 = ((1 : ℝ) + 1) / 2 at hval_eq
  norm_num at hval_eq

end OpenExtension

end TopologyByExample

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.OpenExtensionArcs
section _Consolidated_011

/-!
# Arcs and local arc connectedness of open extensions

The added point has the whole space as its only open neighbourhood. Replacing
one endpoint of an injective path by this point preserves continuity and injectivity.
Local arc connectedness of the extension is equivalent to local arc connectedness
of the original space together with global arc connectedness of the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenExtension

variable {X : Type*} [TopologicalSpace X]

private noncomputable def replaceSource {x y : X} (p : Path x y) : Path point (some y) where
  toFun := fun t ↦ if t = 0 then point else some (p t)
  continuous_toFun := by
    classical
    apply continuous_def.mpr
    intro U hU
    by_cases hp : point ∈ U
    · rw [eq_univ_of_isOpen_of_point_mem hU hp]
      simp only [preimage_univ, isOpen_univ]
    · have he : (fun t ↦ if t = 0 then point else some (p t)) ⁻¹' U =
          ({0} : Set unitInterval)ᶜ ∩ (fun t ↦ some (p t)) ⁻¹' U := by
        ext t
        by_cases ht : t = 0 <;> simp [ht, hp]
      rw [he]
      exact isClosed_singleton.isOpen_compl.inter
        (hU.preimage (continuous_some.comp p.continuous))
  source' := by simp only [↓reduceIte]
  target' := by simp only [one_ne_zero, ↓reduceIte, Path.target]

private theorem replaceSource_injective {x y : X} (p : Path x y)
    (hp : Function.Injective p) : Function.Injective (replaceSource p) := by
  classical
  intro s t h
  change (if s = 0 then point else some (p s)) =
    (if t = 0 then point else some (p t)) at h
  by_cases hs : s = 0
  · subst s
    by_cases ht : t = 0
    · exact ht.symm
    · simp only [↓reduceIte, ht, point_ne_some] at h
  by_cases ht : t = 0
  · subst t
    simp only [hs, ↓reduceIte, some_ne_point] at h
  exact hp (some_injective (by simpa only [some_inj, hs, ↓reduceIte, ht] using h))

private theorem exists_injective_path_from_point [InjectivelyPathConnectedSpace X] [Nontrivial X]
    (x : X) : ∃ p : Path point (some x), Function.Injective p := by
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path y x hy
  exact ⟨replaceSource p, replaceSource_injective p hp⟩

/-- The open extension of a nontrivial arc-connected space is arc connected. -/
theorem injectivelyPathConnectedSpace [InjectivelyPathConnectedSpace X] [Nontrivial X] :
    InjectivelyPathConnectedSpace (OpenExtension X) := by
  refine ⟨fun a b hab ↦ ?_⟩
  induction a using OpenExtension.rec with
  | point =>
    induction b using OpenExtension.rec with
    | point => exact (hab rfl).elim
    | coe y => exact exists_injective_path_from_point y
  | coe x =>
    induction b using OpenExtension.rec with
    | point =>
      obtain ⟨p, hp⟩ := exists_injective_path_from_point x
      exact ⟨p.symm, hp.comp unitInterval.symm_bijective.injective⟩
    | coe y =>
      obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y
        (fun he ↦ hab (congrArg some he))
      exact ⟨p.map continuous_some, some_injective.comp hp⟩

/-- An arc-connected space that is not totally path disconnected has an arc-connected
open extension. -/
theorem injectivelyPathConnectedSpace_of_not_totallyPathDisconnected
    [InjectivelyPathConnectedSpace X]
    (hX : ¬TotallyPathDisconnectedSpace X) : InjectivelyPathConnectedSpace (OpenExtension X) := by
  rcases subsingleton_or_nontrivial X with h | h
  · let := h
    exact (hX inferInstance).elim
  · let := h
    exact injectivelyPathConnectedSpace

/-- The open extension is locally arc connected exactly when the original space is locally
arc connected and the whole extension is arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_iff :
    LocallyInjectivelyPathConnectedSpace (OpenExtension X) ↔
      LocallyInjectivelyPathConnectedSpace X ∧ InjectivelyPathConnectedSpace (OpenExtension X) := by
  constructor
  · intro h
    refine ⟨locallyInjectivelyPathConnectedSpace_of_isOpenEmbedding isOpenEmbedding_some, ?_⟩
    obtain ⟨V, hV, hpV, -, hA⟩ := h.exists_open point univ isOpen_univ (mem_univ _)
    have he : V = univ := eq_univ_of_isOpen_of_point_mem hV hpV
    subst V
    exact (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ _)).mp hA
  · rintro ⟨hX, hA⟩
    refine ⟨fun z U hU hz ↦ ?_⟩
    induction z using OpenExtension.rec with
    | point =>
      have he : U = univ := eq_univ_of_isOpen_of_point_mem hU hz
      subst U
      exact ⟨univ, isOpen_univ, mem_univ _, subset_rfl,
        (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ _)).mpr hA⟩
    | coe x =>
      exact LocallyInjectivelyPathConnectedSpace.exists_open_image isOpenEmbedding_some x hU hz

end TopologyByExample.OpenExtension

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.PowerContinuum
section _Consolidated_012

/-!
# Exact and strict bounds at the cardinality of the power set of the reals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample

universe u v

/-- Equality to the cardinality of the power set of the reals is invariant. -/
theorem Homeomorph.powerContinuum_iff {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    #X = 2 ^ 𝔠 ↔ #Y = 2 ^ 𝔠 := by
  rw [← lift_inj.{u, v}, ← lift_inj.{v, u}, e.toEquiv.lift_cardinal_eq]
  simp only [lift_power, lift_ofNat, lift_continuum]

/-- The corresponding strict upper bound is invariant. -/
theorem Homeomorph.ltPowerContinuum_iff {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    #X < 2 ^ 𝔠 ↔ #Y < 2 ^ 𝔠 := by
  rw [lt_iff_le_and_ne, lt_iff_le_and_ne]
  exact and_congr (cardinalityAtMostTwoToContinuum_iff e)
    (not_congr (Homeomorph.powerContinuum_iff e))

variable {X Y : Type u}

/-- Taking a product with a nonempty factor of no greater cardinality preserves this size. -/
theorem powerContinuum_prod [Nonempty X] (hx : #X ≤ 2 ^ 𝔠) (hy : #Y = 2 ^ 𝔠) :
    #(X × Y) = 2 ^ 𝔠 := by
  refine le_antisymm (cardinalityAtMostTwoToContinuum_prod hx hy.le) ?_
  rw [← hy]
  exact mk_le_of_injective (f := fun y ↦ (Classical.arbitrary X, y)) fun _ _ h ↦ congrArg Prod.snd h

/-- Cantor's theorem gives the strict upper bound for sets of size at most continuum. -/
theorem ltPowerContinuum_of_le_continuum (h : #X ≤ 𝔠) : #X < 2 ^ 𝔠 :=
  h.trans_lt (cantor _)

end TopologyByExample

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.RealRayArcs
section _Consolidated_013

/-!
# Injective paths for right order topologies on real intervals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RealRayArcs

variable {X : Type*} [ConditionallyCompleteLinearOrder X] [DenselyOrdered X]
  [TopologicalSpace X] [OrderTopology X] [SeparableSpace X]

/-- In the right order topology on a separable, densely ordered, conditionally complete
linear order, each open set is arc connected. Separability is for the ordinary order topology. -/
theorem injectivelyPathConnectedSpace_open {U : Set (WithUpper X)}
    (hU : IsOpen U) : InjectivelyPathConnectedSpace U := by
  let s : Set X := WithUpper.toUpper ⁻¹' U
  have hs : OrdConnected s := ⟨fun _ hx _ _ _ hz ↦
    Topology.IsUpper.isUpperSet_of_isOpen hU (WithUpper.toUpper_le_toUpper.mpr hz.1) hx⟩
  obtain ⟨D, hD, hd⟩ := exists_countable_dense X
  have hint (x y : X) (hxy : x < y) : Nonempty (Icc x y ≃ₜ unitInterval) :=
    nonempty_homeomorph_Icc_of_countable_dense hxy hD fun a b _ hab _ ↦ by
      obtain ⟨d, hdi, hdD⟩ := hd.inter_open_nonempty (Ioo a b) isOpen_Ioo (nonempty_Ioo.mpr hab)
      exact ⟨d, hdD, hdi⟩
  let := injectivelyPathConnectedSpace_ordConnected_of_intervals hint hs
  let f : s → U := fun x ↦ ⟨WithUpper.toUpper x.val, x.property⟩
  apply injectivelyPathConnectedSpace_of_continuous_bijective (f := f)
    ((WithUpper.continuous_toUpper.comp continuous_subtypeVal).subtype_mk _)
  · exact fun x y h ↦ Subtype.ext (WithUpper.toUpper.injective (congrArg Subtype.val h))
  · exact fun y ↦ ⟨⟨WithUpper.ofUpper y.val, y.property⟩, rfl⟩

/-- The right order topology is arc connected when the original order topology is separable
and the order is densely ordered and conditionally complete. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace (WithUpper X) :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ (WithUpper X))).mp
    (injectivelyPathConnectedSpace_open isOpen_univ)

/-- The right order topology on the same orders is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace (WithUpper X) :=
  ⟨fun _ U hU hx ↦ ⟨U, hU, hx, subset_rfl, injectivelyPathConnectedSpace_open hU⟩⟩

end TopologyByExample.RealRayArcs

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.SumOpenPathComponents
section _Consolidated_014

/-!
# Open path components

A space has open path components (here: every point has a path connected neighbourhood) if and
only if both summands of its disjoint sum do. A totally path disconnected space with this property
is discrete, since a path connected set in a totally path disconnected space is a subsingleton.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatX2

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A path connected subset of a sum containing a point of the left summand lies in it. -/
theorem subset_range_inl_of_isPathConnected {s : Set (X ⊕ Y)} (hs : IsPathConnected s) {a : X}
    (ha : Sum.inl a ∈ s) : s ⊆ range (Sum.inl : X → X ⊕ Y) :=
  hs.isConnected.isPreconnected.subset_left_of_subset_union isOpen_range_inl isOpen_range_inr
    isCompl_range_inl_range_inr.disjoint
    (by rw [isCompl_range_inl_range_inr.sup_eq_top]; exact subset_univ _) ⟨_, ha, ⟨a, rfl⟩⟩

/-- A path connected subset of a sum containing a point of the right summand lies in it. -/
theorem subset_range_inr_of_isPathConnected {s : Set (X ⊕ Y)} (hs : IsPathConnected s) {b : Y}
    (hb : Sum.inr b ∈ s) : s ⊆ range (Sum.inr : Y → X ⊕ Y) :=
  hs.isConnected.isPreconnected.subset_left_of_subset_union isOpen_range_inr isOpen_range_inl
    isCompl_range_inl_range_inr.disjoint.symm
    (by rw [sup_comm, isCompl_range_inl_range_inr.sup_eq_top]; exact subset_univ _)
    ⟨_, hb, ⟨b, rfl⟩⟩

/-- A disjoint sum has open path components iff both summands do. -/
theorem openPathComponents_sum_iff :
    LocalHomotopy.OpenPathComponents (X ⊕ Y) ↔
      LocalHomotopy.OpenPathComponents X ∧ LocalHomotopy.OpenPathComponents Y := by
  unfold LocalHomotopy.OpenPathComponents LocalHomotopy.Around
  constructor
  · intro h
    refine ⟨fun a ↦ ?_, fun b ↦ ?_⟩
    · obtain ⟨s, hs, hp⟩ := h (Sum.inl a)
      have hsub := subset_range_inl_of_isPathConnected hp (mem_of_mem_nhds hs)
      refine ⟨Sum.inl ⁻¹' s, continuous_inl.continuousAt.preimage_mem_nhds hs, ?_⟩
      rw [(IsEmbedding.inl (X := X) (Y := Y)).isInducing.isPathConnected_iff,
        image_preimage_eq_of_subset hsub]
      exact hp
    · obtain ⟨s, hs, hp⟩ := h (Sum.inr b)
      have hsub := subset_range_inr_of_isPathConnected hp (mem_of_mem_nhds hs)
      refine ⟨Sum.inr ⁻¹' s, continuous_inr.continuousAt.preimage_mem_nhds hs, ?_⟩
      rw [(IsEmbedding.inr (X := X) (Y := Y)).isInducing.isPathConnected_iff,
        image_preimage_eq_of_subset hsub]
      exact hp
  · rintro ⟨hX, hY⟩ (a | b)
    · obtain ⟨s, hs, hp⟩ := hX a
      exact ⟨Sum.inl '' s, IsOpenEmbedding.inl.isOpenMap.image_mem_nhds hs,
        hp.image continuous_inl⟩
    · obtain ⟨s, hs, hp⟩ := hY b
      exact ⟨Sum.inr '' s, IsOpenEmbedding.inr.isOpenMap.image_mem_nhds hs,
        hp.image continuous_inr⟩

/-- A path connected subset of a totally path disconnected space is a subsingleton. -/
theorem subsingleton_of_isPathConnected [TotallyPathDisconnectedSpace X] {s : Set X}
    (hs : IsPathConnected s) : s.Subsingleton := by
  intro x hx y hy
  obtain ⟨z, _, hzs⟩ := hs
  have h1 := TotallyPathDisconnectedSpace.eq_of_joined z x (hzs hx).joined
  have h2 := TotallyPathDisconnectedSpace.eq_of_joined z y (hzs hy).joined
  exact h1.symm.trans h2

/-- A totally path disconnected space in which every point has a path connected neighbourhood is
discrete. -/
theorem discreteTopology_of_openPathComponents [TotallyPathDisconnectedSpace X]
    (h : LocalHomotopy.OpenPathComponents X) : DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  unfold LocalHomotopy.OpenPathComponents LocalHomotopy.Around at h
  obtain ⟨s, hs, hp⟩ := h x
  have hsub := subsingleton_of_isPathConnected hp
  have : s = {x} := hsub.eq_singleton_of_mem (mem_of_mem_nhds hs)
  rw [← this]
  exact isOpen_iff_mem_nhds.mpr fun y hy ↦ by
    have : y = x := hsub hy (mem_of_mem_nhds hs)
    subst this
    exact hs

end TopologyByExample.SatX2

end
end _Consolidated_014
