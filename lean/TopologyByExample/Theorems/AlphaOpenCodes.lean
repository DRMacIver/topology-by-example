/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaAnalyticTests
public import TopologyByExample.Theorems.AlphaTestBase
import all TopologyByExample.Theorems.AlphaCountableTests
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Analytic topologies and the α-properties

For a countable Fréchet–Urysohn space satisfying α₂ the family of
open sets is analytic in the Cantor cube exactly when the space is
second countable. In that case the family is already Fσδ. We use
preimages along an enumeration so that no topology on the set of
natural numbers needs to be changed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function MeasureTheory TallIdeal

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {f : ℕ → X}

/-- Binary codes of traces of open sets on a sequence. -/
def openCodes (f : ℕ → X) : Set (ℕ → Bool) :=
  {z | ∃ U : Set X, IsOpen U ∧ decode z = f ⁻¹' U}

/-- First countability makes the code Fσδ, for any sequence. -/
theorem openCodes_closed_representation [FirstCountableTopology X] (f : ℕ → X) :
    ∃ C : ℕ → ℕ → Set (ℕ → Bool), (∀ i j, IsClosed (C i j)) ∧
      openCodes f = ⋂ i, ⋃ j, C i j := by
  choose V hv using fun i ↦ (𝓝 (f i)).exists_antitone_basis
  let C (i j : ℕ) := {z : ℕ → Bool | z i = false} ∪
    ⋂ k, ⋂ (_ : f k ∈ V i j), {z : ℕ → Bool | z k = true}
  refine ⟨C, fun i j ↦ ?_, ?_⟩
  · exact (isClosed_eq (continuous_apply i) continuous_const).union
      (isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
        isClosed_eq (continuous_apply k) continuous_const)
  ext z
  constructor
  · rintro ⟨U, hu, he⟩
    apply mem_iInter.mpr
    intro i
    cases hz : z i with
    | false => exact mem_iUnion.mpr ⟨0, .inl hz⟩
    | true =>
      have hi : f i ∈ U := he.subset (show i ∈ decode z from hz)
      obtain ⟨j, hj⟩ := (hv i).mem_iff.mp (hu.mem_nhds hi)
      exact mem_iUnion.mpr ⟨j, .inr (mem_iInter₂.mpr fun k hk ↦ he.symm.subset (hj hk))⟩
  intro hz
  let T := {U : Set X | IsOpen U ∧ f ⁻¹' U ⊆ decode z}
  refine ⟨⋃₀ T, isOpen_sUnion fun _ h ↦ h.1, ?_⟩
  ext i
  constructor
  · intro hi
    obtain ⟨j, hj⟩ := mem_iUnion.mp (mem_iInter.mp hz i)
    have hn : z i ≠ false := by rw [show z i = true from hi]; decide
    have hsub := mem_iInter₂.mp (Or.resolve_left hj hn)
    exact ⟨interior (V i j), ⟨isOpen_interior, fun k hk ↦ hsub k (interior_subset hk)⟩,
      mem_interior_iff_mem_nhds.mpr ((hv i).mem j)⟩
  rintro ⟨U, hu, hi⟩
  exact hu.2 hi

/-- In particular the codes are analytic. -/
theorem analytic_openCodes_of_first [FirstCountableTopology X] (f : ℕ → X) :
    AnalyticSet (openCodes f) := by
  have : PolishSpace (ℕ → Bool) := {}
  obtain ⟨C, hc, he⟩ := openCodes_closed_representation f
  rw [he]
  exact AnalyticSet.iInter fun i ↦ AnalyticSet.iUnion fun j ↦ (hc i j).analyticSet

/-- On a space with an analytic topology, α₂ at a point implies countable
control of the converging sets at that point. -/
theorem Selects.countablyTested_of_analytic_opens (h : Selects .two x) (hf : Surjective f)
    (ha : AnalyticSet (openCodes f)) : CountablyTested x univ := by
  obtain ⟨i, hi⟩ := hf x
  obtain ⟨P, t, hp, g, hg, he⟩ := analyticSet_iff_exists_polishSpace_range.mp ha
  let K := {p : P | g p i = true}
  have hK : IsClosed K := isClosed_eq ((continuous_apply i).comp hg) continuous_const
  have : PolishSpace K := hK.polishSpace
  have hex (p : K) : ∃ U, IsOpen U ∧ decode (g p.val) = f ⁻¹' U :=
    he.subset (mem_range_self p.val)
  choose U hu hU using hex
  have hx (p : K) : x ∈ U p := hi ▸ (show f i ∈ U p from (hU p).subset p.property)
  let B (p : K) := (U p)ᶜ
  have ht : TestedBy x univ B := by
    refine fun A _ ↦ ⟨fun hl p ↦ hl _ ((hu p).mem_nhds (hx p)), fun ht W hw ↦ ?_⟩
    obtain ⟨V, hv, ho, hxv⟩ := mem_nhds_iff.mp hw
    let z (n) := @decide (f n ∈ V) (Classical.propDecidable _)
    have hz : decode z = f ⁻¹' V := by
      ext n
      simp only [decode, mem_ofPred, z, decide_eq_true_eq, mem_preimage]
    obtain ⟨p, he⟩ := he.symm.subset ⟨V, ho, hz⟩
    have hpk : p ∈ K := by
      change i ∈ decode (g p)
      rw [he, hz]
      exact show f i ∈ V from hi.symm ▸ hxv
    let q : K := ⟨p, hpk⟩
    have eq : U q = V := by
      apply (preimage_injective.mpr hf)
      exact (hU q).symm.trans ((congrArg decode he).trans hz)
    exact (ht q).subset fun _ h ↦ ⟨h.1, fun hu ↦ h.2 (hv (eq ▸ hu))⟩
  refine (h.on univ).countablyTested_of_tests (fun A hA ↦ by
    have : PolishSpace A := hA.polishSpace
    infer_instance) ht ?_
  intro z _
  obtain ⟨j, rfl⟩ := hf z
  have ho : IsOpen {p : K | g p.val j ≠ true} :=
    (isClosed_eq (((continuous_apply j).comp hg).comp continuous_subtypeVal)
      continuous_const).isOpen_compl
  convert ho using 1
  ext p
  change (j ∉ f ⁻¹' U p) ↔ (j ∉ decode (g p.val))
  rw [hU]

/-- In a countable Fréchet–Urysohn α₂ space the analytic topologies
are exactly the second countable ones. -/
theorem analytic_openCodes_iff [FrechetUrysohnSpace X] [h : Space .two X] (hf : Surjective f) :
    AnalyticSet (openCodes f) ↔ SecondCountableTopology X := by
  have : Countable X := hf.countable
  refine ⟨fun ha ↦ ?_, fun _ ↦ analytic_openCodes_of_first f⟩
  have : FirstCountableTopology X := ⟨fun x ↦ countable_first_iff_countablyTested.mpr
    ((show Selects .two x from h.out x).countablyTested_of_analytic_opens hf ha)⟩
  infer_instance

end TopologyByExample.Alpha
