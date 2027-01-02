/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaFibres.Transfer
import all TopologyByExample.Theorems.AlphaMoving.Approach

/-!
# Comparing selection at two collapsed sets

Enlarging a compact set by isolated points has no effect on which
sets approach it. Removing a σ-compact subset from it imposes at
most countably many extra finite-intersection tests. Consequently
selection for the first collapse implies it for the second.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha.Fibres

open Motion

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  [T2Space X] {F K : Set X} {f : X → Y} {g : X → Z} {y : Y} {z : Z} {k : Kind}

private theorem closed_tests (hK : IsCompact K) (hs : IsSigmaCompact (F \ K)) :
    ∃ D : ℕ → Set X, (∀ n, IsClosed (D n) ∧ Disjoint K (D n)) ∧
      F \ K ⊆ ⋃ n, interior (D n) := by
  obtain ⟨A, ha, he⟩ := hs
  have hd (n) : Disjoint K (A n) := disjoint_left.mpr fun _ hk hn ↦
    (he.subset (mem_iUnion.mpr ⟨n, hn⟩)).2 hk
  choose U V hu hv hku hav hd using fun n ↦
    SeparatedNhds.of_isCompact_isCompact hK (ha n) (hd n)
  refine ⟨fun n ↦ (U n)ᶜ, fun n ↦ ⟨(hu n).isClosed_compl,
    disjoint_compl_right.mono_left (hku n)⟩, ?_⟩
  rw [← he]
  exact iUnion_mono fun n ↦ (hav n).trans
    (interior_maximal (hd n).symm.subset_compl_right (hv n))

/-- The only new tests required are local to the points removed. -/
theorem approaches_iff (hF : IsCompact F) (hK : IsCompact K)
    (ho : ∀ x ∈ K \ F, IsOpen ({x} : Set X)) (hs : IsSigmaCompact (F \ K)) :
    ∃ D : ℕ → Set X, ∀ A, Approaches K A ↔ Approaches F A ∧ ∀ n, (A ∩ D n).Finite := by
  obtain ⟨D, hd, hc⟩ := closed_tests hK hs
  refine ⟨D, fun A ↦ ⟨fun ha ↦ ⟨?_, fun n ↦ ?_⟩, ?_⟩⟩
  · intro U hu hf
    have hi (x) (hx : x ∈ K \ U) := ho x ⟨hx.1, fun h ↦ hx.2 (hf h)⟩
    have ht := (hK.diff hu).finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨_, hi x hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩)
    have hw : IsOpen (K \ U) := isOpen_iff_forall_mem_open.mpr fun x hx ↦
      ⟨_, singleton_subset_iff.mpr hx, hi x hx, mem_singleton _⟩
    have hk := ha _ (hu.union hw) (fun x hx ↦ or_iff_not_imp_left.mpr fun hn ↦ ⟨hx, hn⟩)
    exact (hk.union ht).subset fun x hx ↦ or_iff_not_imp_right.mpr fun hn ↦
      ⟨hx.1, not_or.mpr ⟨hx.2, hn⟩⟩
  · exact (ha _ (hd n).1.isOpen_compl (hd n).2.subset_compl_right).subset
      fun a h ↦ ⟨h.1, fun h' ↦ h' h.2⟩
  rintro ⟨ha, hf⟩ U hu hk
  obtain ⟨s, ht⟩ := (hF.diff hu).elim_finite_subcover (fun n ↦ interior (D n))
    (fun _ ↦ isOpen_interior) ((sdiff_subset_sdiff_right hk).trans hc)
  have hw : F ⊆ U ∪ ⋃ n ∈ s, interior (D n) :=
    fun x hx ↦ or_iff_not_imp_left.mpr fun hn ↦ ht ⟨hx, hn⟩
  apply ((ha _ (hu.union (isOpen_biUnion fun _ _ ↦ isOpen_interior)) hw).union
    (s.finite_toSet.biUnion fun n _ ↦ hf n)).subset
  rintro x ⟨hx, hn⟩
  refine or_iff_not_imp_right.mpr fun he ↦ ⟨hx, not_or.mpr ⟨hn, fun h ↦ ?_⟩⟩
  obtain ⟨i, hi, hp⟩ := mem_iUnion₂.mp h
  exact he (mem_iUnion₂.mpr ⟨i, hi, hx, interior_subset hp⟩)

/-- Selection passes between two quotient points. Only the first
map needs to be injective away from the specified fibre. -/
theorem compare_sigma (hf : Continuous f) (hc : IsClosedMap f) (hs : Surjective f)
    (hi : InjOn f (f ⁻¹' {y})ᶜ) (hF : IsCompact (f ⁻¹' {y}))
    (hg : Continuous g) (hd : IsClosedMap g) (ht : Surjective g)
    (hK : IsCompact (g ⁻¹' {z})) (ho : ∀ x ∈ (g ⁻¹' {z}) \ f ⁻¹' {y}, IsOpen ({x} : Set X))
    (hn : IsSigmaCompact ((f ⁻¹' {y}) \ g ⁻¹' {z})) (h : Selects k y) : Selects k z := by
  obtain ⟨a, ha⟩ := hs y
  obtain ⟨b, hb⟩ := ht z
  obtain ⟨D, he⟩ := approaches_iff hF hK ho hn
  refine selects_of_induced hg hd ht hb
    (Selects.add_countable (D := D) (induced_selects hf hc hs hi ha h) ?_)
  intro A
  rw [induced_iff hg hd hb, induced_iff hf hc ha, he]

/-- In particular one can remove countably many points. -/
theorem compare (hf : Continuous f) (hc : IsClosedMap f) (hs : Surjective f)
    (hi : InjOn f (f ⁻¹' {y})ᶜ) (hF : IsCompact (f ⁻¹' {y}))
    (hg : Continuous g) (hd : IsClosedMap g) (ht : Surjective g)
    (hK : IsCompact (g ⁻¹' {z})) (ho : ∀ x ∈ (g ⁻¹' {z}) \ f ⁻¹' {y}, IsOpen ({x} : Set X))
    (hn : ((f ⁻¹' {y}) \ g ⁻¹' {z}).Countable) (h : Selects k y) : Selects k z := by
  apply compare_sigma hf hc hs hi hF hg hd ht hK ho _ h
  simpa only [biUnion_of_singleton] using
    isSigmaCompact_biUnion hn (fun x _ ↦ (isCompact_singleton (x := x)).isSigmaCompact)

end TopologyByExample.Alpha.Fibres
