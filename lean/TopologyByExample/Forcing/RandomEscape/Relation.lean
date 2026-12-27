/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.AbsoluteValue.Basic
public import Mathlib.Data.Rat.Floor
public import TopologyByExample.Forcing.CohenSymmetry.Finite
public import TopologyByExample.Forcing.Constructible.Condensation
public import TopologyByExample.Forcing.FSRandom.Spec
public import TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Matching conditions after a change at one stage

Different labels can name the same tree. Match conditions by the union of
all symmetric internal relations matching labels and recursively the
conditions in the rows of their tree names.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {e d σ R p q : ZFSet.{u}}

/-- Relabel strings at the designated stage. -/
def Relabel (d σ i s t : ZFSet.{u}) : Prop :=
  (i = d ∧ ZFSet.pair s t ∈ σ) ∨ (i ≠ d ∧ s = t)

/-- Every witness for a bit of the first tree has a matching witness in the second. -/
def Rows (d σ R i T U : ZFSet.{u}) : Prop :=
  ∀ s A, ZFSet.pair s A ∈ T → ∀ t B, ZFSet.pair t B ∈ U →
    Relabel d σ i s t → ∀ p ∈ A, ∃ q ∈ B, ZFSet.pair p q ∈ R

/-- Label zero always denotes the full tree. -/
def Label (e d σ R i x y : ZFSet.{u}) : Prop :=
  (x = ∅ ↔ y = ∅) ∧ (x ≠ ∅ → ∀ E ∈ ran e, ZFSet.pair i E ∈ e →
    ∀ T ∈ ran E, ZFSet.pair x T ∈ E → ∀ U ∈ ran E, ZFSet.pair y U ∈ E → Rows d σ R i T U)

/-- Every active coordinate has a matching label. -/
def Moves (e d σ R p q : ZFSet.{u}) : Prop :=
  ∀ i x, ZFSet.pair i x ∈ p → ∃ y ∈ ran q, ZFSet.pair i y ∈ q ∧ Label e d σ R i x y

/-- The requirements on a matching relation. -/
def Closed (e d σ R : ZFSet.{u}) : Prop :=
  ∀ p q, ZFSet.pair p q ∈ R → ZFSet.pair q p ∈ R ∧ Moves e d σ R p q

private theorem delta_rows (d σ R i T U : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Rows (ρ d) (ρ σ) (ρ R) (ρ i) (ρ T) (ρ U)) := by
  have h := PureDelta0.eq.{u} (i + 4) (d + 4)
  exact PureDelta0.ball_pair_mem T (PureDelta0.ball_pair_mem (U + 2)
    (((h.and (PureDelta0.pair_mem 3 1 (σ + 4))).or (h.not.and (PureDelta0.eq 3 1))).imp
      (PureDelta0.ball 2 (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 (R + 6))))))

private theorem delta_label (e d σ R i x y : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Label (ρ e) (ρ d) (ρ σ) (ρ R) (ρ i) (ρ x) (ρ y)) :=
  ((PureDelta0.isEmpty x).iff (PureDelta0.isEmpty y)).and
    ((PureDelta0.isEmpty x).not.imp
      (PureDelta0.ball_ran e ((PureDelta0.pair_mem (i + 1) 0 (e + 1)).imp
        (PureDelta0.ball_ran 0 ((PureDelta0.pair_mem (x + 2) 0 1).imp
          (PureDelta0.ball_ran 1 ((PureDelta0.pair_mem (y + 3) 0 2).imp
            (delta_rows (d + 3) (σ + 3) (R + 3) (i + 3) 1 0))))))))

private theorem delta_moves (e d σ R p q : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Moves (ρ e) (ρ d) (ρ σ) (ρ R) (ρ p) (ρ q)) :=
  PureDelta0.ball_pair_mem p (PureDelta0.bex_ran (q + 2)
    ((PureDelta0.pair_mem 2 0 (q + 3)).and (delta_label (e + 3) (d + 3) (σ + 3) (R + 3) 2 1 0)))

