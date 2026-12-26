/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Capture
public import TopologyByExample.Forcing.Boolean.Extension

/-!
# Capture along a chain with dense union

This extends the argument of Vinicius de Oliveira Rodrigues, *Teoria dos Conjuntos*,
[Theorem 16.4.10](https://vo-rodrigues.github.io/settheory/settheory.pdf#page=478).
The ranges of the embeddings need only have dense union. For each condition in the
generic, use a stronger one from an earlier range, then take the upward closure of
the image of the restricted generic. This also works for completed presentations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageCapture

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
  {G : Set ZFSet.{u}} {A X δ : ZFSet.{u}}

variable {Q : δ → ForcingPoset M} {e : ∀ α, CompleteEmbedding (Q α) P}

/-- An ordinal chain of increasing ranges with dense union. Only the table of
range membership must be available in the ground. -/
structure DenseChain (e : ∀ α, CompleteEmbedding (Q α) P) : Prop where
  /-- The index set belongs to the ground. -/
  mem : δ ∈ M
  /-- The indices form an ordinal. -/
  ord : ZFSet.IsOrdinal δ
  /-- A single ground relation records which conditions occur at each stage. -/
  coded : ∃ T ∈ M, ∀ α : δ, ∀ p ∈ P.P, ZFSet.pair p α.val ∈ T ↔ p ∈ ran (e α).fn
  /-- Earlier conditions remain available. -/
  increasing : ∀ α β : δ, α.val ∈ β.val → ran (e α).fn ⊆ ran (e β).fn
  /-- Every condition has a refinement in some range. -/
  dense : ∀ q ∈ P.P, ∃ α : δ, ∃ r ∈ ran (e α).fn, P.Le r q

/-- Capture in an earlier extension even when only a dense set of conditions
occurs at earlier stages. -/
theorem DenseChain.capture (chain : DenseChain e) (hg : IsGeneric P G)
    (ha : A ∈ M) (hx : X ∈ genericExtension M P.P G) (hxa : X ⊆ A)
    (hs : BoundedMaps (genericExtension M P.P G) X δ) :
    ∃ β : δ, X ∈ genericExtension M (Q β).P ((e β).preimage G) := by
  obtain ⟨hδ, ho, ⟨T, ht, htable⟩, hinc, hdense⟩ := chain
  let := transitiveModel_genericExtension hg
  have hsub := subset_genericExtension P hg.one_mem
  let C (p α : ZFSet.{u}) := ∃ r ∈ genericSet P G, ZFSet.pair r α ∈ T ∧ P.Le r p
  have hd : Definable2 (genericExtension M P.P G) C :=
    (Delta0Pred.bex_const trans (genericSet_mem_genericExtension P hg.toIsFilter)
      ((Delta0Pred.pair_mem_const trans nonempty (hsub ht) 0 2).and
        (Delta0Pred.pair_mem_const trans nonempty (hsub P.le_mem) 0 1))).toDefinable
  have hc : ∀ p ∈ G, ∃ α ∈ δ, C p α := by
    intro p hp
    have hr : Definable1 M (fun r ↦ ∃ α ∈ δ, ZFSet.pair r α ∈ T) :=
      (Delta0Pred.bex_const trans hδ (Delta0Pred.pair_mem_const trans nonempty ht 1 0)).toDefinable
    obtain ⟨r, hrg, ⟨α, hα, ht'⟩, hrp⟩ := hg.meets_definable_denseBelow hp hr fun q hq _ ↦ by
      obtain ⟨α, r, h, hrq⟩ := hdense q hq
      exact ⟨r, hrq.mem_left, hrq, _, α.property, (htable α r hrq.mem_left).mpr h⟩
    exact ⟨α, hα, r, (mem_genericSet hg.subset).mpr hrg, ht', hrp⟩
  obtain ⟨b, hb, h⟩ := StageCapture.capture hg hδ ha hx hxa hs hd hc
  let β : δ := ⟨b, hb⟩
  have hk := (e β).preimage_isGeneric hg
  let := transitiveModel_genericExtension hk
  have hN := subset_genericExtension _ hk.one_mem
  have hh := (e β).genericSet_push_mem hN hk.subset
    (genericSet_mem_genericExtension _ hk.toIsFilter)
  have hmem := (e β).push_filter hk.toIsFilter
  refine ⟨β, h _ hN _ hh ?_ ?_⟩
  · intro p hp
    obtain ⟨_, ⟨_, hrg⟩, hrp⟩ := (mem_genericSet hmem.subset).mp hp
    exact hg.upward hrg hrp.mem_right hrp
  rintro p _ α hα ⟨r, hrg, hrt, hrp⟩
  have hr := (mem_genericSet hg.subset).mp hrg
  have hαδ : α ∈ δ := ho.isTransitive _ hb hα
  obtain ⟨q, hq⟩ := mem_ran.mp (hinc ⟨α, hαδ⟩ β hα
    ((htable ⟨α, hαδ⟩ r (hg.subset hr)).mp hrt))
  apply (mem_genericSet hmem.subset).mpr
  have he := apply_eq_of_mem (isFunction_of_isFunc (e β).isFunc) hq
  exact ⟨q, ⟨(ZFSet.pair_mem_prod.mp ((e β).isFunc.1 hq)).1, he.symm ▸ hr⟩, he.symm ▸ hrp⟩

end TopologyByExample.Forcing.StageCapture
