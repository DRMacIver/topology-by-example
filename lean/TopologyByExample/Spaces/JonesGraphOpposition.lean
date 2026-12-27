/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphDense
public import TopologyByExample.Spaces.JonesGraphRestrictions
public import TopologyByExample.Spaces.JonesGraphOrder
public import TopologyByExample.Spaces.JonesGraphOrbit

/-!
# Excluding a reversal of the horizontal order

A decreasing bijection of first coordinates agrees with each old
increasing map at most once. The graph closure of a reversal thus
provides two fresh coordinates in distinct old orbits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open CDHBernstein

/-- A closed relation of this kind can always be violated by
assignments over two horizontal orbits. -/
def Opposes (R : Set (Plane × Plane)) : Prop :=
  ∀ G : Set Skew, G.Countable → ∀ B : Set ℝ, B.Countable →
    ∃ p q : Plane, (p, q) ∈ R ∧ p.1 ∉ B ∧ q.1 ∉ B ∪ orbit G p.1

namespace Example

variable (A : Example)

theorem opposes {e : A.graph ≃ₜ A.graph}
    (he : ∀ a b, A.axis a < A.axis b → A.axis (e b) < A.axis (e a)) :
    Opposes (relation e) := by
  intro G hc B hb
  let bad (g : Skew) := {x : A.graph | g.base (A.axis x) = A.axis (e x)}
  have hbad (g : Skew) : (bad g).Subsingleton := by
    have hle {a b : A.graph} (ha : a ∈ bad g) (ht : b ∈ bad g) :
        ¬ A.axis a < A.axis b := by
      intro hl
      have hh := g.base.strictMono hl
      rw [show g.base (A.axis a) = A.axis (e a) from ha,
        show g.base (A.axis b) = A.axis (e b) from ht] at hh
      exact (he _ _ hl).not_ge hh.le
    intro a ha b ht
    exact A.axis.injective (le_antisymm (le_of_not_gt (hle ht ha)) (le_of_not_gt (hle ha ht)))
  have hsmall := (hb.preimage A.axis.injective).union
    ((hb.preimage (A.axis.injective.comp e.injective)).union
      (hc.biUnion fun g _ ↦ (hbad g).countable))
  have hn : ¬(univ : Set A.graph) ⊆ A.axis ⁻¹' B ∪
      ((A.axis ∘ e) ⁻¹' B ∪ ⋃ g ∈ G, bad g) := fun h ↦
    not_countable_univ (Set.Countable.mono h hsmall)
  obtain ⟨x, -, hx⟩ := not_subset.mp hn
  refine ⟨x.val, (e x).val, (graph_pin e x).1, fun h ↦ hx (Or.inl h), ?_⟩
  rintro (h | ⟨g, hg, ht⟩)
  · exact hx (Or.inr (Or.inl h))
  exact hx (Or.inr (Or.inr (mem_iUnion.mpr ⟨g, mem_iUnion.mpr ⟨hg, ht⟩⟩)))

theorem increasing (h : ∀ R, IsClosed R → Opposes R → Sealed A.graph R)
    (e : A.graph ≃ₜ A.graph) : ∀ a b, A.axis a < A.axis b → A.axis (e a) < A.axis (e b) := by
  rcases orientation e with hi | hd
  · exact hi
  exact (A.single.not_sealed e (h _ isClosed_closure (A.opposes hd))).elim

end Example

end TopologyByExample.JonesGraph
