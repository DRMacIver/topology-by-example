/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2408.Group
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Solutions.TbeOp2421
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Basic
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Dense extensions of the rationals of the unit interval

The ingredients of the argument for TBE-OP-2408, for the group `Aut` of order automorphisms of
the set `D` of rational points of `(0, 1)`:

* `exists_act_eq`: `Aut` acts transitively on the points of `(0, 1)` outside `D` (by Cantor's
  back-and-forth theorem on the two sides of the point);
* `exists_isGδ_tendsto`: a continuous map from `D` to a Polish space has a limit along `D` at
  every point of a `Gδ` subset of the unit interval containing `D`;
* `tendsto_act`: for an equivariant map, the set of such points is `Aut`-invariant;
* `connectedSpace_of_tendsto`: a space containing a dense continuous image of `D` with limits at
  all points of `(0, 1)` is connected;
* `not_coveringDimLe_zero` and `coveringDimLe_zero_D`: a connected `T₁` space with two points
  has no covering dimension `0`, while `D` has covering dimension `0`.

The transitivity statement is the interval analogue of Lemma 3.1 of J. van Mill, *On the
`G`-compactifications of the rational numbers*, Monatsh. Math. 157 (2009). The use of the
`Gδ` set of limit points in place of van Mill's argument through the Čech–Stone compactification
of `D` (his Proposition 3.2) is a departure made for this formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Filter Topology Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2408

/-! ### Transitivity off `D` -/

/-- The points of `D` strictly between `l` and `r`. -/
def seg (l r : I) : Set D := {d | l < (d : I) ∧ (d : I) < r}

/-- A nondegenerate segment of `D` is nonempty. -/
theorem seg_nonempty {l r : I} (h : l < r) : Nonempty (seg l r) := by
  obtain ⟨z, hz, hlz, hzr⟩ := dense_D.exists_between h
  exact ⟨⟨⟨z, hz⟩, hlz, hzr⟩⟩

/-- A segment of `D` is densely ordered. -/
theorem seg_denselyOrdered (l r : I) : DenselyOrdered (seg l r) := by
  constructor
  intro x y hxy
  obtain ⟨z, hz, hxz, hzy⟩ := dense_D.exists_between (show (x : I) < y from hxy)
  exact ⟨⟨⟨z, hz⟩, x.property.1.trans hxz, hzy.trans y.property.2⟩, hxz, hzy⟩

/-- A segment of `D` has no least element. -/
theorem seg_noMinOrder (l r : I) : NoMinOrder (seg l r) := by
  constructor
  intro x
  obtain ⟨z, hz, hlz, hzx⟩ := dense_D.exists_between x.property.1
  exact ⟨⟨⟨z, hz⟩, hlz, hzx.trans x.property.2⟩, hzx⟩

/-- A segment of `D` has no greatest element. -/
theorem seg_noMaxOrder (l r : I) : NoMaxOrder (seg l r) := by
  constructor
  intro x
  obtain ⟨z, hz, hxz, hzr⟩ := dense_D.exists_between x.property.2
  exact ⟨⟨⟨z, hz⟩, x.property.1.trans hxz, hzr⟩, hxz⟩

