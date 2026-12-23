/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.IndependentSplitting.Centring
public import TopologyByExample.Forcing.QSetIteration.Preserve
public import TopologyByExample.Forcing.RandomSplitting.Strong
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Tables of partial orders on `ω₁`

A table is a preorder `L` on `ω₁` in a model `V` with a support for each condition, given by the
relation `D`, with a colouring by natural numbers and with labels which are subsets of `ω`. Let `v`
be a relation in a larger model. The conditions whose support is contained in the section of `v` at
`∅` form a suborder. If the other conditions are identified with the largest one, then this gives a
preorder on `ω₁`, the twist of the table by `v`. The twist is an order which is linked in the
sense of the iterations for `Q`-sets, and jointly linked in the sense of the uniform covering
property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel CccPrecaliber

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
  {O L D c z v t Y ξ η ζ β n : ZFSet.{u}}

/-- A preorder on `ω₁` with supports, colours and labels. -/
structure IsOrderTable (V : Set ZFSet.{u}) [TransitiveModel V] (L D c z : ZFSet.{u}) : Prop where
  L_mem : L ∈ V
  D_mem : D ∈ V
  c_mem : c ∈ V
  z_mem : z ∈ V
  refl : ∀ ξ ∈ aleph1In V, ZFSet.pair ξ ξ ∈ L
  top : ∀ ξ ∈ aleph1In V, ZFSet.pair ξ ∅ ∈ L
  trans : ∀ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V, ∀ ζ ∈ aleph1In V, ZFSet.pair ξ η ∈ L →
    ZFSet.pair η ζ ∈ L → ZFSet.pair ξ ζ ∈ L
  zero : ∀ β, ZFSet.pair ∅ β ∉ D
  colour : ZFSet.IsFunc (aleph1In V) ZFSet.omega c
  label : ZFSet.IsFunc (aleph1In V) (powersetIn V ZFSet.omega) z
  joint : ∀ ζ ∈ aleph1In V, ∀ η ∈ aleph1In V, ZFSet.pair ζ η ∈ L → ∀ n, ZFSet.pair η n ∈ c →
    ∀ u, ZFSet.pair η u ∈ z → ∃ Q ∈ b3FinSubsetsIn V ZFSet.omega, Avoids Q u ∧
      ∀ A : Set ZFSet.{u}, A.Finite → (∀ ξ ∈ A, ξ ∈ aleph1In V ∧ ZFSet.pair ξ n ∈ c ∧
        ∃ u, ZFSet.pair ξ u ∈ z ∧ Avoids Q u) → ∃ s ∈ aleph1In V, ZFSet.pair s ζ ∈ L ∧
          (∀ ξ ∈ A, ZFSet.pair s ξ ∈ L) ∧
            ∀ β, ZFSet.pair s β ∈ D → ZFSet.pair ζ β ∈ D ∨ ∃ ξ ∈ A, ZFSet.pair ξ β ∈ D

