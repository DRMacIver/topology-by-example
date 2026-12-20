/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.PuncturedRigidAttachment
import Mathlib.Tactic.TypeStar

/-!
# Density of tips in rigid attachments

A point of a zero-shifted rigid dendrite subtree whose positive coordinates all lie on the ancestor
chain of an edge `e` is the point of `e` at height given by its `e`-th coordinate; in particular
an edge tip is the end of its edge, and nothing hangs beyond it. From this description:

* the tips are not dense-avoiding: every tip is a limit of points of its edge below it, so the
  punctured attachment is dense in the attachment;
* every open subset of the attachment contains a branch point with child edges outside any given
  finite set of coordinates, hence the tip of such a child edge, so the tips are dense in the
  attachment (for a preconnected nontrivial `T₁` base and an attachment sequence with dense range);
* consequently the punctured attachment is nowhere locally compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval
open TopologyByExample.RigidDendriteConstruction

namespace TopologyByExample

namespace RigidAttachmentsConstruction

theorem unshift_of_ne (n : ℕ) (z : ℕ → I) {a : ℕ} (ha : a ≠ 0) : unshift n z a = z a :=
  Function.update_of_ne ha _ _

/-- The parent coordinate of a positive coordinate falls short of its edge length. -/
theorem isSubtreePoint_parent_lt {n : ℕ} {z : ℕ → I} (hz : IsSubtreePoint n z) {c : ℕ}
    (hc0 : c ≠ 0) (hc : 0 < (z c : ℝ)) : (z (parent c) : ℝ) < edgeLen (parent c) := by
  by_cases hp : parent c = 0
  · rw [hp, isSubtreePoint_coord_zero hz, edgeLen_zero, Icc.coe_zero]
    exact one_pos
  · have hd := isSubtreePoint_isDendritePoint_unshift hz
    have h := hd.2.1 c hc0 (by rwa [unshift_of_ne n z hc0])
    rw [unshift_of_ne n z hp] at h
    rw [h]
    exact attach_lt_parent hc0

/-- A strict ancestor coordinate of a positive coordinate falls short of its edge length. -/
theorem isSubtreePoint_lt_of_mem_strictAncestors {n : ℕ} {z : ℕ → I} (hz : IsSubtreePoint n z)
    {a e : ℕ} (ha : a ∈ strictAncestors e) (he : 0 < (z e : ℝ)) : (z a : ℝ) < edgeLen a := by
  obtain ⟨c, hc, hc0, hpc⟩ := exists_child_of_strictAncestors ha
  have hd := isSubtreePoint_isDendritePoint_unshift hz
  have he0 : e ≠ 0 := by
    rintro rfl
    rw [isSubtreePoint_coord_zero hz, Icc.coe_zero] at he
    exact lt_irrefl _ he
  have hzc : 0 < (z c : ℝ) := by
    have h := dendrite_pos_of_ancestor hd hc (by rwa [unshift_of_ne n z he0])
    rwa [unshift_of_ne n z hc0] at h
  rw [← hpc]
  exact isSubtreePoint_parent_lt hz hc0 hzc

/-- A subtree point whose positive coordinates all lie on the ancestor chain of `e` is the point
of the edge `e` at height `z e`. -/
theorem isSubtreePoint_eq_subEdgePt {n : ℕ} {z : ℕ → I} (hz : IsSubtreePoint n z) {e : ℕ}
    (hpos : 0 < (z e : ℝ)) (hanc : ∀ a, 0 < (z a : ℝ) → a ∈ ancestors e) :
    z = subEdgePt n e (z e) (z e).property.1 (isSubtreePoint_le_len hz e) := by
  have he0 : e ≠ 0 := by
    rintro rfl
    rw [isSubtreePoint_coord_zero hz, Icc.coe_zero] at hpos
    exact lt_irrefl _ hpos
  have hstem := isSubtreePoint_stemEdge_mem_ancestors hz hpos
  have hp := isSubtreePoint_subEdgePt hstem hpos (isSubtreePoint_le_len hz e)
  have hdz := isSubtreePoint_isDendritePoint_unshift hz
  have hdp := isSubtreePoint_isDendritePoint_unshift hp
  funext a
  apply Subtype.ext
  by_cases ha0 : a = 0
  · subst ha0
    rw [isSubtreePoint_coord_zero hz, subEdgePt_zero]
  by_cases hae : a = e
  · subst hae
    rw [subEdgePt_self n a ha0]
  by_cases ha : a ∈ ancestors e
  · have hstrict : a ∈ strictAncestors e := Finset.mem_erase.2 ⟨hae, ha⟩
    have h := dendrite_eq_of_strictAncestor hdz hdp hstrict
      (by rwa [unshift_of_ne n z he0])
      (by rw [unshift_of_ne n _ he0, subEdgePt_self n e he0]; exact hpos)
    rwa [unshift_of_ne n z ha0, unshift_of_ne n _ ha0] at h
  · rw [subEdgePt_of_notMem n e _ _ _ ha]
    by_contra hne
    exact ha (hanc a (lt_of_le_of_ne (z a).property.1 (Ne.symm hne)))

