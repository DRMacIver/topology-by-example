/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Basic
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Closed binary levels and designated perfect sets

At each countable ordinal the level is a closed set of binary words of that length.
All restrictions are onto. A pair consisting of a rank and a perfect subset of the
level at that rank describes a closed subset of the inverse limit by taking all lifts.
For each perfect set on a level the table supplies a designated set carried by every
closed subset of the limit projecting onto the given set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel FarRelationRows

/-- The full lift to level `b` of the set specified by `j`. -/
def lift (H b j : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ x ∩ fst j ∈ snd j) (apply H b)

/-- The basic clopen set contains the whole fibre over `t`. -/
def Covers (H a b t U : ZFSet.{u}) : Prop :=
  ∀ x ∈ apply H b, x ∩ a = t → Hits x U

/-- The basic clopen set meets the fibre over `t`. -/
def Touches (H a b t U : ZFSet.{u}) : Prop :=
  ∃ x ∈ apply H b, x ∩ a = t ∧ Hits x U

/-- Closed levels and codes for the designated perfect subsets. -/
structure System (V : Set ZFSet.{u}) [TransitiveModel V] (H J : ZFSet.{u}) : Prop where
  /-- The levels belong to the model. -/
  mem : H ∈ V
  /-- A point at level `a` is coded by a subset of `a`. -/
  subset : ∀ a ∈ aleph1In V, ∀ x ∈ apply H a, x ⊆ a
  /-- The root. -/
  zero : ∅ ∈ apply H ∅
  /-- Each level is closed. -/
  closed : ∀ a ∈ aleph1In V, Closed V a (apply H a)
  /-- Restriction to earlier levels. -/
  down : ∀ a ∈ aleph1In V, ∀ b ∈ aleph1In V, a ⊆ b → ∀ x ∈ apply H b, x ∩ a ∈ apply H a
  /-- Every word extends. -/
  onto : ∀ a ∈ aleph1In V, ∀ b ∈ aleph1In V, a ⊆ b → ∀ x ∈ apply H a,
    ∃ y ∈ apply H b, y ∩ a = x
  /-- Every word eventually has two distinct extensions. -/
  split : ∀ a ∈ aleph1In V, ∀ x ∈ apply H a, ∃ b ∈ aleph1In V, a ⊆ b ∧
    ∃ y ∈ apply H b, ∃ z ∈ apply H b, y ∩ a = x ∧ z ∩ a = x ∧ y ≠ z
  /-- The register of perfect sets. -/
  reg : J ∈ V
  /-- The format of its entries. -/
  plate : ∀ j ∈ J, j = ZFSet.pair (fst j) (snd j) ∧ fst j ∈ aleph1In V ∧
    snd j ⊆ apply H (fst j) ∧ Perfect V (fst j) (snd j)
  /-- Each rank is used at most once. -/
  unique : ∀ i ∈ J, ∀ j ∈ J, fst i = fst j → i = j
  /-- The preimages are also perfect. -/
  lifted : ∀ j ∈ J, ∀ b ∈ aleph1In V, fst j ⊆ b → Perfect V b (lift H b j)
  /-- For each perfect set on a level there is an entry whose preimage lies in
  every closed set projecting onto that perfect set. -/
  register : ∀ a ∈ aleph1In V, ∀ F ∈ V, F ⊆ apply H a → Perfect V a F →
    ∃ j ∈ J, a ⊆ fst j ∧ ∀ b ∈ aleph1In V, fst j ⊆ b →
      ∀ U ∈ basic V b, (∃ x ∈ lift H b j, Hits x U) → ∃ t ∈ F, Covers H a b t U

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a b H J j t x U : ZFSet.{u}}

theorem System.level (h : System V H J) {a} (ha : a ∈ aleph1In V) : apply H a ∈ V :=
  apply_mem h.mem (trans aleph1In_mem ha)

theorem mem_lift : x ∈ lift H b j ↔ x ∈ apply H b ∧ x ∩ fst j ∈ snd j := ZFSet.mem_sep

theorem lift_mem (hH : H ∈ V) (hb : b ∈ V) (hj : j ∈ V) : lift H b j ∈ V := by
  have h₁ := fst_mem hj
  have h₂ := snd_mem hj
  exact sep_mem_of_definable (by zfdef) (apply_mem hH hb)

theorem defTerm_lift {h b i : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hh : DefTerm V h)
    (hb : DefTerm V b) (hi : DefTerm V i) : DefTerm V fun ρ ↦ lift (h ρ) (b ρ) (i ρ) := by
  refine .of_mem (fun ρ hρ ↦ lift_mem (hh.mem ρ hρ) (hb.mem ρ hρ) (hi.mem ρ hρ)) ?_
  simp only [mem_lift]
  exact .and (.mem' (.var 0) (.apply hh.shift hb.shift))
    (.mem' (.inter (.var 0) (defTerm_fst hi.shift)) (defTerm_snd hi.shift))

theorem definable_covers (hH : H ∈ V) (ha : a ∈ V) (hb : b ∈ V) :
    Definable2 V (Covers H a b) := by
  have := apply_mem hH hb
  unfold Covers
  zfdef [definable_hits]

theorem definable_touches (hH : H ∈ V) (ha : a ∈ V) (hb : b ∈ V) :
    Definable2 V (Touches H a b) := by
  have := apply_mem hH hb
  unfold Touches
  zfdef [definable_hits]

theorem Covers.at_level (h : Covers H a b t U) (hx : x ∈ apply H b) (he : x ∩ a = t) :
    Hits x U := h x hx he

theorem Covers.mono (hs : System V H J) {c} (hb : b ∈ aleph1In V) (hc : c ∈ aleph1In V)
    (hab : a ⊆ b) (hbc : b ⊆ c) (hU : U ∈ basic V b) (h : Covers H a b t U) :
    Covers H a c t U := by
  intro y hy he
  apply (inter_hits (basic_support (trans aleph1In_mem hb) hU)).mp
  exact h _ (hs.down b hb c hc hbc y hy) ((cut_cut hab).trans he)

end TopologyByExample.Forcing.SplittingLimit