/-- The conditions of one colour are directed. -/
def IsDirectedTable (V : Set ZFSet.{u}) [TransitiveModel V] (L D c : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V, ∀ n, ZFSet.pair ξ n ∈ c → ZFSet.pair η n ∈ c →
    ∃ ζ ∈ aleph1In V, ZFSet.pair ζ n ∈ c ∧ ZFSet.pair ζ ξ ∈ L ∧ ZFSet.pair ζ η ∈ L ∧
      ∀ β, ZFSet.pair ζ β ∈ D → ZFSet.pair ξ β ∈ D ∨ ZFSet.pair η β ∈ D

/-- The support of `ξ` is contained in the section of `v` at `∅`. -/
def Ok (O D v ξ : ZFSet.{u}) : Prop := ∀ β ∈ O, ZFSet.pair ξ β ∈ D → ZFSet.pair ∅ β ∈ v

/-- The twist of the order `L`. -/
noncomputable def twist (O L D v : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun ξ η ↦ ¬ Ok O D v η ∨ ZFSet.pair ∅ η ∈ L ∨ (Ok O D v ξ ∧ ZFSet.pair ξ η ∈ L))
    O O

/-- The relation `t` in which the conditions outside the suborder have the values of `∅`. -/
noncomputable def pull (O D v t Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun ξ n ↦ (Ok O D v ξ ∧ ZFSet.pair ξ n ∈ t) ∨ (¬ Ok O D v ξ ∧ ZFSet.pair ∅ n ∈ t))
    O Y

open Classical in
/-- The member of the suborder with which `ξ` is identified. -/
noncomputable def base (O D v ξ : ZFSet.{u}) : ZFSet.{u} := if Ok O D v ξ then ξ else ∅

theorem pair_mem_twist : ZFSet.pair ξ η ∈ twist O L D v ↔ ξ ∈ O ∧ η ∈ O ∧
    (¬ Ok O D v η ∨ ZFSet.pair ∅ η ∈ L ∨ (Ok O D v ξ ∧ ZFSet.pair ξ η ∈ L)) :=
  Filling.pair_mem_pairSep

theorem pair_mem_pull : ZFSet.pair ξ n ∈ pull O D v t Y ↔ ξ ∈ O ∧ n ∈ Y ∧
    ZFSet.pair (base O D v ξ) n ∈ t := by
  refine Filling.pair_mem_pairSep.trans (and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_)
  unfold base
  by_cases h : Ok O D v ξ <;> simp [h]

theorem twist_mem (hO : O ∈ N) (hL : L ∈ N) (hD : D ∈ N) (hv : v ∈ N) : twist O L D v ∈ N := by
  have h0 := empty_mem N
  refine pairSep_mem ?_ hO hO
  unfold Ok
  tvdef

theorem pull_mem (hO : O ∈ N) (hD : D ∈ N) (hv : v ∈ N) (ht : t ∈ N) (hY : Y ∈ N) :
    pull O D v t Y ∈ N := by
  have h0 := empty_mem N
  refine pairSep_mem ?_ hO hY
  unfold Ok
  tvdef

theorem twist_congr {v' : ZFSet.{u}} (h : ∀ β ∈ O, ZFSet.pair ∅ β ∈ v ↔ ZFSet.pair ∅ β ∈ v') :
    twist O L D v = twist O L D v' := by
  have : Ok O D v = Ok O D v' := funext fun ξ ↦ propext (forall₂_congr fun β hβ ↦
    imp_congr_right fun _ ↦ h β hβ)
  unfold twist
  rw [this]

theorem pull_func (h0 : ∅ ∈ O) (ht : ZFSet.IsFunc O Y t) :
    ZFSet.IsFunc O Y (pull O D v t Y) := by
  have hb {ξ : ZFSet.{u}} (hξ : ξ ∈ O) : base O D v ξ ∈ O := by
    unfold base
    split_ifs
    exacts [hξ, h0]
  refine ⟨Filling.pairSep_subset, fun ξ hξ ↦ ?_⟩
  obtain ⟨n, hn, hu⟩ := ht.2 _ (hb hξ)
  exact ⟨n, pair_mem_pull.mpr ⟨hξ, (ZFSet.pair_mem_prod.mp (ht.1 hn)).2, hn⟩,
    fun m hm ↦ hu m (pair_mem_pull.mp hm).2.2⟩

