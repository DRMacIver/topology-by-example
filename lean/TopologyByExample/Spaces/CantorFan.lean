/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Separation.Connected
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Compact fans and suspensions over Cantor cubes

Multiply each bit of the cube point by a continuous width depending
on the height. Precisely the levels of width zero collapse to points.
The quotient topology agrees with the topology of the compact image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Equiv unitInterval

namespace TopologyByExample.CantorFan

/-- Cube weight at a given height. In the suspension both endpoints collapse. -/
def width (s : Bool) (t : I) : ℝ := if s then t.val * (1 - t.val) else t.val

theorem continuous_width (s : Bool) : Continuous (width s) := by
  cases s
  · exact continuous_subtypeVal
  exact continuous_subtypeVal.mul (continuous_const.sub continuous_subtypeVal)

theorem width_zero (s : Bool) (t : I) :
    width s t = 0 ↔ t = 0 ∨ (s = true ∧ t = 1) := by
  have h0 : t.val = 0 ↔ t = 0 := ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
  have h1 : t.val = 1 ↔ t = 1 := ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
  cases s <;> simp [width, h0, h1, sub_eq_zero, eq_comm (a := (1 : ℝ))]

/-- A height at which no identification takes place. -/
def middle : I := ⟨1 / 2, by norm_num, by norm_num⟩

theorem middle_ne (s : Bool) : width s middle ≠ 0 := by
  cases s <;> norm_num [width, middle]

variable (J : Type) (s : Bool)

/-- Height and weighted cube coordinates. -/
def code (p : (J → Bool) × I) : I × (J → ℝ) :=
  (p.2, fun i ↦ if p.1 i then width s p.2 else 0)

theorem continuous_code : Continuous (code J s) := by
  let bit : Bool → ℝ := fun b ↦ if b then 1 else 0
  have hb : Continuous bit := continuous_of_discreteTopology
  apply Continuous.prodMk continuous_snd
  apply continuous_pi
  intro i
  apply ((hb.comp ((continuous_apply i).comp continuous_fst)).mul
    ((continuous_width s).comp continuous_snd)).congr
  intro p
  simp [bit, ite_mul]

/-- With s false this is the cone. With s true this is the suspension. -/
abbrev Space := ↥(range (code J s))

/-- Map a point of the product to the compact image. -/
def join (p : (J → Bool) × I) : Space J s := ⟨code J s p, mem_range_self p⟩

theorem continuous_join : Continuous (join J s) :=
  (continuous_code J s).subtype_mk _

theorem surjective : Surjective (join J s) := by
  rintro ⟨_, p, rfl⟩
  exact ⟨p, rfl⟩

theorem quotient : IsQuotientMap (join J s) :=
  (continuous_join J s).isClosedMap.isQuotientMap (continuous_join J s) (surjective J s)

instance : CompactSpace (Space J s) := (surjective J s).compactSpace (continuous_join J s)

/-- The height read off from the image. -/
def height (x : Space J s) : I := x.val.1

theorem continuous_height : Continuous (height J s) := continuous_subtypeVal.fst

theorem height_join (b : J → Bool) (t : I) : height J s (join J s (b, t)) = t := rfl

/-- Distinguished point of the level at height t. -/
def axis (t : I) := join J s (fun _ ↦ false, t)

instance : Nontrivial (Space J s) :=
  ⟨axis J s 0, axis J s 1, fun h ↦ zero_ne_one (congrArg (height J s) h)⟩

theorem collapse (b c : J → Bool) {t : I} (ht : width s t = 0) :
    join J s (b, t) = join J s (c, t) := by
  apply Subtype.ext
  simp [join, code, ht]

theorem slice_injective {t : I} (ht : width s t ≠ 0) :
    Injective (fun b ↦ join J s (b, t)) := by
  intro b c he
  funext i
  have h : (if b i then width s t else 0) = (if c i then width s t else 0) :=
    congrArg (fun x ↦ x.val.2 i) he
  cases hb : b i <;> cases hc : c i <;> simp [hb, hc, ht, Ne.symm ht] at h ⊢

theorem embeds_slice {t : I} (ht : width s t ≠ 0) :
    IsClosedEmbedding (fun b ↦ join J s (b, t)) :=
  ((continuous_join J s).comp (continuous_id.prodMk continuous_const)).isClosedEmbedding
    (slice_injective J s ht)

instance : PreconnectedSpace (Space J s) := by
  constructor
  apply isPreconnected_of_forall (axis J s 0)
  intro x _
  obtain ⟨⟨b, t⟩, rfl⟩ := surjective J s x
  have hc : Continuous (fun r ↦ join J s (b, r)) :=
    (continuous_join J s).comp (continuous_const.prodMk continuous_id)
  exact ⟨range (fun r ↦ join J s (b, r)), subset_univ _,
    ⟨0, collapse J s b _ ((width_zero _ _).mpr (Or.inl rfl))⟩,
    mem_range_self t, isPreconnected_range hc⟩

instance : ConnectedSpace (Space J s) := { toNonempty := inferInstance }

end TopologyByExample.CantorFan
