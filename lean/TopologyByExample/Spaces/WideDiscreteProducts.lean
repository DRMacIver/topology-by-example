/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteCriterion
public import TopologyByExample.Theorems.CompactMultiplierD
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# The set of noncompact factors of a D-product

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

open Cardinal

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] [∀ i, T1Space (X i)]

/-- Subproducts are closed subspaces, provided there is a point for
the spare coordinates. -/
theorem subproduct (x : ∀ i, X i) (p : I → Prop) (hd : VanDouwenDSpace (∀ i, X i)) :
    VanDouwenDSpace (∀ i : {a // p a}, X i) := by
  classical
  let e := Homeomorph.piEquivPiSubtypeProd p X
  let y : ∀ i : {a // ¬p a}, X i := fun i ↦ x i
  let g (t : ∀ i : {a // p a}, X i) := (t, y)
  have hg : IsClosedEmbedding g := by
    refine ⟨isEmbedding_prodMkLeft y, ?_⟩
    have he : range g = Prod.snd ⁻¹' {y} := by
      ext ⟨a, b⟩
      simp [g, eq_comm]
    rw [he]
    exact isClosed_singleton.preimage continuous_snd
  exact hd.of_closedEmbedding (e.symm.isClosedEmbedding.comp hg)

/-- In a nonempty product with the D-property, fewer than continuum
many factors can be noncompact. -/
theorem few (x : ∀ i, X i) (hd : VanDouwenDSpace (∀ i, X i)) :
    #{i // ¬CompactSpace (X i)} < 𝔠 := by
  classical
  let J := {i // ¬CompactSpace (X i)}
  have h (i : J) : ∃ f : ℕ → X i, IsClosedEmbedding f :=
    closed_nat (hd.of_closedEmbedding (isClosedEmbedding_update x i.val)) i.property
  choose f hf using h
  have hJ := subproduct x (fun i ↦ ¬CompactSpace (X i)) hd
  have g : IsClosedEmbedding (fun t : J → ℕ ↦ fun i ↦ f i (t i)) :=
    IsClosedEmbedding.piMap hf
  exact lt_of_not_ge fun hi ↦ naturals (I := J) hi (hJ.of_closedEmbedding g)

/-- A countable product of metrizable spaces times a compact product
is D. -/
theorem many_compact [∀ i, MetrizableSpace (X i)]
    (h : Countable {i // ¬CompactSpace (X i)}) : VanDouwenDSpace (∀ i, X i) := by
  classical
  let J := {i // ¬CompactSpace (X i)}
  let K := {i // ¬¬CompactSpace (X i)}
  have : ∀ i : K, CompactSpace (X i) := fun i ↦ not_not.mp i.property
  let e := Homeomorph.piEquivPiSubtypeProd (fun i ↦ ¬CompactSpace (X i)) X
  have hg : VanDouwenDSpace (∀ i : J, X i) := by
    have : Develop.Developable (∀ i : J, X i) := Develop.metric
    have : Develop.Semi (∀ i : J, X i) := Develop.semi
    have : Develop.Symmetrizable (∀ i : J, X i) := Develop.symm
    exact VanDouwenDSpace.of_symmetrizable
  exact (hg.prod_compact (Y := ∀ i : K, X i)).of_closedEmbedding e.isClosedEmbedding

/-- Under CH this characterizes all nonempty products of metrizable factors. -/
theorem under_ch [∀ i, MetrizableSpace (X i)] (x : ∀ i, X i) (ch : continuum.{0} = ℵ₁) :
    VanDouwenDSpace (∀ i, X i) ↔ Countable {i // ¬CompactSpace (X i)} := by
  refine ⟨fun hd ↦ ?_, many_compact⟩
  have h := few x hd
  rwa [ch, lt_aleph_one_iff, mk_le_aleph0_iff] at h

end TopologyByExample.WideDiscrete
