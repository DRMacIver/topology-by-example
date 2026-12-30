/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Blocks
public import TopologyByExample.Forcing.Laver.Decision
public import TopologyByExample.Forcing.Cardinals.Regular
public import TopologyByExample.Forcing.Definability.PureNotions
import TopologyByExample.Forcing.Definability.Choice

/-!
# Ranks for reading finite sets along Laver trees

Start with pairs of nodes and blocks that can be decided without moving the stem.
A new node and block can be added when the block is a limit of labels of immediate
successors. A countable ordinal attached to each entry allows induction even when
the successive limits have unbounded finite depth.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel Hechler

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T D U R t b α s : ZFSet.{u}}

/-- A bounded formula for one edge of the tree. -/
def Edge (w t k v : ZFSet.{u}) : Prop :=
  ∃ d ∈ w, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
    (∀ x ∈ v, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ v ∧ t ⊆ v

theorem edge_iff {k v : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega) :
    Edge ZFSet.omega t k v ↔ v = snoc t k :=
  isSnoc_iff_pureDelta0 ht

/-- The relation records a label and its rank at a node. -/
def Mark (R t b α : ZFSet.{u}) : Prop := ZFSet.pair (ZFSet.pair t b) α ∈ R

/-- A previously decided label or a limit of labels of lower rank. -/
def Step (w T D U R t b α : ZFSet.{u}) : Prop :=
  ZFSet.pair t b ∈ U ∨
    ∀ m ∈ w, ∃ k ∈ w, m ∈ k ∧ ∃ v ∈ T, Edge w t k v ∧
      ∃ a ∈ D, b ⊆ a ∧ (∀ i ∈ a, i ∉ b → m ∈ i) ∧ ∃ β ∈ α, Mark R v a β

/-- Every entry has a justification. -/
def Valid (w T D U O R : ZFSet.{u}) : Prop :=
  ∀ t ∈ T, ∀ b ∈ D, ∀ α ∈ O, Mark R t b α → Step w T D U R t b α

open PureDelta0 in
theorem step_formula (w T D U R t b α : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      Step (ρ w) (ρ T) (ρ D) (ρ U) (ρ R) (ρ t) (ρ b) (ρ α) :=
  (pair_mem t b U).or <| ball w <| bex (w + 1) <|
    (mem 1 0).and <| bex (T + 2) <| (pureDelta0_isSnoc (w + 3) (t + 3) 1 0).and <|
      bex (D + 3) <| (subset (b + 4) 0).and <|
        (ball 0 ((mem 0 (b + 5)).not.imp (mem 4 0))).and
          (bex (α + 4) (tripleMem 2 1 0 (R + 5)))

open PureDelta0 in
theorem valid_formula (w T D U O R : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Valid (ρ w) (ρ T) (ρ D) (ρ U) (ρ O) (ρ R) :=
  ball T <| ball (D + 1) <| ball (O + 2) <| (tripleMem 2 1 0 (R + 3)).imp
    (step_formula (w + 3) (T + 3) (D + 3) (U + 3) (R + 3) 2 1 0)

theorem Step.mono {R' : ZFSet.{u}} (h : Step ZFSet.omega T D U R t b α) (hs : R ⊆ R') :
    Step ZFSet.omega T D U R' t b α := by
  rcases h with h | h
  · exact .inl h
  right
  intro m hm
  obtain ⟨k, hk, hmk, v, hv, he, a, ha, hba, hi, β, hβ, hr⟩ := h m hm
  exact ⟨k, hk, hmk, v, hv, he, a, ha, hba, hi, β, hβ, hs hr⟩

/-- The largest relation obtained by giving a countable rank to every label. -/
theorem exists_ranks (hT : T ∈ V) (hD : D ∈ V) (hU : U ∈ V) :
    ∃ R ∈ V, R ⊆ ZFSet.prod (ZFSet.prod T D) (aleph1In V) ∧
      Valid ZFSet.omega T D U (aleph1In V) R ∧
      ∀ t ∈ T, ∀ b ∈ D, ∀ α ∈ aleph1In V, Step ZFSet.omega T D U R t b α → Mark R t b α := by
  let O := aleph1In V
  let A := ZFSet.prod (ZFSet.prod T D) O
  let P := Valid ZFSet.omega T D U O
  let M := ZFSet.sep P (powersetIn V A)
  let R := ZFSet.sUnion M
  have hO : O ∈ V := aleph1In_mem
  have hA := prod_mem (prod_mem hT hD) hO
  have hP : Definable1 V P :=
    (valid_formula 1 2 3 4 5 0).toDefinable1 [ZFSet.omega, T, D, U, O] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl)
      all_goals first | assumption | exact omega_mem)
  have hR : R ∈ V := sUnion_mem (sep_mem_of_definable hP (powersetIn_mem hA))
  have hs : R ⊆ A := by
    intro x hx
    obtain ⟨Y, hy, hx⟩ := ZFSet.mem_sUnion.mp hx
    exact ((mem_powersetIn hA).mp (ZFSet.mem_sep.mp hy).1).2 hx
  have hv : P R := by
    intro t ht b hb α hα hr
    obtain ⟨Y, hy, hx⟩ := ZFSet.mem_sUnion.mp hr
    exact ((ZFSet.mem_sep.mp hy).2 t ht b hb α hα hx).mono
      (fun _ h ↦ ZFSet.mem_sUnion.mpr ⟨Y, hy, h⟩)
  refine ⟨R, hR, hs, hv, fun t ht b hb α hα h ↦ ?_⟩
  let z := ZFSet.pair (ZFSet.pair t b) α
  have hz : z ∈ A := ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hb⟩, hα⟩
  have hy : insert z R ∈ powersetIn V A := (mem_powersetIn hA).mpr
    ⟨insert_mem (trans hA hz) hR, fun _ hx ↦
      (ZFSet.mem_insert_iff.mp hx).elim (fun e ↦ e.symm ▸ hz) (fun h ↦ hs h)⟩
  refine ZFSet.mem_sUnion.mpr ⟨insert z R, ZFSet.mem_sep.mpr ⟨hy, ?_⟩, ZFSet.mem_insert _ _⟩
  intro u hu a ha β hβ he
  apply Step.mono (R := R) _ (fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx)
  rcases ZFSet.mem_insert_iff.mp he with he | he
  · obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact h
  exact hv _ hu _ ha _ hβ he

end TopologyByExample.Forcing.LaverBlocks
