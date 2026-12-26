/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Order

/-!
# Activating a promise below a pattern condition

Interpreting the empty tuple as a free choice makes activation
conditional. On the designated region all entries still come from
the original promise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- Add the empty tuple at every level off the designated region. -/
def activate (P : ForcingPoset V) (p Z : ZFSet.{u}) :=
  Z ∪ ZFSet.pairSep (fun q _ ↦ ¬ P.Compat q p) P.P (ZFSet.prod (aleph1In V) {∅})

/-- The possible tuples after activation. -/
theorem gives_activate :
    Gives (activate P p Z) q α t ↔ Gives Z q α t ∨
      q ∈ P.P ∧ α ∈ aleph1In V ∧ t = ∅ ∧ ¬ P.Compat q p := by
  rw [Gives, At, activate, ZFSet.mem_union, pair_mem_sep, ZFSet.pair_mem_prod,
    ZFSet.mem_singleton, and_assoc]
  rfl

/-- Conditional activation preserves the code properties. -/
theorem activate_code (h : Code P (space V) Z) (hp : p ∈ P.P) :
    Code P (space V) (activate P p Z) := by
  have hv := P.P_mem
  have hp' := trans hv hp
  have hd : Definable2 V fun q _ ↦ ¬ P.Compat q p := by
    unfold ForcingPoset.Compat
    zfdef [definable_le P]
  refine ⟨union_mem h.mem (pairSep_mem hd hv
    (prod_mem aleph1In_mem (singleton_mem (empty_mem _)))), fun z hz ↦ ?_,
    fun q r t hrq he ↦ ?_⟩
  · rcases ZFSet.mem_union.mp hz with he | he
    · exact h.sub he
    obtain ⟨q, hq, u, hu, rfl, -⟩ := ZFSet.mem_pairSep.mp he
    obtain ⟨α, hα, t, ht, rfl⟩ := ZFSet.mem_prod.mp hu
    obtain rfl := ZFSet.mem_singleton.mp ht
    exact ZFSet.pair_mem_prod.mpr ⟨hq, ZFSet.pair_mem_prod.mpr ⟨hα, empty_mem_fins⟩⟩
  rcases ZFSet.mem_union.mp he with he | he
  · exact ZFSet.mem_union.mpr (.inl (h.down hrq he))
  obtain ⟨-, ht, hh⟩ := pair_mem_sep.mp he
  exact ZFSet.mem_union.mpr (.inr (pair_mem_sep.mpr ⟨hrq.mem_left, ht,
    fun ⟨u, hu, hur, hup⟩ ↦ hh ⟨_, hu, hur.trans hrq, hup⟩⟩))

/-- The added entries are pruned by using the empty tuple again. -/
theorem Promise.activate (h : Promise P A Z) (hp : p ∈ P.P) :
    Promise P A (CaptureMarks.activate P p Z) := by
  obtain ⟨r, hr, hw, ha⟩ := h.roots
  refine ⟨activate_code h.toCode hp, ⟨r, hr, hw, fun q hq α hα s hs he ↦ ?_⟩,
    fun q hq α hα s hs he ↦ ?_, fun q hq α hα s hs he β hβ hle ↦ ?_⟩
  · rcases gives_activate.mp he with he | ⟨-, -, rfl, -⟩
    · exact ha _ hq _ hα _ hs he
    exact fun _ hc ↦ (ZFSet.notMem_empty _ hc).elim
  · rcases gives_activate.mp he with he | ⟨-, -, rfl, -⟩
    · exact h.height he
    exact fun _ hc ↦ (ZFSet.notMem_empty _ hc).elim
  rcases gives_activate.mp he with he | ⟨-, -, rfl, hn⟩
  · obtain ⟨u, hu, huq, t, ht, ht', hts⟩ := h.prune _ hq _ hα _ hs he _ hβ hle
    exact ⟨_, hu, huq, _, ht, gives_activate.mpr (.inl ht'), hts⟩
  exact ⟨q, hq, .refl hq, ∅, empty_mem_fins, gives_activate.mpr (.inr ⟨hq, hβ, rfl, hn⟩),
    fun _ hc ↦ (ZFSet.notMem_empty _ hc).elim⟩

/-- A free tuple witnessed by a single condition suffices to reserve
room for the activated promise. -/
theorem room_activate (h : Promise P A Z) (he : Gives Z p α s) (hf : Free s a) :
    Room P (activate P p Z) a α := by
  obtain ⟨hp, hα, hs⟩ := h.parts he
  intro q hq
  by_cases hh : P.Compat q p
  · obtain ⟨r, hr, hrq, hrp⟩ := hh
    exact ⟨_, hr, hrq, _, hs, gives_activate.mpr (.inl (h.down hrp he)), hf⟩
  exact ⟨_, hq, .refl hq, _, empty_mem_fins, gives_activate.mpr (.inr ⟨hq, hα, rfl, hh⟩),
    fun _ hc ↦ (ZFSet.notMem_empty _ hc).elim⟩

end TopologyByExample.Forcing.CaptureMarks
