/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.CaptureWords.Limit
public import TopologyByExample.Forcing.CaptureGlobal.Global
public import TopologyByExample.Forcing.CaptureGlobal.Localizes
public import TopologyByExample.Forcing.CaptureStep.Successor

/-!
# Choosing one list over all prefix generics

At a successor stage the final coordinate of the pattern is old.
This makes it possible to express in the ground model the existence
of a matching safe condition compatible with a given prefix. Apply
the chain condition and merge the countably many possible lists.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureStart
open CaptureLists (Names)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph countable_range)
open PartitionForcing

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L H z v x U S : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {J : C.Iter f j} {I : C.Iter f i}
  {N : Set ZFSet.{u}} [TransitiveModel N] {c h : ℕ → ℕ}

/-- On a single link only one pair from the pattern matters. -/
theorem last_pattern (J : C.Iter f (insert j j)) (hs : C.Pattern j s) :
    ∃ w ∈ M.carrier, ∀ p, Matches j (insert j j) s p ↔ Matches j (insert j j) w p := by
  obtain ⟨n, hn, he⟩ := hs.value J.last_mem (ZFSet.mem_irrefl _)
  refine ⟨{ZFSet.pair j n}, singleton_mem (pair_mem J.prev.mem (trans omega_mem hn)),
    fun p ↦ ⟨fun h z hz ↦ ?_, fun h z hz ↦ (ZFSet.mem_singleton.mp (h hz)).symm ▸ he⟩⟩
  have hv := h hz
  obtain ⟨-, k, hk, a, rfl⟩ := mem_restrict.mp hz
  obtain ⟨hk, hne⟩ := ZFSet.mem_sdiff.mp hk
  obtain rfl := (ZFSet.mem_insert_iff.mp hk).resolve_right hne
  exact ZFSet.mem_singleton.mpr (by rw [hs.fn.2 _ _ _ hv he])

/-- An eventual upper bound on a list for letters in the alphabet. -/
def Includes (Y H L D : ZFSet.{u}) :=
  ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ⊆ n → ∀ y ∈ Y,
    ZFSet.pair n y ∈ H → ZFSet.pair n y ∈ L → ZFSet.pair n y ∈ D

/-- A witness for the bound above the given prefix. -/
def Offers (I : C.Iter f i) (J : C.Iter f j) (w H E F D t u : ZFSet.{u}) :=
  ∃ p ∈ J.poset.P, I.poset.Le u (restrict p i) ∧ Matches i j w p ∧ Safe I J H E F D t p

/-- The witness predicate is first-order using just the small pattern. -/
theorem def_offers (I : C.Iter f i) (J : C.Iter f j) (hw : w ∈ M.carrier)
    (hh : H ∈ M.carrier) (he : E ∈ M.carrier) (hf : F ∈ M.carrier) :
    Definable3 M.carrier (Offers I J w H E F) := by
  have hi := I.mem
  have hj := J.mem
  have hv := J.poset.P_mem
  unfold Offers Matches Safe
  zfdef [definable_le I.poset, definable_le J.poset, def_at, def_forces I.poset, def_app, app_mem,
    guide_def (V := M.carrier), guide_internal (V := M.carrier),
    diff_def (V := M.carrier), diff_internal (V := M.carrier)]

/-- Arbitrarily good prefixes can offer a matching witness, for
every admissible eventual enlargement of the list. -/
def Supplies (I : C.Iter f i) (J : C.Iter f j) (w T Y H E F A L q : ZFSet.{u}) :=
  ∀ D ∈ A, Includes Y H L D → ∀ t ∈ T,
    ∃ u ∈ I.poset.P, I.poset.Le u q ∧ Offers I J w H E F D t u

/-- The list and prefix may both vary in this predicate. -/
theorem def_supplies (I : C.Iter f i) (J : C.Iter f j) (hw : w ∈ M.carrier)
    (ht : T ∈ M.carrier) (hy : Y ∈ M.carrier) (hh : H ∈ M.carrier)
    (he : E ∈ M.carrier) (hf : F ∈ M.carrier) (ha : A ∈ M.carrier) :
    Definable2 M.carrier (Supplies I J w T Y H E F A) := by
  have hv := I.poset.P_mem
  unfold Supplies Includes
  zfdef [definable_le I.poset, def_offers I J hw hh he hf]

/-- Obtain a safe condition over a generic using a cone of offers. -/
theorem supplied (I : C.Iter f i) (J : C.Iter f j) (hw : w ∈ M.carrier)
    (ht : T ∈ M.carrier) (hh : H ∈ M.carrier) (he : E ∈ M.carrier) (hf : F ∈ M.carrier)
    (hg : IsGeneric I.poset G) (hq : q ∈ G) (hd : D ∈ A) (hA : A ∈ M.carrier)
    (hl : ∀ᶠ n in Filter.atTop, slice L n ⊆ slice D n)
    (hu : ∀ u ∈ I.poset.P, I.poset.Le u q → Supplies I J w T Y H E F A L u) (ht' : t ∈ T) :
    ∃ p, Follows J i w G p ∧ Safe I J H E F D t p := by
  have hi : Includes Y H L D := by
    obtain ⟨k, hk⟩ := Filter.eventually_atTop.mp hl
    refine ⟨_, zfNat_mem_omega k, fun n hn h _ _ _ h' ↦ ?_⟩
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hn
    exact hk l (zfNat_subset_iff.mp h) h'
  have hv := trans ht ht'
  have hd' := trans hA hd
  have hdef : Definable1 M.carrier (Offers I J w H E F D t) := by
    zfdef [def_offers I J hw hh he hf]
  obtain ⟨u, hgu, ⟨p, hp, hle, hm, hs⟩, -⟩ := hg.meets_definable_denseBelow hq hdef
    fun r hr hle ↦ by
      obtain ⟨v, hv, hv', hv''⟩ := hu r hr hle _ hd hi _ ht'
      exact ⟨v, hv, hv', hv''⟩
  exact ⟨_, ⟨hp, hg.upward hgu hle.mem_right hle, hm⟩, hs⟩

end TopologyByExample.Forcing.CaptureWords
