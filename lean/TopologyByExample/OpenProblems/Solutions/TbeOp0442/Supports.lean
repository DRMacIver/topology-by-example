/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0442.Plane
import TopologyByExample.OpenProblems.Solutions.TbeOp3534.Basis

/-!
# Finite tests for pointwise neighbourhoods

Around each test point, choose an auxiliary point on a line where
the scalar function has the same value. A product neighbourhood of this
auxiliary point imposes conditions on just finitely many coordinates.
The sets `V x j` below are unrestricted on the other coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0442
open DowkerAlephTwo
noncomputable section

/-- A member of a fixed countable basis. -/
abbrev Basic (Y : Type) [TopologicalSpace Y] [SecondCountableTopology Y] :=
  ↥(countableBasis Y)

theorem basic_subset {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y]
    {x : Y} {U : Set Y} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ B : Basic Y, x ∈ B.val ∧ B.val ⊆ U := by
  obtain ⟨V, hv, hx, hs⟩ := (isBasis_countableBasis Y).exists_subset_of_mem_open hx ho
  exact ⟨⟨V, hv⟩, hx, hs⟩

variable {c : Omega2 → Omega2 → ℕ}

private theorem cylinder (f : CpSpace (carrier c)) (B : Basic ℝ) (x : carrier c)
    (h : f.val x ∈ B.val) :
    ∃ (s : Finset Omega2) (V : Omega2 → Set Plane),
      (∀ j, IsOpen (V j) ∧ x.val j ∈ V j) ∧
      ∀ y : carrier c, (∀ j ∈ s, y.val j ∈ V j) → f.val y ∈ B.val := by
  classical
  have ho : IsOpen (f.val ⁻¹' B.val) := (isOpen_of_mem_countableBasis B.property).preimage
    f.property
  obtain ⟨O, hO, he⟩ := isOpen_induced_iff.mp ho
  have hx : x.val ∈ O := show x ∈ Subtype.val ⁻¹' O by rw [he]; exact h
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp hO _ hx
  refine ⟨s, fun j ↦ if j ∈ s then u j else Set.univ, ?_, ?_⟩
  · intro j
    by_cases hj : j ∈ s
    · simpa only [hj, ↓reduceIte] using hu j hj
    · simp [hj]
  · intro y hy
    change y ∈ f.val ⁻¹' B.val
    rw [← he]
    refine hs (fun j hj ↦ ?_)
    simpa only [show j ∈ s from hj, ↓reduceIte] using hy j hj

/-- Data for transferring finitely many pointwise tests to earlier planes. -/
structure Tests (f : CpSpace (carrier c)) (U : Set (CpSpace (carrier c))) where
  /-- Finite index set of tests. -/
  F : Finset (carrier c)
  /-- Index of the plane containing each test point. -/
  i : F → Omega2
  /-- Plane parameter at each test point. -/
  t : F → Plane
  /-- Scalar test neighbourhood. -/
  B : F → Basic ℝ
  /-- The original function passes its tests. -/
  mem : ∀ x, f.val (point c (i x) (t x)) ∈ (B x).val
  /-- Passing the tests suffices for membership in the given neighbourhood. -/
  suffices_mem : ∀ g : CpSpace (carrier c),
    (∀ x, g.val (point c (i x) (t x)) ∈ (B x).val) → g ∈ U
  /-- One line-valued map for each plane. -/
  u : Omega2 → LineMap
  /-- Finite set containing all row indices and all cylinder supports. -/
  s : Finset Omega2
  /-- All tested planes are in the support. -/
  rows : ∀ x, i x ∈ s
  /-- Open coordinate restrictions around the auxiliary points. -/
  V : F → Omega2 → Set Plane
  /-- The chosen auxiliary points lie in the respective open sets. -/
  hit : ∀ x j, IsOpen (V x j) ∧ coord c (i x) j ((u (i x)).val (t x)) ∈ V x j
  /-- The cylinder on the support forces the scalar test. -/
  transfer : ∀ x (y : carrier c), (∀ j ∈ s, y.val j ∈ V x j) → f.val y ∈ (B x).val

theorem tests_exist (f : CpSpace (carrier c)) (U : Set (CpSpace (carrier c)))
    (ho : IsOpen U) (hf : f ∈ U) : Nonempty (Tests f U) := by
  classical
  obtain ⟨F, w, hw, hsub⟩ := TbeOp3534.exists_finset_of_isOpen ho hf
  choose i t he using fun x : F ↦ point_exists c x.val
  choose B hm hb using fun x : F ↦ basic_subset (hw _ x.property).1 (hw _ x.property).2
  have hmem (x : F) : f.val (point c (i x) (t x)) ∈ (B x).val := by
    rw [he]
    exact hm x
  choose u hu using fun j ↦ scalar_tests _ (f.property.comp (point_continuous c j))
    (Finset.univ.image t)
  have aux (x : F) : f.val (point c (i x) ((u (i x)).val (t x))) ∈ (B x).val := by
    have eq := hu (i x) (t x) (Finset.mem_image_of_mem t (Finset.mem_univ x))
    dsimp only [Function.comp_apply] at eq
    rw [eq]
    exact hmem x
  choose S V hV hY using fun x ↦ cylinder f (B x) _ (aux x)
  let s := (Finset.univ.image i) ∪ Finset.univ.biUnion S
  refine ⟨⟨F, i, t, B, hmem, ?_, u, s, ?_, V, hV, ?_⟩⟩
  · intro g hg
    refine hsub g fun x hx ↦ hb ⟨x, hx⟩ ?_
    simpa only [he] using hg ⟨x, hx⟩
  · exact fun x ↦ Finset.mem_union_left _ (Finset.mem_image_of_mem i (Finset.mem_univ x))
  · intro x y hy
    exact hY x y fun j hj ↦ hy j
      (Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨x, Finset.mem_univ _, hj⟩))

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0442
