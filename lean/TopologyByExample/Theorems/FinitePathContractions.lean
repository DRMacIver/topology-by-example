/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteComponents
public import TopologyByExample.Theorems.PathsWithoutSequences
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Contracting path components by closed specialisations

When no injective sequence converges, every path has finite image.
On a finite connected set, a function constant along specialisations is
constant. If every point has a unique closed specialisation this provides
a contraction of each path component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.FinitePathContractions

variable {X : Type*} [TopologicalSpace X]

/-- On a finite connected set, the fibres of a function constant along
specialisations cannot be separated into two nonempty families. -/
theorem eq_of_finite_preconnected {Y : Type*} (r : X → Y)
    (hr : ∀ a b, a ⤳ b → r a = r b) {S : Set X} (hf : S.Finite)
    (hc : IsPreconnected S) {x y : X} (hx : x ∈ S) (hy : y ∈ S) : r x = r y := by
  by_contra hne
  let A := ⋃ a ∈ {a ∈ S | r x = r a}, closure ({a} : Set X)
  let B := ⋃ b ∈ {b ∈ S | r x ≠ r b}, closure ({b} : Set X)
  have ha : IsClosed A := (hf.sep _).isClosed_biUnion fun _ _ ↦ isClosed_closure
  have hb : IsClosed B := (hf.sep _).isClosed_biUnion fun _ _ ↦ isClosed_closure
  have cover : S ⊆ A ∪ B := by
    intro z hz
    by_cases h : r x = r z
    · exact Or.inl (mem_iUnion₂.mpr ⟨z, ⟨hz, h⟩, subset_closure (mem_singleton z)⟩)
    · exact Or.inr (mem_iUnion₂.mpr ⟨z, ⟨hz, h⟩, subset_closure (mem_singleton z)⟩)
  obtain ⟨z, -, hza, hzb⟩ := isPreconnected_closed_iff.mp hc A B ha hb cover
    ⟨x, hx, mem_iUnion₂.mpr ⟨x, ⟨hx, rfl⟩, subset_closure (mem_singleton x)⟩⟩
    ⟨y, hy, mem_iUnion₂.mpr ⟨y, ⟨hy, hne⟩, subset_closure (mem_singleton y)⟩⟩
  obtain ⟨a, ⟨-, he⟩, haz⟩ := mem_iUnion₂.mp hza
  obtain ⟨b, ⟨-, hn⟩, hbz⟩ := mem_iUnion₂.mp hzb
  exact hn (he.trans ((hr a z (specializes_iff_mem_closure.mpr haz)).trans
    (hr b z (specializes_iff_mem_closure.mpr hbz)).symm))

variable (h : ∀ x : X, ∃! p, IsClosed ({p} : Set X) ∧ p ∈ closure ({x} : Set X))
  (hn : ¬ HasNontrivialConvergentSequence X)
include h hn

/-- Every path component contracts to its unique closed point. -/
theorem contractible_pathComponent (x : X) : ContractibleSpace (pathComponent x) := by
  choose r hr using fun a ↦ (h a).exists
  have const (a b : X) (hab : a ⤳ b) : r a = r b :=
    (h a).unique (hr a) ⟨(hr b).1, hab.closure_subset (hr b).2⟩
  have hx := specializes_iff_mem_closure.mpr (hr x).2
  have hm : r x ∈ pathComponent x :=
    joinedIn_univ.mp (hx.joinedIn (mem_univ _) (mem_univ _))
  refine SpecializationContractions.contractible_of_extremum ⟨r x, hm⟩ (.inl fun y ↦ ?_)
  obtain ⟨p⟩ := mem_pathComponent_iff.mp y.property
  have hf := finite_range_of_seqCompact_of_no_injective_sequence p.continuous hn
  have he : r x = r y.val := eq_of_finite_preconnected r const hf
    (isPreconnected_range p.continuous) ⟨0, p.source⟩ ⟨1, p.target⟩
  apply (subtype_specializes_iff _ _).mpr
  change y.val ⤳ r x
  rw [he]
  exact specializes_iff_mem_closure.mpr (hr y.val).2

/-- Positive homotopy groups vanish, since based cubes lie in one path component. -/
theorem subsingleton_homotopyGroup (x : X) (n : ℕ) (hn' : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n X x) := by
  have := contractible_pathComponent h hn x
  exact LocalHomotopy.subsingleton_homotopyGroup_of_weak_pathComponent
    LocalHomotopy.weakContractible_of_contractible n hn'

/-- The fundamental group is trivial at each base point. -/
theorem subsingleton_fundamentalGroup (x : X) : Subsingleton (FundamentalGroup X x) := by
  have := subsingleton_homotopyGroup h hn x 1 one_pos
  exact (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).symm.injective.subsingleton

/-- All fundamental groups are finite. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := subsingleton_fundamentalGroup h hn x; infer_instance⟩

/-- All fundamental groups are abelian. -/
theorem abelianFundamentalGroup : AbelianFundamentalGroupSpace X :=
  ⟨fun x _ _ ↦ (subsingleton_fundamentalGroup h hn x).elim _ _⟩

/-- All fundamental groups are torsion-free. -/
theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (subsingleton_fundamentalGroup h hn x).elim _ _⟩

/-- The space is aspherical. -/
theorem aspherical : AsphericalSpace X :=
  ⟨fun x n hn' ↦ subsingleton_homotopyGroup h hn x n (by omega)⟩

/-- Positive singular homology vanishes over any commutative ring. -/
theorem subsingleton_singularHomology (R : Type) [CommRing R] (n : ℕ) :
    Subsingleton (SingularHomology R X (n + 1)) :=
  ComponentHomology.vanishing (subsingleton_homotopyGroup h hn) R n

/-- The first integral homology group is trivial. -/
theorem trivialFirstHomology : TrivialFirstHomologySpace X :=
  ⟨subsingleton_singularHomology h hn ℤ 0⟩

/-- All integral homology groups are torsion-free. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace X := by
  have := aspherical h hn
  have := finiteFundamentalGroup h hn
  have := torsionFreeFundamentalGroup h hn
  exact ComponentHomology.torsionFree

end TopologyByExample.FinitePathContractions
