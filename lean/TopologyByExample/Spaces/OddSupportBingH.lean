/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SparseTwin062
public import TopologyByExample.Theorems.CompleteProperties

/-!
# A subspace of Bing's Example H

Retain the distinguished points and all functions with only countably many odd values.
Testing the singleton coordinate makes the spikes point-countable. Countably many
spikes with a common point still have a common point in this subspace, because they
prescribe parity at only countably many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace TopologyByExample.BingExampleH

namespace TopologyByExample.Spaces.OddSupportBingH

/-- The distinguished functions and all functions of countable odd support. -/
def carrier : Set Space :=
  {x | x ∈ range point ∨ {q | x.value q % 2 = 1}.Countable}

/-- The resulting subspace of Example H. -/
abbrev X := ↥carrier

private def c (p : ℝ) : X := ⟨point p, Or.inl (mem_range_self p)⟩

private theorem isolated {x : X} (hx : x ∉ range c) : IsOpen ({x} : Set X) := by
  have h : x.val ∉ range point := by
    rintro ⟨p, hp⟩
    exact hx ⟨p, Subtype.ext hp⟩
  have he : ({x} : Set X) = Subtype.val ⁻¹' {x.val} := by
    ext y
    exact Subtype.ext_iff
  exact he ▸ (isOpen_singleton_of_not_principal h).preimage continuous_subtypeVal

private theorem isolated_set {s : Set X} (hs : ∀ p, c p ∉ s) : IsOpen s := by
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  refine ⟨{x}, singleton_subset_iff.mpr hx, isolated ?_, rfl⟩
  rintro ⟨p, rfl⟩
  exact hs p hx

private def B (p : ℝ) (a : Finset Coord × ℕ) : Set X :=
  Subtype.val ⁻¹' basic (point p) a

private theorem B_open (p : ℝ) (a : Finset Coord × ℕ) : IsOpen (B p a) :=
  (isOpen_basic _ _).preimage continuous_subtypeVal

private theorem B_mem (p : ℝ) (a : Finset Coord × ℕ) : c p ∈ B p a :=
  mem_basic_self _ _

private theorem B_centre {p q : ℝ} {a : Finset Coord × ℕ} (h : c p ∈ B q a) : p = q := by
  change point p ∈ basic (point q) a at h
  rw [basic_point] at h
  exact point_injective ((point_mem_spike_iff _ _ _ _).mp h)

private theorem B_basis {u : Set X} (hu : IsOpen u) {p : ℝ} (hp : c p ∈ u) :
    ∃ a, B p a ⊆ u := by
  obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨a, -, ha⟩ := (nhds_basis (point p)).mem_iff.mp (hU.mem_nhds hp)
  exact ⟨a, preimage_mono ha⟩

private theorem infinite_overlap (a : ℝ → Finset Coord × ℕ) :
    ∃ y : X, {p | y ∈ B p (a p)}.Infinite := by
  classical
  obtain ⟨x, h⟩ := infinite_spikes (fun p ↦ (a p).1) (fun p ↦ (a p).2)
  let t := {p | x ∈ spike (point p) (a p).1 (a p).2}
  let f : ℕ ↪ t := h.natEmbedding t
  let r (n : ℕ) := (f n).val
  have hr : Function.Injective r := Subtype.val_injective.comp f.injective
  have hx : x ∉ range point := by
    rintro ⟨p, rfl⟩
    exact h ((finite_singleton p).subset fun q hq ↦
      (point_injective ((point_mem_spike_iff _ _ _ _).mp hq)).symm)
  let C := ⋃ n, ((a (r n)).1 : Set Coord)
  have hc : C.Countable := countable_iUnion fun _ ↦ (Finset.finite_toSet _).countable
  let y : Space := ⟨fun q ↦ if q ∈ C then x.value q else 2 * x.value q⟩
  have hy : y ∈ carrier := by
    refine Or.inr (hc.mono ?_)
    intro q hq
    by_contra hn
    change (if q ∈ C then x.value q else 2 * x.value q) % 2 = 1 at hq
    rw [ite_eq_right hn] at hq
    omega
  refine ⟨⟨y, hy⟩, (infinite_range_of_injective hr).mono ?_⟩
  rintro _ ⟨n, rfl⟩
  have hh : x ∈ tail (point (r n)) (a (r n)).1 (a (r n)).2 :=
    (f n).property.resolve_left fun he ↦ hx ⟨r n, he.symm⟩
  change y ∈ basic (point (r n)) (a (r n))
  rw [basic_point]
  refine Or.inr ⟨fun q ↦ (hh.1 q).trans_le ?_, fun q hq ↦ ?_⟩
  · change x.value q ≤ if q ∈ C then x.value q else 2 * x.value q
    split <;> omega
  · have hC : q ∈ C := mem_iUnion.mpr ⟨n, hq⟩
    change (if q ∈ C then x.value q else 2 * x.value q) % 2 = _
    rw [ite_eq_left hC]
    exact hh.2 q hq

