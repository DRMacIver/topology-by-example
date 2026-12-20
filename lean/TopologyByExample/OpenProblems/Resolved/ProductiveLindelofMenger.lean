/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProductiveLindelofProjection
public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Resolved.SelectionAndReals
import TopologyByExample.ForbiddenTriples.GamesMenger
import TopologyByExample.Theorems.MillerProductHeight
import Mathlib.Topology.Instances.ENat

/-!
# Productively Lindelöf spaces are Menger under CH

Take the first indices witnessing membership in a sequence of increasing covers.
Their coordinatewise lower bounds form a closed relation in the product with the
countable power of the compactified natural numbers. Under CH the projection is
σ-compact, so we can bound each compact piece in its own coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ProductiveLindelofProjection

open QagtPartQ1 CoverGames

private theorem menger {X : Type} [TopologicalSpace X] (hch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (hp : IsProductivelyLindelof X) : Wins .point .fin .sequence X := by
  classical
  have := lindelof hp
  apply SelectionPrinciples.Miller.menger_of_increasing
  intro U ho hmono hcov
  let h (x : X) (n : ℕ) := Nat.find (hcov n x)
  let R := {p : X × (ℕ → ℕ∞) | ∀ n, p.2 n ≤ (h p.1 n : ℕ∞)}
  have hr : IsClosed R := by
    rw [← isOpen_compl_iff]
    apply isOpen_iff_forall_mem_open.mpr
    rintro ⟨x, y⟩ hn
    change ¬ ∀ n, y n ≤ (h x n : ℕ∞) at hn
    obtain ⟨n, hl⟩ := not_forall.mp hn
    refine ⟨U n (h x n) ×ˢ {y' : ℕ → ℕ∞ | (h x n : ℕ∞) < y' n}, ?_,
      (ho n _).prod (isOpen_lt continuous_const (continuous_apply n)),
      Nat.find_spec (hcov n x), lt_of_not_ge hl⟩
    rintro ⟨u, v⟩ ⟨hu, hv⟩ hR
    have hle : h u n ≤ h x n := Nat.find_min' (hcov n u) hu
    exact (not_le_of_gt hv) ((hR n).trans (by exact_mod_cast hle))
  obtain ⟨F, hcompact, hcover⟩ := projection hch hp hr
  have hb (n : ℕ) : ∃ m : ℕ, ∀ y ∈ F n, y n ≤ (m : ℕ∞) := by
    rcases (F n).eq_empty_or_nonempty with he | hn
    · exact ⟨0, by simp [he]⟩
    obtain ⟨y, hy, hm⟩ :=
      (hcompact n).exists_isMaxOn hn (continuous_apply n).continuousOn
    have hh : y ∈ Prod.snd '' R := by
      rw [← hcover]
      exact mem_iUnion.mpr ⟨n, hy⟩
    obtain ⟨⟨x, z⟩, hx, rfl⟩ := hh
    exact ⟨h x n, fun w hw ↦ (hm hw).trans (hx n)⟩
  choose g hg using hb
  refine ⟨g, fun x ↦ ?_⟩
  let y : ℕ → ℕ∞ := fun n ↦ h x n
  have hy : y ∈ Prod.snd '' R := ⟨(x, y), fun _ ↦ le_rfl, rfl⟩
  rw [← hcover] at hy
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  have he : h x n ≤ g n := by simpa [y] using hg n y hn
  exact ⟨n, hmono n he (Nat.find_spec (hcov n x))⟩

/-- Under CH, every productively Lindelöf regular T₁ space is Menger. -/
public theorem op0815 (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    RecentProgress3Part2.TallProductivelyLindelofRegularIsMenger := by
  intro X t hr ht hp
  exact Solutions.TbeOp0145.isMengerSpace_iff_wins.mpr
    (menger hch ⟨hr, ht, fun Y _ _ _ hl ↦ hp Y hl⟩)

/-- Under CH, every productively Lindelöf regular T₁ space is a D-space. -/
public theorem op0544 (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    TallProductivelyLindelofIsDSpace := by
  intro X t hp
  exact Classical.byContradiction (ForbiddenTriples.k6_1 X hp.2.1 (menger hch hp))

end TopologyByExample.OpenProblems.Resolved.ProductiveLindelofProjection