/-- Cantor's back-and-forth theorem for two segments of `D`. -/
theorem exists_seg_orderIso {l r l' r' : I} (h : l < r) (h' : l' < r') :
    Nonempty (seg l r ≃o seg l' r') := by
  have := seg_nonempty h
  have := seg_nonempty h'
  have := seg_denselyOrdered l r
  have := seg_denselyOrdered l' r'
  have := seg_noMinOrder l r
  have := seg_noMinOrder l' r'
  have := seg_noMaxOrder l r
  have := seg_noMaxOrder l' r'
  exact Order.iso_of_countable_dense _ _

/-- The automorphism group of `D` acts transitively on the points of `(0, 1)` outside `D`. -/
theorem exists_act_eq {a b : I} (ha : a ∉ D) (hb : b ∉ D) (ha0 : 0 < a) (ha1 : a < 1)
    (hb0 : 0 < b) (hb1 : b < 1) : ∃ g : Aut, act g a = b := by
  classical
  obtain ⟨f⟩ := exists_seg_orderIso ha0 hb0
  obtain ⟨f'⟩ := exists_seg_orderIso ha1 hb1
  have hne : ∀ d : D, (d : I) ≠ a := fun d h ↦ ha (h ▸ d.property)
  have hne' : ∀ d : D, (d : I) ≠ b := fun d h ↦ hb (h ▸ d.property)
  let φ : D → D := fun d ↦
    if h : (d : I) < a then (f ⟨d, mem_D_pos d.property, h⟩ : D)
    else (f' ⟨d, lt_of_le_of_ne (not_lt.1 h) (hne d).symm, mem_D_lt_one d.property⟩ : D)
  -- `φ` sends the points below `a` exactly to the points below `b`.
  have hφ : ∀ d : D, (d : I) < a ↔ (φ d : I) < b := by
    intro d
    by_cases h : (d : I) < a
    · simp only [φ, h, true_iff, ↓reduceDIte]
      exact (f _).property.2
    · simp only [φ, h, false_iff, not_lt, ↓reduceDIte]
      exact (f' _).property.1.le
  have hmono : StrictMono φ := by
    intro x y hxy
    by_cases hx : (x : I) < a <;> by_cases hy : (y : I) < a
    · simp only [φ, hx, hy, ↓reduceDIte]
      exact f.strictMono (show (⟨x, _⟩ : seg 0 a) < ⟨y, _⟩ from hxy)
    · change ((φ x : D) : I) < φ y
      exact lt_of_lt_of_le ((hφ x).1 hx) (not_lt.1 ((hφ y).not.1 hy))
    · exact absurd (lt_trans (show (x : I) < y from hxy) hy) hx
    · simp only [φ, hx, hy, ↓reduceDIte]
      exact f'.strictMono (show (⟨x, _⟩ : seg a 1) < ⟨y, _⟩ from hxy)
  have hsurj : Surjective φ := by
    intro y
    rcases lt_or_gt_of_ne (hne' y) with hy | hy
    · set x := f.symm ⟨y, mem_D_pos y.property, hy⟩
      refine ⟨x, ?_⟩
      simp only [φ]
      split_ifs with h
      · exact congr_arg Subtype.val (f.apply_symm_apply ⟨y, mem_D_pos y.property, hy⟩)
      · exact absurd x.property.2 h
    · set x := f'.symm ⟨y, hy, mem_D_lt_one y.property⟩
      refine ⟨x, ?_⟩
      simp only [φ]
      split_ifs with h
      · exact absurd h (not_lt.2 x.property.1.le)
      · exact congr_arg Subtype.val (f'.apply_symm_apply ⟨y, hy, mem_D_lt_one y.property⟩)
  let g : Aut := hmono.orderIsoOfSurjective φ hsurj
  have hg : ∀ d, g d = φ d := fun _ ↦ rfl
  refine ⟨g, ?_⟩
  rcases lt_trichotomy (act g a) b with hlt | heq | hgt
  · obtain ⟨y, hy, h1, h2⟩ := dense_D.exists_between hlt
    set d := g.symm ⟨y, hy⟩
    have hd : g d = ⟨y, hy⟩ := g.apply_symm_apply _
    have had : a < d := by
      rw [← (strictMono_act g).lt_iff_lt, act_apply, hd]
      exact h1
    have : (φ d : I) < b := by rw [← hg, hd]; exact h2
    exact absurd ((hφ d).2 this) (not_lt.2 had.le)
  · exact heq
  · obtain ⟨y, hy, h1, h2⟩ := dense_D.exists_between hgt
    set d := g.symm ⟨y, hy⟩
    have hd : g d = ⟨y, hy⟩ := g.apply_symm_apply _
    have hda : (d : I) < a := by
      rw [← (strictMono_act g).lt_iff_lt, act_apply, hd]
      exact h2
    have : (φ d : I) < b := (hφ d).1 hda
    rw [← hg, hd] at this
    exact absurd h1 (not_lt.2 this.le)

/-! ### Limits of the embedding along `D` -/

section Limits

variable {Y : Type*} [TopologicalSpace Y]

/-- For a continuous map from `D` to a Polish space, the points of the unit interval at which
it has a limit along `D` contain a `Gδ` set containing `D`. -/
theorem exists_isGδ_tendsto [PolishSpace Y] {e : D → Y} (he : Continuous e) :
    ∃ S : Set I, IsGδ S ∧ D ⊆ S ∧
      ∀ x ∈ S, ∃ y, Tendsto e (comap Subtype.val (𝓝 x)) (𝓝 y) := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable Y
  let U : ℕ → Set I := fun n ↦ ⋃₀ {V | IsOpen V ∧
    ∀ a b : D, (a : I) ∈ V → (b : I) ∈ V → dist (e a) (e b) < 1 / (n + 1)}
  refine ⟨⋂ n, U n, IsGδ.iInter_of_isOpen fun n ↦ isOpen_sUnion fun V hV ↦ hV.1, ?_, ?_⟩
  · intro x hx
    refine mem_iInter.2 fun n ↦ ?_
    have hε : (0 : ℝ) < 1 / (n + 1) / 2 := by positivity
    have hmem : e ⁻¹' Metric.ball (e ⟨x, hx⟩) (1 / (n + 1) / 2) ∈ 𝓝 (⟨x, hx⟩ : D) :=
      he.continuousAt (Metric.ball_mem_nhds _ hε)
    obtain ⟨u, hu, hsub⟩ := (mem_nhds_subtype D _ _).1 hmem
    obtain ⟨V, hVu, hVo, hxV⟩ := mem_nhds_iff.1 hu
    refine ⟨V, ⟨hVo, fun a b ha hb ↦ ?_⟩, hxV⟩
    have ha' := hsub (hVu ha)
    have hb' := hsub (hVu hb)
    simp only [mem_preimage, Metric.mem_ball] at ha' hb'
    calc dist (e a) (e b) ≤ dist (e a) (e ⟨x, hx⟩) + dist (e b) (e ⟨x, hx⟩) :=
          dist_triangle_right _ _ _
      _ < 1 / (n + 1) / 2 + 1 / (n + 1) / 2 := add_lt_add ha' hb'
      _ = 1 / (n + 1) := add_halves _
  · intro x hx
    have hne : (comap (Subtype.val : D → I) (𝓝 x)).NeBot :=
      mem_closure_iff_comap_neBot.1 (dense_D.closure_eq ▸ mem_univ x)
    have hcau : Cauchy (map e (comap (Subtype.val : D → I) (𝓝 x))) := by
      refine Metric.cauchy_iff.2 ⟨inferInstance, fun ε hε ↦ ?_⟩
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      obtain ⟨V, ⟨hVo, hV⟩, hxV⟩ := mem_sUnion.1 (mem_iInter.1 hx n)
      refine ⟨e '' (Subtype.val ⁻¹' V), image_mem_map (preimage_mem_comap (hVo.mem_nhds hxV)),
        ?_⟩
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      exact (hV a b ha hb).trans hn
    exact CompleteSpace.complete hcau

/-- The set of points with a limit is invariant under the action. -/
theorem tendsto_act {actY : Aut → Y → Y} (hcont : ∀ g, Continuous (actY g)) {e : D → Y}
    (heq : ∀ g d, e (actD g d) = actY g (e d)) {x : I} {y : Y}
    (h : Tendsto e (comap Subtype.val (𝓝 x)) (𝓝 y)) (g : Aut) :
    Tendsto e (comap Subtype.val (𝓝 (act g x))) (𝓝 (actY g y)) := by
  have he : e = fun d ↦ actY g (e (g⁻¹ d)) := by
    funext d
    rw [← heq]
    exact congr_arg e (g.apply_inv_self d).symm
  rw [he]
  refine ((hcont g).tendsto y).comp (h.comp (tendsto_comap_iff.2 ?_))
  have : ((Subtype.val : D → I) ∘ fun d ↦ g⁻¹ d) = act g⁻¹ ∘ Subtype.val := by
    funext d
    exact (act_apply g⁻¹ d).symm
  rw [this]
  exact ((continuous_act g⁻¹).tendsto' (act g x) x (act_inv_act g x)).comp tendsto_comap

/-- If a continuous map from `D` with dense range has a limit at every point of `(0, 1)`,
its target is connected. -/
theorem connectedSpace_of_tendsto [T3Space Y] {e : D → Y} (he : Continuous e)
    (hd : DenseRange e)
    (hlim : ∀ x : I, 0 < x → x < 1 → ∃ y, Tendsto e (comap Subtype.val (𝓝 x)) (𝓝 y)) :
    ConnectedSpace Y := by
  let i : D → Ioo (0 : I) 1 := fun d ↦ ⟨d, mem_D_pos d.property, mem_D_lt_one d.property⟩
  have hi : IsDenseInducing i := by
    refine ⟨(IsInducing.of_comp_iff IsInducing.subtypeVal).1 IsInducing.subtypeVal, ?_⟩
    have : range i = Subtype.val ⁻¹' D := by
      ext x
      exact ⟨fun ⟨d, hd⟩ ↦ hd ▸ d.property, fun hx ↦ ⟨⟨x, hx⟩, rfl⟩⟩
    rw [DenseRange, this]
    exact dense_D.preimage isOpen_Ioo.isOpenMap_subtypeVal
  have hcont : Continuous (hi.extend e) := by
    refine hi.continuous_extend fun b ↦ ?_
    rw [nhds_subtype, comap_comap]
    exact hlim b b.property.1 b.property.2
  have hconn : ConnectedSpace (Ioo (0 : I) 1) := Subtype.connectedSpace (isConnected_Ioo (by simp))
  have hsub : range e ⊆ range (hi.extend e) := by
    rintro _ ⟨d, rfl⟩
    exact ⟨i d, hi.extend_eq he d⟩
  rw [connectedSpace_iff_univ, ← (hd.mono hsub).closure_eq]
  exact (isConnected_range hcont).closure

end Limits

/-! ### Dimension -/

/-- A connected `T₁` space with two distinct points does not have covering dimension `0`. -/
theorem not_coveringDimLe_zero {Y : Type*} [TopologicalSpace Y] [T1Space Y] [ConnectedSpace Y]
    {y₁ y₂ : Y} (hne : y₁ ≠ y₂) : ¬ CoveringDimLe 0 Y := by
  intro h
  obtain ⟨O, hO, h₁, h₂⟩ := TbeOp2421.exists_isClopen_of_coveringDimLe_zero h isClosed_singleton
    isClosed_singleton (disjoint_singleton.2 hne)
  have hOu := hO.eq_univ ⟨y₁, h₁ rfl⟩
  exact disjoint_left.1 h₂ (hOu ▸ mem_univ y₂) rfl

/-- The rationals of the unit interval have covering dimension `0`. -/
theorem coveringDimLe_zero_D : CoveringDimLe 0 D := by
  have := TbeOp1242.zeroDimensionalSpace_of_countable (X := D)
  intro k U hUo hUcov
  obtain ⟨V, hVo, hVU, hVcov, hord⟩ :=
    TopologyByExample.PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := D)
      k U hUo hUcov
  exact ⟨k, V, fun j ↦ ⟨hVo j, j, hVU j⟩, hVcov, hord⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2408
