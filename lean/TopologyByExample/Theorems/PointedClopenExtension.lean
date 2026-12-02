/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClopenCorrespondence
public import TopologyByExample.Theorems.SpecialPoints
public import Mathlib.Topology.Perfect

/-!
# Extending clopen correspondences while preserving a P-point

A countable signature fibre through a P-point is a neighborhood of that point.
A local modification inside this fibre corrects the distinguished membership
without losing any of the finite-pattern witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable signature fibre through a P-point is a neighborhood. -/
theorem fibre_mem_nhds_of_pPoint [Countable ι] (A : ι → Clopens X) {p : X}
    (hp : SpecialPoints.IsPPoint p) : fibre A (signature A p) ∈ 𝓝 p := by
  let : CountableInterFilter (𝓝 p) := hp
  rw [fibre_eq_iInter]
  exact countable_iInter_mem.mpr fun i ↦ (literal A (i, signature A p i)).isOpen.mem_nhds
    ((mem_literal_iff A p (i, signature A p i)).mpr rfl)

/-- A neighbourhood signature fibre contains a clopen piece leaving another point outside. -/
theorem exists_fibre_piece_of_fibre_mem_nhds [ZeroDimensionalSpace X] [T1Space X]
    [PerfectSpace X] (A : ι → Clopens X) {p : X} (hp : fibre A (signature A p) ∈ 𝓝 p)
    (U : Clopens X) (hpU : p ∈ U) :
    ∃ D : Clopens X, p ∈ D ∧ (D : Set X) ⊆ fibre A (signature A p) ∩ (U : Set X) ∧
      ∃ r, r ∈ fibre A (signature A p) ∩ (U : Set X) ∧ r ∉ D := by
  have hn := Filter.inter_mem hp (U.isOpen.mem_nhds hpU)
  obtain ⟨O, hOs, hO, hpO⟩ := mem_nhds_iff.mp hn
  obtain ⟨r, hrO, hrp⟩ := (infinite_of_mem_nhds p (hO.mem_nhds hpO)).nontrivial.exists_ne p
  obtain ⟨D, hD, hpD, hDs⟩ := exists_isClopen_mem_of_isOpen
    (hO.inter (isClosed_singleton (x := r)).isOpen_compl) ⟨hpO, Ne.symm hrp⟩
  exact ⟨⟨D, hD⟩, hpD, fun _ h ↦ hOs (hDs h).1, r, hOs hrO,
    fun h ↦ (hDs h).2 rfl⟩

/-- A local piece around a P-point can leave a second point of the same signature outside. -/
theorem exists_fibre_piece [Countable ι] [ZeroDimensionalSpace X] [T1Space X]
    [PerfectSpace X] (A : ι → Clopens X) {p : X} (hp : SpecialPoints.IsPPoint p)
    (U : Clopens X) (hpU : p ∈ U) :
    ∃ D : Clopens X, p ∈ D ∧ (D : Set X) ⊆ fibre A (signature A p) ∩ (U : Set X) ∧
      ∃ r, r ∈ fibre A (signature A p) ∩ (U : Set X) ∧ r ∉ D :=
  exists_fibre_piece_of_fibre_mem_nhds A (fibre_mem_nhds_of_pPoint A hp) U hpU

/-- Two new clopens split every existing finite pattern in the same way. -/
def MatchedCut (A : ι → Clopens X) (B : ι → Clopens Y) (U : Clopens X) (V : Clopens Y) : Prop :=
  ∀ s : Finset (ι × Bool),
    ((cell A s ∩ (U : Set X)).Nonempty ↔ (cell B s ∩ (V : Set Y)).Nonempty) ∧
    ((cell A s ∩ (U : Set X)ᶜ).Nonempty ↔ (cell B s ∩ (V : Set Y)ᶜ).Nonempty)

/-- Complementing both new clopens preserves their matching property. -/
theorem MatchedCut.compl {A : ι → Clopens X} {B : ι → Clopens Y}
    {U : Clopens X} {V : Clopens Y} (h : MatchedCut A B U V) :
    MatchedCut A B Uᶜ Vᶜ := by
  intro s
  simpa only [Clopens.coe_compl, compl_compl] using ⟨(h s).2, (h s).1⟩

