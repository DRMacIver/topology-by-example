/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Connectedness.Bundle10
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle23
public import TopologyByExample.Theorems.MetricAndDimension.Bundle08

/-!
# `TopologyByExample.Theorems.Connectedness.Bundle11`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.DendriteBranchExtensions
section _Consolidated_001

/-!
# Arbitrarily short arcs in unused branches

Every component of a punctured locally connected continuum has the removed
point in its closure. A finite union of embedded arcs meets only finitely many
such components. At an infinitely branching point one may therefore choose a
new arc, as short as desired, disjoint from the old finite tree except at its
initial point. Its other endpoint can be chosen in any set meeting every
nondegenerate subcontinuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace unitInterval Metric

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X]

/-- A component of a puncture is open and has at most the punctured point in its boundary. -/
theorem pointBoundary_puncture_component (c : X) (x : ({c}ᶜ : Set X)) :
    PointBoundary (connectedComponentIn ({c}ᶜ : Set X) x.val) c := by
  let C := connectedComponentIn ({c}ᶜ : Set X) x.val
  refine ⟨isClosed_singleton.isOpen_compl.connectedComponentIn, ?_, ?_⟩
  · intro hc
    exact connectedComponentIn_subset ({c}ᶜ : Set X) x.val hc rfl
  · intro z hz
    by_cases he : z = c
    · exact Or.inl he
    · apply Or.inr
      let V := connectedComponentIn ({c}ᶜ : Set X) z
      have hVo : IsOpen V := isClosed_singleton.isOpen_compl.connectedComponentIn
      have hzV : z ∈ V := mem_connectedComponentIn he
      obtain ⟨w, hwV, hwC⟩ := mem_closure_iff.mp hz V hVo hzV
      have heq : C = V := (connectedComponentIn_eq hwC).trans
        (connectedComponentIn_eq hwV).symm
      change z ∈ C
      rw [heq]
      exact hzV

/-- Every component of a punctured continuum accumulates at the punctured point. -/
theorem puncture_mem_closure_component [PreconnectedSpace X]
    (c : X) (x : ({c}ᶜ : Set X)) :
    c ∈ closure (connectedComponentIn ({c}ᶜ : Set X) x.val) := by
  let C := connectedComponentIn ({c}ᶜ : Set X) x.val
  have hb := pointBoundary_puncture_component c x
  by_contra hc
  have hclosed : IsClosed C := isClosed_of_closure_subset fun z hz ↦ by
    rcases hb.closure_subset hz with he | hzC
    · subst z
      exact False.elim (hc hz)
    · exact hzC
  have he : C = univ := (show IsClopen C from ⟨hclosed, hb.isOpen⟩).eq_univ
    ⟨x.val, mem_connectedComponentIn x.property⟩
  apply hb.not_mem
  change c ∈ C
  rw [he]
  trivial

omit [T1Space X] [LocallyConnectedSpace X] in
/-- A component outside the trace of a set is disjoint from that set. -/
theorem puncture_component_disjoint {c : X} {K : Set X} (x : ({c}ᶜ : Set X))
    (hx : ConnectedComponents.mk x ∉ componentTrace c K) :
    Disjoint (connectedComponentIn ({c}ᶜ : Set X) x.val) K := by
  apply disjoint_left.mpr
  intro y hy hyK
  rw [connectedComponentIn_eq_image x.property] at hy
  obtain ⟨z, hz, rfl⟩ := hy
  apply hx
  refine ⟨z, hyK, ?_⟩
  exact ConnectedComponents.coe_eq_coe'.mpr hz

end DendriteTheory

namespace DendriteTheory

variable {X : Type*} [MetricSpace X] [LocallyPathConnectedSpace X]
variable [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X)

