/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedScottProfiles
public import TopologyByExample.Theorems.CountableDispersionSet
import all TopologyByExample.Spaces.MarkedScottProfiles
import TopologyByExample.Operators.Sum
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.SparseTwin022

/-!
# Separation and size of marked Scott sums

Two overlapping pairs of branches give separated singletons with no
disjoint neighbourhoods. A comparable pair remains after any countable
deletion. Both obstructions occur entirely in the tower.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Cardinal Set Topology TopologicalSpace

namespace TopologyByExample.MarkedScottSum

open ScottTower (C)

variable {A : Set C}

private theorem nonempty_val (p : Tower A) : p.val.Nonempty := by
  obtain ⟨n, x, hx⟩ := p.shape
  exact ⟨leaf n 0 x, hx ▸ mem_support.mpr ⟨0, rfl⟩⟩

private theorem countable_val (p : Tower A) : p.val.Countable := by
  obtain ⟨n, x, hx⟩ := p.shape
  rw [← hx]
  exact (countable_range (fun i ↦ leaf n i x)).mono fun _ h ↦ mem_support.mp h

/-- A support is a compact set of Cantor space, and every branch gives a singleton. -/
theorem cardinality : #(Space A) = 𝔠 := by
  have hc : #C = 𝔠 := by rw [← power_def, mk_bool, mk_nat, two_power_aleph0]
  apply le_antisymm
  · have hb (Y : Type) [TopologicalSpace Y] [SecondCountableTopology Y] :
        #(SmythPowerdomain Y) ≤ 𝔠 := by
      have := SmythPowerdomain.secondCountableTopology (Y := Y)
      have := SmythPowerdomain.t0Space (X := Y)
      exact cardinal_mk_le_continuum_of_secondCountable_t0
    let f (p : Tower A) : SmythPowerdomain C :=
      ⟨p.val, nonempty_val p, p.isClosed.isCompact, SmythPowerdomain.isSaturated_of_t1Space _⟩
    have hi : Function.Injective f := fun _ _ h ↦ Tower.ext (congrArg SmythPowerdomain.val h)
    rw [Space, mk_sum, lift_uzero, lift_uzero]
    exact (add_le_add ((mk_le_of_injective hi).trans (hb C)) (hb A)).trans_eq
      (add_eq_self aleph0_le_continuum)
  rw [← hc]
  exact mk_le_of_injective (Sum.inl_injective.comp (atom_injective (A := A)) :
    Function.Injective (fun x ↦ (Sum.inl (atom A x) : Space A)))

/-- After any countable deletion a singleton and a strictly larger support still remain. -/
theorem not_dispersion : ¬HasCountableDispersionSet (Space A) := by
  intro h
  obtain ⟨D, hd, ht⟩ := (PolishSpaces.sum_hasCountableDispersionSet_iff.mp h).1.exists_set
  obtain ⟨a, _, ha⟩ := not_subset.mp (fun hs ↦ uncountable_branches
    ((hd.biUnion fun p _ ↦ countable_val p).mono hs))
  have hna (p : Tower A) (hp : a ∈ p.val) : p ∈ Dᶜ :=
    fun he ↦ ha (mem_iUnion₂.mpr ⟨p, he, hp⟩)
  obtain ⟨b, hb⟩ := exists_ne a
  obtain ⟨r, hr, hs⟩ := common_lower (atom A a) (atom A b)
  have hc : r ∈ closure {atom A a} := spec.mpr hr
  have hp : IsPreconnected ({atom A a, r} : Set (Tower A)) :=
    (isPreconnected_singleton (x := atom A a)).subset_closure (by simp)
      (insert_subset (subset_closure (mem_singleton _)) (singleton_subset_iff.mpr hc))
  have hsub : ({atom A a, r} : Set (Tower A)) ⊆ Dᶜ :=
    insert_subset (hna _ (mem_singleton _)) (singleton_subset_iff.mpr
      (hna _ (le_iff.mp hr (mem_singleton _))))
  have he : r = atom A a := ht _ hsub hp (by simp) (by simp)
  exact hb (show b ∈ (atom A a).val from he ▸ le_iff.mp hs (mem_singleton b))

