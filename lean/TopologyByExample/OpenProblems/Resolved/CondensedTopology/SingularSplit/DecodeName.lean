/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.DecodeUnique
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyAction
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Naming countable sets of Cantor reals

One table suffices for all the graphs in an enumeration of a promise.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode

open Forcing Forcing.TransitiveModel Atoms

open SplitCopy

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A x y K : ZFSet.{u}}

/-- The alphabet of all graph entries for one enumeration. -/
def places : ZFSet.{u} := ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega (zfNat 2))

theorem places_mem : places.{u} ∈ V :=
  prod_mem omega_mem (prod_mem omega_mem zfNat_two_mem)

theorem places_count : IsCountableIn V places := by
  have h2 : IsCountableIn V (zfNat 2) :=
    isCountableIn_of_mem_aleph1In (omega_subset_aleph1In (zfNat_mem_omega _))
  exact isCountableIn_prod omega_mem (prod_mem omega_mem zfNat_two_mem)
    isCountableIn_omega (isCountableIn_prod omega_mem zfNat_two_mem isCountableIn_omega h2)

theorem point_mem_codes (hA : A ∈ V) (hx : x ∈ ZFSet.prod ZFSet.omega (zfNat 2)) :
    x ∈ Syntax.W V A := by
  obtain ⟨n, hn, i, hi, rfl⟩ := ZFSet.mem_prod.1 hx
  exact pair_mem_codes hA (Syntax.ordinal_mem hA (omega_subset_aleph1In hn))
    (Syntax.ordinal_mem hA (isOrdinal_aleph1In.isTransitive _
      (omega_subset_aleph1In (zfNat_mem_omega 2)) hi))

theorem place_mem_codes (hA : A ∈ V) (hx : x ∈ places) : x ∈ Syntax.W V A := by
  obtain ⟨n, hn, i, hi, rfl⟩ := ZFSet.mem_prod.1 hx
  exact pair_mem_codes hA (Syntax.ordinal_mem hA (omega_subset_aleph1In hn))
    (point_mem_codes hA hi)

theorem exists_enum (hk : K ∈ V) (hs : K ⊆ cantorRealsIn V) (hc : IsCountableIn V K) :
    ∃ Y ∈ V, Y ⊆ places ∧
      ∀ {t g}, ∅ ∉ t → (∀ n ∈ ZFSet.omega, ∀ z ∈ ZFSet.prod ZFSet.omega (zfNat 2),
         ZFSet.pair n z ∈ Y ↔ Has g t n z) → Names g t K := by
  obtain ⟨f, hf, hff, hinj⟩ := hc
  let Y := ZFSet.pairSep (fun n z ↦ ∃ x ∈ K, ZFSet.pair x n ∈ f ∧ z ∈ x)
    ZFSet.omega (ZFSet.prod ZFSet.omega (zfNat 2))
  have hY : Y ∈ V := pairSep_mem (by zfdef) omega_mem (prod_mem omega_mem zfNat_two_mem)
  refine ⟨Y, hY, fun z hz ↦ ?_, fun {t g} he hu ↦ ?_⟩
  · obtain ⟨n, hn, v, hv, rfl, _⟩ := ZFSet.mem_pairSep.1 hz
    exact ZFSet.pair_mem_prod.2 ⟨hn, hv⟩
  have hg (x) (hx : x ∈ K) (n) (hn : n ∈ ZFSet.omega) (hp : ZFSet.pair x n ∈ f) :
      Graph g t n x := by
    refine ⟨(mem_cantorRealsIn.1 (hs hx)).2.1, fun z hz ↦ ?_⟩
    rw [← hu n hn z hz]
    unfold Y
    rw [pair_mem_pairSep]
    exact ⟨fun h ↦ ⟨hn, hz, x, hx, hp, h⟩, fun ⟨_, _, y, hy, hpy, h⟩ ↦
      hinj y hy x hx n hn hpy hp ▸ h⟩
  refine ⟨he, fun n hn z hz h ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨_, _, x, hx, hp, _⟩ := pair_mem_pairSep.1 ((hu n hn z hz).2 h)
    exact ⟨x, hx, hg x hx n hn hp⟩
  obtain ⟨n, hn, _⟩ := hff.2 x hx
  have hw := (ZFSet.pair_mem_prod.1 (hff.1 hn)).2
  obtain ⟨b, hb, _⟩ := (mem_cantorRealsIn.1 (hs hx)).2.2 ∅ ZFSet.omega_zero
  exact ⟨fun he ↦ ZFSet.notMem_empty _ (he ▸ hb), n, hw, hg x hx n hw hn⟩


variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- Any internal countable set of Cantor reals has a single ground code. -/
theorem exists_name (hA : A ∈ M.carrier) (hp : P.P ⊆ Syntax.W M.carrier A)
    (hc : HasCCC M.carrier P) (hG : IsGeneric P G) (hk : K ∈ (M.extend P hG).carrier)
    (hs : K ⊆ cantorRealsIn (M.extend P hG).carrier)
    (hk' : IsCountableIn (M.extend P hG).carrier K) :
    ∃ t ∈ Syntax.W M.carrier A, Names (genericSet P G) t K := by
  obtain ⟨Y, hy, hys, he⟩ := exists_enum hk hs hk'
  obtain ⟨t, ht, ht', rfl⟩ := exists_table hc places_mem places_count hG hy hys
  refine ⟨t, Syntax.of_countable hA ht.mem ht.count ?_, he ?_ ?_⟩
  · intro z hz
    obtain ⟨p, h, x, hx, rfl⟩ := ZFSet.mem_prod.1 (ht' hz)
    exact pair_mem_codes hA (hp h) (place_mem_codes hA hx)
  · intro h
    obtain ⟨p, _, x, _, he⟩ := ZFSet.mem_prod.1 (ht' h)
    have hh : ({p} : ZFSet.{u}) ∈ ZFSet.pair p x := ZFSet.mem_pair.2 (.inl rfl)
    exact ZFSet.notMem_empty _ (he.symm ▸ hh)
  intro n hn z hz
  change ZFSet.pair n z ∈ ZFSet.sep _ places ↔ _
  exact ZFSet.mem_sep.trans (and_iff_right (ZFSet.pair_mem_prod.2 ⟨hn, hz⟩))

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode
