/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Windows.Lattice

/-!
# Arbitrary intersections of subiterations

To tell whether a value survives an intersection it suffices to test
one condition at a time. Only finitely many windows are needed to
compute the intersection on that condition's finite support.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Preparation

universe u

open BooleanForcing Assignment

namespace Engine

variable {I L : Type u} [Zero L] {d : Layout I} {s t v : Window d} (E : Engine d L)

variable {E} {a : E.Val ⊤} {S : Set (Window d)}

theorem mem_image_inf (hs : a ∈ E.image s) (ht : a ∈ E.image t) :
    a ∈ E.image (s ⊓ t) := by
  obtain ⟨x, rfl⟩ := hs
  obtain ⟨y, he⟩ := ht
  refine ⟨retract (E.emb (inf_le_right : s ⊓ t ≤ t)) y, ?_⟩
  have hw := E.project_emb (show s ≤ ⊤ from le_top) le_top y
  rw [he, retract_image (E.emb_injective _)] at hw
  exact (E.emb_emb inf_le_left le_top _).symm.trans
    (congrArg (E.emb le_top) hw.symm)

/-- On a finite set of coordinates a finite intersection already suffices. -/
private theorem finite_restriction (h : ∀ s ∈ S, a ∈ E.image s)
    (f : Set I) (hf : f.Finite) :
    ∃ t, a ∈ E.image t ∧ ∀ i ∈ f, i ∈ t → i ∈ sInf S := by
  induction f, hf using Set.Finite.induction_on with
  | empty => exact ⟨⊤, ⟨a, E.emb_refl a⟩, fun _ hi => hi.elim⟩
  | @insert i f _ _ ih =>
    obtain ⟨t, ht, hf⟩ := ih
    by_cases hi : i ∈ sInf S
    · refine ⟨t, ht, ?_⟩
      rintro j (rfl | hj)
      · exact fun _ => hi
      · exact hf j hj
    rw [Window.mem_sInf] at hi
    push Not at hi
    obtain ⟨s, hs, hsi⟩ := hi
    refine ⟨t ⊓ s, mem_image_inf ht (h s hs), ?_⟩
    rintro j (rfl | hj) hj'
    · exact (hsi hj'.2).elim
    · exact hf j hj hj'.1

theorem mem_image_sInf :
    a ∈ E.image (sInf S) ↔ ∀ s ∈ S, a ∈ E.image s := by
  refine ⟨fun ha _ hs => image_mono (sInf_le hs) ha, fun h => mem_image_iff.mpr ?_⟩
  intro p hp
  obtain ⟨t, ht, hf⟩ := finite_restriction h p.supp p.supp_finite
  refine le_trans (Le.basic (le_of_part ?_)) (keep_le_of_mem ht hp)
  intro i _ hn
  have hi : i ∈ t := by_contra fun he => hn (keep_out p he)
  have hp' : i ∈ p.supp := fun he => hn ((keep_in p hi).trans he)
  exact (keep_in p (hf i hp' hi)).trans (keep_in p hi).symm

theorem image_sInf (E : Engine d L) (S : Set (Window d)) :
    E.image (sInf S) = sInf (E.image '' S) := by
  apply SetLike.ext
  intro b
  rw [mem_image_sInf, CompleteSubalgebra.mem_sInf]
  exact ⟨by rintro h _ ⟨s, hs, rfl⟩; exact h s hs,
    fun h s hs => h _ (Set.mem_image_of_mem _ hs)⟩

end Engine

end TopologyByExample.Forcing.Preparation
