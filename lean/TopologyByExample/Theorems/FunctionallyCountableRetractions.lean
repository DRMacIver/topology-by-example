/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FunctionallyCountable
import Mathlib.Topology.LocallyConstant.Basic
import TopologyByExample.Theorems.SparseTwin013

/-!
# Retractions with isolated points outside the section

Continuous real maps differ from their restrictions pulled back along a
retraction only on countably many closed discrete sets. A second section
consisting of closed isolated points detects closed discrete subsets of
the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology

namespace TopologyByExample.FunctionallyCountable

variable {X E : Type*} [TopologicalSpace X] [TopologicalSpace E]

/-- Closed sets consisting of isolated points are countable without normality. -/
theorem countable_isolated (h : FunctionallyCountable E) {A : Set E}
    (hc : IsClosed A) (ho : ∀ x ∈ A, IsOpen ({x} : Set E)) : A.Countable := by
  classical
  have : DiscreteTopology A := isDiscrete_iff_discreteTopology.mp
    (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨{x}, ho x hx, singleton_inter_of_mem hx⟩)
  apply countable_coe_iff.mp
  apply countable_of_discrete
  intro f _
  let g : E → ℝ := fun x ↦ if hx : x ∈ A then f ⟨x, hx⟩ else 0
  have hg : IsLocallyConstant g := by
    intro U
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    by_cases ha : x ∈ A
    · exact mem_of_superset ((ho x ha).mem_nhds rfl) (singleton_subset_iff.mpr hx)
    have hu : (0 : ℝ) ∈ U := by simpa only [mem_preimage, g, dite_eq_right ha] using hx
    refine mem_of_superset (hc.isOpen_compl.mem_nhds ha) fun y hy ↦ ?_
    simpa only [mem_preimage, g, dite_eq_right (show y ∉ A from hy)] using hu
  apply (h g hg.continuous).mono
  rintro _ ⟨x, rfl⟩
  exact ⟨x, dite_eq_left x.property⟩

/-- On a space of countable extent two continuous maps to a metric space that agree
at all nonisolated points disagree on at most countably many points. -/
theorem countable_disagreement {Y : Type*} [MetricSpace Y]
    (he : ∀ A : Set E, ¬A.Countable → ∃ x, AccPt x (𝓟 A))
    {f g : E → Y} (hf : Continuous f) (hg : Continuous g)
    (ho : ∀ x, f x ≠ g x → IsOpen ({x} : Set E)) : {x | f x ≠ g x}.Countable := by
  let A (n : ℕ) := {x | 1 / ((n : ℝ) + 1) ≤ dist (f x) (g x)}
  have ha (n : ℕ) (x : E) (hx : x ∈ A n) : f x ≠ g x :=
    dist_pos.mp (lt_of_lt_of_le (by positivity) hx)
  have hc (n : ℕ) : (A n).Countable := by
    have hcl : IsClosed (A n) := isClosed_le continuous_const (hf.dist hg)
    have hd : IsDiscrete (A n) := isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨{x}, ho x (ha n x hx), singleton_inter_of_mem hx⟩
    by_contra hn
    obtain ⟨x, hx⟩ := he _ hn
    exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨hcl, hd⟩ x hx
  refine (countable_iUnion hc).mono fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hx)
  exact mem_iUnion.mpr ⟨n, hn.le⟩

variable {p : E → X} {i s : X → E}

/-- Functional countability lifts to a space of countable extent whose complement
of the original copy consists of isolated points. -/
theorem of_retract (hp : Continuous p) (hi : Continuous i) (hl : LeftInverse p i)
    (ho : ∀ x ∉ range i, IsOpen ({x} : Set E))
    (h : FunctionallyCountable X) (he : ∀ A : Set E, ¬A.Countable → ∃ x, AccPt x (𝓟 A)) :
    FunctionallyCountable E := by
  intro f hf
  have hd := countable_disagreement he hf ((hf.comp hi).comp hp)
    (fun x hx ↦ ho x (by
      rintro ⟨y, rfl⟩
      exact hx (by simp only [comp_apply, hl y])))
  refine ((hd.image f).union (h _ (hf.comp hi))).mono ?_
  rintro _ ⟨x, rfl⟩
  by_cases hx : f x = f (i (p x))
  · exact Or.inr ⟨p x, hx.symm⟩
  · exact Or.inl ⟨x, hx, rfl⟩

/-- A section through closed isolated points detects closed discrete sets. -/
theorem countable_discrete_section (hp : Continuous p) (hs : LeftInverse p s)
    (ho : ∀ x, IsClopen ({s x} : Set E)) (h : FunctionallyCountable E)
    {A : Set X} (hc : IsClosed A) (hd : IsDiscrete A) : A.Countable := by
  have hcl : IsClosed (s '' A) := by
    refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_)
    by_cases ha : p y ∈ A
    · obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd (p y) ha
      have hu' : p y ∈ U := (show p y ∈ U ∩ A by rw [he]; rfl).1
      have hne : y ∉ ({s (p y)} : Set E) := fun he' ↦ hy ⟨p y, ha, he'.symm⟩
      refine mem_of_superset (inter_mem ((hu.preimage hp).mem_nhds hu')
        ((ho (p y)).isClosed.isOpen_compl.mem_nhds hne)) ?_
      rintro _ ⟨hz, hn⟩ ⟨z, hz', rfl⟩
      have hze : z ∈ U ∩ A := ⟨(hs z) ▸ (mem_preimage.mp hz), hz'⟩
      rw [he] at hze
      exact hn (congrArg s (mem_singleton_iff.mp hze))
    refine mem_of_superset ((hc.isOpen_compl.preimage hp).mem_nhds ha) ?_
    rintro _ hn ⟨z, hz, rfl⟩
    exact hn ((hs z).symm ▸ hz)
  refine countable_of_injective_of_countable_image hs.injective.injOn (h.countable_isolated hcl ?_)
  rintro _ ⟨x, _, rfl⟩
  exact (ho x).isOpen

/-- In a retract with isolated complement and a section through closed isolated
points, functional countability implies countable extent. -/
theorem countableExtent_retract (hp : Continuous p) (hi : Continuous i)
    (hl : LeftInverse p i) (ho : ∀ x ∉ range i, IsOpen ({x} : Set E))
    (hs : LeftInverse p s) (hc : ∀ x, IsClopen ({s x} : Set E))
    (h : FunctionallyCountable E) : ∀ A : Set E, ¬A.Countable → ∃ x, AccPt x (𝓟 A) := by
  intro A ha
  by_contra! hn
  obtain ⟨hcl, hd⟩ := isClosed_and_isDiscrete_iff_forall_not_accPt.mpr hn
  have hb := countable_discrete_section hp hs hc h (hcl.preimage hi)
    (hd.preimage hi.continuousOn hl.injective)
  have hu := h.countable_isolated
    (isClosed_of_subset_discrete_closed (sd := (sdiff_subset : A \ range i ⊆ A)) hd hcl)
    (fun y hy ↦ ho y hy.2)
  refine ha (((hb.image i).union hu).mono fun y hy ↦ ?_)
  by_cases h' : y ∈ range i
  · obtain ⟨x, rfl⟩ := h'
    exact Or.inl ⟨x, hy, rfl⟩
  · exact Or.inr ⟨hy, h'⟩

end TopologyByExample.FunctionallyCountable
