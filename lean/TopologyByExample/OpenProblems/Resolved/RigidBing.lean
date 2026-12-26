/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.Spaces.BingPart01
import all TopologyByExample.Spaces.LargeRigidTree
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.FullNormalityTransfers

/-!
# A rigid perfectly normal space that is not metacompact

Let `H` be Bing's Example H (R. H. Bing, *Metrization of topological spaces*, Canad. J. Math. 3
(1951)). It consists of a closed discrete set `D` and a dense set of isolated points. Let `T` be
the rigid tree of finite sequences whose nodes carry ultrafilters that are distinguished by their
images. The tree has a locally constant map onto the set of isolated points of `H`. Replace the set
of isolated points of `H` by `T`, and take as basic neighbourhoods of a point of `D` the inverse
images of its neighbourhoods in `H`.

The space is perfectly normal, because `T` is a countable union of closed sets all of whose
subsets are closed. It contains `H` as a closed retract, so it is neither metacompact nor fully
normal. The tree is open and dense, and a homeomorphism fixes every node that it maps to a node, so
the space is rigid.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RigidBing

open FrontierMined

private abbrev H : Type := BingExampleH.Space

private abbrev pt : ℝ → H := BingExampleH.point

/-- The isolated points of Example H. -/
private abbrev Iso : Type := {z : H // z ∉ range pt}

open Classical in
private def high (r : ℝ) : Iso :=
  ⟨⟨fun q ↦ if q = {r} then 3 else 2⟩, by
    rintro ⟨s, hs⟩
    have h1 := congrArg (fun z : H ↦ z.value ∅) hs
    change (pt s).value ∅ = if (∅ : Set ℝ) = {r} then 3 else 2 at h1
    rw [BingExampleH.point_empty] at h1
    split at h1 <;> omega⟩

private theorem high_injective : Function.Injective high := by
  intro r s h
  have h1 := congrArg (fun z : Iso ↦ z.val.value {r}) h
  change (if ({r} : Set ℝ) = {r} then 3 else 2) = if ({r} : Set ℝ) = {s} then 3 else 2 at h1
  rw [ite_eq_left rfl] at h1
  by_contra hne
  rw [ite_eq_right fun h2 ↦ hne (singleton_injective h2)] at h1
  omega

private instance : Uncountable Iso := high_injective.uncountable

private abbrev T : Type := LargeRigidTree.Space Iso

private theorem isOpen_iso {z : H} (h : z ∉ range pt) : IsOpen ({z} : Set H) :=
  BingExampleH.isOpen_singleton_of_not_principal h

/-- The locally constant map of the tree onto the set of isolated points. -/
private def lab : T → Iso
  | [] => high 0
  | d :: x => if d.2.2 = 0 then d.1 else lab x

private theorem isOpen_lab (S : Set Iso) : IsOpen (lab ⁻¹' S) := by
  refine LargeRigidTree.isOpen_iff.mpr fun x hx ↦ ?_
  filter_upwards [LargeRigidTree.late x 0] with d hd
  have h1 : lab (d :: x) = lab x := ite_eq_right hd.ne'
  change lab (d :: x) ∈ S
  rw [h1]
  exact hx

/-- The points of the space. -/
private inductive X : Type
  | base (r : ℝ)
  | tree (t : T)

/-- The map onto Example H. -/
private def q : X → H
  | .base r => pt r
  | .tree t => lab t

private instance : TopologicalSpace X where
  IsOpen S := IsOpen (X.tree ⁻¹' S) ∧
    ∀ r, X.base r ∈ S → ∃ U : Set H, IsOpen U ∧ pt r ∈ U ∧ q ⁻¹' U ⊆ S
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩⟩
  isOpen_inter S S' hS hS' := ⟨hS.1.inter hS'.1, fun r hr ↦ by
    obtain ⟨U, hU, hrU, h1⟩ := hS.2 r hr.1
    obtain ⟨V, hV, hrV, h2⟩ := hS'.2 r hr.2
    exact ⟨U ∩ V, hU.inter hV, ⟨hrU, hrV⟩, fun x hx ↦ ⟨h1 hx.1, h2 hx.2⟩⟩⟩
  isOpen_sUnion F hF := by
    refine ⟨?_, fun r ⟨S, hS, hr⟩ ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun S hS ↦ (hF S hS).1
    · obtain ⟨U, hU, hrU, h1⟩ := (hF S hS).2 r hr
      exact ⟨U, hU, hrU, h1.trans (subset_sUnion_of_mem hS)⟩

private theorem isOpen_iff {S : Set X} : IsOpen S ↔ IsOpen (X.tree ⁻¹' S) ∧
    ∀ r, X.base r ∈ S → ∃ U : Set H, IsOpen U ∧ pt r ∈ U ∧ q ⁻¹' U ⊆ S := Iff.rfl

private theorem continuous_q : Continuous q := continuous_def.mpr fun U hU ↦
  isOpen_iff.mpr ⟨isOpen_lab (Subtype.val ⁻¹' U), fun _ hr ↦ ⟨U, hU, hr, Subset.rfl⟩⟩

private theorem isOpen_tree_image {S : Set T} (hS : IsOpen S) : IsOpen (X.tree '' S) := by
  refine isOpen_iff.mpr ⟨?_, ?_⟩
  · rwa [preimage_image_eq _ fun _ _ ↦ X.tree.inj]
  · rintro r ⟨t, -, ht⟩
    cases ht

private theorem isOpenEmbedding_tree : IsOpenEmbedding X.tree :=
  .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) (fun _ _ ↦ X.tree.inj)
    fun _ ↦ isOpen_tree_image

private theorem isClosed_base (S : Set ℝ) : IsClosed (X.base '' S) := by
  have h1 : X.base '' S = q ⁻¹' (pt '' S) ∩ (X.tree '' univ)ᶜ := by
    ext x
    rcases x with r | t
    · constructor
      · rintro ⟨s, hs, h⟩
        cases h
        exact ⟨⟨r, hs, rfl⟩, fun ⟨t, _, h⟩ ↦ by cases h⟩
      · rintro ⟨⟨s, hs, h⟩, -⟩
        exact ⟨r, BingExampleH.point_injective h ▸ hs, rfl⟩
    · refine ⟨fun h ↦ ?_, fun h ↦ absurd ⟨t, trivial, rfl⟩ h.2⟩
      obtain ⟨s, -, h⟩ := h
      cases h
  rw [h1]
  exact ((BingExampleH.isClosed_point_image S).preimage continuous_q).inter
    (isOpen_tree_image isOpen_univ).isClosed_compl

private theorem denseRange_tree : DenseRange X.tree := by
  rintro (r | t)
  · refine mem_closure_iff.mpr fun S hS hr ↦ ?_
    obtain ⟨U, hU, hrU, hUS⟩ := (isOpen_iff.mp hS).2 r hr
    obtain ⟨⟨F, n⟩, -, hF⟩ := (BingExampleH.nhds_point r).mem_iff.mp (hU.mem_nhds hrU)
    let z : H := ⟨fun s ↦ (pt r).value s + 2 * (n + 1)⟩
    have hz : z ∈ BingExampleH.tail (pt r) F n := by
      refine ⟨fun s ↦ ?_, fun s _ ↦ ?_⟩
      · change n + 1 < (pt r).value s + 2 * (n + 1)
        omega
      · change ((pt r).value s + 2 * (n + 1)) % 2 = (pt r).value s % 2
        omega
    have hz' : z ∉ range pt := by
      rintro ⟨s, hs⟩
      exact BingExampleH.not_point_mem_tail _ _ _ s (hs ▸ hz)
    let t : T := [(⟨z, hz'⟩, ⟨z, hz'⟩, 0)]
    have ht : lab t = ⟨z, hz'⟩ := ite_eq_left rfl
    refine ⟨X.tree t, hUS ?_, t, rfl⟩
    change (lab t).val ∈ U
    rw [ht]
    exact hF (.inr hz)
  · exact subset_closure ⟨t, rfl⟩

/-! ### Separation -/

private instance : T2Space X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases h : q x = q y
  · rcases x with r | t <;> rcases y with s | t'
    · exact absurd (congrArg X.base (BingExampleH.point_injective h)) hxy
    · exact absurd ⟨r, h⟩ (lab t').property
    · exact absurd ⟨s, h.symm⟩ (lab t).property
    · obtain ⟨U, V, hU, hV, hx, hy, hUV⟩ :=
        t2_separation (show t ≠ t' from fun h ↦ hxy (congrArg _ h))
      exact ⟨_, _, isOpen_tree_image hU, isOpen_tree_image hV, ⟨_, hx, rfl⟩, ⟨_, hy, rfl⟩,
        (disjoint_image_iff fun _ _ ↦ X.tree.inj).mpr hUV⟩
  · obtain ⟨U, V, hU, hV, hx, hy, hUV⟩ := t2_separation h
    exact ⟨_, _, hU.preimage continuous_q, hV.preimage continuous_q, hx, hy, hUV.preimage q⟩

/-- A locally constant function that separates two closed subsets of the tree. -/
private def side (P Q : Set T) : T → Prop
  | [] => [] ∈ P
  | d :: x => (d :: x ∈ P) ∨ (d :: x ∉ Q ∧ side P Q x)

private theorem side_of_mem {P Q : Set T} {x : T} (h : x ∈ P) : side P Q x := by
  cases x with
  | nil => exact h
  | cons d x => exact .inl h

private theorem not_side_of_mem {P Q : Set T} (hPQ : Disjoint P Q) {x : T} (h : x ∈ Q) :
    ¬ side P Q x := by
  cases x with
  | nil => exact fun h' ↦ disjoint_left.mp hPQ h' h
  | cons d x => exact fun h' ↦ h'.elim (fun h' ↦ disjoint_left.mp hPQ h' h) fun h' ↦ h'.1 h

private theorem isClopen_side {P Q : Set T} (hP : IsClosed P) (hQ : IsClosed Q)
    (hPQ : Disjoint P Q) :
    IsClopen {x | side P Q x} := by
  constructor
  · refine isOpen_compl_iff.mp (LargeRigidTree.isOpen_iff.mpr fun x hx ↦ ?_)
    have hxP : x ∈ Pᶜ := fun h ↦ hx (side_of_mem h)
    filter_upwards [LargeRigidTree.isOpen_iff.mp hP.isOpen_compl x hxP] with d hd
    exact fun h ↦ h.elim hd fun h ↦ hx h.2
  · refine LargeRigidTree.isOpen_iff.mpr fun x hx ↦ ?_
    have hxQ : x ∈ Qᶜ := fun h ↦ not_side_of_mem hPQ h hx
    filter_upwards [LargeRigidTree.isOpen_iff.mp hQ.isOpen_compl x hxQ] with d hd
    exact .inr ⟨hd, hx⟩

private theorem normalSpace : NormalSpace X := by
  refine ⟨fun P Q hP hQ hPQ ↦ ?_⟩
  have hP' := hP.preimage isOpenEmbedding_tree.continuous
  have hQ' := hQ.preimage isOpenEmbedding_tree.continuous
  have hPQ' := hPQ.preimage X.tree
  have hG := isClopen_side hP' hQ' hPQ'
  -- the points of Example H whose fibre misses a closed set
  have key (C D : Set X) (hD : IsClosed D) (hCD : Disjoint C D) (U : Set H) (hU : IsOpen U)
      (hCU : pt '' (X.base ⁻¹' C) ⊆ U) (r : ℝ) (hr : X.base r ∈ C) :
      pt r ∈ interior {z | z ∈ U ∧ q ⁻¹' {z} ∩ D = ∅} := by
    obtain ⟨V, hV, hrV, hVD⟩ := (isOpen_iff.mp hD.isOpen_compl).2 r (disjoint_left.mp hCD hr)
    refine mem_interior.mpr ⟨U ∩ V, fun z hz ↦ ⟨hz.1, ?_⟩, hU.inter hV,
      hCU (mem_image_of_mem _ hr), hrV⟩
    refine eq_empty_of_forall_notMem fun x hx ↦ hVD (?_ : q x ∈ V) hx.2
    rw [show q x = z from hx.1]
    exact hz.2
  obtain ⟨U, V, hU, hV, hPU, hQV, hUV⟩ := normal_separation
    (BingExampleH.isClosed_point_image (X.base ⁻¹' P))
    (BingExampleH.isClosed_point_image (X.base ⁻¹' Q))
    ((disjoint_image_iff BingExampleH.point_injective).mpr (hPQ.preimage X.base))
  let O₁ := interior {z | z ∈ U ∧ q ⁻¹' {z} ∩ Q = ∅}
  let O₂ := interior {z | z ∈ V ∧ q ⁻¹' {z} ∩ P = ∅}
  have hO₁ : O₁ ⊆ {z | z ∈ U ∧ q ⁻¹' {z} ∩ Q = ∅} := interior_subset
  have hO₂ : O₂ ⊆ {z | z ∈ V ∧ q ⁻¹' {z} ∩ P = ∅} := interior_subset
  have hO : Disjoint O₁ O₂ := hUV.mono (fun z hz ↦ (hO₁ hz).1) fun z hz ↦ (hO₂ hz).1
  let R : Set T := lab ⁻¹' {i | i.val ∉ O₁ ∧ i.val ∉ O₂}
  have hR : IsOpen R := isOpen_lab _
  refine ⟨q ⁻¹' O₁ ∪ X.tree '' (R ∩ {x | side (X.tree ⁻¹' P) (X.tree ⁻¹' Q) x}),
    q ⁻¹' O₂ ∪ X.tree '' (R ∩ {x | side (X.tree ⁻¹' P) (X.tree ⁻¹' Q) x}ᶜ),
    (isOpen_interior.preimage continuous_q).union (isOpen_tree_image (hR.inter hG.isOpen)),
    (isOpen_interior.preimage continuous_q).union
      (isOpen_tree_image (hR.inter hG.compl.isOpen)), ?_, ?_, ?_⟩
  · intro x hx
    rcases x with r | t
    · exact .inl (key P Q hQ hPQ U hU hPU r hx)
    · by_cases h1 : (lab t).val ∈ O₁
      · exact .inl h1
      by_cases h2 : (lab t).val ∈ O₂
      · exact ((hO₂ h2).2.subset ⟨rfl, hx⟩).elim
      · exact .inr ⟨t, ⟨⟨h1, h2⟩, side_of_mem hx⟩, rfl⟩
  · intro x hx
    rcases x with r | t
    · exact .inl (key Q P hP hPQ.symm V hV hQV r hx)
    · by_cases h1 : (lab t).val ∈ O₁
      · exact ((hO₁ h1).2.subset ⟨rfl, hx⟩).elim
      by_cases h2 : (lab t).val ∈ O₂
      · exact .inl h2
      · exact .inr ⟨t, ⟨⟨h1, h2⟩, not_side_of_mem hPQ' hx⟩, rfl⟩
  · refine disjoint_left.mpr ?_
    rintro x (h1 | ⟨t, ht, rfl⟩) (h2 | ⟨t', ht', h⟩)
    · exact disjoint_left.mp hO h1 h2
    · exact ht'.1.1 (by rw [← h] at h1; exact h1)
    · exact ht.1.2 h2
    · exact ht'.2 (X.tree.inj h ▸ ht.2)

/-- Every open set is a countable union of closed sets. -/
private theorem perfectlyNormalSpace : PerfectlyNormalSpace X where
  toNormalSpace := normalSpace
  closed_gdelta C hC := by
    let S (n : ℕ) : Set T :=
      {t | X.tree t ∉ C ∧ LargeRigidTree.row t ≤ n ∧ (lab t).val ∈ BingExampleH.level n}
    have hS (n : ℕ) : IsClosed (X.tree '' S n) := by
      refine isOpen_compl_iff.mp (isOpen_iff.mpr ⟨?_, fun r _ ↦ ?_⟩)
      · rw [preimage_compl, preimage_image_eq _ fun _ _ ↦ X.tree.inj]
        exact (LargeRigidTree.isClosed_of_bounded (S := S n) n fun t ht ↦ ht.2.1).isOpen_compl
      · refine ⟨_, (BingExampleH.isClosed_level n).isOpen_compl, fun h ↦ h.1 ⟨r, rfl⟩, ?_⟩
        rintro _ hx ⟨t, ht, rfl⟩
        exact hx ht.2.2
    have h1 : C = (X.base '' {r | X.base r ∉ C})ᶜ ∩ ⋂ n, (X.tree '' S n)ᶜ := by
      ext x
      constructor
      · intro hx
        refine ⟨?_, mem_iInter.mpr fun n ↦ ?_⟩
        · rintro ⟨r, hr, rfl⟩
          exact hr hx
        · rintro ⟨t, ht, rfl⟩
          exact ht.1 hx
      · rintro ⟨hx, hx'⟩
        by_contra hxC
        rcases x with r | t
        · exact hx ⟨r, hxC, rfl⟩
        · refine mem_iInter.mp hx' (max (LargeRigidTree.row t) ((lab t).val.value ∅))
            ⟨t, ⟨hxC, le_max_left _ _, (lab t).property, le_max_right _ _⟩, rfl⟩
    rw [h1]
    exact (isClosed_base _).isOpen_compl.isGδ.inter
      (.iInter_of_isOpen fun n ↦ (hS n).isOpen_compl)

/-! ### Example H as a closed subspace -/

open Classical in
/-- A section of the map onto Example H. -/
private def sec (z : H) : X :=
  if h : z ∈ range pt then .base h.choose else .tree [(⟨z, h⟩, ⟨z, h⟩, 0)]

private theorem q_sec : Function.LeftInverse q sec := by
  intro z
  by_cases h : z ∈ range pt
  · rw [sec, dite_eq_left h]
    exact h.choose_spec
  · rw [sec, dite_eq_right h]
    exact congrArg Subtype.val (ite_eq_left rfl :
      lab [((⟨z, h⟩ : Iso), (⟨z, h⟩ : Iso), 0)] = ⟨z, h⟩)

private theorem sec_pt (r : ℝ) : sec (pt r) = .base r := by
  have h : pt r ∈ range pt := ⟨r, rfl⟩
  rw [sec, dite_eq_left h]
  exact congrArg _ (BingExampleH.point_injective h.choose_spec)

private theorem isClosedEmbedding_sec : IsClosedEmbedding sec := by
  refine q_sec.isClosedEmbedding continuous_q (continuous_def.mpr fun S hS ↦ ?_)
  refine isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  by_cases h : z ∈ range pt
  · obtain ⟨r, rfl⟩ := h
    have hr : X.base r ∈ S := sec_pt r ▸ hz
    obtain ⟨U, hU, hrU, hUS⟩ := (isOpen_iff.mp hS).2 r hr
    refine mem_of_superset (hU.mem_nhds hrU) fun w hw ↦ hUS ?_
    change q (sec w) ∈ U
    rwa [q_sec w]
  · exact mem_of_superset ((isOpen_iso h).mem_nhds rfl) (singleton_subset_iff.mpr hz)

/-! ### Rigidity -/

private theorem images_subset (h : X ≃ₜ X) {x y : T} (hxy : h (.tree x) = .tree y) :
    LargeRigidTree.images (LargeRigidTree.u y) ⊆ LargeRigidTree.images (LargeRigidTree.u x) := by
  classical
  let f : X → T := fun z ↦ match z with
    | .base _ => []
    | .tree t => t
  let g : LargeRigidTree.Letter Iso → LargeRigidTree.Letter Iso :=
    fun d ↦ LargeRigidTree.project y (f (h (.tree (d :: x))))
  have key : (LargeRigidTree.u x).map g = LargeRigidTree.u y := by
    refine Ultrafilter.eq_of_le fun S hs ↦ Ultrafilter.mem_map.mpr ?_
    have ho := ((isOpen_tree_image (LargeRigidTree.test_open y hs)).preimage
      h.continuous).preimage isOpenEmbedding_tree.continuous
    filter_upwards [LargeRigidTree.isOpen_iff.mp ho x ⟨y, mem_insert _ _, hxy.symm⟩] with d hd
    obtain ⟨z, hz, hzd⟩ := hd
    have h1 : g d = LargeRigidTree.project y z :=
      congrArg (fun w ↦ LargeRigidTree.project y (f w)) hzd.symm
    change g d ∈ S
    rcases hz with rfl | ⟨e, he, hz⟩
    · exact absurd (X.tree.inj (h.injective (hzd.symm.trans hxy.symm)))
        (LargeRigidTree.child_ne x d)
    · rwa [h1, LargeRigidTree.project_eq hz]
  rintro v ⟨k, rfl⟩
  change (LargeRigidTree.u y).map k ∈ _
  rw [← key, Ultrafilter.map_map]
  exact ⟨_, rfl⟩

private theorem rigidSpace : RigidSpace X := by
  refine ⟨fun h ↦ ?_⟩
  suffices he : (h : X → X) = id from Homeomorph.ext fun x ↦ congrFun he x
  have hd : Dense (range X.tree) := denseRange_tree
  refine Continuous.ext_on (hd.inter_of_isOpen_left (hd.preimage h.isOpenMap)
    isOpenEmbedding_tree.isOpen_range) h.continuous continuous_id ?_
  rintro _ ⟨⟨x, rfl⟩, y, hy⟩
  have h1 : LargeRigidTree.images (LargeRigidTree.u x) =
      LargeRigidTree.images (LargeRigidTree.u y) :=
    (images_subset h.symm (h.symm_apply_eq.mpr hy)).antisymm (images_subset h hy.symm)
  rw [LargeRigidTree.images_eq, LargeRigidTree.images_eq] at h1
  have h2 : x = y := (LargeRigidTree.assign Iso).injective (Subtype.ext h1)
  exact hy.symm.trans (congrArg X.tree h2.symm)

/-- There is a rigid perfectly normal space that is not metacompact. -/
public theorem op7594 : Curated100Frontier7594 :=
  ⟨X, inferInstance, perfectlyNormalSpace, rigidSpace, fun _ ↦
    BingExampleH.not_metacompactSpace isClosedEmbedding_sec.metacompactSpace⟩

/-- There is a rigid perfectly normal space that is not fully normal. -/
public theorem op7249 : Curated100Frontier7249 :=
  ⟨X, inferInstance, perfectlyNormalSpace, rigidSpace, fun h ↦ by
    have := h.1
    exact BingExampleH.not_fullyT4Space
      (fullyT4Space_of_isClosedEmbedding isClosedEmbedding_sec)⟩

end TopologyByExample.OpenProblems.Resolved.RigidBing
