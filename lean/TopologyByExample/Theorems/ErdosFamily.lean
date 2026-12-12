/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HighDimDispersionPartition
import all TopologyByExample.Spaces.HighDimDispersionPolishSpace
public import TopologyByExample.Theorems.ErdosInfinityFixed

/-!
# Erdős stars with a Polish space of labels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Metric Topology TopologicalSpace

namespace TopologyByExample.ErdosFamily

open ClosedSetMetricCollapse
open CompleteErdosInfinity

/-- Two copies of the label space index the branches. -/
public abbrev Z (X : Type) := X × Bool

/-- The complete metric used on the Boolean factor. -/
@[expose, instance_reducible] public noncomputable def boolMetric : MetricSpace Bool :=
  completelyMetrizableMetric Bool

attribute [local instance high] boolMetric

noncomputable local instance (priority := high) : UniformSpace Bool :=
  boolMetric.toUniformSpace

local instance : CompleteSpace Bool := complete_completelyMetrizableMetric _

variable {X : Type} [MetricSpace X]

/-- The whole fibre over infinity. -/
@[expose] public noncomputable def locus (X : Type) : Set (CompleteErdosInfinity × Z X) :=
  Prod.fst ⁻¹' {point}

/-- The Erdős star, with all points at infinity joined in one tip. -/
@[expose] public noncomputable def Space (X : Type) [MetricSpace X] : Type :=
  ClosedSetMetricCollapse.Space (locus X)

public noncomputable instance : MetricSpace (Space X) :=
  inferInstanceAs (MetricSpace (ClosedSetMetricCollapse.Space (locus X)))

variable [Nonempty X]

private theorem locus_nonempty (X : Type) [Nonempty X] : (locus X).Nonempty :=
  ⟨(point, Classical.arbitrary X, false), rfl⟩

private theorem locus_closed (X : Type) [MetricSpace X] : IsClosed (locus X) :=
  isClosed_singleton.preimage continuous_fst

/-- The common tip of the branches. -/
public noncomputable def tip (X : Type) [MetricSpace X] [Nonempty X] : Space X :=
  apex (locus X) (locus_nonempty X)

/-- A copy of the pointed extension of complete Erdős space. -/
@[expose] public noncomputable def branch (z : Z X) (x : CompleteErdosInfinity) : Space X :=
  mk (locus X) (x, z)

omit [Nonempty X] in
/-- Every branch map is continuous. -/
public theorem continuous_branch (z : Z X) : Continuous (branch z) :=
  (continuous_mk (locus X)).comp (continuous_id.prodMk continuous_const)

/-- The point at infinity on every branch maps to the tip. -/
@[simp] public theorem branch_point (z : Z X) : branch z point = tip X :=
  (mk_eq_apex_iff (locus X) (locus_closed X) (locus_nonempty X) _).mpr rfl

omit [Nonempty X] in
/-- The branches cover the star. -/
public theorem exists_branch (y : Space X) : ∃ z x, branch z x = y := by
  obtain ⟨⟨x, z⟩, h⟩ := surjective_mk (locus X) y
  exact ⟨z, x, h⟩

