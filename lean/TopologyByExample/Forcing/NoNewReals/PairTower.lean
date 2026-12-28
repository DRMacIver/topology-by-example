/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.StepIndex

/-!
# Two auxiliary models at limits and their successors

At a limit index and at its immediate successor there are two
successive models. Each interval still gives a chain, and the first
model at each index contains the restriction to smaller indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ θ₀ κ X K N n a b ξ : ZFSet.{u}}

/-- A tower allowing more than one model at the same index. -/
structure PairTower (V : Set ZFSet.{u}) [TransitiveModel V] (θ κ X K n : ZFSet.{u}) : Prop where
  mem : n ∈ V
  model : ∀ ξ N, ZFSet.pair ξ N ∈ n → Model V θ N
  sub : ∀ ξ N, ZFSet.pair ξ N ∈ n → X ⊆ N
  first : ∀ {b}, b ∈ K → b ∈ insert κ κ → ∃ N, ZFSet.pair b N ∈ n ∧ restrict n b ∈ N ∧
    ∀ ξ L, ZFSet.pair ξ L ∈ n → b ⊆ ξ → N ⊆ L
  pair : ∀ {b}, b ∈ K → b ∈ κ → PairStage b →
    ∃ J N, ZFSet.pair b J ∈ n ∧ ZFSet.pair b N ∈ n ∧ J ∈ N
  isChain : ∀ {b a}, b ∈ K → b ∈ insert κ κ → a ∈ insert κ κ → IsChain V θ (Tower.seg n b a)

namespace PairTower

open StepIndex

theorem exists_model (h : PairTower V θ κ X K n) (hb : b ∈ K) (hκ : b ∈ insert κ κ) :
    ∃ N, ZFSet.pair b N ∈ n := by
  obtain ⟨N, hN, -⟩ := h.first hb hκ
  exact ⟨N, hN⟩

theorem subset_model (h : PairTower V θ κ X K n) (hKc : IsCountableIn V K)
    (hKX : K ∈ X) (hξ : ZFSet.pair ξ N ∈ n) : K ⊆ N :=
  (h.model _ _ hξ).countable_subset (h.sub _ _ hξ hKX) hKc

private def Image (K n p : ZFSet.{u}) : Prop :=
  ∃ ξ N, ZFSet.pair ξ N ∈ n ∧ ∃ b ∈ K,
    (ZFSet.sUnion ξ ∈ K ∧ ZFSet.sUnion (ZFSet.sUnion ξ) ∈ K ∧ b = index ξ) ∧ p = ZFSet.pair b N

private theorem pure_image :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Image (ρ 1) (ρ 2) (ρ 0) :=
  (PureDelta0.bex_pair_mem 2 (.bex 3 ((pure_index 4 2 0).and
    (PureDelta0.isPair 0 1 3)))).of_iff fun _ ↦ Iff.rfl

