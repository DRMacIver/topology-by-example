/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.Stationary
public import TopologyByExample.OpenProblems.Resolved.ModelTreeSides

/-!
# Collectionwise Hausdorff trees

Let `T` be a tree of height at most `ω₁` with countable levels, and let `T` be collectionwise
Hausdorff in the tree topology. Then distinct nodes on a limit level have different sets of
predecessors, the intervals `(s, t]` are closed and open, tails of branches are closed, and the
heights of the elements of an antichain form a nonstationary set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.TreeTails

variable {T : Type} [PartialOrder T] [TopologicalSpace T] {ht : T → OmegaOne}

variable (T) in
/-- The topology is the tree topology. -/
def IsTreeTopology : Prop :=
  ∀ U : Set T, IsOpen U ↔ ∀ t ∈ U, (∀ s, ¬ s < t) ∨ ∃ s < t, {x : T | s < x ∧ x ≤ t} ⊆ U

namespace IsTreeTopology

theorem isOpen_Ioc (hO : IsTreeTopology T) (s t : T) : IsOpen {x : T | s < x ∧ x ≤ t} :=
  (hO _).2 fun _ hx ↦ .inr ⟨s, hx.1, fun _ hy ↦ ⟨hy.1, hy.2.trans hx.2⟩⟩

theorem isOpen_Iic (hO : IsTreeTopology T) (t : T) : IsOpen {x : T | x ≤ t} := by
  refine (hO _).2 fun x hx ↦ ?_
  by_cases h : ∀ s, ¬ s < x
  · exact .inl h
  · push Not at h
    obtain ⟨s, hs⟩ := h
    exact .inr ⟨s, hs, fun y hy ↦ hy.2.trans hx⟩

/-- A set is closed if each point outside it which is not minimal is the top of an interval that
misses the set. -/
theorem isClosed_of (hO : IsTreeTopology T) {F : Set T}
    (h : ∀ t ∉ F, (∀ s, ¬ s < t) ∨ ∃ s < t, ∀ x, s < x → x ≤ t → x ∉ F) : IsClosed F := by
  refine ⟨(hO _).2 fun t ht ↦ (h t ht).imp id ?_⟩
  rintro ⟨s, hs, h⟩
  exact ⟨s, hs, fun x hx ↦ h x hx.1 hx.2⟩

/-- An antichain is closed. -/
theorem isClosed_antichain (hO : IsTreeTopology T) {D : Set T}
    (hD : ∀ s ∈ D, ∀ t ∈ D, ¬ s < t) : IsClosed D := by
  refine hO.isClosed_of fun t ht ↦ ?_
  by_cases h : ∃ d ∈ D, d < t
  · obtain ⟨d, hd, hdt⟩ := h
    exact .inr ⟨d, hdt, fun x hx _ hxD ↦ hD d hd x hxD hx⟩
  · push Not at h
    by_cases h' : ∀ s, ¬ s < t
    · exact .inl h'
    · push Not at h'
      obtain ⟨s, hs⟩ := h'
      refine .inr ⟨s, hs, fun x _ hxt hxD ↦ ?_⟩
      rcases hxt.eq_or_lt with rfl | hlt
      · exact ht hxD
      · exact h x hxD hlt

/-- An antichain is discrete. -/
theorem isDiscrete_antichain (hO : IsTreeTopology T) {D : Set T}
    (hD : ∀ s ∈ D, ∀ t ∈ D, ¬ s < t) : IsDiscrete D := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun t ht ↦ ⟨_, hO.isOpen_Iic t, ?_⟩
  ext x
  refine ⟨fun hx ↦ hx.1.eq_of_not_lt fun h ↦ hD x hx.2 t ht h, ?_⟩
  rintro rfl
  exact ⟨le_rfl, ht⟩

