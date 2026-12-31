/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Paracompactness
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Sequences
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Operators.IndiscreteBlowUps
import Mathlib.Topology.TietzeExtension

/-!
# Fréchet selection at infinity

Assume every closed countably compact subspace is compact. In a
countably paracompact space, a set with noncompact closure then meets
a decreasing sequence of opens whose closures have empty intersection.
In a normal R₀ space the absolute value of a continuous real function
can be used instead. In both cases one can select from the set a
sequence escaping every compact subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- Decreasing open expansions from countable paracompactness. -/
private theorem escaping_opens [CountablyParacompactSpace X] {A : Set X}
    (ha : ¬ IsCountablyCompact (closure A)) :
    ∃ G : ℕ → Set X, (∀ i, IsOpen (G i)) ∧ Antitone G ∧
      (⋂ i, closure (G i)) = ∅ ∧ ∀ i, (G i ∩ closure A).Nonempty := by
  rw [isCountablyCompact_iff_countable_open_cover'] at ha
  push Not at ha
  obtain ⟨U, hu, hc, hn⟩ := ha
  let F (i : ℕ) := closure A ∩ ⋂ j ∈ Iic i, (U j)ᶜ
  have hf (i) : IsClosed (F i) := isClosed_closure.inter
    (isClosed_biInter fun j _ ↦ (hu j).isClosed_compl)
  have hm : Antitone F := fun _ _ h ↦ inter_subset_inter Subset.rfl
    (biInter_subset_biInter_left (Iic_subset_Iic.mpr h))
  have he : (⋂ i, F i) = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_iInter.mp hx 0).1)
    exact mem_iInter₂.mp (mem_iInter.mp hx i).2 i self_mem_Iic hi
  obtain ⟨G, hg, hs, hg', he'⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hf hm he
  refine ⟨G, hg, hg', he', fun i ↦ ?_⟩
  obtain ⟨x, hx, h⟩ := not_subset.mp (hn _ (finite_Iic i))
  exact ⟨x, hs _ ⟨hx, mem_iInter₂.mpr fun j hj hjx ↦ h (mem_iUnion₂.mpr ⟨j, hj, hjx⟩)⟩, hx⟩

/-- In a normal R₀ space, failure of countable compactness of a closed
set can be witnessed by an unbounded continuous real function. -/
private theorem unbounded [NormalSpace X] [R0Space X] {A : Set X}
    (ha : ¬ IsCountablyCompact (closure A)) :
    ∃ f : C(X, ℝ), ∀ n : ℕ, ∃ x ∈ closure A, (n : ℝ) < |f x| := by
  by_contra! h
  have : NormalSpace (closure A) := isClosed_closure.isClosedEmbedding_subtypeVal.normalSpace
  have : PseudocompactSpace (closure A) := by
    constructor
    intro g
    obtain ⟨f, rfl⟩ := ContinuousMap.exists_restrict_eq isClosed_closure g
    obtain ⟨n, hn⟩ := h f
    exact ⟨⟨n, forall_mem_range.mpr fun x ↦ (abs_le.mp (hn _ x.property)).2⟩,
      ⟨-(n : ℝ), forall_mem_range.mpr fun x ↦ (abs_le.mp (hn _ x.property)).1⟩⟩
  have := KolmogorovQuotient.t1Space_iff_r0Space.mpr (inferInstance : R0Space (closure A))
  have := KolmogorovQuotient.normalSpace_iff.mpr (inferInstance : NormalSpace (closure A))
  have := KolmogorovQuotient.pseudocompactSpace_iff.mpr
    (inferInstance : PseudocompactSpace (closure A))
  apply ha
  apply isCountablyCompact_iff_countablyCompactSpace.mpr
  apply KolmogorovQuotient.countablyCompactSpace_iff.mp
  exact countablyCompactSpace_of_limitPointCompact
    limitPointCompact_of_normalSpace_of_pseudocompactSpace

