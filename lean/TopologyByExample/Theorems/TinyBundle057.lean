/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FunProp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Tauto
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SeparatedFamilyLocal
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.TinyBundle053

/-!
# `TopologyByExample.Theorems.TinyBundle057`

Antichain bundle of 7 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.MillerGraphRectangles
section _Consolidated_001

/-!
# Actual plane rectangles bounded by two continuous graphs

Two everywhere ordered continuous real functions define an explicit plane
homeomorphism, preserving horizontal coordinates and taking the horizontal
unit strip to the region between their graphs. The image of a rectangle's
boundary is a compact separating set consisting of the two graph pieces
and their vertical end caps.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.MillerGraphs

/-- The explicit plane homeomorphism between the unit strip and two ordered graphs. -/
def verticalHomeomorph (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x) : (ℝ × ℝ) ≃ₜ (ℝ × ℝ) where
  toFun p := (p.1, f p.1 + (g p.1 - f p.1) * p.2)
  invFun p := (p.1, (p.2 - f p.1) / (g p.1 - f p.1))
  left_inv p := by
    apply Prod.ext
    · rfl
    · dsimp
      field_simp [ne_of_gt (sub_pos.mpr (hfg p.1))]
      ring
  right_inv p := by
    apply Prod.ext
    · rfl
    · dsimp
      field_simp [ne_of_gt (sub_pos.mpr (hfg p.1))]
      ring
  continuous_toFun := by fun_prop
  continuous_invFun := by
    apply continuous_fst.prodMk
    apply Continuous.div
    · fun_prop
    · fun_prop
    · intro p
      exact ne_of_gt (sub_pos.mpr (hfg p.1))

/-- The boundary frame of a rectangle with horizontal sides at heights zero and one. -/
def rectangleFrame (a b : ℝ) : Set (ℝ × ℝ) :=
  (Icc a b ×ˢ Icc (0 : ℝ) 1) \ (Ioo a b ×ˢ Ioo (0 : ℝ) 1)

/-- The frame is compact. -/
theorem isCompact_rectangleFrame (a b : ℝ) : IsCompact (rectangleFrame a b) :=
  (isCompact_Icc.prod isCompact_Icc).inter_right (isOpen_Ioo.prod isOpen_Ioo).isClosed_compl

/-- A point of the frame lies on one of its four actual sides. -/
theorem mem_rectangleFrame_iff {a b : ℝ} {p : ℝ × ℝ} :
    p ∈ rectangleFrame a b ↔ p.1 ∈ Icc a b ∧ p.2 ∈ Icc (0 : ℝ) 1 ∧
      (p.1 = a ∨ p.1 = b ∨ p.2 = 0 ∨ p.2 = 1) := by
  constructor
  · rintro ⟨⟨hx, hy⟩, hout⟩
    refine ⟨hx, hy, ?_⟩
    by_contra h
    push Not at h
    apply hout
    exact ⟨⟨lt_of_le_of_ne hx.1 h.1.symm, lt_of_le_of_ne hx.2 h.2.1⟩,
      ⟨lt_of_le_of_ne hy.1 h.2.2.1.symm, lt_of_le_of_ne hy.2 h.2.2.2⟩⟩
  · rintro ⟨hx, hy, h⟩
    refine ⟨⟨hx, hy⟩, ?_⟩
    rintro ⟨hxi, hyi⟩
    rcases h with h | h | h | h <;> linarith [hxi.1, hxi.2, hyi.1, hyi.2]

/-- A nondegenerate rectangle frame separates its interior from its exterior. -/
theorem separatingSet_rectangleFrame {a b : ℝ} (hab : a < b) :
    MillerTheory.SeparatingSet (rectangleFrame a b) := by
  refine ⟨Ioo a b ×ˢ Ioo (0 : ℝ) 1, (Icc a b ×ˢ Icc (0 : ℝ) 1)ᶜ,
    isOpen_Ioo.prod isOpen_Ioo, (isClosed_Icc.prod isClosed_Icc).isOpen_compl,
    ?_, ?_, ?_, ?_⟩
  · apply disjoint_left.mpr
    intro p hp hn
    exact hn ⟨⟨hp.1.1.le, hp.1.2.le⟩, ⟨hp.2.1.le, hp.2.2.le⟩⟩
  · exact ⟨((a + b) / 2, 1 / 2), (by constructor <;> dsimp <;> linarith),
      by constructor <;> norm_num⟩
  · refine ⟨(a - 1, 0), ?_⟩
    intro h
    linarith [h.1.1]
  · ext p
    simp only [rectangleFrame, mem_union, mem_compl_iff, mem_sdiff]
    tauto

/-- A separating set remains separating under a homeomorphism. -/
theorem _root_.TopologyByExample.MillerTheory.SeparatingSet.image_homeomorph
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {F : Set X}
    (hF : MillerTheory.SeparatingSet F) (e : X ≃ₜ Y) : MillerTheory.SeparatingSet (e '' F) := by
  obtain ⟨U, V, hU, hV, hdis, hUne, hVne, hcover⟩ := hF
  refine ⟨e '' U, e '' V, e.isOpenMap _ hU, e.isOpenMap _ hV,
    hdis.image e.injective.injOn (subset_univ _) (subset_univ _), hUne.image e, hVne.image e, ?_⟩
  rw [← image_union, hcover]
  exact e.toEquiv.image_compl F

/-- The actual compact closed graph curve with vertical end caps. -/
def graphCurve (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x) (a b : ℝ) : Set (ℝ × ℝ) :=
  verticalHomeomorph f g hfg '' rectangleFrame a b

/-- The graph curve is compact. -/
theorem isCompact_graphCurve (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x) (a b : ℝ) :
    IsCompact (graphCurve f g hfg a b) :=
  (isCompact_rectangleFrame a b).image (verticalHomeomorph f g hfg).continuous

/-- The actual graph curve separates the plane. -/
theorem separatingSet_graphCurve (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x)
    {a b : ℝ} (hab : a < b) : MillerTheory.SeparatingSet (graphCurve f g hfg a b) :=
  (separatingSet_rectangleFrame hab).image_homeomorph (verticalHomeomorph f g hfg)

/-- The lower graph belongs to the curve throughout the horizontal interval. -/
theorem lower_mem_graphCurve (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x)
    {a b x : ℝ} (hx : x ∈ Icc a b) : (x, f x) ∈ graphCurve f g hfg a b := by
  refine ⟨(x, 0), mem_rectangleFrame_iff.mpr ⟨hx, by norm_num, Or.inr (Or.inr (Or.inl rfl))⟩, ?_⟩
  simp [verticalHomeomorph]

/-- The upper graph belongs to the curve throughout the horizontal interval. -/
theorem upper_mem_graphCurve (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x)
    {a b x : ℝ} (hx : x ∈ Icc a b) : (x, g x) ∈ graphCurve f g hfg a b := by
  refine ⟨(x, 1), mem_rectangleFrame_iff.mpr ⟨hx, by norm_num, Or.inr (Or.inr (Or.inr rfl))⟩, ?_⟩
  simp [verticalHomeomorph]

/-- The curve stays between its defining graphs and inside its horizontal interval. -/
theorem graphCurve_bounds (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x)
    {a b : ℝ} {p : ℝ × ℝ} (hp : p ∈ graphCurve f g hfg a b) :
    p.1 ∈ Icc a b ∧ p.2 ∈ Icc (f p.1) (g p.1) := by
  obtain ⟨z, hz, rfl⟩ := hp
  obtain ⟨hx, hy, _⟩ := mem_rectangleFrame_iff.mp hz
  refine ⟨hx, ?_⟩
  change f z.1 ≤ f z.1 + (g z.1 - f z.1) * z.2 ∧
    f z.1 + (g z.1 - f z.1) * z.2 ≤ g z.1
  have hgap := sub_pos.mpr (hfg z.1)
  constructor <;> nlinarith [mul_nonneg hgap.le hy.1,
    mul_nonneg hgap.le (sub_nonneg.mpr hy.2)]

/-- Away from the two caps, curve membership is exactly membership in one of its graphs. -/
theorem mem_graphCurve_iff_of_ne_caps (f g : C(ℝ, ℝ)) (hfg : ∀ x, f x < g x)
    {a b x y : ℝ} (hxa : x ≠ a) (hxb : x ≠ b) :
    (x, y) ∈ graphCurve f g hfg a b ↔ x ∈ Icc a b ∧ (y = f x ∨ y = g x) := by
  constructor
  · rintro ⟨p, hp, he⟩
    have hx : p.1 = x := congrArg Prod.fst he
    have hy : f p.1 + (g p.1 - f p.1) * p.2 = y := congrArg Prod.snd he
    obtain ⟨hpx, _, hside⟩ := mem_rectangleFrame_iff.mp hp
    refine ⟨hx ▸ hpx, ?_⟩
    rcases hside with h | h | h | h
    · exact False.elim (hxa (hx.symm.trans h))
    · exact False.elim (hxb (hx.symm.trans h))
    · left
      simpa only [hx, h, mul_zero, add_zero] using hy.symm
    · right
      rw [hx, h] at hy
      linarith
  · rintro ⟨hx, rfl | rfl⟩
    · exact lower_mem_graphCurve f g hfg hx
    · exact upper_mem_graphCurve f g hfg hx