/-- A subtree point with a full coordinate `e` is the tip of the edge `e`. -/
theorem isSubtreePoint_eq_tip {n : ℕ} {z : ℕ → I} (hz : IsSubtreePoint n z) {e : ℕ}
    (he : (z e : ℝ) = edgeLen e) :
    z = subEdgePt n e (z e) (z e).property.1 (isSubtreePoint_le_len hz e) := by
  have hpos : 0 < (z e : ℝ) := he ▸ edgeLen_pos e
  refine isSubtreePoint_eq_subEdgePt hz hpos fun a ha ↦ ?_
  have hdz := isSubtreePoint_isDendritePoint_unshift hz
  have ha0 : a ≠ 0 := by
    rintro rfl
    rw [isSubtreePoint_coord_zero hz, Icc.coe_zero] at ha
    exact lt_irrefl _ ha
  have he0 : e ≠ 0 := by
    rintro rfl
    rw [isSubtreePoint_coord_zero hz, Icc.coe_zero] at hpos
    exact lt_irrefl _ hpos
  rcases dendrite_support_comparable hdz (by rwa [unshift_of_ne n z ha0])
    (by rwa [unshift_of_ne n z he0]) with h | h
  · exact h
  · by_cases hae : a = e
    · exact hae ▸ mem_ancestors_self a
    · have hlt := isSubtreePoint_lt_of_mem_strictAncestors hz
        (Finset.mem_erase.2 ⟨Ne.symm hae, h⟩) ha
      exact absurd he (ne_of_lt hlt)

/-- The edge point at a height below the edge length has every coordinate below its edge
length. -/
theorem subEdgePt_lt_edgeLen {n e : ℕ} (hanc : stemEdge n ∈ ancestors e) {t : ℝ} (ht0 : 0 < t)
    (ht1 : t < edgeLen e) (a : ℕ) : (subEdgePt n e t ht0.le ht1.le a : ℝ) < edgeLen a := by
  have hp := isSubtreePoint_subEdgePt hanc ht0 ht1.le
  have he0 : e ≠ 0 := by
    rintro rfl
    rw [ancestors, dite_eq_left rfl, Finset.mem_singleton] at hanc
    exact stemEdge_ne_zero n hanc
  by_cases hae : a = e
  · subst hae
    rw [subEdgePt_self n a he0]
    exact ht1
  by_cases ha : a ∈ ancestors e
  · exact isSubtreePoint_lt_of_mem_strictAncestors hp (Finset.mem_erase.2 ⟨hae, ha⟩)
      (by rw [subEdgePt_self n e he0]; exact ht0)
  · rw [subEdgePt_of_notMem n e _ _ _ ha]
    exact edgeLen_pos a

/-- Away from the edge `c`, the points of `c` agree with the point of the parent edge where `c` is
attached. -/
theorem subEdgePt_coord_eq_parent {n c p : ℕ} (hc : c ≠ 0) (hp : parent c = p) {s t : ℝ}
    (hs : attach c = s) (ht0 : 0 ≤ t) (ht1 : t ≤ edgeLen c) (hs0 : 0 ≤ s) (hs1 : s ≤ edgeLen p)
    {a : ℕ} (ha : a ≠ c) :
    (subEdgePt n c t ht0 ht1 a : ℝ) = (subEdgePt n p s hs0 hs1 a : ℝ) := by
  by_cases ha0 : a = 0
  · subst ha0
    rw [subEdgePt_zero, subEdgePt_zero]
  · simp only [subEdgePt, ha0, ↓reduceIte]
    rw [edgeCoord_of_ne hc t ha, hp, hs]

