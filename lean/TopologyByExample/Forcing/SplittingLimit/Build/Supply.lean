/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.OneStep
public import TopologyByExample.Forcing.SplittingLimit.Build.Terms

/-!
# Requests and available witnesses

Before activation a request assigns to every natural number a family of possible
sources for that block. A single source must work for all members of a finite list
of neighbourhoods. The choices within a source can then avoid any finite subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a b c K R t r z d x U F D n : ZFSet.{u}}

/-- Parameters of a request with one specified point. -/
def Target (a t : ZFSet.{u}) : Prop :=
  (low t).IsOrdinal ∧ low t ⊆ high t ∧ high t ⊆ a ∧ pin t ⊆ high t

/-- A source consists of projections of points of the current level. -/
def Visible (K b D : ZFSet.{u}) : Prop := ∀ d ∈ D, ∃ x ∈ K, x ∩ b = d

/-- Avoid all the witnesses of comparable higher records in the given finite set. -/
def Free (t F d : ZFSet.{u}) : Prop :=
  ∀ r ∈ F, low t ⊆ low r → centre r ∩ low t = centre t → ¬ Occurs r (low t) d

/-- A common source with arbitrarily many witnesses for each of a finite set of clopens. -/
def Stock (V : Set ZFSet.{u}) [TransitiveModel V] (a K R t : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ F ∈ finSubsetsIn V R, ∀ C ∈ finSubsetsIn V (basic V a),
    (∀ U ∈ C, Meets K (high t) (pin t) U) →
      ∃ D ∈ block t n, Visible K (low t) D ∧ ∀ U ∈ C,
        ∀ B ∈ finSubsetsIn V (powersetIn V (low t)), ∃ d ∈ D,
          d ≠ centre t ∧ d ∉ B ∧ Free t F d ∧ Inside K (low t) d U

/-- The row takes its blocks from the requested sources. -/
def Supplies (r t : ZFSet.{u}) : Prop :=
  low r = low t ∧ high r = high t ∧ pin r = pin t ∧
    ∀ n ∈ ZFSet.omega, ∃ D ∈ block t n, block r n ⊆ D

theorem Supplies.centre_eq (h : Supplies r t) : centre r = centre t := by
  rw [centre, centre, h.1, h.2.2.1]

theorem Target.ord (h : Target a t) : (low t).IsOrdinal := h.1
theorem Target.le (h : Target a t) : low t ⊆ high t := h.2.1
theorem Target.top (h : Target a t) : high t ⊆ a := h.2.2.1
theorem Target.sub (h : Target a t) : low t ⊆ a := fun _ hx ↦ h.top (h.le hx)
theorem Target.mono (h : Target a t) (hab : a ⊆ b) : Target b t :=
  ⟨h.1, h.le, fun _ hx ↦ hab (h.top hx), h.2.2.2⟩
theorem centre_sub (t : ZFSet.{u}) : centre t ⊆ low t := zfInter_subset_right

theorem Visible.sub (h : Visible K b D) (hd : d ∈ D) : d ⊆ b := by
  obtain ⟨_, _, rfl⟩ := h _ hd
  exact zfInter_subset_right

theorem Visible.power (h : Visible K b D) (hb : b ∈ V) (hd : D ∈ V) :
    D ⊆ powersetIn V b := fun _ hx ↦
  (mem_powersetIn hb).mpr ⟨trans hd hx, h.sub hx⟩

theorem Inside.hits (h : Inside K b d U) (hv : Visible K b D) (hd : d ∈ D)
    (hs : fst U ⊆ b) : Hits d U := by
  obtain ⟨x, hx, rfl⟩ := hv _ hd
  exact (inter_hits hs).mpr (h x hx rfl)

theorem Inside.of_hits (h : Hits d U) (K : ZFSet.{u}) (hs : fst U ⊆ b) :
    Inside K b d U := fun _ _ he ↦ (inter_hits hs).mp (he ▸ h)

theorem supply_definable : Definable2 V Supplies := by
  unfold Supplies
  zfdef

theorem target_definable : Definable2 V Target := by
  unfold Target
  zfdef

theorem visible_definable : Definable3 V Visible := by
  unfold Visible
  zfdef

theorem free_definable : Definable3 V Free := by
  unfold Free
  zfdef

scoped macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible first
  | refine Definable2.app supply_definable ?_ ?_
  | refine Definable2.app target_definable ?_ ?_
  | refine Definable3.app visible_definable ?_ ?_ ?_
  | refine Definable3.app free_definable ?_ ?_ ?_)

theorem defPred_stock {a K R t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ha : DefTerm V a) (hk : DefTerm V K) (hr : DefTerm V R) (ht : DefTerm V t) :
    DefinablePred V fun ρ ↦ Stock V (a ρ) (K ρ) (R ρ) (t ρ) := by
  have hw := DefTerm.const (omega_mem (M := V))
  let hs := defTerm_block (ht.lift 3) (.var 2)
  let hb := defTerm_fin (DefTerm.powersetIn (defTerm_low (ht.lift 5)))
  exact .ball' hw (.ball' (defTerm_fin hr.shift)
    (.ball' (defTerm_fin (defTerm_basic (ha.lift 2))) (.imp
      (.ball' (.var 0) (defPred_meets (hk.lift 4) (defTerm_high (ht.lift 4))
        (defTerm_pin (ht.lift 4)) (.var 0)))
      (.bex' hs (.and (visible_definable.app (hk.lift 4) (defTerm_low (ht.lift 4)) (.var 0))
        (.ball' (.var 1) (.ball' hb (.bex' (.var 2) (.and
          (.not (.eq' (.var 0) (defTerm_centre (ht.lift 7)))) (.and
            (.not (.mem' (.var 0) (.var 1))) (.and
              (free_definable.app (ht.lift 7) (.var 5) (.var 0))
              (defPred_inside (hk.lift 7) (defTerm_low (ht.lift 7)) (.var 0) (.var 2)))))))))))))

end TopologyByExample.Forcing.SplittingLimit.Build
