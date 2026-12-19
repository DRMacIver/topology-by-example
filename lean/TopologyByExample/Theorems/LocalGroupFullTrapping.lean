/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalGroupBuffer
public import TopologyByExample.Theorems.LocalGroupKernels

/-!
# Trapping all sufficiently small subgroups

An escaping sequence of words built out of small cyclic subgroups produces a compact
limit subgroup. Repeating the argument closer to a kernel inside that subgroup
forces the second sequence of escaping words to converge inside the set it escaped.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Filter
open scoped Pointwise

namespace TopologyByExample.LocalGroup

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] [LocallyCompactSpace G]

omit [T2Space G] [LocallyCompactSpace G] [IsTopologicalGroup G] in
/-- Express isolation of powers in a compact subgroup using an open set in the ambient
group, shrinking this set to lie inside any prescribed neighbourhood of the kernel. -/
public theorem lift_isolatesPowers (H : Subgroup G) (hc : IsCompact (H : Set G))
    (N : Subgroup H) (hn : IsolatesPowers N) {U : Set G}
    (hu : (N : Set H) ⊆ (Subtype.val : H → G) ⁻¹' interior U) :
    IsCompact (N.map H.subtype : Set G) ∧ ∃ W : Set G, IsOpen W ∧
      (N.map H.subtype : Set G) ⊆ W ∧ W ⊆ U ∧
      ∀ x ∈ H, (∀ j : ℕ, x ^ j ∈ W) → x ∈ N.map H.subtype := by
  have : CompactSpace H := isCompact_iff_compactSpace.mp hc
  obtain ⟨hclosed, V, ho, hs, ht⟩ := hn
  obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp ho
  refine ⟨hclosed.isCompact.image continuous_subtypeVal, W ∩ interior U,
    hw.inter isOpen_interior, ?_, inter_subset_right.trans interior_subset, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨show x ∈ (Subtype.val : H → G) ⁻¹' W by rw [he]; exact hs hx, hu hx⟩
  intro x hx hp
  refine ⟨⟨x, hx⟩, ht _ ?_, rfl⟩
  intro j
  rw [← he]
  exact (hp j).1

private theorem compact_buffer {B : Set G} (hb : B ∈ 𝓝 (1 : G))
    (H : Subgroup G) (hc : IsCompact (H : Set G)) :
    ∃ C L : Set G, C ⊆ B ∧ C ∈ 𝓝 (1 : G) ∧ IsCompact L ∧
      (∀ x ∈ H, (∀ j : ℕ, x ^ j ∈ L) → x ∈ interior C) ∧
      ∀ m : ℕ, ∃ V ∈ 𝓝 (1 : G), ∀ Q : Set G, 1 ∈ Q → (∀ q ∈ Q, q⁻¹ ∈ Q) →
        (∀ q ∈ Q, ∀ j : ℕ, q ^ j ∈ V) → ∀ n : ℕ, Q ^ n ⊆ C → Q ^ (m * n) ⊆ L := by
  have : CompactSpace H := isCompact_iff_compactSpace.mp hc
  obtain ⟨N, hn, hu⟩ := exists_isolatesPowers (G := H)
    (U := (Subtype.val : H → G) ⁻¹' interior B)
    (continuous_subtypeVal.continuousAt (interior_mem_nhds.mpr hb))
  obtain ⟨hN, W, hw, hNW, hWB, htest⟩ := lift_isolatesPowers H hc N hn hu
  obtain ⟨R, hR, hni, hRW⟩ := exists_buffer hN hw hNW
  obtain ⟨C, hC, _, hci, hCR⟩ := exists_compact_closed_between hN isOpen_interior hni
  let L := R * (R * R)⁻¹
  have hL : IsCompact L := hR.mul (hR.mul hR).inv
  have hR1 : (1 : G) ∈ R := interior_subset (hni (N.map H.subtype).one_mem)
  have hRL : R ⊆ L := by
    intro x hx
    simpa only [one_mul, inv_one, mul_one] using
      mul_mem_mul hx (inv_mem_inv.mpr (mul_mem_mul hR1 hR1))
  have hC1 : C ∈ 𝓝 (1 : G) := mem_interior_iff_mem_nhds.mp (hci (N.map H.subtype).one_mem)
  have hsub := hCR.trans interior_subset
  refine ⟨C, L, hsub.trans (hRL.trans (hRW.trans hWB)), hC1, hL,
    fun x hx hp ↦ hci (htest x hx fun j ↦ hRW (hp j)), ?_⟩
  intro m
  have ht : interior R * (C * C)⁻¹ ⊆ L :=
    mul_subset_mul interior_subset fun _ h ↦ (mul_subset_mul hsub hsub) (Set.mem_inv.mp h)
  obtain ⟨V, hv, J, _, htrap⟩ :=
    finite_trapping_inside hC hC1 isOpen_interior hCR hL (hRL hR1) ht m
  exact ⟨V, hv, fun Q h1 hs hp n hn ↦ htrap Q h1 hs n hn fun q hq j _ ↦ hp q hq j⟩

/-- All cyclic subgroups contained in a sufficiently small neighbourhood of the identity
lie in a single compact subgroup. In fact, it suffices that the nonnegative powers stay
in the neighbourhood. -/
public theorem exists_compact_trap :
    ∃ H : Subgroup G, IsCompact (H : Set G) ∧ ∃ W ∈ 𝓝 (1 : G),
      ∀ x : G, (∀ j : ℕ, x ^ j ∈ W) → x ∈ H := by
  classical
  by_contra h
  obtain ⟨B, hc, hb⟩ := exists_compact_mem_nhds (1 : G)
  let F := (𝓝 (1 : G)).smallSets ⊓ 𝓟 {s | s ∈ 𝓝 (1 : G)}
  have : F.NeBot := frequently_iff_neBot.mp (frequently_smallSets_mem _)
  let u := Ultrafilter.of F
  let U (i : Set G) := if i ∈ 𝓝 (1 : G) then i else univ
  have hU (i : Set G) : U i ∈ 𝓝 (1 : G) := by
    unfold U
    split
    · assumption
    exact univ_mem
  choose Q h1 hs hsmall he using fun i ↦ exists_escaping_set h hc (hU i)
  have hq (V : Set G) (hv : V ∈ 𝓝 (1 : G)) :
      ∀ᶠ i in u, ∀ q ∈ Q i, ∀ j : ℕ, q ^ j ∈ V := by
    have hev : ∀ᶠ i in F, i ∈ 𝓝 (1 : G) ∧ i ⊆ V := by
      unfold F
      rw [eventually_inf_principal]
      exact eventually_smallSets.mpr ⟨V, hv, fun _ h h' ↦ ⟨h', h⟩⟩
    filter_upwards [hev.filter_mono (Ultrafilter.of_le _)] with i hi
    intro q hq j
    apply hi.2
    simpa only [U, ite_eq_left hi.1] using hsmall i q hq j
  obtain ⟨K, hK, _, ht⟩ := finite_trapping B hc hb
  let n (i : Set G) := exitTime (Q i) B (he i)
  obtain ⟨H, hH, _, hlim⟩ := exists_limit_subgroup u Q h1 n hK
    (exitTime_trapped u Q h1 hs hq hb he ht)
  obtain ⟨C, L, hsub, hC, hL, hp, ht'⟩ := compact_buffer hb H hH
  have he' (i : Set G) : ∃ r : ℕ, ¬ Q i ^ r ⊆ C :=
    ⟨n i, fun hh ↦ exitTime_spec (he i) (hh.trans hsub)⟩
  let r (i : Set G) := exitTime (Q i) C (he' i)
  have hbound := exitTime_trapped u Q h1 hs hq hC he' ht'
  obtain ⟨T, _, hTL, hlim'⟩ := exists_limit_subgroup u Q h1 r hL hbound
  choose y hy hy' using fun i ↦ Set.not_subset.mp (exitTime_spec (he' i))
  obtain ⟨z, _, hz⟩ := exists_limit u hL y (by
    filter_upwards [hbound 1] with i hi
    rw [one_mul] at hi
    exact hi (hy i))
  have hzH : z ∈ H := hlim y z hz ⟨1, Eventually.of_forall fun i ↦ by
    rw [one_mul]
    exact pow_subset_pow_right (h1 i) (exitTime_le hsub (he i) (he' i)) (hy i)⟩
  have hzT : z ∈ T := hlim' y z hz ⟨1, Eventually.of_forall fun i ↦ by
    rw [one_mul]
    exact hy i⟩
  have hz' : z ∈ (interior C)ᶜ := isOpen_interior.isClosed_compl.mem_of_tendsto hz
    (Eventually.of_forall fun i hi ↦ hy' i (interior_subset hi))
  exact hz' (hp z hzH fun j ↦ hTL (T.pow_mem hzT j))

end TopologyByExample.LocalGroup