theorem lt_childEdge (k : ℕ) (j : Fin (k + 1)) : k < childEdge k j := by
  unfold childEdge
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · omega
  · have := le_tri_of_pos hk
    omega

theorem mem_ancestors_parent {c : ℕ} (hc : c ≠ 0) : parent c ∈ ancestors c := by
  have h := mem_ancestors_self (parent c)
  rw [← strictAncestors_eq_ancestors_parent hc] at h
  exact Finset.mem_of_mem_erase h

end RigidAttachmentsConstruction

open RigidAttachmentsConstruction

namespace RigidAttachment

variable {K : Type*} [TopologicalSpace K] {d : ℕ → K}

omit [TopologicalSpace K] in
/-- A tip of an attachment space is the tip of an edge of one of the attached subtrees. -/
theorem exists_eq_tip {x : RigidAttachment K d} (hx : IsTip x.val) :
    ∃ n e, x.val.1 = d n ∧ stemEdge n ∈ ancestors e ∧ (x.val.2 e : ℝ) = edgeLen e ∧
      x.val.2 = subEdgePt n e (edgeLen e) (edgeLen_pos e).le le_rfl := by
  obtain ⟨e, he⟩ := hx
  have hne : x.val.2 ≠ 0 := fun h ↦ by
    rw [h] at he
    exact (edgeLen_pos e).ne (by simpa using he)
  obtain ⟨n, h1, hz⟩ := x.property.resolve_left hne
  have heq := isSubtreePoint_eq_tip hz he
  refine ⟨n, e, h1, isSubtreePoint_stemEdge_mem_ancestors hz (he ▸ edgeLen_pos e), he, ?_⟩
  rw [heq]
  funext a
  apply Subtype.ext
  simp only [subEdgePt, he]

/-- The points of the attachment space that are not tips are dense. -/
theorem dense_setOf_not_isTip : Dense {x : RigidAttachment K d | ¬IsTip x.val} := by
  intro x
  by_cases hx : IsTip x.val
  swap
  · exact subset_closure hx
  obtain ⟨n, e, h1, hanc, he, heq⟩ := exists_eq_tip hx
  have hL := edgeLen_pos e
  have hL1 := edgeLen_le_one e
  let cl : ℝ → ℝ := fun t ↦ max (edgeLen e / 2) (min t (edgeLen e))
  have hcl0 : ∀ t, 0 < cl t := fun t ↦ lt_of_lt_of_le (by linarith) (le_max_left _ _)
  have hcl1 : ∀ t, cl t ≤ edgeLen e := fun t ↦ max_le (by linarith) (min_le_right _ _)
  let G : ℝ → RigidAttachment K d := fun t ↦
    ⟨(x.val.1, subEdgePt n e (cl t) (hcl0 t).le (hcl1 t)),
      Or.inr ⟨n, h1, isSubtreePoint_subEdgePt hanc (hcl0 t) (hcl1 t)⟩⟩
  have he0 : e ≠ 0 := by
    rintro rfl
    rw [ancestors, dite_eq_left rfl, Finset.mem_singleton] at hanc
    exact stemEdge_ne_zero n hanc
  have hG : Continuous G := by
    refine Continuous.subtype_mk (continuous_const.prodMk (continuous_pi fun a ↦ ?_)) _
    by_cases hae : a = e
    · subst hae
      have hfun : (fun t ↦ subEdgePt n a (cl t) (hcl0 t).le (hcl1 t) a) =
          fun t ↦ (⟨cl t, (hcl0 t).le, (hcl1 t).trans hL1⟩ : I) :=
        funext fun t ↦ Subtype.ext (subEdgePt_self n a he0 _ _ _)
      rw [hfun]
      exact Continuous.subtype_mk
        (continuous_const.max ((continuous_id (X := ℝ)).min continuous_const)) _
    · have hconst : (fun t ↦ subEdgePt n e (cl t) (hcl0 t).le (hcl1 t) a) =
          fun _ ↦ subEdgePt n e (cl 0) (hcl0 0).le (hcl1 0) a := by
        funext t
        apply Subtype.ext
        rw [subEdgePt_coord_eq_parent he0 rfl rfl _ _ (attach_pos e).le
            (attach_lt_parent he0).le hae,
          subEdgePt_coord_eq_parent he0 rfl rfl _ _ (attach_pos e).le
            (attach_lt_parent he0).le hae]
      rw [hconst]
      exact continuous_const
  have hc : cl (edgeLen e) = edgeLen e := by
    simp only [cl, min_self]
    exact max_eq_right (by linarith)
  have hGL : G (edgeLen e) = x := by
    apply Subtype.ext
    refine Prod.ext rfl ?_
    rw [heq]
    funext a
    apply Subtype.ext
    simp only [G, subEdgePt, hc]
  have hGN : G '' Iio (edgeLen e) ⊆ {x : RigidAttachment K d | ¬IsTip x.val} := by
    rintro _ ⟨t, ht, rfl⟩
    rw [mem_ofPred_eq, not_isTip_iff]
    intro a
    have hlt : cl t < edgeLen e :=
      max_lt (by linarith) (lt_of_le_of_lt (min_le_left _ _) ht)
    exact subEdgePt_lt_edgeLen hanc (hcl0 t) hlt a
  have hmem : G (edgeLen e) ∈ closure (G '' Iio (edgeLen e)) :=
    hG.continuousWithinAt.mem_closure_image (by rw [closure_Iio]; exact mem_Iic.2 le_rfl)
  rw [hGL] at hmem
  exact closure_mono hGN hmem

