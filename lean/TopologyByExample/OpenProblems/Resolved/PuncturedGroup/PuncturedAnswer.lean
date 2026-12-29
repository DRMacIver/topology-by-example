/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PuncturedGroup.PuncturedClosure
public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.DefinitionBridges
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer070
import TopologyByExample.Theorems.CpGamma

/-!
# Discrete closures in a non-Fréchet function space

The punctured group admits an increasing open ω-cover without a countable
subcover. The continuous real function space therefore fails the Fréchet–Urysohn
property, although discrete sets have first countable closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.PuncturedGroup

open TopologicalSpace

open FinallyDense SelectionPrinciples

private theorem not_gamma {X : Set Cube} (h : Properties X) : ¬GerlitsNagy X := by
  let U (β : OmegaOne) : Set X := {x | ∃ ν < β, x.val ν ≠ 0}
  have ho (β : OmegaOne) : IsOpen (U β) := by
    have he : U β = ⋃ ν ∈ Iio β, (fun x : X ↦ x.val ν) ⁻¹' {0}ᶜ := by
      ext x
      simp [U]
    rw [he]
    exact isOpen_iUnion fun ν ↦ isOpen_iUnion fun _ ↦
      isClosed_singleton.isOpen_compl.preimage ((continuous_apply ν).comp continuous_subtypeVal)
  have hne : univ ∉ range U := by
    rintro ⟨β, he⟩
    obtain ⟨x, hx, hz⟩ := h.missing.2 β
    obtain ⟨ν, hν, hn⟩ : (⟨x, hx⟩ : X) ∈ U β := by rw [he]; trivial
    exact hn (hz ν hν)
  have hn (x : X) : x.val ≠ 0 := fun he ↦ h.missing.1 (he ▸ x.property)
  choose ν hν using fun x : X ↦ Function.ne_iff.mp (hn x)
  have hcov : range U ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset ?_ hne fun F ↦ ?_
    · rintro _ ⟨β, rfl⟩
      exact ho β
    obtain ⟨α, ha⟩ := (F.finite_toSet.image ν).bddAbove
    obtain ⟨β, hb⟩ := exists_gt α
    exact ⟨U β, mem_range_self β, fun x hx ↦
      ⟨ν x, (ha (mem_image_of_mem _ hx)).trans_lt hb, hν x⟩⟩
  intro hg
  obtain ⟨V, hv, hc⟩ := hg (fun _ ↦ range U) (fun _ ↦ hcov)
  choose β he using hv
  obtain ⟨α, ha⟩ := OmegaOne.bddAbove_of_countable (countable_range β)
  obtain ⟨x, hx, hz⟩ := h.missing.2 α
  obtain ⟨_, ⟨n, rfl⟩, hmem⟩ := hc.1.covers ⟨x, hx⟩
  rw [← he n] at hmem
  obtain ⟨μ, hμ, hn⟩ := hmem
  exact hn (hz μ (hμ.trans_le (ha (mem_range_self _))))

/-- Under CH, discrete closures can all be Fréchet–Urysohn while the function
space itself is not. This gives the negative side of TBE-OP-1480. -/
theorem not_discretely_frechet (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ TkachukCpVol4.DiscretelyFrechetCpImpliesCpFrechet := by
  intro h
  obtain ⟨X, hx⟩ := exists_space ch
  have := h X inferInstance (fun D hd ↦ by
    have := first_countable hx D hd
    infer_instance)
  exact not_gamma hx (PointwiseFunctionSpace.frechet_iff_gerlitsNagy.mp
    cpSpaceHomeomorph.symm.isInducing.frechetUrysohnSpace)

/-- The same example gives the negative side of TBE-OP-3124. -/
theorem not_discretely_k (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ QagtPartQ2.TkachukDiscretelyKSpaceCpIsFrechet := by
  intro h
  apply not_discretely_frechet ch
  intro X _ hx hd
  exact h X hx fun D hD ↦ Solutions.TbeOp0473.kSpace_of_frechet (hd D hD)

end TopologyByExample.OpenProblems.Resolved.PuncturedGroup