private def push (K n : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (Image K n) (ZFSet.prod K (ZFSet.sUnion (ZFSet.sUnion n)))

private theorem mem_push {p : ZFSet.{u}} : p ∈ push K n ↔ Image K n p := by
  rw [push, ZFSet.mem_sep]
  refine and_iff_right_of_imp ?_
  rintro ⟨ξ, N, h, b, hb, -, rfl⟩
  exact ZFSet.pair_mem_prod.mpr ⟨hb, ZFSet.mem_sUnion.mpr
    ⟨{ξ, N}, ZFSet.mem_sUnion.mpr ⟨_, h, ZFSet.mem_pair.mpr (.inr rfl)⟩,
      ZFSet.mem_pair.mpr (.inr rfl)⟩⟩

private theorem of_pair_push (hp : ZFSet.pair b N ∈ push K n) :
    ∃ ξ, ZFSet.pair ξ N ∈ n ∧ b = index ξ := by
  obtain ⟨ξ, L, h, a, -, ⟨-, -, he⟩, h'⟩ := mem_push.mp hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
  exact ⟨ξ, h, he⟩

private theorem pair_push (hK : Model V θ₀ K) (h : Tower V θ κ X K n)
    (hξ : ZFSet.pair ξ N ∈ n) (he : index ξ = b) : ZFSet.pair b N ∈ push K n := by
  have hm := (h.index hξ).1
  exact mem_push.mpr ⟨ξ, N, hξ, b, he ▸ index_model hK hm,
    ⟨hK.sUnion_mem hm, hK.sUnion_mem (hK.sUnion_mem hm), he.symm⟩, rfl⟩

private theorem push_mem (hK : K ∈ V) (hn : n ∈ V) : push K n ∈ V :=
  sep_mem_of_definable ((pure_image.toDefinable1 (M := V) [K, n]
    (by simp [hK, hn])).of_iff fun _ _ ↦ Iff.rfl)
      (prod_mem hK (sUnion_mem (sUnion_mem hn)))

private theorem push_model (h : Model V θ N) (hK : K ∈ N) (hn : n ∈ N) : push K n ∈ N :=
  h.sep (h.prod_mem hK (h.sUnion_mem (h.sUnion_mem hn))) pure_image [K, n]
    (by simp [hK, hn]) fun _ _ ↦ Iff.rfl

private theorem restrict_push (hκ : κ.IsOrdinal) (h : Tower V θ κ X K n) (ha : a.IsOrdinal) :
    restrict (push K n) a = push K (restrict n (start a)) := by
  ext p
  rw [mem_restrict, mem_push, mem_push]
  constructor
  · rintro ⟨⟨ξ, L, hξ, b, hb, ⟨h₁, h₂, rfl⟩, rfl⟩, _, hba, _, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact ⟨ξ, L, mem_restrict.mpr ⟨hξ, ξ, (below ha ((ZFSet.isOrdinal_succ hκ).mem
      (h.index hξ).2)).mpr hba, _, rfl⟩, _, hb, ⟨h₁, h₂, rfl⟩, rfl⟩
  · rintro ⟨ξ, L, hξ, b, hb, ⟨h₁, h₂, rfl⟩, rfl⟩
    obtain ⟨hξ, _, hx, _, he⟩ := mem_restrict.mp hξ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨⟨_, _, hξ, _, hb, ⟨h₁, h₂, rfl⟩, rfl⟩, _, (below ha ((ZFSet.isOrdinal_succ hκ).mem
      (h.index hξ).2)).mp hx, _, rfl⟩

private theorem seg_push (hκ : κ.IsOrdinal) (hK : Model V θ₀ K) (h : Tower V θ κ X K n)
    (hb : b.IsOrdinal) (ha : a.IsOrdinal) :
    Tower.seg (push K n) b a = Tower.seg n (start b) (start a) := by
  ext L
  rw [Tower.mem_seg, Tower.mem_seg]
  constructor
  · rintro ⟨x, hx, hbx, h'⟩
    obtain ⟨ξ, hξ, rfl⟩ := of_pair_push h'
    have ho := (ZFSet.isOrdinal_succ hκ).mem (h.index hξ).2
    exact ⟨ξ, (below ha ho).mpr hx, (above hb ho).mpr hbx, hξ⟩
  · rintro ⟨ξ, hx, hbx, hξ⟩
    have ho := (ZFSet.isOrdinal_succ hκ).mem (h.index hξ).2
    exact ⟨_, (below ha ho).mp hx, (above hb ho).mp hbx, pair_push hK h hξ rfl⟩

/-- Reindex the usual tower through `κ + 2` to obtain the required pairs. -/
theorem of_tower (hκV : κ ∈ V) (hκ : κ.IsOrdinal) (hK : Model V θ₀ K) (hKX : K ∈ X)
    (h : Tower V θ (insert (insert κ κ) (insert κ κ)) X K n) : ∃ w, PairTower V θ κ X K w := by
  have hκ' := ZFSet.isOrdinal_succ hκ
  have hκ'' := ZFSet.isOrdinal_succ hκ'
  refine ⟨push K n, push_mem hK.elem.1 h.mem, ?_, ?_, ?_, ?_, ?_⟩
  · intro b N hN
    obtain ⟨ξ, hξ, -⟩ := of_pair_push hN
    exact h.model _ _ hξ
  · intro b N hN
    obtain ⟨ξ, hξ, -⟩ := of_pair_push hN
    exact h.sub _ _ hξ
  · intro b hb hbκ
    have ho := hκ'.mem hbκ
    obtain ⟨N, hN⟩ := h.exists_model (start_model hK hb) (start_lt hκ' hbκ)
    refine ⟨N, pair_push hK h hN (index_start ho), ?_, ?_⟩
    · rw [restrict_push hκ'' h ho]
      exact push_model (h.model _ _ hN) (h.sub _ _ hN hKX) (h.part _ _ hN)
    · intro ξ L hξ hh
      obtain ⟨η, hη, rfl⟩ := of_pair_push hξ
      exact h.mono hκ'' hN hη ((above ho ((ZFSet.isOrdinal_succ hκ'').mem
        (h.index hη).2)).mpr hh)
  · intro b hb hbκ hl
    have hk := start_lt hκ hbκ
    have hm := start_model hK hb
    obtain ⟨J, hJ⟩ := h.exists_model hm (ZFSet.mem_insert_of_mem _ hk)
    obtain ⟨N, hN⟩ := h.exists_model
      (elemSubmodel_insert_mem hK.mem hK.regular hK.omega hK.elem.2.2 hm hm) (succ_lt hκ'' hk)
    exact ⟨J, N, pair_push hK h hJ (index_start (hκ.mem hbκ)),
      pair_push hK h hN (index_succ_start (hκ.mem hbκ) hl),
      h.mem_model hJ hN (ZFSet.mem_insert _ _)⟩
  · intro b a hb hbκ ha
    rw [seg_push hκ'' hK h (hκ'.mem hbκ) (hκ'.mem ha)]
    exact h.isChain hκ'' hK.elem.2.1 hKX (start_model hK hb) (start_lt hκ' ha)
      (trans (succ_ordinal_mem (succ_ordinal_mem (succ_ordinal_mem hκV))) (start_lt hκ' ha))

end PairTower

end TopologyByExample.Forcing.NoNewReals
