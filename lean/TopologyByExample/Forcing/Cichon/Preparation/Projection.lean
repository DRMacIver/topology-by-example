/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Slaloms
public import TopologyByExample.Forcing.Cichon.Preparation.Extension

/-!
# Projection of null-set avoidance

A centered family allows a Boolean retraction fixing the old algebra. It can
fail to preserve countable joins. Consequently we project the individual bits
of the avoiding real and test one finite word at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace Preparation

variable {B C ι : Type u} [CompleteBooleanAlgebra B] [CompleteBooleanAlgebra C]

/-- A Boolean retraction with prescribed lower bounds on the images of a family. -/
theorem Fraction.retraction {e : CompleteLatticeHom B C} {b : ι → B} {c : ι → C}
    (h : Fraction e b c 1) :
    ∃ g : BoundedLatticeHom C B, (∀ w, g (e w) = w) ∧ ∀ i, b i ≤ g (c i) := by
  classical
  let X (p : Finset ι × B) := e p.2 ⊓ p.1.inf c
  let Y (p : Finset ι × B) := p.2 ⊓ p.1.inf b
  have hb : ∀ p, X p = ⊥ → Y p = ⊥ := by
    rintro ⟨s, w⟩ hs
    by_contra hne
    obtain ⟨t, hts, ht, hn⟩ := h s _ hne fun i hi => inf_le_of_right_le (Finset.inf_le hi)
    rw [one_mul] at ht
    obtain rfl := Finset.eq_of_subset_of_card_le hts ht
    apply hn
    rw [← Finset.inf_eq_iInf]
    exact bot_unique ((inf_le_inf_right _ (OrderHomClass.mono e inf_le_left)).trans hs.le)
  have hd : ∀ i j, ∃ k, X k ≤ X i ⊓ X j ∧ Y i ⊓ Y j ≤ Y k := by
    rintro ⟨s, v⟩ ⟨t, w⟩
    refine ⟨(s ∪ t, v ⊓ w), ?_, ?_⟩ <;>
      simp only [X, Y, map_inf, Finset.inf_union, inf_inf_inf_comm (e v) (e w),
        inf_inf_inf_comm v w, le_refl]
  obtain ⟨g, hg⟩ := extend_directed X Y ⟨(∅, ⊤), by simp [Y]⟩ hb hd
  have he (w : B) : w ≤ g (e w) := by simpa [X, Y] using hg (∅, w)
  refine ⟨g, fun w => le_antisymm ?_ (he w), fun i => ?_⟩
  · rw [← compl_le_compl_iff_le, ← map_compl', ← map_compl']
    exact he _
  · simpa [X, Y] using hg ({i}, ⊤)

/-- A two-valued name for a natural number, equal to zero on the given value. -/
def NatName.binary (b : B) : NatName B where
  val k := if k = 0 then b else if k = 1 then bᶜ else ⊥
  total := by
    refine top_unique ((sup_compl_eq_top (x := b)).ge.trans (sup_le ?_ ?_))
    · exact le_iSup_of_le 0 le_rfl
    · exact le_iSup_of_le 1 le_rfl
  disjoint := by
    intro i j hij
    by_cases h : i = 0
    · subst i
      simp only [↓reduceIte, Ne.symm hij]
      split
      · exact disjoint_compl_right
      · exact disjoint_bot_right
    by_cases h' : i = 1
    · subst i
      simp only [↓reduceIte, h, Ne.symm hij]
      split
      · exact disjoint_compl_left
      · exact disjoint_bot_right
    simp only [h, h', ↓reduceIte, disjoint_bot_left]

private theorem word_map (g : BoundedLatticeHom C B) {m : ℕ} (v : Fin m → C) :
    g (⨅ j, v j) = ⨅ j, g (v j) := by
  simpa only [Finset.inf_eq_iInf, Finset.mem_univ, iInf_true, Function.comp_apply]
    using map_finset_inf g Finset.univ v

private theorem hit_le_map (e : CompleteLatticeHom B C) (g : BoundedLatticeHom C B)
    (he : ∀ w, g (e w) = w) (x : RealName B) (y : RealName C) (n : ℕ) :
    hit x (fun i => NatName.binary (g ((y i).val 0))) n ≤ g (hit (mapReal e x) y n) := by
  let z (i : ℕ) := NatName.binary (g ((y i).val 0))
  have hb (i : ℕ) (b : Bool) : bitValue z i b = g (bitValue y i b) := by
    cases b <;> simp only [bitValue, z, NatName.binary, Bool.false_eq_true, ↓reduceIte,
      map_compl']
  change hit x z n ≤ _
  refine iSup_le fun k => le_trans ?_ (OrderHomClass.mono g
    (le_iSup (fun k => (mapReal e x n).val k ⊓ clopenValue y (piece n k).val) k))
  rw [map_inf, mapReal_val, he]
  refine inf_le_inf_left _ (iSup₂_le fun w hw => ?_)
  simp_rw [hb]
  rw [← word_map]
  exact OrderHomClass.mono g (le_iSup₂_of_le w hw le_rfl)

/-- A real avoiding every specified piece above the threshold projects to
one with the same avoidance in the smaller algebra. -/
theorem project_cn (e : CompleteLatticeHom B C) (b : ι → B) (c : ι → C)
    (h : Fraction e b c 1) (x : ι → RealName B) (y : RealName C) (N : ℕ)
    (hv : ∀ i, ∀ n ≥ N, c i ≤ (hit (mapReal e (x i)) y n)ᶜ) :
    ∃ z : RealName B, ∀ i, ∀ n ≥ N, b i ≤ (hit (x i) z n)ᶜ := by
  obtain ⟨g, he, hg⟩ := h.retraction
  refine ⟨fun i => NatName.binary (g ((y i).val 0)), fun i n hn => ?_⟩
  refine (hg i).trans ((OrderHomClass.mono g (hv i n hn)).trans ?_)
  rw [map_compl']
  exact compl_le_compl (hit_le_map e g he _ _ _)

end Preparation

end TopologyByExample.Forcing
