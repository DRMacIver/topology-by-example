/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Projective
public import TopologyByExample.Theorems.BaireSouslin
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Tactic.Choose

/-!
# Uniformization and the Baire property

Suppose a total coanalytic relation on Cantor space has the property that every
analytic subrelation has meagre projection. A Baire measurable rule succeeds
only on a meagre set. Kondo uniformization then supplies a coordinate of a
coanalytic selection which is Δ¹₂ and lacks the Baire property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open Filter DescriptiveSetTheory

namespace Uniformization

local instance : PolishSpace Cantor := {}

/-- Every analytic subrelation projects to a meagre set, even though the whole
relation may have full projection. -/
def SmallProjections (Q : Set (Cantor × Cantor)) : Prop :=
  ∀ A ⊆ Q, AnalyticSet A → IsMeagre (Prod.fst '' A)

variable {Q : Set (Cantor × Cantor)}

/-- A set with the Baire property and only meagre Borel subsets is meagre. -/
private theorem meagre_of_small_borel {A : Set Cantor} (ha : BaireMeasurableSet A)
    (h : ∀ B ⊆ A, MeasurableSet B → IsMeagre B) : IsMeagre A := by
  obtain ⟨O, ho, he⟩ := ha.residualEq_isOpen
  obtain ⟨G, hg, hd, hG⟩ := (eventually_residual (X := Cantor)).mp
    (show ∀ᶠ x in residual Cantor, x ∈ A ↔ x ∈ O from he)
  have hs : G ∩ O ⊆ A := fun x hx ↦ (hG x hx.1).mpr hx.2
  have hm := h _ hs (hg.measurableSet.inter ho.measurableSet)
  have hn : IsMeagre Gᶜ := by
    rw [IsMeagre, compl_compl]
    exact residual_of_dense_Gδ hg hd
  refine (hm.union hn).mono fun x hx ↦ ?_
  by_cases hx' : x ∈ G
  · exact .inl ⟨hx', (hG x hx').mp hx⟩
  · exact .inr hx'

theorem SmallProjections.borel_success (h : SmallProjections Q) (hq : AnalyticSet Qᶜ)
    {f : Cantor → Cantor} (hf : Measurable f) :
    IsMeagre {x | (x, f x) ∈ Q} := by
  let g (x) := (x, f x)
  have hg : Measurable g := measurable_id.prodMk hf
  have hc : AnalyticSet (g ⁻¹' Q)ᶜ := coanalytic_preimage_of_measurable hg hq
  apply meagre_of_small_borel (baireMeasurableSet_of_analytic hc).of_compl
  intro B hb hm
  have he := h (g '' B) (image_subset_iff.mpr hb) (hm.analyticSet_image hg)
  apply he.mono
  exact fun x hx ↦ ⟨g x, mem_image_of_mem g hx, rfl⟩

/-- No rule with the Baire property in each bit can succeed on a nonmeagre set. -/
theorem SmallProjections.baire_success (h : SmallProjections Q) (hq : AnalyticSet Qᶜ)
    (f : Cantor → Cantor) (hf : ∀ n, BaireMeasurableSet {x | f x n = true}) :
    IsMeagre {x | (x, f x) ∈ Q} := by
  classical
  choose U hu he using fun n ↦ (hf n).residualEq_isOpen
  let g (x : Cantor) (n : ℕ) := if x ∈ U n then true else false
  have hg : Measurable g := measurable_pi_iff.mpr fun n ↦
    Measurable.ite (hu n).measurableSet measurable_const measurable_const
  have hagree : {x | f x = g x} ∈ residual Cantor := by
    have he' : ∀ᶠ x in residual Cantor, ∀ n, f x n = true ↔ x ∈ U n :=
      eventually_countable_forall.mpr he
    filter_upwards [he'] with x hx
    refine funext fun n ↦ Bool.eq_iff_iff.mpr ?_
    simpa [g] using hx n
  have hn : IsMeagre {x | f x = g x}ᶜ := by rwa [IsMeagre, compl_compl]
  refine ((h.borel_success hq hg).union hn).mono fun x hx ↦ ?_
  by_cases h' : f x = g x
  · exact .inl (show (x, g x) ∈ Q by rw [← h']; exact hx)
  · exact .inr h'

private theorem bit_sigma {f : Cantor → Cantor} (hf : AnalyticSet {p : Cantor × Cantor |
    p.2 = f p.1}ᶜ) (n : ℕ) (b : Bool) : Sigma12 {x | f x n = b} := by
  let S := {p : Cantor × Cantor | p.2 n = b}
  have hs : IsClosed S := isClosed_eq ((continuous_apply n).comp continuous_snd) continuous_const
  refine ⟨Cantor, inferInstance, _ ∩ S, inferInstance, coanalytic_inter hf
    hs.isOpen_compl.measurableSet.analyticSet, ?_⟩
  intro x
  exact ⟨fun h ↦ ⟨f x, rfl, h⟩, fun ⟨y, hy, h⟩ ↦
    (show f x n = b by rw [← (show y = f x from hy)]; exact h)⟩

/-- For a total coanalytic graph each output bit is a Δ¹₂ set. -/
theorem bit_delta {f : Cantor → Cantor} (hf : AnalyticSet {p : Cantor × Cantor |
    p.2 = f p.1}ᶜ) (n : ℕ) : Delta12 {x | f x n = true} := by
  refine ⟨bit_sigma hf n true, ?_⟩
  rw [Pi12, show {x | f x n = true}ᶜ = {x | f x n = false} from by ext; simp]
  exact bit_sigma hf n false

/-- Kondo uniformization selects a cut code, and even this coanalytic graph must
encode a failure of the Baire property in some coordinate. -/
theorem SmallProjections.select (h : SmallProjections Q) (hq : AnalyticSet Qᶜ)
    (ht : ∀ x, ∃ y, (x, y) ∈ Q) :
    ∃ f : Cantor → Cantor, (∀ x, (x, f x) ∈ Q) ∧
      AnalyticSet {p : Cantor × Cantor | p.2 = f p.1}ᶜ ∧
      ∃ n, Delta12 {x | f x n = true} ∧ ¬BaireMeasurableSet {x | f x n = true} := by
  obtain ⟨R, hr, hsub, hu⟩ := exists_coanalytic_uniformization hq
  have hex (x : Cantor) : ∃ y, (x, y) ∈ R ∧ ∀ z, (x, z) ∈ R → z = y := hu x (ht x)
  choose f hf hh using hex
  have he : {p : Cantor × Cantor | p.2 = f p.1} = R := by
    ext ⟨x, y⟩
    exact ⟨fun hy ↦ (show y = f x from hy).symm ▸ hf x, fun hy ↦ hh x y hy⟩
  rw [← he] at hr
  have hf' := fun x ↦ hsub (hf x)
  refine ⟨f, hf', hr, ?_⟩
  by_contra! hn
  have hm := h.baire_success hq f (fun n ↦ hn n (bit_delta hr n))
  exact not_isMeagre_of_isOpen isOpen_univ Set.univ_nonempty
    (hm.mono fun x _ ↦ hf' x)

end Uniformization
end TopologyByExample.LiphamComplexity