/-- Distinct nodes on a limit level have different sets of predecessors. -/
theorem eq_of_same (hO : IsTreeTopology T) (hT : IsTree ht) (hC : IsCollectionwiseHausdorff T)
    {x y : T} (h : ht x = ht y) (hne : ∃ r, r < x) (hl : ∀ r < x, ∃ z, r < z ∧ z < x)
    (hxy : ∀ r < x, r < y) : x = y := by
  by_contra hxy'
  have hD : ∀ s ∈ ({x, y} : Set T), ∀ t ∈ ({x, y} : Set T), ¬ s < t := by
    rintro s (rfl | rfl) t (rfl | rfl) hlt
    · exact lt_irrefl _ hlt
    · exact (hT.lt _ _ hlt).ne h
    · exact (hT.lt _ _ hlt).ne h.symm
    · exact lt_irrefl _ hlt
  obtain ⟨U, hU, hUd⟩ := hC _ (hO.isClosed_antichain hD) (hO.isDiscrete_antichain hD)
  have hx : x ∈ ({x, y} : Set T) := .inl rfl
  have hy : y ∈ ({x, y} : Set T) := .inr rfl
  have hd := hUd (show (⟨x, hx⟩ : ({x, y} : Set T)) ≠ ⟨y, hy⟩ from
    fun h ↦ hxy' (congrArg Subtype.val h))
  obtain ⟨r₀, hr₀⟩ := hne
  rcases (hO _).1 (hU ⟨x, hx⟩).1 x (hU ⟨x, hx⟩).2 with h1 | ⟨r, hr, h1⟩
  · exact h1 _ hr₀
  rcases (hO _).1 (hU ⟨y, hy⟩).1 y (hU ⟨y, hy⟩).2 with h2 | ⟨s, hs, h2⟩
  · exact h2 _ (hxy _ hr₀)
  -- `s` is below `x` as well
  obtain ⟨s', hs', hse⟩ := hT.exists_lt x (ht s) ((hT.lt _ _ hs).trans_eq h.symm)
  obtain rfl : s' = s := hT.eq_of_ht (hxy _ hs').le hs.le hse
  obtain ⟨m, hm, hrm, hsm⟩ : ∃ m < x, r ≤ m ∧ s' ≤ m := by
    rcases hT.lin x r s' hr hs' with h3 | h3
    · exact ⟨s', hs', h3, le_rfl⟩
    · exact ⟨r, hr, le_rfl, h3⟩
  obtain ⟨z, hmz, hz⟩ := hl m hm
  exact disjoint_left.1 hd (h1 ⟨hrm.trans_lt hmz, hz.le⟩) (h2 ⟨hsm.trans_lt hmz, (hxy z hz).le⟩)

/-- Tails are closed. -/
theorem isClosed_tail (hO : IsTreeTopology T) (hT : IsTree ht) (hC : IsCollectionwiseHausdorff T)
    {c : Set T} (hc : IsTail ht c) : IsClosed c := by
  refine hO.isClosed_of fun t htc ↦ ?_
  by_contra! h
  obtain ⟨⟨r₀, hr₀⟩, h⟩ := h
  have h' (r) (hr : r < t) : ∃ z ∈ c, r < z ∧ z < t := by
    obtain ⟨z, h1, h2, h3⟩ := h r hr
    exact ⟨z, h3, h1, h2.lt_of_ne fun he ↦ htc (he ▸ h3)⟩
  obtain ⟨u, hu, huc⟩ := hc.base
  obtain ⟨x₁, hx₁, hle⟩ := hc.unbounded (ht t)
  obtain ⟨x, hx, hxt⟩ := hT.exists_le x₁ hle
  have hxc : x ∈ c := by
    refine huc x₁ hx₁ x ?_ hx
    obtain ⟨z, hz, -, hzt⟩ := h' r₀ hr₀
    exact hT.lt_of_ht (hu _ hx₁).le hx ((hT.lt _ _ ((hu z hz).trans hzt)).trans_eq hxt.symm)
  refine htc (hO.eq_of_same hT hC hxt.symm ⟨r₀, hr₀⟩ (fun r hr ↦ ?_) (fun r hr ↦ ?_) ▸ hxc)
  · obtain ⟨z, -, hz⟩ := h' r hr
    exact ⟨z, hz⟩
  · obtain ⟨z, hz, hrz, hzt⟩ := h' r hr
    refine hrz.trans ?_
    rcases hc.chain z hz x hxc with h1 | h1
    · exact h1.lt_of_ne fun he ↦ ((hT.lt _ _ hzt).trans_eq hxt.symm).ne (congrArg ht he)
    · exact ((hT.mono h1).not_gt ((hT.lt _ _ hzt).trans_eq hxt.symm)).elim

/-- Intervals are closed. -/
theorem isClosed_Ioc (hO : IsTreeTopology T) (hT : IsTree ht) (hC : IsCollectionwiseHausdorff T)
    (s t : T) : IsClosed {x : T | s < x ∧ x ≤ t} := by
  refine hO.isClosed_of fun x hx ↦ ?_
  by_contra! h
  obtain ⟨⟨r₀, hr₀⟩, h⟩ := h
  have h' (r) (hr : r < x) : ∃ z, (s < z ∧ z ≤ t) ∧ r < z ∧ z < x := by
    obtain ⟨z, h1, h2, h3⟩ := h r hr
    exact ⟨z, h3, h1, h2.lt_of_ne fun he ↦ hx (he ▸ h3)⟩
  have hle : ht x ≤ ht t := by
    by_contra! hlt
    obtain ⟨r, hr, hrt⟩ := hT.exists_lt x _ hlt
    obtain ⟨z, h1, h2, -⟩ := h' r hr
    exact ((hT.lt _ _ h2).trans_le (hT.mono h1.2)).ne hrt
  obtain ⟨y, hy, hyx⟩ := hT.exists_le t hle
  obtain ⟨z₀, hz₀, -, hz₀x⟩ := h' r₀ hr₀
  have hxy : x = y := hO.eq_of_same hT hC hyx.symm ⟨r₀, hr₀⟩ (fun r hr ↦ by
    obtain ⟨z, -, hz⟩ := h' r hr
    exact ⟨z, hz⟩) (fun r hr ↦ by
    obtain ⟨z, hz, hrz, hzt⟩ := h' r hr
    exact hrz.trans (hT.lt_of_ht hz.2 hy ((hT.lt _ _ hzt).trans_eq hyx.symm)))
  exact hx ⟨hz₀.1.trans hz₀x, hxy ▸ hy⟩

