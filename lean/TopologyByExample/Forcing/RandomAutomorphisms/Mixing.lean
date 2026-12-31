/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.Readings
import TopologyByExample.Forcing.RandomAutomorphisms.CommonCoordinates

/-!
# Mixing countably many readings into a single clopen name

At digit n use the first of the first n conditions whose branch tests pass through n.
A generic point in the original condition meets at least one of the enumerated conditions.
Every earlier condition fails at some finite level, so only finitely many digits can be
wrong. This gives an output code valid modulo finite sets throughout the original cone.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Forcing.RandomColumns Forcing.FSFrame Filter Set

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d T U : ZFSet.{u}}

private def through (d q : ZFSet.{u}) (n : ℕ) : Set (ZFSet.{u} → Bool) :=
  {x | ∃ j ∈ Finset.range n, x ∈ (passed d q j)ᶜ}ᶜ

private def firstAt (d T : ZFSet.{u}) (i n : ℕ) : Set (ZFSet.{u} → Bool) :=
  through d (place T i) n ∩ {x | ∃ j ∈ Finset.range i, x ∈ through d (place T j) n}ᶜ

private def mix (d T U : ZFSet.{u}) (n : ℕ) : Set (ZFSet.{u} → Bool) :=
  {x | ∃ i ∈ Finset.range n, x ∈ firstAt d T i n ∩ readOn d (place U i) n}

private theorem term_range {n : (ℕ → ZFSet.{u}) → ℕ} (hn : Term V n) :
    Term V (fun ρ ↦ Finset.range (n ρ)) :=
  .finset (.of_iff (Term.lt (.ofDef (.var 0)) hn.shift) fun _ _ ↦ Finset.mem_range.symm)

private theorem evTerm_through {q : (ℕ → ZFSet.{u}) → ZFSet.{u}} {n : (ℕ → ZFSet.{u}) → ℕ}
    (hd : d ∈ V) (hq : DefTerm V q) (hn : Term V n) :
    EvTerm V (cyl (place d)) (fun ρ ↦ through d (q ρ) (n ρ)) :=
  (EvTerm.exists_mem (term_range hn) (evTerm_passed hd hq.shift (.ofDef (.var 0))).compl).compl

private theorem mix_mem (hd : d ∈ V) (ht : T ∈ V) (hu : U ∈ V) :
    mix d T U ∈ gen V (cyl (place d)) := by
  have h (i : ℕ) : Term V (fun ρ ↦ de ℕ (ρ i)) := .ofDef (.var i)
  have hp (i : ℕ) := defTerm_place (DefTerm.const ht) (h i)
  have hfirst : EvTerm V (cyl (place d)) (fun ρ ↦ firstAt d T (de ℕ (ρ 0)) (de ℕ (ρ 1))) :=
    (evTerm_through hd (hp 0) (h 1)).inter
      (EvTerm.exists_mem (term_range (h 0)) (evTerm_through hd (hp 0) (h 2))).compl
  exact gen_of_evTerm (EvTerm.exists_mem (term_range (h 0))
    (hfirst.inter (evTerm_readOn hd (defTerm_place (.const hu) (h 0)) (h 1))))

