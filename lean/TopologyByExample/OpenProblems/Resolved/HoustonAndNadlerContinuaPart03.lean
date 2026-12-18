/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Tactic
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Piecewise
import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Subpath
public import Mathlib.Analysis.CStarAlgebra.Classes
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.Theorems.Consolidated.TbeOp4204
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer009

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.HoustonAndNadlerContinuaPart03`

Split from `TopologyByExample.OpenProblems.Resolved.HoustonAndNadlerContinua`
(10 open-problem solution section(s)) for parallel compilation.

This file was refactored by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp2472/Grid.lean
section _Consolidated_005

/-!
# A connected relation on the simple triod

The relation is a polygonal path in the square of the triod. Positions are recorded on a grid
in quarter units. Its blue coordinate covers all three arms. Its red coordinate misses the
upper endpoint, and the path avoids its reflection across the diagonal.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2472

open HoustonAndNadlerContinua (simpleTriodSet)

private abbrev Point := ℤ × ℤ
private abbrev PairPos := Point × Point
private abbrev Box := PairPos × PairPos

private def horiz (a b : ℤ) : Point × Point := ((a, 0), (b, 0))

private def vert (a b : ℤ) : Point × Point := ((0, a), (0, b))

private def box (red blue : Point × Point) : Box := ((red.1, blue.1), (red.2, blue.2))

-- Consecutive boxes meet. In a box only one token moves, along one straight arm.
private def route : Fin 13 → Box := ![
  box (horiz (-2) (-2)) (horiz (-4) (-3)),
  box (horiz (-2) (-1)) (horiz (-3) (-3)),
  box (horiz (-1) (-1)) (horiz (-3) (-2)),
  box (horiz (-1) 0) (horiz (-2) (-2)),
  box (horiz 0 0) (horiz (-2) (-1)),
  box (vert 0 1) (horiz (-1) (-1)),
  box (vert 1 1) (horiz (-1) 4),
  box (vert 0 1) (horiz 2 2),
  box (horiz (-2) 0) (horiz 2 2),
  box (horiz (-2) (-2)) (horiz 1 2),
  box (horiz (-4) (-2)) (horiz 1 1),
  box (horiz (-4) (-4)) (horiz 0 1),
  box (horiz (-4) (-4)) (vert 0 4)]

private def withinArms (a b : Point) : Prop :=
  (a.2 = 0 ∧ b.2 = 0 ∧ -4 ≤ a.1 ∧ b.1 ≤ 4) ∨
  (a.1 = 0 ∧ b.1 = 0 ∧ 0 ≤ a.2 ∧ b.2 ≤ 4)

private instance (a b : Point) : Decidable (withinArms a b) := by
  unfold withinArms
  infer_instance

private theorem route_valid (i : Fin 13) :
    (route i).1 ≤ (route i).2 ∧
      withinArms (route i).1.1 (route i).2.1 ∧ withinArms (route i).1.2 (route i).2.2 := by
  decide +revert

private noncomputable def scale (a : Point) : ℝ × ℝ := (a.1 / 4, a.2 / 4)

private theorem scale_le {a b : Point} : scale a ≤ scale b ↔ a ≤ b := by
  norm_num [scale, Prod.le_def, div_le_div_iff_of_pos_right]

private noncomputable def grid (a : PairPos) := (scale a.1, scale a.2)

private theorem grid_le {a b : PairPos} : grid a ≤ grid b ↔ a ≤ b := by
  exact and_congr scale_le scale_le

private noncomputable def segmentBox (i : Fin 13) := Icc (grid (route i).1) (grid (route i).2)

private noncomputable def pathSet := ⋃ i, segmentBox i

private theorem inside {a b : Point} (h : withinArms a b) {x : ℝ × ℝ}
    (hl : scale a ≤ x) (hu : x ≤ scale b) : x ∈ simpleTriodSet := by
  rcases a with ⟨ax, ay⟩
  rcases b with ⟨bx, by'⟩
  rcases x with ⟨x, y⟩
  change (0 ≤ x ∧ x ≤ 1 ∧ y = 0) ∨ (-1 ≤ x ∧ x ≤ 0 ∧ y = 0) ∨
    (x = 0 ∧ 0 ≤ y ∧ y ≤ 1)
  change (ax : ℝ) / 4 ≤ x ∧ (ay : ℝ) / 4 ≤ y at hl
  change x ≤ (bx : ℝ) / 4 ∧ y ≤ (by' : ℝ) / 4 at hu
  rcases h with ⟨rfl, rfl, ha, hb⟩ | ⟨rfl, rfl, ha, hb⟩
  · have hax : (-4 : ℝ) ≤ ax := by exact_mod_cast ha
    have hbx : (bx : ℝ) ≤ 4 := by exact_mod_cast hb
    by_cases hx : 0 ≤ x
    · left; push_cast at *; exact ⟨hx, by linarith, by linarith⟩
    · right; left; push_cast at *; exact ⟨by linarith, le_of_not_ge hx, by linarith⟩
  · have hay : (0 : ℝ) ≤ ay := by exact_mod_cast ha
    have hby : (by' : ℝ) ≤ 4 := by exact_mod_cast hb
    right; right; push_cast at *; exact ⟨by linarith, by linarith, by linarith⟩

private theorem triod_pair {p} (hp : p ∈ pathSet) :
    p.1 ∈ simpleTriodSet ∧ p.2 ∈ simpleTriodSet := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp hp
  have h := route_valid i
  exact ⟨inside h.2.1 hi.1.1 hi.2.1, inside h.2.2 hi.1.2 hi.2.2⟩

private theorem path_connected : IsConnected pathSet := by
  apply IsConnected.iUnion_of_chain
  · intro i
    have h := grid_le.mpr (route_valid i).1
    change IsConnected (Icc _ _)
    rw [← Icc_prod_Icc, ← Icc_prod_Icc, ← Icc_prod_Icc]
    exact ((isConnected_Icc h.1.1).prod (isConnected_Icc h.1.2)).prod
      ((isConnected_Icc h.2.1).prod (isConnected_Icc h.2.2))
  · intro i
    let j := Order.succ i
    have h : (route i).1 ⊔ (route j).1 ≤ (route i).2 ⊓ (route j).2 := by
      change (route i).1 ⊔ (route (Order.succ i)).1 ≤
        (route i).2 ⊓ (route (Order.succ i)).2
      decide +revert
    refine ⟨grid ((route i).1 ⊔ (route j).1), ?_, ?_⟩
    · exact ⟨grid_le.mpr le_sup_left, grid_le.mpr (h.trans inf_le_left)⟩
    · exact ⟨grid_le.mpr le_sup_right, grid_le.mpr (h.trans inf_le_right)⟩

private theorem path_no_swap {p} (hp : p ∈ pathSet) (hq : p.swap ∈ pathSet) : False := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp hp
  obtain ⟨j, hj⟩ := mem_iUnion.mp hq
  have bad : ∀ i j : Fin 13, ¬ ((route i).1 ≤ (route j).2.swap ∧
      (route j).1 ≤ (route i).2.swap) := by decide
  apply bad i j
  exact ⟨grid_le.mp ⟨hi.1.1.trans hj.2.2, hi.1.2.trans hj.2.1⟩,
    grid_le.mp ⟨hj.1.1.trans hi.2.2, hj.1.2.trans hi.2.1⟩⟩

private theorem blue_covered (p : simpleTriodSet) :
    ∃ i : Fin 13, scale (route i).1.2 ≤ p.val ∧ p.val ≤ scale (route i).2.2 := by
  obtain ⟨⟨x, y⟩, hx⟩ := p
  change ∃ i, scale (route i).1.2 ≤ (x, y) ∧ (x, y) ≤ scale (route i).2.2
  change (0 ≤ x ∧ x ≤ 1 ∧ y = 0) ∨ (-1 ≤ x ∧ x ≤ 0 ∧ y = 0) ∨
    (x = 0 ∧ 0 ≤ y ∧ y ≤ 1) at hx
  rcases hx with ⟨h₁, h₂, rfl⟩ | ⟨h₁, h₂, rfl⟩ | ⟨rfl, h₁, h₂⟩
  · refine ⟨6, ?_⟩
    norm_num [route, box, horiz, vert, scale, Prod.le_def]
    grind
  · by_cases h₃ : x ≤ -3 / 4
    · refine ⟨0, ?_⟩
      norm_num [route, box, horiz, vert, scale, Prod.le_def]
      grind
    by_cases h₄ : x ≤ -2 / 4
    · refine ⟨2, ?_⟩
      norm_num [route, box, horiz, vert, scale, Prod.le_def]
      grind
    by_cases h₅ : x ≤ -1 / 4
    · refine ⟨4, ?_⟩
      norm_num [route, box, horiz, vert, scale, Prod.le_def]
      grind
    refine ⟨6, ?_⟩
    norm_num [route, box, horiz, vert, scale, Prod.le_def]
    grind
  · refine ⟨12, ?_⟩
    norm_num [route, box, horiz, vert, scale, Prod.le_def]
    grind

/-- An oriented continuum in the square of the triod covers all blue positions, omits a
red endpoint, and is disjoint from its coordinate transpose. -/
theorem triod_relation :
    ∃ (K : Set (simpleTriodSet × simpleTriodSet)) (o : simpleTriodSet),
      IsCompact K ∧ IsConnected K ∧ (∀ y, ∃ x, (x, y) ∈ K) ∧
      (∀ p ∈ K, p.1 ≠ o) ∧ (∀ p ∈ K, p.swap ∉ K) := by
  let v (p : simpleTriodSet × simpleTriodSet) := (p.1.val, p.2.val)
  let K := v ⁻¹' pathSet
  have he : IsEmbedding v := IsEmbedding.subtypeVal.prodMap IsEmbedding.subtypeVal
  have hcover : v '' K = pathSet := by
    apply Subset.antisymm (image_preimage_subset _ _)
    intro p hp
    exact ⟨(⟨p.1, (triod_pair hp).1⟩, ⟨p.2, (triod_pair hp).2⟩), hp, rfl⟩
  let o : simpleTriodSet := ⟨(0, 1), Or.inr (Or.inr ⟨rfl, zero_le_one, le_rfl⟩)⟩
  refine ⟨K, o, ?_, ?_, ?_, ?_, fun _ hp hsw => path_no_swap hp hsw⟩
  · rw [he.isCompact_iff, hcover]
    exact isCompact_iUnion fun _ => isCompact_Icc
  · refine ⟨?_, he.isInducing.isPreconnected_image.mp (hcover ▸ path_connected.isPreconnected)⟩
    obtain ⟨p, hp⟩ := path_connected.nonempty
    rw [← hcover] at hp
    obtain ⟨q, hq, -⟩ := hp
    exact ⟨q, hq⟩
  · intro y
    obtain ⟨i, hl, hu⟩ := blue_covered y
    let x := scale (route i).1.1
    have h := (grid_le.mpr (route_valid i).1).1
    have hp : (x, y.val) ∈ pathSet := mem_iUnion.mpr ⟨i, ⟨⟨le_rfl, hl⟩, ⟨h, hu⟩⟩⟩
    exact ⟨⟨x, (triod_pair hp).1⟩, hp⟩
  · rintro ⟨x, y⟩ hp rfl
    obtain ⟨i, hi⟩ := mem_iUnion.mp hp
    have bound : ∀ j : Fin 13, (route j).2.1.2 ≤ 1 := by decide
    have hb : (((route i).2.1.2 : ℤ) : ℝ) ≤ 1 := by exact_mod_cast bound i
    have hu := hi.2.1.2
    change 1 ≤ (((route i).2.1.2 : ℤ) : ℝ) / 4 at hu
    linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp2472

end
end _Consolidated_005

-- Source: TbeOp3608/Cross.lean
section _Consolidated_006

/-!
# A four-sheeted covering of a figure eight

The preimage of the two coordinate circles under coordinatewise squaring in the torus
consists of two horizontal and two vertical circles.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3608

/-- The ambient product of two circles. -/
abbrev Torus := Circle × Circle

/-- The two coordinate circles in the torus. -/
def cross : Set Torus := {q | q.1 = 1 ∨ q.2 = 1}

/-- The coordinatewise squaring map. -/
abbrev sqMap : Torus →* Torus := powMonoidHom 2

/-- The inverse image of the two circles contains four circles. -/
def grid : Set Torus := sqMap ⁻¹' cross

/-- The restricted four-sheeted covering map. -/
def cover : ↥grid → ↥cross := cross.restrictPreimage sqMap

private theorem connected_gridlines (S : Set Circle) (hS : S.Nonempty) :
    IsConnected {q : Torus | q.1 ∈ S ∨ q.2 ∈ S} := by
  obtain ⟨a, ha⟩ := hS
  let X := {q : Torus | q.1 ∈ S ∨ q.2 ∈ S}
  let C := connectedComponentIn X (a, a)
  have haa : (a, a) ∈ C := mem_connectedComponentIn (show (a,a) ∈ X from Or.inl ha)
  have hline {f : Circle → Torus} (hf : Continuous f) (hX : ∀ t, f t ∈ X)
      {b : Circle} (hb : f b ∈ C) : ∀ t, f t ∈ C := by
    intro t
    change f t ∈ connectedComponentIn X (a, a)
    rw [connectedComponentIn_eq hb]
    exact (isPreconnected_range hf).subset_connectedComponentIn (mem_range_self b)
      (range_subset_iff.mpr hX) (mem_range_self t)
  have hvert (y : Circle) : (a, y) ∈ C :=
    hline (f := Prod.mk a) (continuous_const.prodMk continuous_id) (fun _ ↦ Or.inl ha) haa y
  have hhor (x : Circle) : (x, a) ∈ C :=
    hline (f := fun t ↦ (t, a)) (continuous_id.prodMk continuous_const) (fun _ ↦ Or.inr ha) haa x
  have hXC : X ⊆ C := by
    rintro ⟨x,y⟩ (hx | hy)
    · exact hline (f := Prod.mk x) (continuous_const.prodMk continuous_id)
        (fun _ ↦ Or.inl hx) (hhor x) y
    · exact hline (f := fun t ↦ (t, y)) (continuous_id.prodMk continuous_const)
        (fun _ ↦ Or.inr hy) (hvert y) x
  have eq := hXC.antisymm (connectedComponentIn_subset X (a, a))
  change IsConnected X
  rw [eq]
  exact isConnected_connectedComponentIn_iff.mpr (show (a,a) ∈ X from Or.inl ha)

/-- The two coordinate circles form a compact, nondegenerate metric continuum. -/
theorem metric_cross : IsMetricContinuum ↥cross := by
  have hc : IsClosed cross := (isClosed_eq continuous_fst continuous_const).union
    (isClosed_eq continuous_snd continuous_const)
  have : IsConnected cross := connected_gridlines {1} (singleton_nonempty 1)
  refine ⟨⟨?_, isCompact_iff_compactSpace.mp hc.isCompact, isConnected_iff_connectedSpace.mp this,
    inferInstance⟩, inferInstance⟩
  exact ⟨⟨⟨(-1, 1), Or.inr rfl⟩, ⟨(1, 1), Or.inl rfl⟩, fun h ↦
    Circle.neg_ne_self 1 (congrArg (fun z : ↥cross ↦ z.val.1) h)⟩⟩

/-- The square grid in the fourfold cover is a compact, nondegenerate metric continuum. -/
theorem metric_grid : IsMetricContinuum ↥grid := by
  have hc : IsClosed cross := (isClosed_eq continuous_fst continuous_const).union
    (isClosed_eq continuous_snd continuous_const)
  have hg : IsClosed grid := hc.preimage (continuous_pow 2)
  have hconn : IsConnected grid := connected_gridlines {a : Circle | a ^ 2 = 1}
    ⟨1, one_pow 2⟩
  refine ⟨⟨?_, isCompact_iff_compactSpace.mp hg.isCompact, isConnected_iff_connectedSpace.mp hconn,
    inferInstance⟩, inferInstance⟩
  exact ⟨⟨⟨(-1, 1), Or.inr (one_pow 2)⟩, ⟨(1, 1), Or.inl (one_pow 2)⟩, fun h ↦
    Circle.neg_ne_self 1 (congrArg (fun z : ↥grid ↦ z.val.1) h)⟩⟩

/-- The two square roots of the square of a point on the circle are an antipodal pair. -/
theorem circle_square_eq {a b : Circle} : a ^ 2 = b ^ 2 ↔ a = b ∨ a = -b := by
  rw [← Circle.coe_inj, Circle.coe_pow, Circle.coe_pow, sq_eq_sq_iff_eq_or_eq_neg]
  simp only [Circle.coe_inj, ← Circle.coe_neg]

/-- Every point of the circle has a square root. -/
theorem square_surjective : Surjective (fun z : Circle ↦ z ^ 2) :=
  (Circle.isQuotientCoveringMap_npow 2).surjective

private theorem sq_fiber (q : Torus) :
    (sqMap ⁻¹' {sqMap q}) = ({q.1, -q.1} : Set Circle) ×ˢ {q.2, -q.2} := by
  ext ⟨a,b⟩
  change ((a ^ 2, b ^ 2) = (q.1 ^ 2, q.2 ^ 2)) ↔ _
  simp only [Prod.ext_iff, circle_square_eq, mem_prod, mem_insert_iff, mem_singleton_iff]

/-- Squaring both coordinates is surjective on the full torus. -/
theorem sqMap_surjective : Surjective sqMap := by
  rintro ⟨a, b⟩
  obtain ⟨x, rfl⟩ := square_surjective a
  obtain ⟨y, rfl⟩ := square_surjective b
  exact ⟨(x,y), rfl⟩

private theorem covering_sqMap : _root_.IsCoveringMap sqMap := by
  have hq : IsQuotientMap sqMap := .of_surjective_continuous sqMap_surjective (continuous_pow 2)
  apply (hq.isQuotientCoveringMap_of_isDiscrete_ker_monoidHom ?_).isCoveringMap
  apply Set.Finite.isDiscrete
  have hf := sq_fiber (1, 1)
  change (sqMap ⁻¹' {((1 : Circle), (1 : Circle))}).Finite
  rw [show ((1 : Circle), (1 : Circle)) = sqMap (1, 1) by simp [sqMap], hf]
  exact (toFinite _).prod (toFinite _)

/-- The grid projects onto the figure eight as a genuine four-fold covering. -/
theorem cover_four : HoustonAndNadlerContinua.IsKFoldCoveringMap 4 cover := by
  have hcov := covering_sqMap.restrictPreimage cross
  refine ⟨⟨hcov.continuous, ?_, ?_⟩, ?_⟩
  · rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := sqMap_surjective y
    exact ⟨⟨x, hy⟩, rfl⟩
  · intro y
    obtain ⟨hd, U, hy, hU, _, e, he⟩ := hcov y
    exact ⟨U, cover ⁻¹' {y}, inferInstance, hU, hy, hd, e, he⟩
  · rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := sqMap_surjective y
    let A := cover ⁻¹' {(⟨sqMap x, hy⟩ : ↥cross)}
    have hi : Subtype.val '' A = sqMap ⁻¹' {sqMap x} := by
      ext a
      constructor
      · rintro ⟨b, hb, rfl⟩
        exact congrArg Subtype.val (show cover b = _ from hb)
      · intro ha
        have he : sqMap a = sqMap x := ha
        exact ⟨⟨a, show sqMap a ∈ cross from he.symm ▸ hy⟩, Subtype.ext he, rfl⟩
    rw [sq_fiber] at hi
    have h₁ : A.Finite := (finite_image_iff Subtype.val_injective.injOn).mp
      (hi ▸ (toFinite _).prod (toFinite _))
    refine ⟨h₁, ?_⟩
    change A.ncard = 4
    rw [← ncard_image_of_injective A Subtype.val_injective, hi, ncard_prod,
      ncard_pair (Circle.neg_ne_self x.1).symm, ncard_pair (Circle.neg_ne_self x.2).symm]

end TopologyByExample.OpenProblems.Solutions.TbeOp3608

end
end _Consolidated_006

-- Source: TbeOp4445/Comb.lean
section _Consolidated_008

/-!
# Superstability in the comb continuum

At the midpoint of the limiting tooth the identity can be approximated by maps omitting
the entire tooth. Yet every connected family based at the identity has another member
whose image contains that midpoint. The proof uses boundary bumping in the parameter
continuum and the intermediate value theorem on part of the limiting tooth.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Metric Topology Filter TopologicalSpace
open TopologyByExample.CombSpace
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4445.Comb

/-- The midpoint of the nonisolated tooth of the comb. -/
noncomputable def midpoint : CombSpace :=
  ⟨(0, 1 / 2), Or.inr ⟨zero_mem_teeth, by constructor <;> norm_num⟩⟩

/-- The comb is a nondegenerate compact connected metric space. -/
theorem continuum : IsMetricContinuum CombSpace :=
  ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

/-- Truncate horizontal coordinates from below at the abscissa of the nth tooth. -/
private noncomputable def push (n : ℕ) (p : CombSpace) : CombSpace :=
  let r := 1 / ((n : ℝ) + 1)
  ⟨(max p.val.1 r, p.val.2), by
    rcases p.property with h | h
    · exact Or.inl ⟨⟨h.1.1.trans (le_max_left ..), max_le h.1.2 (one_div_succ_mem_Icc n).2⟩, h.2⟩
    · refine Or.inr ⟨?_, h.2⟩
      change max p.val.1 r ∈ teeth
      rcases max_choice p.val.1 r with hmax | hmax
      · simpa only [hmax] using h.1
      · exact hmax.symm ▸ one_div_succ_mem_teeth n⟩

/-- There are arbitrarily small perturbations of the identity missing the midpoint. -/
theorem unstable : IsUnstableMapAt id midpoint := by
  refine ⟨continuous_id, fun ε hε => ?_⟩
  obtain ⟨n, hn⟩ := (tendsto_one_div_add_atTop_nhds_zero_nat.eventually
    (gt_mem_nhds hε)).exists
  let r := 1 / ((n : ℝ) + 1)
  have hr : 0 < r := by dsimp only [r]; positivity
  have hrε : r < ε := hn
  refine ⟨push n, ?_, ?_, ?_⟩
  · exact (((continuous_fst.comp continuous_subtypeVal).max continuous_const).prodMk
      (continuous_snd.comp continuous_subtypeVal)).subtype_mk _
  · intro x
    change max (dist x.val.1 (max x.val.1 r)) (dist x.val.2 x.val.2) < ε
    have hx : 0 ≤ x.val.1 := x.property.elim (fun h => h.1.1) (fun h => (teeth_subset_Icc h.1).1)
    rw [max_lt_iff, dist_self, Real.dist_eq, abs_lt]
    exact ⟨⟨by grind, by grind⟩, hε⟩
  · rintro ⟨x, hx⟩
    have he : max x.val.1 r = 0 := congrArg (fun z : CombSpace => z.val.1) hx
    exact hr.not_ge (le_max_right x.val.1 r |>.trans he.le)

private noncomputable def segment (t : unitInterval) : CombSpace :=
  ⟨(0, 1 / 4 + (t : ℝ) / 2), Or.inr ⟨zero_mem_teeth, by
    constructor <;> linarith [t.property.1, t.property.2]⟩⟩

private theorem continuous_segment : Continuous segment := by
  unfold segment
  fun_prop

/-- A connected family of perturbations starting at the identity cannot miss the midpoint
at every other parameter. -/
theorem superstable : ¬ IsPseudoUnstablePoint midpoint := by
  rintro ⟨C, tC, a, F, hC, hF, ha, hmiss⟩
  have : Nontrivial C := hC.1.1
  have : CompactSpace C := hC.1.2.1
  have : ConnectedSpace C := hC.1.2.2.1
  have : MetrizableSpace C := hC.2
  let : MetricSpace C := metrizableSpaceMetric C
  obtain ⟨δ, hδ, hclose⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous hF) (1 / 8 : ℝ) (by norm_num)
  have hball (x : CombSpace) {z : C} (hz : z ∈ ball a δ) :
      dist (F (x, z)).val.2 x.val.2 < 1 / 8 := by
    have hh := @hclose (x, z) (x, a) (by simpa [Prod.dist_eq] using hz)
    rw [ha x] at hh
    exact (le_max_right _ _).trans_lt hh
  obtain ⟨D, haD, hDsub, _, hDc, hDn⟩ :=
    MillerTheory.exists_local_subcontinuum isClosed_univ isPreconnected_univ
      (fun h => not_subsingleton C (Set.subsingleton_of_univ_subsingleton h)) (mem_univ a)
      (ball_mem_nhds a hδ)
  have : PreconnectedSpace D := isPreconnected_iff_preconnectedSpace.mp hDc
  obtain ⟨b, hbD, hba⟩ : ∃ b ∈ D, b ≠ a := by
    by_contra! hall
    exact hDn (fun x hx y hy => (hall x hx).trans (hall y hy).symm)
  let G (z : unitInterval × D) := (F (segment z.1, z.2.val)).val
  have hG : Continuous G := continuous_subtypeVal.comp (hF.comp
    ((continuous_segment.comp continuous_fst).prodMk (continuous_subtypeVal.comp continuous_snd)))
  have hheight (t : unitInterval) (z : D) :
      |(G (t, z)).2 - (1 / 4 + (t : ℝ) / 2)| < 1 / 8 :=
    hball _ (hDsub z.property).2
  have hfst (t : unitInterval) (z : D) : (G (t, z)).1 = 0 := by
    have he := fst_eq_of_isPreconnected (isPreconnected_range hG)
      (fun _ ⟨w, hw⟩ => hw ▸ (F (segment w.1, w.2.val)).property) (by
        rintro _ ⟨⟨u, v⟩, rfl⟩
        linarith [(abs_lt.mp (hheight u v)).1, u.property.1])
      (mem_range_self (t, z)) (mem_range_self (0, ⟨a, haD⟩))
    simpa [G, ha, segment] using he
  let b' : D := ⟨b, hbD⟩
  let g (t : unitInterval) := (G (t, b')).2
  have hg : Continuous g := continuous_snd.comp (hG.comp (continuous_id.prodMk continuous_const))
  have hlo := (abs_lt.mp (hheight 0 b')).2
  have hhi := (abs_lt.mp (hheight 1 b')).1
  have hmid : (1 / 2 : ℝ) ∈ Set.Icc (g 0) (g 1) := by
    change (G (0, b')).2 ≤ 1 / 2 ∧ 1 / 2 ≤ (G (1, b')).2
    norm_num at hlo hhi
    constructor <;> linarith
  obtain ⟨u, hu⟩ := (isPreconnected_range hg).Icc_subset (mem_range_self 0) (mem_range_self 1) hmid
  exact hmiss (segment u) b hba (Subtype.ext (Prod.ext (hfst u b') hu))

end TopologyByExample.OpenProblems.Solutions.TbeOp4445.Comb

end
end _Consolidated_008

-- Source: TbeOp2472.lean
section _Consolidated_012

/-!
# TBE-OP-2472: a metric simple triod whose surjective semispan exceeds its surjective span

We disprove `HoustonAndNadlerContinua.LelekSimpleTriodSurjectiveSpanEqualsSurjectiveSemiSpan`,
the question attributed to Lelek (Houston Problem Book, Problem 83, part 4) whether every metric
simple triod `T` satisfies `σ*(T) = σ₀*(T)`.

`TbeOp2472.triod_relation` gives a continuum `K` in the square of the standard triod, a union of
thirteen products of segments, whose second projection is the whole triod, whose first
projection misses the top endpoint `o`, and which is disjoint from its transpose. The metric of
`TbeOp0920.realize_relation` (shared with TBE-OP-0920) makes `K` and its transpose the pairs at
maximal distance `r`, so `K` witnesses surjective semispan at least `r`, while by
`TbeOp0920.orientation_threshold` every connected relation at distance at least some `δ < r`
misses `o` in one projection and so cannot have both projections onto.

The metric is not induced by the planar embedding of the triod; the formal statement and the
catalogue quantify over all compatible metrics. The printed problem was not read. Hoehn and
Karassev, *Equivalent metrics and the spans of graphs*, Colloq. Math. 114 (2009), Example 6.5,
give the same strict inequality.
See their Theorem 3.2 for a related way to prescribe distances on closed relations.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2472

private theorem compact_triod : IsCompact simpleTriodSet := by
  have he : simpleTriodSet = (Icc (0 : ℝ) 1 ×ˢ {0}) ∪
      (Icc (-1 : ℝ) 0 ×ˢ {0}) ∪ ({0} ×ˢ Icc (0 : ℝ) 1) := by
    ext p
    simp only [simpleTriodSet, mem_ofPred_eq, mem_union, mem_prod, mem_Icc, mem_singleton_iff,
        and_assoc, or_assoc]
  rw [he]
  exact ((isCompact_Icc.prod isCompact_singleton).union
    (isCompact_Icc.prod isCompact_singleton)).union (isCompact_singleton.prod isCompact_Icc)

/-- A compatible metric on a simple triod gives strictly larger surjective semispan than span
with both projections surjective. -/
theorem disproved : ¬ LelekSimpleTriodSurjectiveSpanEqualsSurjectiveSemiSpan := by
  intro H
  let : CompactSpace simpleTriodSet := isCompact_iff_compactSpace.mp compact_triod
  obtain ⟨K, o, hK, hconn, hblue, hmiss, hrev⟩ := triod_relation
  have hd (p) (hp : p ∈ K) : p.1 ≠ p.2 := by
    obtain ⟨x, y⟩ := p
    change x ≠ y
    rintro rfl
    exact hrev _ hp hp
  obtain ⟨Y, _, e, r, hr, he⟩ := TbeOp0920.realize_relation K hK hconn.nonempty hd
  let g (p : simpleTriodSet × simpleTriodSet) := dist (e p.1) (e p.2)
  have hg : Continuous g := (e.continuous.comp continuous_fst).dist
    (e.continuous.comp continuous_snd)
  obtain ⟨δ, hδ, hδr, hside⟩ := TbeOp0920.orientation_threshold K hK o hmiss hrev g hg hr
    (fun p => (he p.1 p.2).mp)
  let E := e.prodCongr e
  have hsemi : HasSurjSemiSpanGe Y r := by
    have hc := hconn.image E E.continuous.continuousOn
    refine ⟨E '' K, hc, hc.nonempty, eq_univ_of_forall (fun y => ?_), ?_⟩
    · obtain ⟨x, hx⟩ := hblue (e.symm y)
      exact ⟨E (x, e.symm y), mem_image_of_mem E hx, e.apply_symm_apply y⟩
    · rintro _ ⟨p, hp, rfl⟩
      exact (he p.1 p.2).mpr (Or.inl hp)
  obtain ⟨Z, hc, -, hfst, hsnd, hsep⟩ := H Y ⟨e.symm⟩ r hr hsemi δ hδ hδr
  have hZ := (hc.image E.symm E.symm.continuous.continuousOn).isPreconnected
  have hdZ : ∀ p ∈ E.symm '' Z, δ ≤ g p := by
    rintro _ ⟨q, hq, rfl⟩
    simpa [g, E] using hsep q hq
  rcases hside _ hZ hdZ with h | h
  · obtain ⟨q, hq, hqo⟩ := eq_univ_iff_forall.mp hfst (e o)
    apply h _ (mem_image_of_mem E.symm hq)
    exact e.symm_apply_eq.mpr hqo
  · obtain ⟨q, hq, hqo⟩ := eq_univ_iff_forall.mp hsnd (e o)
    apply h _ (mem_image_of_mem E.symm hq)
    exact e.symm_apply_eq.mpr hqo

end TopologyByExample.OpenProblems.Solutions.TbeOp2472

end
end _Consolidated_012

-- Source: TbeOp3608/Restriction.lean
section _Consolidated_013

/-!
# Subcontinua with connected full preimage

A nonempty connected subset of a circle invariant under the antipodal map is the whole
circle. Applied to the two coordinate projections of a full preimage in the grid cover,
this forces a closed subset of the base to contain both complete coordinate circles.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3608

private theorem real_point {w : Circle} (h : (w : ℂ).im = 0) : w = 1 ∨ w = -1 := by
  have hinv : w⁻¹ = w := by
    apply Circle.coe_injective
    rw [Circle.coe_inv_eq_conj]
    exact Complex.ext (by simp only [Complex.conj_re]) (by simp only [Complex.conj_im, h, neg_zero])
  have hs : w ^ 2 = (1 : Circle) ^ 2 := by
    calc
      w ^ 2 = w⁻¹ * w := by rw [hinv, pow_two]
      _ = 1 ^ 2 := by simp only [inv_mul_cancel, one_pow]
  exact circle_square_eq.mp hs

private theorem antipodal_eq_univ {S : Set Circle} (hS : IsConnected S)
    (hneg : ∀ x ∈ S, -x ∈ S) : S = univ := by
  apply eq_univ_of_forall
  intro v
  let f (x : Circle) := ((x / v : Circle) : ℂ).im
  have hf : Continuous f :=
    Complex.continuous_im.comp (continuous_subtypeVal.comp (continuous_id.div_const v))
  have hn (x : Circle) : f (-x) = -f x := by simp only [Circle.coe_div, Circle.coe_neg, neg_div,
      Complex.neg_im, f]
  obtain ⟨x, hx⟩ := hS.1
  have hz : (0 : ℝ) ∈ f '' S := by
    rcases le_total (f x) 0 with hx₀ | hx₀
    · exact hS.2.intermediate_value hx (hneg x hx) hf.continuousOn
        ⟨hx₀, by rwa [hn, neg_nonneg]⟩
    · exact hS.2.intermediate_value (hneg x hx) hx hf.continuousOn
        ⟨by rwa [hn, neg_nonpos], hx₀⟩
  obtain ⟨z, hzS, hz⟩ := hz
  rcases real_point hz with hpos | hminus
  · exact (div_eq_one.mp hpos) ▸ hzS
  · have h : z = -v := by simpa only [neg_mul, one_mul] using (div_eq_iff_eq_mul.mp hminus)
    simpa only [h, neg_neg] using hneg z hzS

private theorem full_image {K : Set ↥cross} (hc : IsConnected (cover ⁻¹' K))
    (p : ↥grid → Circle) (hp : Continuous p)
    (hf : ∀ x ∈ cover ⁻¹' K, ∃ z ∈ cover ⁻¹' K, p z = -p x) :
    p '' (cover ⁻¹' K) = univ := by
  apply antipodal_eq_univ (hc.image p hp.continuousOn)
  rintro _ ⟨x, hx, rfl⟩
  exact hf x hx

/-- A closed subset of the figure eight with connected nonempty full preimage is the
whole figure eight. -/
theorem base_eq_univ {K : Set ↥cross} (hK : IsClosed K) (hc : IsConnected (cover ⁻¹' K)) :
    K = univ := by
  let p (x : ↥grid) := x.val.1
  let q (x : ↥grid) := x.val.2
  have hp : p '' (cover ⁻¹' K) = univ := by
    apply full_image hc p (continuous_fst.comp continuous_subtypeVal)
    intro x hx
    have he : sqMap (-x.val.1, x.val.2) = sqMap x.val := Prod.ext (by simp [sqMap, pow_two]) rfl
    let z : ↥grid := ⟨(-x.val.1, x.val.2), show sqMap _ ∈ cross from he.symm ▸ x.property⟩
    exact ⟨z, show cover z ∈ K from (show cover z = cover x from Subtype.ext he) ▸ hx, rfl⟩
  have hq : q '' (cover ⁻¹' K) = univ := by
    apply full_image hc q (continuous_snd.comp continuous_subtypeVal)
    intro x hx
    have he : sqMap (x.val.1, -x.val.2) = sqMap x.val := Prod.ext rfl (by simp [sqMap, pow_two])
    let z : ↥grid := ⟨(x.val.1, -x.val.2), show sqMap _ ∈ cross from he.symm ▸ x.property⟩
    exact ⟨z, show cover z ∈ K from (show cover z = cover x from Subtype.ext he) ▸ hx, rfl⟩
  let row (a : Circle) : ↥cross := ⟨(a, 1), Or.inr rfl⟩
  let col (a : Circle) : ↥cross := ⟨(1, a), Or.inl rfl⟩
  have rows (a : Circle) (ha : a ≠ 1) : row a ∈ K := by
    obtain ⟨v, hv⟩ := square_surjective a
    obtain ⟨u, huK, huv⟩ := hp.ge (mem_univ v)
    have h₁ : (cover u).val.1 = a := by rw [← hv, ← huv]; rfl
    have h₂ : (cover u).val.2 = 1 := (cover u).property.resolve_left (h₁ ▸ ha)
    exact (show cover u = row a from Subtype.ext (Prod.ext h₁ h₂)) ▸ huK
  have cols (a : Circle) (ha : a ≠ 1) : col a ∈ K := by
    obtain ⟨v, hv⟩ := square_surjective a
    obtain ⟨u, huK, huv⟩ := hq.ge (mem_univ v)
    have h₂ : (cover u).val.2 = a := by rw [← hv, ← huv]; rfl
    have h₁ : (cover u).val.1 = 1 := (cover u).property.resolve_right (h₂ ▸ ha)
    exact (show cover u = col a from Subtype.ext (Prod.ext h₁ h₂)) ▸ huK
  have hrow : Continuous row := (continuous_id.prodMk continuous_const).subtype_mk _
  have hd : Dense ({1}ᶜ : Set Circle) := dense_compl_singleton_iff_not_open.mpr fun h ↦ by
    have hu := (show IsClopen ({1} : Set Circle) from ⟨isClosed_singleton, h⟩).eq_univ
      (singleton_nonempty _)
    exact Circle.neg_ne_self 1 (hu.ge (mem_univ (-1)))
  have h₀ : row 1 ∈ K := closure_minimal (s := ({1}ᶜ : Set Circle)) (t := row ⁻¹' K)
    (fun a ha ↦ rows a ha) (hK.preimage hrow) (hd 1)
  apply eq_univ_of_forall
  rintro ⟨⟨a, b⟩, (ha | hb)⟩
  · change a = 1 at ha
    subst a
    by_cases hb : b = 1
    · subst b
      exact h₀
    · exact cols b hb
  · change b = 1 at hb
    subst b
    by_cases ha : a = 1
    · subst a
      exact h₀
    · exact rows a ha

end TopologyByExample.OpenProblems.Solutions.TbeOp3608

end
end _Consolidated_013

-- Source: TbeOp4204/Continuum.lean
section _Consolidated_015

/-!
# A disc with a spiral: a non-circular arcwise connected continuum with a free arc

For the space `X = D ∪ S` of `TbeOp4204.Space` we show:

* `X` is a metric continuum: compact (closed and bounded), connected (`D` and `S` are connected and
  share the centre), Hausdorff, metrizable and nondegenerate;
* `X` is arcwise connected: every point is joined to the centre by a segment of `D` or by an initial
  piece of the spiral;
* `X` has a free arc, the piece `γ [1, 2]` of the spiral: its interior is cut out of `X` by the open
  conditions `0 < x` and `ρ 1 < ‖z‖ < ρ 2`;
* `X` is not homeomorphic to the circle: removing the two boundary points `(±1, 0)` of the disc
  leaves `X` connected (the punctured disc is star-shaped about the centre), whereas removing any
  two points disconnects the circle.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4204

/-! ### Basic membership facts -/

theorem zero_mem_D : (0 : E) ∈ D := by simp only [D, mem_ofPred_eq, Prod.fst_zero, norm_zero,
    zero_le_one, Prod.snd_zero, and_self]

theorem zero_mem_XS : (0 : E) ∈ XS := Or.inl zero_mem_D

theorem gam_mem_XS {t : ℝ} (ht : 0 ≤ t) : gam t ∈ XS := Or.inr ⟨t, ht, rfl⟩

/-- The centre of the disc as a point of `X`. -/
def c0 : X := ⟨0, zero_mem_XS⟩

/-- The spiral as a map into `X` (for `t ≥ 0`). -/
def gamX (t : ℝ) (ht : 0 ≤ t) : X := ⟨gam t, gam_mem_XS ht⟩

theorem isConnected_D : IsConnected D := by
  have h : D = (fun z : ℂ ↦ ((z, 0) : E)) '' closedBall 0 1 := by
    ext ⟨z, x⟩
    simp only [D, mem_ofPred_eq, mem_image, mem_closedBall, dist_zero_right, Prod.mk.injEq]
    constructor
    · rintro ⟨h1, rfl⟩; exact ⟨z, h1, rfl, rfl⟩
    · rintro ⟨w, hw, rfl, rfl⟩; exact ⟨hw, rfl⟩
  rw [h]
  exact ((convex_closedBall (0 : ℂ) 1).isConnected (nonempty_closedBall.2 (by norm_num))).image _
    (by fun_prop)

theorem isConnected_S : IsConnected S :=
  isConnected_Ici.image _ continuous_gam.continuousOn

theorem isConnected_XS : IsConnected XS := by
  refine isConnected_D.union ?_ isConnected_S
  exact ⟨0, zero_mem_D, 0, mem_Ici.2 le_rfl, gam_zero⟩

instance : ConnectedSpace X := isConnected_iff_connectedSpace.1 isConnected_XS

theorem one_mem_XS : ((1 : ℂ), (0 : ℝ)) ∈ XS := Or.inl ⟨by simp only [norm_one, Std.le_refl], rfl⟩

theorem neg_one_mem_XS : ((-1 : ℂ), (0 : ℝ)) ∈ XS := Or.inl ⟨by simp, rfl⟩

instance : Nontrivial X :=
  ⟨⟨c0, ⟨((1 : ℂ), (0 : ℝ)), one_mem_XS⟩, fun h ↦ by
    have := congrArg (fun p : X ↦ (p : E).1) h
    simp only [c0, Prod.fst_zero, zero_ne_one] at this⟩⟩

/-- `X` is a metric continuum. -/
theorem isMetricContinuum_X : IsMetricContinuum X :=
  ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

/-! ### Arc connectedness -/

theorem arcJoined_c0_D (p : X) (hp : (p : E) ∈ D) : ArcJoined c0 p := by
  refine arcJoined_of_segment_subset (s := XS) (x := c0) (y := p) ?_
  intro q hq
  rw [segment_eq_image'] at hq
  obtain ⟨t, ⟨ht0, ht1⟩, rfl⟩ := hq
  left
  change ‖((0 : E) + t • ((p : E) - 0)).1‖ ≤ 1 ∧ ((0 : E) + t • ((p : E) - 0)).2 = 0
  simp only [zero_add, sub_zero, Prod.smul_fst, Prod.smul_snd, hp.2, smul_zero, and_true]
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg ht0]
  nlinarith [hp.1, norm_nonneg (p : E).1]

theorem arcJoined_c0_gam {t : ℝ} (ht : 0 ≤ t) : ArcJoined c0 (gamX t ht) := by
  intro hne
  have ht' : 0 < t := by
    rcases eq_or_lt_of_le ht with h | h
    · subst h; exact (hne (Subtype.ext (by simp only [c0, gamX, gam_zero]))).elim
    · exact h
  let q : Path c0 (gamX t ht) :=
    { toFun := fun u ↦ ⟨gam (u * t), gam_mem_XS (mul_nonneg u.property.1 ht)⟩
      continuous_toFun := by
        refine Continuous.subtype_mk ?_ _
        exact continuous_gam.comp (continuous_subtypeVal.mul continuous_const)
      source' := Subtype.ext (by simp only [Icc.coe_zero, zero_mul, gam_zero, c0])
      target' := Subtype.ext (by simp only [Icc.coe_one, one_mul, gamX]) }
  refine ⟨q, fun u v h ↦ ?_⟩
  have h' : gam (u * t) = gam (v * t) := congrArg Subtype.val h
  have := gam_injOn (mem_Ici.2 (mul_nonneg u.property.1 ht))
    (mem_Ici.2 (mul_nonneg v.property.1 ht)) h'
  exact Subtype.ext (mul_right_cancel₀ ht'.ne' this)

theorem arcJoined_c0 (p : X) : ArcJoined c0 p := by
  rcases p.property with hp | ⟨t, ht, hpt⟩
  · exact arcJoined_c0_D p hp
  · have : p = gamX t ht := Subtype.ext hpt.symm
    rw [this]; exact arcJoined_c0_gam ht

instance : InjectivelyPathConnectedSpace X :=
  ⟨fun x y ↦ ((arcJoined_c0 x).symm.trans (arcJoined_c0 y))⟩

/-! ### A free arc -/

/-- The free arc `u ↦ γ (1 + u)`. -/
def freeArc (u : unitInterval) : X :=
  gamX (1 + u) (by linarith [u.property.1])

theorem continuous_freeArc : Continuous freeArc := by
  refine Continuous.subtype_mk ?_ _
  exact continuous_gam.comp (continuous_const.add continuous_subtypeVal)

theorem injective_freeArc : Function.Injective freeArc := by
  intro u v h
  have h' : gam (1 + u) = gam (1 + v) := congrArg Subtype.val h
  have := gam_injOn (mem_Ici.2 (by linarith [u.property.1]))
    (mem_Ici.2 (by linarith [v.property.1])) h'
  exact Subtype.ext (by linarith)

theorem isEmbedding_freeArc : Topology.IsEmbedding freeArc :=
  (continuous_freeArc.isClosedEmbedding injective_freeArc).isEmbedding

theorem freeArc_image_open :
    IsOpen (freeArc '' {t : unitInterval | 0 < (t : ℝ) ∧ (t : ℝ) < 1}) := by
  have hV : IsOpen {p : E | 0 < p.2 ∧ rho 1 < ‖p.1‖ ∧ ‖p.1‖ < rho 2} :=
    (isOpen_lt continuous_const continuous_snd).inter
      ((isOpen_lt continuous_const (continuous_norm.comp continuous_fst)).inter
        (isOpen_lt (continuous_norm.comp continuous_fst) continuous_const))
  convert hV.preimage continuous_subtypeVal using 1
  ext p
  simp only [mem_image, mem_ofPred_eq, mem_preimage]
  constructor
  · rintro ⟨u, ⟨hu0, hu1⟩, rfl⟩
    have h1 : (0 : ℝ) ≤ 1 + u := by linarith
    refine ⟨sig_pos (by linarith), ?_, ?_⟩
    · change rho 1 < ‖(gam (1 + u)).1‖
      rw [norm_gam_fst h1]; exact rho_strictMono (by linarith)
    · change ‖(gam (1 + u)).1‖ < rho 2
      rw [norm_gam_fst h1]; exact rho_strictMono (by linarith)
  · rintro ⟨h0, h1, h2⟩
    rcases p.property with hp | ⟨t, ht, hpt⟩
    · exact absurd hp.2 h0.ne'
    · rw [← hpt, norm_gam_fst ht] at h1 h2
      have a := rho_strictMono.lt_iff_lt.1 h1
      have b := rho_strictMono.lt_iff_lt.1 h2
      refine ⟨⟨t - 1, by linarith, by linarith⟩,
        ⟨by simp only [sub_pos]; linarith, by simp only; linarith⟩, Subtype.ext ?_⟩
      simp only [freeArc, gamX, add_sub_cancel, hpt, Subtype.coe_eta]

/-! ### Not a circle -/

/-- Two distinct points disconnect the circle. -/
theorem circle_not_isPreconnected_compl_pair (a b : Circle) (hab : a ≠ b) :
    ¬ IsPreconnected ({a, b}ᶜ : Set Circle) := by
  intro hpre
  set a1 := (a : ℂ).re
  set a2 := (a : ℂ).im
  set d1 := (b : ℂ).re - a1
  set d2 := (b : ℂ).im - a2
  have ha : a1 ^ 2 + a2 ^ 2 = 1 := by
    have := Circle.normSq_coe a
    rw [Complex.normSq_apply] at this; nlinarith
  have hb : (b : ℂ).re ^ 2 + (b : ℂ).im ^ 2 = 1 := by
    have := Circle.normSq_coe b
    rw [Complex.normSq_apply] at this; nlinarith
  have hd : 0 < d1 ^ 2 + d2 ^ 2 := by
    by_contra h
    have h1 : d1 = 0 := by nlinarith [sq_nonneg d1, sq_nonneg d2]
    have h2 : d2 = 0 := by nlinarith [sq_nonneg d1, sq_nonneg d2]
    exact hab (Circle.ext (Complex.ext (by simp only [d1] at h1; linarith)
      (by simp only [d2] at h2; linarith))).symm
  -- the side function
  let g : Circle → ℝ := fun z ↦ ((z : ℂ).im - a2) * d1 - ((z : ℂ).re - a1) * d2
  have hg : Continuous g := by fun_prop
  -- zeros of `g` on the circle are `a` and `b`
  have hzero : ∀ z : Circle, g z = 0 → z = a ∨ z = b := by
    intro z hz
    set z1 := (z : ℂ).re
    set z2 := (z : ℂ).im
    have hz1 : z1 ^ 2 + z2 ^ 2 = 1 := by
      have := Circle.normSq_coe z
      rw [Complex.normSq_apply] at this; nlinarith
    set n := d1 ^ 2 + d2 ^ 2
    set t := ((z1 - a1) * d1 + (z2 - a2) * d2) / n
    have hz : (z2 - a2) * d1 - (z1 - a1) * d2 = 0 := hz
    have e1 : z1 - a1 = t * d1 := by
      simp only [t]; field_simp; linear_combination (-d2) * hz
    have e2 : z2 - a2 = t * d2 := by
      simp only [t]; field_simp; linear_combination d1 * hz
    have hdot : a1 * d1 + a2 * d2 = -n / 2 := by
      simp only [n, d1, d2]; linear_combination (1 / 2 : ℝ) * hb - (1 / 2 : ℝ) * ha
    have ht : t * (t - 1) * n = 0 := by
      have : (a1 + t * d1) ^ 2 + (a2 + t * d2) ^ 2 = 1 := by
        rw [← e1, ← e2]; ring_nf; linarith
      linear_combination this - ha - 2 * t * hdot
    rcases mul_eq_zero.1 ht with h | h
    · rcases mul_eq_zero.1 h with h | h
      · left
        refine Circle.ext (Complex.ext ?_ ?_)
        · change z1 = a1; rw [h] at e1; linarith
        · change z2 = a2; rw [h] at e2; linarith
      · right
        have h1 : t = 1 := by linarith
        refine Circle.ext (Complex.ext ?_ ?_)
        · change z1 = (b : ℂ).re; rw [h1] at e1; simp only [d1] at e1; linarith
        · change z2 = (b : ℂ).im; rw [h1] at e2; simp only [d2] at e2; linarith
    · exact absurd h hd.ne'
  -- two points where `g` has opposite signs
  set m := Real.sqrt (d1 ^ 2 + d2 ^ 2)
  have hm : 0 < m := Real.sqrt_pos.2 hd
  have hm2 : m ^ 2 = d1 ^ 2 + d2 ^ 2 := Real.sq_sqrt hd.le
  set k := a1 * d2 - a2 * d1
  have hdot : a1 * d1 + a2 * d2 = -(d1 ^ 2 + d2 ^ 2) / 2 := by
    simp only [d1, d2]; linear_combination (1 / 2 : ℝ) * hb - (1 / 2 : ℝ) * ha
  have hk : k ^ 2 < m ^ 2 := by
    have e : k ^ 2 + (a1 * d1 + a2 * d2) ^ 2 = m ^ 2 := by
      rw [hm2]; simp only [k]; linear_combination (d1 ^ 2 + d2 ^ 2) * ha
    have : 0 < (a1 * d1 + a2 * d2) ^ 2 := by rw [hdot]; nlinarith [hd]
    linarith
  have hk' : |k| < m := abs_lt_of_sq_lt_sq hk hm.le
  have hw (s : ℝ) (hs : s ^ 2 = 1) : ‖(⟨-s * d2 / m, s * d1 / m⟩ : ℂ)‖ = 1 := by
    have h2 : ‖(⟨-s * d2 / m, s * d1 / m⟩ : ℂ)‖ ^ 2 = 1 := by
      rw [← Complex.normSq_eq_norm_sq, Complex.normSq_mk]
      field_simp
      linear_combination (d1 ^ 2 + d2 ^ 2) * hs - hm2
    have := norm_nonneg (⟨-s * d2 / m, s * d1 / m⟩ : ℂ)
    nlinarith
  let w (s : ℝ) (hs : s ^ 2 = 1) : Circle :=
    ⟨⟨-s * d2 / m, s * d1 / m⟩, mem_sphere_zero_iff_norm.2 (hw s hs)⟩
  have hgw (s : ℝ) (hs : s ^ 2 = 1) : g (w s hs) = s * m + k := by
    change (s * d1 / m - a2) * d1 - (-s * d2 / m - a1) * d2 = s * m + k
    simp only [k]
    field_simp
    linear_combination (-s) * hm2
  have hga : g a = 0 := by simp only [sub_self, zero_mul, g, a2, a1]
  have hgb : g b = 0 := by simp only [g, d1, d2]; ring
  have hmem (z : Circle) (hz : g z ≠ 0) : z ∈ ({a, b}ᶜ : Set Circle) := by
    rintro (rfl | rfl)
    · exact hz hga
    · exact hz hgb
  have e1 : (1 : ℝ) ^ 2 = 1 := by norm_num
  have e2 : (-1 : ℝ) ^ 2 = 1 := by norm_num
  have hk2 := abs_lt.1 hk'
  have hp : g (w 1 e1) ≠ 0 := by rw [hgw 1 e1]; linarith
  have hn : g (w (-1) e2) ≠ 0 := by rw [hgw (-1) e2]; linarith
  obtain ⟨z, hz, hz0⟩ := hpre.intermediate_value (hmem _ hn) (hmem _ hp) hg.continuousOn
    (show (0 : ℝ) ∈ Icc _ _ by
      rw [hgw 1 e1, hgw (-1) e2]
      constructor <;> linarith)
  rcases hzero z hz0 with rfl | rfl
  · exact hz (Or.inl rfl)
  · exact hz (Or.inr rfl)

/-- The boundary point `(1, 0)` of the disc. -/
def pPlus : X := ⟨((1 : ℂ), (0 : ℝ)), one_mem_XS⟩

/-- The boundary point `(-1, 0)` of the disc. -/
def pMinus : X := ⟨((-1 : ℂ), (0 : ℝ)), neg_one_mem_XS⟩

theorem pPlus_ne_pMinus : pPlus ≠ pMinus := by
  intro h
  have := congrArg (fun p : X ↦ ((p : E).1).re) h
  simp only [pPlus, Complex.one_re, pMinus, Complex.neg_re] at this
  norm_num at this

/-- The disc minus `(±1, 0)` is star-shaped about the centre. -/
theorem starConvex_D_diff :
    StarConvex ℝ (0 : E) (D \ {((1 : ℂ), (0 : ℝ)), ((-1 : ℂ), (0 : ℝ))}) := by
  intro p hp a b ha hb hab
  obtain ⟨⟨hp1, hp2⟩, hpn⟩ := hp
  simp only [smul_zero, zero_add]
  refine ⟨⟨?_, by simp only [Prod.smul_snd, hp2, smul_eq_mul, mul_zero]⟩, ?_⟩
  · rw [Prod.smul_fst, norm_smul, Real.norm_eq_abs, abs_of_nonneg hb]
    nlinarith [norm_nonneg p.1]
  · rcases eq_or_lt_of_le (show b ≤ 1 by linarith) with h | h
    · rw [h, one_smul]; exact hpn
    · intro hm
      have hn : ‖(b • p).1‖ = 1 := by
        rcases hm with hm | hm <;> rw [hm] <;> simp
      rw [Prod.smul_fst, norm_smul, Real.norm_eq_abs, abs_of_nonneg hb] at hn
      nlinarith [norm_nonneg p.1]

theorem isPreconnected_compl_pair : IsPreconnected ({pPlus, pMinus}ᶜ : Set X) := by
  rw [← Topology.IsInducing.subtypeVal.isPreconnected_image]
  have h : Subtype.val '' ({pPlus, pMinus}ᶜ : Set X) =
      (D \ {((1 : ℂ), (0 : ℝ)), ((-1 : ℂ), (0 : ℝ))}) ∪ S := by
    ext q
    simp only [mem_image, mem_compl_iff, mem_insert_iff, mem_singleton_iff, mem_union,
      Set.mem_sdiff]
    constructor
    · rintro ⟨p, hp, rfl⟩
      rcases p.property with hD | hS
      · refine Or.inl ⟨hD, ?_⟩
        rintro (h | h)
        · exact hp (Or.inl (Subtype.ext h))
        · exact hp (Or.inr (Subtype.ext h))
      · exact Or.inr hS
    · rintro (⟨hD, hn⟩ | hS)
      · refine ⟨⟨q, Or.inl hD⟩, ?_, rfl⟩
        rintro (h | h)
        · exact hn (Or.inl (congrArg Subtype.val h))
        · exact hn (Or.inr (congrArg Subtype.val h))
      · refine ⟨⟨q, Or.inr hS⟩, ?_, rfl⟩
        obtain ⟨t, ht, rfl⟩ := hS
        have hpm : ∀ r : ℂ, ‖r‖ = 1 → gam t ≠ (r, (0 : ℝ)) := by
          intro r hr he
          have h0 : t = 0 := (gam_mem_D_iff ht).1 (by rw [he]; exact ⟨hr.le, rfl⟩)
          rw [h0, gam_zero] at he
          have := congrArg (fun p : E ↦ ‖p.1‖) he
          simp only [Prod.fst_zero, norm_zero, hr, zero_ne_one] at this
        rintro (h | h)
        · exact hpm 1 (by simp only [norm_one]) (congrArg Subtype.val h)
        · exact hpm (-1) (by simp only [norm_neg, norm_one]) (congrArg Subtype.val h)
  rw [h]
  have h0 : (0 : E) ∈ D \ {((1 : ℂ), (0 : ℝ)), ((-1 : ℂ), (0 : ℝ))} := by
    refine ⟨zero_mem_D, ?_⟩
    rintro (h | h) <;> simp [Prod.ext_iff] at h
  exact IsPreconnected.union 0 h0 ⟨0, mem_Ici.2 le_rfl, gam_zero⟩
    (starConvex_D_diff.isPathConnected h0).isConnected.isPreconnected
    isConnected_S.isPreconnected

/-- `X` is not homeomorphic to the circle. -/
theorem not_nonempty_homeomorph_circle : ¬ Nonempty (X ≃ₜ Circle) := by
  rintro ⟨φ⟩
  have h := isPreconnected_compl_pair.image φ φ.continuous.continuousOn
  rw [Set.image_compl_eq φ.bijective, image_pair] at h
  exact circle_not_isPreconnected_compl_pair _ _ (φ.injective.ne pPlus_ne_pMinus) h

end TopologyByExample.OpenProblems.Solutions.TbeOp4204

end
end _Consolidated_015

-- Source: TbeOp4445.lean
section _Consolidated_016

/-!
# Superstability and stability at a point of a zero-dimensional metric space

A nondegenerate connected parameter cannot move a point through a totally disconnected
target. At a nonisolated point of a zero-dimensional metric space, one can nevertheless
perturb the identity uniformly by collapsing a small clopen neighborhood to another
point in it. The Cantor space supplies a compact example. The separate comb construction
gives a counterexample to the catalogue's Houston Problem 44 even among planar continua.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Metric Topology Filter
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4445

/-- Every point of a totally disconnected space is superstable. -/
theorem not_pseudoUnstable {X : Type} [TopologicalSpace X] [TotallyDisconnectedSpace X]
    (p : X) : ¬ IsPseudoUnstablePoint p := by
  rintro ⟨C, t, a, F, hC, hF, ha, hmiss⟩
  have : Nontrivial C := hC.1.1
  have : ConnectedSpace C := hC.1.2.2.1
  obtain ⟨b, hba⟩ := exists_ne a
  have heq := TotallyDisconnectedSpace.eq_of_continuous (fun c : C => F (p, c))
    (hF.comp (continuous_const.prodMk continuous_id)) b a
  exact hmiss p b hba (heq.trans (ha p))

/-- In a zero-dimensional metric space, instability of the identity is equivalent to
nonisolation. -/
theorem unstable_iff_not_isOpen {X : Type} [MetricSpace X] [ZeroDimensionalSpace X] (p : X) :
    IsUnstableMapAt (id : X → X) p ↔ ¬ IsOpen ({p} : Set X) := by
  classical
  constructor
  · rintro ⟨_, h⟩ hsing
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hsing p (mem_singleton p)
    obtain ⟨g, _, hclose, hmiss⟩ := h r hr
    exact hmiss ⟨p, hball (mem_ball'.2 (hclose p))⟩
  · intro hp
    refine ⟨continuous_id, fun ε hε => ?_⟩
    obtain ⟨V, hV, hpV, hsub⟩ := exists_isClopen_mem_of_isOpen isOpen_ball
      (mem_ball_self (half_pos hε) : p ∈ ball p (ε / 2))
    obtain ⟨q, hqV, hqp⟩ : ∃ q ∈ V, q ≠ p := by
      by_contra! hall
      exact hp ((Subset.antisymm (fun x hx => hall x hx) (singleton_subset_iff.2 hpV)) ▸ hV.isOpen)
    refine ⟨V.piecewise (fun _ => q) id, Continuous.piecewise (by simp [hV.frontier_eq])
      continuous_const continuous_id, ?_, ?_⟩
    · intro x
      by_cases hx : x ∈ V
      · rw [piecewise_eq_of_mem _ _ _ hx]
        have hx' : dist x p < ε / 2 := hsub hx
        have hq' : dist q p < ε / 2 := hsub hqV
        exact (dist_triangle_right x q p).trans_lt (by linarith)
      · simpa only [id_eq, piecewise, hx, ↓reduceIte, dist_self] using hε
    · rintro ⟨x, hx⟩
      by_cases hv : x ∈ V
      · exact hqp (by simpa only [piecewise, hv, ↓reduceIte, id_eq] using hx)
      · have he : x = p := by simpa only [piecewise, hv, ↓reduceIte, id_eq] using hx
        exact hv (he ▸ hpV)

section Cantor

/-- A compatible metric on Cantor space. -/
noncomputable local instance cantorMetric : MetricSpace (ℕ → Bool) :=
  TopologicalSpace.metrizableSpaceMetric _

/-- On the compact Cantor space every point is superstable and unstable. -/
theorem cantor_counterexample : CompactSpace (ℕ → Bool) ∧
    ∀ p : ℕ → Bool, ¬ IsPseudoUnstablePoint p ∧ IsUnstableMapAt id p := by
  refine ⟨inferInstance, fun p => ⟨not_pseudoUnstable p, (unstable_iff_not_isOpen p).2 ?_⟩⟩
  intro hp
  let s (n : ℕ) := Function.update p n (!(p n))
  have hs : Tendsto s atTop (𝓝 p) := by
    refine tendsto_pi_nhds.2 fun k => tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [s, Function.update_of_ne hn.ne]
  obtain ⟨n, hn⟩ := (hs.eventually (hp.mem_nhds (mem_singleton p))).exists
  have he : s n = p := hn
  simpa [s] using congrFun he n

end Cantor

/-- The limiting tooth of the comb disproves the assertion even among planar metric continua. -/
theorem disproved : ¬ KuperbergSuperstableImpliesStableMetric :=
  fun h => h CombSpace Comb.midpoint Comb.superstable Comb.unstable

end TopologyByExample.OpenProblems.Solutions.TbeOp4445

end
end _Consolidated_016

-- Source: TbeOp3608.lean
section _Consolidated_017

/-!
# TBE-OP-3608: a fourfold covering of continua with no `4`-crisp restriction

We disprove `HoustonAndNadlerContinua.HeathKFoldCoveringMapHasKCrispRestriction`. Heath (*Exactly
`k`-to-1 maps*, Question 12) recalls that every crisp map is a two-fold covering and every two-fold
covering map has a crisp restriction to a subcontinuum, and asks what the relationship is between
`k`-crisp maps and `k`-fold covering maps. The formal statement is the `k`-analogue of the second
fact for `k ≥ 3`; we refute it for `k = 4`.

The map `(a, b) ↦ (a², b²)` of the torus is a fourfold covering; restrict it over the figure eight
`Y = {a = 1} ∪ {b = 1}`. Its total space is a grid of four circles. If a subcontinuum `K` of `Y`
has connected preimage, the coordinate projections of that preimage are connected and invariant
under the antipodal map, hence onto, so `K = Y`. Over the horizontal circle of `Y` the preimage
consists of two circles each mapped two-to-one, so the restriction over `Y` is not `4`-crisp.

The answer is elementary for the question in this form. No published source recording this
answer was found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Function Topology
open TopologyByExample.OpenProblems.HoustonAndNadlerContinua

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3608

private theorem crisp_inj_on_lift {X Y M : Type*} [TopologicalSpace X] [T2Space X]
    [TopologicalSpace Y] [TopologicalSpace M] [PreconnectedSpace M] {k : ℕ} {f : X → Y}
    (hc : IsKCrispMap k f) {B : Set Y} (hB : IsCompact B) (hconn : IsConnected B)
    (hproper : B ≠ univ) (s : M → X) (hs : Continuous s) (hsub : ∀ x, f (s x) ∈ B)
    (u v : M) (heq : f (s u) = f (s v)) : s u = s v := by
  obtain ⟨K, hd, hcov, hK⟩ := hc.2.2 B hB hconn hconn.1 hproper
  have hfull (x : M) : ∃ i, s x ∈ K i := mem_iUnion.mp (hcov ▸ hsub x)
  obtain ⟨i, hi⟩ := hfull u
  let J := {j : Fin k // j ≠ i}
  let L := ⋃ j : J, s ⁻¹' K j.val
  have hL : IsClosed L := isClosed_iUnion_of_finite fun j ↦ (hK j.val).1.isClosed.preimage hs
  have hdis : Disjoint (s ⁻¹' K i) L := by
    apply disjoint_left.mpr
    rintro x hx hxL
    obtain ⟨j, hj⟩ := mem_iUnion.mp hxL
    exact (hd j.property.symm).notMem_of_mem_left hx hj
  have hcover : (univ : Set M) ⊆ s ⁻¹' K i ∪ L := by
    intro x _
    obtain ⟨j, hj⟩ := hfull x
    by_cases he : j = i
    · exact Or.inl (he ▸ hj)
    · exact Or.inr (mem_iUnion.mpr ⟨⟨j, he⟩, hj⟩)
  have hside := (isPreconnected_iff_subset_of_fully_disjoint_closed isClosed_univ).mp
    (isPreconnected_univ (α := M)) _ _ ((hK i).1.isClosed.preimage hs) hL hcover hdis
  have hv : s v ∈ K i := (hside.resolve_right
    (fun h ↦ hdis.notMem_of_mem_left hi (h (mem_univ u)))) (mem_univ v)
  obtain ⟨e, he⟩ := (hK i).2.2
  exact congrArg Subtype.val (e.injective (Subtype.ext ((he ⟨s u, hi⟩).trans
    (heq.trans (he ⟨s v, hv⟩).symm))))

/-- The connected fourfold torus grid gives a counterexample to Heath's proposed
four-crisp restriction of a covering between metric continua. -/
theorem disproved : ¬ HeathKFoldCoveringMapHasKCrispRestriction := by
  intro h
  obtain ⟨K, hK, _, _, hpre, hcrisp⟩ :=
    h 4 (by decide) ↥grid ↥cross cover metric_grid metric_cross cover_four
  obtain rfl := base_eq_univ hK.isClosed hpre
  let f := (univ : Set ↥cross).restrictPreimage cover
  let s (t : Circle) : ↥(cover ⁻¹' (univ : Set ↥cross)) :=
    ⟨⟨(t, 1), Or.inr (one_pow 2)⟩, mem_univ _⟩
  let row (t : Circle) : ↥(univ : Set ↥cross) := ⟨⟨(t, 1), Or.inr rfl⟩, mem_univ _⟩
  have hs : Continuous s :=
    ((continuous_id.prodMk continuous_const).subtype_mk _).subtype_mk _
  have hrow : Continuous row :=
    ((continuous_id.prodMk continuous_const).subtype_mk _).subtype_mk _
  have hproper : range row ≠ univ := by
    intro he
    let b : ↥(univ : Set ↥cross) := ⟨⟨(1, -1), Or.inl rfl⟩, mem_univ _⟩
    obtain ⟨t, ht⟩ := he.ge (mem_univ b)
    exact (Circle.neg_ne_self 1).symm (congrArg (fun z : ↥(univ : Set ↥cross) ↦ z.val.val.2) ht)
  have hsub (t : Circle) : f (s t) ∈ range row := by
    refine ⟨t ^ 2, Subtype.ext (Subtype.ext (Prod.ext rfl ?_))⟩
    exact (one_pow 2).symm
  have he : f (s (-1)) = f (s 1) := by
    apply Subtype.ext
    apply Subtype.ext
    exact Prod.ext (by change (-1 : Circle) ^ 2 = 1 ^ 2; simp [pow_two]) rfl
  have ht := crisp_inj_on_lift (f := f) hcrisp (isCompact_range hrow) (isConnected_range hrow)
    hproper s hs hsub (-1) 1 he
  exact Circle.neg_ne_self 1 (congrArg (fun z : ↥(cover ⁻¹' (univ : Set ↥cross)) ↦ z.val.val.1) ht)

end TopologyByExample.OpenProblems.Solutions.TbeOp3608

end
end _Consolidated_017

-- Source: TbeOp4204/Speed.lean
section _Consolidated_018

/-!
# A disc with a spiral: the speed function, rotations and advancing along the spiral

Fix a nonempty closed set `F ⊆ X`. The *speed* `s p = dist(p, F) / 4` is continuous, takes values in
`[0, 1/2]`, is `1/4`-Lipschitz and vanishes exactly on `F`. Following the cited paper, points of the
disc are rotated by the angle `s p` and points of the spiral are advanced by `s p` along it.

* Rotations: `z ↦ z e^{i s(z)}` is injective on the disc (if `z₁ e^{i s₁} = z₂ e^{i s₂}` then with
  `δ = s₂ - s₁` we get `|δ| ≤ ‖z₁ - z₂‖ / 4 = ‖z₂‖ ‖e^{iδ} - 1‖ / 4 ≤ |δ| / 4`) and maps each circle
  `‖z‖ = r` onto itself (intermediate value theorem for `θ ↦ θ + s(r e^{iθ})` on `[φ - 1/2, φ]`).
* Advancing: `G t = t + s(γ t)` satisfies `G u - G t ≥ (u - t) / 2` for `0 ≤ t ≤ u`, because `γ` is
  `2`-Lipschitz; so `G` is strictly increasing, `G t ≥ t`, and `G` maps `[0, ∞)` onto `[G 0, ∞)`.

The paper uses the speed `dist(p, F)` in a different metric; the factor `1/4` here makes the
injectivity arguments immediate.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4204

/-! ### Points of the disc and of the spiral -/

/-- The point `(r e^{iθ}, 0)` of the disc, for `0 ≤ r ≤ 1`. -/
def circX {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) (θ : ℝ) : X :=
  ⟨((r : ℂ) * cis θ, 0), Or.inl ⟨by
    rw [norm_mul, norm_cis, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hr.1]
    exact hr.2, rfl⟩⟩

theorem continuous_circX {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) : Continuous (circX hr) := by
  refine Continuous.subtype_mk ?_ _
  exact (continuous_const.mul continuous_cis).prodMk continuous_const

theorem norm_circX {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) (θ : ℝ) : ‖((circX hr θ : X) : E).1‖ = r := by
  change ‖(r : ℂ) * cis θ‖ = r
  rw [norm_mul, norm_cis, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg hr.1]

/-- The spiral as a map `ℝ → X` (constant on `(-∞, 0]`). -/
def gX (t : ℝ) : X := ⟨gam (max t 0), gam_mem_XS (le_max_right _ _)⟩

theorem continuous_gX : Continuous gX := by
  refine Continuous.subtype_mk ?_ _
  exact continuous_gam.comp (continuous_id.max continuous_const)

theorem gX_val {t : ℝ} (ht : 0 ≤ t) : (gX t : E) = gam t := by
  simp only [gX, max_eq_left ht]

theorem gX_zero : gX 0 = c0 := Subtype.ext (by simp only [gX, max_self, gam_zero, c0])

/-- Every point of `X` is in the disc or is a point `γ t`, `t > 0`, of the spiral. -/
theorem cases_point (p : X) : (p : E).2 = 0 ∨ ∃ t > 0, p = gX t := by
  rcases p.property with hp | ⟨t, ht, hpt⟩
  · exact Or.inl hp.2
  · rcases eq_or_lt_of_le (mem_Ici.1 ht) with h | h
    · subst h; left; rw [← hpt, gam_zero]; rfl
    · exact Or.inr ⟨t, h, Subtype.ext (by rw [gX_val h.le, hpt])⟩

theorem gX_snd_pos {t : ℝ} (ht : 0 < t) : 0 < (gX t : E).2 := by
  rw [gX_val ht.le]; exact sig_pos ht

theorem gX_injOn : InjOn gX (Ici 0) := by
  intro a ha b hb h
  have h' : (gX a : E) = gX b := congrArg Subtype.val h
  rw [gX_val ha, gX_val hb] at h'
  exact gam_injOn ha hb h'

/-- A point of the disc in the spiral is the centre. -/
theorem eq_c0_of_snd {p : X} (hp : (p : E).2 = 0) {t : ℝ} (ht : 0 ≤ t) (h : p = gX t) :
    t = 0 := by
  rcases eq_or_lt_of_le ht with h0 | h0
  · exact h0.symm
  · have := gX_snd_pos h0; rw [← h, hp] at this; exact absurd this (lt_irrefl 0)

/-- Distance between two points of the disc. -/
theorem dist_of_snd {p q : X} (hp : (p : E).2 = 0) (hq : (q : E).2 = 0) :
    dist p q = ‖(p : E).1 - (q : E).1‖ := by
  rw [Subtype.dist_eq, Prod.dist_eq, hp, hq, dist_self, dist_eq_norm]
  exact max_eq_left (norm_nonneg _)

theorem norm_le_one (p : X) : ‖(p : E).1‖ ≤ 1 := (norm_le_one_of_mem p.property).1

theorem dist_le_two (p q : X) : dist p q ≤ 2 := by
  rw [Subtype.dist_eq, Prod.dist_eq]
  have hp := norm_le_one_of_mem p.property
  have hq := norm_le_one_of_mem q.property
  refine max_le ?_ ?_
  · rw [dist_eq_norm]
    linarith [norm_sub_le (p : E).1 (q : E).1]
  · rw [Real.dist_eq]
    have := abs_sub (p : E).2 (q : E).2
    linarith

/-- The circle `‖z‖ = r` of the disc. -/
def circleSet (r : ℝ) : Set X := {p | (p : E).2 = 0 ∧ ‖(p : E).1‖ = r}

theorem circleSet_eq_range {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) : circleSet r = range (circX hr) := by
  ext p
  constructor
  · rintro ⟨h2, h1⟩
    refine ⟨Complex.arg (p : E).1, Subtype.ext (Prod.ext ?_ ?_)⟩
    · change (r : ℂ) * cis _ = (p : E).1
      rw [← h1, cis]; exact Complex.norm_mul_exp_arg_mul_I _
    · exact h2.symm
  · rintro ⟨θ, rfl⟩
    exact ⟨rfl, norm_circX hr θ⟩

theorem isConnected_circleSet {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) : IsConnected (circleSet r) := by
  rw [circleSet_eq_range hr]
  exact isConnected_range (continuous_circX hr)

/-! ### The speed function -/

section speed

variable (F : Set X)

/-- The speed `s p = dist(p, F) / 4`. -/
def spd (p : X) : ℝ := infDist p F / 4

theorem continuous_spd : Continuous (spd F) := (continuous_infDist_pt F).div_const 4

theorem spd_nonneg (p : X) : 0 ≤ spd F p := div_nonneg infDist_nonneg (by norm_num)

variable {F}

theorem spd_le_half (hne : F.Nonempty) (p : X) : spd F p ≤ 1 / 2 := by
  obtain ⟨q, hq⟩ := hne
  have := (infDist_le_dist_of_mem hq (x := p)).trans (dist_le_two p q)
  unfold spd; linarith

theorem abs_spd_sub_le (p q : X) : |spd F p - spd F q| ≤ dist p q / 4 := by
  unfold spd
  rw [← sub_div, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 4)]
  gcongr
  rw [abs_sub_le_iff]
  constructor
  · linarith [infDist_le_infDist_add_dist (s := F) (x := p) (y := q)]
  · linarith [infDist_le_infDist_add_dist (s := F) (x := q) (y := p), dist_comm p q]

theorem spd_eq_zero_iff (hF : IsClosed F) (hne : F.Nonempty) (p : X) : spd F p = 0 ↔ p ∈ F := by
  rw [hF.mem_iff_infDist_zero hne]; unfold spd; constructor <;> intro h <;> linarith

theorem spd_pos (hF : IsClosed F) (hne : F.Nonempty) {p : X} (hp : p ∉ F) : 0 < spd F p :=
  lt_of_le_of_ne (spd_nonneg F p) (fun h ↦ hp ((spd_eq_zero_iff hF hne p).1 h.symm))

/-! ### Rotations -/

/-- Rotation by the speed is injective on the disc, even after a common nonzero scaling. -/
theorem rot_inj {p q : X} (hp : (p : E).2 = 0) (hq : (q : E).2 = 0)
    (h : (p : E).1 * cis (spd F p) = (q : E).1 * cis (spd F q)) : p = q := by
  set z₁ := (p : E).1
  set z₂ := (q : E).1
  set δ := spd F q - spd F p
  have hz : z₁ = z₂ * cis δ := by
    have e : z₁ = z₁ * cis (spd F p) * cis (-spd F p) := by
      rw [mul_assoc, ← cis_add, add_neg_cancel, cis_zero, mul_one]
    rw [e, h, mul_assoc, ← cis_add, ← sub_eq_add_neg]
  have h1 : ‖z₁ - z₂‖ ≤ |δ| := by
    rw [hz, show z₂ * cis δ - z₂ = z₂ * (cis δ - cis 0) by rw [cis_zero]; ring, norm_mul]
    calc ‖z₂‖ * ‖cis δ - cis 0‖ ≤ 1 * |δ - 0| := by
          gcongr
          · exact norm_le_one q
          · exact norm_cis_sub_cis_le δ 0
      _ = |δ| := by simp only [sub_zero, one_mul]
  have h2 : |δ| ≤ ‖z₁ - z₂‖ / 4 := by
    rw [← dist_of_snd hp hq, show δ = -(spd F p - spd F q) by ring, abs_neg]
    exact abs_spd_sub_le p q
  have h3 : ‖z₁ - z₂‖ = 0 := by
    have := norm_nonneg (z₁ - z₂); have := abs_nonneg δ; linarith
  refine Subtype.ext (Prod.ext (sub_eq_zero.1 (norm_eq_zero.1 h3)) ?_)
  rw [hp, hq]

/-- Rotation by the speed maps each circle of the disc onto itself. -/
theorem rot_surj (hne : F.Nonempty) {r : ℝ} (hr : r ∈ Icc (0 : ℝ) 1) (w : ℂ) (hw : ‖w‖ = r) :
    ∃ p : X, (p : E).2 = 0 ∧ ‖(p : E).1‖ = r ∧ (p : E).1 * cis (spd F p) = w := by
  set φ := Complex.arg w
  let L : ℝ → ℝ := fun θ ↦ θ + spd F (circX hr θ)
  have hL : Continuous L := continuous_id.add ((continuous_spd F).comp (continuous_circX hr))
  have h0 : L (φ - 1 / 2) ≤ φ := by
    have := spd_le_half hne (circX hr (φ - 1 / 2)); simp only [L]; linarith
  have h1 : φ ≤ L φ := by
    have := spd_nonneg F (circX hr φ); simp only [L]; linarith
  obtain ⟨θ, -, hθ⟩ := intermediate_value_Icc (by linarith : φ - 1 / 2 ≤ φ) hL.continuousOn
    ⟨h0, h1⟩
  refine ⟨circX hr θ, rfl, norm_circX hr θ, ?_⟩
  change (r : ℂ) * cis θ * cis (spd F (circX hr θ)) = w
  rw [mul_assoc, ← cis_add]
  change (r : ℂ) * cis (L θ) = w
  rw [hθ, ← hw, cis]
  exact Complex.norm_mul_exp_arg_mul_I w

/-! ### Advancing along the spiral -/

variable (F) in
/-- The advanced parameter `G t = t + s(γ t)`. -/
def G (t : ℝ) : ℝ := t + spd F (gX t)

theorem continuous_G : Continuous (G F) := continuous_id.add ((continuous_spd F).comp continuous_gX)

theorem le_G (t : ℝ) : t ≤ G F t := by have := spd_nonneg F (gX t); unfold G; linarith

theorem G_sub_ge {t u : ℝ} (ht : 0 ≤ t) (htu : t ≤ u) : (u - t) / 2 ≤ G F u - G F t := by
  have hu : 0 ≤ u := ht.trans htu
  have h1 := abs_spd_sub_le (F := F) (gX u) (gX t)
  have h2 : dist (gX u) (gX t) ≤ 2 * |u - t| := by
    rw [Subtype.dist_eq, gX_val hu, gX_val ht]; exact dist_gam_le hu ht
  rw [abs_of_nonneg (by linarith : 0 ≤ u - t)] at h2
  have h3 := (abs_le.1 h1).1
  unfold G; linarith

theorem G_strictMonoOn : StrictMonoOn (G F) (Ici 0) := by
  intro t ht u _ htu
  have := G_sub_ge (F := F) ht htu.le
  linarith

theorem G_lt_G {t u : ℝ} (ht : 0 ≤ t) (htu : t < u) : G F t < G F u :=
  G_strictMonoOn ht (mem_Ici.2 (ht.trans htu.le)) htu

theorem G_injOn : InjOn (G F) (Ici 0) := G_strictMonoOn.injOn

theorem G_zero : G F 0 = spd F c0 := by simp only [G, gX_zero, zero_add]

/-- `G` maps `[0, ∞)` onto `[G 0, ∞)`. -/
theorem exists_G_eq {τ : ℝ} (hτ : G F 0 ≤ τ) : ∃ t, 0 ≤ t ∧ t ≤ τ ∧ G F t = τ := by
  have hτ0 : 0 ≤ τ := le_trans (by rw [G_zero]; exact spd_nonneg F c0) hτ
  obtain ⟨t, ht, hGt⟩ := intermediate_value_Icc hτ0 (continuous_G (F := F)).continuousOn
    ⟨hτ, le_G τ⟩
  exact ⟨t, ht.1, ht.2, hGt⟩

end speed

end TopologyByExample.OpenProblems.Solutions.TbeOp4204

end
end _Consolidated_018

-- Source: TbeOp4204/Construction.lean
section _Consolidated_020

/-!
# A disc with a spiral: self-maps built from a disc formula

Fix a nonempty closed set `F ⊆ X` with speed `s`. Given a continuous *disc formula* `Δ : X → E`
which sends the centre to `γ (s 0)`, agrees with the rotation `z ↦ z e^{i s}` on the boundary
circle and sends disc points into `X`, we define `f : X → X` by `f p = Δ p` on the disc and
`f (γ t) = γ (t + s(γ t))` on the spiral. The spiral branch is written as `γ (T ‖z‖ + s p)`, where
`T = ρ⁻¹`.

Continuity of `f` is checked separately within the closed disc (where `f = Δ`) and within the
open spiral `x ≠ 0`. Spiral points satisfy `x = ‖z‖ (1 - ‖z‖)`, so the only disc points in the
closure of the spiral are the centre and the boundary circle. Near the centre the spiral branch
`γ (T ‖z‖ + s p)` is continuous and takes the value `γ (s 0) = Δ 0`. Near the boundary circle the
spiral branch equals `((1 - u) z/‖z‖ e^{is}, u (1 - u))` with `u = (1 - ‖z‖) e^{-s}`, which is
continuous where `z ≠ 0` and equals the rotation on the circle.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4204

section construction

variable (F : Set X)

/-- The spiral branch `γ (T ‖z‖ + s p)`. -/
def psi1 (p : X) : E := gam (T ‖(p : E).1‖ + spd F p)

/-- The spiral branch rewritten near the boundary circle: `((1 - u) z/‖z‖ e^{is}, u (1 - u))`
with `u = (1 - ‖z‖) e^{-s}`. -/
def psi2 (p : X) : E :=
  (((1 - (1 - ‖(p : E).1‖) * Real.exp (-spd F p) : ℝ) : ℂ) *
      ((p : E).1 / (‖(p : E).1‖ : ℂ)) * cis (spd F p),
    (1 - ‖(p : E).1‖) * Real.exp (-spd F p) * (1 - (1 - ‖(p : E).1‖) * Real.exp (-spd F p)))

/-- The map defined by a disc formula `Δ` on the disc and by advancing on the spiral. -/
def fE (Δ : X → E) (p : X) : E := if (p : E).2 = 0 then Δ p else psi1 F p

/-- The conditions on a disc formula. -/
structure DiscData (Δ : X → E) : Prop where
  cont : Continuous Δ
  centre : Δ c0 = gam (spd F c0)
  boundary : ∀ p : X, (p : E).2 = 0 → ‖(p : E).1‖ = 1 → Δ p = ((p : E).1 * cis (spd F p), 0)
  mem : ∀ p : X, (p : E).2 = 0 → Δ p ∈ XS

variable {F}

theorem T_zero : T 0 = 0 := by simp only [T, sub_zero, Real.log_one, neg_zero]

theorem psi1_gX {t : ℝ} (ht : 0 ≤ t) : psi1 F (gX t) = gam (G F t) := by
  simp only [psi1, G, gX_val ht, norm_gam_fst ht, T_rho]

theorem psi1_c0 : psi1 F c0 = gam (spd F c0) := by
  simp only [psi1, c0, Prod.fst_zero, norm_zero, T_zero, zero_add]

theorem fE_disc {Δ : X → E} {p : X} (hp : (p : E).2 = 0) : fE F Δ p = Δ p := ite_eq_left hp

theorem fE_gX {Δ : X → E} (hΔ : DiscData F Δ) {t : ℝ} (ht : 0 ≤ t) :
    fE F Δ (gX t) = gam (G F t) := by
  rcases eq_or_lt_of_le ht with h | h
  · subst h
    rw [gX_zero, fE_disc (by simp only [c0, Prod.snd_zero]), hΔ.centre, G_zero]
  · rw [fE, ite_eq_right (gX_snd_pos h).ne', psi1_gX ht]

theorem G_nonneg {t : ℝ} (ht : 0 ≤ t) : 0 ≤ G F t := ht.trans (le_G t)

theorem fE_mem {Δ : X → E} (hΔ : DiscData F Δ) (p : X) : fE F Δ p ∈ XS := by
  rcases cases_point p with hp | ⟨t, ht, rfl⟩
  · rw [fE_disc hp]; exact hΔ.mem p hp
  · rw [fE_gX hΔ ht.le]; exact gam_mem_XS (G_nonneg ht.le)

/-- The self-map of `X` defined by a disc formula. -/
def fX {Δ : X → E} (hΔ : DiscData F Δ) (p : X) : X := ⟨fE F Δ p, fE_mem hΔ p⟩

theorem fX_val {Δ : X → E} (hΔ : DiscData F Δ) (p : X) : (fX hΔ p : E) = fE F Δ p := rfl

/-! ### Continuity -/

theorem sig_eq_rho (t : ℝ) : sig t = rho t * (1 - rho t) := by
  simp only [sig, rho]; ring

/-- Spiral points satisfy `x = ‖z‖ (1 - ‖z‖)`, hence so does every point of its closure. -/
theorem closure_spiral_subset :
    closure {q : X | (q : E).2 = 0}ᶜ ⊆ {q : X | (q : E).2 = ‖(q : E).1‖ * (1 - ‖(q : E).1‖)} := by
  refine closure_minimal ?_ (isClosed_eq (continuous_snd.comp continuous_subtypeVal) (by fun_prop))
  intro q hq
  rcases cases_point q with h | ⟨t, ht, rfl⟩
  · exact absurd h hq
  · change (gX t : E).2 = ‖(gX t : E).1‖ * (1 - ‖(gX t : E).1‖)
    rw [gX_val ht.le, norm_gam_fst ht.le, gam_snd, sig_eq_rho]

theorem continuousAt_psi1 {p : X} (hp : ‖(p : E).1‖ < 1) : ContinuousAt (psi1 F) p := by
  unfold psi1 T
  have hn : Continuous fun q : X ↦ ‖(q : E).1‖ := by fun_prop
  have hlog : ContinuousAt (fun q : X ↦ Real.log (1 - ‖(q : E).1‖)) p := by
    refine (Real.continuousAt_log (by linarith)).comp ?_
    exact (continuous_const.sub hn).continuousAt
  exact continuous_gam.continuousAt.comp (hlog.neg.add (continuous_spd F).continuousAt)

theorem continuousAt_psi2 {p : X} (hp : (p : E).1 ≠ 0) : ContinuousAt (psi2 F) p := by
  unfold psi2
  have hz : Continuous fun q : X ↦ (q : E).1 := by fun_prop
  have hn : Continuous fun q : X ↦ ‖(q : E).1‖ := by fun_prop
  have hs := continuous_spd F
  have hu : Continuous fun q : X ↦ (1 - ‖(q : E).1‖) * Real.exp (-spd F q) := by fun_prop
  have hdiv : ContinuousAt (fun q : X ↦ (q : E).1 / (‖(q : E).1‖ : ℂ)) p := by
    refine hz.continuousAt.div (Complex.continuous_ofReal.comp hn).continuousAt ?_
    simpa only [ne_eq, Complex.ofReal_eq_zero, norm_eq_zero] using hp
  refine ContinuousAt.prodMk ?_ ?_
  · refine ContinuousAt.mul (ContinuousAt.mul ?_ hdiv) (continuous_cis.comp hs).continuousAt
    exact (Complex.continuous_ofReal.comp (continuous_const.sub hu)).continuousAt
  · exact (hu.mul (continuous_const.sub hu)).continuousAt

theorem psi2_gX {t : ℝ} (ht : 0 < t) : psi2 F (gX t) = psi1 F (gX t) := by
  rw [psi1_gX ht.le]
  set s := spd F (gX t)
  have hr : 0 < rho t := rho_pos ht
  have hn : ‖(gX t : E).1‖ = rho t := by rw [gX_val ht.le, norm_gam_fst ht.le]
  have hu : (1 - rho t) * Real.exp (-s) = Real.exp (-(t + s)) := by
    rw [one_sub_rho, ← Real.exp_add]; ring_nf
  have hG : G F t = t + s := rfl
  unfold psi2
  rw [hn, hu, hG]
  refine Prod.ext ?_ ?_
  · change ((1 - Real.exp (-(t + s)) : ℝ) : ℂ) * ((gX t : E).1 / (rho t : ℂ)) * cis s =
      (rho (t + s) : ℂ) * cis (t + s)
    rw [gX_val ht.le, gam_fst, cis_add]
    have : (rho t : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
    rw [mul_div_cancel_left₀ (cis t) this]
    simp only [rho]; ring
  · change Real.exp (-(t + s)) * (1 - Real.exp (-(t + s))) = sig (t + s)
    rfl

theorem psi2_boundary {p : X} (h1 : ‖(p : E).1‖ = 1) :
    psi2 F p = ((p : E).1 * cis (spd F p), 0) := by
  unfold psi2
  rw [h1]
  simp only [sub_self, zero_mul, sub_zero, Complex.ofReal_one, div_one, one_mul, mul_one]

theorem continuous_fE {Δ : X → E} (hΔ : DiscData F Δ) : Continuous (fE F Δ) := by
  rw [continuous_iff_continuousAt]
  intro p
  set Dx : Set X := {q : X | (q : E).2 = 0} with hDx_def
  have hDx : IsClosed Dx := isClosed_eq (continuous_snd.comp continuous_subtypeVal)
    continuous_const
  rw [← continuousWithinAt_univ, ← union_compl_self Dx, continuousWithinAt_union]
  constructor
  · by_cases hp : p ∈ Dx
    · exact hΔ.cont.continuousWithinAt.congr (fun q hq ↦ ite_eq_left hq) (ite_eq_left hp)
    · exact continuousWithinAt_of_notMem_closure (by rwa [hDx.closure_eq])
  · by_cases hcl : p ∈ closure Dxᶜ
    swap
    · exact continuousWithinAt_of_notMem_closure hcl
    have hrel : (p : E).2 = ‖(p : E).1‖ * (1 - ‖(p : E).1‖) := closure_spiral_subset hcl
    by_cases h1 : ‖(p : E).1‖ < 1
    · refine (continuousAt_psi1 h1).continuousWithinAt.congr (fun q hq ↦ ite_eq_right hq) ?_
      by_cases hp2 : (p : E).2 = 0
      · have hz : ‖(p : E).1‖ = 0 := by
          rw [hp2] at hrel
          rcases mul_eq_zero.1 hrel.symm with h | h
          · exact h
          · exact absurd h (by linarith)
        have hp0 : p = c0 := Subtype.ext (Prod.ext (norm_eq_zero.1 hz) hp2)
        subst hp0
        rw [fE_disc hp2, hΔ.centre, psi1_c0]
      · exact ite_eq_right hp2
    · have hn : ‖(p : E).1‖ = 1 := le_antisymm (norm_le_one p) (not_lt.1 h1)
      have hp2 : (p : E).2 = 0 := by rw [hrel, hn]; ring
      have hz : (p : E).1 ≠ 0 := by
        intro h; rw [h, norm_zero] at hn; exact zero_ne_one hn
      refine (continuousAt_psi2 (F := F) hz).continuousWithinAt.congr (fun q hq ↦ ?_) ?_
      · rcases cases_point q with h | ⟨t, ht, rfl⟩
        · exact absurd h hq
        · rw [fE, ite_eq_right (gX_snd_pos ht).ne', psi2_gX ht]
      · rw [fE_disc hp2, hΔ.boundary p hp2 hn, psi2_boundary hn]

theorem continuous_fX {Δ : X → E} (hΔ : DiscData F Δ) : Continuous (fX hΔ) :=
  Continuous.subtype_mk (continuous_fE hΔ) (fE_mem hΔ)

end construction

end TopologyByExample.OpenProblems.Solutions.TbeOp4204

end
end _Consolidated_020