/-- Over a preconnected nontrivial `T₁` base with a densely attached sequence, the tips are dense
in the attachment space. -/
theorem dense_setOf_isTip [T1Space K] [PreconnectedSpace K] [Nontrivial K]
    (hd : Dense (range d)) : Dense {x : RigidAttachment K d | IsTip x.val} := by
  classical
  rw [dense_iff_inter_open]
  intro W hWo ⟨x, hxW⟩
  obtain ⟨O, hOo, hOpre⟩ := isOpen_induced_iff.1 hWo
  have hxO : x.val ∈ O := by
    rw [← hOpre] at hxW
    exact hxW
  obtain ⟨U, V, hUo, hVo, hxU, hxV, hUVO⟩ := isOpen_prod_iff.1 hOo x.val.1 x.val.2 hxO
  obtain ⟨F, u, hu, hFsub⟩ := isOpen_pi_iff.1 hVo x.val.2 hxV
  let W' : Set (RigidAttachment K d) := {y | y.val.1 ∈ U ∧ ∀ a ∈ F, y.val.2 a ∈ u a}
  have hW'o : IsOpen W' := by
    have h1 : IsOpen {y : RigidAttachment K d | y.val.1 ∈ U} :=
      hUo.preimage ((continuous_fst (X := K) (Y := ℕ → I)).comp continuous_subtypeVal)
    have h2 : IsOpen {y : RigidAttachment K d | ∀ a ∈ F, y.val.2 a ∈ u a} := by
      have : {y : RigidAttachment K d | ∀ a ∈ F, y.val.2 a ∈ u a} =
          ⋂ a ∈ F, {y : RigidAttachment K d | y.val.2 a ∈ u a} := by
        ext y; simp only [mem_ofPred_eq, mem_iInter]
      rw [this]
      exact isOpen_biInter_finset fun a ha ↦ (hu a ha).1.preimage
        ((continuous_apply a).comp (continuous_snd.comp continuous_subtypeVal))
    exact h1.inter h2
  have hxW' : x ∈ W' := ⟨hxU, fun a ha ↦ (hu a ha).2⟩
  have hW'W : W' ⊆ W := fun y hy ↦ by
    rw [← hOpre]
    exact hUVO ⟨hy.1, hFsub fun a ha ↦ hy.2 a ha⟩
  let M : ℕ := F.sup id
  let S : Set (RigidAttachment K d) :=
    {y | ∃ (n k : ℕ) (hk : IsTreeBranch n k), k ≤ M ∧ y = treeBranchPt d n k hk}
  have hSfin : S.Finite := by
    refine ((Finset.range (M + 1)).finite_toSet.biUnion fun k _ ↦
      (Set.Subsingleton.finite (s := {y : RigidAttachment K d |
        ∃ (n : ℕ) (hk : IsTreeBranch n k), y = treeBranchPt d n k hk}) ?_)).subset ?_
    · rintro _ ⟨n₁, hk₁, rfl⟩ _ ⟨n₂, hk₂, rfl⟩
      obtain rfl : n₁ = n₂ := stemEdge_eq_of_ancestors hk₁ hk₂
      rfl
    · rintro y ⟨n, k, hk, hkM, rfl⟩
      exact mem_iUnion₂.2 ⟨k, by simp only [Finset.coe_range, mem_Iio]; omega, n, hk, rfl⟩
  have hne : (W' \ S).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
    have hW'fin : W'.Finite := hSfin.subset hemp
    apply not_hasIsolatedPoint_attachment (d := d)
    refine ⟨⟨x, ?_⟩⟩
    have heq : ({x} : Set (RigidAttachment K d)) = W' \ (W' \ {x}) := by
      ext y
      constructor
      · rintro rfl; exact ⟨hxW', fun h ↦ h.2 rfl⟩
      · rintro ⟨hy, h⟩; by_contra hne; exact h ⟨hy, hne⟩
    rw [heq]
    exact hW'o.sdiff ((hW'fin.subset sdiff_subset).isClosed)
  obtain ⟨y, ⟨hyW', hyS⟩, n, k, hk, rfl⟩ :=
    (dense_treeBranchPts hd).inter_open_nonempty _ (hW'o.sdiff hSfin.isClosed) hne
  have hkM : M < k := by
    by_contra hle
    exact hyS ⟨n, k, hk, not_lt.1 hle, rfl⟩
  let c := childEdge k 0
  have hc0 : c ≠ 0 := childEdge_ne_zero k 0
  have hcF : c ∉ F := fun hcF ↦ by
    have h1 : c ≤ M := Finset.le_sup (f := id) hcF
    have h2 := lt_childEdge k 0
    omega
  have hanc : stemEdge n ∈ ancestors c :=
    ancestors_trans hk (by rw [← parent_childEdge k 0]; exact mem_ancestors_parent hc0)
  let t : RigidAttachment K d :=
    ⟨(d n, subEdgePt n c (edgeLen c) (edgeLen_pos c).le le_rfl),
      Or.inr ⟨n, rfl, isSubtreePoint_subEdgePt hanc (edgeLen_pos c) le_rfl⟩⟩
  have htip : IsTip t.val := ⟨c, subEdgePt_self n c hc0 _ (edgeLen_pos c).le le_rfl⟩
  have htW' : t ∈ W' := by
    refine ⟨hyW'.1, fun a ha ↦ ?_⟩
    have hac : a ≠ c := fun h ↦ hcF (h ▸ ha)
    have hcoord : t.val.2 a = (treeBranchPt d n k hk).val.2 a :=
      Subtype.ext (subEdgePt_coord_eq_parent (n := n) hc0 (parent_childEdge k 0)
        (attach_childEdge k 0) (edgeLen_pos c).le le_rfl (branchAttach_pos k).le
        (branchAttach_lt k).le hac)
    rw [hcoord]
    exact hyW'.2 a ha
  exact ⟨t, hW'W htW', htip⟩

end RigidAttachment

namespace PuncturedRigidAttachment

open RigidAttachment

variable {K : Type*} [TopologicalSpace K] {d : ℕ → K}

/-- Over a preconnected nontrivial Hausdorff base with a densely attached sequence, the punctured
attachment is nowhere locally compact. -/
theorem nowhereLocallyCompactSpace [T2Space K] [PreconnectedSpace K] [Nontrivial K]
    (hd : Dense (range d)) : NowhereLocallyCompactSpace (PuncturedRigidAttachment K d) := by
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hne
  obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.1 hne
  obtain ⟨O, hOo, hOpre⟩ := isOpen_induced_iff.1 (isOpen_interior (s := s))
  have hsub : O ⊆ Subtype.val '' s := by
    have hON : O ∩ {x : RigidAttachment K d | ¬IsTip x.val} ⊆ Subtype.val '' s := by
      rintro y ⟨hyO, hyN⟩
      refine ⟨⟨y, hyN⟩, interior_subset ?_, rfl⟩
      rw [← hOpre]
      exact hyO
    exact (dense_setOf_not_isTip.open_subset_closure_inter hOo).trans
      (closure_minimal hON (hs.image continuous_subtypeVal).isClosed)
  have hxO : x.val ∈ O := by
    rw [← hOpre] at hx
    exact hx
  obtain ⟨t, htO, htip⟩ := (dense_setOf_isTip hd).inter_open_nonempty O hOo ⟨x.val, hxO⟩
  obtain ⟨z, -, hz⟩ := hsub htO
  exact z.property (hz ▸ htip)

end PuncturedRigidAttachment

end TopologyByExample
