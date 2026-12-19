/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Metrizable.Uniformity
public import TopologyByExample.Spaces.CayleyGraph
public import TopologyByExample.Spaces.RigidSlots.Compact

/-!
# Connected Cayley graphs and their point orbits

The label family controls separability through the disjoint open edges.
Any one such edge meets each orbit at most once, so there are always
infinitely many orbits and a separable graph cannot be countable dense
homogeneous.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval
open scoped UniformConvergence

namespace TopologyByExample.Cayley

open PuncturedRigidSquareSum (puncture puncture_injective)


open Cardinal

namespace Plan

variable {V E : Type} (P : Plan V E)

theorem separates [Countable E] : SeparableSpace P.Space := by
  let := RigidSquare.secondCountableTopology
  let f (z : Σ _ : E, RigidSquare) := P.put z.1 z.2
  have hf : Continuous f := continuous_sigma_iff.mpr P.continuous_put
  have hs : Surjective f := by
    intro z
    obtain ⟨e, x, he⟩ := P.edge_cases z
    exact ⟨⟨e, x⟩, he⟩
  exact hs.denseRange.separableSpace hf

theorem strips_countable [SeparableSpace P.Space] : Countable E := by
  have hd : Pairwise (Disjoint on P.strip) :=
    fun e f hn ↦ disjoint_left.mpr (fun _ he hf ↦ hn (P.strip_unique e f he hf))
  exact hd.countable_of_isOpen_disjoint P.open_strip (fun e ↦ (P.connected_strip e).nonempty)

private theorem strip_uncountable (e : E) : ¬(P.strip e).Countable := by
  intro h
  rw [P.strip_eq] at h
  have hs := countable_of_injective_of_countable_image (P.put_injective e).injOn h
  have hu : (univ : Set RigidSquare).Countable := by
    refine ((hs.insert (puncture 0)).insert (puncture (P.mark e))).mono ?_
    intro x _
    by_cases hx : x = puncture (P.mark e)
    · exact Or.inl hx
    by_cases hy : x = puncture 0
    · exact Or.inr (Or.inl hy)
    exact Or.inr (Or.inr ⟨hx, hy⟩)
  have : Countable RigidSquare := countable_univ_iff.mp hu
  have hc : Countable I := puncture_injective.countable
  exact (aleph0_lt_continuum.not_ge (by
    have := mk_le_aleph0_iff.mpr hc
    rwa [mk_Icc_real zero_lt_one] at this))

private theorem strip_fixed (e : E) (h : P.Space ≃ₜ P.Space) (x : P.Space)
    (hx : x ∈ P.strip e) (hy : h x ∈ P.strip e) : h x = x := by
  obtain ⟨f, ht, -, -, hf⟩ := P.preserves h e
  rw [P.strip_eq] at hx
  obtain ⟨z, hz, rfl⟩ := hx
  have hm : h (P.put e z) ∈ P.strip f := by
    rw [hf, P.strip_eq, ht]
    exact mem_image_of_mem _ hz
  exact (P.strip_unique e f hy hm).symm ▸ hf z

theorem orbits [Nonempty E] : ¬FinitelyManyOrbitsSpace P.Space :=
  let e := Classical.arbitrary E
  OrbitSlot.not_finitelyManyOrbitsSpace (P.strip_fixed e)
    (fun h ↦ P.strip_uncountable e h.countable)

theorem not_cdh [Nonempty E] [SeparableSpace P.Space] :
    ¬CountableDenseHomogeneousSpace P.Space :=
  let e := Classical.arbitrary E
  OrbitSlot.not_countableDenseHomogeneousSpace (P.strip_fixed e) (P.strip_uncountable e)

end Plan

variable (G : Type) (n : ℕ) (J : Type) (weak : Bool) [Group G] [Fits G] [Fits J]
  [Nontrivial G] [Infinite J]

theorem metrizable : MetrizableSpace (Space G n J false) :=
  ((graph G n J false).induced rfl).metrizableSpace

theorem t2 : T2Space (Space G n J weak) := inferInstance

theorem noncompact : ¬CompactSpace (Space G n J weak) :=
  fun _ ↦ (graph G n J weak).no_compact (Sum.inl 1) univ isCompact_univ Filter.univ_mem

theorem connected : PreconnectedSpace (Space G n J weak) := by
  let := RigidSquare.preconnectedSpace
  let P := graph G n J weak
  have hr (e) := isPreconnected_range (P.continuous_put e)
  have link (v : Nodes G n) : ∃ S, IsPreconnected S ∧ origin G n J weak ∈ S ∧ P.vertex v ∈ S := by
    by_cases hv : v = Sum.inl 1
    · subst v
      exact ⟨_, isPreconnected_singleton, mem_singleton _, mem_singleton _⟩
    let f : Arrows G n J := (1, ⟨v, hv⟩, Classical.arbitrary J)
    have hd : P.dst f = v := slide_one G n v
    exact ⟨_, hr f, ⟨_, P.put_src f⟩, ⟨_, (P.put_dst f).trans (congrArg P.vertex hd)⟩⟩
  constructor
  apply isPreconnected_of_forall (origin G n J weak)
  intro z _
  obtain ⟨e, x, rfl⟩ := P.edge_cases z
  obtain ⟨S, hs, ha, hb⟩ := link (P.src e)
  exact ⟨S ∪ range (P.put e), subset_univ _, Or.inl ha, Or.inr (mem_range_self x),
    hs.union _ hb ⟨_, P.put_src e⟩ (hr e)⟩

theorem orbits : ¬FinitelyManyOrbitsSpace (Space G n J weak) := (graph G n J weak).orbits

theorem separable [Countable G] [Countable J] : SeparableSpace (Space G n J weak) :=
  (graph G n J weak).separates

theorem not_cdh [Countable G] [Countable J] : ¬CountableDenseHomogeneousSpace (Space G n J weak) :=
  let := separable G n J weak
  (graph G n J weak).not_cdh

theorem nonseparable [Uncountable J] : ¬SeparableSpace (Space G n J weak) := by
  intro h
  have := (graph G n J weak).strips_countable
  let v := (Classical.arbitrary (Labels G n J)).1
  have hf : Injective (fun j : J ↦ ((1, v, j) : Arrows G n J)) :=
    fun _ _ he ↦ congrArg (fun e ↦ e.2.2) he
  exact not_countable hf.countable

end TopologyByExample.Cayley