private theorem mix_eq {x : ZFSet.{u} → Bool} {A : Set ℕ}
    (h : ∃ i, ∀ m, x ∈ passed d (place T i) m)
    (hv : ∀ i, (∀ m, x ∈ passed d (place T i) m) → sec (readOn d (place U i)) x = A) :
    sec (mix d T U) x =ᶠ[atTop] A := by
  classical
  let i := Nat.find h
  have hi : ∀ m, x ∈ passed d (place T i) m := Nat.find_spec h
  have hgood (n : ℕ) : x ∈ through d (place T i) n :=
    fun ⟨m, _, hm⟩ ↦ hm (hi m)
  have hbad (j) (hj : j ∈ Finset.range i) : ∀ᶠ n in atTop, x ∉ through d (place T j) n := by
    obtain ⟨m, hm⟩ := not_forall.mp (Nat.find_min h (Finset.mem_range.mp hj))
    filter_upwards [eventually_gt_atTop m] with n hn hpass
    exact hpass ⟨m, Finset.mem_range.mpr hn, hm⟩
  refine eventuallyEqSet_iff.mpr ?_
  filter_upwards [(eventually_all_finset _).mpr hbad, eventually_gt_atTop i] with n hn hin
  rw [← hv i hi]
  constructor
  · rintro ⟨j, -, ⟨hpass, hfirst⟩, hread⟩
    have hji : j = i := le_antisymm
      (le_of_not_gt fun hlt ↦ hfirst ⟨i, Finset.mem_range.mpr hlt, hgood n⟩)
      (le_of_not_gt fun hlt ↦ hn j (Finset.mem_range.mpr hlt) hpass)
    exact hji ▸ hread
  · exact fun hread ↦ ⟨i, Finset.mem_range.mpr hin,
      ⟨hgood n, fun ⟨j, hj, hj'⟩ ↦ hn j hj hj'⟩, hread⟩

/-- An output reading the image of a fixed input at every generic point in the condition,
up to a finite set which may depend on the point. -/
theorem FixesGround.exists_output_mod {M : CTM.{u}} {κ p τ a r : ZFSet.{u}}
    {hκ : κ ∈ M.carrier} {hω : ZFSet.omega ⊆ κ} (h : FixesGround hκ hω p τ)
    (ha : a ∈ M.carrier) (hi : IsInjection ZFSet.omega κ a)
    (hr : r ∈ powersetIn M.carrier ZFSet.omega) :
    ∃ z ∈ outputs M.carrier κ, ∀ x, Gen hκ hω x → x ∈ randomSet p →
      sec (seqOf z) x =ᶠ[atTop]
        mapOf (val (pointFilter M hκ hω x) τ) (sec (events (place a) r) x) := by
  obtain ⟨T, ht, htf, U, hu, huf, hacts⟩ := h.exists_readings ha hi hr
  obtain ⟨d, hd, hdi, hsup⟩ := common_coordinates hκ hω
    (union_mem (ran_mem ht) (ran_mem hu))
    (isCountableIn_union (ran_mem ht) (ran_mem hu)
      (isCountableIn_ran_of_isFunc_omega ht htf) (isCountableIn_ran_of_isFunc_omega hu huf))
    fun _ hz ↦ (ZFSet.mem_union.mp hz).elim
      (fun hz ↦ inj_of_cond hκ hω (ran_subset_of_isFunc htf hz))
      (fun hz ↦ inj_of_output hκ (ran_subset_of_isFunc huf hz))
  obtain ⟨z, hz, hmix⟩ := exists_seqOf hκ
    (show mix d T U ∈ clopenSeqs M.carrier κ from
      ⟨_, ⟨_, hd, hdi, fun _ ↦ rfl⟩, mix_mem hd ht hu⟩)
  refine ⟨z, hz, fun x hx hxp ↦ ?_⟩
  obtain ⟨⟨i, hi⟩, hval⟩ := hacts _ hx hxp
  have hrange {F Y : ZFSet.{u}} (hf : ZFSet.IsFunc ZFSet.omega Y F) (n : ℕ) : place F n ∈ ran F :=
    (mem_ran_iff (isFunction_of_isFunc hf)).mpr
      ⟨_, (dom_eq_of_isFunc hf).symm ▸ zfNat_mem_omega n, rfl⟩
  have hpass (i : ℕ) := mem_randomSet_iff_passed hκ hω
    (apply_mem_codomain htf (zfNat_mem_omega i))
    (hsup _ (ZFSet.mem_union.mpr (.inl (hrange htf i)))) x
  rw [← hmix]
  refine mix_eq ⟨i, (hpass i).mp hi⟩ fun j hj ↦ ?_
  rw [readOn_eq (hsup _ (ZFSet.mem_union.mpr (.inr (hrange huf j))))]
  exact hval _ ((hpass j).mpr hj)

end TopologyByExample.RandomAutomorphisms
