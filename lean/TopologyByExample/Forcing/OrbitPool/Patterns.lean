/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitShield.Guard
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Ground compatibility patterns

The sets of coordinates in ground labels may have arbitrary rank. For each
pair of conditions, record which natural numbers pass the directed test in
the labels. This record belongs to one fixed power set. Ground separation
collects all possible records in a set usable in any extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitPool

open TransitiveModel OrbitShield

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
  {D X Y n p q m b c : ZFSet.{u}}

/-- At this number, any directed intersection is already a self-intersection. -/
def Passes (X Y n p q m : ZFSet.{u}) : Prop :=
  ∀ i ∈ n, ZFSet.pair i m ∈ apply X p → ZFSet.pair i m ∈ apply Y q →
    ZFSet.pair i m ∈ apply X q ∨ ZFSet.pair i m ∈ apply Y p

/-- A pair of ground labels with finite cross intersections. -/
def Labels (V : Set ZFSet.{u}) [TransitiveModel V] (D X Y n : ZFSet.{u}) : Prop :=
  IsFiniteIn V n ∧
    ZFSet.IsFunc D (powersetIn V (ZFSet.prod n ZFSet.omega)) X ∧
    ZFSet.IsFunc D (powersetIn V (ZFSet.prod n ZFSet.omega)) Y ∧
    ∀ p ∈ D, ∀ q ∈ D, IsFiniteIn V (apply X p ∩ apply Y q)

private theorem def_labels (hd : D ∈ V) : Definable3 V (Labels V D) := by
  have hw := omega_mem (M := V)
  unfold Labels
  zfdef [definable1_isFiniteIn]

/-- The ternary relation records the test for every ordered pair. -/
def Records (D b X Y n : ZFSet.{u}) : Prop :=
  ∀ p ∈ D, ∀ q ∈ D, ∀ m ∈ ZFSet.omega,
    ZFSet.pair (ZFSet.pair p q) m ∈ b ↔ Passes X Y n p q m

/-- All records obtainable from labels in the ground. -/
def patterns (V : Set ZFSet.{u}) [TransitiveModel V] (D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun b ↦ ∃ X ∈ V, ∃ Y ∈ V, ∃ n ∈ V, Labels V D X Y n ∧ Records D b X Y n)
    (powersetIn V (ZFSet.prod (ZFSet.prod D D) ZFSet.omega))

theorem patterns_mem (hd : D ∈ V) : patterns V D ∈ V := by
  have hw := omega_mem (M := V)
  refine sep_mem_of_definable ?_ (powersetIn_mem (prod_mem (prod_mem hd hd) hw))
  unfold Records Passes
  zfdef [def_labels hd]

private theorem exists_pattern (hd : D ∈ V) (hx : X ∈ V) (hy : Y ∈ V) (hn : n ∈ V)
    (hl : Labels V D X Y n) : ∃ b ∈ patterns V D, Records D b X Y n := by
  have hw := omega_mem (M := V)
  have hu := prod_mem (prod_mem hd hd) hw
  let b := ZFSet.sep (fun z ↦ ∃ p ∈ D, ∃ q ∈ D, ∃ m ∈ ZFSet.omega,
    z = ZFSet.pair (ZFSet.pair p q) m ∧ Passes X Y n p q m)
    (ZFSet.prod (ZFSet.prod D D) ZFSet.omega)
  have hb : b ∈ V := sep_mem_of_definable (by unfold Passes; zfdef) hu
  have hr : Records D b X Y n := by
    intro p hp q hq m hm
    refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩, hm⟩, p, hp, q, hq,
        m, hm, rfl, h⟩⟩
    obtain ⟨_, _, _, _, _, _, he, h⟩ := (ZFSet.mem_sep.mp h).2
    obtain ⟨ht, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ht
    exact h
  exact ⟨b, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hu).mpr ⟨hb, ZFSet.sep_subset⟩,
    X, hx, Y, hy, n, hn, hl, hr⟩, hr⟩

/-- Test every number on the chosen real against the same record. -/
def Accepts (b c p q : ZFSet.{u}) : Prop :=
  ∀ m ∈ c, ZFSet.pair (ZFSet.pair p q) m ∈ b

theorem Records.accepts_iff (hr : Records D b X Y n) (hs : c ⊆ ZFSet.omega)
    (hp : p ∈ D) (hq : q ∈ D) : Accepts b c p q ↔ Fits X Y n c p q :=
  ⟨fun h i hi m hm ↦ (hr p hp q hq m (hs hm)).mp (h m hm) i hi,
    fun h m hm ↦ (hr p hp q hq m (hs hm)).mpr fun i hi ↦ h i hi m hm⟩

/-- Compatibility whenever both directed tests pass. -/
def Protects (D b c R : ZFSet.{u}) : Prop :=
  ∀ p ∈ D, ∀ q ∈ D, Accepts b c p q → Accepts b c q p →
    ∃ r ∈ D, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R

/-- The same ground set of records works for every order on the given set. -/
theorem shield_iff (hd : D ∈ V) (hs : c ⊆ ZFSet.omega) {P : ForcingPoset N}
    (he : P.P = D) :
    Shield V c P ↔ ∃ b ∈ patterns V D, Protects D b c P.le := by
  subst D
  constructor
  · rintro ⟨X, Y, n, h⟩
    have hl : Labels V P.P X Y n := by
      refine ⟨isFiniteIn_of_finite h.index h.finite, h.x_func, h.y_func,
        fun p hp q hq ↦ isFiniteIn_of_finite (inter_mem
          (apply_mem h.x_mem (trans hd hp)) (apply_mem h.y_mem (trans hd hq))) ?_⟩
      exact (h.cross p hp q hq).subset fun _ hz ↦ ZFSet.mem_inter.mp hz
    obtain ⟨b, hb, hr⟩ := exists_pattern hd h.x_mem h.y_mem h.index hl
    exact ⟨b, hb, fun p hp q hq h₁ h₂ ↦ h.compat p hp q hq
      ((hr.accepts_iff hs hp hq).mp h₁) ((hr.accepts_iff hs hq hp).mp h₂)⟩
  rintro ⟨b, hb, h⟩
  obtain ⟨X, hx, Y, hy, n, hn, ⟨hf, hxf, hyf, hfin⟩, hr⟩ := (ZFSet.mem_sep.mp hb).2
  exact ⟨X, Y, n, hd, hn, hf.finite, hx, hy, hxf, hyf,
    fun p hp q hq ↦ (hfin p hp q hq).finite.subset fun _ hz ↦ ZFSet.mem_inter.mpr hz,
    fun p hp q hq h₁ h₂ ↦ h p hp q hq ((hr.accepts_iff hs hp hq).mpr h₁)
      ((hr.accepts_iff hs hq hp).mpr h₂)⟩

end TopologyByExample.Forcing.OrbitPool
