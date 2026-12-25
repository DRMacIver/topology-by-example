/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Range

/-!
# Internal graphs of interpreted relations

A relation on the readings of internal functions is internal when its tests
are given by one set in the model. It suffices to verify this after pulling
back along a single internal family enumerating all the functions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open ZFSet

/-- One internal set of pairs records every test on the internal Baire space. -/
def Internal (N : Set ZFSet.{u}) [TransitiveModel N]
    (r : (ℕ → ℕ) → (ℕ → ℕ) → Prop) : Prop :=
  ∃ G ∈ N, ∀ f ∈ omegaFunsIn N, ∀ g ∈ omegaFunsIn N, ∀ x y,
    ReadsReal f x → ReadsReal g y → (pair f g ∈ G ↔ r x y)

/-- A pair belongs to a separated product exactly when the bounded test succeeds. -/
theorem pair_sep_iff {P : ZFSet.{u} → ZFSet.{u} → Prop} {a b X Y : ZFSet.{u}} :
    pair a b ∈ pairSep P X Y ↔ a ∈ X ∧ b ∈ Y ∧ P a b := by
  rw [mem_pairSep]
  constructor
  · rintro ⟨a', ha, b', hb, he, hp⟩
    obtain ⟨rfl, rfl⟩ := pair_inj.mp he
    exact ⟨ha, hb, hp⟩
  · exact fun h => ⟨a, h.1, b, h.2.1, rfl, h.2.2⟩

/-- A relation on indices pushed forward along an internal family. -/
def pushRelation (K T U f g : ZFSet.{u}) : Prop :=
  ∃ i ∈ K, ∃ j ∈ K, pair i j ∈ U ∧ IsSection T i f ∧ IsSection T j g

variable {N : Set ZFSet.{u}} [TransitiveModel N] {K T U : ZFSet.{u}}
variable {r : (ℕ → ℕ) → (ℕ → ℕ) → Prop}

theorem pushRelation_definable (hK : K ∈ N) (hT : T ∈ N) (hU : U ∈ N) :
    Definable2 N (pushRelation K T U) := by
  have ht := TransitiveModel.trans (M := N)
  have hn := TransitiveModel.nonempty (M := N)
  have hs := isSection_definable hT
  exact DefinablePred.bex_const ht hK (DefinablePred.bex_const ht hK
    ((Delta0Pred.pair_mem_const ht hn hU 1 0).toDefinable.and
      ((hs.reindex (fun | 0 => 1 | _ => 2)).and (hs.reindex (fun | 0 => 0 | _ => 3)))))

theorem internal_of_cover (hK : K ∈ N) (hT : Family N K T) (hU : U ∈ N)
    (hs : ∀ x, Inside N x → ∃ i ∈ K, Reads T i x)
    (hr : ∀ i ∈ K, ∀ j ∈ K, ∀ x y, Reads T i x → Reads T j y → (pair i j ∈ U ↔ r x y)) :
    Internal N r := by
  have hw : omegaFunsIn N ∈ N := omegaFunsIn_mem
  refine ⟨_, TransitiveModel.pairSep_mem (pushRelation_definable hK hT.1 hU) hw hw,
    fun f hf g hg x y hx hy => ?_⟩
  rw [pair_sep_iff, and_iff_right hf, and_iff_right hg]
  constructor
  · rintro ⟨i, hi, j, hj, he, hif, hjg⟩
    obtain ⟨x', hx'⟩ := hT.reads hi
    obtain ⟨y', hy'⟩ := hT.reads hj
    obtain rfl := hx.unique ((isSection_iff hx').mp hif)
    obtain rfl := hy.unique ((isSection_iff hy').mp hjg)
    exact (hr i hi j hj _ _ hx' hy').mp he
  · intro h
    obtain ⟨i, hi, hix⟩ := hs x (inside_iff.mpr ⟨f, hf, hx⟩)
    obtain ⟨j, hj, hjy⟩ := hs y (inside_iff.mpr ⟨g, hg, hy⟩)
    exact ⟨i, hi, j, hj, (hr i hi j hj x y hix hjy).mpr h, (isSection_iff hix).mpr hx,
      (isSection_iff hjy).mpr hy⟩

end TopologyByExample.Forcing.Reflection
