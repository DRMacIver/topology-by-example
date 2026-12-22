/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Indices
import TopologyByExample.Slices.Dispersion.Prism
import TopologyByExample.Slices.Dispersion.Closed
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.TinyBundle041
import TopologyByExample.Theorems.FixedMore
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Spaces.TinyBundle005

/-!
# Countably infinite connected T₁ examples

Such spaces have no nonconstant paths and no isolated points. Their
degree-zero homology is infinitely generated. The free ultrafilter topology
and the square of the one-point compactification of the rationals give two
different assignments of α₁, countable π-weight and strong paracompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.PilotPriorDirect

open Pilot CWComplexes LocalHomotopy PolishSpaces Refinements

open Filter

/-- In the two countable examples, the strong paracompactness sign agrees with
countable π-weight and is opposite to the α₁ sign. -/
def countableRow (s : Bool) : Signs :=
  ⟨!s, false, true, s, false, true, false, false,
    s, true, true, true, true, false, true, false⟩

section Countable

variable {X : Type} [TopologicalSpace X] [T1Space X] [Countable X] [Infinite X]
  [PreconnectedSpace X]

omit [Countable X] in
private theorem no_singleton (x : X) : ¬IsOpen ({x} : Set X) := by
  intro ho
  obtain ⟨y, hy⟩ := exists_ne x
  have he := (show IsClopen {x} from ⟨isClosed_singleton, ho⟩).eq_univ (singleton_nonempty _)
  exact hy (show y ∈ ({x} : Set X) by rw [he]; trivial)

private theorem no_baire : ¬BaireSpace X := by
  intro h
  have hd : Dense (⋂ x : X, ({x} : Set X)ᶜ) := dense_iInter_of_isOpen
    (fun _ ↦ isOpen_compl_singleton)
    (fun x ↦ dense_compl_singleton_iff_not_open.mpr (no_singleton x))
  obtain ⟨x, hx⟩ := hd.nonempty
  exact mem_iInter.mp hx x rfl

omit [PreconnectedSpace X] in
private theorem no_arc : ¬ArcConnectedSpace X := by
  intro h
  obtain ⟨x, y, hn⟩ := exists_pair_ne X
  obtain ⟨p, -⟩ := h.exists_arc _ _ hn
  exact hn (TotallyPathDisconnectedSpace.eq_of_joined x y ⟨p⟩)

private theorem no_local_arc : ¬LocallyArcConnectedSpace X := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨U, hu, hx, -, ha⟩ := h.exists_open x Set.univ isOpen_univ trivial
  apply no_singleton x
  suffices U = {x} by rwa [← this]
  refine eq_singleton_iff_nonempty_unique_mem.mpr ⟨⟨x, hx⟩, fun y hy ↦ ?_⟩
  by_contra hn
  obtain ⟨p, -⟩ := ha.exists_arc ⟨y, hy⟩ ⟨x, hx⟩ (fun h ↦ hn (congrArg Subtype.val h))
  exact hn (TotallyPathDisconnectedSpace.eq_of_joined y x
    ((show Joined (⟨y, hy⟩ : U) ⟨x, hx⟩ from ⟨p⟩).map continuous_subtypeVal))

private theorem no_semi : ¬SemiContractible X := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨U, hu, p, ⟨H⟩⟩ := h x
  have he (z : X) (hz : z ∈ U) : z = p :=
    TotallyPathDisconnectedSpace.eq_of_joined z p ⟨H.evalAt ⟨z, hz⟩⟩
  exact no_singleton x (isOpen_singleton_of_finite_mem_nhds x hu
    ((finite_singleton p).subset fun z hz ↦ he z hz))

omit [PreconnectedSpace X] in
private theorem countable_subpara : SubparacompactSpace X := by
  obtain ⟨f, hf⟩ := exists_surjective_nat X
  constructor
  intro U ho hc
  refine PilotCorner.order_one_of_countable_closed ho hc (fun n ↦ {f n})
    (fun _ ↦ isClosed_singleton) ?_ ?_
  · intro x
    obtain ⟨n, rfl⟩ := hf x
    exact ⟨n, rfl⟩
  intro n
  obtain ⟨V, hv, hx⟩ := Refinements.member hc (f n)
  exact ⟨V, hv, singleton_subset_iff.mpr hx⟩

private theorem countable_matches {s : Bool} (ha : Alpha.Space .one X ↔ (!s) = true)
    (hp : CountablePiWeight X ↔ s) (hs : StronglyParacompactSpace X ↔ s)
    (hf : FixedPointProperty X) (hn : ¬HasCutPoint X) : (countableRow s).Matches X := by
  have hw : WeightAtMostContinuum X := by
    refine ⟨_, isTopologicalBasis_opens, (mk_set_le _).trans ?_⟩
    rw [mk_set, mk_eq_aleph0 X]
    exact le_rfl
  simp only [countableRow, Signs.Matches, Bool.false_eq_true, iff_true, iff_false]
  exact ⟨ha, no_baire, PilotClosed.countableDimensional_of_countable, hp,
    fun _ ↦ Infinite.not_finite
      (TotallyPathDisconnectedSpace.finite_of_finitelyGeneratedHomology (X := X)),
    HasCountableDispersionSet.of_countable, no_local_arc, no_semi, hs, countable_subpara,
    TotallyPathDisconnectedSpace.torsionFreeFundamentalGroupSpace,
    TotallyPathDisconnectedSpace.trivialFirstHomologySpace, hw, no_arc, hf, hn⟩

