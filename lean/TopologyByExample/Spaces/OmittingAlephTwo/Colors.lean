/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmittingAlephTwo.Recursion

/-!
# Separating rows while splitting uncountable sets

Repeat a distinguishing column uncountably often for each row. Assigning finitely
many entries of each row to meet dense pattern requirements preserves separation
from any countable set of other rows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.OmittingAlephTwo

/-- A block of `ℵ₁` columns. The second index serves for repetition. -/
abbrev Tag := Idx × Idx

theorem mk_tag : #Tag ≤ ℵ₁ := mk_prod_one mk_idx.le mk_idx.le

/-- Separation of each individual member of a set from countably many others
by a single column. -/
def Separates {X : Type} (A : Set X) (L : X → Tag → Bool) : Prop :=
  ∀ x ∈ A, ∀ s ⊆ A, s.Countable → x ∉ s → ∃ t, ∀ y ∈ s, L y t ≠ L x t

private theorem separated_of_finite_changes {X : Type} {A : Set X} (e : A ↪ Idx)
    (L : X → Tag → Bool) (P : X → Finset Tag)
    (stable : ∀ (x : A) t, t ∉ P x → (L x t = true ↔ e x = t.1)) :
    Separates A L := by
  intro x hx s hs hc hn
  let D (z : X) := Prod.snd '' (P z : Set Tag)
  have hd : (⋃ z ∈ insert x s, D z).Countable :=
    (hc.insert x).biUnion fun z _ ↦ (P z).countable_toSet.image _
  obtain ⟨m, _, hm⟩ := not_subset.mp (fun h ↦ idx_uncountable (hd.mono h))
  let t : Tag := (e ⟨x, hx⟩, m)
  have hp (z) (hz : z ∈ insert x s) : t ∉ P z :=
    fun ht ↦ hm (mem_biUnion hz (show m ∈ D z from ⟨t, ht, rfl⟩))
  have hl : L x t = true := (stable ⟨x, hx⟩ t (hp _ (mem_insert _ _))).mpr rfl
  refine ⟨t, fun y hy he ↦ ?_⟩
  have hi : e ⟨y, hs hy⟩ = e ⟨x, hx⟩ :=
    (stable ⟨y, hs hy⟩ t (hp y (mem_insert_of_mem _ hy))).mp (he.trans hl)
  exact hn ((show y = x from congrArg Subtype.val (e.injective hi)) ▸ hy)

/-- Simultaneously separate points from countable sets and realise every finite pattern
uncountably often in each of at most `ℵ₁` prescribed uncountable sets. -/
theorem color_rows {X Y : Type} (A : Set X) (hA : #A ≤ ℵ₁) (S : Y → Set X)
    (hY : #Y ≤ ℵ₁) (hS : ∀ y, ¬(S y).Countable) :
    ∃ L : X → Tag → Bool, Separates A L ∧ ∀ (y : Y) (s : Finset Tag) (w : Tag → Bool),
      ¬{x | x ∈ S y ∧ ∀ t ∈ s, L x t = w t}.Countable := by
  classical
  obtain ⟨e⟩ := (Cardinal.le_def A Idx).mp (hA.trans_eq mk_idx.symm)
  let D := Y × Finset (Tag × Bool) × Idx
  have hD : #D ≤ ℵ₁ := mk_prod_one hY (mk_prod_one
    (mk_finset_one (mk_prod_one mk_tag (mk_le_aleph0.trans (aleph0_le_aleph _)))) mk_idx.le)
  obtain ⟨g, hg, hs⟩ := distinct_representatives (fun d : D ↦ S d.1) hD (fun d ↦ hS d.1)
  let P : X → Finset (Tag × Bool) := extend g (fun d ↦ d.2.1) (fun _ ↦ ∅)
  let Q (x : X) := (P x).image Prod.fst
  let L (x : X) (t : Tag) :=
    if t ∈ Q x then decide ((t, true) ∈ P x) else decide (∃ hx : x ∈ A, e ⟨x, hx⟩ = t.1)
  refine ⟨L, separated_of_finite_changes e L Q ?_, fun y s w hc ↦ ?_⟩
  · intro x t ht
    simp [L, ht, x.property]
  · let W := s.image fun t ↦ (t, w t)
    let u (i : Idx) := g (y, W, i)
    have hu : Injective u := fun i j h ↦ (Prod.mk.inj (Prod.mk.inj (hg h)).2).2
    apply idx_uncountable
    apply (hc.preimage hu).mono
    intro i _
    refine ⟨hs (y, W, i), fun t ht ↦ ?_⟩
    have hp : P (u i) = W := hg.extend_apply _ _ (y, W, i)
    have hq : t ∈ Q (u i) := by
      unfold Q
      rw [hp]
      exact Finset.mem_image.mpr ⟨(t, w t), Finset.mem_image_of_mem _ ht, rfl⟩
    have hw : (t, true) ∈ W ↔ w t = true := by
      unfold W
      rw [Finset.mem_image]
      constructor
      · rintro ⟨u, _, he⟩
        obtain ⟨rfl, h⟩ := Prod.mk.inj he
        exact h
      · exact fun h ↦ ⟨t, ht, Prod.ext rfl h⟩
    simp [L, hq, hp, hw]

end TopologyByExample.OmittingAlephTwo
