/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureIntersections
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.VolterraSpaces
import Mathlib.Topology.Baire.Lemmas

/-!
# Countable closed partitions of anti-Urysohn spaces

Two distinct cells of a closed partition cannot both have nonempty interior.
Either the Baire property or the almost P property suffices to exclude a
nontrivial countable partition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.AntiUrysohnSpace

variable {X : Type*} [TopologicalSpace X] [AntiUrysohnSpace X]

private theorem unique_label {f : X → ℕ} (hc : ∀ n, IsClosed {x | f x = n}) {m n : ℕ}
    (hm : (interior {x | f x = m}).Nonempty) (hn : (interior {x | f x = n}).Nonempty) :
    m = n := by
  obtain ⟨x, hx, hy⟩ := meet _ _ isOpen_interior hm isOpen_interior hn
  have hx' : f x = m := closure_minimal interior_subset (hc m) hx
  have hy' : f x = n := closure_minimal interior_subset (hc n) hy
  exact hx'.symm.trans hy'

/-- The interiors of the closed cells have dense union by the Baire property. -/
theorem sigmaConnected_of_baire [BaireSpace X] : RadialMore.SigmaConnected X := by
  refine ⟨fun f hc x y ↦ ?_⟩
  have : Nonempty X := ⟨x⟩
  have hd := dense_iUnion_interior_of_closed hc
    (eq_univ_of_forall fun z ↦ mem_iUnion.mpr ⟨f z, rfl⟩)
  obtain ⟨z, hz⟩ := hd.nonempty
  obtain ⟨m, hm⟩ := mem_iUnion.mp hz
  have hall : ∀ a, f a = m := by
    intro a
    refine closure_minimal ?_ (hc m) (hd a)
    intro b hb
    obtain ⟨n, hn⟩ := mem_iUnion.mp hb
    exact (show f b = n from interior_subset hn).trans (unique_label hc ⟨_, hn⟩ ⟨_, hm⟩)
  exact (hall x).trans (hall y).symm

/-- Each closed cell is a Gδ because all the other cells are closed. -/
theorem sigmaConnected_of_almostP (ha : AlmostPSpace X) : RadialMore.SigmaConnected X := by
  refine ⟨fun f hc x y ↦ ?_⟩
  have h (a : X) : (interior {z | f z = f a}).Nonempty := by
    refine ha _ ?_ ⟨a, rfl⟩
    let I := {i : ℕ // i ≠ f a}
    have he : {z | f z = f a} = ⋂ i : I, {z | f z = i.val}ᶜ := by
      ext z
      constructor
      · intro hz
        exact mem_iInter.mpr fun i hi ↦ i.property ((show f z = i.val from hi).symm.trans hz)
      intro hz
      exact by_contra fun hn ↦ mem_iInter.mp hz ⟨f z, hn⟩ rfl
    rw [he]
    exact IsGδ.iInter_of_isOpen fun i ↦ (hc i.val).isOpen_compl
  exact unique_label hc (h x) (h y)

end TopologyByExample.AntiUrysohnSpace