include hX in
/-- An unused branch contains an arbitrarily short new arc ending at a prescribed port set. -/
theorem exists_short_arc_avoiding {P K : Set X} (hP : MeetsSubcontinua P) (c : X)
    (hK : (componentTrace c K).Finite)
    [Infinite (ConnectedComponents ({c}ᶜ : Set X))] {ε : ℝ} (hε : 0 < ε) :
    ∃ q ∈ P, q ≠ c ∧ ∃ g : Path c q, Function.Injective g ∧
      range g ∩ K ⊆ {c} ∧ ∀ t, dist (g t) c < ε := by
  obtain ⟨a, ha⟩ := hK.exists_notMem
  obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe a
  let C := connectedComponentIn ({c}ᶜ : Set X) x.val
  have hdis : Disjoint C K := puncture_component_disjoint x ha
  obtain ⟨U, ⟨hUo, hcU, hUc⟩, hUε⟩ :=
    (LocallyConnectedSpace.open_connected_basis c).mem_iff.mp (ball_mem_nhds c hε)
  obtain ⟨y, hyU, hyC⟩ := mem_closure_iff.mp (puncture_mem_closure_component c x) U hUo hcU
  have hyc : y ≠ c := connectedComponentIn_subset ({c}ᶜ : Set X) x.val hyC
  obtain ⟨f, hf⟩ := InjectivelyPathConnectedSpace.exists_injective_path c y hyc.symm
  have hfr : range f = arcHull c y := range_eq_arcHull hX f hf
  have hfU : range f ⊆ U := hfr ▸ arcHull_subset hUc.isPreconnected hcU hyU
  have hfC : f '' Ioi (0 : I) ⊆ C := by
    have havoid : f '' Ioi (0 : I) ⊆ ({c}ᶜ : Set X) := by
      rintro z ⟨t, ht, rfl⟩ he
      have ht0 : t = 0 := hf ((mem_singleton_iff.mp he).trans f.source.symm)
      exact (ne_of_gt ht) (congrArg Subtype.val ht0)
    have hconn := (isPreconnected_Ioi (a := (0 : I))).image f f.continuous.continuousOn
    have hs := hconn.subset_connectedComponentIn
      (show y ∈ f '' Ioi (0 : I) from ⟨1, zero_lt_one, f.target⟩) havoid
    exact hs.trans (connectedComponentIn_eq hyC).symm.subset
  obtain ⟨t, htP, ht0, ht1⟩ :=
    (hP.dense_arc_preimage f.toContinuousMap hf).exists_between (show (0 : I) < 1 from zero_lt_one)
  have hqc : f t ≠ c := by
    intro he
    have ht : t = 0 := hf (he.trans f.source.symm)
    exact (ne_of_gt ht0) ht
  obtain ⟨g, hg⟩ := InjectivelyPathConnectedSpace.exists_injective_path c (f t) hqc.symm
  have hgr : range g = arcHull c (f t) := range_eq_arcHull hX g hg
  have hgsub : range g ⊆ range f := hgr ▸ arcHull_subset
    (isPreconnected_range f.continuous) f.source_mem_range (mem_range_self t)
  refine ⟨f t, htP.1, hqc, g, hg, ?_, ?_⟩
  · rintro z ⟨hz, hzK⟩
    by_cases hzc : z = c
    · exact hzc
    · obtain ⟨u, rfl⟩ := hgsub hz
      have hu0 : (0 : I) < u := lt_of_le_of_ne bot_le (by
        intro hu
        apply hzc
        have he : u = 0 := hu.symm
        exact he ▸ f.source)
      exact False.elim (disjoint_left.mp hdis (hfC ⟨u, hu0, rfl⟩) hzK)
  · intro u
    exact hUε (hfU (hgsub (mem_range_self u)))

end DendriteTheory
end TopologyByExample

end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.DendriteFiniteBoundaries
section _Consolidated_002

/-!
# Finite-boundary neighborhoods in dendrites

A point on the initial part of the unique arc from p to y separates p from y.
Its p-side component has only that point in its boundary. Compactness extracts
finitely many such cuts to exclude the complement of a prescribed open
neighborhood. Their intersection is an open neighborhood of p with finite
boundary, contained in the prescribed neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [MetricSpace X] [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X]
variable (hX : NoSimpleClosedCurve X)

