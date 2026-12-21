/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.Arms
public import TopologyByExample.Spaces.TwinCone.Basis
public import TopologyByExample.Theorems.GridProperties

/-!
# Countability and radial segments in the joined cones

At the tip of a cone, the radius determines a countable neighbourhood basis.
Elsewhere the parametrisation has singleton fibres. In both cases we use that
a continuous closed map pulls back neighbourhoods of a point to neighbourhoods
of its fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.TwinCone

private theorem armFirst : FirstCountableTopology Arm := by
  have := diskFirst
  constructor
  intro y
  by_cases h : y = tip
  · subst y
    have hf : radius ⁻¹' {0} = {tip} := Set.ext fun _ ↦ radius_zero
    have he := continuous_radius.isClosedMap.comap_nhds_eq continuous_radius 0
    rw [hf, nhdsSet_singleton] at he
    rw [← he]
    infer_instance
  · obtain ⟨z, rfl⟩ := onto_q y
    have hf : q ⁻¹' {q z} = {z} := by
      ext w
      change q w = q z ↔ w = z
      rw [q_eq, or_iff_left]
      exact fun hw ↦ h (radius_zero.mp hw.2)
    have he := continuous_q.isClosedMap.comap_nhds_eq continuous_q (q z)
    rw [hf, nhdsSet_singleton] at he
    rw [← map_comap_of_surjective onto_q (𝓝 (q z)), he]
    infer_instance

/-- The joined cones inherit first countability from their product. -/
theorem first : FirstCountableTopology Space := by
  have := armFirst
  exact IsEmbedding.subtypeVal.firstCountableTopology

private def insertArm : Bool → Arm → Space
  | false, x => ⟨(x, foot), Or.inr rfl⟩
  | true, x => ⟨(foot, x), Or.inl rfl⟩

private theorem continuous_insertArm (b : Bool) : Continuous (insertArm b) := by
  cases b
  · exact (continuous_id.prodMk continuous_const).subtype_mk _
  · exact (continuous_const.prodMk continuous_id).subtype_mk _

private theorem injective_insertArm (b : Bool) : Function.Injective (insertArm b) := by
  cases b
  · exact fun _ _ h ↦ congrArg (fun p : Space ↦ p.val.1) h
  · exact fun _ _ h ↦ congrArg (fun p : Space ↦ p.val.2) h

private theorem onto_insertArm : Function.Surjective (Function.uncurry insertArm) := by
  rintro ⟨⟨x, y⟩, h⟩
  rcases h with hx | hy
  · exact ⟨(true, y), Subtype.ext (Prod.ext hx.symm rfl)⟩
  · exact ⟨(false, x), Subtype.ext (Prod.ext rfl hy.symm)⟩

/-- Two copies of the separable cone map continuously onto the joined cones. -/
theorem separable : SeparableSpace Space := by
  have := diskSeparable
  have : SeparableSpace Arm := quotient_q.separableSpace
  exact onto_insertArm.denseRange.separableSpace
    (continuous_prod_of_discrete_left.mpr continuous_insertArm)

/-- A radial segment through each point precludes isolated points. -/
theorem no_isolated : ¬HasIsolatedPoint Space := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_isOpen_singleton
  obtain ⟨⟨b, y⟩, rfl⟩ := onto_insertArm p
  obtain ⟨⟨x, t⟩, rfl⟩ := onto_q y
  let f : I → Space := fun u ↦ insertArm b (q (x, u))
  have hc : Continuous f := (continuous_insertArm b).comp
    (continuous_q.comp (continuous_const.prodMk continuous_id))
  have hi : Function.Injective f :=
    fun _ _ he ↦ congrArg radius (injective_insertArm b he)
  have he : f ⁻¹' {f t} = {t} := Set.ext fun _ ↦ hi.eq_iff
  have ho : IsOpen ({t} : Set I) := he ▸ hp.preimage hc
  have hcl : IsClopen ({t} : Set I) := ⟨isClosed_singleton, ho⟩
  exact singleton_ne_univ t (hcl.eq_univ (singleton_nonempty t))

end TopologyByExample.TwinCone
