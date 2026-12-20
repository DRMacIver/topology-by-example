/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTwistedBase
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.LeafBundle017
import TopologyByExample.Theorems.PiCharts

/-!
# Universal cover of the twisted sphere bundle

The deck generator translates the real line by π and acts antipodally on
the two-sphere. Its square is the usual deck generator of the circle.
The sphere antipode alone descends to a fixed-point-free involution.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWTwisted

open Topology CWManifolds CWComplexes
open CWDihedral (S G antipode antipode_ne antipode_antipode continuous_antipode)
open scoped Real

/-- The total space of the universal cover. -/
abbrev U := ℝ × S

/-- First wrap the line around the circle, then take the double cover. -/
def p (u : U) : B := q (Circle.exp u.1, u.2)

/-- The deck group, in multiplicative notation. -/
abbrev Deck := Multiplicative ℤ

/-- Reduction modulo two. -/
def parity : Deck →* G where
  toFun n := Multiplicative.ofAdd (n.toAdd : ZMod 2)
  map_one' := by apply Multiplicative.toAdd.injective; simp
  map_mul' n m := by apply Multiplicative.toAdd.injective; simp

/-- The nontrivial element acts antipodally on a single sphere. -/
local instance : MulAction G S := antipodalAction 2
local instance : ContinuousConstSMul G S := isQuotientCoveringMap_ofSphere.toContinuousConstSMul

/-- Translating through an odd multiple of π also changes the sign on the sphere. -/
def act (n : Deck) (u : U) : U := (u.1 + n.toAdd * π, parity n • u.2)

/-- The deck transformations of the infinite cyclic cover. -/
scoped instance deckAction : MulAction Deck U where
  smul := act
  one_smul u := by
    change act 1 u = u
    simp [act]
  mul_smul n m u := by
    change act (n * m) u = act n (act m u)
    simp [act, mul_smul]
    ring

scoped instance continuousDeck : ContinuousConstSMul Deck U where
  continuous_const_smul n := by
    change Continuous (act n)
    unfold act
    fun_prop

private theorem parity_even (k : ℤ) : parity (Multiplicative.ofAdd (2 * k)) = 1 := by
  apply Multiplicative.toAdd.injective
  change ((2 * k : ℤ) : ZMod 2) = 0
  simp [show (2 : ZMod 2) = 0 by decide]

private theorem parity_odd (k : ℤ) :
    parity (Multiplicative.ofAdd (2 * k + 1)) = CWDihedral.flip := by
  apply Multiplicative.toAdd.injective
  change ((2 * k + 1 : ℤ) : ZMod 2) = 1
  simp [show (2 : ZMod 2) = 0 by decide]

private theorem exp_add_pi (t : ℝ) : Circle.exp (t + π) = -Circle.exp t := by
  have h : Circle.exp π = -1 := by
    apply Subtype.ext
    rw [Circle.coe_exp, Complex.exp_mul_I]
    simp only [Complex.cos_pi, Complex.sin_pi, zero_mul, add_zero, Circle.coe_neg, Circle.coe_one]
  rw [Circle.exp_add, h]
  apply Subtype.ext
  simp

