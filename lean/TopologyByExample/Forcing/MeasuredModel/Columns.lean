/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Bounded

/-!
# Reading the columns of a table

At place `m`, collect the values in the first `m + 1` rows into one finite set. A slalom
covering these sets in the ground model bounds all the entries that matter. This only
requires localization for sets of tests, with a common bound on the number of possible
tests at each place.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PartitionForcing RandomGuess

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {A F R : ZFSet.{u}} {d : ℕ → ℕ}

/-- Covering slaloms of width `m + 1` with values in the allowed finite sets suffices for
reading every table with those tests. -/
theorem ReadsTables.of_cover (hd : ∃ σ, Width M.carrier d σ)
    (hR : ∀ ρ ∈ R, ∀ m a, ZFSet.pair m a ∈ ρ → ZFSet.pair m a ∈ F)
    (hc : ∀ G (hG : IsGeneric Q G) U, Slim (M.extend _ hG).carrier A Nat.succ U → U ⊆ F →
      ∃ S, Slim M.carrier A d S ∧ U ⊆ S) : ReadsTables Q A R d := by
  refine ⟨hd, ?_⟩
  intro W D p hA hW hD hDM hWR hp
  obtain ⟨G, hG, hpG⟩ := exists_generic M Q hp
  have hsub : M.carrier ⊆ (M.extend Q hG).carrier := subset_genericExtension Q hG.one_mem
  have hω := omega_mem (M := M.carrier)
  have hgrid : natPairs ∈ M.carrier := prod_mem hω hω
  let U := ZFSet.pairSep (fun m a ↦ ∃ i ∈ ZFSet.omega, (i ∈ m ∨ i = m) ∧
    ∃ v ∈ genericSet Q G, ZFSet.pair v (ZFSet.pair (ZFSet.pair i m) a) ∈ D) ZFSet.omega A
  have hU {m a} : ZFSet.pair m a ∈ U ↔ m ∈ ZFSet.omega ∧ a ∈ A ∧
      ∃ i ∈ ZFSet.omega, (i ∈ m ∨ i = m) ∧ ∃ v ∈ G,
        ZFSet.pair v (ZFSet.pair (ZFSet.pair i m) a) ∈ D := by
    constructor
    · intro h
      obtain ⟨_, hm, _, ha, he, i, hi, him, v, hv, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hm, ha, i, hi, him, v, (mem_genericSet hG.subset).mp hv, h⟩
    · rintro ⟨hm, ha, i, hi, him, v, hv, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hm, _, ha, rfl, i, hi, him, v,
        (mem_genericSet hG.subset).mpr hv, h⟩
  have hUX : U ⊆ ZFSet.prod ZFSet.omega A := fun z hz ↦ by
    obtain ⟨m, hm, a, ha, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hm, ha⟩
  have hUF : U ⊆ F := fun z hz ↦ by
    obtain ⟨m, _, a, _, rfl⟩ := ZFSet.mem_prod.mp (hUX hz)
    obtain ⟨-, -, i, hi, -, _, -, h⟩ := hU.mp hz
    obtain ⟨ρ, hρ, hr⟩ := hWR i hi
    exact hR ρ hρ m a (hr m a (hD.small h))
  have hUM : U ∈ (M.extend Q hG).carrier := by
    have hgen : genericSet Q G ∈ (M.extend Q hG).carrier :=
      genericSet_mem_genericExtension Q hG.toIsFilter
    have := hsub hDM
    exact pairSep_mem (by zfdef) omega_mem (hsub hA)
  have hu : Slim (M.extend Q hG).carrier A Nat.succ U := by
    refine ⟨hUM, hUX, fun m ↦ ?_⟩
    let Y (i : ℕ) := {a | ∃ v ∈ G, ZFSet.pair v
      (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) a) ∈ D}
    have hY (i) : (Y i).Subsingleton := by
      rintro a ⟨v, hv, ha⟩ b ⟨w, hw, hb⟩
      obtain ⟨u, -, huv, huw⟩ := hG.directed hv hw
      exact hD.unique (hD.down huv ha) (hD.down huw hb)
    refine (Set.encard_le_encard ?_).trans ((encard_values_le (s := Y) (k := 1) (m + 1)
      fun i _ ↦ by simpa using
        Set.encard_le_one_iff_subsingleton.mpr (hY i)).trans_eq (by simp))
    intro a ha
    obtain ⟨-, -, i, hi, him, hv⟩ := hU.mp ha
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    exact ⟨i, Nat.lt_succ_of_le (him.elim (fun h ↦ (zfNat_mem_iff.mp h).le)
      (fun h ↦ (zfNat_injective h).le)), hv⟩
  obtain ⟨T, hT, hUT⟩ := hc G hG U hu hUF
  let S := ZFSet.sep (fun z ↦ ∃ i ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ a ∈ A,
    z = ZFSet.pair (ZFSet.pair i m) a ∧ ((i ∈ m ∨ i = m) → ZFSet.pair m a ∈ T)) W
  have hTM := hT.mem
  have hSM : S ∈ M.carrier := sep_mem_of_definable (by zfdef) hW
  have hSG (v) (hv : v ∈ G) (x a) (h : ZFSet.pair v (ZFSet.pair x a) ∈ D) :
      ZFSet.pair x a ∈ S := by
    obtain ⟨i, hi, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hD.mem h).2.1
    have ha := (hD.mem h).2.2
    exact ZFSet.mem_sep.mpr ⟨hD.small h, i, hi, m, hm, a, ha, rfl, fun him ↦
      hUT (hU.mpr ⟨hm, ha, i, hi, him, v, hv, h⟩)⟩
  obtain ⟨s, -, hsp, hs⟩ := hD.forces_subset hgrid hA hDM hSM hG hpG hSG
  refine ⟨s, hsp, S, hSM, fun e m hem ↦ (Set.encard_le_encard ?_).trans (hT.bound m),
    ZFSet.sep_subset, hs⟩
  intro a ha
  obtain ⟨-, i, -, j, -, b, -, he, h⟩ := ZFSet.mem_sep.mp ha
  obtain ⟨hij, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hij
  exact h (hem.lt_or_eq.elim (fun h ↦ .inl (zfNat_mem_iff.mpr h)) (fun h ↦ .inr (by rw [h])))

end TopologyByExample.Forcing.MeasuredModel
