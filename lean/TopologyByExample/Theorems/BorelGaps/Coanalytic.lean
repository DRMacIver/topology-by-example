/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Complexity
public import TopologyByExample.Theorems.AlphaTree.Analytic

/-!
# Coanalyticity of orthogonals on a countable set

The set of pairs with infinite intersection is a countable intersection
of open sets. Project to obtain the complement of the orthogonal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

open MeasureTheory Control

variable {X Y : Type*} [TopologicalSpace Y]

/-- Complete coanalytic under continuous reductions from Baire space. -/
def CompleteCoanalytic (B : Set Y) : Prop :=
  AnalyticSet Bᶜ ∧ ∀ A : Set (ℕ → ℕ), AnalyticSet Aᶜ → Reduces A B

/-- The two alternatives in the complexity dichotomy exclude each other. -/
theorem CompleteCoanalytic.not_analytic [T2Space Y] {B : Set Y} (h : CompleteCoanalytic B) :
    ¬ AnalyticSet B := by
  obtain ⟨A, ha, hn⟩ := Obstruction.analytic_not_coanalytic
  obtain ⟨g, hg, he⟩ := h.2 Aᶜ (by rwa [compl_compl])
  exact fun hb ↦ hn (he.symm ▸ hb.preimage hg)

/-- The orthogonal of an analytic family on a countable ground set is
coanalytic, with no ideal or separation hypothesis. -/
theorem analytic_compl_orth [Countable X] {I : Set (Set X)} (ha : AnalyticSet (incidence I)) :
    AnalyticSet (incidence (orth I))ᶜ := by
  have : PolishSpace (X → Bool) := {}
  rcases I.eq_empty_or_nonempty with rfl | hn
  · have he : incidence (orth (∅ : Set (Set X))) = univ := by
      ext u
      simp [incidence, orth]
    rw [he, compl_univ]
    exact isClosed_empty.analyticSet
  obtain ⟨f, rfl, hf⟩ := presented_of_analytic hn ha
  let T (H : Finset X) := {z : (X → Bool) × (ℕ → ℕ) |
    ∃ x ∉ H, z.1 x = true ∧ x ∈ f z.2}
  have ho (H) : IsOpen (T H) := by
    have he : T H = ⋃ x ∉ H, {z | z.1 x = true} ∩ {z | x ∈ f z.2} := by
      ext z
      simp [T, and_left_comm]
    rw [he]
    exact isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦
      ((isOpen_discrete ({true} : Set Bool)).preimage
        ((continuous_apply x : Continuous fun u : X → Bool ↦ u x).comp continuous_fst)).inter
        ((hf x).isOpen.preimage continuous_snd)
  have he : (incidence (orth (range f)))ᶜ = Prod.fst '' (⋂ H, T H) := by
    ext u
    constructor
    · intro hu
      change ¬ (∀ A ∈ range f, ({x | u x = true} ∩ A).Finite) at hu
      push Not at hu
      obtain ⟨_, ⟨a, rfl⟩, hi⟩ := hu
      refine ⟨(u, a), mem_iInter.mpr fun H ↦ ?_, rfl⟩
      obtain ⟨x, hx, hn⟩ := Set.Infinite.exists_notMem_finite hi H.finite_toSet
      exact ⟨x, hn, hx⟩
    rintro ⟨⟨u, a⟩, h, rfl⟩ hu
    have hs := hu _ (mem_range_self a)
    obtain ⟨x, hn, hx⟩ := mem_iInter.mp h hs.toFinset
    exact hn (hs.mem_toFinset.mpr hx)
  rw [he]
  refine (AnalyticSet.iInter (s := T) ?_).image_of_continuous continuous_fst
  intro H
  simpa only [image_id] using (ho H).analyticSet_image continuous_id

end TopologyByExample.Alpha.Transversal.Separation
