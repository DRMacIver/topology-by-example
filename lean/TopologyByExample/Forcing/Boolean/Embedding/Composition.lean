/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Dense

/-!
# Composition of complete embeddings in a transitive model

Both the identity and composition are represented by graphs in the model.
For the reduction property of a composite, take a reduction under each
map in turn. A common strengthening in the middle poset is enough to use
the first reduction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q R S : ForcingPoset M}

private theorem fn_subset {i j : CompleteEmbedding P Q}
    (h : ∀ p ∈ P.P, apply i.fn p = apply j.fn p) : i.fn ⊆ j.fn := by
  intro z hz
  obtain ⟨p, hp, q, _, rfl⟩ := ZFSet.mem_prod.mp (i.isFunc.1 hz)
  rw [← apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hz, h p hp]
  exact j.graph_pair hp

@[ext]
theorem ext {i j : CompleteEmbedding P Q}
    (h : ∀ p ∈ P.P, apply i.fn p = apply j.fn p) : i = j := by
  have he : i.fn = j.fn := ZFSet.ext fun _ ↦ ⟨fun hx ↦ fn_subset h hx,
    fun hx ↦ fn_subset (fun p hp ↦ (h p hp).symm) hx⟩
  cases i
  cases j
  congr

theorem idFunc_apply {a p : ZFSet.{u}} (hp : p ∈ a) : apply (idFunc a) p = p :=
  apply_eq_of_mem (isFunction_of_isFunc (isBijection_idFunc a).1.1)
    (pair_mem_idFunc.mpr ⟨hp, rfl⟩)

/-- Identity embedding, coded in the ground model. -/
def id (P : ForcingPoset M) : CompleteEmbedding P P where
  fn := idFunc P.P
  fn_mem := idFunc_mem P.P_mem
  isFunc := (isBijection_idFunc P.P).1.1
  map_one := idFunc_apply P.one_mem_P
  mono := by
    intro p hp q hq h
    rwa [idFunc_apply hp, idFunc_apply hq]
  incompat := by
    intro p hp q hq h
    rwa [idFunc_apply hp, idFunc_apply hq]
  reduction := by
    intro p hp
    refine ⟨p, hp, fun q hq h ↦ ?_⟩
    rw [idFunc_apply hq]
    exact .of_le h

theorem id_apply {p : ZFSet.{u}} (hp : p ∈ P.P) : apply (id P).fn p = p := idFunc_apply hp

variable (j : CompleteEmbedding Q R) (i : CompleteEmbedding P Q)

theorem apply_composite {p : ZFSet.{u}} (hp : p ∈ P.P) :
    apply (compFunc P.P Q.P R.P i.fn j.fn) p = apply j.fn (apply i.fn p) :=
  apply_eq_of_mem (isFunction_of_isFunc (isFunc_compFunc i.isFunc j.isFunc))
    (pair_mem_compFunc.mpr ⟨hp, j.apply_mem_P (i.apply_mem_P hp), _, i.apply_mem_P hp,
      i.graph_pair hp, j.graph_pair (i.apply_mem_P hp)⟩)

/-- Compose complete embeddings using the composition of their graphs in the model. -/
def comp : CompleteEmbedding P R where
  fn := compFunc P.P Q.P R.P i.fn j.fn
  fn_mem := compFunc_mem P.P_mem Q.P_mem R.P_mem i.fn_mem j.fn_mem
  isFunc := isFunc_compFunc i.isFunc j.isFunc
  map_one := by rw [apply_composite j i P.one_mem_P, i.map_one, j.map_one]
  mono := by
    intro p hp q hq hpq
    rw [apply_composite j i hp, apply_composite j i hq]
    exact j.mono _ (i.apply_mem_P hp) _ (i.apply_mem_P hq) (i.mono p hp q hq hpq)
  incompat := by
    intro p hp q hq hpq
    rw [apply_composite j i hp, apply_composite j i hq]
    exact j.incompat _ (i.apply_mem_P hp) _ (i.apply_mem_P hq) (i.incompat p hp q hq hpq)
  reduction := by
    intro r hr
    obtain ⟨q, hq, hred⟩ := j.reduction r hr
    obtain ⟨p, hp, hred'⟩ := i.reduction q hq
    refine ⟨p, hp, fun p' hp' h ↦ ?_⟩
    obtain ⟨q', hq', h₁, h₂⟩ := hred' p' hp' h
    obtain ⟨s, hs, hsi, hsr⟩ := hred q' hq' h₂
    rw [apply_composite j i hp']
    exact ⟨s, hs, hsi.trans (j.mono _ hq' _ (i.apply_mem_P hp') h₁), hsr⟩

theorem comp_apply {p : ZFSet.{u}} (hp : p ∈ P.P) :
    apply (j.comp i).fn p = apply j.fn (apply i.fn p) :=
  apply_composite j i hp

@[simp]
theorem comp_id : i.comp (id P) = i := by
  apply ext
  intro p hp
  rw [comp_apply _ _ hp, id_apply hp]

@[simp]
theorem id_comp : (id Q).comp i = i := by
  apply ext
  intro p hp
  rw [comp_apply _ _ hp, id_apply (i.apply_mem_P hp)]

theorem comp_assoc (k : CompleteEmbedding R S) : (k.comp j).comp i = k.comp (j.comp i) := by
  apply ext
  intro p hp
  rw [comp_apply _ _ hp, comp_apply _ _ (i.apply_mem_P hp), comp_apply _ _ hp, comp_apply _ _ hp]

theorem preimage_comp (G : Set ZFSet.{u}) : (j.comp i).preimage G = i.preimage (j.preimage G) := by
  ext p
  exact ⟨fun ⟨hp, h⟩ ↦ ⟨hp, i.apply_mem_P hp, (j.comp_apply i hp) ▸ h⟩,
    fun ⟨hp, _, h⟩ ↦ ⟨hp, (j.comp_apply i hp).symm ▸ h⟩⟩

theorem Dense.comp {j : CompleteEmbedding Q R} {i : CompleteEmbedding P Q}
    (hj : j.Dense) (hi : i.Dense) : (j.comp i).Dense := by
  intro r hr
  obtain ⟨q, hq, hqr⟩ := hj r hr
  obtain ⟨p, hp, hpq⟩ := hi q hq
  refine ⟨p, hp, ?_⟩
  rw [comp_apply _ _ hp]
  exact (j.mono _ (i.apply_mem_P hp) _ hq hpq).trans hqr

end TopologyByExample.Forcing.CompleteEmbedding
