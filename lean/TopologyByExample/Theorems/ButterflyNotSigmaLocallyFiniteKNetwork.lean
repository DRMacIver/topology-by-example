/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Theorems.Networks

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
