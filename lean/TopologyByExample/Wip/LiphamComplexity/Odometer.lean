/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Charts
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
import Mathlib.Tactic.Choose

/-!
# Applying the covering number bound to the odometer suspension

The admissible pairs of the constructible-universe construction give localized
cuts. The proof does not assume constructibility and also applies to a dense
analytic carrier before passing to the final Polish space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open PolishBiconnectedVL Cardinal CardinalCharacteristics

private theorem dense_compl_graph {w : List Bool} (g : cylinder w → Ioo (0 : ℝ) 1) :
    Dense (range fun x : cylinder w ↦ openChart (x.val, g x))ᶜ := by
  apply dense_iff_inter_open.mpr
  intro U hu hne
  by_contra hem
  have hsub : U ⊆ range fun x : cylinder w ↦ openChart (x.val, g x) := by
    intro x hx
    by_contra h
    exact hem ⟨x, hx, h⟩
  obtain ⟨p, hp⟩ := hne
  obtain ⟨x, rfl⟩ := hsub hp
  let f := fun t : Ioo (0 : ℝ) 1 ↦ openChart (x.val, t)
  have hf : Continuous f := continuous_openChart.comp (continuous_const.prodMk continuous_id)
  have he : f ⁻¹' U = {g x} := by
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr hp)
    intro y hy
    obtain ⟨z, hz⟩ := hsub hy
    obtain ⟨he, he'⟩ := Prod.mk.inj (openChart_injective hz)
    obtain rfl := Subtype.ext he
    exact he'.symm
  have h := isOpen_Ioo.isOpenMap_subtypeVal _ (hu.preimage hf)
  rw [he, image_singleton] at h
  exact not_isOpen_singleton _ h

/-- The two graphs separate the suspension into disjoint nonempty open sides. -/
theorem sides_of_pair (J : AdmissiblePair) :
    ∃ U V : Set K, IsOpen U ∧ IsOpen V ∧ U.Nonempty ∧ V.Nonempty ∧
      Disjoint U V ∧ U ∪ V = J.carrierᶜ := by
  have ho : IsOpen J.carrierᶜ :=
    (J.isCompact_graph₀.union J.isCompact_graph₁).isClosed.isOpen_compl
  have hd : Dense J.carrierᶜ := by
    rw [AdmissiblePair.carrier, compl_union]
    exact (dense_compl_graph J.g₀).inter_of_isOpen_left (dense_compl_graph J.g₁)
      J.isCompact_graph₀.isClosed.isOpen_compl
  have hn : ¬IsPreconnected J.carrierᶜ := by
    intro h
    obtain ⟨_, hx, hy⟩ := J.dense_connected_meets h hd
    exact hx hy
  unfold IsPreconnected at hn
  push Not at hn
  obtain ⟨U, V, hu, hv, hcov, h₁, h₂, he⟩ := hn
  exact ⟨_, _, ho.inter hu, ho.inter hv, h₁, h₂,
    disjoint_left.mpr fun x hx hy ↦ (not_nonempty_iff_eq_empty.mpr he) ⟨x, hx.1, hx.2, hy.2⟩,
    by rw [← inter_union_distrib_left, inter_eq_self_of_subset_left hcov]⟩

variable {X : Type*} [TopologicalSpace X] {f : X → K} {d : ℕ → X}

private theorem split_chart (hf : Continuous f) (hd : ∀ i, f (d i) = markedPt i) :
    SplitMarks (fun i ↦ {x : ↥(f ⁻¹' range openChart) | x.val = d i}) := by
  choose r hr using fun x : ↥(f ⁻¹' range openChart) ↦
    (show ∃ y, openChart y = f x.val from x.property)
  have hc : Continuous r := isOpenEmbedding_openChart.isInducing.continuous_iff.mpr
    (by rw [show openChart ∘ r = f ∘ Subtype.val from funext hr]
        exact hf.comp continuous_subtypeVal)
  have hi : Function.Injective pickPt := by
    intro i j he
    by_contra hne
    exact distinct_orbits_pickPt hne 0 (by simpa using he)
  refine splitMarks_of_coordinate hc.fst hi fun i x hx ↦ ?_
  exact congrArg Prod.fst (openChart_injective
    ((hr x).trans ((congrArg f (show x.val = d i from hx)).trans (hd i))))

/-- The monochromatic-pair property for the projection of a marked space. -/
def AdmitsPairs (f : X → K) (d : ℕ → X) : Prop :=
  ∀ c : Colouring, ∃ (J : AdmissiblePair) (b : Bool),
    ∀ x, f x ∈ J.carrier → ∃ i, x = d i ∧ c i = b

/-- Any such projection has localized cuts, with the chart exactly the open
cylinder in the suspension. -/
theorem AdmitsPairs.localized (hp : AdmitsPairs f d)
    (hf : Continuous f) (hd : ∀ i, f (d i) = markedPt i) : HasLocalizedCuts d := by
  have hr : DenseRange f := dense_D.mono (by
    rintro _ ⟨n, rfl⟩
    exact ⟨d n, hd n⟩)
  apply ChartCuts.localized (R := range openChart) (f := f)
  refine ⟨hf, isOpenEmbedding_openChart.isOpen_range.isClosed_compl.isCompact,
    split_chart hf hd, fun c ↦ ?_⟩
  obtain ⟨J, b, hJ⟩ := hp c
  obtain ⟨U, V, hu, hv, h₁, h₂, hdis, he⟩ := sides_of_pair J
  have hsub : J.carrier ⊆ range openChart := by
    rintro _ (⟨x, rfl⟩ | ⟨x, rfl⟩)
    · exact mem_range_self _
    · exact mem_range_self _
  obtain ⟨x, hx⟩ := hr.exists_mem_open hu h₁
  obtain ⟨y, hy⟩ := hr.exists_mem_open hv h₂
  refine ⟨U, V, b, hu, hv, ⟨x, hx⟩, ⟨y, hy⟩, hdis,
    by rw [he]; exact compl_subset_compl.mpr hsub, ?_⟩
  intro z hz
  rw [he, notMem_compl_iff] at hz
  exact hJ _ hz

/-- An analytic carrier with the monochromatic-pair property and connected
finite deletions already forces the same covering number bound as the final space. -/
theorem AdmitsPairs.cov_eq [T2Space X] [SecondCountableTopology X]
    (hp : AdmitsPairs f d) (hf : Continuous f) (hd : ∀ i, f (d i) = markedPt i)
    (hx : ∀ F : Set X, F.Finite → F ⊆ range d → IsPreconnected Fᶜ)
    (ht : AnalyticSet (univ : Set X)) : meagreCoveringNumber = ℵ₁ :=
  (hp.localized hf hd).cov_eq hx ht

end TopologyByExample.LiphamComplexity
