/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reflector.Separative

/-!
# Completion and generic pullback

Generic pullback is contravariant. It identifies arrows that agree
after completion and sends regularly dense arrows to bijections.
Neither assertion needs the model to be countable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open ZFSet ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q R S : ForcingPoset M}

/-- Pullback on the actual generic filters. -/
def pullGeneric (i : CompleteEmbedding P Q) :
    {H : Set ZFSet.{u} // IsGeneric Q H} → {G : Set ZFSet.{u} // IsGeneric P G} :=
  fun H => ⟨i.preimage H.val, i.preimage_isGeneric H.property⟩

@[simp]
theorem pullGeneric_id (P : ForcingPoset M) : (id P).pullGeneric = _root_.id := by
  funext G
  apply Subtype.ext
  ext p
  change (p ∈ P.P ∧ apply (id P).fn p ∈ G.val) ↔ p ∈ G.val
  exact ⟨fun ⟨hp, h⟩ => by rwa [id_apply hp] at h,
    fun h => ⟨G.property.subset h, by rwa [id_apply (G.property.subset h)]⟩⟩

theorem pullGeneric_comp (i : CompleteEmbedding P Q) (j : CompleteEmbedding Q R) :
    (j.comp i).pullGeneric = i.pullGeneric ∘ j.pullGeneric := by
  funext G
  exact Subtype.ext (preimage_comp j i G.val)

theorem Dense.pullGeneric_bijective {i : CompleteEmbedding P Q} (h : i.Dense) :
    Function.Bijective i.pullGeneric := by
  constructor
  · intro H K he
    have hx : i.preimage H.val = i.preimage K.val := congrArg Subtype.val he
    exact Subtype.ext ((h.push_preimage H.property).symm.trans
      ((congrArg i.push hx).trans (h.push_preimage K.property)))
  · intro G
    exact ⟨⟨_, h.push_isGeneric G.property⟩, Subtype.ext (h.preimage_push G.property)⟩

theorem pullGeneric_naturality (i : CompleteEmbedding P Q) :
    P.booleanEmbedding.pullGeneric ∘ i.onPositive.pullGeneric =
      i.pullGeneric ∘ Q.booleanEmbedding.pullGeneric := by
  rw [← pullGeneric_comp, naturality, pullGeneric_comp]

variable {i j : CompleteEmbedding P Q}

theorem pullGeneric_eq_of_onPositive_eq (he : i.onPositive = j.onPositive) :
    i.pullGeneric = j.pullGeneric := by
  have h := i.pullGeneric_naturality.symm
  rw [he, pullGeneric_naturality] at h
  exact (Function.Surjective.injective_comp_right
    Q.booleanEmbedding_dense.pullGeneric_bijective.2) h

theorem RegularDense.pullGeneric_bijective (h : i.RegularDense) :
    Function.Bijective i.pullGeneric := by
  have ht := P.booleanEmbedding_dense.pullGeneric_bijective.comp
    (regularDense_iff.mp h).pullGeneric_bijective
  rw [pullGeneric_naturality] at ht
  have hs := Q.booleanEmbedding_dense.pullGeneric_bijective.2
  refine ⟨?_, fun G => ?_⟩
  · intro H K he
    obtain ⟨A, rfl⟩ := hs H
    obtain ⟨B, rfl⟩ := hs K
    rw [ht.1 he]
  · obtain ⟨A, hA⟩ := ht.2 G
    exact ⟨_, hA⟩

/-- Completion identifies exactly the arrows that agree on basic open codes. -/
theorem onPositive_eq_iff :
    i.onPositive = j.onPositive ↔
      ∀ p ∈ P.P, Q.basicOpen (apply i.fn p) = Q.basicOpen (apply j.fn p) := by
  constructor
  · intro h p hp
    rw [← mapCode_basicOpen _ hp, ← mapCode_basicOpen _ hp,
      ← onPositive_apply _ (basicOpen_mem hp), ← onPositive_apply _ (basicOpen_mem hp), h]
  · intro h
    apply restrict_injective Q.booleanEmbedding_isIso
    rw [naturality, naturality]
    apply ext
    intro p hp
    rw [comp_apply _ _ hp, comp_apply _ _ hp, booleanEmbedding_apply (i.apply_mem_P hp),
      booleanEmbedding_apply (j.apply_mem_P hp), h p hp]

end TopologyByExample.Forcing.CompleteEmbedding