/-- The relation which tells which sets of numbers are disjoint from a finite set. -/
noncomputable def avoidRel (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.pairSep Avoids (b3FinSubsetsIn V ZFSet.omega) (powersetIn V ZFSet.omega)

theorem avoidRel_mem : avoidRel V ∈ V := by
  refine pairSep_mem ?_ (b3FinSubsetsIn_mem omega_mem) (powersetIn_mem omega_mem)
  exact ((PureDelta0.avoids 0 1).toDefinable2 (M := V) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl

namespace IsOrderTable

variable (h : IsOrderTable V L D c z)
include h

omit h in
theorem zero_mem : (∅ : ZFSet.{u}) ∈ aleph1In V := omega_subset_aleph1In ZFSet.omega_zero

omit [TransitiveModel V] h in
theorem ok_base (h0 : ∀ β, ZFSet.pair ∅ β ∉ D) : Ok O D v (base O D v ξ) := by
  unfold base
  split_ifs with h1
  exacts [h1, fun β _ h2 ↦ (h0 β h2).elim]

omit h in
theorem base_mem (hξ : ξ ∈ aleph1In V) : base (aleph1In V) D v ξ ∈ aleph1In V := by
  unfold base
  split_ifs
  exacts [hξ, zero_mem]

/-- The twist is the order of the representatives. -/
theorem twist_iff (hξ : ξ ∈ aleph1In V) (hη : η ∈ aleph1In V) :
    ZFSet.pair ξ η ∈ twist (aleph1In V) L D v ↔
      ZFSet.pair (base (aleph1In V) D v ξ) (base (aleph1In V) D v η) ∈ L := by
  refine pair_mem_twist.trans ?_
  simp only [hξ, hη, true_and]
  unfold base
  have h0 := zero_mem (V := V)
  by_cases h1 : Ok (aleph1In V) D v ξ <;> by_cases h2 : Ok (aleph1In V) D v η <;>
    simp only [h1, h2, ite_true, ite_false, not_true, not_false_iff, true_and, false_and, false_or,
      or_false, true_or, true_iff]
  · exact ⟨fun h3 ↦ h3.elim (h.trans ξ hξ ∅ h0 η hη (h.top ξ hξ)) id, .inr⟩
  · exact h.top ξ hξ
  · exact h.top ∅ h0

/-- If all supports are empty, then the order does not change. -/
theorem twist_eq (hD : ∀ ξ β, ZFSet.pair ξ β ∉ D)
    (hL : L ⊆ ZFSet.prod (aleph1In V) (aleph1In V)) : twist (aleph1In V) L D v = L := by
  have hb (ξ : ZFSet.{u}) : base (aleph1In V) D v ξ = ξ := ite_eq_left fun β _ h1 ↦ (hD ξ β h1).elim
  ext x
  constructor
  · intro hx
    obtain ⟨ξ, hξ, η, hη, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    have := (h.twist_iff hξ hη).mp hx
    rwa [hb, hb] at this
  · intro hx
    obtain ⟨ξ, hξ, η, hη, rfl⟩ := ZFSet.mem_prod.mp (hL hx)
    refine (h.twist_iff hξ hη).mpr ?_
    rwa [hb, hb]

theorem twist_refl (hξ : ξ ∈ aleph1In V) : ZFSet.pair ξ ξ ∈ twist (aleph1In V) L D v :=
  (h.twist_iff hξ hξ).mpr (h.refl _ (base_mem hξ))

theorem twist_top (hξ : ξ ∈ aleph1In V) : ZFSet.pair ξ ∅ ∈ twist (aleph1In V) L D v := by
  refine (h.twist_iff hξ zero_mem).mpr ?_
  rw [show base (aleph1In V) D v ∅ = ∅ by unfold base; split_ifs <;> rfl]
  exact h.top _ (base_mem hξ)

theorem twist_trans (h1 : ZFSet.pair ξ η ∈ twist (aleph1In V) L D v)
    (h2 : ZFSet.pair η ζ ∈ twist (aleph1In V) L D v) :
    ZFSet.pair ξ ζ ∈ twist (aleph1In V) L D v := by
  obtain ⟨hξ, hη, -⟩ := pair_mem_twist.mp h1
  have hζ := (pair_mem_twist.mp h2).2.1
  exact (h.twist_iff hξ hζ).mpr (h.trans _ (base_mem hξ) _ (base_mem hη) _ (base_mem hζ)
    ((h.twist_iff hξ hη).mp h1) ((h.twist_iff hη hζ).mp h2))

/-- A condition with support in the section is below the conditions above it. -/
theorem twist_of_ok (hξ : ξ ∈ aleph1In V) (hη : η ∈ aleph1In V)
    (h1 : ∀ β, ZFSet.pair ξ β ∈ D → ZFSet.pair ∅ β ∈ v)
    (h2 : ZFSet.pair ξ (base (aleph1In V) D v η) ∈ L) :
    ZFSet.pair ξ η ∈ twist (aleph1In V) L D v := by
  refine (h.twist_iff hξ hη).mpr ?_
  rwa [show base (aleph1In V) D v ξ = ξ from ite_eq_left fun β _ hβ ↦ h1 β hβ]

variable (hD : D ⊆ ZFSet.prod (aleph1In V) (aleph1In V))
include hD

/-- The main property of the twist. -/
theorem twist_joint (hζ : ζ ∈ aleph1In V) (hη : η ∈ aleph1In V)
    (hle : ZFSet.pair ζ η ∈ twist (aleph1In V) L D v) {u : ZFSet.{u}}
    (hn : ZFSet.pair η n ∈ pull (aleph1In V) D v c ZFSet.omega)
    (hu : ZFSet.pair η u ∈ pull (aleph1In V) D v z (powersetIn V ZFSet.omega)) :
    ∃ Q ∈ b3FinSubsetsIn V ZFSet.omega, Avoids Q u ∧
      ∀ A : Set ZFSet.{u}, A.Finite → (∀ ξ ∈ A, ξ ∈ aleph1In V ∧
        ZFSet.pair ξ n ∈ pull (aleph1In V) D v c ZFSet.omega ∧
        ∃ u, ZFSet.pair ξ u ∈ pull (aleph1In V) D v z (powersetIn V ZFSet.omega) ∧ Avoids Q u) →
        ∃ s ∈ aleph1In V, ZFSet.pair s ζ ∈ twist (aleph1In V) L D v ∧
          ∀ ξ ∈ A, ZFSet.pair s ξ ∈ twist (aleph1In V) L D v := by
  obtain ⟨Q, hQ, h1, h2⟩ := h.joint _ (base_mem hζ) _ (base_mem hη) ((h.twist_iff hζ hη).mp hle) n
    (pair_mem_pull.mp hn).2.2 u (pair_mem_pull.mp hu).2.2
  refine ⟨Q, hQ, h1, fun A hA hAs ↦ ?_⟩
  obtain ⟨s, hs, h3, h4, h5⟩ := h2 (base (aleph1In V) D v '' A) (hA.image _) (by
    rintro _ ⟨ξ, hξ, rfl⟩
    obtain ⟨h3, h4, u', h5, h6⟩ := hAs ξ hξ
    exact ⟨base_mem h3, (pair_mem_pull.mp h4).2.2, u', (pair_mem_pull.mp h5).2.2, h6⟩)
  have hok (β : ZFSet.{u}) (hβ : ZFSet.pair s β ∈ D) : ZFSet.pair ∅ β ∈ v := by
    have hβO := (ZFSet.pair_mem_prod.mp (hD hβ)).2
    rcases h5 β hβ with h6 | ⟨_, ⟨ξ, -, rfl⟩, h6⟩
    exacts [ok_base h.zero β hβO h6, ok_base h.zero β hβO h6]
  exact ⟨s, hs, h.twist_of_ok hs hζ hok h3, fun ξ hξ ↦
    h.twist_of_ok hs (hAs ξ hξ).1 hok (h4 _ ⟨ξ, hξ, rfl⟩)⟩

/-- The twist is linked. -/
theorem linked {d : EscapeData.{u}} (hW : d.W = aleph1In V) (hZ : d.Z = powersetIn V ZFSet.omega)
    (hF : d.F = b3FinSubsetsIn V ZFSet.omega) : Linked d (twist (aleph1In V) L D v)
      (pull (aleph1In V) D v c ZFSet.omega)
      (pull (aleph1In V) D v z (powersetIn V ZFSet.omega)) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [hW]
    exact pull_func zero_mem h.colour
  · rw [hW, hZ]
    exact pull_func zero_mem h.label
  · rw [hW, hZ, hF]
    intro ζ hζ η hη hle n _ hn u _ hu
    obtain ⟨Q, hQ, h1, h2⟩ := h.twist_joint hD hζ hη hle hn hu
    refine ⟨Q, hQ, h1, fun ξ hξ hξn u' _ hξu hQu ↦ ?_⟩
    obtain ⟨s, hs, h3, h4⟩ := h2 {ξ} (Set.finite_singleton _) (by
      rintro _ rfl
      exact ⟨hξ, hξn, u', hξu, hQu⟩)
    exact ⟨s, hs, h3, h4 ξ rfl⟩

/-- The twist is jointly linked. -/
theorem jointlyLinked : JointlyLinked (aleph1In V) (twist (aleph1In V) L D v)
    (pull (aleph1In V) D v c ZFSet.omega) (pull (aleph1In V) D v z (powersetIn V ZFSet.omega))
      (powersetIn V ZFSet.omega) (b3FinSubsetsIn V ZFSet.omega) (avoidRel V) where
  color ξ hξ := by
    have hf := pull_func (D := D) (v := v) zero_mem h.colour
    obtain ⟨n, hn, -⟩ := hf.2 ξ hξ
    exact ⟨n, (ZFSet.pair_mem_prod.mp (hf.1 hn)).2, hn⟩
  label ξ hξ := by
    have hf := pull_func (D := D) (v := v) zero_mem h.label
    obtain ⟨n, hn, -⟩ := hf.2 ξ hξ
    exact ⟨n, (ZFSet.pair_mem_prod.mp (hf.1 hn)).2, hn⟩
  joint ζ hζ η hη hle n _ hn u hu' hu := by
    obtain ⟨Q, hQ, h1, h2⟩ := h.twist_joint hD hζ hη hle hn hu
    refine ⟨Q, hQ, Filling.pair_mem_pairSep.mpr ⟨hQ, hu', h1⟩, fun A hA hAs ↦ h2 A hA
      fun ξ hξ ↦ ?_⟩
    obtain ⟨h3, h4, u', -, h5, h6⟩ := hAs ξ hξ
    exact ⟨h3, h4, u', h5, (Filling.pair_mem_pairSep.mp h6).2.2⟩

/-- If the conditions of each colour are directed, then the twist is centred. -/
theorem isCentring (hdir : IsDirectedTable V L D c) (hN : V ⊆ N) (hv : v ∈ N) :
    ∃ I W, IsCentring N (aleph1In V) (twist (aleph1In V) L D v) I W := by
  have hO := hN (aleph1In_mem (M := V))
  have hw := omega_mem (M := N)
  have hc := pull_mem hO (hN h.D_mem) hv (hN h.c_mem) hw
  have hf := pull_func (D := D) (v := v) zero_mem h.colour
  have hm (ξ n : ZFSet.{u}) := pair_mem_pull (O := aleph1In V) (D := D) (v := v) (t := c)
    (Y := ZFSet.omega) (ξ := ξ) (n := n)
  generalize pull (aleph1In V) D v c ZFSet.omega = c' at *
  have hsub : ZFSet.sep (fun n ↦ ∃ ξ ∈ aleph1In V, ZFSet.pair ξ n ∈ c') ZFSet.omega ⊆
      ZFSet.omega := ZFSet.sep_subset
  have hI : ZFSet.sep (fun n ↦ ∃ ξ ∈ aleph1In V, ZFSet.pair ξ n ∈ c') ZFSet.omega ∈ N :=
    sep_mem_of_definable (by tvdef) hw
  refine ⟨_, ZFSet.pairSep (fun n ξ ↦ ZFSet.pair ξ n ∈ c') ZFSet.omega (aleph1In V), hI,
    pairSep_mem (by tvdef) hw hO, hasInjectionIn_of_subset hI hsub, fun ξ hξ ↦ ?_, fun n hn ↦ ?_,
      fun n _ ξ hξ η hη h1 h2 ↦ ?_⟩
  · obtain ⟨n, hn, -⟩ := hf.2 ξ hξ
    have hnw := (ZFSet.pair_mem_prod.mp (hf.1 hn)).2
    exact ⟨n, ZFSet.mem_sep.mpr ⟨hnw, ξ, hξ, hn⟩, Filling.pair_mem_pairSep.mpr ⟨hnw, hξ, hn⟩⟩
  · obtain ⟨hnw, ξ, hξ, h1⟩ := ZFSet.mem_sep.mp hn
    exact ⟨ξ, hξ, Filling.pair_mem_pairSep.mpr ⟨hnw, hξ, h1⟩⟩
  · obtain ⟨hnw, -, h1⟩ := Filling.pair_mem_pairSep.mp h1
    obtain ⟨-, -, h2⟩ := Filling.pair_mem_pairSep.mp h2
    obtain ⟨ζ, hζ, h3, h4, h5, h6⟩ := hdir _ (base_mem hξ) _ (base_mem hη) n
      ((hm _ _).mp h1).2.2 ((hm _ _).mp h2).2.2
    have hok (β : ZFSet.{u}) (hβ : ZFSet.pair ζ β ∈ D) : ZFSet.pair ∅ β ∈ v := by
      have hβO := (ZFSet.pair_mem_prod.mp (hD hβ)).2
      rcases h6 β hβ with h7 | h7
      exacts [ok_base h.zero β hβO h7, ok_base h.zero β hβO h7]
    refine ⟨ζ, hζ, Filling.pair_mem_pairSep.mpr ⟨hnw, hζ, (hm _ _).mpr ⟨hζ, hnw, ?_⟩⟩,
      h.twist_of_ok hζ hξ hok h4, h.twist_of_ok hζ hη hok h5⟩
    rwa [show base (aleph1In V) D v ζ = ζ from ite_eq_left fun β _ hβ ↦ hok β hβ]

end IsOrderTable

end TopologyByExample.IndependentSplitting
