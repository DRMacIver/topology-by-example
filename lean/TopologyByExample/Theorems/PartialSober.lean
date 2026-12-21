/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sober
public import TopologyByExample.Theorems.PartialLabels

/-!
# Sobriety of the space of partial labels

The union of the partial functions in an irreducible closed set is its generic
point. Open charts transfer sobriety from partial functions to their orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.PartialLabels

variable {G : Type*}

/-- The single-coordinate tests determine each partial function. -/
theorem total_t0 : T0Space (Total G) := by
  refine ⟨fun x y h ↦ Total.ext (funext fun n ↦ Option.ext fun a ↦ ?_)⟩
  exact h.mem_open_iff (open_slice n a)

private theorem union_exists {F : Set (Total G)} (hF : IsIrreducible F) :
    ∃ x : Total G, ∀ n a, x.val n = some a ↔ (F ∩ slice n a).Nonempty := by
  classical
  have coord (n : ℕ) : ∃ z : Option G, ∀ a, z = some a ↔ (F ∩ slice n a).Nonempty := by
    by_cases h : ∃ a, (F ∩ slice n a).Nonempty
    · obtain ⟨a, ha⟩ := h
      refine ⟨some a, fun b ↦ ⟨fun he ↦ (Option.some.inj he : a = b) ▸ ha, fun hb ↦ ?_⟩⟩
      obtain ⟨y, _, hya, hyb⟩ := hF.2 _ _ (open_slice n a) (open_slice n b) ha hb
      exact (show y.val n = some a from hya).symm.trans hyb
    · refine ⟨none, fun a ↦ ⟨?_, fun ha ↦ (h ⟨a, ha⟩).elim⟩⟩
      intro he
      cases he
  choose z hz using coord
  obtain ⟨y, hy⟩ := hF.nonempty
  obtain ⟨n, a, hya⟩ := y.nonblank
  exact ⟨⟨z, n, a, (hz n a).2 ⟨y, hy, hya⟩⟩, hz⟩

private theorem union_mem_open {F : Set (Total G)} (hF : IsIrreducible F) {x : Total G}
    (hx : ∀ n a, x.val n = some a ↔ (F ∩ slice n a).Nonempty)
    (U : Set (Total G)) (hU : IsOpen U) : x ∈ U ↔ (F ∩ U).Nonempty := by
  change GenerateOpen {U | ∃ n a, U = slice n a} U at hU
  induction hU with
  | basic _ h =>
    obtain ⟨n, a, rfl⟩ := h
    exact hx n a
  | univ => simp [hF.nonempty]
  | inter U V hU hV ihU ihV =>
    rw [mem_inter_iff, ihU, ihV]
    exact ⟨fun h ↦ hF.2 U V hU hV h.1 h.2, fun ⟨y, hy, hu, hv⟩ ↦
      ⟨⟨y, hy, hu⟩, ⟨y, hy, hv⟩⟩⟩
  | sUnion S _ ih =>
    constructor
    · rintro ⟨U, hU, hxU⟩
      obtain ⟨y, hy, hyU⟩ := (ih U hU).1 hxU
      exact ⟨y, hy, U, hU, hyU⟩
    · rintro ⟨y, hy, U, hU, hyU⟩
      exact ⟨U, hU, (ih U hU).2 ⟨y, hy, hyU⟩⟩

/-- The union of an irreducible closed family of partial functions is a generic point. -/
theorem total_quasiSober : QuasiSober (Total G) where
  sober {F} hF hc := by
    obtain ⟨x, hx⟩ := union_exists hF
    have hmem := union_mem_open hF hx
    have h : x ∈ F := by
      by_contra hn
      obtain ⟨y, hy, hny⟩ := (hmem _ hc.isOpen_compl).1 hn
      exact hny hy
    refine ⟨x, (isGenericPoint_iff_forall_closed hc h).2 ?_⟩
    intro Z hZ hxZ y hy
    by_contra hn
    exact (hmem _ hZ.isOpen_compl).2 ⟨y, hy, hn⟩ hxZ

variable [Group G]

private theorem chart (x : Space G) :
    ∃ e : OpenPartialHomeomorph (Total G) (Space G), x ∈ e.target := by
  obtain ⟨y, rfl⟩ := quotient_covering.surjective x
  obtain ⟨e, hy, he⟩ := quotient_covering.isCoveringMap.isLocalHomeomorph y
  exact ⟨e, he.symm ▸ e.map_source hy⟩

/-- Open charts on the orbit space are T₀. -/
theorem t0 : T0Space (Space G) := by
  have : T0Space (Total G) := total_t0
  apply T0Space.of_open_cover
  intro x
  obtain ⟨e, he⟩ := chart x
  exact ⟨e.target, he, e.open_target, e.toHomeomorphSourceTarget.t0Space⟩

/-- Quasi-sobriety passes to the orbit space via its open charts. -/
theorem quasiSober : QuasiSober (Space G) := by
  have : QuasiSober (Total G) := total_quasiSober
  choose e he using chart (G := G)
  have hcov : ⋃ x, (e x).target = univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, he x⟩
  apply (IsOpenCover.of_sets (fun x ↦ (e x).open_target) hcov).quasiSober_iff_forall.mpr
  intro x
  have : QuasiSober (e x).source := (e x).open_source.isOpenEmbedding_subtypeVal.quasiSober
  exact (e x).toHomeomorphSourceTarget.symm.isOpenEmbedding.quasiSober

end TopologyByExample.PartialLabels