end Countable

private theorem no_pi :
    ¬CountablePiWeight (UltrafilterTopology (hyperfilter ℕ)) := by
  intro h
  obtain ⟨B, ⟨ho, hp⟩, hc⟩ := h.out
  let e := UltrafilterTopology.equivNat (hyperfilter ℕ)
  apply not_isCountablyGenerated_hyperfilter_nat
  refine HasCountableBasis.isCountablyGenerated (p := fun b ↦ b ∈ B)
    (s := fun b ↦ e.symm ⁻¹' b) ⟨⟨fun U ↦ ?_⟩, hc⟩
  constructor
  · intro hu
    have hm : e ⁻¹' U ∈ UltrafilterTopology.filter (hyperfilter ℕ) := by
      rw [UltrafilterTopology.mem_filter]
      simpa [e] using hu
    obtain ⟨b, hb, hs⟩ := hp _ (UltrafilterTopology.isOpen_iff.mpr (Or.inl hm))
      (Ultrafilter.nonempty_of_mem hm)
    exact ⟨b, hb, fun n hn ↦ by simpa using (show e (e.symm n) ∈ U from hs hn)⟩
  rintro ⟨b, hb, hsub⟩
  exact mem_of_superset (UltrafilterTopology.mem_filter.mp
    (UltrafilterTopology.mem_filter_of_isOpen (ho b hb).1 (ho b hb).2)) hsub

/-- The free ultrafilter example. A countable π-base would generate
the free ultrafilter. Strong paracompactness would imply compactness. -/
theorem ultrafilter :
    (countableRow false).Matches (UltrafilterTopology (hyperfilter ℕ)) := by
  let X := UltrafilterTopology (hyperfilter ℕ)
  have : Infinite X := (UltrafilterTopology.equivNat _).infinite_iff.mpr inferInstance
  have := UltrafilterTopology.preirreducibleSpace_hyperfilter
  have := UltrafilterTopology.t1Space_hyperfilter
  have := UltrafilterTopology.anticompactSpace_hyperfilter
  refine countable_matches (iff_of_true (Alpha.of_no_sequence ?_) rfl)
    (iff_of_false no_pi (by decide)) (iff_of_false ?_ (by decide))
    UltrafilterTopology.fixedPointProperty ?_
  · rintro ⟨u, x, hu, hx⟩
    exact infinite_range_of_injective hu
      ((AnticompactSpace.finite_of_isCompact _ hx.isCompact_insert_range).subset
        (subset_insert x _))
  · intro h
    have : ParacompactSpace X := paracompact_of_strong
    have : CountablyCompactSpace X :=
      countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace
    have : CompactSpace X := compactSpace_of_paracompactSpace_of_countablyCompactSpace
    exact UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter inferInstance
  intro h
  obtain ⟨x, hx⟩ := h.exists_point
  exact hx (PreirreducibleSpace.isPreirreducible_univ.open_subset isOpen_compl_singleton
    (subset_univ _)).isPreconnected

/-- The square of the compactified rational line. Failure of α₄ already
occurs in either factor, and complementary coordinate lines prevent cuts. -/
theorem square : (countableRow true).Matches (OnePoint ℚ × OnePoint ℚ) := by
  have := OpcRationals.dispersion_point.1
  have : Infinite (OnePoint ℚ) := Infinite.of_injective _ OnePoint.coe_injective
  refine countable_matches (iff_of_false ?_ (by decide))
    (iff_of_true (CountablePiWeight.prod (CountablePiWeight.opc CountablePiWeight.of_second)
      (CountablePiWeight.opc CountablePiWeight.of_second)) rfl)
    (iff_of_true strong_of_paracompact rfl) OpcRationals.fixedPointProperty_square ?_
  · intro h
    have := Alpha.three_four (Alpha.two_three (Alpha.one_two h))
    exact Alpha.opcRationals (Alpha.factors (Y := OnePoint ℚ)).1
  intro h
  obtain ⟨x, hx⟩ := h.exists_point
  exact hx (preconnected_punctured_prod x)

/-- The two infinite countable rows. -/
theorem countable_choice (s : Bool) :
    ∃ (X : Type) (_ : TopologicalSpace X), (countableRow s).Matches X := by
  cases s with
  | false => exact ⟨_, _, ultrafilter⟩
  | true => exact ⟨_, _, square⟩

end TopologyByExample.PilotPriorDirect
