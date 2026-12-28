/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Words.Phrase
public import TopologyByExample.Forcing.Capture.Localize.Words.Table
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Lists on adjacent segments

Merge the countable family of ground lists into a single ground
list, using the correction lemma to take care of the initial
columns discarded by the merge.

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
open PartitionForcing

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j k f p a b u s t T n A D Y W L H x : ZFSet.{u}}
  {K : Set ZFSet.{u}} {J : C.Iter f j}
  {N : Set ZFSet.{u}} [TransitiveModel N] {c h : ℕ → ℕ}

/-- Eventual capture on an alphabet leaves only finitely many
exceptions on the whole alphabet. -/
theorem missed_finite (ha : Alphabet M.carrier Y H)
    (he : ∀ᶠ n in Filter.atTop, ∀ y, ZFSet.pair (zfNat n) y ∈ H →
      ZFSet.pair (zfNat n) y ∈ D → ZFSet.pair (zfNat n) y ∈ L) :
    ((D ∩ H) \ L).toSet.Finite := by
  obtain ⟨l, hl⟩ := Filter.eventually_atTop.mp he
  have hfin := (Finset.range l).finite_toSet.biUnion fun n _ ↦
    (ha.finite n).image (ZFSet.pair (zfNat n))
  refine hfin.subset fun a h ↦ ?_
  obtain ⟨h, hn⟩ := ZFSet.mem_sdiff.mp h
  obtain ⟨hd, hh⟩ := ZFSet.mem_inter.mp h
  obtain ⟨n, hn', y, -, rfl⟩ := ZFSet.mem_prod.mp (ha.sub hh)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'
  have hk : k < l := lt_of_not_ge fun h ↦ hn (hl k h y hh hd)
  exact Set.mem_biUnion (Finset.mem_range.mpr hk) ⟨y, hh, rfl⟩

/-- Exactness on one of the adjacent segments of the sequence. -/
def Along (J : C.Iter f j) (h : Cuts M.carrier i j x) (s T H W L n : ZFSet.{u})
    (hn : n ∈ ZFSet.omega) :=
  Exact (J.stage _ (h.inside _ hn)) (J.stage _ (h.inside _ (next_nat hn))) s T H
    (apply W (insert n n)) (apply W n) L

/-- A uniform first-order test for exactness. -/
theorem along_iff (J : C.Iter f j) (h : Cuts M.carrier i j x)
    (hn : n ∈ ZFSet.omega) (hl : L ∈ A) :
    Along J h s T H W L n hn ↔ ∀ t ∈ T, ∃ p ∈ C.reservoir,
      Accepts C f T H x W A s n L t p := by
  have h₁ := J.stage _ (h.inside _ hn)
  have h₂ := J.stage _ (h.inside _ (next_nat hn))
  constructor
  · intro he t ht
    obtain ⟨p, hp, h'⟩ := he _ ht
    have hp' : p ∈ C.pool (apply x (insert n n)) := hp
    exact ⟨_, (ZFSet.mem_sep.mp hp').1, (accepts_iff h₁ h₂ hn hl ht).mpr ⟨hp, h'⟩⟩
  intro he t ht
  obtain ⟨p, -, h'⟩ := he _ ht
  exact ⟨_, (accepts_iff h₁ h₂ hn hl ht).mp h'⟩

/-- Collect the individual bounds, then merge them in the ground model. -/
theorem along_merge (J : C.Iter f j) (h : Cuts M.carrier i j x)
    (hn : FixedCounts M.carrier N) (hs : s ∈ N)
    (ht : T ∈ M.carrier) (hw : W ∈ M.carrier) (ha : Alphabet M.carrier Y H)
    (hc : Budget M.carrier c)
    (hi : ∀ b, Budget M.carrier b → ∀ n, ∀ hₙ : n ∈ ZFSet.omega,
      ∃ D, Slim M.carrier Y b D ∧ Along J h s T H W D n hₙ) :
    ∃ L, Slim M.carrier Y c L ∧ ∀ n, ∀ hₙ : n ∈ ZFSet.omega,
      ∃ D, ((D ∩ H) \ L).toSet.Finite ∧ Along J h s T H W D n hₙ := by
  obtain ⟨b, hb, hb'⟩ := hc.root
  obtain ⟨ρ, hρ⟩ := hb.code
  have hA := slaloms_mem ha.values hρ
  have hT := hn.sub ht
  have hP := hn.sub C.reservoir_mem
  have hd : Definable2 N fun n L ↦ ∀ t ∈ T, ∃ p ∈ C.reservoir,
      Accepts C f T H x W (slaloms M.carrier Y b) s n L t p := by
    bookdef [def_accepts C J.book ht ha.mem h.mem hw hA hn.sub hs]
  obtain ⟨K, hk, hf, hk'⟩ := old_selector hn omega_mem isCountableIn_omega hA hd
    fun n hₙ ↦ by
      obtain ⟨D, hD, he⟩ := hi _ hb n hₙ
      have hv := (mem_slaloms ha.values).mpr hD
      exact ⟨_, hv, (along_iff J h hₙ hv).mp he⟩
  have hsub : ran K ⊆ slaloms M.carrier Y b := by
    intro L hL
    obtain ⟨n, hn⟩ := mem_ran.mp hL
    exact (ZFSet.pair_mem_prod.mp (hf.1 hn)).2
  obtain ⟨L, hl, he⟩ := merge ha.values (ran_mem hk)
    (isCountableIn_ran omega_mem isCountableIn_omega hk hf) hsub hρ hb.grows hb.one hb'
  refine ⟨_, hl, fun n hₙ ↦ ⟨apply K n, ?_, ?_⟩⟩
  · exact missed_finite ha ((he _ (mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hf hₙ⟩)).mono
      fun _ h _ _ h' ↦ h h')
  exact (along_iff J h hₙ (apply_mem_codomain hf hₙ)).mpr (hk' _ hₙ)

end TopologyByExample.Forcing.CaptureWords
