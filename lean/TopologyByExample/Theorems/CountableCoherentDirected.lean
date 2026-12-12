/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Countable coherent core-compact d-spaces are locally compact

In a countable space one can extract a sequence whose cluster points are all limits.
If such a sequence in a saturated set has no cluster point there, coherence makes its
cluster set directed. In a d-space that set has a greatest element.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A sequence eventually in the smaller set has a cluster point in the larger one. -/
theorem WayBelowOpen.exists_mapClusterPt {V U : Set X} (h : WayBelowOpen V U)
    {s : ℕ → X} (hs : ∀ᶠ n in atTop, s n ∈ V) :
    ∃ x ∈ U, MapClusterPt x atTop s := by
  by_contra! hn
  let B := {W : Set X | IsOpen W ∧ ∀ᶠ n in atTop, s n ∉ W}
  have hc : U ⊆ ⋃₀ B := by
    intro x hx
    have hh := hn x hx
    rw [mapClusterPt_iff_frequently] at hh
    push Not at hh
    obtain ⟨N, hN, hmiss⟩ := hh
    obtain ⟨W, hw, ho, hxw⟩ := mem_nhds_iff.mp hN
    exact ⟨W, ⟨ho, hmiss.mono fun _ hn hmem ↦ hn (hw hmem)⟩, hxw⟩
  obtain ⟨F, hf, hfin, hcov⟩ := h.2 B (fun _ h ↦ h.1) hc
  have he : ∀ᶠ n in atTop, ∀ W ∈ F, s n ∉ W :=
    (eventually_all_finite hfin).mpr fun W hw ↦ (hf hw).2
  obtain ⟨i, hi, hi'⟩ := (hs.and he).exists
  obtain ⟨W, hw, hm⟩ := hcov hi
  exact hi' W hw hm

namespace CountableCoherentCore