/-- The two constructions both give open sets meeting the given set,
with closures escaping all compacta. -/
private theorem escaping_family (h : CountablyParacompactSpace X ∨ NormalSpace X ∧ R0Space X)
    {A : Set X} (ha : ¬ IsCountablyCompact (closure A)) :
    ∃ G : ℕ → Set X, Antitone G ∧ (⋂ i, closure (G i)) = ∅ ∧
      ∀ i, (G i ∩ A).Nonempty := by
  have aux : ∃ G : ℕ → Set X, (∀ i, IsOpen (G i)) ∧ Antitone G ∧
      (⋂ i, closure (G i)) = ∅ ∧ ∀ i, (G i ∩ closure A).Nonempty := by
    rcases h with h | ⟨h, hr⟩
    · exact escaping_opens ha
    obtain ⟨f, hf⟩ := unbounded ha
    let G (n : ℕ) := {x | (n : ℝ) < |f x|}
    have hc := f.continuous.abs
    refine ⟨G, fun _ ↦ isOpen_lt continuous_const hc, fun i j h x hx ↦
      (show (i : ℝ) ≤ (j : ℝ) from Nat.cast_le.mpr h).trans_lt
        (show (j : ℝ) < |f x| from hx), eq_empty_of_forall_notMem fun x hx ↦ ?_, fun i ↦ ?_⟩
    · obtain ⟨i, hi⟩ := exists_nat_gt |f x|
      have hs : closure (G i) ⊆ {x | (i : ℝ) ≤ |f x|} :=
        closure_minimal (fun y hy ↦ (show (i : ℝ) < |f y| from hy).le)
          (isClosed_le continuous_const hc)
      exact hi.not_ge (hs (mem_iInter.mp hx i))
    obtain ⟨x, hx, hi⟩ := hf i
    exact ⟨x, hi, hx⟩
  obtain ⟨G, hg, hm, he, ha'⟩ := aux
  refine ⟨G, hm, he, fun i ↦ ?_⟩
  obtain ⟨x, hx, hc⟩ := ha' i
  exact mem_closure_iff.mp hc _ (hg i) hx

/-- Countable paracompactness or normality with R₀ gives Fréchet
selection at infinity when every closed countably compact set is compact. -/
theorem escape_onePoint (h : CountablyParacompactSpace X ∨ NormalSpace X ∧ R0Space X)
    (hc : ∀ F : Set X, IsClosed F → IsCountablyCompact F → IsCompact F)
    {A : Set (OnePoint X)} (ha : ∞ ∈ closure A) : ∞ ∈ seqClosure A := by
  by_cases hx : ∞ ∈ A
  · exact ⟨fun _ ↦ ∞, fun _ ↦ hx, tendsto_const_nhds⟩
  let B := ((↑) : X → OnePoint X) ⁻¹' A
  have hb : ¬ IsCountablyCompact (closure B) := by
    intro hk
    have hf := isClosed_image_coe.mpr ⟨isClosed_closure, hc _ isClosed_closure hk⟩
    refine infty_notMem_image_coe (hf.closure_subset (closure_mono ?_ ha))
    intro y hy
    cases y with
    | infty => exact (hx hy).elim
    | coe z => exact ⟨z, subset_closure hy, rfl⟩
  obtain ⟨G, hm, he, he'⟩ := escaping_family h hb
  choose u hu using he'
  refine ⟨fun i ↦ u i, fun i ↦ (hu i).2, hasBasis_nhds_infty.tendsto_right_iff.mpr
    fun K hk ↦ ?_⟩
  have hcov : K ⊆ ⋃ i, (closure (G i))ᶜ := by
    rw [← compl_iInter, he, compl_empty]
    exact subset_univ _
  have hmon : Monotone (fun i ↦ (closure (G i))ᶜ) := fun _ _ h ↦
    compl_subset_compl.mpr (closure_mono (hm h))
  obtain ⟨i, hi⟩ := hk.2.elim_directed_cover _ (fun _ ↦ isClosed_closure.isOpen_compl)
    hcov hmon.directed_le
  exact (eventually_ge_atTop i).mono fun j hj ↦
    Or.inl ⟨u j, fun hk' ↦ hi hk' (subset_closure (hm hj (hu j).1)), rfl⟩

/-- At ordinary points it suffices to work in the open copy of X. -/
theorem frechet_onePoint_of_escape [FrechetUrysohnSpace X]
    (h : ∀ A : Set (OnePoint X), ∞ ∈ closure A → ∞ ∈ seqClosure A) :
    FrechetUrysohnSpace (OnePoint X) := by
  constructor
  intro A y hy
  cases y with
  | infty => exact h A hy
  | coe x =>
    obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp
      (show x ∈ closure (((↑) : X → OnePoint X) ⁻¹' A) from
        isOpenMap_coe.preimage_closure_subset_closure_preimage hy)
    exact ⟨fun n ↦ v n, hv, (continuous_coe.tendsto x).comp ht⟩

end TopologyByExample.Alpha
