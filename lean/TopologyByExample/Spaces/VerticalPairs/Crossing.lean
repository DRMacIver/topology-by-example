/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalPairs.Pins
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Data.Set.Card
import Mathlib.Tactic.Linarith

/-!
# A diagonal obstruction to connected selections

If a connected selection misses a continuous graph in some open strip,
its sign relative to the graph cannot switch from negative on a whole
vertical to positive on another vertical in that strip. A diagonal choice
of graph and the two kinds of test verticals enforce just such a switch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.VerticalPairs

private theorem crossing {C : Set (ℝ × ℝ)} (hc : IsPreconnected C)
    {g : ℝ → ℝ} (hg : Continuous g) {a b : ℝ} (hab : a < b)
    (ha : a ∈ Prod.fst '' C) (hb : b ∈ Prod.fst '' C)
    (h₁ : ∀ p ∈ C, p.1 = a → p.2 < g p.1)
    (h₂ : ∀ p ∈ C, p.1 = b → g p.1 < p.2) :
    ∃ p ∈ C, p.1 ∈ Ioo a b ∧ p.2 = g p.1 := by
  by_contra hn
  let L := {p : ℝ × ℝ | p.1 < a} ∪ {p | p.1 < b ∧ p.2 < g p.1}
  let R := {p : ℝ × ℝ | b < p.1} ∪ {p | a < p.1 ∧ g p.1 < p.2}
  have hl : IsOpen L := (isOpen_lt continuous_fst continuous_const).union
    ((isOpen_lt continuous_fst continuous_const).inter
      (isOpen_lt continuous_snd (hg.comp continuous_fst)))
  have hr : IsOpen R := (isOpen_lt continuous_const continuous_fst).union
    ((isOpen_lt continuous_const continuous_fst).inter
      (isOpen_lt (hg.comp continuous_fst) continuous_snd))
  have hs : C ⊆ L ∪ R := by
    intro p hp
    rcases lt_trichotomy p.1 a with h | h | h
    · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr ⟨h.trans_lt hab, h₁ p hp h⟩)
    rcases lt_trichotomy p.1 b with h' | h' | h'
    · rcases lt_trichotomy p.2 (g p.1) with hl' | he | hr'
      · exact Or.inl (Or.inr ⟨h', hl'⟩)
      · exact (hn ⟨p, hp, ⟨h, h'⟩, he⟩).elim
      exact Or.inr (Or.inr ⟨h, hr'⟩)
    · exact Or.inr (Or.inr ⟨h, h₂ p hp h'⟩)
    exact Or.inr (Or.inl h')
  obtain ⟨p, hp, hp'⟩ := ha
  obtain ⟨q, hq, hq'⟩ := hb
  obtain ⟨x, _, hxl, hxr⟩ := hc L R hl hr hs
    ⟨p, hp, Or.inr ⟨hp'.trans_lt hab, h₁ _ hp hp'⟩⟩
    ⟨q, hq, Or.inr ⟨hab.trans_eq hq'.symm, h₂ _ hq hq'⟩⟩
  rcases hxl with h | ⟨h, h'⟩ <;> rcases hxr with k | ⟨k, k'⟩
  · exact (h.trans hab).asymm k
  · exact h.asymm k
  · exact h.asymm k
  exact h'.asymm k'

namespace Layout

variable (M : Layout)

theorem no_selection {C S : Set (ℝ × ℝ)} (hc : IsConnected C) (hne : C.Nontrivial)
    (hr : ∀ m, ∀ p ∈ C, p.1 = M.pos m → ∃ b, p.2 = M.value m b)
    (hp : ∀ p ∈ C, 0 ≤ p.2 → p ∈ M.pins ∨ p ∈ S)
    (hs : ∀ t, {p ∈ S | p.2 = M.height t p.1}.Subsingleton) :
    ¬InjOn Prod.fst C := by
  intro hi
  obtain ⟨t, ht⟩ := M.diagonal hi
  obtain ⟨u, hu, v, hv, huv⟩ := (hne.image_of_injOn hi).exists_lt
  have hc' : Icc u v ⊆ Prod.fst '' C :=
    (hc.2.image _ continuous_fst.continuousOn).ordConnected.out hu hv
  let E := Prod.fst '' {p ∈ S | p.2 = M.height t p.1}
  have he : E.Finite := (hs t).finite.image _
  obtain ⟨x, hx, hx'⟩ := (Ioo_infinite huv).exists_notMem_finite he
  obtain ⟨l, r, hlr, hsub⟩ :=
    (isOpen_Ioo.sdiff he.isClosed).exists_Ioo_subset ⟨x, hx, hx'⟩
  obtain ⟨z, hz, hz'⟩ := exists_between hlr
  obtain ⟨n, hn⟩ := M.full _ isOpen_Ioo (nonempty_Ioo.mpr hz)
  obtain ⟨k, hk⟩ := M.full _ isOpen_Ioo (nonempty_Ioo.mpr hz')
  have ha := hn (.inr (n, false)) rfl
  have hb := hk (.inr (k, true)) rfl
  have ha' := hc' (Ioo_subset_Icc_self
    (hsub (show M.pos (.inr (n, false)) ∈ Ioo l r from ⟨ha.1, ha.2.trans hz'⟩)).1)
  have hb' := hc' (Ioo_subset_Icc_self
    (hsub (show M.pos (.inr (k, true)) ∈ Ioo l r from ⟨hz.trans hb.1, hb.2⟩)).1)
  have hcros := crossing hc.2 (M.continuous t) (ha.2.trans hb.1) ha' hb'
  have h₁ : ∀ p ∈ C, p.1 = M.pos (.inr (n, false)) → p.2 < M.height t p.1 := by
    intro p h h'
    obtain ⟨b, he'⟩ := hr _ p h h'
    cases b <;> simp only [value, Bool.false_eq_true, ite_false, ite_true] at he' <;>
      linarith [(M.unit t p.1).1]
  have h₂ : ∀ p ∈ C, p.1 = M.pos (.inr (k, true)) → M.height t p.1 < p.2 := by
    intro p h h'
    obtain ⟨b, he'⟩ := hr _ p h h'
    cases b <;> simp only [value, Bool.false_eq_true, ite_false, ite_true] at he' <;>
      linarith [(M.unit t p.1).2]
  obtain ⟨p, hpc, hpx, hpy⟩ := hcros h₁ h₂
  rcases hp p hpc ((M.unit t p.1).1.trans_eq hpy.symm) with hpin | hps
  · exact ht p ⟨hpc, hpin⟩ hpy
  exact (hsub ⟨ha.1.trans hpx.1, hpx.2.trans hb.2⟩).2 ⟨p, ⟨hps, hpy⟩, rfl⟩

end Layout

end TopologyByExample.VerticalPairs
