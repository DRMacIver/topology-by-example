/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Cone

/-!
# Coding a simultaneous reservation

We use a table indexed by pairs of names of a condition and a
promise. Its values are ground packets, so a countable table belongs
to the ground model. Suitability for a given cone is a bounded test
in the outer model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset
open NoNewReals (Base Suits MeetsDense Agree names mem_names Ev EvR evR_iff pureDelta0_evR)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C D E F H I K L N Q R T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

/-- A table indexed by pairs of names works below a given pattern condition.
Here `C` denotes the stage conditions, `A` the finite sets of nodes,
`D` the packets, and `e` the valuation. -/
def Serves (B L C A D δ e W q : ZFSet.{u}) : Prop :=
  IsFunction W ∧
    ∀ σ p, ZFSet.pair σ p ∈ e → ∀ ζ Z, ZFSet.pair ζ Z ∈ e → p ∈ C → Holds p Z →
      ∃ b ∈ D, ZFSet.pair (ZFSet.pair σ ζ) b ∈ W ∧ ∃ s ∈ A, EvR e b s ∧ Clear p s ∧
        Covers B L Z δ s q

/-- A table contains the indicated triple. -/
theorem pure_entry (a b c W : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c) ∈ ρ W :=
  (PureDelta0.bex_pair_mem W ((PureDelta0.isPair (a + 2) (b + 2) 1).and
    (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ ↦ by
      change (∃ i j, ZFSet.pair i j ∈ ρ W ∧ i = ZFSet.pair (ρ a) (ρ b) ∧ j = ρ c) ↔ _
      exact ⟨fun ⟨_, _, h, rfl, rfl⟩ ↦ h, fun h ↦ ⟨_, _, h, rfl, rfl⟩⟩

/-- The table test is bounded. -/
theorem pure_serves (B L C A D δ e W q : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    Serves (ρ B) (ρ L) (ρ C) (ρ A) (ρ D) (ρ δ) (ρ e) (ρ W) (ρ q) :=
  ((pureDelta0_isFunction W).and (.ball_pair_mem e (.ball_pair_mem (e + 2)
    ((PureDelta0.mem 2 (C + 4)).imp ((pure_holds 2 0).imp (.bex (D + 4)
      ((pure_entry 4 2 0 (W + 5)).and (.bex (A + 5) ((pureDelta0_evR (e + 6) 1 0).and
        ((pure_clear 4 0).and (pure_covers (B + 6) (L + 6) 2 (δ + 6) 0 (q + 6)))))))))))).of_iff
          fun _ ↦ Iff.rfl

/-- The bounded evaluation relation is first-order. -/
theorem def_evr : Definable3 V EvR := (pureDelta0_evR 0 1 2).toDefinablePred

/-- A table of packets indexed by the old model in a quiet extension
already belongs to the indicated ground set. -/
theorem old_table {W : ZFSet.{u}}
    (hq : CaptureStart.FixedCounts M.carrier V) (hk : K ∈ M.carrier)
    (hc : IsCountableIn M.carrier K) (hn : names P K ∈ M.carrier)
    (hw : W ∈ V) (hh : ZFSet.IsFunc K (codes P K) W) : W ∈ tablesIn M.carrier K := by
  have hD := b3FinSubsetsIn_mem (prod_mem hn (binPairs_mem (V := M.carrier)))
  have hv := hq.func hk (hq.up hc) hD hw hh
  have hu := b3FinSubsetsIn_mem (prod_mem hk (binPairs_mem (V := M.carrier)))
  refine (mem_powersetIn (prod_mem hk hu)).mpr ⟨hv, fun _ h ↦ ?_⟩
  obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hh.1 h)
  exact ZFSet.pair_mem_prod.mpr ⟨hi, codes_sub hn hk hb⟩

end TopologyByExample.Forcing.CaptureMarks
