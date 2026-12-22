/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianTripleMarks
public import TopologyByExample.Theorems.ArtinianMarkedCommuting
public import TopologyByExample.Theorems.ArtinianMarkedPeriodic
import TopologyByExample.Theorems.HomeomorphismGroupCore
import Mathlib.Tactic.NormNum

/-!
# Finite exceptional fibres over a closed triple

Enlarge one closed point and retain a pair that cannot be separated.
A finite set of extra marked points controls all permutations of the
exceptional fibres, or just one doubleton suffices over a rigid space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X : Type u} [TopologicalSpace X] [ArtinianSpace X] [T0Space X]
  [Infinite X] [PreconnectedSpace X]

/-- On a rigid space double just the third closed point, leaving
a point with trivial stabilizer. -/
theorem double_third [RigidSpace X] (ht : ClosedTriple X) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Sparse X Y 2 ∧ PairTests X Y True ∧
      (¬∀ y : Y, ∃ f : Y ≃ₜ Y, f y = y ∧ f ≠ Homeomorph.refl Y) ∧
      HomeomorphismFixedPointProperty Y := by
  classical
  obtain ⟨b, c, d, z, hb, hc, hd, hbc, hbd, hcd, hzb, hzc⟩ := ht
  have q : PairMarks True ({d} : Set X) := by
    refine ⟨fun x hx ↦ iff_true_intro ?_, b, c, d, z, hb, hc, hd, hbc, hbd, hcd,
      mem_singleton _, hzb, hzc⟩
    rintro (rfl : x = d)
    exact no_clopen _ ⟨hd, hx⟩
  have : FiniteHomeomorphismGroup X := HomeoGroups.rigid_finiteHomeomorphismGroup
  obtain ⟨Y, t, p, m, h, hs, hr, -⟩ :=
    with_marks (fun x ↦ x ≠ d) (show (1 : Cardinal.{u}) < 2 from Cardinal.one_lt_two)
  have hd' : m d ≠ 1 := fun he ↦ (hs _).mp he rfl
  have hf : {x | m x ≠ 1}.Finite :=
    (finite_singleton d).subset fun x hx ↦ by_contra fun he ↦ hx ((hs _).mpr he)
  exact ⟨Y, t, sparse h (n := 2) le_rfl (by simpa using hr) hf hd', q.tests h hs,
    one_doubleton h (hr _ hd') (fun x ↦ (hs x).mpr),
    fixed_rigid h ((hs _).mpr hbd) inferInstance⟩

/-- Enlarge a finite set of points, with independently prescribed
commutativity and isolated points. The action on the total space
has a fixed point and nontrivial stabilizers everywhere. -/
theorem finite_triple [AbelianHomeomorphismGroup X] (ht : ClosedTriple X)
    (hu : Controlled (univ : Set X)) (A : Prop) {n : ℕ} (hn : 2 ≤ n) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y),
      Nonempty (SeparationQuotient Y ≃ₜ X) ∧ ArtinianSpace Y ∧ ¬T0Space Y ∧ #Y = #X ∧
      ¬Finite (Opens Y) ∧ (SecondCountableTopology Y ↔ Countable X) ∧
      (WeightAtMostContinuum Y ↔ #X ≤ 𝔠) ∧
      (LocallyFiniteSpace Y ↔ LocallyFiniteSpace X) ∧
      (LocallyCountableSpace Y ↔ LocallyCountableSpace X) ∧
      (¬HasCutPoint X → ¬HasCutPoint Y) ∧ ¬LocallyInjectivelyPathConnectedSpace Y ∧
      PairTests X Y A ∧ (AbelianHomeomorphismGroup Y ↔ n = 2) ∧
      (FiniteHomeomorphismGroup X ↔ FiniteHomeomorphismGroup Y) ∧
      (TorsionHomeomorphismGroup X ↔ TorsionHomeomorphismGroup Y) ∧
      (∀ y : Y, ∃ f : Y ≃ₜ Y, f y = y ∧ f ≠ Homeomorph.refl Y) ∧
      HomeomorphismFixedPointProperty Y := by
  classical
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  obtain ⟨E, d, e, z, q, hE, hd, he, hed, hz, hforce⟩ := pair_marks ht hu A
  have h₂ : (2 : Cardinal.{u}) ≤ n := by exact_mod_cast hn
  obtain ⟨Y, t, p, m, h, hs, hr, hb⟩ :=
    with_marks (fun x ↦ x ∉ E) (Cardinal.one_lt_two.trans_le h₂)
  have hne (x : X) (hx : x ∈ E) : m x ≠ 1 := fun h' ↦ (hs x).mp h' hx
  have hf (x : X) : m x < ℵ₀ := (hb x).trans_lt natCast_lt_aleph0
  have hi (f : X ≃ₜ X) (hsize : ∀ x, m x = m (f x)) (x : X) : x ∈ E ↔ f x ∈ E :=
    not_iff_not.mp (by rw [← hs, ← hs, hsize])
  have hX := aleph0_le_mk X
  refine ⟨Y, t, ⟨h.quotientHomeomorph⟩, h.artinian_iff.mpr inferInstance,
    fun hy ↦ hne d hd (h.t0_iff.mp hy d), ?_, ?_, h.second_iff, h.weight_iff,
    h.locallyFinite_iff.trans (and_iff_left hf),
    h.locallyCountable_iff.trans (and_iff_left (fun x ↦ (hf x).le)),
    no_cut h, ?_, q.tests h hs, ?_,
    finite_group_iff h (hE.subset fun x hx ↦ by_contra fun h' ↦ hx ((hs x).mpr h')) hf,
    periodic_iff h hE (κ := 1) (fun x hx ↦ (hs x).mpr hx) hb,
    two_nontrivial h (hne _ hd) (hne _ he) hed,
    h.hfpp_iff.mpr fun f hsize ↦ ⟨z, (hforce f (hi f hsize)).1, (hs z).mpr hz⟩⟩
  · exact le_antisymm ((h.cardinality_le hX).mpr
      ⟨le_rfl, fun x ↦ (hf x).le.trans hX⟩) (mk_le_of_surjective h.surjective)
  · intro hfin
    have := h.finiteOpens_iff.mp hfin
    exact _root_.not_finite X
  · obtain ⟨a, ha, -⟩ := isolated z
    exact fun hl ↦ no_clopen a ⟨(h.local_paths_iff.mp hl a ha
      ((hf _).trans aleph0_lt_continuum)).1, ha⟩
  constructor
  · intro hy
    by_contra h'
    have h₃ : 3 ≤ n := by omega
    have h₄ : (3 : Cardinal.{u}) ≤ n := by exact_mod_cast h₃
    exact nonabelian h (h₄.trans_eq (hr d (hne _ hd)).symm) hy
  rintro rfl
  apply abelian_restricted h (by simpa using hb)
  exact fun f hsize x hx ↦
    (hforce f (hi f hsize)).2 x (by_contra fun h' ↦ hx ((hs x).mpr h'))

end TopologyByExample.MarkedFibres.InfiniteBase