include hX in
/-- A one-point cut inside a neighborhood separates its center from any prescribed outside point. -/
theorem exists_pointBoundary_cut {p y : X} {U : Set X} (hU : IsOpen U)
    (hp : p ∈ U) (hy : y ∉ U) :
    ∃ c ∈ U, ∃ V : Set X, PointBoundary V c ∧ p ∈ V ∧ y ∉ closure V := by
  have hpy : p ≠ y := fun he ↦ hy (he ▸ hp)
  obtain ⟨f, hf⟩ := InjectivelyPathConnectedSpace.exists_injective_path p y hpy
  have hd : Dense (Ioo (0 : I) 1) := by
    apply dense_iff_exists_between.mpr
    intro a b hab
    obtain ⟨t, hat, htb⟩ := exists_between hab
    exact ⟨t, ⟨lt_of_le_of_lt a.property.1 hat, lt_of_lt_of_le htb b.property.2⟩, hat, htb⟩
  obtain ⟨t, ht, htU⟩ := hd.exists_mem_open (hU.preimage f.continuous)
    ⟨0, by simpa only [mem_preimage, f.source] using hp⟩
  have hpc : p ≠ f t := by
    intro he
    have he' := hf (f.source.trans he)
    exact (ne_of_gt ht.1) he'.symm
  let V := connectedComponentIn ({f t}ᶜ : Set X) p
  have hb : PointBoundary V (f t) := pointBoundary_puncture_component (f t) ⟨p, hpc⟩
  have hpV : p ∈ V := mem_connectedComponentIn hpc
  have hyV : y ∉ V := by
    intro hyV
    have hsub := hX.arc_subset_of_isPreconnected isPreconnected_connectedComponentIn hpV hyV f hf
    exact hb.not_mem (hsub (mem_range_self t))
  refine ⟨f t, htU, V, hb, hpV, ?_⟩
  intro hycl
  rcases hb.closure_subset hycl with he | he
  · exact hy (he ▸ htU)
  · exact hyV he

variable [CompactSpace X]

include hX in
/-- Every open neighborhood in a dendrite contains an open neighborhood with finite boundary. -/
theorem exists_finite_boundary_neighborhood (p : X) {U : Set X} (hU : IsOpen U) (hp : p ∈ U) :
    ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ V ⊆ U ∧ (frontier V).Finite := by
  classical
  have hcut (y : (Uᶜ : Set X)) := exists_pointBoundary_cut hX hU hp y.property
  choose c hc V hb hpV hyV using hcut
  have hcover : (Uᶜ : Set X) ⊆ ⋃ y : (Uᶜ : Set X), (closure (V y))ᶜ := by
    intro y hy
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, hyV ⟨y, hy⟩⟩
  obtain ⟨F, hF⟩ := hU.isClosed_compl.isCompact.elim_finite_subcover
    (fun y : (Uᶜ : Set X) ↦ (closure (V y))ᶜ) (fun _ ↦ isClosed_closure.isOpen_compl) hcover
  let W : Set X := ⋂ y ∈ F, V y
  have hWo : IsOpen W := isOpen_biInter_finset fun y _ ↦ (hb y).isOpen
  have hpW : p ∈ W := mem_iInter₂.mpr fun y _ ↦ hpV y
  have hWU : W ⊆ U := by
    intro x hx
    by_contra hxU
    obtain ⟨y, hyF, hxy⟩ := mem_iUnion₂.mp (hF hxU)
    exact hxy (subset_closure (mem_iInter₂.mp hx y hyF))
  refine ⟨W, hWo, hpW, hWU, ?_⟩
  apply (F.finite_toSet.image c).subset
  intro x hx
  by_contra hxC
  have hxW : x ∈ W := by
    apply mem_iInter₂.mpr
    intro y hy
    have hxcl : x ∈ closure (V y) :=
      closure_minimal (fun z hz ↦ subset_closure (mem_iInter₂.mp hz y hy))
        isClosed_closure hx.1
    rcases (hb y).closure_subset hxcl with he | he
    · exact False.elim (hxC ⟨y, hy, he.symm⟩)
    · exact he
  apply hx.2
  rw [hWo.interior_eq]
  exact hxW

