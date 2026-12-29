/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Uniformisation
public import TopologyByExample.Theorems.TinyBundle050

/-!
# Stationary bounds for moving-off games

If the possible inputs of bounded height are countable, then some
ordinal in any stationary set of countable limits is closed under the
bounds determined by all finite input histories. We use this for two
different simulations of a strategy in the moving-off game.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MovingLadders

open OrdinalCombinatorics Opit2Ch01To17 Order

local notation "Ω" => OrdinalCombinatorics.OmegaOne

/-- The least countable ordinal gives a default bound. -/
noncomputable local instance : OrderBot Ω := WellFoundedLT.toOrderBot Ω

variable {B A : Type}

/-- Every bounded part of the input alphabet is countable. -/
def Small (r : B → Ω) : Prop := ∀ a : Ω, {x | r x ≤ a}.Countable

theorem closed_stage {S : Set Ω} (hs : IsStationary S) {r : B → Ω} (hr : Small r)
    (bound : ∀ n : ℕ, (Fin n → B) → Ω) :
    ∃ d ∈ S, IsSuccLimit d ∧
      ∀ (n : ℕ) (v : Fin n → B), (∀ i, r (v i) < d) → bound n v < d := by
  classical
  let T := S ∩ {a | IsSuccLimit a}
  have ht : IsStationary T := isStationary_inter_club hs isClub_limitStages
  have hb (a : Ω) : ∃ b, ∀ (n : ℕ) (v : Fin n → B), (∀ i, r (v i) ≤ a) → bound n v < b := by
    let C := {x | r x ≤ a}
    have : Countable C := (hr a).to_subtype
    let f (n : ℕ) (v : Fin n → C) := bound n (Subtype.val ∘ v)
    obtain ⟨b, h⟩ := OrdinalCombinatorics.exists_bound_of_countable
      (countable_iUnion fun n ↦ countable_range (f n))
    exact ⟨b, fun n v hv ↦ h (mem_iUnion.mpr ⟨n, fun i ↦ ⟨v i, hv i⟩, rfl⟩)⟩
  choose b hb using hb
  have hcl : ∃ d ∈ T, ∀ a < d, b a < d := by
    by_contra! h
    choose! g hg using h
    obtain ⟨a, ha⟩ := ConeSpaces.exists_uncountable_fiber ht
      (g := g) fun d hd ↦ (hg d hd).1
    apply ha
    have hc : (Iic (b a)).Countable := by
      rw [← Iio_union_right]
      exact (to_countable _).union (countable_singleton _)
    exact hc.mono fun d hd ↦ hd.2 ▸ (hg d hd.1).2
  obtain ⟨d, ⟨hd, hl⟩, h⟩ := hcl
  refine ⟨d, hd, hl, fun n v hv ↦ ?_⟩
  let a := Finset.univ.sup (r ∘ v)
  have ha : a < d := (Finset.sup_lt_iff hl.bot_lt).mpr fun i _ ↦ hv i
  exact (hb a n v fun i ↦ Finset.le_sup (f := r ∘ v) (Finset.mem_univ i)).trans (h a ha)

/-- A strategy simulated by an auxiliary input on each turn. -/
def play (s : ∀ n : ℕ, (Fin n → A) → B → A) (u : ℕ → B) (n : ℕ) : A :=
  Nat.strongRec (fun n h ↦ s n (fun i ↦ h i.val i.isLt) (u n)) n

theorem play_eq (s : ∀ n : ℕ, (Fin n → A) → B → A) (u : ℕ → B) (n : ℕ) :
    play s u n = s n (fun i ↦ play s u i.val) (u n) := by
  conv_lhs => unfold play; rw [Nat.strongRec_eq]
  rfl

theorem play_congr (s : ∀ n : ℕ, (Fin n → A) → B → A) {u v : ℕ → B} {n : ℕ}
    (h : ∀ i < n, u i = v i) : (fun i : Fin n ↦ play s u i.val) = fun i ↦ play s v i.val := by
  funext i
  suffices ∀ j < n, play s u j = play s v j from this i.val i.isLt
  intro j hj
  induction j using Nat.strong_induction_on with
  | ind j ih =>
    rw [play_eq, play_eq, h _ hj]
    exact congrArg (fun f ↦ s j f (v j)) (funext fun k ↦ ih _ k.isLt (k.isLt.trans hj))

/-- Extend a finite history by a constant. -/
def complete (x : B) {n : ℕ} (v : Fin n → B) (i : ℕ) : B :=
  if hi : i < n then v ⟨i, hi⟩ else x

theorem complete_prefix (x : B) (s : ∀ n : ℕ, (Fin n → A) → B → A) (u : ℕ → B) (n : ℕ) :
    (fun i : Fin n ↦ play s (complete x (fun j : Fin n ↦ u j.val)) i.val) =
      (fun i ↦ play s u i.val) :=
  play_congr _ fun _ hi ↦ dite_eq_left hi

theorem Small.finsets {r : B → Ω} (h : Small r) : Small (fun s : Finset B ↦ s.sup r) := by
  intro a
  refine ((countable_ofPred_finite_subset (h a)).preimage Finset.coe_injective).mono ?_
  exact fun s hs ↦ ⟨s.finite_toSet,
    fun x hx ↦ (Finset.le_sup (f := r) hx).trans (show s.sup r ≤ a from hs)⟩

theorem play_bounded {S : Set Ω} (hs : IsStationary S) {r : B → Ω} (hr : Small r)
    (s : ∀ n : ℕ, (Fin n → A) → B → A) (x : B) (h : A → Ω) :
    ∃ d ∈ S, IsSuccLimit d ∧
      ∀ u : ℕ → B, (∀ i, r (u i) < d) → ∀ n, h (play s u n) < d := by
  let b (n : ℕ) (v : Fin n → B) := h (play s (complete x v) (n - 1))
  obtain ⟨d, hd, hl, hc⟩ := closed_stage hs hr b
  refine ⟨d, hd, hl, fun u hu n ↦ ?_⟩
  have H := hc (n + 1) (fun i ↦ u i.val) fun i ↦ hu i.val
  have he : play s (complete x (fun i : Fin (n + 1) ↦ u i.val)) n = play s u n :=
    congrFun (complete_prefix x s u (n + 1)) ⟨n, by omega⟩
  change h (play s (complete x (fun i : Fin (n + 1) ↦ u i.val)) n) < d at H
  rwa [he] at H

end TopologyByExample.OpenProblems.Resolved.MovingLadders
