/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Projection
public import TopologyByExample.Theorems.AlphaTiming.Transfer
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# One disjoint array with three identical row ideals

The projection bound makes each hit set small. On every small set of
indices the union of the corresponding fibres is allowed, so a single
converging set can keep almost all of every such fibre. These bounds
identify all three ideals at once.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TallIdeal Cardinal

namespace TopologyByExample.Alpha.Timing

open TopologyByExample.Alpha.Matrix PowerMatrices CardinalCharacteristics Choice

variable {I : Set (Set ℕ)} {J : Set ℕ → Set (Set ℕ)}

/-- A single disjoint array has exactly I as its row ideal for each
of cofinite, infinite and nonempty intersection. -/
def Joint {X : Type*} [TopologicalSpace X] (x : X) (I : Set (Set ℕ)) : Prop :=
  ∃ s, Rows x s ∧ Pairwise (Disjoint on s) ∧ ∀ q, rowIdeal q x s = I

/-- The common row ideal itself witnesses failure of its positive
timing rule. -/
theorem Joint.failure {X : Type*} [TopologicalSpace X] {x : X} (h : Joint x I) :
    ¬ Static x (· ∉ I) := by
  obtain ⟨s, hs, -, he⟩ := h
  intro ht
  obtain ⟨H, hm, hn⟩ := hits ht hs
  exact hn (he .hit ▸ hm)

namespace Projection

variable {m : Data}

private theorem joint (hi : Law I) (hj : ∀ b, Law (J b)) (hn : ∀ b, ¬ Below I (J b))
    (hp : m.plan = plan hi hj hn) (hm : Amalgamates m) : Joint (corner m) I := by
  have lo : I ⊆ rowIdeal .cofinite (corner m) row := by
    intro H hh
    apply hm.fibres
    rw [hp]
    exact hi.lower (image_preimage_subset _ _) hh
  have up : rowIdeal .hit (corner m) row ⊆ I := by
    rintro H ⟨A, ha, ht⟩
    have he := m.bound _ ((converges_iff _ _).mp ha)
    rw [hp] at he
    apply hi.lower _ he
    intro i hi
    obtain ⟨z, hz, hm⟩ := ht i hi
    exact ⟨z, hm, hz⟩
  have h₁ := rowIdeal.cofinite_subset (rows m)
  have h₂ := rowIdeal.infinite_subset (x := corner m) (s := row)
  refine ⟨row, rows m, disjoint_rows, fun q ↦ ?_⟩
  cases q with
  | cofinite => exact Subset.antisymm (h₁.trans (h₂.trans up)) lo
  | infinite => exact Subset.antisymm (h₂.trans up) (lo.trans h₁)
  | hit => exact Subset.antisymm up (lo.trans (h₁.trans h₂))

private def marker (b : Set ℕ) : Set D :=
  {z | z.1 = 0 ∧ ∀ i, z.2 = 2 * i → i ∈ b}

private def tagged (b : Set ℕ) (s : ℕ → Set D) : ℕ → Set D
  | 0 => marker b
  | n + 1 => s n

private theorem tag_tagged (b : Set ℕ) (s : ℕ → Set D) : tag (tagged b s) = b := by
  ext i
  simp [tag, tagged, marker]

private theorem tagged_rows (b : Set ℕ) {s : ℕ → Set D} (hs : Rows (corner m) s) :
    Rows (corner m) (tagged b s) := by
  rintro (_ | n)
  · refine ⟨to_countable _, ?_, (rows m 0).2.2.subset fun _ h ↦ h.1⟩
    let u (n : ℕ) : D := (0, 2 * n + 1)
    have hu : Injective u := fun _ _ h ↦ by
      have he := congrArg Prod.snd h
      dsimp [u] at he
      omega
    apply (infinite_range_of_injective hu).mono
    rintro _ ⟨n, rfl⟩
    exact ⟨rfl, fun i h ↦ by dsimp [u] at h; omega⟩
  exact hs n

/-- Realize I as all three ideals while meeting each timing rule
specified by J at every point. -/
theorem represent (h : pseudoIntersectionNumber = 𝔠) (hi : Law I) (hj : ∀ b, Law (J b))
    (hn : ∀ b, ¬ Below I (J b)) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Model x ∧ Joint x I ∧
      ∀ b, ∀ y : X, Static y (· ∉ J b) := by
  obtain ⟨m, hp, hm, hr⟩ := realize h (plan hi hj hn) rfl _ (feasible hi hj hn)
  refine ⟨PowerMatrices.Point m, inferInstance, corner m, model m, joint hi hj hn hp hm,
    fun b ↦ ((model m).static_iff (hj b)).mpr ?_⟩
  refine (Choice.static_iff (hj b).proper).mpr fun s hs _ ↦ ?_
  obtain ⟨A, ha, H, hh, ht⟩ := hr _ (tagged_rows b hs)
  exact ⟨H, ⟨A, ha, ht⟩, (tag_tagged b s) ▸ hh⟩

end Projection

end TopologyByExample.Alpha.Timing
