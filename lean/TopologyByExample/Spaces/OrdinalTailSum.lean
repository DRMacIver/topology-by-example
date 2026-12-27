/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailCrossing
public import TopologyByExample.Spaces.OrdinalTailOrdinals

/-!
# Ordinal sums giving the two longer examples

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

open PLotsSpace Sum

theorem double_sum (I : Type) [LinearOrder I] [OrderBot I] : Double (I ⊕ₗ I) := by
  let p : I ⊕ₗ I := toLex (inr (⊥ : I))
  let f (i : I) : Iio p := ⟨toLex (inl i), Sum.Lex.inl_lt_inr _ _⟩
  let g (i : I) : Ici p := ⟨toLex (inr i), Sum.Lex.inr_le_inr_iff.mpr bot_le⟩
  have hf : StrictMono f := fun _ _ h ↦ Sum.Lex.inl_lt_inl_iff.mpr h
  have hg : StrictMono g := fun _ _ h ↦ Sum.Lex.inr_lt_inr_iff.mpr h
  have hF : Function.Surjective f := by
    rintro ⟨t, ht⟩
    rcases t with i | i
    · exact ⟨i, Subtype.ext rfl⟩
    · exact (not_lt_of_ge bot_le (Sum.Lex.inr_lt_inr_iff.mp ht)).elim
  have hG : Function.Surjective g := by
    rintro ⟨t, ht⟩
    rcases t with i | i
    · exact (Sum.Lex.not_inr_le_inl ht).elim
    · exact ⟨i, Subtype.ext rfl⟩
  exact ⟨p, ⟨(hf.orderIsoOfSurjective f hF).symm.trans (hg.orderIsoOfSurjective g hG)⟩⟩

theorem long_sum : Long (OmegaTwo ⊕ₗ OmegaTwo) := by
  apply long_of_bound
  intro f
  let g (i : OmegaTwo ⊕ₗ OmegaTwo) := Sum.elim id id (ofLex i)
  obtain ⟨b, hb⟩ := long_second.bound (g ∘ f)
  refine ⟨toLex (inr b), fun i ↦ ?_⟩
  have hi : g (f i) < b := hb i
  generalize f i = t at hi ⊢
  rcases t with a | a
  · exact Sum.Lex.inl_lt_inr _ _
  · exact Sum.Lex.inr_lt_inr_iff.mpr hi

theorem middle_sum : Middle (OmegaTwo ⊕ₗ OmegaOne) := by
  let g (i : OmegaTwo ⊕ₗ OmegaOne) :=
    Sum.elim (fun _ ↦ Classical.arbitrary OmegaOne) id (ofLex i)
  let r (i : OmegaOne) : OmegaTwo ⊕ₗ OmegaOne := toLex (inr i)
  constructor
  · rintro ⟨S, hs, hc⟩
    refine middle_first.1 ⟨g '' S, hs.image _, fun i ↦ ?_⟩
    obtain ⟨j, hj, he⟩ := hc (r i)
    refine ⟨_, mem_image_of_mem _ hj, ?_⟩
    rcases j with a | a
    · exact (Sum.Lex.not_inr_le_inl he).elim
    · exact Sum.Lex.inr_le_inr_iff.mp he
  intro h
  obtain ⟨i, hi⟩ := h.bound r
  rcases i with a | a
  · exact Sum.Lex.not_inr_lt_inl (hi (Classical.arbitrary OmegaOne))
  · exact (hi a).false

end TopologyByExample.OrdinalTail
