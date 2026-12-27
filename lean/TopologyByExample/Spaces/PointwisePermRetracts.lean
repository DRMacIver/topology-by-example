/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermBlocks

/-!
# Discrete powers as closed retracts

Block transpositions embed a power of a discrete space in a symmetric
group. Sampling the distinguished point of each block gives a left
inverse. When the group contains exactly the countably supported
permutations, both maps restrict to countable support.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Equiv

namespace Data

variable {J K : Type} [TopologicalSpace K] [DiscreteTopology K]
  (d : Data) (e : J × K ≃ d.I) (a : K)

omit [DiscreteTopology K] in
theorem sample_continuous :
    Continuous (fun g : d.Space ↦ d.sample e a (d.act g)) := by
  refine continuous_pi fun j ↦ ?_
  let r (x : WithDiscreteTopology d.I) := (e.symm x.ofTopology).2
  exact (show Continuous r from continuous_of_discreteTopology).comp
    ((continuous_apply _).comp d.embedding.continuous)

theorem blocks_continuous {X : Type} [TopologicalSpace X] {f : X → (J → K)}
    (hf : Continuous f) (hm : ∀ x, d.blocks e a (f x) ∈ d.perms) :
    Continuous (fun x ↦ d.ofPerm _ (hm x)) := by
  classical
  apply d.embedding.continuous_iff.mpr
  refine continuous_pi fun i ↦ ?_
  obtain ⟨⟨j, t⟩, rfl⟩ := e.surjective i
  let p (k : K) : WithDiscreteTopology d.I :=
    WithTopology.toTopology ⊥ (e (j, swap a k t))
  refine ((show Continuous p from continuous_of_discreteTopology).comp
    ((continuous_apply j).comp hf)).congr ?_
  intro x
  change p (f x j) = WithTopology.toTopology ⊥ (d.blocks e a (f x) (e (j, t)))
  rw [blocks_apply]

include e a

theorem full_retract (h : d.Full) :
    ∃ (i : (J → K) → d.Space) (r : d.Space → J → K),
      IsClosedEmbedding i ∧ Continuous r ∧ Function.LeftInverse r i := by
  let i (f : J → K) := d.ofPerm _ (h (d.blocks e a f))
  let r (g : d.Space) := d.sample e a (d.act g)
  have hl : Function.LeftInverse r i := fun _ ↦ d.sample_blocks e a _
  have hr := d.sample_continuous e a
  exact ⟨i, r, hl.isClosedEmbedding hr (d.blocks_continuous e a
    continuous_id fun _ ↦ h _), hr, hl⟩

theorem restricted_retract (hs : d.Supported) (hc : d.ContainsCountable) :
    let X := {f : J → K | {j | f j ≠ a}.Countable}
    ∃ (i : X → d.Space) (r : d.Space → X),
      IsClosedEmbedding i ∧ Continuous r ∧ Function.LeftInverse r i := by
  intro X
  let i (f : X) := d.ofPerm _ (hc _ (d.blocks_countable e a (f := f.val) f.property))
  let r (g : d.Space) : X := ⟨_, d.sample_countable e a (hs g)⟩
  have hl : Function.LeftInverse r i := fun _ ↦ Subtype.ext (d.sample_blocks e a _)
  have hr : Continuous r := (d.sample_continuous e a).subtype_mk _
  exact ⟨i, r, hl.isClosedEmbedding hr (d.blocks_continuous e a
    continuous_subtypeVal fun f ↦ hc _ (d.blocks_countable e a f.property)), hr, hl⟩

end Data

end TopologyByExample.PointwisePerm
