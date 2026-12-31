/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartGood.Stability

/-!
# Closure under finite histories along a long order

A history made of moves below a given point can prescribe a new
threshold. When there are only countably many moves of bounded
rank, a closed cofinal set of cuts is closed under all such
prescriptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartWGroup

open Order

variable {L : Type*} [ConditionallyCompleteLinearOrder L] [TopologicalSpace L]
  [OrderTopology L] [NoMaxOrder L]
  (bound : ∀ S : Set L, S.Countable → BddAbove S)

include bound

/-- A closed cofinal set of cuts below which all prescribed finite
history bounds remain strictly below the cut. -/
theorem closed_cofinal_bounds {M : Type*} (rank : M → L)
    (small : ∀ b, {z | rank z < b}.Countable)
    (f : (n : ℕ) → (Fin n → M) → L) :
    ∃ C : Set L, IsClosed C ∧ IsCofinal C ∧ ∀ c ∈ C, ∀ n h,
      (∀ i, rank (h i) < c) → f n h < c := by
  choose g hg using fun n h ↦ exists_gt (f n h)
  let C := ⋂ n, ⋂ h : Fin n → M, (⋂ i, Ioi (rank (h i)))ᶜ ∪ Ici (g n h)
  have hc : IsClosed C := isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
    (isOpen_iInter_of_finite fun _ ↦ isOpen_Ioi).isClosed_compl.union isClosed_Ici
  refine ⟨C, hc, ?_, fun c h n t ht ↦ (hg n t).trans_le
    ((mem_iInter₂.mp h n t).resolve_left fun hn ↦ hn (mem_iInter.mpr ht))⟩
  have step (b : L) :
      ∃ d ≥ b, ∀ n h, (∀ i, rank (h i) < b) → g n h ≤ d := by
    let A := {z | rank z < b}
    have : Countable A := (small b).to_subtype
    let F (z : Σ n, Fin n → A) := g z.1 (Subtype.val ∘ z.2)
    obtain ⟨d, hd⟩ := bound _ ((countable_range F).insert b)
    refine ⟨d, hd (.inl rfl), fun n h hh ↦ ?_⟩
    exact hd (.inr ⟨⟨n, fun i ↦ ⟨h i, hh i⟩⟩, rfl⟩)
  choose next hn hm using step
  intro b
  let u : ℕ → L := Nat.rec b fun _ ↦ next
  have hu : Monotone u := monotone_nat_of_le_succ fun n ↦ hn (u n)
  have hs := isLUB_ciSup (bound _ (countable_range u))
  have ht := tendsto_atTop_ciSup hu (bound _ (countable_range u))
  refine ⟨_, ?_, hs.1 (mem_range_self 0)⟩
  refine mem_iInter₂.mpr fun n h ↦ ?_
  by_cases hp : (⨆ j, u j) ∈ ⋂ i, Ioi (rank (h i))
  · have ho : IsOpen (⋂ i, Ioi (rank (h i))) :=
      isOpen_iInter_of_finite fun _ ↦ isOpen_Ioi
    obtain ⟨m, hm'⟩ := (ht.eventually (ho.mem_nhds hp)).exists
    exact Or.inr ((hm (u m) n h (mem_iInter.mp hm')).trans (hs.1 (mem_range_self (m + 1))))
  exact Or.inl hp

end TopologyByExample.ChartWGroup
