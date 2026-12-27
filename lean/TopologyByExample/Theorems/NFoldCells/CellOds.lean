/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NFoldCells.Cube

/-!
# Cells in finite-component hyperspaces

An m-cell of nonempty closed subsets with at most n components yields
pairwise disjoint subcontinua, at most n of them, supporting od sizes
with total m. We need only compact Hausdorffness of the underlying space.

The metric case is due to Illanes and Martínez-de-la-Vega, *Cells in
n-fold hyperspaces*, Colloq. Math. 152 (2018), 45–53. Here we use the
essentiality of the opposite faces directly, together with ideas from
Illanes, *Cells and cubes in hyperspaces*, Fund. Math. 130 (1988), 57–65.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.NFoldCells

variable {X : Type*} [TopologicalSpace X] {n m k : ℕ}

/-- A family of at most n disjoint subcontinua with od sizes adding to m.
Each size is witnessed by distinct components of the complement of a core. -/
def DisjointOds (X : Type*) [TopologicalSpace X] (n m : ℕ) : Prop :=
  ∃ (k : ℕ) (B : Fin k → Set X) (r : Fin k → ℕ), k ≤ n ∧
    Pairwise (fun i j ↦ Disjoint (B i) (B j)) ∧
    Nonempty (Fin m ≃ Σ i : Fin k, Fin (r i)) ∧
    ∀ i, IsCompact (B i) ∧ IsConnected (B i) ∧
      ∃ (A : Set X) (c : Fin (r i) → X), IsCompact A ∧ IsConnected A ∧ A ⊆ B i ∧
        (∀ j, c j ∈ B i \ A) ∧
        Pairwise (fun j₁ j₂ ↦
          connectedComponentIn (B i \ A) (c j₁) ≠ connectedComponentIn (B i \ A) (c j₂))

variable [T2Space X]

/-- Independent arms over cores in disjoint regions give the desired continua. -/
theorem disjointOds_of_hasOd {H P : Fin k → Set X} {r : Fin k → ℕ} (hk : k ≤ n)
    (hd : Pairwise fun i j ↦ Disjoint (H i) (H j)) (hr : (∑ i, r i) = m)
    (hh : ∀ i, HasOd (H i) (P i) (r i)) : DisjointOds X n m := by
  choose B hb hs using fun i ↦ (hh i).witness
  refine ⟨k, B, r, hk, fun _ _ hij ↦ (hd hij).mono (hb _) (hb _),
    Fintype.card_eq.mp ?_, hs⟩
  simp only [Fintype.card_sigma, Fintype.card_fin, hr]

/-- One od of size m suffices when n is positive. -/
theorem HasOd.single {H P : Set X} (h : HasOd H P m) (hn : 1 ≤ n) : DisjointOds X n m :=
  disjointOds_of_hasOd (H := fun _ ↦ H) (P := fun _ ↦ P) (r := fun _ ↦ m)
    hn (fun i j hij ↦ (hij (Subsingleton.elim i j)).elim) (by simp) (fun _ ↦ h)

/-- The forward implication of the cell criterion. This applies to every
continuous injective family in the Vietoris topology. -/
theorem disjointOds_of_cell [CompactSpace X] {F : Cube m → Set X}
    (hn : 1 ≤ n) (hm : 1 ≤ m) (hv : Varies F) (hi : Injective F)
    (hc : ∀ p, IsClosed (F p)) (hne : ∀ p, (F p).Nonempty)
    (hcov : ∀ p, Covered (F p) n) : DisjointOds X n m := by
  obtain ⟨k, hk, H, G, hd, hf, hcontrol, hdist⟩ := cube_families hv hi hc hne hn hcov
  by_cases h : ∃ i, HasOd (H i) ∅ m
  · obtain ⟨_, h⟩ := h
    exact h.single hn
  · obtain ⟨p, -, r, hr, ho⟩ := extract hf hdist hm (not_exists.mp h)
      m univ isClosed_univ (cube_not_thin m) H (fun _ ↦ subset_rfl) hcontrol
    exact disjointOds_of_hasOd (P := fun i ↦ G i p) hk hd hr ho

end TopologyByExample.NFoldCells
