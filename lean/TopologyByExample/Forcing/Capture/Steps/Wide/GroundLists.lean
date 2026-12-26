/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.Localizing
public import TopologyByExample.Forcing.Capture.Steps.Wide.TraceTransfer
public import TopologyByExample.Forcing.Capture.Iteration.Global.UniformGround
import TopologyByExample.Forcing.Capture.Localize.Words.Fill

/-!
# Localization with lists in the original ground

The preparation adds no countable subsets of old sets. Since a
slalom of coded width is countable, any list in the prepared ground
for an old alphabet is itself old.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces CaptureStart
open CaptureIteration CaptureIteration.Plan
open PartitionForcing
open Capture.Trace (Budget Alphabet)

variable {V W N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] [TransitiveModel N]
  {X Y H F m β L : ZFSet.{u}} {c : ℕ → ℕ}

/-- The model supplying budgets and alphabets may always be shrunk. -/
theorem CaptureTraces.Localizes.restrict (h : Localizes W N X) (hv : V ⊆ W) :
    Localizes V N X :=
  fun _ hm _ hc _ _ ha ↦ h _ hm _ (hc.lift hv) _ _ (ha.mono hv)

/-- A slalom with coded widths is countable by numbering the sections. -/
theorem PartitionForcing.Slim.countable (h : Slim V Y c L) (hy : Y ∈ V) (hc : Width V c β) :
    IsCountableIn V L := by
  have hω := omega_mem (M := V)
  obtain ⟨R, hr⟩ := Capture.Trace.numbering hy h.mem h.sub hc h.bound
  let D (p q : ZFSet.{u}) := ∃ i ∈ ZFSet.omega, ∃ y ∈ Y, ∃ a ∈ ZFSet.omega,
    p = ZFSet.pair i y ∧ q = ZFSet.pair i a ∧ R i y a
  have hd : Definable2 V D := by unfold D; zfdef [hr.defn]
  refine SouslinPair.countable_of_relation h.mem (prod_mem hω hω)
    (isCountableIn_prod hω hω isCountableIn_omega isCountableIn_omega) hd ?_ ?_
  · intro p hp
    obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (h.sub hp)
    obtain ⟨a, ha, he⟩ := hr.total _ hi _ hy hp
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hi, ha⟩, _, hi, _, hy, _, ha, rfl, rfl, he⟩
  rintro _ - _ - _ - ⟨i, hi, y, -, a, -, rfl, rfl, he⟩
    ⟨j, -, z, -, b, -, rfl, hq, he'⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
  rw [hr.inj _ hi _ _ _ he he']

/-- A prepared slalom on old letters belongs to the original ground. -/
theorem CaptureStart.FixedCounts.slim (h : FixedCounts V W) (hy : Y ∈ V)
    (hc : Width V c β) (hl : Slim W Y c L) : Slim V Y c L :=
  ⟨h.old _ (prod_mem omega_mem hy) _ hl.mem hl.sub
    (hl.countable (h.sub hy) (hc.mono h.sub)), hl.sub, hl.bound⟩

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {j f : ZFSet.{u}} {J : C.Iter f j} {G : Set ZFSet.{u}}

/-- A single list in the original ground tracks all tuples in the extension. -/
theorem CaptureWide.Localizing.ground_list (h : CaptureWide.Localizing J X)
    (hv : FixedCounts V M.carrier) (hg : IsGeneric J.poset G) (hm : m ∈ ZFSet.omega)
    (hc : Budget V c) (ha : Alphabet V Y H)
    (hf : Words (M.extend _ hg).carrier X m Y H F) :
    ∃ L, Slim V Y c L ∧ Tracks (tuples (M.extend _ hg).carrier X m) F L := by
  have ht := h.here
  have I := J.initial (empty_mem _) ZFSet.isOrdinal_empty (ZFSet.empty_subset _)
  have hs := h.segments _ I (ZFSet.empty_subset _)
  obtain ⟨L, hl, hh⟩ := hs.ground_list (ht.hypotheses h.previous) ht.presentation.vertices
    h.ground ht.descends hg (ht.full _ hg).ccc hm (hc.lift hv.sub) (ha.mono hv.sub) hf
  obtain ⟨β, hβ⟩ := hc.code
  exact ⟨_, hv.slim ha.values hβ hl, hh⟩

namespace CaptureWide.Localizing

open CaptureWords CaptureLists CaptureEvents

/-- The simultaneous bound can be chosen uniformly for the name. -/
theorem global (h : Localizing J X) : Global J X :=
  Global.of_ground h.here.ccc h.here.presentation.vertices
    fun _ hg _ hm _ hc _ _ ha _ hf ↦
      h.ground_list ⟨Set.Subset.refl _, fun _ _ _ h _ _ ↦ h⟩ hg hm hc ha hf

/-- For an old alphabet and budget the list for the name can be chosen
in the ground model before the preparation. -/
theorem uniform_ground_list {E : ZFSet.{u}} (h : Localizing J X)
    (hv : FixedCounts V M.carrier) (hm : m ∈ ZFSet.omega)
    (hc : Budget V c) (ha : Alphabet V Y H) (he : Names J.poset X m H E) :
    ∃ L, Slim V Y c L ∧ ∀ G, IsGeneric J.poset G → ∀ t ∈ tuples M.carrier X m,
      ∀ᶠ n in Filter.atTop, ∀ y, ZFSet.pair (zfNat n) y ∈ H →
        Happens (apply E (ZFSet.pair (zfNat n) y)) G t → ZFSet.pair (zfNat n) y ∈ L := by
  obtain ⟨L, hl, hh⟩ := h.global _ hm _ (hc.lift hv.sub) _ _ (ha.mono hv.sub) _ he
  obtain ⟨β, hβ⟩ := hc.code
  exact ⟨_, hv.slim ha.values hβ hl, hh⟩

end CaptureWide.Localizing

end TopologyByExample.Forcing
