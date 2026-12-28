/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RowColourFamilies
public import TopologyByExample.Spaces.RowIncidenceFinite
public import TopologyByExample.Spaces.RowIncidenceOrder
public import Mathlib.Topology.ExtremallyDisconnected

/-!
# Row incidence spaces with colour constraints

Both spaces have countable metacompactness and the meta-Lindelöf property
but fail submetacompactness. Matching values give sobriety. Finite ranges
of values give hyperconnectedness and failure of the Baire property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologyByExample.RowIncidence

namespace TopologyByExample.RowColour

open ScottClique Point

/-- The space with monotone labels and matching values in each column. -/
abbrev Matching := Point matching

/-- The space with countable sets of labels and bounded values in each column. -/
abbrev Bounded := Point bounded

namespace Matching

theorem prespectral : PrespectralSpace Matching := matching.prespectral

theorem scott : ScottTopologySpace Matching := matching.scott

theorem sober : SoberSpace Matching := (matching.finite_character matching_finite).1

theorem coherent : CoherentSpace Matching := (matching.finite_character matching_finite).2

theorem weaklyLindelof : WeaklyLindelofSpace Matching := matching.weaklyLindelof

theorem countablyMetacompact : CountablyMetacompactSpace Matching :=
  (coverings matching (fun _ ↦ id) (fun _ ↦ matching_bounded)).1

theorem metaLindelof : MetaLindelofSpace Matching :=
  (coverings matching (fun _ ↦ id) (fun _ ↦ matching_bounded)).2.1

theorem not_submetacompact : ¬SubmetacompactSpace Matching :=
  (coverings matching (fun _ ↦ id) (fun _ ↦ matching_bounded)).2.2

/-- The empty test is in the closures of two incompatible open cones. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected Matching := by
  intro h
  let c : Colour := fun i ↦ if i 0 then 1 else 0
  let U (i : Branch) := matching.cone {(i, c)}
  let a : Branch := fun _ ↦ false
  let b : Branch := fun _ ↦ true
  have hd : Disjoint (U a) (U b) := by
    rw [Set.disjoint_left]
    rintro (i | t) ha hb
    · exact ha
    · have he : c a = c b := t.property.2 c ⟨a, ha (mem_singleton _), rfl⟩
        ⟨b, hb (mem_singleton _), rfl⟩
      exact Nat.zero_ne_one he
  have hc (i : Branch) : test ⟨∅, matching.empty⟩ ∈ closure (U i) := by
    let t : matching.Test := ⟨row Colour i, matching.row_valid i⟩
    have ht : test t ∈ U i := singleton_subset_iff.mpr rfl
    exact closure_mono (singleton_subset_iff.mpr ht) (matching.spec_test_iff.mpr (empty_subset _))
  have hopen (i) : IsOpen (U i) := matching.open_cone (finite_singleton _)
  exact Set.disjoint_left.mp (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen
    hd (hopen a) (hopen b)) (hc a) (hc b)

end Matching

namespace Bounded

theorem prespectral : PrespectralSpace Bounded := bounded.prespectral

theorem scott : ScottTopologySpace Bounded := bounded.scott

theorem hyperconnected : PreirreducibleSpace Bounded := bounded.hyperconnected bounded_union

theorem coherent : CoherentSpace Bounded := bounded.coherent bounded_union

theorem weaklyLindelof : WeaklyLindelofSpace Bounded := bounded.weaklyLindelof

theorem countablyMetacompact : CountablyMetacompactSpace Bounded :=
  (coverings bounded (fun _ ↦ matching_bounded) (fun _ ↦ id)).1

theorem metaLindelof : MetaLindelofSpace Bounded :=
  (coverings bounded (fun _ ↦ matching_bounded) (fun _ ↦ id)).2.1

theorem not_submetacompact : ¬SubmetacompactSpace Bounded :=
  (coverings bounded (fun _ ↦ matching_bounded) (fun _ ↦ id)).2.2

/-- A single column yields a sequence of dense open cones with empty intersection. -/
theorem not_baire : ¬BaireSpace Bounded := by
  intro h
  have := hyperconnected
  let b (n : ℕ) : Branch := fun m ↦ decide (n = m)
  have hb : Function.Injective b := by
    intro m n he
    simpa [b] using congrFun he n
  let c := Function.invFun b
  have hc : Function.LeftInverse c b := Function.leftInverse_invFun hb
  let U (n : ℕ) := bounded.cone {(b n, c)}
  have ho (n) : IsOpen (U n) := bounded.open_cone (finite_singleton _)
  have hd (n) : Dense (U n) := (ho n).dense
    ⟨test ⟨_, bounded.row_valid (b n)⟩, singleton_subset_iff.mpr rfl⟩
  obtain ⟨x, hx⟩ := (h.baire_property U ho hd).nonempty
  cases x with
  | foot _ => exact mem_iInter.mp hx 0
  | test t =>
    apply (infinite_univ : (univ : Set ℕ).Infinite)
    apply (t.property.2 c).subset
    intro n _
    exact ⟨b n, mem_iInter.mp hx n (mem_singleton _), hc n⟩

end Bounded

end TopologyByExample.RowColour
