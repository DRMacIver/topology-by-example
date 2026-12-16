/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcAttachmentMaps
public import TopologyByExample.Theorems.DendritePrefixAttachments
public import TopologyByExample.Theorems.SparseTwin018

/-!
# `TopologyByExample.Theorems.DendritePlanarity`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.PlaneLineExtensions
section _Consolidated_001

/-!
# Short plane segments avoiding a finite family of lines

A finite family of affine lines has only finitely many forbidden slopes.
Choose another slope. Lines through the starting point then meet the chosen
ray only there, while the other lines miss a sufficiently small neighborhood
of that point. Restricting the ray gives an actual short injective interval
map whose new segment lies in one affine line.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Metric unitInterval

namespace TopologyByExample.DendriteTheory.PlaneGeometry

/-- A genuine affine line specified by a nonzero normal vector. -/
structure Line where
  /-- The first coefficient of the normal vector. -/
  first : ℝ
  /-- The second coefficient of the normal vector. -/
  second : ℝ
  /-- The constant term in the affine equation. -/
  constant : ℝ
  /-- The normal vector is nonzero. -/
  normal_ne : first ≠ 0 ∨ second ≠ 0

/-- The continuous affine expression defining a line. -/
def Line.expression (L : Line) : C(ℝ × ℝ, ℝ) :=
  ⟨fun z ↦ L.first * z.1 + L.second * z.2 + L.constant, by fun_prop⟩

/-- The zero set of the affine equation. -/
def Line.carrier (L : Line) : Set (ℝ × ℝ) := L.expression ⁻¹' {0}

/-- Affine lines are closed. -/
theorem Line.isClosed_carrier (L : Line) : IsClosed L.carrier :=
  isClosed_singleton.preimage L.expression.continuous

/-- A finite family of lines admits a direction parallel to none of them. -/
theorem exists_admissible_slope (F : Finset Line) :
    ∃ s : ℝ, ∀ L ∈ F, L.first + L.second * s ≠ 0 := by
  obtain ⟨s, hs⟩ := (F.finite_toSet.image (fun L ↦ -L.first / L.second)).exists_notMem
  refine ⟨s, ?_⟩
  intro L hL he
  by_cases hzero : L.second = 0
  · have hfirst : L.first = 0 := by simpa only [hzero, zero_mul, add_zero] using he
    exact L.normal_ne.elim (fun h ↦ h hfirst) (fun h ↦ h hzero)
  · apply hs
    refine ⟨L, hL, ?_⟩
    apply Eq.symm
    apply (eq_div_iff hzero).mpr
    nlinarith

/-- The straight ray with prescribed starting point and finite slope. -/
def ray (p : ℝ × ℝ) (s : ℝ) : C(ℝ, ℝ × ℝ) :=
  ⟨fun u ↦ (p.1 + u, p.2 + u * s), by fun_prop⟩

/-- The ray begins at its prescribed point. -/
theorem ray_zero (p : ℝ × ℝ) (s : ℝ) : ray p s 0 = p := by
  ext <;> simp [ray]

/-- The affine expression along a ray has its expected linear increment. -/
theorem Line.expression_ray (L : Line) (p : ℝ × ℝ) (s u : ℝ) :
    L.expression (ray p s u) = L.expression p + u * (L.first + L.second * s) := by
  dsimp [Line.expression, ray]
  ring

/-- The line containing a ray of finite slope. -/
def rayLine (p : ℝ × ℝ) (s : ℝ) : Line :=
  ⟨-s, 1, s * p.1 - p.2, Or.inr one_ne_zero⟩

/-- The whole ray lies in its actual affine line. -/
theorem ray_mem_rayLine (p : ℝ × ℝ) (s u : ℝ) : ray p s u ∈ (rayLine p s).carrier := by
  change -s * (p.1 + u) + 1 * (p.2 + u * s) + (s * p.1 - p.2) = 0
  ring

