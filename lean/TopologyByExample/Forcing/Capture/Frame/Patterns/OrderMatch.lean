/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.Basic
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Poset.CompleteEmbedding

/-!
# Internal order isomorphisms

A definable matching of two forcing orders gives complete embeddings in
both directions. The corresponding generic extensions have equal carriers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}
variable {R : ZFSet.{u} → ZFSet.{u} → Prop}
variable {p p' q q' : ZFSet.{u}} {G H : Set ZFSet.{u}}

/-- An internal order isomorphism specified by its graph. -/
structure OrderMatch (P Q : ForcingPoset V) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  graph : Definable2 V R
  forward : ∀ p ∈ P.P, ∃! q, q ∈ Q.P ∧ R p q
  backward : ∀ q ∈ Q.P, ∃! p, p ∈ P.P ∧ R p q
  one : R P.one Q.one
  order : ∀ p ∈ P.P, ∀ p' ∈ P.P, ∀ q ∈ Q.P, ∀ q' ∈ Q.P,
    R p q → R p' q' → (P.Le p p' ↔ Q.Le q q')

namespace OrderMatch

variable (I : OrderMatch P Q R)
include I

/-- Exchange the roles of the two orders. -/
theorem symm : OrderMatch Q P (fun q p ↦ R p q) where
  graph := by zfdef [I.graph]
  forward := I.backward
  backward := I.forward
  one := I.one
  order := fun q hq q' hq' p hp p' hp' h h' ↦ (I.order p hp p' hp' q hq q' hq' h h').symm

/-- The matching is an internal function. -/
theorem function : ZFSet.IsFunc P.P Q.P (ZFSet.pairSep R P.P Q.P) := by
  refine ⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩
  obtain ⟨q, hq, hu⟩ := I.forward p hp
  exact ⟨q, pair_mem_pairSep.mpr ⟨hp, hq⟩, fun t ht ↦ hu t
    (pair_mem_pairSep.mp ht).2⟩

/-- Evaluation at a matched pair. -/
theorem eval (hp : p ∈ P.P) (hq : q ∈ Q.P) (h : R p q) :
    apply (ZFSet.pairSep R P.P Q.P) p = q :=
  apply_eq_of_mem (isFunction_of_isFunc I.function) (pair_mem_pairSep.mpr ⟨hp, hq, h⟩)

/-- The value of the function is matched with its argument. -/
theorem matched (hp : p ∈ P.P) : R p (apply (ZFSet.pairSep R P.P Q.P) p) := by
  obtain ⟨q, ⟨hq, h⟩, -⟩ := I.forward p hp
  rwa [I.eval hp hq h]

/-- The complete embedding associated with an isomorphism. -/
def embedding : CompleteEmbedding P Q where
  fn := ZFSet.pairSep R P.P Q.P
  fn_mem := pairSep_mem I.graph P.P_mem Q.P_mem
  isFunc := I.function
  map_one := I.eval P.one_mem_P Q.one_mem_P I.one
  mono := fun p hp p' hp' h ↦
    (I.order _ hp _ hp' _ (apply_mem_codomain I.function hp)
      _ (apply_mem_codomain I.function hp') (I.matched hp) (I.matched hp')).mp h
  incompat := by
    rintro p hp p' hp' hn ⟨q, hq, h₁, h₂⟩
    obtain ⟨r, ⟨hr, h⟩, -⟩ := I.backward q hq
    exact hn ⟨r, hr, (I.order _ hr _ hp _ hq _ h₁.mem_right h (I.matched hp)).mpr h₁,
      (I.order _ hr _ hp' _ hq _ h₂.mem_right h (I.matched hp')).mpr h₂⟩
  reduction := by
    intro q hq
    obtain ⟨p, ⟨hp, h⟩, -⟩ := I.backward q hq
    refine ⟨p, hp, fun p' hp' hl ↦ ?_⟩
    have hm := apply_mem_codomain I.function hp'
    exact ⟨_, hm, Q.le_refl _ hm, (I.order _ hp' _ hp _ hm _ hq (I.matched hp') h).mp hl⟩

/-- Corresponding conditions have the same membership in a filter and
its pullback. -/
theorem preimage_iff (hp : p ∈ P.P) (hq : q ∈ Q.P) (h : R p q) :
    p ∈ I.embedding.preimage H ↔ q ∈ H := by
  have he : apply I.embedding.fn p = q := I.eval hp hq h
  exact ⟨fun h ↦ he ▸ h.2, fun h ↦ ⟨hp, he.symm ▸ h⟩⟩

/-- Corresponding generics produce identical extensions. -/
theorem extension_eq (hG : IsGeneric P G) (hH : IsGeneric Q H)
    (h : ∀ p ∈ P.P, ∀ q ∈ Q.P, R p q → (p ∈ G ↔ q ∈ H)) :
    genericExtension V P.P G = genericExtension V Q.P H := by
  have he : I.embedding.preimage H = G := by
    ext p
    by_cases hp : p ∈ P.P
    · obtain ⟨q, ⟨hq, h'⟩, -⟩ := I.forward p hp
      exact (I.preimage_iff hp hq h').trans (h p hp q hq h').symm
    · exact ⟨fun h ↦ (hp h.1).elim, fun h ↦ (hp (hG.subset h)).elim⟩
  have he' : I.symm.embedding.preimage G = H := by
    ext q
    by_cases hq : q ∈ Q.P
    · obtain ⟨p, ⟨hp, h'⟩, -⟩ := I.backward q hq
      exact (I.symm.preimage_iff hq hp h').trans (h p hp q hq h')
    · exact ⟨fun h ↦ (hq h.1).elim, fun h ↦ (hq (hH.subset h)).elim⟩
  exact Set.Subset.antisymm (he ▸ I.embedding.genericExtension_subset H)
    (he' ▸ I.symm.embedding.genericExtension_subset G)

end OrderMatch

end TopologyByExample.Forcing.CapturePatterns
