/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
import all TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
import all TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
import all TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Filling the edges of the Corson tree compactum

Interpolate between the strict and weak principal initial segments at each node.
The original compactum is the closed set of vertices. Away from the vertices,
the space is a disjoint sum of open intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter
open scoped TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.CorsonTree

open TodorcevicCorsonCompact

/-- A chain with at most its last entry partially filled. -/
def valid (f : T → ℝ) : Prop :=
  (∀ s, f s ∈ Icc 0 1) ∧
  (∀ s t, f s = 0 ∨ f t = 0 ∨ s ≤ t ∨ t ≤ s) ∧
  (∀ s t, s < t → f t = 0 ∨ f s = 1)

/-- The compactum obtained by filling all the jumps. -/
abbrev Tree := {f : T → ℝ // valid f}

instance : CompactSpace Tree := by
  have hc : IsClosed {f | valid f} := by
    simp only [valid, ofPred_and, ofPred_forall, ofPred_or]
    refine (isClosed_iInter fun s ↦ isClosed_Icc.preimage (continuous_apply s)).inter
      ((isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ ?_).inter
        (isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ isClosed_iInter fun _ ↦ ?_))
    · exact (isClosed_eq (continuous_apply s) continuous_const).union
        ((isClosed_eq (continuous_apply t) continuous_const).union
          (isClosed_const.union isClosed_const))
    · exact (isClosed_eq (continuous_apply t) continuous_const).union
        (isClosed_eq (continuous_apply s) continuous_const)
  exact isCompact_iff_compactSpace.mp
    ((isCompact_univ_pi fun _ : T ↦ isCompact_Icc (a := (0 : ℝ)) (b := 1)).of_isClosed_subset
      hc fun _ h _ _ ↦ h.1 _)

/-- The identity embedding has countable supports. -/
theorem corson : CorsonCompactSpace Tree := by
  refine ⟨⟨inferInstance, inferInstance, T, Subtype.val, IsEmbedding.subtypeVal, ?_⟩⟩
  exact fun x ↦ chain_countable fun s hs t ht ↦
    ((x.property.2.1 s t).resolve_left hs).resolve_left ht

/-- The vertices are the original downward closed chains. -/
def vertex (b : Space) : Tree :=
  ⟨fun s ↦ if b.val s then 1 else 0, by
    refine ⟨fun s ↦ ?_, fun s t ↦ ?_, fun s t h ↦ ?_⟩
    · dsimp only; split <;> simp
    · by_cases hs : b.val s = true
      · by_cases ht : b.val t = true
        · exact Or.inr (Or.inr (b.property.1 s t hs ht))
        · simp [ht]
      · simp [hs]
    · by_cases ht : b.val t = true
      · simp [b.property.2 s t ht h.le]
      · simp [ht]⟩

theorem vertex_emb : IsClosedEmbedding vertex := by
  have hc : Continuous vertex := by
    refine Continuous.subtype_mk (continuous_pi fun t ↦ ?_) _
    exact (continuous_of_discreteTopology (f := fun b : Bool ↦ if b then (1 : ℝ) else 0)).comp
      ((continuous_apply t).comp continuous_subtypeVal)
  apply hc.isClosedEmbedding
  intro b c h
  apply Subtype.ext
  funext s
  have he := congrFun (congrArg Subtype.val h) s
  cases hb : b.val s <;> cases hc : c.val s <;> simp [vertex, hb, hc] at he ⊢

theorem not_eberlein : ¬ EberleinCompactSpace Tree := by
  intro h
  exact not_eberleinCompactSpace
    (CompactHausdorff.eberleinCompactSpace_of_isClosedEmbedding vertex_emb)

/-- The edge between the two principal chains at a node. -/
def edge (t : T) (r : Set.Icc (0 : ℝ) 1) : Tree := by
  classical
  refine ⟨fun s ↦ if s = t then r.val else (vertex (principal t)).val s, ?_⟩
  refine ⟨fun s ↦ ?_, fun s u ↦ ?_, fun s u h ↦ ?_⟩
  · dsimp only; split
    · exact r.property
    · exact (vertex (principal t)).property.1 s
  · by_cases hs : s ≤ t
    · by_cases hu : u ≤ t
      · exact Or.inr (Or.inr (tree_comparable hs hu))
      · simp [vertex, principal_apply, hu, ne_of_not_le hu]
    · simp [vertex, principal_apply, hs, ne_of_not_le hs]
  · by_cases hu : u ≤ t
    · have hs := h.trans_le hu
      simp [vertex, principal_apply, hs.le, hs.ne]
    · simp [vertex, principal_apply, hu, ne_of_not_le hu]

theorem edge_cont (t : T) : Continuous (edge t) := by
  refine Continuous.subtype_mk (continuous_pi fun s ↦ ?_) _
  by_cases h : s = t
  · simpa [h] using (continuous_subtypeVal : Continuous (@Subtype.val ℝ (· ∈ Icc 0 1)))
  · simp [h, continuous_const]

private abbrev I := Set.Icc (0 : ℝ) 1

private theorem edge_self (t : T) (r : I) : (edge t r).val t = r.val := by simp [edge]

private theorem edge_other {s t : T} (h : s ≠ t) (r : I) :
    (edge t r).val s = (vertex (principal t)).val s := by simp [edge, h]

private theorem edge_zero (t : T) : edge t 0 = vertex (strictPrincipal t) := by
  ext s
  by_cases h : s = t
  · subst s
    simp [edge_self, vertex, strictPrincipal_apply]
  · rw [edge_other h]
    simp [vertex, principal_eq_strictPrincipal_of_ne h]

private theorem edge_one (t : T) : edge t 1 = vertex (principal t) := by
  ext s
  by_cases h : s = t
  · subst s
    simp [edge_self, vertex, principal_apply]
  · exact edge_other h _

private def arc (t : T) : Set Tree := {x | x.val t ≠ 0 ∧ x.val t ≠ 1}

private theorem arc_open (t : T) : IsOpen (arc t) := by
  have hc : Continuous (fun x : Tree ↦ x.val t) :=
    (continuous_apply t).comp continuous_subtypeVal
  exact (isOpen_ne_fun hc continuous_const).inter (isOpen_ne_fun hc continuous_const)

private theorem on_arc {x : Tree} {t : T} (h : x ∈ arc t) :
    x = edge t ⟨x.val t, x.property.1 t⟩ := by
  ext s
  by_cases he : s = t
  · subst s
    rw [edge_self]
  rw [edge_other he]
  by_cases hs : s ≤ t
  · simp [vertex, principal_apply, hs, (x.property.2.2 s t (lt_of_le_of_ne hs he)).resolve_left h.1]
  · have hz : x.val s = 0 := by
      by_contra hn
      have hts := (((x.property.2.1 s t).resolve_left hn).resolve_left h.1).resolve_left hs
      exact h.2 ((x.property.2.2 t s (lt_of_le_of_ne hts (Ne.symm he))).resolve_left hn)
    simp [vertex, principal_apply, hs, hz]

private def roundVertex (x : Tree) : Space := by
  classical
  refine ⟨fun t ↦ decide (1/2 < x.val t), ?_, ?_⟩
  · intro s t hs ht
    simp only [decide_eq_true_eq] at hs ht
    exact ((x.property.2.1 s t).resolve_left (by linarith)).resolve_left (by linarith)
  · intro s t ht h
    rcases h.eq_or_lt with rfl | h
    · exact ht
    simp only [decide_eq_true_eq] at ht ⊢
    rw [(x.property.2.2 s t h).resolve_left (by linarith)]
    norm_num

private theorem cases_tree (x : Tree) :
    x = vertex (roundVertex x) ∨ ∃ t, x ∈ arc t := by
  by_cases h : ∃ t, x ∈ arc t
  · exact Or.inr h
  left
  ext t
  have ht : x.val t = 0 ∨ x.val t = 1 := by
    by_cases hz : x.val t = 0
    · exact Or.inl hz
    exact Or.inr (by_contra fun hn ↦ h ⟨t, hz, hn⟩)
  rcases ht with ht | ht <;> norm_num [vertex, roundVertex, ht]

private theorem principal_in {U : Set Space} (ho : IsOpen U)
    {b : Space} (hb : b ∈ U) (he : (⟨fun _ ↦ false, by simp [IsChainDown]⟩ : Space) ∉ U) :
    ∃ t, b.val t = true ∧ principal t ∈ U := by
  classical
  obtain ⟨S, hS⟩ := exists_cyl_subset ho hb
  let A := {t ∈ (S : Set T) | b.val t = true}
  have hne : A.Nonempty := by
    by_contra hn
    apply he
    apply hS
    intro t ht
    exact (Bool.eq_false_iff.mpr fun h ↦ hn ⟨t, ht, h⟩).symm
  obtain ⟨t, ht, hmax⟩ := ((S.finite_toSet).sep _).exists_maximal hne
  refine ⟨t, ht.2, hS ?_⟩
  intro u hu
  by_cases h : u ≤ t
  · rw [(principal_apply _ _).mpr h, b.property.2 _ _ ht.2 h]
  · have hb' : b.val u ≠ true := fun hh ↦
      h (hmax (show u ∈ A from ⟨hu, hh⟩) ((b.property.1 _ _ hh ht.2).resolve_left h))
    rw [Bool.eq_false_iff.mpr (mt (principal_apply _ _).mp h), Bool.eq_false_iff.mpr hb']

private def root : Space := ⟨fun _ ↦ false, by simp [IsChainDown]⟩

private theorem clopen_root {U : Set Tree} (ho : IsClopen U) (he : vertex root ∉ U) :
    U = ∅ := by
  have hzero (t : T) (r : I) (hr : edge t r ∈ U) : vertex (strictPrincipal t) ∈ U := by
    rw [← edge_zero]
    rcases isClopen_iff.mp (ho.preimage (edge_cont t)) with h | h
    · exact (notMem_empty r (h ▸ (show r ∈ edge t ⁻¹' U from hr))).elim
    exact show (0 : I) ∈ edge t ⁻¹' U from h.symm ▸ mem_univ _
  apply eq_empty_of_forall_notMem
  intro x hx
  have hv : ∃ b, vertex b ∈ U := by
    rcases cases_tree x with hh | ⟨t, ht⟩
    · exact ⟨_, hh ▸ hx⟩
    · exact ⟨_, hzero t _ ((on_arc ht) ▸ hx)⟩
  obtain ⟨b, hb⟩ := hv
  have hopen := ho.isOpen.preimage vertex_emb.continuous
  obtain ⟨t, _, ht⟩ := principal_in hopen (b := b) hb he
  obtain ⟨m, hm, hmin⟩ := TodorcevicCorsonCompactHereditary.exists_min_le
    (P := {s | s ≤ t ∧ vertex (principal s) ∈ U}) (fun _ h ↦ h.1) ⟨t, le_rfl, ht⟩
  obtain ⟨s, hs, hs'⟩ := principal_in hopen (b := strictPrincipal m)
    (hzero m 1 (by rw [edge_one]; exact hm.2)) he
  obtain ⟨hsm, hne⟩ := (strictPrincipal_apply m s).mp hs
  exact hne (le_antisymm hsm (hmin s ⟨hsm.trans hm.1, hs'⟩))

theorem connected : PreconnectedSpace Tree := by
  apply preconnectedSpace_iff_clopen.mpr
  intro U hU
  by_cases h : vertex root ∈ U
  · exact Or.inr (compl_empty_iff.mp (clopen_root hU.compl (not_not.mpr h)))
  exact Or.inl (clopen_root hU h)



private theorem round_eq (b : Space) : roundVertex (vertex b) = b := by
  ext s
  cases h : b.val s <;> norm_num [roundVertex, vertex, h]

private theorem round_cont (b : Space) : ContinuousAt roundVertex (vertex b) := by
  apply (IsInducing.subtypeVal (t := {f | IsChainDown f})).continuousAt_iff.mpr
  apply continuousAt_pi.mpr
  intro t
  have hc : Continuous (fun x : Tree ↦ x.val t) :=
    (continuous_apply t).comp continuous_subtypeVal
  change Tendsto (fun x : Tree ↦ (roundVertex x).val t) _ _
  simp only [Function.comp_apply, round_eq]
  apply tendsto_nhds_of_eventually_eq
  cases h : b.val t
  · filter_upwards [hc.continuousAt (gt_mem_nhds
      (show (vertex b).val t < 1/2 by norm_num [vertex, h]))] with x hx
    exact decide_eq_false (not_lt.mpr (le_of_lt hx))
  · filter_upwards [hc.continuousAt (lt_mem_nhds
      (show (vertex b).val t > 1/2 by norm_num [vertex, h]))] with x hx
    exact decide_eq_true hx

private theorem rounds {x : Tree} {t : T} (h : x ∈ arc t) :
    roundVertex x ∈ ({principal t, strictPrincipal t} : Set Space) := by
  rw [on_arc h]
  by_cases hr : 1/2 < x.val t
  · left
    ext s
    by_cases he : s = t
    · subst s
      exact (decide_eq_true
        (show 1/2 < (edge t ⟨x.val t, x.property.1 t⟩).val t by rwa [edge_self])).trans
        ((principal_apply t t).mpr le_rfl).symm
    cases hs : (principal t).val s <;> norm_num [roundVertex, edge_other he, vertex, hs]
  · right
    apply Subtype.ext
    funext s
    by_cases he : s = t
    · subst s
      exact (decide_eq_false
        (show ¬1/2 < (edge t ⟨x.val t, x.property.1 t⟩).val t by rwa [edge_self])).trans
        (Bool.eq_false_iff.mpr fun he ↦ ((strictPrincipal_apply _ _).mp he).2 rfl).symm
    rw [← principal_eq_strictPrincipal_of_ne he]
    cases hs : (principal t).val s <;> norm_num [roundVertex, edge_other he, vertex, hs]


variable {A : Type} {S : Set Tree}

private theorem vertex_refine (hS : IsOpen S) (U : A → Set S) (ho : ∀ a, IsOpen (U a))
    (hc : ⋃ a, U a = univ) :
    ∃ V : A → Set S, (∀ a, IsOpen (V a)) ∧ LocallyFinite V ∧ (∀ a, V a ⊆ U a) ∧
      ∀ x : S, x.val = vertex (roundVertex x.val) → x ∈ ⋃ a, V a := by
  let D := vertex ⁻¹' S
  let g : D → S := fun b ↦ ⟨vertex b.val, b.property⟩
  have hg : Continuous g := (vertex_emb.continuous.comp continuous_subtypeVal).subtype_mk _
  have : ParacompactSpace D := todorcevicCorsonCompact_hereditarilyParacompact.out D
  obtain ⟨R, hro, hrc, hrl, hru⟩ := precise_refinement (fun a ↦ g ⁻¹' U a)
    (fun a ↦ (ho a).preimage hg) (by rw [← preimage_iUnion, hc, preimage_univ])
  let f : S → Space := roundVertex ∘ Subtype.val
  let V := fun a ↦ U a ∩ interior (f ⁻¹' (Subtype.val '' R a))
  have hf (x : S) (hx : x.val = vertex (roundVertex x.val)) : ContinuousAt f x := by
    have h : ContinuousAt roundVertex x.val := by
      simpa only [← hx] using round_cont (roundVertex x.val)
    exact h.comp continuous_subtypeVal.continuousAt
  have hd (x : S) (hx : x.val = vertex (roundVertex x.val)) : f x ∈ D :=
    show vertex (roundVertex x.val) ∈ S by rw [← hx]; exact x.property
  refine ⟨V, fun a ↦ (ho a).inter isOpen_interior, ?_, fun _ ↦ inter_subset_left, ?_⟩
  · intro x
    rcases cases_tree x.val with hx | ⟨t, ht⟩
    · obtain ⟨s, hs, hfin⟩ := hrl ⟨f x, hd x hx⟩
      have hdOpen : IsOpen D := hS.preimage vertex_emb.continuous
      obtain ⟨B, hBs, hBo, hb⟩ := mem_nhds_iff.mp hs
      have hB := (hdOpen.isOpenMap_subtypeVal B hBo).mem_nhds (mem_image_of_mem _ hb)
      refine ⟨f ⁻¹' (Subtype.val '' B), hf x hx hB, hfin.subset ?_⟩
      rintro a ⟨y, hy, hy'⟩
      obtain ⟨b, hb, he⟩ := (show y ∈ f ⁻¹' (Subtype.val '' R a) from interior_subset hy.2)
      have hh : b.val ∈ Subtype.val '' B := by rw [he]; exact hy'
      obtain ⟨c, hc, hcb⟩ := hh
      exact ⟨b, hb, hBs (Subtype.val_injective hcb ▸ hc)⟩
    · let K := (Subtype.val : D → Space) ⁻¹' {principal t, strictPrincipal t}
      have hK : K.Finite := ((finite_singleton _).insert _).preimage
        Subtype.val_injective.injOn
      refine ⟨Subtype.val ⁻¹' arc t, continuous_subtypeVal.continuousAt
        ((arc_open t).mem_nhds ht), (hK.biUnion fun b _ ↦ hrl.point_finite b).subset ?_⟩
      rintro a ⟨y, hy, hy'⟩
      obtain ⟨b, hb, he⟩ := (show y ∈ f ⁻¹' (Subtype.val '' R a) from interior_subset hy.2)
      refine mem_iUnion₂.mpr ⟨b, ?_, hb⟩
      change b.val ∈ ({principal t, strictPrincipal t} : Set Space)
      rw [he]
      exact rounds hy'
  · intro x hx
    let b : D := ⟨f x, hd x hx⟩
    obtain ⟨a, ha⟩ := mem_iUnion.mp (show b ∈ ⋃ a, R a by rw [hrc]; exact mem_univ _)
    have he : g b = x := Subtype.ext hx.symm
    refine mem_iUnion.mpr ⟨a, he ▸ (show g b ∈ U a from hru a ha), mem_interior_iff_mem_nhds.mpr ?_⟩
    have hdOpen : IsOpen D := hS.preimage vertex_emb.continuous
    exact hf x hx ((hdOpen.isOpenMap_subtypeVal _ (hro a)).mem_nhds (mem_image_of_mem _ ha))

private def piece (S : Set Tree) (t : T) : Set S := Subtype.val ⁻¹' arc t

private theorem piece_open (t : T) : IsOpen (piece S t) :=
  (arc_open t).preimage continuous_subtypeVal

private theorem one_arc {x : Tree} {t u : T} (h : x ∈ arc t) (hu : x ∈ arc u) : t = u := by
  by_contra hn
  have he := congrArg (fun y : Tree ↦ y.val u) (on_arc h)
  change x.val u = _ at he
  rw [edge_other (Ne.symm hn)] at he
  unfold vertex at he
  dsimp only at he
  split at he
  · exact hu.2 he
  · exact hu.1 he

private theorem arc_refine (t : T) (U : A → Set S) (ho : ∀ a, IsOpen (U a))
    (hc : ⋃ a, U a = univ) :
    ∃ V : A → Set S, (∀ a, IsOpen (V a)) ∧ LocallyFinite V ∧
      (∀ a, V a ⊆ U a ∩ piece S t) ∧ piece S t ⊆ ⋃ a, V a := by
  let D : Set S := Subtype.val ⁻¹' range (edge t)
  have hd : IsClosed D :=
    (isCompact_range (edge_cont t)).isClosed.preimage continuous_subtypeVal
  have hsub : piece S t ⊆ D := fun x h ↦ ⟨_, (on_arc h).symm⟩
  let e : D → I := fun x ↦ ⟨x.val.val.val t, x.val.val.property.1 t⟩
  have he : Continuous e :=
    ((continuous_apply t).comp
      (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_subtypeVal))).subtype_mk _
  have heq : edge t ∘ e = Subtype.val ∘ (Subtype.val : D → S) := by
    funext x
    obtain ⟨r, hr⟩ := (show x.val.val ∈ range (edge t) from x.property)
    have hh : e x = r := Subtype.ext (show x.val.val.val t = r.val by rw [← hr, edge_self])
    exact (congrArg (edge t) hh).trans hr
  have emb : IsEmbedding e := IsEmbedding.of_comp he (edge_cont t)
    (by rw [heq]; exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
  have : MetrizableSpace D := emb.metrizableSpace
  let := metrizableSpaceMetric D
  obtain ⟨R, hro, hrc, hrl, hru⟩ := precise_refinement
    (fun a ↦ (Subtype.val : D → S) ⁻¹' U a)
    (fun a ↦ (ho a).preimage continuous_subtypeVal)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  choose B hBo hB using fun a ↦ isOpen_induced_iff.mp (hro a)
  refine ⟨fun a ↦ B a ∩ piece S t, fun a ↦ (hBo a).inter (piece_open _), ?_, ?_, ?_⟩
  · intro x
    by_cases hx : x ∈ D
    · obtain ⟨s, hs, hfin⟩ := hrl ⟨x, hx⟩
      rw [IsInducing.subtypeVal.nhds_eq_comap] at hs
      obtain ⟨N, hn, hNs⟩ := mem_comap.mp hs
      refine ⟨N, hn, hfin.subset ?_⟩
      rintro a ⟨y, ⟨hy, hy'⟩, hn'⟩
      exact ⟨⟨y, hsub hy'⟩, (hB a) ▸ (show (⟨y, hsub hy'⟩ : D) ∈ Subtype.val ⁻¹' B a from hy),
        hNs hn'⟩
    · refine ⟨Dᶜ, hd.isOpen_compl.mem_nhds hx, finite_empty.subset ?_⟩
      rintro a ⟨y, hy, hn⟩
      exact (hn (hsub hy.2)).elim
  · rintro a x ⟨hx, hh⟩
    exact ⟨hru a (show (⟨x, hsub hh⟩ : D) ∈ R a by rw [← hB]; exact hx), hh⟩
  · intro x hx
    obtain ⟨a, ha⟩ := mem_iUnion.mp (show (⟨x, hsub hx⟩ : D) ∈ ⋃ a, R a by
      rw [hrc]; exact mem_univ _)
    rw [← hB] at ha
    exact mem_iUnion.mpr ⟨a, ha, hx⟩


/-- At a vertex only finitely many edges meeting a given closed remainder
can enter a sufficiently small neighbourhood. -/
private theorem active_finite (O : Set S) (ho : IsOpen O)
    (hv : ∀ x : S, x.val = vertex (roundVertex x.val) → x ∈ O) (x : S) :
    ∃ N ∈ 𝓝 x, {t | ¬piece S t ⊆ O ∧ (piece S t ∩ N).Nonempty}.Finite := by
  rcases cases_tree x.val with hx | ⟨t, ht⟩
  · obtain ⟨G, hg, he⟩ := isOpen_induced_iff.mp ho
    obtain ⟨B, hb, hb'⟩ := isOpen_induced_iff.mp hg
    have hxb : x.val.val ∈ B := by
      change x ∈ Subtype.val ⁻¹' (Subtype.val ⁻¹' B)
      rw [hb', he]
      exact hv x hx
    obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp hb x.val.val hxb
    let N := {y : S | ∀ i ∈ F, y.val.val i ∈ u i}
    have hn : N ∈ 𝓝 x := by
      have heq : N = ⋂ i ∈ F, {y : S | y.val.val i ∈ u i} := by ext; simp [N]
      rw [heq]
      exact (biInter_mem F.finite_toSet).mpr fun i hi ↦
        ((continuous_apply i).comp (continuous_subtypeVal.comp continuous_subtypeVal)).continuousAt
          ((hu i hi).1.mem_nhds (hu i hi).2)
    refine ⟨N, hn, F.finite_toSet.subset ?_⟩
    rintro t ⟨hnot, y, hy, hyN⟩
    by_contra ht
    apply hnot
    intro z hz
    rw [← he, ← hb']
    apply hsub
    intro i hi
    have hne : i ≠ t := fun h ↦ ht (h ▸ hi)
    have heq : z.val.val i = y.val.val i := by
      rw [on_arc (show z.val ∈ arc t from hz), on_arc (show y.val ∈ arc t from hy),
        edge_other hne, edge_other hne]
    rw [heq]
    exact hyN i hi
  · refine ⟨piece S t, (piece_open t).mem_nhds ht, (finite_singleton t).subset ?_⟩
    rintro u ⟨_, y, hy, hy'⟩
    exact one_arc hy hy'

private theorem refine_open (hS : IsOpen S) : ParacompactSpace S := by
  classical
  constructor
  intro A U ho hc
  obtain ⟨V, hVo, hVl, hVu, hVc⟩ := vertex_refine hS U ho hc
  choose W hWo hWl hWu hWc using fun t ↦ arc_refine t U ho hc
  let O := ⋃ a, V a
  let R := fun a ↦ V a ∪ ⋃ t, ⋃ (_ : ¬piece S t ⊆ O), W t a
  refine ⟨A, R, fun a ↦ (hVo a).union (isOpen_iUnion fun t ↦
    isOpen_iUnion fun _ ↦ hWo t a), ?_, ?_, fun a ↦ ⟨a, union_subset (hVu a)
      (iUnion₂_subset fun t _ ↦ (hWu t a).trans inter_subset_left)⟩⟩
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ O
    · obtain ⟨a, ha⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨a, Or.inl ha⟩
    obtain ⟨t, ht⟩ := (cases_tree x.val).resolve_left (mt (hVc x) hx)
    obtain ⟨a, ha⟩ := mem_iUnion.mp (hWc t ht)
    exact mem_iUnion.mpr ⟨a, Or.inr (mem_iUnion₂.mpr ⟨t, fun h ↦ hx (h ht), ha⟩)⟩
  · intro x
    obtain ⟨N, hn, hf⟩ := active_finite O (isOpen_iUnion hVo) hVc x
    obtain ⟨M, hm, hfin⟩ := hVl x
    choose L hl hfl using fun t ↦ hWl t x
    let K := {t | ¬piece S t ⊆ O ∧ (piece S t ∩ N).Nonempty}
    refine ⟨M ∩ N ∩ ⋂ t ∈ K, L t, inter_mem (inter_mem hm hn)
      ((biInter_mem hf).mpr fun t _ ↦ hl t),
      (hfin.union (hf.biUnion fun t _ ↦ hfl t)).subset ?_⟩
    rintro a ⟨y, hy, ⟨hym, hyn⟩, hyl⟩
    rcases hy with hy | hy
    · exact Or.inl ⟨y, hy, hym⟩
    obtain ⟨t, ht, hyt⟩ := mem_iUnion₂.mp hy
    have htk : t ∈ K := ⟨ht, y, (hWu t a hyt).2, hyn⟩
    exact Or.inr (mem_iUnion₂.mpr ⟨t, htk, y, hyt, mem_iInter₂.mp hyl t htk⟩)

/-- Filling the edges preserves hereditary paracompactness. -/
theorem hereditary : HereditarilyParacompactSpace Tree :=
  TodorcevicCorsonCompactHereditary.hereditarilyParacompact_of_open_paracompact
    fun _ ↦ refine_open

open FrontierMined

/-- The filled tree witnesses TBE-OP-5002. -/
theorem op5002 :
    CompactHausdorffRowMUA4x007HereditarilyParacompactAndNotEberleinCompactAnHE82895 :=
  ⟨Tree, inferInstance, inferInstance, connected, corson, not_eberlein, hereditary, inferInstance⟩

/-- The same tree witnesses TBE-OP-5005. -/
theorem op5005 :
    CompactHausdorffRowMUA4x010CompletelyNormalAndNotEberleinCompactAndCorsonH2C8EDE := by
  have := hereditary
  exact ⟨Tree, inferInstance, inferInstance,
    CompactHausdorff.hereditarilyParacompact_t2_completelyNormal,
    connected, corson, not_eberlein, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.CorsonTree