/-- Thin a sequence so that every cluster point is a limit. At each stage either
the current sequence converges to the next point or we can avoid a neighbourhood. -/
theorem exists_subsequence_converging_at_cluster_points [Countable X] (s : ℕ → X) :
    ∃ φ : ℕ → ℕ, Tendsto φ atTop atTop ∧
      ∀ x, MapClusterPt x atTop (s ∘ φ) → Tendsto (s ∘ φ) atTop (𝓝 x) := by
  have : Nonempty X := ⟨s 0⟩
  obtain ⟨u, hu⟩ := exists_surjective_nat X
  let T := {φ : ℕ → ℕ // Tendsto φ atTop atTop}
  have step (i : ℕ) (φ : T) : ∃ ψ : T, range ψ.val ⊆ range φ.val ∧
      (Tendsto (s ∘ ψ.val) atTop (𝓝 (u i)) ∨
       ∃ W ∈ 𝓝 (u i), ∀ j, s (ψ.val j) ∉ W) := by
    by_cases ht : Tendsto (s ∘ φ.val) atTop (𝓝 (u i))
    · exact ⟨φ, subset_rfl, Or.inl ht⟩
    obtain ⟨N, hn, hf⟩ := not_tendsto_iff_exists_frequently_notMem.mp ht
    obtain ⟨f, ht, havoid⟩ := exists_seq_forall_of_frequently hf
    exact ⟨⟨φ.val ∘ f, φ.property.comp ht⟩, range_comp_subset_range f φ.val,
      Or.inr ⟨N, hn, havoid⟩⟩
  choose nextSet hsub hdec using step
  let seq : ℕ → T := Nat.rec ⟨id, tendsto_id⟩ nextSet
  have hmono : Antitone (fun i ↦ range (seq i).val) :=
    antitone_nat_of_succ_le fun i ↦ hsub i (seq i)
  have hbig (n : ℕ) : ∃ j, n ≤ (seq n).val j :=
    ((seq n).property.eventually (eventually_ge_atTop n)).exists
  choose j hj using hbig
  let φ := fun n ↦ (seq n).val (j n)
  have ht : Tendsto φ atTop atTop := tendsto_atTop_mono hj tendsto_id
  refine ⟨φ, ht, fun x hx ↦ ?_⟩
  obtain ⟨i, rfl⟩ := hu x
  have hr : ∀ᶠ n in atTop, φ n ∈ range (nextSet i (seq i)).val :=
    (eventually_ge_atTop (i + 1)).mono fun n hn ↦ hmono hn (mem_range_self _)
  rcases hdec i (seq i) with h | ⟨W, hw, havoid⟩
  · apply tendsto_def.mpr
    intro U hu
    obtain ⟨k, hk⟩ := eventually_atTop.mp (h.eventually (eventually_mem_set.mpr hu))
    obtain ⟨m, hm⟩ := ((finite_Iio k).image (nextSet i (seq i)).val).bddAbove
    filter_upwards [hr, ht.eventually (eventually_gt_atTop m)] with n hn hmn
    obtain ⟨l, hl⟩ := hn
    have hkl : k ≤ l := le_of_not_gt fun hlt ↦
      hmn.not_ge (hm (show φ n ∈ _ from ⟨l, hlt, hl⟩))
    exact (show s (φ n) ∈ U by rw [← hl]; exact hk l hkl)
  · obtain ⟨n, hmem, ⟨l, hl⟩⟩ := ((mapClusterPt_iff_frequently.mp hx W hw).and_eventually hr).exists
    exact (havoid l (by rw [hl]; exact hmem)).elim

/-- If a saturated set contains the sequence but misses all its cluster points,
coherence forces the cluster points to be directed provided they are limits. -/
private theorem directed_clusters [CoherentSpace X] {K : Set X} (hK : IsSaturated K)
    {s : ℕ → X} (hs : ∀ n, s n ∈ K)
    (hlim : ∀ p, MapClusterPt p atTop s → Tendsto s atTop (𝓝 p))
    (hmiss : ∀ p ∈ K, ¬ MapClusterPt p atTop s) :
    DirectedOn SpecLE {p | MapClusterPt p atTop s} := by
  intro x hx y hy
  let A := fun p ↦ saturation (insert p (range s))
  have hc : IsCompact (A x ∩ A y) := CoherentSpace.isCompact_inter _ _
    (IsCompact.saturation (hlim x hx).isCompact_insert_range) (isSaturated_saturation _)
    (IsCompact.saturation (hlim y hy).isCompact_insert_range) (isSaturated_saturation _)
  have hall (p : X) (i : ℕ) : s i ∈ A p := subset_saturation _ (Or.inr (mem_range_self i))
  obtain ⟨z, hz, hcl⟩ := hc.exists_mapClusterPt (f := atTop) (u := s)
    (tendsto_principal.mpr (Eventually.of_forall fun i ↦ ⟨hall x i, hall y i⟩))
  have above (p : X) (hp : z ∈ A p) : SpecLE p z := by
    obtain ⟨_, (rfl | ⟨i, rfl⟩), he⟩ := mem_saturation_iff.mp hp
    · exact he
    · exact (hmiss z (isSaturated_iff_forall_specLE.mp hK _ (hs i) z he) hcl).elim
  exact ⟨z, hcl, above x hz.1, above y hz.2⟩

/-- A nonempty family of open sets has compact intersection if the intersection is
way below every member, in a countable coherent d-space. -/
theorem isCompact_sInter_of_wayBelow [Countable X] [CoherentSpace X] [DSpace X]
    {B : Set (Set X)} (hne : B.Nonempty) (ho : ∀ O ∈ B, IsOpen O)
    (way : ∀ O ∈ B, WayBelowOpen (⋂₀ B) O) : IsCompact (⋂₀ B) := by
  obtain ⟨U, hu⟩ := hne
  let K := ⋂₀ B
  have hk : IsSaturated K := isSaturated_sInter fun O h ↦ IsOpen.isSaturated (ho O h)
  refine (Set.to_countable K).isLindelof.isCompact (IsCountablyCompact.of_seq_clusterPt ?_)
  intro s hs
  obtain ⟨f, hf, hfK⟩ := exists_seq_forall_of_frequently hs.frequently
  obtain ⟨φ, hφ, hlim⟩ := exists_subsequence_converging_at_cluster_points (s ∘ f)
  let t := (s ∘ f) ∘ φ
  have ht : ∀ n, t n ∈ K := fun n ↦ hfK (φ n)
  let D := {p | MapClusterPt p atTop t}
  have meet (O : Set X) (h : O ∈ B) : ∃ p ∈ O, p ∈ D :=
    (way O h).exists_mapClusterPt (Eventually.of_forall ht)
  by_contra! hbad
  have hmiss : ∀ p ∈ K, ¬ MapClusterPt p atTop t :=
    fun p hp h ↦ hbad p hp (h.of_comp (hf.comp hφ))
  obtain ⟨p, _, hp⟩ := meet U hu
  obtain ⟨q, hq, hqc⟩ := DSpace.exists_lub_and_mem_closure D ⟨p, hp⟩
    (directed_clusters hk ht hlim hmiss)
  have hd : IsClosed D := isClosed_setOfPred_clusterPt
  rw [hd.closure_eq] at hqc
  apply hmiss q _ hqc
  intro O hO
  obtain ⟨z, hz, hzd⟩ := meet O hO
  exact specLE_iff_forall_isOpen.mp (hq.1 z hzd) O (ho O hO) hz

/-- A countable coherent core-compact d-space is locally compact. -/
theorem locallyCompactSpace_of_dSpace [Countable X] [CoherentSpace X] [CoreCompactSpace X]
    [DSpace X] : LocallyCompactSpace X where
  local_compact_nhds x N hn := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ ho x hx
    let B := {O : Set X | IsOpen O ∧ WayBelowOpen V O}
    let K := ⋂₀ B
    have hvk : V ⊆ K := fun _ hy _ h ↦ h.2.1 hy
    have hku : K ⊆ U := fun _ hy ↦ hy U ⟨ho, hw⟩
    have way (O : Set X) (h : O ∈ B) : WayBelowOpen K O := by
      obtain ⟨W, hW, hvw, hwo⟩ := CoreCompactSpace.interpolate h.1 h.2
      exact WayBelowOpen.mono (fun _ hy ↦ hy W ⟨hW, hvw⟩) hwo subset_rfl
    exact ⟨K, mem_of_superset (hv.mem_nhds hxv) hvk, hku.trans hu,
      isCompact_sInter_of_wayBelow (B := B) ⟨U, ho, hw⟩ (fun _ h ↦ h.1) way⟩

/-- In particular every countable coherent core-compact T₁ space is locally compact. -/
theorem locallyCompactSpace_of_t1Space [Countable X] [CoherentSpace X] [CoreCompactSpace X]
    [T1Space X] : LocallyCompactSpace X := by
  have : DSpace X := dSpace_of_t1Space
  exact locallyCompactSpace_of_dSpace

end CountableCoherentCore

end TopologyByExample
