/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestNodes.Rows
public import TopologyByExample.Forcing.TraceForest.Gaps
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Predecessor sets of vertices of a trimmed forest

Every nonempty trace on an ordinal has an early representative. In the trimmed forest this is
an intermediate predecessor witnessing the bridge requirement. Thin an unbounded family of
blocks, one position at a time, so that vertices in a fixed position have the same trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs TraceForest CoherentTree

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T F I d α : ZFSet.{u}} {m : ℕ}

local notation "W" => aleph1In N

/-- Each nonempty predecessor trace below `α` is represented by a node below a bound
depending only on `α`. -/
def EarlyPredecessors (O T : ZFSet.{u}) : Prop :=
  ∀ α ∈ O, ∃ β ∈ O, ∀ x ∈ O, (∃ z ∈ α, ZFSet.pair z x ∈ T) →
    ∃ y ∈ β, ∀ z ∈ α, ZFSet.pair z x ∈ T ↔ ZFSet.pair z y ∈ T

theorem earlyPredecessors_trim (ht : IndexTree N W T) (hf : ZFSet.IsFunc W W F) :
    EarlyPredecessors W (trim W T F) := by
  intro α hα
  obtain ⟨β, hβ, hαβ, hfβ⟩ := exists_mem_aleph1In_above hα (apply_mem_codomain hf hα)
  refine ⟨β, hβ, fun x hx ⟨z, hz, hzx⟩ ↦ ?_⟩
  by_cases hb : x ∈ β
  · exact ⟨x, hb, fun _ _ ↦ Iff.rfl⟩
  have ho := isOrdinal_aleph1In (M := N)
  have hβs := ((ho.mem hx).mem_or_subset (ho.mem hβ)).resolve_left hb
  obtain ⟨y, hy, hαy, hyf, hyx⟩ := (pair_mem_pairSep.mp hzx).2.2.2 α hα
    ((ho.mem hα).isTransitive _ hz) (hβs hαβ) fun h ↦ hb ((ho.mem hβ).mem_trans h hfβ)
  have h' := trim_tree ht hf
  have hyx' := trim_up hzx hy ((ho.mem hy).mem_trans hz hαy) hyx
  refine ⟨y, (ho.mem hβ).mem_trans hyf hfβ, fun w hw ↦ ?_⟩
  have hwW := ho.mem_trans hw hα
  exact ⟨fun h ↦ earlier h' hwW hy hx ((ho.mem hy).mem_trans hw hαy) h hyx',
    fun h ↦ h'.trans w hwW y hy x hx h hyx'⟩

private theorem IsBlocks.uniform_position (h : IsBlocks N I d m) (hT : T ∈ N)
    (ht : EarlyPredecessors W T) (hα : α ∈ W) (a : ℕ) :
    ∃ L ⊆ I, IsBlocks N L d m ∧ ∀ k ∈ L, ∀ l ∈ L, ∀ x y, Tr d k x (zfNat a) →
      Tr d l y (zfNat a) → ∀ z ∈ α, ZFSet.pair z x ∈ T → ZFSet.pair z y ∈ T := by
  have hO := aleph1In_mem (M := N)
  have hαN := trans hO hα
  have ha := zfNat_mem (M := N) a
  have hd := h.num_mem
  obtain ⟨β, hβ, hb⟩ := ht α hα
  have hβN := trans hO hβ
  have hC := (isLimitOrdinal_aleph1In (M := N)).2.2 _ hβ
  let P (k b : ZFSet.{u}) := ∀ x ∈ W, Tr d k x (zfNat a) →
    ∀ z ∈ α, ZFSet.pair z x ∈ T ↔ b ∈ β ∧ ZFSet.pair z b ∈ T
  have hP : Definable2 N P := by unfold P Tr; zfdef
  obtain ⟨b, hb', hu⟩ := h.cofinal.exists_fibre h.mem h.sub (trans hO hC)
    (isCountableIn_of_mem_aleph1In hC) hP fun k hk ↦ by
      by_cases he : ∃ x ∈ W, Tr d k x (zfNat a) ∧ ∃ z ∈ α, ZFSet.pair z x ∈ T
      · obtain ⟨x, hx, hxa, h'⟩ := he
        obtain ⟨b, hb, h'⟩ := hb x hx h'
        refine ⟨b, ZFSet.mem_insert_of_mem _ hb, fun y _ hya z hz ↦ ?_⟩
        obtain rfl := h.inj k hk _ _ _ hxa hya
        exact (h' z hz).trans (and_iff_right hb).symm
      exact ⟨β, ZFSet.mem_insert _ _, fun x hx hxa z hz ↦ iff_of_false
        (fun h ↦ he ⟨x, hx, hxa, z, hz, h⟩) (fun h ↦ ZFSet.mem_irrefl _ h.1)⟩
  have hbN := trans (trans hO hC) hb'
  have hL : ZFSet.sep (fun k ↦ P k b) I ∈ N := sep_mem_of_definable (by zfdef [hP]) h.mem
  refine ⟨_, ZFSet.sep_subset, h.mono hL ZFSet.sep_subset hu, fun k hk l hl x y hx hy z hz ↦ ?_⟩
  exact fun hp ↦ ((ZFSet.mem_sep.mp hl).2 y (h.node hy) hy z hz).mpr
    (((ZFSet.mem_sep.mp hk).2 x (h.node hx) hx z hz).mp hp)

/-- On an unbounded family the nodes with the same number have the same predecessors
below `α`. -/
theorem IsBlocks.uniform_traces (h : IsBlocks N I d m) (hT : T ∈ N)
    (ht : EarlyPredecessors W T) (hα : α ∈ W) :
    ∃ L ⊆ I, IsBlocks N L d m ∧ ∀ k ∈ L, ∀ l ∈ L, ∀ x y a, Tr d k x a →
      Tr d l y a → ∀ z ∈ α, ZFSet.pair z x ∈ T → ZFSet.pair z y ∈ T := by
  have key (n : ℕ) : ∃ L ⊆ I, IsBlocks N L d m ∧ ∀ a < n, ∀ k ∈ L, ∀ l ∈ L,
      ∀ x y, Tr d k x (zfNat a) → Tr d l y (zfNat a) → ∀ z ∈ α,
        ZFSet.pair z x ∈ T → ZFSet.pair z y ∈ T := by
    induction n with
    | zero => exact ⟨I, fun _ h ↦ h, h, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
    | succ n ih =>
      obtain ⟨L, hLI, hL, hprev⟩ := ih
      obtain ⟨J, hJL, hJ, hlast⟩ := hL.uniform_position hT ht hα n
      refine ⟨J, fun _ hx ↦ hLI (hJL hx), hJ, fun a ha k hk l hl ↦ ?_⟩
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ ha) with h' | rfl
      · exact hprev a h' k (hJL hk) l (hJL hl)
      exact hlast k hk l hl
  obtain ⟨L, hLI, hL, he⟩ := key m
  refine ⟨L, hLI, hL, fun k hk l hl x y a hx hy ↦ ?_⟩
  obtain ⟨i, hi, rfl⟩ := hL.bound k hk _ _ hx
  exact he i hi k hk l hl x y hx hy

end TopologyByExample.Forcing.PnRows
