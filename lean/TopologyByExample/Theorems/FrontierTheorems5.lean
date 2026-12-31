/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Logic.Equiv.List
public import Mathlib.Tactic.NormNum
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.OpenPartialHomeomorph.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.ComponentHomology
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.MapConsequences
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin042
public import TopologyByExample.Theorems.SparseTwin083
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle021

/-!
# Compactness, rigidity, homogeneity and finite rank

1. Sequentially compact + weakly infinite-dimensional ⇒ collectionwise normal.
2. Markov Rothberger + not countably tight ⇒ has a nontrivial convergent sequence.
3. Locally half-line + strongly locally homogeneous ⇒ locally `n`-Euclidean.
4. `ω`-bounded + `B`-space ⇒ compact.
5. Countable endomorphisms + not Fréchet–Urysohn ⇒ aspherical.
6. Locally countable + uniquely homogeneous ⇒ countable.
7. Countable endomorphisms + weakly locally contractible ⇒ radial.
8. GO-space + rigid ⇒ totally path-disconnected.
9. Abelian homeomorphism group + strongly locally homogeneous ⇒ trivial first homology.
10. Extremally disconnected + pseudoradial ⇒ connected quasicomponents.
11. Prespectral + locally `n`-dimensional Euclidean half-space ⇒ discrete.
12. Collectionwise Hausdorff + finite Cantor–Bendixson rank ⇒ metacompact.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

/-! ## Compactness, convergence and local charts -/



@[expose] public section

open Set Filter Topology

namespace TopologyByExample

universe u

