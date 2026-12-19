/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.LeafBundle033
import Mathlib.GroupTheory.Perm.ViaEmbedding
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Symmetries and multiplication on infinite cofinite spaces

Every permutation preserves the cofinite topology. In particular, an embedded
copy of the integers supports a homeomorphism of infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.HasCofiniteTopology

variable {X : Type*} [TopologicalSpace X] [HasCofiniteTopology X]

/-- There are exactly as many self-homeomorphisms as subsets. -/
theorem mk_homeomorph [Infinite X] : #(X ≃ₜ X) = 2 ^ #X := by
  let e : (X ≃ₜ X) ≃ Equiv.Perm X :=
    ⟨fun f ↦ f.toEquiv, homeomorph, fun _ ↦ rfl, fun _ ↦ rfl⟩
  exact (mk_congr e).trans mk_perm_eq_two_power

/-- The full symmetric group on an infinite set is uncountable. -/
theorem not_countable_homeomorph (hi : ¬Finite X) : ¬CountableHomeomorphismGroup X := by
  have : Infinite X := not_finite_iff_infinite.mp hi
  intro hc
  have h := mk_le_aleph0_iff.mpr hc.out
  rw [mk_homeomorph] at h
  exact (cantor #X).not_ge (h.trans (aleph0_le_mk X))

/-- Shift a copy of the integers, fixing its complement. -/
theorem not_torsion (hi : ¬Finite X) : ¬TorsionHomeomorphismGroup X := by
  have : Infinite X := not_finite_iff_infinite.mp hi
  let i : ℤ ↪ X := Equiv.intEquivNat.toEmbedding.trans (Infinite.natEmbedding X)
  let e := Equiv.addRight (1 : ℤ)
  let f := homeomorph (Equiv.Perm.viaEmbedding e i)
  have h (n : ℕ) : (f : X → X)^[n] (i 0) = i n := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih, Nat.cast_succ]
      exact Equiv.Perm.viaEmbedding_apply e i n
  intro ht
  obtain ⟨n, hn, he⟩ := ht.out f
  have h0 := h n
  rw [he, id_eq] at h0
  exact hn.ne (by exact_mod_cast i.injective h0)

/-- A strict unit is possible in every infinite cofinite space. -/
theorem hSpace (hi : ¬Finite X) : AdmitsHSpaceStructure X := by
  have : Infinite X := not_finite_iff_infinite.mp hi
  have := canonical (A := X)
  exact (Homeomorph.admitsHSpaceStructure_iff
    (homeomorph (_root_.CofiniteTopology.of (X := X)))).mpr cofiniteTopology_admitsHSpace

end TopologyByExample.HasCofiniteTopology
