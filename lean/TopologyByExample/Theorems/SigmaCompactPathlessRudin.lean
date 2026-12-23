/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.SparseTwin001
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.BlockWords
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PointAttachment
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle019
public import TopologyByExample.Theorems.TinyBundle028
public import TopologyByExample.Theorems.GridProperties

/-!
# Reduction of σ-compact second-category pathless perfectly normal continua to Rudin's question

If `X` is a nontrivial σ-compact Hausdorff second-category connected locally connected totally
path-disconnected perfectly normal space, then by Baire category some compact piece `K` has
nonempty interior. Taking a connected open subset `V ⊆ K`, either `V` is already compact or its
one-point compactification `OnePoint V` is a compact Hausdorff, locally connected, perfectly normal,
non-metrizable space, refuting Rudin's question (`TBE-OP-0399`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped OnePoint

namespace TopologyByExample

private theorem isOpen_connectedComponentIn_of_isOpen {V : Type*} [TopologicalSpace V]
    [LocallyConnectedSpace V] {U : Set V} (hUo : IsOpen U) (y : V) :
    IsOpen (connectedComponentIn U y) := by
  by_cases hy : y ∈ U
  · exact hUo.connectedComponentIn
  · rw [connectedComponentIn_eq_empty hy]
    exact isOpen_empty

private theorem mem_connectedComponentIn_of_mem_closure {V : Type*} [TopologicalSpace V]
    {U : Set V} {x y : V} (hx : x ∈ U) (hyU : y ∈ U)
    (hycl : y ∈ closure (connectedComponentIn U x)) :
    y ∈ connectedComponentIn U x := by
  have hpc : IsPreconnected (insert y (connectedComponentIn U x)) :=
    isPreconnected_connectedComponentIn.subset_closure (subset_insert _ _)
      (insert_subset hycl subset_closure)
  have hsub : insert y (connectedComponentIn U x) ⊆ U :=
    insert_subset hyU (connectedComponentIn_subset U x)
  exact hpc.subset_connectedComponentIn (Or.inr (mem_connectedComponentIn hx)) hsub (Or.inl rfl)

private theorem exists_mem_frontier_of_isPreconnected {V : Type*} [TopologicalSpace V]
    {C O : Set V} (hC : IsPreconnected C) (hOo : IsOpen O)
    (h1 : (C ∩ O).Nonempty) (h2 : (C ∩ Oᶜ).Nonempty) :
    (C ∩ frontier O).Nonempty := by
  by_contra hdisj
  rw [not_nonempty_iff_eq_empty] at hdisj
  have hcov : C ⊆ O ∪ (closure O)ᶜ := fun x hx ↦ by
    by_cases hxO : x ∈ O
    · exact Or.inl hxO
    · refine Or.inr fun hxcl ↦ Set.eq_empty_iff_forall_notMem.mp hdisj x ⟨hx, hxcl, ?_⟩
      rwa [hOo.interior_eq]
  have h2' : (C ∩ (closure O)ᶜ).Nonempty := by
    obtain ⟨x, hxC, hxO⟩ := h2
    refine ⟨x, hxC, fun hxcl ↦ Set.eq_empty_iff_forall_notMem.mp hdisj x ⟨hxC, hxcl, ?_⟩⟩
    rwa [hOo.interior_eq]
  obtain ⟨x, _, hxO, hxcl⟩ := hC O (closure O)ᶜ hOo isClosed_closure.isOpen_compl hcov h1 h2'
  exact hxcl (subset_closure hxO)