/-- A short actual segment leaves a finite union of lines only at its starting point. -/
theorem exists_short_segment (F : Finset Line) (p : ℝ × ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(I, ℝ × ℝ), Function.Injective g ∧ g 0 = p ∧
      (∀ t, dist (g t) p < ε) ∧
      range g ∩ (⋃ L ∈ F, L.carrier) ⊆ {p} ∧
      ∃ L : Line, range g ⊆ L.carrier := by
  classical
  obtain ⟨s, hs⟩ := exists_admissible_slope F
  let U : Set (ℝ × ℝ) := ⋂ L ∈ F, if L.expression p = 0 then univ else L.carrierᶜ
  have hUo : IsOpen U := by
    apply isOpen_biInter_finset
    intro L _
    split_ifs
    · exact isOpen_univ
    · exact L.isClosed_carrier.isOpen_compl
  have hpU : p ∈ U := by
    apply mem_iInter₂.mpr
    intro L _
    split_ifs with h
    · trivial
    · exact h
  have hpre : IsOpen (ray p s ⁻¹' (U ∩ ball p ε)) :=
    (hUo.inter isOpen_ball).preimage (ray p s).continuous
  have hzero : (0 : ℝ) ∈ ray p s ⁻¹' (U ∩ ball p ε) := by
    rw [mem_preimage, ray_zero]
    exact ⟨hpU, mem_ball_self hε⟩
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hpre 0 hzero
  let g : C(I, ℝ × ℝ) := (ray p s).comp
    ⟨fun t ↦ (t : ℝ) * (δ / 2), continuous_subtypeVal.mul_const _⟩
  have hgmem (t : I) : g t ∈ U ∩ ball p ε := by
    apply hball
    change dist ((t : ℝ) * (δ / 2)) 0 < δ
    have ht0 := t.property.1
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (by positivity)]
    have ht := t.property.2
    nlinarith
  have hg0 : g 0 = p := by
    change ray p s ((0 : ℝ) * (δ / 2)) = p
    rw [zero_mul, ray_zero]
  refine ⟨g, ?_, hg0, (fun t ↦ (hgmem t).2), ?_, rayLine p s, ?_⟩
  · intro u v he
    have hfirst := congrArg Prod.fst he
    change p.1 + (u : ℝ) * (δ / 2) = p.1 + (v : ℝ) * (δ / 2) at hfirst
    apply Subtype.ext
    nlinarith
  · rintro z ⟨⟨t, rfl⟩, hz⟩
    obtain ⟨L, hLF, hzL⟩ := mem_iUnion₂.mp hz
    by_cases hLp : L.expression p = 0
    · have he : (t : ℝ) * (δ / 2) * (L.first + L.second * s) = 0 := by
        have hz0 : L.expression (g t) = 0 := hzL
        change L.expression (ray p s ((t : ℝ) * (δ / 2))) = 0 at hz0
        rw [L.expression_ray, hLp, zero_add] at hz0
        exact hz0
      have ht : (t : ℝ) = 0 := by
        have hδ0 : δ / 2 ≠ 0 := ne_of_gt (by positivity)
        exact (mul_eq_zero.mp ((mul_eq_zero.mp he).resolve_right (hs L hLF))).resolve_right hδ0
      have ht0 : t = 0 := Subtype.ext ht
      rw [ht0, hg0]
      rfl
    · have hnot := mem_iInter₂.mp (hgmem t).1 L hLF
      rw [ite_eq_right hLp] at hnot
      exact False.elim (hnot hzL)
  · rintro z ⟨t, rfl⟩
    exact ray_mem_rayLine p s ((t : ℝ) * (δ / 2))

end TopologyByExample.DendriteTheory.PlaneGeometry

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.DendritePlanePrefixes
section _Consolidated_002

/-!
# Actual finite-prefix embeddings in the plane

Embed a source prefix hull with its range contained in finitely many affine
lines. A short straight segment in an admissible direction extends the map
over its next gate arc. Closed-piece gluing and the exact source attachment
homeomorphism preserve the old embedding. Every step can change the full
retraction approximation by an arbitrarily small amount.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.DendriteTheory

open PlaneGeometry

variable {X : Type*} [MetricSpace X] [CompactSpace X] [LocallyPathConnectedSpace X]
variable [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X) (a : X) (d : ℕ → X)

/-- A finite-prefix embedding contained in a finite union of genuine plane lines. -/
structure PlanePrefixEmbedding (n : ℕ) where
  /-- The actual continuous plane map. -/
  map : C(PrefixStage a d n, ℝ × ℝ)
  /-- The map is injective. -/
  injective : Function.Injective map
  /-- A finite family of genuine affine lines covering its range. -/
  lines : Finset Line
  /-- Every image point lies on one of the specified lines. -/
  covers : range map ⊆ ⋃ L ∈ lines, L.carrier

/-- The corresponding continuous approximation on the whole source dendrite. -/
def PlanePrefixEmbedding.approximation {n : ℕ} (E : PlanePrefixEmbedding a d n) :
    C(X, ℝ × ℝ) := E.map.comp (prefixCoordinate hX a d n)

omit [CompactSpace X] [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X] in
/-- The initial singleton embeds at the origin in a genuine line. -/
theorem exists_initial_planePrefix : Nonempty (PlanePrefixEmbedding a d 0) := by
  classical
  let L : Line := ⟨1, 0, 0, Or.inl one_ne_zero⟩
  refine ⟨{ map := ContinuousMap.const _ (0, 0)
            injective := ?_
            lines := {L}
            covers := ?_ }⟩
  · intro x y _
    apply Subtype.ext
    have hx : x.val ∈ prefixCarrier a d 0 := x.property
    have hy : y.val ∈ prefixCarrier a d 0 := y.property
    rw [prefixCarrier_zero] at hx hy
    exact (mem_singleton_iff.mp hx).trans (mem_singleton_iff.mp hy).symm
  · rintro z ⟨x, rfl⟩
    refine mem_iUnion₂.mpr ⟨L, Finset.mem_singleton_self _, ?_⟩
    change (1 : ℝ) * 0 + 0 * 0 + 0 = 0
    norm_num

/-- A prefix step has an actual plane extension preserving the old hull and any error budget. -/
theorem exists_next_planePrefix (n : ℕ) (E : PlanePrefixEmbedding a d n)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ Q : PlanePrefixEmbedding a d (n + 1),
      (∀ x : PrefixStage a d n,
        Q.map ⟨x.val, monotone_prefixCarrier a d (Nat.le_succ n) x.property⟩ = E.map x) ∧
      dist (E.approximation hX a d) (Q.approximation hX a d) < ε := by
  classical
  let : CompactSpace (PrefixStage a d n) := compactSpace_prefixStage hX a d n
  by_cases hn : d n ∈ prefixCarrier a d n
  · have heq := prefixCarrier_succ_eq hX a d n hn
    let r : C(PrefixStage a d (n + 1), PrefixStage a d n) :=
      (prefixCoordinate hX a d n).comp ⟨Subtype.val, continuous_subtypeVal⟩
    have hr (z : PrefixStage a d (n + 1)) : (r z).val = z.val := by
      exact congrArg Subtype.val (prefixCoordinate_apply hX a d n
        ⟨z.val, by
          change z.val ∈ prefixCarrier a d n
          rw [← heq]
          exact z.property⟩)
    let Q : PlanePrefixEmbedding a d (n + 1) :=
      { map := E.map.comp r
        injective := fun x y he ↦ Subtype.ext
          ((hr x).symm.trans ((congrArg Subtype.val (E.injective he)).trans (hr y)))
        lines := E.lines
        covers := by
          rintro z ⟨x, rfl⟩
          exact E.covers (mem_range_self (r x)) }
    refine ⟨Q, ?_, ?_⟩
    · intro x
      exact congrArg E.map (prefixCoordinate_apply hX a d n x)
    · have he : E.approximation hX a d = Q.approximation hX a d := by
        apply ContinuousMap.ext
        intro x
        exact congrArg E.map (prefixCoordinate_comp hX a d (Nat.le_succ n) x).symm
      rw [he, dist_self]
      exact hε
  · let p := prefixGate hX a d n
    let H := prefixAttachmentHomeomorph hX a d n hn
    obtain ⟨g, hginj, hg0, hgsmall, hgavoid, L, hgL⟩ := exists_short_segment E.lines (E.map p) hε
    let F := ArcAttachment.extend p E.map g hg0
    have hFinj : Function.Injective F := by
      apply ArcAttachment.injective_extend p E.map g hg0 E.injective hginj
      intro z hz
      exact hgavoid ⟨hz.2, E.covers hz.1⟩
    have hFsmall (w : ArcAttachment.Space p) :
        dist (F w) (E.map (ArcAttachment.projection p w)) < ε := by
      have hw : w ∈ range (ArcAttachment.base p) ∪ range (ArcAttachment.arm p) :=
        ArcAttachment.range_base_union_range_arm p ▸ mem_univ w
      rcases hw with ⟨x, rfl⟩ | ⟨t, rfl⟩
      · change dist (ArcAttachment.extend p E.map g hg0 (ArcAttachment.base p x)) (E.map x) < ε
        rw [ArcAttachment.extend_base, dist_self]
        exact hε
      · change dist (ArcAttachment.extend p E.map g hg0 (ArcAttachment.arm p t)) (E.map p) < ε
        rw [ArcAttachment.extend_arm]
        exact hgsmall t
    let Q : PlanePrefixEmbedding a d (n + 1) :=
      { map := F.comp H.symm.toContinuousMap
        injective := hFinj.comp H.symm.injective
        lines := insert L E.lines
        covers := by
          rintro z ⟨x, rfl⟩
          have hr : F (H.symm x) ∈ range E.map ∪ range g :=
            ArcAttachment.range_extend p E.map g hg0 ▸ mem_range_self (H.symm x)
          rcases hr with hr | hr
          · obtain ⟨M, hM, hz⟩ := mem_iUnion₂.mp (E.covers hr)
            exact mem_iUnion₂.mpr ⟨M, Finset.mem_insert_of_mem hM, hz⟩
          · exact mem_iUnion₂.mpr ⟨L, Finset.mem_insert_self _ _, hgL hr⟩ }
    refine ⟨Q, ?_, ?_⟩
    · intro x
      have hx : H (ArcAttachment.base p x) =
          (⟨x.val, monotone_prefixCarrier a d (Nat.le_succ n) x.property⟩ :
            PrefixStage a d (n + 1)) :=
        Subtype.ext (prefixAttachmentHomeomorph_base hX a d n hn x)
      change F (H.symm _) = E.map x
      rw [← hx, H.symm_apply_apply]
      exact ArcAttachment.extend_base p E.map g hg0 x
    · apply (ContinuousMap.dist_lt_iff hε).mpr
      intro x
      let z := prefixCoordinate hX a d (n + 1) x
      let w := H.symm z
      have hw : H w = z := H.apply_symm_apply z
      have hp : ArcAttachment.projection p w = prefixCoordinate hX a d n x := by
        rw [← prefixCoordinate_attachment hX a d n hn w, hw]
        exact prefixCoordinate_comp hX a d (Nat.le_succ n) x
      have hb := hFsmall w
      rw [hp] at hb
      exact (dist_comm _ _).trans_lt hb

end TopologyByExample.DendriteTheory

end
end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.DendritePlanarity
section _Consolidated_003

/-!
# Plane embeddings of dendrites

Short affine-line extensions of finite prefix trees and a controlled uniform
limit give an actual closed plane embedding of every dendrite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [MetricSpace X] [CompactSpace X] [LocallyPathConnectedSpace X]
variable [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X) (a : X) (d : ℕ → X)

/-- Finitely many source-prefix extensions fit within any prescribed total plane error. -/
theorem exists_later_planePrefix {n m : ℕ} (hnm : n ≤ m)
    (E : PlanePrefixEmbedding a d n) {ε : ℝ} (hε : 0 < ε) :
    ∃ Q : PlanePrefixEmbedding a d m,
      dist (E.approximation hX a d) (Q.approximation hX a d) < ε := by
  induction m, hnm using Nat.le_induction generalizing ε with
  | base => exact ⟨E, by simpa using hε⟩
  | succ m hnm ih =>
    obtain ⟨Q, hQ⟩ := ih (ε := ε / 2) (by positivity)
    obtain ⟨R, _, hR⟩ := exists_next_planePrefix hX a d m Q (ε := ε / 2) (by positivity)
    exact ⟨R, lt_of_le_of_lt (dist_triangle _ _ _) (by linarith)⟩

/-- All actual finite-prefix plane maps composed with their source retractions. -/
def planePrefixFamily : Set C(X, ℝ × ℝ) :=
  {f | ∃ n, ∃ E : PlanePrefixEmbedding a d n, E.approximation hX a d = f}

include hX a in
/-- A compact metric dendrite has an actual closed plane embedding. -/
theorem exists_plane_embedding (hd : DenseRange d) :
    ∃ e : C(X, ℝ × ℝ), IsClosedEmbedding e := by
  apply SmallFiberEmbeddings.exists_embedding (planePrefixFamily hX a d)
  · intro f hf ε hε η hη
    obtain ⟨n, E, rfl⟩ := hf
    obtain ⟨N, hN⟩ := prefixCoordinate_eventually_small hX a d hd hη
    obtain ⟨Q, hQ⟩ := exists_later_planePrefix hX a d
      (show n ≤ max n N from le_max_left _ _) E hε
    refine ⟨Q.approximation hX a d, ⟨max n N, Q, rfl⟩, hQ, ?_⟩
    intro x y he
    exact hN (max n N) (le_max_right _ _) x y (Q.injective he)
  · obtain ⟨E⟩ := exists_initial_planePrefix a d
    exact ⟨E.approximation hX a d, 0, E, rfl⟩

end TopologyByExample.DendriteTheory

namespace TopologyByExample

/-- Every dendrite in the standard topological definition embeds as a closed subset of the plane. -/
theorem DendriteSpace.exists_plane_embedding {X : Type*} [TopologicalSpace X]
    (hX : DendriteSpace X) : ∃ e : C(X, ℝ × ℝ), IsClosedEmbedding e := by
  let : CompactSpace X := hX.1
  let : MetrizableSpace X := hX.2.1
  let : ConnectedSpace X := hX.2.2.1
  let : LocallyConnectedSpace X := hX.2.2.2.1
  let := metrizableSpaceMetric X
  let : LocallyPathConnectedSpace X := LocallyConnectedPaths.locallyPathConnectedSpace
  let : InjectivelyPathConnectedSpace X := Peano.injectivelyPathConnectedSpace
  let a : X := Classical.choice inferInstance
  exact DendriteTheory.exists_plane_embedding hX.2.2.2.2 a (denseSeq X) (denseRange_denseSeq X)

end TopologyByExample

end
end
end _Consolidated_003
