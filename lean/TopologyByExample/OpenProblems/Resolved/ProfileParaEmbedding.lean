/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.OpenProblems.Resolved.ProfileParaInversion
import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups1Part02
import Mathlib.Tactic

/-!
# Countable discrete quotients of pseudo-ℵ₁-compact P-groups

Open subgroups have countable index. Their normal cores are still
open, so the corresponding quotient maps give a topological embedding.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.ParaInversion

open ArhangelskiiTkachenkoGroups2

open TopologicalSpace

open Solutions.TbeOp2343

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Open subgroups have countable index by applying pseudo-ℵ₁-compactness
to the partition into cosets. -/
public theorem countable_quotient (ha : IsPseudoAlephOneCompact G)
    {H : Subgroup G} (ho : IsOpen (H : Set G)) : Countable (G ⧸ H) := by
  let q : G → G ⧸ H := QuotientGroup.mk
  have : DiscreteTopology (G ⧸ H) := QuotientGroup.discreteTopology ho
  have h (y : G ⧸ H) : IsOpen (q ⁻¹' {y}) :=
    (isOpen_discrete _).preimage QuotientGroup.continuous_mk
  refine ha _ (fun y ↦ q ⁻¹' {y}) (fun y ↦ ⟨h y, ?_⟩) ?_
  · obtain ⟨x, hx⟩ := QuotientGroup.mk_surjective y
    exact ⟨x, hx⟩
  intro x
  refine ⟨_, h (q x), rfl, ?_⟩
  rintro u v ⟨a, ha, hu⟩ ⟨b, hb, hv⟩
  exact Eq.trans (Eq.symm hu) ((Eq.trans ha (Eq.symm hb)).trans hv)

/-- Countability of the coset space makes the normal core open. -/
public theorem open_core (hp : IsPSpace G) (ha : IsPseudoAlephOneCompact G)
    {H : Subgroup G} (ho : IsOpen (H : Set G)) : IsOpen (H.normalCore : Set G) := by
  have : Countable (G ⧸ H) := countable_quotient ha ho
  have : DiscreteTopology (G ⧸ H) := QuotientGroup.discreteTopology ho
  have he : (H.normalCore : Set G) =
      ⋂ c ∈ (univ : Set (G ⧸ H)), (fun x : G ↦ x • c) ⁻¹' {c} := by
    ext x
    simp only [mem_iInter, mem_univ, forall_true_left, mem_preimage, mem_singleton_iff]
    constructor
    · intro hx c
      obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective c
      symm
      apply QuotientGroup.eq.mpr
      simpa [mul_assoc] using hx g⁻¹
    intro hx g
    have h := QuotientGroup.eq.mp (hx (QuotientGroup.mk g⁻¹)).symm
    simpa [mul_assoc] using h
  rw [he]
  exact isOpen_biInter_of_isPSpace hp countable_univ fun _ _ ↦
    (isOpen_discrete _).preimage (continuous_id.smul continuous_const)


/-- The diagonal of the countable discrete quotients by normal cores
of open subgroups is a topological embedding. -/
public theorem op4170 :
    RegularPseudoAlephOneCompactParatopologicalPGroupEmbedsProductSecondCountable := by
  intro G _ _ hg hr ht hp ha
  have : IsTopologicalGroup G := topological hg hp ha
  let I := {H : Subgroup G // IsOpen (H : Set G)}
  let Q (i : I) := G ⧸ i.val.normalCore
  have hc (i : I) : Countable (Q i) :=
    countable_quotient ha (open_core hp ha i.property)
  have hd (i : I) : DiscreteTopology (Q i) :=
    QuotientGroup.discreteTopology (open_core hp ha i.property)
  let q (i : I) : G →* Q i := QuotientGroup.mk' _
  let φ : G →* ((i : I) → Q i) := MonoidHom.pi q
  have hφ : Continuous φ := continuous_pi fun _ ↦ QuotientGroup.continuous_mk
  refine ⟨I, Q, inferInstance, inferInstance, φ, fun i ↦
    ⟨continuous_mul, inferInstance, inferInstance⟩, IsInducing.isEmbedding ?_⟩
  apply isInducing_iff_nhds.mpr
  intro x
  refine le_antisymm (tendsto_iff_comap.mp (hφ.tendsto x)) ?_
  intro U hu
  have hn : (x * ·) ⁻¹' U ∈ 𝓝 (1 : G) :=
    (continuous_const.mul continuous_id).continuousAt.preimage_mem_nhds
      (by simpa using hu)
  obtain ⟨H, ho, hs⟩ := exists_openSubgroup_subset hp hn
  let i : I := ⟨H, ho⟩
  refine mem_comap.mpr ⟨_, ((isOpen_discrete {q i x}).preimage
    (continuous_apply i)).mem_nhds rfl, ?_⟩
  intro y hy
  have hy' : x⁻¹ * y ∈ i.val.normalCore := QuotientGroup.eq.mp (Eq.symm hy)
  have h : x * (x⁻¹ * y) ∈ U := hs (H.normalCore_le hy')
  simpa using h

assert_standard_axioms op4170

end TopologyByExample.OpenProblems.Resolved.ParaInversion
