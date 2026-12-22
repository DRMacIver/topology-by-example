/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexExclusionsBase
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Paracompactness
import Mathlib.Tactic.TypeStar

/-!
# Paracompactness of CW-complexes

For a neighbourhood assignment we construct a family of functions subordinate to it.
Each closed cell meets only finitely many nonzero coordinates. We extend across
a cell by Tietze's theorem, using compactness to retain finitely many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.CWComplexes

namespace Refinement

variable {X : Type*} [TopologicalSpace X]
  {U : X → Set X} {f g : X → X → ℝ} {s t : Set X}

private def active (f : X → X → ℝ) (s : Set X) := {a | ∃ x ∈ s, f a x ≠ 0}

private structure Good (U : X → Set X) (f : X → X → ℝ) (s : Set X) : Prop where
  cont : ∀ a, ContinuousOn (f a) s
  sub : ∀ a x, x ∈ s → x ∉ U a → f a x = 0
  cover : ∀ x ∈ s, ∃ a, 1 < f a x
  fin : (active f s).Finite

private theorem Good.mono (h : Good U f s) (ht : t ⊆ s) : Good U f t :=
  ⟨fun a ↦ (h.cont a).mono ht, fun a x hx ↦ h.sub a x (ht hx),
    fun x hx ↦ h.cover x (ht hx),
    h.fin.subset fun _ ⟨x,hx,he⟩ ↦ ⟨x,ht hx,he⟩⟩

private theorem Good.congr (h : Good U f s) (he : ∀ a, EqOn (g a) (f a) s) :
    Good U g s := by
  refine ⟨fun a ↦ (h.cont a).congr (he a), fun a x hx hU ↦ (he a hx).trans (h.sub a x hx hU),
    fun x hx ↦ ?_, h.fin.subset ?_⟩
  · obtain ⟨a,ha⟩ := h.cover x hx
    exact ⟨a, (he a hx).symm ▸ ha⟩
  · rintro a ⟨x,hx,hne⟩
    exact ⟨x,hx,fun e ↦ hne ((he a hx).trans e)⟩

private theorem Good.union (hs : Good U f s) (ht : Good U f t)
    (hcs : IsClosed s) (hct : IsClosed t) : Good U f (s ∪ t) := by
  refine ⟨fun a ↦ (hs.cont a).union_of_isClosed (ht.cont a) hcs hct,
    fun a x hx ↦ hx.elim (hs.sub a x) (ht.sub a x),
    fun x hx ↦ hx.elim (hs.cover x) (ht.cover x), (hs.fin.union ht.fin).subset ?_⟩
  rintro a ⟨x,hx,he⟩
  exact hx.elim (fun h ↦ Or.inl ⟨x,h,he⟩) (fun h ↦ Or.inr ⟨x,h,he⟩)

private theorem Good.biUnion {ι : Type*} {A : Set ι} {S : ι → Set X}
    (ha : A.Finite) (hc : ∀ i ∈ A, IsClosed (S i))
    (hg : ∀ i ∈ A, Good U f (S i)) : Good U f (⋃ i ∈ A, S i) := by
  induction A, ha using Set.Finite.induction_on with
  | empty =>
    simp only [biUnion_empty]
    exact ⟨fun _ ↦ continuousOn_empty _, by simp, by simp, by simp [active]⟩
  | @insert i A _ hf ih =>
    rw [biUnion_insert]
    exact (hg i (mem_insert _ _)).union
      (ih (fun j hj ↦ hc j (mem_insert_of_mem _ hj))
        (fun j hj ↦ hg j (mem_insert_of_mem _ hj))) (hc i (mem_insert _ _))
      (hf.isClosed_biUnion fun j hj ↦ hc j (mem_insert_of_mem _ hj))

variable [T2Space X]

