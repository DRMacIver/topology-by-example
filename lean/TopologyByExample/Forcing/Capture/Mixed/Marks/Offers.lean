/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Pool
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Sequence
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Tables
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Simultaneous choices on the common level

For every condition in the pool and every promise acquired by that
condition one must be able to choose a free tuple. A countable family
of tables of these choices covers every pattern generic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A F I K U Z : ZFSet.{u}}
  {a f h i p q r s u z δ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

variable {N : ZFSet.{u}}

/-- The condition carries the indicated promise. -/
def Holds (p Z : ZFSet.{u}) :=
  ∃ z u, p = ZFSet.pair z u ∧ ∃ a F, u = ZFSet.pair a F ∧ Z ∈ F

/-- The condition carries the indicated promise exactly when it is in the second part. -/
theorem holds_pack : Holds (pack P A a F) Z ↔ Z ∈ F := by
  refine ⟨fun ⟨_, _, h, _, _, h', hh⟩ ↦ ?_, fun h ↦ ⟨_, _, rfl, _, _, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
  exact hh

/-- Holding a promise is a bounded test. -/
theorem pure_holds (p Z : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Holds (ρ p) (ρ Z) :=
  (PureDelta0.bex_pair p (PureDelta0.bex_pair 0 (PureDelta0.mem (Z + 4) 0))).of_iff
    fun _ ↦ Iff.rfl

/-- The condition carries the indicated promise, a first-order property. -/
theorem def_holds : Definable2 V Holds := (pure_holds 0 1).toDefinablePred

/-- Once acquired, a promise remains in the condition. -/
theorem Holds.further (h : Holds p Z) (hf : Further q p) : Holds q Z := by
  obtain ⟨_, _, rfl, _, _, rfl, hh⟩ := h
  obtain ⟨_, _, rfl, _, _, h, _, _, rfl, _, _, h', -, hs⟩ := hf
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
  exact ⟨_, _, rfl, _, _, rfl, hs hh⟩

/-- A tuple for a condition and one of its promises. -/
def Offer (δ i s q : ZFSet.{u}) :=
  ∃ p Z, i = ZFSet.pair p Z ∧ Gives Z q δ s ∧ Clear p s

/-- The offer has a first-order definition. -/
theorem def_offer (hδ : δ ∈ V) : Definable3 V (Offer δ) :=
  ((show PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Offer (ρ 3) (ρ 0) (ρ 1) (ρ 2) from
    (PureDelta0.bex_pair 0 ((pure_gives 0 4 5 3).and (pure_clear 1 3))).of_iff
      fun _ ↦ Iff.rfl).toDefinable3 (M := V) [δ] (by simpa using hδ)).of_iff fun _ _ ↦ Iff.rfl

/-- An offer for a given condition and promise. -/
theorem offer_pair : Offer δ (ZFSet.pair p Z) s q ↔ Gives Z q δ s ∧ Clear p s := by
  refine ⟨fun ⟨_, _, h, hh⟩ ↦ ?_, fun h ↦ ⟨_, _, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact hh

/-- The tables prescribe admissible protections and work for all pattern generics. -/
structure Offers (P : ForcingPoset V) (A K N δ U : ZFSet.{u}) : Prop where
  mem : U ∈ V
  count : IsCountableIn V U
  valid : ∀ f ∈ U, ∀ p ∈ N, ∀ Z ∈ K, Holds p Z →
    apply f (ZFSet.pair p Z) ∈ finSubsetsIn V (canopy V A K δ) ∧
    Clear p (apply f (ZFSet.pair p Z))
  covers : ∀ G, IsGeneric P G → ∃ f ∈ U, ∀ p ∈ N, ∀ Z ∈ K, Holds p Z →
    ∃ q ∈ G, Gives Z q δ (apply f (ZFSet.pair p Z))

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- Choose simultaneous tables of reservations from this pool. -/
theorem Pool.offers (h : Pool P A K N δ) (hs : Sound P A) (hf : Quiet P) :
    ∃ U, Offers P A K N δ U := by
  let I := ZFSet.pairSep Holds N K
  have hi : I ∈ M.carrier := pairSep_mem def_holds h.mem h.models
  have hc := isCountableIn_of_subset hi (prod_mem h.mem h.models) Filling.pairSep_subset
    (isCountableIn_prod h.mem h.models h.count h.small)
  have hd := def_offer (trans (aleph1In_mem (M := M.carrier)) h.height)
  have hm : ∀ i ∈ I, ∀ s ∈ fins M.carrier, ∀ q r, P.Le r q → Offer δ i s q →
      Offer δ i s r := by
    intro i hi s _ q r hrq hh
    obtain ⟨p, hp, Z, -, rfl, hz⟩ := ZFSet.mem_pairSep.mp hi
    obtain ⟨a, F, rfl⟩ := unpack (h.sub hp)
    have hc := ((pack_mem h.family).mp (h.sub hp)).promise (holds_pack.mp hz)
    exact offer_pair.mpr ⟨hc.down hrq (offer_pair.mp hh).1, (offer_pair.mp hh).2⟩
  obtain ⟨U, hv, huc, hU, hg⟩ := tables hs.ccc hf hi hc fins_mem hd hm fun i hi q hq ↦ by
    obtain ⟨p, hp, Z, -, rfl, hz⟩ := ZFSet.mem_pairSep.mp hi
    obtain ⟨a, F, rfl⟩ := unpack (h.sub hp)
    obtain ⟨r, hr, hrq, s, hs', he, hh⟩ := (h.room hp).2 _ (holds_pack.mp hz) _ hq
    exact ⟨_, hr, hrq, _, hs', offer_pair.mpr ⟨he, clear_pack.mpr hh⟩⟩
  refine ⟨_, ⟨hv, huc, ?_, ?_⟩⟩
  · intro f hf p hp Z hzk hz
    obtain ⟨a, F, rfl⟩ := unpack (h.sub hp)
    obtain ⟨hs, q, _, he⟩ := hU f hf _ (pair_mem_pairSep.mpr ⟨hp, hzk, hz⟩)
    obtain ⟨he, hh⟩ := offer_pair.mp he
    exact ⟨(mem_finSubsetsIn_iff (canopy_mem h.family h.models h.height)).mpr
      ⟨h.cover hp (holds_pack.mp hz) he, (mem_fins.mp hs).2⟩, hh⟩
  intro G hG
  obtain ⟨f, hf, h⟩ := hg G hG
  refine ⟨_, hf, fun p hp Z hzk hz ↦ ?_⟩
  obtain ⟨q, hq, he⟩ := h _ (pair_mem_pairSep.mpr ⟨hp, hzk, hz⟩)
  exact ⟨_, hq, (offer_pair.mp he).1⟩

end TopologyByExample.Forcing.CaptureMarks
