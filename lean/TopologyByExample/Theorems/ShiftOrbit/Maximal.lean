/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftOrbit.Family
public import TopologyByExample.Theorems.ShiftOrbit.Profile
public import TopologyByExample.Theorems.ShiftOrbit.Generic
import TopologyByExample.Theorems.LeafBundle026

/-!
# The maximum possible family of incomparable countable spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

open RigidTraces (Free)
open Cardinal hiding univ

namespace Action

variable {G : Type} [Group G] (a : Action G) (r : Free)

/-- The topology transferred back to the group itself. -/
@[instance_reducible] def labelled : TopologicalSpace G := induced (a.pt r) inferInstance

theorem homeomorph_labelled :
    letI := a.labelled r
    IsHomeomorph (a.pt r) := by
  let _ := a.labelled r
  exact isHomeomorph_iff_isEmbedding_surjective.mpr
    ⟨IsEmbedding.induced (a.pt r).injective, (a.pt r).surjective⟩

variable {a} {f : Stage → Free}

/-- Even the finite powers of different spaces have no common
nondiscrete subspace. -/
theorem Separated.common_powers (h : a.Separated f) {i j : Stage} (hij : i ≠ j)
    {Z : Type*} [TopologicalSpace Z] {m n : ℕ}
    {e : Z → (Fin m → a.Lift (f i))} {g : Z → (Fin n → a.Lift (f j))}
    (he : IsEmbedding e) (hg : IsEmbedding g) : DiscreteTopology Z := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun z ↦ ?_
  rcases lt_or_gt_of_ne hij with hl | hl
  · rw [← show g ⁻¹' {g z} = {z} from Set.ext fun _ ↦ hg.injective.eq_iff]
    exact h.powers hl he hg.continuous _
  rw [← show e ⁻¹' {e z} = {z} from Set.ext fun _ ↦ he.injective.eq_iff]
  exact h.powers hl hg he.continuous _

/-- Distinct stages give different topologies on the original group. -/
theorem Separated.injective [Infinite G] (h : a.Separated f) :
    Injective (fun i ↦ a.labelled (f i)) := by
  intro i j he
  by_contra hn
  let _ := a.labelled (f i)
  have hi : IsHomeomorph (a.pt (f i)) := a.homeomorph_labelled _
  have hj : IsEmbedding (a.pt (f j)) := ⟨⟨he⟩, (a.pt _).injective⟩
  have := h.common hn (isHomeomorph_iff_isEmbedding_surjective.mp hi).1 hj
  have ho := hi.isOpenMap {1} (isOpen_discrete _)
  rw [image_singleton] at ho
  exact a.no_isolated _ ⟨_, ho⟩

/-- No more topologies are possible on these labels. -/
theorem Separated.maximum [Countable G] [Infinite G] (h : a.Separated f) :
    #(TopologicalSpace G) = 2 ^ 𝔠 := by
  refine le_antisymm ?_ (mk_stage.ge.trans (mk_le_of_injective h.injective))
  let p (t : TopologicalSpace G) : Set (Set G) := {s | t.IsOpen s}
  have hp : Injective p := fun _ _ he ↦ TopologicalSpace.ext_iff.mpr (Set.ext_iff.mp he)
  exact (mk_le_of_injective hp).trans_eq (by rw [mk_set, mk_set, mk_eq_aleph0 G,
    two_power_aleph0])

variable (a) [Infinite G]

theorem no_group : ¬ AdmitsTopologicalGroupStructure (a.Lift r) := by
  intro h
  have := a.pi_weight r
  have : CountablePiCharacter (a.Lift r) := CountablePiWeight.character
  exact a.not_first_countable r first_of_group_pi

/-- Countably many prescribed infinite subsets can be made dense
simultaneously throughout a maximal-size family. -/
theorem maximal_family [Countable G] {F : Set (Set G)}
    (hc : F.Countable) (hi : ∀ B ∈ F, B.Infinite) :
    ∃ (b : Action G) (f : Stage → Free), b.Separated f ∧
      Injective (fun j ↦ b.labelled (f j)) ∧ #Stage = 2 ^ 𝔠 ∧
      #(TopologicalSpace G) = 2 ^ 𝔠 ∧ ∀ j,
        (∀ B ∈ F, Dense (b.pt (f j) '' B)) ∧
        HomogeneousSpace (b.Lift (f j)) ∧ T2Space (b.Lift (f j)) ∧
        ZeroDimensionalSpace (b.Lift (f j)) ∧ CountablePiWeight (b.Lift (f j)) ∧
        ExtremallyDisconnected (b.Lift (f j)) ∧ NodecSpace (b.Lift (f j)) ∧
        ¬ HasIsolatedPoint (b.Lift (f j)) ∧ ¬ AdmitsTopologicalGroupStructure (b.Lift (f j)) := by
  obtain ⟨b, hb⟩ := exists_action hc hi
  obtain ⟨f, _, hf⟩ := b.sequence (D := ∅) (by
    exact (le_aleph0_iff_set_countable.mpr countable_empty).trans_lt
      (aleph0_le_continuum.trans_lt (Cardinal.cantor 𝔠)))
  exact ⟨b, f, hf, hf.injective, mk_stage, hf.maximum, fun j ↦
    ⟨fun B hB ↦ (b.dense_iff _ B).mpr (hb B hB), b.homogeneous _, inferInstance,
      inferInstance, b.pi_weight _, b.extremal _, b.nodec _, b.no_isolated _, b.no_group _⟩⟩

/-- The members of the maximal family, with their translations, mixing and common subspaces. -/
theorem group_topologies [Countable G] {F : Set (Set G)}
    (hc : F.Countable) (hi : ∀ B ∈ F, B.Infinite) :
    ∃ (b : Action G) (f : Stage → Free), #Stage = 2 ^ 𝔠 ∧ #(TopologicalSpace G) = 2 ^ 𝔠 ∧
      (∀ i j, i ≠ j → IsEmpty (b.Lift (f i) ≃ₜ b.Lift (f j))) ∧
      (∀ i j, i ≠ j → ∀ (Z : Type) [TopologicalSpace Z] (m n : ℕ)
        (u : Z → (Fin m → b.Lift (f i))) (v : Z → (Fin n → b.Lift (f j))),
        IsEmbedding u → IsEmbedding v → DiscreteTopology Z) ∧
      ∀ j, (∀ B ∈ F, Dense (b.pt (f j) '' B)) ∧
        (∀ g k, b.left (f j) g (b.pt (f j) k) = b.pt (f j) (g * k)) ∧
        (∀ U V : Set (b.Lift (f j)), IsOpen U → U.Nonempty → IsOpen V → V.Nonempty →
          ∀ᶠ g in cofinite, ∃ x ∈ U, b.left (f j) g x ∈ V) ∧
        ¬ HasIsolatedPoint (b.Lift (f j)) ∧ T2Space (b.Lift (f j)) ∧
        ZeroDimensionalSpace (b.Lift (f j)) ∧ ExtremallyDisconnected (b.Lift (f j)) ∧
        NodecSpace (b.Lift (f j)) ∧ CountablePiWeight (b.Lift (f j)) ∧
        ¬ AdmitsTopologicalGroupStructure (b.Lift (f j)) := by
  obtain ⟨b, f, hf, _, hs, ht, hb⟩ := maximal_family hc hi
  refine ⟨b, f, hs, ht, fun i j hn ↦ ⟨fun e ↦ ?_⟩,
    fun i j hn Z _ m n u v hu hv ↦ hf.common_powers hn hu hv, fun j ↦ ?_⟩
  · have : DiscreteTopology (b.Lift (f i)) := hf.common hn IsEmbedding.id e.isEmbedding
    exact b.no_isolated (f i) ⟨b.pt (f i) 1, isOpen_discrete _⟩
  obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈⟩ := b.lift_properties (f j)
  exact ⟨(hb j).1, h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈, b.no_group _⟩

end Action

end TopologyByExample.ShiftOrbit
