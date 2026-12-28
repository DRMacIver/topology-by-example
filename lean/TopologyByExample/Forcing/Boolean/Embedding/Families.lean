/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Internal

/-!
# Coded joins and reflection of internal values

We compute the image family as a set in the ground model. The regularised
union of this family is exactly the code obtained by mapping the regularised
union of the source. The preimage of an open under the map of conditions
recovers the source open, which implies reflection of internal membership.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open TransitiveModel ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q : ForcingPoset M}
  (i : CompleteEmbedding P Q) {F s : ZFSet.{u}}

/-- Image of a family of regular open codes. -/
def codeFamily (F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ s ∈ F, t = i.mapCode s) Q.regularCodes

theorem codeFamily_mem (hFM : F ∈ M) : i.codeFamily F ∈ M :=
  sep_mem_of_definable (P := fun t ↦ ∃ s ∈ F, t = i.mapCode s)
    (DefinablePred.bex_const TransitiveModel.trans hFM i.mapCode_definable)
    Q.regularCodes_mem

theorem mem_codeFamily (hF : F ⊆ P.regularCodes) :
    s ∈ i.codeFamily F ↔ ∃ t ∈ F, s = i.mapCode t := by
  rw [codeFamily, ZFSet.mem_sep]
  exact ⟨And.right, fun ⟨t, ht, he⟩ ↦ ⟨he.symm ▸ i.mapCode_regular (hF ht), t, ht, he⟩⟩

theorem mapCode_join (hF : F ⊆ P.regularCodes) :
    i.mapCode (P.hull (ZFSet.sUnion F)) = Q.hull (ZFSet.sUnion (i.codeFamily F)) := by
  let S : Set P.Values := {a | P.openCode a ∈ F}
  have hs (s) : s ∈ F ↔ ∃ a ∈ S, P.openCode a = s := by
    constructor
    · intro h
      obtain ⟨a, _, rfl⟩ := P.mem_regularCodes.mp (hF h)
      exact ⟨a, h, rfl⟩
    · rintro ⟨a, ha, rfl⟩
      exact ha
  have ht (t) : t ∈ i.codeFamily F ↔ ∃ b ∈ i.values '' S, Q.openCode b = t := by
    rw [i.mem_codeFamily hF]
    constructor
    · rintro ⟨s, h, rfl⟩
      obtain ⟨a, ha, rfl⟩ := (hs s).mp h
      exact ⟨_, Set.mem_image_of_mem _ ha, (i.mapCode_openCode _).symm⟩
    · rintro ⟨_, ⟨a, ha, rfl⟩, rfl⟩
      exact ⟨_, ha, (i.mapCode_openCode _).symm⟩
  rw [← openCode_generatedValue, ← openCode_generatedValue, ← sSup_eq_generatedValue hs,
    ← sSup_eq_generatedValue ht, mapCode_openCode, map_sSup]

theorem openCode_values_preimage (a : P.Values) :
    P.openCode a = ZFSet.sep
      (fun p ↦ ∃ q ∈ Q.openCode (i.values a), ZFSet.pair p q ∈ i.fn) P.P := by
  ext p
  rw [ZFSet.mem_sep]
  constructor
  · intro h
    have hp := openCode_subset _ h
    refine ⟨hp, _, ?_, i.graph_pair hp⟩
    rw [mem_openCode (i.apply_mem_P hp), ← RO.principal_le_iff, ← i.values_cond hp,
      i.values_le_iff, RO.principal_le_iff, ← mem_openCode hp]
    exact h
  · rintro ⟨hp, q, hq, hpair⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hpair, mem_openCode (i.apply_mem_P hp),
      ← RO.principal_le_iff, ← i.values_cond hp, i.values_le_iff, RO.principal_le_iff,
      ← mem_openCode hp] at hq
    exact hq

theorem values_mem_iff {a : P.Values} :
    i.values a ∈ Q.completion ↔ a ∈ P.completion := by
  refine ⟨fun h ↦ ?_, i.values_mem⟩
  rw [mem_completion, i.openCode_values_preimage]
  exact sep_mem_of_definable
    (P := fun p ↦ ∃ q ∈ Q.openCode (i.values a), ZFSet.pair p q ∈ i.fn)
    (Delta0Pred.bex_const TransitiveModel.trans (mem_completion.mp h)
      (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty i.fn_mem
        1 0)).toDefinable P.P_mem

namespace Dense

variable {i} (hi : i.Dense)

include hi in
theorem internalHom_surjective : Function.Surjective i.internalHom := by
  intro b
  obtain ⟨a, ha⟩ := hi.valuesIso.surjective b.val
  change i.values a = b.val at ha
  have hm : i.values a ∈ Q.completion := ha.symm ▸ b.property
  exact ⟨⟨a, i.values_mem_iff.mp hm⟩, Subtype.ext ha⟩

/-- Dense embeddings also induce isomorphisms of the internal algebras. -/
def internalIso : P.completion ≃o Q.completion where
  toEquiv := Equiv.ofBijective i.internalHom ⟨i.internalHom_injective, hi.internalHom_surjective⟩
  map_rel_iff' := i.values_le_iff

theorem internalIso_apply (a : P.completion) : hi.internalIso a = i.internalHom a := rfl

end Dense

end TopologyByExample.Forcing.CompleteEmbedding
