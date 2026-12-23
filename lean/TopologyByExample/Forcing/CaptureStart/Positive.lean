/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureStart.Borel
public import TopologyByExample.Forcing.CoherentTree.ProductChain

/-!
# Forcing with positive Borel traces

The positive traces ordered by inclusion form a ccc order. Two traces
are compatible exactly when their intersection is positive. Thus the
trace chain condition follows in an extension which preserves the Borel
sets and the countable chain condition of this ground order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStart

open TransitiveModel CaptureVertices CaptureTraces
open PartitionForcing
open Capture.Trace (Budget Alphabet)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X m A B : ZFSet.{u}}

/-- Positivity passes to supersets. -/
theorem positive_mono (ha : Positive V X m A) (hs : A ⊆ B) : Positive V X m B := by
  intro D hd hdx hc
  obtain ⟨t, ht, he, hv, hh⟩ := ha _ hd hdx hc
  exact ⟨_, ht, he, hv, hs hh⟩

/-- The intersection of two Borel traces is Borel. -/
theorem borel_inter (hx : X ∈ V) (hm : m ∈ V) (ha : A ∈ borel V X m)
    (hb : B ∈ borel V X m) : A ∩ B ∈ borel V X m := by
  have he : A ∩ B = ZFSet.sep (fun t ↦ t ∈ A ∧ t ∈ B) (tuples V X m) := by
    ext t
    rw [ZFSet.mem_inter, ZFSet.mem_sep]
    exact ⟨fun h ↦ ⟨borel_sub hx hm ha h.1, h⟩, fun h ↦ h.2⟩
  rw [he]
  exact (Test.of_borel hx hm ha).and (Test.of_borel hx hm hb) hx hm

/-- The collection of positive members of the Borel algebra. -/
def positives (V : Set ZFSet.{u}) [TransitiveModel V] (X m : ZFSet.{u}) :=
  ZFSet.sep (Positive V X m) (borel V X m)

/-- Membership in the collection of positive traces. -/
theorem mem_positives : A ∈ positives V X m ↔ A ∈ borel V X m ∧ Positive V X m A :=
  ZFSet.mem_sep

/-- The collection is internal. -/
theorem positives_mem (hx : X ∈ V) (hm : m ∈ V) : positives V X m ∈ V :=
  sep_mem_of_definable (by zfdef [def_positive]) (borel_mem _ hx _ hm)

/-- The order of positive Borel traces, whenever the whole domain is positive. -/
def positiveOrder (hx : X ∈ V) (hm : m ∈ V) (hp : Positive V X m (tuples V X m)) :
    ForcingPoset V where
  P := positives V X m
  le := ZFSet.pairSep (fun A B ↦ A ⊆ B) (positives V X m) (positives V X m)
  one := tuples V X m
  P_mem := positives_mem hx hm
  le_mem := pairSep_mem (by zfdef) (positives_mem hx hm) (positives_mem hx hm)
  one_mem := tuples_mem _ hx _ hm
  one_mem_P := mem_positives.mpr ⟨(borel_closed hx hm).full, hp⟩
  le_subset := Filling.pairSep_subset
  le_refl := fun _ ha ↦ Filling.pair_mem_pairSep.mpr ⟨ha, ha, fun _ h ↦ h⟩
  le_trans := fun _ _ _ h₁ h₂ ↦ by
    obtain ⟨ha, -, h₁⟩ := Filling.pair_mem_pairSep.mp h₁
    obtain ⟨-, hc, h₂⟩ := Filling.pair_mem_pairSep.mp h₂
    exact Filling.pair_mem_pairSep.mpr ⟨ha, hc, fun _ h ↦ h₂ (h₁ h)⟩
  le_one := fun _ ha ↦ Filling.pair_mem_pairSep.mpr ⟨ha,
    mem_positives.mpr ⟨(borel_closed hx hm).full, hp⟩, borel_sub hx hm (mem_positives.mp ha).1⟩

/-- Compatibility is positivity of the intersection. -/
theorem positiveOrder_compat {hx : X ∈ V} {hm : m ∈ V} {hp : Positive V X m (tuples V X m)}
    (ha : A ∈ positives V X m) (hb : B ∈ positives V X m) :
    (positiveOrder hx hm hp).Compat A B ↔ Positive V X m (A ∩ B) := by
  constructor
  · rintro ⟨C, hc, hca, hcb⟩
    exact positive_mono (mem_positives.mp hc).2 fun _ he ↦ ZFSet.mem_inter.mpr
      ⟨(Filling.pair_mem_pairSep.mp hca).2.2 he, (Filling.pair_mem_pairSep.mp hcb).2.2 he⟩
  intro h
  have hc := mem_positives.mpr ⟨borel_inter hx hm (mem_positives.mp ha).1
    (mem_positives.mp hb).1, h⟩
  exact ⟨_, hc, Filling.pair_mem_pairSep.mpr ⟨hc, ha, fun _ he ↦ (ZFSet.mem_inter.mp he).1⟩,
    Filling.pair_mem_pairSep.mpr ⟨hc, hb, fun _ he ↦ (ZFSet.mem_inter.mp he).2⟩⟩

/-- The trace chain condition gives the forcing chain condition. -/
theorem positiveOrder_ccc (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    (hp : Positive V X m (tuples V X m)) (hc : TraceCCC V X) :
    HasCCC V (positiveOrder hx (trans omega_mem hm) hp) := by
  intro C hC ha
  refine hc _ hm _ hC (fun _ h ↦ (mem_positives.mp (ha.1 h)).1)
    (fun _ h ↦ (mem_positives.mp (ha.1 h)).2) fun A hA B hB hne h ↦ ?_
  exact ha.2 _ hA _ hB hne ((positiveOrder_compat (ha.1 hA) (ha.1 hB)).mpr h)

/-- Preservation of the trace chain condition from preservation of old ccc orders. -/
theorem FixedCounts.traceCCC (h : FixedCounts V W) (hx : X ∈ V) (hc : TraceCCC V X)
    (hp : ∀ P : ForcingPoset V, HasCCC V P → ThinIn W P) : TraceCCC W X := by
  intro m hm C hC hs ha hd
  have hv := trans (omega_mem (M := V)) hm
  rw [h.borel_eq hx hm] at hs
  have ht : C ⊆ positives V X m := fun _ hh ↦ mem_positives.mpr
    ⟨hs hh, (h.positive_iff hx hm).mp (ha _ hh)⟩
  rcases ZFSet.eq_empty_or_nonempty C with rfl | ⟨A, hA⟩
  · exact isCountableIn_empty
  have hpos := positive_mono (mem_positives.mp (ht hA)).2 (borel_sub hx hv (hs hA))
  refine hp _ (positiveOrder_ccc hx hm hpos hc) _ hC ht fun B hb D hd' hne he ↦ ?_
  exact hd _ hb _ hd' hne ((h.positive_iff hx hm).mpr
    ((positiveOrder_compat (ht hb) (ht hd')).mp he))

end TopologyByExample.Forcing.CaptureStart