private theorem extend_real (ht : IsCompact t) (hs : IsClosed s) {u : X → ℝ}
    (hu : ContinuousOn u s) : ∃ v : X → ℝ, ContinuousOn v t ∧ EqOn v u (t ∩ s) := by
  classical
  have : CompactSpace t := isCompact_iff_compactSpace.mp ht
  let A := (Subtype.val : t → X) ⁻¹' s
  have hc : IsClosed A := hs.preimage continuous_subtypeVal
  let w : ContinuousMap A ℝ := ⟨fun x ↦ u x.val.val, hu.comp_continuous
    (continuous_subtypeVal.comp continuous_subtypeVal) (fun x ↦ x.property)⟩
  obtain ⟨v,hv⟩ := ContinuousMap.exists_restrict_eq hc w
  let g (x : X) := if h : x ∈ t then v ⟨x,h⟩ else 0
  have hg (x : t) : g x.val = v x := dite_eq_left x.property
  refine ⟨g, continuousOn_iff_continuous_domRestrict.mpr
    (v.continuous.congr fun x ↦ (hg x).symm), ?_⟩
  intro x hx
  exact (hg ⟨x,hx.1⟩).trans (DFunLike.congr_fun hv (⟨⟨x,hx.1⟩,hx.2⟩ : A))

private theorem extend_coordinate (ht : IsCompact t) (hs : IsClosed s)
    (ho : ∀ a, IsOpen (U a)) (ha : ∀ a, a ∈ U a) (h : Good U f s) (a : X) :
    ∃ v : X → ℝ, ContinuousOn v t ∧ EqOn v (f a) (s ∩ t) ∧
      (∀ x ∈ t, x ∉ U a → v x = 0) ∧ (a ∈ t → a ∉ s → 1 < v a) := by
  classical
  let u (x : X) := if x ∈ s then f a x else if x = a then (2 : ℝ) else 0
  have hu : EqOn u (f a) s := fun _ hx ↦ ite_eq_left hx
  have hz : EqOn u (fun _ ↦ 0) (U a)ᶜ := by
    intro x hx
    have hn : x ≠ a := fun e ↦ hx (e.symm ▸ ha a)
    unfold u
    split
    · exact h.sub a x (by assumption) hx
    · rfl
  obtain ⟨v,hv,he⟩ := extend_real ht ((hs.union (ho a).isClosed_compl).union
    (isClosed_singleton (x := a))) ((((h.cont a).congr hu).union_of_isClosed
      (continuousOn_const.congr hz) hs (ho a).isClosed_compl).union_of_isClosed
        (continuousOn_singleton _ _) (hs.union (ho a).isClosed_compl) isClosed_singleton)
  refine ⟨v,hv,fun x hx ↦ (he ⟨hx.2,Or.inl (Or.inl hx.1)⟩).trans (hu hx.1),
    fun x hx hn ↦ (he ⟨hx,Or.inl (Or.inr hn)⟩).trans (hz hn), fun hx hn ↦ ?_⟩
  rw [he (show a ∈ _ from ⟨hx,Or.inr rfl⟩)]
  simp [u, hn]

private theorem extend_good (ht : IsCompact t) (hs : IsClosed s)
    (ho : ∀ a, IsOpen (U a)) (ha : ∀ a, a ∈ U a) (h : Good U f s) :
    ∃ g, Good U g t ∧ ∀ a, EqOn (g a) (f a) (s ∩ t) := by
  classical
  choose v hv he hz hg using extend_coordinate ht hs ho ha h
  have : CompactSpace t := isCompact_iff_compactSpace.mp ht
  let V (a : X) := {x : t | 1 < v a x.val}
  have hvo (a : X) : IsOpen (V a) :=
    isOpen_lt continuous_const (hv a).domRestrict
  have hcov : univ ⊆ ⋃ a, V a := by
    intro x _
    by_cases hx : x.val ∈ s
    · obtain ⟨a,hax⟩ := h.cover x.val hx
      refine mem_iUnion.mpr ⟨a, ?_⟩
      change 1 < v a x.val
      rwa [he a ⟨hx,x.property⟩]
    exact mem_iUnion.mpr ⟨x.val, hg _ x.property hx⟩
  obtain ⟨F,hF⟩ := isCompact_univ.elim_finite_subcover V hvo hcov
  let A := (F : Set X) ∪ active f s
  let g (a : X) := if a ∈ A then v a else fun _ ↦ 0
  refine ⟨g, ⟨fun a ↦ ?_, fun a x hx hn ↦ ?_, fun x hx ↦ ?_,
    (F.finite_toSet.union h.fin).subset ?_⟩, fun a x hx ↦ ?_⟩
  · unfold g
    split
    · exact hv a
    · exact continuousOn_const
  · unfold g
    split
    · exact hz a x hx hn
    · rfl
  · obtain ⟨a,ha,hv'⟩ := mem_iUnion₂.mp (hF (mem_univ (⟨x,hx⟩ : t)))
    exact ⟨a, by unfold g; rw [ite_eq_left (show a ∈ A from Or.inl ha)]; exact hv'⟩
  · rintro a ⟨x,_,hne⟩
    by_contra hna
    exact hne (by unfold g; rw [ite_eq_right (show a ∉ A from hna)])
  · unfold g
    split
    · exact he a hx
    next hn => exact (not_ne_iff.mp fun hne ↦ hn (Or.inr ⟨x,hx.1,hne⟩)).symm

