/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle053

/-!
# Open sublevels and a closed relation on binary sequences

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MichaelScale

open ScaleSets

/-- The number of points in the support up to and including the cutoff. -/
def hits (x : ℕ → Bool) (k : ℕ) :=
  ((Finset.range (k + 1)).filter fun i ↦ x i = true).card

/-- A bound on the increasing enumeration of the true coordinates. -/
def Within (g : ℕ → ℕ) (x : ℕ → Bool) : Prop :=
  ∀ n k, g n ≤ k → n < hits x k

/-- Every required initial segment is present when the enumeration is bounded. -/
theorem within_rangeCode {f g : ℕ → ℕ} (hf : StrictMono f) (hg : ∀ n, f n ≤ g n) :
    Within g (rangeCode f) := by
  intro n k h
  have hs : (Finset.range (n + 1)).image f ⊆
      (Finset.range (k + 1)).filter (fun i ↦ rangeCode f i = true) := by
    intro i hi
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hi
    have he : f j ≤ k :=
      (hf.monotone (Nat.le_of_lt_succ (Finset.mem_range.mp hj))).trans ((hg n).trans h)
    refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le he), ?_⟩
    change f j ∈ support (rangeCode f)
    rw [support_rangeCode]
    exact mem_range_self _
  have hc := Finset.card_le_card hs
  rw [Finset.card_image_of_injective _ hf.injective, Finset.card_range] at hc
  exact hc

/-- No finite set can meet the enumeration requirements. -/
theorem Within.infinite {g : ℕ → ℕ} {x : ℕ → Bool} (h : Within g x) :
    x ∉ finiteSupport := by
  rw [finiteSupport_eq_iUnion_supportBound]
  intro hi
  obtain ⟨n, hn⟩ := mem_iUnion.mp hi
  apply (h n (g n) le_rfl).not_ge
  exact hn _ (fun _ hi ↦ (Finset.mem_filter.mp hi).2)

/-- The number of hits is locally constant. -/
theorem continuous_hits (k : ℕ) : Continuous (fun x ↦ hits x k) := by
  rw [continuous_iff_continuousAt]
  intro x
  have he : ∀ᶠ y in 𝓝 x, ∀ i ∈ Finset.range (k + 1), y i = x i := by
    apply (Finset.eventually_all _).mpr
    intro i _
    have hc : ContinuousAt (fun y : ℕ → Bool ↦ y i) x := (continuous_apply i).continuousAt
    exact hc ((isOpen_discrete ({x i} : Set Bool)).mem_nhds rfl)
  refine (continuousAt_const (y := hits x k)).congr ?_
  filter_upwards [he] with y hy
  exact congrArg Finset.card (Finset.filter_congr fun i hi ↦ by rw [hy i hi])

/-- Comparing the enumeration against a map with open sublevels is a closed condition. -/
theorem closed_within {X : Type*} [TopologicalSpace X] {f : X → ℕ → ℕ}
    (hf : ∀ n k, IsOpen {x | f x n ≤ k}) {p : X → ℕ → Bool} (hp : Continuous p) :
    IsClosed {x | Within (f x) (p x)} := by
  have he : {x | Within (f x) (p x)} =
      ⋂ n, ⋂ k, ({x | f x n ≤ k} ∩ {x | hits (p x) k ≤ n})ᶜ := by
    ext x
    simp only [mem_ofPred_eq, Within, mem_iInter, mem_compl_iff, mem_inter_iff, not_and,
      not_le]
  rw [he]
  exact isClosed_iInter fun n ↦ isClosed_iInter fun k ↦
    ((hf n k).inter ((isOpen_discrete (Set.Iic n)).preimage
      ((continuous_hits k).comp hp))).isClosed_compl

end TopologyByExample.MichaelScale
