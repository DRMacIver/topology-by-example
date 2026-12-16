/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Algebra.Group.End
import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.Real.Pi.Irrational
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Rat.Denumerable
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Algebra.Indicator
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Instances.EReal.Lemmas
public import Mathlib.Topology.Instances.Irrational
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.IsLUB
public import Mathlib.Topology.Order.Real
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Spaces.General.Bundle03`

Consolidated from 18 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.OpenDense
section _Consolidated_001

/-!
# The topology of dense open sets

Retain the empty set and all dense open sets of the original space.
Two nonempty open sets always meet in this topology, while every originally
closed set with empty interior stays closed.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Spaces.OpenDense

/-- The original points with the coarser topology of dense open sets. -/
def X (A : Type) := A

variable {A : Type}

/-- The identity on the underlying points, from the original to the coarser topology. -/
def f : A → X A := fun a ↦ a

theorem bijective : Function.Bijective (f (A := A)) :=
  ⟨fun _ _ he ↦ he, fun x ↦ ⟨x, rfl⟩⟩

instance [Nontrivial A] : Nontrivial (X A) := bijective.injective.nontrivial

variable [TopologicalSpace A]

instance : TopologicalSpace (X A) where
  IsOpen U := IsOpen (f ⁻¹' U) ∧ (U.Nonempty → Dense (f ⁻¹' U))
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ dense_univ⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, ?_⟩
    rintro ⟨x, hx, hy⟩
    exact (hu.2 ⟨x, hx⟩).inter_of_isOpen_left (hv.2 ⟨x, hy⟩) hu.1
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    rintro ⟨x, hx⟩
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    exact ((hs U hu).2 ⟨x, hxu⟩).mono (preimage_mono (subset_sUnion_of_mem hu))

/-- Every retained open set was originally open. -/
theorem continuous_f : Continuous (f (A := A)) :=
  continuous_def.mpr fun _ hu ↦ hu.1

/-- A closed set with empty interior stays closed. -/
theorem closed_image (S : Set A) (hc : IsClosed S) (hi : interior S = ∅) :
    IsClosed (f '' S) := by
  rw [← isOpen_compl_iff]
  change IsOpen (f ⁻¹' (f '' S)ᶜ) ∧ ((f '' S)ᶜ.Nonempty → Dense (f ⁻¹' (f '' S)ᶜ))
  rw [preimage_compl, preimage_image_eq S bijective.injective]
  exact ⟨hc.isOpen_compl, fun _ ↦ interior_eq_empty_iff_dense_compl.mp hi⟩

instance : PreirreducibleSpace (X A) := by
  apply PreirreducibleSpace.of_forall_nonempty_inter
  intro U V hu hv hn hm
  obtain ⟨x, hx, hy⟩ := (hv.2 hm).inter_open_nonempty _ hu.1 (hn.preimage bijective.surjective)
  exact ⟨f x, hx, hy⟩

/-- The whole space is irreducible and cannot have a generic point in the T₁ case. -/
theorem notSober [Nontrivial A] [T1Space (X A)] : ¬SoberSpace (X A) := by
  intro h
  have : IrreducibleSpace (X A) := { toNonempty := inferInstance }
  obtain ⟨x, hx⟩ := exists_ne (genericPoint (X A))
  exact hx (specializes_iff_eq.mp (genericPoint_specializes x)).symm

end TopologyByExample.Spaces.OpenDense

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.PolSpace
section _Consolidated_002

/-!
# Pol's refinement of the countable power of the first uncountable ordinal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal TopologicalSpace

namespace TopologyByExample.Pol

/-- A countable ordinal. -/
abbrev Level := (Ordinal.omega 1 : Ordinal.{0}).ToType

/-- A sequence of countable ordinals with Pol's topology. -/
structure Space where
  /-- The sequence of coordinates. -/
  coord : ℕ → Level

/-- All coordinates lie below the same bound. -/
def initial (a : Level) : Set Space := {x | ∀ n, x.coord n < a}

noncomputable section

/-- The coordinate ordinals carry the discrete topology in the product. -/
local instance : TopologicalSpace Level := ⊥
local instance : DiscreteTopology Level := ⟨rfl⟩

instance : TopologicalSpace Space :=
  induced Space.coord inferInstance ⊓ generateFrom (Set.range initial)

theorem isOpen_initial (a : Level) : IsOpen (initial a) :=
  (inf_le_right : (inferInstance : TopologicalSpace Space) ≤ _) _
    (isOpen_generateFrom_of_mem ⟨a, rfl⟩)

theorem submetrizable : SubmetrizableSpace Space := by
  refine ⟨_, inf_le_left, ?_⟩
  let : TopologicalSpace Space := induced Space.coord inferInstance
  exact (Topology.IsEmbedding.induced (f := Space.coord)
    (fun ⟨x⟩ ⟨y⟩ h ↦ by cases h; rfl)).metrizableSpace

theorem cardinality : #Space = 𝔠 := by
  let e : Space ≃ (ℕ → Level) := ⟨Space.coord, Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, mk_arrow, lift_id, lift_id, mk_nat, mk_toType, Ordinal.card_omega]
  exact le_antisymm ((power_le_power_right aleph_one_le_continuum).trans_eq continuum_power_aleph0)
    (two_power_aleph0.symm.trans_le (power_le_power_right (by
      exact le_trans (by simp) aleph0_lt_aleph_one.le)))

theorem isolated : HasIsolatedPoint Space := by
  have h : (1 : Ordinal.{0}) < Ordinal.omega 1 :=
    Ordinal.one_lt_omega0.trans Ordinal.omega0_lt_omega_one
  let z : Level := Ordinal.ToType.mk ⟨0, zero_lt_one.trans h⟩
  let a : Level := Ordinal.ToType.mk ⟨1, h⟩
  let p : Space := ⟨fun _ ↦ z⟩
  refine ⟨p, ?_⟩
  have he : initial a = {p} := by
    ext x
    constructor
    · intro hx
      apply Set.mem_singleton_iff.mpr
      suffices x.coord = p.coord by cases x; exact congrArg Space.mk this
      funext n
      apply Ordinal.ToType.mk.symm.injective
      have hn := Ordinal.ToType.mk.symm.strictMono (hx n)
      simp only [a, OrderIso.symm_apply_apply] at hn
      simp only [p, z, OrderIso.symm_apply_apply]
      let b := (Ordinal.ToType.mk.symm (x.coord n)).val
      have hb : b < 1 := hn
      have eq : (⟨b, hb⟩ : Set.Iio (1 : Ordinal.{0})) = ⟨0, zero_lt_one' Ordinal⟩ :=
        Subsingleton.elim _ _
      have hzero : b = 0 := congrArg Subtype.val eq
      exact Subtype.ext hzero
    · rintro rfl n
      exact Ordinal.ToType.mk.strictMono (Subtype.mk_lt_mk.mpr zero_lt_one)
  rw [← he]
  exact isOpen_initial a

end
end TopologyByExample.Pol

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.RatApex
section _Consolidated_003

/-!
# A countable sequentially discrete space with a dispersion point

The space `TopologyByExample.RatApex`.

Call a set `F` of rationals small if its closure in `ℝ` is countable. Refine the topology of `ℚ`
so that a neighbourhood of `q` contains all rationals near `q` outside a small set not containing
`q`, and adjoin an apex whose neighbourhoods contain all rationals outside a small set. A small
set has dense complement in `ℝ`, so every neighbourhood of the apex meets every nonempty open set
and the space is connected; cutting at irrationals shows that removing the apex leaves a totally
disconnected space. Every sequence of rationals has a subsequence converging in the extended
reals, and the range of such a subsequence is small, so it can be deleted from a neighbourhood
of any point outside it: no sequence converges nontrivially. The space is countable and the
apex is not isolated, so the whole space and the set of rationals are countable dense sets that
no homeomorphism carries onto each other.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

namespace RatApex

/-- A set of rationals is small if its closure in `ℝ` is countable. -/
def IsSmallRat (F : Set ℚ) : Prop := (closure (((↑) : ℚ → ℝ) '' F)).Countable

theorem isSmallRat_empty : IsSmallRat ∅ := by simp [IsSmallRat]

theorem IsSmallRat.union {F G : Set ℚ} (hF : IsSmallRat F) (hG : IsSmallRat G) :
    IsSmallRat (F ∪ G) := by
  unfold IsSmallRat at *
  rw [image_union, closure_union]
  exact hF.union hG

/-- Near any rational there are rationals outside a given small set. -/
theorem IsSmallRat.exists_near_notMem {F : Set ℚ} (hF : IsSmallRat F) (q : ℚ) {ε : ℝ}
    (hε : 0 < ε) : ∃ r : ℚ, |(r : ℝ) - q| < ε ∧ r ∉ F := by
  have hd : Dense (closure (((↑) : ℚ → ℝ) '' F))ᶜ := hF.dense_compl ℝ
  obtain ⟨y, hyB, hyC⟩ := hd.inter_open_nonempty (Metric.ball (q : ℝ) ε) Metric.isOpen_ball
    ⟨q, Metric.mem_ball_self hε⟩
  obtain ⟨r, hr⟩ := Rat.denseRange_cast.exists_mem_open
    (isClosed_closure.isOpen_compl.inter Metric.isOpen_ball) ⟨y, hyC, hyB⟩
  refine ⟨r, ?_, fun hrF ↦ hr.1 (subset_closure (mem_image_of_mem _ hrF))⟩
  simpa [Real.dist_eq] using hr.2

/-- Every sequence of rationals has a subsequence with small range. -/
theorem exists_strictMono_isSmallRat (w : ℕ → ℚ) :
    ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ IsSmallRat (range (w ∘ ψ)) := by
  let t : ℕ → EReal := fun n ↦ ((w n : ℝ) : EReal)
  obtain ⟨L, -, ψ, hψ, hL⟩ := isCompact_univ.tendsto_subseq (x := t) fun _ ↦ mem_univ _
  refine ⟨ψ, hψ, ?_⟩
  have hK : IsClosed (((↑) : ℝ → EReal) ⁻¹' insert L (range (t ∘ ψ))) :=
    hL.isCompact_insert_range.isClosed.preimage continuous_coe_real_ereal
  have hsub : ((↑) : ℚ → ℝ) '' range (w ∘ ψ) ⊆
      ((↑) : ℝ → EReal) ⁻¹' insert L (range (t ∘ ψ)) := by
    rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
    exact Or.inr ⟨n, rfl⟩
  refine Countable.mono ((closure_minimal hsub hK).trans ?_)
    (((subsingleton_singleton (a := L)).preimage EReal.coe_injective).countable.union
      (countable_range fun n ↦ (w (ψ n) : ℝ)))
  rintro r (hr | ⟨n, hn⟩)
  · exact Or.inl hr
  · exact Or.inr ⟨n, EReal.coe_injective hn⟩

end RatApex

/-- The rationals with the small-deletion topology and an apex. -/
def RatApex : Type := Option ℚ

namespace RatApex

/-- The rational points. -/
def e : ℚ → RatApex := Option.some

/-- The apex. -/
def p : RatApex := Option.none

theorem e_injective : Function.Injective e := Option.some_injective _

theorem e_ne_p (q : ℚ) : e q ≠ p := Option.some_ne_none q

theorem eq_p_or_exists (w : RatApex) : w = p ∨ ∃ q, w = e q := by
  cases w with
  | none => exact .inl rfl
  | some q => exact .inr ⟨q, rfl⟩

instance : TopologicalSpace RatApex where
  IsOpen O := (∀ q, e q ∈ O → ∃ ε > (0 : ℝ), ∃ F, IsSmallRat F ∧ q ∉ F ∧
      ∀ r : ℚ, |(r : ℝ) - q| < ε → r ∉ F → e r ∈ O) ∧
    (p ∈ O → ∃ F, IsSmallRat F ∧ ∀ r ∉ F, e r ∈ O)
  isOpen_univ := ⟨fun _ _ ↦ ⟨1, one_pos, ∅, isSmallRat_empty, notMem_empty _,
    fun _ _ _ ↦ mem_univ _⟩, fun _ ↦ ⟨∅, isSmallRat_empty, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter O W hO hW := by
    refine ⟨fun q hq ↦ ?_, fun hp ↦ ?_⟩
    · obtain ⟨ε, hε, F, hF, hqF, hO'⟩ := hO.1 q hq.1
      obtain ⟨δ, hδ, G, hG, hqG, hW'⟩ := hW.1 q hq.2
      refine ⟨min ε δ, lt_min hε hδ, F ∪ G, hF.union hG, fun h ↦ h.elim hqF hqG,
        fun r hr hrFG ↦ ⟨hO' r (hr.trans_le (min_le_left _ _)) fun h ↦ hrFG (.inl h),
          hW' r (hr.trans_le (min_le_right _ _)) fun h ↦ hrFG (.inr h)⟩⟩
    · obtain ⟨F, hF, hO'⟩ := hO.2 hp.1
      obtain ⟨G, hG, hW'⟩ := hW.2 hp.2
      exact ⟨F ∪ G, hF.union hG, fun r hr ↦ ⟨hO' r fun h ↦ hr (.inl h),
        hW' r fun h ↦ hr (.inr h)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun q ⟨O, hO, hq⟩ ↦ ?_, fun ⟨O, hO, hp⟩ ↦ ?_⟩
    · obtain ⟨ε, hε, F, hF, hqF, hO'⟩ := (hS O hO).1 q hq
      exact ⟨ε, hε, F, hF, hqF, fun r hr hrF ↦ ⟨O, hO, hO' r hr hrF⟩⟩
    · obtain ⟨F, hF, hO'⟩ := (hS O hO).2 hp
      exact ⟨F, hF, fun r hr ↦ ⟨O, hO, hO' r hr⟩⟩

/-- Deleting a small set of rationals leaves a neighbourhood of the apex. -/
theorem isOpen_insert_p_image {F : Set ℚ} (hF : IsSmallRat F) :
    IsOpen (insert p (e '' Fᶜ)) := by
  refine ⟨fun q hq ↦ ?_, fun _ ↦ ⟨F, hF, fun r hr ↦ .inr ⟨r, hr, rfl⟩⟩⟩
  have hqF : q ∉ F := by
    rcases hq with h | ⟨r, hr, h⟩
    · exact (e_ne_p q h).elim
    · rwa [← e_injective h]
  exact ⟨1, one_pos, F, hF, hqF, fun r _ hr ↦ .inr ⟨r, hr, rfl⟩⟩

/-- The rationals below a real number. -/
def below (c : ℝ) : Set RatApex := {w | ∃ r : ℚ, w = e r ∧ (r : ℝ) < c}

/-- The rationals above a real number. -/
def above (c : ℝ) : Set RatApex := {w | ∃ r : ℚ, w = e r ∧ c < r}

theorem isOpen_below (c : ℝ) : IsOpen (below c) := by
  refine ⟨fun q ⟨q', h, hq⟩ ↦ ?_, fun ⟨_, h, _⟩ ↦ (e_ne_p _ h.symm).elim⟩
  rw [e_injective h] at *
  refine ⟨c - q', by linarith, ∅, isSmallRat_empty, notMem_empty _, fun r hr _ ↦
    ⟨r, rfl, ?_⟩⟩
  linarith [le_abs_self ((r : ℝ) - q')]

theorem isOpen_above (c : ℝ) : IsOpen (above c) := by
  refine ⟨fun q ⟨q', h, hq⟩ ↦ ?_, fun ⟨_, h, _⟩ ↦ (e_ne_p _ h.symm).elim⟩
  rw [e_injective h] at *
  refine ⟨q' - c, by linarith, ∅, isSmallRat_empty, notMem_empty _, fun r hr _ ↦
    ⟨r, rfl, ?_⟩⟩
  linarith [neg_abs_le ((r : ℝ) - q')]

theorem preconnectedSpace : PreconnectedSpace RatApex := by
  have key : ∀ C : Set RatApex, IsClopen C → p ∈ C → C = univ := by
    intro C hC hpC
    obtain ⟨F, hF, hFC⟩ := hC.isOpen.2 hpC
    rw [eq_univ_iff_forall]
    intro w
    rcases eq_p_or_exists w with rfl | ⟨q, rfl⟩
    · exact hpC
    · by_contra hw
      obtain ⟨ε, hε, G, hG, -, hGC⟩ := hC.compl.isOpen.1 q hw
      obtain ⟨r, hr, hrFG⟩ := (hF.union hG).exists_near_notMem q hε
      exact hGC r hr (fun h ↦ hrFG (.inr h)) (hFC r fun h ↦ hrFG (.inl h))
  rw [preconnectedSpace_iff_clopen]
  intro C hC
  by_cases hpC : p ∈ C
  · exact Or.inr (key C hC hpC)
  · left
    simpa using key Cᶜ hC.compl hpC

theorem isTotallyDisconnected_compl_p : IsTotallyDisconnected ({p}ᶜ : Set RatApex) := by
  intro t ht htc a ha b hb
  by_contra hab
  obtain ⟨x, rfl⟩ := (eq_p_or_exists a).resolve_left (ht ha)
  obtain ⟨y, rfl⟩ := (eq_p_or_exists b).resolve_left (ht hb)
  have hxy : (x : ℝ) ≠ y := fun h ↦ hab (by rw [Rat.cast_injective h])
  have main : ∀ u v : ℚ, e u ∈ t → e v ∈ t → (u : ℝ) < v → False := by
    intro u v hu hv huv
    obtain ⟨c, hc, huc, hcv⟩ := exists_irrational_btwn huv
    have hcover : t ⊆ below c ∪ above c := by
      intro w hw
      obtain ⟨r, rfl⟩ := (eq_p_or_exists w).resolve_left (ht hw)
      rcases lt_or_gt_of_ne (hc.ne_rat r).symm with h | h
      · exact .inl ⟨r, rfl, h⟩
      · exact .inr ⟨r, rfl, h⟩
    obtain ⟨w, -, ⟨r, rfl, hr⟩, ⟨r', hr', hr'c⟩⟩ := htc (below c) (above c) (isOpen_below c)
      (isOpen_above c) hcover ⟨e u, hu, u, rfl, huc⟩ ⟨e v, hv, v, rfl, hcv⟩
    rw [e_injective hr'] at hr
    linarith
  rcases lt_or_gt_of_ne hxy with h | h
  · exact main x y ha hb h
  · exact main y x hb ha h

instance : HasDispersionPoint RatApex :=
  { toPreconnectedSpace := preconnectedSpace
    exists_point := ⟨p, isTotallyDisconnected_compl_p⟩ }

theorem not_tendsto {v : ℕ → RatApex} {x : RatApex} (hv : Tendsto v atTop (𝓝 x))
    (he : ∀ n, ∃ r, v n = e r) (hne : ∀ n, v n ≠ x) : False := by
  choose w hw using he
  obtain ⟨ψ, hψ, hF⟩ := exists_strictMono_isSmallRat w
  have hxW : x ∈ insert p (e '' (range (w ∘ ψ))ᶜ) := by
    rcases eq_p_or_exists x with rfl | ⟨q, rfl⟩
    · exact .inl rfl
    · refine .inr ⟨q, ?_, rfl⟩
      rintro ⟨n, hn⟩
      exact hne (ψ n) (by rw [hw, ← hn]; rfl)
  obtain ⟨n, hn⟩ := ((hv.comp hψ.tendsto_atTop).eventually
    ((isOpen_insert_p_image hF).mem_nhds hxW)).exists
  simp only [Function.comp_apply, hw] at hn
  rcases hn with h | ⟨r, hr, h⟩
  · exact e_ne_p _ h
  · exact hr ⟨n, (e_injective h).symm⟩

instance : SequentiallyDiscreteSpace RatApex where
  eventually_eq_of_tendsto u x hu := by
    by_contra h
    rw [not_eventually] at h
    obtain ⟨φ, hφ, hne⟩ := extraction_of_frequently_atTop h
    have hv := hu.comp hφ.tendsto_atTop
    have hev : ∀ᶠ n in atTop, ∃ r, (u ∘ φ) n = e r := by
      rcases eq_p_or_exists x with rfl | ⟨q, rfl⟩
      · exact Eventually.of_forall fun n ↦ (eq_p_or_exists _).resolve_left (hne n)
      · have hO : IsOpen (range e) := by
          refine ⟨fun q _ ↦ ⟨1, one_pos, ∅, isSmallRat_empty, notMem_empty _,
            fun r _ _ ↦ ⟨r, rfl⟩⟩, fun ⟨r, hr⟩ ↦ (e_ne_p r hr).elim⟩
        filter_upwards [hv.eventually (hO.mem_nhds ⟨q, rfl⟩)] with n ⟨r, hr⟩
        exact ⟨r, hr.symm⟩
    obtain ⟨N, hN⟩ := eventually_atTop.1 hev
    exact not_tendsto ((tendsto_add_atTop_iff_nat N).2 hv) (fun n ↦ hN _ (by omega))
      fun n ↦ hne _

theorem dense_range_e : Dense (range e) := by
  intro w
  rcases eq_p_or_exists w with rfl | ⟨q, rfl⟩
  · rw [mem_closure_iff]
    intro O hO hpO
    obtain ⟨F, hF, hFO⟩ := hO.2 hpO
    obtain ⟨r, -, hr⟩ := hF.exists_near_notMem 0 one_pos
    exact ⟨e r, hFO r hr, r, rfl⟩
  · exact subset_closure ⟨q, rfl⟩

theorem not_countableDenseHomogeneousSpace : ¬ CountableDenseHomogeneousSpace RatApex := by
  intro h
  have : Countable RatApex := inferInstanceAs (Countable (Option ℚ))
  obtain ⟨φ, hφ⟩ := h.out univ (range e) countable_univ dense_univ (countable_range e)
    dense_range_e
  rw [image_univ, φ.surjective.range_eq] at hφ
  obtain ⟨r, hr⟩ : p ∈ range e := hφ ▸ mem_univ p
  exact e_ne_p r hr

end RatApex

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.SectionIdeal
section _Consolidated_004

/-!
# A separable, countable dense homogeneous space that is not countably metacompact

On the plane `ℝ × ℝ`, call a set *small* if only finitely many of its vertical sections are
infinite, and take as closed sets the small sets and the whole plane.

* A set is dense exactly when it is not small; `ℕ × ℕ` is a countable dense set.
* The complements of the tails `{0} × {k, k + 1, …}` form a countable open cover. A member of an
  open refinement contains only finitely many of the points `(0, k)`, so infinitely many members
  are needed. Each nonempty open set contains all but finitely many points of all but finitely
  many vertical lines, so countably many of them share a point: no open refinement is point-finite.
* A permutation of the plane that carries small sets to small sets in both directions is a
  homeomorphism. This applies to permutations moving vertical lines onto vertical lines, and to
  permutations supported on a small set. With these, every countable dense set `D` is carried onto
  `ℕ × ℕ`: first move the countably many lines carrying infinite sections of `D` onto the lines
  over `ℕ`, and each of these sections onto `ℕ`; the rest of `D` becomes a countable small set `R`
  disjoint from `ℕ × ℕ`, which is then absorbed by a permutation supported on the small set
  `ℕ × {0} ∪ R ∪ ℕ × {c}`, for a suitable `c`.

The space is `TopologyByExample.SectionIdeal.Space`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.SectionIdeal

/-- Two sets with equinumerous complements and equinumerous selves are related by a
permutation. -/
theorem exists_perm_image_eq {α : Type*} {P Q : Set α} (h1 : #P = #Q)
    (h2 : #(Pᶜ : Set α) = #(Qᶜ : Set α)) : ∃ e : Equiv.Perm α, e '' P = Q := by
  classical
  obtain ⟨e⟩ := Cardinal.eq.1 h1
  obtain ⟨f⟩ := Cardinal.eq.1 h2
  refine ⟨Equiv.subtypeCongr e f, ?_⟩
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    simp [Equiv.subtypeCongr, Equiv.sumCompl, hx]
  · intro hy
    refine ⟨e.symm ⟨y, hy⟩, (e.symm ⟨y, hy⟩).property, ?_⟩
    simp [Equiv.subtypeCongr, Equiv.sumCompl, (e.symm ⟨y, hy⟩).property]

/-- A countably infinite set has cardinality `ℵ₀`. -/
theorem mk_eq_aleph0_of {α : Type*} {S : Set α} (hc : S.Countable) (hi : S.Infinite) :
    #S = ℵ₀ := by
  have := hc.to_subtype
  have := hi.to_subtype
  exact Cardinal.mk_eq_aleph0 _

/-- The complement of a countable set of reals has the cardinality of `ℝ`. -/
theorem mk_compl_real {S : Set ℝ} (hS : S.Countable) : #(Sᶜ : Set ℝ) = #ℝ := by
  refine Cardinal.mk_compl_of_infinite S ?_
  have := hS.to_subtype
  rw [Cardinal.mk_real]
  exact (Cardinal.mk_le_aleph0_iff.2 inferInstance).trans_lt Cardinal.aleph0_lt_continuum

/-- Any two countably infinite sets of reals are related by a permutation of `ℝ`. -/
theorem exists_perm_real {A B : Set ℝ} (hA : A.Countable) (hAi : A.Infinite) (hB : B.Countable)
    (hBi : B.Infinite) : ∃ e : Equiv.Perm ℝ, e '' A = B :=
  exists_perm_image_eq ((mk_eq_aleph0_of hA hAi).trans (mk_eq_aleph0_of hB hBi).symm)
    ((mk_compl_real hA).trans (mk_compl_real hB).symm)

/-- Every countable set of reals misses some real. -/
theorem exists_notMem_of_countable {S : Set ℝ} (hS : S.Countable) : ∃ x, x ∉ S := by
  by_contra! h
  exact Cardinal.not_countable_real (hS.mono fun x _ ↦ h x)

/-- The points: the plane. -/
def Space : Type := ℝ × ℝ

/-- The point with coordinates `x` and `y`. -/
def mk (x y : ℝ) : Space := (x, y)

/-- The first coordinate. -/
def fst (p : Space) : ℝ := Prod.fst (α := ℝ) (β := ℝ) p

/-- The second coordinate. -/
def snd (p : Space) : ℝ := Prod.snd (α := ℝ) (β := ℝ) p

/-- The first coordinate of `mk x y` is `x`. -/
@[simp] theorem fst_mk (x y : ℝ) : fst (mk x y) = x := rfl

/-- The second coordinate of `mk x y` is `y`. -/
@[simp] theorem snd_mk (x y : ℝ) : snd (mk x y) = y := rfl

/-- Every point is determined by its coordinates. -/
theorem mk_fst_snd (p : Space) : mk (fst p) (snd p) = p := rfl

/-- Points with the same coordinates are equal. -/
theorem mk_inj {x y x' y' : ℝ} : mk x y = mk x' y' ↔ x = x' ∧ y = y' := Prod.mk_inj

/-- The vertical section of `C` at `x`. -/
def sec (C : Set Space) (x : ℝ) : Set ℝ := {y | mk x y ∈ C}

/-- Small sets: only finitely many vertical sections are infinite. -/
def Small (C : Set Space) : Prop := {x | (sec C x).Infinite}.Finite

/-- Subsets of small sets are small. -/
theorem Small.mono {C D : Set Space} (hD : Small D) (h : C ⊆ D) : Small C :=
  hD.subset fun _ hx ↦ hx.mono fun _ hy ↦ h hy

/-- Unions of two small sets are small. -/
theorem Small.union {C D : Set Space} (hC : Small C) (hD : Small D) : Small (C ∪ D) := by
  refine (Set.Finite.union hC hD).subset fun x hx ↦ ?_
  by_contra h
  rw [mem_union, not_or] at h
  exact hx ((Set.not_infinite.1 h.1).union (Set.not_infinite.1 h.2))

/-- A set with all vertical sections finite is small. -/
theorem small_of_finite_sec {C : Set Space} (h : ∀ x, (sec C x).Finite) : Small C :=
  finite_empty.subset fun x hx ↦ hx (h x)

/-- The plane is not small. -/
theorem not_small_univ : ¬Small univ := fun h ↦
  (Set.infinite_univ (α := ℝ)) (h.subset fun _ _ ↦ Set.infinite_univ)

/-- A set meeting each vertical line in at most one point is small. -/
theorem small_range (f : ℕ → ℝ) (c : ℝ) :
    Small (range fun n : ℕ ↦ mk (f n) c) := by
  refine small_of_finite_sec fun x ↦ (finite_singleton c).subset ?_
  rintro y ⟨n, hn⟩
  exact (mk_inj.1 hn).2.symm

/-- The closed sets. -/
def closedSets : Set (Set Space) := {C | C = univ ∨ Small C}

/-- The topology whose proper closed sets are the small sets. -/
instance : TopologicalSpace Space :=
  TopologicalSpace.ofClosed closedSets (Or.inr (small_of_finite_sec fun _ ↦ finite_empty))
    (fun 𝒞 h𝒞 ↦ by
      by_cases hall : ∀ C ∈ 𝒞, C = univ
      · exact Or.inl (sInter_eq_univ.2 hall)
      push Not at hall
      obtain ⟨C₀, hC₀, hC₀u⟩ := hall
      exact Or.inr (((h𝒞 hC₀).resolve_left hC₀u).mono (sInter_subset_of_mem hC₀)))
    (fun C hC D hD ↦ by
      rcases hC with rfl | hC
      · exact Or.inl (univ_union _)
      rcases hD with rfl | hD
      · exact Or.inl (union_univ _)
      exact Or.inr (hC.union hD))

/-- The closed sets are the whole plane and the small sets. -/
theorem isClosed_iff {C : Set Space} : IsClosed C ↔ C = univ ∨ Small C := by
  rw [← isOpen_compl_iff]
  change Cᶜᶜ ∈ closedSets ↔ _
  rw [compl_compl]
  rfl

/-- Dense sets are exactly the sets that are not small. -/
theorem dense_iff {D : Set Space} : Dense D ↔ ¬Small D := by
  refine ⟨fun hD hs ↦ not_small_univ ?_, fun hs ↦ ?_⟩
  · rw [← hD.closure_eq, (isClosed_iff.2 (Or.inr hs)).closure_eq]
    exact hs
  · rcases isClosed_iff.1 (isClosed_closure (s := D)) with h | h
    · exact dense_iff_closure_eq.2 h
    · exact absurd (h.mono subset_closure) hs

/-- The canonical countable dense set `ℕ × ℕ`. -/
def grid : Set Space := range fun p : ℕ × ℕ ↦ mk p.1 p.2

/-- The canonical set is countable. -/
theorem countable_grid : grid.Countable := countable_range _

/-- The canonical set is not small. -/
theorem not_small_grid : ¬Small grid := by
  refine fun h ↦ (infinite_range_of_injective Nat.cast_injective (β := ℝ)) (h.subset ?_)
  rintro _ ⟨n, rfl⟩
  refine (infinite_range_of_injective Nat.cast_injective (β := ℝ)).mono ?_
  rintro _ ⟨m, rfl⟩
  exact ⟨(n, m), rfl⟩

/-- The plane is separable. -/
theorem separableSpace : SeparableSpace Space :=
  ⟨⟨grid, countable_grid, dense_iff.2 not_small_grid⟩⟩

/-! ### Failure of countable metacompactness -/

/-- The tail `{0} × {n, n + 1, …}`. -/
def tail (n : ℕ) : Set Space := (fun k : ℕ ↦ mk 0 k) '' Ici n

/-- The tails are small. -/
theorem small_tail (n : ℕ) : Small (tail n) := by
  refine (finite_singleton (0 : ℝ)).subset fun x hx ↦ ?_
  obtain ⟨y, ⟨k, -, hk⟩⟩ := hx.nonempty
  exact (mk_inj.1 hk).1.symm

/-- The plane is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace Space := by
  rintro ⟨h⟩
  obtain ⟨V, hVo, hVc, hVf, hVr⟩ := h (range fun n ↦ (tail n)ᶜ) (countable_range _)
    (by
      rintro _ ⟨n, rfl⟩
      exact (isClosed_iff.2 (Or.inr (small_tail n))).isOpen_compl)
    (by
      refine eq_univ_of_forall fun p ↦ ?_
      by_cases hp : p ∈ tail 0
      · obtain ⟨k, -, rfl⟩ := hp
        refine ⟨_, ⟨k + 1, rfl⟩, ?_⟩
        rintro ⟨j, hj, hjk⟩
        have := Nat.cast_injective (mk_inj.1 hjk).2
        exact absurd hj (by simp only [mem_Ici, not_le, this]; omega)
      · exact ⟨_, ⟨0, rfl⟩, hp⟩)
  -- Each point `(0, k)` lies in some member `v k` of the refinement.
  have hcov : ∀ k : ℕ, ∃ v ∈ V, mk 0 k ∈ v := fun k ↦ by
    have : mk 0 k ∈ ⋃₀ V := hVc ▸ mem_univ _
    simpa using this
  choose v hvV hv using hcov
  -- Each member of the refinement contains only finitely many points `(0, k)`.
  have hfin : ∀ w ∈ V, {k : ℕ | mk 0 k ∈ w}.Finite := fun w hw ↦ by
    obtain ⟨_, ⟨n, rfl⟩, hwn⟩ := hVr w hw
    refine (finite_Iio n).subset fun k hk ↦ ?_
    by_contra hkn
    exact hwn hk ⟨k, mem_Ici.2 (not_lt.1 hkn), rfl⟩
  have hinf : (range v).Infinite := by
    intro hr
    refine Set.infinite_univ (α := ℕ) ((hr.biUnion fun w hw ↦ hfin w ?_).subset fun k _ ↦ ?_)
    · obtain ⟨k, rfl⟩ := hw
      exact hvV k
    · exact mem_biUnion (mem_range_self k) (hv k)
  -- The complement of each `v k` is small.
  have hsmall : ∀ k, Small (v k)ᶜ := fun k ↦ by
    rcases isClosed_iff.1 (hVo _ (hvV k)).isClosed_compl with h | h
    · exact absurd (hv k) (by rw [← compl_compl (v k), h, compl_univ]; exact notMem_empty _)
    · exact h
  obtain ⟨x, hx⟩ := exists_notMem_of_countable
    (countable_iUnion fun k ↦ (hsmall k).countable)
  have hxk : ∀ k, (sec (v k)ᶜ x).Finite := fun k ↦ by
    by_contra h
    exact hx (mem_iUnion.2 ⟨k, h⟩)
  obtain ⟨y, hy⟩ := exists_notMem_of_countable
    (countable_iUnion fun k ↦ (hxk k).countable)
  have hxy : ∀ k, mk x y ∈ v k := fun k ↦ by
    by_contra h
    exact hy (mem_iUnion.2 ⟨k, h⟩)
  refine hinf (((hVf (mk x y)).image Subtype.val).subset ?_)
  rintro _ ⟨k, rfl⟩
  exact ⟨⟨v k, hvV k⟩, hxy k, rfl⟩

/-! ### Countable dense homogeneity -/

/-- Permutations carrying small sets to small sets in both directions are homeomorphisms. -/
def toHomeomorph (h : Equiv.Perm Space) (h1 : ∀ C, Small C → Small (h '' C))
    (h2 : ∀ C, Small C → Small (h.symm '' C)) : Space ≃ₜ Space where
  toEquiv := h
  continuous_toFun := continuous_iff_isClosed.2 fun C hC ↦ by
    change IsClosed (h ⁻¹' C)
    rw [show h ⁻¹' C = h.symm '' C from (h.symm.image_eq_preimage_symm C).symm]
    rcases isClosed_iff.1 hC with rfl | hC
    · rw [image_univ, h.symm.range_eq_univ]
      exact isClosed_univ
    · exact isClosed_iff.2 (Or.inr (h2 C hC))
  continuous_invFun := continuous_iff_isClosed.2 fun C hC ↦ by
    change IsClosed (h.symm ⁻¹' C)
    rw [show h.symm ⁻¹' C = h '' C from (h.image_eq_preimage_symm C).symm]
    rcases isClosed_iff.1 hC with rfl | hC
    · rw [image_univ, h.range_eq_univ]
      exact isClosed_univ
    · exact isClosed_iff.2 (Or.inr (h1 C hC))

/-- The homeomorphism built from a permutation has that permutation as underlying map. -/
theorem coe_toHomeomorph (h : Equiv.Perm Space) (h1 : ∀ C, Small C → Small (h '' C))
    (h2 : ∀ C, Small C → Small (h.symm '' C)) : ⇑(toHomeomorph h h1 h2) = h := rfl

/-- A permutation moving vertical lines onto vertical lines preserves small sets. -/
theorem small_image_of_fibred {h : Equiv.Perm Space} {σ : Equiv.Perm ℝ}
    (hσ : ∀ p, fst (h p) = σ (fst p)) {C : Set Space} (hC : Small C) : Small (h '' C) := by
  refine (hC.image σ).subset fun x' hx' ↦ ⟨σ.symm x', ?_, σ.apply_symm_apply x'⟩
  by_contra hfin
  refine hx' ((Set.not_infinite.1 hfin).image (fun y ↦ snd (h (mk (σ.symm x') y))) |>.subset ?_)
  rintro y' ⟨p, hp, hpy⟩
  have hp1 : fst p = σ.symm x' := by
    rw [σ.eq_symm_apply, ← hσ, hpy, fst_mk]
  refine ⟨snd p, ?_, ?_⟩
  · change mk (σ.symm x') (snd p) ∈ C
    rw [← hp1, mk_fst_snd]
    exact hp
  · change snd (h (mk (σ.symm x') (snd p))) = y'
    rw [← hp1, mk_fst_snd, hpy, snd_mk]

/-- The inverse of a line-preserving permutation preserves lines. -/
theorem fibred_symm {h : Equiv.Perm Space} {σ : Equiv.Perm ℝ}
    (hσ : ∀ p, fst (h p) = σ (fst p)) (q : Space) : fst (h.symm q) = σ.symm (fst q) := by
  rw [σ.eq_symm_apply, ← hσ, h.apply_symm_apply]

/-- A permutation fixing every point outside a small set preserves small sets. -/
theorem small_image_of_support {h : Equiv.Perm Space} {Z : Set Space} (hZ : Small Z)
    (hfix : ∀ p ∉ Z, h p = p) {C : Set Space} (hC : Small C) : Small (h '' C) := by
  refine (hC.union hZ).mono ?_
  rintro _ ⟨p, hp, rfl⟩
  by_cases hpZ : p ∈ Z
  · refine Or.inr ?_
    by_contra hq
    have := h.injective (hfix _ hq)
    rw [this] at hq
    exact hq hpZ
  · exact Or.inl ((hfix p hpZ).symm ▸ hp)

/-- The inverse of a permutation fixing every point outside `Z` fixes them too. -/
theorem symm_fix {h : Equiv.Perm Space} {Z : Set Space} (hfix : ∀ p ∉ Z, h p = p) :
    ∀ p ∉ Z, h.symm p = p := fun p hp ↦ by
  rw [Equiv.symm_apply_eq, hfix p hp]

/-- The preimage in `Z` of a countably infinite subset of `Z` has cardinality `ℵ₀`. -/
theorem mk_preimage_val {Z S : Set Space} (hSZ : S ⊆ Z) (hc : S.Countable) (hi : S.Infinite) :
    #(Subtype.val ⁻¹' S : Set Z) = ℵ₀ := by
  refine mk_eq_aleph0_of (hc.preimage Subtype.val_injective) fun hf ↦ hi ?_
  have := hf.image Subtype.val
  rwa [Subtype.image_preimage_coe, inter_eq_right.2 hSZ] at this

/-- A countable small set disjoint from the grid can be absorbed into it. -/
theorem exists_homeomorph_absorb {R : Set Space} (hRc : R.Countable) (hRs : Small R)
    (hRg : Disjoint R grid) : ∃ H : Space ≃ₜ Space, H '' (grid ∪ R) = grid := by
  classical
  set N : Set ℝ := range (Nat.cast : ℕ → ℝ)
  set E : Set Space := range fun n : ℕ ↦ mk n 0
  obtain ⟨c, hc⟩ := exists_notMem_of_countable ((countable_range (Nat.cast : ℕ → ℝ)).union
    (hRc.image snd))
  set F : Set Space := range fun n : ℕ ↦ mk n c
  have hEg : E ⊆ grid := by
    rintro _ ⟨n, rfl⟩
    exact ⟨(n, 0), by change mk (n : ℝ) ((0 : ℕ) : ℝ) = mk n 0; rw [Nat.cast_zero]⟩
  have hEi : E.Infinite := infinite_range_of_injective fun m n h ↦
    Nat.cast_injective (mk_inj.1 h).1
  have hFi : F.Infinite := infinite_range_of_injective fun m n h ↦
    Nat.cast_injective (mk_inj.1 h).1
  have hFg : Disjoint F grid := by
    rw [disjoint_left]
    rintro _ ⟨n, rfl⟩ ⟨p, hp⟩
    exact hc (Or.inl ⟨p.2, (mk_inj.1 hp).2⟩)
  have hFR : Disjoint F R := by
    rw [disjoint_left]
    rintro _ ⟨n, rfl⟩ hR
    exact hc (Or.inr ⟨_, hR, rfl⟩)
  set Z := E ∪ R ∪ F
  have hZs : Small Z := ((small_range Nat.cast 0).union hRs).union
    (small_range Nat.cast c)
  set P : Set Z := Subtype.val ⁻¹' (E ∪ R)
  set Q : Set Z := Subtype.val ⁻¹' E
  have hP : #P = ℵ₀ := mk_preimage_val subset_union_left ((countable_range _).union hRc)
    (hEi.mono subset_union_left)
  have hQ : #Q = ℵ₀ := mk_preimage_val (subset_union_left.trans subset_union_left)
    (countable_range _) hEi
  have hFEU : Disjoint F (E ∪ R) := disjoint_union_right.2 ⟨hFg.mono_right hEg, hFR⟩
  have hER : Disjoint E R := (hRg.mono_right hEg).symm
  have hPc : Pᶜ = Subtype.val ⁻¹' F := by
    ext ⟨p, hp⟩
    simp only [P, mem_compl_iff, mem_preimage]
    rcases hp with hp | hp
    · exact ⟨fun h ↦ absurd hp h, fun h ↦ (disjoint_left.1 hFEU h hp).elim⟩
    · exact ⟨fun _ ↦ hp, fun _ ↦ disjoint_left.1 hFEU hp⟩
  have hQc : Qᶜ = Subtype.val ⁻¹' (R ∪ F) := by
    ext ⟨p, hp⟩
    simp only [Q, mem_compl_iff, mem_preimage]
    rcases hp with (hp | hp) | hp
    · exact ⟨fun h ↦ absurd hp h, fun h ↦ h.elim (fun h ↦ (disjoint_left.1 hER hp h).elim)
        fun h ↦ (disjoint_left.1 hFEU h (Or.inl hp)).elim⟩
    · exact ⟨fun _ ↦ Or.inl hp, fun _ ↦ disjoint_left.1 hER.symm hp⟩
    · exact ⟨fun _ ↦ Or.inr hp, fun _ h ↦ disjoint_left.1 hFEU hp (Or.inl h)⟩
  have hPc' : #(Pᶜ : Set Z) = ℵ₀ := by
    rw [hPc]
    exact mk_preimage_val subset_union_right (countable_range _) hFi
  have hQc' : #(Qᶜ : Set Z) = ℵ₀ := by
    rw [hQc]
    exact mk_preimage_val (union_subset (subset_union_right.trans subset_union_left)
      subset_union_right) (hRc.union (countable_range _)) (hFi.mono subset_union_right)
  obtain ⟨e, he⟩ := exists_perm_image_eq (hP.trans hQ.symm) (hPc'.trans hQc'.symm)
  set ψ : Equiv.Perm Space := Equiv.Perm.ofSubtype e
  have hfix : ∀ p ∉ Z, ψ p = p := fun p hp ↦ Equiv.Perm.ofSubtype_apply_of_not_mem e hp
  refine ⟨toHomeomorph ψ (fun C hC ↦ small_image_of_support hZs hfix hC)
    (fun C hC ↦ small_image_of_support hZs (symm_fix hfix) hC), ?_⟩
  rw [coe_toHomeomorph]
  ext q
  constructor
  · rintro ⟨p, hp, rfl⟩
    by_cases hpER : p ∈ E ∪ R
    · have hpZ : p ∈ Z := Or.inl hpER
      have : e ⟨p, hpZ⟩ ∈ Q := he ▸ mem_image_of_mem e (show (⟨p, hpZ⟩ : Z) ∈ P from hpER)
      rw [Equiv.Perm.ofSubtype_apply_of_mem e hpZ]
      exact hEg this
    · have hpg : p ∈ grid := hp.resolve_right fun h ↦ hpER (Or.inr h)
      have hpZ : p ∉ Z := by
        rintro (h | h)
        · exact hpER h
        · exact disjoint_left.1 hFg h hpg
      rw [hfix p hpZ]
      exact hpg
  · intro hq
    by_cases hqE : q ∈ E
    · have hqZ : q ∈ Z := Or.inl (Or.inl hqE)
      obtain ⟨w, hw, hwq⟩ : (⟨q, hqZ⟩ : Z) ∈ e '' P := he.symm ▸ hqE
      refine ⟨w, ?_, ?_⟩
      · rcases hw with h | h
        exacts [Or.inl (hEg h), Or.inr h]
      · rw [Equiv.Perm.ofSubtype_apply_coe, hwq]
    · have hqZ : q ∉ Z := by
        rintro ((h | h) | h)
        · exact hqE h
        · exact disjoint_left.1 hRg h hq
        · exact disjoint_left.1 hFg h hq
      exact ⟨q, Or.inl hq, hfix q hqZ⟩

/-- Every countable dense set is carried onto the grid by a homeomorphism. -/
theorem exists_homeomorph_grid {D : Set Space} (hDc : D.Countable) (hD : ¬Small D) :
    ∃ H : Space ≃ₜ Space, H '' D = grid := by
  set I : Set ℝ := {x | (sec D x).Infinite}
  set N : Set ℝ := range (Nat.cast : ℕ → ℝ)
  have hNi : N.Infinite := infinite_range_of_injective Nat.cast_injective
  have hIc : I.Countable := (hDc.image fst).mono fun x hx ↦ by
    obtain ⟨y, hy⟩ := hx.nonempty
    exact ⟨mk x y, hy, rfl⟩
  have hsecc : ∀ x, (sec D x).Countable := fun x ↦
    (hDc.image snd).mono fun y (hy : y ∈ sec D x) ↦ (⟨mk x y, hy, rfl⟩ : y ∈ snd '' D)
  obtain ⟨σ, hσ⟩ := exists_perm_real hIc hD (countable_range _) hNi
  have hτ : ∀ x, ∃ τ : Equiv.Perm ℝ, x ∈ I → τ '' sec D x = N := fun x ↦ by
    by_cases hx : x ∈ I
    · obtain ⟨τ, hτ⟩ := exists_perm_real (hsecc x) hx (countable_range _) hNi
      exact ⟨τ, fun _ ↦ hτ⟩
    · exact ⟨1, fun h ↦ absurd h hx⟩
  choose τ hτ using hτ
  set φ : Equiv.Perm Space := Equiv.prodShear σ τ
  have hφ : ∀ p, fst (φ p) = σ (fst p) := fun _ ↦ rfl
  have hφmk : ∀ x y, φ (mk x y) = mk (σ x) (τ x y) := fun _ _ ↦ rfl
  set Φ := toHomeomorph φ (fun C hC ↦ small_image_of_fibred hφ hC)
    (fun C hC ↦ small_image_of_fibred (fibred_symm hφ) hC)
  set R : Set Space := φ '' {p ∈ D | fst p ∉ I}
  have hRs : Small R := small_image_of_fibred hφ (small_of_finite_sec fun x ↦ by
    by_cases hx : x ∈ I
    · exact finite_empty.subset fun y hy ↦ hy.2 hx
    · exact (Set.not_infinite.1 hx).subset fun y hy ↦ hy.1)
  have hRg : Disjoint R grid := by
    rw [disjoint_left]
    rintro _ ⟨p, ⟨-, hpI⟩, rfl⟩ ⟨⟨m, n⟩, hmn⟩
    have h1 : σ (fst p) ∈ σ '' I := by
      rw [hσ]
      exact ⟨m, by rw [← hφ, ← hmn]; rfl⟩
    obtain ⟨x, hx, hxp⟩ := h1
    exact hpI (σ.injective hxp ▸ hx)
  have hΦD : Φ '' D = grid ∪ R := by
    rw [coe_toHomeomorph]
    ext q
    constructor
    · rintro ⟨p, hp, rfl⟩
      by_cases hpI : fst p ∈ I
      · refine Or.inl ?_
        have hm : σ (fst p) ∈ σ '' I := mem_image_of_mem σ hpI
        rw [hσ] at hm
        obtain ⟨m, hm⟩ := hm
        have hn : τ (fst p) (snd p) ∈ τ (fst p) '' sec D (fst p) :=
          mem_image_of_mem _ (show snd p ∈ sec D (fst p) from hp)
        rw [hτ _ hpI] at hn
        obtain ⟨n, hn⟩ := hn
        exact ⟨(m, n), by rw [← mk_fst_snd p, hφmk, ← hm, ← hn]⟩
      · exact Or.inr ⟨p, ⟨hp, hpI⟩, rfl⟩
    · rintro (⟨⟨m, n⟩, rfl⟩ | ⟨p, ⟨hp, -⟩, rfl⟩)
      · have hm : (m : ℝ) ∈ σ '' I := by
          rw [hσ]
          exact ⟨m, rfl⟩
        obtain ⟨x, hx, hxm⟩ := hm
        have hn : (n : ℝ) ∈ τ x '' sec D x := by
          rw [hτ x hx]
          exact ⟨n, rfl⟩
        obtain ⟨y, hy, hyn⟩ := hn
        exact ⟨mk x y, hy, by rw [hφmk, hxm, hyn]⟩
      · exact ⟨p, hp, rfl⟩
  obtain ⟨Ψ, hΨ⟩ := exists_homeomorph_absorb ((hDc.mono (sep_subset D _)).image φ) hRs hRg
  exact ⟨Φ.trans Ψ, by rw [show ⇑(Φ.trans Ψ) = Ψ ∘ Φ from rfl, image_comp, hΦD, hΨ]⟩

/-- The plane is countable dense homogeneous. -/
theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace Space := by
  refine ⟨fun D₁ D₂ h1c h1d h2c h2d ↦ ?_⟩
  obtain ⟨H₁, hH₁⟩ := exists_homeomorph_grid h1c (dense_iff.1 h1d)
  obtain ⟨H₂, hH₂⟩ := exists_homeomorph_grid h2c (dense_iff.1 h2d)
  refine ⟨H₁.trans H₂.symm, ?_⟩
  rw [show ⇑(H₁.trans H₂.symm) = H₂.symm ∘ H₁ from rfl, image_comp, hH₁, ← hH₂]
  exact H₂.toEquiv.symm_image_image D₂

end SectionIdeal

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.SharpLayeredSpace
section _Consolidated_005

/-!
# A uniquely homogeneous T₀ space with nonabelian homeomorphism group

Place eight points indexed by ℤ/8 at each integer level. The point `(n + 1, j)` covers
`(n, i)` when `i + j ∈ {0, 1, 2, 4}` modulo eight. All points separated by at least
two levels are comparable. Give the resulting partial order the topology of upper sets.

The level shift and the rotations that alternate direction between even and odd levels
act transitively. They do not commute. To prove uniqueness, it suffices to show that
the stabilizer of the origin is trivial. Two points on the same level always have a
common cover, so every automorphism fixing the origin preserves integer levels. On
two consecutive levels the incidence relation recovers adjacency in the eight-cycle
with step three: two vertices have a unique common neighbor exactly at difference ±3.
An automorphism fixing zero on one side must therefore preserve or reverse the cycle.
The set of neighbors of zero on the other side excludes reversal. The incidence
relation then fixes the entire second level. This propagates in both directions.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
The additional profile results were written by Codex (OpenAI's AI model) working
under the direction of David R. MacIver, who reviews them and is responsible for them.
-/
@[expose] public section

open Topology TopologicalSpace Set Function

namespace TopologyByExample.Spaces.SharpLayeredSpace

/-- Eight-element cyclic coordinate `ℤ / 8ℤ` on each level. -/
public abbrev C := Fin 8
/-- Incidence relation between consecutive levels in the sharp layered space. -/
public def E (i j : C) : Prop := i + j = 0 ∨ i + j = 1 ∨ i + j = 2 ∨ i + j = 4
private instance (i j : C) : Decidable (E i j) := by unfold E; infer_instance

private theorem E_comm (i j : C) : E i j ↔ E j i := by unfold E; rw [add_comm]

/-- Recognize the edges of an eight-cycle by counting common neighbors. -/
private theorem diff_color : ∀ i j : C,
    (∃! k : C, E i k ∧ E j k) ↔ j = i + 3 ∨ j = i - 3 := by unfold ExistsUnique; decide

/-- Fixing zero on one side of the bipartite incidence graph fixes both sides. -/
private theorem rigid {p q : C → C} (hp : Injective p) (hq : Bijective q)
    (he : ∀ i j, E (p i) (q j) ↔ E i j) (h₀ : p 0 = 0) : (∀ i, p i = i) ∧ ∀ i, q i = i := by
  have step (i j : C) (h : j = i + 3 ∨ j = i - 3) : p j = p i + 3 ∨ p j = p i - 3 := by
    obtain ⟨w, hw, hu⟩ := (diff_color i j).mpr h
    apply (diff_color _ _).mp
    refine ⟨q w, ⟨(he ..).mpr hw.1, (he ..).mpr hw.2⟩, ?_⟩
    intro k hk
    obtain ⟨l, rfl⟩ := hq.surjective k
    exact congrArg q (hu l ⟨(he ..).mp hk.1, (he ..).mp hk.2⟩)
  have next (a b c : C) (h : b = a + 3) (h' : c = b + 3) (ε : C)
      (hn : ε = 1 ∨ ε = -1) (ha : p a = ε * a) (hb : p b = ε * b) : p c = ε * c := by
    have hs := step b c (Or.inl h')
    have hne : p c ≠ p a := fun heq => by
      have := hp heq
      have h3 : ∀ a b c : C, b = a + 3 → c = b + 3 → c ≠ a := by decide
      exact h3 _ _ _ h h' this
    rw [hb] at hs
    rw [ha] at hne
    have test : ∀ (a b c ε v : C), b = a + 3 → c = b + 3 → (ε = 1 ∨ ε = -1) →
        (v = ε * b + 3 ∨ v = ε * b - 3) → v ≠ ε * a → v = ε * c := by decide
    exact test _ _ _ _ _ h h' hn hs hne
  obtain ⟨ε, hε, hp3⟩ : ∃ ε : C, (ε = 1 ∨ ε = -1) ∧ p 3 = ε * 3 := by
    have hh := step 0 3 (Or.inl rfl)
    rw [h₀] at hh
    rcases hh with hh | hh
    · exact ⟨1, Or.inl rfl, by simpa using hh⟩
    · exact ⟨-1, Or.inr rfl, by simpa using hh⟩
  have h0 : p 0 = ε * 0 := by simpa using h₀
  have h6 := next 0 3 6 rfl rfl ε hε h0 hp3
  have h1 := next 3 6 1 rfl rfl ε hε hp3 h6
  have h4 := next 6 1 4 rfl rfl ε hε h6 h1
  have h7 := next 1 4 7 rfl rfl ε hε h1 h4
  have h2 := next 4 7 2 rfl rfl ε hε h4 h7
  have h5 := next 7 2 5 rfl rfl ε hε h7 h2
  have hpε (i : C) : p i = ε * i := by fin_cases i <;> assumption
  have hpi (i : C) : p i = i := by
    rcases hε with rfl | rfl
    · simpa using hpε i
    · exfalso
      have impossible : ∀ j : C, ¬ ∀ t : C, E (-t) j ↔ E t 0 := by decide
      apply impossible (q 0)
      intro t
      simpa [hpε] using he t 0
  refine ⟨hpi, fun j => ?_⟩
  have sep : ∀ a b : C, (∀ t : C, E t a ↔ E t b) → a = b := by decide
  exact sep _ _ (fun t => by simpa only [hpi] using he t j)


/-- The sharp layered space: integer levels of `ℤ/8` with an upper-set order topology. -/
public structure X where
  /-- Integer level index. -/
  n : ℤ
  /-- Cyclic coordinate in `ℤ / 8ℤ`. -/
  i : C
  deriving DecidableEq

private theorem extX {x y : X} (h : x.n = y.n) (h' : x.i = y.i) : x = y := by
  cases x
  cases y
  simp_all

public instance : PartialOrder X where
  le x y := x = y ∨ (y.n = x.n + 1 ∧ E x.i y.i) ∨ x.n + 1 < y.n
  le_refl _ := Or.inl rfl
  le_trans x y z h k := by
    rcases h with rfl | h <;> rcases k with rfl | k
    · exact Or.inl rfl
    · exact Or.inr k
    · exact Or.inr h
    · exact Or.inr (Or.inr (by rcases h with h | h <;> rcases k with k | k <;> omega))
  le_antisymm x y h k := by
    rcases h with h | h
    · exact h
    rcases k with k | k
    · exact k.symm
    rcases h with h | h <;> rcases k with k | k <;> omega

public instance : TopologicalSpace X := Topology.upperSet X
public instance : Topology.IsUpperSet X := ⟨rfl⟩

private theorem mono_of_homeo (f : X ≃ₜ X) : Monotone f := fun _ _ h =>
  Topology.IsUpperSet.specializes_iff_le.mp
    ((Topology.IsUpperSet.specializes_iff_le.mpr h).map f.continuous)

private def Cover (x y : X) : Prop := x ≤ y ∧ x ≠ y ∧
  ∀ z, x ≤ z → z ≤ y → z = x ∨ z = y

private theorem cover_iff (x y : X) : Cover x y ↔ y.n = x.n + 1 ∧ E x.i y.i := by
  constructor
  · rintro ⟨h, hne, hnear⟩
    rcases h with heq | hh | hh
    · exact (hne heq).elim
    · exact hh
    · have common : ∀ i j : C, ∃ k, E i k ∧ E k j := by decide
      obtain ⟨k, hk, hk'⟩ := common x.i y.i
      let z : X := ⟨x.n + 1, k⟩
      have hxz : x ≤ z := Or.inr (Or.inl ⟨rfl, hk⟩)
      have hzy : z ≤ y := by
        by_cases hn : y.n = z.n + 1
        · exact Or.inr (Or.inl ⟨hn, hk'⟩)
        · exact Or.inr (Or.inr (by dsimp [z] at *; omega))
      rcases hnear z hxz hzy with h | h <;> have := congrArg X.n h <;> dsimp [z] at this <;> omega
  · rintro ⟨hn, he⟩
    refine ⟨Or.inr (Or.inl ⟨hn, he⟩), fun h => by have := congrArg X.n h; omega, ?_⟩
    intro z hxz hzy
    rcases hxz with h | h
    · exact Or.inl h.symm
    rcases hzy with h' | h'
    · exact Or.inr h'
    rcases h with h | h <;> rcases h' with h' | h' <;> omega

private theorem map_cover (f : X ≃ₜ X) {x y : X} (h : Cover x y) : Cover (f x) (f y) := by
  refine ⟨mono_of_homeo f h.1, f.injective.ne h.2.1, ?_⟩
  intro z hxz hzy
  have h₁ : x ≤ f.symm z := by simpa using mono_of_homeo f.symm hxz
  have h₂ : f.symm z ≤ y := by simpa using mono_of_homeo f.symm hzy
  rcases h.2.2 _ h₁ h₂ with h | h
  · exact Or.inl (by simpa using congrArg f h)
  · exact Or.inr (by simpa using congrArg f h)

/-- Images of points on one level share a level, because they share an upper cover. -/
private theorem level (f : X ≃ₜ X) (n : ℤ) (i : C) : (f ⟨n, i⟩).n = (f ⟨n, 0⟩).n := by
  have common : ∀ i : C, ∃ j, E i j ∧ E 0 j := by decide
  obtain ⟨j, hij, hj⟩ := common i
  let z : X := ⟨n + 1, j⟩
  have h₁ := ((cover_iff _ _).mp (map_cover f ((cover_iff ⟨n, i⟩ z).mpr ⟨rfl, hij⟩))).1
  have h₂ := ((cover_iff _ _).mp (map_cover f ((cover_iff ⟨n, 0⟩ z).mpr ⟨rfl, hj⟩))).1
  omega

private theorem height (f : X ≃ₜ X) (hf : f ⟨0, 0⟩ = ⟨0, 0⟩) (x : X) : (f x).n = x.n := by
  have add (n : ℤ) : (f ⟨n + 1, 0⟩).n = (f ⟨n, 0⟩).n + 1 := by
    exact ((cover_iff _ _).mp (map_cover f ((cover_iff _ _).mpr ⟨rfl, show E 0 0 by decide⟩))).1
  obtain ⟨n, i⟩ := x
  rw [level f n i]
  change (f ⟨n, 0⟩).n = n
  induction n using Int.inductionOn' with
  | b => exact 0
  | zero => exact congrArg X.n hf
  | succ n _ ih => rw [add, ih]
  | pred n _ ih =>
    have h := add (n - 1)
    simp at h
    omega

private theorem hcard (f : X ≃ₜ X) (hf : f ⟨0, 0⟩ = ⟨0, 0⟩) (n : ℤ) :
    Bijective (fun i : C => (f ⟨n, i⟩).i) := by
  apply Finite.injective_iff_bijective.mp
  intro i j hij
  have hn : (f ⟨n, i⟩).n = (f ⟨n, j⟩).n := (height f hf ⟨n, i⟩).trans (height f hf ⟨n, j⟩).symm
  exact congrArg X.i (f.injective (extX hn hij))

private theorem edges (f : X ≃ₜ X) (hf : f ⟨0, 0⟩ = ⟨0, 0⟩) (n : ℤ) (i j : C) :
    E (f ⟨n, i⟩).i (f ⟨n + 1, j⟩).i ↔ E i j := by
  let a : X := ⟨n, i⟩
  let b : X := ⟨n + 1, j⟩
  change E (f a).i (f b).i ↔ E a.i b.i
  constructor
  · intro h
    have hn : (f b).n = (f a).n + 1 := by rw [height f hf _, height f hf _]
    have hc := map_cover f.symm ((cover_iff _ _).mpr ⟨hn, h⟩)
    have hc' : Cover a b := by simpa using hc
    exact ((cover_iff _ _).mp hc').2
  · intro h
    exact ((cover_iff _ _).mp (map_cover f ((cover_iff a b).mpr ⟨rfl, h⟩))).2

/-- A point stabilizer is trivial. Start at zero and propagate to each neighboring level. -/
private theorem fixes (f : X ≃ₜ X) (hf : f ⟨0, 0⟩ = ⟨0, 0⟩) : ∀ x, f x = x := by
  rintro ⟨n, i⟩
  apply extX (height f hf _)
  suffices H : ∀ i : C, (f ⟨n, i⟩).i = i from H i
  induction n using Int.inductionOn' with
  | b => exact 0
  | zero => exact (rigid (hcard f hf 0).injective (hcard f hf 1) (edges f hf 0)
      (congrArg X.i hf)).1
  | succ n _ hn => exact (rigid (hcard f hf n).injective (hcard f hf (n + 1))
      (edges f hf n) (hn 0)).2
  | pred n _ hn =>
    have he (i j : C) : E (f ⟨n, i⟩).i (f ⟨n - 1, j⟩).i ↔ E i j := by
      rw [E_comm (f ⟨n, i⟩).i _, E_comm i]
      simpa using edges f hf (n - 1) j i
    exact (rigid (hcard f hf n).injective (hcard f hf (n - 1)) he (hn 0)).2

private theorem cont_of_mono {f : X → X} (hf : Monotone f) : Continuous f :=
  continuous_def.mpr fun _ hu => Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu).preimage hf)

private def shiftF (d : ℤ) (x : X) : X := ⟨x.n + d, x.i⟩

private theorem shift_mono (d : ℤ) : Monotone (shiftF d) := by
  intro a b h
  rcases h with rfl | ⟨h, h'⟩ | h
  · exact le_rfl
  · exact Or.inr (Or.inl ⟨by dsimp [shiftF]; omega, h'⟩)
  · exact Or.inr (Or.inr (by dsimp [shiftF]; omega))

private def shift (d : ℤ) : X ≃ₜ X where
  toFun := shiftF d
  invFun := shiftF (-d)
  left_inv x := extX (by simp [shiftF]) rfl
  right_inv x := extX (by simp [shiftF]) rfl
  continuous_toFun := cont_of_mono (shift_mono _)
  continuous_invFun := cont_of_mono (shift_mono _)

private def twistF (d : C) (x : X) : X := ⟨x.n, x.i + if Even x.n then d else -d⟩

private theorem twist_mono (d : C) : Monotone (twistF d) := by
  intro x y h
  rcases h with rfl | ⟨hn, h'⟩ | h
  · exact le_rfl
  · refine Or.inr (Or.inl ⟨hn, ?_⟩)
    have hh : (twistF d x).i + (twistF d y).i = x.i + y.i := by
      dsimp [twistF]
      simp only [hn, Int.even_add_one]
      by_cases h : Even x.n <;> simp [h] <;> abel
    simpa only [E, hh] using h'
  · exact Or.inr (Or.inr h)

private def twist (d : C) : X ≃ₜ X where
  toFun := twistF d
  invFun := twistF (-d)
  left_inv x := extX rfl (by by_cases h : Even x.n <;> simp [twistF, h])
  right_inv x := extX rfl (by by_cases h : Even x.n <;> simp [twistF, h])
  continuous_toFun := cont_of_mono (twist_mono _)
  continuous_invFun := cont_of_mono (twist_mono _)

private def base := (⟨0, 0⟩ : X)
private def visit (x : X) : X ≃ₜ X := (twist x.i).trans (shift x.n)

private theorem visit_base (x : X) : visit x base = x := by
  apply extX <;> simp [visit, base, twist, shift, twistF, shiftF]

/-- The sharp layered space is uniquely homogeneous. -/
public theorem unique : UniquelyHomogeneousSpace X := by
  refine ⟨fun x y => ⟨(visit x).symm.trans (visit y), ?_, ?_⟩⟩
  · change visit y ((visit x).symm x) = y
    have hh : (visit x).symm x = base := (visit x).symm_apply_eq.mpr (visit_base x).symm
    rw [hh, visit_base]
  · intro g hg
    let f := ((visit x).trans g).trans (visit y).symm
    have hf : f base = base := by
      change (visit y).symm (g (visit x base)) = base
      rw [visit_base, hg]
      exact (visit y).symm_apply_eq.mpr (visit_base y).symm
    apply Homeomorph.ext
    intro z
    have h := fixes f hf ((visit x).symm z)
    simpa [f] using congrArg (visit y) h

/-- The homeomorphism group of the sharp layered space is nonabelian. -/
public theorem noncomm : ¬ AbelianHomeomorphismGroup X := by
  intro h
  have he := congrArg (fun g : X ≃ₜ X => (g base).i) (h.out (shift 1) (twist 1))
  exact (by decide : (7 : C) ≠ 1) he

/-- The sharp layered space is `T₀`. -/
public theorem t0Space : T0Space X :=
  (t0Space_iff_inseparable _).2 fun _ _ hab ↦
    le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp hab.symm.specializes)
      (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes)

/-- There are just eight points on each integer level. -/
public theorem countable : Countable X :=
  Injective.countable (f := fun x : X ↦ (x.n, x.i)) fun _ _ h ↦
    extX (congrArg Prod.fst h) (congrArg Prod.snd h)

/-- Any two nonempty open sets contain all points of each sufficiently high level. -/
public theorem hyperconnected : PreirreducibleSpace X where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    let z : X := ⟨max x.n y.n + 2, 0⟩
    refine ⟨z, trivial, Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu ?_ hx,
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv ?_ hy⟩
    · exact Or.inr (Or.inr (by dsimp [z]; omega))
    exact Or.inr (Or.inr (by dsimp [z]; omega))

/-- Any two points have a common lower bound two levels below the lower one. -/
public theorem ultraconnected : UltraconnectedSpace X := by
  apply ultraconnectedSpace_iff_exists_specializes.mpr
  intro x y
  let z : X := ⟨min x.n y.n - 2, 0⟩
  refine ⟨z, ?_, ?_⟩ <;> apply Topology.IsUpperSet.specializes_iff_le.mpr <;>
    exact Or.inr (Or.inr (by dsimp [z]; omega))

/-- The upward shift specialises to the identity but its inverse does not. -/
public theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hi : IsInducing (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) := ⟨rfl⟩
  have hs : shift 2 ⤳ Homeomorph.refl X := by
    rw [← hi.specializes_iff, ← ContinuousMap.specializes_coe, specializes_pi]
    intro z
    change shift 2 z ⤳ z
    exact Topology.IsUpperSet.specializes_iff_le.mpr (Or.inr (Or.inr
      (show z.n + 1 < z.n + 2 by omega)))
  have he := hs.map h.continuous_symm
  rw [← hi.specializes_iff, ← ContinuousMap.specializes_coe, specializes_pi] at he
  have hb : base ≤ (shift 2).symm base := Topology.IsUpperSet.specializes_iff_le.mp (he base)
  rcases hb with hh | ⟨hh, -⟩ | hh
  · exact (by decide : (0 : ℤ) ≠ -2) (congrArg X.n hh)
  · exact (by decide : (-2 : ℤ) ≠ 0 + 1) hh
  exact (by decide : ¬(0 : ℤ) + 1 < -2) hh

end TopologyByExample.Spaces.SharpLayeredSpace

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.SigmaLevel
section _Consolidated_006

/-!
# A sequentially compact, totally separated space that is not a Baire space

Let `C = ℕ → Bool` be the Cantor space. The points are the functions `f : ℝ → C` that are
constant, with value the *level* of `f`, off a countable set. Take the pointwise topology and
make open, in addition, the sets `L n` of points whose level `c` has first nonzero coordinate at
index at least `n`.

* Every `L n` is dense: a point can be changed off any finite set of coordinates to have any
  level, in particular one in `L n` and in every `L m` containing the point. Their intersection
  is empty, so the space is not a Baire space.
* The space is sequentially compact: the exceptional sets of a sequence lie in one countable
  set `E`, so the sequence is controlled by its restrictions to `E` and its levels, which lie in
  a compact metrizable space; a convergent subsequence there converges in the space, since the
  sets `L n` are pulled back from open sets of levels.
* The space is totally separated, since its topology is finer than the pointwise one.
  Hence it is also countably compact and Hausdorff.

The declarations are in the namespace `TopologyByExample.SigmaLevel`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.SigmaLevel

/-- The Cantor space, the alphabet of the levels. -/
abbrev C : Type := ℕ → Bool

/-- Functions `ℝ → C` that are constant off a countable set. -/
@[ext]
structure Pt : Type where
  /-- The underlying function. -/
  val : ℝ → C
  /-- The function is constant off a countable set. -/
  prop : ∃ c : C, {x | val x ≠ c}.Countable

/-- A function constant off a countable set has only one such constant value. -/
theorem eqOfCountable {g : ℝ → C} {c c' : C} (h : {x | g x ≠ c}.Countable)
    (h' : {x | g x ≠ c'}.Countable) : c = c' := by
  obtain ⟨x, hx⟩ : ∃ x, x ∉ {x | g x ≠ c} ∪ {x | g x ≠ c'} := by
    by_contra hne
    push Not at hne
    exact Cardinal.not_countable_real ((h.union h').mono fun x _ ↦ hne x)
  simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hx
  exact hx.1.symm.trans hx.2

/-- The level of a point: its value off a countable set. -/
noncomputable def level (f : Pt) : C := f.prop.choose

/-- A point takes its level off a countable set. -/
theorem levelSpec (f : Pt) : {x | f.val x ≠ level f}.Countable := f.prop.choose_spec

/-- The level is the value taken off a countable set. -/
theorem levelEq {f : Pt} {c : C} (h : {x | f.val x ≠ c}.Countable) : level f = c :=
  eqOfCountable (levelSpec f) h

/-- Nonzero levels with no `1` before index `n`. -/
def D (n : ℕ) : Set C := {a | (∀ j < n, a j = false) ∧ ∃ k, a k = true}

/-- The sets `D n` are open. -/
theorem isOpenD (n : ℕ) : IsOpen (D n) := by
  change IsOpen ({a : C | ∀ j < n, a j = false} ∩ {a | ∃ k, a k = true})
  refine IsOpen.inter ?_ ?_
  · have : {a : C | ∀ j < n, a j = false} = ⋂ j ∈ Finset.range n, {a | a j = false} := by
      ext; simp
    rw [this]
    exact isOpen_biInter_finset fun j _ ↦ by
      change IsOpen ((fun a : C ↦ a j) ⁻¹' {false})
      exact (isOpen_discrete _).preimage (continuous_apply j)
  · have : {a : C | ∃ k, a k = true} = ⋃ k, {a | a k = true} := by ext; simp
    rw [this]
    exact isOpen_iUnion fun k ↦ by
      change IsOpen ((fun a : C ↦ a k) ⁻¹' {true})
      exact (isOpen_discrete _).preimage (continuous_apply k)

/-- The points whose level lies in `D n`. -/
def L (n : ℕ) : Set Pt := {f | level f ∈ D n}

/-- The pointwise topology, refined by making every `L n` open. -/
instance : TopologicalSpace Pt :=
  TopologicalSpace.induced Pt.val inferInstance ⊓ TopologicalSpace.generateFrom (range L)

/-- The neighbourhoods of a point. -/
theorem nhdsEq (f : Pt) :
    𝓝 f = comap Pt.val (𝓝 f.val) ⊓ ⨅ s ∈ {s | f ∈ s ∧ s ∈ range L}, 𝓟 s := by
  have h := @nhds_inf Pt (TopologicalSpace.induced Pt.val inferInstance)
    (TopologicalSpace.generateFrom (range L)) f
  rw [nhds_induced] at h
  exact h.trans (congrArg (comap Pt.val (𝓝 f.val) ⊓ ·) TopologicalSpace.nhds_generateFrom)

/-- The underlying function depends continuously on the point. -/
theorem continuousVal : Continuous Pt.val :=
  continuous_iff_le_induced.2 inf_le_left

/-- The sets `L n` are open. -/
theorem isOpenL (n : ℕ) : IsOpen (L n) :=
  TopologicalSpace.le_def.1 (inf_le_right : (inferInstance : TopologicalSpace Pt) ≤ _) _
    (TopologicalSpace.GenerateOpen.basic _ ⟨n, rfl⟩)

/-- The sets `L n` are dense. -/
theorem denseL (n : ℕ) : Dense (L n) := by
  classical
  intro f
  rw [mem_closure_iff_nhds, nhdsEq]
  intro t ht
  obtain ⟨A, hA, B, hB, rfl⟩ := mem_inf_iff.1 ht
  obtain ⟨V, hV, hVA⟩ := mem_comap.1 hA
  rw [nhds_pi, Filter.mem_pi'] at hV
  obtain ⟨I, tt, htt, hsub⟩ := hV
  obtain ⟨d, hdn, hdm⟩ : ∃ d : C, d ∈ D n ∧ ∀ m, level f ∈ D m → d ∈ D m := by
    by_cases hc : ∃ k, level f k = true
    · obtain ⟨k, hk⟩ := hc
      refine ⟨fun j ↦ decide (j = n + k), ⟨fun j hj ↦ ?_, n + k, by simp⟩,
        fun m hm ↦ ⟨fun j hj ↦ ?_, n + k, by simp⟩⟩
      · simp only [decide_eq_false_iff_not]; omega
      · have hkm : m ≤ k := by
          by_contra h
          have := hm.1 k (by omega)
          rw [hk] at this
          exact Bool.noConfusion this
        simp only [decide_eq_false_iff_not]; omega
    · refine ⟨fun j ↦ decide (j = n), ⟨fun j hj ↦ ?_, n, by simp⟩, fun m hm ↦ absurd hm.2 hc⟩
      simp only [decide_eq_false_iff_not]; omega
  have hcount : {x | (fun x ↦ if x ∈ I then f.val x else d) x ≠ d}.Countable := by
    refine (I.finite_toSet.subset fun x hx ↦ ?_).countable
    by_contra hxI
    have hxI' : x ∉ I := fun h ↦ hxI (Finset.mem_coe.2 h)
    simp [hxI'] at hx
  let y : Pt := ⟨fun x ↦ if x ∈ I then f.val x else d, ⟨d, hcount⟩⟩
  have hly : level y = d := levelEq hcount
  have hT : 𝓟 {g : Pt | ∀ m, f ∈ L m → g ∈ L m} ≤
      ⨅ s ∈ {s | f ∈ s ∧ s ∈ range L}, 𝓟 s := by
    refine le_iInf₂ fun s hs ↦ principal_mono.2 fun g hg ↦ ?_
    obtain ⟨hfs, m, rfl⟩ := hs
    exact hg m hfs
  refine ⟨y, ⟨hVA (hsub fun i hi ↦ ?_), hT hB fun m hm ↦ ?_⟩, ?_⟩
  · simp only [y, Finset.mem_coe.1 hi, ite_true]
    exact mem_of_mem_nhds (htt i)
  · change level y ∈ D m
    rw [hly]
    exact hdm m hm
  · change level y ∈ D n
    rw [hly]
    exact hdn

/-- The space is nonempty. -/
instance : Nonempty Pt := ⟨⟨fun _ ↦ fun _ ↦ false, ⟨fun _ ↦ false, by simp⟩⟩⟩

/-- The space is not a Baire space. -/
theorem notBaireSpace : ¬ BaireSpace Pt := by
  intro _
  have hd := dense_iInter_of_isOpen_nat isOpenL denseL
  have hempty : ⋂ n, L n = ∅ := by
    refine eq_empty_iff_forall_notMem.2 fun f hf ↦ ?_
    rw [mem_iInter] at hf
    obtain ⟨k, hk⟩ := (hf 0).2
    have := (hf (k + 1)).1 k (Nat.lt_succ_self k)
    rw [hk] at this
    exact Bool.noConfusion this
  rw [hempty] at hd
  simpa using hd (Classical.arbitrary Pt)

/-- The space is Hausdorff. -/
theorem t2Space : T2Space Pt :=
  T2Space.of_injective_continuous (fun _ _ h ↦ Pt.ext h) continuousVal

/-- The space is totally separated. -/
theorem totallySeparatedSpace : TotallySeparatedSpace Pt := by
  refine ⟨fun f _ g _ hfg ↦ ?_⟩
  obtain ⟨x, hx⟩ : ∃ x, f.val x ≠ g.val x := by
    by_contra h
    push Not at h
    exact hfg (Pt.ext (funext h))
  obtain ⟨k, hk⟩ : ∃ k, f.val x k ≠ g.val x k := by
    by_contra h
    push Not at h
    exact hx (funext h)
  have hcont : Continuous fun h : Pt ↦ h.val x k :=
    (continuous_apply k).comp ((continuous_apply x).comp continuousVal)
  set U : Set Pt := (fun h : Pt ↦ h.val x k) ⁻¹' {f.val x k}
  refine ⟨U, Uᶜ, (isOpen_discrete _).preimage hcont,
    ((isClosed_discrete _).preimage hcont).isOpen_compl, rfl, fun h ↦ hk h.symm, by simp,
    disjoint_compl_right⟩

/-- The space is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace Pt := by
  classical
  refine ⟨fun u _ ↦ ?_⟩
  set E : Set ℝ := ⋃ k, {x | (u k).val x ≠ level (u k)}
  have hE : E.Countable := countable_iUnion fun k ↦ levelSpec (u k)
  have : Countable E := hE.to_subtype
  let ψ : ℕ → (E → C) × C := fun k ↦ (fun e ↦ (u k).val e, level (u k))
  obtain ⟨⟨r, c⟩, φ, hφ, hψ⟩ := SeqCompactSpace.tendsto_subseq ψ
  have hout : ∀ k, ∀ x ∉ E, (u k).val x = level (u k) := fun k x hx ↦ by
    by_contra h
    exact hx (mem_iUnion.2 ⟨k, h⟩)
  have hcount : {x | (fun x ↦ if hx : x ∈ E then r ⟨x, hx⟩ else c) x ≠ c}.Countable := by
    refine hE.mono fun x hx ↦ ?_
    by_contra hxE
    simp [hxE] at hx
  let a : Pt := ⟨fun x ↦ if hx : x ∈ E then r ⟨x, hx⟩ else c, ⟨c, hcount⟩⟩
  have hla : level a = c := levelEq hcount
  refine ⟨a, mem_univ _, φ, hφ, ?_⟩
  rw [nhdsEq, tendsto_inf, tendsto_comap_iff]
  constructor
  · refine tendsto_pi_nhds.2 fun x ↦ ?_
    by_cases hx : x ∈ E
    · have := (((continuous_apply (⟨x, hx⟩ : E)).comp continuous_fst).tendsto (r, c)).comp hψ
      simpa [a, hx, ψ, Function.comp_def] using this
    · have := (continuous_snd.tendsto (r, c)).comp hψ
      simpa [a, hx, ψ, Function.comp_def, hout _ x hx] using this
  · simp only [tendsto_iInf, tendsto_principal]
    rintro s ⟨has, n, rfl⟩
    have hc : c ∈ D n := hla ▸ has
    have := ((continuous_snd.tendsto (r, c)).comp hψ) ((isOpenD n).mem_nhds hc)
    simpa [L, ψ, Function.comp_def] using this

end TopologyByExample.SigmaLevel

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.SolomonTopology
section _Consolidated_007

/-!
# The three-layer topology used in Solomon's example

An almost-disjoint family of supports converging to real levels gives a discrete
extension. An apex is adjoined using final intervals of levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

/-- The isolated carrier of Solomon's construction. -/
abbrev SolomonInterval := Ioo (0 : ℝ) 1

/-- The support data for a three-layer space with a final-level apex. -/
structure SolomonSystem where
  /-- Labels of the middle-layer points. -/
  Middle : Type
  /-- The level of each middle point. -/
  level : Middle → SolomonInterval
  /-- Its isolated support. -/
  support : Middle → Set SolomonInterval
  /-- Different supports have finite intersection. -/
  finite_inter : ∀ a b, a ≠ b → (support a ∩ support b).Finite
  /-- Each support converges cofinitely to its level in the usual real topology. -/
  converges : ∀ a U, IsOpen U → (level a : ℝ) ∈ U →
    (support a \ (fun x : SolomonInterval ↦ (x : ℝ)) ⁻¹' U).Finite
  /-- Every support stays a positive distance below the apex level. -/
  bounded : ∀ a, ∃ t : ℝ, t < 1 ∧ ∀ x ∈ support a, (x : ℝ) ≤ t

namespace SolomonSystem

/-- The three strata: isolated interval points, support points and an apex. -/
inductive Space (d : SolomonSystem)
  /-- An isolated point. -/
  | isolated (x : SolomonInterval)
  /-- A middle point. -/
  | middle (a : d.Middle)
  /-- The final point. -/
  | apex

namespace Space

variable {d : SolomonSystem}

/-- The apex always supplies a point. -/
instance : Nonempty (Space d) := ⟨apex⟩

/-- The isolated midpoint and the apex are distinct. -/
instance : Nontrivial (Space d) :=
  ⟨⟨isolated ⟨1 / 2, by norm_num⟩, apex, by simp⟩⟩

/-- The real coordinate on all three strata. -/
def height : Space d → ℝ
  | isolated x => x
  | middle a => d.level a
  | apex => 1

/-- Every point has level at most one. -/
theorem height_le_one (x : Space d) : height x ≤ 1 := by
  cases x with
  | isolated x => exact x.property.2.le
  | middle a => exact (d.level a).property.2.le
  | apex => exact le_rfl

/-- Every point other than the apex has level strictly below one. -/
theorem height_lt_one {x : Space d} (hx : x ≠ apex) : height x < 1 := by
  cases x with
  | isolated x => exact x.property.2
  | middle a => exact (d.level a).property.2
  | apex => exact (hx rfl).elim

/-- Openness consists of cofinite support tails and a final interval at the apex. -/
instance : TopologicalSpace (Space d) where
  IsOpen U := (∀ a, middle a ∈ U → (d.support a \ isolated ⁻¹' U).Finite) ∧
    (apex ∈ U → ∃ t : ℝ, t < 1 ∧ ∀ x, t < height x → x ∈ U)
  isOpen_univ := ⟨by simp, fun _ ↦ ⟨0, zero_lt_one, by simp⟩⟩
  isOpen_inter U V hU hV := by
    constructor
    · intro a ha
      simpa only [preimage_inter, sdiff_inter] using (hU.1 a ha.1).union (hV.1 a ha.2)
    · intro ha
      obtain ⟨t, ht, hUt⟩ := hU.2 ha.1
      obtain ⟨s, hs, hVs⟩ := hV.2 ha.2
      exact ⟨max t s, max_lt ht hs, fun x hx ↦
        ⟨hUt x (lt_of_le_of_lt (le_max_left _ _) hx),
         hVs x (lt_of_le_of_lt (le_max_right _ _) hx)⟩⟩
  isOpen_sUnion S hS := by
    constructor
    · intro a ha
      obtain ⟨U, hUS, haU⟩ := ha
      apply (hS U hUS).1 a haU |>.subset
      intro x hx
      exact ⟨hx.1, fun h ↦ hx.2 ⟨U, hUS, h⟩⟩
    · rintro ⟨U, hUS, haU⟩
      obtain ⟨t, ht, hUt⟩ := (hS U hUS).2 haU
      exact ⟨t, ht, fun x hx ↦ ⟨U, hUS, hUt x hx⟩⟩

/-- Isolated points have open singletons. -/
theorem isOpen_singleton_isolated (x : SolomonInterval) :
    IsOpen ({isolated x} : Set (Space d)) := by
  constructor <;> simp

/-- A support neighbourhood with finitely many isolated points removed. -/
def basic (a : d.Middle) (F : Finset SolomonInterval) : Set (Space d) :=
  {middle a} ∪ isolated '' (d.support a \ (F : Set SolomonInterval))

/-- The middle point lies in its basic neighbourhood. -/
theorem mem_basic (a : d.Middle) (F : Finset SolomonInterval) : middle a ∈ basic a F :=
  Or.inl rfl

/-- Middle-point membership in a basic set. -/
@[simp] theorem middle_mem_basic {a b : d.Middle} {F : Finset SolomonInterval} :
    middle b ∈ basic a F ↔ b = a := by simp [basic]

/-- Isolated-point membership in a basic set. -/
@[simp] theorem isolated_mem_basic {a : d.Middle} {F : Finset SolomonInterval}
    {x : SolomonInterval} : isolated x ∈ basic a F ↔ x ∈ d.support a ∧ x ∉ F := by
  simp [basic]

/-- No basic middle neighbourhood contains the apex. -/
@[simp] theorem apex_notMem_basic {a : d.Middle} {F : Finset SolomonInterval} :
    apex ∉ basic a F := by simp [basic]

/-- Every basic middle neighbourhood is open. -/
theorem isOpen_basic (a : d.Middle) (F : Finset SolomonInterval) : IsOpen (basic a F) := by
  constructor
  · intro b hb
    have hba := middle_mem_basic.mp hb
    subst b
    apply F.finite_toSet.subset
    intro x hx
    by_contra hxF
    exact hx.2 (isolated_mem_basic.mpr ⟨hx.1, hxF⟩)
  · exact fun h ↦ (apex_notMem_basic h).elim

/-- Every open neighbourhood of a middle point contains a basic one. -/
theorem exists_basic_subset {a : d.Middle} {U : Set (Space d)}
    (hU : IsOpen U) (ha : middle a ∈ U) : ∃ F, basic a F ⊆ U := by
  classical
  let F := (hU.1 a ha).toFinset
  refine ⟨F, ?_⟩
  rintro x (hx | ⟨y, hy, rfl⟩)
  · simpa only [mem_singleton_iff.mp hx] using ha
  · by_contra hyU
    exact hy.2 (by simpa [F] using (show y ∈ d.support a \ isolated ⁻¹' U from ⟨hy.1, hyU⟩))

/-- Every singleton is closed. -/
instance t1Space : T1Space (Space d) := by
  constructor
  intro x
  apply isOpen_compl_iff.mp
  constructor
  · intro a ha
    cases x with
    | isolated y =>
      apply (finite_singleton y).subset
      intro z hz
      simpa using not_not.mp hz.2
    | middle b =>
      convert (finite_empty : (∅ : Set SolomonInterval).Finite) using 1
      ext z
      simp
    | apex =>
      convert (finite_empty : (∅ : Set SolomonInterval).Finite) using 1
      ext z
      simp
  · intro hx
    have hx' : x ≠ apex := by simpa [eq_comm] using hx
    refine ⟨height x, height_lt_one hx', ?_⟩
    intro y hy
    simpa only [mem_compl_iff, mem_singleton_iff] using
      (fun h : y = x ↦ by simp [h] at hy : y ≠ x)

/-- Basic middle neighbourhoods are clopen. -/
theorem isClopen_basic (a : d.Middle) (F : Finset SolomonInterval) : IsClopen (basic a F) := by
  refine ⟨isOpen_compl_iff.mp ?_, isOpen_basic a F⟩
  constructor
  · intro b hb
    have hba : b ≠ a := by simpa using hb
    apply (d.finite_inter b a hba).subset
    intro x hx
    have hx' : isolated x ∈ basic a F := not_not.mp hx.2
    exact ⟨hx.1, (isolated_mem_basic.mp hx').1⟩
  · intro _
    obtain ⟨t, ht, hts⟩ := d.bounded a
    refine ⟨max t (d.level a : ℝ), max_lt ht (d.level a).property.2, ?_⟩
    intro x hx hxb
    cases x with
    | isolated x =>
      exact (not_lt_of_ge (le_trans (hts x (isolated_mem_basic.mp hxb).1)
        (le_max_left _ _))) hx
    | middle b =>
      have hba := middle_mem_basic.mp hxb
      subst b
      exact (not_lt_of_ge (le_max_right _ _)) hx
    | apex => exact apex_notMem_basic hxb

/-- Every non-apex point has a clopen neighbourhood inside any given open neighbourhood. -/
theorem exists_clopen_subset {x : Space d} (hx : x ≠ apex)
    {U : Set (Space d)} (hU : IsOpen U) (hxU : x ∈ U) :
    ∃ V, IsClopen V ∧ x ∈ V ∧ V ⊆ U := by
  cases x with
  | isolated x =>
    exact ⟨{isolated x}, ⟨isClosed_singleton, isOpen_singleton_isolated x⟩,
      rfl, singleton_subset_iff.mpr hxU⟩
  | middle a =>
    obtain ⟨F, hF⟩ := exists_basic_subset hU hxU
    exact ⟨basic a F, isClopen_basic a F, mem_basic a F, hF⟩
  | apex => exact (hx rfl).elim

/-- Distinct points can be separated by a clopen set. -/
instance totallySeparatedSpace : TotallySeparatedSpace (Space d) := by
  rw [totallySeparatedSpace_iff_exists_isClopen]
  intro x y hxy
  by_cases hx : x = apex
  · obtain ⟨V, hV, hyV, hVx⟩ := exists_clopen_subset
      (U := ({x} : Set (Space d))ᶜ)
      (show y ≠ apex by simpa [hx] using hxy.symm)
      isClosed_singleton.isOpen_compl (by simpa [eq_comm] using hxy)
    exact ⟨Vᶜ, hV.compl, fun h ↦ hVx h rfl, by simpa using hyV⟩
  · obtain ⟨V, hV, hxV, hVy⟩ := exists_clopen_subset hx
      isClosed_singleton.isOpen_compl (by simpa using hxy)
    exact ⟨V, hV, hxV, fun h ↦ hVy h rfl⟩

/-- Three strata suffice to isolate a point in every nonempty subset. -/
instance scatteredSpace : ScatteredSpace (Space d) := by
  refine ⟨fun s hs ↦ eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_⟩
  have hi (x : SolomonInterval) (hx : isolated x ∈ s) : False := by
    obtain ⟨y, ⟨hy, _⟩, hne⟩ := accPt_iff_nhds.mp (hs _ hx) _
      ((isOpen_singleton_isolated x).mem_nhds rfl)
    exact hne hy
  have hm (a : d.Middle) (ha : middle a ∈ s) : False := by
    obtain ⟨y, ⟨hy, hys⟩, hne⟩ := accPt_iff_nhds.mp (hs _ ha) _
      ((isOpen_basic a ∅).mem_nhds (mem_basic a ∅))
    cases y with
    | isolated x => exact hi x hys
    | middle b => exact hne (congrArg middle (middle_mem_basic.mp hy))
    | apex => exact apex_notMem_basic hy
  cases z with
  | isolated x => exact hi x hz
  | middle a => exact hm a hz
  | apex =>
    obtain ⟨y, ⟨_, hys⟩, hne⟩ := accPt_iff_nhds.mp (hs _ hz) _ (univ_mem : univ ∈ 𝓝 apex)
    cases y with
    | isolated x => exact hi x hys
    | middle a => exact hm a hys
    | apex => exact hne rfl

/-- The coordinate extends continuously across both the middle layer and the apex. -/
theorem continuous_height : Continuous (height : Space d → ℝ) := by
  rw [continuous_def]
  intro U hU
  constructor
  · intro a ha
    exact d.converges a U hU ha
  · intro ha
    obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.mp hU 1 ha
    refine ⟨1 - ε, by linarith, ?_⟩
    intro x hx
    apply hεU
    rw [Metric.mem_ball, Real.dist_eq, abs_of_nonpos (sub_nonpos.mpr (height_le_one x))]
    linarith

/-- The continuous level and the off-apex clopen bases give complete regularity. -/
instance completelyRegularSpace : CompletelyRegularSpace (Space d) := by
  classical
  rw [completelyRegularSpace_iff_isOpen]
  intro x U hU hxU
  by_cases hx : x = apex
  · subst x
    obtain ⟨t, ht, htU⟩ := hU.2 hxU
    let g : Space d → unitInterval := fun y ↦ projIcc 0 1 zero_le_one ((1 - height y) / (1 - t))
    have hden : 0 < 1 - t := sub_pos.mpr ht
    refine ⟨g, continuous_projIcc.comp ((continuous_const.sub continuous_height).div_const _),
      ?_, ?_⟩
    · simp [g, height, projIcc_left]
    · intro y hy
      have hyt : height y ≤ t := le_of_not_gt (fun h ↦ hy (htU y h))
      have hfrac : 1 ≤ (1 - height y) / (1 - t) :=
        (le_div_iff₀ hden).mpr (by linarith)
      exact projIcc_of_right_le _ hfrac
  · obtain ⟨V, hV, hxV, hVU⟩ := exists_clopen_subset hx hU hxU
    refine ⟨Vᶜ.indicator (fun _ ↦ (1 : unitInterval)),
      IsClopen.continuous_indicator hV.compl continuous_const, ?_, ?_⟩
    · simp [hxV]
    · intro y hy
      exact indicator_of_mem (show y ∈ Vᶜ from fun h ↦ hy (hVU h)) _

/-- A bounded collection of middle points is closed. -/
theorem isClosed_middle_image {A : Set d.Middle}
    (hA : ∃ t : ℝ, t < 1 ∧ ∀ a ∈ A, (d.level a : ℝ) ≤ t) :
    IsClosed (middle '' A : Set (Space d)) := by
  apply isOpen_compl_iff.mp
  constructor
  · intro a _
    convert (finite_empty : (∅ : Set SolomonInterval).Finite) using 1
    ext x
    simp
  · intro _
    obtain ⟨t, ht, hAt⟩ := hA
    refine ⟨t, ht, ?_⟩
    rintro x hx ⟨a, ha, rfl⟩
    exact (not_lt_of_ge (hAt a ha)) hx

end Space
end SolomonSystem
end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.SolomonFamilies
section _Consolidated_008

/-!
# Maximal sequence families for Solomon's scattered space

At each level, Zorn's lemma chooses a maximal almost-disjoint family of increasing
sequence ranges. Reflection across the level supplies each middle point's support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

/-- A prescribed class of infinite subsets admits a maximal almost-disjoint subfamily. -/
theorem exists_restricted_maximal_almostDisjoint {α : Type*} (P : Set α → Prop)
    (hP : ∀ s, P s → s.Infinite) :
    ∃ A : Set (Set α), (∀ s ∈ A, P s) ∧ A.Pairwise (fun s t ↦ (s ∩ t).Finite) ∧
      ∀ t, P t → ∃ s ∈ A, (s ∩ t).Infinite := by
  classical
  let Q : Set (Set α) → Prop := fun A ↦
    (∀ s ∈ A, P s) ∧ A.Pairwise (fun s t ↦ (s ∩ t).Finite)
  have hbound : ∀ c ⊆ {A | Q A}, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ ub ∈ {A | Q A}, ∀ s ∈ c, s ⊆ ub := by
    intro c hc hchain _
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · rintro s ⟨A, hA, hs⟩
      exact (hc hA).1 s hs
    · rintro s ⟨A, hA, hs⟩ t ⟨B, hB, ht⟩ hst
      rcases hchain.total hA hB with hAB | hBA
      · exact (hc hB).2 (hAB hs) ht hst
      · exact (hc hA).2 hs (hBA ht) hst
  obtain ⟨A, _, hmax⟩ := zorn_subset_nonempty {A | Q A} hbound ∅ (by simp [Q])
  refine ⟨A, hmax.1.1, hmax.1.2, ?_⟩
  intro t ht
  by_contra hn
  have hfin : ∀ s ∈ A, (s ∩ t).Finite := by
    intro s hs
    exact not_infinite.mp (fun h ↦ hn ⟨s, hs, h⟩)
  have hins : Q (insert t A) := by
    constructor
    · intro s hs
      rcases hs with rfl | hs
      · exact ht
      · exact hmax.1.1 s hs
    · intro s hs u hu hsu
      rcases hs with rfl | hs <;> rcases hu with rfl | hu
      · exact (hsu rfl).elim
      · simpa only [inter_comm] using hfin u hu
      · exact hfin s hs
      · exact hmax.1.2 hs hu hsu
  have htA := hmax.2 hins (subset_insert t A) (mem_insert t A)
  exact hP t ht (by simpa using hfin t htA)

namespace Solomon

/-- The permitted increasing sequence ranges below a level. -/
def LeftSequence (r : SolomonInterval) (s : Set ℝ) : Prop :=
  ∃ u : ℕ → ℝ, StrictMono u ∧
    (∀ n, u n ∈ Ioo ((r : ℝ) - min (r : ℝ) (1 - r)) r) ∧
    Tendsto u atTop (𝓝 (r : ℝ)) ∧ range u = s

/-- Each permitted range is infinite. -/
theorem LeftSequence.infinite {r : SolomonInterval} {s : Set ℝ} (hs : LeftSequence r s) :
    s.Infinite := by
  obtain ⟨u, hu, _, _, rfl⟩ := hs
  exact infinite_range_of_injective hu.injective

/-- A maximal almost-disjoint permitted family exists at every level. -/
theorem exists_family (r : SolomonInterval) :
    ∃ A : Set (Set ℝ), (∀ s ∈ A, LeftSequence r s) ∧
      A.Pairwise (fun s t ↦ (s ∩ t).Finite) ∧
      ∀ t, LeftSequence r t → ∃ s ∈ A, (s ∩ t).Infinite :=
  exists_restricted_maximal_almostDisjoint (LeftSequence r) fun _ hs ↦ hs.infinite

/-- A fixed maximal family at a level. -/
noncomputable def family (r : SolomonInterval) : Set (Set ℝ) := (exists_family r).choose

/-- Members of the fixed family are permitted sequence ranges. -/
theorem family_leftSequence {r : SolomonInterval} {s : Set ℝ} (hs : s ∈ family r) :
    LeftSequence r s := (exists_family r).choose_spec.1 s hs

/-- Distinct members of the fixed family have finite intersection. -/
theorem family_finite_inter (r : SolomonInterval) :
    (family r).Pairwise (fun s t ↦ (s ∩ t).Finite) := (exists_family r).choose_spec.2.1

/-- Every permitted sequence meets some chosen sequence infinitely often. -/
theorem family_meets {r : SolomonInterval} {t : Set ℝ} (ht : LeftSequence r t) :
    ∃ s ∈ family r, (s ∩ t).Infinite := (exists_family r).choose_spec.2.2 t ht

/-- Reflection about a real level. -/
def reflect (r x : ℝ) : ℝ := 2 * r - x

/-- Reflection is injective. -/
theorem reflect_injective (r : ℝ) : Function.Injective (reflect r) := by
  intro x y hxy
  dsimp [reflect] at hxy
  linarith

/-- A sequence range together with its reflection. -/
def realSupport (r : ℝ) (s : Set ℝ) : Set ℝ := s ∪ reflect r '' s

/-- Outside every neighbourhood of its limit, a convergent sequence has finite range. -/
theorem finite_range_diff_of_tendsto {u : ℕ → ℝ} {r : ℝ}
    (hu : Tendsto u atTop (𝓝 r)) {U : Set ℝ} (hU : U ∈ 𝓝 r) :
    (range u \ U).Finite := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hu hU)
  apply ((finite_Iio N).image u).subset
  rintro x ⟨⟨n, rfl⟩, hnU⟩
  exact ⟨n, lt_of_not_ge (fun hn ↦ hnU (hN n hn)), rfl⟩

/-- Reflected supports converge cofinitely to the common real level. -/
theorem LeftSequence.support_converges {r : SolomonInterval} {s : Set ℝ}
    (hs : LeftSequence r s) {U : Set ℝ} (hU : IsOpen U) (hrU : (r : ℝ) ∈ U) :
    (realSupport r s \ U).Finite := by
  obtain ⟨u, _, _, hu, rfl⟩ := hs
  have href : Tendsto (fun n ↦ reflect r (u n)) atTop (𝓝 (r : ℝ)) := by
    simpa only [reflect, show 2 * (r : ℝ) - r = r by ring] using (tendsto_const_nhds.sub hu :
      Tendsto (fun n ↦ 2 * (r : ℝ) - u n) atTop (𝓝 (2 * r - r)))
  rw [realSupport, union_sdiff_distrib, ← range_comp]
  exact (finite_range_diff_of_tendsto hu (hU.mem_nhds hrU)).union
    (finite_range_diff_of_tendsto href (hU.mem_nhds hrU))

/-- Every support lies in the isolated interval and is bounded strictly below one. -/
theorem LeftSequence.support_bounds {r : SolomonInterval} {s : Set ℝ}
    (hs : LeftSequence r s) :
    realSupport r s ⊆ Ioo 0 1 ∧ ∃ t : ℝ, t < 1 ∧ ∀ x ∈ realSupport r s, x ≤ t := by
  obtain ⟨u, hu, hmem, _, rfl⟩ := hs
  let t : ℝ := max r (2 * r - u 0)
  have ht : t < 1 := by
    have h0 := (hmem 0).1
    have hmin := min_le_right (r : ℝ) (1 - r)
    exact max_lt r.property.2 (by linarith)
  have hbound : ∀ x ∈ realSupport r (range u), 0 < x ∧ x ≤ t := by
    intro x hx
    rcases hx with ⟨n, rfl⟩ | ⟨_, ⟨n, rfl⟩, rfl⟩
    · have hn := (hmem n).1
      have hmin := min_le_left (r : ℝ) (1 - r)
      exact ⟨by linarith, (hmem n).2.le.trans (le_max_left _ _)⟩
    · have hn := (hmem n).2
      have hmono := hu.monotone (Nat.zero_le n)
      exact ⟨by dsimp [reflect]; linarith [r.property.1],
        (show reflect r (u n) ≤ 2 * r - u 0 by dsimp [reflect]; linarith).trans
          (le_max_right _ _)⟩
  exact ⟨fun x hx ↦ ⟨(hbound x hx).1, (hbound x hx).2.trans_lt ht⟩,
    t, ht, fun x hx ↦ (hbound x hx).2⟩

/-- Supports at distinct real levels have finite intersection. -/
theorem finite_inter_of_ne_level {r q : SolomonInterval} {s t : Set ℝ}
    (hs : LeftSequence r s) (ht : LeftSequence q t) (hrq : r ≠ q) :
    (realSupport r s ∩ realSupport q t).Finite := by
  have hrq' : (r : ℝ) ≠ q := fun h ↦ hrq (Subtype.ext h)
  obtain ⟨U, V, hU, hV, hrU, hqV, hUV⟩ := t2_separation hrq'
  apply ((hs.support_converges hU hrU).union (ht.support_converges hV hqV)).subset
  intro x hx
  by_cases hxU : x ∈ U
  · exact Or.inr ⟨hx.2, fun hxV ↦ hUV.le_bot ⟨hxU, hxV⟩⟩
  · exact Or.inl ⟨hx.1, hxU⟩

/-- At one level, finite intersections remain finite after reflection. -/
theorem finite_inter_same_level {r : SolomonInterval} {s t : Set ℝ}
    (hs : LeftSequence r s) (ht : LeftSequence r t) (hst : (s ∩ t).Finite) :
    (realSupport r s ∩ realSupport r t).Finite := by
  have hleft : ∀ a ∈ s, a < (r : ℝ) := by
    obtain ⟨u, _, hu, _, rfl⟩ := hs
    rintro a ⟨n, rfl⟩
    exact (hu n).2
  have hleft' : ∀ a ∈ t, a < (r : ℝ) := by
    obtain ⟨u, _, hu, _, rfl⟩ := ht
    rintro a ⟨n, rfl⟩
    exact (hu n).2
  apply (hst.union (hst.image (reflect r))).subset
  rintro x ⟨hx, hy⟩
  rcases hx with hx | ⟨a, ha, rfl⟩ <;> rcases hy with hy | ⟨b, hb, hab⟩
  · exact Or.inl ⟨hx, hy⟩
  · have h1 := hleft x hx
    have h2 := hleft' b hb
    dsimp [reflect] at hab
    linarith
  · have h1 := hleft a ha
    have h2 := hleft' _ hy
    dsimp [reflect] at h2
    linarith
  · have hba := reflect_injective r hab
    subst b
    exact Or.inr ⟨a, ⟨ha, hb⟩, rfl⟩

/-- Labels of Solomon's middle layer. -/
def Middle := Σ r : SolomonInterval, family r

/-- The concrete support system selected by the maximal families. -/
noncomputable def system : SolomonSystem where
  Middle := Middle
  level a := a.1
  support a := (fun x : SolomonInterval ↦ (x : ℝ)) ⁻¹' realSupport a.1 a.2
  finite_inter := by
    intro a b hab
    have hfin : (realSupport a.1 a.2 ∩ realSupport b.1 b.2).Finite := by
      by_cases hr : a.1 = b.1
      · obtain ⟨r, s⟩ := a
        obtain ⟨q, t⟩ := b
        dsimp at hr
        subst q
        have hst : s.val ≠ t.val := by
          intro h
          exact hab (by congr 1; exact Subtype.ext h)
        exact finite_inter_same_level (family_leftSequence s.property)
          (family_leftSequence t.property) (family_finite_inter r s.property t.property hst)
      · exact finite_inter_of_ne_level (family_leftSequence a.2.property)
          (family_leftSequence b.2.property) hr
    exact hfin.preimage Subtype.val_injective.injOn
  converges := by
    intro a U hU haU
    exact ((family_leftSequence a.2.property).support_converges hU haU).preimage
      Subtype.val_injective.injOn
  bounded := by
    intro a
    obtain ⟨t, ht, hbound⟩ := (family_leftSequence a.2.property).support_bounds.2
    exact ⟨t, ht, fun x hx ↦ hbound x hx⟩

end Solomon

/-- Solomon's scattered space from maximal reflected sequence families. -/
abbrev SolomonScattered := SolomonSystem.Space Solomon.system

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.SolomonMaximality
section _Consolidated_009

/-!
# Consequences of maximality in Solomon's construction

Containing an entire middle fibre forces an open set's isolated trace to contain
an ordinary deleted neighbourhood of the level. No continuity is asserted for
the inclusion of the usual interval into the isolated stratum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter
open TopologyByExample.SolomonSystem.Space

namespace TopologyByExample.Solomon

/-- The isolated trace, viewed in the usual real line. -/
def trace (U : Set SolomonScattered) : Set ℝ :=
  (fun x : SolomonInterval ↦ (x : ℝ)) '' (isolated ⁻¹' U)

/-- Membership of an interval point in the real trace. -/
@[simp] theorem mem_trace {U : Set SolomonScattered} {x : SolomonInterval} :
    (x : ℝ) ∈ trace U ↔ isolated x ∈ U := by
  constructor
  · rintro ⟨y, hy, hyx⟩
    exact Subtype.ext hyx ▸ hy
  · intro hx
    exact ⟨x, hx, rfl⟩

/-- The trace lies in the isolated interval. -/
theorem trace_subset (U : Set SolomonScattered) : trace U ⊆ Ioo 0 1 := by
  rintro x ⟨y, _, rfl⟩
  exact y.property

/-- The trace of a complement is the relative complement in the isolated interval. -/
theorem trace_compl (U : Set SolomonScattered) : trace Uᶜ = Ioo 0 1 \ trace U := by
  ext x
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact ⟨y.property, fun h ↦ hy (mem_trace.mp h)⟩
  · rintro ⟨hxI, hxU⟩
    exact ⟨⟨x, hxI⟩, fun h ↦ hxU (mem_trace.mpr h), rfl⟩

/-- Openness at a middle point gives a cofinite subset of its real support. -/
theorem finite_support_diff_trace {U : Set SolomonScattered} (hU : IsOpen U)
    {a : Middle} (ha : middle a ∈ U) : (realSupport a.1 a.2 \ trace U).Finite := by
  apply ((hU.1 a ha).image (fun x : SolomonInterval ↦ (x : ℝ))).subset
  intro x hx
  have hxI := (family_leftSequence a.2.property).support_bounds.1 hx.1
  refine ⟨⟨x, hxI⟩, ⟨hx.1, ?_⟩, rfl⟩
  exact fun h ↦ hx.2 (mem_trace.mpr h)

/-- A set approaching a level from below contains a permitted increasing sequence. -/
theorem exists_leftSequence_subset {r : SolomonInterval} {B : Set ℝ}
    (hB : ∀ a < (r : ℝ), ∃ x ∈ B, a < x ∧ x < r) :
    ∃ s, LeftSequence r s ∧ s ⊆ B := by
  let l : ℝ := r - min (r : ℝ) (1 - r)
  have hl : l < r := by
    have hm : 0 < min (r : ℝ) (1 - r) := lt_min r.property.1 (sub_pos.mpr r.property.2)
    dsimp [l]
    linarith
  let C : Set ℝ := B ∩ Ioo l r
  have hne : C.Nonempty := by
    obtain ⟨x, hx, hlx, hxr⟩ := hB l hl
    exact ⟨x, hx, hlx, hxr⟩
  have hlub : IsLUB C (r : ℝ) := by
    constructor
    · exact fun x hx ↦ hx.2.2.le
    · intro b hb
      by_contra hbr
      obtain ⟨x, hxB, hmax, hxr⟩ := hB (max l b) (max_lt hl (lt_of_not_ge hbr))
      have hxC : x ∈ C := ⟨hxB, (le_max_left _ _).trans_lt hmax, hxr⟩
      exact (not_lt_of_ge (hb hxC)) ((le_max_right _ _).trans_lt hmax)
  obtain ⟨u, hu, _, hut, huC⟩ := hlub.exists_seq_strictMono_tendsto_of_notMem
    (fun h ↦ (lt_irrefl (r : ℝ)) h.2.2) hne
  exact ⟨range u, ⟨u, hu, fun n ↦ (huC n).2, hut, rfl⟩,
    by rintro x ⟨n, rfl⟩; exact (huC n).1⟩

/-- Containing the full middle fibre forces a left interval into the isolated trace. -/
theorem exists_left_interval_subset_trace {U : Set SolomonScattered} (hU : IsOpen U)
    (r : SolomonInterval) (hf : ∀ s : family r, middle (d := system) ⟨r, s⟩ ∈ U) :
    ∃ l : ℝ, l < r ∧ Ioo l (r : ℝ) ⊆ trace U := by
  by_contra hn
  have hbad : ∀ l < (r : ℝ), ∃ x ∈ (trace U)ᶜ, l < x ∧ x < r := by
    intro l hl
    have hnot : ¬ Ioo l (r : ℝ) ⊆ trace U := fun h ↦ hn ⟨l, hl, h⟩
    obtain ⟨x, hx, hxU⟩ := not_subset.mp hnot
    exact ⟨x, hxU, hx⟩
  obtain ⟨s, hs, hsB⟩ := exists_leftSequence_subset hbad
  obtain ⟨t, ht, hts⟩ := family_meets hs
  have hfin := finite_support_diff_trace hU (hf ⟨t, ht⟩)
  apply hts
  apply hfin.subset
  intro x hx
  exact ⟨Or.inl hx.1, hsB hx.2⟩

/-- Reflection interchanges the two sides of its level. -/
@[simp] theorem reflect_reflect (r x : ℝ) : reflect r (reflect r x) = x := by
  dsimp [reflect]
  ring

/-- The full middle fibre also forces a right interval into the isolated trace. -/
theorem exists_right_interval_subset_trace {U : Set SolomonScattered} (hU : IsOpen U)
    (r : SolomonInterval) (hf : ∀ s : family r, middle (d := system) ⟨r, s⟩ ∈ U) :
    ∃ b : ℝ, (r : ℝ) < b ∧ Ioo (r : ℝ) b ⊆ trace U := by
  by_contra hn
  have hbad : ∀ l < (r : ℝ),
      ∃ x ∈ {x | reflect r x ∉ trace U}, l < x ∧ x < r := by
    intro l hl
    have hnot : ¬ Ioo (r : ℝ) (2 * r - l) ⊆ trace U :=
      fun h ↦ hn ⟨2 * r - l, by linarith, h⟩
    obtain ⟨x, hx, hxU⟩ := not_subset.mp hnot
    refine ⟨reflect r x, by simpa using hxU, ?_, ?_⟩ <;> dsimp [reflect] <;> linarith [hx.1, hx.2]
  obtain ⟨s, hs, hsB⟩ := exists_leftSequence_subset hbad
  obtain ⟨t, ht, hts⟩ := family_meets hs
  have hfin := finite_support_diff_trace hU (hf ⟨t, ht⟩)
  apply hts.image (reflect_injective r).injOn
  apply hfin.subset
  rintro x ⟨y, hy, rfl⟩
  exact ⟨Or.inr ⟨y, hy.1, rfl⟩, hsB hy.2⟩

/-- A whole middle fibre forces a genuinely deleted ordinary neighbourhood into the trace. -/
theorem exists_deleted_interval_subset_trace {U : Set SolomonScattered} (hU : IsOpen U)
    (r : SolomonInterval) (hf : ∀ s : family r, middle (d := system) ⟨r, s⟩ ∈ U) :
    ∃ l b : ℝ, l < r ∧ (r : ℝ) < b ∧ Ioo l b \ {(r : ℝ)} ⊆ trace U := by
  obtain ⟨l, hl, hlU⟩ := exists_left_interval_subset_trace hU r hf
  obtain ⟨b, hb, hbU⟩ := exists_right_interval_subset_trace hU r hf
  refine ⟨l, b, hl, hb, ?_⟩
  intro x hx
  rcases lt_or_gt_of_ne hx.2 with hxr | hrx
  · exact hlU ⟨hx.1.1, hxr⟩
  · exact hbU ⟨hrx, hx.1.2⟩

/-- A full middle fibre puts its level in the closure of the ordinary trace's interior. -/
theorem mem_closure_interior_trace {U : Set SolomonScattered} (hU : IsOpen U)
    (r : SolomonInterval) (hf : ∀ s : family r, middle (d := system) ⟨r, s⟩ ∈ U) :
    (r : ℝ) ∈ closure (interior (trace U)) := by
  obtain ⟨l, hl, hlU⟩ := exists_left_interval_subset_trace hU r hf
  apply closure_mono (interior_maximal hlU isOpen_Ioo)
  rw [closure_Ioo hl.ne]
  exact ⟨hl.le, le_rfl⟩

end TopologyByExample.Solomon

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.SolomonZeroDimension
section _Consolidated_010

/-!
# Solomon's apex has no clopen neighbourhood basis

The supremum of the gaps in a clopen set's real trace lies strictly inside the
unit interval. Reflecting gaps approaching this supremum into the dense side
contradicts maximal almost-disjointness and the cofinite middle neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter
open TopologyByExample.SolomonSystem.Space

namespace TopologyByExample.Solomon

/-- A clopen apex neighbourhood cannot be confined to the upper half of the levels. -/
theorem not_clopen_apex_upper_half {U : Set SolomonScattered} (hU : IsClopen U)
    (haU : apex ∈ U) (hhalf : U ⊆ height ⁻¹' Ioi (1 / 2 : ℝ)) : False := by
  let A := trace U
  let D := Ioo (0 : ℝ) 1 \ closure A
  have hAhalf : closure A ⊆ Ici (1 / 2 : ℝ) := by
    apply closure_minimal _ isClosed_Ici
    rintro x ⟨y, hy, rfl⟩
    exact (hhalf hy).le
  have hquarter : (1 / 4 : ℝ) ∈ D :=
    ⟨⟨by norm_num, by norm_num⟩, fun h ↦ by have := hAhalf h; norm_num at this⟩
  have hDne : D.Nonempty := ⟨_, hquarter⟩
  obtain ⟨a, ha, haU'⟩ := hU.isOpen.2 haU
  let b : ℝ := max a (1 / 2)
  have hb : b < 1 := max_lt ha (by norm_num)
  have hDb : ∀ x ∈ D, x ≤ b := by
    intro x hx
    by_contra hxb
    have hxU : isolated (d := system) ⟨x, hx.1⟩ ∈ U :=
      haU' _ ((le_max_left a (1 / 2)).trans_lt (lt_of_not_ge hxb))
    exact hx.2 (subset_closure (mem_trace.mpr hxU))
  have hbounded : BddAbove D := ⟨b, hDb⟩
  let t : ℝ := sSup D
  have ht0 : 0 < t := lt_of_lt_of_le (by norm_num : (0 : ℝ) < 1 / 4)
    (le_csSup hbounded hquarter)
  have ht1 : t < 1 := (csSup_le hDne hDb).trans_lt hb
  have hDopen : IsOpen D := isOpen_Ioo.inter isClosed_closure.isOpen_compl
  have hDlt : ∀ x ∈ D, x < t := by
    intro x hx
    obtain ⟨ε, hε, hεD⟩ := Metric.isOpen_iff.mp hDopen x hx
    have hyD : x + ε / 2 ∈ D := by
      apply hεD
      rw [Metric.mem_ball, Real.dist_eq]
      have habs : |x + ε / 2 - x| = ε / 2 := by rw [show x + ε / 2 - x = ε / 2 by ring,
        abs_of_pos (by positivity)]
      rw [habs]
      linarith
    have hyt := le_csSup hbounded hyD
    dsimp [t]
    linarith
  have hright : Ioo t 1 ⊆ closure A := by
    intro x hx
    by_contra hxA
    have hxD : x ∈ D := ⟨⟨ht0.trans hx.1, hx.2⟩, hxA⟩
    exact (not_lt_of_ge (le_csSup hbounded hxD)) hx.1
  let r : SolomonInterval := ⟨t, ht0, ht1⟩
  have hbad : ∀ l < (r : ℝ), ∃ x ∈ {x | x ∉ A ∧ reflect r x ∈ A},
      l < x ∧ x < r := by
    intro l hl
    let k : ℝ := max l (2 * t - 1)
    have hk : k < t := max_lt hl (by linarith)
    obtain ⟨y, hyD, hky⟩ := exists_lt_of_lt_csSup hDne hk
    have hyt : y < t := hDlt y hyD
    let W : Set ℝ := D ∩ Ioo k t
    let V : Set ℝ := reflect t ⁻¹' W
    have hW : IsOpen W := hDopen.inter isOpen_Ioo
    have hV : IsOpen V := hW.preimage (continuous_const.sub continuous_id)
    have hyV : reflect t y ∈ V := by simpa [V] using (show y ∈ W from ⟨hyD, hky, hyt⟩)
    have hyC : reflect t y ∈ closure A := by
      apply hright
      have hk2 : 2 * t - 1 ≤ k := le_max_right _ _
      dsimp [reflect]
      constructor <;> linarith
    obtain ⟨z, hzV, hzA⟩ := mem_closure_iff.mp hyC V hV hyV
    have hzW : reflect t z ∈ W := hzV
    refine ⟨reflect t z, ⟨?_, ?_⟩, ?_, hzW.2.2⟩
    · exact fun h ↦ hzW.1.2 (subset_closure h)
    · simpa [r] using hzA
    · exact (le_max_left _ _).trans_lt hzW.2.1
  obtain ⟨s, hs, hsB⟩ := exists_leftSequence_subset hbad
  obtain ⟨q, hq, hqs⟩ := family_meets hs
  let m : Middle := ⟨r, ⟨q, hq⟩⟩
  by_cases hm : middle (d := system) m ∈ U
  · apply hqs
    apply (finite_support_diff_trace hU.isOpen hm).subset
    intro x hx
    exact ⟨Or.inl hx.1, (hsB hx.2).1⟩
  · apply hqs.image (reflect_injective r).injOn
    apply (finite_support_diff_trace hU.isClosed.isOpen_compl hm).subset
    rintro x ⟨y, hy, rfl⟩
    refine ⟨Or.inr ⟨y, hy.1, rfl⟩, ?_⟩
    rw [trace_compl]
    exact fun h ↦ h.2 (hsB hy.2).2

/-- Solomon's scattered space does not have a basis of clopen sets. -/
theorem not_zeroDimensionalSpace : ¬ ZeroDimensionalSpace SolomonScattered := by
  intro h
  let := h
  have hV : IsOpen (height ⁻¹' Ioi (1 / 2 : ℝ) : Set SolomonScattered) :=
    isOpen_Ioi.preimage continuous_height
  obtain ⟨U, hU, haU, hUV⟩ := exists_isClopen_mem_of_isOpen hV
    (show (apex : SolomonScattered) ∈ height ⁻¹' Ioi (1 / 2 : ℝ) by
      change (1 / 2 : ℝ) < 1
      norm_num)
  exact not_clopen_apex_upper_half hU haU hUV

end TopologyByExample.Solomon

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.SumOfFiniteIndiscreteSpaces
section _Consolidated_011

/-!
# Disjoint sum of indiscrete spaces of all finite sizes

The disjoint union `Σ n : ℕ, Fin (n + 1)` where the `n`-th summand carries the indiscrete
topology of size `n + 1`. Every homeomorphism preserves closures of singletons and hence their
cardinalities, so the homeomorphism orbits are precisely the individual summands. Thus the space
has open orbits, infinitely many orbits, and is not `T₁`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SatW2SumFiniteIndiscrete

/-- A point in the disjoint sum of indiscrete spaces of sizes `1, 2, 3, ...`. -/
@[ext]
structure Space where
  /-- Index `n` of the `(n + 1)`-point indiscrete summand. -/
  size : ℕ
  /-- Coordinate within the `(size + 1)`-point summand. -/
  pt : Fin (size + 1)
deriving DecidableEq

instance : Nonempty Space := ⟨⟨0, 0⟩⟩

instance : Nontrivial Space :=
  ⟨⟨⟨0, 0⟩, ⟨1, 0⟩, fun h ↦ by cases h⟩⟩

instance : TopologicalSpace Space :=
  TopologicalSpace.induced Space.size (⊥ : TopologicalSpace ℕ)

/-- A set is open iff it is a union of summands. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ ∀ x y : Space, x.size = y.size → x ∈ U → y ∈ U := by
  rw [isOpen_induced_iff]
  constructor
  · rintro ⟨S, -, rfl⟩ x y hxy hx
    simpa [hxy] using hx
  · intro h
    refine ⟨Space.size '' U, isOpen_discrete _, ?_⟩
    ext y
    simp only [mem_preimage, mem_image]
    exact ⟨fun ⟨x, hx, hxy⟩ ↦ h x y hxy hx, fun hy ↦ ⟨y, hy, rfl⟩⟩

/-- Every summand `{y | y.size = n}` is open. -/
theorem isOpen_fibre (n : ℕ) : IsOpen {y : Space | y.size = n} := by
  rw [isOpen_iff]
  intro x y hxy hx
  exact hxy.symm.trans hx

/-- Every summand `{y | y.size = n}` is closed. -/
theorem isClosed_fibre (n : ℕ) : IsClosed {y : Space | y.size = n} := by
  rw [← isOpen_compl_iff, isOpen_iff]
  intro x y hxy hx hy
  exact hx (hxy.trans hy)

/-- The closure of a singleton `{x}` is its entire summand. -/
theorem closure_singleton (x : Space) :
    closure ({x} : Set Space) = {y : Space | y.size = x.size} := by
  apply subset_antisymm
  · exact closure_minimal (by simp) (isClosed_fibre x.size)
  · intro y hy
    rw [mem_closure_iff]
    intro U hU hyU
    exact ⟨x, isOpen_iff.mp hU y x hy hyU, rfl⟩

/-- The `n`-th summand is in bijection with `Fin (n + 1)`. -/
def fibreEquiv (n : ℕ) : ({y : Space | y.size = n} : Set Space) ≃ Fin (n + 1) where
  toFun y := y.property ▸ y.val.pt
  invFun i := ⟨⟨n, i⟩, rfl⟩
  left_inv y := by
    rcases y with ⟨⟨m, j⟩, rfl⟩
    rfl
  right_inv i := rfl

/-- Every autohomeomorphism preserves the summand index. -/
theorem homeomorph_size_eq (h : Space ≃ₜ Space) (x : Space) : (h x).size = x.size := by
  have himg : h '' closure ({x} : Set Space) = closure ({h x} : Set Space) := by
    rw [h.image_closure, image_singleton]
  rw [closure_singleton, closure_singleton] at himg
  let heq : ({y : Space | y.size = x.size} : Set Space) ≃
      ({y : Space | y.size = (h x).size} : Set Space) :=
    { toFun := fun y ↦ ⟨h y.val, himg ▸ mem_image_of_mem h y.property⟩
      invFun := fun y ↦ ⟨h.symm y.val, by
        have hy : y.val ∈ h '' {z : Space | z.size = x.size} := himg.symm ▸ y.property
        rcases hy with ⟨z, hz, hzy⟩
        rw [← hzy, h.symm_apply_apply]
        exact hz⟩
      left_inv := fun y ↦ Subtype.ext (h.symm_apply_apply y.val)
      right_inv := fun y ↦ Subtype.ext (h.apply_symm_apply y.val) }
  have hfin : Fin (x.size + 1) ≃ Fin ((h x).size + 1) :=
    (fibreEquiv x.size).symm.trans (heq.trans (fibreEquiv (h x).size))
  have hcard := Fintype.card_congr hfin
  simp only [Fintype.card_fin] at hcard
  omega

/-- Any two points in the same summand are related by an autohomeomorphism. -/
theorem exists_homeomorph_of_size_eq {x y : Space} (hxy : x.size = y.size) :
    ∃ h : Space ≃ₜ Space, h x = y := by
  let σ : Equiv.Perm (Fin (x.size + 1)) := Equiv.swap x.pt (hxy ▸ y.pt)
  let f : Space → Space := fun z ↦
    if hz : z.size = x.size then ⟨x.size, σ (hz ▸ z.pt)⟩ else z
  have hf_size : ∀ z, (f z).size = z.size := by
    intro z
    dsimp [f]
    split_ifs with hz
    · exact hz.symm
    · rfl
  have hf_invol : Function.Involutive f := by
    intro z
    by_cases hz : z.size = x.size
    · rcases z with ⟨m, j⟩
      dsimp only at hz
      subst hz
      simp [f, σ]
    · simp [f, hz]
  let e : Space ≃ Space := ⟨f, f, hf_invol, hf_invol⟩
  have hcont : Continuous f := by
    rw [continuous_def]
    intro U hU
    rw [isOpen_iff] at hU ⊢
    intro a b hab ha
    exact hU (f a) (f b) ((hf_size a).trans (hab.trans (hf_size b).symm)) ha
  refine ⟨⟨e, hcont, hcont⟩, ?_⟩
  change f x = y
  dsimp [f]
  simp only [σ, Equiv.swap_apply_left]
  cases y
  cases hxy
  rfl

/-- Every homeomorphism orbit is a single summand and hence open. -/
instance openOrbitsSpace : OpenOrbitsSpace Space := by
  constructor
  intro x
  have horb : {y : Space | ∃ h : Space ≃ₜ Space, h x = y} = {y : Space | y.size = x.size} := by
    ext y
    constructor
    · rintro ⟨h, rfl⟩
      exact homeomorph_size_eq h x
    · intro hy
      exact exists_homeomorph_of_size_eq hy.symm
  rw [horb]
  exact isOpen_fibre x.size

/-- The space has infinitely many homeomorphism orbits. -/
theorem not_finitelyManyOrbitsSpace : ¬ FinitelyManyOrbitsSpace Space := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
  rintro ⟨S, hS, hcov⟩
  have huniv : Space.size '' S = Set.univ := by
    ext n
    simp only [mem_image, mem_univ, iff_true]
    obtain ⟨s, hs, h, hh⟩ := hcov ⟨n, 0⟩
    refine ⟨s, hs, ?_⟩
    have := homeomorph_size_eq h s
    rw [hh] at this
    exact this.symm
  exact Set.infinite_univ (huniv ▸ hS.image Space.size)

/-- The space is not `T₁`, since the two-point summand is indiscrete. -/
theorem not_t1Space : ¬ T1Space Space := by
  intro h
  let a : Space := ⟨1, ⟨0, by omega⟩⟩
  let b : Space := ⟨1, ⟨1, by omega⟩⟩
  have hmem : b ∈ closure ({a} : Set Space) := by
    rw [closure_singleton]
    rfl
  rw [IsClosed.closure_eq isClosed_singleton] at hmem
  have : (1 : ℕ) = 0 := congrArg (fun z : Space ↦ z.pt.val) hmem
  omega

end TopologyByExample.SatW2SumFiniteIndiscrete

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.Tangora
section _Consolidated_012

/-!
# Tangora's connected space

The real line is partitioned into the dyadic rationals, the remaining rationals and the
irrationals. A Euclidean neighbourhood at a rational point is intersected with its own rational
class. At an irrational point it is intersected with the rationals together with that point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace
open scoped Topology
namespace TopologyByExample

/-- The carrier of Tangora's connected space. -/
def Tangora : Type := ℝ

namespace Tangora

/-- The real coordinate of a point. -/
def toReal : Tangora ≃ ℝ := Equiv.refl _

/-- The dyadic rationals. -/
def dyadic : Set ℝ := {x | ∃ (m : ℤ) (n : ℕ), x = m / (2 : ℝ) ^ n}

/-- The rational numbers as a subset of the real line. -/
def rational : Set ℝ := range ((↑) : ℚ → ℝ)

/-- The rational numbers that are not dyadic. -/
def other : Set ℝ := rational \ dyadic

/-- Every dyadic real number is rational. -/
theorem dyadic_subset_rational : dyadic ⊆ rational := by
  rintro _ ⟨m, n, rfl⟩
  exact ⟨(m : ℚ) / 2 ^ n, by push_cast; rfl⟩

/-- Dyadic rationals are dense in the Euclidean real line. -/
theorem dense_dyadic : Dense dyadic := by
  apply dense_iff_exists_between.2
  intro a b hab
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (1 / (b - a)) (one_lt_two : (1 : ℝ) < 2)
  have hpos : 0 < (2 : ℝ) ^ n := by positivity
  have hgap := (div_lt_iff₀ (sub_pos.2 hab)).1 hn
  let m : ℤ := ⌊a * 2 ^ n⌋ + 1
  refine ⟨_, ⟨m, n, rfl⟩, (lt_div_iff₀ hpos).2 ?_, (div_lt_iff₀ hpos).2 ?_⟩
  · simp [m]
  · have := Int.floor_le (a * 2 ^ n)
    dsimp [m]
    push_cast
    linarith

private theorem sub_mem_dyadic {x y : ℝ} (hx : x ∈ dyadic) (hy : y ∈ dyadic) :
    x - y ∈ dyadic := by
  obtain ⟨m, n, rfl⟩ := hx
  obtain ⟨p, k, rfl⟩ := hy
  refine ⟨m * 2 ^ k - p * 2 ^ n, n + k, ?_⟩
  push_cast
  rw [pow_add]
  field_simp

private theorem third_notMem_dyadic : (1 / 3 : ℝ) ∉ dyadic := by
  rintro ⟨m, n, hm⟩
  have he : (2 : ℤ) ^ n = 3 * m := by
    have h := (div_eq_div_iff (by norm_num : (3 : ℝ) ≠ 0) (by positivity : (2 : ℝ)^n ≠ 0)).1 hm
    exact_mod_cast (by linarith : (2 : ℝ) ^ n = 3 * (m : ℝ))
  have hdiv : (3 : ℤ) ∣ 2 ^ n := ⟨m, he⟩
  have hp : Prime (3 : ℤ) := Nat.prime_iff_prime_int.1 Nat.prime_three
  exact (by decide : ¬(3 : ℤ) ∣ 2) (hp.dvd_of_dvd_pow hdiv)

/-- The nondyadic rational numbers are Euclidean dense. -/
theorem dense_other : Dense other := by
  apply dense_iff_exists_between.2
  intro a b hab
  obtain ⟨x, hx, hax, hxb⟩ := dense_dyadic.exists_between (sub_lt_sub_right hab (1 / 3 : ℝ))
  refine ⟨x + 1 / 3, ⟨?_, ?_⟩, by linarith, by linarith⟩
  · obtain ⟨r, hr⟩ := dyadic_subset_rational hx
    exact ⟨r + 1 / 3, by push_cast; rw [hr]⟩
  · intro h
    exact third_notMem_dyadic (by simpa using sub_mem_dyadic h hx)

/-- The irrational numbers are Euclidean dense. -/
theorem dense_compl_rational : Dense rationalᶜ := dense_irrational

/-- The part of a Euclidean neighbourhood retained at each point. -/
def core (x : ℝ) : Set ℝ := by
  classical exact if x ∈ dyadic then dyadic else if x ∈ rational then other else insert x rational

/-- The neighbourhood core at a dyadic point is the dyadic class. -/
theorem core_of_dyadic {x : ℝ} (hx : x ∈ dyadic) : core x = dyadic := by simp [core, hx]

/-- The neighbourhood core at a nondyadic rational is its rational class. -/
theorem core_of_other {x : ℝ} (hx : x ∈ other) : core x = other := by
  simp [core, hx.1, hx.2]

/-- The neighbourhood core at an irrational consists of that point and the rationals. -/
theorem core_of_irrational {x : ℝ} (hx : x ∉ rational) : core x = insert x rational := by
  simp [core, hx, mt (@dyadic_subset_rational x) hx]

/-- Each real point belongs to one of the three defining classes. -/
theorem core_cases (x : ℝ) : x ∈ dyadic ∨ x ∈ other ∨ x ∉ rational := by
  by_cases h : x ∈ dyadic
  · exact Or.inl h
  by_cases h' : x ∈ rational
  · exact Or.inr (Or.inl ⟨h', h⟩)
  exact Or.inr (Or.inr h')

/-- Every point belongs to its neighbourhood core. -/
theorem mem_core (x : ℝ) : x ∈ core x := by
  rcases core_cases x with h | h | h
  · rwa [core_of_dyadic h]
  · rwa [core_of_other h]
  · simp [core_of_irrational h]

/-- The core of a point in a core is contained in that core. -/
theorem core_subset_of_mem {x y : ℝ} (hy : y ∈ core x) : core y ⊆ core x := by
  rcases core_cases x with h | h | h
  · rw [core_of_dyadic h] at hy ⊢
    rw [core_of_dyadic hy]
  · rw [core_of_other h] at hy ⊢
    rw [core_of_other hy]
  · rw [core_of_irrational h] at hy ⊢
    rcases hy with rfl | hy
    · rw [core_of_irrational h]
    rcases core_cases y with h' | h' | h'
    · rw [core_of_dyadic h']
      exact dyadic_subset_rational.trans (subset_insert _ _)
    · rw [core_of_other h']
      exact sdiff_subset.trans (subset_insert _ _)
    · exact (h' hy).elim

/-- The neighbourhood filter specified by the ordinary open sets and the point's rational class. -/
def localFilter (x : Tangora) : Filter Tangora :=
  comap toReal (𝓝 (toReal x)) ⊓ 𝓟 (toReal ⁻¹' core (toReal x))

instance : TopologicalSpace Tangora := .mkOfNhds localFilter

/-- Euclidean open neighbourhoods intersected with the core form a filter basis. -/
theorem local_basis (x : Tangora) : (localFilter x).HasBasis
    (fun U : Set ℝ ↦ toReal x ∈ U ∧ IsOpen U) (fun U ↦ toReal ⁻¹' (U ∩ core (toReal x))) :=
  ((nhds_basis_opens (toReal x)).comap toReal).inf_principal _

/-- The constructed topology has the specified neighbourhood filters. -/
theorem nhds_eq (x : Tangora) : 𝓝 x = localFilter x := by
  apply nhds_mkOfNhds_of_hasBasis local_basis
  · exact fun a _ hi ↦ ⟨hi.1, mem_core (toReal a)⟩
  · intro a U hU
    apply (local_basis a).eventually_iff.2
    refine ⟨U, hU, fun y hy ↦ (local_basis y).mem_iff.2 ⟨U, ⟨hy.1, hU.2⟩, ?_⟩⟩
    exact fun z hz ↦ ⟨hz.1, core_subset_of_mem hy.2 hz.2⟩

/-- A neighbourhood basis is obtained by intersecting Euclidean opens with the core. -/
theorem nhds_basis (x : Tangora) : (𝓝 x).HasBasis
    (fun U : Set ℝ ↦ toReal x ∈ U ∧ IsOpen U) (fun U ↦ toReal ⁻¹' (U ∩ core (toReal x))) :=
  nhds_eq x ▸ local_basis x

/-- The real coordinate is continuous into the Euclidean line. -/
theorem continuous_toReal : Continuous toReal := by
  apply continuous_iff_continuousAt.2
  intro x
  rw [ContinuousAt, Filter.Tendsto, Filter.map_le_iff_le_comap, nhds_eq]
  exact inf_le_left

instance : FirstCountableTopology Tangora := ⟨fun x ↦ by
  rw [nhds_eq]
  unfold localFilter
  infer_instance⟩

instance : T2Space Tangora := T2Space.of_injective_continuous toReal.injective continuous_toReal

/-- Every neighbourhood core is open. -/
theorem isOpen_core (x : ℝ) : IsOpen (toReal ⁻¹' core x) := by
  apply isOpen_iff_mem_nhds.2
  intro y hy
  exact (nhds_basis y).mem_iff.2 ⟨univ, ⟨mem_univ _, isOpen_univ⟩, fun _ hz ↦
    core_subset_of_mem hy hz.2⟩

end Tangora
end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.TangoraConnected
section _Consolidated_013

/-!
# The connected sets in Tangora's example

Every connected Euclidean open set remains connected after the refinement. The complements of the
two rational classes, however, are both closed and totally disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter TopologicalSpace
open scoped Topology
namespace TopologyByExample.Tangora

/-- Each core contains a dense subset of the usual line consisting of rational points. -/
theorem exists_dense_core (x : ℝ) : ∃ d : Set ℝ, Dense d ∧ d ⊆ core x ∧ d ⊆ rational := by
  rcases core_cases x with h | h | h
  · exact ⟨dyadic, dense_dyadic, (core_of_dyadic h).ge, dyadic_subset_rational⟩
  · exact ⟨other, dense_other, (core_of_other h).ge, sdiff_subset⟩
  · exact ⟨dyadic, dense_dyadic, (core_of_irrational h) ▸
      dyadic_subset_rational.trans (subset_insert _ _), dyadic_subset_rational⟩

/-- Near each point of an open set its closure contains the irrationals of a usual neighbourhood. -/
theorem exists_open_irrationals_subset_closure {s : Set Tangora} (hs : IsOpen s)
    {x : Tangora} (hx : x ∈ s) : ∃ U : Set ℝ, IsOpen U ∧ toReal x ∈ U ∧
      ∀ c ∈ U, c ∉ rational → toReal.symm c ∈ closure s := by
  obtain ⟨U, ⟨hxU, hU⟩, hsub⟩ := (nhds_basis x).mem_iff.1 (hs.mem_nhds hx)
  obtain ⟨d, hd, hdc, hdr⟩ := exists_dense_core (toReal x)
  refine ⟨U, hU, hxU, fun c hc hci ↦ ?_⟩
  apply (mem_closure_iff_nhds_basis (nhds_basis _)).2
  intro W hW
  obtain ⟨p, ⟨hpU, hpW⟩, hpd⟩ := hd.inter_open_nonempty (U ∩ W) (hU.inter hW.2) ⟨c, hc, hW.1⟩
  refine ⟨toReal.symm p, hsub ⟨hpU, hdc hpd⟩, hpW, ?_⟩
  simpa [core_of_irrational hci] using (Or.inr (hdr hpd) : p = c ∨ p ∈ rational)

private theorem euclidean_open_colour {s : Set ℝ} (hs : IsOpen s) {u v : Set Tangora}
    (hu : IsOpen u) (hv : IsOpen v) (hd : Disjoint u v) (hc : toReal ⁻¹' s ⊆ u ∪ v) :
    IsOpen (s ∩ (toReal.symm ⁻¹' u)) := by
  apply isOpen_iff_forall_mem_open.2
  intro x hx
  obtain ⟨U, hU, hxU, hUc⟩ := exists_open_irrationals_subset_closure hu hx.2
  refine ⟨s ∩ U, ?_, hs.inter hU, hx.1, hxU⟩
  intro y hy
  refine ⟨hy.1, ?_⟩
  rcases hc (show toReal.symm y ∈ toReal ⁻¹' s from hy.1) with h | h
  · exact h
  obtain ⟨V, hV, hyV, hVc⟩ := exists_open_irrationals_subset_closure hv h
  obtain ⟨z, ⟨hz, hzV⟩, hzi⟩ := dense_compl_rational.inter_open_nonempty ((s ∩ U) ∩ V)
    ((hs.inter hU).inter hV) ⟨y, hy, hyV⟩
  rcases hc (show toReal.symm z ∈ toReal ⁻¹' s from hz.1) with hzu | hzv
  · exact (Set.disjoint_left.1 (hd.symm.closure_left hu) (hVc z hzV hzi) hzu).elim
  · exact (Set.disjoint_left.1 (hd.closure_left hv) (hUc z hz.2 hzi) hzv).elim

/-- The inverse image of every Euclidean open preconnected set is preconnected. -/
theorem isPreconnected_preimage {s : Set ℝ} (hs : IsOpen s) (hp : IsPreconnected s) :
    IsPreconnected (toReal ⁻¹' s) := by
  apply isPreconnected_iff_subset_of_disjoint.2
  intro u v hu hv hcov hd
  let A := toReal ⁻¹' s ∩ u
  let B := toReal ⁻¹' s ∩ v
  have hA : IsOpen A := (hs.preimage continuous_toReal).inter hu
  have hB : IsOpen B := (hs.preimage continuous_toReal).inter hv
  have hAB : Disjoint A B := Set.disjoint_left.2 fun x hx hy ↦
    Set.eq_empty_iff_forall_notMem.1 hd x ⟨hx.1, hx.2, hy.2⟩
  have hcov' : toReal ⁻¹' s ⊆ A ∪ B := fun x hx ↦
    (hcov hx).elim (fun h ↦ Or.inl ⟨hx, h⟩) (fun h ↦ Or.inr ⟨hx, h⟩)
  have h₁ := euclidean_open_colour hs hA hB hAB hcov'
  have h₂ := euclidean_open_colour hs hB hA hAB.symm (union_comm A B ▸ hcov')
  apply (isPreconnected_iff_subset_of_disjoint.1 hp _ _ h₁ h₂ ?_ ?_).imp
    (fun h x hx ↦ (h hx).2.2) (fun h x hx ↦ (h hx).2.2)
  · intro x hx
    exact (hcov' (show toReal.symm x ∈ toReal ⁻¹' s from hx)).imp (⟨hx, ·⟩) (⟨hx, ·⟩)
  · exact eq_empty_iff_forall_notMem.2 fun _ h ↦ Set.disjoint_left.1 hAB h.2.1.2 h.2.2.2

instance : PreconnectedSpace Tangora :=
  ⟨by simpa using isPreconnected_preimage isOpen_univ isPreconnected_univ⟩

instance : Nonempty Tangora := ⟨toReal.symm 0⟩

instance : Nontrivial Tangora := toReal.symm.injective.nontrivial

/-- The two opposite open rays contain disjoint nondegenerate connected subsets. -/
theorem not_biconnectedSpace : ¬ BiconnectedSpace Tangora := by
  intro h
  have h₁ := isPreconnected_preimage (isOpen_Iio (a := (0 : ℝ))) isPreconnected_Iio
  have h₂ := isPreconnected_preimage (isOpen_Ioi (a := (0 : ℝ))) isPreconnected_Ioi
  rcases BiconnectedSpace.subsingleton_or_subsingleton h₁ h₂
      (Set.disjoint_left.2 fun _ hx hy ↦ lt_asymm hx hy) with ha | hb
  · have he := congrArg toReal (ha (x := toReal.symm (-2)) (y := toReal.symm (-1))
        (by change (-2 : ℝ) < 0; norm_num) (by change (-1 : ℝ) < 0; norm_num))
    norm_num at he
  · have he := congrArg toReal (hb (x := toReal.symm 1) (y := toReal.symm 2)
        (by change (0 : ℝ) < 1; norm_num) (by change (0 : ℝ) < 2; norm_num))
    norm_num at he

private theorem totallyDisconnected_compl_of_dense {d : Set ℝ} (hd : Dense d) :
    IsTotallyDisconnected (toReal ⁻¹' dᶜ) := by
  apply isTotallyDisconnected_of_image continuous_toReal.continuousOn toReal.injective
  rw [image_preimage_eq _ toReal.surjective]
  apply isTotallyDisconnected_iff_lt.2
  intro x _ y _ hxy
  obtain ⟨z, hzd, hz⟩ := hd.exists_between hxy
  exact ⟨z, fun h ↦ h hzd, hz⟩

/-- Tangora's space is covered by two closed totally disconnected sets. -/
theorem closed_totallyDisconnected_cover :
    IsClosed (toReal ⁻¹' dyadicᶜ) ∧ IsTotallyDisconnected (toReal ⁻¹' dyadicᶜ) ∧
    IsClosed (toReal ⁻¹' otherᶜ) ∧ IsTotallyDisconnected (toReal ⁻¹' otherᶜ) ∧
    (toReal ⁻¹' dyadicᶜ) ∪ (toReal ⁻¹' otherᶜ) = univ := by
  obtain ⟨a, ha⟩ := dense_dyadic.nonempty
  obtain ⟨b, hb⟩ := dense_other.nonempty
  have hA : IsOpen (toReal ⁻¹' dyadic) := core_of_dyadic ha ▸ isOpen_core a
  have hB : IsOpen (toReal ⁻¹' other) := core_of_other hb ▸ isOpen_core b
  refine ⟨hA.isClosed_compl, totallyDisconnected_compl_of_dense dense_dyadic,
    hB.isClosed_compl, totallyDisconnected_compl_of_dense dense_other, ?_⟩
  apply eq_univ_of_forall
  intro x
  by_cases hx : toReal x ∈ dyadic
  · exact Or.inr (fun h ↦ h.2 hx)
  · exact Or.inl hx

end TopologyByExample.Tangora

end

end _Consolidated_013

-- Source: TopologyByExample.Spaces.ThinTopology
section _Consolidated_014

/-!
# Refining a topology while preserving selected ultrafilter limits

Make every set belonging to all the selected ultrafilters open. If some selected
ultrafilter contains each nonempty open set, then intersecting an old open with
such a set leaves its closure unchanged. On the other hand, for a countable
family of free ultrafilters every infinite set contains an infinite subset missed
by all of them. This subset is closed and discrete in the refinement.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Spaces.ThinTopology

variable {X : Type*} (F : Set (Ultrafilter X))

/-- Every selected ultrafilter contains this set. -/
def Large (S : Set X) : Prop := ∀ p ∈ F, S ∈ p

/-- All the selected ultrafilters contain the cofinite filter. -/
def Free : Prop := ∀ p ∈ F, (p : Filter X) ≤ cofinite

theorem large_univ : Large F univ := fun _ _ ↦ univ_mem

private theorem split (p : Ultrafilter X) (S : {s : Set X // s.Infinite}) :
    ∃ T : {s : Set X // s.Infinite},
      T.val ⊆ S.val ∧ T.valᶜ ∈ p ∧ (S.val \ T.val).Nonempty := by
  let e := S.property.natEmbedding _
  let f (n : ℕ) := (e n).val
  have hf : Function.Injective f := fun _ _ h ↦ e.injective (Subtype.ext h)
  let E := range fun n ↦ f (2 * n)
  let O := range fun n ↦ f (2 * n + 1)
  have hE : E.Infinite :=
    infinite_range_of_injective fun i j h ↦ by have := hf h; omega
  have hO : O.Infinite :=
    infinite_range_of_injective fun i j h ↦ by have := hf h; omega
  have he : E ⊆ S.val := range_subset_iff.mpr fun _ ↦ (e _).property
  have ho : O ⊆ S.val := range_subset_iff.mpr fun _ ↦ (e _).property
  have hd : Disjoint E O := by
    apply Set.disjoint_left.mpr
    rintro _ ⟨i, rfl⟩ ⟨j, h⟩
    have := hf h
    omega
  rcases p.mem_or_compl_mem E with h | h
  · obtain ⟨x, hx⟩ := hE.nonempty
    exact ⟨⟨O, hO⟩, ho, mem_of_superset h (Set.disjoint_left.mp hd),
      x, he hx, Set.disjoint_left.mp hd hx⟩
  obtain ⟨x, hx⟩ := hO.nonempty
  exact ⟨⟨E, hE⟩, he, h, x, ho hx, Set.disjoint_left.mp hd.symm hx⟩

/-- Thin an infinite set by taking a diagonal through a decreasing sequence of
infinite subsets, each missed by the next ultrafilter. -/
theorem thin (hc : F.Countable) (hf : Free F) {K : Set X} (hi : K.Infinite) :
    ∃ A ⊆ K, A.Infinite ∧ Large F Aᶜ := by
  rcases F.eq_empty_or_nonempty with h | h
  · exact ⟨K, Subset.rfl, hi, fun p hp ↦ (notMem_empty p (h ▸ hp)).elim⟩
  obtain ⟨p, hp⟩ := hc.exists_eq_range h
  choose step hs using split (X := X)
  let S : ℕ → {s : Set X // s.Infinite} :=
    Nat.rec ⟨K, hi⟩ fun n s ↦ step (p n) s
  have hm : Antitone fun n ↦ (S n).val :=
    antitone_nat_of_succ_le fun n ↦ (hs (p n) (S n)).1
  have hd (n : ℕ) : ((S n).val \ (S (n+1)).val).Nonempty := (hs (p n) (S n)).2.2
  choose f hmem using hd
  have hne {i j : ℕ} (hij : i < j) : f i ≠ f j := by
    intro he
    exact (hmem i).2 (he.symm ▸ hm hij (hmem j).1)
  have hinj : Function.Injective f := by
    intro i j hij
    exact le_antisymm (le_of_not_gt fun h ↦ hne h hij.symm) (le_of_not_gt fun h ↦ hne h hij)
  refine ⟨range f, range_subset_iff.mpr fun n ↦ hm (Nat.zero_le n) (hmem n).1,
    infinite_range_of_injective hinj, ?_⟩
  intro u hu
  rw [hp] at hu
  obtain ⟨n, rfl⟩ := hu
  have hu : p n ∈ F := hp.symm ▸ mem_range_self n
  have ht : (S (n+1)).valᶜ ∈ p n := (hs (p n) (S n)).2.1
  have hfin := ((Finset.range (n+1)).finite_toSet.image f).compl_mem_cofinite
  refine mem_of_superset (inter_mem ht (hf _ hu hfin)) ?_
  rintro _ ⟨hx, hy⟩ ⟨i, rfl⟩
  rcases le_or_gt (n+1) i with hle | hlt
  · exact hx (hm hle (hmem i).1)
  exact hy ⟨i, Finset.mem_range.mpr hlt, rfl⟩

variable [TopologicalSpace X]

/-- Every nonempty open belongs to some selected ultrafilter. -/
def Hits : Prop := ∀ U : Set X, IsOpen U → U.Nonempty → ∃ p ∈ F, U ∈ p

/-- In a countable nontrivial connected Hausdorff space take one free ultrafilter
converging to each point. -/
theorem exists_hits (X : Type*) [TopologicalSpace X] [T2Space X] [PreconnectedSpace X]
    [Nontrivial X] [Countable X] :
    ∃ F : Set (Ultrafilter X), F.Countable ∧ Free F ∧ Hits F := by
  let : ConnectedSpace X := connectedSpace_iff_univ.mpr ⟨univ_nonempty, isPreconnected_univ⟩
  let f (x : X) := Ultrafilter.of (𝓝[≠] x)
  refine ⟨range f, countable_range _, ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact (Ultrafilter.of_le _).trans (nhdsNE_le_cofinite x)
  rintro U hu ⟨x, hx⟩
  exact ⟨f x, mem_range_self x,
    Ultrafilter.of_le _ (mem_nhdsWithin_of_mem_nhds (hu.mem_nhds hx))⟩

/-- A basic open set is an old open set intersected with a large set. -/
@[instance_reducible] def topology : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ V S : Set X,
    IsOpen V ∧ x ∈ V ∧ Large F S ∧ x ∈ S ∧ V ∩ S ⊆ U
  isOpen_univ x hx := ⟨univ, univ, isOpen_univ, hx, large_univ F, hx, subset_univ _⟩
  isOpen_inter _ _ hU hW x hx := by
    obtain ⟨V, S, hv, hxv, hs, hxs, hi⟩ := hU x hx.1
    obtain ⟨V', S', hv', hxv', hs', hxs', hi'⟩ := hW x hx.2
    exact ⟨V ∩ V', S ∩ S', hv.inter hv', ⟨hxv, hxv'⟩,
      fun p hp ↦ inter_mem (hs p hp) (hs' p hp), ⟨hxs, hxs'⟩,
      fun _ h ↦ ⟨hi ⟨h.1.1, h.2.1⟩, hi' ⟨h.1.2, h.2.2⟩⟩⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨V, S, hv, hxv, hs, hxs, hi⟩ := h U hu x hxu
    exact ⟨V, S, hv, hxv, hs, hxs, hi.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_iff {U : Set X} :
    @IsOpen X (topology F) U ↔ ∀ x ∈ U, ∃ V S : Set X,
      IsOpen V ∧ x ∈ V ∧ Large F S ∧ x ∈ S ∧ V ∩ S ⊆ U :=
  Iff.rfl

theorem isOpen {U : Set X} (hu : IsOpen U) : @IsOpen X (topology F) U :=
  (isOpen_iff F).mpr fun x hx ↦ ⟨U, univ, hu, hx, large_univ F, mem_univ x, inter_subset_left⟩

theorem t2 [T2Space X] : @T2Space X (topology F) := by
  refine @T2Space.mk X (topology F) ?_
  intro x y h
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation h
  exact ⟨U, V, isOpen F hu, isOpen F hv, hx, hy, hd⟩

/-- A map preserving the family of ultrafilters stays continuous in the refinement. -/
theorem continuous {f : X → X} (hc : Continuous f) (hm : ∀ p ∈ F, p.map f ∈ F) :
    @Continuous X X (topology F) (topology F) f := by
  rw [continuous_def]
  intro U hu
  refine (isOpen_iff F).mpr fun x hx ↦ ?_
  obtain ⟨V, S, hv, hxv, hs, hxs, hi⟩ := (isOpen_iff F).mp hu (f x) hx
  exact ⟨f ⁻¹' V, f ⁻¹' S, hv.preimage hc, hxv,
    fun p hp ↦ Ultrafilter.mem_map.mp (hs _ (hm p hp)), hxs, fun _ h ↦ hi h⟩

/-- The selected ultrafilters retain their limits. -/
theorem le_nhds {p : Ultrafilter X} (hp : p ∈ F) {x : X} (hl : (p : Filter X) ≤ 𝓝 x) :
    (p : Filter X) ≤ @nhds X (topology F) x := by
  rw [@le_nhds_iff X (topology F)]
  intro U hx hu
  obtain ⟨V, S, hv, hxv, hs, _, hi⟩ := (isOpen_iff F).mp hu x hx
  exact mem_of_superset (inter_mem (hl (hv.mem_nhds hxv)) (hs p hp)) hi

/-- A refined basic open has exactly the old closure of its open factor. -/
theorem closure_eq (hh : Hits F) {V S : Set X} (hv : IsOpen V) (hs : Large F S) :
    @closure X (topology F) (V ∩ S) = closure V := by
  ext x
  rw [@mem_closure_iff X (topology F), mem_closure_iff]
  constructor
  · intro h U hu hx
    obtain ⟨y, hy, hyv, _⟩ := h U (isOpen F hu) hx
    exact ⟨y, hy, hyv⟩
  intro h U hu hx
  obtain ⟨W, T, hw, hxw, ht, _, hi⟩ := (isOpen_iff F).mp hu x hx
  obtain ⟨p, hp, hpw⟩ := hh _ (hw.inter hv) (h W hw hxw)
  obtain ⟨y, ⟨hyw, hyv⟩, hyt, hys⟩ :=
    Ultrafilter.nonempty_of_mem (inter_mem hpw (inter_mem (ht p hp) (hs p hp)))
  exact ⟨y, hi ⟨hyw, hyt⟩, hyv, hys⟩

/-- Two points have intersecting closures of every pair of neighbourhoods in
the original topology if and only if they do in the refinement. -/
theorem touch_iff (hh : Hits F) (x y : X) :
    (∀ U V : Set X, IsOpen U → IsOpen V → x ∈ U → y ∈ V →
      (closure U ∩ closure V).Nonempty) ↔
    (letI := topology F
     ∀ U V : Set X, IsOpen U → IsOpen V → x ∈ U → y ∈ V →
       (closure U ∩ closure V).Nonempty) := by
  have preserve {U : Set X} (hu : IsOpen U) :
      @closure X (topology F) U = closure U := by
    simpa only [inter_univ] using closure_eq F hh hu (large_univ F)
  constructor
  · intro h U V hu hv hx hy
    obtain ⟨A, S, ha, hxa, hs, _, hi⟩ := (isOpen_iff F).mp hu x hx
    obtain ⟨B, T, hb, hyb, ht, _, hj⟩ := (isOpen_iff F).mp hv y hy
    have hmeet := h A B ha hb hxa hyb
    rw [← closure_eq F hh ha hs, ← closure_eq F hh hb ht] at hmeet
    let := topology F
    exact hmeet.mono (inter_subset_inter (closure_mono hi) (closure_mono hj))
  intro h U V hu hv hx hy
  rw [← preserve hu, ← preserve hv]
  exact h U V (isOpen F hu) (isOpen F hv) hx hy

/-- A countable family of free ultrafilters ensures all compact subsets are finite. -/
theorem finite (hc : F.Countable) (hf : Free F) {K : Set X} (hk : @IsCompact X (topology F) K) :
    K.Finite := by
  by_contra hi
  obtain ⟨A, ha, hinf, ht⟩ := thin F hc hf hi
  have ho {U : Set X} (hu : U ⊆ A) : @IsOpen X (topology F) Uᶜ :=
    (isOpen_iff F).mpr fun x hx ↦ ⟨univ, Uᶜ, isOpen_univ, mem_univ x,
      fun p hp ↦ mem_of_superset (ht p hp) (compl_subset_compl.mpr hu), hx, inter_subset_right⟩
  let := topology F
  have hclosed : IsClosed A := isOpen_compl_iff.mp (ho Subset.rfl)
  have hd : IsDiscrete A := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
    refine ⟨(A \ {x})ᶜ, ho sdiff_subset, ?_⟩
    ext y
    exact ⟨fun hy ↦ by_contra fun hn ↦ hy.1 ⟨hy.2, hn⟩, by
      rintro rfl
      exact ⟨fun h ↦ h.2 rfl, hx⟩⟩
  exact hinf ((show IsCompact A from (inter_eq_self_of_subset_right ha) ▸
    hk.inter_right hclosed).finite hd)

end TopologyByExample.Spaces.ThinTopology

end

end _Consolidated_014

-- Source: TopologyByExample.Spaces.ThreeSequenceDispersionSpace
section _Consolidated_015

/-!
# A semiregular space with a dispersion point that is not coherent

The witness is countable. It has three sequences of isolated points `a n`, `b n`, `c n`, two
points `u` and `v`, and a point `p`. A neighbourhood of `u` contains final segments of the
sequences `a` and `b`, a neighbourhood of `v` contains final segments of `a` and `c`, and the only
neighbourhood of `p` is the whole space.

* The space is connected, because every nonempty open set covering `p` is the whole space, and
  removing `p` leaves a totally disconnected space: an isolated point is clopen there, and `u`
  and `v` are separated by the open sets `{u} ∪ a ∪ b` and `{v} ∪ a ∪ c`, which meet only in
  isolated points.
* The basic neighbourhoods `{u} ∪ {a n, b n | n ≥ N}`, their analogues at `v`, the isolated
  singletons and the whole space are regular open, and they form a base.
* The sets `{u} ∪ a ∪ b` and `{v} ∪ a ∪ c` are open, hence saturated, and compact (each is a
  union of two convergent sequences with their limits), but their intersection is the infinite
  discrete set of the points `a n`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ThreeSequenceDispersionSpace

/-- The points of the witness. -/
inductive Pt : Type
  | p
  | u
  | v
  | a (n : ℕ)
  | b (n : ℕ)
  | c (n : ℕ)
  deriving DecidableEq

/-- The open sets: the whole space is the only open set containing `p`; open sets containing `u`
contain final segments of `a` and `b`, and open sets containing `v` contain final segments of `a`
and `c`. -/
def IsOpenPt (U : Set Pt) : Prop :=
  (Pt.p ∈ U → U = univ) ∧ (Pt.u ∈ U → ∃ N, ∀ n ≥ N, Pt.a n ∈ U ∧ Pt.b n ∈ U) ∧
    (Pt.v ∈ U → ∃ N, ∀ n ≥ N, Pt.a n ∈ U ∧ Pt.c n ∈ U)

/-- The topology of the witness. -/
instance : TopologicalSpace Pt where
  IsOpen := IsOpenPt
  isOpen_univ := ⟨fun _ ↦ rfl, fun _ ↦ ⟨0, fun _ _ ↦ ⟨trivial, trivial⟩⟩,
    fun _ ↦ ⟨0, fun _ _ ↦ ⟨trivial, trivial⟩⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨fun h ↦ by rw [hs.1 h.1, ht.1 h.2, univ_inter], fun h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨N, hN⟩ := hs.2.1 h.1
      obtain ⟨M, hM⟩ := ht.2.1 h.2
      exact ⟨max N M, fun n hn ↦ ⟨⟨(hN n (le_of_max_le_left hn)).1,
        (hM n (le_of_max_le_right hn)).1⟩, (hN n (le_of_max_le_left hn)).2,
        (hM n (le_of_max_le_right hn)).2⟩⟩
    · obtain ⟨N, hN⟩ := hs.2.2 h.1
      obtain ⟨M, hM⟩ := ht.2.2 h.2
      exact ⟨max N M, fun n hn ↦ ⟨⟨(hN n (le_of_max_le_left hn)).1,
        (hM n (le_of_max_le_right hn)).1⟩, (hN n (le_of_max_le_left hn)).2,
        (hM n (le_of_max_le_right hn)).2⟩⟩
  isOpen_sUnion F hF := by
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨U, hU, h⟩
      exact eq_univ_of_univ_subset ((hF U hU).1 h ▸ subset_sUnion_of_mem hU)
    · rintro ⟨U, hU, h⟩
      obtain ⟨N, hN⟩ := (hF U hU).2.1 h
      exact ⟨N, fun n hn ↦ ⟨⟨U, hU, (hN n hn).1⟩, ⟨U, hU, (hN n hn).2⟩⟩⟩
    · rintro ⟨U, hU, h⟩
      obtain ⟨N, hN⟩ := (hF U hU).2.2 h
      exact ⟨N, fun n hn ↦ ⟨⟨U, hU, (hN n hn).1⟩, ⟨U, hU, (hN n hn).2⟩⟩⟩

/-- Open sets of the witness, unfolded. -/
theorem isOpen_iff {U : Set Pt} : IsOpen U ↔ IsOpenPt U := Iff.rfl

/-- The isolated points: those of the three sequences. -/
def IsIso : Pt → Prop
  | .a _ => True
  | .b _ => True
  | .c _ => True
  | _ => False

/-- Isolated points have open singletons. -/
theorem isOpen_singleton_of_isIso {z : Pt} (hz : IsIso z) : IsOpen ({z} : Set Pt) := by
  refine ⟨fun h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩ <;> rw [mem_singleton_iff] at h <;> subst h <;>
    exact hz.elim

/-- Removing an isolated point from the complement of `p` leaves an open set. -/
theorem isOpen_compl_p_diff {z : Pt} (hz : IsIso z) : IsOpen ({Pt.p}ᶜ \ {z} : Set Pt) := by
  refine ⟨fun h ↦ (h.1 rfl).elim, fun _ ↦ ?_, fun _ ↦ ?_⟩
  all_goals
    refine ⟨(match z with | .a n => n + 1 | .b n => n + 1 | .c n => n + 1 | _ => 0),
      fun n hn ↦ ⟨⟨by simp, ?_⟩, ⟨by simp, ?_⟩⟩⟩ <;>
    · rintro rfl
      simp at hn

/-- An isolated point lying in the closure of a set lies in the set. -/
theorem mem_of_mem_closure {z : Pt} (hz : IsIso z) {s : Set Pt} (h : z ∈ closure s) : z ∈ s := by
  obtain ⟨w, hw, hws⟩ := mem_closure_iff.1 h {z} (isOpen_singleton_of_isIso hz) rfl
  rw [mem_singleton_iff] at hw
  exact hw ▸ hws

/-- The basic neighbourhoods of `u`. -/
def nbhdU (N : ℕ) : Set Pt := {x | x = Pt.u ∨ ∃ n ≥ N, x = Pt.a n ∨ x = Pt.b n}

/-- The basic neighbourhoods of `v`. -/
def nbhdV (N : ℕ) : Set Pt := {x | x = Pt.v ∨ ∃ n ≥ N, x = Pt.a n ∨ x = Pt.c n}

theorem isOpen_nbhdU (N : ℕ) : IsOpen (nbhdU N) := by
  refine ⟨?_, fun _ ↦ ⟨N, fun n hn ↦ ⟨Or.inr ⟨n, hn, Or.inl rfl⟩, Or.inr ⟨n, hn, Or.inr rfl⟩⟩⟩, ?_⟩
  · rintro (h | ⟨n, -, h | h⟩) <;> cases h
  · rintro (h | ⟨n, -, h | h⟩) <;> cases h

theorem isOpen_nbhdV (N : ℕ) : IsOpen (nbhdV N) := by
  refine ⟨?_, ?_, fun _ ↦ ⟨N, fun n hn ↦ ⟨Or.inr ⟨n, hn, Or.inl rfl⟩, Or.inr ⟨n, hn, Or.inr rfl⟩⟩⟩⟩
  · rintro (h | ⟨n, -, h | h⟩) <;> cases h
  · rintro (h | ⟨n, -, h | h⟩) <;> cases h

/-- An open set containing `p`, `u` or `v` contains two distinct points `a N` and `a (N + 1)`. -/
theorem exists_a_mem {W : Set Pt} (hW : IsOpen W) {x : Pt} (hx : x ∈ W) (hiso : ¬ IsIso x) :
    ∃ N, Pt.a N ∈ W ∧ Pt.a (N + 1) ∈ W := by
  rcases x with _ | _ | _ | n | n | n
  · rw [hW.1 hx]
    exact ⟨0, trivial, trivial⟩
  · obtain ⟨N, hN⟩ := hW.2.1 hx
    exact ⟨N, (hN N le_rfl).1, (hN (N + 1) (by omega)).1⟩
  · obtain ⟨N, hN⟩ := hW.2.2 hx
    exact ⟨N, (hN N le_rfl).1, (hN (N + 1) (by omega)).1⟩
  all_goals exact (hiso trivial).elim

/-- The regular open sets form a base. -/
theorem semiregularSpace : SemiregularSpace Pt := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior) ?_⟩
  have hreg : ∀ s : Set Pt, IsOpen s → (∀ x, ¬ IsIso x → x ∈ interior (closure s) → x ∈ s) →
      interior (closure s) = s := by
    intro s hs h
    refine subset_antisymm (fun x hx ↦ ?_) (interior_maximal subset_closure hs)
    by_cases hx' : IsIso x
    · exact mem_of_mem_closure hx' (interior_subset hx)
    · exact h x hx' hx
  intro x U hx hU
  by_cases hxi : IsIso x
  · refine ⟨{x}, hreg _ (isOpen_singleton_of_isIso hxi) fun y hy hyW ↦ ?_, rfl,
      singleton_subset_iff.2 hx⟩
    obtain ⟨N, h0, h1⟩ := exists_a_mem isOpen_interior hyW hy
    have e0 := mem_of_mem_closure (z := Pt.a N) trivial (interior_subset h0)
    have e1 := mem_of_mem_closure (z := Pt.a (N + 1)) trivial (interior_subset h1)
    rw [mem_singleton_iff] at e0 e1
    rw [← e1] at e0
    simp at e0
  rcases x with _ | _ | _ | n | n | n
  · refine ⟨univ, by simp, trivial, by rw [hU.1 hx]⟩
  · obtain ⟨N, hN⟩ := hU.2.1 hx
    refine ⟨nbhdU N, hreg _ (isOpen_nbhdU N) fun y hy hyW ↦ ?_, Or.inl rfl, ?_⟩
    · have hWo := isOpen_iff.1 (isOpen_interior (s := closure (nbhdU N)))
      rcases y with _ | _ | _ | m | m | m
      · have := (hWo.1 hyW) ▸ mem_univ (Pt.c N)
        have := mem_of_mem_closure (z := Pt.c N) trivial (interior_subset this)
        rcases this with h | ⟨m, -, h | h⟩ <;> cases h
      · exact Or.inl rfl
      · obtain ⟨M, hM⟩ := hWo.2.2 hyW
        have := mem_of_mem_closure (z := Pt.c M) trivial (interior_subset (hM M le_rfl).2)
        rcases this with h | ⟨m, -, h | h⟩ <;> cases h
      all_goals exact (hy trivial).elim
    · rintro y (rfl | ⟨m, hm, rfl | rfl⟩)
      · exact hx
      · exact (hN m hm).1
      · exact (hN m hm).2
  · obtain ⟨N, hN⟩ := hU.2.2 hx
    refine ⟨nbhdV N, hreg _ (isOpen_nbhdV N) fun y hy hyW ↦ ?_, Or.inl rfl, ?_⟩
    · have hWo := isOpen_iff.1 (isOpen_interior (s := closure (nbhdV N)))
      rcases y with _ | _ | _ | m | m | m
      · have := (hWo.1 hyW) ▸ mem_univ (Pt.b N)
        have := mem_of_mem_closure (z := Pt.b N) trivial (interior_subset this)
        rcases this with h | ⟨m, -, h | h⟩ <;> cases h
      · obtain ⟨M, hM⟩ := hWo.2.1 hyW
        have := mem_of_mem_closure (z := Pt.b M) trivial (interior_subset (hM M le_rfl).2)
        rcases this with h | ⟨m, -, h | h⟩ <;> cases h
      · exact Or.inl rfl
      all_goals exact (hy trivial).elim
    · rintro y (rfl | ⟨m, hm, rfl | rfl⟩)
      · exact hx
      · exact (hN m hm).1
      · exact (hN m hm).2
  all_goals exact (hxi trivial).elim

/-- The space is preconnected: an open set containing `p` is the whole space. -/
instance : PreconnectedSpace Pt where
  isPreconnected_univ := by
    intro U V hU hV _ hUne hVne
    by_cases hp : Pt.p ∈ U
    · rw [hU.1 hp, univ_inter]
      simpa using hVne
    · have hpV : Pt.p ∈ V := by
        rcases (‹univ ⊆ U ∪ V› (mem_univ Pt.p)) with h | h
        · exact (hp h).elim
        · exact h
      rw [hV.1 hpV, inter_univ]
      simpa using hUne

/-- Removing `p` leaves a totally disconnected space. -/
theorem isTotallyDisconnected_compl : IsTotallyDisconnected ({Pt.p}ᶜ : Set Pt) := by
  intro t ht htc
  have hiso : ∀ z ∈ t, IsIso z → t ⊆ {z} := by
    intro z hz hiso
    rcases htc.subset_or_subset (isOpen_singleton_of_isIso hiso) (isOpen_compl_p_diff hiso)
      (disjoint_singleton_left.2 fun h ↦ h.2 rfl)
      (fun x hx ↦ by
        by_cases hxz : x = z
        · exact Or.inl hxz
        · exact Or.inr ⟨ht hx, hxz⟩) with h | h
    · exact h
    · exact ((h hz).2 rfl).elim
  intro x hx y hy
  by_cases hx' : IsIso x
  · exact (hiso x hx hx' hy).symm
  by_cases hy' : IsIso y
  · exact hiso y hy hy' hx
  by_contra hxy
  have hU : IsOpen (nbhdU 0) := isOpen_nbhdU 0
  have hV : IsOpen (nbhdV 0) := isOpen_nbhdV 0
  have hcov : t ⊆ nbhdU 0 ∪ nbhdV 0 := by
    intro z hz
    rcases z with _ | _ | _ | m | m | m
    · exact ((ht hz) rfl).elim
    · exact Or.inl (Or.inl rfl)
    · exact Or.inr (Or.inl rfl)
    · exact Or.inl (Or.inr ⟨m, zero_le, Or.inl rfl⟩)
    · exact Or.inl (Or.inr ⟨m, zero_le, Or.inr rfl⟩)
    · exact Or.inr (Or.inr ⟨m, zero_le, Or.inr rfl⟩)
  have hmemU : ∀ z ∈ t, ¬ IsIso z → (z ∈ nbhdU 0 ↔ z = Pt.u) := by
    intro z hz hz'
    rcases z with _ | _ | _ | m | m | m
    · exact ((ht hz) rfl).elim
    · simp [nbhdU]
    · simp [nbhdU]
    all_goals exact (hz' trivial).elim
  have hmemV : ∀ z ∈ t, ¬ IsIso z → (z ∈ nbhdV 0 ↔ z = Pt.v) := by
    intro z hz hz'
    rcases z with _ | _ | _ | m | m | m
    · exact ((ht hz) rfl).elim
    · simp [nbhdV]
    · simp [nbhdV]
    all_goals exact (hz' trivial).elim
  have hcases : ∀ z ∈ t, ¬ IsIso z → z = Pt.u ∨ z = Pt.v := by
    intro z hz hz'
    rcases hcov hz with h | h
    · exact Or.inl ((hmemU z hz hz').1 h)
    · exact Or.inr ((hmemV z hz hz').1 h)
  have hne : (t ∩ nbhdU 0).Nonempty ∧ (t ∩ nbhdV 0).Nonempty := by
    rcases hcases x hx hx' with rfl | rfl <;> rcases hcases y hy hy' with rfl | rfl
    · exact (hxy rfl).elim
    · exact ⟨⟨_, hx, Or.inl rfl⟩, ⟨_, hy, Or.inl rfl⟩⟩
    · exact ⟨⟨_, hy, Or.inl rfl⟩, ⟨_, hx, Or.inl rfl⟩⟩
    · exact (hxy rfl).elim
  obtain ⟨z, hz, hzU, hzV⟩ := htc _ _ hU hV hcov hne.1 hne.2
  by_cases hz' : IsIso z
  · have := hiso z hz hz' hx
    rw [mem_singleton_iff] at this
    exact hx' (this ▸ hz')
  · rw [hmemU z hz hz'] at hzU
    rw [hmemV z hz hz'] at hzV
    rw [hzU] at hzV
    cases hzV

/-- The point `p` is a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint Pt :=
  ⟨⟨Pt.p, isTotallyDisconnected_compl⟩⟩

/-- The sequence `a` converges to `u`. -/
theorem tendsto_a_u : Tendsto Pt.a atTop (𝓝 Pt.u) := by
  refine tendsto_nhds.2 fun s hs hu ↦ ?_
  obtain ⟨N, hN⟩ := hs.2.1 hu
  exact eventually_atTop.2 ⟨N, fun n hn ↦ (hN n hn).1⟩

/-- The sequence `b` converges to `u`. -/
theorem tendsto_b_u : Tendsto Pt.b atTop (𝓝 Pt.u) := by
  refine tendsto_nhds.2 fun s hs hu ↦ ?_
  obtain ⟨N, hN⟩ := hs.2.1 hu
  exact eventually_atTop.2 ⟨N, fun n hn ↦ (hN n hn).2⟩

/-- The sequence `a` converges to `v`. -/
theorem tendsto_a_v : Tendsto Pt.a atTop (𝓝 Pt.v) := by
  refine tendsto_nhds.2 fun s hs hv ↦ ?_
  obtain ⟨N, hN⟩ := hs.2.2 hv
  exact eventually_atTop.2 ⟨N, fun n hn ↦ (hN n hn).1⟩

/-- The sequence `c` converges to `v`. -/
theorem tendsto_c_v : Tendsto Pt.c atTop (𝓝 Pt.v) := by
  refine tendsto_nhds.2 fun s hs hv ↦ ?_
  obtain ⟨N, hN⟩ := hs.2.2 hv
  exact eventually_atTop.2 ⟨N, fun n hn ↦ (hN n hn).2⟩

/-- The space is not coherent. -/
theorem not_coherentSpace : ¬ CoherentSpace Pt := by
  intro h
  have hK₁ : IsCompact (nbhdU 0) := by
    have : nbhdU 0 = insert Pt.u (range Pt.a) ∪ insert Pt.u (range Pt.b) := by
      ext x
      simp only [nbhdU, ge_iff_le, zero_le, true_and, mem_ofPred_eq, mem_union, mem_insert_iff,
        mem_range]
      constructor
      · rintro (rfl | ⟨n, rfl | rfl⟩)
        · exact Or.inl (Or.inl rfl)
        · exact Or.inl (Or.inr ⟨n, rfl⟩)
        · exact Or.inr (Or.inr ⟨n, rfl⟩)
      · rintro ((rfl | ⟨n, rfl⟩) | (rfl | ⟨n, rfl⟩))
        · exact Or.inl rfl
        · exact Or.inr ⟨n, Or.inl rfl⟩
        · exact Or.inl rfl
        · exact Or.inr ⟨n, Or.inr rfl⟩
    rw [this]
    exact tendsto_a_u.isCompact_insert_range.union tendsto_b_u.isCompact_insert_range
  have hK₂ : IsCompact (nbhdV 0) := by
    have : nbhdV 0 = insert Pt.v (range Pt.a) ∪ insert Pt.v (range Pt.c) := by
      ext x
      simp only [nbhdV, ge_iff_le, zero_le, true_and, mem_ofPred_eq, mem_union, mem_insert_iff,
        mem_range]
      constructor
      · rintro (rfl | ⟨n, rfl | rfl⟩)
        · exact Or.inl (Or.inl rfl)
        · exact Or.inl (Or.inr ⟨n, rfl⟩)
        · exact Or.inr (Or.inr ⟨n, rfl⟩)
      · rintro ((rfl | ⟨n, rfl⟩) | (rfl | ⟨n, rfl⟩))
        · exact Or.inl rfl
        · exact Or.inr ⟨n, Or.inl rfl⟩
        · exact Or.inl rfl
        · exact Or.inr ⟨n, Or.inr rfl⟩
    rw [this]
    exact tendsto_a_v.isCompact_insert_range.union tendsto_c_v.isCompact_insert_range
  have hK := h.isCompact_inter _ _ hK₁ (TopologyByExample.IsOpen.isSaturated (isOpen_nbhdU 0))
    hK₂ (TopologyByExample.IsOpen.isSaturated (isOpen_nbhdV 0))
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun n ↦ ({Pt.a n} : Set Pt))
    (fun n ↦ isOpen_singleton_of_isIso trivial)
    (by
      rintro x ⟨(rfl | ⟨n, -, rfl | rfl⟩), (h | ⟨m, -, h | h⟩)⟩ <;> cases h
      exact mem_iUnion.2 ⟨n, rfl⟩)
  have hmem : Pt.a (t.sup id + 1) ∈ nbhdU 0 ∩ nbhdV 0 :=
    ⟨Or.inr ⟨_, zero_le, Or.inl rfl⟩, Or.inr ⟨_, zero_le, Or.inl rfl⟩⟩
  obtain ⟨i, hi, hci⟩ := mem_iUnion₂.1 (ht hmem)
  rw [mem_singleton_iff] at hci
  cases hci
  have : t.sup id + 1 ≤ t.sup id := Finset.le_sup (f := id) hi
  omega

end TopologyByExample.ThreeSequenceDispersionSpace

end

end _Consolidated_015

-- Source: TopologyByExample.Spaces.TwoBottomChains
section _Consolidated_016

/-!
# A hereditarily paracompact meagre space that is not coherent

The witness is a countable Alexandrov space: two points `a` and `b` lie below every point of
countably many disjoint chains `c i 0 < c i 1 < ⋯`, and the open sets are the upward closed sets.

* A subspace containing `a` or `b` is compact. A subspace containing neither is the disjoint union
  of its traces on the chains; each trace is open and is contained in every open set containing
  its least element, so the traces form a locally finite open refinement of any open cover.
* No point is open-dense: every nonempty open set contains chain points of arbitrarily large
  height, which are not in the closure of a given point. So every singleton is nowhere dense and
  the countable space is meagre.
* The open sets `{b}ᶜ` and `{a}ᶜ` are saturated and compact (every open set containing `a`
  contains `{b}ᶜ`), but their intersection is the union of the chains, an infinite disjoint union
  of open sets, which is not compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.TwoBottomChains

/-- The points: two bottom points and the points `c i j` of countably many chains. -/
inductive Pt : Type
  | a
  | b
  | c (i j : ℕ)
  deriving DecidableEq

/-- A set is upward closed: it contains every chain point once it contains a bottom point, and it
is closed upwards along each chain. -/
def IsUp (U : Set Pt) : Prop :=
  (Pt.a ∈ U → ∀ i j, Pt.c i j ∈ U) ∧ (Pt.b ∈ U → ∀ i j, Pt.c i j ∈ U) ∧
    ∀ i j, Pt.c i j ∈ U → Pt.c i (j + 1) ∈ U

/-- The Alexandrov topology whose open sets are the upward closed sets. -/
instance : TopologicalSpace Pt where
  IsOpen := IsUp
  isOpen_univ := ⟨fun _ _ _ ↦ trivial, fun _ _ _ ↦ trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter s t hs ht :=
    ⟨fun h i j ↦ ⟨hs.1 h.1 i j, ht.1 h.2 i j⟩, fun h i j ↦ ⟨hs.2.1 h.1 i j, ht.2.1 h.2 i j⟩,
      fun i j h ↦ ⟨hs.2.2 i j h.1, ht.2.2 i j h.2⟩⟩
  isOpen_sUnion F hF := by
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨U, hU, ha⟩ i j
      exact ⟨U, hU, (hF U hU).1 ha i j⟩
    · rintro ⟨U, hU, hb⟩ i j
      exact ⟨U, hU, (hF U hU).2.1 hb i j⟩
    · rintro i j ⟨U, hU, h⟩
      exact ⟨U, hU, (hF U hU).2.2 i j h⟩

/-- Open sets are exactly the upward closed sets. -/
theorem isOpen_iff {U : Set Pt} : IsOpen U ↔ IsUp U := Iff.rfl

/-- The points form a countable type. -/
instance : Countable Pt := by
  let f : Pt → Option (Option (ℕ × ℕ)) := fun
    | .a => none
    | .b => some none
    | .c i j => some (some (i, j))
  refine Function.Injective.countable (f := f) ?_
  rintro (_ | _ | ⟨i, j⟩) (_ | _ | ⟨i', j'⟩) h <;> simp_all [f]

/-- Open sets are closed upwards along chains. -/
theorem chain_mem {U : Set Pt} (hU : IsOpen U) {i j k : ℕ} (h : Pt.c i j ∈ U) (hjk : j ≤ k) :
    Pt.c i k ∈ U := by
  induction hjk with
  | refl => exact h
  | step _ ih => exact hU.2.2 _ _ ih

/-- The height of a point: zero for the bottom points and `j` for `c i j`. -/
def height : Pt → ℕ
  | .a => 0
  | .b => 0
  | .c _ j => j

/-- The final segment of the chain `i` from height `n` on. -/
def tail (i n : ℕ) : Set Pt := {x | ∃ j, n ≤ j ∧ x = Pt.c i j}

/-- Final segments of chains are open. -/
theorem isOpen_tail (i n : ℕ) : IsOpen (tail i n) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨j, -, h⟩
    cases h
  · rintro ⟨j, -, h⟩
    cases h
  · rintro i' j ⟨k, hk, h⟩
    injection h with h1 h2
    subst h1 h2
    exact ⟨j + 1, by omega, rfl⟩

/-- Every nonempty open set contains a chain point. -/
theorem exists_c_mem {U : Set Pt} (hU : IsOpen U) {x : Pt} (hx : x ∈ U) :
    ∃ i j, Pt.c i j ∈ U := by
  cases x with
  | a => exact ⟨0, 0, hU.1 hx 0 0⟩
  | b => exact ⟨0, 0, hU.2.1 hx 0 0⟩
  | c i j => exact ⟨i, j, hx⟩

/-- Every singleton is nowhere dense. -/
theorem isNowhereDense_singleton (x : Pt) : IsNowhereDense ({x} : Set Pt) := by
  refine eq_empty_iff_forall_notMem.2 fun y hy ↦ ?_
  obtain ⟨i, j, hij⟩ := exists_c_mem isOpen_interior hy
  have hz : Pt.c i (j + height x + 1) ∈ interior (closure ({x} : Set Pt)) :=
    chain_mem isOpen_interior hij (by omega)
  obtain ⟨w, hw, rfl⟩ := mem_closure_iff.1 (interior_subset hz) (tail i (j + height x + 1))
    (isOpen_tail _ _) ⟨_, le_rfl, rfl⟩
  obtain ⟨k, hk, rfl⟩ := hw
  simp [height] at hk

/-- The space is meagre in itself. -/
theorem isMeagre_univ : IsMeagre (univ : Set Pt) := by
  have : (univ : Set Pt) = ⋃ x : Pt, {x} := by ext; simp
  rw [this]
  exact isMeagre_iUnion fun x ↦ (isNowhereDense_singleton x).isMeagre

/-- A set containing a point all of whose open neighbourhoods contain the set is compact. -/
theorem isCompact_of_forall_isOpen {X : Type*} [TopologicalSpace X] {S : Set X} {x : X}
    (hx : x ∈ S) (h : ∀ U : Set X, IsOpen U → x ∈ U → S ⊆ U) : IsCompact S := by
  intro f hf hfS
  refine ⟨x, hx, ?_⟩
  have hle : f ≤ 𝓝 x := (nhds_basis_opens x).ge_iff.2 fun U hU ↦
    mem_of_superset (le_principal_iff.1 hfS) (h U hU.2 hU.1)
  rw [ClusterPt, inf_eq_right.2 hle]
  exact hf

/-- Every subset not containing `b` but containing `a` is compact. -/
theorem isCompact_diff_b {S : Set Pt} (ha : Pt.a ∈ S) : IsCompact (S \ {Pt.b}) := by
  refine isCompact_of_forall_isOpen (x := Pt.a) ⟨ha, by simp⟩ fun U hU haU y hy ↦ ?_
  rcases y with _ | _ | ⟨i, j⟩
  · exact haU
  · exact (hy.2 rfl).elim
  · exact hU.1 haU i j

/-- Every subset not containing `a` but containing `b` is compact. -/
theorem isCompact_diff_a {S : Set Pt} (hb : Pt.b ∈ S) : IsCompact (S \ {Pt.a}) := by
  refine isCompact_of_forall_isOpen (x := Pt.b) ⟨hb, by simp⟩ fun U hU hbU y hy ↦ ?_
  rcases y with _ | _ | ⟨i, j⟩
  · exact (hy.2 rfl).elim
  · exact hbU
  · exact hU.2.1 hbU i j

/-- A subset containing a bottom point is compact. -/
theorem isCompact_of_bottom_mem {S : Set Pt} (h : Pt.a ∈ S ∨ Pt.b ∈ S) : IsCompact S := by
  rcases h with ha | hb
  · rw [← sdiff_union_inter S {Pt.b}]
    exact (isCompact_diff_b ha).union ((finite_singleton _).subset inter_subset_right).isCompact
  · rw [← sdiff_union_inter S {Pt.a}]
    exact (isCompact_diff_a hb).union ((finite_singleton _).subset inter_subset_right).isCompact

/-- The chain `i`. -/
def chain (i : ℕ) : Set Pt := tail i 0

/-- A subspace avoiding both bottom points is paracompact. -/
theorem paracompactSpace_of_chains {S : Set Pt} (ha : Pt.a ∉ S) (hb : Pt.b ∉ S) :
    ParacompactSpace S := by
  classical
  refine ⟨fun α s hso hsU ↦ ?_⟩
  let P : ℕ → Set S := fun i ↦ Subtype.val ⁻¹' chain i
  have hPo : ∀ i, IsOpen (P i) := fun i ↦ (isOpen_tail i 0).preimage continuous_subtypeVal
  have hmem : ∀ x : S, ∃ i j, x.val = Pt.c i j := by
    rintro ⟨_ | _ | ⟨i, j⟩, hx⟩
    · exact (ha hx).elim
    · exact (hb hx).elim
    · exact ⟨i, j, rfl⟩
  have hdisj : ∀ {i i' : ℕ} {x : S}, x ∈ P i → x ∈ P i' → i = i' := by
    rintro i i' x ⟨j, -, hj⟩ ⟨j', -, hj'⟩
    rw [hj] at hj'
    cases hj'
    rfl
  refine ⟨{i : ℕ // (P i).Nonempty}, fun i ↦ P i, fun i ↦ hPo i, ?_, ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, j, hx⟩ := hmem x
    exact mem_iUnion.2 ⟨⟨i, x, j, Nat.zero_le _, hx⟩, j, Nat.zero_le _, hx⟩
  · intro x
    obtain ⟨i, j, hx⟩ := hmem x
    have hxi : x ∈ P i := ⟨j, Nat.zero_le _, hx⟩
    refine ⟨P i, (hPo i).mem_nhds hxi, ?_⟩
    refine Subsingleton.finite fun k hk l hl ↦ ?_
    obtain ⟨y, hyk, hyi⟩ := hk
    obtain ⟨z, hzl, hzi⟩ := hl
    exact Subtype.ext ((hdisj hyk hyi).trans (hdisj hzl hzi).symm)
  · rintro ⟨i, hne⟩
    have hex : ∃ j, Pt.c i j ∈ S := by
      obtain ⟨⟨_, hy⟩, j, -, rfl⟩ := hne
      exact ⟨j, hy⟩
    let m : S := ⟨Pt.c i (Nat.find hex), Nat.find_spec hex⟩
    obtain ⟨a, ham⟩ := mem_iUnion.1 (hsU.symm ▸ mem_univ m : m ∈ ⋃ a, s a)
    refine ⟨a, ?_⟩
    obtain ⟨W, hW, hWs⟩ := isOpen_induced_iff.1 (hso a)
    rintro ⟨y, hy⟩ ⟨j, -, hyj⟩
    simp only at hyj
    subst hyj
    have hmW : Pt.c i (Nat.find hex) ∈ W := by
      have : m ∈ Subtype.val ⁻¹' W := hWs ▸ ham
      exact this
    have : Pt.c i j ∈ W := chain_mem hW hmW (Nat.find_min' hex hy)
    have : (⟨Pt.c i j, hy⟩ : S) ∈ Subtype.val ⁻¹' W := this
    rwa [hWs] at this

/-- The space is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace Pt := by
  refine ⟨fun S ↦ ?_⟩
  by_cases h : Pt.a ∈ S ∨ Pt.b ∈ S
  · have : CompactSpace S := isCompact_iff_compactSpace.1 (isCompact_of_bottom_mem h)
    infer_instance
  · push Not at h
    exact paracompactSpace_of_chains h.1 h.2

/-- The space is not coherent: `{b}ᶜ` and `{a}ᶜ` are compact and saturated, but their
intersection, the union of the chains, is not compact. -/
theorem not_coherentSpace : ¬ CoherentSpace Pt := by
  intro h
  have hopen1 : IsOpen ({Pt.b}ᶜ : Set Pt) := by
    refine ⟨fun _ _ _ ↦ by simp, fun h ↦ (h rfl).elim, fun _ _ _ ↦ by simp⟩
  have hopen2 : IsOpen ({Pt.a}ᶜ : Set Pt) := by
    refine ⟨fun h ↦ (h rfl).elim, fun _ _ _ ↦ by simp, fun _ _ _ ↦ by simp⟩
  have hc1 : IsCompact ({Pt.b}ᶜ : Set Pt) := by
    simpa [compl_eq_univ_sdiff] using isCompact_diff_b (S := univ) (mem_univ _)
  have hc2 : IsCompact ({Pt.a}ᶜ : Set Pt) := by
    simpa [compl_eq_univ_sdiff] using isCompact_diff_a (S := univ) (mem_univ _)
  have hK := h.isCompact_inter _ _ hc1 (TopologyByExample.IsOpen.isSaturated hopen1) hc2
    (TopologyByExample.IsOpen.isSaturated hopen2)
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun i ↦ chain i) (fun i ↦ isOpen_tail i 0)
    (by
      rintro (_ | _ | ⟨i, j⟩) hx
      · exact (hx.2 rfl).elim
      · exact (hx.1 rfl).elim
      · exact mem_iUnion.2 ⟨i, j, Nat.zero_le _, rfl⟩)
  have hmem : Pt.c (t.sup id + 1) 0 ∈ ({Pt.b}ᶜ ∩ {Pt.a}ᶜ : Set Pt) := by simp
  obtain ⟨i, hi, hci⟩ := mem_iUnion₂.1 (ht hmem)
  obtain ⟨j, -, hj⟩ := hci
  cases hj
  have : t.sup id + 1 ≤ t.sup id := Finset.le_sup (f := id) hi
  omega

end TopologyByExample.TwoBottomChains

end

end _Consolidated_016

-- Source: TopologyByExample.Spaces.UltraCopies
section _Consolidated_017

/-!
# Isolated reals with countably many copies of countably supported ultrafilters

The points are the reals, which are isolated, together with countably many copies `filt p k`
(`k : ℕ`) of each free ultrafilter `p` on `ℝ` that contains a countable set. A neighbourhood of
`filt p k` is the point itself together with a member of `p`.

* Closure points of a set lie in the closure of a countable part of it, because each ultrafilter
  contains a countable set.
* A sequence converging to `filt p k` and not eventually equal to it would make `p` contain two
  disjoint sets of values, or a single value.
* The cover by the sets `{level ≤ n}` (all reals together with the copies with index at most `n`)
  has no point-finite open refinement: uncountably many reals see only refinement members with
  index at most some `m`, and a free ultrafilter on a countable set of these reals gives a point
  `filt p (m + 1)` whose covering member must contain one of them.

The space is `TopologyByExample.UltraCopies`; its properties are in the namespace of the same
name.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- Free ultrafilters on `ℝ` that contain a countable set. -/
def CountableFreeUltrafilter : Type :=
  {p : Ultrafilter ℝ // (∃ C : Set ℝ, C.Countable ∧ C ∈ p) ∧ ∀ d : ℝ, ({d}ᶜ : Set ℝ) ∈ p}

/-- The points of the space: isolated reals and indexed copies of ultrafilter points. -/
inductive UltraCopies
  /-- An isolated real. -/
  | core : ℝ → UltraCopies
  /-- The `k`-th copy of an ultrafilter point. -/
  | filt : CountableFreeUltrafilter → ℕ → UltraCopies

namespace UltraCopies

/-- The topology: a set is open when its trace on the reals belongs to the ultrafilter of each of
its ultrafilter points. -/
instance instTopologicalSpace : TopologicalSpace UltraCopies where
  IsOpen U := ∀ q k, filt q k ∈ U → core ⁻¹' U ∈ q.val
  isOpen_univ q k _ := by simp only [preimage_univ]; exact univ_mem
  isOpen_inter U V hU hV q k h := by
    rw [preimage_inter]
    exact inter_mem (hU q k h.1) (hV q k h.2)
  isOpen_sUnion S hS q k h := by
    obtain ⟨U, hUS, hU⟩ := h
    exact mem_of_superset (hS U hUS q k hU) (preimage_mono (subset_sUnion_of_mem hUS))

lemma isOpen_iff {U : Set UltraCopies} :
    IsOpen U ↔ ∀ q k, filt q k ∈ U → core ⁻¹' U ∈ q.val := Iff.rfl

/-- The basic neighbourhood of `filt q k` with trace `B`. -/
def nbhd (q : CountableFreeUltrafilter) (k : ℕ) (B : Set ℝ) : Set UltraCopies :=
  {y | y = filt q k ∨ ∃ d ∈ B, y = core d}

lemma isOpen_nbhd (q : CountableFreeUltrafilter) (k : ℕ) {B : Set ℝ} (hB : B ∈ q.val) :
    IsOpen (nbhd q k B) := by
  rw [isOpen_iff]
  rintro q' k' (h | ⟨d, -, h⟩)
  · cases h
    refine mem_of_superset hB fun d hd ↦ Or.inr ⟨d, hd, rfl⟩
  · cases h

lemma core_mem_nbhd_iff {q : CountableFreeUltrafilter} {k : ℕ} {B : Set ℝ} {d : ℝ} :
    core d ∈ nbhd q k B ↔ d ∈ B := by
  simp [nbhd]

lemma isOpen_singleton_core (d : ℝ) : IsOpen ({core d} : Set UltraCopies) := by
  rw [isOpen_iff]
  rintro q k h
  cases h

/-- The space has countable tightness. -/
theorem countablyTightSpace : CountablyTightSpace UltraCopies := by
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases hxA : x ∈ A
  · exact ⟨{x}, singleton_subset_iff.mpr hxA, countable_singleton x, subset_closure rfl⟩
  rw [mem_closure_iff] at hx
  rcases x with d | ⟨q, k⟩
  · obtain ⟨y, hy, hyA⟩ := hx _ (isOpen_singleton_core d) rfl
    rw [mem_singleton_iff.mp hy] at hyA
    exact absurd hyA hxA
  have hT : core ⁻¹' A ∈ q.val := by
    by_contra hT
    rw [← Ultrafilter.compl_mem_iff_notMem] at hT
    obtain ⟨y, hy, hyA⟩ := hx _ (isOpen_nbhd q k hT) (Or.inl rfl)
    rcases hy with rfl | ⟨d, hd, rfl⟩
    · exact hxA hyA
    · exact hd hyA
  obtain ⟨C, hCc, hCq⟩ := q.property.left
  refine ⟨core '' (C ∩ core ⁻¹' A), ?_, (hCc.mono inter_subset_left).image _, ?_⟩
  · rintro _ ⟨d, ⟨-, hd⟩, rfl⟩
    exact hd
  rw [mem_closure_iff]
  intro o ho hxo
  obtain ⟨d, hdo, hdC, hdA⟩ :=
    q.val.nonempty_of_mem (inter_mem (isOpen_iff.mp ho q k hxo) (inter_mem hCq hT))
  exact ⟨core d, hdo, d, ⟨hdC, hdA⟩, rfl⟩

/-- The space is sequentially discrete. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace UltraCopies := by
  refine ⟨fun u x hu ↦ ?_⟩
  rcases x with d | ⟨q, k⟩
  · exact hu ((isOpen_singleton_core d).mem_nhds rfl)
  set x := filt q k with hx
  by_contra hne
  rw [not_eventually] at hne
  -- the values of `u` off `x` in any set hit infinitely often have trace in `q`
  have key : ∀ R : Set UltraCopies, {n | u n ≠ x ∧ u n ∈ R}.Infinite →
      core ⁻¹' R ∈ q.val := by
    intro R hR
    by_contra hT
    rw [← Ultrafilter.compl_mem_iff_notMem] at hT
    have hev := hu ((isOpen_nbhd q k hT).mem_nhds (Or.inl rfl))
    obtain ⟨n, ⟨hn, hnR⟩, hnW⟩ :=
      ((Nat.frequently_atTop_iff_infinite.mpr hR).and_eventually hev).exists
    rcases hnW with h | ⟨d, hd, hdn⟩
    · exact hn h
    · rw [hdn] at hnR; exact hd hnR
  have hN : {n | u n ≠ x}.Infinite := Nat.frequently_atTop_iff_infinite.mp hne
  by_cases hR : (u '' {n | u n ≠ x}).Finite
  · -- some value is taken infinitely often
    have hcover : {n | u n ≠ x} ⊆ ⋃ y ∈ u '' {n | u n ≠ x}, {n | u n ≠ x ∧ u n ∈ ({y} : Set _)} :=
      fun n hn ↦ mem_biUnion (mem_image_of_mem u hn) ⟨hn, rfl⟩
    obtain ⟨y, -, hy⟩ : ∃ y ∈ u '' {n | u n ≠ x},
        {n | u n ≠ x ∧ u n ∈ ({y} : Set _)}.Infinite := by
      by_contra h
      push Not at h
      exact hN ((hR.biUnion fun y hy ↦ h y hy).subset hcover)
    have hq := key _ hy
    rcases y with d | ⟨q', k'⟩
    · have : core ⁻¹' ({core d} : Set UltraCopies) = {d} := by ext; simp
      rw [this] at hq
      have := q.val.empty_notMem
      rw [← inter_compl_self ({d} : Set ℝ)] at this
      exact this (inter_mem hq (q.property.right d))
    · have : core ⁻¹' ({filt q' k'} : Set UltraCopies) = ∅ := by ext; simp
      rw [this] at hq
      exact q.val.empty_notMem hq
  · -- split the infinite set of values into two infinite halves
    rw [Set.not_finite] at hR
    let e := hR.natEmbedding
    let R₁ : Set UltraCopies := range fun j : ℕ ↦ (e (2 * j) : UltraCopies)
    let R₂ : Set UltraCopies := range fun j : ℕ ↦ (e (2 * j + 1) : UltraCopies)
    have hinf : ∀ f : ℕ → ℕ, Function.Injective f →
        {n | u n ≠ x ∧ u n ∈ range fun j ↦ (e (f j) : UltraCopies)}.Infinite := by
      intro f hf
      refine Set.Infinite.of_image u (Set.Infinite.mono ?_ (infinite_range_of_injective
        (Subtype.val_injective.comp (e.injective.comp hf))))
      rintro _ ⟨j, rfl⟩
      obtain ⟨n, hn, hne⟩ := (e (f j)).property
      exact ⟨n, ⟨hn, j, hne.symm⟩, hne⟩
    have h₁ := key R₁ (hinf (fun j ↦ 2 * j) fun a b h ↦ by simpa using h)
    have h₂ := key R₂ (hinf (fun j ↦ 2 * j + 1) fun a b h ↦ by simpa using h)
    obtain ⟨d, ⟨a, ha⟩, ⟨b, hb⟩⟩ := q.val.nonempty_of_mem (inter_mem h₁ h₂)
    have := e.injective (Subtype.ext (ha.trans hb.symm))
    omega

/-- The level of a point: `0` for reals and `k` for `filt q k`. -/
def level : UltraCopies → ℕ
  | core _ => 0
  | filt _ k => k

lemma isOpen_level_le (n : ℕ) : IsOpen {y : UltraCopies | level y ≤ n} := by
  rw [isOpen_iff]
  intro q k _
  exact mem_of_superset univ_mem fun d _ ↦ Nat.zero_le n

/-- The space is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace UltraCopies := by
  rintro ⟨h⟩
  obtain ⟨V, hVo, hVc, hfin, hVr⟩ := h (range fun n ↦ {y : UltraCopies | level y ≤ n})
    (countable_range _) (by rintro _ ⟨n, rfl⟩; exact isOpen_level_le n)
    (eq_univ_of_forall fun y ↦ ⟨_, ⟨level y, rfl⟩, le_refl (level y)⟩)
  have hidx' : ∀ v : V, ∃ n, (v : Set UltraCopies) ⊆ {y | level y ≤ n} := fun v ↦ by
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hVr v v.property
    exact ⟨n, hn⟩
  choose idx hidx using hidx'
  let M : ℝ → ℕ := fun d ↦ (hfin (core d)).toFinset.sup idx
  obtain ⟨m, hm⟩ : ∃ m, (M ⁻¹' {m}).Infinite := by
    by_contra hcon
    push Not at hcon
    refine not_countable_univ (α := ℝ) ?_
    have : (univ : Set ℝ) = ⋃ m, M ⁻¹' {m} := by ext d; simp
    rw [this]
    exact countable_iUnion fun m ↦ (hcon m).countable
  let em : ℕ ↪ (M ⁻¹' {m}) := Set.Infinite.natEmbedding _ hm
  let C : Set ℝ := range fun j ↦ (em j : ℝ)
  have hCc : C.Countable := countable_range _
  have hCinf : C.Infinite :=
    infinite_range_of_injective (Subtype.val_injective.comp em.injective)
  have hCM : C ⊆ M ⁻¹' {m} := by
    rintro _ ⟨j, rfl⟩
    exact (em j).property
  have : (cofinite ⊓ 𝓟 C).NeBot := by
    rw [← frequently_iff_neBot]
    exact Filter.frequently_cofinite_iff_infinite.mpr hCinf
  let p := Ultrafilter.of (cofinite ⊓ 𝓟 C)
  have hpC : C ∈ p := Ultrafilter.of_le _ (mem_inf_of_right (mem_principal_self C))
  have hpfree : ∀ d : ℝ, ({d}ᶜ : Set ℝ) ∈ p := fun d ↦
    Ultrafilter.of_le _ (mem_inf_of_left (finite_singleton d).compl_mem_cofinite)
  let q : CountableFreeUltrafilter := ⟨p, ⟨C, hCc, hpC⟩, hpfree⟩
  obtain ⟨v, hvV, hxv⟩ : filt q (m + 1) ∈ ⋃₀ V := hVc ▸ mem_univ _
  have hlev : m + 1 ≤ idx ⟨v, hvV⟩ := hidx ⟨v, hvV⟩ hxv
  obtain ⟨d, hdv, hdC⟩ :=
    p.nonempty_of_mem (inter_mem (isOpen_iff.mp (hVo v hvV) q (m + 1) hxv) hpC)
  have hle : idx ⟨v, hvV⟩ ≤ M d :=
    Finset.le_sup ((hfin (core d)).mem_toFinset.mpr hdv)
  have hMd : M d = m := hCM hdC
  omega

end UltraCopies

end TopologyByExample

end

end _Consolidated_017

-- Source: TopologyByExample.Spaces.WheelDetachedSpokes
section _Consolidated_018

/-!
# The wheel with detached spokes

Fix an enumeration `q₀, q₁, …` of the rationals and let `uₙ = (cos qₙ, sin qₙ)`; the points `uₙ`
are distinct and dense in the unit circle. The *spoke* `Aₙ` is the segment of points `t uₙ` with
`2⁻⁽ⁿ⁺¹⁾ ≤ t ≤ 1`. The *wheel with detached spokes* is the union of the origin and all the spokes,
with the subspace topology of the plane.

The spokes are pairwise disjoint and do not contain the origin, but they come arbitrarily close to
it, and each point `t uₙ` of a spoke is a limit of the points `t uₘ` of other spokes. So each spoke
is nowhere dense, and so is the origin, and the space, a countable union of them, is meagre: it is
not of second category. It is connected: in a cover by two closed sets disjoint on the space, the
one containing the origin contains all but finitely many spokes, and the outer ends `uₙ` of the
others are limits of the outer ends of those. Off the origin the direction `p / ‖p‖` of a point
takes only the countably many values `uₙ`, so a connected set away from the origin lies in one
spoke: the space is not locally connected, and no path leaves the origin.

## Main definitions

* `TopologyByExample.WheelDetachedSpokes.ratEnum`: the enumeration of the rationals.
* `TopologyByExample.WheelDetachedSpokes.spoke`, `TopologyByExample.WheelDetachedSpokes.wheel`,
  `TopologyByExample.WheelDetachedSpokes`: the spokes and the space.

## Main statements

* `TopologyByExample.WheelDetachedSpokes.isNowhereDense_spoke`: each spoke is nowhere dense in the
  space.
* `TopologyByExample.WheelDetachedSpokes.sigmaCompactSpace`,
  `TopologyByExample.WheelDetachedSpokes.preconnectedSpace`,
  `TopologyByExample.WheelDetachedSpokes.not_pathPreconnectedSpace`,
  `TopologyByExample.WheelDetachedSpokes.not_locallyConnectedSpace`,
  `TopologyByExample.WheelDetachedSpokes.not_not_isMeagre_univ`,
  `TopologyByExample.WheelDetachedSpokes.not_totallyPathDisconnectedSpace`.

## Tags

wheel with detached spokes, connected, meagre, locally connected

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace Metric

namespace TopologyByExample

namespace WheelDetachedSpokes

/-- An enumeration of the rationals, a bijection `ℕ ≃ ℚ`. -/
def ratEnum : ℕ ≃ ℚ := (Denumerable.eqv ℚ).symm

/-- The direction `uₙ = (cos qₙ, sin qₙ)` of the `n`-th spoke. -/
noncomputable def dir (n : ℕ) : ℝ × ℝ := (Real.cos (ratEnum n), Real.sin (ratEnum n))

/-- The point `t uₙ`. -/
noncomputable def pt (n : ℕ) (t : ℝ) : ℝ × ℝ :=
  (t * Real.cos (ratEnum n), t * Real.sin (ratEnum n))

/-- The `n`-th spoke: the points `t uₙ` with `2⁻⁽ⁿ⁺¹⁾ ≤ t ≤ 1`. -/
noncomputable def spoke (n : ℕ) : Set (ℝ × ℝ) := pt n '' Icc ((1 / 2 : ℝ) ^ (n + 1)) 1

/-- The wheel with detached spokes: the origin and the spokes. -/
noncomputable def wheel : Set (ℝ × ℝ) := insert 0 (⋃ n, spoke n)

theorem continuous_pt (n : ℕ) : Continuous (pt n) := by unfold pt; fun_prop

/-- The squared Euclidean norm. -/
def sqNorm (p : ℝ × ℝ) : ℝ := p.1 ^ 2 + p.2 ^ 2

theorem continuous_sqNorm : Continuous sqNorm := by unfold sqNorm; fun_prop

theorem sqNorm_pt (n : ℕ) (t : ℝ) : sqNorm (pt n t) = t ^ 2 := by
  simp only [sqNorm, pt]
  nlinarith [Real.cos_sq_add_sin_sq (ratEnum n : ℝ)]

theorem half_pow_pos (n : ℕ) : (0 : ℝ) < (1 / 2) ^ (n + 1) := by positivity

theorem half_pow_le_one (n : ℕ) : ((1 : ℝ) / 2) ^ (n + 1) ≤ 1 :=
  pow_le_one₀ (by norm_num) (by norm_num)

/-- The outer end `uₙ` of the `n`-th spoke. -/
theorem pt_one_mem_spoke (n : ℕ) : pt n 1 ∈ spoke n :=
  ⟨1, ⟨half_pow_le_one n, le_rfl⟩, rfl⟩

/-- Points of spokes are at squared distance at least `2⁻²⁽ⁿ⁺¹⁾` from the origin; in particular
they are not the origin. -/
theorem sqNorm_pos_of_mem_spoke {n : ℕ} {p : ℝ × ℝ} (hp : p ∈ spoke n) : 0 < sqNorm p := by
  obtain ⟨t, ⟨ht, -⟩, rfl⟩ := hp
  rw [sqNorm_pt]
  exact pow_pos ((half_pow_pos n).trans_le ht) 2

/-- The directions are pairwise distinct, since `π` is irrational. -/
theorem dir_injective : Function.Injective dir := by
  intro a b h
  simp only [dir, Prod.mk.injEq] at h
  have hc : Real.cos ((ratEnum a : ℝ) - ratEnum b) = 1 := by
    rw [Real.cos_sub, h.1, h.2]
    nlinarith [Real.cos_sq_add_sin_sq (ratEnum b : ℝ)]
  obtain ⟨k, hk⟩ := (Real.cos_eq_one_iff _).1 hc
  rcases eq_or_ne k 0 with rfl | hk0
  · simp only [Int.cast_zero, zero_mul] at hk
    exact ratEnum.injective (by exact_mod_cast (sub_eq_zero.1 hk.symm))
  · exfalso
    apply irrational_pi
    refine ⟨((ratEnum a - ratEnum b) / (2 * k) : ℚ), ?_⟩
    push_cast
    rw [← hk]
    field_simp

/-- Distinct spokes are disjoint. -/
theorem disjoint_spoke {m n : ℕ} (hmn : m ≠ n) : Disjoint (spoke m) (spoke n) := by
  rw [Set.disjoint_left]
  rintro _ ⟨t, ⟨ht, -⟩, rfl⟩ ⟨s, ⟨hs, -⟩, hst⟩
  have ht0 : 0 < t := (half_pow_pos m).trans_le ht
  have hs0 : 0 < s := (half_pow_pos n).trans_le hs
  have h2 := congrArg sqNorm hst
  rw [sqNorm_pt, sqNorm_pt] at h2
  have hts : s = t := by nlinarith
  subst hts
  apply hmn
  apply dir_injective
  simp only [pt, Prod.mk.injEq] at hst
  simp only [dir, Prod.mk.injEq]
  exact ⟨(mul_left_cancel₀ hs0.ne' hst.1).symm, (mul_left_cancel₀ hs0.ne' hst.2).symm⟩

/-- The distance from `t uₘ` to `t uₙ` is at most `|qₘ - qₙ|` for `0 ≤ t ≤ 1`. -/
theorem dist_pt_le {m n : ℕ} {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    dist (pt m t) (pt n t) ≤ |(ratEnum m : ℝ) - ratEnum n| := by
  simp only [pt, Prod.dist_eq, Real.dist_eq]
  rw [← mul_sub, ← mul_sub, abs_mul, abs_mul, abs_of_nonneg ht0]
  refine max_le ?_ ?_
  · exact (mul_le_of_le_one_left (abs_nonneg _) ht1).trans (Real.abs_cos_sub_cos_le _ _)
  · exact (mul_le_of_le_one_left (abs_nonneg _) ht1).trans (Real.abs_sin_sub_sin_le _ _)

/-- Every rational is approached by `qₘ` for arbitrarily large `m`. -/
theorem exists_ge_abs_sub_lt (n N : ℕ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ m, N ≤ m ∧ |(ratEnum m : ℝ) - ratEnum n| < δ := by
  obtain ⟨K, hK⟩ := exists_nat_one_div_lt hδ
  set r : ℕ → ℚ := fun k ↦ ratEnum n + 1 / ((k : ℚ) + K + 1)
  have hr : Function.Injective r := by
    intro a b h
    simp only [r, add_right_inj] at h
    have ha : (0 : ℚ) < (a : ℚ) + K + 1 := by positivity
    have hb : (0 : ℚ) < (b : ℚ) + K + 1 := by positivity
    rw [div_eq_div_iff ha.ne' hb.ne', one_mul, one_mul] at h
    exact_mod_cast (by linarith : (a : ℚ) = b)
  obtain ⟨_, ⟨k, rfl⟩, hm⟩ :=
    (Set.infinite_range_of_injective (ratEnum.symm.injective.comp hr)).exists_gt N
  refine ⟨_, hm.le, ?_⟩
  simp only [Function.comp_apply, Equiv.apply_symm_apply, r]
  push_cast
  rw [add_sub_cancel_left, abs_of_pos (by positivity)]
  refine lt_of_le_of_lt ?_ hK
  gcongr
  linarith [k.cast_nonneg' (α := ℝ)]

/-- The point `t uₙ` of a spoke is the limit of points `t uₘ` of spokes with arbitrarily large
index `m`. -/
theorem exists_ge_dist_lt (n N : ℕ) {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ m, N ≤ m ∧ dist (pt m t) (pt n t) < ε := by
  obtain ⟨m, hm, h⟩ := exists_ge_abs_sub_lt n N hε
  exact ⟨m, hm, (dist_pt_le ht0 ht1).trans_lt h⟩

theorem isCompact_spoke (n : ℕ) : IsCompact (spoke n) := isCompact_Icc.image (continuous_pt n)

theorem isPathConnected_spoke (n : ℕ) : IsPathConnected (spoke n) :=
  ((convex_Icc _ _).isPathConnected (nonempty_Icc.2 (half_pow_le_one n))).image (continuous_pt n)

/-- A point of the wheel other than the origin lies on a spoke. -/
theorem exists_mem_spoke {p : ℝ × ℝ} (hp : p ∈ wheel) (h : 0 < sqNorm p) : ∃ n, p ∈ spoke n := by
  rcases hp with rfl | hp
  · simp [sqNorm] at h
  · exact mem_iUnion.1 hp

/-- The direction `p / ‖p‖` of a nonzero point. -/
noncomputable def direction (p : ℝ × ℝ) : ℝ × ℝ :=
  ((Real.sqrt (sqNorm p))⁻¹ * p.1, (Real.sqrt (sqNorm p))⁻¹ * p.2)

theorem continuousOn_direction : ContinuousOn direction {p | 0 < sqNorm p} := by
  have h : ContinuousOn (fun p : ℝ × ℝ ↦ (Real.sqrt (sqNorm p))⁻¹) {p | 0 < sqNorm p} :=
    (Real.continuous_sqrt.comp continuous_sqNorm).continuousOn.inv₀ fun p hp ↦
      (Real.sqrt_pos.2 hp).ne'
  exact (h.mul continuous_fst.continuousOn).prodMk (h.mul continuous_snd.continuousOn)

/-- The direction of a point of the `n`-th spoke is `uₙ`. -/
theorem direction_of_mem_spoke {n : ℕ} {p : ℝ × ℝ} (hp : p ∈ spoke n) : direction p = dir n := by
  obtain ⟨t, ⟨ht, -⟩, rfl⟩ := hp
  have ht0 : 0 < t := (half_pow_pos n).trans_le ht
  rw [direction, sqNorm_pt, Real.sqrt_sq ht0.le]
  simp only [pt, dir, Prod.mk.injEq]
  constructor <;> field_simp

/-- A preconnected subset of the wheel away from the origin lies in a single spoke. -/
theorem subset_spoke_of_isPreconnected {s : Set (ℝ × ℝ)} (hs : IsPreconnected s)
    (hsub : s ⊆ wheel) (hpos : ∀ p ∈ s, 0 < sqNorm p) {n : ℕ} {p : ℝ × ℝ} (hp : p ∈ s)
    (hpn : p ∈ spoke n) : s ⊆ spoke n := by
  intro q hq
  obtain ⟨m, hm⟩ := exists_mem_spoke (hsub hq) (hpos q hq)
  have himg : direction '' s ⊆ range dir := by
    rintro _ ⟨r, hr, rfl⟩
    obtain ⟨k, hk⟩ := exists_mem_spoke (hsub hr) (hpos r hr)
    exact ⟨k, (direction_of_mem_spoke hk).symm⟩
  have heq := (countable_range dir).isTotallyDisconnected _ himg
    (hs.image _ (continuousOn_direction.mono hpos)) (mem_image_of_mem _ hq) (mem_image_of_mem _ hp)
  rw [direction_of_mem_spoke hm, direction_of_mem_spoke hpn] at heq
  exact dir_injective heq ▸ hm

/-- The wheel is connected. -/
theorem isPreconnected_wheel : IsPreconnected wheel := by
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  -- the case where the origin lies in `a`
  have key : ∀ a b : Set (ℝ × ℝ), IsClosed a → IsClosed b → wheel ⊆ a ∪ b →
      wheel ∩ (a ∩ b) = ∅ → (0 : ℝ × ℝ) ∈ a → wheel ⊆ a := by
    intro a b ha hb hcov hdisj h0
    have hspoke : ∀ n, spoke n ⊆ a ∨ spoke n ⊆ b := fun n ↦
      isPreconnected_iff_subset_of_disjoint_closed.1
        (isPathConnected_spoke n).isConnected.isPreconnected a b ha hb
        ((subset_iUnion spoke n).trans (subset_insert _ _) |>.trans hcov)
        (eq_empty_of_subset_empty fun p ⟨hp, hab⟩ ↦
          hdisj ▸ (⟨Or.inr (mem_iUnion.2 ⟨n, hp⟩), hab⟩ : p ∈ wheel ∩ (a ∩ b)))
    have h0b : (0 : ℝ × ℝ) ∉ b := fun h ↦ by
      have : (0 : ℝ × ℝ) ∈ wheel ∩ (a ∩ b) := ⟨mem_insert _ _, h0, h⟩
      rw [hdisj] at this; exact this
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hb.isOpen_compl 0 h0b
    obtain ⟨M, hM⟩ := exists_pow_lt_of_lt_one hδ (by norm_num : (1 / 2 : ℝ) < 1)
    -- spokes of index at least `M` come within `δ` of the origin, so lie in `a`
    have hlarge : ∀ m, M ≤ m → spoke m ⊆ a := by
      intro m hm
      refine (hspoke m).resolve_right fun hsub ↦ hball ?_ (hsub ⟨_, ⟨le_rfl,
        half_pow_le_one m⟩, rfl⟩)
      have ht : ((1 : ℝ) / 2) ^ (m + 1) < δ :=
        (pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)).trans_lt hM
      have h1 := dist_pt_le (m := m) (n := m) (half_pow_pos m).le (half_pow_le_one m)
      simp only [mem_ball, dist_zero_right]
      calc ‖pt m ((1 / 2) ^ (m + 1))‖
          ≤ ((1 : ℝ) / 2) ^ (m + 1) := by
            simp only [pt, Prod.norm_def, Real.norm_eq_abs, abs_mul,
              abs_of_pos (half_pow_pos m)]
            exact max_le (mul_le_of_le_one_right (half_pow_pos m).le (Real.abs_cos_le_one _))
              (mul_le_of_le_one_right (half_pow_pos m).le (Real.abs_sin_le_one _))
        _ < δ := ht
    refine insert_subset h0 (iUnion_subset fun n ↦ ?_)
    rcases hspoke n with h | h
    · exact h
    · exfalso
      -- the outer end of the `n`-th spoke is a limit of outer ends of spokes in `a`
      have hmem : pt n 1 ∈ a := by
        refine ha.closure_subset (Metric.mem_closure_iff.2 fun ε hε ↦ ?_)
        obtain ⟨m, hm, hd⟩ := exists_ge_dist_lt n M zero_le_one le_rfl hε
        exact ⟨pt m 1, hlarge m hm (pt_one_mem_spoke m), by rw [dist_comm]; exact hd⟩
      have : pt n 1 ∈ wheel ∩ (a ∩ b) :=
        ⟨Or.inr (mem_iUnion.2 ⟨n, pt_one_mem_spoke n⟩), hmem, h (pt_one_mem_spoke n)⟩
      rw [hdisj] at this; exact this
  intro a b ha hb hcov hdisj
  rcases hcov (mem_insert 0 _) with h0 | h0
  · exact Or.inl (key a b ha hb hcov hdisj h0)
  · refine Or.inr (key b a hb ha (hcov.trans (union_comm a b).le) ?_ h0)
    rw [inter_comm b a]; exact hdisj

end WheelDetachedSpokes

open WheelDetachedSpokes

/-- The wheel with detached spokes: the subspace `WheelDetachedSpokes.wheel` of the plane. -/
abbrev WheelDetachedSpokes : Type := WheelDetachedSpokes.wheel

namespace WheelDetachedSpokes

/-- The origin, the hub of the wheel. -/
def hub : WheelDetachedSpokes := ⟨0, mem_insert _ _⟩

/-- The point `t uₙ` of the `n`-th spoke, as a point of the space. -/
noncomputable def ptW (n : ℕ) (t : ℝ) (ht : t ∈ Icc ((1 / 2 : ℝ) ^ (n + 1)) 1) :
    WheelDetachedSpokes :=
  ⟨pt n t, Or.inr (mem_iUnion.2 ⟨n, t, ht, rfl⟩)⟩

/-- The space is nonempty. -/
instance : Nonempty WheelDetachedSpokes := ⟨hub⟩

/-- The wheel with detached spokes is σ-compact: the origin and countably many compact spokes. -/
theorem sigmaCompactSpace : SigmaCompactSpace WheelDetachedSpokes := by
  refine isSigmaCompact_iff_sigmaCompactSpace.1 ?_
  rw [wheel, insert_eq, ← sUnion_pair]
  refine isSigmaCompact_sUnion _ ((countable_singleton _).insert _) ?_
  rintro ⟨s, rfl | rfl⟩
  · exact isCompact_singleton.isSigmaCompact
  · exact isSigmaCompact_iUnion_of_isCompact _ isCompact_spoke

/-- The wheel with detached spokes is connected. -/
theorem preconnectedSpace : PreconnectedSpace WheelDetachedSpokes :=
  Subtype.preconnectedSpace isPreconnected_wheel

/-- The wheel with detached spokes is not locally connected, at the outer end `u₀` of the first
spoke: away from the origin a connected set lies in one spoke, but every neighbourhood of `u₀`
contains points of other spokes. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace WheelDetachedSpokes := by
  intro h
  set e := ptW 0 1 ⟨half_pow_le_one 0, le_rfl⟩
  have hU : {p : WheelDetachedSpokes | 1 / 4 < sqNorm p} ∈ 𝓝 e :=
    (isOpen_lt continuous_const (continuous_sqNorm.comp continuous_subtypeVal)).mem_nhds
      (show 1 / 4 < sqNorm (pt 0 1) by rw [sqNorm_pt]; norm_num)
  obtain ⟨V, hV, hVc, hVU⟩ := locallyConnectedSpace_iff_connected_subsets.1 h e _ hU
  have hsub := subset_spoke_of_isPreconnected (hVc.image _ continuous_subtypeVal.continuousOn)
    (by rintro _ ⟨p, -, rfl⟩; exact p.property)
    (by rintro _ ⟨p, hp, rfl⟩; exact (by norm_num : (0 : ℝ) < 1 / 4).trans (hVU hp))
    (mem_image_of_mem _ (mem_of_mem_nhds hV)) (pt_one_mem_spoke 0)
  obtain ⟨u, hu, huV⟩ := (mem_nhds_subtype _ _ _).1 hV
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hu
  obtain ⟨m, hm, hd⟩ := exists_ge_dist_lt 0 1 zero_le_one le_rfl hε
  have hmV : ptW m 1 ⟨half_pow_le_one m, le_rfl⟩ ∈ V := huV (hball hd)
  have := hsub (mem_image_of_mem _ hmV)
  exact Set.disjoint_left.1 (disjoint_spoke (by omega : m ≠ 0)) (pt_one_mem_spoke m) this

/-- No path joins the outer end of the first spoke to the origin: along such a path the set of
times at which it lies on the first spoke is closed, and also open, since near such a time the path
stays away from the origin and so in one spoke. -/
theorem not_joined_hub : ¬Joined (ptW 0 1 ⟨half_pow_le_one 0, le_rfl⟩) hub := by
  rintro ⟨γ⟩
  set g : ℝ → ℝ × ℝ := fun t ↦ (γ.extend t : ℝ × ℝ) with hg_def
  have hg : Continuous g := continuous_subtypeVal.comp γ.continuous_extend
  have hmem : ∀ t, g t ∈ wheel := fun t ↦ (γ.extend t).property
  have hclosed : IsClosed {t | g t ∈ spoke 0} := (isCompact_spoke 0).isClosed.preimage hg
  have hopen : IsOpen {t | g t ∈ spoke 0} := by
    rw [Metric.isOpen_iff]
    intro t (ht : g t ∈ spoke 0)
    have hpos : 1 / 8 < sqNorm (g t) := by
      obtain ⟨s, ⟨hs, -⟩, hs'⟩ := ht
      rw [← hs', sqNorm_pt]
      norm_num at hs ⊢
      nlinarith
    have hU : g ⁻¹' {p | 1 / 8 < sqNorm p} ∈ 𝓝 t :=
      hg.continuousAt.preimage_mem_nhds
        ((isOpen_lt continuous_const continuous_sqNorm).mem_nhds hpos)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hU
    refine ⟨ε, hε, fun s hs ↦ ?_⟩
    exact subset_spoke_of_isPreconnected
      ((Real.ball_eq_Ioo t ε ▸ isPreconnected_Ioo).image g hg.continuousOn)
      (by rintro _ ⟨r, -, rfl⟩; exact hmem r)
      (by rintro _ ⟨r, hr, rfl⟩; exact (by norm_num : (0 : ℝ) < 1 / 8).trans (hball hr))
      (mem_image_of_mem g (Metric.mem_ball_self hε)) ht (mem_image_of_mem g hs)
  have hzero : g 0 = pt 0 1 := by simp only [hg_def, Path.extend_zero]; rfl
  have huniv := IsClopen.eq_univ ⟨hclosed, hopen⟩
    ⟨0, by simp only [mem_ofPred_eq, hzero]; exact pt_one_mem_spoke 0⟩
  have h1 : (1 : ℝ) ∈ {t | g t ∈ spoke 0} := huniv.symm ▸ mem_univ _
  have hone : g 1 = 0 := by simp only [hg_def, Path.extend_one]; rfl
  have := sqNorm_pos_of_mem_spoke (show g 1 ∈ spoke 0 from h1)
  rw [hone] at this
  simp [sqNorm] at this

/-- The wheel with detached spokes is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace WheelDetachedSpokes := fun h ↦
  not_joined_hub (h.joined _ _)

/-- A closed subset of the space containing no point of the spokes of large index has empty
interior, if each of its points is a limit of such points. -/
theorem interior_eq_empty_of_forall {S : Set WheelDetachedSpokes}
    (h : ∀ x ∈ S, ∀ ε > 0, ∃ y : WheelDetachedSpokes, y ∉ S ∧ dist (y : ℝ × ℝ) x < ε) :
    interior S = ∅ := by
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨u, hu, huS⟩ := (mem_nhds_subtype _ _ _).1 (isOpen_interior.mem_nhds hx)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hu
  obtain ⟨y, hyS, hy⟩ := h x (interior_subset hx) ε hε
  exact hyS (interior_subset (huS (hball hy)))

/-- Each spoke is nowhere dense in the space: each of its points `t uₙ` is a limit of points
`t uₘ` of other spokes. -/
theorem isNowhereDense_spoke (n : ℕ) :
    IsNowhereDense (((↑) : WheelDetachedSpokes → ℝ × ℝ) ⁻¹' spoke n) := by
  rw [((isCompact_spoke n).isClosed.preimage continuous_subtypeVal).isNowhereDense_iff]
  refine interior_eq_empty_of_forall fun x hx ε hε ↦ ?_
  obtain ⟨t, ⟨ht, ht1⟩, htx⟩ := hx
  have ht0 : 0 ≤ t := (half_pow_pos n).le.trans ht
  obtain ⟨m, hm, hd⟩ := exists_ge_dist_lt n (n + 1) ht0 ht1 hε
  have htm : t ∈ Icc ((1 / 2 : ℝ) ^ (m + 1)) 1 :=
    ⟨(pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)).trans ht, ht1⟩
  refine ⟨ptW m t htm, fun hmem ↦ ?_, by rw [← htx]; exact hd⟩
  exact Set.disjoint_left.1 (disjoint_spoke (by omega : m ≠ n)) ⟨t, htm, rfl⟩ hmem

/-- The origin is nowhere dense in the space: it is the limit of the inner ends of the spokes. -/
theorem isNowhereDense_hub : IsNowhereDense ({hub} : Set WheelDetachedSpokes) := by
  rw [isClosed_singleton.isNowhereDense_iff]
  refine interior_eq_empty_of_forall fun x hx ε hε ↦ ?_
  rw [mem_singleton_iff] at hx
  subst hx
  obtain ⟨M, hM⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
  refine ⟨ptW M ((1 / 2) ^ (M + 1)) ⟨le_rfl, half_pow_le_one M⟩, fun h ↦ ?_, ?_⟩
  · have := sqNorm_pos_of_mem_spoke (n := M) ⟨_, ⟨le_rfl, half_pow_le_one M⟩, rfl⟩
    rw [mem_singleton_iff] at h
    rw [show pt M ((1 / 2) ^ (M + 1)) = 0 from congrArg Subtype.val h] at this
    simp [sqNorm] at this
  · simp only [ptW, hub, dist_zero_right]
    calc ‖pt M ((1 / 2) ^ (M + 1))‖
        ≤ ((1 : ℝ) / 2) ^ (M + 1) := by
          simp only [pt, Prod.norm_def, Real.norm_eq_abs, abs_mul, abs_of_pos (half_pow_pos M)]
          exact max_le (mul_le_of_le_one_right (half_pow_pos M).le (Real.abs_cos_le_one _))
            (mul_le_of_le_one_right (half_pow_pos M).le (Real.abs_sin_le_one _))
      _ ≤ (1 / 2) ^ M := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
      _ < ε := hM

/-- The wheel with detached spokes is meagre in itself: it is the union of the origin and the
spokes, countably many nowhere dense sets. So it is not of second category. -/
theorem not_not_isMeagre_univ : ¬¬IsMeagre (univ : Set WheelDetachedSpokes) := by
  refine not_not_intro (IsMeagre.mono ?_ (isNowhereDense_hub.isMeagre.union
    (isMeagre_iUnion fun n ↦ (isNowhereDense_spoke n).isMeagre)))
  rintro ⟨p, hp | hp⟩ -
  · exact Or.inl (Subtype.ext hp)
  · obtain ⟨n, hn⟩ := mem_iUnion.1 hp
    exact Or.inr (mem_iUnion.2 ⟨n, hn⟩)

/-- The wheel with detached spokes is not totally path disconnected: the first spoke is a path. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace WheelDetachedSpokes := by
  intro h
  have h1 : pt 0 1 ∈ spoke 0 := pt_one_mem_spoke 0
  have h2 : pt 0 (1 / 2) ∈ spoke 0 := ⟨1 / 2, ⟨by norm_num, by norm_num⟩, rfl⟩
  have hj := (((isPathConnected_spoke 0).joinedIn _ h1 _ h2).mono fun p hp ↦
    show p ∈ wheel from Or.inr (mem_iUnion.2 ⟨0, hp⟩)).joined_subtype
  have := congrArg (fun p : WheelDetachedSpokes ↦ sqNorm p) (h.eq_of_joined _ _ hj)
  simp only [sqNorm_pt] at this
  norm_num at this

end WheelDetachedSpokes

end TopologyByExample

end

end _Consolidated_018
