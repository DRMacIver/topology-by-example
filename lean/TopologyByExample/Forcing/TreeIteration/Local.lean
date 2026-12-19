/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.LocalStep
import Mathlib.Logic.Equiv.Fin.Basic

/-!
# Finite localization in the countable support tree iteration

If finitely many internal colour classes together are predense below a condition,
one can keep the prescribed level on finitely many active coordinates and reduce
the list of colours to a bounded length. The bound depends only on the level
and the number of protected coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable [TreeIteration.{u}]

open TreeIterLocal

/-- Finite localization with simultaneous level-n protection on a finite set
of active coordinates. -/
theorem treeIter_keep_predense (M : CTM.{u}) {β p : ZFSet.{u}}
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hp : p ∈ (csIterPoset M (TreeIteration.spec M) hβ).P)
    (n : ℕ) (F : Finset ZFSet.{u}) (hF : ∀ ξ ∈ F, ξ ∈ dom p)
    {ι : Type} [Finite ι] (D : ι → ZFSet.{u}) (hD : ∀ i, D i ∈ M.carrier)
    (hd : IsPredenseBelow (csIterPoset M (TreeIteration.spec M) hβ) (colours D) p) :
    ∃ q, (csIterPoset M (TreeIteration.spec M) hβ).Le q p ∧
      (∀ ξ (hξ : ξ ∈ aleph2In M.carrier), ξ ∈ F → TreeIterKeep M hξ (zfNat n) q p) ∧
      ∃ f : Fin ((TreeIteration.width.{u} n) ^ F.card) → ι,
        IsPredenseBelow (csIterPoset M (TreeIteration.spec M) hβ) (colours (D ∘ f)) q := by
  classical
  let S := TreeIteration.spec M
  let P := csIterPoset M S hβ
  let L := TreeIteration.width.{u} n
  induction F using Finset.strongInductionOn generalizing p with
  | _ F ih =>
    rcases F.eq_empty_or_nonempty with rfl | hne
    · obtain ⟨a, ha, q, -, hqp, hqa⟩ := hd p (.refl hp)
      obtain ⟨i, hi⟩ := mem_colours.mp ha
      rw [Finset.card_empty, pow_zero]
      exact ⟨q, hqp, by simp, fun _ ↦ i, fun v hv ↦
        ⟨a, mem_colours.mpr ⟨0, hi⟩, .of_le (hv.trans hqa)⟩⟩
    let X : Set Ordinal.{u} := {r | ∃ ξ ∈ F, ξ.rank = r}
    have hx : X.Nonempty := by
      obtain ⟨ξ, hξ⟩ := hne
      exact ⟨ξ.rank, ξ, hξ, rfl⟩
    obtain ⟨ξ, hξF, hmin⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) X hx
    have hdξ := hF _ hξF
    have hξβ := ((mem_csIterP S hβ).mp hp).2.2.1 hdξ
    have hξ := csIter_subset_kappa S hβ hξβ
    let δ := insert ξ ξ
    have hδ := succ_mem M hξ
    have hδβ : δ ⊆ β := by
      intro η hη
      rcases ZFSet.mem_insert_iff.mp hη with rfl | h
      · exact hξβ
      exact (csIter_isOrdinal S hβ).isTransitive _ hξβ h
    let E := F.erase ξ
    have hE : ∀ η ∈ E, η ∈ dom p ∧ η ∉ δ := by
      intro η hη
      obtain ⟨hne, h⟩ := Finset.mem_erase.mp hη
      refine ⟨hF η h, fun h' ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp h' with he | he
      · exact hne he
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) X
        ⟨η, h, rfl⟩ (hmin ▸ ZFSet.rank_lt_of_mem he)
    let H (b : Fin (L ^ E.card) → ι) := colours (D ∘ b)
    have hH (b) : H b ∈ M.carrier := colours_mem fun i ↦ hD (b i)
    have hdense : (succPoset M hξ).IsDenseBelow (restrict p δ)
        (colours fun b ↦ branches M hβ hδ n E p (H b)) := by
      intro r hr hrp
      obtain ⟨hu, hur, hup, -⟩ := csIterConcat_props S hδ hβ hδβ hr hp hrp
      have hdom := ((csIterPoset_le_iff S hβ).mp hup).2.2.1
      obtain ⟨v, hv, hk, b, hb⟩ := ih E (Finset.erase_ssubset hξF) hu
        (fun η h ↦ hdom (hE η h).1) (fun z hz ↦ hd z (hz.trans hup))
      have hle := csIter_le_restrict S hδ hβ hv
      rw [hur] at hle
      have hk' : Protected M hβ n E p v := by
        refine ⟨hv.trans hup, fun η hη hηE G hG hg ↦ ?_⟩
        have h := hk η hη hηE G hG hg
        rw [concat_apply ((mem_csIterP S hβ).mp hp).2.1 ((mem_csIterP S hβ).mp hu).2.1
          (hE η hηE).1 (hE η hηE).2] at h
        exact h
      refine ⟨_, mem_colours.mpr ⟨b, ?_⟩, hle⟩
      unfold branches
      exact ZFSet.mem_sep.mpr ⟨hle.mem_left, v, hv.mem_left, rfl, hk', hb⟩
    obtain ⟨q, hq, hkeep, f, hf⟩ := step (hξ := hξ) hp hdξ n E hE H hH hdense
    refine ⟨q, hq.1, ?_, ?_⟩
    · intro η hη hmem
      by_cases he : η = ξ
      · subst η
        exact hkeep
      exact hq.2 η hη (Finset.mem_erase.mpr ⟨he, hmem⟩)
    rw [← Finset.card_erase_add_one hξF, pow_succ]
    let e : Fin (L ^ E.card) × Fin L ≃ Fin (L ^ E.card * L) := finProdFinEquiv
    let g (i) := f (e.symm i).2 (e.symm i).1
    refine ⟨g, fun v hv ↦ ?_⟩
    obtain ⟨a, ha, hva⟩ := hf v hv
    obtain ⟨j, hj⟩ := mem_colours.mp ha
    obtain ⟨k, hk⟩ := mem_colours.mp (show a ∈ colours (D ∘ f j) from hj)
    refine ⟨a, mem_colours.mpr ⟨e (k, j), ?_⟩, hva⟩
    simpa only [Function.comp_apply, g, Equiv.symm_apply_apply] using hk

end TopologyByExample.Forcing