/-- The one-point compactification of a nonempty connected locally connected locally compact
Hausdorff space is locally connected. -/
theorem locallyConnected_onePoint_of_connected {V : Type*} [TopologicalSpace V]
    [T2Space V] [LocallyCompactSpace V] [PreconnectedSpace V] [LocallyConnectedSpace V]
    [Nonempty V] :
    LocallyConnectedSpace (OnePoint V) := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro p U hpU
  obtain ⟨U₀, hU₀U, hU₀o, hpU₀⟩ := mem_nhds_iff.mp hpU
  induction p using OnePoint.rec with
  | coe x =>
    have hopen : IsOpen (((↑) : V → OnePoint V) ⁻¹' U₀) := hU₀o.preimage OnePoint.continuous_coe
    obtain ⟨W, hWsub, hWo, hxW, hWconn⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
        (inferInstance : LocallyConnectedSpace V) x _ (hopen.mem_nhds hpU₀)
    refine ⟨((↑) : V → OnePoint V) '' W,
      (OnePoint.isOpenEmbedding_coe.isOpenMap W hWo).mem_nhds ⟨x, hxW, rfl⟩,
      hWconn.isPreconnected.image ((↑) : V → OnePoint V) OnePoint.continuous_coe.continuousOn, ?_⟩
    rintro _ ⟨y, hyW, rfl⟩
    exact hU₀U (hWsub hyW)
  | infty =>
    have hL : IsCompact (((↑) : V → OnePoint V) ⁻¹' U₀ᶜ : Set V) :=
      ((OnePoint.isOpen_iff_of_mem hpU₀).mp hU₀o).2
    let M : Set V := insert (Classical.arbitrary V) (((↑) : V → OnePoint V) ⁻¹' U₀ᶜ)
    have hMcmp : IsCompact M := hL.insert (Classical.arbitrary V)
    have hMcl : IsClosed M := hMcmp.isClosed
    let U₁ : Set V := Mᶜ
    have hU₁o : IsOpen U₁ := hMcl.isOpen_compl
    let bad : Set V := {y ∈ U₁ | IsCompact (closure (connectedComponentIn U₁ y))}
    let good : Set V := {y ∈ U₁ | ¬IsCompact (closure (connectedComponentIn U₁ y))}
    have hMb_cmp : IsCompact (M ∪ bad) := by
      rw [isCompact_iff_finite_subcover]
      intro ι W hWo hWcov
      have hMcov : M ⊆ ⋃ i, W i := subset_union_left.trans hWcov
      obtain ⟨F₀, hF₀⟩ := hMcmp.elim_finite_subcover W hWo hMcov
      let O : Set V := ⋃ i ∈ F₀, W i
      have hOo : IsOpen O := isOpen_biUnion fun i _ ↦ hWo i
      obtain ⟨K, hKcmp, hMO', hKO⟩ := exists_compact_between hMcmp hOo hF₀
      let O' : Set V := interior K
      have hO'o : IsOpen O' := isOpen_interior
      have hMO'sub : M ⊆ O' := hMO'
      have hclO' : closure O' ⊆ K := closure_minimal interior_subset hKcmp.isClosed
      have hfr_cmp : IsCompact (frontier O') :=
        hKcmp.of_isClosed_subset isClosed_frontier (frontier_subset_closure.trans hclO')
      have hfr_sub : frontier O' ⊆ U₁ := fun z hz hzM ↦ by
        exact hz.2 (hO'o.interior_eq.symm ▸ hMO'sub hzM)
      have hfr_cov : frontier O' ⊆ ⋃ z : frontier O', connectedComponentIn U₁ z.val := fun z hz ↦
        mem_iUnion.mpr ⟨⟨z, hz⟩, mem_connectedComponentIn (hfr_sub hz)⟩
      obtain ⟨Ffr, hFfr⟩ := hfr_cmp.elim_finite_subcover
        (fun z : frontier O' ↦ connectedComponentIn U₁ z.val)
        (fun z ↦ isOpen_connectedComponentIn_of_isOpen hU₁o z.val) hfr_cov
      have hbad_cover : ∀ z : frontier O', ∃ F : Finset ι,
          (connectedComponentIn U₁ z.val ∩ bad) ⊆ ⋃ i ∈ F, W i := fun z ↦ by
        by_cases hzbad : z.val ∈ bad
        · have hCcl_sub : closure (connectedComponentIn U₁ z.val) ⊆ M ∪ bad := by
            intro w hw
            by_cases hwM : w ∈ M
            · exact Or.inl hwM
            · have hwU₁ : w ∈ U₁ := hwM
              have hwC : w ∈ connectedComponentIn U₁ z.val :=
                mem_connectedComponentIn_of_mem_closure (hfr_sub z.property) hwU₁ hw
              have heq : connectedComponentIn U₁ z.val = connectedComponentIn U₁ w :=
                connectedComponentIn_eq hwC
              exact Or.inr ⟨hwU₁, heq ▸ hzbad.2⟩
          obtain ⟨F, hF⟩ := hzbad.2.elim_finite_subcover W hWo (hCcl_sub.trans hWcov)
          exact ⟨F, (inter_subset_left.trans subset_closure).trans hF⟩
        · refine ⟨∅, ?_⟩
          intro w ⟨hwC, hwbad⟩
          exfalso
          have heq : connectedComponentIn U₁ z.val = connectedComponentIn U₁ w :=
            connectedComponentIn_eq hwC
          exact hzbad ⟨hfr_sub z.property, heq.symm ▸ hwbad.2⟩
      choose Fz hFz using hbad_cover
      classical
      refine ⟨F₀ ∪ Ffr.biUnion Fz, fun w hw ↦ ?_⟩
      rcases hw with hwM | hwbad
      · obtain ⟨i, hiF₀, hwi⟩ := mem_iUnion₂.mp (hF₀ hwM)
        exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hiF₀, hwi⟩
      · let C := connectedComponentIn U₁ w
        have hCne : C.Nonempty := ⟨w, mem_connectedComponentIn hwbad.1⟩
        have hCo : IsOpen C := isOpen_connectedComponentIn_of_isOpen hU₁o w
        have hC_meets_O' : (C ∩ O').Nonempty := by
          by_contra hdisj
          rw [not_nonempty_iff_eq_empty] at hdisj
          have hCcl_sub : closure C ⊆ U₁ := by
            intro a ha haM
            obtain ⟨b, hbO', hbC⟩ := mem_closure_iff.mp ha O' hO'o (hMO'sub haM)
            exact Set.eq_empty_iff_forall_notMem.mp hdisj b ⟨hbC, hbO'⟩
          have hCclosed : IsClosed C := by
            rw [← closure_subset_iff_isClosed]
            intro a ha
            exact mem_connectedComponentIn_of_mem_closure hwbad.1 (hCcl_sub ha) ha
          have hCuniv : C = Set.univ :=
            (show IsClopen C from ⟨hCclosed, hCo⟩).eq_univ hCne
          have hMmem : Classical.arbitrary V ∈ C := hCuniv ▸ mem_univ _
          exact connectedComponentIn_subset U₁ w hMmem (Or.inl rfl)
        by_cases hCsub : C ⊆ O'
        · have hwO : w ∈ O := hKO (interior_subset (hCsub (mem_connectedComponentIn hwbad.1)))
          obtain ⟨i, hiF₀, hwi⟩ := mem_iUnion₂.mp hwO
          exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hiF₀, hwi⟩
        · obtain ⟨u, huC, huO'⟩ := not_subset.mp hCsub
          have hfr_ne : (C ∩ frontier O').Nonempty :=
            exists_mem_frontier_of_isPreconnected isPreconnected_connectedComponentIn hO'o
              hC_meets_O' ⟨u, huC, huO'⟩
          obtain ⟨a, haC, hafr⟩ := hfr_ne
          obtain ⟨z, hzFfr, haz⟩ := mem_iUnion₂.mp (hFfr hafr)
          have hCeq : C = connectedComponentIn U₁ z.val :=
            (connectedComponentIn_eq haC).trans (connectedComponentIn_eq haz).symm
          have hwz : w ∈ connectedComponentIn U₁ z.val := hCeq ▸ mem_connectedComponentIn hwbad.1
          obtain ⟨i, hiFz, hwi⟩ := mem_iUnion₂.mp (hFz z ⟨hwz, hwbad⟩)
          exact mem_iUnion₂.mpr
            ⟨i, Finset.mem_union_right _ (Finset.mem_biUnion.mpr ⟨z, hzFfr, hiFz⟩), hwi⟩
    let W : Set (OnePoint V) := (((↑) : V → OnePoint V) '' (M ∪ bad))ᶜ
    have hWinf : (∞ : OnePoint V) ∈ W := by
      rintro ⟨y, _, hEq⟩; exact OnePoint.coe_ne_infty y hEq
    have hWo : IsOpen W := by
      rw [OnePoint.isOpen_iff_of_mem hWinf]
      have hpre : (((↑) : V → OnePoint V) ⁻¹' Wᶜ : Set V) = M ∪ bad := by
        rw [compl_compl, preimage_image_eq _ OnePoint.coe_injective]
      rw [← preimage_compl, hpre]
      exact ⟨hMb_cmp.isClosed, hMb_cmp⟩
    have hWU : W ⊆ U := by
      intro z hzW
      apply hU₀U
      induction z using OnePoint.rec with
      | infty => exact hpU₀
      | coe y =>
        by_contra hy
        exact hzW ⟨y, Or.inl (Or.inr hy), rfl⟩
    have hWconn : IsPreconnected W := by
      have hWeq : W = insert (∞ : OnePoint V)
          (⋃ y ∈ good, ((↑) : V → OnePoint V) '' connectedComponentIn U₁ y) := by
        ext z
        induction z using OnePoint.rec with
        | infty =>
          simp only [hWinf, mem_insert_iff, true_or]
        | coe y =>
          simp only [W, mem_compl_iff, mem_image, OnePoint.coe_eq_coe, exists_eq_right,
            mem_insert_iff, OnePoint.coe_ne_infty, false_or, mem_iUnion]
          constructor
          · intro hnot
            have hyU₁ : y ∈ U₁ := fun hyM ↦ hnot (Or.inl hyM)
            have hygood : y ∈ good := ⟨hyU₁, fun hcmp ↦ hnot (Or.inr ⟨hyU₁, hcmp⟩)⟩
            exact ⟨y, hygood, mem_connectedComponentIn hyU₁⟩
          · rintro ⟨a, hagood, hyC⟩ (hyM | hybad)
            · exact connectedComponentIn_subset U₁ a hyC hyM
            · have heq : connectedComponentIn U₁ a = connectedComponentIn U₁ y :=
                connectedComponentIn_eq hyC
              exact hagood.2 (heq ▸ hybad.2)
      rw [hWeq]
      have hcomp_conn : ∀ y ∈ good,
          IsPreconnected
            (insert (∞ : OnePoint V) (((↑) : V → OnePoint V) '' connectedComponentIn U₁ y)) := by
        intro y hygood
        have hcl : (∞ : OnePoint V) ∈
            closure (((↑) : V → OnePoint V) '' connectedComponentIn U₁ y) := by
          rw [mem_closure_iff]
          intro O hOo hOinf
          have hOcmp : IsCompact (((↑) : V → OnePoint V) ⁻¹' Oᶜ : Set V) :=
            ((OnePoint.isOpen_iff_of_mem hOinf).mp hOo).2
          by_contra hdisj
          rw [not_nonempty_iff_eq_empty] at hdisj
          have hsub : connectedComponentIn U₁ y ⊆ ((↑) : V → OnePoint V) ⁻¹' Oᶜ :=
            fun a ha haO ↦
              Set.eq_empty_iff_forall_notMem.mp hdisj (a : OnePoint V) ⟨haO, a, ha, rfl⟩
          exact hygood.2 (hOcmp.of_isClosed_subset isClosed_closure
            (closure_minimal hsub hOcmp.isClosed))
        have hpc : IsPreconnected (((↑) : V → OnePoint V) '' connectedComponentIn U₁ y) :=
          isPreconnected_connectedComponentIn.image ((↑) : V → OnePoint V)
            OnePoint.continuous_coe.continuousOn
        exact hpc.subset_closure (subset_insert _ _) (insert_subset hcl subset_closure)
      by_cases hgood_ne : good.Nonempty
      · have heq2 : insert (∞ : OnePoint V)
            (⋃ y ∈ good, ((↑) : V → OnePoint V) '' connectedComponentIn U₁ y) =
            ⋃ y : good,
              insert (∞ : OnePoint V)
                (((↑) : V → OnePoint V) '' connectedComponentIn U₁ y.val) := by
          ext z
          simp only [mem_insert_iff, mem_iUnion]
          constructor
          · rintro (rfl | ⟨y, hy, hz⟩)
            · obtain ⟨y, hy⟩ := hgood_ne
              exact ⟨⟨y, hy⟩, Or.inl rfl⟩
            · exact ⟨⟨y, hy⟩, Or.inr hz⟩
          · rintro ⟨⟨y, hy⟩, (rfl | hz)⟩
            · exact Or.inl rfl
            · exact Or.inr ⟨y, hy, hz⟩
        rw [heq2]
        have : Nonempty good := hgood_ne.to_subtype
        exact isPreconnected_iUnion ⟨(∞ : OnePoint V), mem_iInter.mpr fun _ ↦ Or.inl rfl⟩
          fun y ↦ hcomp_conn y.val y.property
      · rw [not_nonempty_iff_eq_empty] at hgood_ne
        simp only [hgood_ne, mem_empty_iff_false, iUnion_of_empty, iUnion_empty, insert_empty_eq]
        exact isPreconnected_singleton
    exact ⟨W, hWo.mem_nhds hWinf, hWconn, hWU⟩

private theorem perfectlyNormal_onePoint_of_sigmaCompact {V : Type} [TopologicalSpace V]
    [T2Space V] [LocallyCompactSpace V] [SigmaCompactSpace V] [PerfectlyNormalSpace V] :
    PerfectlyNormalSpace (OnePoint V) := by
  have : NormalSpace (OnePoint V) := inferInstance
  refine ⟨fun {F} hFcl ↦ ?_⟩
  let F₀ : Set V := ((↑) : V → OnePoint V) ⁻¹' F
  have hF₀cl : IsClosed F₀ := hFcl.preimage OnePoint.continuous_coe
  have hF₀gδ : IsGδ F₀ := hF₀cl.isGδ
  rw [isGδ_iff_eq_iInter_nat] at hF₀gδ
  obtain ⟨O, hOo, hOeq⟩ := hF₀gδ
  by_cases hinf : (∞ : OnePoint V) ∈ F
  · let K := compactCovering V
    have hKcmp : ∀ m, IsCompact (K m) := fun m ↦ isCompact_compactCovering V m
    have hKcov : ⋃ m, K m = Set.univ := iUnion_compactCovering V
    let U : ℕ × ℕ → Set (OnePoint V) := fun p ↦ (((↑) : V → OnePoint V) '' (K p.1 \ O p.2))ᶜ
    have hUo : ∀ p : ℕ × ℕ, IsOpen (U p) := fun p ↦ by
      have hinfU : (∞ : OnePoint V) ∈ U p := by
        rintro ⟨y, _, hEq⟩; exact OnePoint.coe_ne_infty y hEq
      rw [OnePoint.isOpen_iff_of_mem hinfU]
      have hpre : (((↑) : V → OnePoint V) ⁻¹' (U p)ᶜ : Set V) = K p.1 \ O p.2 := by
        rw [compl_compl, preimage_image_eq _ OnePoint.coe_injective]
      rw [← preimage_compl, hpre]
      have hcmp : IsCompact (K p.1 \ O p.2) := (hKcmp p.1).diff (hOo p.2)
      exact ⟨hcmp.isClosed, hcmp⟩
    have hFeq : F = ⋂ p : ℕ × ℕ, U p := by
      ext z
      simp only [mem_iInter, U, mem_compl_iff, mem_image]
      induction z using OnePoint.rec with
      | infty =>
        simp only [hinf, true_iff]
        rintro p ⟨y, _, hEq⟩
        exact OnePoint.coe_ne_infty y hEq
      | coe y =>
        simp only [OnePoint.coe_eq_coe, exists_eq_right, Set.mem_sdiff, not_and, not_not]
        constructor
        · intro hyF p _
          have hyO : y ∈ ⋂ k, O k := hOeq ▸ hyF
          exact mem_iInter.mp hyO p.2
        · intro hall
          have hyO : y ∈ ⋂ k, O k := by
            refine mem_iInter.mpr fun k ↦ ?_
            obtain ⟨m, hm⟩ := mem_iUnion.mp (hKcov ▸ mem_univ y)
            exact hall (m, k) hm
          rw [← hOeq] at hyO
          exact hyO
    rw [hFeq]
    exact IsGδ.iInter_of_isOpen hUo
  · have hFeq : F = ⋂ k : ℕ, ((↑) : V → OnePoint V) '' O k := by
      ext z
      simp only [mem_iInter, mem_image]
      induction z using OnePoint.rec with
      | infty =>
        simp only [hinf, false_iff, not_forall]
        exact ⟨0, fun ⟨y, _, hEq⟩ ↦ OnePoint.coe_ne_infty y hEq⟩
      | coe y =>
        simp only [OnePoint.coe_eq_coe, exists_eq_right]
        change y ∈ F₀ ↔ _
        rw [hOeq, mem_iInter]
    rw [hFeq]
    exact IsGδ.iInter_of_isOpen fun k ↦ OnePoint.isOpenEmbedding_coe.isOpenMap (O k) (hOo k)

/-- If a nontrivial σ-compact Hausdorff second-category connected locally connected totally
path-disconnected space is perfectly normal, then there exists a non-metrizable compact Hausdorff
locally connected perfectly normal space (refuting Rudin's question `TBE-OP-0399`). -/
theorem sigmaCompact_secondCategory_pathless_refutes_rudin {X : Type} [TopologicalSpace X]
    [T2Space X] [SigmaCompactSpace X] [PerfectlyNormalSpace X] [PreconnectedSpace X]
    [LocallyConnectedSpace X] [TotallyPathDisconnectedSpace X] [Nontrivial X]
    (h2 : ¬ IsMeagre (Set.univ : Set X)) :
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      CompactSpace Y ∧ T2Space Y ∧ LocallyConnectedSpace Y ∧ PerfectlyNormalSpace Y ∧
      ¬ MetrizableSpace Y := by
  have hexK : ∃ m : ℕ, (interior (compactCovering X m)).Nonempty := by
    by_contra hall
    push Not at hall
    apply h2
    have hcov : (Set.univ : Set X) ⊆ ⋃ m, compactCovering X m := by
      rw [iUnion_compactCovering]
    refine (isMeagre_iUnion fun m ↦ ?_).mono hcov
    refine IsNowhereDense.isMeagre ?_
    rw [IsNowhereDense, (isCompact_compactCovering X m).isClosed.closure_eq]
    exact hall m
  obtain ⟨m, x₀, hx₀⟩ := hexK
  let K : Set X := compactCovering X m
  have hKcmp : IsCompact K := isCompact_compactCovering X m
  let V : Set X := connectedComponentIn (interior K) x₀
  have hVo : IsOpen V := isOpen_connectedComponentIn_of_isOpen isOpen_interior x₀
  have hx₀V : x₀ ∈ V := mem_connectedComponentIn hx₀
  have hVK : V ⊆ K := (connectedComponentIn_subset _ _).trans interior_subset
  have : Nonempty V := ⟨⟨x₀, hx₀V⟩⟩
  have : PreconnectedSpace V :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_connectedComponentIn
  have : LocallyConnectedSpace V := hVo.locallyConnectedSpace
  have : LocallyCompactSpace V := by
    have : CompactSpace K := isCompact_iff_compactSpace.mp hKcmp
    have hopenK : IsOpen ((Subtype.val : K → X) ⁻¹' V) := hVo.preimage continuous_subtypeVal
    let e : V ≃ₜ ((Subtype.val : K → X) ⁻¹' V) :=
      { toFun := fun v ↦ ⟨⟨v.val, hVK v.property⟩, v.property⟩
        invFun := fun u ↦ ⟨u.val.val, u.property⟩
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl
        continuous_toFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _
        continuous_invFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _ }
    have : LocallyCompactSpace ((Subtype.val : K → X) ⁻¹' V) := hopenK.locallyCompactSpace
    exact e.isOpenEmbedding.locallyCompactSpace
  have : SigmaCompactSpace V := by
    have hVgδ : IsGδ Vᶜ := hVo.isClosed_compl.isGδ
    rw [isGδ_iff_eq_iInter_nat] at hVgδ
    obtain ⟨U, hUo, hUeq⟩ := hVgδ
    have hVeq : V = ⋃ n : ℕ, (U n)ᶜ := by
      rw [← compl_iInter, ← hUeq, compl_compl]
    refine ⟨⟨fun n ↦ (Subtype.val : V → X) ⁻¹' (U n)ᶜ, fun n ↦ ?_, ?_⟩⟩
    · have hFK : IsCompact ((U n)ᶜ ∩ K) := hKcmp.inter_left (hUo n).isClosed_compl
      have hFsub : (U n)ᶜ ⊆ V := hVeq ▸ subset_iUnion (fun k ↦ (U k)ᶜ) n
      have hFcmp : IsCompact (U n)ᶜ := by
        rwa [inter_eq_left.mpr (hFsub.trans hVK)] at hFK
      exact Topology.IsInducing.subtypeVal.isCompact_preimage' hFcmp (by
        intro z hz; exact ⟨⟨z, hFsub hz⟩, rfl⟩)
    · ext ⟨z, hzV⟩
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      rw [hVeq] at hzV
      exact mem_iUnion.mp hzV
  have hVnt : Nontrivial V := by
    obtain ⟨y, hy⟩ := exists_ne x₀
    by_contra hnot
    rw [not_nontrivial_iff_subsingleton] at hnot
    have hVeq : V = {x₀} :=
      Subset.antisymm (fun z hz ↦ congrArg Subtype.val (hnot.elim ⟨z, hz⟩ ⟨x₀, hx₀V⟩))
        (singleton_subset_iff.mpr hx₀V)
    have hclopen : IsClopen ({x₀} : Set X) := ⟨isClosed_singleton, hVeq ▸ hVo⟩
    have huniv := hclopen.eq_univ (singleton_nonempty x₀)
    have hyx : y ∈ ({x₀} : Set X) := huniv ▸ mem_univ y
    exact hy (mem_singleton_iff.mp hyx)
  have hVtpd : TotallyPathDisconnectedSpace V :=
    ⟨fun a b p ↦ Subtype.ext (TotallyPathDisconnectedSpace.eq_of_joined a.val b.val
      (p.map continuous_subtypeVal))⟩
  have hnot_met_of_open_V : ∀ (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
      [LocallyConnectedSpace Y] (e : V → Y), IsOpenEmbedding e → ¬MetrizableSpace Y := by
    intro Y _ _ _ _ e he hmet
    let _ := metrizableSpaceMetric Y
    have : LocallyPathConnectedSpace Y :=
      locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
    let v₀ : V := ⟨x₀, hx₀V⟩
    have hWnhds : pathComponentIn (range e) (e v₀) ∈ 𝓝 (e v₀) :=
      pathComponentIn_mem_nhds (he.isOpen_range.mem_nhds (mem_range_self v₀))
    obtain ⟨W₀, hW₀W, hW₀o, hv₀W₀⟩ := mem_nhds_iff.mp hWnhds
    have hWnt : ∃ b : V, b ≠ v₀ ∧ e b ∈ W₀ := by
      by_contra hall
      push Not at hall
      have hWeq : e ⁻¹' W₀ = {v₀} := by
        ext b
        simp only [mem_preimage, mem_singleton_iff]
        exact ⟨fun hb ↦ by_contra fun hne ↦ hall b hne hb, fun h ↦ h ▸ hv₀W₀⟩
      have hcl : IsClopen ({v₀} : Set V) := ⟨isClosed_singleton, hWeq ▸ hW₀o.preimage he.continuous⟩
      have huniv := hcl.eq_univ (singleton_nonempty v₀)
      obtain ⟨b, hb⟩ := exists_ne v₀
      have : b ∈ ({v₀} : Set V) := huniv ▸ mem_univ b
      exact hb (mem_singleton_iff.mp this)
    obtain ⟨b, hbv₀, hbW₀⟩ := hWnt
    obtain ⟨γ, hγV⟩ := hW₀W hbW₀
    choose g hg using hγV
    have hgcont : Continuous g := by
      rw [he.isInducing.continuous_iff]
      have hcomp : e ∘ g = γ := funext hg
      rw [hcomp]
      exact γ.continuous
    have hp : Joined v₀ b :=
      ⟨{ toFun := g
         continuous_toFun := hgcont
         source' := he.injective ((hg 0).trans γ.source)
         target' := he.injective ((hg 1).trans γ.target) }⟩
    exact hbv₀ (hVtpd.eq_of_joined v₀ b hp).symm
  have : LocallyConnectedSpace (OnePoint V) := locallyConnected_onePoint_of_connected
  refine ⟨OnePoint V, inferInstance, inferInstance, inferInstance,
    this, perfectlyNormal_onePoint_of_sigmaCompact,
    hnot_met_of_open_V (OnePoint V) ((↑) : V → OnePoint V) OnePoint.isOpenEmbedding_coe⟩

end TopologyByExample
