/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reflector.Density
public import TopologyByExample.Forcing.Poset.Automorphism

/-!
# A zero-one law for invariant Boolean values

Vinicius de Oliveira Rodrigues, *Teoria dos Conjuntos* (26 November 2026),
Definition 16.1.23 and [Theorem 16.1.24](https://vo-rodrigues.github.io/settheory/settheory.pdf#page=462)
use dense self-embeddings to decide sentences with ground parameters.
Here regular density, meaning density after Boolean completion, suffices.
The event must be invariant under all the indicated maps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

namespace ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}

/-- Each condition can be moved compatibly with any other by a self-embedding
whose image is dense after completion. -/
def IsDenselyHomogeneous (P : ForcingPoset M) : Prop :=
  ∀ p ∈ P.P, ∀ q ∈ P.P, ∃ i : CompleteEmbedding P P,
    i.RegularDense ∧ P.Compat (apply i.fn p) q

/-- The automorphism criterion supplies such embeddings. -/
theorem IsDenselyHomogeneous.of_homogeneous (h : PosetAutomorphism.IsHomogeneous P) :
    IsDenselyHomogeneous P := by
  intro p hp q hq
  obtain ⟨π, he⟩ := h p hp q hq
  refine ⟨π.toCompleteEmbedding, CompleteEmbedding.Dense.regularDense ?_, he⟩
  intro r hr
  obtain ⟨s, hs, hsr⟩ := π.isBij.2.2 r hr
  change ∃ t ∈ P.P, P.Le (apply π.fn t) r
  refine ⟨s, hs, ?_⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc π.isBij.1.1) hsr]
  exact .refl hr

/-- Homogeneity passes from a presentation to its positive Boolean completion. -/
theorem IsDenselyHomogeneous.boolean (h : IsDenselyHomogeneous P) :
    IsDenselyHomogeneous P.booleanPoset := by
  intro s hs t ht
  obtain ⟨p, hp, hps⟩ := basicOpen_dense hs
  obtain ⟨q, hq, hqt⟩ := basicOpen_dense ht
  obtain ⟨i, hi, r, hr, hrp, hrq⟩ := h p hp q hq
  have hd := CompleteEmbedding.regularDense_iff.mp hi
  refine ⟨i.onPositive, hd.regularDense, _, basicOpen_mem hr, ?_, (basicOpen_mono hrq).trans hqt⟩
  have hm := i.onPositive.mono _ (basicOpen_mem hp) _ hs hps
  rw [i.onPositive_apply (basicOpen_mem hp), i.mapCode_basicOpen hp] at hm
  exact (basicOpen_mono hrp).trans hm

/-- Every nonzero invariant event has value one. -/
theorem IsDenselyHomogeneous.top_of_invariant (h : IsDenselyHomogeneous P)
    {a : P.completion} (ha : a ≠ ⊥)
    (hi : ∀ i : CompleteEmbedding P P, i.RegularDense → i.internalHom a = a) : a = ⊤ := by
  obtain ⟨p, hp⟩ := RO.ne_bot_iff.mp (show a.val ≠ ⊥ from fun he ↦ ha (Subtype.ext he))
  apply top_unique
  change (⊤ : P.Values) ≤ a.val
  refine RO.le_iff.mpr fun _ _ ↦ RO.mem_of_dense fun q _ ↦ ?_
  obtain ⟨i, hd, r, hr, hrp, hrq⟩ :=
    h _ (OrderDual.ofDual p).property _ (OrderDual.ofDual q).property
  have he : i.condition p ∈ a.val := by
    have hb := OrderHomClass.mono i.values (RO.principal_le_iff.mpr hp)
    rw [i.values_principal, ← i.internalHom_val, hi i hd] at hb
    exact RO.principal_le_iff.mp hb
  exact ⟨P.cond r hr, hrq, RO.mem_of_le (show P.cond r hr ≤ i.condition p from hrp) he⟩

end ForcingPoset

end TopologyByExample.Forcing