end TopologyByExample.DendriteTheory

end
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.DendritePlanePrefixes
section _Consolidated_003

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

end _Consolidated_003

-- Source: TopologyByExample.Theorems.DendritePlanarity
section _Consolidated_004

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

end _Consolidated_004

-- Source: TopologyByExample.Theorems.MarkedDendriteExtensions
section _Consolidated_005

/-!
# Small marked extensions of finite-tree embeddings

An embedding of a compact finite union of arcs can be extended over one actual
interval attachment at an infinitely branching image point. The new interval
can have arbitrarily small image. Any countable set of its interior parameters,
and its new endpoint, can be sent into a prescribed countable set meeting all
nondegenerate subcontinua. The old embedding is preserved exactly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval Metric

namespace TopologyByExample.DendriteTheory

variable {X Y : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X]
variable [MetricSpace Y] [LocallyPathConnectedSpace Y] [InjectivelyPathConnectedSpace Y]

/-- Extend a finite-tree embedding over one new arc, preserving countably many marks. -/
theorem exists_marked_attachment_extension (hY : NoSimpleClosedCurve Y)
    (hX : HasFiniteArcCover X) {P : Set Y} (hP : MeetsSubcontinua P) (hPc : P.Countable)
    (f : C(X, Y)) (hf : Function.Injective f) (p : X)
    [Infinite (ConnectedComponents ({f p}ᶜ : Set Y))]
    {D : Set I} (hD : D.Countable) (hDint : D ⊆ Ioo 0 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ F : C(ArcAttachment.Space p, Y), Function.Injective F ∧
      (∀ x, F (ArcAttachment.base p x) = f x) ∧
      (∀ t ∈ D, F (ArcAttachment.arm p t) ∈ P) ∧ F (ArcAttachment.arm p 1) ∈ P ∧
      ∀ z, dist (F z) (f (ArcAttachment.projection p z)) < ε := by
  obtain ⟨q, hqP, _, g, hg, havoid, hsmall⟩ := exists_short_arc_avoiding hY hP (f p)
    (hX.finite_componentTrace_image f hf (f p)) hε
  obtain ⟨e, he0, he1, heD⟩ := hP.exists_arc_reparametrization hPc g.toContinuousMap hg
    hD hDint
  let a : C(I, Y) := g.toContinuousMap.comp e.toContinuousMap
  have ha0 : a 0 = f p := by
    change g (e 0) = f p
    rw [he0]
    exact g.source
  let F := ArcAttachment.extend p f a ha0
  refine ⟨F, ?_, ?_, ?_, ?_, ?_⟩
  · apply ArcAttachment.injective_extend p f a ha0 hf (hg.comp e.injective)
    rintro z ⟨hzf, t, rfl⟩
    exact havoid ⟨mem_range_self (e t), hzf⟩
  · intro x
    exact ArcAttachment.extend_base p f a ha0 x
  · intro t ht
    change ArcAttachment.extend p f a ha0 (ArcAttachment.arm p t) ∈ P
    rw [ArcAttachment.extend_arm]
    exact heD t ht
  · change ArcAttachment.extend p f a ha0 (ArcAttachment.arm p 1) ∈ P
    rw [ArcAttachment.extend_arm]
    change g (e 1) ∈ P
    rw [he1, g.target]
    exact hqP
  · intro z
    have hz : z ∈ range (ArcAttachment.base p) ∪ range (ArcAttachment.arm p) :=
      ArcAttachment.range_base_union_range_arm p ▸ mem_univ z
    rcases hz with ⟨x, rfl⟩ | ⟨t, rfl⟩
    · change dist (ArcAttachment.extend p f a ha0 (ArcAttachment.base p x)) (f x) < ε
      rw [ArcAttachment.extend_base, dist_self]
      exact hε
    · change dist (ArcAttachment.extend p f a ha0 (ArcAttachment.arm p t)) (f p) < ε
      rw [ArcAttachment.extend_arm]
      exact hsmall (e t)

end TopologyByExample.DendriteTheory

end
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.DendritePrefixEmbeddings
section _Consolidated_006

/-!
# Compatible marked embeddings of source prefix trees

The countable set of all future source gates is fixed before the embeddings
are chosen. Each finite prefix can then be embedded with all its marks in
infinitely branching target ports. The actual one-arc extension preserves the
old embedding exactly and changes its retraction approximation by any desired
positive amount.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.DendriteTheory

variable {X Y : Type*} [MetricSpace X] [CompactSpace X] [LocallyPathConnectedSpace X]
variable [InjectivelyPathConnectedSpace X] [MetricSpace Y]
variable (hX : NoSimpleClosedCurve X) (a : X) (d : ℕ → X) (P : Set Y)

/-- An actual prefix-tree embedding carrying every prescribed source mark to a target port. -/
structure MarkedPrefixEmbedding (n : ℕ) where
  /-- The actual continuous map on the finite prefix hull. -/
  map : C(PrefixStage a d n, Y)
  /-- The map is injective. -/
  injective : Function.Injective map
  /-- Every prescribed mark already in the hull is sent to a port. -/
  marks : ∀ x, x.val ∈ sourceMarks hX a d → map x ∈ P

/-- Compose a finite prefix embedding with its first-point retraction. -/
def MarkedPrefixEmbedding.approximation {n : ℕ} (E : MarkedPrefixEmbedding hX a d P n) :
    C(X, Y) := E.map.comp (prefixCoordinate hX a d n)

omit [CompactSpace X] in
/-- A target port supplies an embedding of the initial singleton prefix. -/
theorem exists_initial_markedPrefix (hP : P.Nonempty) :
    Nonempty (MarkedPrefixEmbedding hX a d P 0) := by
  obtain ⟨p, hp⟩ := hP
  refine ⟨{ map := ContinuousMap.const _ p
            injective := ?_
            marks := fun _ _ ↦ hp }⟩
  intro x y _
  apply Subtype.ext
  have hx := x.property
  have hy := y.property
  change x.val ∈ prefixCarrier a d 0 at hx
  change y.val ∈ prefixCarrier a d 0 at hy
  rw [prefixCarrier_zero] at hx hy
  exact (mem_singleton_iff.mp hx).trans (mem_singleton_iff.mp hy).symm

variable [LocallyPathConnectedSpace Y] [InjectivelyPathConnectedSpace Y]
variable (hY : NoSimpleClosedCurve Y) (hP : MeetsSubcontinua P) (hPc : P.Countable)
variable (hbranch : ∀ p ∈ P, Infinite (ConnectedComponents ({p}ᶜ : Set Y)))

include hY hP hPc hbranch in
/-- One source prefix step extends the embedding exactly and as little as desired. -/
theorem exists_next_markedPrefix (n : ℕ) (E : MarkedPrefixEmbedding hX a d P n)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ Q : MarkedPrefixEmbedding hX a d P (n + 1),
      (∀ x : PrefixStage a d n,
        Q.map ⟨x.val, monotone_prefixCarrier a d (Nat.le_succ n) x.property⟩ = E.map x) ∧
      dist (E.approximation hX a d P) (Q.approximation hX a d P) < ε := by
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
    let Q : MarkedPrefixEmbedding hX a d P (n + 1) :=
      { map := E.map.comp r
        injective := fun x y he ↦ Subtype.ext
          ((hr x).symm.trans ((congrArg Subtype.val (E.injective he)).trans (hr y)))
        marks := fun z hz ↦ E.marks (r z) (by rw [hr]; exact hz) }
    refine ⟨Q, ?_, ?_⟩
    · intro x
      exact congrArg E.map (prefixCoordinate_apply hX a d n x)
    · have he : E.approximation hX a d P = Q.approximation hX a d P := by
        ext x
        exact congrArg E.map (prefixCoordinate_comp hX a d (Nat.le_succ n) x).symm
      rw [he, dist_self]
      exact hε
  · let p := prefixGate hX a d n
    let H := prefixAttachmentHomeomorph hX a d n hn
    let g := prefixArc hX a d n hn
    let D : Set I := g ⁻¹' sourceMarks hX a d ∩ Ioo 0 1
    have hD : D.Countable := ((countable_sourceMarks hX a d).preimage
      (injective_prefixArc hX a d n hn)).mono inter_subset_left
    let : Infinite (ConnectedComponents ({E.map p}ᶜ : Set Y)) :=
      hbranch (E.map p) (E.marks p (gate_mem_sourceMarks hX a d n))
    obtain ⟨F, hFinj, hFbase, hFD, hFtip, hFsmall⟩ := exists_marked_attachment_extension hY
      (hasFiniteArcCover_prefixCarrier hX a d n) hP hPc E.map E.injective p hD
      inter_subset_right hε
    let Q : MarkedPrefixEmbedding hX a d P (n + 1) :=
      { map := F.comp H.symm.toContinuousMap
        injective := hFinj.comp H.symm.injective
        marks := by
          intro z hz
          let w := H.symm z
          have hw : H w = z := H.apply_symm_apply z
          have hcover : w ∈ range (ArcAttachment.base p) ∪ range (ArcAttachment.arm p) :=
            ArcAttachment.range_base_union_range_arm p ▸ mem_univ w
          change F w ∈ P
          rcases hcover with ⟨x, hx⟩ | ⟨t, ht⟩
          · rw [← hx, hFbase]
            apply E.marks
            have he : x.val = z.val :=
              (prefixAttachmentHomeomorph_base hX a d n hn x).symm.trans
                (congrArg Subtype.val ((congrArg H hx).trans hw))
            rw [he]
            exact hz
          · rw [← ht]
            by_cases ht0 : t = 0
            · rw [ht0, ArcAttachment.arm_zero, hFbase]
              exact E.marks p (gate_mem_sourceMarks hX a d n)
            · by_cases ht1 : t = 1
              · rw [ht1]
                exact hFtip
              · apply hFD t
                refine ⟨?_, ?_⟩
                · have he : g t = z.val :=
                    (prefixAttachmentHomeomorph_arm hX a d n hn t).symm.trans
                      (congrArg Subtype.val ((congrArg H ht).trans hw))
                  change g t ∈ sourceMarks hX a d
                  rw [he]
                  exact hz
                · exact ⟨lt_of_le_of_ne bot_le (Ne.symm ht0),
                    lt_of_le_of_ne le_top ht1⟩ }
    refine ⟨Q, ?_, ?_⟩
    · intro x
      have hx : H (ArcAttachment.base p x) =
          (⟨x.val, monotone_prefixCarrier a d (Nat.le_succ n) x.property⟩ :
            PrefixStage a d (n + 1)) :=
        Subtype.ext (prefixAttachmentHomeomorph_base hX a d n hn x)
      change F (H.symm _) = E.map x
      rw [← hx, H.symm_apply_apply, hFbase]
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

end _Consolidated_006

-- Source: TopologyByExample.Theorems.DendriteUniversality
section _Consolidated_007

/-!
# Embeddings into infinitely branching dendrites

Marked finite-hull extensions and retained separation bounds construct actual
closed embeddings into any target with countably many continuumwise-dense
infinitely branching ports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DendriteTheory

variable {X Y : Type*} [MetricSpace X] [CompactSpace X] [LocallyPathConnectedSpace X]
variable [InjectivelyPathConnectedSpace X] [MetricSpace Y] [LocallyPathConnectedSpace Y]
    [InjectivelyPathConnectedSpace Y]
variable (hX : NoSimpleClosedCurve X) (a : X) (d : ℕ → X) (P : Set Y)
variable (hY : NoSimpleClosedCurve Y) (hP : MeetsSubcontinua P) (hPc : P.Countable)
variable (hbranch : ∀ p ∈ P, Infinite (ConnectedComponents ({p}ᶜ : Set Y)))

include hY hP hPc hbranch in
/-- Any finite number of marked prefix extensions fits within a prescribed total error budget. -/
theorem exists_later_markedPrefix {n m : ℕ} (hnm : n ≤ m)
    (E : MarkedPrefixEmbedding hX a d P n) {ε : ℝ} (hε : 0 < ε) :
    ∃ Q : MarkedPrefixEmbedding hX a d P m,
      dist (E.approximation hX a d P) (Q.approximation hX a d P) < ε := by
  induction m, hnm using Nat.le_induction generalizing ε with
  | base => exact ⟨E, by simpa using hε⟩
  | succ m hnm ih =>
    obtain ⟨Q, hQ⟩ := ih (ε := ε / 2) (by positivity)
    obtain ⟨R, _, hR⟩ := exists_next_markedPrefix hX a d P hY hP hPc hbranch m Q
      (ε := ε / 2) (by positivity)
    exact ⟨R, lt_of_le_of_lt (dist_triangle _ _ _) (by linarith)⟩

/-- The family of retraction approximations of all marked finite-prefix embeddings. -/
def prefixEmbeddingFamily : Set C(X, Y) :=
  {f | ∃ n, ∃ E : MarkedPrefixEmbedding hX a d P n, E.approximation hX a d P = f}

include hX a hY hP hPc hbranch in
/-- A complete target with continuumwise-dense infinite branching contains every source dendrite. -/
theorem exists_embedding_into_branching_target [CompleteSpace Y] (hd : DenseRange d)
    (hne : P.Nonempty) : ∃ e : C(X, Y), IsClosedEmbedding e := by
  apply SmallFiberEmbeddings.exists_embedding (prefixEmbeddingFamily hX a d P)
  · intro f hf ε hε η hη
    obtain ⟨n, E, rfl⟩ := hf
    obtain ⟨N, hN⟩ := prefixCoordinate_eventually_small hX a d hd hη
    obtain ⟨Q, hQ⟩ := exists_later_markedPrefix hX a d P hY hP hPc hbranch
      (show n ≤ max n N from le_max_left _ _) E hε
    refine ⟨Q.approximation hX a d P, ⟨max n N, Q, rfl⟩, hQ, ?_⟩
    intro x y he
    exact hN (max n N) (le_max_right _ _) x y (Q.injective he)
  · obtain ⟨E⟩ := exists_initial_markedPrefix hX a d P hne
    exact ⟨E.approximation hX a d P, 0, E, rfl⟩

end TopologyByExample.DendriteTheory

namespace TopologyByExample

/-- A dendrite with a nonempty countable continuumwise-dense set of infinite branch points
contains an embedded copy of every dendrite. -/
theorem DendriteSpace.exists_embedding_into_branching {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (hX : DendriteSpace X) (hY : DendriteSpace Y)
    (P : Set Y) (hPne : P.Nonempty) (hPc : P.Countable) (hP : DendriteTheory.MeetsSubcontinua P)
    (hbranch : ∀ p ∈ P, Infinite (ConnectedComponents ({p}ᶜ : Set Y))) :
    ∃ e : C(X, Y), IsClosedEmbedding e := by
  let : CompactSpace X := hX.1
  let : MetrizableSpace X := hX.2.1
  let : ConnectedSpace X := hX.2.2.1
  let : LocallyConnectedSpace X := hX.2.2.2.1
  let : CompactSpace Y := hY.1
  let : MetrizableSpace Y := hY.2.1
  let : ConnectedSpace Y := hY.2.2.1
  let : LocallyConnectedSpace Y := hY.2.2.2.1
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric Y
  let : LocallyPathConnectedSpace X := LocallyConnectedPaths.locallyPathConnectedSpace
  let : InjectivelyPathConnectedSpace X := Peano.injectivelyPathConnectedSpace
  let : LocallyPathConnectedSpace Y := LocallyConnectedPaths.locallyPathConnectedSpace
  let : InjectivelyPathConnectedSpace Y := Peano.injectivelyPathConnectedSpace
  let a : X := Classical.choice inferInstance
  exact DendriteTheory.exists_embedding_into_branching_target hX.2.2.2.2 a (denseSeq X) P
    hY.2.2.2.2 hP hPc hbranch (denseRange_denseSeq X) hPne

end TopologyByExample

end
end

end _Consolidated_007
