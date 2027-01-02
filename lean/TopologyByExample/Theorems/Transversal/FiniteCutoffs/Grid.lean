/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.FiniteCutoffs.Space
public import TopologyByExample.Theorems.Transversal.Grid.Models
import TopologyByExample.Theorems.Transversal.Coordinates
import all TopologyByExample.Theorems.Transversal.Paths.Fibres
import all TopologyByExample.Theorems.Transversal.Paths.Basic
import all TopologyByExample.Theorems.Transversal.Grid.Tests
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The first failing power

Use every tag once along a common diagonal. At each ordinary
colour one coordinate excludes the path, and at each scale colour
the height must be bounded. A partial transversal can follow a
single path of a suitable scale colour.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.FiniteCutoffs

open Paths

namespace Model

variable {k : ℕ} (M : Model k)

/-- Select an infinite restriction of any graph, using a height bound
exceeding the largest chosen height at infinitely many levels. -/
private theorem selection (m : Word → ℕ) :
    ∃ A : Set D, (∀ j, M.Good (M.tag j '' A)) ∧ {p | (p, m p) ∈ A}.Infinite := by
  have level (n : ℕ) : ∃ k, ∀ q : Fin n → Bool, m ⟨n, q⟩ ≤ k := by
    obtain ⟨k, hk⟩ := (finite_range fun q : Fin n → Bool ↦ m ⟨n, q⟩).bddAbove
    exact ⟨k, fun q ↦ hk (mem_range_self q)⟩
  choose g hg using level
  obtain ⟨i, hi⟩ := Paths.escape M.scale (fun p ↦ g p.1)
  obtain ⟨z, hz, -⟩ := M.rich.extension (.inr i) origin.1
  let S := {n | g n ≤ M.f i n}
  let a (n) : D := (word z n, m (word z n))
  refine ⟨a '' S, fun j w ↦ ?_, ?_⟩
  · by_cases h : w = z
    · subst w
      rw [M.accept_scale hz]
      refine ⟨0, ?_⟩
      rintro _ ⟨_, ⟨n, hn, rfl⟩, rfl⟩ _
      exact (hg n _).trans hn
    obtain ⟨l, hl⟩ := cone_disjoint h
    refine ⟨l, ?_⟩
    rintro _ ⟨_, ⟨n, -, rfl⟩, rfl⟩ hw
    exact (disjoint_left.mp hl hw (word_mem z l n _ hw.1)).elim
  have hin : Injective (word z) := fun _ _ h ↦ congrArg Sigma.fst h
  refine ((show S.Infinite from hi).image hin.injOn).mono ?_
  rintro _ ⟨n, hn, rfl⟩
  exact ⟨n, hn, rfl⟩

/-- Compactness finds a path where the convergence conditions on
all the tagged copies preclude an infinite fibre. -/
private theorem finite_sections (A : Set D) (ha : ∀ j, M.Good (M.tag j '' A)) :
    {p | (Grid.sectionAt A p).Infinite}.Finite := by
  by_contra h
  choose p hp hl using Paths.long_words
    (show {p | (Grid.sectionAt A p).Infinite}.Infinite from h)
  obtain ⟨z, φ, hφ, ht⟩ := CompactSpace.tendsto_subseq (Paths.extend ∘ p)
  have ex (l) : ∃ q, (Grid.sectionAt A q).Infinite ∧ ∀ m, (q, m) ∈ cone z l := by
    have hs := (PiNat.isOpen_cylinder (fun _ ↦ Bool) z l).eventually_mem
      (PiNat.self_mem_cylinder z _)
    obtain ⟨n, hn, hln⟩ := ((ht.eventually hs).and (eventually_ge_atTop l)).exists
    exact ⟨p (φ n), hp _, fun _ ↦ ⟨(hln.trans (hφ.id_le n)).trans (hl _),
      PiNat.mem_cylinder_iff.mp hn⟩⟩
  cases hc : M.colour z with
  | inl j =>
    obtain ⟨l, hh⟩ := ha j z
    rw [M.accept_tag hc] at hh
    obtain ⟨q, hq, hm⟩ := ex l
    obtain ⟨m, ho⟩ := hq.nonempty
    exact hh _ (mem_image_of_mem _ ho) (hm m) rfl
  | inr i =>
    obtain ⟨l, hh⟩ := ha M.firstTag z
    rw [M.accept_scale hc] at hh
    obtain ⟨q, hq, hm⟩ := ex l
    exact hq ((finite_Iic (M.f i q.1)).subset fun m ho ↦ hh _ (mem_image_of_mem _ ho) (hm m))

/-- The fibres over all words in the fully tagged diagonal violate
the partial dichotomy at the constant apex tuple. -/
theorem not_partial_at : ¬PartialAt (fun _ : Fin k ↦ M.apex) := by
  let p (d : D) (j : Fin k) := M.tag j d
  have hp : Injective p := fun _ _ h ↦ M.tag_injective _ (congrFun h M.firstTag)
  have : Infinite Word := Infinite.of_injective (word (fun _ ↦ false))
    (fun _ _ h ↦ congrArg Sigma.fst h)
  obtain ⟨r⟩ : Nonempty (ℕ ≃ Word) := nonempty_equiv_of_countable
  apply Grid.Models.not_partial_of_test (P := fun A ↦ ∀ j, M.Good (M.tag j '' A)) r hp
  · intro A
    exact (converges_coordinates _ M.tag_injective A).trans
      (forall_congr' fun _ ↦ M.converges_iff)
  · intro w j
    have he : range (Prod.mk w : ℕ → D) = fibre w := by
      ext d
      exact ⟨by rintro ⟨m, rfl⟩; exact rfl, fun h ↦ ⟨d.2, Prod.ext (Eq.symm h) rfl⟩⟩
    rw [he]
    exact M.good_fibre j w
  · exact M.selection
  exact M.finite_sections

/-- One tag already prevents an infinite partial hit along the
successive prefixes of a path bearing that tag. -/
theorem not_four : ¬Space .four M.X := by
  intro h
  let j := M.firstTag
  obtain ⟨z, hz, -⟩ := M.rich.extension (.inl j) origin.1
  let s (n) := M.tag j '' fibre (word z n)
  obtain ⟨A, -, -, -, ha, hh⟩ := h.out M.apex s (fun n ↦ ⟨to_countable _,
    (fibre_infinite _).image (M.tag_injective j).injOn,
    M.converges_iff.mpr (M.good_fibre _ _)⟩) (by simp)
  obtain ⟨l, hl⟩ := M.converges_iff.mp ha z
  rw [M.accept_tag hz] at hl
  obtain ⟨n, hy, hn⟩ := (show {n | (s n ∩ A).Nonempty}.Infinite from hh).exists_gt l
  obtain ⟨_, ⟨⟨q, m⟩, he : q = word z n, rfl⟩, hx⟩ := hy
  subst q
  exact hl _ hx (word_mem z l n m hn.le) rfl

end Model

end TopologyByExample.Alpha.Transversal.FiniteCutoffs