private theorem exists_disjoint_open_of_finset {X : Type u} [TopologicalSpace X]
    [NormalSpace X] {ι : Type*} (t : Finset ι) (F : ι → Set X)
    (hFc : ∀ i ∈ t, IsClosed (F i)) (hdisj : (t : Set ι).PairwiseDisjoint F) :
    ∃ U : ι → Set X, (∀ i ∈ t, IsOpen (U i)) ∧ (∀ i ∈ t, F i ⊆ U i) ∧
      (t : Set ι).PairwiseDisjoint U := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    exact ⟨fun _ ↦ ∅, by simp, by simp, by simp⟩
  | @insert a s ha ih =>
    have hFc_s : ∀ i ∈ s, IsClosed (F i) := fun i hi ↦ hFc i (Finset.mem_insert_of_mem hi)
    have hdisj_s : (s : Set ι).PairwiseDisjoint F :=
      hdisj.subset fun i hi ↦ Finset.mem_coe.mpr (Finset.mem_insert_of_mem (Finset.mem_coe.mp hi))
    obtain ⟨U', hU'o, hFU', hU'd⟩ := ih hFc_s hdisj_s
    have hcl_a : IsClosed (F a) := hFc a (Finset.mem_insert_self a s)
    have hcl_s : IsClosed (⋃ i ∈ s, F i) := isClosed_biUnion_finset hFc_s
    have hda : Disjoint (F a) (⋃ i ∈ s, F i) :=
      disjoint_iUnion₂_right.mpr fun i hi ↦
        hdisj (Finset.mem_coe.mpr (Finset.mem_insert_self a s))
          (Finset.mem_coe.mpr (Finset.mem_insert_of_mem hi)) (fun h ↦ ha (h ▸ hi))
    obtain ⟨V, W, hVo, hWo, haV, hsW, hVW⟩ := normal_separation hcl_a hcl_s hda
    let U : ι → Set X := fun i ↦ if i = a then V else U' i ∩ W
    refine ⟨U, ?_, ?_, ?_⟩
    · intro i hi
      dsimp only [U]
      split_ifs with hia
      · exact hVo
      · exact (hU'o i (Finset.mem_of_mem_insert_of_ne hi hia)).inter hWo
    · intro i hi
      dsimp only [U]
      split_ifs with hia
      · exact hia ▸ haV
      · have his : i ∈ s := Finset.mem_of_mem_insert_of_ne hi hia
        exact subset_inter (hFU' i his) (fun x hx ↦ hsW (mem_iUnion₂.mpr ⟨i, his, hx⟩))
    · intro i hi j hj hij
      dsimp only [U, Function.onFun]
      by_cases hia : i = a <;> by_cases hja : j = a
      · exact False.elim (hij (hia.trans hja.symm))
      · rw [ite_eq_left hia, ite_eq_right hja]
        exact hVW.mono_right inter_subset_right
      · rw [ite_eq_right hia, ite_eq_left hja]
        exact hVW.symm.mono_left inter_subset_right
      · rw [ite_eq_right hia, ite_eq_right hja]
        exact (hU'd
          (Finset.mem_coe.mpr (Finset.mem_of_mem_insert_of_ne (Finset.mem_coe.mp hi) hia))
          (Finset.mem_coe.mpr (Finset.mem_of_mem_insert_of_ne (Finset.mem_coe.mp hj) hja)) hij).mono
          inter_subset_left inter_subset_left

theorem collectionwiseNormalSpace_of_seqCompact_of_weaklyInfiniteDimensional
    {X : Type u} [TopologicalSpace X] [SeqCompactSpace X]
    [WeaklyInfiniteDimensionalSpace X] : CollectionwiseNormalSpace X where
  expand S hSc hS := by
    classical
    have : NormalSpace X :=
      ⟨fun s t hs ht hd ↦ by
        obtain ⟨_, hL, _⟩ := WeaklyInfiniteDimensionalSpace.out (fun _ ↦ s) (fun _ ↦ t)
          (fun _ ↦ ⟨hs, ht, hd⟩)
        obtain ⟨_, U, V, hU, hV, hUV, hsU, htV, _⟩ := hL 0
        exact ⟨U, V, hU, hV, hsU, htV, hUV⟩⟩
    let T : Set S := {s : S | s.val.Nonempty}
    have hTfin : T.Finite := by
      by_contra hTinf
      have : Infinite T := Set.Infinite.to_subtype hTinf
      let f : ℕ → S := fun n ↦ (Infinite.natEmbedding T n).val
      have hf_inj : Function.Injective f :=
        Subtype.val_injective.comp (Infinite.natEmbedding T).injective
      choose x hx using fun n ↦ (Infinite.natEmbedding T n).property
      obtain ⟨a, -, φ, hφ, htend⟩ :=
        SeqCompactSpace.isSeqCompact_univ (x := x) (fun _ ↦ mem_univ _)
      obtain ⟨W, hWo, haW, hW⟩ := hS a
      obtain ⟨N, hN⟩ := eventually_atTop.mp (htend.eventually (hWo.mem_nhds haW))
      have heq : f (φ N) = f (φ (N + 1)) :=
        hW (f (φ N)) (f (φ (N + 1)))
          ⟨x (φ N), hN N le_rfl, hx (φ N)⟩
          ⟨x (φ (N + 1)), hN (N + 1) (Nat.le_succ N), hx (φ (N + 1))⟩
      exact Nat.ne_of_lt (hφ (Nat.lt_succ_self N)) (hf_inj heq)
    have hTdisj : (hTfin.toFinset : Set S).PairwiseDisjoint (fun s : S ↦ s.val) :=
      fun _ _ _ _ hst ↦ hS.pairwiseDisjoint hst
    obtain ⟨V, hVo, hFV, hVd⟩ :=
      exists_disjoint_open_of_finset hTfin.toFinset (fun s : S ↦ s.val)
        (fun s _ ↦ hSc s.val s.property) hTdisj
    let U : S → Set X := fun s ↦ if s.val.Nonempty then V s else ∅
    refine ⟨U, ?_, ?_, ?_⟩
    · intro s
      dsimp only [U]
      split_ifs with hs
      · exact hVo s (hTfin.mem_toFinset.mpr hs)
      · exact isOpen_empty
    · intro s x hx
      exact (show U s = V s from ite_eq_left ⟨x, hx⟩) ▸
        hFV s (hTfin.mem_toFinset.mpr ⟨x, hx⟩) hx
    · intro s t hst
      dsimp only [U]
      split_ifs with hs ht
      · exact hVd (Finset.mem_coe.mpr (hTfin.mem_toFinset.mpr hs))
          (Finset.mem_coe.mpr (hTfin.mem_toFinset.mpr ht)) hst
      all_goals simp

theorem hasNontrivialConvergentSequence_of_markovRothberger_of_not_countableTightness
    {X : Type u} [TopologicalSpace X] [CoverGames.Wins .point .one .current X]
    (h : ¬ CountablyTightSpace X) : HasNontrivialConvergentSequence X := by
  have hX_unc : ¬ Countable X := by
    intro hc
    exact h ⟨fun A x hx ↦
      ⟨A, Subset.rfl, (countable_univ_iff.mpr hc).mono (subset_univ A), hx⟩⟩
  have hnu : ¬ (univ : Set X).Countable := by rwa [countable_univ_iff]
  have hne : Nonempty X := by
    by_contra h'
    rw [not_nonempty_iff] at h'
    exact hX_unc inferInstance
  obtain ⟨F, hF_mem, hF_win⟩ := ‹CoverGames.Wins .point .one .current X›.out
  let LegalCover := {W : Set (Set X) // CoverGames.Legal .point W}
  have hpick_ex : ∀ (n : ℕ) (W : LegalCover), ∃ u ∈ W.val, F (fun _ ↦ W.val) n = {u} := by
    intro n W
    obtain ⟨hsub, u, hu⟩ := (hF_win (fun _ ↦ W.val) (fun _ ↦ W.property)).1 n
    exact ⟨u, hsub (by rw [hu]; exact mem_singleton u), hu⟩
  choose pick hpick_mem hpick_eq using hpick_ex
  let S : ℕ → Set X := fun n ↦ ⋂ W : LegalCover, pick n W
  have hcov : (⋃ n : ℕ, S n) = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_contra hy
    simp only [mem_iUnion, mem_iInter, S, not_exists, not_forall] at hy
    choose W hW using hy
    let U : ℕ → Set (Set X) := fun n ↦ (W n).val
    obtain ⟨u, hu_mem, hyu⟩ := (hF_win U (fun n ↦ (W n).property)).2 {y} ⟨y, rfl⟩
    obtain ⟨n, hu_n⟩ := mem_iUnion.mp hu_mem
    have heq_n : F U n = F (fun _ ↦ (W n).val) n :=
      hF_mem U (fun _ ↦ (W n).val) n fun i hi ↦ by
        change i = n at hi
        subst hi
        rfl
    rw [heq_n, hpick_eq n (W n), mem_singleton_iff] at hu_n
    subst hu_n
    exact hW n (hyu (mem_singleton y))
  have hex_inf : ∃ n : ℕ, (S n).Infinite := by
    by_contra hall
    have hcnt : (⋃ n : ℕ, S n).Countable :=
      countable_iUnion fun n ↦ (Set.not_infinite.mp fun hi ↦ hall ⟨n, hi⟩).countable
    rw [hcov] at hcnt
    exact hnu hcnt
  obtain ⟨n, hSn_inf⟩ := hex_inf
  have hex_lim : ∃ a : X, ∀ G : Set X, IsOpen G → a ∈ G → S n ⊆ G := by
    by_contra hall
    push Not at hall
    choose G hGo hzG hnot using hall
    let W₀ : Set (Set X) := range G
    have hW₀ : CoverGames.Legal .point W₀ := by
      refine ⟨⟨G hne.some, mem_range_self _⟩, forall_mem_range.mpr hGo,
        fun hk ↦ (hk rfl).elim, ?_⟩
      rintro s ⟨z, rfl⟩
      exact ⟨G z, mem_range_self z, singleton_subset_iff.mpr (hzG z)⟩
    obtain ⟨z, hz⟩ := hpick_mem n ⟨W₀, hW₀⟩
    have hsub : S n ⊆ pick n ⟨W₀, hW₀⟩ :=
      iInter_subset (fun W : LegalCover ↦ pick n W) ⟨W₀, hW₀⟩
    exact hnot z (hz ▸ hsub)
  obtain ⟨a, ha⟩ := hex_lim
  have : Infinite (S n) := hSn_inf.to_subtype
  let g : ℕ → X := fun k ↦ (Infinite.natEmbedding (S n) k).val
  have hg_inj : Function.Injective g :=
    Subtype.val_injective.comp (Infinite.natEmbedding (S n)).injective
  have hg_tend : Tendsto g atTop (𝓝 a) := by
    rw [tendsto_nhds]
    intro G hGo haG
    exact Eventually.of_forall fun k ↦ ha G hGo haG (Infinite.natEmbedding (S n) k).property
  exact ⟨g, a, hg_inj, hg_tend⟩

private noncomputable def halfLineOpenPos : OpenPartialHomeomorph (Ici (0 : ℝ)) ℝ where
  toFun := Subtype.val
  invFun t := ⟨max t 0, le_max_right t 0⟩
  source := Subtype.val ⁻¹' Ioi (0 : ℝ)
  target := Ioi (0 : ℝ)
  map_source' _ ht := ht
  map_target' _ ht := lt_of_lt_of_le ht (le_max_left _ _)
  left_inv' t _ := Subtype.ext (max_eq_left t.property)
  right_inv' _ ht := max_eq_left ht.le
  open_source := isOpen_Ioi.preimage continuous_subtypeVal
  open_target := isOpen_Ioi
  continuousOn_toFun := continuous_subtypeVal.continuousOn
  continuousOn_invFun :=
    (((continuous_id (X := ℝ)).max continuous_const).subtype_mk
      (fun t ↦ le_max_right t 0)).continuousOn

theorem locallyNEuclidean_of_locallyHalfLine_of_stronglyLocallyHomogeneous
    {X : Type u} [TopologicalSpace X] (hC : LocalModels.Charts X (Set.Ici (0 : ℝ)))
    [StronglyLocallyHomogeneousSpace X] : LocalModels.Fixed false X := by
  refine ⟨1, fun x ↦ ?_⟩
  simp only [LocalModels.ModelAt, Bool.false_eq_true, ↓reduceIte]
  obtain ⟨e, hx⟩ := hC.out x
  obtain ⟨U, hUo, hxU, hUe, htr⟩ :=
    StronglyLocallyHomogeneousSpace.out x e.source e.open_source hx
  have hWo : IsOpen (e.target ∩ e.symm ⁻¹' U) :=
    e.continuousOn_invFun.isOpen_inter_preimage e.open_target hUo
  have hxW : e x ∈ e.target ∩ e.symm ⁻¹' U :=
    ⟨e.map_source hx, by simpa only [mem_preimage, e.left_inv hx] using hxU⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hWo (e x) hxW
  have hy₀_nonneg : (0 : ℝ) ≤ (e x : ℝ) + ε / 2 :=
    add_nonneg (e x).property (half_pos hε).le
  let y₀ : Ici (0 : ℝ) := ⟨(e x : ℝ) + ε / 2, hy₀_nonneg⟩
  have hy₀_ball : y₀ ∈ Metric.ball (e x) ε := by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    change |((e x : ℝ) + ε / 2) - (e x : ℝ)| < ε
    rw [add_sub_cancel_left, abs_of_pos (half_pos hε)]
    exact half_lt_self hε
  obtain ⟨hy₀t, hyU⟩ := hball hy₀_ball
  let y : X := e.symm y₀
  obtain ⟨h, hxy, -⟩ := htr x hxU y hyU
  have hy_at : LocalModels.At y ℝ := by
    refine ⟨e.trans halfLineOpenPos, ?_⟩
    rw [OpenPartialHomeomorph.trans_source]
    refine ⟨hUe hyU, ?_⟩
    change 0 < (e y : ℝ)
    rw [show e y = y₀ from e.right_inv hy₀t]
    exact add_pos_of_nonneg_of_pos (e x).property (half_pos hε)
  have hsymm : h.symm y = x := h.symm_apply_eq.mpr hxy.symm
  have hx_at : LocalModels.At x ℝ := hsymm ▸ hy_at.map h.symm
  exact hx_at.change (_root_.Homeomorph.funUnique (Fin 1) ℝ).symm

theorem compactSpace_of_omegaBounded_of_bSpace
    {X : Type u} [TopologicalSpace X]
    (hω : ∀ s : Set X, s.Countable → IsCompact (closure s)) [BSpace X] : CompactSpace X := by
  by_contra hnc
  let OpenUpper := {y : X // IsOpen (saturation ({y} : Set X))}
  have hcov_ex : ∀ (n : ℕ) (p : ℕ → X),
      ∃ F : Finset X, closure (p '' Iic n) ⊆ ⋃ y ∈ F, saturation ({y} : Set X) := by
    intro n p
    classical
    have hcomp : IsCompact (closure (p '' Iic n)) :=
      hω _ ((countable_range p).mono (image_subset_range p (Iic n)))
    obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover
      (fun y : OpenUpper ↦ saturation ({y.val} : Set X))
      (fun y ↦ y.property)
      (fun z _ ↦ by
        obtain ⟨y, -, hopen, hz⟩ :=
          BSpace.exists_open_saturation univ isOpen_univ z (mem_univ z)
        exact mem_iUnion.mpr ⟨⟨y, hopen⟩, hz⟩)
    refine ⟨t.image Subtype.val, ht.trans fun z hz ↦ ?_⟩
    obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.mp hz
    exact mem_iUnion₂.mpr ⟨y.val, Finset.mem_image_of_mem Subtype.val hy, hzy⟩
  choose coverOf hcoverOf using hcov_ex
  have hnext_ex : ∀ (n : ℕ) (p : ℕ → X),
      ∃ z : X, z ∉ ⋃ y ∈ coverOf n p, saturation ({y} : Set X) := by
    intro n p
    by_contra hall
    push Not at hall
    have hcomp_cov : IsCompact (⋃ y ∈ coverOf n p, saturation ({y} : Set X)) :=
      (coverOf n p).isCompact_biUnion fun y _ ↦ isCompact_saturation_singleton y
    have hEq : (⋃ y ∈ coverOf n p, saturation ({y} : Set X)) = univ := eq_univ_of_forall hall
    exact hnc (isCompact_univ_iff.mp (hEq ▸ hcomp_cov))
  choose nextOf hnextOf using hnext_ex
  have hne : Nonempty X := by
    by_contra h'
    rw [not_nonempty_iff] at h'
    exact hnc inferInstance
  let pref : ℕ → ℕ → X :=
    Nat.rec (motive := fun _ ↦ ℕ → X) (fun _ ↦ hne.some)
      fun n p k ↦ if k = n + 1 then nextOf n p else p k
  let x : ℕ → X := fun k ↦ pref k k
  have hpref : ∀ n k, k ≤ n → pref n k = x k := by
    intro n
    induction n with
    | zero =>
      intro k hk
      have hk0 : k = 0 := Nat.eq_zero_of_le_zero hk
      subst hk0
      rfl
    | succ n ih =>
      intro k hk
      rcases Nat.eq_or_lt_of_le hk with rfl | hlt
      · rfl
      · change (if k = n + 1 then nextOf n (pref n) else pref n k) = x k
        rw [ite_eq_right (Nat.ne_of_lt hlt)]
        exact ih k (Nat.lt_succ_iff.mp hlt)
  have hnot : ∀ n, x (n + 1) ∉ ⋃ y ∈ coverOf n (pref n), saturation ({y} : Set X) := by
    intro n
    change (if n + 1 = n + 1 then nextOf n (pref n) else pref n (n + 1)) ∉
      ⋃ y ∈ coverOf n (pref n), saturation ({y} : Set X)
    rw [ite_eq_left rfl]
    exact hnextOf n (pref n)
  let S : Set X := range x
  have hSc : IsCompact (closure S) := hω S (countable_range x)
  obtain ⟨G, hG⟩ := hSc.elim_finite_subcover
    (fun y : OpenUpper ↦ saturation ({y.val} : Set X))
    (fun y ↦ y.property)
    (fun z _ ↦ by
      obtain ⟨y, -, hopen, hz⟩ := BSpace.exists_open_saturation univ isOpen_univ z (mem_univ z)
      exact mem_iUnion.mpr ⟨⟨y, hopen⟩, hz⟩)
  classical
  let idx (g : OpenUpper) : ℕ :=
    if h : ∃ k : ℕ, x k ∈ saturation ({g.val} : Set X) then Classical.choose h else 0
  have hN_ex : ∀ t : Finset OpenUpper, ∃ N : ℕ, ∀ g ∈ t, idx g ≤ N := by
    intro t
    induction t using Finset.induction_on with
    | empty => exact ⟨0, by simp⟩
    | @insert a s _ ih =>
      obtain ⟨N, hN⟩ := ih
      exact ⟨max (idx a) N, fun g hg ↦
        (Finset.mem_insert.mp hg).elim (fun h ↦ by subst h; exact le_max_left _ _)
          (fun h ↦ (hN g h).trans (le_max_right _ _))⟩
  obtain ⟨N, hN⟩ := hN_ex G
  have hxN1 : x (N + 1) ∈ closure S := subset_closure ⟨N + 1, rfl⟩
  obtain ⟨g, hgG, hgx⟩ := mem_iUnion₂.mp (hG hxN1)
  have hex : ∃ k : ℕ, x k ∈ saturation ({g.val} : Set X) := ⟨N + 1, hgx⟩
  have hidx_eq : idx g = Classical.choose hex := dite_eq_left hex
  have hidx_mem : x (idx g) ∈ saturation ({g.val} : Set X) :=
    hidx_eq ▸ Classical.choose_spec hex
  have hg_spec : SpecLE g.val (x (idx g)) := by
    simpa only [saturation_singleton_eq, mem_ofPred_eq] using hidx_mem
  have hxidx_mem : x (idx g) ∈ pref N '' Iic N :=
    ⟨idx g, hN g hgG, hpref N (idx g) (hN g hgG)⟩
  have hg_cl : g.val ∈ closure (pref N '' Iic N) :=
    closure_mono (singleton_subset_iff.mpr hxidx_mem) hg_spec
  obtain ⟨f, hfF, hfg⟩ := mem_iUnion₂.mp (hcoverOf N (pref N) hg_cl)
  have hf_spec : SpecLE f g.val := by
    simpa only [saturation_singleton_eq, mem_ofPred_eq] using hfg
  have hgx_spec : SpecLE g.val (x (N + 1)) := by
    simpa only [saturation_singleton_eq, mem_ofPred_eq] using hgx
  have hfx_mem : x (N + 1) ∈ saturation ({f} : Set X) := by
    simpa only [saturation_singleton_eq, mem_ofPred_eq] using hf_spec.trans hgx_spec
  exact hnot N (mem_iUnion₂.mpr ⟨f, hfF, hfx_mem⟩)

end TopologyByExample

/-! ## Continuous self-maps and rigidity -/



@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

universe u

private theorem frechetUrysohnSpace_of_not_t1Space {X : Type u} [TopologicalSpace X]
    [h : CountableEndomorphisms X] (hnt : ¬ T1Space X) : FrechetUrysohnSpace X := by
  have hna : ∃ a : X, ¬ IsClosed ({a} : Set X) := by
    by_contra hall
    push Not at hall
    exact hnt ⟨hall⟩
  obtain ⟨a, ha⟩ := hna
  have hex : ∃ b : X, b ∈ closure ({a} : Set X) ∧ b ≠ a := by
    by_contra hno
    push Not at hno
    apply ha
    rw [← closure_eq_iff_isClosed]
    exact Subset.antisymm (fun b hb ↦ mem_singleton_iff.mpr (hno b hb)) subset_closure
  obtain ⟨b, hb, hba⟩ := hex
  have hmem : ∀ V : Set X, IsOpen V → b ∈ V → a ∈ V := fun V hVo hbV ↦ by
    obtain ⟨z, hzV, hza⟩ := mem_closure_iff.mp hb V hVo hbV
    exact mem_singleton_iff.mp hza ▸ hzV
  classical
  let f : {U : Set X // IsOpen U} → C(X, X) := fun U ↦
    ⟨fun x ↦ if x ∈ U.val then a else b, continuous_def.mpr fun V hVo ↦ by
      by_cases haV : a ∈ V <;> by_cases hbV : b ∈ V
      · have hpre : (fun x ↦ if x ∈ U.val then a else b) ⁻¹' V = univ :=
          eq_univ_of_forall fun x ↦ by
            change (if x ∈ U.val then a else b) ∈ V
            split_ifs <;> assumption
        rw [hpre]
        exact isOpen_univ
      · have hpre : (fun x ↦ if x ∈ U.val then a else b) ⁻¹' V = U.val := by
          ext x
          change (if x ∈ U.val then a else b) ∈ V ↔ x ∈ U.val
          by_cases hx : x ∈ U.val <;> simp [hx, haV, hbV]
        rw [hpre]
        exact U.property
      · exact absurd (hmem V hVo hbV) haV
      · have hpre : (fun x ↦ if x ∈ U.val then a else b) ⁻¹' V = ∅ :=
          eq_empty_of_forall_notMem fun x ↦ by
            change (if x ∈ U.val then a else b) ∉ V
            split_ifs <;> assumption
        rw [hpre]
        exact isOpen_empty⟩
  have hfinj : Function.Injective f := fun U W hUW ↦ Subtype.ext <| by
    ext x
    have hx : (if x ∈ U.val then a else b) = (if x ∈ W.val then a else b) :=
      DFunLike.congr_fun hUW x
    by_cases hU : x ∈ U.val <;> by_cases hW : x ∈ W.val
    · simp [hU, hW]
    · simp only [hU, hW, ↓reduceIte] at hx
      exact absurd hx.symm hba
    · simp only [hU, hW, ↓reduceIte] at hx
      exact absurd hx hba
    · simp [hU, hW]
  have : Countable C(X, X) := h.out
  have hcount : ({U : Set X | IsOpen U}).Countable :=
    Set.countable_coe_iff.mp hfinj.countable
  have hbasis : IsTopologicalBasis {U : Set X | IsOpen U} :=
    isTopologicalBasis_of_isOpen_of_nhds (fun _ hU ↦ hU)
      (fun _ U hx hUo ↦ ⟨U, hUo, hx, Subset.rfl⟩)
  have : SecondCountableTopology X := hbasis.secondCountableTopology hcount
  infer_instance

private theorem countable_subgroupClosure {G : Type u} [Group G] {S : Set G}
    (hS : S.Countable) : ((Subgroup.closure S : Subgroup G) : Set G).Countable := by
  let Sinv : Set G := {g : G | g⁻¹ ∈ S}
  let T : Set G := S ∪ Sinv
  have hSinv_sub : Sinv ⊆ (fun x : G ↦ x⁻¹) '' S := fun g hg ↦ ⟨g⁻¹, hg, inv_inv g⟩
  have hSinv : Sinv.Countable := (hS.image (fun x : G ↦ x⁻¹)).mono hSinv_sub
  have hT : T.Countable := hS.union hSinv
  have : Countable T := hT.to_subtype
  let ev : List T → G := fun l ↦ (l.map Subtype.val).prod
  have hmul_mem : ∀ {x y : G}, x ∈ range ev → y ∈ range ev → x * y ∈ range ev := by
    rintro _ _ ⟨l₁, rfl⟩ ⟨l₂, rfl⟩
    exact ⟨l₁ ++ l₂, by simp [ev]⟩
  have hinv_mem : ∀ {x : G}, x ∈ range ev → x⁻¹ ∈ range ev := by
    rintro _ ⟨l, rfl⟩
    induction l with
    | nil => exact ⟨[], by simp [ev]⟩
    | cons a l ih =>
      have ha_inv : a.val⁻¹ ∈ T := by
        rcases a.property with ha | ha
        · exact Or.inr (show (a.val⁻¹)⁻¹ ∈ S by rwa [inv_inv])
        · exact Or.inl ha
      have hprod : (ev (a :: l))⁻¹ = (ev l)⁻¹ * a.val⁻¹ := by
        simp [ev, mul_inv_rev]
      rw [hprod]
      exact hmul_mem ih ⟨[⟨a.val⁻¹, ha_inv⟩], by simp [ev]⟩
  have hsub : ((Subgroup.closure S : Subgroup G) : Set G) ⊆ range ev := fun _ hx ↦
    Subgroup.closure_induction
      (p := fun g _ ↦ g ∈ range ev)
      (fun s hs ↦ ⟨[⟨s, Or.inl hs⟩], by simp [ev]⟩)
      ⟨[], by simp [ev]⟩
      (fun _ _ _ _ hx hy ↦ hmul_mem hx hy)
      (fun _ _ hx ↦ hinv_mem hx)
      hx
  exact (Set.countable_range ev).mono hsub

private noncomputable def unitIntervalSqHomeomorph : unitInterval ≃ₜ unitInterval where
  toFun t := ⟨(t : ℝ) ^ 2, pow_nonneg t.property.1 2, pow_le_one₀ t.property.1 t.property.2⟩
  invFun t := ⟨√(t : ℝ), Real.sqrt_nonneg _, Real.sqrt_le_one.mpr t.property.2⟩
  left_inv t := Subtype.ext (Real.sqrt_sq t.property.1)
  right_inv t := Subtype.ext (Real.sq_sqrt t.property.1)
  continuous_toFun := Continuous.subtype_mk (continuous_subtypeVal.pow 2) _
  continuous_invFun := Continuous.subtype_mk (Real.continuous_sqrt.comp continuous_subtypeVal) _

private theorem continuous_extend_Icc {X : Type u} [TopologicalSpace X] [LinearOrder X]
    (hIic : ∀ z : X, IsClosed (Iic z)) (hIci : ∀ z : X, IsClosed (Ici z))
    {a b : X} (hab : a ≤ b) (φ : Icc a b → X) (ψ : X → X)
    (hφ : Continuous φ)
    (hout : ∀ z : X, z ∉ Icc a b → ψ z = z)
    (hin : ∀ (z : X) (hz : z ∈ Icc a b), ψ z = φ ⟨z, hz⟩)
    (ha : φ ⟨a, left_mem_Icc.mpr hab⟩ = a)
    (hb : φ ⟨b, right_mem_Icc.mpr hab⟩ = b) : Continuous ψ := by
  have hIcc : IsClosed (Icc a b) := (hIci a).inter (hIic b)
  refine continuous_iff_isClosed.mpr fun F hF ↦ ?_
  have h1 : ψ ⁻¹' F ∩ Iic a = F ∩ Iic a := by
    ext z
    constructor
    · rintro ⟨hzF, hz⟩
      refine ⟨?_, hz⟩
      rw [mem_preimage] at hzF
      rcases lt_or_eq_of_le hz with hlt | hz_eq
      · rwa [hout z fun hmem ↦ not_le_of_gt hlt hmem.1] at hzF
      · rw [hz_eq] at hzF ⊢
        rwa [hin a (left_mem_Icc.mpr hab), ha] at hzF
    · rintro ⟨hzF, hz⟩
      refine ⟨?_, hz⟩
      rw [mem_preimage]
      rcases lt_or_eq_of_le hz with hlt | hz_eq
      · rwa [hout z fun hmem ↦ not_le_of_gt hlt hmem.1]
      · rw [hz_eq] at hzF ⊢
        rwa [hin a (left_mem_Icc.mpr hab), ha]
  have h2 : ψ ⁻¹' F ∩ Ici b = F ∩ Ici b := by
    ext z
    constructor
    · rintro ⟨hzF, hz⟩
      refine ⟨?_, hz⟩
      rw [mem_preimage] at hzF
      rcases lt_or_eq_of_le hz with hlt | hz_eq
      · rwa [hout z fun hmem ↦ not_le_of_gt hlt hmem.2] at hzF
      · rw [← hz_eq] at hzF ⊢
        rwa [hin b (right_mem_Icc.mpr hab), hb] at hzF
    · rintro ⟨hzF, hz⟩
      refine ⟨?_, hz⟩
      rw [mem_preimage]
      rcases lt_or_eq_of_le hz with hlt | hz_eq
      · rwa [hout z fun hmem ↦ not_le_of_gt hlt hmem.2]
      · rw [← hz_eq] at hzF ⊢
        rwa [hin b (right_mem_Icc.mpr hab), hb]
  have h3 : ψ ⁻¹' F ∩ Icc a b = Subtype.val '' (φ ⁻¹' F) := by
    ext z
    constructor
    · rintro ⟨hzF, hz⟩
      exact ⟨⟨z, hz⟩, by rwa [mem_preimage, ← hin z hz], rfl⟩
    · rintro ⟨⟨z, hz⟩, hzF, rfl⟩
      exact ⟨by rwa [mem_preimage, hin z hz], hz⟩
  have hcov : ψ ⁻¹' F =
      (ψ ⁻¹' F ∩ Iic a) ∪ (ψ ⁻¹' F ∩ Icc a b) ∪ (ψ ⁻¹' F ∩ Ici b) := by
    ext z
    constructor
    · intro hzF
      rcases le_total z a with hza | haz
      · exact Or.inl (Or.inl ⟨hzF, hza⟩)
      · rcases le_total z b with hzb | hbz
        · exact Or.inl (Or.inr ⟨hzF, haz, hzb⟩)
        · exact Or.inr ⟨hzF, hbz⟩
    · rintro ((⟨hzF, _⟩ | ⟨hzF, _⟩) | ⟨hzF, _⟩) <;> exact hzF
  rw [hcov, h1, h2, h3]
  exact ((hF.inter (hIic a)).union (hIcc.isClosedMap_subtypeVal _ (hF.preimage hφ))).union
    (hF.inter (hIci b))

private theorem exists_homeomorph_ne_refl_of_closed_rays {X : Type u} [TopologicalSpace X]
    [LinearOrder X] [T2Space X] (hIic : ∀ z : X, IsClosed (Iic z))
    (hIci : ∀ z : X, IsClosed (Ici z)) {g : unitInterval → X}
    (hg_cont : Continuous g) (hg_inj : Function.Injective g)
    (hg01 : g 0 < g 1) (hrange : range g = Icc (g 0) (g 1)) :
    ∃ h : X ≃ₜ X, h ≠ Homeomorph.refl X := by
  let eEquiv : unitInterval ≃ Icc (g 0) (g 1) :=
    Equiv.ofBijective (fun t ↦ ⟨g t, hrange ▸ mem_range_self t⟩)
      ⟨fun _ _ h ↦ hg_inj (congrArg Subtype.val h), fun ⟨z, hz⟩ ↦ by
        obtain ⟨t, ht⟩ := hrange.symm ▸ hz
        exact ⟨t, Subtype.ext ht⟩⟩
  let e : unitInterval ≃ₜ Icc (g 0) (g 1) :=
    Continuous.homeoOfEquivCompactToT2 (f := eEquiv) (hg_cont.subtype_mk _)
  have he_zero : e.symm ⟨g 0, left_mem_Icc.mpr hg01.le⟩ = 0 := e.symm_apply_eq.mpr rfl
  have he_one : e.symm ⟨g 1, right_mem_Icc.mpr hg01.le⟩ = 1 := e.symm_apply_eq.mpr rfl
  classical
  let fwd : X → X := fun z ↦
    if hz : z ∈ Icc (g 0) (g 1) then
      (e (unitIntervalSqHomeomorph (e.symm ⟨z, hz⟩))).val
    else z
  let bwd : X → X := fun z ↦
    if hz : z ∈ Icc (g 0) (g 1) then
      (e (unitIntervalSqHomeomorph.symm (e.symm ⟨z, hz⟩))).val
    else z
  have hleft : Function.LeftInverse bwd fwd := fun z ↦ by
    by_cases hz : z ∈ Icc (g 0) (g 1)
    · have hmem : fwd z ∈ Icc (g 0) (g 1) := by
        change (if h : z ∈ Icc (g 0) (g 1) then
          (e (unitIntervalSqHomeomorph (e.symm ⟨z, h⟩))).val else z) ∈ Icc (g 0) (g 1)
        rw [dite_eq_left hz]
        exact (e (unitIntervalSqHomeomorph (e.symm ⟨z, hz⟩))).property
      change (if h : fwd z ∈ Icc (g 0) (g 1) then
        (e (unitIntervalSqHomeomorph.symm (e.symm ⟨fwd z, h⟩))).val else fwd z) = z
      rw [dite_eq_left hmem]
      have hsub : (⟨fwd z, hmem⟩ : Icc (g 0) (g 1)) =
          e (unitIntervalSqHomeomorph (e.symm ⟨z, hz⟩)) := Subtype.ext (dite_eq_left hz)
      rw [hsub, e.symm_apply_apply, unitIntervalSqHomeomorph.symm_apply_apply, e.apply_symm_apply]
    · simp only [fwd, bwd, dite_eq_right hz]
  have hright : Function.RightInverse bwd fwd := fun z ↦ by
    by_cases hz : z ∈ Icc (g 0) (g 1)
    · have hmem : bwd z ∈ Icc (g 0) (g 1) := by
        change (if h : z ∈ Icc (g 0) (g 1) then
          (e (unitIntervalSqHomeomorph.symm (e.symm ⟨z, h⟩))).val else z) ∈ Icc (g 0) (g 1)
        rw [dite_eq_left hz]
        exact (e (unitIntervalSqHomeomorph.symm (e.symm ⟨z, hz⟩))).property
      change (if h : bwd z ∈ Icc (g 0) (g 1) then
        (e (unitIntervalSqHomeomorph (e.symm ⟨bwd z, h⟩))).val else bwd z) = z
      rw [dite_eq_left hmem]
      have hsub : (⟨bwd z, hmem⟩ : Icc (g 0) (g 1)) =
          e (unitIntervalSqHomeomorph.symm (e.symm ⟨z, hz⟩)) := Subtype.ext (dite_eq_left hz)
      rw [hsub, e.symm_apply_apply, unitIntervalSqHomeomorph.apply_symm_apply, e.apply_symm_apply]
    · simp only [fwd, bwd, dite_eq_right hz]
  have hcont_fwd : Continuous fwd :=
    continuous_extend_Icc hIic hIci hg01.le
      (fun y ↦ (e (unitIntervalSqHomeomorph (e.symm y))).val) fwd
      (continuous_subtypeVal.comp
        (e.continuous.comp (unitIntervalSqHomeomorph.continuous.comp e.symm.continuous)))
      (fun z hz ↦ dite_eq_right hz) (fun z hz ↦ dite_eq_left hz)
      (by
        rw [he_zero]
        have hsq0 : unitIntervalSqHomeomorph 0 = 0 :=
          Subtype.ext (by change ((0 : unitInterval) : ℝ) ^ 2 = 0; norm_num)
        rw [hsq0]
        rfl)
      (by
        rw [he_one]
        have hsq1 : unitIntervalSqHomeomorph 1 = 1 :=
          Subtype.ext (by change ((1 : unitInterval) : ℝ) ^ 2 = 1; norm_num)
        rw [hsq1]
        rfl)
  have hcont_bwd : Continuous bwd :=
    continuous_extend_Icc hIic hIci hg01.le
      (fun y ↦ (e (unitIntervalSqHomeomorph.symm (e.symm y))).val) bwd
      (continuous_subtypeVal.comp
        (e.continuous.comp (unitIntervalSqHomeomorph.symm.continuous.comp e.symm.continuous)))
      (fun z hz ↦ dite_eq_right hz) (fun z hz ↦ dite_eq_left hz)
      (by
        rw [he_zero]
        have hrt0 : unitIntervalSqHomeomorph.symm 0 = 0 := Subtype.ext Real.sqrt_zero
        rw [hrt0]
        rfl)
      (by
        rw [he_one]
        have hrt1 : unitIntervalSqHomeomorph.symm 1 = 1 := Subtype.ext Real.sqrt_one
        rw [hrt1]
        rfl)
  let h : X ≃ₜ X :=
    { toFun := fwd
      invFun := bwd
      left_inv := hleft
      right_inv := hright
      continuous_toFun := hcont_fwd
      continuous_invFun := hcont_bwd }
  refine ⟨h, fun h_id ↦ ?_⟩
  let m : unitInterval := ⟨1 / 2, by norm_num, by norm_num⟩
  have hm_mem : g m ∈ Icc (g 0) (g 1) := hrange ▸ mem_range_self m
  have h1 : h (g m) = g m := by rw [h_id]; rfl
  have h2 : h (g m) = g (unitIntervalSqHomeomorph m) := by
    change fwd (g m) = _
    rw [show fwd (g m) = (e (unitIntervalSqHomeomorph (e.symm ⟨g m, hm_mem⟩))).val from
      dite_eq_left hm_mem]
    have hsm : e.symm ⟨g m, hm_mem⟩ = m := e.symm_apply_eq.mpr rfl
    rw [hsm]
    rfl
  have h3 : unitIntervalSqHomeomorph m = m := hg_inj (h2.symm.trans h1)
  have h4 : ((1 : ℝ) / 2) ^ 2 = 1 / 2 := congrArg Subtype.val h3
  norm_num at h4

theorem asphericalSpace_of_countableEndomorphisms_of_not_frechetUrysohn
    {X : Type u} [TopologicalSpace X] [CountableEndomorphisms X]
    (h : ¬ FrechetUrysohnSpace X) : AsphericalSpace X := by
  have : Countable X := countable_of_countableEndomorphisms
  have : T1Space X := by
    by_contra hnt
    exact h (frechetUrysohnSpace_of_not_t1Space hnt)
  have : TotallyPathDisconnectedSpace X := TotallyPathDisconnectedSpace.of_countable
  exact TotallyPathDisconnectedSpace.asphericalSpace

theorem countable_of_locallyCountable_of_uniquelyHomogeneous
    {X : Type u} [TopologicalSpace X] [LocallyCountableSpace X]
    [UniquelyHomogeneousSpace X] : Countable X := by
  rcases isEmpty_or_nonempty X with _ | hne
  · infer_instance
  obtain ⟨e⟩ := hne
  by_cases hconn : PreconnectedSpace X
  · obtain ⟨s, hs_nhds, hs_count⟩ := LocallyCountableSpace.out e
    let U : Set X := interior s
    have hUo : IsOpen U := isOpen_interior
    have heU : e ∈ U := mem_interior_iff_mem_nhds.mpr hs_nhds
    have hUc : U.Countable := hs_count.mono interior_subset
    let S : Set (X ≃ₜ X) := {g | g e ∈ U}
    have hev_inj : Function.Injective (fun g : X ≃ₜ X ↦ g e) := fun _ g hfg ↦
      (UniquelyHomogeneousSpace.out e (g e)).unique hfg rfl
    have : Countable U := hUc.to_subtype
    have hS_inj : Function.Injective (fun g : S ↦ (⟨g.val e, g.property⟩ : U)) :=
      fun _ _ hfg ↦ Subtype.ext (hev_inj (congrArg Subtype.val hfg))
    have hSc : S.Countable := Set.countable_coe_iff.mp hS_inj.countable
    let H : Subgroup (X ≃ₜ X) := Subgroup.closure S
    have hHc : (H : Set (X ≃ₜ X)).Countable := countable_subgroupClosure hSc
    let O : Set X := {x | ∃ h ∈ H, h e = x}
    have hO_eq : O = ⋃ h ∈ H, h '' U := by
      ext x
      constructor
      · rintro ⟨h, hh, rfl⟩
        exact mem_biUnion hh ⟨e, heU, rfl⟩
      · intro hx
        obtain ⟨h, hh, hxu⟩ := mem_iUnion₂.mp hx
        obtain ⟨u, hu, rfl⟩ := hxu
        obtain ⟨s₀, hs₀, -⟩ := UniquelyHomogeneousSpace.out e u
        have hs₀S : s₀ ∈ S := by
          change s₀ e ∈ U
          rw [hs₀]
          exact hu
        refine ⟨h * s₀, H.mul_mem hh (Subgroup.subset_closure hs₀S), ?_⟩
        rw [Homeomorph.mul_apply, hs₀]
    have hOo : IsOpen O := by
      rw [hO_eq]
      exact isOpen_biUnion fun h _ ↦ h.isOpenMap U hUo
    have hO_ne : O.Nonempty := ⟨e, 1, H.one_mem, rfl⟩
    have hO_compl : IsOpen Oᶜ := by
      have heq : Oᶜ = ⋃ (g : X ≃ₜ X) (_ : g ∉ H), g '' O := by
        ext x
        constructor
        · intro hx
          obtain ⟨g, hg, -⟩ := UniquelyHomogeneousSpace.out e x
          have hgH : g ∉ H := fun hgH ↦ hx ⟨g, hgH, hg⟩
          exact mem_iUnion₂.mpr ⟨g, hgH, e, ⟨1, H.one_mem, rfl⟩, hg⟩
        · intro hx hmem
          obtain ⟨g, hgH, hxo⟩ := mem_iUnion₂.mp hx
          obtain ⟨y, ⟨h₁, hh₁, rfl⟩, rfl⟩ := hxo
          obtain ⟨h₂, hh₂, heq'⟩ := hmem
          have hfix : (h₂⁻¹ * (g * h₁)) e = e := by
            rw [Homeomorph.mul_apply, Homeomorph.inv_apply, Homeomorph.mul_apply, ← heq',
              Homeomorph.symm_apply_apply]
          have hone : h₂⁻¹ * (g * h₁) = 1 :=
            (UniquelyHomogeneousSpace.out e e).unique hfix rfl
          have hg_eq : g = h₂ * h₁⁻¹ :=
            eq_mul_inv_of_mul_eq (inv_mul_eq_one.mp hone).symm
          exact hgH (hg_eq ▸ H.mul_mem hh₂ (H.inv_mem hh₁))
      rw [heq]
      exact isOpen_iUnion fun g ↦ isOpen_iUnion fun _ ↦ g.isOpenMap O hOo
    have hO_univ : O = univ := IsClopen.eq_univ ⟨isOpen_compl_iff.mp hO_compl, hOo⟩ hO_ne
    have hO_sub : O = (fun h : X ≃ₜ X ↦ h e) '' (H : Set (X ≃ₜ X)) := by
      ext x
      rfl
    rw [← Set.countable_univ_iff, ← hO_univ, hO_sub]
    exact hHc.image _
  · have : DiscreteTopology X := HomeoGroups.uniquelyHomogeneous_disconnected_discrete hconn
    have : Finite X := HomeoGroups.discrete_uniquelyHomogeneous_finite
    infer_instance

theorem radial_of_countableEndomorphisms_of_weaklyLocallyContractible
    {X : Type u} [TopologicalSpace X] [CountableEndomorphisms X]
    (hW : LocalHomotopy.WeakLocalContractible X) : RadialSpace X := by
  have : Countable X := countable_of_countableEndomorphisms
  by_cases hT1 : T1Space X
  · have : TotallyPathDisconnectedSpace X := TotallyPathDisconnectedSpace.of_countable
    have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr fun x ↦ by
      obtain ⟨s, hs_nhds, hs_contr⟩ := hW x
      have : ContractibleSpace s := hs_contr
      have : PathConnectedSpace s := inferInstance
      have hx : x ∈ s := mem_of_mem_nhds hs_nhds
      obtain ⟨t, hts, hto, hxt⟩ := mem_nhds_iff.mp hs_nhds
      have hteq : t = {x} := Subset.antisymm (fun y hy ↦ by
        have hj : Joined (⟨x, hx⟩ : s) ⟨y, hts hy⟩ := PathConnectedSpace.joined _ _
        exact mem_singleton_iff.mpr (TotallyPathDisconnectedSpace.eq_of_joined y x
          (hj.map continuous_subtypeVal).symm))
        (singleton_subset_iff.mpr hxt)
      exact hteq ▸ hto
    exact CompactHausdorff.frechetUrysohn_radial
  · have : FrechetUrysohnSpace X := frechetUrysohnSpace_of_not_t1Space hT1
    exact CompactHausdorff.frechetUrysohn_radial

theorem totallyPathDisconnected_of_goSpace_of_rigid
    {X : Type u} [TopologicalSpace X] [hgo : GeneralizedOrderedSpace X] [RigidSpace X] :
    TotallyPathDisconnectedSpace X := by
  by_contra hn
  obtain ⟨o, ho⟩ := hgo.out
  let : LinearOrder X := o
  have hIio : ∀ z : X, IsOpen (Iio z) := fun z ↦
    isOpen_iff_mem_nhds.mpr fun x hx ↦ by
      obtain ⟨V, hV, hc, hsub⟩ := ho x {z}ᶜ (isOpen_compl_singleton.mem_nhds (ne_of_lt hx))
      refine Filter.mem_of_superset hV fun y hy ↦
        lt_of_not_ge fun hzy ↦
          hsub (hc.out (mem_of_mem_nhds hV) hy ⟨hx.le, hzy⟩) (mem_singleton z)
  have hIoi : ∀ z : X, IsOpen (Ioi z) := fun z ↦
    isOpen_iff_mem_nhds.mpr fun x hx ↦ by
      obtain ⟨V, hV, hc, hsub⟩ := ho x {z}ᶜ (isOpen_compl_singleton.mem_nhds (ne_of_gt hx))
      refine Filter.mem_of_superset hV fun y hy ↦
        lt_of_not_ge fun hyz ↦
          hsub (hc.out hy (mem_of_mem_nhds hV) ⟨hyz, hx.le⟩) (mem_singleton z)
  have hIic : ∀ z : X, IsClosed (Iic z) := fun z ↦ by
    rw [← isOpen_compl_iff, compl_Iic]
    exact hIoi z
  have hIci : ∀ z : X, IsClosed (Ici z) := fun z ↦ by
    rw [← isOpen_compl_iff, compl_Ici]
    exact hIio z
  have : T2Space X := ⟨fun a b hab ↦ by
    rcases lt_or_gt_of_ne hab with hlt | hgt
    · by_cases hmid : ∃ c : X, a < c ∧ c < b
      · obtain ⟨c, hac, hcb⟩ := hmid
        exact ⟨Iio c, Ioi c, hIio c, hIoi c, hac, hcb,
          disjoint_left.mpr fun _ hx1 hx2 ↦ lt_asymm hx1 hx2⟩
      · push Not at hmid
        exact ⟨Iio b, Ioi a, hIio b, hIoi a, hlt, hlt,
          disjoint_left.mpr fun x hx1 hx2 ↦ not_lt.mpr (hmid x hx2) hx1⟩
    · by_cases hmid : ∃ c : X, b < c ∧ c < a
      · obtain ⟨c, hbc, hca⟩ := hmid
        exact ⟨Ioi c, Iio c, hIoi c, hIio c, hca, hbc,
          disjoint_left.mpr fun _ hx1 hx2 ↦ lt_asymm hx2 hx1⟩
      · push Not at hmid
        exact ⟨Ioi b, Iio a, hIoi b, hIio a, hgt, hgt,
          disjoint_left.mpr fun x hx1 hx2 ↦ not_lt.mpr (hmid x hx1) hx2⟩⟩
  obtain ⟨f, hf⟩ := MapConsequences.closedArc hn
  have hne01 : f 0 ≠ f 1 := hf.injective.ne fun h ↦
    (by norm_num : (0 : ℝ) ≠ 1) (congrArg Subtype.val h)
  have hex_g : ∃ g : unitInterval → X, Continuous g ∧ Function.Injective g ∧ g 0 < g 1 := by
    rcases lt_or_gt_of_ne hne01 with h01 | h10
    · exact ⟨f, hf.continuous, hf.injective, h01⟩
    · refine ⟨f ∘ unitInterval.symm, hf.continuous.comp unitInterval.continuous_symm,
        hf.injective.comp unitInterval.symm_bijective.injective, ?_⟩
      change f (unitInterval.symm 0) < f (unitInterval.symm 1)
      rw [unitInterval.symm_zero, unitInterval.symm_one]
      exact h10
  obtain ⟨g, hg_cont, hg_inj, hg01⟩ := hex_g
  have hivt : ∀ {a b : unitInterval} {z : X},
      a ≤ b → g a ≤ z → z ≤ g b → ∃ u ∈ Icc a b, g u = z := by
    intro a b z hab haz hzb
    by_contra hno
    push Not at hno
    have hconn : IsPreconnected (g '' Icc a b) :=
      isPreconnected_Icc.image g hg_cont.continuousOn
    have hsub : g '' Icc a b ⊆ Iio z ∪ Ioi z := by
      rintro _ ⟨u, hu, rfl⟩
      exact lt_or_gt_of_ne (hno u hu)
    have ha_lt : g a < z := lt_of_le_of_ne haz (hno a (left_mem_Icc.mpr hab))
    have hb_gt : z < g b := lt_of_le_of_ne hzb (hno b (right_mem_Icc.mpr hab)).symm
    obtain ⟨_, -, hw1, hw2⟩ := hconn (Iio z) (Ioi z) (hIio z) (hIoi z) hsub
      ⟨g a, ⟨a, left_mem_Icc.mpr hab, rfl⟩, ha_lt⟩
      ⟨g b, ⟨b, right_mem_Icc.mpr hab, rfl⟩, hb_gt⟩
    exact lt_asymm hw1 hw2
  have hg_pos : ∀ a : unitInterval, 0 < a → g 0 < g a := fun a ha ↦ by
    rcases lt_or_gt_of_ne (hg_inj.ne ha.ne') with hlt | hgt
    · obtain ⟨u, hu, hgu⟩ := hivt unitInterval.le_one' hlt.le hg01.le
      exact absurd (hg_inj hgu ▸ hu.1) (not_le_of_gt ha)
    · exact hgt
  have hg_mono : StrictMono g := fun a b hab ↦ by
    by_cases ha0 : a = 0
    · subst ha0
      exact hg_pos b hab
    · have ha_pos : 0 < a := lt_of_le_of_ne unitInterval.nonneg' (Ne.symm ha0)
      have h0b : g 0 < g b := hg_pos b (ha_pos.trans hab)
      rcases lt_or_gt_of_ne (hg_inj.ne hab.ne) with hlt | hgt
      · exact hlt
      · obtain ⟨u, hu, hgu⟩ := hivt unitInterval.nonneg' h0b.le hgt.le
        exact absurd (hg_inj hgu ▸ hu.2) (not_le_of_gt hab)
  have hrange : range g = Icc (g 0) (g 1) := by
    refine Subset.antisymm ?_ fun z hz ↦ ?_
    · rintro _ ⟨t, rfl⟩
      exact ⟨hg_mono.monotone unitInterval.nonneg', hg_mono.monotone unitInterval.le_one'⟩
    · obtain ⟨u, -, rfl⟩ := hivt unitInterval.nonneg' hz.1 hz.2
      exact mem_range_self u
  obtain ⟨h, hh⟩ :=
    exists_homeomorph_ne_refl_of_closed_rays hIic hIci hg_cont hg_inj hg01 hrange
  exact hh (RigidSpace.out h)

end TopologyByExample

/-! ## Homeomorphism groups and quasicomponents -/



@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u

section SLHAbelian

variable {X : Type u} [TopologicalSpace X]

private theorem isOpen_inseparable_class [AbelianHomeomorphismGroup X]
    [StronglyLocallyHomogeneousSpace X] (x : X) : IsOpen {y : X | Inseparable x y} := by
  by_contra hnot
  have hex : ∀ U : Set X, IsOpen U → x ∈ U → ∃ y ∈ U, ¬ Inseparable x y := by
    intro U hUo hxU
    by_contra h
    push Not at h
    have heq : {y : X | Inseparable x y} = U := by
      ext y
      exact ⟨fun hy ↦ (hy.mem_open_iff hUo).1 hxU, fun hy ↦ h y hy⟩
    exact hnot (heq.symm ▸ hUo)
  obtain ⟨U, hUo, hxU, _, hU⟩ :=
    StronglyLocallyHomogeneousSpace.out x univ isOpen_univ trivial
  obtain ⟨y, hyU, hxy⟩ := hex U hUo hxU
  have hsep : ∃ W : Set X, IsOpen W ∧ ¬ (x ∈ W ↔ y ∈ W) := by
    by_contra h
    push Not at h
    exact hxy (inseparable_iff_forall_isOpen.2 h)
  obtain ⟨W, hWo, hWxy⟩ := hsep
  by_cases hxW : x ∈ W
  · have hyW : y ∉ W := fun h ↦ hWxy ⟨fun _ ↦ h, fun _ ↦ hxW⟩
    obtain ⟨V, hVo, hxV, hVW, hV⟩ :=
      StronglyLocallyHomogeneousSpace.out x (U ∩ W) (hUo.inter hWo) ⟨hxU, hxW⟩
    obtain ⟨z, hzV, hxz⟩ := hex V hVo hxV
    have hyV : y ∉ V := fun h ↦ hyW (hVW h).2
    obtain ⟨f, hfx, hffix⟩ := hV x hxV z hzV
    obtain ⟨g, hgx, _⟩ := hU x hxU y hyU
    have hcomm := congrArg (fun k : X ≃ₜ X ↦ k x) (AbelianHomeomorphismGroup.out f g)
    change g (f x) = f (g x) at hcomm
    rw [hfx, hgx, hffix y hyV, ← hgx] at hcomm
    exact hxz (Inseparable.of_eq (g.injective hcomm).symm)
  · have hyW : y ∈ W := by
      by_contra h
      exact hWxy ⟨fun hx ↦ (hxW hx).elim, fun hy ↦ (h hy).elim⟩
    obtain ⟨g, hgx, _⟩ := hU x hxU y hyU
    obtain ⟨V, hVo, hyV, hVW, hV⟩ :=
      StronglyLocallyHomogeneousSpace.out y (U ∩ W) (hUo.inter hWo) ⟨hyU, hyW⟩
    have hxV : x ∉ V := fun h ↦ hxW (hVW h).2
    have hnoty : ¬ IsOpen {w : X | Inseparable y w} := by
      intro hopeny
      have heq : {w : X | Inseparable x w} = g ⁻¹' {w : X | Inseparable y w} := by
        ext w
        change Inseparable x w ↔ Inseparable y (g w)
        rw [← hgx]
        exact g.isInducing.inseparable_iff.symm
      exact hnot (heq.symm ▸ hopeny.preimage g.continuous)
    have hex_y : ∃ z ∈ V, ¬ Inseparable y z := by
      by_contra h
      push Not at h
      have heq : {w : X | Inseparable y w} = V := by
        ext w
        exact ⟨fun hw ↦ (hw.mem_open_iff hVo).1 hyV, fun hw ↦ h w hw⟩
      exact hnoty (heq.symm ▸ hVo)
    obtain ⟨z, hzV, hyz⟩ := hex_y
    obtain ⟨f, hfy, hffix⟩ := hV y hyV z hzV
    have hcomm := congrArg (fun k : X ≃ₜ X ↦ k x) (AbelianHomeomorphismGroup.out g f)
    change f (g x) = g (f x) at hcomm
    rw [hgx, hfy, hffix x hxV, hgx] at hcomm
    exact hyz (Inseparable.of_eq hcomm.symm)

private theorem subsingleton_homotopyGroup_of_discrete {Y : Type*} [TopologicalSpace Y]
    [DiscreteTopology Y] (y : Y) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n Y y) := by
  have hconst (p : GenLoop (Fin n) Y y) (t : Fin n → unitInterval) : p t = y := by
    let t₀ : Fin n → unitInterval := 0
    have ht₀ : t₀ ∈ Cube.boundary (Fin n) := ⟨⟨0, hn⟩, Or.inl rfl⟩
    exact (IsPreconnected.constant isPreconnected_univ p.val.continuous.continuousOn
      (mem_univ t) (mem_univ t₀)).trans (p.property t₀ ht₀)
  refine ⟨fun a b ↦ ?_⟩
  induction a using Quotient.inductionOn with | h p => ?_
  induction b using Quotient.inductionOn with | h q => ?_
  exact congrArg (fun r ↦ (⟦r⟧ : HomotopyGroup.Pi n Y y))
    (GenLoop.ext p q fun t ↦ (hconst p t).trans (hconst q t).symm)

theorem trivialFirstHomologySpace_of_abelianHomeo_of_stronglyLocallyHomogeneous
    {X : Type u} [TopologicalSpace X]
    [AbelianHomeomorphismGroup X] [StronglyLocallyHomogeneousSpace X] :
    TrivialFirstHomologySpace X := by
  have : DiscreteTopology (SeparationQuotient X) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro q
    obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk q
    have himg : SeparationQuotient.mk '' {y : X | Inseparable x y} =
        ({SeparationQuotient.mk x} : Set (SeparationQuotient X)) := by
      ext r
      constructor
      · rintro ⟨y, hy, rfl⟩
        exact SeparationQuotient.mk_eq_mk.2 hy.symm
      · rintro rfl
        exact ⟨x, Inseparable.refl x, rfl⟩
    rw [← himg]
    exact SeparationQuotient.isOpenMap_mk _ (isOpen_inseparable_class x)
  have hpi : ∀ (x : X) (n : ℕ), 0 < n → Subsingleton (HomotopyGroup.Pi n X x) := by
    intro x n hn
    have : Subsingleton (HomotopyGroup.Pi n (SeparationQuotient X) (SeparationQuotient.mk x)) :=
      subsingleton_homotopyGroup_of_discrete (SeparationQuotient.mk x) n hn
    exact (homotopyGroupSeparationQuotientEquiv n x).injective.subsingleton
  exact ⟨ComponentHomology.vanishing hpi ℤ 0⟩

end SLHAbelian

section ExtremallyDisconnectedPseudoradial

private theorem splitCofinal {I L : Type*} [LinearOrder I] [Nonempty I] (f : I → L)
    (avoid : ∀ i, ∀ᶠ j in atTop, f j ≠ f i) :
    ∃ A : Set L, (∀ k, ∃ i ≥ k, f i ∈ A) ∧ ∀ k, ∃ i ≥ k, f i ∉ A := by
  classical
  choose b hb using fun i ↦ eventually_atTop.1 (avoid i)
  have lt (i : I) : i < b i := lt_of_not_ge fun h ↦ hb i i h rfl
  let J := fun i ↦ Icc i (b (b i))
  have ends (i : I) : b (b i) ∈ J i := ⟨((lt i).trans (lt _)).le, le_rfl⟩
  have starts (i : I) : i ∈ J i := ⟨le_rfl, ((lt i).trans (lt _)).le⟩
  obtain ⟨M, hM, hd, hm⟩ := exists_maximal_disjoint_subfamily (range J)
  have far (k : I) : ∃ i, J i ∈ M ∧ k ≤ b (b i) := by
    by_contra! h
    have hk : J k ∈ M := hm _ (mem_range_self _) fun V hv ↦ by
      obtain ⟨i, rfl⟩ := hM hv
      exact disjoint_left.2 fun j hj hj' ↦ (h i hv).not_ge (hj.1.trans hj'.2)
    exact (h k hk).not_ge (starts k).2
  have later (k : I) : ∃ i ≥ k, J i ∈ M := by
    obtain ⟨i, hi, hki⟩ := far k
    obtain ⟨j, hj, hij⟩ := far (b (b (b i)))
    have hlt := (lt _).trans_le hij
    have hn : J i ≠ J j := fun e ↦ hlt.not_ge
      (show b (b j) ∈ J i from e.symm ▸ ends j).2
    have h : b (b i) < j := lt_of_not_ge fun h ↦
      disjoint_left.1 (hd hi hj hn) (ends i) ⟨h, hlt.le⟩
    exact ⟨j, hki.trans h.le, hj⟩
  refine ⟨f '' {i | J i ∈ M}, fun k ↦ ?_, fun k ↦ ?_⟩
  · obtain ⟨i, hi, hm'⟩ := later k
    exact ⟨i, hi, i, hm', rfl⟩
  · obtain ⟨i, hi, hm'⟩ := later k
    refine ⟨b i, hi.trans (lt i).le, ?_⟩
    rintro ⟨j, hj, he⟩
    change J j ∈ M at hj
    rcases le_total (b (b i)) j with h | h
    · exact hb (b i) j h he
    have hji : j ≤ i := by
      by_contra! h'
      have hn : J i ≠ J j := fun e ↦ h'.not_ge
        (show i ∈ J j from e ▸ starts i).1
      exact disjoint_left.1 (hd hm' hj hn) ⟨h'.le, h⟩ (starts j)
    rcases hji.eq_or_lt with e | h'
    · subst j
      exact hb i (b i) le_rfl he.symm
    have hn : J i ≠ J j := fun e ↦ h'.not_ge
      (show j ∈ J i from e.symm ▸ starts j).1
    have hlt : b (b j) < i := lt_of_not_ge fun hle ↦
      disjoint_left.1 (hd hm' hj hn) (starts i) ⟨hji, hle⟩
    exact hb j (b i) ((lt (b j)).trans (hlt.trans (lt i))).le he.symm

theorem connectedQuasicomponents_of_extremallyDisconnected_of_pseudoradial
    {X : Type u} [TopologicalSpace X]
    [ExtremallyDisconnected X] [RadialMore.Pseudo X] :
    ConnectedQuasicomponents X := by
  refine ⟨fun x₀ y hy ↦ ?_⟩
  let Q : Set X := {z | ∀ K : Set X, IsClopen K → x₀ ∈ K → z ∈ K}
  suffices hyQ : y ∉ Q by
    by_contra h
    push Not at h
    exact hyQ fun K hKc hx₀K ↦ h K hKc hx₀K
  let F : Set (Set X) := {D : Set X | IsClopen D ∧ Disjoint D Q}
  obtain ⟨M, hM, hd, hm⟩ := exists_maximal_disjoint_subfamily F
  let M₀ := ⋃₀ M
  have hM₀_open : IsOpen M₀ := isOpen_sUnion fun D hD ↦ (hM hD).1.2
  have hM₀_closed : IsClosed M₀ := by
    apply RadialMore.Pseudo.out
    intro S _ _ _ hSM z ht
    by_contra hz
    choose f hf hfin using fun i : S ↦ mem_sUnion.1 (hSM i.property)
    have avoid (i : S) : ∀ᶠ j in atTop, f j ≠ f i := by
      have hzfi : z ∉ f i := fun h ↦ hz (mem_sUnion_of_mem h (hf i))
      filter_upwards [ht ((hM (hf i)).1.1.isOpen_compl.mem_nhds hzfi)] with j hj
      exact fun e ↦ hj (e ▸ hfin j)
    obtain ⟨A, ha, hb⟩ := splitCofinal f avoid
    let V := ⋃₀ (M ∩ A)
    have hVopen : IsOpen V := isOpen_sUnion fun U hU ↦ (hM hU.1).1.2
    have hzV : z ∈ closure V := by
      rw [mem_closure_iff]
      intro U hUo hzU
      obtain ⟨k, hk⟩ := eventually_atTop.1 (ht (hUo.mem_nhds hzU))
      obtain ⟨i, hi, hia⟩ := ha k
      exact ⟨i.val, hk i hi, mem_sUnion_of_mem (hfin i) ⟨hf i, hia⟩⟩
    obtain ⟨k, hk⟩ :=
      eventually_atTop.1 (ht ((ExtremallyDisconnected.open_closure V hVopen).mem_nhds hzV))
    obtain ⟨i, hi, hia⟩ := hb k
    obtain ⟨w, hwfi, hwV⟩ := mem_closure_iff.1 (hk i hi) (f i) (hM (hf i)).1.2 (hfin i)
    obtain ⟨U, hU, hwU⟩ := mem_sUnion.1 hwV
    exact disjoint_left.1 (hd (hf i) hU.1 fun e ↦ hia (e.symm ▸ hU.2)) hwfi hwU
  have hM₀_clopen : IsClopen M₀ := ⟨hM₀_closed, hM₀_open⟩
  have hQ_eq : Q = M₀ᶜ := by
    ext w
    constructor
    · intro hwQ hwM₀
      obtain ⟨D, hDM, hwD⟩ := mem_sUnion.1 hwM₀
      exact disjoint_left.1 (hM hDM).2 hwD hwQ
    · intro hwM₀ K hKc hx₀K
      by_contra hwK
      let D := Kᶜ ∩ M₀ᶜ
      have hD_clopen : IsClopen D := hKc.compl.inter hM₀_clopen.compl
      have hD_disjQ : Disjoint D Q :=
        disjoint_left.2 fun z hzD hzQ ↦ hzD.1 (hzQ K hKc hx₀K)
      have hD_mem : D ∈ M :=
        hm D ⟨hD_clopen, hD_disjQ⟩ fun W hWM ↦
          disjoint_left.2 fun z hzD hzW ↦ hzD.2 (mem_sUnion_of_mem hzW hWM)
      exact hwM₀ (mem_sUnion_of_mem (show w ∈ D from ⟨hwK, hwM₀⟩) hD_mem)
  have hQ_clopen : IsClopen Q := hQ_eq.symm ▸ hM₀_clopen.compl
  have hQ_pre : IsPreconnected Q := by
    intro U V hUo hVo hQUV ⟨a, haQ, haU⟩ ⟨b, hbQ, hbV⟩
    by_contra hne
    have hdisj : ∀ z ∈ Q, z ∈ U → z ∉ V :=
      fun z hzQ hzU hzV ↦ hne ⟨z, hzQ, hzU, hzV⟩
    have hclopen_part (W₁ W₂ : Set X) (hW₁ : IsOpen W₁) (hW₂ : IsOpen W₂)
        (hd' : ∀ z ∈ Q, z ∈ W₁ → z ∉ W₂) (hcov : Q ⊆ W₁ ∪ W₂) :
        IsClopen (Q ∩ W₁) := by
      refine ⟨?_, hQ_clopen.2.inter hW₁⟩
      have heq : Q ∩ W₁ = Q ∩ W₂ᶜ := by
        ext z
        exact ⟨fun ⟨hzQ, hz₁⟩ ↦ ⟨hzQ, hd' z hzQ hz₁⟩,
          fun ⟨hzQ, hz₂⟩ ↦ ⟨hzQ, (hcov hzQ).resolve_right hz₂⟩⟩
      rw [heq]
      exact hQ_clopen.1.inter hW₂.isClosed_compl
    have hx₀Q : x₀ ∈ Q := fun _ _ h ↦ h
    rcases hQUV hx₀Q with hx₀U | hx₀V
    · have hA := hclopen_part U V hUo hVo hdisj hQUV
      exact hdisj b hbQ (hbQ (Q ∩ U) hA ⟨hx₀Q, hx₀U⟩).2 hbV
    · have hB := hclopen_part V U hVo hUo (fun z hzQ hzV hzU ↦ hdisj z hzQ hzU hzV)
        (union_comm U V ▸ hQUV)
      exact hdisj a haQ haU (haQ (Q ∩ V) hB ⟨hx₀Q, hx₀V⟩).2
  exact fun hyQ ↦ hy (hQ_pre.subset_connectedComponent (fun _ _ h ↦ h) hyQ)

end ExtremallyDisconnectedPseudoradial

/-! ## Compact open bases and finite Cantor–Bendixson rank -/

/-- A prespectral space that is locally an `n`-dimensional Euclidean half-space is discrete:
for `n = 0` every singleton is open, and for `n = k + 1` no point exists because a compact open
neighbourhood of `x` would force a whole half-line copy inside a compact set. -/
theorem discreteTopology_of_prespectral_of_locallyNEuclideanHalfSpace
    {X : Type u} [TopologicalSpace X] [hP : PrespectralSpace X]
    [hF : LocalModels.Fixed true X] :
    DiscreteTopology X := by
  obtain ⟨n, hn⟩ := hF.out
  cases n with
  | zero =>
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    obtain ⟨e, hx⟩ := show LocalModels.At x (Fin 0 → ℝ) from hn x
    have hsing : e.source = {x} := by
      ext y
      exact ⟨fun hy ↦ e.injOn hy hx (Subsingleton.elim _ _),
        fun hy ↦ by rw [mem_singleton_iff.mp hy]; exact hx⟩
    exact hsing ▸ e.open_source
  | succ k =>
    have hE : IsEmpty X := ⟨fun x ↦ by
      obtain ⟨e, hx⟩ :=
        show LocalModels.At x ((Fin k → ℝ) × Ici (0 : ℝ)) from hn x
      obtain ⟨K, ⟨hKo, hKc⟩, hxK, hKsub⟩ :=
        hP.isTopologicalBasis.exists_subset_of_mem_open hx e.open_source
      have hSo : IsOpen (e '' K) := e.isOpen_image_of_subset_source hKo hKsub
      have hSc : IsCompact (e '' K) := hKc.image_of_continuousOn (e.continuousOn.mono hKsub)
      have hScl : IsClosed (e '' K) := hSc.isClosed
      let f : ℝ → (Fin k → ℝ) × Ici (0 : ℝ) := fun r ↦ ((e x).1, ⟨max r 0, le_max_right r 0⟩)
      have hf : Continuous f :=
        continuous_const.prodMk
          ((continuous_id.max continuous_const).subtype_mk fun r ↦ le_max_right r 0)
      have hTclopen : IsClopen (f ⁻¹' (e '' K)) := IsClopen.preimage ⟨hScl, hSo⟩ hf
      have hTne : (f ⁻¹' (e '' K)).Nonempty :=
        ⟨(e x).2.val, x, hxK, Prod.ext rfl (Subtype.ext (max_eq_left (e x).2.property).symm)⟩
      have hTuniv : f ⁻¹' (e '' K) = univ := hTclopen.eq_univ hTne
      have hIci_sub :
          Ici (0 : ℝ) ⊆ (fun q : (Fin k → ℝ) × Ici (0 : ℝ) ↦ (q.2 : ℝ)) '' (e '' K) := by
        intro r hr
        have hfr : f r ∈ e '' K := by
          change r ∈ f ⁻¹' (e '' K)
          rw [hTuniv]
          exact mem_univ r
        exact ⟨f r, hfr, max_eq_left hr⟩
      obtain ⟨B, hB⟩ := (hSc.image (continuous_subtypeVal.comp continuous_snd)).bddAbove
      have hle : max B 0 + 1 ≤ B :=
        hB (hIci_sub (show (0 : ℝ) ≤ max B 0 + 1 from add_nonneg (le_max_right B 0) zero_le_one))
      exact not_lt_of_ge hle (lt_of_le_of_lt (le_max_left B 0) (lt_add_one (max B 0)))⟩
    exact discreteTopology_iff_isOpen_singleton.mpr fun x ↦ hE.elim x

private theorem cbDerivedSet_subset_aux {X : Type u} [TopologicalSpace X] (s : Set X) :
    cbDerivedSet s ⊆ s :=
  fun _ hx ↦ hx.1

private theorem cbDerivedSet_mono_aux {X : Type u} [TopologicalSpace X] {s t : Set X}
    (hst : s ⊆ t) : cbDerivedSet s ⊆ cbDerivedSet t :=
  fun _ ⟨hxs, hxcl⟩ ↦ ⟨hst hxs, closure_mono (sdiff_subset_sdiff_left hst) hxcl⟩

private theorem cbDerivedSetIter_subset_aux {X : Type u} [TopologicalSpace X] (n : ℕ) (s : Set X) :
    cbDerivedSetIter n s ⊆ s := by
  induction n with
  | zero => exact Subset.rfl
  | succ n ih => exact (cbDerivedSet_subset_aux _).trans ih

private theorem cbDerivedSetIter_mono_aux {X : Type u} [TopologicalSpace X] (n : ℕ) {s t : Set X}
    (hst : s ⊆ t) : cbDerivedSetIter n s ⊆ cbDerivedSetIter n t := by
  induction n with
  | zero => exact hst
  | succ n ih => exact cbDerivedSet_mono_aux ih

private theorem isClosed_cbDerivedSet_aux {X : Type u} [TopologicalSpace X] {s : Set X}
    (hs : IsClosed s) : IsClosed (cbDerivedSet s) := by
  rw [← closure_subset_iff_isClosed]
  intro x hx
  refine ⟨hs.closure_eq ▸ closure_mono (cbDerivedSet_subset_aux s) hx, ?_⟩
  rw [mem_closure_iff]
  intro o ho hxo
  obtain ⟨y, hyo, hy⟩ := mem_closure_iff.mp hx o ho hxo
  by_cases hyx : y = x
  · subst y
    exact mem_closure_iff.mp hy.2 o ho hxo
  · exact ⟨y, hyo, hy.1, hyx⟩

private theorem isClosed_cbDerivedSetIter_aux {X : Type u} [TopologicalSpace X] (n : ℕ) {s : Set X}
    (hs : IsClosed s) : IsClosed (cbDerivedSetIter n s) := by
  induction n with
  | zero => exact hs
  | succ n ih => exact isClosed_cbDerivedSet_aux ih

private theorem exists_pointFinite_refinement_of_cbDerivedSetIter_eq_empty
    {X : Type u} [TopologicalSpace X] [CollectionwiseHausdorffSpace X]
    {U : Set (Set X)} (hUo : ∀ u ∈ U, IsOpen u) :
    ∀ (n : ℕ) {F : Set X}, IsClosed F → cbDerivedSetIter n F = ∅ →
      F ⊆ ⋃₀ U →
      ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ F ⊆ ⋃₀ V ∧
        (∀ x : X, {v ∈ V | x ∈ v}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u := by
  intro n
  induction n with
  | zero =>
    intro F _ hFn _
    have hFe : F = ∅ := hFn
    exact ⟨∅, by simp, by simp [hFe], fun _ ↦ by simp, by simp⟩
  | succ n ih =>
    intro F hFc hFn hUcov
    let D : Set X := cbDerivedSetIter n F
    have hDc : IsClosed D := isClosed_cbDerivedSetIter_aux n hFc
    have hDd : IsDiscrete D := isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hxD ↦ by
      refine ⟨(closure (D \ {x}))ᶜ, isClosed_closure.isOpen_compl, ?_⟩
      ext y
      simp only [mem_inter_iff, mem_compl_iff, mem_singleton_iff]
      constructor
      · rintro ⟨hycl, hyD⟩
        by_contra hyx
        exact hycl (subset_closure ⟨hyD, hyx⟩)
      · rintro rfl
        refine ⟨fun hycl ↦ ?_, hxD⟩
        have hymem : y ∈ cbDerivedSet D := ⟨hxD, hycl⟩
        exact (hFn ▸ hymem : y ∈ (∅ : Set X))
    obtain ⟨W, hWo, hWm, hWp⟩ := CollectionwiseHausdorffSpace.expand D hDc hDd
    have hDF : D ⊆ F := cbDerivedSetIter_subset_aux n F
    have hu_ex : ∀ i : D, ∃ u ∈ U, i.val ∈ u := fun i ↦ mem_sUnion.mp (hUcov (hDF i.property))
    choose u huU hum using hu_ex
    let V₀ : D → Set X := fun i ↦ W i ∩ u i
    let S : Set (Set X) := range V₀
    have hSo : ∀ v ∈ S, IsOpen v := by
      rintro _ ⟨i, rfl⟩
      exact (hWo i).inter (hUo (u i) (huU i))
    have hDS : D ⊆ ⋃₀ S := fun x hxD ↦
      mem_sUnion.mpr ⟨V₀ ⟨x, hxD⟩, ⟨⟨x, hxD⟩, rfl⟩, hWm ⟨x, hxD⟩, hum ⟨x, hxD⟩⟩
    have hSfin : ∀ x : X, {v ∈ S | x ∈ v}.Finite := fun x ↦
      Set.Subsingleton.finite (by
        intro v₁ hv₁ v₂ hv₂
        obtain ⟨⟨i, rfl⟩, hxi⟩ := hv₁
        obtain ⟨⟨j, rfl⟩, hxj⟩ := hv₂
        have hij : i = j := by
          by_contra hne
          exact Set.disjoint_left.mp (hWp hne) hxi.1 hxj.1
        rw [hij])
    let F' : Set X := F \ ⋃₀ S
    have hF'c : IsClosed F' := hFc.inter (isOpen_sUnion hSo).isClosed_compl
    have hF'n : cbDerivedSetIter n F' = ∅ := by
      refine Set.eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
      have hxD : x ∈ D := cbDerivedSetIter_mono_aux n sdiff_subset hx
      have hxF' : x ∈ F' := cbDerivedSetIter_subset_aux n F' hx
      exact hxF'.2 (hDS hxD)
    obtain ⟨T, hTo, hF'T, hTfin, hTU⟩ := ih hF'c hF'n (sdiff_subset.trans hUcov)
    refine ⟨S ∪ T, ?_, ?_, ?_, ?_⟩
    · rintro v (hvS | hvT)
      · exact hSo v hvS
      · exact hTo v hvT
    · intro x hxF
      rw [sUnion_union]
      by_cases hxS : x ∈ ⋃₀ S
      · exact Or.inl hxS
      · exact Or.inr (hF'T ⟨hxF, hxS⟩)
    · intro x
      refine ((hSfin x).union (hTfin x)).subset fun v hv ↦ ?_
      rcases hv with ⟨hvS | hvT, hxv⟩
      · exact Or.inl ⟨hvS, hxv⟩
      · exact Or.inr ⟨hvT, hxv⟩
    · rintro v (hvS | hvT)
      · obtain ⟨i, rfl⟩ := hvS
        exact ⟨u i, huU i, inter_subset_right⟩
      · exact hTU v hvT

/-- Every collectionwise Hausdorff space of finite Cantor–Bendixson rank is metacompact,
by induction on the rank using pairwise disjoint open expansions of the top discrete layer. -/
theorem metacompactSpace_of_collectionwiseHausdorff_of_finiteCBRank
    {X : Type u} [TopologicalSpace X] [CollectionwiseHausdorffSpace X]
    [FiniteCantorBendixsonRankSpace X] :
    MetacompactSpace X := by
  refine ⟨fun U hUo hU ↦ ?_⟩
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
  obtain ⟨V, hVo, hVcov, hVfin, hVU⟩ :=
    exists_pointFinite_refinement_of_cbDerivedSetIter_eq_empty hUo n isClosed_univ hn
      (by rw [hU])
  refine ⟨V, hVo, univ_subset_iff.mp hVcov, fun x ↦ ?_, hVU⟩
  apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
  refine (hVfin x).subset ?_
  rintro _ ⟨⟨v, hv⟩, hx, rfl⟩
  exact ⟨hv, hx⟩

end TopologyByExample
