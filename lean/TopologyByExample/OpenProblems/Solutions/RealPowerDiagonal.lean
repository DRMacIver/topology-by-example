/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.RealPowerBasis
public import TopologyByExample.Theorems.NovakRecursion
public import Mathlib.SetTheory.Cardinal.Pigeonhole

/-!
# A diagonal obstruction for continuous images in an uncountable real power

In a first-countable space, each point has a neighbourhood on which uncountably many
coordinates of a continuous map are bounded above. In a countable family of spaces of
weight at most ℵ₁, we can assign a distinct such coordinate to each basic neighbourhood
of this kind. A function exceeding the assigned bounds misses all the images.

The choice of distinct coordinates adapts the indexing argument from
`TbeOp2572.exists_injective_mem`, written by Claude under the direction of Lucas Wiman.

Codex (OpenAI's AI model) wrote the present formalization under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section
open Set Cardinal Function Filter Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.RealPowerDiagonal

/-- Coordinates on which the values of `f` on `U` have an upper bound. -/
def boundedCoords {I X : Type} (f : X → I → ℝ) (U : Set X) : Set I :=
  {i | ∃ b : ℝ, ∀ x ∈ U, f x i < b}

/-- A countable collection of neighbourhoods that bounds each coordinate somewhere contains
a neighbourhood with uncountably many bounded coordinates. -/
theorem local_of_sequence {I X : Type} (hI : #I = ℵ₁) (f : X → I → ℝ) (U : ℕ → Set X)
    (hcoord : ∀ i, ∃ n, i ∈ boundedCoords f (U n)) :
    ∃ k, ℵ₁ ≤ #(boundedCoords f (U k)) := by
  choose n hn using hcoord
  obtain ⟨k, hk⟩ := infinite_pigeonhole_card_lt n (by rw [mk_nat, hI]; simp)
    (by rw [hI]; exact aleph0_lt_aleph_one.le)
  refine ⟨k, aleph_one_le_iff.mpr (?_ : ℵ₀ < _)⟩
  rw [mk_nat] at hk
  exact hk.trans_le (mk_le_mk_of_subset fun i hi ↦ (show n i = k from hi) ▸ hn i)

/-- If the image of each piece is bounded on uncountably many coordinates and the
pieces cover the domains, assign distinct coordinates to the pieces and miss all images. -/
theorem misses_of_local {I : Type} (hI : #I = ℵ₁) (X : ℕ → Type)
    (B : ∀ n, Set (Set (X n))) (hcard : ∀ n, #(B n) ≤ ℵ₁)
    (f : ∀ n, X n → I → ℝ)
    (hloc : ∀ n x, ∃ U ∈ B n, x ∈ U ∧ ℵ₁ ≤ #(boundedCoords (f n) U)) :
    ∃ g : I → ℝ, ∀ n x, f n x ≠ g := by
  classical
  let R := (n : ℕ) × {U : B n // ℵ₁ ≤ #(boundedCoords (f n) U.val)}
  have hr : #R ≤ ℵ₁ := by
    calc
      #R = Cardinal.sum _ := mk_sigma _
      _ ≤ Cardinal.sum (fun _ : ℕ ↦ (ℵ₁ : Cardinal.{0})) :=
        sum_le_sum _ _ fun n ↦ (mk_le_of_injective Subtype.val_injective).trans (hcard n)
      _ = ℵ₁ := by simp [sum_const]
  let opts (r : R) := boundedCoords (f r.1) r.2.val.val
  obtain ⟨e⟩ : Nonempty (R ↪ NovakRecursion.Index ℵ₁) := by
    rw [← Cardinal.le_def, mk_ord_toType]
    exact hr
  let C : NovakRecursion.Index ℵ₁ → Set I := fun a ↦
    if h : ∃ r, e r = a then opts h.choose else univ
  have he (r : R) : C (e r) = opts r := by
    have h : ∃ s, e s = e r := ⟨r, rfl⟩
    simp only [C, dite_eq_left h, e.injective h.choose_spec]
  have hc a : ℵ₁ ≤ #(C a) := by
    by_cases h : ∃ r, e r = a
    · rw [← h.choose_spec, he]
      exact h.choose.2.property
    · simp [C, h, hI]
  let j := NovakRecursion.points ℵ₁ aleph0_lt_aleph_one.le id C hc ∘ e
  have hj : Injective j := (NovakRecursion.points_injective _ _ _ _ _).comp e.injective
  have hbound (r : R) : j r ∈ opts r := he r ▸
    (NovakRecursion.points_spec ℵ₁ aleph0_lt_aleph_one.le id C hc (e r)).1
  choose b hb using hbound
  refine ⟨Function.extend j b 0, ?_⟩
  intro n x h
  obtain ⟨U, hU, hx, hlarge⟩ := hloc n x
  let r : R := ⟨n, ⟨⟨U, hU⟩, hlarge⟩⟩
  have hlt := hb r x hx
  change f n x (j r) < b r at hlt
  rw [h, hj.extend_apply] at hlt
  exact hlt.false

/-- Continuous maps from a countable family of first-countable spaces of weight at most
ℵ₁ cannot jointly cover the product of ℵ₁ real lines. -/
theorem misses_point {I : Type} (hI : #I = ℵ₁) (X : ℕ → Type)
    [∀ n, TopologicalSpace (X n)] [∀ n, FirstCountableTopology (X n)]
    (small : ∀ n, ∃ B : Set (Set (X n)), IsTopologicalBasis B ∧ #B ≤ ℵ₁)
    (f : ∀ n, X n → I → ℝ) (hf : ∀ n, Continuous (f n)) :
    ∃ g : I → ℝ, ∀ n x, f n x ≠ g := by
  choose B hB hcard using small
  apply misses_of_local hI X B hcard f
  intro n x
  obtain ⟨s, hs⟩ := (𝓝 x).exists_antitone_basis
  choose U hUB hxU hUs using fun k ↦ (hB n).mem_nhds_iff.mp (hs.mem k)
  have hcoord (i : I) : ∃ k, i ∈ boundedCoords (f n) (U k) := by
    have ho := isOpen_lt ((continuous_apply i).comp (hf n)) (continuous_const (y := f n x i + 1))
    have hx : f n x i < f n x i + 1 := by linarith
    obtain ⟨k, -, hk⟩ := hs.toHasBasis.mem_iff.mp (ho.mem_nhds hx)
    exact ⟨k, _, fun y hy ↦ hk (hUs k hy)⟩
  obtain ⟨k, hk⟩ := local_of_sequence hI (f n) U hcoord
  exact ⟨U k, hUB k, hxU k, hk⟩

end TopologyByExample.OpenProblems.Solutions.RealPowerDiagonal