variable [cw : Topology.CWComplex (univ : Set X)]

private def Stage (U : X → Set X) (f : X → X → ℝ) (n : ℕ) : Prop :=
  ∀ m < n, ∀ j : cw.cell m, Good U f (cwClosedCell m j)

private abbrev boundary (n : ℕ) (i : cw.cell n) :=
  Topology.CWComplex.cellFrontier (C := (univ : Set X)) n i

private theorem Stage.boundary_good {n : ℕ} (hf : Stage U f n) (i : cw.cell n) :
    Good U f (boundary n i) := by
  obtain ⟨I,hI⟩ := Topology.CWComplex.cellFrontier_subset_finite_closedCell
    (C := (univ : Set X)) n i
  have hg : Good U f (⋃ m ∈ Iio n, ⋃ j ∈ (I m : Set (cw.cell m)), cwClosedCell m j) :=
    Good.biUnion (finite_Iio n) (fun m _ ↦ (I m).finite_toSet.isClosed_biUnion
      fun j _ ↦ Topology.CWComplex.isClosed_closedCell)
        (fun m hm ↦ Good.biUnion (I m).finite_toSet
          (fun j _ ↦ Topology.CWComplex.isClosed_closedCell) (fun j _ ↦ hf m hm j))
  exact hg.mono hI

private theorem Stage.step {n : ℕ} (hf : Stage U f n)
    (ho : ∀ a, IsOpen (U a)) (ha : ∀ a, a ∈ U a) :
    ∃ g, Stage U g (n+1) ∧ ∀ m < n, ∀ j : cw.cell m, ∀ a,
      EqOn (g a) (f a) (cwClosedCell m j) := by
  classical
  choose v hv he using fun i : cw.cell n ↦ extend_good (t := cwClosedCell n i)
    Topology.CWComplex.isCompact_closedCell Topology.CWComplex.isClosed_cellFrontier
      ho ha (hf.boundary_good i)
  let g (a x : X) := if e : ∃ i : cw.cell n, x ∈ cwOpenCell n i then v e.choose a x else f a x
  have hfix {s : Set X} (hs : ∀ i : cw.cell n, Disjoint s (cwOpenCell n i)) (a : X) :
      EqOn (g a) (f a) s := by
    intro x hx
    exact dite_eq_right fun ⟨i,hi⟩ ↦ disjoint_left.mp (hs i) hx hi
  have hlow (m) (hm : m < n) (j : cw.cell m) (a : X) :
      EqOn (g a) (f a) (cwClosedCell m j) :=
    hfix (fun i ↦ (Topology.CWComplex.disjoint_skeleton_openCell (C := (univ : Set X))
      (j := i) (show (m : ℕ∞) < n by exact_mod_cast hm)).mono_left
        (Topology.CWComplex.closedCell_subset_skeleton (C := (univ : Set X)) m j)) a
  refine ⟨g, ?_, hlow⟩
  intro m hm i
  rcases (Nat.le_of_lt_succ hm).eq_or_lt with rfl | hlt
  · apply (hv i).congr
    intro a x hx
    have hcell : cwClosedCell m i = boundary m i ∪ cwOpenCell m i :=
      (Topology.CWComplex.cellFrontier_union_openCell_eq_closedCell
        (C := (univ : Set X)) m i).symm
    rcases (show x ∈ boundary m i ∪ cwOpenCell m i by rwa [← hcell]) with hb | hi
    · refine Eq.trans (hfix (s := boundary m i) ?_ a hb) (he i a ⟨hb,hx⟩).symm
      intro j
      exact (Topology.CWComplex.disjoint_skeletonLT_openCell (C := (univ : Set X))
        (j := j) (show (m : ℕ∞) ≤ m from le_rfl)).mono_left
          (Topology.CWComplex.cellFrontier_subset_skeletonLT (C := (univ : Set X)) m i)
    · have e : ∃ i : cw.cell m, x ∈ cwOpenCell m i := ⟨i,hi⟩
      have heq : e.choose = i := by
        by_contra hne
        exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ ⟨m,e.choose⟩)
          (mem_univ ⟨m,i⟩) (by simpa using hne)) e.choose_spec hi
      unfold g
      rw [dite_eq_left e, heq]
  · exact (hf m hlt i).congr (hlow m hlt i)