private theorem orbit_p (u v : U) : p u = p v ↔ u ∈ MulAction.orbit Deck v := by
  rw [p, p, q_eq]
  simp only [Prod.mk.injEq, ← exp_add_pi, Circle.exp_eq_exp]
  constructor
  · rintro (⟨⟨k, hk⟩, hs⟩ | ⟨⟨k, hk⟩, hs⟩)
    · refine ⟨Multiplicative.ofAdd (2 * k), ?_⟩
      change act (Multiplicative.ofAdd (2 * k)) v = u
      simp only [act, parity_even, one_smul, ← hs, toAdd_ofAdd]
      exact Prod.ext (by dsimp; rw [hk]; push_cast; ring) rfl
    · refine ⟨Multiplicative.ofAdd (2 * k + 1), ?_⟩
      change act (Multiplicative.ofAdd (2 * k + 1)) v = u
      simp only [act, parity_odd, toAdd_ofAdd]
      exact Prod.ext (by dsimp; rw [hk]; push_cast; ring) hs.symm
  · rintro ⟨n, rfl⟩
    simp only [show n • v = act n v from rfl]
    obtain ⟨k, rfl | rfl⟩ :
        ∃ k : ℤ, n = Multiplicative.ofAdd (2 * k) ∨ n = Multiplicative.ofAdd (2 * k + 1) := by
      refine ⟨n.toAdd / 2, ?_⟩
      simp only [← Multiplicative.toAdd.injective.eq_iff, toAdd_ofAdd]
      omega
    · left
      simp only [act, parity_even, one_smul, toAdd_ofAdd, and_true]
      exact ⟨k, by push_cast; ring⟩
    · right
      refine ⟨⟨k, by simp only [act, toAdd_ofAdd]; push_cast; ring⟩, ?_⟩
      simp only [act, parity_odd]
      rfl

/-- A strip of width π misses every nontrivial translate. -/
theorem universalCover : IsQuotientCoveringMap p Deck := by
  have h := Circle.isAddQuotientCoveringMap_exp.isOpenQuotientMap.prodMap
    (IsOpenQuotientMap.id (X := S))
  refine
    { toIsQuotientMap := cover.toIsQuotientMap.comp h.isQuotientMap
      continuous_const_smul := continuous_const_smul
      apply_eq_iff_mem_orbit := orbit_p _ _
      disjoint := fun u ↦ ?_ }
  refine ⟨Prod.fst ⁻¹' Set.Ioo (u.1 - π / 2) (u.1 + π / 2),
    continuous_fst.continuousAt.preimage_mem_nhds
      (Ioo_mem_nhds (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])), ?_⟩
  rintro n ⟨_, ⟨v, hv, rfl⟩, hw⟩
  change u.1 - π / 2 < v.1 ∧ v.1 < u.1 + π / 2 at hv
  change u.1 - π / 2 < v.1 + n.toAdd * π ∧ v.1 + n.toAdd * π < u.1 + π / 2 at hw
  have hn : (-1 : ℝ) < n.toAdd ∧ (n.toAdd : ℝ) < 1 := by
    constructor <;> apply (mul_lt_mul_iff_left₀ Real.pi_pos).mp <;> linarith
  have hz : -1 < n.toAdd ∧ n.toAdd < 1 := by exact_mod_cast hn
  apply Multiplicative.toAdd.injective
  change n.toAdd = 0
  omega

/-- Products preserve simple connectivity. -/
theorem simplyConnected : SimplyConnectedSpace U :=
  prod_simplyConnected_iff.mpr ⟨contractible_simplyConnected, sphere_simplyConnected⟩

