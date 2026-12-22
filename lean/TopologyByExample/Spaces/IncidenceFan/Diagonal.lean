/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidenceFan.Base
import TopologyByExample.Spaces.LeafBundle013
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Converging sets in the incidence fan

Each row of leaves converges to the tip, but any choice of one point per row
misses an open neighbourhood of the tip. Closure at the tip can nevertheless
be tested by sequences from individual rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.IncidenceFan

open Space

private theorem tip_avoid {A : Set Space}
    (ha : ∀ i : G, {j : G | leaf (point i j) ∈ A}.Finite) :
    IsOpen (insert tip (range leaf \ A)) := by
  refine ⟨by simp [preimage], by simp, fun _ i ↦ (ha i).subset ?_⟩
  intro j hj
  exact by_contra fun h ↦ hj (Or.inr ⟨mem_range_self _, h⟩)

private theorem row_limit (i : G) {u : ℕ → G} (hu : Function.Injective u) :
    Tendsto (fun n ↦ leaf (point i (u n))) atTop (𝓝 tip) := by
  refine tendsto_nhds.mpr fun U ho ht ↦ ?_
  have h := hu.tendsto_cofinite.eventually (ho.2.2 ht i).eventually_cofinite_notMem
  rw [Nat.cofinite_eq_atTop] at h
  exact h.mono fun _ hn ↦ not_not.mp hn

private theorem leaf_inj {i j k l : G} (h : leaf (point i j) = leaf (point k l)) :
    i = k ∧ j = l :=
  Prod.mk.inj (congrArg Spaces.Incidence.Point.val (leaf.inj h))

/-- A neighbourhood of the tip can omit an arbitrary diagonal of the rows. -/
theorem not_alpha : ¬ Alpha.Space .four Space := by
  let g := Infinite.natEmbedding G
  let p (i j : ℕ) := leaf (point (g i) (g j))
  refine Alpha.not_four_of_fan tip p (fun _ _ _ _ h ↦
    ⟨g.injective (leaf_inj h).1, g.injective (leaf_inj h).2⟩)
    (fun i ↦ row_limit (g i) g.injective) fun d ↦ ?_
  let A := range fun i ↦ p i (d i)
  have hf (i : G) : {j : G | leaf (point i j) ∈ A}.Finite := by
    apply Set.Subsingleton.finite
    rintro j ⟨m, hm⟩ k ⟨n, hn⟩
    have e := g.injective ((leaf_inj hm).1.trans (leaf_inj hn).1.symm)
    subst n
    exact (leaf_inj hm).2.symm.trans (leaf_inj hn).2
  refine ⟨_, (tip_avoid hf).mem_nhds (mem_insert _ _), fun n hn ↦ ?_⟩
  rcases hn with h | h
  · cases h
  exact h.2 (mem_range_self n)

private theorem base_closure {A : Set Space} {x : X} (h : base x ∈ closure A) :
    x ∈ closure (base ⁻¹' A ∪ leaf ⁻¹' A) := by
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  have ho : IsOpen (base '' U ∪ leaf '' U) := by
    refine ⟨by simpa [preimage] using hu, ?_, by simp⟩
    rintro y (⟨z, hz, he⟩ | ⟨z, hz, he⟩)
    · cases he
      exact Or.inr (mem_image_of_mem _ hz)
    cases he
  obtain ⟨_, ⟨z, hz, rfl⟩ | ⟨z, hz, rfl⟩, ha⟩ :=
    mem_closure_iff.mp h _ ho (Or.inl (mem_image_of_mem _ hx))
  · exact ⟨z, hz, Or.inl ha⟩
  exact ⟨z, hz, Or.inr ha⟩

/-- Closure is detected by sequences, using a single infinite row at the tip
and lifting sequences from the incidence space at original points. -/
theorem frechet : FrechetUrysohnSpace Space := by
  constructor
  rintro A (x | x | _) h
  · have : SecondCountableTopology X := Spaces.Incidence.second model.S
    obtain ⟨u, hu, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ (base_closure h)
    have lift (n : ℕ) : ∃ z ∈ A, z = base (u n) ∨ z = leaf (u n) :=
      (hu n).elim (fun hn ↦ ⟨_, hn, Or.inl rfl⟩) (fun hn ↦ ⟨_, hn, Or.inr rfl⟩)
    choose v hv he using lift
    refine ⟨v, hv, tendsto_nhds.mpr fun U ho hx ↦ ?_⟩
    refine (ht.eventually (ho.1.eventually_mem hx)).mono fun n hn ↦ ?_
    rcases he n with eq | eq
    · exact eq.symm ▸ (show base (u n) ∈ U from hn)
    exact eq.symm ▸ ho.2.1 _ hn
  · have ho : IsOpen {leaf x} := ⟨by simp [preimage], by simp, by simp⟩
    obtain ⟨_, rfl, ha⟩ := mem_closure_iff.mp h _ ho rfl
    exact subset_seqClosure ha
  by_cases ht : tip ∈ A
  · exact subset_seqClosure ht
  obtain ⟨i, hi⟩ : ∃ i : G, {j : G | leaf (point i j) ∈ A}.Infinite := by
    by_contra! hn
    obtain ⟨_, rfl | h', ha⟩ := mem_closure_iff.mp h _ (tip_avoid hn) (mem_insert _ _)
    · exact ht ha
    exact h'.2 ha
  let g := hi.natEmbedding
  exact ⟨fun n ↦ leaf (point i (g n)), fun n ↦ (g n).property,
    row_limit i (Subtype.val_injective.comp g.injective)⟩

/-- The convergent sequences witness radiality. -/
theorem radial : RadialSpace Space := by
  have := frechet
  exact CompactHausdorff.frechetUrysohn_radial

end TopologyByExample.IncidenceFan
