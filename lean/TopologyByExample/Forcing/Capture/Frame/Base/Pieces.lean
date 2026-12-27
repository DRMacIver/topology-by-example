/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Localization
public import TopologyByExample.Forcing.Capture.Frame.Base.Reach
public import TopologyByExample.Forcing.MixedIteration.Basic
import Mathlib.Data.Set.Finite.Powerset

/-!
# Finite sets of possible values

The alphabet bound allows taking power sets. A table of finite sets can
therefore be localized by first treating its sets as single values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}

open PartitionForcing CreatureQSet
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X H U L I W Y J Z : ZFSet.{u}} {b c r : ℕ → ℕ}
  {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
variable {z i t : ZFSet.{u}}

/-- The alphabet of subsets of the original alphabet at each coordinate. -/
def pieces (M : Set ZFSet.{u}) [TransitiveModel M] (Y H : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun n y ↦ ∀ x ∈ y, row H n x) ZFSet.omega (powersetIn M Y)

/-- The numbers of subsets are bounded by exponentiating the original bound. -/
theorem Alphabet.pieces (h : Alphabet M Y H) :
    Alphabet M (powersetIn M Y) (pieces M Y H) := by
  have hY := powersetIn_mem h.values
  have hH := h.mem
  obtain ⟨b, hb, hf⟩ := h.bound
  refine ⟨hY, pairSep_mem (by unfold row; zfdef) omega_mem hY, Filling.pairSep_subset,
    _, hb.pow, fun n ↦ ?_⟩
  have hi : Set.InjOn (fun t : ZFSet.{u} ↦ {x | x ∈ t}) (slice (Trace.pieces M Y H) n) :=
    fun _ _ _ _ he ↦ ZFSet.ext (Set.ext_iff.mp he)
  have hs : (fun t : ZFSet.{u} ↦ {x | x ∈ t}) '' slice (Trace.pieces M Y H) n ⊆ 𝒫 slice H n := by
    rintro _ ⟨y, hy, rfl⟩
    exact Set.mem_powerset fun x hx ↦ (pair_mem_pairSep.mp hy).2.2 x hx
  rw [← hi.encard_image]
  refine (Set.encard_le_encard hs).trans ?_
  have hn := h.finite n
  have hle := hf n
  rw [← hn.cast_ncard_eq] at hle
  rw [← hn.powerset.cast_ncard_eq, Set.ncard_powerset _ hn]
  exact_mod_cast Nat.pow_le_pow_right (n := 2) (by decide) (Nat.cast_le.mp hle)

/-- The set of entries at one coordinate represented as a single configuration. -/
def part (S : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (z i : ZFSet.{u}) := ZFSet.sep (G z i) S

/-- Reading that configuration through the test algebra. -/
def records (S : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (z i t : ZFSet.{u}) : Prop := ∀ x ∈ S, x ∈ t ↔ G z i x

/-- Exact identification of the recorded set. -/
theorem records_iff (h : Domain S) (ht : t ∈ S) : records S G z i t ↔ t = part S G z i := by
  constructor
  · intro he
    ext x
    exact ⟨fun hx ↦ ZFSet.mem_sep.mpr ⟨h.trans ht hx, (he _ (h.trans ht hx)).mp hx⟩,
      fun hx ↦ (he _ (ZFSet.mem_sep.mp hx).1).mpr (ZFSet.mem_sep.mp hx).2⟩
  · rintro rfl x hx
    exact ZFSet.mem_sep.trans (and_iff_right hx)

namespace Table

/-- All entries belong to the relevant section. -/
theorem subset (ht : Table S B H G) (hz : z ∈ S) (n : ℕ) : entries S G z n ⊆ slice H n :=
  fun _ hx ↦ ht.allowed z hz _ (zfNat_mem_omega n) _ hx.1 hx.2

/-- The elements of the part are the entries of the table. -/
theorem part_set (S : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (z : ZFSet.{u}) (n : ℕ) : {x | x ∈ part S G z (zfNat n)} = entries S G z n :=
  Set.ext fun _ ↦ ZFSet.mem_sep

/-- Each finite part is a configuration. -/
theorem small (ht : Table S B H G) (ha : Alphabet M Y H) (hz : z ∈ S)
    (hi : i ∈ ZFSet.omega) : Small S (part S G z i) := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  exact ⟨by rw [part_set]; exact (ha.finite n).subset (ht.subset hz n), ZFSet.sep_subset⟩

/-- The part belongs to the ground model. -/
theorem part_mem (ht : Table S B H G) (ha : Alphabet M Y H) (hz : z ∈ S)
    (hi : i ∈ ZFSet.omega) : part S G z i ∈ powersetIn M Y := by
  have hsub : part S G z i ⊆ Y := by
    intro x hx
    obtain ⟨hx, he⟩ := ZFSet.mem_sep.mp hx
    exact (ZFSet.pair_mem_prod.mp (ha.sub (ht.allowed z hz i hi x hx he))).2
  obtain ⟨t, htm, he⟩ := finite_mem (V := M) (ht.small ha hz hi).1
    (fun _ hx ↦ trans ha.values (hsub hx))
  exact (mem_powersetIn ha.values).mpr ⟨ZFSet.ext he ▸ htm, hsub⟩

/-- Treat the set of entries as a single value at each position. -/
theorem pieces (h : Algebra S B) (ht : Table S B H G) (ha : Alphabet M Y H) :
    Table S B (pieces M Y H) (records S G) ∧
      ∀ z ∈ S, ∀ i ∈ ZFSet.omega, ∃! t, t ∈ S ∧ records S G z i t := by
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · unfold records
    trace_def h [ht.test]
  · intro z hz i hi t ht' hr
    obtain rfl := (records_iff h.toDomain ht').mp hr
    exact pair_mem_pairSep.mpr ⟨hi, ht.part_mem ha hz hi, fun x hx ↦
      ht.allowed z hz i hi x (ZFSet.mem_sep.mp hx).1 (ZFSet.mem_sep.mp hx).2⟩
  · intro z hz i hi
    have hs := (ht.small ha hz hi).mem h.toDomain
    exact ⟨_, ⟨hs, (records_iff h.toDomain hs).mpr rfl⟩,
      fun _ he ↦ (records_iff h.toDomain he.1).mp he.2⟩

end Table

end Trace

end TopologyByExample.Forcing.Capture
