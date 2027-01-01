/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Bernstein
public import TopologyByExample.Wip.LiphamComplexity.Cubes
public import TopologyByExample.Wip.LiphamComplexity.Enumeration
public import TopologyByExample.Theorems.UniverseProperties.SigmaCentredAxiom
import TopologyByExample.Theorems.SparseTwin022
import Mathlib.Tactic.Choose

/-!
# A necessary condition on the countable separators

We work with lists of at most ℵ₁ regions. Their sets of eligible sites and the
space itself can all be analytic. Connectedness off finite sets gives a simultaneous
splitting result for these cuts under `ℵ₁ < 𝔭`. Biconnectedness in a Polish space
then gives a closed countable separator not even containing such a cut.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open Cardinal CardinalCharacteristics SetTheory

variable {κ : Cardinal.{0}} {ι X : Type} [TopologicalSpace X]

/-- A countable separator contains a cut using this region, with any choice of sides. -/
def Region.captures (r : Region X) (S : Set X) : Prop :=
  ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ r.Allows (S ∩ r.sites) U V

/-- Simultaneous splitting using at most κ coordinates. -/
theorem split_regions_sigma [T2Space X] [SecondCountableTopology X]
    (hk : ℵ₁ ≤ κ) (hma : MartinsAxiomSigmaCentred κ)
    (ht : AnalyticSet (Set.univ : Set X))
    (hx : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    (hι : #ι ≤ κ) (r : ι → Region X) (hs : ∀ i, AnalyticSet (r i).sites) :
    ∃ (c : X → Bool) (A : Set X), #A ≤ κ ∧
      ∀ u, EqOn u c A → ∀ i b, u ∉ (r i).colours b := by
  choose M hm he using fun i b ↦
    (r i).cover_colours b (fun F hf _ ↦ hx F hf) ht (hs i)
  let T (j : ι × OmegaOne) := ⋃ b, M j.1 b j.2
  have hT (j) : IsMeagre (T j) := isMeagre_iUnion fun b ↦ hm j.1 b j.2
  have hω : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
    rw [mk_toType, Ordinal.card_omega]
  have hi : #(ι × OmegaOne) ≤ κ := by
    rw [mk_prod, lift_id, lift_id, hω]
    exact Cardinal.mul_le_of_le ((aleph0_le_aleph 1).trans hk) hι hk
  obtain ⟨c, A, hA, hu⟩ := Cube.avoid_meagre ((aleph0_le_aleph 1).trans hk) hma
    cardinal_mk_le_continuum_of_secondCountable_t0 hi T hT
  refine ⟨c, A, hA, fun u h i b hb ↦ ?_⟩
  obtain ⟨α, hα⟩ := mem_iUnion.mp (he i b hb)
  exact hu u h (i, α) (mem_iUnion.mpr ⟨b, hα⟩)

/-- The cardinal inequality suffices by Bell's theorem. -/
theorem split_regions [T2Space X] [SecondCountableTopology X]
    (hk : ℵ₁ ≤ κ) (hp : κ < pseudoIntersectionNumber)
    (ht : AnalyticSet (Set.univ : Set X))
    (hx : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ)
    (hι : #ι ≤ κ) (r : ι → Region X) (hs : ∀ i, AnalyticSet (r i).sites) :
    ∃ (c : X → Bool) (A : Set X), #A ≤ κ ∧
      ∀ u, EqOn u c A → ∀ i b, u ∉ (r i).colours b :=
  split_regions_sigma hk (martinsAxiomSigmaCentred_of_lt_pseudoIntersectionNumber
    ((aleph0_le_aleph 1).trans hk) hp) ht hx hι r hs

/-- A Polish candidate must possess an infinite countable closed separator escaping
every proposed list of at most κ regions with analytic sites if `ℵ₁ ≤ κ < 𝔭`. -/
theorem escaped_separator [PolishSpace X] [Nontrivial X] [BiconnectedSpace X]
    (hn : ¬HasDispersionPoint X) (hk : ℵ₁ ≤ κ) (hp : κ < pseudoIntersectionNumber)
    (hι : #ι ≤ κ) (r : ι → Region X) (hs : ∀ i, AnalyticSet (r i).sites) :
    ∃ S : Set X, ClosedSeparator S ∧ S.Countable ∧ S.Infinite ∧
      ∀ i, ¬(r i).captures S := by
  have hx : ∀ F : Set X, F.Finite → IsPreconnected Fᶜ :=
    fun _ hf ↦ isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hn hf
  obtain ⟨c, A, hA, hh⟩ := split_regions hk hp isClosed_univ.analyticSet hx hι r hs
  obtain ⟨u, hu, S, hS, hc, b, hb⟩ :=
    Bernstein.countable_cut c (hA.trans_lt (hp.trans_le pseudoIntersectionNumber_le_continuum))
  refine ⟨S, hS, hc, ?_, ?_⟩
  · intro hf
    obtain ⟨-, U, V, hU, hV, hd, h₁, h₂, he⟩ := hS
    obtain ⟨x, -, hu', hv'⟩ := hx S hf U V hU hV (by rw [he])
      (h₁.mono fun _ h ↦ ⟨by rw [← he]; exact Or.inl h, h⟩)
      (h₂.mono fun _ h ↦ ⟨by rw [← he]; exact Or.inr h, h⟩)
    exact disjoint_left.mp hd hu' hv'
  · rintro i ⟨U, V, hU, hV, ha⟩
    exact hh u hu i b ⟨S ∩ (r i).sites, U, V, hc.mono inter_subset_left,
      inter_subset_right, fun x h ↦ hb x h.1, hU, hV, ha⟩

/-- A version phrased entirely in terms of the topology of the countable separators. -/
theorem p_le_of_captured_separators [PolishSpace X] [Nontrivial X] [BiconnectedSpace X]
    (hn : ¬HasDispersionPoint X) (hk : ℵ₁ ≤ κ)
    (hι : #ι ≤ κ) (r : ι → Region X) (hs : ∀ i, AnalyticSet (r i).sites)
    (hcap : ∀ S : Set X, ClosedSeparator S → S.Countable → ∃ i, (r i).captures S) :
    pseudoIntersectionNumber ≤ κ := by
  refine le_of_not_gt fun hp ↦ ?_
  obtain ⟨S, hS, hc, -, h⟩ := escaped_separator hn hk hp hι r hs
  obtain ⟨i, hi⟩ := hcap S hS hc
  exact h i hi

end TopologyByExample.LiphamComplexity
