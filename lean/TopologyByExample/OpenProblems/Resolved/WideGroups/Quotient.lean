/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.WideGroups.Labels
public import TopologyByExample.OpenProblems.Resolved.WideGroups.Cyclic
import Mathlib.LinearAlgebra.LinearIndependent.Lemmas

/-!
# Covering all sequences using simultaneous independence

Take a maximal family simultaneously independent modulo constants at
every label. Given a new sequence, a nonzero multiple lies in the span
of this family at some label. Transfer the relation to a label with the
corresponding denominator, using an infinite set on which it holds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.WideGroups

open Submodule PowerSpectrum

variable {G : Type} [AddCommGroup G]

/-- Sequences which are constant on some member of the ultrafilter. -/
def constants (p : Ultrafilter ℕ) (G : Type) [AddCommGroup G] : Submodule ℤ (ℕ → G) where
  carrier := {x | ∃ g, ∀ᶠ n in (p : Filter ℕ), x n = g}
  zero_mem' := ⟨0, .of_forall fun _ ↦ rfl⟩
  add_mem' := by
    rintro x y ⟨a, ha⟩ ⟨b, hb⟩
    exact ⟨a + b, (ha.and hb).mono fun _ h ↦ congrArg₂ (· + ·) h.1 h.2⟩
  smul_mem' := by
    rintro c x ⟨a, ha⟩
    exact ⟨c • a, ha.mono fun _ h ↦ congrArg (c • ·) h⟩

/-- The ultrapower modulo its constant subgroup. -/
abbrev Reduced (p : Ultrafilter ℕ) (G : Type) [AddCommGroup G] :=
  (ℕ → G) ⧸ constants p G

/-- The class of a sequence. -/
def cls (p : Ultrafilter ℕ) : (ℕ → G) →ₗ[ℤ] Reduced p G := (constants p G).mkQ

local notation "π" => cls (G := G)

theorem class_zero {p : Ultrafilter ℕ} {x : ℕ → G} :
    π p x = 0 ↔ ∃ g, ∀ᶠ n in (p : Filter ℕ), x n = g :=
  Submodule.Quotient.mk_eq_zero _

theorem maximal_basis (P : Labels Label) :
    ∃ B : Set (ℕ → G), (∀ i, LinearIndepOn ℤ (π (P.p i)) B) ∧
      ∀ x : ℕ → G, ∃ i, ∃ r : ℤ, r ≠ 0 ∧
        r • π (P.p i) x ∈ span ℤ (π (P.p i) '' B) := by
  let S := {B : Set (ℕ → G) | ∀ i, LinearIndepOn ℤ (π (P.p i)) B}
  obtain ⟨B, hb⟩ := zorn_subset S (by
    intro C hc hd
    exact ⟨⋃₀ C, fun i ↦ linearIndepOn_sUnion_of_directed hd.directedOn fun _ h ↦
      hc h i, fun A ha ↦ subset_sUnion_of_mem ha⟩)
  refine ⟨B, hb.prop, fun x ↦ ?_⟩
  by_contra! hn
  have h : insert x B ∈ S := fun i ↦ (hb.prop i).insert' fun r hr ↦
    by_contra fun h ↦ hn i r h hr
  have hx : x ∈ B := hb.le_of_ge h (subset_insert _ _) (mem_insert _ _)
  let i : Label := (0, Embedding.refl _)
  exact hn i 1 one_ne_zero (by rw [one_smul]; exact subset_span (mem_image_of_mem _ hx))

theorem shift_relation {P : Labels Label} (hP : Covers P)
    {x : ℕ → G} {B : Set (ℕ → G)} {i : Label} {r : ℤ} (hr : r ≠ 0)
    (h : r • π (P.p i) x ∈ span ℤ (π (P.p i) '' B)) :
    ∃ j, (j.1 + 1 : ℕ) • π (P.p j) x ∈ span ℤ (π (P.p j) '' B) := by
  have hm : r.natAbs • π (P.p i) x ∈ span ℤ (π (P.p i) '' B) := by
    rw [← natCast_zsmul, Int.natCast_natAbs]
    rcases le_total 0 r with h' | h'
    · rwa [abs_of_nonneg h']
    rw [abs_of_nonpos h', neg_smul]
    exact neg_mem h
  rw [← map_nsmul, ← Submodule.map_span] at hm
  obtain ⟨y, hy, he⟩ := hm
  have hz : π (P.p i) (y - r.natAbs • x) = 0 := by rw [map_sub, he, sub_self]
  obtain ⟨a, ha⟩ := class_zero.mp hz
  let S := {n | (y - r.natAbs • x) n = a}
  obtain ⟨j, hj, hs⟩ := hP r.natAbs (Int.natAbs_pos.mpr hr) S (infinite_mem P i ha)
  have hh : π (P.p j) (y - r.natAbs • x) = 0 := class_zero.mpr ⟨a, hs⟩
  rw [map_sub, sub_eq_zero] at hh
  refine ⟨j, ?_⟩
  rw [hj, ← map_nsmul, ← hh]
  exact apply_mem_span_image_of_mem_span _ hy

theorem cover_sequences {P : Labels Label} (hP : Covers P) :
    ∃ S : ∀ i, Set (Reduced (P.p i) G), (∀ i, Direct (S i)) ∧
      ∀ x : ℕ → G, ∃ i, π (P.p i) x ∈ span ℤ (S i) := by
  obtain ⟨B, hb, h⟩ := maximal_basis (G := G) P
  choose S hs hspan using fun i ↦ cyclic_multiples
    (b := fun u : B ↦ π (P.p i) u.val) (hb i) (Nat.succ_pos i.1)
  refine ⟨S, hs, fun x ↦ ?_⟩
  obtain ⟨i, r, hr, he⟩ := h x
  obtain ⟨j, hj⟩ := shift_relation hP hr he
  refine ⟨j, hspan _ _ (span_mono ?_ hj)⟩
  rintro _ ⟨u, hu, rfl⟩
  exact ⟨⟨u, hu⟩, rfl⟩

end TopologyByExample.OpenProblems.Resolved.WideGroups