public instance : PreconnectedSpace (Space X) := by
  apply preconnectedSpace_of_transversal (locus X) (locus_closed X) (locus_nonempty X)
  rintro V hv ⟨⟨x, z⟩, hx⟩
  have hc : Continuous (fun t : CompleteErdosInfinity ↦ (t, z)) :=
    continuous_id.prodMk continuous_const
  have he := (hv.preimage hc).eq_univ ⟨x, hx⟩
  exact ⟨(point, z), (show point ∈ (fun t ↦ (t, z)) ⁻¹' V by rw [he]; trivial), rfl⟩

/-- Away from the tip the star is totally disconnected. -/
public theorem isTotallyDisconnected_compl_tip [TotallyDisconnectedSpace X] :
    IsTotallyDisconnected ({tip X}ᶜ : Set (Space X)) := by
  let A := ({point}ᶜ : Set CompleteErdosInfinity)
  have : TotallyDisconnectedSpace A :=
    totallyDisconnectedSpace_subtype_iff.mpr isTotallyDisconnected_compl_point
  let f : ((locus X)ᶜ : Set (CompleteErdosInfinity × Z X)) → A × Z X :=
    fun p ↦ (⟨p.val.1, p.property⟩, p.val.2)
  have hf : Continuous f :=
    (continuous_subtypeVal.fst.subtype_mk _).prodMk continuous_subtypeVal.snd
  have hi : Function.Injective f := fun _ _ h ↦
    Subtype.ext (Prod.ext (congrArg (fun t : A × Z X ↦ t.1.val) h)
      (congrArg (fun t : A × Z X ↦ t.2) h))
  let e := punctureHomeomorph (locus X) (locus_closed X) (locus_nonempty X)
  apply totallyDisconnectedSpace_subtype_iff.mp
  constructor
  exact isTotallyDisconnected_of_image (hf.comp e.symm.continuous).continuousOn
    (hi.comp e.symm.injective) (isTotallyDisconnected_of_totallyDisconnectedSpace _)

/-- The common tip is a dispersion point. -/
public theorem hasDispersionPoint [TotallyDisconnectedSpace X] : HasDispersionPoint (Space X) :=
  ⟨⟨tip X, isTotallyDisconnected_compl_tip⟩⟩

/-- The collapsed metric is complete and separable. -/
public theorem polishSpace_space [SecondCountableTopology X] [CompleteSpace X] :
    PolishSpace (Space X) :=
  polishSpace (locus X) (locus_nonempty X)

/-- The star is separable. -/
public theorem separableSpace [SecondCountableTopology X] [CompleteSpace X] :
    SeparableSpace (Space X) := by
  have := polishSpace_space (X := X)
  infer_instance

/-- The star is completely metrizable. -/
public theorem isCompletelyMetrizableSpace [SecondCountableTopology X] [CompleteSpace X] :
    IsCompletelyMetrizableSpace (Space X) := by
  have := polishSpace_space (X := X)
  infer_instance

/-- A slice away from the tip contains a closed copy of the dimension obstruction. -/
public theorem closed_label [CompleteSpace X] :
    IsClosedEmbedding (fun z : X ↦ branch (z, false) (ofErdos 0)) := by
  have h : Isometry (fun z : X ↦ ((z, false) : Z X)) := by
    rw [isometry_iff_dist_eq]
    intro z w
    simp [Prod.dist_eq]
  have hs : IsClosedEmbedding (fun z : Z X ↦ branch z (ofErdos 0)) :=
    Spaces.HighDimDispersionPolishSpace.closed_slice
      (isClosed_singleton (x := point)) (singleton_nonempty _) (ofErdos_ne_point 0)
      (locus_nonempty X)
  exact hs.comp h.isUniformEmbedding.isClosedEmbedding

private theorem distance_locus (x : CompleteErdosInfinity) (z : Z X) :
    infDist (x, z) (locus X) = dist x point := by
  apply le_antisymm
  · simpa [Prod.dist_eq] using
      (infDist_le_dist_of_mem (x := (x, z)) (show (point, z) ∈ (locus X) from rfl))
  apply (le_infDist (locus_nonempty X)).mpr
  rintro ⟨y, w⟩ hy
  change y = point at hy
  subst y
  exact le_max_left _ _

private def flip (z : Z X) : Z X := (z.1, !z.2)

private theorem flip_dist (z w : Z X) (x y : CompleteErdosInfinity) :
    dist (branch (flip z) x) (branch (flip w) y) = dist (branch z x) (branch w y) := by
  have he : dist (flip z) (flip w) = dist z w := by
    have h (a b : Bool) : dist (!a) (!b) = dist a b := by
      cases a <;> cases b <;> simp [dist_comm]
    simp only [flip, Prod.dist_eq, h]
  change dist (mk (locus X) (x, flip z)) (mk (locus X) (y, flip w)) =
    dist (mk (locus X) (x, z)) (mk (locus X) (y, w))
  rw [dist_mk, dist_mk, distance_locus, distance_locus, distance_locus, distance_locus]
  exact congrArg (fun d ↦ min (max (dist x y) d) (dist x point + dist y point)) he

/-- Interchanging the two copies of the index space gives a nonidentity isometry. -/
public theorem not_rigid : ¬ RigidSpace (Space X) := by
  classical
  choose z x hx using exists_branch (X := X)
  let f (u : Space X) := branch (flip (z u)) (x u)
  have hf (w : Z X) (a : CompleteErdosInfinity) :
      f (branch w a) = branch (flip w) a := by
    unfold f
    rw [← dist_eq_zero, flip_dist, hx, dist_self]
  have hinv : Function.Involutive f := by
    intro u
    obtain ⟨w, a, rfl⟩ := exists_branch u
    simp [hf, flip]
  have hc : Isometry f := isometry_iff_dist_eq.mpr fun u v ↦ by
    unfold f
    rw [flip_dist, hx, hx]
  let g : Space X ≃ₜ (Space X) := ⟨⟨f, f, hinv, hinv⟩, hc.continuous, hc.continuous⟩
  intro h
  let r := Classical.arbitrary X
  have he : f (branch (r, false) (ofErdos 0)) = branch (r, false) (ofErdos 0) :=
    congrArg (fun e : Space X ≃ₜ (Space X) ↦ e (branch (r, false) (ofErdos 0))) (RigidSpace.out g)
  rw [hf] at he
  have hi := mk_injective_on_compl (locus X) (locus_closed X) (locus_nonempty X)
    (x₁ := (ofErdos 0, flip (r, false))) (x₂ := (ofErdos 0, r, false))
    (ofErdos_ne_point 0) (ofErdos_ne_point 0) he
  exact (by decide : true ≠ false) (congrArg (fun t : CompleteErdosInfinity × Z X ↦ t.2.2) hi)

/-- Maps moving the tip are constant on every branch. -/
public theorem fixedPointProperty [TotallyDisconnectedSpace X] : FixedPointProperty (Space X) :=
  CompleteErdosInfinity.fixed_of_branches isTotallyDisconnected_compl_tip branch
    continuous_branch branch_point exists_branch

end TopologyByExample.ErdosFamily
