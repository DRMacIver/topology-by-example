/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSequenceCodes
import all TopologyByExample.Theorems.AlphaCountableTests
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Coding sequence convergence by Polish families

A parametrization of enough converging sets makes convergence analytic.
A parametrization of enough orthogonal tests makes divergence analytic.
Only openness of point membership in the parameter space is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.Alpha

variable {X P : Type*} [TopologicalSpace P] [PolishSpace P] {B : P → Set X} {f : ℕ → X}

omit [PolishSpace P] in
private theorem isOpen_hit (ho : ∀ z ∈ range f, IsOpen {p | z ∈ B p}) (i : ℕ) :
    IsOpen {z : (ℕ → ℕ) × P | f (z.1 i) ∈ B z.2} := by
  refine isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_
  have he : IsOpen {w : (ℕ → ℕ) × P | w.1 i = z.1 i} :=
    (isOpen_discrete ({z.1 i} : Set ℕ)).preimage ((continuous_apply i).comp
      (show Continuous (Prod.fst : (ℕ → ℕ) × P → ℕ → ℕ) from continuous_fst))
  refine ⟨_, ?_, he.inter ((ho _ (mem_range_self (z.1 i))).preimage continuous_snd),
    rfl, hz⟩
  rintro w ⟨(hw : w.1 i = z.1 i), hm⟩
  exact show f (w.1 i) ∈ B w.2 from hw.symm ▸ (show f (z.1 i) ∈ B w.2 from hm)

private theorem analytic_open {Y : Type*} [TopologicalSpace Y] [PolishSpace Y]
    {S : Set Y} (h : IsOpen S) : AnalyticSet S := by
  simpa only [image_id] using h.analyticSet_image continuous_id

variable [TopologicalSpace X] {x : X}

/-- A cofinal Polish family of convergent sets makes the set of convergent
sequences of indices analytic. -/
theorem analytic_sequences_of_positive
    (ho : ∀ z ∈ range f, IsOpen {p | z ∈ B p}) (hb : ∀ p, Converges x (B p))
    (hc : ∀ A ⊆ range f, Converges x A → ∃ p, A ⊆ B p) :
    AnalyticSet (convergentSequences x f) := by
  let W (i) := {z : (ℕ → ℕ) × P | f (z.1 i) ∈ B z.2}
  apply analytic_sequences_of_range
  have he : {u : ℕ → ℕ | Converges x (range (f ∘ u))} = Prod.fst '' (⋂ i, W i) := by
    ext u
    constructor
    · intro hu
      obtain ⟨p, hp⟩ := hc _ (range_comp_subset_range u f) hu
      exact ⟨(u, p), mem_iInter.mpr fun i ↦ hp (mem_range_self i), rfl⟩
    rintro ⟨⟨u, p⟩, hu, rfl⟩ V hv
    refine (hb p V hv).subset ?_
    rintro _ ⟨⟨i, rfl⟩, hi⟩
    exact ⟨mem_iInter.mp hu i, hi⟩
  rw [he]
  exact (AnalyticSet.iInter fun i ↦ analytic_open (isOpen_hit ho i)).image_of_continuous
    continuous_fst

/-- A Polish family of tests detecting convergence by orthogonality makes
the set of divergent sequences of indices analytic. -/
theorem TestedBy.analytic_compl_sequences (ht : TestedBy x (range f) B)
    (ho : ∀ z ∈ range f, IsOpen {p | z ∈ B p}) :
    AnalyticSet (convergentSequences x f)ᶜ := by
  let W (k i : ℕ) := {z : (ℕ → ℕ) × P | f (z.1 i) ∈ B z.2 \ f '' Iic k}
  have hw (k i) : IsOpen (W k i) :=
    (isOpen_hit ho i).inter ((isOpen_discrete {n | f n ∉ f '' Iic k}).preimage
      ((continuous_apply i).comp
        (show Continuous (Prod.fst : (ℕ → ℕ) × P → ℕ → ℕ) from continuous_fst)))
  apply analytic_compl_sequences_of_range
  have he : {u : ℕ → ℕ | ¬ Converges x (range (f ∘ u))} =
      Prod.fst '' (⋂ k, ⋃ i, W k i) := by
    ext u
    constructor
    · intro hu
      have hn := mt (ht _ (range_comp_subset_range u f)).mpr hu
      obtain ⟨p, hp⟩ := not_forall.mp hn
      refine ⟨(u, p), mem_iInter.mpr fun k ↦ ?_, rfl⟩
      obtain ⟨_, ⟨⟨i, rfl⟩, hi⟩, hn⟩ := Set.Infinite.exists_notMem_finite hp
        ((finite_Iic k).image f)
      exact mem_iUnion.mpr ⟨i, hi, hn⟩
    rintro ⟨⟨u, p⟩, hu, rfl⟩ hl
    have hf := (ht _ (range_comp_subset_range u f)).mp hl p
    have hv : ∀ᶠ k in atTop, ∀ z ∈ range (f ∘ u) ∩ B p, z ∈ f '' Iic k := by
      refine (eventually_all_finite hf).mpr ?_
      rintro _ ⟨⟨i, rfl⟩, -⟩
      exact (eventually_ge_atTop (u i)).mono fun k hk ↦ ⟨_, hk, rfl⟩
    obtain ⟨k, hk⟩ := hv.exists
    obtain ⟨i, hi⟩ := mem_iUnion.mp (mem_iInter.mp hu k)
    exact hi.2 (hk _ ⟨mem_range_self i, hi.1⟩)
  rw [he]
  exact (AnalyticSet.iInter fun k ↦ analytic_open (isOpen_iUnion (hw k))).image_of_continuous
    continuous_fst

end TopologyByExample.Alpha