omit [T2Space X] in
private theorem cell_cover (x : X) : ∃ m, ∃ j : cw.cell m, x ∈ cwClosedCell m j :=
  mem_iUnion₂.mp (show x ∈ ⋃ m, ⋃ j : cw.cell m, cwClosedCell m j from
    (show (⋃ m, ⋃ j : cw.cell m, cwClosedCell m j) = univ from cw.union').symm ▸ mem_univ x)

private theorem exists_good (ho : ∀ a, IsOpen (U a)) (ha : ∀ a, a ∈ U a) :
    ∃ f, ∀ m, ∀ j : cw.cell m, Good U f (cwClosedCell m j) := by
  classical
  let F : ∀ n : ℕ, {f : X → X → ℝ // Stage U f n} := Nat.rec
    ⟨fun _ _ ↦ 0, fun m hm ↦ (Nat.not_lt_zero m hm).elim⟩
    (fun _ s ↦ ⟨(s.property.step ho ha).choose, (s.property.step ho ha).choose_spec.1⟩)
  have hstable (m) (j : cw.cell m) (a : X) {k} (hk : m+1 ≤ k) :
      EqOn ((F k).val a) ((F (m+1)).val a) (cwClosedCell m j) := by
    induction k, hk using Nat.le_induction with
    | base => exact fun _ _ ↦ rfl
    | succ k hk ih => exact (((F k).property.step ho ha).choose_spec.2 m hk j a).trans ih
  choose dim cell hc using cell_cover (X := X)
  refine ⟨fun a x ↦ (F (dim x + 1)).val a x, fun m j ↦
    ((F (m+1)).property m m.lt_succ_self j).congr ?_⟩
  intro a x hx
  exact (hstable (dim x) (cell x) a (le_max_left _ (m+1)) (hc x)).symm.trans
    (hstable m j a (le_max_right _ _) hx)

private theorem closed_union (hf : ∀ m, ∀ j : cw.cell m, Good U f (cwClosedCell m j))
    (I : Set X) : IsClosed (⋃ a ∈ I, {x | 1 ≤ f a x}) := by
  refine cw.closed' _ (subset_univ _) fun m j ↦ ?_
  let C := cwClosedCell m j
  have he : (⋃ a ∈ I, {x | 1 ≤ f a x}) ∩ C =
      ⋃ a ∈ I ∩ active f C, (C ∩ f a ⁻¹' Ici 1) := by
    ext x
    constructor
    · rintro ⟨hx,hc⟩
      obtain ⟨a,ha,hax⟩ := mem_iUnion₂.mp hx
      exact mem_iUnion₂.mpr ⟨a,⟨ha,x,hc,(lt_of_lt_of_le zero_lt_one hax).ne'⟩,hc,hax⟩
    · intro hx
      obtain ⟨a,ha,hc,hax⟩ := mem_iUnion₂.mp hx
      exact ⟨mem_iUnion₂.mpr ⟨a,ha.1,hax⟩,hc⟩
  change IsClosed (_ ∩ C)
  rw [he]
  exact ((hf m j).fin.inter_of_right I).isClosed_biUnion fun a _ ↦
    ((hf m j).cont a).preimage_isClosed_of_isClosed Topology.CWComplex.isClosed_closedCell
      isClosed_Ici

end Refinement

open Refinement

variable {X : Type*} [TopologicalSpace X]

/-- Every CW-complex is paracompact. -/
theorem cw_paracompact [h : CWComplexSpace X] : ParacompactSpace X := by
  classical
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  constructor
  intro α S ho hcov
  choose idx hidx using iUnion_eq_univ_iff.mp hcov
  obtain ⟨f,hf⟩ := exists_good (fun a ↦ ho (idx a)) hidx
  let V (a : X) := {x | 1 < f a x}
  refine ⟨X, V, fun a ↦ ?_, iUnion_eq_univ_iff.mpr ?_, fun x ↦ ?_,
    fun a ↦ ⟨idx a, ?_⟩⟩
  · rw [cw_isOpen_iff_preimage_closedBall]
    intro n i
    exact isOpen_lt continuous_const (((hf n i).cont a).comp_continuous
      (cw.continuousOn n i).domRestrict fun x ↦ ⟨x.val,x.property,rfl⟩)
  · intro x
    obtain ⟨m,j,hx⟩ := cell_cover x
    exact (hf m j).cover x hx
  · obtain ⟨m,j,hx⟩ := cell_cover x
    let A := active f (cwClosedCell m j)
    refine ⟨_, (closed_union hf Aᶜ).isOpen_compl.mem_nhds ?_, (hf m j).fin.subset ?_⟩
    · intro hmem
      obtain ⟨a,ha,hax⟩ := mem_iUnion₂.mp hmem
      exact ha ⟨x,hx,(lt_of_lt_of_le zero_lt_one hax).ne'⟩
    · rintro a ⟨y,hy,hny⟩
      by_contra hn
      exact hny (mem_iUnion₂.mpr ⟨a,hn,le_of_lt (show 1 < f a y from hy)⟩)
  · intro x hx
    obtain ⟨m,j,hc⟩ := cell_cover x
    by_contra hn
    exact (lt_trans zero_lt_one (show 1 < f a x from hx)).ne' ((hf m j).sub a x hc hn)

private theorem sigmaCompact_cell [cw : Topology.CWComplex (univ : Set X)]
    {U : Set X} (hu : IsOpen U) (c : Σ n, cw.cell n) :
    IsSigmaCompact (cwOpenCell c.1 c.2 ∩ U) := by
  let g := cw.map c.1 c.2
  let B := Metric.ball (0 : Fin c.1 → ℝ) 1
  have hc : ContinuousOn g B := (cw.continuousOn _ _).mono Metric.ball_subset_closedBall
  have ho := hc.isOpen_inter_preimage Metric.isOpen_ball hu
  have : LocallyCompactSpace (B ∩ g ⁻¹' U : Set (Fin c.1 → ℝ)) :=
    ho.isOpenEmbedding_subtypeVal.locallyCompactSpace
  have hs : IsSigmaCompact (B ∩ g ⁻¹' U) := isSigmaCompact_iff_sigmaCompactSpace.mpr inferInstance
  have him := hs.image_of_continuousOn (hc.mono inter_subset_left)
  rw [image_inter_preimage] at him
  exact him

/-- Every CW-complex is perfectly normal. -/
theorem cw_perfectlyNormal [h : CWComplexSpace X] : PerfectlyNormalSpace X := by
  classical
  have : T2Space X := h.t2
  have : ParacompactSpace X := cw_paracompact
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  refine ⟨fun S hs ↦ ?_⟩
  choose K hK hcov using sigmaCompact_cell hs.isOpen_compl
  let D (k : ℕ) := ⋃ c, K c k
  have hsub (c : Σ n, cw.cell n) (k) : K c k ⊆ cwOpenCell c.1 c.2 ∩ Sᶜ :=
    (subset_iUnion (K c) k).trans (hcov c).subset
  have hcl (k) : IsClosed (D k) := by
    refine Topology.CWComplex.isClosed_of_isClosed_inter_openCell_or_isClosed_inter_closedCell
      (subset_univ _) fun n _ i ↦ Or.inl ?_
    have he : D k ∩ cwOpenCell n i = K ⟨n,i⟩ k := by
      apply Subset.antisymm
      · rintro x ⟨hx,hi⟩
        obtain ⟨c,hc⟩ := mem_iUnion.mp hx
        have heq : c = ⟨n,i⟩ := by
          by_contra hne
          exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ c)
            (mem_univ (⟨n,i⟩ : Σ k, cw.cell k)) hne)
            (hsub c k hc).1 hi
        exact heq ▸ hc
      · exact fun _ hx ↦ ⟨mem_iUnion.mpr ⟨⟨n,i⟩,hx⟩,(hsub ⟨n,i⟩ k hx).1⟩
    rw [he]
    exact (hK _ _).isClosed
  have heq : (⋃ k, D k) = Sᶜ := by
    unfold D
    rw [iUnion_comm]
    simp_rw [hcov]
    rw [← iUnion_inter, iUnion_sigma]
    have he : (⋃ n, ⋃ i : cw.cell n, cwOpenCell n i) = univ :=
      Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    rw [he, univ_inter]
  exact isGδ_iff_eq_iInter_nat.mpr ⟨fun k ↦ (D k)ᶜ, fun k ↦ (hcl k).isOpen_compl,
    by rw [← compl_iUnion, heq, compl_compl]⟩

end TopologyByExample.CWComplexes

namespace TopologyByExample

/-- Paracompactness is hereditary in a perfectly normal space. -/
theorem hereditarilyParacompact_of_paracompact_perfectlyNormal {X : Type*}
    [TopologicalSpace X] [ParacompactSpace X] [PerfectlyNormalSpace X] :
    HereditarilyParacompactSpace X := by
  classical
  refine ⟨fun S ↦ ⟨fun α U ho hc ↦ ?_⟩⟩
  choose V hVo hVe using fun i ↦ isOpen_induced_iff.mp (ho i)
  obtain ⟨G,hGo,hGe⟩ :=
    (PerfectlyNormalSpace.closed_gdelta (isOpen_iUnion hVo).isClosed_compl).eq_iInter_nat
  let F (n) := (G n)ᶜ
  have hF : (⋃ n, F n) = ⋃ i, V i := by
    unfold F
    rw [← compl_iInter, ← hGe, compl_compl]
  choose W hWo hWc hWf hWs using fun n ↦ precise_refinement_set (hGo n).isClosed_compl V
    hVo ((subset_iUnion F n).trans hF.subset)
  choose A hAo hAF hAW using fun n ↦ normal_exists_closure_subset (hGo n).isClosed_compl
    (isOpen_iUnion (hWo n)) (hWc n)
  let D (n : ℕ) := ⋃ k ∈ Iio n, closure (A k)
  let B (p : ℕ × α) := (Subtype.val : S → X) ⁻¹' (W p.1 p.2 \ D p.1)
  have hmem (x : S) : x.val ∈ ⋃ n, F n := by
    rw [hF]
    obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hc x
    exact mem_iUnion.mpr ⟨i, show x ∈ (Subtype.val : S → X) ⁻¹' V i by rwa [hVe]⟩
  refine ⟨ℕ × α,B,fun p ↦ ?_,iUnion_eq_univ_iff.mpr ?_,fun x ↦ ?_,
    fun p ↦ ⟨p.2, ?_⟩⟩
  · exact ((hWo _ _).sdiff ((finite_Iio p.1).isClosed_biUnion
      fun k _ ↦ isClosed_closure (s := A k))).preimage continuous_subtypeVal
  · intro x
    have he : ∃ n, x.val ∈ ⋃ i, W n i := by
      obtain ⟨n,hn⟩ := mem_iUnion.mp (hmem x)
      exact ⟨n,hWc n hn⟩
    obtain ⟨i,hi⟩ := mem_iUnion.mp (Nat.find_spec he)
    refine ⟨⟨Nat.find he,i⟩,hi,?_⟩
    intro hd
    obtain ⟨k,hk,hx⟩ := mem_iUnion₂.mp hd
    exact Nat.find_min he hk (hAW k hx)
  · obtain ⟨n,hn⟩ := mem_iUnion.mp (hmem x)
    choose T hT hf using fun m ↦ hWf m x.val
    have ht : A n ∩ (⋂ m ∈ Iic n, T m) ∈ 𝓝 x.val := inter_mem
      ((hAo n).mem_nhds (hAF n hn)) ((biInter_mem (finite_Iic n)).mpr fun m _ ↦ hT m)
    refine ⟨_, continuous_subtypeVal.continuousAt ht, ((finite_Iic n).biUnion
      (fun m _ ↦ (hf m).image (Prod.mk m))).subset ?_⟩
    rintro ⟨m,i⟩ ⟨y,⟨hy,hny⟩,hay,hty⟩
    have hmn : m ≤ n := le_of_not_gt fun hnm ↦ hny
      (mem_iUnion₂.mpr ⟨n,hnm,subset_closure hay⟩)
    exact mem_iUnion₂.mpr ⟨m,hmn,i,⟨y.val,hy,mem_iInter₂.mp hty m hmn⟩,rfl⟩
  · rw [← hVe]
    exact fun _ hx ↦ hWs _ _ hx.1

end TopologyByExample
