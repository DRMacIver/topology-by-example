/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.Basic
public import TopologyByExample.Forcing.Definability.Uniform
import TopologyByExample.Forcing.Capture.Frame.Formula.Membership
import TopologyByExample.Forcing.Principles.Sentences

/-!
# Ground bases of P-points

The property of generating a P-point is uniformly definable at a parameter
and passes to smaller transitive models containing that parameter. For the
pseudointersection clause, refine the witness from the larger model to a member
of the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TreePoset CaptureFormula FormulaMeta

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] {W A : ZFSet.{u}}

/-- The upward closure of a base belongs to any model containing the base. -/
theorem generatedPPoint_mem (hw : W ∈ M) : generatedPPoint M W ∈ M := by
  unfold generatedPPoint
  exact sep_mem_of_definable (by zfdef) (powersetIn_mem omega_mem)

/-- Taking the upward closure twice, possibly in a larger model, leaves it unchanged. -/
theorem generatedPPoint_generated (hw : W ∈ M) :
    generatedPPoint N (generatedPPoint M W) = generatedPPoint N W := by
  ext a
  rw [mem_generatedPPoint, mem_generatedPPoint]
  refine and_congr_right fun _ ↦ and_congr_right fun ha ↦ ⟨?_, ?_⟩
  · rintro ⟨b, hb, hba⟩
    obtain ⟨c, hc, hcb⟩ := (mem_generatedPPoint.mp hb).2.2
    exact ⟨c, hc, fun _ h ↦ hba (hcb h)⟩
  · rintro ⟨b, hb, hba⟩
    exact ⟨b, mem_generatedPPoint.mpr
      ⟨trans hw hb, fun _ h ↦ ha (hba h), b, hb, fun _ h ↦ h⟩, hba⟩

/-- A P-point generates itself in its own model. -/
theorem IsPPointIn.generated_eq (h : IsPPointIn M W) : generatedPPoint M W = W := by
  ext a
  rw [mem_generatedPPoint]
  exact ⟨fun ⟨ha, hs, _, hb, hba⟩ ↦ h.upward hb ha hs hba,
    fun ha ↦ ⟨h.mem_model ha, h.subset ha, a, ha, fun _ h ↦ h⟩⟩

private theorem mem_generatedPPoint_larger (h : M ⊆ N) (ha : A ∈ generatedPPoint M W) :
    A ∈ generatedPPoint N W := by
  obtain ⟨ha, h'⟩ := mem_generatedPPoint.mp ha
  exact mem_generatedPPoint.mpr ⟨h ha, h'⟩

private theorem mem_generatedPPoint_smaller (ha : A ∈ M) (h : A ∈ generatedPPoint N W) :
    A ∈ generatedPPoint M W :=
  mem_generatedPPoint.mpr ⟨ha, (mem_generatedPPoint.mp h).2⟩

/-- If a base generates a P-point, it does so in any smaller transitive model
containing the base. -/
theorem IsPPointIn.generated_down (h : IsPPointIn N (generatedPPoint N W)) (hm : M ⊆ N)
    (hw : W ∈ M) : IsPPointIn M (generatedPPoint M W) where
  mem := generatedPPoint_mem hw
  infinite _ ha := h.infinite (mem_generatedPPoint_larger hm ha)
  upward _ _ ha hb hs hsub := mem_generatedPPoint_smaller hb
    (h.upward (mem_generatedPPoint_larger hm ha) (hm hb) hs hsub)
  inter _ _ ha hb := mem_generatedPPoint_smaller
    (inter_mem (mem_generatedPPoint.mp ha).1 (mem_generatedPPoint.mp hb).1)
    (h.inter (mem_generatedPPoint_larger hm ha) (mem_generatedPPoint_larger hm hb))
  dichotomy _ ha hs := (h.dichotomy (hm ha) hs).imp (mem_generatedPPoint_smaller ha)
    (mem_generatedPPoint_smaller (sdiff_mem TransitiveModel.omega_mem ha))
  pseudo c hc hs hcnt := by
    obtain ⟨f, hf, hi⟩ := hcnt
    obtain ⟨a, ha, hsub⟩ := h.pseudo (hm hc)
      (fun _ hx ↦ mem_generatedPPoint_larger hm (hs hx)) ⟨f, hm hf, hi⟩
    obtain ⟨b, hb, hba⟩ := (mem_generatedPPoint.mp ha).2.2
    refine ⟨b, mem_generatedPPoint.mpr
      ⟨trans hw hb, fun _ hx ↦ h.subset ha (hba hx), b, hb, fun _ hx ↦ hx⟩, ?_⟩
    intro d hd
    obtain ⟨n, hn, hnd⟩ := hsub d hd
    exact ⟨n, hn, fun k hk ↦ hnd k (hba hk)⟩

private theorem term_generatedPPoint : Term.{u} fun V _ ρ ↦ generatedPPoint V (ρ 0) := by
  refine Term.of_mem (fun _ _ _ h ↦ generatedPPoint_mem (h 0)) ?_
  simp only [generatedPPoint, ZFSet.mem_sep]
  uform_auto

/-- A formula for being a P-point, with all quantifiers relative to the model. -/
theorem uniform_isPPointIn : Uniform.{u} fun V _ ρ ↦ IsPPointIn V (ρ 0) := by
  have h : Uniform.{u} fun V _ ρ ↦
      (∀ a ∈ ρ 0, IsInfiniteSubOmega a) ∧
      (∀ a ∈ ρ 0, ∀ b ∈ V, b ⊆ ZFSet.omega → a ⊆ b → b ∈ ρ 0) ∧
      (∀ a ∈ ρ 0, ∀ b ∈ ρ 0, a ∩ b ∈ ρ 0) ∧
      (∀ a ∈ V, a ⊆ ZFSet.omega → a ∈ ρ 0 ∨ ZFSet.omega \ a ∈ ρ 0) ∧
      (∀ c ∈ V, c ⊆ ρ 0 → IsCountableIn V c → ∃ a ∈ ρ 0, ∀ b ∈ c, AlmostSubset a b) := by
    uform_auto
  refine h.of_iff fun V _ ρ hρ ↦ ⟨?_, ?_⟩
  · rintro ⟨hi, hu, ht, hd, hp⟩
    exact ⟨hρ 0, fun a ↦ hi a, fun a b ha ↦ hu a ha b, fun a b ha ↦ ht a ha b,
      fun a ↦ hd a, fun c ↦ hp c⟩
  · intro h
    exact ⟨fun _ ha ↦ h.infinite ha, fun _ ha _ ↦ h.upward ha, fun _ ha _ ↦ h.inter ha,
      fun _ ha ↦ h.dichotomy ha, fun _ hc ↦ h.pseudo hc⟩

/-- Being a base of a P-point is defined by one formula in all transitive models. -/
theorem uniform_generatesPPoint :
    Uniform.{u} fun V _ ρ ↦ IsPPointIn V (generatedPPoint V (ρ 0)) := by
  uform_auto [uniform_isPPointIn, term_generatedPPoint]

end TopologyByExample.Forcing