private theorem closed_definable (he : e ∈ M) (hd : d ∈ M) (hs : σ ∈ M) :
    Definable1 M (Closed e d σ) := by
  have h := (PureDelta0.ball_pair_mem 0 ((PureDelta0.pair_mem.{u} 0 1 2).and
    (delta_moves 3 4 5 2 1 0))).toDefinable1 (M := M) [e, d, σ] (by
      intro z hz
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
  exact h.of_iff fun _ _ ↦ by
    simp only [Closed, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]

/-- The greatest internal matching relation on the iteration. -/
def matching (M : Set ZFSet.{u}) [TransitiveModel M] (e d σ : ZFSet.{u}) :=
  let P := fsDomain M (aleph2In M)
  ZFSet.sUnion (ZFSet.sep (Closed e d σ) (powersetIn M (ZFSet.prod P P)))

/-- The matching relation belongs to the ground model. -/
theorem matching_mem (he : e ∈ M) (hd : d ∈ M) (hs : σ ∈ M) :
    matching M e d σ ∈ M :=
  sUnion_mem (sep_mem_of_definable (closed_definable he hd hs)
    (powersetIn_mem (prod_mem (fsDomain_mem aleph2In_mem) (fsDomain_mem aleph2In_mem))))

/-- Membership amounts to an internal matching witness. -/
theorem mem_matching {z : ZFSet.{u}} :
    z ∈ matching M e d σ ↔ ∃ R ∈ M, R ⊆ ZFSet.prod (fsDomain M (aleph2In M))
      (fsDomain M (aleph2In M)) ∧ Closed e d σ R ∧ z ∈ R := by
  simp only [matching, ZFSet.mem_sUnion, ZFSet.mem_sep,
    mem_powersetIn (prod_mem (fsDomain_mem aleph2In_mem) (fsDomain_mem aleph2In_mem)), and_assoc]

/-- Enlarging the ambient relation retains all row witnesses. -/
theorem Moves.mono {R' : ZFSet.{u}} (h : Moves e d σ R p q) (hsub : R ⊆ R') :
    Moves e d σ R' p q := by
  intro i x hx
  obtain ⟨y, hy, hyq, h0, hl⟩ := h i x hx
  refine ⟨y, hy, hyq, h0, ?_⟩
  intro hn E he he' T ht ht' U hu hu' s A ha t B hb hr r hrA
  obtain ⟨v, hv, hrv⟩ := hl hn E he he' T ht ht' U hu hu' s A ha t B hb hr r hrA
  exact ⟨v, hv, hsub hrv⟩

/-- Matching is symmetric and respects each row. -/
theorem matching_closed : Closed e d σ (matching M e d σ) := by
  intro p q h
  obtain ⟨R, hr, hs, hc, hp⟩ := mem_matching.mp h
  have hsub : R ⊆ matching M e d σ := fun _ hz ↦ mem_matching.mpr ⟨R, hr, hs, hc, hz⟩
  exact ⟨hsub (hc p q hp).1, (hc p q hp).2.mono hsub⟩

/-- Both ends of a matching are conditions. -/
theorem matching_subset : matching M e d σ ⊆
    ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M)) := by
  intro z hz
  obtain ⟨R, _, hs, _, h⟩ := mem_matching.mp hz
  exact hs h

/-- To add a pair, it suffices to match all its labels in both directions. -/
theorem match_of_moves (he : e ∈ M) (hd : d ∈ M) (hs : σ ∈ M)
    (hp : p ∈ fsDomain M (aleph2In M)) (hq : q ∈ fsDomain M (aleph2In M))
    (h : Moves e d σ (matching M e d σ) p q) (h' : Moves e d σ (matching M e d σ) q p) :
    ZFSet.pair p q ∈ matching M e d σ := by
  let L := matching M e d σ
  let R := insert (ZFSet.pair p q) (insert (ZFSet.pair q p) L)
  have pm := trans (fsDomain_mem aleph2In_mem) hp
  have qm := trans (fsDomain_mem aleph2In_mem) hq
  have hsub : L ⊆ R := fun _ hz ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz)
  have h1 : ZFSet.pair p q ∈ R := ZFSet.mem_insert _ _
  have h2 : ZFSet.pair q p ∈ R := ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
  refine mem_matching.mpr ⟨R, insert_mem (pair_mem pm qm)
    (insert_mem (pair_mem qm pm) (matching_mem he hd hs)), ?_, ?_, h1⟩
  · intro z hz
    simp only [R, ZFSet.mem_insert_iff] at hz
    rcases hz with rfl | rfl | hz
    · exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
    · exact ZFSet.pair_mem_prod.mpr ⟨hq, hp⟩
    exact matching_subset hz
  intro u v huv
  simp only [R, ZFSet.mem_insert_iff, ZFSet.pair_inj] at huv
  rcases huv with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | huv
  · exact ⟨h2, h.mono hsub⟩
  · exact ⟨h1, h'.mono hsub⟩
  exact ⟨hsub (matching_closed _ _ huv).1, (matching_closed _ _ huv).2.mono hsub⟩

end TopologyByExample.Forcing.RandomEscape
