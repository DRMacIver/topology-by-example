/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCompactness.Tower

/-!
# Lifting open sets to the tower space

Send natural points to singleton sequence terms and ordinal points to whole layers.
The upper inverse image of an open set is open. Countable compactness is enough since
a given ordinal has only countably many predecessors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactHausdorff.FreeTower

open GammaNSpace

variable {X : Type*} [TopologicalSpace X] {B : Blocks X} {d : ℕ → X}
    {A : OmegaOne → Set ℕ}

private theorem layer_bound [CountablyCompactSpace X] {α : OmegaOne} {U : Set X}
    (hu : IsOpen U) (h : B.layer α ⊆ U) :
    B.initial α ⊆ U ∨ ∃ β < α, B.initial α ∩ B.tail β ⊆ U := by
  let K := B.initial α \ U
  have hk : IsCountablyCompact K := (isClosed_closure.sdiff hu).isCountablyCompact
  have hcov : K ⊆ ⋃ β ∈ Iio α, (B.tail β)ᶜ := by
    intro y hy
    by_contra hn
    refine hy.2 (h ⟨hy.1, mem_iInter₂.mpr fun β hb ↦ ?_⟩)
    exact Classical.byContradiction fun he ↦ hn (mem_iUnion₂.mpr ⟨β, hb, he⟩)
  obtain ⟨t, ht, hf, htc⟩ := hk.elim_finite_subcover_image (OmegaOne.countable_Iio α)
    (fun _ _ ↦ isClosed_closure.isOpen_compl) hcov
  by_cases he : t.Nonempty
  · obtain ⟨β, hβ, hmax⟩ := hf.exists_maximalFor id t he
    refine Or.inr ⟨β, ht hβ, fun y hy ↦ ?_⟩
    by_contra hn
    obtain ⟨γ, hγ, hny⟩ := mem_iUnion₂.mp (htc ⟨hy.1, hn⟩)
    exact hny (B.anti (show γ ≤ β from le_of_not_gt fun h ↦
      h.not_ge (hmax hγ h.le)) hy.2)
  refine Or.inl fun y hy ↦ ?_
  by_contra hn
  obtain ⟨γ, hγ, _⟩ := mem_iUnion₂.mp (htc ⟨hy, hn⟩)
  exact he ⟨γ, hγ⟩

/-- The upper inverse image of a subset along the map with layers as values. -/
def liftOpen (B : Blocks X) (d : ℕ → X) (A : OmegaOne → Set ℕ) (U : Set X) :
    Set (GammaN A) :=
  {x | match x with
    | Sum.inl n => d n ∈ U
    | Sum.inr α => B.layer α ⊆ U}

/-- Disjoint sets have disjoint upper inverse images since the layers are nonempty. -/
theorem liftOpen_disjoint {U V : Set X} (h : Disjoint U V) :
    Disjoint (liftOpen B d A U) (liftOpen B d A V) := by
  rw [disjoint_left]
  intro x hx hy
  cases x with
  | nat n => exact disjoint_left.mp h (show d n ∈ U from hx) hy
  | idx α =>
    have hp := B.range_subset_layer α (mem_range_self 0)
    exact disjoint_left.mp h (hx hp) (hy hp)

private theorem find_cut [CountablyCompactSpace X] (ha : Tower B d A)
    {U : Set X} (hu : IsOpen U) {α : OmegaOne} (h : B.layer α ⊆ U) :
    ∃ g : WithBot OmegaOne, g < α ∧ clusterSet d (A α \ lowA A g) ⊆ U ∧
      ∀ γ : OmegaOne, g < γ → γ ≤ α → B.layer γ ⊆ U := by
  rcases layer_bound hu h with h | ⟨β, hb, h⟩
  · exact ⟨⊥, WithBot.bot_lt_coe _, (clusterSet_mono d sdiff_subset).trans
      ((ha.initial α).trans h), fun _ _ he ↦
        inter_subset_left.trans ((B.mono he).trans h)⟩
  refine ⟨β, WithBot.coe_lt_coe.mpr hb, fun _ hy ↦ h ⟨ha.initial α
    (clusterSet_mono d sdiff_subset hy), (ha.growth β α hb).tail hy⟩, ?_⟩
  exact fun _ hg he _ hy ↦ h ⟨B.mono he hy.1, mem_iInter₂.mp hy.2 β
    (WithBot.coe_lt_coe.mp hg)⟩

/-- Open sets lift to open sets. -/
theorem isOpen_liftOpen [CountablyCompactSpace X] (ha : Tower B d A)
    {U : Set X} (hu : IsOpen U) : IsOpen (liftOpen B d A U) := by
  classical
  rw [isOpen_iff_mem_nhds]
  intro x hx
  cases x with
  | nat n =>
    exact mem_of_superset ((isOpen_singleton_nat ha.increasing n).mem_nhds rfl)
      (singleton_subset_iff.mpr hx)
  | idx α =>
    obtain ⟨g, hg, hc, hγ⟩ := find_cut ha hu (α := α) hx
    have hf := finite_outside d hu hc
    refine (hasBasis_nhds_idx ha.increasing α).mem_iff.mpr ⟨(g, hf.toFinset), hg, ?_⟩
    intro y hy
    cases y with
    | nat n =>
      obtain ⟨hn, hn', hn''⟩ := nat_mem_basic.mp hy
      exact show d n ∈ U from Classical.byContradiction fun he ↦
        hn'' (hf.mem_toFinset.mpr ⟨⟨hn, hn'⟩, he⟩)
    | idx γ =>
      obtain ⟨h₁, h₂⟩ := idx_mem_basic.mp hy
      exact hγ γ h₁ h₂

end TopologyByExample.CompactHausdorff.FreeTower
