/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitSetup
public import TopologyByExample.Forcing.PPoint.LimitTransition

/-!
# Tracking one branch along the master conditions

The same comparison works for P-points and for hitting sets. Only
the cofinality of the stages and the coherence of the labels matter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {θ N k₀ w v a γ : ZFSet.{u}} {q F : ℕ → ZFSet.{u}}

open Setup

/-- An increasing sequence of stages covering all coordinates in the submodel. -/
structure PrefixSequence (S : CSIterSpec M κ) {β : ZFSet.{u}} (hβ : β ∈ insert κ κ)
    (θ N w : ZFSet.{u}) : Prop where
  model : Model M.carrier θ N
  index : ∀ i, stage w i ∈ insert κ κ
  sub : ∀ i, stage w i ⊆ β
  grow : ∀ i, stage w i ⊆ stage w (i+1)
  cof : ∀ γ ∈ N, γ ∈ β → ∃ i, γ ∈ stage w i

theorem PrefixSequence.mono (H : PrefixSequence S hβ θ N w)
    {i j : ℕ} (hij : i ≤ j) : stage w i ⊆ stage w j := by
  induction hij with
  | refl => exact fun _ h ↦ h
  | @step j _ ih => exact fun _ h ↦ H.grow j (ih h)

/-- A single condition with coherent labelled prefixes. The additional
requirements on the labels in `Valid` can be vacuous. -/
structure Labelled (H : PrefixSequence S hβ θ N w) (D B p r : ZFSet.{u})
    (q F : ℕ → ZFSet.{u}) : Prop where
  mem : r ∈ (P S hβ).P
  res : ∀ i, restrict r (stage w i) = q i
  internal : ∀ i, F i ∈ M.carrier
  valid : ∀ i, Valid (P S hβ) D B N p (stage w i) (zfNat i) (q i) (F i)
  step : ∀ i, Progress (P S hβ) (stage w i) (stage w (i + 1)) (q i) (F i) (q (i + 1)) (F (i + 1))

namespace Labelled

variable {H : PrefixSequence S hβ θ N w} (L : Labelled H D B p r q F)

include L

theorem prefix_mem (i : ℕ) : q i ∈ (P S (H.index i)).P := by
  rw [← L.res]
  exact res_mem _ L.mem

theorem restrict_le (hv : (P S hβ).Le v r) (i : ℕ) :
    (P S (H.index i)).Le (restrict v (stage w i)) (q i) := by
  rw [← L.res]
  exact csIter_le_restrict S _ hβ hv

/-- The given label is still refined on a dense set of prefixes at j. -/
def Tracks (H : PrefixSequence S hβ θ N w) (F : ℕ → ZFSet.{u}) (v s : ZFSet.{u})
    (j : ℕ) : Prop :=
  ∀ x, (P S (H.index j)).Le x (restrict v (stage w j)) →
    ∃ a, (P S (H.index j)).Le a x ∧ ∃ b, (P S hβ).Le b s ∧ ZFSet.pair a b ∈ F j

theorem start_track (i : ℕ) (hv : (P S hβ).Le v r) (ha : a ∈ (P S (H.index i)).P)
    (hva : (P S hβ).Le v a) (hs : s ∈ (P S hβ).P) (has : ZFSet.pair a s ∈ F i) :
    Tracks H F v s i := by
  intro x hx
  have he := hx.trans (L.restrict_le hv i)
  obtain ⟨t, ht, b, hb, htb⟩ :=
    (dense_iff (H.index i) (H.sub i) (L.prefix_mem i)).mp (L.valid i).dense _ he
  have hta := lift_le hβ (H.sub i) (ht.trans (hx.trans (proj_le _ hva ha)))
  have hbs := (L.valid i).agree t hta.mem_left b hb htb a hva.mem_right s hs has
    (ForcingPoset.Compat.of_le hta)
  subst b
  exact ⟨t, ht, s, (P S hβ).le_refl _ hs, htb⟩

