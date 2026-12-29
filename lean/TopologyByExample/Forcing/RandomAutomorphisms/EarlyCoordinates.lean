/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.CommonCoordinates
public import TopologyByExample.Forcing.IndependentSplitting.LastModel
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Random.Supports

/-!
# Ground covers and early appearances of coordinate sequences

A sequence of ordinals in a ccc extension has its range covered by a ground countable
set. The sequence itself is therefore a subset of a countable ground set. Over a
finite support iteration of length `ω₂` this puts it in all sufficiently late stages.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.Book IndependentSplitting

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {κ α β e x O : ZFSet.{u}}

/-- The range of a new sequence is covered by a countable old set. -/
theorem exists_countable_cover {P : ForcingPoset M.carrier} (hG : IsGeneric P G)
    (hc : HasCCC M.carrier P) (hκ : κ ∈ M.carrier)
    (he : e ∈ (M.extend _ hG).carrier) (hi : ZFSet.IsFunc ZFSet.omega κ e) :
    ∃ S ∈ M.carrier, IsCountableIn M.carrier S ∧ S ⊆ κ ∧ ran e ⊆ S := by
  obtain ⟨F, hF, hf, hd, hs, hm⟩ := ccc_countable_approx M P hc hG omega_mem hκ he hi
  have hfr : IsCountableIn M.carrier (ran F) :=
    isCountableIn_ran_of_isFunc_omega hF (hd ▸ hf.isFunc_dom_ran)
  have hsub (r) (hr : r ∈ ran F) : r ⊆ κ ∧ IsCountableIn M.carrier r := by
    obtain ⟨n, hn, rfl⟩ := (mem_ran_iff hf).mp hr
    exact hs n (hd ▸ hn)
  refine ⟨_, sUnion_mem (ran_mem hF), isCountableIn_sUnion_of_isCountableIn (ran_mem hF)
    hfr (fun r hr ↦ (hsub r hr).2), ?_, ?_⟩
  · intro y hy
    obtain ⟨r, hr, hy⟩ := ZFSet.mem_sUnion.mp hy
    exact (hsub r hr).1 hy
  · intro y hy
    obtain ⟨n, hn, rfl⟩ := (mem_ran_iff (isFunction_of_isFunc hi)).mp hy
    rw [dom_eq_of_isFunc hi] at hn
    exact ZFSet.mem_sUnion.mpr ⟨apply F n, (mem_ran_iff hf).mpr ⟨n, hd.symm ▸ hn, rfl⟩, hm n hn⟩

variable [Book.Ccc B] (hG : IsGeneric (B.poset B.index_top) G)

/-- A predicate holds of the models of all sufficiently late proper stages. -/
def Late (P : Set ZFSet.{u} → Prop) : Prop :=
  ∃ β ∈ aleph2In M.carrier, ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
    β ⊆ α → P (St hG (B.index_lt hα))

omit [Book.Ccc B] in
theorem Late.and {P Q : Set ZFSet.{u} → Prop} (hp : Late hG P) (hq : Late hG Q) :
    Late hG (fun V ↦ P V ∧ Q V) := by
  obtain ⟨β, hβ, hP⟩ := hp
  obtain ⟨γ, hγ, hQ⟩ := hq
  exact ⟨_, union_mem_of_isOrdinal isOrdinal_aleph2In hβ hγ, fun α hα h ↦
    ⟨hP α hα fun _ hx ↦ h (ZFSet.mem_union.mpr (.inl hx)),
      hQ α hα fun _ hx ↦ h (ZFSet.mem_union.mpr (.inr hx))⟩⟩

/-- A subset of a countable ground set belongs to all sufficiently late models. -/
theorem late_of_subset (hO : O ∈ M.carrier) (hc : IsCountableIn M.carrier O)
    (hx : x ∈ St hG B.index_top) (hs : x ⊆ O) : Late hG fun V ↦ x ∈ V := by
  obtain ⟨β, hβ, h⟩ := exists_stage_of_subset hG hO
    (hasInjectionIn_trans hO omega_mem aleph1In_mem hc
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) hx hs
  exact ⟨β, hβ, fun α hα hβα ↦ st_mono hG (B.index_lt hα) (B.index_lt hβ) hβα h⟩

/-- A sequence of coordinates belongs to all sufficiently late models. -/
theorem late_of_sequence (hκ : κ ∈ M.carrier) (he : e ∈ St hG B.index_top)
    (hi : ZFSet.IsFunc ZFSet.omega κ e) : Late hG fun V ↦ e ∈ V := by
  obtain ⟨S, hS, hc, -, hs⟩ := exists_countable_cover (res_gen hG B.index_top)
    (B.hasCCC B.index_top) hκ he hi
  refine late_of_subset hG (prod_mem omega_mem hS)
    (isCountableIn_prod omega_mem hS isCountableIn_omega hc) he ?_
  intro z hz
  obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp (hi.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hn, hs (mem_ran.mpr ⟨n, hz⟩)⟩

/-- Every sequence of coordinates of the last model is covered by one of any earlier stage. -/
theorem cover_at_stage (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ)
    (hα : B.Index α) {a : ℕ → ZFSet.{u}} (ha : Coord (St hG B.index_top) κ a) :
    ∃ d, Coord (St hG hα) κ d ∧ Set.range a ⊆ Set.range d := by
  obtain ⟨e, he, hi, ha⟩ := ha
  obtain rfl : a = Forcing.place e := funext ha
  obtain ⟨S, hS, hc, hs, hr⟩ := exists_countable_cover (res_gen hG B.index_top)
    (B.hasCCC B.index_top) hκ he hi.1
  obtain ⟨d, hd, hdi, hdr⟩ := rnd_exists_enum_of_isCountableIn hκ (union_mem omega_mem hS)
    (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
    (fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hω h) fun h ↦ hs h)
    (isCountableIn_union omega_mem hS isCountableIn_omega hc)
  refine ⟨Forcing.place d,
    ⟨d, ground_subset hG hα ((mem_funsIn omega_mem hκ).mp hd).1, hdi, fun _ ↦ rfl⟩,
    fun x hx ↦ ?_⟩
  rw [mem_range_place hdi, hdr]
  exact ZFSet.mem_union.mpr (.inr (hr ((mem_range_place hi).mp hx)))

end TopologyByExample.RandomAutomorphisms
