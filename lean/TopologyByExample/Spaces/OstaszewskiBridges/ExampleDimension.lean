/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Upper
public import TopologyByExample.Spaces.OstaszewskiBridges.ExampleRegular
public import TopologyByExample.Theorems.CompleteProperties
import TopologyByExample.Theorems.ZeroDimAndScatteredChar

/-!
# The Ostaszewski example has covering dimension two

At least one of any two disjoint closed sets of centres is compact.
It can therefore be separated from the other by a clopen set.
The resulting zero-dimensional shrinking on the centres combines
with one family for each circle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Example

open OrdinalCombinatorics Ostaszewski

variable (h : Diamond)

theorem separate_compact {A B : Set (OstaszewskiSpace h)} (ha : IsCompact A)
    (hb : IsClosed B) (hd : Disjoint A B) :
    ∃ U, IsClopen U ∧ A ⊆ U ∧ B ⊆ Uᶜ := by
  let R := (patches h).rows
  choose n hn using fun a : A ↦ (R a).refine Bᶜ
    (hb.isOpen_compl.mem_nhds (disjoint_left.mp hd a.property))
  let V (a : A) := (R a).K (n a)
  obtain ⟨F, hf⟩ := ha.elim_finite_subcover V (fun a ↦ (R a).opened (n a))
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, (R x).mem _⟩)
  refine ⟨_, isClopen_biUnion_finset (s := F) (f := V)
    (fun a _ ↦ ⟨((R a).compact _).isClosed, (R a).opened _⟩), hf, ?_⟩
  exact subset_compl_comm.mp (iUnion₂_subset fun a _ ↦ hn a)

theorem ultranormal : UltranormalSpace (OstaszewskiSpace h) := by
  constructor
  intro A B ha hb hd
  rcases closed_dichotomy h ha with ⟨-, hka⟩ | hca
  · exact separate_compact h hka hb hd
  rcases closed_dichotomy h hb with ⟨-, hkb⟩ | hcb
  · obtain ⟨U, hu, hbu, hau⟩ := separate_compact h hkb ha hd.symm
    exact ⟨Uᶜ, hu.compl, hau, by rwa [compl_compl]⟩
  exfalso
  refine nonleaves h ((hca.union hcb).mono fun x _ ↦ ?_)
  by_cases hx : x ∈ A
  · exact .inr (disjoint_left.mp hd hx)
  exact .inl hx

theorem upper : CoveringDimLe (Space h) 2 := by
  have := ultranormal h
  exact Layers.upper (layout h) (patches h).layout_basis
    Characterisations.coveringDimLe_zero_of_ultranormal

theorem dimension : CoveringDimLe (Space h) 2 ∧ ¬CoveringDimLe (Space h) 1 :=
  ⟨upper h, fun hl ↦ not_dim_one h ⟨hl⟩⟩

theorem finite_dimensional : FiniteDimensionalSpace (Space h) := ⟨2, upper h⟩

end Example

end TopologyByExample.HalfLineBridges
