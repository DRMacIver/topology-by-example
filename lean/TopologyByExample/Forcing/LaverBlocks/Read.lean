/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Ranks
import TopologyByExample.Forcing.Definability.Choice

/-!
# Reading a family of blocks with unbounded minima

If the stem had no label beyond some bound, a subtree with the same stem would
have no such labels anywhere above it. This contradicts the availability of a
pure decision somewhere in each subtree. To justify the pruning we first take
a root of labels at the children, then bound the ranks of countably many witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel Hechler

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T D U R t b α s m : ZFSet.{u}}

/-- One child approximates a label through a specified bound. -/
def Move (w T D R t b n β : ZFSet.{u}) : Prop :=
  ∃ k ∈ w, n ∈ k ∧ ∃ v ∈ T, Edge w t k v ∧
    ∃ a ∈ D, b ⊆ a ∧ (∀ i ∈ a, i ∉ b → n ∈ i) ∧ Mark R v a β

open PureDelta0 in
theorem move_formula (w T D R t b n β : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      Move (ρ w) (ρ T) (ρ D) (ρ R) (ρ t) (ρ b) (ρ n) (ρ β) :=
  bex w <| (mem (n + 1) 0).and <| bex (T + 1) <|
    (pureDelta0_isSnoc (w + 2) (t + 2) 1 0).and <| bex (D + 2) <|
      (subset (b + 3) 0).and <| (ball 0 ((mem 0 (b + 4)).not.imp (mem (n + 4) 0))).and
        (tripleMem 1 0 (β + 3) (R + 3))

/-- A label above a given bound. Empty labels are allowed here. -/
def Above (D O R t m : ZFSet.{u}) : Prop :=
  ∃ a ∈ D, (∀ i ∈ a, m ∈ i) ∧ ∃ β ∈ O, Mark R t a β

open PureDelta0 in
theorem above_formula (D O R t m : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Above (ρ D) (ρ O) (ρ R) (ρ t) (ρ m) :=
  bex D <| (ball 0 (mem (m + 2) 0)).and <|
    bex (O + 1) (tripleMem (t + 2) 1 0 (R + 2))

/-- Unboundedly many approximations suffice to give a countable rank. -/
private theorem ranked (hT : T ∈ V) (hD : D ∈ V) (hR : R ∈ V) (ht : t ∈ T)
    (hb : b ∈ D) (h : ∀ n ∈ ZFSet.omega, ∃ β ∈ aleph1In V, Move ZFSet.omega T D R t b n β) :
    ∃ α ∈ aleph1In V, Step ZFSet.omega T D U R t b α := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hp : Definable2 V (Move ZFSet.omega T D R t b) :=
    (move_formula 2 3 4 5 6 7 0 1).toDefinable2 [ZFSet.omega, T, D, R, t, b] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
      all_goals first | assumption | exact trans hT ht | exact trans hD hb)
  obtain ⟨F, hf, hwf, hc⟩ := exists_selector_of_definable hw aleph1In_mem hp h
  obtain ⟨α, hα, hu⟩ := isRegularCardinalIn_aleph1In.2.2 _
    omega_mem_aleph1In F hf hwf
  refine ⟨α, hα, .inr fun n hn ↦ ?_⟩
  obtain ⟨k, hk, hnk, v, hv, he, a, ha, hba, hi, hr⟩ := hc _ hn
  exact ⟨k, hk, hnk, v, hv, he, a, ha, hba, hi, _, hu n hn, hr⟩

/-- If a node cannot be labelled beyond the bound, arbitrarily late children
cannot be labelled beyond the bound either. -/
private theorem prune_step (hT : IsLaverTree V T) (h : Blocks D) (hD : D ∈ V) (hR : R ∈ V)
    (hc : ∀ t ∈ T, ∀ b ∈ D, ∀ α ∈ aleph1In V,
      Step ZFSet.omega T D U R t b α → Mark R t b α)
    (hs : IsLaverStem T s) (ht : t ∈ T) (hst : s ⊆ t)
    (hn : ¬ Above D (aleph1In V) R t m) :
    Often fun k ↦ snoc t k ∈ T ∧ ¬ Above D (aleph1In V) R (snoc t k) m := by
  by_contra hnot
  obtain ⟨c, hcw, hf⟩ := not_often hnot
  let P (k a : ZFSet.{u}) := snoc t k ∈ T ∧ (∀ i ∈ a, m ∈ i) ∧
    ∃ β ∈ aleph1In V, Mark R (snoc t k) a β
  have hu : Often fun k ↦ ∃ b ∈ D, P k b := by
    intro n hn'
    obtain ⟨k, hk, hnk, hv⟩ := hs.2.2 t ht hst _ (union_mem_omega hn' hcw)
    have hv' : Above D (aleph1In V) R (snoc t k) m := by
      by_contra ha
      have hck := mem_of_subset_of_mem hcw hk
        (fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)) hnk
      exact ZFSet.mem_irrefl k ((isOrdinal_omega.mem hk).isTransitive.mem_trans
        (hf k hk ⟨hv, ha⟩) hck)
    obtain ⟨a, ha, hh, he⟩ := hv'
    exact ⟨k, hk, mem_of_subset_of_mem hn' hk (fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)) hnk,
      a, ha, hv, hh, he⟩
  obtain ⟨b, hb, hr⟩ := h.root hu
  obtain ⟨_, -, -, _, -, ⟨-, hm, -⟩, hba, -⟩ := hr _ ZFSet.omega_zero
  have hmove (n) (hw : n ∈ ZFSet.omega.{u}) :
      ∃ β ∈ aleph1In V, Move ZFSet.omega T D R t b n β := by
    obtain ⟨k, hk, hnk, a, ha, ⟨hv, -, β, hβ, hr'⟩, he, hl⟩ := hr n hw
    exact ⟨β, hβ, k, hk, hnk, _, hv, (edge_iff (hT.2.1 ht)).mpr rfl, a, ha, he, hl, hr'⟩
  obtain ⟨α, hα, hp⟩ := ranked (U := U) hT.1 hD hR ht hb hmove
  exact hn ⟨b, hb, fun i hi ↦ hm i (hba hi), α, hα, hc t ht b hb α hα hp⟩

/-- Given enough pure decisions in subtrees, every bound has a label at the stem. -/
theorem read_labels (hT : IsLaverTree V T) (hs : IsLaverStem T s)
    (h : Blocks D) (hD : D ∈ V) (hU : U ∈ V)
    (hd : ∀ S, (laverPoset V).Le S T → ∀ m ∈ ZFSet.omega,
      ∃ t ∈ S, s ⊆ t ∧ ∃ a ∈ D, (∀ i ∈ a, m ∈ i) ∧ ZFSet.pair t a ∈ U) :
    ∃ R ∈ V, R ⊆ ZFSet.prod (ZFSet.prod T D) (aleph1In V) ∧
      Valid ZFSet.omega T D U (aleph1In V) R ∧
      ∀ m ∈ ZFSet.omega, Above D (aleph1In V) R s m := by
  obtain ⟨R, hR, hr, hv, hc⟩ := exists_ranks hT.1 hD hU
  refine ⟨R, hR, hr, hv, fun m hm ↦ ?_⟩
  by_contra hn
  have hp : Definable1 V (fun t ↦ Above D (aleph1In V) R t m) :=
    (above_formula 1 2 3 0 4).toDefinable1 [D, aleph1In V, R, m] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl)
      all_goals first | assumption | exact aleph1In_mem | exact trans omega_mem hm)
  obtain ⟨S, hS, -, hall⟩ :=
    laver_prune hT hs (P := fun t ↦ ¬ Above D (aleph1In V) R t m) hp.not hn
    (fun _ ht hst he ↦ prune_step hT h hD hR hc hs ht hst he)
  obtain ⟨t, ht, hst, a, ha, hl, hu⟩ := hd _ hS m hm
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In V := omega_subset_aleph1In ZFSet.omega_zero
  exact hall _ ht hst ⟨a, ha, hl, ∅, h0, hc _ ((laverPoset_le_iff.mp hS).2.2 ht)
    _ ha _ h0 (.inl hu)⟩

end TopologyByExample.Forcing.LaverBlocks
