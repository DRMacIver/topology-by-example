/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DendriteCut
public import TopologyByExample.OpenProblems.Opit2Ch18To37
import all TopologyByExample.Theorems.DendriteContraction
import Mathlib.Topology.Order.LeftRightNhds

/-!
# Charts of finite trees

Let `X` be a dendrite with finitely many end points. Every arc from a point `u` extends to an end
point (`exists_endpoint_beyond`). So the height function of an arc has only finitely many fibres
which are not points, and `X` is covered by finitely many arcs with height functions
(`exists_charts`). In the same way we describe the finitely many branches of `X` at a point
(`exists_branches`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.DendriteTheory TopologyByExample.OpenProblems.Opit2Ch18To37
open TopologyByExample.OpenProblems.Resolved.DendriteWedge

namespace TopologyByExample.OpenProblems.Resolved.TreeMaps

variable {X : Type} [TopologicalSpace X]

theorem injPath (hX : DendriteSpace X) : InjectivelyPathConnectedSpace X := by
  have := hX.1
  have := hX.2.1
  have := hX.2.2.1
  have := hX.2.2.2.1
  exact Peano.injectivelyPathConnectedSpace

theorem locPath (hX : DendriteSpace X) : LocallyPathConnectedSpace X := by
  have := hX.1
  have := hX.2.1
  have := hX.2.2.2.1
  let := metrizableSpaceMetric X
  exact LocallyConnectedPaths.locallyPathConnectedSpace

/-- A continuous function which is strictly monotone along the arcs from `u`. -/
theorem exists_measure (hX : DendriteSpace X) (u : X) : ∃ μ : X → ℝ, Continuous μ ∧
    ∀ x y, y ∈ arcHull u x → y ≠ x → μ y < μ x := by
  have := hX.1
  have := hX.2.1
  have := hX.2.2.1
  have := hX.2.2.2.1
  have := injPath hX
  have := locPath hX
  let := metrizableSpaceMetric X
  obtain ⟨q, hq⟩ := exists_dense_seq X
  exact ⟨arcMeasure q u, continuous_arcMeasure hX.2.2.2.2 u q, fun x y h1 h2 ↦
    arcMeasure_strictMono hX.2.2.2.2 u q hq h1 h2⟩

theorem arcHull_antisymm (hX : DendriteSpace X) {u x y : X} (hxy : x ∈ arcHull u y)
    (hyx : y ∈ arcHull u x) : x = y := by
  obtain ⟨μ, -, hμ⟩ := exists_measure hX u
  by_contra h
  exact absurd (hμ y x hxy h) (hμ x y hyx (Ne.symm h)).not_gt

theorem mem_arcHull_trans (hX : DendriteSpace X) {u x y z : X} (hxy : x ∈ arcHull u y)
    (hyz : y ∈ arcHull u z) : x ∈ arcHull u z := by
  have := hX.2.1
  have := injPath hX
  have := locPath hX
  exact arcHull_subset_arcHull hX.2.2.2.2 (left_mem_arcHull u z) hyz hxy

/-- The points beyond `x`, seen from `u`, form a closed set. -/
theorem isClosed_beyond (hX : DendriteSpace X) (u x : X) : IsClosed {w | x ∈ arcHull u w} := by
  have := hX.2.1
  have := hX.2.2.2.1
  have := injPath hX
  have := locPath hX
  by_cases hux : u = x
  · subst hux
    simp only [left_mem_arcHull, ofPred_true, isClosed_univ]
  have h1 : {w | x ∈ arcHull u w} = (connectedComponentIn {x}ᶜ u)ᶜ := by
    ext w
    rw [mem_ofPred_eq, mem_compl_iff, ← not_iff_not, not_not]
    constructor
    · intro h
      have h3 : arcHull u w ⊆ {x}ᶜ := by
        intro z hz hzx
        rw [mem_singleton_iff.1 hzx] at hz
        exact h hz
      exact (isPreconnected_arcHull hX.2.2.2.2 u w).subset_connectedComponentIn
        (left_mem_arcHull u w) h3
        (right_mem_arcHull u w)
    · intro h h2
      exact connectedComponentIn_subset _ _
        (arcHull_subset isPreconnected_connectedComponentIn
          (mem_connectedComponentIn hux) h h2) rfl
  rw [h1]
  exact isOpen_compl_singleton.connectedComponentIn.isClosed_compl

/-- Every arc extends to an end point. -/
theorem exists_endpoint_beyond (hX : DendriteSpace X) (u x : X) :
    ∃ w, IsEndpointInDendroid w ∧ x ∈ arcHull u w := by
  have := hX.1
  have := hX.2.1
  have := injPath hX
  have := locPath hX
  obtain ⟨μ, hμc, hμ⟩ := exists_measure hX u
  obtain ⟨w, hw, hmax⟩ := (isClosed_beyond hX u x).isCompact.exists_isMaxOn
    ⟨x, right_mem_arcHull u x⟩ hμc.continuousOn
  refine ⟨w, fun e he t ht ↦ ?_, hw⟩
  -- if `w` were an interior point of an arc, one could go on beyond `w`
  have key : ∀ a, w ∈ arcHull u a → a = w := by
    intro a ha
    by_contra h
    exact absurd (hμ a w ha (Ne.symm h)) (not_lt.2 (hmax (mem_arcHull_trans hX hw ha)))
  let p : Path (e 0) (e 1) := ⟨⟨e, he.continuous⟩, rfl, rfl⟩
  have hr : range p = arcHull (e 0) (e 1) := range_eq_arcHull hX.2.2.2.2 p he.injective
  have hw' : w ∈ arcHull (e 0) (e 1) := hr ▸ ⟨t, ht⟩
  rcases arcHull_triangle_subset hX.2.2.2.2 (e 0) u (e 1) hw' with h | h
  · rw [arcHull_comm] at h
    exact Or.inl (he.injective (ht.trans (key _ h).symm))
  · exact Or.inr (he.injective (ht.trans (key _ h).symm))

/-- A set which is open and becomes closed by adding one point contains an end point. -/
theorem exists_endpoint_mem (hX : DendriteSpace X) {C : Set X} {q : X} (hC : IsOpen C)
    (hCq : IsClosed (C ∪ {q})) (hq : q ∉ C) (hne : C.Nonempty) :
    ∃ w ∈ C, IsEndpointInDendroid w := by
  have := hX.2.1
  have := injPath hX
  have := locPath hX
  obtain ⟨c, hc⟩ := hne
  obtain ⟨w, hw, hcw⟩ := exists_endpoint_beyond hX q c
  refine ⟨w, ?_, hw⟩
  by_contra hwC
  have h1 : q ∈ arcHull c w := by
    by_contra h2
    obtain ⟨z, -, hz1, hz2⟩ := isPreconnected_arcHull hX.2.2.2.2 c w C (C ∪ {q})ᶜ hC
      hCq.isOpen_compl (fun z hz ↦ by
        by_cases h3 : z ∈ C
        · exact Or.inl h3
        · refine Or.inr ?_
          rintro (h4 | h4)
          · exact h3 h4
          · exact h2 (mem_singleton_iff.1 h4 ▸ hz)) ⟨c, left_mem_arcHull c w, hc⟩
      ⟨w, right_mem_arcHull c w, fun h3 ↦ h3.elim hwC fun h4 ↦ h2 (by
        rw [← mem_singleton_iff.1 h4]
        exact right_mem_arcHull c w)⟩
    exact hz2 (Or.inl hz1)
  rw [arcHull_comm] at h1 hcw
  exact hq (arcHull_antisymm hX h1 hcw ▸ hc)

theorem forest (hX : DendriteSpace X) : Forest X := ⟨hX.1, hX.2.1, hX.2.2.2.1, hX.2.2.2.2⟩

/-- Only finitely many fibres of a height function are not points. -/
theorem finite_bad (hX : DendriteSpace X) (hfin : {p : X | IsEndpointInDendroid p}.Finite)
    {u v : X} (H : Height u v) :
    {s | s ∈ Icc (0 : ℝ) 1 ∧ ∃ w, H.h w = s ∧ w ≠ H.γ s}.Finite := by
  have := hX.2.1
  refine (hfin.image H.h).subset ?_
  rintro s ⟨hs, w, hw, hne⟩
  have h1 : H.h ⁻¹' {s} \ {H.γ s} ∪ {H.γ s} = H.h ⁻¹' {s} :=
    sdiff_union_of_subset (singleton_subset_iff.2 (H.h_γ s hs))
  obtain ⟨z, hz, hze⟩ := exists_endpoint_mem hX (H.opn s hs)
    (h1.symm ▸ isClosed_singleton.preimage H.cont) (fun h ↦ h.2 rfl) ⟨w, hw, hne⟩
  exact ⟨z, hze, hz.1⟩

theorem arcHull_mem_arc {u v : X} (H : Height u v) {x : X}
    (hx : x ∈ arcHull u v) : ∃ s ∈ Icc (0 : ℝ) 1, H.γ s = x :=
  arcHull_subset (isPreconnected_Icc.image _ H.contγ.continuousOn)
    ⟨0, ⟨le_rfl, zero_le_one⟩, H.zero⟩ ⟨1, ⟨zero_le_one, le_rfl⟩, H.one⟩ hx

/-- A finite tree is covered by finitely many arcs with height functions, almost all of whose
fibres are points. -/
public theorem exists_charts (hX : DendriteSpace X)
    (hfin : {p : X | IsEndpointInDendroid p}.Finite) (u : X) :
    ∃ (ι : Type) (_ : Finite ι) (h : ι → X → ℝ) (γ : ι → ℝ → X) (B : ι → Set ℝ),
      (∀ i, Continuous (h i)) ∧ (∀ i, Continuous (γ i)) ∧ (∀ i, (B i).Finite) ∧
      (∀ i, 0 ∈ B i ∧ 1 ∈ B i) ∧ (∀ i, ∀ s ∈ Icc (0 : ℝ) 1, h i (γ i s) = s) ∧
      (∀ i, ∀ s ∈ Icc (0 : ℝ) 1, s ∉ B i → ∀ w, h i w = s → w = γ i s) ∧
      ∀ x, x ≠ u → ∃ i, ∃ s ∈ Icc (0 : ℝ) 1, x = γ i s := by
  have := hX.2.2.1
  let ι : Type := {v : X // IsEndpointInDendroid v ∧ v ≠ u}
  have hι : Finite ι := (hfin.subset fun v hv ↦ hv.1 :
    {v : X | IsEndpointInDendroid v ∧ v ≠ u}.Finite).to_subtype
  have hH : ∀ v : ι, Nonempty (Height u v.val) := fun v ↦ exists_height (forest hX)
    v.property.2.symm (by rw [PreconnectedSpace.connectedComponent_eq_univ]; exact mem_univ _)
  let H : ∀ v : ι, Height u v.val := fun v ↦ (hH v).some
  refine ⟨ι, hι, fun v ↦ (H v).h, fun v ↦ (H v).γ,
    fun v ↦ {s | s ∈ Icc (0 : ℝ) 1 ∧ ∃ w, (H v).h w = s ∧ w ≠ (H v).γ s} ∪ {0, 1},
    fun v ↦ (H v).cont, fun v ↦ (H v).contγ,
    fun v ↦ (finite_bad hX hfin (H v)).union ((finite_singleton _).insert _),
    fun v ↦ ⟨Or.inr (Or.inl rfl), Or.inr (Or.inr rfl)⟩, fun v ↦ (H v).h_γ,
    fun v s hs hsB w hw ↦ ?_, fun x hx ↦ ?_⟩
  · by_contra h
    exact hsB (Or.inl ⟨hs, w, hw, h⟩)
  · obtain ⟨w, hw, hxw⟩ := exists_endpoint_beyond hX u x
    have hwu : w ≠ u := by
      rintro rfl
      rw [arcHull_self] at hxw
      exact hx hxw
    obtain ⟨s, hs, hsx⟩ := arcHull_mem_arc (H ⟨w, hw, hwu⟩) hxw
    exact ⟨⟨w, hw, hwu⟩, s, hs, hsx.symm⟩

/-- A branch at `q`: a function `h` which is positive on the branch, together with an arc `b` in the
branch starting at `q`, such that the fibres of `h` over `(0, ℓ)` are the points of the arc. -/
public structure Branch (q : X) (ℓ : ℝ) where
  /-- The height above `q`. -/
  h : X → ℝ
  /-- The arc starting at `q`. -/
  b : ℝ → X
  /-- The height is continuous. -/
  cont : Continuous h
  /-- The arc is continuous. -/
  contb : Continuous b
  /-- The arc starts at `q`. -/
  zero : b 0 = q
  /-- The height is not negative. -/
  nonneg : ∀ x, 0 ≤ h x
  /-- The height is the parameter on the arc. -/
  h_b : ∀ s, 0 ≤ s → s < ℓ → h (b s) = s
  /-- The fibres near `q` are points. -/
  fib : ∀ s, 0 < s → s < ℓ → ∀ x, h x = s → x = b s
  /-- The other branches are open. -/
  opn : IsOpen (h ⁻¹' {0} \ {q})

/-- A finite tree has finitely many branches at each point. -/
public theorem exists_branches (hX : DendriteSpace X)
    (hfin : {p : X | IsEndpointInDendroid p}.Finite) (q : X) :
    ∃ ℓ > 0, ∃ (ι : Type) (_ : Finite ι) (β : ι → Branch q ℓ),
      (∀ w, w ≠ q → ∃ i, 0 < (β i).h w) ∧
      ∀ i j w, 0 < (β i).h w → 0 < (β j).h w → i = j := by
  have := hX.2.1
  have := hX.2.2.1
  have := injPath hX
  have := locPath hX
  let E : Set X := {v | IsEndpointInDendroid v ∧ v ≠ q}
  have hE : E.Finite := hfin.subset fun v hv ↦ hv.1
  let c : X → Set X := fun v ↦ connectedComponentIn {q}ᶜ v
  have hι : Finite (c '' E) := (hE.image c).to_subtype
  choose v hvE hvc using fun i : c '' E ↦ i.property
  have hH : ∀ i, Nonempty (Height q (v i)) := fun i ↦ exists_height (forest hX)
    (hvE i).2.symm (by rw [PreconnectedSpace.connectedComponent_eq_univ]; exact mem_univ _)
  let H : ∀ i, Height q (v i) := fun i ↦ (hH i).some
  have h01 : ∀ i x, (H i).h x ∈ Icc (0 : ℝ) 1 := fun i x ↦ (H i).mem x (by
    rw [PreconnectedSpace.connectedComponent_eq_univ]
    exact mem_univ _)
  have hq0 : ∀ i, (H i).h q = 0 := fun i ↦ by
    have := (H i).h_γ 0 ⟨le_rfl, zero_le_one⟩
    rwa [(H i).zero] at this
  have hv1 : ∀ i, (H i).h (v i) = 1 := fun i ↦ by
    have := (H i).h_γ 1 ⟨zero_le_one, le_rfl⟩
    rwa [(H i).one] at this
  have hop : ∀ i, IsOpen ((H i).h ⁻¹' {0} \ {q}) := fun i ↦ by
    have := (H i).opn 0 ⟨le_rfl, zero_le_one⟩
    rwa [(H i).zero] at this
  -- the points of positive height form the component of `v i`
  have hcomp : ∀ i x, 0 < (H i).h x ↔ x ∈ i.val := by
    intro i x
    rw [← hvc i]
    constructor
    · intro hx
      have h1 : IsPreconnected ((H i).h ⁻¹' Ioc 0 1) :=
        (H i).conn _ Ioc_subset_Icc_self isPreconnected_Ioc
      refine h1.subset_connectedComponentIn ?_ ?_ ⟨hx, (h01 i x).2⟩
      · rw [mem_preimage, hv1]
        exact ⟨zero_lt_one, le_rfl⟩
      · intro y hy hyq
        rw [mem_preimage, mem_singleton_iff.1 hyq, hq0] at hy
        exact lt_irrefl _ hy.1
    · intro hx
      by_contra h
      have h0 : (H i).h x = 0 := le_antisymm (not_lt.1 h) (h01 i x).1
      have hxq : x ≠ q := connectedComponentIn_subset _ _ hx
      obtain ⟨y, -, hy1, hy2⟩ := (isPreconnected_connectedComponentIn (x := v i) (F := {q}ᶜ))
        ((H i).h ⁻¹' Ioi 0) ((H i).h ⁻¹' {0} \ {q}) (isOpen_Ioi.preimage (H i).cont) (hop i)
        (fun y hy ↦ by
          rcases (h01 i y).1.eq_or_lt with h1 | h1
          · exact Or.inr ⟨h1.symm, connectedComponentIn_subset _ _ hy⟩
          · exact Or.inl h1)
        ⟨v i, mem_connectedComponentIn (hvE i).2, by
          rw [mem_preimage, hv1]
          exact zero_lt_one⟩ ⟨x, hx, h0, hxq⟩
      exact absurd hy2.1 (ne_of_gt hy1)
  have hgood : ∀ i, ∃ ℓ > 0, ℓ ≤ 1 ∧ ∀ s, 0 < s → s < ℓ → ∀ x, (H i).h x = s → x = (H i).γ s := by
    intro i
    have h1 := ((finite_bad hX hfin (H i)).sdiff (t := {0})).isClosed
    obtain ⟨e, he, h2⟩ := Metric.isOpen_iff.1 h1.isOpen_compl 0 fun h ↦ h.2 rfl
    refine ⟨min e 1, lt_min he zero_lt_one, min_le_right _ _, fun s hs hse x hx ↦ ?_⟩
    by_contra h
    refine h2 (Metric.mem_ball.2 ?_) ⟨⟨⟨hs.le, (hse.trans_le (min_le_right _ _)).le⟩, x, hx, h⟩,
      hs.ne'⟩
    rw [Real.dist_eq, sub_zero, abs_of_pos hs]
    exact hse.trans_le (min_le_left _ _)
  choose l hl0 hl1 hl using hgood
  obtain ⟨ℓ, hℓ0, hℓ⟩ : ∃ ℓ > 0, ∀ i, ℓ ≤ l i := by
    have h1 : ∀ᶠ ℓ : ℝ in 𝓝[>] 0, ∀ i, ℓ ≤ l i := eventually_all.2 fun i ↦
      nhdsWithin_le_nhds (Iic_mem_nhds (hl0 i))
    obtain ⟨ℓ, h2, h3⟩ := (h1.and self_mem_nhdsWithin).exists
    exact ⟨ℓ, h3, h2⟩
  refine ⟨ℓ, hℓ0, c '' E, hι, fun i ↦ ⟨(H i).h, (H i).γ, (H i).cont, (H i).contγ, (H i).zero,
    fun x ↦ (h01 i x).1, fun s h0 h1 ↦ (H i).h_γ s ⟨h0, h1.le.trans ((hℓ i).trans (hl1 i))⟩,
    fun s h0 h1 ↦ hl i s h0 (h1.trans_le (hℓ i)), hop i⟩, fun w hw ↦ ?_, fun i j w hi hj ↦ ?_⟩
  · obtain ⟨z, hz, hwz⟩ := exists_endpoint_beyond hX q w
    have hzq : z ≠ q := by
      rintro rfl
      rw [arcHull_self] at hwz
      exact hw hwz
    refine ⟨⟨c z, z, ⟨hz, hzq⟩, rfl⟩, (hcomp _ _).2 ?_⟩
    have h1 : arcHull z w ⊆ {q}ᶜ := by
      intro y hy hyq
      rw [mem_singleton_iff.1 hyq] at hy
      rw [arcHull_comm] at hwz
      exact hw (arcHull_antisymm hX hwz hy)
    exact (isPreconnected_arcHull hX.2.2.2.2 z w).subset_connectedComponentIn
      (left_mem_arcHull z w) h1 (right_mem_arcHull z w)
  · have h1 := (hcomp i w).1 hi
    have h2 := (hcomp j w).1 hj
    rw [← hvc i] at h1
    rw [← hvc j] at h2
    refine Subtype.ext ?_
    rw [← hvc i, ← hvc j]
    exact (connectedComponentIn_eq h1).trans (connectedComponentIn_eq h2).symm

end TopologyByExample.OpenProblems.Resolved.TreeMaps
