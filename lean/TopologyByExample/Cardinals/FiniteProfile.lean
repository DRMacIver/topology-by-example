/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteBases
public import TopologyByExample.Cardinals.Width

/-!
# Computing all cardinal functions on a finite space

The size, weight, density, Lindelöf degree, spread and extent determine
all the values. The local invariants distinguish empty from inhabited
spaces, with the pseudocharacter also distinguishing singletons from
larger T₁ spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal Set

/-- The actual cardinalities of the finite invariants, with pseudocharacter
restricted to T₁ spaces. -/
structure Profile (X : Type) [TopologicalSpace X] (n w d l s e : ℕ) : Prop where
  size : #X = n
  weight : Unfloored.weight X = w
  density : Unfloored.density X = d
  cellularity : Unfloored.cellularity X = d
  lindelofDegree : Unfloored.lindelofDegree X = l
  character : Unfloored.character X = if n = 0 then 0 else 1
  piWeight : Unfloored.piWeight X = d
  networkWeight : Unfloored.networkWeight X = w
  piCharacter : Unfloored.piCharacter X = if n = 0 then 0 else 1
  pseudocharacter : T1Space X → Unfloored.pseudocharacter X = if n ≤ 1 then 0 else 1
  tightness : Unfloored.tightness X = if n = 0 then 0 else 1
  spread : Unfloored.spread X = s
  extent : Unfloored.extent X = e
  hereditaryDensity : Unfloored.hereditaryDensity X = s
  hereditaryLindelof : Unfloored.hereditaryLindelof X = s

variable {X : Type} [TopologicalSpace X] {n w d l s e : ℕ}

/-- Package the six counts, using the coincidences valid for all finite spaces. -/
theorem profile [Finite X] (hn : #X = n) (hw : weight X = w) (hd : density X = d)
    (hl : lindelofDegree X = l) (hs : spread X = s) (he : extent X = e) :
    Profile X n w d l s e := by
  have hlocal : character X = (if n = 0 then 0 else 1) ∧
      piCharacter X = (if n = 0 then 0 else 1) ∧ tightness X = (if n = 0 then 0 else 1) := by
    split
    · rename_i hz
      have : IsEmpty X := mk_eq_zero_iff.mp (by simp [hn, hz])
      exact ⟨character_eq_zero X, piCharacter_eq_zero X, tightness_eq_zero X⟩
    · rename_i hz
      have : Nonempty X := mk_ne_zero_iff.mp (by rw [hn]; exact_mod_cast hz)
      exact ⟨character_eq_one X, piCharacter_eq_one X, tightness_eq_one X⟩
  refine ⟨hn, hw, hd, ?_, hl, hlocal.1, ?_, (networkWeight_eq_weight X).trans hw,
    hlocal.2.1, ?_, hlocal.2.2, hs, he, (hereditaryDensity_eq_spread X).trans hs,
    (hereditaryLindelof_eq_spread X).trans hs⟩
  · rwa [cellularity_eq_mk_minimalOpens, ← density_eq_mk_minimalOpens]
  · rwa [piWeight_eq_mk_minimalOpens, ← density_eq_mk_minimalOpens]
  · intro ht
    split
    · rename_i h
      have : Subsingleton X := le_one_iff_subsingleton.mp (by rw [hn]; exact_mod_cast h)
      exact pseudocharacter_eq_zero X
    · rename_i h
      have : Nontrivial X := one_lt_iff_nontrivial.mp (by rw [hn]; exact_mod_cast not_le.mp h)
      exact pseudocharacter_eq_one X

/-- In a finite T₁ space every subspace is discrete, even in the empty case. -/
theorem profile_discrete [T1Space X] (hn : #X = n) : Profile X n n n n n n := by
  have : Finite X := mk_lt_aleph0_iff.mp (by rw [hn]; exact natCast_lt_aleph0)
  have hd : density X = n := by rw [density_eq_mk_isolated]; simp [isOpen_discrete, hn]
  have hl : lindelofDegree X = n := by rw [lindelofDegree_eq_mk_closed]; simp [hn]
  refine profile hn ((weight_eq_mk X).trans hn) hd hl ?_ ((extent_eq_lindelofDegree X).trans hl)
  exact le_antisymm ((spread_le_iff X).mpr fun D _ ↦ (mk_set_le D).trans_eq hn)
    (hd.ge.trans (density_le_spread X))

end TopologyByExample.Cardinals.Unfloored
