/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Topology.UniformSpace.Uniformizable
import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import TopologyByExample.Theorems.SeedDiagonal.Construction
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# A reduction to a uniquely homogeneous Lipham space

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SeedDiagonal

open Cardinal BernsteinRecursion BooleanLipham

variable {G : Type} [AddCommGroup G]

variable {d : ℕ → G} {p : Index → Entry G} {a : Index}
  {A : Index → Set G} {R : Index → AddSubgroup G → Set G} {t : Index → Job}

variable [TopologicalSpace G] [T2Space G]

variable [IsTopologicalAddGroup G]

/-- Once the subgroup is connected, the only continuous self-maps
with countable fibres are translations. -/
theorem translations [PreconnectedSpace G] (h : ∀ e : G → G, Continuous e → SmallShift e) :
    UniquelyHomogeneousSpace G ∧
    ∀ e : G → G, Continuous e → (∀ y, {x | e x = y}.Countable) → ∀ x, e x = x + e 0 := by
  have : CompletelyRegularSpace G := by
    let : UniformSpace G := IsTopologicalAddGroup.rightUniformSpace G
    exact UniformSpace.toCompletelyRegularSpace
  exact ⟨unique (fun e ↦ h e e.continuous), fun e hc ↦ translation (h e hc) hc⟩

/-- Theorem R for an arbitrary schedule that yields a biconnected subgroup. -/
theorem Run.lipham (h : Run d A R t p) (ht : Repeats t)
    (hG : ∀ x : G, x + x = 0) (hd : (total d p : Set G) ⊆ closure (range d))
    (hc : BiconnectedSpace (total d p)) :
    Nontrivial (total d p) ∧ BiconnectedSpace (total d p) ∧
      ¬ HasDispersionPoint (total d p) ∧ UniquelyHomogeneousSpace (total d p) := by
  have : Infinite (total d p) :=
    aleph0_le_mk_iff.mp (aleph0_le_continuum.trans_eq (h.size ht).symm)
  have hu := (translations (G := total d p)
    (fun _ he ↦ h.small_shift ht hG (dense_seed hd) he)).1
  refine ⟨inferInstance, hc, ?_, hu⟩
  intro hp
  have : HomogeneousSpace (total d p) := ⟨fun x y ↦ ⟨Homeomorph.addRight (y - x),
    add_sub_cancel x y⟩⟩
  exact not_subsingleton (total d p) PolishSpaces.homogeneous_hasDispersionPoint_t1_subsingleton

/-- It suffices to arrange biconnectedness and density of the seed by
requirements tolerant of small exclusions. -/
theorem reduction (hG : ∀ x : G, x + x = 0) (d : ℕ → G) (h : Tolerant A R)
    (hR : ∀ H : AddSubgroup G, #H = 𝔠 → (∀ n, d n ∈ H) → Meets d H R →
      (H : Set G) ⊆ closure (range d) ∧ BiconnectedSpace H) :
    ∃ H : AddSubgroup G, #H = 𝔠 ∧ (∀ n, d n ∈ H) ∧ Meets d H R ∧
      Nontrivial H ∧ BiconnectedSpace H ∧ ¬ HasDispersionPoint H ∧ UniquelyHomogeneousSpace H := by
  obtain ⟨t, ht⟩ := schedule
  obtain ⟨p, hp⟩ := run_exists h d t
  obtain ⟨hc, hb⟩ := hR _ (hp.size ht) (seed_mem d p) (hp.meets ht)
  exact ⟨total d p, hp.size ht, seed_mem d p, hp.meets ht, hp.lipham ht hG hc hb⟩

end TopologyByExample.SeedDiagonal