end TopologyByExample.MillerGraphs
end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.SparseTwin063
section _Consolidated_002

/-!
# `TopologyByExample.Theorems.SparseTwin063`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.DoubleUltrafilterWeakHausdorff
section _Consolidated_001

/-!
# Regular Lindelöf spaces are strongly paracompact; connected ultraparacompact spaces

A regular Lindelöf space is strongly paracompact: from countably many continuous functions
`fₙ : X → [0, 1]` with supports inside members of a given cover and `fₙ = 1` on open sets
covering `X`, the open sets `{n + 1 < (j + 2) fₙ} ∖ ⋃_{m < j} {m + 1 ≤ j fₘ}` form a star-finite
refinement. A connected `T₁` ultraparacompact space has at most one point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.SatV1

variable {X : Type*} [TopologicalSpace X]

/-- The closed sets `{ψ ≤ c}` of the proof: some `fₙ` is at least `(n + 1) / c`. -/
def levelSet (f : ℕ → X → ℝ) (c : ℕ) : Set X :=
  ⋃ (n : ℕ) (_ : n ∈ Finset.range c), {x | ((n : ℝ) + 1) ≤ c * f n x}

/-- The members of the star-finite cover. -/
def starCell (f : ℕ → X → ℝ) (j n : ℕ) : Set X :=
  {x | ((n : ℝ) + 1) < ((j : ℝ) + 2) * f n x} \ levelSet f j

theorem isClosed_levelSet {f : ℕ → X → ℝ} (hf : ∀ n, Continuous (f n)) (c : ℕ) :
    IsClosed (levelSet f c) :=
  isClosed_biUnion_finset fun n _ => isClosed_le continuous_const (continuous_const.mul (hf n))

omit [TopologicalSpace X] in
theorem mem_levelSet_iff {f : ℕ → X → ℝ} (h1 : ∀ n x, f n x ≤ 1) {c : ℕ} {x : X} :
    x ∈ levelSet f c ↔ ∃ n : ℕ, ((n : ℝ) + 1) ≤ c * f n x := by
  constructor
  · intro h
    simp only [levelSet, mem_iUnion, Finset.mem_range, mem_ofPred_eq] at h
    obtain ⟨n, -, hn⟩ := h
    exact ⟨n, hn⟩
  · rintro ⟨n, hn⟩
    simp only [levelSet, mem_iUnion, Finset.mem_range, mem_ofPred_eq]
    refine ⟨n, ?_, hn⟩
    have hc : (0 : ℝ) ≤ c := Nat.cast_nonneg c
    have : ((n : ℝ) + 1) ≤ c := hn.trans (by nlinarith [h1 n x])
    exact_mod_cast (show (n : ℝ) < c by linarith)

omit [TopologicalSpace X] in
theorem levelSet_mono {f : ℕ → X → ℝ} (h0 : ∀ n x, 0 ≤ f n x) (h1 : ∀ n x, f n x ≤ 1)
    {c d : ℕ} (h : c ≤ d) : levelSet f c ⊆ levelSet f d := by
  intro x hx
  rw [mem_levelSet_iff h1] at hx ⊢
  obtain ⟨n, hn⟩ := hx
  refine ⟨n, hn.trans ?_⟩
  have : (c : ℝ) ≤ d := Nat.cast_le.2 h
  nlinarith [h0 n x]

theorem isOpen_starCell {f : ℕ → X → ℝ} (hf : ∀ n, Continuous (f n)) (j n : ℕ) :
    IsOpen (starCell f j n) :=
  (isOpen_lt continuous_const (continuous_const.mul (hf n))).sdiff (isClosed_levelSet hf j)

omit [TopologicalSpace X] in
theorem starCell_subset {f : ℕ → X → ℝ} (h0 : ∀ n x, 0 ≤ f n x) (j n : ℕ) :
    starCell f j n ⊆ {x | 0 < f n x} := by
  intro x hx
  have h := hx.1
  by_contra hle
  have : f n x = 0 := le_antisymm (not_lt.1 hle) (h0 n x)
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  simp only [mem_ofPred_eq, this, mul_zero] at h
  linarith

omit [TopologicalSpace X] in
theorem starCell_index_le {f : ℕ → X → ℝ} (h1 : ∀ n x, f n x ≤ 1)
    {j n : ℕ} {x : X} (hx : x ∈ starCell f j n) : n ≤ j := by
  have h := hx.1
  simp only [mem_ofPred_eq] at h
  have : ((n : ℝ) + 1) < (j : ℝ) + 2 := by
    nlinarith [h1 n x, (Nat.cast_nonneg j : (0 : ℝ) ≤ j)]
  have : (n : ℝ) < j + 1 := by linarith
  exact Nat.lt_succ_iff.1 (by exact_mod_cast this)

omit [TopologicalSpace X] in
theorem disjoint_starCell {f : ℕ → X → ℝ} (h0 : ∀ n x, 0 ≤ f n x) (h1 : ∀ n x, f n x ≤ 1)
    {j k : ℕ} (hjk : j + 2 ≤ k) (n n' : ℕ) : Disjoint (starCell f j n) (starCell f k n') := by
  rw [Set.disjoint_left]
  intro x hx hx'
  apply hx'.2
  apply levelSet_mono h0 h1 hjk
  rw [mem_levelSet_iff h1]
  refine ⟨n, ?_⟩
  have := hx.1
  simp only [mem_ofPred_eq] at this
  push_cast
  linarith

omit [TopologicalSpace X] in
theorem iUnion_starCell {f : ℕ → X → ℝ} (h0 : ∀ n x, 0 ≤ f n x) (h1 : ∀ n x, f n x ≤ 1)
    (V : ℕ → Set X) (hV : ∀ n, ∀ x ∈ V n, f n x = 1) (hcover : ⋃ n, V n = univ) :
    ⋃ j, ⋃ n, starCell f j n = univ := by
  refine eq_univ_of_forall fun x => ?_
  have hex : ∃ c, x ∈ levelSet f c := by
    have hx : x ∈ ⋃ n, V n := hcover ▸ mem_univ x
    obtain ⟨m, hm⟩ := mem_iUnion.1 hx
    refine ⟨m + 1, ?_⟩
    rw [mem_levelSet_iff h1]
    exact ⟨m, by rw [hV m x hm]; push_cast; linarith⟩
  classical
  let c0 := Nat.find hex
  have hc0 : x ∈ levelSet f c0 := Nat.find_spec hex
  have hc0pos : c0 ≠ 0 := by
    intro h
    have : x ∈ levelSet f 0 := h ▸ hc0
    simp [levelSet] at this
  obtain ⟨j, hj⟩ := Nat.exists_eq_succ_of_ne_zero hc0pos
  have hnot : x ∉ levelSet f j := Nat.find_min hex (by omega)
  have hc0' : x ∈ levelSet f (j + 1) := by rw [hj] at hc0; exact hc0
  rw [mem_levelSet_iff h1] at hc0'
  obtain ⟨n, hn⟩ := hc0'
  have hfpos : 0 < f n x := by
    by_contra hle
    have : f n x = 0 := le_antisymm (not_lt.1 hle) (h0 n x)
    rw [this] at hn
    have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    push_cast at hn
    linarith
  refine mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨n, ⟨?_, hnot⟩⟩⟩
  simp only [mem_ofPred_eq]
  push_cast at hn
  nlinarith

