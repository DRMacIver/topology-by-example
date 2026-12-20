/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.DimensionPairs
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.TinyBundle007

/-!
# Menger and Rothberger selection on finite powers

An ω-cover of a finite power admits uniform refinements by powers of open sets.
For the reverse direction, partition the innings into infinite blocks and use
one block for each tuple length. Both arguments work for finite and single choices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

open SelectionPrinciples FinitePowerSelection

variable {X : Type*} [TopologicalSpace X] {r : Size}

/-- Move the selected sets along a relation, keeping one choice for each
original set. Coincident choices need only be counted once. -/
theorem Size.allows.relate {A B : Type*} {s : Set A} {t : Set B} (h : r.allows s)
    (R : A → B → Prop) (hr : ∀ a ∈ s, ∃ b ∈ t, R a b) :
    ∃ u ⊆ t, r.allows u ∧ ∀ a ∈ s, ∃ b ∈ u, R a b := by
  choose b hb hR using fun a : s ↦ hr a a.property
  refine ⟨range b, range_subset_iff.mpr hb, ?_,
    fun a ha ↦ ⟨_, mem_range_self (f := b) ⟨a, ha⟩, hR ⟨a, ha⟩⟩⟩
  cases r with
  | one =>
    obtain ⟨a, rfl⟩ := h
    refine ⟨b ⟨a, rfl⟩, range_eq_singleton_iff.mpr fun i ↦ ?_⟩
    exact congrArg b (Subsingleton.elim i _)
  | fin =>
    have : Finite s := (show s.Finite from h).to_subtype
    exact finite_range _

private theorem of_responses (h : ∀ U : ℕ → Set (Set X), (∀ n, Legal .omega (U n)) →
    ∃ V : ℕ → Set (Set X), (∀ n, V n ⊆ U n ∧ r.allows (V n)) ∧ Covers .omega (⋃ n, V n)) :
    Wins .omega r .sequence X := by
  choose! V hv using h
  refine ⟨V, fun U W n he ↦ ?_, hv⟩
  exact congrArg (fun Z ↦ V Z n) (funext fun i ↦ he i trivial)

/-- Both forms of unrestricted ω-selection pass to finite powers. -/
theorem Wins.omega_power (h : Wins .omega r .sequence X) (I : Type*) [Finite I] :
    Wins .omega r .sequence (I → X) := by
  classical
  apply of_responses
  intro U hu
  let V := fun n ↦ uniformFamily (U n)
  have hv (n : ℕ) : Legal .omega (V n) := by
    have hw := uniformFamily_isOmega (legal_omega (hu n))
    refine ⟨hw.1.nonempty, hw.1.isOpen, fun _ ↦ hw.1.not_univ, fun s hs ↦ ?_⟩
    change s.Finite at hs
    simpa only [hs.coe_toFinset] using hw.2.finite_subset hs.toFinset
  obtain ⟨F, -, hF⟩ := h.out
  obtain ⟨hf, hcov⟩ := hF V hv
  choose W hw ha he using fun n ↦ (hf n).2.relate
    (fun v u ↦ univ.pi (fun _ : I ↦ v) ⊆ u) (t := U n)
    (fun _ ht ↦ ((hf n).1 ht).2)
  refine ⟨W, fun n ↦ ⟨hw n, ha n⟩, fun s hs ↦ ?_⟩
  let B := ⋃ y ∈ s, range y
  have hb : B.Finite := (show s.Finite from hs).biUnion fun y _ ↦ finite_range y
  obtain ⟨v, hv', hB⟩ := hcov B hb
  obtain ⟨n, hn⟩ := mem_iUnion.mp hv'
  obtain ⟨u, hw', hsub⟩ := he n v hn
  exact ⟨u, mem_iUnion.mpr ⟨n, hw'⟩, fun y hy ↦
    hsub fun i _ ↦ hB (mem_biUnion hy (mem_range_self i))⟩

private theorem choose_tuples {n : ℕ} (h : Wins .point r .sequence (Fin n → X))
    (U : ℕ → Set (Set X)) (hu : ∀ j, Legal .omega (U j)) :
    ∃ W : ℕ → Set (Set X), (∀ j, W j ⊆ U j ∧ r.allows (W j)) ∧
      ∀ y : Fin n → X, ∃ j, ∃ u ∈ W j, range y ⊆ u := by
  let P (u : Set X) := univ.pi (fun _ : Fin n ↦ u)
  have hv (j : ℕ) : Legal .point (P '' U j) := by
    refine ⟨(hu j).1.image _, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro _ ⟨u, hm, rfl⟩
      exact isOpen_set_pi finite_univ fun _ _ ↦ (hu j).2.1 _ hm
    · rintro _ ⟨y, rfl⟩
      obtain ⟨u, hm, he⟩ := (hu j).2.2.2 (range y) (finite_range y)
      exact ⟨_, mem_image_of_mem P hm, singleton_subset_iff.mpr fun i _ ↦ he (mem_range_self i)⟩
  obtain ⟨F, -, hF⟩ := h.out
  obtain ⟨hf, hcov⟩ := hF _ hv
  choose W hw ha he using fun j ↦ (hf j).2.relate
    (fun v u ↦ P u = v) (t := U j) (fun _ ht ↦ (hf j).1 ht)
  refine ⟨W, fun j ↦ ⟨hw j, ha j⟩, fun y ↦ ?_⟩
  obtain ⟨v, hv', hy⟩ := hcov {y} ⟨y, rfl⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp hv'
  obtain ⟨u, hm, rfl⟩ := he j v hj
  exact ⟨j, u, hm, range_subset_iff.mpr fun i ↦ hy rfl i trivial⟩

/-- Menger or Rothberger selection in every finite power gives the corresponding
ω-selection property on the original space. -/
theorem omega_selection_of_fin (h : ∀ n : ℕ, Wins .point r .sequence (Fin n → X)) :
    Wins .omega r .sequence X := by
  classical
  apply of_responses
  intro U hu
  choose W hw he using fun n ↦ choose_tuples (h n) (fun j ↦ U (Nat.pair n j)) (fun _ ↦ hu _)
  refine ⟨fun j ↦ W j.unpair.1 j.unpair.2, fun j ↦ ?_, fun s hs ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using hw j.unpair.1 j.unpair.2
  change s.Finite at hs
  let := hs.fintype
  let e := Fintype.equivFin s
  obtain ⟨j, u, hm, he'⟩ := he (Fintype.card s) (fun i ↦ (e.symm i).val)
  refine ⟨u, mem_iUnion.mpr ⟨Nat.pair (Fintype.card s) j, by rw [Nat.unpair_pair]; exact hm⟩,
    fun x hx ↦ he' ?_⟩
  exact ⟨e ⟨x, hx⟩, congrArg Subtype.val (e.symm_apply_apply ⟨x, hx⟩)⟩

/-- The finite-power characterisation of ω-Menger and ω-Rothberger. -/
theorem omega_selection_iff_fin :
    Wins .omega r .sequence X ↔ ∀ n : ℕ, Wins .point r .sequence (Fin n → X) := by
  refine ⟨fun h n ↦ ?_, omega_selection_of_fin⟩
  cases r with
  | one => exact rothberger_of_omega (h.omega_power _)
  | fin => exact menger_of_omega (h.omega_power _)

end TopologyByExample.CoverGames
