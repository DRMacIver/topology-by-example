/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.IdealChains.Lower

/-!
# Tables coding responses to one promise

To use the same names in different extensions, a response is recorded by the pairs
of names for a condition and a point to be avoided from that condition onward.
Both the meaning of one row and the adequacy of the whole table for a promise have
bounded definitions from the available parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees.IdealChains

open TransitiveModel PPointLimit TreePoset


variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {U P A E T p B F Y σ τ x S : ZFSet.{u}}

/-- An avoidable set with the additional instruction to preserve the specified promise
when it has room at the given condition. Only sets in `C` are considered. -/
@[expose] def Response (W C D J P U F Y p B : ZFSet.{u}) : Prop :=
  B ⊆ U ∧ (∃ f ∈ J, ∀ I ∈ dom B, I ∈ f) ∧
    (∀ q ∈ U, q ∈ P → ∀ x S, q = ZFSet.pair x S →
      ∃ e ∈ D, ∀ z ∈ x, z ∈ B → z ∈ e) ∧
    ∀ x S, p = ZFSet.pair x S → HoldsForm W C D F Y x → Protect W C D U F Y x B

theorem pureDelta0_response (W C D J P U F Y p B : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Response (ρ W) (ρ C) (ρ D) (ρ J) (ρ P)
      (ρ U) (ρ F) (ρ Y) (ρ p) (ρ B)) :=
  (PureDelta0.subset B U).and ((PureDelta0.bex J (.ball_dom (B + 1) (.mem 0 1))).and
    ((PureDelta0.ball U ((PureDelta0.mem 0 (P + 1)).imp (.ball_pair 0 (.bex (D + 3)
      (.ball 2 ((PureDelta0.mem 0 (B + 5)).imp (.mem 0 1))))))).and
        (.ball_pair p ((pureDelta0_holdsForm (W + 2) (C + 2) (D + 2) (F + 2) (Y + 2) 1).imp
          (pureDelta0_protect (W + 2) (C + 2) (D + 2) (U + 2) (F + 2) (Y + 2) 1 (B + 2))))))

/-- The response test in the transitive model. -/
abbrev Responds (V : Set ZFSet.{u}) [TransitiveModel V] (U F Y p B : ZFSet.{u}) : Prop :=
  Response (aleph1In V) (ctbl V (points V)) (finSubsetsIn V (points V))
    (finSubsetsIn V (goods V)) (idealConds V) U F Y p B

theorem responds_iff (hB : B ∈ ctbl V (points V)) (hFY : ZFSet.pair F Y ∈ promises V) :
    Responds V U F Y (ZFSet.pair x S) B ↔
      Mask V U B ∧ (Holds V x F Y → Protects V U F Y x B) := by
  obtain ⟨hBV, hBs, -⟩ := (mem_ctbl points_mem).mp hB
  obtain ⟨⟨hF, hf⟩, -⟩ := pair_mem_promises.mp hFY
  constructor
  · rintro ⟨h, ⟨f, hfj, hs⟩, hm, hp⟩
    refine ⟨⟨hBV, h, hBs, ((mem_finSubsetsIn_iff goods_mem).mp hfj).2.subset fun _ h ↦ hs _ h,
      fun x S hp hu ↦ ?_⟩, fun hh ↦ hp _ _ rfl ((holdsForm_iff hF hf).mpr hh)⟩
    obtain ⟨e, he, he'⟩ := hm _ hu hp _ _ rfl
    exact ((mem_finSubsetsIn_iff points_mem).mp he).2.subset fun _ h ↦ he' _ h.1 h.2
  · rintro ⟨h, hp⟩
    refine ⟨h.sub, ⟨_, (mem_finSubsetsIn_iff goods_mem).mpr ⟨h.dom_subset, h.finite⟩,
      fun _ h ↦ h⟩, ?_, ?_⟩
    · rintro _ hu hq y Z rfl
      refine ⟨y ∩ B, (mem_finSubsetsIn_iff points_mem).mpr ⟨fun _ hz ↦ hBs
        (ZFSet.mem_inter.mp hz).2, (h.meets _ _ hq hu).subset fun _ hz ↦
          ZFSet.mem_inter.mp hz⟩, fun _ hz hb ↦ ZFSet.mem_inter.mpr ⟨hz, hb⟩⟩
    · intro y Z he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact fun hh ↦ hp ((holdsForm_iff hF hf).mp hh)

/-- `A` consists of names with evaluation graph `E` and range `U`. The row must give
the same answer for all names for `p`, and must list all the names for points of `B`. -/
@[expose] def Row (A E U T p B : ZFSet.{u}) : Prop :=
  B ⊆ U ∧ ∀ σ ∈ A, ZFSet.pair σ p ∈ E → ∀ τ ∈ A, ∀ z ∈ U, ZFSet.pair τ z ∈ E →
    (ZFSet.pair σ τ ∈ dom T ↔ z ∈ B)

theorem pureDelta0_row (A E U T p B : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Row (ρ A) (ρ E) (ρ U) (ρ T) (ρ p) (ρ B)) :=
  (PureDelta0.subset B U).and (.ball A ((PureDelta0.pair_mem 0 (p + 1) (E + 1)).imp
    (.ball (A + 1) (.ball (U + 2) ((PureDelta0.pair_mem 1 0 (E + 3)).imp
      ((PureDelta0.bex_dom (T + 3) (.isPair 3 2 0)).of_iff
        (Q := fun ρ ↦ ZFSet.pair (ρ 2) (ρ 1) ∈ dom (ρ (T + 3)))
        (fun _ ↦ ⟨fun ⟨_, h, he⟩ ↦ he ▸ h, fun h ↦ ⟨_, h, rfl⟩⟩) |>.iff (.mem 0 (B + 3))))))))

theorem definable_row (hA : A ∈ V) (hE : E ∈ V) (hU : U ∈ V) :
    Definable3 V (Row A E U) :=
  ((pureDelta0_row 3 4 5 0 1 2).toDefinable3 (M := V) [A, E, U]
    (by simp [hA, hE, hU])).of_iff fun _ _ ↦ Iff.rfl

/-- A table supplies a response for every condition of the submodel. -/
@[expose] def Table (W C D J P U F Y A E T : ZFSet.{u}) : Prop :=
  ∀ p ∈ U, p ∈ P → ∃ B ∈ C, Response W C D J P U F Y p B ∧ Row A E U T p B

theorem pureDelta0_table (W C D J P U F Y A E T : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Table (ρ W) (ρ C) (ρ D) (ρ J) (ρ P)
      (ρ U) (ρ F) (ρ Y) (ρ A) (ρ E) (ρ T)) :=
  .ball U ((PureDelta0.mem 0 (P + 1)).imp (.bex (C + 1)
    ((pureDelta0_response (W + 2) (C + 2) (D + 2) (J + 2) (P + 2) (U + 2) (F + 2)
      (Y + 2) 1 0).and (pureDelta0_row (A + 2) (E + 2) (U + 2) (T + 2) 1 0))))

/-- The table test in the transitive model. -/
abbrev Serves (V : Set ZFSet.{u}) [TransitiveModel V] (U F Y A E T : ZFSet.{u}) : Prop :=
  Table (aleph1In V) (ctbl V (points V)) (finSubsetsIn V (points V))
    (finSubsetsIn V (goods V)) (idealConds V) U F Y A E T

end TopologyByExample.Forcing.RandomTrees.IdealChains