/-- Monodromy identifies the fundamental group at each point with the integers. -/
def fundamentalGroup (x : B) : FundamentalGroup B x ≃* Deck := by
  have := simplyConnected
  let u := (universalCover.surjective x).choose
  let a : ↥(p ⁻¹' {x}) := ⟨u, (universalCover.surjective x).choose_spec⟩
  exact (universalCover.fundamentalGroupEquiv a).trans (MulEquiv.inv' Deck).symm

/-- The infinite cyclic fundamental group is abelian. -/
theorem abelian : AbelianFundamentalGroupSpace B :=
  ⟨fun x a b ↦ by
    apply (fundamentalGroup x).injective
    rw [map_mul, map_mul, mul_comm]⟩

/-- The universal cover has infinitely many sheets. -/
theorem infinite : ¬FiniteFundamentalGroupSpace B := by
  intro h
  obtain ⟨x⟩ := pathConnected.nonempty
  have := h.out x
  have : Finite Deck := Finite.of_equiv _ (fundamentalGroup x).toEquiv
  have : Finite ℤ := Finite.of_equiv _ Multiplicative.toAdd
  exact not_finite ℤ

/-- The integers have no nontrivial elements of finite order. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace B :=
  ⟨fun x g n hn hg ↦ by
    let e := fundamentalGroup x
    apply e.injective
    rw [map_one]
    apply Multiplicative.toAdd.injective
    have h := congrArg (fun u ↦ Multiplicative.toAdd (e u)) hg
    simp only [map_pow, map_one, toAdd_pow, toAdd_one, nsmul_eq_mul] at h
    exact (mul_eq_zero.mp h).resolve_left (Nat.cast_ne_zero.mpr hn)⟩

/-- The universal cover retracts onto the sphere. -/
theorem not_aspherical : ¬AsphericalSpace B := by
  have := sphere_simplyConnected
  intro h
  exact sphere_not_aspherical (prod_aspherical_iff.mp
    (aspherical_of_isCoveringMap_aspherical universalCover.isCoveringMap)).2

/-- Product charts descend to three-dimensional charts on the bundle. -/
theorem chart (x : B) : LocalModels.At x (Fin 3 → ℝ) := by
  obtain ⟨u, rfl⟩ := universalCover.surjective x
  obtain ⟨f, hf, hp⟩ := universalCover.isCoveringMap.isLocalHomeomorph u
  have ht := (LocalModels.self u.1).change (_root_.Homeomorph.funUnique (Fin 1) ℝ).symm
  have hs := (LocalModels.from_charts (M := EuclideanSpace ℝ (Fin 2)) u.2).change
    (LocalModels.coords 2)
  obtain ⟨e, he⟩ := (ht.prod hs).change (Fin.appendHomeomorph 1 2)
  refine ⟨f.symm.trans e, ?_⟩
  rw [hp, OpenPartialHomeomorph.trans_source]
  exact ⟨f.map_source hf, by simpa [f.left_inv hf] using he⟩

/-- Compactness and the charts give a manifold without boundary. -/
theorem manifold : LocalModels.Manifold false B := by
  have hc : LocalModels.Fixed false B := ⟨3, chart⟩
  have := compact
  exact ⟨hc, t2, hc.withBoundary.variable.second_countable⟩

/-- Local ball homeomorphisms act transitively on this connected manifold. -/
theorem homogeneous : HomogeneousSpace B := by
  have := connected
  have := compact
  have := t2
  have := LocalModels.slh manifold.1.variable
  have : OpenOrbitsSpace B := HomeoGroups.slh_openOrbits
  exact HomeoGroups.openOrbits_connected_homogeneous

/-- The antipode on the sphere factor alone. -/
def vertical (e : E) : E := (e.1, antipode e.2)

/-- The fibrewise antipode is continuous upstairs. -/
theorem continuous_vertical : Continuous vertical :=
  continuous_fst.prodMk (continuous_antipode.comp continuous_snd)

/-- The fibrewise antipode descends to a fixed-point-free involution. -/
theorem not_hfpp : ¬HomeomorphismFixedPointProperty B := by
  let a : B → B := Quotient.lift (q ∘ vertical) (by
    intro e e' h
    change q (vertical e) = q (vertical e')
    rcases (q_eq e e').mp (Quotient.sound h) with rfl | rfl
    · rfl
    · exact (q_eq _ _).mpr (Or.inr rfl))
  have ha : Continuous a := cover.toIsQuotientMap.continuous_iff.mpr
    (continuous_q.comp continuous_vertical)
  have hi : Function.Involutive a := by
    intro b
    obtain ⟨e, rfl⟩ := cover.surjective b
    change q (vertical (vertical e)) = q e
    simp only [vertical, antipode_antipode, Prod.mk.eta]
  let f : B ≃ₜ B := ⟨⟨a, a, hi, hi⟩, ha, ha⟩
  intro h
  obtain ⟨b, hb⟩ := h.out f
  obtain ⟨e, rfl⟩ := cover.surjective b
  rcases (q_eq (vertical e) e).mp hb with he | he
  · exact antipode_ne e.2 (congrArg Prod.snd he)
  · exact Circle.neg_ne_self e.1 (congrArg Prod.fst he.symm)

end TopologyByExample.CWTwisted
