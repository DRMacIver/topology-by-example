/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Decisions.UndecidableRows
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# No uniform ultrafilter decides all coherent sequences under diamond

Transfer the binary colouring to any order of the prescribed type, using
the countability of both orders' initial segments. Each uncountable set
fails both possible decisions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CoherentDecisions

open OrdinalCombinatorics Order Threshold

local notation "Ω" => OrdinalCombinatorics.OmegaOne

open PorterWoodsMonkSetTheory

variable {I : Type} [LinearOrder I]

private theorem countable_bound (hi : ¬ (univ : Set I).Countable)
    (hseg : ∀ a : I, (Iio a).Countable) {S : Set I} (hs : S.Countable) :
    ∃ b, S ⊆ Iio b := by
  by_contra! h
  apply hi
  refine (hs.biUnion fun a _ ↦ ((hseg a).union (countable_singleton a))).mono ?_
  intro b _
  obtain ⟨a, ha, hab⟩ := not_subset.mp (h b)
  exact mem_biUnion ha (lt_or_eq_of_le (le_of_not_gt hab))

private theorem differences {c : Ω → Ω → Fin 2} (hc : Coherent c) (a b : Ω) :
    {x | x < a ∧ x < b ∧ c a x ≠ c b x}.Finite := by
  rcases le_total a b with hab | hba
  · exact (hc a b hab).subset fun _ h ↦ ⟨h.1, h.2.2⟩
  · exact (hc b a hba).subset fun _ h ↦ ⟨h.2.1, Ne.symm h.2.2⟩

theorem transfer (e : I ≃ Ω) (hi : ¬ (univ : Set I).Countable)
    (hseg : ∀ a : I, (Iio a).Countable) {c : Ω → Ω → Fin 2}
    (hc : Coherent c) (hs : Splitting c) :
    ∃ A : I → Set I, (∀ a b, a < b → (symmDiff (A b ∩ Iio a) (A a)).Finite) ∧
      ∀ X : Set I, ¬ X.Countable →
        (¬ ∀ a, ((X ∩ Iio a) \ A a).Finite) ∧ (¬ ∀ a, (X ∩ A a).Finite) := by
  choose g hg using fun a ↦ OrdinalCombinatorics.exists_bound_of_countable
    ((hseg a).image e)
  let A (a : I) := {x | x < a ∧ c (g a) (e x) = 0}
  have hlt {x a : I} (h : x < a) : e x < g a := hg a (mem_image_of_mem e h)
  refine ⟨A, ?_, fun X hX ↦ ?_⟩
  · intro a b hab
    refine ((differences hc (g a) (g b)).preimage e.injective.injOn).subset ?_
    rintro x (⟨⟨hx, ha⟩, hn⟩ | ⟨hx, hn⟩)
    · exact ⟨hlt ha, hlt hx.1, fun he ↦ hn ⟨ha, he.trans hx.2⟩⟩
    · have hb := hx.1.trans hab
      exact ⟨hlt hx.1, hlt hb, fun he ↦ hn ⟨⟨hb, he.symm.trans hx.2⟩, hx.1⟩⟩
  · have h (i : Fin 2) :
        ¬ ∀ a, {x : I | x ∈ X ∧ x < a ∧ c (g a) (e x) ≠ i}.Finite := by
      intro hf
      obtain ⟨a, ha⟩ := hs (e '' X) (fun h ↦ hX ((h.preimage e.injective).mono
        fun _ hx ↦ mem_image_of_mem e hx)) i
      obtain ⟨b, hb⟩ := countable_bound hi hseg ((to_countable (Iio a)).preimage e.injective)
      apply ha
      refine (((hf b).image e).union (differences hc a (g b))).subset ?_
      rintro _ ⟨⟨x, hx, rfl⟩, hxa, hne⟩
      have hxb : x < b := hb hxa
      by_cases he : c (g b) (e x) = i
      · exact Or.inr ⟨hxa, hlt hxb, fun he' ↦ hne (he'.trans he)⟩
      · exact Or.inl ⟨x, ⟨hx, hxb, he⟩, rfl⟩
    constructor
    · intro hf
      exact h 0 fun a ↦ (hf a).subset fun _ hx ↦ ⟨⟨hx.1, hx.2.1⟩, fun h' ↦ hx.2.2 h'.2⟩
    · intro hf
      refine h 1 fun a ↦ (hf a).subset fun x hx ↦ ⟨hx.1, hx.2.1, ?_⟩
      have := hx.2.2
      omega

/-- The negative side of TBE-OP-2956 under diamond. -/
theorem no_decision (hd : OrdinalCombinatorics.Diamond) :
    ¬ CoherentSequenceDecidingUniformUltrafilterOnOmegaOneZFC := by
  rintro ⟨J, _, _, hj, ht, U, hu, h⟩
  have hi : ¬ (univ : Set J).Countable := by
    intro hc
    have hm := le_aleph0_iff_set_countable.mpr hc
    rw [mk_univ, hj] at hm
    exact aleph0_lt_aleph_one.not_ge hm
  obtain ⟨e⟩ := Cardinal.eq.mp (hj.trans ConeSpaces.mk_ladderIndex.symm)
  obtain ⟨c, hc, hs⟩ := exists_splitting hd.some
  obtain ⟨A, ha, hx⟩ := transfer e hi (fun a ↦ le_aleph0_iff_set_countable.mp (ht a)) hc hs
  obtain ⟨X, hX, hh⟩ := h A ha
  have hn : ¬ X.Countable := fun h' ↦ aleph0_lt_aleph_one.not_ge
    ((hu _ hX).symm.le.trans (le_aleph0_iff_set_countable.mpr h'))
  exact hh.elim (hx X hn).1 (hx X hn).2

end TopologyByExample.OpenProblems.Resolved.CoherentDecisions