/-- Densely already at stage j, a continuation for j+1 is fixed and
refines the original label. -/
theorem seal_dense (j : ℕ) (hv : (P S hβ).Le v r) (ht : Tracks H F v s j) :
    ∀ x, (P S (H.index j)).Le x (restrict v (stage w j)) →
      ∃ t, (P S (H.index j)).Le t x ∧ ∃ b ∈ (P S hβ).P, (P S hβ).Le b s ∧
        Seal (P S hβ) (stage w (j+1)) (q (j+1)) (F (j+1)) t b := by
  intro x hx
  obtain ⟨t, htx, a, ha, c, hc, b, hb, hta, -, hac, hbc, hseal⟩ :=
    (dense_iff (H.index j) (H.sub j) (L.prefix_mem j)).mp (L.step j) _
      (hx.trans (L.restrict_le hv j))
  obtain ⟨u, hut, d, hd, hud⟩ := ht t (htx.trans hx)
  have hua := (lift_le hβ (H.sub j) hut).trans hta
  have hdc := (L.valid j).agree u hua.mem_left d hd.mem_left hud a ha c hc hac
    (ForcingPoset.Compat.of_le hua)
  subst d
  exact ⟨t, htx, b, hb, hbc.trans hd, hseal⟩

theorem next_track (j : ℕ) (hv : (P S hβ).Le v r) (ht : Tracks H F v s j) :
    Tracks H F v s (j+1) := by
  intro x hx
  have hxk := csIter_le_restrict S (H.index j) (H.index (j+1)) hx
  rw [restrict_restrict_of_subset (H.grow j)] at hxk
  obtain ⟨t, htx, b, -, hbs, hseal⟩ := L.seal_dense j hv ht _ hxk
  obtain ⟨w, -, hw, hwt⟩ := csIterConcat_props S (H.index j) (H.index (j+1)) (H.grow j)
    htx.mem_left hx.mem_left htx
  have hwq := hw.trans (hx.trans (L.restrict_le hv (j+1)))
  have hwb := lift_le hβ (H.sub (j+1)) hwq
  exact ⟨_, hw, b, hbs, hseal _ hwb.mem_left (res_self w).symm hwb
    (lift_le hβ (H.sub (j+1)) hwt)⟩

theorem seal_in_generic (j : ℕ) (hv : (P S hβ).Le v r) (ht : Tracks H F v s j)
    (hg : γ ∈ insert κ κ) (hsub : stage w j ⊆ γ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (P S hg) G) (hvg : restrict v γ ∈ G) :
    ∃ t ∈ G, t ∈ (P S (H.index j)).P ∧ ∃ b, (P S hβ).Le b s ∧
      Seal (P S hβ) (stage w (j+1)) (q (j+1)) (F (j+1)) t b := by
  have hp := csIter_generic_restrict S (H.index j) hg hsub hG
  have hvk := csIter_le_restrict_self S (H.index j) hg hsub (hG.subset hvg)
  rw [restrict_restrict_of_subset hsub] at hvk
  have hg' := hG.upward hvg hvk.mem_right hvk
  let R (t) := ∃ b ∈ (P S hβ).P, (P S hβ).Le b s ∧
    Seal (P S hβ) (stage w (j+1)) (q (j+1)) (F (j+1)) t b
  have hvj := res_mem (H.index j) hv.mem_left
  obtain ⟨_, _, _, hs, -⟩ := ht _ ((P S (H.index j)).le_refl _ hvj)
  have hm := M.model.trans
  have hq := hm (P S (H.index (j+1))).P_mem (L.prefix_mem (j+1))
  have hdef := (((def_seal (P S hβ)).spec (csIter_mem_M S (H.index (j+1)))).spec hq).spec
    (L.internal (j+1))
  have hd : Definable1 M.carrier R := DefinablePred.bex_const hm (P S hβ).P_mem
    ((((P S hβ).delta0_le 1 0).spec (hm (P S hβ).P_mem hs.mem_right)).toDefinable.and
      (hdef.reindex (fun | 0 => 1 | _ => 0)))
  obtain ⟨t, ⟨ht, htg⟩, ⟨b, _, hbs, hh⟩, -⟩ :=
    hp.meets_definable_denseBelow (p := restrict v (stage w j)) ⟨hvj, hg'⟩ hd fun x _ hx ↦ by
      obtain ⟨u, hu, he⟩ := L.seal_dense j hv ht x hx
      exact ⟨u, hu.mem_left, hu, he⟩
  exact ⟨t, htg, ht, b, hbs, hh⟩

end Labelled

end TopologyByExample.Forcing.PPointLimit