/-- A regular Lindelöf space is strongly paracompact. -/
theorem stronglyParacompactSpace_of_regular_lindelof [RegularSpace X] [LindelofSpace X] :
    StronglyParacompactSpace X := by
  constructor
  intro U ho hc
  rcases isEmpty_or_nonempty X with hX | hX
  · refine ⟨fun _ => ∅, fun n => ⟨by simp, ?_, by simp⟩, by simp⟩
    simp [eq_empty_of_isEmpty (univ : Set X)]
  -- local data: functions equal to one near a point and supported in a member
  have key : ∀ x : X, ∃ (g : X → ℝ) (W u : Set X), u ∈ U ∧ Continuous g ∧
      (∀ y, 0 ≤ g y ∧ g y ≤ 1) ∧ IsOpen W ∧ x ∈ W ∧ (∀ y ∈ W, g y = 1) ∧
      ∀ y, 0 < g y → y ∈ u := by
    intro x
    obtain ⟨u, hu, hxu⟩ := Refinements.member hc x
    obtain ⟨N, ⟨hNx, hNc⟩, hNu⟩ := (closed_nhds_basis x).mem_iff.1 ((ho u hu).mem_nhds hxu)
    have hd : Disjoint uᶜ N := disjoint_compl_left_iff.2 hNu
    obtain ⟨g, hg0, hg1, hg01⟩ := exists_continuous_zero_one_of_isClosed
      (ho u hu).isClosed_compl hNc hd
    refine ⟨g, interior N, u, hu, g.continuous, fun y => ⟨(hg01 y).1, (hg01 y).2⟩,
      isOpen_interior, mem_interior_iff_mem_nhds.2 hNx, fun y hy => hg1 (interior_subset hy), ?_⟩
    intro y hy
    by_contra hyu
    have := hg0 (show y ∈ uᶜ from hyu)
    simp only [Pi.zero_apply] at this
    linarith
  choose g W u hu hg hg01 hW hxW hgW hgu using key
  obtain ⟨r, hrc, hrcov⟩ := isLindelof_univ.elim_countable_subcover W hW
    (fun x _ => mem_iUnion.2 ⟨x, hxW x⟩)
  have hrne : r.Nonempty := by
    obtain ⟨x⟩ := hX
    have := hrcov (mem_univ x)
    simp only [mem_iUnion] at this
    obtain ⟨i, hi, -⟩ := this
    exact ⟨i, hi⟩
  obtain ⟨s, hs⟩ := hrc.exists_eq_range hrne
  set f : ℕ → X → ℝ := fun n => g (s n) with hfdef
  have hf : ∀ n, Continuous (f n) := fun n => hg (s n)
  have h0 : ∀ n x, 0 ≤ f n x := fun n x => (hg01 (s n) x).1
  have h1 : ∀ n x, f n x ≤ 1 := fun n x => (hg01 (s n) x).2
  have hcov : ⋃ n, W (s n) = univ := by
    refine eq_univ_of_forall fun x => ?_
    have := hrcov (mem_univ x)
    simp only [mem_iUnion] at this
    obtain ⟨i, hi, hxi⟩ := this
    rw [hs] at hi
    obtain ⟨n, rfl⟩ := hi
    exact mem_iUnion.2 ⟨n, hxi⟩
  have hunion := iUnion_starCell h0 h1 (fun n => W (s n)) (fun n x hx => hgW (s n) x hx) hcov
  refine ⟨fun _ => range (fun p : ℕ × ℕ => starCell f p.1 p.2), fun _ => ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact isOpen_starCell hf p.1 p.2
  · refine eq_univ_of_forall fun x => ?_
    have : x ∈ ⋃ j, ⋃ n, starCell f j n := hunion ▸ mem_univ x
    obtain ⟨j, hj⟩ := mem_iUnion.1 this
    obtain ⟨n, hn⟩ := mem_iUnion.1 hj
    exact ⟨_, ⟨(j, n), rfl⟩, hn⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨u (s p.2), hu (s p.2), fun x hx => hgu (s p.2) x (starCell_subset h0 p.1 p.2 hx)⟩
  · rintro t ⟨⟨j, n⟩, rfl⟩
    refine ((Set.finite_Iic (j + 1)).prod (Set.finite_Iic (j + 1))).image
      (fun p : ℕ × ℕ => starCell f p.1 p.2) |>.subset ?_
    rintro v ⟨⟨⟨k, m⟩, rfl⟩, x, hxk, hxj⟩
    have hk : k ≤ j + 1 := by
      by_contra hk
      have hk' : j + 2 ≤ k := by omega
      exact (disjoint_starCell h0 h1 hk' n m).le_bot ⟨hxj, hxk⟩
    exact ⟨(k, m), ⟨hk, (starCell_index_le h1 hxk).trans hk⟩, rfl⟩

/-- A connected `T₁` ultraparacompact space has at most one point: a disjoint open refinement of
the cover by the complements of two distinct points would consist of clopen sets. -/
theorem subsingleton_of_ultraparacompact_preconnected [hU : UltraparacompactSpace X]
    [PreconnectedSpace X] [T1Space X] : Subsingleton X := by
  refine subsingleton_iff.2 fun x y => ?_
  by_contra hxy
  obtain ⟨V, hV, hdisj⟩ := hU.refineCover ({ {x}ᶜ, {y}ᶜ } : Set (Set X))
    (by
      rintro u (rfl | rfl)
      · exact isOpen_compl_singleton
      · exact isOpen_compl_singleton)
    (by
      refine eq_univ_of_forall fun z => ?_
      by_cases hz : z = x
      · exact ⟨{y}ᶜ, Or.inr rfl, by rw [hz]; exact hxy⟩
      · exact ⟨{x}ᶜ, Or.inl rfl, hz⟩)
  have h := hV 0
  obtain ⟨v, hv, hxv⟩ := Refinements.member h.cover x
  -- the member containing `x` is clopen
  have hopen : IsOpen v := h.isOpen v hv
  have hclosed : IsClosed v := by
    rw [← isOpen_compl_iff]
    have : vᶜ = ⋃ w ∈ {w ∈ V 0 | w ≠ v}, w := by
      ext z
      constructor
      · intro hz
        obtain ⟨w, hw, hzw⟩ := Refinements.member h.cover z
        refine mem_biUnion ⟨hw, ?_⟩ hzw
        rintro rfl
        exact hz hzw
      · intro hz
        obtain ⟨w, ⟨hw, hwv⟩, hzw⟩ := mem_iUnion₂.1 hz
        intro hzv
        exact hwv (hdisj z ⟨hw, hzw⟩ ⟨hv, hzv⟩)
    rw [this]
    exact isOpen_biUnion fun w hw => h.isOpen w hw.1
  have huniv : v = univ := by
    rcases isClopen_iff.1 ⟨hclosed, hopen⟩ with h' | h'
    · exact absurd (h' ▸ hxv) (notMem_empty x)
    · exact h'
  obtain ⟨u, hu, hvu⟩ := h.refines v hv
  rcases hu with rfl | rfl
  · exact hvu (huniv ▸ mem_univ x) rfl
  · exact hvu (huniv ▸ mem_univ y) rfl

end TopologyByExample.SatV1

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.Orthocompactness
section _Consolidated_002

/-!
# Orthocompactness

A space is *orthocompact* if every open cover has an interior-preserving open refinement: the
intersection of any subfamily is open. A point-finite open family is interior-preserving, since a
nonempty intersection of its members involves only finitely many of them; so every metacompact
space is orthocompact (`TopologyByExample.orthocompact_of_metacompactSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

universe u

/-- A space `X` is *orthocompact* if every open cover has an open interior-preserving
refinement. -/
def Orthocompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : Set (Set X), (∀ V ∈ 𝒱, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 = univ ∧
      ∀ 𝒲 ⊆ 𝒱, IsOpen (⋂₀ 𝒲)

/-- A point-finite family of open sets is interior-preserving. -/
theorem isOpen_sInter_of_pointFinite {X : Type u} [TopologicalSpace X] {𝒱 : Set (Set X)}
    (hopen : ∀ V ∈ 𝒱, IsOpen V) (hfin : ∀ x, {V ∈ 𝒱 | x ∈ V}.Finite) {𝒲 : Set (Set X)}
    (h𝒲 : 𝒲 ⊆ 𝒱) : IsOpen (⋂₀ 𝒲) := by
  rcases (⋂₀ 𝒲).eq_empty_or_nonempty with he | ⟨z, hz⟩
  · rw [he]; exact isOpen_empty
  exact ((hfin z).subset fun W hW ↦ ⟨h𝒲 hW, mem_sInter.1 hz W hW⟩).isOpen_sInter
    fun W hW ↦ hopen W (h𝒲 hW)

/-- Every metacompact space is orthocompact. -/
theorem orthocompact_of_metacompactSpace {X : Type u} [TopologicalSpace X]
    [MetacompactSpace X] : Orthocompact X := by
  intro 𝒰 h𝒰 hcov
  obtain ⟨𝒱, h𝒱, hfin⟩ := finite_refinement h𝒰 hcov
  exact ⟨𝒱, fun V hV ↦ ⟨h𝒱.isOpen V hV, h𝒱.refines V hV⟩, h𝒱.cover,
    fun 𝒲 h ↦ isOpen_sInter_of_pointFinite h𝒱.isOpen hfin h⟩

end TopologyByExample

end
end _Consolidated_002

end _Consolidated_002

-- Source: TopologyByExample.Theorems.LocallyRelativelyCompactStronglyParacompact
section _Consolidated_003

/-!
# Locally relatively compact Lindelöf spaces are strongly paracompact

A locally relatively compact Lindelöf space is exhausted by an increasing sequence of open sets
whose closures are compact and lie in the next open set. The shells between consecutive stages
give a star-finite open refinement of any open cover.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.SatJ

universe u

variable {X : Type u} [TopologicalSpace X]

/-- In a locally relatively compact space, every compact set lies in an open set with compact
closure. -/
theorem exists_open_compact_closure [LocallyRelativelyCompactSpace X] {K : Set X}
    (hK : IsCompact K) : ∃ G : Set X, IsOpen G ∧ K ⊆ G ∧ IsCompact (closure G) := by
  choose U hUo hxU hUc using
    LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure (X := X)
  obtain ⟨t, -, ht⟩ := hK.elim_nhds_subcover U fun x _ ↦ (hUo x).mem_nhds (hxU x)
  refine ⟨⋃ x ∈ t, U x, isOpen_biUnion fun x _ ↦ hUo x, ht, ?_⟩
  refine IsCompact.of_isClosed_subset (t.finite_toSet.isCompact_biUnion fun x _ ↦ hUc x)
    isClosed_closure ?_
  exact closure_minimal (iUnion₂_mono fun x _ ↦ subset_closure)
    (t.finite_toSet.isClosed_biUnion fun x _ ↦ isClosed_closure)

/-- A locally relatively compact Lindelöf space is an increasing union of open sets, each with
compact closure contained in the next. -/
theorem exists_exhaustion [LindelofSpace X] [LocallyRelativelyCompactSpace X] :
    ∃ H : ℕ → Set X, H 0 = ∅ ∧ (∀ n, IsOpen (H n)) ∧ (∀ n, IsCompact (closure (H n))) ∧
      (∀ n, closure (H n) ⊆ H (n + 1)) ∧ ⋃ n, H n = univ := by
  choose U hUo hxU hUc using
    LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure (X := X)
  obtain ⟨r, hr, hcov⟩ := (isLindelof_univ (X := X)).elim_countable_subcover
    (fun x : X ↦ U x) hUo (fun x _ ↦ mem_iUnion.mpr ⟨x, hxU x⟩)
  obtain ⟨f, hf⟩ := ((hr.image some).insert (none : Option X)).exists_eq_range
    (insert_nonempty _ _)
  let W : ℕ → Set X := fun n ↦ (f n).elim ∅ U
  have hWo : ∀ n, IsOpen (W n) := fun n ↦ by
    rcases h : f n with _ | x <;> simp [W, h, hUo]
  have hWc : ∀ n, IsCompact (closure (W n)) := fun n ↦ by
    rcases h : f n with _ | x <;> simp [W, h, hUc]
  have hWcov : ⋃ n, W n = univ := by
    refine univ_subset_iff.mp fun x _ ↦ ?_
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
    have : some y ∈ range f := hf ▸ mem_insert_of_mem _ (mem_image_of_mem _ hy)
    obtain ⟨n, hn⟩ := this
    exact mem_iUnion.mpr ⟨n, by simpa [W, hn] using hxy⟩
  choose step hstepo hstepK hstepc using fun K : {K : Set X // IsCompact K} ↦
    exists_open_compact_closure K.property
  let H : ℕ → {G : Set X // IsOpen G ∧ IsCompact (closure G)} := fun n ↦
    Nat.rec ⟨∅, isOpen_empty, by simp⟩ (fun n G ↦
      ⟨step ⟨closure G.val ∪ closure (W n), G.property.2.union (hWc n)⟩,
        hstepo _, hstepc _⟩) n
  refine ⟨fun n ↦ (H n).val, rfl, fun n ↦ (H n).property.1, fun n ↦ (H n).property.2,
    fun n ↦ ?_, ?_⟩
  · exact (subset_union_left.trans (hstepK ⟨closure (H n).val ∪ closure (W n), _⟩))
  · refine univ_subset_iff.mp fun x hx ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hWcov ▸ hx)
    exact mem_iUnion.mpr ⟨n + 1, (subset_closure.trans (subset_union_right.trans
      (hstepK ⟨closure (H n).val ∪ closure (W n), _⟩))) hn⟩

/-- A locally relatively compact Lindelöf space is strongly paracompact: the shells between
consecutive stages of an exhaustion by relatively compact open sets are compact, and each lies in
an open shell meeting only boundedly many others. -/
theorem stronglyParacompact_of_lindelof_lrc [LindelofSpace X] [LocallyRelativelyCompactSpace X] :
    StronglyParacompactSpace X := by
  classical
  obtain ⟨H, h0, ho, hc, hcl, hU⟩ := exists_exhaustion (X := X)
  have hmono : Monotone H := monotone_nat_of_le_succ fun n ↦ subset_closure.trans (hcl n)
  constructor
  intro U hUo hUc
  let A : ℕ → Set X := fun n ↦ closure (H (n + 1)) \ H n
  let O : ℕ → Set X := fun n ↦ H (n + 2) \ closure (H (n - 1))
  have hAc : ∀ n, IsCompact (A n) := fun n ↦ (hc (n + 1)).diff (ho n)
  have hOo : ∀ n, IsOpen (O n) := fun n ↦ (ho _).sdiff isClosed_closure
  have hAO : ∀ n, A n ⊆ O n := by
    intro n x ⟨hx1, hx2⟩
    refine ⟨hcl (n + 1) hx1, fun hx ↦ hx2 ?_⟩
    rcases n with _ | n
    · rw [show (0 : ℕ) - 1 = 0 from rfl, h0, closure_empty] at hx
      exact hx.elim
    · exact hcl n hx
  have hAcov : ∀ x, ∃ n, x ∈ A n := by
    intro x
    have hex : ∃ k, x ∈ H k := mem_iUnion.mp (hU ▸ mem_univ x)
    have hm : x ∈ H (Nat.find hex) := Nat.find_spec hex
    have hm0 : Nat.find hex ≠ 0 := fun h ↦ by rw [h, h0] at hm; exact hm
    obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero hm0
    refine ⟨n, subset_closure ?_, Nat.find_min hex (by omega)⟩
    rw [hn] at hm
    exact hm
  have hsub : ∀ n, ∃ F : Finset ↥U, A n ⊆ ⋃ i ∈ F, (i.val ∩ O n) := fun n ↦
    (hAc n).elim_finite_subcover (fun i : ↥U ↦ i.val ∩ O n)
      (fun i ↦ (hUo _ i.property).inter (hOo n))
      (fun x hx ↦ by
        obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hUc.ge (mem_univ x))
        exact mem_iUnion.mpr ⟨⟨u, hu⟩, hxu, hAO n hx⟩)
  choose F hF using hsub
  let V : Set (Set X) := {v | ∃ n, ∃ i ∈ F n, v = i.val ∩ O n}
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨?_, ?_, ?_⟩, fun t ht ↦ ?_⟩
  · rintro v ⟨n, i, -, rfl⟩
    exact (hUo _ i.property).inter (hOo n)
  · refine univ_subset_iff.mp fun x _ ↦ ?_
    obtain ⟨n, hn⟩ := hAcov x
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hF n hn)
    exact mem_sUnion.mpr ⟨_, ⟨n, i, hi, rfl⟩, hxi⟩
  · rintro v ⟨n, i, -, rfl⟩
    exact ⟨i.val, i.property, inter_subset_left⟩
  · obtain ⟨n, i, hi, rfl⟩ := ht
    refine (Set.Finite.biUnion (Finset.range (n + 3)).finite_toSet fun m _ ↦
      (F m).finite_toSet.image fun j : ↥U ↦ j.val ∩ O m).subset ?_
    rintro v ⟨⟨m, j, hj, rfl⟩, y, ⟨-, hym⟩, ⟨-, hyn⟩⟩
    refine mem_iUnion₂.mpr ⟨m, ?_, mem_image_of_mem _ hj⟩
    by_contra hm
    have h3 : n + 2 ≤ m - 1 := by simp at hm; omega
    exact hym.2 (subset_closure (hmono h3 hyn.1))

end TopologyByExample.SatJ
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CoreCompactNormal
section _Consolidated_004

/-!
# Core-compact spaces with a refinement or normality property

A core-compact space which is shrinking, paracompact or fully `T₄` is locally relatively compact,
and one which is hereditarily paracompact is locally compact. A completely normal core-compact space
is weakly locally compact. No separation axiom is assumed anywhere.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SatQ

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A finite subfamily of a family of open sets covers the part of `V` outside an open set `E`,
when `V` is way below an open set covered by `E` and the family. -/
theorem exists_finset_of_wayBelowOpen {V U E : Set X} {ι : Type*} {c : ι → Set X}
    (hV : WayBelowOpen V U) (hE : IsOpen E) (hc : ∀ i, IsOpen (c i))
    (hcov : U ⊆ E ∪ ⋃ i, c i) : ∃ t : Finset ι, V \ E ⊆ ⋃ i ∈ t, c i := by
  classical
  let u : Option ι → Set X := fun o ↦ o.elim E c
  have hu : ∀ o, IsOpen (u o) := by
    intro o
    cases o with
    | none => exact hE
    | some i => exact hc i
  have hcov' : U ⊆ ⋃₀ (range u) := by
    intro x hx
    rcases hcov hx with h | h
    · exact ⟨u none, ⟨none, rfl⟩, h⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.1 h
      exact ⟨u (some i), ⟨some i, rfl⟩, hi⟩
  obtain ⟨ℱ, hℱ, hfin, hsub⟩ := hV.2 (range u) (by rintro _ ⟨o, rfl⟩; exact hu o) hcov'
  obtain ⟨T, -, hT, hVT⟩ := (Set.exists_subset_image_finite_and (f := u) (s := univ)
    (p := fun t ↦ V ⊆ ⋃₀ t)).1 ⟨ℱ, by simpa using hℱ, hfin, hsub⟩
  refine ⟨hT.toFinset.eraseNone, fun x hx ↦ ?_⟩
  obtain ⟨_, ⟨o, ho, rfl⟩, hxo⟩ := hVT hx.1
  cases o with
  | none => exact absurd hxo hx.2
  | some i =>
    exact mem_iUnion₂.2 ⟨i, Finset.mem_eraseNone.2 (hT.mem_toFinset.2 ho), hxo⟩

/-- A set contained in an open set way below `U` and relatively closed in `U` is compact. -/
theorem isCompact_of_wayBelowOpen {V U D : Set X} (hV : WayBelowOpen V U) (hDV : D ⊆ V)
    (hD : IsOpen (U \ D)) : IsCompact D := by
  refine isCompact_of_finite_subcover fun {ι} c hc hcov ↦ ?_
  obtain ⟨t, ht⟩ := exists_finset_of_wayBelowOpen hV hD hc (c := c) (by
    intro x hx
    by_cases hxD : x ∈ D
    · exact Or.inr (hcov hxD)
    · exact Or.inl ⟨hx, hxD⟩)
  exact ⟨t, fun x hx ↦ ht ⟨hDV hx, fun h ↦ h.2 hx⟩⟩

/-- A finite union of open sets each way below `U` is way below `U`. -/
theorem wayBelowOpen_finset_iUnion {ι : Type*} (s : Finset ι) {V : ι → Set X} {U : Set X}
    (h : ∀ i ∈ s, WayBelowOpen (V i) U) : WayBelowOpen (⋃ i ∈ s, V i) U := by
  exact (wayBelowOpen_biUnion (s := s) (U := fun _ ↦ U) h).mono subset_rfl
    (iUnion₂_subset fun _ _ ↦ subset_rfl)

/-- In a core-compact space, if the open subspace `U` is paracompact, each point of `U` has a
neighbourhood in `X` which is the image of a compact set closed in `U`. -/
theorem exists_compact_nhds_of_paracompact [CoreCompactSpace X] {U : Set X} (hU : IsOpen U)
    [ParacompactSpace U] {a : X} (ha : a ∈ U) :
    ∃ C : Set U, IsClosed C ∧ IsCompact (((↑) : U → X) '' C) ∧ (((↑) : U → X) '' C) ∈ 𝓝 a := by
  classical
  let ι := {V : Set X // IsOpen V ∧ WayBelowOpen V U}
  have hcov : ⋃ V : ι, (((↑) : U → X) ⁻¹' V.val) = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨V, hV, hyV, hVU⟩ := CoreCompactSpace.exists_wayBelowOpen U hU y.val y.property
    exact mem_iUnion.2 ⟨⟨V, hV, hVU⟩, hyV⟩
  obtain ⟨β, t, hto, htc, htf, hts⟩ := ParacompactSpace.locallyFinite_refinement ι
    (fun V : ι ↦ (((↑) : U → X) ⁻¹' V.val))
    (fun V ↦ V.property.1.preimage continuous_subtypeVal) hcov
  choose g hg using hts
  obtain ⟨N, hN, hNfin⟩ := htf ⟨a, ha⟩
  set C : Set U := closure (interior N) with hC
  have hCsub : C ⊆ ⋃ b ∈ hNfin.toFinset, t b := by
    intro y hy
    obtain ⟨b, hb⟩ := mem_iUnion.1 ((htc ▸ mem_univ y : y ∈ ⋃ b, t b))
    have := mem_closure_iff.1 hy (t b) (hto b) hb
    obtain ⟨z, hzt, hzN⟩ := this
    exact mem_iUnion₂.2 ⟨b, hNfin.mem_toFinset.2 ⟨z, hzt, interior_subset hzN⟩, hb⟩
  have hW : WayBelowOpen (⋃ b ∈ hNfin.toFinset, (g b).val) U :=
    wayBelowOpen_finset_iUnion _ fun b _ ↦ (g b).property.2
  have hCW : ((↑) : U → X) '' C ⊆ ⋃ b ∈ hNfin.toFinset, (g b).val := by
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨b, hb, hyb⟩ := mem_iUnion₂.1 (hCsub hy)
    exact mem_iUnion₂.2 ⟨b, hb, hg b hyb⟩
  have hopen : IsOpen (U \ (((↑) : U → X) '' C)) := by
    have : U \ (((↑) : U → X) '' C) = ((↑) : U → X) '' Cᶜ := by
      ext x
      constructor
      · rintro ⟨hx, hxC⟩
        exact ⟨⟨x, hx⟩, fun h ↦ hxC ⟨⟨x, hx⟩, h, rfl⟩, rfl⟩
      · rintro ⟨y, hy, rfl⟩
        exact ⟨y.property, fun h ↦ hy (Subtype.val_injective.mem_set_image.1 h)⟩
    rw [this]
    exact hU.isOpenMap_subtypeVal _ isClosed_closure.isOpen_compl
  refine ⟨C, isClosed_closure, isCompact_of_wayBelowOpen hW hCW hopen, ?_⟩
  have hopen' : IsOpen (((↑) : U → X) '' interior N) :=
    hU.isOpenMap_subtypeVal _ isOpen_interior
  refine mem_of_superset (hopen'.mem_nhds ⟨⟨a, ha⟩, mem_interior_iff_mem_nhds.2 hN, rfl⟩) ?_
  exact image_mono subset_closure

/-- A core-compact paracompact space is locally relatively compact. -/
theorem locallyRelativelyCompact_of_paracompact [CoreCompactSpace X] [ParacompactSpace X] :
    LocallyRelativelyCompactSpace X := by
  have : ParacompactSpace (univ : Set X) :=
    (Homeomorph.Set.univ X).isClosedEmbedding.paracompactSpace
  rw [locallyRelativelyCompactSpace_iff_closed]
  intro x
  obtain ⟨C, hC, hcpt, hnhds⟩ := exists_compact_nhds_of_paracompact isOpen_univ (mem_univ x)
  exact ⟨_, hnhds, (IsClosed.isClosedEmbedding_subtypeVal isClosed_univ).isClosedMap C hC, hcpt⟩

/-- A core-compact hereditarily paracompact space is locally compact. -/
theorem locallyCompact_of_hereditarilyParacompact [CoreCompactSpace X]
    [HereditarilyParacompactSpace X] : LocallyCompactSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have ha : x ∈ interior n := mem_interior_iff_mem_nhds.2 hn
  have := HereditarilyParacompactSpace.out (interior n)
  obtain ⟨C, -, hcpt, hnhds⟩ := exists_compact_nhds_of_paracompact isOpen_interior ha
  exact ⟨_, hnhds, (Subtype.coe_image_subset _ _).trans interior_subset, hcpt⟩

/-- A core-compact shrinking space is locally relatively compact. -/
theorem locallyRelativelyCompact_of_shrinking [CoreCompactSpace X] [ShrinkingSpace X] :
    LocallyRelativelyCompactSpace X := by
  refine ⟨fun a ↦ ?_⟩
  let 𝒰 : Set (Set X) := {V | IsOpen V ∧ WayBelowOpen V univ}
  obtain ⟨W, hW, hcov⟩ := ShrinkingSpace.shrink 𝒰 (fun u hu ↦ hu.1) (by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨V, hV, hxV, hVU⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x trivial
    exact ⟨V, ⟨hV, hVU⟩, hxV⟩)
  obtain ⟨u, hu, hau⟩ := hcov a
  refine ⟨W u, (hW u hu).1, hau, isCompact_of_wayBelowOpen hu.2 (hW u hu).2 ?_⟩
  simp [sdiff_eq]

/-- Two points of the closure of a point are comparable in the specialisation order, in a
completely normal space. -/
theorem specializes_total [CompletelyNormalSpace X] {a b c : X} (hb : a ⤳ b) (hc : a ⤳ c) :
    b ⤳ c ∨ c ⤳ b := by
  by_contra h
  push Not at h
  have h1 : Disjoint (closure {b}) {c} := by
    rw [Set.disjoint_singleton_right]
    exact fun hmem ↦ h.1 (specializes_iff_mem_closure.2 hmem)
  have h2 : Disjoint {b} (closure {c}) := by
    rw [Set.disjoint_singleton_left]
    exact fun hmem ↦ h.2 (specializes_iff_mem_closure.2 hmem)
  have := completely_normal h1 h2
  rw [nhdsSet_singleton, nhdsSet_singleton] at this
  obtain ⟨s, hs, t, ht, hst⟩ := Filter.disjoint_iff.1 this
  exact Set.disjoint_left.1 hst (mem_of_mem_nhds (hb.nhds_le_nhds hs))
    (mem_of_mem_nhds (hc.nhds_le_nhds ht))

/-- In a completely normal space, every neighbourhood of a point contains an open neighbourhood
whose closure lies in the neighbourhood together with the closure of the point. -/
theorem exists_open_closure_subset [CompletelyNormalSpace X] {U : Set X} (hU : IsOpen U) {a : X}
    (ha : a ∈ U) : ∃ O : Set X, IsOpen O ∧ a ∈ O ∧ O ⊆ U ∧ closure O ⊆ U ∪ closure {a} := by
  set E : Set X := Uᶜ \ closure {a} with hE
  have h1 : Disjoint (closure {a}) E :=
    Set.disjoint_left.2 fun x hx hxE ↦ hxE.2 hx
  have h2 : Disjoint {a} (closure E) := by
    rw [Set.disjoint_singleton_left]
    intro h
    exact (closure_minimal sdiff_subset hU.isClosed_compl h) ha
  obtain ⟨A, B, hA, hB, haA, hEB, hAB⟩ := separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
  have hOB : A ∩ U ⊆ Bᶜ := fun x hx hxB ↦ Set.disjoint_left.1 hAB hx.1 hxB
  refine ⟨A ∩ U, hA.inter hU, ⟨haA rfl, ha⟩, inter_subset_right, fun x hx ↦ ?_⟩
  have hxB : x ∉ B := closure_minimal hOB hB.isClosed_compl hx
  by_contra hxn
  exact hxB (hEB ⟨fun h ↦ hxn (Or.inl h), fun h ↦ hxn (Or.inr h)⟩)

/-- The compactness step: a closed-and-bounded part of a neighbourhood, together with a compact set
absorbing the points of its closure that escape a smaller way-below set. -/
theorem isCompact_union_of_wayBelowOpen {V₁ V₂ O T : Set X} (hV : WayBelowOpen V₂ V₁)
    (hT : IsCompact T)
    (hS : ∀ s, IsOpen s → T ⊆ s → (closure O ∩ V₁) \ V₂ ⊆ s) :
    IsCompact ((closure O ∩ V₁) ∪ T) := by
  refine isCompact_of_finite_subcover fun {ι} c hc hcov ↦ ?_
  obtain ⟨t₀, ht₀⟩ := hT.elim_finite_subcover c hc (fun x hx ↦ hcov (Or.inr hx))
  obtain ⟨t, ht⟩ := exists_finset_of_wayBelowOpen hV isClosed_closure.isOpen_compl hc (c := c) (by
    intro x hx
    by_cases h : x ∈ closure O
    · exact Or.inr (hcov (Or.inl ⟨h, hx⟩))
    · exact Or.inl h)
  have hs : IsOpen (⋃ i ∈ t₀, c i) := isOpen_biUnion fun i _ ↦ hc i
  classical
  refine ⟨t₀ ∪ t, fun x hx ↦ ?_⟩
  rcases hx with hx | hx
  · by_cases h2 : x ∈ V₂
    · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht ⟨h2, fun h ↦ h hx.1⟩)
      exact mem_iUnion₂.2 ⟨i, Finset.mem_union_right _ hi, hxi⟩
    · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hS _ hs ht₀ ⟨hx, h2⟩)
      exact mem_iUnion₂.2 ⟨i, Finset.mem_union_left _ hi, hxi⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht₀ hx)
    exact mem_iUnion₂.2 ⟨i, Finset.mem_union_left _ hi, hxi⟩

/-- The common core of the proof for completely normal spaces: an open set `V₁` around `a` and a
compact set `T` such that `T` absorbs the points of the closure of `a` in `V₁` outside every
smaller open neighbourhood of `a`. -/
theorem exists_compact_nhds_aux [CompletelyNormalSpace X] [CoreCompactSpace X] {a : X}
    {V₁ T : Set X} (hV₁ : IsOpen V₁) (haV₁ : a ∈ V₁) (hT : IsCompact T)
    (hS : ∀ V₂ : Set X, IsOpen V₂ → a ∈ V₂ → V₂ ⊆ V₁ → ∀ σ ∈ (closure {a} ∩ V₁) \ V₂,
      ∀ s, IsOpen s → T ⊆ s → σ ∈ s) :
    ∃ K : Set X, IsCompact K ∧ K ∈ 𝓝 a := by
  obtain ⟨V₂, hV₂o, haV₂, hV₂V₁⟩ := CoreCompactSpace.exists_wayBelowOpen V₁ hV₁ a haV₁
  obtain ⟨O, hO, haO, hOV₂, hcl⟩ := exists_open_closure_subset hV₂o haV₂
  refine ⟨(closure O ∩ V₁) ∪ T, isCompact_union_of_wayBelowOpen hV₂V₁ hT ?_, ?_⟩
  · intro s hs hTs σ hσ
    have hσa : σ ∈ closure {a} := (hcl hσ.1.1).resolve_left hσ.2
    exact hS V₂ hV₂o haV₂ hV₂V₁.1 σ ⟨⟨hσa, hσ.1.2⟩, hσ.2⟩ s hs hTs
  · refine mem_of_superset (hO.mem_nhds haO) fun x hx ↦ Or.inl ⟨subset_closure hx, ?_⟩
    exact hV₂V₁.1 (hOV₂ hx)

/-- Completely normal core-compact spaces are weakly locally compact. -/
theorem weaklyLocallyCompact_of_completelyNormal [CompletelyNormalSpace X] [CoreCompactSpace X] :
    WeaklyLocallyCompactSpace X := by
  refine ⟨fun a ↦ ?_⟩
  by_cases h : ∃ V₁ : Set X, IsOpen V₁ ∧ a ∈ V₁ ∧ ∃ m ∈ closure {a}, m ∉ V₁
  · obtain ⟨V₁, hV₁, haV₁, m, hm, hmV⟩ := h
    have key : ∀ V₂ : Set X, IsOpen V₂ → a ∈ V₂ → V₂ ⊆ V₁ → ∀ σ ∈ (closure {a} ∩ V₁) \ V₂,
        ∀ s, IsOpen s → {m} ⊆ s → σ ∈ s := by
      intro V₂ _ _ _ σ hσ s hs hms
      have hσa : a ⤳ σ := specializes_iff_mem_closure.2 hσ.1.1
      have hma : a ⤳ m := specializes_iff_mem_closure.2 hm
      rcases specializes_total hσa hma with h | h
      · exact h.mem_open hs (hms rfl)
      · exact absurd (h.mem_open hV₁ hσ.1.2) hmV
    obtain ⟨K, hK, hKn⟩ := exists_compact_nhds_aux hV₁ haV₁ isCompact_singleton key
    exact ⟨K, hK, hKn⟩
  · push Not at h
    have key : ∀ V₂ : Set X, IsOpen V₂ → a ∈ V₂ → V₂ ⊆ univ → ∀ σ ∈ (closure {a} ∩ univ) \ V₂,
        ∀ s, IsOpen s → (∅ : Set X) ⊆ s → σ ∈ s :=
      fun V₂ hV₂ haV₂ _ σ hσ _ _ _ ↦ absurd (h V₂ hV₂ haV₂ σ hσ.1.1) hσ.2
    obtain ⟨K, hK, hKn⟩ := exists_compact_nhds_aux isOpen_univ (mem_univ a) isCompact_empty key
    exact ⟨K, hK, hKn⟩

end TopologyByExample.SatQ
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.OmegaOneShrinking
section _Consolidated_005

/-!
# `ω₁` is shrinking

Every open cover of `ω₁` has a closed shrinking.  The proof follows the pressing down argument:
choose for each limit `α` a member `f α` containing `α` and `g α < α` with `(g α, α] ⊆ f α`.  Some
value `c` of `g` is taken at cofinally many limits.  The initial segment `[0, c]` is compact and
is shrunk by a finite subcover.  Above `c`, either one member contains `(c, ∞)`, or every member
is the value of `f` at boundedly many of these limits, and one selects the least limit for each
member; the intervals `(c, α]` for the selected `α` are closed and cover.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SatV2

section General

variable {X : Type*} [TopologicalSpace X]

/-- In a normal space, an open cover with a closed shrinking has an open shrinking. -/
theorem shrinkingSpace_of_closed [NormalSpace X]
    (h : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ F : Set X → Set X, (∀ u ∈ U, IsClosed (F u) ∧ F u ⊆ u) ∧ ∀ x, ∃ u ∈ U, x ∈ F u) :
    ShrinkingSpace X := by
  refine ⟨fun U hUo hU ↦ ?_⟩
  obtain ⟨F, hF, hcov⟩ := h U hUo hU
  have hW : ∀ u ∈ U, ∃ W : Set X, IsOpen W ∧ F u ⊆ W ∧ closure W ⊆ u := fun u hu ↦
    normal_exists_closure_subset (hF u hu).1 (hUo u hu) (hF u hu).2
  choose! W hWo hFW hWcl using hW
  refine ⟨W, fun u hu ↦ ⟨hWo u hu, hWcl u hu⟩, fun x ↦ ?_⟩
  obtain ⟨u, hu, hx⟩ := hcov x
  exact ⟨u, hu, hFW u hu hx⟩

end General

open OmegaOne

/-- A limit ordinal of `ω₁`: a point above the least one with no immediate predecessor. -/
def IsLim (x : OmegaOne) : Prop := ⊥ < x ∧ ∀ y < x, ∃ z, y < z ∧ z < x

/-- A regressive function on the limit points of `ω₁` is constant on a cofinal set. -/
theorem exists_cofinal_fiber (g : OmegaOne → OmegaOne) (hg : ∀ x, IsLim x → g x < x) :
    ∃ c, ∀ b, ∃ x, IsLim x ∧ b < x ∧ g x = c := by
  by_contra hcon
  push Not at hcon
  choose b hb using hcon
  have hstep : ∀ y : OmegaOne, ∃ z, y < z ∧ ∀ c ≤ y, b c < z := by
    intro y
    obtain ⟨m, hm⟩ := bddAbove_of_countable (((countable_Iic y).image b).insert y)
    obtain ⟨z, hz⟩ := exists_gt m
    refine ⟨z, ?_, fun c hc ↦ ?_⟩
    · exact (hm (mem_insert _ _)).trans_lt hz
    · exact (hm (mem_insert_of_mem _ ⟨c, hc, rfl⟩)).trans_lt hz
  choose s hs1 hs2 using hstep
  let a : ℕ → OmegaOne := fun n ↦ s^[n] ⊥
  have ha : ∀ n, a n < a (n + 1) := fun n ↦ by
    simpa [a, Function.iterate_succ_apply'] using hs1 (a n)
  have hbdd : BddAbove (range a) := bddAbove_of_countable (countable_range a)
  set α : OmegaOne := ⨆ n, a n with hα
  have hle : ∀ n, a n ≤ α := fun n ↦ le_ciSup hbdd n
  have hlt : ∀ y, y < α → ∃ n, y < a n := fun y hy ↦ (lt_ciSup_iff hbdd).mp hy
  have hlim : IsLim α := by
    refine ⟨?_, fun y hy ↦ ?_⟩
    · have h0 : a 0 < a 1 := ha 0
      exact lt_of_le_of_lt bot_le (h0.trans_le (hle 1))
    · obtain ⟨n, hn⟩ := hlt y hy
      exact ⟨a n, hn, (ha n).trans_le (hle (n + 1))⟩
  have hgα := hg α hlim
  obtain ⟨n, hn⟩ := hlt _ hgα
  have hbn : b (g α) < a (n + 1) := by
    have := hs2 (a n) (g α) hn.le
    simpa [a, Function.iterate_succ_apply'] using this
  exact hb (g α) α hlim (hbn.trans_le (hle (n + 1))) rfl

/-- Every open cover of `ω₁` has a closed shrinking. -/
theorem exists_closed_shrinking (U : Set (Set OmegaOne)) (hUo : ∀ u ∈ U, IsOpen u)
    (hU : ⋃₀ U = univ) :
    ∃ F : Set OmegaOne → Set OmegaOne, (∀ u ∈ U, IsClosed (F u) ∧ F u ⊆ u) ∧
      ∀ x, ∃ u ∈ U, x ∈ F u := by
  classical
  have hcov : ∀ x : OmegaOne, ∃ u ∈ U, x ∈ u := fun x ↦
    mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hU]; trivial)
  choose f hfU hxf using hcov
  have hg : ∀ x : OmegaOne, IsLim x → ∃ l, l < x ∧ Ioc l x ⊆ f x := fun x hx ↦
    exists_Ioc_subset_of_mem_nhds (((hUo _ (hfU x)).mem_nhds (hxf x))) ⟨⊥, hx.1⟩
  choose! g hgl hgs using hg
  obtain ⟨c, hc⟩ := exists_cofinal_fiber g fun x hx ↦ hgl x hx
  let S : Set OmegaOne := {x | IsLim x ∧ g x = c}
  have hSub : ∀ x ∈ S, Ioc c x ⊆ f x := fun x hx ↦ hx.2 ▸ hgs x hx.1
  have hSun : ∀ b, ∃ x ∈ S, b < x := fun b ↦ by
    obtain ⟨x, hx, hbx, hgx⟩ := hc b
    exact ⟨x, ⟨hx, hgx⟩, hbx⟩
  have hIic : IsClosed (Iic c) := isClosed_Iic
  have hIoi : IsClosed (Ioi c) := by
    have : Ioi c = (Iic c)ᶜ := by ext; simp
    rw [this]
    exact (isOpen_Iic c).isClosed_compl
  -- the compact initial segment
  obtain ⟨t, ht⟩ := (isCompact_Iic c).elim_finite_subcover (fun u : U ↦ (u : Set OmegaOne))
    (fun u ↦ hUo u u.property) (fun x _ ↦ by
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hU]; trivial)
      exact mem_iUnion.mpr ⟨⟨u, hu⟩, hxu⟩)
  obtain ⟨v, hKv, hvc, hvu⟩ := exists_subset_iUnion_closed_subset
    (ι := {i // i ∈ t}) (u := fun i : {i // i ∈ t} ↦ ((i.val : U) : Set OmegaOne)) hIic
    (fun i ↦ hUo _ i.val.property) (fun x _ ↦ Set.toFinite _) (fun x hx ↦ by
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht hx)
      exact mem_iUnion.mpr ⟨⟨i, hi⟩, hxi⟩)
  let G : Set OmegaOne → Set OmegaOne := fun u ↦
    ⋃ i ∈ {i : {i // i ∈ t} | ((i.val : U) : Set OmegaOne) = u}, v i
  have hGc : ∀ u, IsClosed (G u) := fun u ↦
    (Set.toFinite _).isClosed_biUnion fun i _ ↦ hvc i
  have hGu : ∀ u, G u ⊆ u := fun u x hx ↦ by
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    exact hi ▸ hvu i hxi
  -- the part above `c`
  obtain ⟨H, hH, hHcov⟩ : ∃ H : Set OmegaOne → Set OmegaOne,
      (∀ u ∈ U, IsClosed (H u) ∧ H u ⊆ u) ∧ ∀ x, c < x → ∃ u ∈ U, x ∈ H u := by
    by_cases hb : ∃ u₀ ∈ U, ∀ b, ∃ x ∈ S, b < x ∧ f x = u₀
    · -- one member contains everything above `c`
      obtain ⟨u₀, hu₀, hcof⟩ := hb
      have hsub : Ioi c ⊆ u₀ := fun x hx ↦ by
        obtain ⟨y, hyS, hxy, hfy⟩ := hcof x
        exact hfy ▸ hSub y hyS ⟨hx, hxy.le⟩
      refine ⟨fun u ↦ {x | u = u₀ ∧ c < x}, fun u hu ↦ ?_, fun x hx ↦ ⟨u₀, hu₀, rfl, hx⟩⟩
      by_cases hu₀' : u = u₀
      · subst hu₀'
        have heq : (fun u_1 ↦ {x : OmegaOne | u_1 = u ∧ c < x}) u = Ioi c := by ext; simp
        exact ⟨by rw [heq]; exact hIoi, fun x hx ↦ hsub hx.2⟩
      · simp [hu₀']
    · -- the least limit assigned to each member
      push Not at hb
      choose! bb hbb using hb
      let A : Set OmegaOne := {α | α ∈ S ∧ ∀ β ∈ S, β < α → f β ≠ f α}
      have hAun : ∀ b, ∃ α ∈ A, b < α := by
        by_contra hcon
        push Not at hcon
        obtain ⟨b₀, hb₀⟩ := hcon
        obtain ⟨b', hb'⟩ := bddAbove_of_countable
          (((countable_Iic b₀).image f).image bb)
        obtain ⟨x, hxS, hx⟩ := hSun (max b₀ b')
        obtain ⟨α₀, hα₀, hmin⟩ := (wellFounded_lt (α := OmegaOne)).has_min
          {β | β ∈ S ∧ f β = f x} ⟨x, hxS, rfl⟩
        have hα₀A : α₀ ∈ A := ⟨hα₀.1, fun β hβ hβα ↦ fun hfβ ↦
          hmin β ⟨hβ, hfβ.trans hα₀.2⟩ hβα⟩
        have hα₀le : α₀ ≤ b₀ := hb₀ α₀ hα₀A
        have hmem : bb (f x) ∈ bb '' (f '' Iic b₀) := ⟨f x, ⟨α₀, hα₀le, hα₀.2⟩, rfl⟩
        have := hb' hmem
        exact hbb (f x) (hfU x) x hxS ((this.trans_lt (lt_of_le_of_lt (le_max_right _ _) hx))) rfl
      refine ⟨fun u ↦ ⋃ α ∈ {α | α ∈ A ∧ f α = u}, Ioc c α, fun u hu ↦ ⟨?_, ?_⟩, ?_⟩
      · have hsub : {α | α ∈ A ∧ f α = u}.Subsingleton := by
          intro α hα α' hα'
          by_contra hne
          rcases lt_or_gt_of_ne hne with h | h
          · exact hα'.1.2 α hα.1.1 h (hα.2.trans hα'.2.symm)
          · exact hα.1.2 α' hα'.1.1 h (hα'.2.trans hα.2.symm)
        refine hsub.finite.isClosed_biUnion fun α _ ↦ ?_
        have : Ioc c α = Ioi c ∩ Iic α := rfl
        rw [this]
        exact hIoi.inter isClosed_Iic
      · intro x hx
        obtain ⟨α, hα, hxα⟩ := mem_iUnion₂.mp hx
        exact hα.2 ▸ hSub α hα.1.1 hxα
      · intro x hx
        obtain ⟨α, hαA, hxα⟩ := hAun x
        exact ⟨f α, hfU α, mem_iUnion₂.mpr ⟨α, ⟨hαA, rfl⟩, hx, hxα.le⟩⟩
  refine ⟨fun u ↦ G u ∪ H u, fun u hu ↦ ⟨(hGc u).union (hH u hu).1,
    union_subset (hGu u) (hH u hu).2⟩, fun x ↦ ?_⟩
  rcases le_or_gt x c with hx | hx
  · obtain ⟨i, hxi⟩ := mem_iUnion.mp (hKv hx)
    exact ⟨_, i.val.property, Or.inl (mem_iUnion₂.mpr ⟨i, rfl, hxi⟩)⟩
  · obtain ⟨u, hu, hxu⟩ := hHcov x hx
    exact ⟨u, hu, Or.inr hxu⟩

/-- **`ω₁` is shrinking.** -/
theorem shrinkingSpace_omegaOne : ShrinkingSpace OmegaOne :=
  shrinkingSpace_of_closed exists_closed_shrinking

end TopologyByExample.SatV2
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.OrdinalFamilyInterior
section _Consolidated_006

/-!
# Interior in the remainder of a separated omega-one family

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

universe u

variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ZeroDimensionalSpace X]

/-- Every neighborhood of the limiting point contains an infinite subfamily remainder. -/
theorem infinite_nhds_ordinal_remainder (hS : CountableSeparation X)
    (f : OmegaOne → X) (U : OmegaOne → Clopens X) (hf : ∀ a, f a ∈ U a)
    (hU : Pairwise fun a b ↦ Disjoint (U a : Set X) (U b : Set X))
    (C : OmegaOne → Clopens X) (p : ↥(closure (range f) \ range f))
    (hCov : ∀ D : Clopens X, p.val ∈ D → ∃ a, C a = D)
    (htail : ∀ a b, a ≤ b → f b ∈ C a)
    (O : Set ↥(closure (range f) \ range f)) (hO : O ∈ 𝓝 p) : O.Infinite := by
  classical
  let R := closure (range f) \ range f
  obtain ⟨W, hW, hWO⟩ := (mem_nhds_subtype R p O).mp hO
  obtain ⟨V, hVW, hV, hpV⟩ := mem_nhds_iff.mp hW
  obtain ⟨D, hD, hpD, hDV⟩ := exists_isClopen_mem_of_isOpen hV hpV
  obtain ⟨m, hm⟩ := hCov ⟨D, hD⟩ hpD
  let a : ℕ → OmegaOne := fun n ↦ (Infinite.natEmbedding (Ici m) n).val
  have hai : Function.Injective a := Subtype.val_injective.comp (Infinite.natEmbedding _).injective
  have ham (n) : m ≤ a n := (Infinite.natEmbedding (Ici m) n).property
  have hpair : Pairwise fun i j : ℕ ↦ Disjoint (U (a i) : Set X) (U (a j) : Set X) :=
    fun _ _ h ↦ hU (hai.ne h)
  let Q := closure (range (f ∘ a)) \ range (f ∘ a)
  let e : StoneCechRemainder ≃ₜ Q :=
    sequenceRemainderHomeomorph hS (f ∘ a) (U ∘ a) (fun n ↦ hf (a n)) hpair
  have hQR : Q ⊆ R := by
    change closure (range (f ∘ a)) \ range (f ∘ a) ⊆ R
    rw [range_comp]
    exact subfamily_remainder_subset f U hf hU (range a)
  have hQC : Q ⊆ (C m : Set X) := by
    apply (sdiff_subset : Q ⊆ closure (range (f ∘ a))).trans
    apply closure_minimal _ (C m).isClosed
    rintro _ ⟨n, rfl⟩
    exact htail m (a n) (ham n)
  let g : StoneCechRemainder → R := inclusion hQR ∘ e
  have hgi : Function.Injective g := (inclusion_injective hQR).comp e.injective
  have hgo : range g ⊆ O := by
    rintro _ ⟨u, rfl⟩
    apply hWO
    apply hVW
    apply hDV
    change (e u).val ∈ D
    have hc := hQC (e u).property
    simpa only [hm, Clopens.coe_mk] using hc
  exact (infinite_range_of_injective hgi).mono hgo

/-- Away from the limiting point, a separated omega-one family has countable local models. -/
theorem local_models_ordinal_remainder (hS : CountableSeparation X)
    (f : OmegaOne → X) (U : OmegaOne → Clopens X) (hf : ∀ a, f a ∈ U a)
    (hU : Pairwise fun a b ↦ Disjoint (U a : Set X) (U b : Set X))
    (C : OmegaOne → Clopens X) (p : ↥(closure (range f) \ range f))
    (hCov : ∀ D : Clopens X, p.val ∈ D → ∃ a, C a = D)
    (htail : ∀ a b, a ≤ b → f b ∈ C a)
    (x : ↥(closure (range f) \ range f)) (hxp : x ≠ p) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (g : Y → ↥(closure (range f) \ range f)),
      IsOpenEmbedding g ∧ InfiniteGdeltaInterior Y ∧ x ∈ range g := by
  have hpx : p.val ≠ x.val := fun h ↦ hxp (Subtype.ext h.symm)
  obtain ⟨D, hD, hpD, hDx⟩ := exists_isClopen_mem_of_isOpen
    (isClosed_singleton (x := x.val)).isOpen_compl hpx
  obtain ⟨m, hm⟩ := hCov ⟨D, hD⟩ hpD
  have hxC : x.val ∉ C m := by
    intro hx
    rw [hm] at hx
    exact hDx hx rfl
  exact exists_local_remainder_model hS f U hf hU (OmegaOne.countable_Iio m) (C m)
    (fun a ha ↦ htail m a (le_of_not_gt ha)) x hxC

/-- If the limiting point is a P-point of the remainder, every nonempty G-delta
has infinite interior. -/
theorem infiniteGdeltaInterior_ordinal_remainder (hS : CountableSeparation X)
    (f : OmegaOne → X) (U : OmegaOne → Clopens X) (hf : ∀ a, f a ∈ U a)
    (hU : Pairwise fun a b ↦ Disjoint (U a : Set X) (U b : Set X))
    (C : OmegaOne → Clopens X) (p : ↥(closure (range f) \ range f))
    (hCov : ∀ D : Clopens X, p.val ∈ D → ∃ a, C a = D)
    (htail : ∀ a b, a ≤ b → f b ∈ C a) (hp : SpecialPoints.IsPPoint p) :
    InfiniteGdeltaInterior ↥(closure (range f) \ range f) :=
  infiniteGdeltaInterior_of_local hp
    (infinite_nhds_ordinal_remainder hS f U hf hU C p hCov htail)
    (local_models_ordinal_remainder hS f U hf hU C p hCov htail)

end TopologyByExample.ClopenPatterns
end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.PerfectShrinking
section _Consolidated_007

/-!
# Shrinking covers in perfectly normal spaces

Follow the regular σ-shrinking criterion discussed by Yajima in
*The shrinking property of Σ-products*, Proposition 1. A countable
locally finite refinement step regroups the open sets with controlled
closures into a single shrinking.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a countably paracompact space, countably many pieces per cover member
with closures subordinate to that member suffice for a shrinking. -/
theorem shrinking_of_sigma [h : CountablyParacompactSpace X]
    (hs : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ W : Set X → ℕ → Set X, (∀ u ∈ U, ∀ n, IsOpen (W u n) ∧ closure (W u n) ⊆ u) ∧
        ∀ x, ∃ u ∈ U, ∃ n, x ∈ W u n) : ShrinkingSpace X := by
  constructor
  intro U hu hc
  obtain ⟨W, hw, hcov⟩ := hs U hu hc
  let A (n : ℕ) := ⋃ u ∈ U, W u n
  have ho : ∀ a ∈ range A, IsOpen a := by
    rintro _ ⟨n, rfl⟩
    exact isOpen_biUnion fun u h ↦ (hw u h n).1
  have ha : ⋃₀ range A = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨u, h, n, hx⟩ := hcov x
    exact mem_sUnion.mpr ⟨A n, mem_range_self n, mem_iUnion₂.mpr ⟨u, h, hx⟩⟩
  obtain ⟨V, hv, hv', hf, hr⟩ := h.locallyFinite_refinement _ (countable_range _) ho ha
  have ex (v : V) : ∃ n, v.val ⊆ A n := by
    obtain ⟨_, ⟨n, rfl⟩, hs⟩ := hr _ v.property
    exact ⟨n, hs⟩
  choose k hk using ex
  refine ⟨fun u ↦ ⋃ v : V, v.val ∩ W u (k v), fun u h ↦ ⟨?_, ?_⟩, fun x ↦ ?_⟩
  · exact isOpen_iUnion fun v ↦ (hv _ v.property).inter (hw u h _).1
  · have hl : LocallyFinite fun v : V ↦ v.val ∩ W u (k v) :=
      hf.subset fun _ ↦ inter_subset_left
    rw [hl.closure_iUnion]
    exact iUnion_subset fun v ↦ (closure_mono inter_subset_right).trans (hw u h (k v)).2
  · obtain ⟨v, h, hx⟩ := mem_sUnion.mp (hv'.symm ▸ mem_univ x : x ∈ ⋃₀ V)
    obtain ⟨u, hu, hx'⟩ := mem_iUnion₂.mp (hk ⟨v, h⟩ hx)
    exact ⟨u, hu, mem_iUnion.mpr ⟨⟨v, h⟩, hx, hx'⟩⟩

/-- Perfect normality supplies countably many closed pieces inside each open set. -/
theorem shrinking_of_perfectlyNormal [PerfectlyNormalSpace X] : ShrinkingSpace X := by
  apply shrinking_of_sigma
  intro U hu hc
  have ex (u) (h : u ∈ U) : ∃ W : ℕ → Set X,
      (∀ n, IsOpen (W n) ∧ closure (W n) ⊆ u) ∧ ∀ x ∈ u, ∃ n, x ∈ W n := by
    obtain ⟨G, ho, he⟩ := (hu u h).isClosed_compl.isGδ.eq_iInter_nat
    have sub (n) : (G n)ᶜ ⊆ u := compl_subset_comm.mp (he.subset.trans (iInter_subset G n))
    choose W hw hs ht using fun n ↦ normal_exists_closure_subset
      (ho n).isClosed_compl (hu u h) (sub n)
    refine ⟨W, fun n ↦ ⟨hw n, ht n⟩, fun x hx ↦ ?_⟩
    by_contra! hn
    apply (show x ∈ uᶜ from he.symm ▸ mem_iInter.mpr fun n ↦
      not_not.mp fun h ↦ hn n (hs n h)) hx
  choose! W ho hs using ex
  refine ⟨W, ho, fun x ↦ ?_⟩
  obtain ⟨u, h, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ U)
  exact ⟨u, h, hs u h x hx⟩

end TopologyByExample
end

end _Consolidated_007