/-- No refinement of the cover separating the distinguished points is point-finite. -/
theorem not_metacompactSpace : ¬ MetacompactSpace X := by
  intro h
  let U := {u : Set X | IsOpen u ∧ (c ⁻¹' u).Subsingleton}
  have hu : ⋃₀ U = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ range c
    · obtain ⟨p, rfl⟩ := hx
      refine mem_sUnion.mpr ⟨B p (∅, 0), ⟨B_open _ _, ?_⟩, B_mem _ _⟩
      exact fun _ ha _ hb ↦ (B_centre ha).trans (B_centre hb).symm
    · refine mem_sUnion.mpr ⟨{x}, ⟨isolated hx, ?_⟩, rfl⟩
      exact fun p hp _ _ ↦ (hx ⟨p, hp⟩).elim
  obtain ⟨V, hV, hfin⟩ := finite_refinement (U := U) (fun _ hu ↦ hu.1) hu
  choose w hw hp using fun p ↦ Refinements.member hV.cover (c p)
  have hi : Function.Injective w := by
    intro p q he
    obtain ⟨u, hu, hsub⟩ := hV.refines _ (hw p)
    exact hu.2 (hsub (hp p)) (hsub (he.symm ▸ hp q))
  choose a ha using fun p ↦ B_basis (hV.isOpen _ (hw p)) (hp p)
  obtain ⟨x, hx⟩ := infinite_overlap a
  exact hx (((hfin x).preimage hi.injOn).subset fun p h ↦ ⟨hw p, ha p h⟩)

/-- Perfect normality is inherited from Example H. -/
theorem perfectlyNormalSpace : PerfectlyNormalSpace X := inferInstance

private theorem choose_basic {U : Set (Set X)} (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = univ) :
    ∃ a : ℝ → Finset Coord × ℕ, ∀ p, ∃ u ∈ U, B p (a p) ⊆ u := by
  choose w hw hp using fun p ↦ Refinements.member hc (c p)
  choose a ha using fun p ↦ B_basis (ho _ (hw p)) (hp p)
  exact ⟨a, fun p ↦ ⟨w p, hw p, ha p⟩⟩

private def family (a : ℝ → Finset Coord × ℕ) : Set (Set X) :=
  range (fun p ↦ B p (a p)) ∪ {u | ∃ x, x ∉ range c ∧ u = {x}}

private theorem refines {U : Set (Set X)} (hc : ⋃₀ U = univ) {a : ℝ → Finset Coord × ℕ}
    (ha : ∀ p, ∃ u ∈ U, B p (a p) ⊆ u) : OpenRefinement U (family a) := by
  constructor
  · rintro _ (⟨p, rfl⟩ | ⟨x, hx, rfl⟩)
    · exact B_open _ _
    · exact isolated hx
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ range c
    · obtain ⟨p, rfl⟩ := hx
      exact mem_sUnion.mpr ⟨B p (a p), Or.inl (mem_range_self p), B_mem _ _⟩
    · exact mem_sUnion.mpr ⟨{x}, Or.inr ⟨x, hx, rfl⟩, rfl⟩
  · rintro _ (⟨p, rfl⟩ | ⟨x, _, rfl⟩)
    · exact ha p
    · obtain ⟨u, hu, hx⟩ := Refinements.member hc x
      exact ⟨u, hu, singleton_subset_iff.mpr hx⟩

private theorem at_centre (a : ℝ → Finset Coord × ℕ) (p : ℝ) :
    {u ∈ family a | c p ∈ u}.Subsingleton := by
  apply (subsingleton_singleton (a := B p (a p))).anti
  rintro _ ⟨⟨q, rfl⟩ | ⟨x, hx, rfl⟩, h⟩
  · rw [B_centre h]
    rfl
  · exact (hx ⟨p, h⟩).elim

/-- The singleton parity coordinate bounds each ordinary point's multiplicity. -/
theorem metaLindelofSpace : MetaLindelofSpace X := by
  classical
  constructor
  intro U ho hc
  obtain ⟨a, ha⟩ := choose_basic ho hc
  let b (p : ℝ) : Finset Coord × ℕ := (insert {p} (a p).1, (a p).2)
  have hb (p : ℝ) : ∃ u ∈ U, B p (b p) ⊆ u := by
    obtain ⟨u, hu, h⟩ := ha p
    exact ⟨u, hu, (preimage_mono (basic_anti (point p) (a := a p) (b := b p)
      (Finset.subset_insert _ _) le_rfl)).trans h⟩
  refine ⟨fun _ ↦ family b, fun _ ↦ refines hc hb, fun x ↦ ?_⟩
  rcases x.property with ⟨p, hp⟩ | hs
  · obtain rfl : x = c p := Subtype.ext hp.symm
    exact (at_centre b p).finite.countable
  · have hct : {p : ℝ | x.val ∈ yes {p}}.Countable :=
      hs.preimage singleton_injective
    apply ((hct.image (fun p ↦ B p (b p))).insert {x}).mono
    rintro _ ⟨⟨p, rfl⟩ | ⟨y, _, rfl⟩, h⟩
    · refine Or.inr ⟨p, ?_, rfl⟩
      have he := basic_parity (point p) (b p) (y := x.val) h (Finset.mem_insert_self _ _)
      exact he.trans ((point_mem_yes p {p}).mpr rfl)
    · exact Or.inl (congrArg singleton (mem_singleton_iff.mp h).symm)

/-- Raising the heights leaves a unique singleton covering any given ordinary point. -/
theorem subparacompactSpace : SubparacompactSpace X := by
  constructor
  intro U ho hc
  obtain ⟨a, ha⟩ := choose_basic ho hc
  let b (n : ℕ) (p : ℝ) : Finset Coord × ℕ := ((a p).1, max (a p).2 n)
  have hb (n : ℕ) (p : ℝ) : ∃ u ∈ U, B p (b n p) ⊆ u := by
    obtain ⟨u, hu, h⟩ := ha p
    exact ⟨u, hu, (preimage_mono (basic_anti (point p) (a := a p) (b := b n p)
      (Finset.Subset.refl _) (le_max_left _ _))).trans h⟩
  refine ⟨fun n ↦ family (b n), fun n ↦ refines hc (hb n), fun x ↦ ?_⟩
  by_cases hx : x ∈ range c
  · obtain ⟨p, rfl⟩ := hx
    exact ⟨0, at_centre _ p⟩
  · let n := x.val.value ∅
    refine ⟨n, (subsingleton_singleton (a := ({x} : Set X))).anti ?_⟩
    rintro _ ⟨⟨p, rfl⟩ | ⟨y, _, rfl⟩, h⟩
    · change x.val ∈ basic (point p) (b n p) at h
      rw [basic_point] at h
      have hh := (h.resolve_left fun he ↦ hx ⟨p, Subtype.ext he.symm⟩).1 ∅
      change max (a p).2 n + 1 < n at hh
      omega
    · exact congrArg singleton (mem_singleton_iff.mp h).symm

/-- A parity condition separates the distinguished parts. All corrections are clopen. -/
theorem ultranormalSpace : UltranormalSpace X := by
  constructor
  intro A B hA hB hd
  let H : Set X := Subtype.val ⁻¹' yes (c ⁻¹' A)
  have hH : IsClopen H := (isClopen_yes _).preimage continuous_subtypeVal
  have test (p : ℝ) : c p ∈ H ↔ c p ∈ A := point_mem_yes p (c ⁻¹' A)
  have h₁ : IsOpen (H ∩ B) :=
    isolated_set fun p hp ↦ disjoint_left.mp hd ((test p).mp hp.1) hp.2
  have h₂ : IsClopen (A \ H) :=
    ⟨hA.inter hH.isOpen.isClosed_compl, isolated_set fun p hp ↦ hp.2 ((test p).mpr hp.1)⟩
  have h₃ : IsClosed (H \ B) := by
    rw [← sdiff_self_inter]
    exact hH.isClosed.sdiff h₁
  refine ⟨(H \ B) ∪ (A \ H), IsClopen.union ⟨h₃, hH.isOpen.sdiff hB⟩ h₂, ?_, ?_⟩
  · intro x hx
    by_cases h : x ∈ H
    · exact Or.inl ⟨h, disjoint_left.mp hd hx⟩
    · exact Or.inr ⟨hx, h⟩
  · rintro x hx (h | h)
    · exact h.2 hx
    · exact disjoint_left.mp hd h.1 hx

/-- Take the distinguished points and each isolated point still uncovered. -/
theorem vanDouwenDSpace : VanDouwenDSpace X := by
  intro N hN
  let D := range c ∪ {x | ∀ p, x ∉ N (c p)}
  have hD (p : ℝ) : c p ∈ D := Or.inl (mem_range_self _)
  refine ⟨D, isOpen_compl_iff.mp (isolated_set fun p hp ↦ hp (hD p)), ?_, ?_⟩
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro x hx
    by_cases hx' : x ∈ range c
    · obtain ⟨p, rfl⟩ := hx'
      refine ⟨B p (∅, 0) ∩ N (c p), (B_open _ _).inter (hN _).2, Subset.antisymm ?_ ?_⟩
      · rintro _ ⟨h, ⟨q, rfl⟩ | hq⟩
        · exact congrArg c (B_centre h.1)
        · exact (hq p h.2).elim
      · exact singleton_subset_iff.mpr ⟨⟨B_mem _ _, (hN _).1⟩, hD p⟩
    · exact ⟨{x}, isolated hx', inter_eq_self_of_subset_left (singleton_subset_iff.mpr hx)⟩
  · apply eq_univ_of_forall
    intro x
    by_cases h : ∀ p, x ∉ N (c p)
    · exact mem_biUnion (show x ∈ D from Or.inr h) (hN _).1
    · push Not at h
      obtain ⟨p, hp⟩ := h
      exact mem_biUnion (hD p) hp

end TopologyByExample.Spaces.OddSupportBingH