/-- Points have arbitrarily small closed and open neighbourhoods. -/
theorem exists_clopen (hO : IsTreeTopology T) (hT : IsTree ht) (hC : IsCollectionwiseHausdorff T)
    {U : Set T} (hU : IsOpen U) {t : T} (ht' : t ∈ U) : ∃ B, IsClopen B ∧ t ∈ B ∧ B ⊆ U := by
  rcases (hO U).1 hU t ht' with h | ⟨s, hs, h⟩
  · refine ⟨{t}, ⟨hO.isClosed_antichain (by rintro _ rfl _ rfl; exact lt_irrefl _), ?_⟩, rfl,
      singleton_subset_iff.2 ht'⟩
    exact (hO _).2 (by rintro _ rfl; exact .inl h)
  · exact ⟨_, ⟨hO.isClosed_Ioc hT hC s t, hO.isOpen_Ioc s t⟩, ⟨hs, le_rfl⟩, h⟩

/-- The heights of the elements of an antichain form a nonstationary set. -/
theorem not_isStationary (hO : IsTreeTopology T) (hT : IsTree ht)
    (hC : IsCollectionwiseHausdorff T) {D : Set T} (hD : ∀ s ∈ D, ∀ t ∈ D, ¬ s < t) :
    ¬ IsStationary (ht '' D) := by
  intro hS
  obtain ⟨U, hU, hUd⟩ := hC _ (hO.isClosed_antichain hD) (hO.isDiscrete_antichain hD)
  have hS' : IsStationary (ht '' D ∩ Ioi ⊥) := fun C hCl ↦ by
    obtain ⟨α, h1, h2, h3⟩ := hS ((isClub_Ioi ⊥).inter CountableStationary.cof_ne hCl)
    exact ⟨α, ⟨h1, h2⟩, h3⟩
  have key (α : OmegaOne) : ∃ (d : T) (p : T × T), α ∈ ht '' D ∩ Ioi ⊥ → ∃ hd : d ∈ D,
      ht d = α ∧ p.1 < d ∧ ht p.2 = Order.succ (ht p.1) ∧ p.2 ∈ U ⟨d, hd⟩ := by
    by_cases hα : α ∈ ht '' D ∩ Ioi ⊥
    · obtain ⟨⟨d, hd, rfl⟩, h0⟩ := hα
      rcases (hO _).1 (hU ⟨d, hd⟩).1 d (hU ⟨d, hd⟩).2 with h | ⟨s, hs, h⟩
      · obtain ⟨s, hs, -⟩ := hT.exists_lt d ⊥ h0
        exact (h s hs).elim
      · obtain ⟨z, hz, hzs⟩ := hT.exists_le d (Order.succ_le_of_lt (hT.lt _ _ hs))
        exact ⟨d, (s, z), fun _ ↦ ⟨hd, rfl, hs, hzs,
          h ⟨hT.lt_of_ht hs.le hz ((Order.lt_succ _).trans_eq hzs.symm), hz⟩⟩⟩
    · by_cases hne : Nonempty T
      · obtain ⟨t⟩ := hne
        exact ⟨t, (t, t), fun h ↦ (hα h).elim⟩
      · obtain ⟨_, d, -⟩ := hS.nonempty
        exact (hne ⟨d⟩).elim
  choose d p hdp using key
  obtain ⟨q, hq⟩ := CountableStationary.exists_constant hS' p (fun α ↦ ht (p α).1)
    (fun α hα ↦ by
      obtain ⟨-, h1, h2, -⟩ := hdp α hα
      exact (hT.lt _ _ h2).trans_eq h1)
    (fun μ ↦ ((hT.countable μ).prod (hT.countable (Order.succ μ))).mono (by
      rintro _ ⟨α, ⟨hα, rfl⟩, rfl⟩
      obtain ⟨-, -, -, h3, -⟩ := hdp α hα
      exact ⟨rfl, h3⟩))
  obtain ⟨α, hα, hαq⟩ := hq.nonempty
  obtain ⟨β, ⟨hβ, hβq⟩, hαβ⟩ := hq (isClub_Ioi α)
  obtain ⟨h1, h2, -, -, h3⟩ := hdp α hα
  obtain ⟨k1, k2, -, -, k3⟩ := hdp β hβ
  have hne : (⟨d α, h1⟩ : D) ≠ ⟨d β, k1⟩ := fun h ↦
    hαβ.ne (h2.symm.trans ((congrArg (fun x : D ↦ ht x) h).trans k2))
  rw [hαq] at h3
  rw [hβq] at k3
  exact disjoint_left.1 (hUd hne) h3 k3

end IsTreeTopology

end TopologyByExample.OpenProblems.Resolved.TreeTails