private theorem pair_support (a b : C) : ∃ p : Tower A, p.val = {a, b} := by
  obtain ⟨x, hx⟩ := union_shape 0 a b
  have hp : support 1 x = {a, b} := by simpa only [support, singleton_union] using hx
  have hs : Isolates A {a, b} := by
    intro c hc
    obtain ⟨i, hi⟩ := (atom A a).isolates c hc
    obtain ⟨j, hj⟩ := (atom A b).isolates c hc
    refine ⟨max i j, ?_⟩
    rintro d (hd | hd) h
    · exact hi d hd (PiNat.cylinder_anti _ (le_max_left _ _) h)
    exact hj d hd (PiNat.cylinder_anti _ (le_max_right _ _) h)
  exact ⟨⟨_, ⟨1, x, hp⟩, hs⟩, rfl⟩

/-- Overlapping incomparable supports cannot be separated by disjoint neighbourhoods. -/
theorem not_completelyNormal : ¬CompletelyNormalSpace (Space A) := by
  intro h
  have : CompletelyNormalSpace (Tower A) := (completelyNormalSpace_sum_iff.mp h).1
  let a : C := fun _ ↦ false
  let b : C := fun _ ↦ true
  let c : C := fun n ↦ decide (n = 0)
  obtain ⟨p, hp⟩ := pair_support (A := A) a b
  obtain ⟨q, hq⟩ := pair_support (A := A) a c
  have hqp : q ∉ closure {p} := by
    intro he
    have hs := le_iff.mp (spec.mp he)
    rw [hp, hq] at hs
    rcases hs (show b ∈ ({a, b} : Set C) by simp) with h | h
    · exact (Ne.symm Bool.false_ne_true) (congrFun (show b = a from h) 0)
    exact (Ne.symm Bool.false_ne_true) (congrFun (show b = c from h) 1)
  have hpq : p ∉ closure {q} := by
    intro he
    have hs := le_iff.mp (spec.mp he)
    rw [hp, hq] at hs
    rcases hs (show c ∈ ({a, c} : Set C) by simp) with h | h
    · exact (Ne.symm Bool.false_ne_true) (congrFun (show c = a from h) 0)
    exact Bool.false_ne_true (congrFun (show c = b from h) 1)
  obtain ⟨U, V, hu, hv, hpu, hqv, hd⟩ := separatedNhds_iff_disjoint.mpr
    (completely_normal (disjoint_singleton_right.mpr hqp) (disjoint_singleton_left.mpr hpq))
  have hx : atom A a ⤳ p :=
    specializes_iff_mem_closure.mpr (spec.mpr (le_iff.mpr (by rw [hp]; exact by simp [atom])))
  have hy : atom A a ⤳ q :=
    specializes_iff_mem_closure.mpr (spec.mpr (le_iff.mpr (by rw [hq]; exact by simp [atom])))
  exact disjoint_left.mp hd (hx.mem_open hu (hpu (mem_singleton p)))
    (hy.mem_open hv (hqv (mem_singleton q)))

/-- Supports on opposite first bits form disjoint open sets whose closures meet. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected (Space A) := by
  intro h
  have : ExtremallyDisconnected (Tower A) := (extremallyDisconnected_sum_iff.mp h).1
  let U (b : Bool) := {p : Tower A | Disjoint p.val {x | x 0 = b}}
  have ho (b) : IsOpen (U b) := isOpen_disjoint fun p ↦
    (p.isClosed.inter (isClosed_eq (continuous_apply 0) continuous_const)).isCompact
  have hd : Disjoint (U false) (U true) := by
    refine disjoint_left.mpr fun p hp hq ↦ ?_
    obtain ⟨x, hx⟩ := nonempty_val p
    cases he : x 0 with
    | false => exact disjoint_left.mp hp hx he
    | true => exact disjoint_left.mp hq hx he
  have ha : atom A (fun _ ↦ true) ∈ U false :=
    disjoint_singleton_left.mpr (Ne.symm Bool.false_ne_true)
  have hb : atom A (fun _ ↦ false) ∈ U true :=
    disjoint_singleton_left.mpr Bool.false_ne_true
  obtain ⟨r, hr, hs⟩ := common_lower (atom A fun _ ↦ true) (atom A fun _ ↦ false)
  exact disjoint_left.mp (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hd
    (ho false) (ho true)) (closure_mono (singleton_subset_iff.mpr ha) (spec.mpr hr))
    (closure_mono (singleton_subset_iff.mpr hb) (spec.mpr hs))

end TopologyByExample.MarkedScottSum