/-- A matched cut can contain a point whose signature fibre is a neighbourhood. -/
theorem MatchedCut.force_mem_of_fibre_mem_nhds [ZeroDimensionalSpace Y] [T1Space Y]
    [PerfectSpace Y] {A : ι → Clopens X} {B : ι → Clopens Y}
    {U : Clopens X} {V : Clopens Y} (h : MatchedCut A B U V)
    {p : X} {q : Y} (hpq : signature A p = signature B q)
    (hq : fibre B (signature B q) ∈ 𝓝 q) (hpU : p ∈ U) :
    ∃ W : Clopens Y, MatchedCut A B U W ∧ q ∈ W := by
  classical
  by_cases hqV : q ∈ V
  · exact ⟨V, h, hqV⟩
  obtain ⟨D, hqD, hDs, r, hr, hrD⟩ := exists_fibre_piece_of_fibre_mem_nhds B hq Vᶜ hqV
  refine ⟨V ⊔ D, ?_, Or.inr hqD⟩
  intro s
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro hs
    obtain ⟨y, hy, hyV⟩ := (h s).1.mp hs
    exact ⟨y, hy, Or.inl hyV⟩
  · rintro ⟨y, hy, hyV | hyD⟩
    · exact (h s).1.mpr ⟨y, hy, hyV⟩
    · have hsig : signature B y = signature A p := (hDs hyD).1.trans hpq.symm
      exact ⟨p, (mem_cell_of_signature_eq hsig s).mp hy, hpU⟩
  · intro hs
    obtain ⟨y, hy, hyV⟩ := (h s).2.mp hs
    by_cases hyD : y ∈ D
    · have hsig : signature B r = signature B y := hr.1.trans (hDs hyD).1.symm
      exact ⟨r, (mem_cell_of_signature_eq hsig s).mpr hy,
        fun hmem ↦ hmem.elim hr.2 hrD⟩
    · exact ⟨y, hy, fun hmem ↦ hmem.elim hyV hyD⟩
  · rintro ⟨y, hy, hyn⟩
    exact (h s).2.mpr ⟨y, hy, fun hV ↦ hyn (Or.inl hV)⟩

/-- A matched cut can be adjusted to contain the target P-point
when it contains the source point. -/
theorem MatchedCut.force_mem [Countable ι] [ZeroDimensionalSpace Y] [T1Space Y]
    [PerfectSpace Y] {A : ι → Clopens X} {B : ι → Clopens Y}
    {U : Clopens X} {V : Clopens Y} (h : MatchedCut A B U V)
    {p : X} {q : Y} (hpq : signature A p = signature B q)
    (hq : SpecialPoints.IsPPoint q) (hpU : p ∈ U) :
    ∃ W : Clopens Y, MatchedCut A B U W ∧ q ∈ W :=
  h.force_mem_of_fibre_mem_nhds hpq (fibre_mem_nhds_of_pPoint B hq) hpU

/-- The countable matching step can preserve the membership pattern of a chosen P-point. -/
theorem exists_matching_clopen_pointed [CompactSpace Y] [ZeroDimensionalSpace Y]
    [T1Space Y] [PerfectSpace Y] [Countable ι]
    (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {A : ι → Clopens X} {B : ι → Clopens Y} (h : SamePatterns A B)
    {p : X} {q : Y} (hpq : signature A p = signature B q)
    (hq : SpecialPoints.IsPPoint q) (U : Clopens X) :
    ∃ V : Clopens Y, MatchedCut A B U V ∧ (p ∈ U ↔ q ∈ V) := by
  classical
  obtain ⟨V, hV⟩ := exists_matching_clopen hS hG h U
  by_cases hpU : p ∈ U
  · obtain ⟨W, hW, hqW⟩ := MatchedCut.force_mem hV hpq hq hpU
    exact ⟨W, hW, iff_of_true hpU hqW⟩
  · obtain ⟨W, hW, hqW⟩ := MatchedCut.force_mem (MatchedCut.compl hV) hpq hq hpU
    refine ⟨Wᶜ, ?_, iff_of_false hpU ?_⟩
    · simpa only [compl_compl] using hW.compl
    · exact fun h ↦ h hqW

end TopologyByExample.ClopenPatterns
