/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact
import Mathlib.Tactic.Lemma

/-!
# Balogh–Fleissner–Shelah ZFC paracompactness reduction and Corson compacta infrastructure

This file proves the full ZFC reflection and paracompactness theorem for normal, locally compact,
Hausdorff, metalindelöf, collectionwise Hausdorff spaces of arbitrary cardinality, together with
its applications to completely normal Corson and Eberlein compacta:

1. **Countable extent, Lindelöfness, and closure-cover bounds for metalindelöf spaces (ZFC)**:
   * `lindelofSpace_of_metalindelof_countableExtent`: every `T₁` metalindelöf space in which every
     closed discrete subset is countable is Lindelöf.
   * `normal_denseSigmaCompact_metalindelof_lindelof_of_alephOneCWH`: every normal, `T₁`,
     metalindelöf, `ℵ₁`-collectionwise Hausdorff space with a dense `σ`-compact subset is Lindelöf.
   * `normal_denseCompactCover_closedDiscrete_le_of_cwh` and
     `normal_metalindelof_closure_cover_le_of_cwh`: in a normal, `T₁`, collectionwise Hausdorff
     space with a point-countable compact-closure open cover `U : ι → Set X`, for every `A : Set ι`,
     `closure (⋃ i ∈ A, U i)` is covered by at most `max #A ℵ₀` members of `U`.

2. **Full Balogh–Fleissner–Shelah ZFC paracompactness theorem (`cwH ⇒ paracompact`)**:
   * `paracompactSpace_of_clopen_paracompact_partition`: a space partitioned into pairwise disjoint
     clopen paracompact subspaces is paracompact.
   * `normal_locallyCompact_t2_metalindelof_paracompact_of_cwh`: by well-founded cardinal induction
     combining generalized Fodor pressing-down at every regular uncountable cardinal and
     Shelah-style singular compactness at every singular cardinal, every normal, locally compact,
     Hausdorff, metalindelöf, collectionwise Hausdorff space (of arbitrary cardinality) is
     paracompact.

3. **Countably tight local decomposition and Corson/Eberlein compacta reductions (ZFC)**:
   * `locallyCompact_t2_normal_countablyTight_metalindelof_clopen_paracompact_of_alephOneCWH`: in
     every normal, locally compact, Hausdorff, countably tight, metalindelöf, `ℵ₁`-cwH space, every
     open `σ`-compact subset lies inside a clopen paracompact subset, and every point has a clopen
     `σ`-compact neighborhood.
   * `corsonCompact_completelyNormal_hereditarilyParacompact_of_open_cwh` and
     `eberleinCompact_completelyNormal_hereditarilyParacompact_of_open_cwh` (with `Type 0`
     specializations): every completely normal Corson (resp. Eberlein) compactum whose open
     subspaces are collectionwise Hausdorff is hereditarily paracompact.
   * `corsonCompact_weightLeAlephOne_completelyNormal_hereditarilyParacompact_of_open_alephOneCWH`:
     for Corson compacta embedded in `Σ(ℝ^Γ)` with `#Γ ≤ ℵ₁`, `ℵ₁`-cwH of open subspaces already
     suffices for hereditary paracompactness.
   * `corsonCompact_open_alephOneCWH_of_weightLeAlephOne`: simultaneous coordinate retractions
     reduce `ℵ₁`-cwH of open subspaces of arbitrary Corson compacta to `#Γ ≤ ℵ₁`.

4. **Combinatorial and metacompact supporting infrastructure (ZFC)**:
   * `exists_countable_coloring_of_finite_outDegree_omegaOne`: Erdős–Hajnal countable chromatic
     number for symmetric relations on sets of cardinality `≤ ℵ₁` admitting a finite-outdegree
     orientation.
   * `normal_locallyCompact_t2_metacompact_sigmaClosedParacompact_of_card_le_alephOne`: every
     normal, locally compact, Hausdorff space admitting a point-finite open cover of size `≤ ℵ₁` by
     sets with compact closures is a countable increasing union of closed paracompact subspaces.

## References

* Z. Balogh, *On collectionwise normality of locally compact, normal spaces*, Trans. Amer. Math.
  Soc. 323 (1991), 389–411.
* P. Daniels, *Normal, locally compact, boundedly metacompact spaces are paracompact: an
  application of Pixley–Roy spaces*, Canad. J. Math. 35 (1983), 807–823.
* G. Gruenhage and P. Koszmider, *The Arkhangel'skiĭ–Tall problem under Martin's Axiom*,
  Fund. Math. 149 (1996), no. 3, 275–285.
* S. Shelah, *A compactness theorem for singular cardinals, free algebras, Whitehead problem and
  transversals*, Israel J. Math. 21 (1975), 319–349.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Ordinal TopologicalSpace Function Order
open scoped TopologyByExample

namespace TopologyByExample.CompactHausdorff

universe u v

/-! ## Part 1: Countable extent, Lindelöfness, and closure-cover bounds (ZFC) -/

/-- A `T₁` metalindelöf space in which every closed discrete subset is countable is Lindelöf
(ZFC). -/
theorem lindelofSpace_of_metalindelof_countableExtent {X : Type u} [TopologicalSpace X]
    [T1Space X]
    (hml : ∀ (𝒰 : Set (Set X)), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = Set.univ →
      ∃ (ι : Type u) (W : ι → Set X),
        (∀ i, IsOpen (W i)) ∧ (∀ i, ∃ U ∈ 𝒰, W i ⊆ U) ∧
        (∀ x : X, {i : ι | x ∈ W i}.Countable) ∧ (⋃ i, W i) = Set.univ)
    (hext : ∀ D : Set X, IsClosed D → DiscreteTopology D → D.Countable) :
    LindelofSpace X := by
  classical
  refine ⟨isLindelof_iff_countable_subcover.2 fun {α} U hUo hUcov ↦ ?_⟩
  let 𝒰 : Set (Set X) := range U
  have h𝒰o : ∀ V ∈ 𝒰, IsOpen V := by rintro _ ⟨a, rfl⟩; exact hUo a
  have h𝒰cov : ⋃₀ 𝒰 = Set.univ := by
    rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ hUcov (mem_univ x)
  obtain ⟨ι, W, hWo, hWref, hWpc, hWcov⟩ := hml 𝒰 h𝒰o h𝒰cov
  let Pfam : Set (Set X) := {D : Set X | ∀ i : ι, (W i ∩ D).Subsingleton}
  obtain ⟨D, hDP, hDmax⟩ := zorn_subset Pfam fun c hc hch ↦ by
    refine ⟨⋃₀ c, fun i x hx y hy ↦ ?_, fun s hs ↦ subset_sUnion_of_mem hs⟩
    obtain ⟨s₁, hs₁c, hxs₁⟩ := mem_sUnion.1 hx.2
    obtain ⟨s₂, hs₂c, hys₂⟩ := mem_sUnion.1 hy.2
    rcases hch.total hs₁c hs₂c with h12 | h21
    · exact hc hs₂c i ⟨hx.1, h12 hxs₁⟩ ⟨hy.1, hys₂⟩
    · exact hc hs₁c i ⟨hx.1, hxs₁⟩ ⟨hy.1, h21 hys₂⟩
  have hDc : IsClosed D := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hxD
    obtain ⟨i, hxi⟩ := mem_iUnion.1 (hWcov.symm ▸ mem_univ x)
    by_cases hne : (W i ∩ D).Nonempty
    · obtain ⟨d, hdW, hdD⟩ := hne
      refine Filter.mem_of_superset
        (((hWo i).sdiff isClosed_singleton).mem_nhds ⟨hxi, fun h ↦ hxD (h ▸ hdD)⟩)
        fun y ⟨hyW, hyd⟩ hyD ↦ hyd (hDP i ⟨hyW, hyD⟩ ⟨hdW, hdD⟩)
    · exact Filter.mem_of_superset ((hWo i).mem_nhds hxi) fun y hyW hyD ↦ hne ⟨y, hyW, hyD⟩
  have hDdisc : DiscreteTopology D := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro d
    obtain ⟨i, hdi⟩ := mem_iUnion.1 (hWcov.symm ▸ mem_univ d.val)
    refine isOpen_induced_iff.2 ⟨W i, hWo i, ?_⟩
    ext e
    exact ⟨fun heW ↦ Subtype.ext (hDP i ⟨heW, e.property⟩ ⟨hdi, d.property⟩), fun h ↦ h ▸ hdi⟩
  have hDcnt : D.Countable := hext D hDc hDdisc
  let J : Set ι := {i : ι | (W i ∩ D).Nonempty}
  have hJcnt : J.Countable := by
    have hEq : J = ⋃ d ∈ D, {i : ι | d ∈ W i} := by
      ext i
      simp only [J, mem_ofPred_eq, Set.Nonempty, mem_inter_iff, mem_iUnion]
      exact ⟨fun ⟨d, hdW, hdD⟩ ↦ ⟨d, hdD, hdW⟩, fun ⟨d, hdD, hdW⟩ ↦ ⟨d, hdW, hdD⟩⟩
    rw [hEq]
    exact hDcnt.biUnion fun d _ ↦ hWpc d
  have hJcov : (⋃ i ∈ J, W i) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_contra hxnot
    have hno : ∀ i : ι, x ∈ W i → Disjoint (W i) D := fun i hxi ↦ by
      rw [disjoint_left]
      intro d hdW hdD
      exact hxnot (mem_iUnion₂.2 ⟨i, ⟨d, hdW, hdD⟩, hxi⟩)
    have hins : insert x D ∈ Pfam := by
      intro i a ha b hb
      rcases ha.2 with rfl | haD
      · rcases hb.2 with rfl | hbD
        · rfl
        · exact (disjoint_left.1 (hno i ha.1) hb.1 hbD).elim
      · rcases hb.2 with rfl | hbD
        · exact (disjoint_left.1 (hno i hb.1) ha.1 haD).elim
        · exact hDP i ⟨ha.1, haD⟩ ⟨hb.1, hbD⟩
    have hxD : x ∈ D := (hDmax hins (subset_insert x D)) (mem_insert x D)
    obtain ⟨i, hxi⟩ := mem_iUnion.1 (hWcov.symm ▸ mem_univ x)
    exact hxnot (mem_iUnion₂.2 ⟨i, ⟨x, hxi, hxD⟩, hxi⟩)
  have hpick : ∀ i : ι, ∃ a : α, W i ⊆ U a := fun i ↦ by
    obtain ⟨V, ⟨a, rfl⟩, hsub⟩ := hWref i
    exact ⟨a, hsub⟩
  choose aof haof using hpick
  refine ⟨aof '' J, hJcnt.image aof, fun x _ ↦ ?_⟩
  obtain ⟨i, hiJ, hxi⟩ := mem_iUnion₂.1 (hJcov.symm ▸ mem_univ x)
  exact mem_iUnion₂.2 ⟨aof i, ⟨i, hiJ, rfl⟩, haof i hxi⟩

/-- Every normal, `T₁`, metalindelöf, `ℵ₁`-collectionwise Hausdorff space containing a dense
`σ`-compact subset is Lindelöf (ZFC). -/
theorem normal_denseSigmaCompact_metalindelof_lindelof_of_alephOneCWH
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T1Space X]
    {K : ℕ → Set X} (hKc : ∀ n, IsCompact (K n)) (hKdense : Dense (⋃ n, K n))
    (hml : ∀ (𝒰 : Set (Set X)), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = Set.univ →
      ∃ (ι : Type u) (W : ι → Set X),
        (∀ i, IsOpen (W i)) ∧ (∀ i, ∃ U ∈ 𝒰, W i ⊆ U) ∧
        (∀ x : X, {i : ι | x ∈ W i}.Countable) ∧ (⋃ i, W i) = Set.univ)
    (hcwh : ∀ D : Set X, IsClosed D → DiscreteTopology D →
      #D ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1) →
      ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
        Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂)) :
    LindelofSpace X :=
  lindelofSpace_of_metalindelof_countableExtent hml fun D hDc hDdisc ↦
    @normal_denseSigmaCompact_closedDiscrete_countable_of_alephOneCWH X _ _ _ K hKc hKdense hcwh
      D hDc hDdisc

/-- A locally finite family of sets meets any compact set in only finitely many indices. -/
private lemma locallyFinite_finite_inter_compact_b12 {X : Type u} [TopologicalSpace X] {ι : Type v}
    {F : ι → Set X} (hFlf : LocallyFinite F) {K : Set X} (hKc : IsCompact K) :
    {i : ι | (K ∩ F i).Nonempty}.Finite := by
  classical
  have hnb : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {i : ι | (F i ∩ W).Nonempty}.Finite := by
    intro x
    obtain ⟨U, hU, hfin⟩ := hFlf x
    obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.1 hU
    exact ⟨W, hWo, hxW, hfin.subset fun i ⟨y, hyF, hyW⟩ ↦ ⟨y, hyF, hWU hyW⟩⟩
  choose W hWo hxW hWfin using hnb
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover W hWo fun x _ ↦ mem_iUnion.2 ⟨x, hxW x⟩
  refine (t.finite_toSet.biUnion fun x _ ↦ hWfin x).subset ?_
  rintro i ⟨y, hyK, hyF⟩
  obtain ⟨x, hxt, hyW⟩ := mem_iUnion₂.1 (ht hyK)
  exact mem_iUnion₂.2 ⟨x, hxt, y, hyF, hyW⟩

/-- In a normal, `T₁`, collectionwise Hausdorff space containing a dense union of compact sets
`(K i)_{i ∈ ι}`, every closed discrete subset `D` has cardinality at most `max #ι ℵ₀` (ZFC). -/
theorem normal_denseCompactCover_closedDiscrete_le_of_cwh
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T1Space X]
    {ι : Type u} {K : ι → Set X} (hKc : ∀ i, IsCompact (K i)) (hKdense : Dense (⋃ i, K i))
    (hcwh : ∀ D : Set X, IsClosed D → DiscreteTopology D →
      ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
        Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂))
    {D : Set X} (hDc : IsClosed D) [hDdisc : DiscreteTopology D] :
    #D ≤ max #ι (ℵ₀ : Cardinal.{u}) := by
  classical
  obtain ⟨O, hOo, hDO, hOdisj⟩ := hcwh D hDc hDdisc
  have hD_disc_fam : ∀ z : X, ∃ W : Set X, IsOpen W ∧ z ∈ W ∧
      {d : D | (({d.val} : Set X) ∩ W).Nonempty}.Subsingleton := by
    intro z
    by_cases hz : z ∈ D
    · obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 (isOpen_discrete ({⟨z, hz⟩} : Set D))
      have hzW : z ∈ W := by
        have : (⟨z, hz⟩ : D) ∈ Subtype.val ⁻¹' W := by rw [hWeq]; rfl
        exact this
      refine ⟨W, hWo, hzW, fun d₁ ⟨y₁, hy₁, hy₁W⟩ d₂ ⟨y₂, hy₂, hy₂W⟩ ↦ ?_⟩
      rw [mem_singleton_iff] at hy₁ hy₂; subst hy₁; subst hy₂
      have h1 : d₁ = ⟨z, hz⟩ := by
        have : d₁ ∈ Subtype.val ⁻¹' W := hy₁W; rwa [hWeq, mem_singleton_iff] at this
      have h2 : d₂ = ⟨z, hz⟩ := by
        have : d₂ ∈ Subtype.val ⁻¹' W := hy₂W; rwa [hWeq, mem_singleton_iff] at this
      exact h1.trans h2.symm
    · refine ⟨Dᶜ, hDc.isOpen_compl, hz, fun d ⟨y, hy, hyc⟩ _ _ ↦ ?_⟩
      rw [mem_singleton_iff] at hy; subst hy; exact (hyc d.property).elim
  obtain ⟨G, hGo, hDG, _, hGdisc⟩ :=
    normal_discrete_expansion_of_pairwiseDisjoint
      (K := fun d : D ↦ ({d.val} : Set X)) (fun _ ↦ isClosed_singleton) hD_disc_fam hOo
      (fun d _ hy ↦ by rw [mem_singleton_iff] at hy; exact hy ▸ hDO d) hOdisj
  have hGlf : LocallyFinite G := fun z ↦ by
    obtain ⟨W, hWo, hzW, hsub⟩ := hGdisc z
    exact ⟨W, hWo.mem_nhds hzW, hsub.finite⟩
  let Hit (i : ι) : Set D := {d : D | (K i ∩ G d).Nonempty}
  have hHit_fin : ∀ i, (Hit i).Finite := fun i ↦ locallyFinite_finite_inter_compact_b12 hGlf (hKc i)
  have hcov : ∀ d : D, ∃ i : ι, d ∈ Hit i := fun d ↦ by
    obtain ⟨y, hyG, hyU⟩ := hKdense.inter_open_nonempty (G d) (hGo d) ⟨d.val, hDG d rfl⟩
    obtain ⟨i, hyi⟩ := mem_iUnion.1 hyU
    exact ⟨i, y, hyi, hyG⟩
  have hsurj : Surjective (fun p : (i : ι) × Hit i ↦ p.2.val) := fun d ↦ by
    obtain ⟨i, hi⟩ := hcov d
    exact ⟨⟨i, ⟨d, hi⟩⟩, rfl⟩
  let μ : Cardinal.{u} := max #ι ℵ₀
  have hμinf : (ℵ₀ : Cardinal.{u}) ≤ μ := le_max_right _ _
  calc #D ≤ #((i : ι) × Hit i) := Cardinal.mk_le_of_surjective hsurj
    _ = Cardinal.sum (fun i : ι ↦ #(Hit i)) := Cardinal.mk_sigma _
    _ ≤ Cardinal.sum (fun _ : ι ↦ (ℵ₀ : Cardinal.{u})) :=
        Cardinal.sum_le_sum _ _ fun i ↦
          Cardinal.le_aleph0_iff_set_countable.2 (hHit_fin i).countable
    _ = #ι * ℵ₀ := by simp only [sum_const, lift_eq_id, id_eq]
    _ ≤ μ * μ := mul_le_mul' (le_max_left _ _) hμinf
    _ = μ := Cardinal.mul_eq_self hμinf

/-- **Closure-cover bound (ZFC)**: in a normal, `T₁`, collectionwise Hausdorff space `X` with a
point-countable open cover `U : ι → Set X` by sets with compact closures, for every `A : Set ι`,
`closure (⋃ i ∈ A, U i)` is covered by a subfamily `B : Set ι` of size `≤ max #A ℵ₀`. -/
theorem normal_metalindelof_closure_cover_le_of_cwh
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T1Space X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hUcov : (⋃ i, U i) = Set.univ)
    (hcwh : ∀ D : Set X, IsClosed D → DiscreteTopology D →
      ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
        Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂))
    (A : Set ι) :
    ∃ B : Set ι, closure (⋃ i ∈ A, U i) ⊆ (⋃ i ∈ B, U i) ∧ #B ≤ max #A (ℵ₀ : Cardinal.{u}) := by
  classical
  let F : Set X := closure (⋃ i ∈ A, U i)
  have hFc : IsClosed F := isClosed_closure
  have : NormalSpace F := hFc.isClosedEmbedding_subtypeVal.normalSpace
  have hFcwh : ∀ D : Set F, IsClosed D → DiscreteTopology D →
      ∃ O : D → Set F, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
        Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂) := by
    intro D hDc hDdisc
    let DX : Set X := Subtype.val '' D
    have hDXc : IsClosed DX := hFc.isClosedEmbedding_subtypeVal.isClosedMap D hDc
    have hDXdisc : DiscreteTopology DX := by
      rw [discreteTopology_iff_isOpen_singleton]
      rintro ⟨_, d, hdD, rfl⟩
      obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 (isOpen_discrete ({⟨d, hdD⟩} : Set D))
      obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.1 hWo
      refine isOpen_induced_iff.2 ⟨V, hVo, ?_⟩
      ext ⟨_, e, heD, rfl⟩
      simp only [mem_preimage, mem_singleton_iff]
      have heW : e ∈ W ↔ e ∈ Subtype.val ⁻¹' V := by rw [hVeq]
      have hed : (⟨e, heD⟩ : D) ∈ Subtype.val ⁻¹' W ↔ (⟨e, heD⟩ : D) = ⟨d, hdD⟩ := by
        rw [hWeq, mem_singleton_iff]
      constructor
      · intro heV
        have hEq := hed.1 (heW.2 heV)
        exact Subtype.ext (congrArg (fun p : D ↦ p.val.val) hEq)
      · intro hEq
        have heqF : e = d := Subtype.ext (congrArg (fun p : DX ↦ p.val) hEq)
        have heqD : (⟨e, heD⟩ : D) = ⟨d, hdD⟩ := Subtype.ext heqF
        exact heW.1 (hed.2 heqD)
    obtain ⟨O, hOo, hDO, hOdisj⟩ := hcwh DX hDXc hDXdisc
    refine ⟨fun d ↦ Subtype.val ⁻¹' O ⟨d.val.val, d.val, d.property, rfl⟩,
      fun d ↦ (hOo _).preimage continuous_subtypeVal,
      fun d ↦ hDO ⟨d.val.val, d.val, d.property, rfl⟩,
      fun d₁ d₂ hne ↦ (hOdisj fun h ↦
        hne (Subtype.ext (Subtype.ext (congrArg (fun p : DX ↦ p.val) h)))).preimage _⟩
  let KF : A → Set F := fun i ↦ Subtype.val ⁻¹' closure (U i.val)
  have hKFc : ∀ i : A, IsCompact (KF i) := fun i ↦ by
    have hcl : IsClosed (Subtype.val '' KF i) :=
      hFc.isClosedEmbedding_subtypeVal.isClosedMap _
        (isClosed_closure.preimage continuous_subtypeVal)
    exact hFc.isClosedEmbedding_subtypeVal.isInducing.isCompact_iff.2
      ((hUcomp i.val).of_isClosed_subset hcl (image_preimage_subset _ _))
  have hKFdense : Dense (⋃ i : A, KF i) := by
    rw [dense_iff_closure_eq]
    refine eq_univ_of_forall fun ⟨x, hxF⟩ ↦ ?_
    rw [mem_closure_iff]
    intro W hWo hxW
    obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hWo
    obtain ⟨y, hyV, hyU⟩ := mem_closure_iff.1 hxF V hVo hxW
    obtain ⟨i, hiA, hyi⟩ := mem_iUnion₂.1 hyU
    have hyF : y ∈ F := subset_closure (mem_iUnion₂.2 ⟨i, hiA, hyi⟩)
    exact ⟨⟨y, hyF⟩, hyV, mem_iUnion.2 ⟨⟨i, hiA⟩, subset_closure hyi⟩⟩
  let Pfam : Set (Set F) := {D : Set F | ∀ i : ι, ((Subtype.val ⁻¹' U i : Set F) ∩ D).Subsingleton}
  obtain ⟨D, hDP, hDmax⟩ := zorn_subset Pfam fun c hc hch ↦ by
    refine ⟨⋃₀ c, fun i x hx y hy ↦ ?_, fun s hs ↦ subset_sUnion_of_mem hs⟩
    obtain ⟨s₁, hs₁c, hxs₁⟩ := mem_sUnion.1 hx.2
    obtain ⟨s₂, hs₂c, hys₂⟩ := mem_sUnion.1 hy.2
    rcases hch.total hs₁c hs₂c with h12 | h21
    · exact hc hs₂c i ⟨hx.1, h12 hxs₁⟩ ⟨hy.1, hys₂⟩
    · exact hc hs₁c i ⟨hx.1, hxs₁⟩ ⟨hy.1, h21 hys₂⟩
  have hDc : IsClosed D := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hxD
    obtain ⟨i, hxi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ x.val)
    by_cases hne : ((Subtype.val ⁻¹' U i : Set F) ∩ D).Nonempty
    · obtain ⟨d, hdW, hdD⟩ := hne
      refine Filter.mem_of_superset
        ((((hUo i).preimage continuous_subtypeVal).sdiff isClosed_singleton).mem_nhds
          ⟨hxi, fun h ↦ hxD (h ▸ hdD)⟩)
        fun y ⟨hyW, hyd⟩ hyD ↦ hyd (hDP i ⟨hyW, hyD⟩ ⟨hdW, hdD⟩)
    · exact Filter.mem_of_superset
        (((hUo i).preimage continuous_subtypeVal).mem_nhds hxi)
        fun y hyW hyD ↦ hne ⟨y, hyW, hyD⟩
  have hDdisc : DiscreteTopology D := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro d
    obtain ⟨i, hdi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ d.val.val)
    refine isOpen_induced_iff.2 ⟨Subtype.val ⁻¹' U i, (hUo i).preimage continuous_subtypeVal, ?_⟩
    ext e
    exact ⟨fun heW ↦ Subtype.ext (hDP i ⟨heW, e.property⟩ ⟨hdi, d.property⟩), fun h ↦ h ▸ hdi⟩
  have hDle : #D ≤ max #A (ℵ₀ : Cardinal.{u}) :=
    normal_denseCompactCover_closedDiscrete_le_of_cwh hKFc hKFdense hFcwh hDc
  let B : Set ι := ⋃ d ∈ D, {i : ι | d.val ∈ U i}
  refine ⟨B, fun x hxF ↦ ?_, ?_⟩
  · by_contra hxnot
    have hno : ∀ i : ι, x ∈ U i → Disjoint (Subtype.val ⁻¹' U i : Set F) D := fun i hxi ↦ by
      rw [disjoint_left]
      intro d hdU hdD
      exact hxnot (mem_iUnion₂.2 ⟨i, mem_iUnion₂.2 ⟨d, hdD, hdU⟩, hxi⟩)
    have hins : insert ⟨x, hxF⟩ D ∈ Pfam := by
      intro i a ha b hb
      rcases ha.2 with rfl | haD
      · rcases hb.2 with rfl | hbD
        · rfl
        · exact (disjoint_left.1 (hno i ha.1) hb.1 hbD).elim
      · rcases hb.2 with rfl | hbD
        · exact (disjoint_left.1 (hno i hb.1) ha.1 haD).elim
        · exact hDP i ⟨ha.1, haD⟩ ⟨hb.1, hbD⟩
    have hxD : (⟨x, hxF⟩ : F) ∈ D := (hDmax hins (subset_insert _ D)) (mem_insert _ D)
    obtain ⟨i, hxi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ x)
    exact hxnot (mem_iUnion₂.2 ⟨i, mem_iUnion₂.2 ⟨⟨x, hxF⟩, hxD, hxi⟩, hxi⟩)
  · let μ : Cardinal.{u} := max #A ℵ₀
    have hμinf : (ℵ₀ : Cardinal.{u}) ≤ μ := le_max_right _ _
    have hBeq : B = ⋃ d : D, {i : ι | d.val.val ∈ U i} := by ext i; simp only [iUnion_coe_set,
        mem_iUnion, mem_ofPred_eq, exists_prop, exists_and_right, B]
    rw [hBeq]
    calc #(⋃ d : D, {i : ι | d.val.val ∈ U i} : Set ι)
        ≤ Cardinal.sum (fun d : D ↦ #({i : ι | d.val.val ∈ U i} : Set ι)) :=
          Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : D ↦ (ℵ₀ : Cardinal.{u})) :=
          Cardinal.sum_le_sum _ _ fun d ↦
            Cardinal.le_aleph0_iff_set_countable.2 (hUpc d.val.val)
      _ = #D * ℵ₀ := by simp only [sum_const, lift_eq_id, id_eq]
      _ ≤ μ * μ := mul_le_mul' hDle hμinf
      _ = μ := Cardinal.mul_eq_self hμinf

/-! ## Part 2: Full Balogh–Fleissner–Shelah ZFC paracompactness theorem (`cwH ⇒ paracompact`) -/

/-- A topological space partitioned into pairwise disjoint clopen paracompact subspaces is
paracompact (ZFC). -/
theorem paracompactSpace_of_clopen_paracompact_partition {X : Type u} [TopologicalSpace X]
    {ι : Type v} {P : ι → Set X}
    (hPclopen : ∀ i, IsClopen (P i))
    (hPdisj : Pairwise fun i j ↦ Disjoint (P i) (P j))
    (hPcov : (⋃ i, P i) = Set.univ)
    (hPpara : ∀ i, ParacompactSpace (P i)) :
    ParacompactSpace X := by
  classical
  refine ⟨fun α s hs hcov ↦ ?_⟩
  have hpiece : ∀ i : ι, ∃ (β : Type u) (t : β → Set X),
      (∀ b, IsOpen (t b)) ∧
      (∀ b, t b ⊆ P i) ∧
      (⋃ b, t b) = P i ∧
      LocallyFinite t ∧
      (∀ b, ∃ a : α, t b ⊆ s a) := by
    intro i
    have : ParacompactSpace (P i) := hPpara i
    have hcovP : (⋃ a : α, (Subtype.val ⁻¹' s a : Set (P i))) = Set.univ := by
      ext ⟨x, _⟩
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      exact mem_iUnion.1 (hcov.symm ▸ mem_univ x)
    obtain ⟨β, t₀, ht₀o, ht₀cov, ht₀lf, ht₀ref⟩ :=
      ParacompactSpace.locallyFinite_refinement α (fun a ↦ (Subtype.val ⁻¹' s a : Set (P i)))
        (fun a ↦ (hs a).preimage continuous_subtypeVal) hcovP
    let t : β → Set X := fun b ↦ Subtype.val '' t₀ b
    refine ⟨β, t, fun b ↦ (hPclopen i).isOpen.isOpenMap_subtypeVal _ (ht₀o b),
      fun b ↦ Subtype.coe_image_subset (P i) _, ?_, ?_, ?_⟩
    · ext x
      simp only [t, mem_iUnion, mem_image, Subtype.exists, exists_and_right, exists_eq_right]
      constructor
      · rintro ⟨_, hxP, _⟩; exact hxP
      · intro hxP
        obtain ⟨b, hb⟩ := mem_iUnion.1 (ht₀cov.symm ▸ mem_univ (⟨x, hxP⟩ : P i))
        exact ⟨b, hxP, hb⟩
    · intro x
      by_cases hxP : x ∈ P i
      · obtain ⟨W, hWnhd, hWfin⟩ := ht₀lf ⟨x, hxP⟩
        obtain ⟨V, hVW, hVo, hxV⟩ := mem_nhds_iff.1 hWnhd
        let O : Set X := Subtype.val '' V
        have hOo : IsOpen O := (hPclopen i).isOpen.isOpenMap_subtypeVal _ hVo
        refine ⟨O, hOo.mem_nhds ⟨⟨x, hxP⟩, hxV, rfl⟩, hWfin.subset ?_⟩
        rintro b ⟨y, hyb, ⟨z, hzV, rfl⟩⟩
        obtain ⟨w, hwb, hwy⟩ := hyb
        exact ⟨z, (Subtype.ext hwy) ▸ hwb, hVW hzV⟩
      · refine ⟨(P i)ᶜ, (hPclopen i).isClosed.isOpen_compl.mem_nhds hxP, finite_empty.subset ?_⟩
        rintro b ⟨y, hyb, hyc⟩
        exact hyc (Subtype.coe_image_subset (P i) _ hyb)
    · intro b
      obtain ⟨a, ha⟩ := ht₀ref b
      refine ⟨a, ?_⟩
      rintro _ ⟨z, hzb, rfl⟩
      exact ha hzb
  choose β t hto htsub htcov htlf htref using hpiece
  -- Restrict to nonempty pieces to keep the refinement index in `Type u`!
  let Pset : Set (Set X) := {S : Set X | S.Nonempty ∧ ∃ i : ι, P i = S}
  have hpickI : ∀ S : Pset, ∃ i : ι, P i = S.val := fun S ↦ S.property.2
  choose iof hiof using hpickI
  let γ : Type u := (S : Pset) × β (iof S)
  let T : γ → Set X := fun p ↦ t (iof p.1) p.2
  refine ⟨γ, T, fun p ↦ hto (iof p.1) p.2, ?_, ?_, fun p ↦ htref (iof p.1) p.2⟩
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    obtain ⟨i, hxi⟩ := mem_iUnion.1 (hPcov.symm ▸ mem_univ x)
    let S : Pset := ⟨P i, ⟨x, hxi⟩, i, rfl⟩
    have hxS : x ∈ P (iof S) := (hiof S).symm ▸ hxi
    have hxU : x ∈ ⋃ b, t (iof S) b := by rw [htcov (iof S)]; exact hxS
    obtain ⟨b, hb⟩ := mem_iUnion.1 hxU
    exact ⟨⟨S, b⟩, hb⟩
  · intro x
    obtain ⟨i₀, hxi₀⟩ := mem_iUnion.1 (hPcov.symm ▸ mem_univ x)
    let S₀ : Pset := ⟨P i₀, ⟨x, hxi₀⟩, i₀, rfl⟩
    obtain ⟨O, hOnhd, hOfin⟩ := htlf (iof S₀) x
    refine ⟨O ∩ P (iof S₀),
      Filter.inter_mem hOnhd ((hPclopen (iof S₀)).isOpen.mem_nhds ((hiof S₀).symm ▸ hxi₀)), ?_⟩
    refine (hOfin.image fun b ↦ (⟨S₀, b⟩ : γ)).subset ?_
    rintro ⟨S, b⟩ ⟨y, hyb, hyO, hyS₀⟩
    have hSS₀ : S = S₀ := by
      apply Subtype.ext
      rw [← hiof S, ← hiof S₀]
      by_contra hne
      have hneI : iof S ≠ iof S₀ := fun h ↦ hne (congrArg P h)
      exact disjoint_left.1 (hPdisj hneI) (htsub (iof S) b hyb) hyS₀
    subst hSS₀
    exact ⟨b, ⟨y, hyb, hyO⟩, rfl⟩

section RegularAndSingularInduction

private lemma isRegularCardinalOrder_ord_toType {κ : Cardinal.{u}} (hreg : κ.IsRegular) :
    IsRegularCardinalOrder κ.ord.ToType :=
  ⟨by rw [Ordinal.type_toType, Ordinal.cof_toType, hreg.cof_ord]⟩

private lemma cof_ord_toType_eq {κ : Cardinal.{u}} (hreg : κ.IsRegular) :
    Order.cof κ.ord.ToType = κ := by
  rw [Ordinal.cof_toType, hreg.cof_ord]

private lemma noMaxOrder_ord_toType {κ : Cardinal.{u}} (hκinf : ℵ₀ ≤ κ) :
    NoMaxOrder κ.ord.ToType := by
  have hlim : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf
  refine ⟨fun a ↦ ?_⟩
  let o : Ordinal.{u} := (Ordinal.ToType.mk.symm a : Ordinal.{u})
  have ho : o < κ.ord := (Ordinal.ToType.mk.symm a).property
  refine ⟨Ordinal.ToType.mk ⟨Order.succ o, hlim.succ_lt ho⟩, ?_⟩
  rw [← Ordinal.ToType.mk.symm.strictMono.lt_iff_lt, OrderIso.symm_apply_apply]
  exact Subtype.mk_lt_mk.2 (Order.lt_succ o)

private lemma isClub_limitStages_ord {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular) :
    IsClub {l : κ.ord.ToType | IsSuccLimit l} := by
  have hlim : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf.le
  have : NoMaxOrder κ.ord.ToType := noMaxOrder_ord_toType hκinf.le
  have hne : Nonempty κ.ord.ToType := ⟨Ordinal.ToType.mk ⟨0, hlim.bot_lt⟩⟩
  let := SuccOrder.ofLinearWellFoundedLT κ.ord.ToType
  refine ⟨?_, ?_⟩
  · intro t ht htne _ a ha
    change IsSuccLimit a
    rw [Order.isSuccLimit_iff]
    refine ⟨?_, fun b hba ↦ ?_⟩
    · intro hmin
      obtain ⟨c, hc⟩ := htne
      have hca : c ≤ a := ha.1 hc
      have hac : a ≤ c := hmin hca
      have heq : c = a := le_antisymm hca hac
      exact (ht hc).not_isMin (heq ▸ hmin)
    · obtain ⟨c, hc, hbc, hca⟩ := ha.exists_between hba.lt
      rcases hca.eq_or_lt with rfl | hlt
      · exact (ht hc).isSuccPrelimit b hba
      · exact hba.2 hbc hlt
  · intro a
    let step : κ.ord.ToType → κ.ord.ToType := fun x ↦ Order.succ x
    have hstep_lt : ∀ x : κ.ord.ToType, x < step x := fun x ↦ Order.lt_succ x
    have hmono : StrictMono fun n : ℕ ↦ step^[n] a :=
      strictMono_nat_of_lt_succ fun n ↦ by
        rw [Function.iterate_succ_apply']
        exact hstep_lt _
    have hbdd : BddAbove (range fun n : ℕ ↦ step^[n] a) := by
      by_contra hnb
      rw [← not_isCofinal_iff_bddAbove, not_not] at hnb
      have hle : Order.cof κ.ord.ToType ≤ #(range fun n : ℕ ↦ step^[n] a) := Order.cof_le hnb
      rw [cof_ord_toType_eq hreg] at hle
      have hcnt : #(range fun n : ℕ ↦ step^[n] a) ≤ (ℵ₀ : Cardinal.{u}) :=
        Cardinal.le_aleph0_iff_set_countable.2 (countable_range _)
      exact hκinf.not_ge (hle.trans hcnt)
    let Ubs : Set κ.ord.ToType := upperBounds (range fun n : ℕ ↦ step^[n] a)
    let l : κ.ord.ToType := wellFounded_lt.min Ubs hbdd
    have hl_ub : l ∈ Ubs := wellFounded_lt.min_mem Ubs hbdd
    have hlub : IsLUB (range fun n : ℕ ↦ step^[n] a) l :=
      ⟨hl_ub, fun x hx ↦ le_of_not_gt (wellFounded_lt.not_lt_min Ubs hx)⟩
    refine ⟨l, (Order.isSuccLimit_iff l).2 ⟨?_, fun b hbl ↦ ?_⟩, hlub.1 ⟨0, rfl⟩⟩
    · intro hmin
      have h0 : a ≤ l := hlub.1 ⟨0, rfl⟩
      have h1 : step a ≤ l := hlub.1 ⟨1, rfl⟩
      have hle : l ≤ a := hmin h0
      exact (hstep_lt a).not_ge (h1.trans hle)
    · obtain ⟨_, ⟨n, rfl⟩, hbn, _⟩ := hlub.exists_between hbl.lt
      exact hbl.2 (hbn.trans (hmono (Nat.lt_succ_self n)))
        (lt_of_lt_of_le (hmono (Nat.lt_succ_self (n + 1))) (hlub.1 ⟨n + 2, rfl⟩))

private lemma mk_Iio_ord_lt {κ : Cardinal.{u}} (α : κ.ord.ToType) :
    #(Iio α : Set κ.ord.ToType) < κ := by
  have h1 : #(Iio α : Set κ.ord.ToType) = (Ordinal.ToType.mk.symm α : Ordinal.{u}).card := by
    let e : (Iio α : Set κ.ord.ToType) ≃ (Ordinal.ToType.mk.symm α : Ordinal.{u}).ToType :=
      { toFun := fun ⟨β, hβ⟩ ↦ Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm β).val,
          Ordinal.ToType.mk.symm.strictMono hβ⟩
        invFun := fun γ ↦ ⟨Ordinal.ToType.mk ⟨(Ordinal.ToType.mk.symm γ).val,
          show (Ordinal.ToType.mk.symm γ).val < κ.ord from
            lt_trans (Ordinal.ToType.mk.symm γ).property (Ordinal.ToType.mk.symm α).property⟩, by
          change Ordinal.ToType.mk _ < α
          rw [← Ordinal.ToType.mk.symm.strictMono.lt_iff_lt, OrderIso.symm_apply_apply]
          exact Subtype.mk_lt_mk.2 (Ordinal.ToType.mk.symm γ).property⟩
        left_inv := fun ⟨β, _⟩ ↦ by ext; simp only [OrderIso.symm_apply_apply, Subtype.coe_eta,
            OrderIso.apply_symm_apply]
        right_inv := fun γ ↦ by ext; simp }
    rw [Cardinal.mk_congr e, Cardinal.mk_toType]
  rw [h1]
  exact Cardinal.lt_ord.1 (Ordinal.ToType.mk.symm α).property

private lemma mk_Iic_ord_lt {κ : Cardinal.{u}} (hκinf : ℵ₀ ≤ κ) (α : κ.ord.ToType) :
    #(Iic α : Set κ.ord.ToType) < κ := by
  have hEq : (Iic α : Set κ.ord.ToType) = insert α (Iio α) := by ext β; simp only [mem_Iic,
      le_iff_eq_or_lt, insert_Iio]
  rw [hEq]
  calc #(insert α (Iio α) : Set κ.ord.ToType)
      ≤ #(Iio α : Set κ.ord.ToType) + 1 := Cardinal.mk_insert_le
    _ < κ := Cardinal.add_lt_of_lt hκinf (mk_Iio_ord_lt α) (one_lt_aleph0.trans_le hκinf)

/-- Closed subspace preserves `NormalSpace`, `T2Space`, `cwH`, and compact-closure point-countable
covers. -/
private lemma closedSubspace_cwh {X : Type u} [TopologicalSpace X]
    (hcwh : ∀ D : Set X, IsClosed D → DiscreteTopology D →
      ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
        Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂))
    {F : Set X} (hFc : IsClosed F) :
    ∀ D : Set F, IsClosed D → DiscreteTopology D →
      ∃ O : D → Set F, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
        Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂) := by
  intro D hDc hDdisc
  let DX : Set X := Subtype.val '' D
  have hDXc : IsClosed DX := hFc.isClosedEmbedding_subtypeVal.isClosedMap D hDc
  have hDXdisc : DiscreteTopology DX := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, d, hdD, rfl⟩
    obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 (isOpen_discrete ({⟨d, hdD⟩} : Set D))
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.1 hWo
    refine isOpen_induced_iff.2 ⟨V, hVo, ?_⟩
    ext ⟨_, e, heD, rfl⟩
    simp only [mem_preimage, mem_singleton_iff]
    have heW : e ∈ W ↔ e ∈ Subtype.val ⁻¹' V := by rw [hVeq]
    have hed : (⟨e, heD⟩ : D) ∈ Subtype.val ⁻¹' W ↔ (⟨e, heD⟩ : D) = ⟨d, hdD⟩ := by
      rw [hWeq, mem_singleton_iff]
    constructor
    · intro heV
      exact Subtype.ext (congrArg (fun p : D ↦ p.val.val) (hed.1 (heW.2 heV)))
    · intro hEq
      have heqF : e = d := Subtype.ext (congrArg (fun p : DX ↦ p.val) hEq)
      exact heW.1 (hed.2 (Subtype.ext heqF))
  obtain ⟨O, hOo, hDO, hOdisj⟩ := hcwh DX hDXc hDXdisc
  exact ⟨fun d ↦ Subtype.val ⁻¹' O ⟨d.val.val, d.val, d.property, rfl⟩,
    fun d ↦ (hOo _).preimage continuous_subtypeVal,
    fun d ↦ hDO ⟨d.val.val, d.val, d.property, rfl⟩,
    fun d₁ d₂ hne ↦ (hOdisj fun h ↦
      hne (Subtype.ext (Subtype.ext (congrArg (fun p : DX ↦ p.val) h)))).preimage _⟩

/-- Helper: build the continuous `κ`-filtration `A : κ.ord.ToType → Set ι` for a regular
uncountable cardinal `κ`. -/
private lemma regular_filtration_exists
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular)
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hUcov : (⋃ i, U i) = Set.univ)
    (hι : #ι ≤ κ)
    (hcwh : ∀ D : Set X, IsClosed D → DiscreteTopology D →
      ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
        Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂)) :
    ∃ A : κ.ord.ToType → Set ι,
      Monotone A ∧
      (∀ α, #(A α) < κ) ∧
      (∀ l, IsSuccLimit l → A l = ⋃ β : Iio l, A β.val) ∧
      (⋃ α, A α) = Set.univ ∧
      (∀ α β, α < β → closure (⋃ i ∈ A α, U i) ⊆ ⋃ i ∈ A β, U i) := by
  classical
  let I := κ.ord.ToType
  have hlim : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf.le
  have : Nonempty I := ⟨Ordinal.ToType.mk ⟨0, hlim.bot_lt⟩⟩
  let := SuccOrder.ofLinearWellFoundedLT I
  let := WellFoundedLT.toOrderBot I
  have : NoMaxOrder I := noMaxOrder_ord_toType hκinf.le
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 (hIcard ▸ hι : #ι ≤ #I)
  let clCov (S : Set ι) : Set ι :=
    Classical.choose (normal_metalindelof_closure_cover_le_of_cwh hUo hUcomp hUpc hUcov hcwh S)
  have hclCov_sub (S : Set ι) : closure (⋃ i ∈ S, U i) ⊆ ⋃ i ∈ clCov S, U i :=
    (Classical.choose_spec
      (normal_metalindelof_closure_cover_le_of_cwh hUo hUcomp hUpc hUcov hcwh S)).1
  have hclCov_card (S : Set ι) : #(clCov S) ≤ max #S ℵ₀ :=
    (Classical.choose_spec
      (normal_metalindelof_closure_cover_le_of_cwh hUo hUcomp hUpc hUcov hcwh S)).2
  let recStep (α : I) (f : ∀ β < α, Set ι) : Set ι :=
    if α = ⊥ then ∅
    else if hsucc : ∃ β : I, α = Order.succ β then
      let β := hsucc.choose
      let prev := f β (hsucc.choose_spec ▸ Order.lt_succ β)
      prev ∪ clCov prev ∪ (e ⁻¹' {β})
    else ⋃ β : Iio α, f β.val β.property
  let A : I → Set ι := wellFounded_lt.fix recStep
  have hA_eq (α : I) : A α = recStep α (fun β _ ↦ A β) := wellFounded_lt.fix_eq recStep α
  have hA_bot : A ⊥ = ∅ := by rw [hA_eq ⊥]; simp only [iUnion_coe_set, mem_Iio, ↓reduceIte, recStep]
  have hA_succ (β : I) : A (Order.succ β) = A β ∪ clCov (A β) ∪ (e ⁻¹' {β}) := by
    have h0 : Order.succ β ≠ ⊥ := ne_of_gt (lt_of_le_of_lt bot_le (Order.lt_succ β))
    have hsucc : ∃ γ : I, Order.succ β = Order.succ γ := ⟨β, rfl⟩
    have hγ : hsucc.choose = β := (Order.succ_eq_succ_iff.1 hsucc.choose_spec).symm
    rw [hA_eq (Order.succ β)]
    simp only [recStep, h0, ↓reduceIte, ↓reduceDIte, hsucc, hγ]
  have hA_lim (l : I) (hl : IsSuccLimit l) : A l = ⋃ β : Iio l, A β.val := by
    have h0 : l ≠ ⊥ := (Order.isSuccLimit_iff_of_orderBot.1 hl).1
    have hns : ¬∃ β : I, l = Order.succ β := by
      rintro ⟨β, rfl⟩
      exact hl.isSuccPrelimit β (Order.covBy_succ_of_not_isMax (not_isMax β))
    rw [hA_eq l]
    simp only [recStep, h0, hns, ↓reduceIte, ↓reduceDIte]
  have hA_mono : Monotone A := by
    intro α β hab
    induction β using WellFoundedLT.induction with
    | ind β ih =>
      rcases hab.eq_or_lt with rfl | hlt
      · exact Subset.rfl
      · by_cases hbot : β = ⊥
        · exact (not_lt_bot (hbot ▸ hlt)).elim
        · by_cases hsucc : ∃ γ : I, β = Order.succ γ
          · obtain ⟨γ, rfl⟩ := hsucc
            rw [hA_succ γ]
            exact (ih γ (Order.lt_succ γ) (Order.le_of_lt_succ hlt)).trans
              (subset_union_left.trans subset_union_left)
          · have hlimβ : IsSuccLimit β :=
              Order.isSuccLimit_iff_of_orderBot.2
                ⟨hbot, Order.isSuccPrelimit_of_succ_ne fun γ hEq ↦ hsucc ⟨γ, hEq.symm⟩⟩
            rw [hA_lim β hlimβ]
            exact subset_iUnion (fun γ : Iio β ↦ A γ.val) ⟨α, hlt⟩
  have hA_card : ∀ α : I, #(A α) < κ := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      by_cases hbot : α = ⊥
      · subst hbot
        rw [hA_bot]
        simp only [Cardinal.mk_eq_zero]
        exact Cardinal.aleph0_pos.trans hκinf
      · by_cases hsucc : ∃ β : I, α = Order.succ β
        · obtain ⟨β, rfl⟩ := hsucc
          rw [hA_succ β]
          have hβ : #(A β) < κ := ih β (Order.lt_succ β)
          have hcl : #(clCov (A β)) < κ := (hclCov_card (A β)).trans_lt (max_lt hβ hκinf)
          have hpre : #(e ⁻¹' ({β} : Set I) : Set ι) ≤ 1 := by
            have hsub : (e ⁻¹' ({β} : Set I) : Set ι).Subsingleton := fun a ha b hb ↦
              e.injective (ha.trans hb.symm)
            exact Cardinal.mk_le_one_iff_set_subsingleton.2 hsub
          have h1lt : (1 : Cardinal.{u}) < κ := one_lt_aleph0.trans hκinf
          calc #(A β ∪ clCov (A β) ∪ e ⁻¹' {β} : Set ι)
              ≤ #(A β ∪ clCov (A β) : Set ι) + #(e ⁻¹' {β} : Set ι) := Cardinal.mk_union_le _ _
            _ ≤ (#(A β) + #(clCov (A β))) + 1 := add_le_add (Cardinal.mk_union_le _ _) hpre
            _ < κ := Cardinal.add_lt_of_lt hκinf.le (Cardinal.add_lt_of_lt hκinf.le hβ hcl) h1lt
        · have hlimα : IsSuccLimit α :=
            Order.isSuccLimit_iff_of_orderBot.2
              ⟨hbot, Order.isSuccPrelimit_of_succ_ne fun γ hEq ↦ hsucc ⟨γ, hEq.symm⟩⟩
          rw [hA_lim α hlimα]
          have hIio_lt : #(Iio α : Set I) < κ := mk_Iio_ord_lt α
          have hsup_lt : (⨆ β : Iio α, #(A β.val)) < κ :=
            Cardinal.iSup_lt_of_lt_cof_ord (f := fun β : Iio α ↦ #(A β.val))
              (a := κ) (by rw [hreg.cof_ord]; exact hIio_lt) (fun β ↦ ih β.val β.property)
          exact (Cardinal.mk_iUnion_le _).trans_lt
            (Cardinal.mul_lt_of_lt hκinf.le hIio_lt hsup_lt)
  have hA_cov : (⋃ α : I, A α) = Set.univ :=
    eq_univ_of_forall fun i ↦
      mem_iUnion.2 ⟨Order.succ (e i), by rw [hA_succ (e i)]; exact Or.inr rfl⟩
  refine ⟨A, hA_mono, hA_card, hA_lim, hA_cov, fun α β hlt ↦ ?_⟩
  exact (hclCov_sub (A α)).trans
    (biUnion_subset_biUnion_left ((subset_union_right.trans subset_union_left).trans
      (by rw [← hA_succ α]; exact hA_mono (Order.succ_le_of_lt hlt))))

/-- Helper: in a regular-cardinal filtration by a point-countable open cover, the set of limit
stages whose boundary meets the closure of earlier boundary points is nonstationary. -/
private lemma regular_boundary_acc_nonstationary
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular)
    {X : Type u} [TopologicalSpace X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hUcov : (⋃ i, U i) = Set.univ)
    {A : κ.ord.ToType → Set ι}
    (hA_mono : Monotone A)
    (hA_cov : (⋃ α, A α) = Set.univ)
    {S : Set κ.ord.ToType} {x : κ.ord.ToType → X} :
    ¬IsStationary {l : κ.ord.ToType | IsSuccLimit l ∧
      ((closure (⋃ i ∈ A l, U i) \ ⋃ i ∈ A l, U i) ∩ closure (x '' (S ∩ Iio l))).Nonempty} := by
  classical
  let I := κ.ord.ToType
  have : IsRegularCardinalOrder I := isRegularCardinalOrder_ord_toType hreg
  have hlim : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf.le
  have hI_cof : Order.cof I = κ := cof_ord_toType_eq hreg
  have hI_cof_ne : Order.cof I ≠ ℵ₀ := by rw [hI_cof]; exact hκinf.ne'
  have : Nonempty I := ⟨Ordinal.ToType.mk ⟨0, hlim.bot_lt⟩⟩
  let := WellFoundedLT.toOrderBot I
  have : NoMaxOrder I := noMaxOrder_ord_toType hκinf.le
  let V (α : I) : Set X := ⋃ i ∈ A α, U i
  have hVmono : Monotone V := fun _ _ h ↦ biUnion_subset_biUnion_left (hA_mono h)
  let T : Set I :=
    {l : I | IsSuccLimit l ∧ ((closure (V l) \ V l) ∩ closure (x '' (S ∩ Iio l))).Nonempty}
  change ¬IsStationary T
  intro hTstat
  have hpick : ∀ l : T, ∃ (y : X) (i : ι) (α : I),
      y ∈ closure (V l.val) \ V l.val ∧ y ∈ U i ∧ α ∈ S ∧ α < l.val ∧ x α ∈ U i := by
    intro l
    obtain ⟨y, hyB, hycl⟩ := l.property.2
    obtain ⟨i, hyi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ y)
    obtain ⟨_, hzU, α, ⟨hαS, hαl⟩, rfl⟩ := mem_closure_iff.1 hycl (U i) (hUo i) hyi
    exact ⟨y, i, α, hyB, hyi, hαS, hαl, hzU⟩
  choose yT iT αT hyTB hyTU hαTS hαTlt hxαU using hpick
  let reg : I → I := fun l ↦ if h : l ∈ T then αT ⟨l, h⟩ else ⊥
  obtain ⟨α₀, hα₀stat⟩ := exists_isStationary_preimage_singleton hI_cof_ne hTstat
    (f := reg) fun l hl ↦ by simp only [reg, hl, ↓reduceDIte]; exact hαTlt ⟨l, hl⟩
  let T' : Set I := T ∩ reg ⁻¹' {α₀}
  have hγ_ex : ∀ i : ι, ∃ γ : I, U i ⊆ V γ := fun i ↦ by
    obtain ⟨γ, hiγ⟩ := mem_iUnion.1 (hA_cov.symm ▸ mem_univ i)
    exact ⟨γ, subset_biUnion_of_mem hiγ⟩
  choose γU hγU using hγ_ex
  have hsub : T' ⊆ ⋃ i ∈ {i : ι | x α₀ ∈ U i}, Iic (γU i) := by
    intro l ⟨hlT, hregEq⟩
    have hEq : αT ⟨l, hlT⟩ = α₀ := by
      have : reg l = α₀ := hregEq
      simpa only [reg, hlT, ↓reduceDIte] using this
    have hx₀U : x α₀ ∈ U (iT ⟨l, hlT⟩) := hEq ▸ hxαU ⟨l, hlT⟩
    refine mem_iUnion₂.2 ⟨iT ⟨l, hlT⟩, hx₀U, ?_⟩
    change l ≤ γU (iT ⟨l, hlT⟩)
    by_contra hgt; push Not at hgt
    exact (hyTB ⟨l, hlT⟩).2 (hVmono hgt.le (hγU (iT ⟨l, hlT⟩) (hyTU ⟨l, hlT⟩)))
  have himg_lt : #(γU '' {i : ι | x α₀ ∈ U i}) < Order.cof I := by
    rw [hI_cof]
    exact (Cardinal.le_aleph0_iff_set_countable.2 ((hUpc (x α₀)).image γU)).trans_lt hκinf
  obtain ⟨M, hM⟩ := not_isCofinal_iff_bddAbove.1 fun hcof ↦ himg_lt.not_ge (Order.cof_le hcof)
  obtain ⟨l, hlT', hlM⟩ := hα₀stat (isClub_Ioi M)
  obtain ⟨i, hi, hle⟩ := mem_iUnion₂.1 (hsub hlT')
  exact (show M < l from hlM).not_ge (le_trans hle (hM ⟨i, hi, rfl⟩))

/-- Helper: generalized Fodor pressing-down shows the limit boundary set `S` is nonstationary. -/
private lemma regular_nonstationary_boundary
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular)
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hUcov : (⋃ i, U i) = Set.univ)
    (hcwh : ∀ D : Set X, IsClosed D → DiscreteTopology D →
      ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
        Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂))
    {A : κ.ord.ToType → Set ι}
    (hA_mono : Monotone A)
    (hA_card : ∀ α, #(A α) < κ)
    (hA_lim : ∀ l, IsSuccLimit l → A l = ⋃ β : Iio l, A β.val)
    (hA_cov : (⋃ α, A α) = Set.univ)
    (hVcl : ∀ α β, α < β → closure (⋃ i ∈ A α, U i) ⊆ ⋃ i ∈ A β, U i) :
    ¬IsStationary {l : κ.ord.ToType | IsSuccLimit l ∧
      (closure (⋃ i ∈ A l, U i) \ ⋃ i ∈ A l, U i).Nonempty} := by
  classical
  let I := κ.ord.ToType
  have : IsRegularCardinalOrder I := isRegularCardinalOrder_ord_toType hreg
  have hlim : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf.le
  have hI_cof : Order.cof I = κ := cof_ord_toType_eq hreg
  have hI_cof_ne : Order.cof I ≠ ℵ₀ := by rw [hI_cof]; exact hκinf.ne'
  have : Nonempty I := ⟨Ordinal.ToType.mk ⟨0, hlim.bot_lt⟩⟩
  let := WellFoundedLT.toOrderBot I
  have : NoMaxOrder I := noMaxOrder_ord_toType hκinf.le
  let V (α : I) : Set X := ⋃ i ∈ A α, U i
  have hVo (α : I) : IsOpen (V α) := isOpen_biUnion fun i _ ↦ hUo i
  have hVmono : Monotone V := fun _ _ h ↦ biUnion_subset_biUnion_left (hA_mono h)
  have hVlim (l : I) (hl : IsSuccLimit l) : V l = ⋃ α : Iio l, V α.val := by
    ext x
    simp only [V, hA_lim l hl, mem_iUnion]
    exact ⟨fun ⟨i, ⟨α, hi⟩, hxi⟩ ↦ ⟨α, i, hi, hxi⟩, fun ⟨α, i, hi, hxi⟩ ↦ ⟨i, ⟨α, hi⟩, hxi⟩⟩
  have hVcov : (⋃ α : I, V α) = Set.univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨i, hxi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ x)
    obtain ⟨α, hiα⟩ := mem_iUnion.1 (hA_cov.symm ▸ mem_univ i)
    exact mem_iUnion.2 ⟨α, mem_iUnion₂.2 ⟨i, hiα, hxi⟩⟩
  let S : Set I := {l : I | IsSuccLimit l ∧ (closure (V l) \ V l).Nonempty}
  intro hSstat
  have hSne : ∀ l : S, (closure (V l.val) \ V l.val).Nonempty := fun l ↦ l.property.2
  let xS (l : S) : X := Classical.choose (hSne l)
  have hxS (l : S) : xS l ∈ closure (V l.val) \ V l.val := Classical.choose_spec (hSne l)
  have hXne : Nonempty X := by
    obtain ⟨l₀, hl₀, _⟩ := hSstat (isClub_Ioi ⊥)
    exact ⟨xS ⟨l₀, hl₀⟩⟩
  let x (l : I) : X := if h : l ∈ S then xS ⟨l, h⟩ else Classical.choice hXne
  have hx_mem : ∀ l ∈ S, x l ∈ closure (V l) \ V l := fun l hl ↦ by
    simp only [x, hl, ↓reduceDIte]; exact hxS ⟨l, hl⟩
  have hTnot := regular_boundary_acc_nonstationary hκinf hreg hUo hUpc hUcov hA_mono hA_cov
    (S := S) (x := x)
  obtain ⟨C₀, hC₀, hC₀disj⟩ := not_isStationary_iff.1 hTnot
  let C : Set I := C₀ ∩ {l : I | IsSuccLimit l}
  have hC : IsClub C := hC₀.inter hI_cof_ne (isClub_limitStages_ord hκinf hreg)
  let S' : Set I := S ∩ C
  have hS'stat : IsStationary S' := fun D hD ↦ by
    obtain ⟨α, hαS, hαC, hαD⟩ := hSstat (hC.inter hI_cof_ne hD)
    exact ⟨α, ⟨hαS, hαC⟩, hαD⟩
  have hcl_sub_V : ∀ μ ∈ C, closure (x '' (S' ∩ Iio μ)) ⊆ V μ := by
    intro μ hμC z hz
    have hsub1 : x '' (S' ∩ Iio μ) ⊆ V μ := by
      rintro _ ⟨α, ⟨⟨hαS, _⟩, hαμ⟩, rfl⟩; exact hVcl α μ hαμ (hx_mem α hαS).1
    have hzclV : z ∈ closure (V μ) := closure_mono hsub1 hz
    by_contra hznotV
    have hzcl2 : z ∈ closure (x '' (S ∩ Iio μ)) :=
      closure_mono (image_mono (inter_subset_inter_left _ inter_subset_left)) hz
    exact disjoint_left.1 hC₀disj ⟨hμC.2, ⟨z, ⟨hzclV, hznotV⟩, hzcl2⟩⟩ hμC.1
  have hx_inj : InjOn x S' := by
    intro α hα β hβ hEq
    rcases lt_trichotomy α β with hlt | rfl | hgt
    · exact ((hx_mem β hβ.1).2 (hEq ▸ hVcl α β hlt (hx_mem α hα.1).1)).elim
    · rfl
    · exact ((hx_mem α hα.1).2 (hEq.symm ▸ hVcl β α hgt (hx_mem β hβ.1).1)).elim
  let D : Set X := x '' S'
  have hloc_one : ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ (O ∩ D).Subsingleton := by
    intro z
    have hneC : {μ : I | μ ∈ C ∧ z ∈ V μ}.Nonempty := by
      obtain ⟨α, hα⟩ := mem_iUnion.1 (hVcov.symm ▸ mem_univ z)
      obtain ⟨μ, hμC, hαμ⟩ := hC.isCofinal α
      exact ⟨μ, hμC, hVmono hαμ hα⟩
    let μ₀ : I := wellFounded_lt.min _ hneC
    have hμ₀ : μ₀ ∈ C ∧ z ∈ V μ₀ := wellFounded_lt.min_mem _ hneC
    have hμ₀_min : ∀ ν ∈ C, ν < μ₀ → z ∉ V ν := fun ν hνC hνlt hzV ↦
      wellFounded_lt.not_lt_min {μ : I | μ ∈ C ∧ z ∈ V μ} ⟨hνC, hzV⟩ hνlt
    by_cases hprev : (C ∩ Iio μ₀).Nonempty
    · obtain ⟨⟨β, hβlt⟩, hzVβ⟩ := mem_iUnion.1 ((hVlim μ₀ hμ₀.1.2) ▸ hμ₀.2)
      have hβmax : ∀ ν ∈ C, ν < μ₀ → ν ≤ β := fun ν hνC hνlt ↦
        le_of_not_gt fun hgt ↦ hμ₀_min ν hνC hνlt (hVmono hgt.le hzVβ)
      let Ubs : Set I := {γ : I | ∀ ν ∈ C, ν < μ₀ → ν ≤ γ}
      let μ₁ : I := wellFounded_lt.min Ubs ⟨β, hβmax⟩
      have hμ₁_ub : ∀ ν ∈ C, ν < μ₀ → ν ≤ μ₁ := wellFounded_lt.min_mem Ubs ⟨β, hβmax⟩
      have hμ₁_lt : μ₁ < μ₀ :=
        lt_of_le_of_lt (le_of_not_gt (wellFounded_lt.not_lt_min Ubs hβmax)) hβlt
      have hμ₁C : μ₁ ∈ C := hC.isLUB_mem inter_subset_left hprev
        ⟨fun ν hν ↦ hμ₁_ub ν hν.1 hν.2,
         fun γ hγ ↦ le_of_not_gt
           (wellFounded_lt.not_lt_min Ubs fun ν hνC hνlt ↦ hγ ⟨hνC, hνlt⟩)⟩
      let O : Set X := V μ₀ \ closure (x '' (S' ∩ Iio μ₁))
      refine ⟨O, (hVo μ₀).sdiff isClosed_closure,
        ⟨hμ₀.2, fun h ↦ hμ₀_min μ₁ hμ₁C hμ₁_lt (hcl_sub_V μ₁ hμ₁C h)⟩,
        fun a ⟨haO, α, hαS', hαeq⟩ b ⟨hbO, γ, hγS', hγeq⟩ ↦ ?_⟩
      have hEqμ₁ : ∀ δ ∈ S', x δ ∈ O → δ = μ₁ := fun δ hδS' hδO ↦ by
        have hδlt : δ < μ₀ := lt_of_not_ge fun hge ↦ (hx_mem δ hδS'.1).2 (hVmono hge hδO.1)
        rcases (hμ₁_ub δ hδS'.2 hδlt).eq_or_lt with rfl | hlt
        · rfl
        · exact (hδO.2 (subset_closure ⟨δ, ⟨hδS', hlt⟩, rfl⟩)).elim
      rw [← hαeq, ← hγeq, hEqμ₁ α hαS' (hαeq ▸ haO), hEqμ₁ γ hγS' (hγeq ▸ hbO)]
    · refine ⟨V μ₀, hVo μ₀, hμ₀.2, fun a ⟨haV, α, hαS', hαeq⟩ _ _ ↦ ?_⟩
      have hμ₀le : μ₀ ≤ α := le_of_not_gt fun hlt ↦ hprev ⟨α, hαS'.2, hlt⟩
      exact ((hx_mem α hαS'.1).2 (hVmono hμ₀le (hαeq ▸ haV))).elim
  have hDc : IsClosed D := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro z hzD
    obtain ⟨O, hOo, hzO, hsub⟩ := hloc_one z
    by_cases hex : (O ∩ D).Nonempty
    · obtain ⟨w, hwO, hwD⟩ := hex
      exact Filter.mem_of_superset
        ((hOo.sdiff isClosed_singleton).mem_nhds ⟨hzO, fun h ↦ hzD (h ▸ hwD)⟩)
        fun y ⟨hyO, hyw⟩ hyD ↦ hyw (hsub ⟨hyO, hyD⟩ ⟨hwO, hwD⟩)
    · exact Filter.mem_of_superset (hOo.mem_nhds hzO) fun y hyO hyD ↦ hex ⟨y, hyO, hyD⟩
  have hDdisc : DiscreteTopology D := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro d
    obtain ⟨O, hOo, hdO, hsub⟩ := hloc_one d.val
    refine isOpen_induced_iff.2 ⟨O, hOo, ?_⟩
    ext e
    exact ⟨fun heO ↦ Subtype.ext (hsub ⟨heO, e.property⟩ ⟨hdO, d.property⟩), fun h ↦ h ▸ hdO⟩
  obtain ⟨O, hOo, hDO, hOdisj⟩ := hcwh D hDc hDdisc
  have hD_disc_fam : ∀ z : X, ∃ W : Set X, IsOpen W ∧ z ∈ W ∧
      {d : D | (({d.val} : Set X) ∩ W).Nonempty}.Subsingleton := fun z ↦ by
    obtain ⟨W, hWo, hzW, hsub⟩ := hloc_one z
    refine ⟨W, hWo, hzW, fun d₁ ⟨y₁, hy₁, hy₁W⟩ d₂ ⟨y₂, hy₂, hy₂W⟩ ↦ ?_⟩
    rw [mem_singleton_iff] at hy₁ hy₂; subst hy₁; subst hy₂
    exact Subtype.ext (hsub ⟨hy₁W, d₁.property⟩ ⟨hy₂W, d₂.property⟩)
  obtain ⟨G, hGo, hDG, _, hGdisc⟩ :=
    normal_discrete_expansion_of_pairwiseDisjoint
      (K := fun d : D ↦ ({d.val} : Set X)) (fun _ ↦ isClosed_singleton) hD_disc_fam hOo
      (fun d _ hy ↦ by rw [mem_singleton_iff] at hy; exact hy ▸ hDO d) hOdisj
  have hGlf : LocallyFinite G := fun z ↦ by
    obtain ⟨W, hWo, hzW, hsub⟩ := hGdisc z
    exact ⟨W, hWo.mem_nhds hzW, hsub.finite⟩
  have hhit : ∀ l : S', ∃ β < l.val, (G ⟨x l.val, ⟨l.val, l.property, rfl⟩⟩ ∩ V β).Nonempty := by
    intro l
    obtain ⟨y, hyG, hyV⟩ := mem_closure_iff.1 (hx_mem l.val l.property.1).1 _ (hGo _)
      (hDG ⟨x l.val, ⟨l.val, l.property, rfl⟩⟩ rfl)
    rw [hVlim l.val l.property.2.2] at hyV
    obtain ⟨⟨β, hβlt⟩, hyVβ⟩ := mem_iUnion.1 hyV
    exact ⟨β, hβlt, y, hyG, hyVβ⟩
  choose βhit hβlt hβne using hhit
  let reg₂ : I → I := fun l ↦ if h : l ∈ S' then βhit ⟨l, h⟩ else ⊥
  obtain ⟨β₀, hβ₀stat⟩ := exists_isStationary_preimage_singleton hI_cof_ne hS'stat
    (f := reg₂) fun l hl ↦ by simp only [reg₂, hl, ↓reduceDIte]; exact hβlt ⟨l, hl⟩
  let S'' : Set I := S' ∩ reg₂ ⁻¹' {β₀}
  have hGmeet_lt : #{d : D | (V β₀ ∩ G d).Nonempty} < κ := by
    have hsub : {d : D | (V β₀ ∩ G d).Nonempty} ⊆
        ⋃ i : A β₀, {d : D | (closure (U i.val) ∩ G d).Nonempty} := by
      rintro d ⟨y, hyV, hyG⟩
      obtain ⟨i, hiA, hyi⟩ := mem_iUnion₂.1 hyV
      exact mem_iUnion.2 ⟨⟨i, hiA⟩, y, subset_closure hyi, hyG⟩
    calc #{d : D | (V β₀ ∩ G d).Nonempty}
        ≤ #(⋃ i : A β₀, {d : D | (closure (U i.val) ∩ G d).Nonempty} : Set D) :=
          Cardinal.mk_le_mk_of_subset hsub
      _ ≤ Cardinal.sum (fun i : A β₀ ↦
            #({d : D | (closure (U i.val) ∩ G d).Nonempty} : Set D)) :=
          Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : A β₀ ↦ (ℵ₀ : Cardinal.{u})) :=
          Cardinal.sum_le_sum _ _ fun i ↦ Cardinal.le_aleph0_iff_set_countable.2
            (locallyFinite_finite_inter_compact_b12 hGlf (hUcomp i.val)).countable
      _ = #(A β₀) * ℵ₀ := by simp only [sum_const, lift_eq_id, id_eq]
      _ < κ := Cardinal.mul_lt_of_lt hκinf.le (hA_card β₀) hκinf
  have hS''sub : (fun l : S'' ↦ (⟨x l.val, ⟨l.val, l.property.1, rfl⟩⟩ : D)) '' Set.univ ⊆
      {d : D | (V β₀ ∩ G d).Nonempty} := by
    rintro _ ⟨⟨l, hlS', hregEq⟩, _, rfl⟩
    have hEq : βhit ⟨l, hlS'⟩ = β₀ := by
      have : reg₂ l = β₀ := hregEq
      simpa only [reg₂, hlS', ↓reduceDIte] using this
    obtain ⟨y, hyG, hyV⟩ := hβne ⟨l, hlS'⟩
    exact ⟨y, hEq ▸ hyV, hyG⟩
  have hinj'' : Injective (fun l : S'' ↦ (⟨x l.val, ⟨l.val, l.property.1, rfl⟩⟩ : D)) :=
    fun l₁ l₂ hEq ↦ Subtype.ext (hx_inj l₁.property.1 l₂.property.1 (congrArg Subtype.val hEq))
  have hS''lt : #S'' < Order.cof I := by
    rw [hI_cof]
    calc #S'' = #((fun l : S'' ↦ (⟨x l.val, ⟨l.val, l.property.1, rfl⟩⟩ : D)) '' Set.univ) := by
          rw [Cardinal.mk_image_eq hinj'', Cardinal.mk_univ]
      _ ≤ #{d : D | (V β₀ ∩ G d).Nonempty} := Cardinal.mk_le_mk_of_subset hS''sub
      _ < κ := hGmeet_lt
  exact hS''lt.not_ge (Order.cof_le hβ₀stat.isCofinal)

/-- **Regular-cardinal induction step (ZFC)**: for any uncountable regular cardinal `κ`, if a
normal, `T₂`, collectionwise Hausdorff space `X` admits a point-countable open cover `U : ι → Set X`
of size `#ι ≤ κ` by sets with compact closures, and every closed subspace covered by `< κ` members
of `U` is paracompact, then `X` is paracompact. -/
private theorem normal_metalindelof_regular_step_of_cwh
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular)
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hUcov : (⋃ i, U i) = Set.univ)
    (hι : #ι ≤ κ)
    (hcwh : ∀ D : Set X, IsClosed D → DiscreteTopology D →
      ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
        Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂))
    (hIH : ∀ (F : Set X), IsClosed F →
      ∀ (B : Set ι), #B < κ → F ⊆ (⋃ i ∈ B, U i) → ParacompactSpace F) :
    ParacompactSpace X := by
  classical
  let I := κ.ord.ToType
  have hI_cof_ne : Order.cof I ≠ ℵ₀ := by rw [cof_ord_toType_eq hreg]; exact hκinf.ne'
  obtain ⟨A, hA_mono, hA_card, hA_lim, hA_cov, hVcl⟩ :=
    regular_filtration_exists hκinf hreg hUo hUcomp hUpc hUcov hι hcwh
  let V (α : I) : Set X := ⋃ i ∈ A α, U i
  have hVo (α : I) : IsOpen (V α) := isOpen_biUnion fun i _ ↦ hUo i
  have hVmono : Monotone V := fun _ _ h ↦ biUnion_subset_biUnion_left (hA_mono h)
  have hVlim (l : I) (hl : IsSuccLimit l) : V l = ⋃ α : Iio l, V α.val := by
    ext x
    simp only [V, hA_lim l hl, mem_iUnion]
    exact ⟨fun ⟨i, ⟨α, hi⟩, hxi⟩ ↦ ⟨α, i, hi, hxi⟩, fun ⟨α, i, hi, hxi⟩ ↦ ⟨i, ⟨α, hi⟩, hxi⟩⟩
  have hVcov : (⋃ α : I, V α) = Set.univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨i, hxi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ x)
    obtain ⟨α, hiα⟩ := mem_iUnion.1 (hA_cov.symm ▸ mem_univ i)
    exact mem_iUnion.2 ⟨α, mem_iUnion₂.2 ⟨i, hiα, hxi⟩⟩
  have hSnot := regular_nonstationary_boundary hκinf hreg hUo hUcomp hUpc hUcov hcwh
    hA_mono hA_card hA_lim hA_cov hVcl
  obtain ⟨C₀, hC₀, hC₀disj⟩ := not_isStationary_iff.1 hSnot
  let C : Set I := C₀ ∩ {l : I | IsSuccLimit l}
  have hC : IsClub C := hC₀.inter hI_cof_ne (isClub_limitStages_ord hκinf hreg)
  have hVclopen : ∀ δ ∈ C, IsClopen (V δ) := fun δ hδC ↦ by
    refine ⟨?_, hVo δ⟩
    rw [← closure_eq_iff_isClosed]
    refine Subset.antisymm (fun x hx ↦ ?_) subset_closure
    by_contra hxnot
    exact disjoint_left.1 hC₀disj ⟨hδC.2, ⟨x, hx, hxnot⟩⟩ hδC.1
  let prevC (δ : I) : Set X := ⋃ ν ∈ C ∩ Iio δ, V ν
  let P (δ : C) : Set X := V δ.val \ prevC δ.val
  have hPclopen : ∀ δ : C, IsClopen (P δ) := by
    intro δ
    by_cases hprev : (C ∩ Iio δ.val).Nonempty
    · by_cases hcof : ∀ β < δ.val, ∃ ν ∈ C, β < ν ∧ ν < δ.val
      · have hEq : prevC δ.val = V δ.val := by
          refine Subset.antisymm (iUnion₂_subset fun ν hν ↦ hVmono hν.2.le) ?_
          rw [hVlim δ.val δ.property.2]
          intro x hx
          obtain ⟨⟨β, hβlt⟩, hxVβ⟩ := mem_iUnion.1 hx
          obtain ⟨ν, hνC, hβν, hνδ⟩ := hcof β hβlt
          exact mem_iUnion₂.2 ⟨ν, ⟨hνC, hνδ⟩, hVmono hβν.le hxVβ⟩
        have hPemp : P δ = ∅ := Set.sdiff_eq_empty.2 hEq.symm.subset
        rw [hPemp]; exact isClopen_empty
      · push Not at hcof
        obtain ⟨β, hβlt, hβmax⟩ := hcof
        have hβub : ∀ ν ∈ C, ν < δ.val → ν ≤ β := fun ν hνC hνlt ↦
          le_of_not_gt fun hgt ↦ not_lt_of_ge (hβmax ν hνC hgt) hνlt
        let Ubs : Set I := {γ : I | ∀ ν ∈ C, ν < δ.val → ν ≤ γ}
        let μ : I := wellFounded_lt.min Ubs ⟨β, hβub⟩
        have hμ_ub : ∀ ν ∈ C, ν < δ.val → ν ≤ μ := wellFounded_lt.min_mem Ubs ⟨β, hβub⟩
        have hμ_lt : μ < δ.val :=
          lt_of_le_of_lt (le_of_not_gt (wellFounded_lt.not_lt_min Ubs hβub)) hβlt
        have hμC : μ ∈ C := hC.isLUB_mem inter_subset_left hprev
          ⟨fun ν hν ↦ hμ_ub ν hν.1 hν.2,
           fun γ hγ ↦ le_of_not_gt
             (wellFounded_lt.not_lt_min Ubs fun ν hνC hνlt ↦ hγ ⟨hνC, hνlt⟩)⟩
        have hEq : prevC δ.val = V μ :=
          Subset.antisymm (iUnion₂_subset fun ν hν ↦ hVmono (hμ_ub ν hν.1 hν.2))
            (subset_biUnion_of_mem ⟨hμC, hμ_lt⟩)
        change IsClopen (V δ.val \ prevC δ.val)
        rw [hEq]
        exact (hVclopen δ.val δ.property).diff (hVclopen μ hμC)
    · have hEq : prevC δ.val = ∅ := by
        ext x
        simp only [prevC, mem_iUnion, mem_empty_iff_false, iff_false, not_exists]
        intro ν hν _; exact hprev ⟨ν, hν⟩
      change IsClopen (V δ.val \ prevC δ.val)
      rw [hEq, sdiff_empty]
      exact hVclopen δ.val δ.property
  have hPdisj : Pairwise fun δ₁ δ₂ : C ↦ Disjoint (P δ₁) (P δ₂) := by
    intro δ₁ δ₂ hne
    rw [disjoint_left]
    intro x hx₁ hx₂
    rcases lt_or_gt_of_ne (fun h ↦ hne (Subtype.ext h)) with hlt | hgt
    · exact hx₂.2 (mem_iUnion₂.2 ⟨δ₁.val, ⟨δ₁.property, hlt⟩, hx₁.1⟩)
    · exact hx₁.2 (mem_iUnion₂.2 ⟨δ₂.val, ⟨δ₂.property, hgt⟩, hx₂.1⟩)
  have hPcov : (⋃ δ : C, P δ) = Set.univ := eq_univ_of_forall fun x ↦ by
    have hne : {δ : I | δ ∈ C ∧ x ∈ V δ}.Nonempty := by
      obtain ⟨α, hα⟩ := mem_iUnion.1 (hVcov.symm ▸ mem_univ x)
      obtain ⟨δ, hδC, hαδ⟩ := hC.isCofinal α
      exact ⟨δ, hδC, hVmono hαδ hα⟩
    let δ₀ : I := wellFounded_lt.min _ hne
    have hδ₀ : δ₀ ∈ C ∧ x ∈ V δ₀ := wellFounded_lt.min_mem _ hne
    refine mem_iUnion.2 ⟨⟨δ₀, hδ₀.1⟩, hδ₀.2, fun hxprev ↦ ?_⟩
    obtain ⟨ν, ⟨hνC, hνlt⟩, hxVν⟩ := mem_iUnion₂.1 hxprev
    exact wellFounded_lt.not_lt_min {δ : I | δ ∈ C ∧ x ∈ V δ} ⟨hνC, hxVν⟩ hνlt
  exact paracompactSpace_of_clopen_paracompact_partition hPclopen hPdisj hPcov fun δ ↦
    hIH (P δ) (hPclopen δ).isClosed (A δ.val) (hA_card δ.val) sdiff_subset

/-- Helper: cofinal monotone decomposition of an index type of singular cardinality `≤ κ`. -/
private lemma singular_cofinal_decomp
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hsing : κ.IsSingular)
    {ι : Type u} (hι : #ι ≤ κ) :
    ∃ (B₀ : κ.ord.cof.ord.ToType → Set ι) (μ : κ.ord.cof.ord.ToType → Cardinal.{u}),
      (⋃ ξ, B₀ ξ) = Set.univ ∧
      (∀ ξ, κ.ord.cof ≤ μ ξ) ∧
      (∀ ξ, ℵ₀ ≤ μ ξ) ∧
      (∀ ξ, μ ξ < κ) ∧
      Monotone μ ∧
      (∀ ξ, #(B₀ ξ) ≤ μ ξ) := by
  classical
  let lam : Cardinal.{u} := κ.ord.cof
  have hlam_lt : lam < κ := hsing.cof_ord_lt
  have hlimκ : Order.IsSuccLimit κ.ord := Cardinal.isSuccLimit_ord hκinf.le
  have hlam_inf : ℵ₀ ≤ lam := (Cardinal.isRegular_cof hlimκ).aleph0_le
  let J := lam.ord.ToType
  have hJcard : #J = lam := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  let Iκ := κ.ord.ToType
  have hIκcard : #Iκ = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  have hIκ_cof : Order.cof Iκ = lam := Ordinal.cof_toType κ.ord
  obtain ⟨S₀, hS₀cof, hS₀card⟩ := Order.exists_cof_eq Iκ
  have hS₀_le_J : #S₀ ≤ #J := by rw [hS₀card, hIκ_cof, hJcard]
  have hS₀ne : S₀.Nonempty := by
    have : Nonempty Iκ := ⟨Ordinal.ToType.mk ⟨0, hlimκ.bot_lt⟩⟩
    obtain ⟨a, ha, _⟩ := hS₀cof (Classical.arbitrary Iκ)
    exact ⟨a, ha⟩
  have : Nonempty S₀ := hS₀ne.to_subtype
  obtain ⟨eS⟩ := (Cardinal.le_def _ _).1 hS₀_le_J
  let f₀ : J → S₀ := Function.invFun eS
  have hf₀surj : Surjective f₀ := fun y ↦ ⟨eS y, Function.leftInverse_invFun eS.injective y⟩
  let f : J → Iκ := fun ξ ↦ (f₀ ξ).val
  have : NoMaxOrder Iκ := noMaxOrder_ord_toType hκinf.le
  have hf_cof : ∀ α : Iκ, ∃ ξ : J, α ≤ f ξ := fun α ↦ by
    obtain ⟨β, hβS₀, hαβ⟩ := hS₀cof α
    obtain ⟨ξ, hξ⟩ := hf₀surj ⟨β, hβS₀⟩
    exact ⟨ξ, by simpa only [hξ, f] using hαβ⟩
  have hbdd_init : ∀ ξ : J, BddAbove (f '' Iic ξ) := fun ξ ↦ by
    by_contra hnb
    rw [← not_isCofinal_iff_bddAbove, not_not] at hnb
    have hle : Order.cof Iκ ≤ #(f '' Iic ξ) := Order.cof_le hnb
    rw [hIκ_cof] at hle
    exact (Cardinal.mk_image_le.trans_lt (mk_Iic_ord_lt hlam_inf ξ)).not_ge hle
  let g (ξ : J) : Iκ := wellFounded_lt.min (upperBounds (f '' Iic ξ)) (hbdd_init ξ)
  have hg_ub (ξ : J) : g ξ ∈ upperBounds (f '' Iic ξ) :=
    wellFounded_lt.min_mem (upperBounds (f '' Iic ξ)) (hbdd_init ξ)
  have hg_mono : Monotone g := fun ξ₁ ξ₂ h ↦
    le_of_not_gt (wellFounded_lt.not_lt_min (upperBounds (f '' Iic ξ₁))
      fun _ ⟨η, hη, hfeq⟩ ↦ hfeq ▸ hg_ub ξ₂ ⟨η, le_trans hη h, rfl⟩)
  have hg_cof : ∀ α : Iκ, ∃ ξ : J, α < g ξ := fun α ↦ by
    obtain ⟨α', hαlt⟩ := exists_gt α
    obtain ⟨ξ, hξ⟩ := hf_cof α'
    exact ⟨ξ, lt_of_lt_of_le (lt_of_lt_of_le hαlt hξ) (hg_ub ξ ⟨ξ, mem_Iic.2 le_rfl, rfl⟩)⟩
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 (hIκcard ▸ hι : #ι ≤ #Iκ)
  let B₀ (ξ : J) : Set ι := {i : ι | e i < g ξ}
  let μ (ξ : J) : Cardinal.{u} := max lam #(Iio (g ξ) : Set Iκ)
  refine ⟨B₀, μ, eq_univ_of_forall fun i ↦ ?_, fun _ ↦ le_max_left _ _,
    fun ξ ↦ hlam_inf.trans (le_max_left _ _), fun ξ ↦ max_lt hlam_lt (mk_Iio_ord_lt (g ξ)),
    fun ξ₁ ξ₂ h ↦ max_le_max_left lam (Cardinal.mk_le_mk_of_subset (Iio_subset_Iio (hg_mono h))),
    fun ξ ↦ ?_⟩
  · obtain ⟨ξ, hξ⟩ := hg_cof (e i); exact mem_iUnion.2 ⟨ξ, hξ⟩
  · have hsub : e '' B₀ ξ ⊆ Iio (g ξ) := by rintro _ ⟨i, hi, rfl⟩; exact hi
    calc #(B₀ ξ) = #(e '' B₀ ξ) := (Cardinal.mk_image_eq_of_injOn _ _ e.injective.injOn).symm
      _ ≤ #(Iio (g ξ) : Set Iκ) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ μ ξ := le_max_right _ _

/-- Helper: any closed paracompact subset covered by compact-closure open sets admits a discrete
partition into clopen-in-`F` pieces each covered by countably many members of `U`. -/
private lemma closed_paracompact_discrete_partition
    {X : Type u} [TopologicalSpace X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUcov : (⋃ i, U i) = Set.univ)
    {C : Set ι} {F : Set X} (hFc : IsClosed F) (hFC : F ⊆ ⋃ i ∈ C, U i)
    [ParacompactSpace F] :
    ∃ Pset : Set (Set X),
      (∀ P ∈ Pset, P ⊆ F ∧ IsClosed P ∧ ∃ W : Set X, IsOpen W ∧ P = W ∩ F) ∧
      (⋃₀ Pset = F) ∧
      (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {P : Pset | (P.val ∩ W).Nonempty}.Subsingleton) ∧
      (∀ P ∈ Pset, ∃ cov : Set ι, cov.Countable ∧ P ⊆ ⋃ i ∈ cov, U i) := by
  classical
  let UF : C → Set F := fun i ↦ Subtype.val ⁻¹' U i.val
  have hUFo : ∀ i, IsOpen (UF i) := fun i ↦ (hUo i.val).preimage continuous_subtypeVal
  have hUFc : ∀ i, IsCompact (closure (UF i)) := fun i ↦ by
    have hcl : IsClosed (Subtype.val '' closure (UF i)) :=
      hFc.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_closure
    exact hFc.isClosedEmbedding_subtypeVal.isInducing.isCompact_iff.2
      ((hUcomp i.val).of_isClosed_subset hcl
        ((image_closure_subset_closure_image continuous_subtypeVal).trans
          (closure_mono (image_preimage_subset _ _))))
  have hUFcov : (⋃ i : C, UF i) = Set.univ := by
    ext ⟨x, hxF⟩
    simp only [UF, mem_iUnion, mem_preimage, mem_univ, iff_true]
    obtain ⟨i, hiC, hxi⟩ := mem_iUnion₂.1 (hFC hxF)
    exact ⟨⟨i, hiC⟩, hxi⟩
  obtain ⟨A, Q, Ksub, hQclopen, _, hQdisj, hQcov, hKcomp, hKcov⟩ :=
    clopen_sigmaCompact_partition_of_paracompact hUFo hUFc hUFcov
  let P (a : A) : Set X := Subtype.val '' Q a
  let Pset : Set (Set X) := range P
  refine ⟨Pset, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨a, rfl⟩
    obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 (hQclopen a).isOpen
    refine ⟨Subtype.coe_image_subset F _,
      hFc.isClosedEmbedding_subtypeVal.isClosedMap _ (hQclopen a).isClosed, W, hWo, ?_⟩
    ext x
    constructor
    · rintro ⟨⟨y, hyF⟩, hyQ, rfl⟩
      have hyW : (⟨y, hyF⟩ : F) ∈ Subtype.val ⁻¹' W := hWeq.symm ▸ hyQ
      exact ⟨hyW, hyF⟩
    · rintro ⟨hxW, hxF⟩
      exact ⟨⟨x, hxF⟩, hWeq ▸ hxW, rfl⟩
  · rw [sUnion_range, ← image_iUnion, hQcov, image_univ, Subtype.range_val]
  · intro x
    by_cases hxF : x ∈ F
    · obtain ⟨a₀, ha₀⟩ := mem_iUnion.1 (hQcov.symm ▸ mem_univ (⟨x, hxF⟩ : F))
      obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 (hQclopen a₀).isOpen
      have hxW : x ∈ W := by
        have : (⟨x, hxF⟩ : F) ∈ Subtype.val ⁻¹' W := hWeq.symm ▸ ha₀; exact this
      refine ⟨W, hWo, hxW, ?_⟩
      rintro ⟨_, a₁, rfl⟩ ⟨_, ⟨z₁, hz₁Q, rfl⟩, hz₁W⟩ ⟨_, a₂, rfl⟩ ⟨_, ⟨z₂, hz₂Q, rfl⟩, hz₂W⟩
      have heq1 : a₁ = a₀ := by_contra fun h ↦ disjoint_left.1 (hQdisj h) hz₁Q (hWeq ▸ hz₁W)
      have heq2 : a₂ = a₀ := by_contra fun h ↦ disjoint_left.1 (hQdisj h) hz₂Q (hWeq ▸ hz₂W)
      exact Subtype.ext (by rw [heq1, heq2])
    · exact ⟨Fᶜ, hFc.isOpen_compl, hxF,
        fun ⟨_, _, rfl⟩ ⟨_, ⟨z, _, rfl⟩, hzc⟩ _ _ ↦ (hzc z.property).elim⟩
  · rintro _ ⟨a, rfl⟩
    have hfin : ∀ m : ℕ, ∃ t : Finset ι, Subtype.val '' Ksub a m ⊆ ⋃ i ∈ t, U i := fun m ↦
      ((hKcomp a m).image continuous_subtypeVal).elim_finite_subcover U hUo
        fun _ _ ↦ hUcov.symm ▸ mem_univ _
    choose t ht using hfin
    refine ⟨⋃ m : ℕ, (t m : Set ι), countable_iUnion fun m ↦ (t m).countable_toSet, ?_⟩
    rintro _ ⟨y, hyQ, rfl⟩
    obtain ⟨m, hym⟩ := mem_iUnion.1 ((hKcov a).symm ▸ hyQ)
    obtain ⟨i, hit, hyi⟩ := mem_iUnion₂.1 (ht m ⟨y, hym, rfl⟩)
    exact mem_iUnion₂.2 ⟨i, mem_iUnion.2 ⟨m, hit⟩, hyi⟩

/-- Helper: cardinality bound for one absorption stage in Shelah's singular compactness step. -/
private lemma singular_nextStage_card
    {lam : Cardinal.{u}} {X : Type u} [TopologicalSpace X] {ι : Type u} {U : ι → Set X}
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    {μ : lam.ord.ToType → Cardinal.{u}}
    (hμ_ge_lam : ∀ ξ, lam ≤ μ ξ) (hμ_inf : ∀ ξ, ℵ₀ ≤ μ ξ) (hμ_mono : Monotone μ)
    {clCov : Set ι → Set ι}
    (hclCov_sub : ∀ S, closure (⋃ i ∈ S, U i) ⊆ ⋃ i ∈ clCov S, U i)
    (hclCov_card : ∀ S, #(clCov S) ≤ max #S ℵ₀)
    {n : ℕ} {cur : lam.ord.ToType → Set ι} (hcur : ∀ ξ, #(cur ξ) ≤ μ ξ)
    {mkP : Fin (n + 1) → lam.ord.ToType → Set (Set X)}
    (hmkP_disc : ∀ m ζ (x : X), ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {P : mkP m ζ | (P.val ∩ W).Nonempty}.Subsingleton)
    {covOf : Fin (n + 1) → lam.ord.ToType → Set X → Set ι}
    (hcovOf_cnt : ∀ m ζ P, (covOf m ζ P).Countable) (ξ : lam.ord.ToType) :
    #(cur ξ ∪ clCov (cur ξ) ∪ (⋃ η ∈ Iio ξ, cur η) ∪
      ⋃ (m : Fin (n + 1)) (ζ : lam.ord.ToType),
        ⋃ P ∈ {P ∈ mkP m ζ | (P ∩ closure (⋃ i ∈ cur ξ, U i)).Nonempty},
          covOf m ζ P : Set ι) ≤ μ ξ := by
  classical
  let J := lam.ord.ToType
  have hJcard : #J = lam := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  have hμinf' : (ℵ₀ : Cardinal.{u}) ≤ μ ξ := hμ_inf ξ
  have h1 : #(cur ξ) ≤ μ ξ := hcur ξ
  have h2 : #(clCov (cur ξ)) ≤ μ ξ := (hclCov_card (cur ξ)).trans (max_le h1 hμinf')
  have h3 : #(⋃ η ∈ Iio ξ, cur η : Set ι) ≤ μ ξ := by
    have hEq : (⋃ η ∈ Iio ξ, cur η) = ⋃ η : Iio ξ, cur η.val := by ext i; simp only [mem_Iio,
        mem_iUnion, exists_prop, iUnion_coe_set]
    rw [hEq]
    calc #(⋃ η : Iio ξ, cur η.val : Set ι)
        ≤ Cardinal.sum (fun η : Iio ξ ↦ #(cur η.val)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : Iio ξ ↦ μ ξ) :=
          Cardinal.sum_le_sum _ _ fun η ↦ (hcur η.val).trans (hμ_mono η.property.le)
      _ = #(Iio ξ : Set J) * μ ξ := by simp only [sum_const, lift_eq_id, id_eq]
      _ ≤ μ ξ * μ ξ := mul_le_mul' ((mk_Iio_ord_lt ξ).le.trans (hμ_ge_lam ξ)) le_rfl
      _ = μ ξ := Cardinal.mul_eq_self hμinf'
  let Hit (m : Fin (n + 1)) (ζ : J) : Set (Set X) :=
    {P ∈ mkP m ζ | (P ∩ closure (⋃ i ∈ cur ξ, U i)).Nonempty}
  have hHit_le : ∀ (m : Fin (n + 1)) (ζ : J), #(Hit m ζ) ≤ μ ξ := fun m ζ ↦ by
    let Pset := mkP m ζ
    have hPlf : LocallyFinite (fun P : Pset ↦ P.val) := fun x ↦ by
      obtain ⟨W, hWo, hxW, hsub⟩ := hmkP_disc m ζ x
      exact ⟨W, hWo.mem_nhds hxW, hsub.finite⟩
    have hsub : (Subtype.val ⁻¹' Hit m ζ : Set Pset) ⊆
        ⋃ i : clCov (cur ξ), {P : Pset | (closure (U i.val) ∩ P.val).Nonempty} := by
      rintro P ⟨_, x, hxP, hxF⟩
      obtain ⟨i, hiC, hxi⟩ := mem_iUnion₂.1 (hclCov_sub (cur ξ) hxF)
      exact mem_iUnion.2 ⟨⟨i, hiC⟩, x, subset_closure hxi, hxP⟩
    have hEqH : #(Hit m ζ) = #(Subtype.val ⁻¹' Hit m ζ : Set Pset) :=
      Cardinal.mk_congr
        { toFun := fun ⟨P, hP⟩ ↦ ⟨⟨P, hP.1⟩, hP⟩
          invFun := fun ⟨P, hP⟩ ↦ ⟨P.val, hP⟩
          left_inv := fun _ ↦ rfl
          right_inv := fun _ ↦ rfl }
    rw [hEqH]
    calc #(Subtype.val ⁻¹' Hit m ζ : Set Pset)
        ≤ #(⋃ i : clCov (cur ξ),
            {P : Pset | (closure (U i.val) ∩ P.val).Nonempty} : Set Pset) :=
          Cardinal.mk_le_mk_of_subset hsub
      _ ≤ Cardinal.sum (fun i : clCov (cur ξ) ↦
            #({P : Pset | (closure (U i.val) ∩ P.val).Nonempty} : Set Pset)) :=
          Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : clCov (cur ξ) ↦ (ℵ₀ : Cardinal.{u})) :=
          Cardinal.sum_le_sum _ _ fun i ↦ Cardinal.le_aleph0_iff_set_countable.2
            (locallyFinite_finite_inter_compact_b12 hPlf (hUcomp i.val)).countable
      _ = #(clCov (cur ξ)) * ℵ₀ := by simp only [sum_const, lift_eq_id, id_eq]
      _ ≤ μ ξ * μ ξ := mul_le_mul' h2 hμinf'
      _ = μ ξ := Cardinal.mul_eq_self hμinf'
  have hpiece : ∀ (m : Fin (n + 1)) (ζ : J),
      #(⋃ P ∈ Hit m ζ, covOf m ζ P : Set ι) ≤ μ ξ := fun m ζ ↦ by
    have hEq : (⋃ P ∈ Hit m ζ, covOf m ζ P) = ⋃ P : Hit m ζ, covOf m ζ P.val := by ext i; simp
    rw [hEq]
    calc #(⋃ P : Hit m ζ, covOf m ζ P.val : Set ι)
        ≤ Cardinal.sum (fun P : Hit m ζ ↦ #(covOf m ζ P.val)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : Hit m ζ ↦ (ℵ₀ : Cardinal.{u})) :=
          Cardinal.sum_le_sum _ _ fun P ↦
            Cardinal.le_aleph0_iff_set_countable.2 (hcovOf_cnt m ζ P.val)
      _ = #(Hit m ζ) * ℵ₀ := by simp only [sum_const, lift_eq_id, id_eq]
      _ ≤ μ ξ * μ ξ := mul_le_mul' (hHit_le m ζ) hμinf'
      _ = μ ξ := Cardinal.mul_eq_self hμinf'
  have hpair : #(ULift.{u} (Fin (n + 1)) × J) ≤ μ ξ := by
    rw [Cardinal.mk_prod, Cardinal.mk_uLift, Cardinal.lift_id, Cardinal.lift_id, hJcard]
    have hfin : #(Fin (n + 1)) ≤ (ℵ₀ : Cardinal.{0}) := Cardinal.mk_le_aleph0
    calc Cardinal.lift.{u, 0} #(Fin (n + 1)) * lam
        ≤ (ℵ₀ : Cardinal.{u}) * lam := by
          rw [← Cardinal.lift_aleph0.{u, 0}]
          exact mul_le_mul' (Cardinal.lift_le.2 hfin) le_rfl
      _ ≤ μ ξ * μ ξ := mul_le_mul' hμinf' (hμ_ge_lam ξ)
      _ = μ ξ := Cardinal.mul_eq_self hμinf'
  have h4 : #(⋃ (m : Fin (n + 1)) (ζ : J), ⋃ P ∈ Hit m ζ, covOf m ζ P : Set ι) ≤ μ ξ := by
    have hEqAll : (⋃ (m : Fin (n + 1)) (ζ : J), ⋃ P ∈ Hit m ζ, covOf m ζ P) =
        ⋃ p : ULift.{u} (Fin (n + 1)) × J, ⋃ P ∈ Hit p.1.down p.2, covOf p.1.down p.2 P := by
      ext i; simp only [mem_iUnion, exists_prop, Prod.exists, ULift.exists]
    rw [hEqAll]
    calc #(⋃ p : ULift.{u} (Fin (n + 1)) × J,
            ⋃ P ∈ Hit p.1.down p.2, covOf p.1.down p.2 P : Set ι)
        ≤ Cardinal.sum (fun p : ULift.{u} (Fin (n + 1)) × J ↦
            #(⋃ P ∈ Hit p.1.down p.2, covOf p.1.down p.2 P : Set ι)) :=
          Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : ULift.{u} (Fin (n + 1)) × J ↦ μ ξ) :=
          Cardinal.sum_le_sum _ _ fun p ↦ hpiece p.1.down p.2
      _ = #(ULift.{u} (Fin (n + 1)) × J) * μ ξ := by simp only [sum_const, lift_eq_id, mk_prod,
          mk_fintype, Fintype.card_ulift, Fintype.card_fin, Nat.cast_add, Nat.cast_one, id_eq]
      _ ≤ μ ξ * μ ξ := mul_le_mul' hpair le_rfl
      _ = μ ξ := Cardinal.mul_eq_self hμinf'
  calc #(cur ξ ∪ clCov (cur ξ) ∪ (⋃ η ∈ Iio ξ, cur η) ∪
        ⋃ (m : Fin (n + 1)) (ζ : J), ⋃ P ∈ Hit m ζ, covOf m ζ P : Set ι)
      ≤ #(cur ξ ∪ clCov (cur ξ) ∪ ⋃ η ∈ Iio ξ, cur η : Set ι) +
        #(⋃ (m : Fin (n + 1)) (ζ : J), ⋃ P ∈ Hit m ζ, covOf m ζ P : Set ι) :=
        Cardinal.mk_union_le _ _
    _ ≤ ((#(cur ξ) + #(clCov (cur ξ))) + #(⋃ η ∈ Iio ξ, cur η : Set ι)) + μ ξ :=
        add_le_add ((Cardinal.mk_union_le _ _).trans
          (add_le_add (Cardinal.mk_union_le _ _) le_rfl)) h4
    _ ≤ ((μ ξ + μ ξ) + μ ξ) + μ ξ := add_le_add (add_le_add (add_le_add h1 h2) h3) le_rfl
    _ = μ ξ := by simp only [Cardinal.add_eq_self hμinf']

/-- **Shelah-style singular compactness for paracompactness (ZFC)**: for any singular cardinal `κ`,
if a normal, `T₂`, collectionwise Hausdorff space `X` admits a point-countable open cover
`U : ι → Set X` of size `#ι ≤ κ` by sets with compact closures, and every closed subspace covered by
`< κ` members of `U` is paracompact, then `X` is paracompact. -/
private theorem normal_metalindelof_singular_step_of_cwh
    {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hsing : κ.IsSingular)
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X]
    {ι : Type u} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUpc : ∀ x : X, {i : ι | x ∈ U i}.Countable)
    (hUcov : (⋃ i, U i) = Set.univ)
    (hι : #ι ≤ κ)
    (hcwh : ∀ D : Set X, IsClosed D → DiscreteTopology D →
      ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
        Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂))
    (hIH : ∀ (F : Set X), IsClosed F →
      ∀ (B : Set ι), #B < κ → F ⊆ (⋃ i ∈ B, U i) → ParacompactSpace F) :
    ParacompactSpace X := by
  classical
  let lam : Cardinal.{u} := κ.ord.cof
  let J := lam.ord.ToType
  obtain ⟨B₀, μ, hB₀_cov, hμ_ge_lam, hμ_inf, hμ_lt, hμ_mono, hB₀_card⟩ :=
    singular_cofinal_decomp hκinf hsing hι
  let clCov (S : Set ι) : Set ι :=
    Classical.choose (normal_metalindelof_closure_cover_le_of_cwh hUo hUcomp hUpc hUcov hcwh S)
  have hclCov_sub (S : Set ι) : closure (⋃ i ∈ S, U i) ⊆ ⋃ i ∈ clCov S, U i :=
    (Classical.choose_spec
      (normal_metalindelof_closure_cover_le_of_cwh hUo hUcomp hUpc hUcov hcwh S)).1
  have hclCov_card (S : Set ι) : #(clCov S) ≤ max #S ℵ₀ :=
    (Classical.choose_spec
      (normal_metalindelof_closure_cover_le_of_cwh hUo hUcomp hUpc hUcov hcwh S)).2
  let Stage : Type u := {f : J → Set ι // ∀ ξ : J, #(f ξ) ≤ μ ξ}
  have hpart_ex : ∀ (st : Stage) (ξ : J),
      ∃ Pset : Set (Set X),
        (∀ P ∈ Pset, P ⊆ closure (⋃ i ∈ st.val ξ, U i) ∧ IsClosed P ∧
          ∃ W : Set X, IsOpen W ∧ P = W ∩ closure (⋃ i ∈ st.val ξ, U i)) ∧
        (⋃₀ Pset = closure (⋃ i ∈ st.val ξ, U i)) ∧
        (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {P : Pset | (P.val ∩ W).Nonempty}.Subsingleton) ∧
        (∀ P ∈ Pset, ∃ cov : Set ι, cov.Countable ∧ P ⊆ ⋃ i ∈ cov, U i) := fun st ξ ↦ by
    have hC : #(clCov (st.val ξ)) < κ := (hclCov_card (st.val ξ)).trans_lt
      (max_lt ((st.property ξ).trans_lt (hμ_lt ξ)) hκinf)
    have : ParacompactSpace (closure (⋃ i ∈ st.val ξ, U i)) :=
      hIH _ isClosed_closure _ hC (hclCov_sub (st.val ξ))
    exact closed_paracompact_discrete_partition hUo hUcomp hUcov isClosed_closure
      (hclCov_sub (st.val ξ))
  let mkPart (st : Stage) (ξ : J) : Set (Set X) := Classical.choose (hpart_ex st ξ)
  have hmkPart_spec (st : Stage) (ξ : J) := Classical.choose_spec (hpart_ex st ξ)
  let covOf (st : Stage) (ζ : J) (P : Set X) : Set ι :=
    if h : P ∈ mkPart st ζ then Classical.choose ((hmkPart_spec st ζ).2.2.2 P h) else ∅
  have hcovOf_cnt (st : Stage) (ζ : J) (P : Set X) : (covOf st ζ P).Countable := by
    dsimp only [covOf]
    split_ifs with h
    · exact (Classical.choose_spec ((hmkPart_spec st ζ).2.2.2 P h)).1
    · exact countable_empty
  have hcovOf_sub (st : Stage) (ζ : J) {P : Set X} (hP : P ∈ mkPart st ζ) :
      P ⊆ ⋃ i ∈ covOf st ζ P, U i := by
    simp only [covOf, hP, ↓reduceDIte]
    exact (Classical.choose_spec ((hmkPart_spec st ζ).2.2.2 P hP)).2
  let Hist (n : ℕ) : Type u := Fin (n + 1) → Stage
  let initHist : Hist 0 := fun _ ↦ ⟨B₀, hB₀_card⟩
  let nextStage : ∀ (n : ℕ), Hist n → Stage := fun n hist ↦
    ⟨fun ξ ↦ (hist (Fin.last n)).val ξ ∪ clCov ((hist (Fin.last n)).val ξ) ∪
        (⋃ η ∈ Iio ξ, (hist (Fin.last n)).val η) ∪
        ⋃ (m : Fin (n + 1)) (ζ : J),
          ⋃ P ∈ {P ∈ mkPart (hist m) ζ |
              (P ∩ closure (⋃ i ∈ (hist (Fin.last n)).val ξ, U i)).Nonempty},
            covOf (hist m) ζ P,
      fun ξ ↦ singular_nextStage_card hUcomp hμ_ge_lam hμ_inf hμ_mono hclCov_sub hclCov_card
        (hist (Fin.last n)).property (fun m ζ ↦ (hmkPart_spec (hist m) ζ).2.2.1)
        (fun m ζ P ↦ hcovOf_cnt (hist m) ζ P) ξ⟩
  let build : ∀ n : ℕ, Hist n := Nat.rec initHist fun n hist ↦
    Fin.snoc (α := fun _ ↦ Stage) hist (nextStage n hist)
  let st (n : ℕ) : Stage := build n (Fin.last n)
  have hst_succ (n : ℕ) : st (n + 1) = nextStage n (build n) :=
    Fin.snoc_last (α := fun _ ↦ Stage) (nextStage n (build n)) (build n)
  have hbuild_zero : ∀ n : ℕ, build n 0 = st 0 := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      have h0 : (0 : Fin (n + 2)) = (0 : Fin (n + 1)).castSucc := rfl
      rw [h0]
      change Fin.snoc (α := fun _ ↦ Stage) (build n) (nextStage n (build n))
        (0 : Fin (n + 1)).castSucc = st 0
      rw [Fin.snoc_castSucc (α := fun _ ↦ Stage)]
      exact ih
  have hst_absorb : ∀ (n : ℕ) (ξ ζ : J) {P : Set X}, P ∈ mkPart (st 0) ζ →
      (P ∩ closure (⋃ i ∈ (st n).val ξ, U i)).Nonempty →
      covOf (st 0) ζ P ⊆ (st (n + 1)).val ξ := by
    intro n ξ ζ P hP hne
    have h0 : build n 0 = st 0 := hbuild_zero n
    have hP' : P ∈ mkPart (build n 0) ζ := h0 ▸ hP
    have hcovEq : covOf (build n 0) ζ P = covOf (st 0) ζ P := by rw [h0]
    rw [← hcovEq, hst_succ n]
    refine subset_trans ?_ subset_union_right
    exact subset_iUnion_of_subset (0 : Fin (n + 1)) <|
      subset_iUnion_of_subset ζ <|
        subset_biUnion_of_mem ⟨hP', hne⟩
  -- Define `Aall ξ := ⋃ n, (st n).val ξ` and `H ξ := ⋃ i ∈ Aall ξ, U i`.
  let Aall (ξ : J) : Set ι := ⋃ n : ℕ, (st n).val ξ
  have hAall_card (ξ : J) : #(Aall ξ) < κ := by
    have hEq : Aall ξ = ⋃ n : ULift.{u} ℕ, (st n.down).val ξ := by ext i; simp only [mem_iUnion,
        ULift.exists, Aall]
    rw [hEq]
    calc #(⋃ n : ULift.{u} ℕ, (st n.down).val ξ : Set ι)
        ≤ Cardinal.sum (fun n : ULift.{u} ℕ ↦ #((st n.down).val ξ)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : ULift.{u} ℕ ↦ μ ξ) :=
          Cardinal.sum_le_sum _ _ fun n ↦ (st n.down).property ξ
      _ = #(ULift.{u} ℕ) * μ ξ := by simp only [sum_const, lift_eq_id, mk_eq_aleph0, id_eq]
      _ = ℵ₀ * μ ξ := by rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
      _ ≤ μ ξ * μ ξ := mul_le_mul' (hμ_inf ξ) le_rfl
      _ = μ ξ := Cardinal.mul_eq_self (hμ_inf ξ)
      _ < κ := hμ_lt ξ
  let H (ξ : J) : Set X := ⋃ i ∈ Aall ξ, U i
  have hHo (ξ : J) : IsOpen (H ξ) := isOpen_biUnion fun i _ ↦ hUo i
  have hHcov : (⋃ ξ : J, H ξ) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hxi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ x)
    obtain ⟨ξ, hiξ⟩ := mem_iUnion.1 (hB₀_cov.symm ▸ mem_univ i)
    exact mem_iUnion.2 ⟨ξ, mem_iUnion₂.2 ⟨i, mem_iUnion.2 ⟨0, hiξ⟩, hxi⟩⟩
  -- Key Shelah closure property: for EVERY `S : Set J`, `⋃ ξ ∈ S, H ξ` is closed in `X`!
  have hH_union_closed (S : Set J) : IsClosed (⋃ ξ ∈ S, H ξ) := by
    rw [← closure_eq_iff_isClosed]
    refine Subset.antisymm (fun x hxcl ↦ ?_) subset_closure
    obtain ⟨i₀, hxi₀⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ x)
    obtain ⟨ζ, hi₀ζ⟩ := mem_iUnion.1 (hB₀_cov.symm ▸ mem_univ i₀)
    let U₀ : Set X := ⋃ i ∈ (st 0).val ζ, U i
    have hU₀o : IsOpen U₀ := isOpen_biUnion fun i _ ↦ hUo i
    have hxU₀ : x ∈ U₀ := mem_iUnion₂.2 ⟨i₀, hi₀ζ, hxi₀⟩
    have hxF₀ : x ∈ closure U₀ := subset_closure hxU₀
    obtain ⟨P₀, hP₀mem, hxP₀⟩ := mem_sUnion.1 ((hmkPart_spec (st 0) ζ).2.1.symm ▸ hxF₀)
    obtain ⟨_, _, W, hWo, hP₀eq⟩ := (hmkPart_spec (st 0) ζ).1 P₀ hP₀mem
    have hPWo : IsOpen (W ∩ U₀) := hWo.inter hU₀o
    have hxPW : x ∈ W ∩ U₀ := ⟨(hP₀eq ▸ hxP₀).1, hxU₀⟩
    obtain ⟨y, hyPW, hyU⟩ := mem_closure_iff.1 hxcl (W ∩ U₀) hPWo hxPW
    have hyP₀ : y ∈ P₀ := hP₀eq.symm ▸ ⟨hyPW.1, subset_closure hyPW.2⟩
    obtain ⟨ξ, hξS, hyH⟩ := mem_iUnion₂.1 hyU
    obtain ⟨i, hiA, hyi⟩ := mem_iUnion₂.1 hyH
    obtain ⟨n, hin⟩ := mem_iUnion.1 hiA
    have hne : (P₀ ∩ closure (⋃ j ∈ (st n).val ξ, U j)).Nonempty :=
      ⟨y, hyP₀, subset_closure (mem_iUnion₂.2 ⟨i, hin, hyi⟩)⟩
    have hsub := hst_absorb n ξ ζ hP₀mem hne
    obtain ⟨j, hjcov, hxj⟩ := mem_iUnion₂.1 (hcovOf_sub (st 0) ζ hP₀mem hxP₀)
    exact mem_iUnion₂.2 ⟨ξ, hξS, mem_iUnion₂.2 ⟨j, mem_iUnion.2 ⟨n + 1, hsub hjcov⟩, hxj⟩⟩
  have hH_clopen (S : Set J) : IsClopen (⋃ ξ ∈ S, H ξ) :=
    ⟨hH_union_closed S, isOpen_biUnion fun ξ _ ↦ hHo ξ⟩
  let Q (ξ : J) : Set X := H ξ \ ⋃ η ∈ Iio ξ, H η
  have hQclopen (ξ : J) : IsClopen (Q ξ) := by
    have hEq : H ξ = ⋃ η ∈ ({ξ} : Set J), H η := by simp only [mem_singleton_iff,
        iUnion_iUnion_eq_left]
    exact (hEq ▸ hH_clopen {ξ}).diff (hH_clopen (Iio ξ))
  have hQdisj : Pairwise fun ξ₁ ξ₂ : J ↦ Disjoint (Q ξ₁) (Q ξ₂) := by
    intro ξ₁ ξ₂ hne
    rw [disjoint_left]
    intro x hx₁ hx₂
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact hx₂.2 (mem_iUnion₂.2 ⟨ξ₁, hlt, hx₁.1⟩)
    · exact hx₁.2 (mem_iUnion₂.2 ⟨ξ₂, hgt, hx₂.1⟩)
  have hQcov : (⋃ ξ : J, Q ξ) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    have hne : {ξ : J | x ∈ H ξ}.Nonempty := by
      obtain ⟨ξ, hξ⟩ := mem_iUnion.1 (hHcov.symm ▸ mem_univ x)
      exact ⟨ξ, hξ⟩
    let ξ₀ : J := wellFounded_lt.min _ hne
    have hξ₀ : x ∈ H ξ₀ := wellFounded_lt.min_mem _ hne
    refine mem_iUnion.2 ⟨ξ₀, hξ₀, fun hxprev ↦ ?_⟩
    obtain ⟨η, hηlt, hxHη⟩ := mem_iUnion₂.1 hxprev
    exact wellFounded_lt.not_lt_min {ξ : J | x ∈ H ξ} hxHη hηlt
  exact paracompactSpace_of_clopen_paracompact_partition hQclopen hQdisj hQcov fun ξ ↦
    hIH (Q ξ) (hQclopen ξ).isClosed (Aall ξ) (hAall_card ξ) sdiff_subset

/-- Well-founded cardinal induction combining the `≤ ℵ₀`, regular, and singular cases. -/
private theorem paracompact_of_pointCountable_compactClosure_card_of_cwh (κ : Cardinal.{u}) :
    ∀ {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X]
      {ι : Type u} {U : ι → Set X},
      (∀ i, IsOpen (U i)) →
      (∀ i, IsCompact (closure (U i))) →
      (∀ x : X, {i : ι | x ∈ U i}.Countable) →
      (⋃ i, U i) = Set.univ →
      #ι ≤ κ →
      (∀ D : Set X, IsClosed D → DiscreteTopology D →
        ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
          Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂)) →
      ParacompactSpace X := by
  induction κ using WellFoundedLT.induction with
  | ind κ ih =>
    intro X _ _ _ ι U hUo hUcomp hUpc hUcov hι hcwh
    by_cases hcnt : κ ≤ (ℵ₀ : Cardinal.{u})
    · have : Countable ι := Cardinal.mk_le_aleph0_iff.1 (hι.trans hcnt)
      have hLind : LindelofSpace X := isLindelof_univ_iff.1 <| by
        have hEq : (⋃ i : ι, closure (U i)) = Set.univ :=
          eq_univ_of_forall fun x ↦ by
            obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ x)
            exact mem_iUnion.2 ⟨i, subset_closure hi⟩
        rw [← hEq]
        exact isLindelof_iUnion_isCompact hUcomp
      exact TopologyByExample.paracompactSpace_of_regularSpace_of_lindelofSpace
    · have hκinf : (ℵ₀ : Cardinal.{u}) < κ := lt_of_not_ge hcnt
      have hIH : ∀ (F : Set X), IsClosed F →
          ∀ (B : Set ι), #B < κ → F ⊆ (⋃ i ∈ B, U i) → ParacompactSpace F := by
        intro F hFc B hB hFB
        have : NormalSpace F := hFc.isClosedEmbedding_subtypeVal.normalSpace
        refine ih #B hB (X := F) (ι := B) (U := fun i ↦ Subtype.val ⁻¹' U i.val)
          (fun i ↦ (hUo i.val).preimage continuous_subtypeVal)
          (fun i ↦ by
            have hcl : IsClosed (Subtype.val '' closure (Subtype.val ⁻¹' U i.val : Set F)) :=
              hFc.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_closure
            exact hFc.isClosedEmbedding_subtypeVal.isInducing.isCompact_iff.2
              ((hUcomp i.val).of_isClosed_subset hcl
                ((image_closure_subset_closure_image continuous_subtypeVal).trans
                  (closure_mono (image_preimage_subset _ _)))))
          (fun x ↦ (hUpc x.val).preimage Subtype.val_injective)
          (by
            ext ⟨x, hxF⟩
            simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
            obtain ⟨i, hiB, hxi⟩ := mem_iUnion₂.1 (hFB hxF)
            exact ⟨⟨i, hiB⟩, hxi⟩)
          le_rfl (closedSubspace_cwh hcwh hFc)
      rcases Cardinal.isRegular_or_isSingular hκinf.le with hreg | hsing
      · exact normal_metalindelof_regular_step_of_cwh hκinf hreg hUo hUcomp hUpc hUcov hι hcwh hIH
      · exact normal_metalindelof_singular_step_of_cwh hκinf hsing hUo hUcomp hUpc hUcov hι hcwh hIH

end RegularAndSingularInduction

/-- **Balogh–Fleissner–Shelah ZFC paracompactness theorem**: every normal, locally compact,
Hausdorff, metalindelöf, collectionwise Hausdorff space (of arbitrary cardinality) is
paracompact. -/
theorem normal_locallyCompact_t2_metalindelof_paracompact_of_cwh
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [LocallyCompactSpace X] [T2Space X]
    (hml : ∀ (𝒰 : Set (Set X)), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = Set.univ →
      ∃ (ι : Type u) (W : ι → Set X),
        (∀ i, IsOpen (W i)) ∧ (∀ i, ∃ U ∈ 𝒰, W i ⊆ U) ∧
        (∀ x : X, {i : ι | x ∈ W i}.Countable) ∧ (⋃ i, W i) = Set.univ)
    (hcwh : ∀ D : Set X, IsClosed D → DiscreteTopology D →
      ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
        Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂)) :
    ParacompactSpace X := by
  classical
  let 𝒰 : Set (Set X) := {U : Set X | IsOpen U ∧ IsCompact (closure U)}
  have h𝒰cov : ⋃₀ 𝒰 = Set.univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨K, hKc, hKnhd⟩ := exists_compact_mem_nhds x
    obtain ⟨U, hUK, hUo, hxU⟩ := mem_nhds_iff.1 hKnhd
    have hUc : IsCompact (closure U) :=
      hKc.of_isClosed_subset isClosed_closure (closure_minimal hUK hKc.isClosed)
    exact mem_sUnion.2 ⟨U, ⟨hUo, hUc⟩, hxU⟩
  obtain ⟨ι, W, hWo, hWref, hWpc, hWcov⟩ := hml 𝒰 (fun _ h ↦ h.1) h𝒰cov
  have hWcomp : ∀ i, IsCompact (closure (W i)) := fun i ↦ by
    obtain ⟨U, hU𝒰, hWU⟩ := hWref i
    exact hU𝒰.2.of_isClosed_subset isClosed_closure (closure_mono hWU)
  exact paracompact_of_pointCountable_compactClosure_card_of_cwh #ι hWo hWcomp hWpc hWcov
    le_rfl hcwh

/-! ## Part 3: Countably tight local decomposition and Corson/Eberlein applications (ZFC) -/

/-- Helper: `ℵ₁`-collectionwise Hausdorff passes to closed subspaces. -/
private lemma closed_subtype_alephOneCWH {X : Type u} [TopologicalSpace X]
    {F : Set X} (hFc : IsClosed F)
    (hcwh : ∀ D : Set X, IsClosed D → DiscreteTopology D →
      #D ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1) →
      ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
        Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂)) :
    ∀ D : Set F, IsClosed D → DiscreteTopology D →
      #D ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1) →
      ∃ O : D → Set F, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
        Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂) := by
  intro D hDc hDdisc hDcard
  let DX : Set X := Subtype.val '' D
  have hDXc : IsClosed DX := hFc.isClosedEmbedding_subtypeVal.isClosedMap D hDc
  have hDXdisc : DiscreteTopology DX := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨_, d, hdD, rfl⟩
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.1 (isOpen_discrete ({⟨d, hdD⟩} : Set D))
    obtain ⟨O, hOo, hOeq⟩ := isOpen_induced_iff.1 hVo
    refine isOpen_induced_iff.2 ⟨O, hOo, ?_⟩
    ext ⟨_, e, heD, rfl⟩
    simp only [mem_preimage, mem_singleton_iff]
    have heV : e ∈ V ↔ e ∈ Subtype.val ⁻¹' O := by rw [hOeq]
    have hed : (⟨e, heD⟩ : D) ∈ Subtype.val ⁻¹' V ↔ (⟨e, heD⟩ : D) = ⟨d, hdD⟩ := by
      rw [hVeq, mem_singleton_iff]
    exact ⟨fun heO ↦ Subtype.ext (congrArg (fun p : D ↦ p.val.val) (hed.1 (heV.2 heO))),
      fun hEq ↦ heV.1 (hed.2 (Subtype.ext (Subtype.ext (congrArg (fun p : DX ↦ p.val) hEq))))⟩
  have hDXcard : #DX ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1) := by
    rw [Cardinal.mk_image_eq Subtype.val_injective]
    exact hDcard
  obtain ⟨O, hOo, hDO, hOdisj⟩ := hcwh DX hDXc hDXdisc hDXcard
  exact ⟨fun d ↦ Subtype.val ⁻¹' O ⟨d.val.val, d.val, d.property, rfl⟩,
    fun d ↦ (hOo _).preimage continuous_subtypeVal,
    fun d ↦ hDO ⟨d.val.val, d.val, d.property, rfl⟩,
    fun d₁ d₂ hne ↦ (hOdisj fun h ↦
      hne (Subtype.ext (Subtype.ext (congrArg (fun p : DX ↦ p.val) h)))).preimage _⟩

/-- Helper: in a normal locally compact Hausdorff space, every point has an open `σ`-compact
neighborhood. -/
private lemma exists_open_sigmaCompact_nhds {X : Type u} [TopologicalSpace X]
    [NormalSpace X] [LocallyCompactSpace X] [T2Space X] (x : X) :
    ∃ O : Set X, IsOpen O ∧ x ∈ O ∧
      ∃ L : ℕ → Set X, (∀ n, IsCompact (L n)) ∧ (⋃ n, L n) = O := by
  obtain ⟨Kx, hKxc, hKxnhd⟩ := exists_compact_mem_nhds x
  obtain ⟨Vx, hVxK, hVxo, hxVx⟩ := mem_nhds_iff.1 hKxnhd
  obtain ⟨f, hfx0, hf1, _⟩ :=
    exists_continuous_zero_one_of_isClosed isClosed_singleton hVxo.isClosed_compl
      (disjoint_singleton_left.2 (not_not.2 hxVx))
  let O : Set X := {y : X | f y < 1}
  have hOo : IsOpen O := isOpen_lt f.continuous continuous_const
  have hxO : x ∈ O := by
    change f x < 1
    rw [hfx0 (mem_singleton x)]; norm_num
  let L (n : ℕ) : Set X := {y : X | f y ≤ 1 - 1 / ((n : ℝ) + 2)}
  have hLc : ∀ n, IsCompact (L n) := fun n ↦ by
    have hcl : IsClosed (L n) := isClosed_le f.continuous continuous_const
    refine hKxc.of_isClosed_subset hcl fun y hy ↦ hVxK ?_
    by_contra hynot
    have hy1 : f y = 1 := hf1 hynot
    have hle : (1 : ℝ) ≤ 1 - 1 / ((n : ℝ) + 2) := by
      have : f y ≤ 1 - 1 / ((n : ℝ) + 2) := hy
      linarith
    have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
    linarith
  have hLcov : (⋃ n : ℕ, L n) = O := by
    ext y
    simp only [L, O, mem_iUnion, mem_ofPred_eq]
    constructor
    · rintro ⟨n, hn⟩
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
      linarith
    · intro hy
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 hy)
      refine ⟨n, ?_⟩
      have h1 : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / ((n : ℝ) + 1) := by
        apply one_div_le_one_div_of_le (by positivity)
        linarith
      linarith
  exact ⟨O, hOo, hxO, L, hLc, hLcov⟩

/-- Helper: in a normal locally compact `T₂` metalindelöf `ℵ₁`-cwH space, the closure of any open
`σ`-compact set is Lindelöf and hence lies inside a larger open `σ`-compact set. -/
private lemma sigmaCompact_closure_step {X : Type u} [TopologicalSpace X]
    [NormalSpace X] [LocallyCompactSpace X] [T2Space X]
    (hml : ∀ (𝒰 : Set (Set X)), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = Set.univ →
      ∃ (ι : Type u) (W : ι → Set X),
        (∀ i, IsOpen (W i)) ∧ (∀ i, ∃ U ∈ 𝒰, W i ⊆ U) ∧
        (∀ x : X, {i : ι | x ∈ W i}.Countable) ∧ (⋃ i, W i) = Set.univ)
    (hcwh : ∀ D : Set X, IsClosed D → DiscreteTopology D →
      #D ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1) →
      ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
        Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂))
    {S : Set X} (hSo : IsOpen S)
    (hSσ : ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ (⋃ n, K n) = S) :
    ∃ S' : Set X, IsOpen S' ∧ S ⊆ S' ∧ closure S ⊆ S' ∧
      ∃ K' : ℕ → Set X, (∀ n, IsCompact (K' n)) ∧ (⋃ n, K' n) = S' := by
  classical
  obtain ⟨K, hKc, hKcov⟩ := hSσ
  let F : Set X := closure S
  have hFc : IsClosed F := isClosed_closure
  have : NormalSpace F := hFc.isClosedEmbedding_subtypeVal.normalSpace
  have hKF : ∀ n, IsCompact (Subtype.val ⁻¹' K n : Set F) := fun n ↦ by
    have hsub : K n ⊆ F := (hKcov ▸ subset_iUnion K n).trans subset_closure
    have hcl : IsClosed (Subtype.val '' (Subtype.val ⁻¹' K n : Set F)) := by
      rw [image_preimage_eq_iff.2 (by simpa [Subtype.range_val] using hsub)]
      exact (hKc n).isClosed
    exact hFc.isClosedEmbedding_subtypeVal.isInducing.isCompact_iff.2
      ((hKc n).of_isClosed_subset hcl (image_preimage_subset _ _))
  have hKFdense : Dense (⋃ n : ℕ, (Subtype.val ⁻¹' K n : Set F)) := by
    rw [dense_iff_closure_eq]
    refine eq_univ_of_forall fun ⟨x, hxF⟩ ↦ ?_
    rw [mem_closure_iff]
    intro V hVo hxV
    obtain ⟨O, hOo, rfl⟩ := isOpen_induced_iff.1 hVo
    obtain ⟨y, hyO, hyS⟩ := mem_closure_iff.1 hxF O hOo hxV
    obtain ⟨n, hyn⟩ := mem_iUnion.1 (hKcov.symm ▸ hyS)
    exact ⟨⟨y, subset_closure hyS⟩, hyO, mem_iUnion.2 ⟨n, hyn⟩⟩
  have hFml : ∀ (𝒱 : Set (Set F)), (∀ V ∈ 𝒱, IsOpen V) → ⋃₀ 𝒱 = Set.univ →
      ∃ (κ : Type u) (T : κ → Set F),
        (∀ j, IsOpen (T j)) ∧ (∀ j, ∃ V ∈ 𝒱, T j ⊆ V) ∧
        (∀ x : F, {j : κ | x ∈ T j}.Countable) ∧ (⋃ j, T j) = Set.univ := by
    intro 𝒱 h𝒱o h𝒱cov
    have hOex : ∀ V : 𝒱, ∃ O : Set X, IsOpen O ∧ Subtype.val ⁻¹' O = V.val := fun V ↦
      isOpen_induced_iff.1 (h𝒱o V.val V.property)
    choose Oof hOof hOeq using hOex
    let 𝒱' : Set (Set X) := insert Fᶜ (range Oof)
    have h𝒱'o : ∀ O ∈ 𝒱', IsOpen O := by
      rintro O (rfl | ⟨V, rfl⟩)
      · exact hFc.isOpen_compl
      · exact hOof V
    have h𝒱'cov : ⋃₀ 𝒱' = Set.univ := eq_univ_of_forall fun x ↦ by
      by_cases hxF : x ∈ F
      · obtain ⟨V, hV𝒱, hxV⟩ := mem_sUnion.1 (h𝒱cov.symm ▸ mem_univ (⟨x, hxF⟩ : F))
        have hxO : x ∈ Oof ⟨V, hV𝒱⟩ := by
          have : (⟨x, hxF⟩ : F) ∈ Subtype.val ⁻¹' Oof ⟨V, hV𝒱⟩ := (hOeq ⟨V, hV𝒱⟩).symm ▸ hxV
          exact this
        exact mem_sUnion.2 ⟨Oof ⟨V, hV𝒱⟩, Or.inr ⟨⟨V, hV𝒱⟩, rfl⟩, hxO⟩
      · exact mem_sUnion.2 ⟨Fᶜ, Or.inl rfl, hxF⟩
    obtain ⟨κ, T', hT'o, hT'ref, hT'pc, hT'cov⟩ := hml 𝒱' h𝒱'o h𝒱'cov
    let κ' : Type u := {j : κ // (T' j ∩ F).Nonempty}
    refine ⟨κ', fun j ↦ Subtype.val ⁻¹' T' j.val,
      fun j ↦ (hT'o j.val).preimage continuous_subtypeVal, fun j ↦ ?_,
      fun x ↦ (hT'pc x.val).preimage Subtype.val_injective, ?_⟩
    · obtain ⟨O, hO, hsub⟩ := hT'ref j.val
      rcases hO with rfl | ⟨V, rfl⟩
      · obtain ⟨y, hyT, hyF⟩ := j.property
        exact (hsub hyT hyF).elim
      · exact ⟨V.val, V.property, fun y hy ↦ hOeq V ▸ hsub hy⟩
    · ext ⟨x, hxF⟩
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      obtain ⟨j, hxj⟩ := mem_iUnion.1 (hT'cov.symm ▸ mem_univ x)
      exact ⟨⟨j, x, hxj, hxF⟩, hxj⟩
  have hFlind : LindelofSpace F :=
    normal_denseSigmaCompact_metalindelof_lindelof_of_alephOneCWH hKF hKFdense hFml
      (closed_subtype_alephOneCWH hFc hcwh)
  have hF_isLind : IsLindelof F := isLindelof_iff_lindelofSpace.2 hFlind
  choose Oof hOof hxOof Lof hLofc hLofcov using exists_open_sigmaCompact_nhds (X := X)
  obtain ⟨E, hEcnt, hEcov⟩ := isLindelof_iff_countable_subcover.1 hF_isLind Oof hOof
    fun x _ ↦ mem_iUnion.2 ⟨x, hxOof x⟩
  let S' : Set X := S ∪ ⋃ x ∈ E, Oof x
  have hS'o : IsOpen S' := hSo.union (isOpen_biUnion fun x _ ↦ hOof x)
  have hS'σ : ∃ K' : ℕ → Set X, (∀ n, IsCompact (K' n)) ∧ (⋃ n, K' n) = S' := by
    let idx : Type u := ULift.{u} ℕ ⊕ (E × ULift.{u} ℕ)
    have : Countable E := hEcnt.to_subtype
    have : Countable idx := inferInstance
    have : Nonempty idx := ⟨Sum.inl ⟨0⟩⟩
    obtain ⟨e, he⟩ := exists_surjective_nat idx
    let Kidx : idx → Set X
      | Sum.inl n => K n.down
      | Sum.inr (x, m) => Lof x.val m.down
    refine ⟨fun k ↦ Kidx (e k), fun k ↦ ?_, ?_⟩
    · rcases h : e k with n | ⟨x, m⟩
      · simpa only [h] using hKc n.down
      · simpa only [h] using hLofc x.val m.down
    · ext y
      simp only [S', mem_iUnion, mem_union]
      constructor
      · rintro ⟨k, hyk⟩
        rcases h : e k with n | ⟨x, m⟩
        · rw [h] at hyk
          exact Or.inl (hKcov ▸ mem_iUnion.2 ⟨n.down, hyk⟩)
        · rw [h] at hyk
          exact Or.inr ⟨x.val, x.property, (hLofcov x.val) ▸ mem_iUnion.2 ⟨m.down, hyk⟩⟩
      · rintro (hyS | hyE)
        · obtain ⟨n, hyn⟩ := mem_iUnion.1 (hKcov.symm ▸ hyS)
          obtain ⟨k, hk⟩ := he (Sum.inl ⟨n⟩)
          exact ⟨k, by simpa only [hk, Kidx] using hyn⟩
        · obtain ⟨x, hxE, hyO⟩ := hyE
          obtain ⟨m, hym⟩ := mem_iUnion.1 ((hLofcov x).symm ▸ hyO)
          obtain ⟨k, hk⟩ := he (Sum.inr (⟨x, hxE⟩, ⟨m⟩))
          exact ⟨k, by simpa only [hk, Kidx] using hym⟩
  exact ⟨S', hS'o, subset_union_left, hEcov.trans subset_union_right, hS'σ⟩

/-- In a normal, locally compact, Hausdorff, countably tight, metalindelöf, `ℵ₁`-collectionwise
Hausdorff space, every open `σ`-compact subset is contained in a clopen paracompact subset, and
every point has a clopen `σ`-compact neighborhood (ZFC). -/
theorem locallyCompact_t2_normal_countablyTight_metalindelof_clopen_paracompact_of_alephOneCWH
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [LocallyCompactSpace X] [T2Space X]
    [hct : CountablyTightSpace X]
    (hml : ∀ (𝒰 : Set (Set X)), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = Set.univ →
      ∃ (ι : Type u) (W : ι → Set X),
        (∀ i, IsOpen (W i)) ∧ (∀ i, ∃ U ∈ 𝒰, W i ⊆ U) ∧
        (∀ x : X, {i : ι | x ∈ W i}.Countable) ∧ (⋃ i, W i) = Set.univ)
    (hcwh : ∀ D : Set X, IsClosed D → DiscreteTopology D →
      #D ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1) →
      ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
        Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂))
    {S₀ : Set X} (hS₀o : IsOpen S₀)
    (hS₀σ : ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ (⋃ n, K n) = S₀) :
    ∃ C : Set X, IsClopen C ∧ S₀ ⊆ C ∧ ParacompactSpace C := by
  classical
  -- Build the Type I `OmegaOne`-filtration `(V α)` starting from `V ⊥ = S₀`.
  let IΩ := OrdinalCombinatorics.OmegaOne
  let := SuccOrder.ofLinearWellFoundedLT IΩ
  let := WellFoundedLT.toOrderBot IΩ
  let GoodSet : Type u :=
    {S : Set X // IsOpen S ∧ ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ (⋃ n, K n) = S}
  let nextGood (G : GoodSet) : GoodSet :=
    let h := sigmaCompact_closure_step hml hcwh G.property.1 G.property.2
    ⟨Classical.choose h, (Classical.choose_spec h).1, (Classical.choose_spec h).2.2.2⟩
  have hnextGood_sub (G : GoodSet) : G.val ⊆ (nextGood G).val :=
    (Classical.choose_spec (sigmaCompact_closure_step hml hcwh G.property.1 G.property.2)).2.1
  have hnextGood_cl (G : GoodSet) : closure G.val ⊆ (nextGood G).val :=
    (Classical.choose_spec (sigmaCompact_closure_step hml hcwh G.property.1 G.property.2)).2.2.1
  let unionGood {ι₀ : Type} [Countable ι₀] (f : ι₀ → GoodSet) : GoodSet :=
    ⟨⋃ a, (f a).val, isOpen_iUnion fun a ↦ (f a).property.1, by
      by_cases hne : Nonempty ι₀
      · choose K hKc hKcov using fun a ↦ (f a).property.2
        obtain ⟨e, he⟩ := exists_surjective_nat (ι₀ × ℕ)
        refine ⟨fun n ↦ K (e n).1 (e n).2, fun n ↦ hKc _ _, ?_⟩
        ext y
        simp only [mem_iUnion]
        constructor
        · rintro ⟨n, hy⟩; exact ⟨(e n).1, (hKcov _).symm ▸ mem_iUnion.2 ⟨(e n).2, hy⟩⟩
        · rintro ⟨a, hy⟩
          obtain ⟨m, hm⟩ := mem_iUnion.1 ((hKcov a).symm ▸ hy)
          obtain ⟨n, hn⟩ := he (a, m)
          exact ⟨n, hn.symm ▸ hm⟩
      · refine ⟨fun _ ↦ ∅, fun _ ↦ isCompact_empty, ?_⟩
        ext y
        simp only [mem_iUnion, mem_empty_iff_false, exists_const, false_iff, not_exists]
        intro a; exact (hne ⟨a⟩).elim⟩
  let recV (α : IΩ) (f : ∀ β < α, GoodSet) : GoodSet :=
    if α = ⊥ then ⟨S₀, hS₀o, hS₀σ⟩
    else if hsucc : ∃ β : IΩ, α = Order.succ β then
      let β := hsucc.choose
      nextGood (f β (hsucc.choose_spec ▸ Order.lt_succ β))
    else
      have : Countable (Iio α) := Set.countable_coe_iff.2 (Set.to_countable (Iio α))
      unionGood (fun β : Iio α ↦ f β.val β.property)
  let Vg : IΩ → GoodSet := wellFounded_lt.fix recV
  let V (α : IΩ) : Set X := (Vg α).val
  have hVg_eq (α : IΩ) : Vg α = recV α (fun β _ ↦ Vg β) := wellFounded_lt.fix_eq recV α
  have hV_bot : V ⊥ = S₀ := by
    change (Vg ⊥).val = S₀
    rw [hVg_eq ⊥]; simp only [↓reduceIte, recV]
  have hV_succ (β : IΩ) : Vg (Order.succ β) = nextGood (Vg β) := by
    have h0 : Order.succ β ≠ ⊥ := ne_of_gt (lt_of_le_of_lt bot_le (Order.lt_succ β))
    have hsucc : ∃ γ : IΩ, Order.succ β = Order.succ γ := ⟨β, rfl⟩
    have hγ : hsucc.choose = β := (Order.succ_eq_succ_iff.1 hsucc.choose_spec).symm
    rw [hVg_eq (Order.succ β)]
    simp only [recV, h0, ↓reduceIte, ↓reduceDIte, hsucc, hγ]
  have hV_lim (l : IΩ) (hl : IsSuccLimit l) : V l = ⋃ β : Iio l, V β.val := by
    have h0 : l ≠ ⊥ := (Order.isSuccLimit_iff_of_orderBot.1 hl).1
    have hns : ¬∃ β : IΩ, l = Order.succ β := by
      rintro ⟨β, rfl⟩
      exact hl.isSuccPrelimit β (Order.covBy_succ_of_not_isMax (not_isMax β))
    change (Vg l).val = _
    rw [hVg_eq l]
    simp only [recV, h0, hns, ↓reduceIte, ↓reduceDIte, unionGood, V]
  have hVo (α : IΩ) : IsOpen (V α) := (Vg α).property.1
  have hVσ (α : IΩ) : ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ (⋃ n, K n) = V α :=
    (Vg α).property.2
  have hVmono : Monotone V := by
    intro α β hab
    induction β using WellFoundedLT.induction with
    | ind β ih =>
      rcases hab.eq_or_lt with rfl | hlt
      · exact Subset.rfl
      · by_cases hbot : β = ⊥
        · exact (not_lt_bot (hbot ▸ hlt)).elim
        · by_cases hsucc : ∃ γ : IΩ, β = Order.succ γ
          · obtain ⟨γ, rfl⟩ := hsucc
            change V α ⊆ (Vg (Order.succ γ)).val
            rw [hV_succ γ]
            exact (ih γ (Order.lt_succ γ) (Order.le_of_lt_succ hlt)).trans (hnextGood_sub (Vg γ))
          · have hlimβ : IsSuccLimit β :=
              Order.isSuccLimit_iff_of_orderBot.2
                ⟨hbot, Order.isSuccPrelimit_of_succ_ne fun γ hEq ↦ hsucc ⟨γ, hEq.symm⟩⟩
            rw [hV_lim β hlimβ]
            exact subset_iUnion (fun γ : Iio β ↦ V γ.val) ⟨α, hlt⟩
  have hVcl (α β : IΩ) (hlt : α < β) : closure (V α) ⊆ V β := by
    have h1 : closure (V α) ⊆ V (Order.succ α) := by
      change closure (Vg α).val ⊆ (Vg (Order.succ α)).val
      rw [hV_succ α]; exact hnextGood_cl (Vg α)
    exact h1.trans (hVmono (Order.succ_le_of_lt hlt))
  let C : Set X := ⋃ α : IΩ, V α
  have hCo : IsOpen C := isOpen_iUnion hVo
  have hCc : IsClosed C := by
    rw [← closure_eq_iff_isClosed]
    refine Subset.antisymm (fun x hxcl ↦ ?_) subset_closure
    obtain ⟨E, hEC, hEcnt, hxE⟩ := hct.out C x hxcl
    have hpick : ∀ y : E, ∃ α : IΩ, y.val ∈ V α := fun y ↦ mem_iUnion.1 (hEC y.property)
    choose αof hαof using hpick
    have hrange_cnt : (range αof).Countable := by
      have : Countable E := hEcnt.to_subtype
      exact countable_range αof
    obtain ⟨γ, hγ⟩ := OrdinalCombinatorics.exists_bound_of_countable hrange_cnt
    have hEV : E ⊆ V γ := fun y hyE ↦
      hVmono (hγ (mem_range_self ⟨y, hyE⟩)).le (hαof ⟨y, hyE⟩)
    exact mem_iUnion.2
      ⟨Order.succ γ, hVcl γ (Order.succ γ) (Order.lt_succ γ) (closure_mono hEV hxE)⟩
  have hS₀C : S₀ ⊆ C := hV_bot ▸ subset_iUnion V ⊥
  have : NormalSpace C := hCc.isClosedEmbedding_subtypeVal.normalSpace
  let VC (α : IΩ) : Set C := Subtype.val ⁻¹' V α
  have hVCo (α : IΩ) : IsOpen (VC α) := (hVo α).preimage continuous_subtypeVal
  have hVCmono : Monotone VC := fun _ _ h ↦ preimage_mono (hVmono h)
  have hVCcl (α β : IΩ) (hlt : α < β) : closure (VC α) ⊆ VC β := fun ⟨x, hxC⟩ hx ↦
    hVcl α β hlt ((image_closure_subset_closure_image continuous_subtypeVal ⟨⟨x, hxC⟩, hx, rfl⟩) |>
      closure_mono (image_preimage_subset _ _))
  have hVClim (l : IΩ) (hl : IsSuccLimit l) : VC l = ⋃ α : Iio l, VC α.val := by
    ext ⟨x, _⟩; simp only [hV_lim l hl, iUnion_coe_set, mem_Iio, preimage_iUnion, mem_iUnion,
        mem_preimage, exists_prop, VC]
  have hVCcov : (⋃ α : IΩ, VC α) = Set.univ := by
    ext ⟨x, hxC⟩
    simp only [VC, mem_iUnion, mem_preimage, mem_univ, iff_true]
    exact mem_iUnion.1 hxC
  have hVCσ (α : IΩ) : ∃ K : ℕ → Set C, (∀ n, IsCompact (K n)) ∧ (⋃ n, K n) = VC α := by
    obtain ⟨K, hKc, hKcov⟩ := hVσ α
    refine ⟨fun n ↦ Subtype.val ⁻¹' K n, fun n ↦ ?_, ?_⟩
    · have hsub : K n ⊆ C := (hKcov ▸ subset_iUnion K n).trans (subset_iUnion V α)
      have hcl : IsClosed (Subtype.val '' (Subtype.val ⁻¹' K n : Set C)) := by
        rw [image_preimage_eq_iff.2 (by simpa [Subtype.range_val] using hsub)]
        exact (hKc n).isClosed
      exact hCc.isClosedEmbedding_subtypeVal.isInducing.isCompact_iff.2
        ((hKc n).of_isClosed_subset hcl (image_preimage_subset _ _))
    · ext ⟨x, _⟩
      simp only [VC, mem_iUnion, mem_preimage]
      rw [← hKcov, mem_iUnion]
  have hCml : ∃ (κ : Type u) (T : κ → Set C),
      (∀ i, IsOpen (T i)) ∧ (∀ i, ∃ α : IΩ, T i ⊆ VC α) ∧
      (∀ x : C, {i : κ | x ∈ T i}.Countable) ∧ (⋃ i, T i) = Set.univ := by
    let 𝒱 : Set (Set X) := insert Cᶜ (range V)
    have h𝒱o : ∀ O ∈ 𝒱, IsOpen O := by
      rintro O (rfl | ⟨α, rfl⟩)
      · exact hCc.isOpen_compl
      · exact hVo α
    have h𝒱cov : ⋃₀ 𝒱 = Set.univ := eq_univ_of_forall fun x ↦ by
      by_cases hxC : x ∈ C
      · obtain ⟨α, hα⟩ := mem_iUnion.1 hxC
        exact mem_sUnion.2 ⟨V α, Or.inr ⟨α, rfl⟩, hα⟩
      · exact mem_sUnion.2 ⟨Cᶜ, Or.inl rfl, hxC⟩
    obtain ⟨κ, T', hT'o, hT'ref, hT'pc, hT'cov⟩ := hml 𝒱 h𝒱o h𝒱cov
    let κ' : Type u := {j : κ // (T' j ∩ C).Nonempty}
    refine ⟨κ', fun j ↦ Subtype.val ⁻¹' T' j.val,
      fun j ↦ (hT'o j.val).preimage continuous_subtypeVal, fun j ↦ ?_,
      fun x ↦ (hT'pc x.val).preimage Subtype.val_injective, ?_⟩
    · obtain ⟨O, hO, hsub⟩ := hT'ref j.val
      rcases hO with rfl | ⟨α, rfl⟩
      · obtain ⟨y, hyT, hyC⟩ := j.property
        exact (hsub hyT hyC).elim
      · exact ⟨α, preimage_mono hsub⟩
    · ext ⟨x, hxC⟩
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      obtain ⟨j, hxj⟩ := mem_iUnion.1 (hT'cov.symm ▸ mem_univ x)
      exact ⟨⟨j, x, hxj, hxC⟩, hxj⟩
  exact ⟨C, ⟨hCc, hCo⟩, hS₀C,
    normal_metalindelof_typeI_paracompact_of_alephOneCWH hVCo hVCmono hVCcl hVClim hVCcov hVCσ
      hCml (closed_subtype_alephOneCWH hCc hcwh)⟩

/-- **Corson compacta reduction (ZFC)**: every completely normal Corson compactum whose open
subspaces are collectionwise Hausdorff is hereditarily paracompact. -/
theorem corsonCompact_completelyNormal_hereditarilyParacompact_of_open_cwh
    {X : Type u} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X]
    (hcwh : ∀ U : Set X, IsOpen U →
      ∀ D : Set U, IsClosed D → DiscreteTopology D →
        ∃ O : D → Set U, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
          Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂)) :
    HereditarilyParacompactSpace X := by
  have : CompactSpace X := corsonCompact_compact
  have : T2Space X := corsonCompact_t2
  rw [hereditarilyParacompactSpace_iff_open_paracompact]
  intro U hUo
  have : NormalSpace U := completelyNormalSpace_iff_forall_normalSpace.1 inferInstance U
  have : LocallyCompactSpace U := hUo.locallyCompactSpace
  refine normal_locallyCompact_t2_metalindelof_paracompact_of_cwh (X := U) ?_ (hcwh U hUo)
  intro 𝒰 h𝒰o h𝒰cov
  have hOex : ∀ V : 𝒰, ∃ O : Set X, IsOpen O ∧ Subtype.val ⁻¹' O = V.val := fun V ↦
    isOpen_induced_iff.1 (h𝒰o V.val V.property)
  choose Oof hOof hOeq using hOex
  obtain ⟨κ, W, hWo, hWref, hWpc, hWcov⟩ :=
    corsonCompact_hereditarilyMetaLindelof (X := X) (I := 𝒰) (U := fun V ↦ Oof V ∩ U)
      fun V ↦ (hOof V).inter hUo
  refine ⟨κ, fun k ↦ Subtype.val ⁻¹' W k,
    fun k ↦ (hWo k).preimage continuous_subtypeVal, fun k ↦ ?_,
    fun x ↦ hWpc x.val, ?_⟩
  · obtain ⟨V, hWV⟩ := hWref k
    exact ⟨V.val, V.property, fun x hx ↦ hOeq V ▸ (hWV hx).1⟩
  · ext ⟨x, hxU⟩
    simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
    obtain ⟨V, hV𝒰, hxV⟩ := mem_sUnion.1 (h𝒰cov.symm ▸ mem_univ (⟨x, hxU⟩ : U))
    have hxO : x ∈ Oof ⟨V, hV𝒰⟩ := by
      have : (⟨x, hxU⟩ : U) ∈ Subtype.val ⁻¹' Oof ⟨V, hV𝒰⟩ := (hOeq ⟨V, hV𝒰⟩).symm ▸ hxV
      exact this
    have hxI : x ∈ ⋃ V' : 𝒰, (Oof V' ∩ U) :=
      mem_iUnion.2 ⟨⟨V, hV𝒰⟩, hxO, hxU⟩
    exact mem_iUnion.1 (hWcov.symm ▸ hxI)

/-- **Eberlein compacta reduction (ZFC)**: every completely normal Eberlein compactum whose open
subspaces are collectionwise Hausdorff is hereditarily paracompact. -/
theorem eberleinCompact_completelyNormal_hereditarilyParacompact_of_open_cwh
    {X : Type u} [TopologicalSpace X] [EberleinCompactSpace X] [CompletelyNormalSpace X]
    (hcwh : ∀ U : Set X, IsOpen U →
      ∀ D : Set U, IsClosed D → DiscreteTopology D →
        ∃ O : D → Set U, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
          Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂)) :
    HereditarilyParacompactSpace X := by
  have : CorsonCompactSpace X := eberleinCompact_corsonCompact
  exact corsonCompact_completelyNormal_hereditarilyParacompact_of_open_cwh hcwh

/-- `Type 0` specialization of
`corsonCompact_completelyNormal_hereditarilyParacompact_of_open_cwh`. -/
theorem corsonCompact_completelyNormal_hereditarilyParacompact_of_open_cwh_type0
    {X : Type} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X]
    (hcwh : ∀ U : Set X, IsOpen U →
      ∀ D : Set U, IsClosed D → DiscreteTopology D →
        ∃ O : D → Set U, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
          Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂)) :
    HereditarilyParacompactSpace X :=
  corsonCompact_completelyNormal_hereditarilyParacompact_of_open_cwh hcwh

/-- `Type 0` specialization of
`eberleinCompact_completelyNormal_hereditarilyParacompact_of_open_cwh`. -/
theorem eberleinCompact_completelyNormal_hereditarilyParacompact_of_open_cwh_type0
    {X : Type} [TopologicalSpace X] [EberleinCompactSpace X] [CompletelyNormalSpace X]
    (hcwh : ∀ U : Set X, IsOpen U →
      ∀ D : Set U, IsClosed D → DiscreteTopology D →
        ∃ O : D → Set U, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
          Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂)) :
    HereditarilyParacompactSpace X :=
  eberleinCompact_completelyNormal_hereditarilyParacompact_of_open_cwh hcwh

/-- **Corson compacta of weight `≤ ℵ₁` (ZFC)**: if a completely normal compact Hausdorff space `X`
embeds in `Σ(ℝ^Γ)` with `#Γ ≤ ℵ₁` and every open subspace of `X` is `ℵ₁`-collectionwise Hausdorff,
then `X` is hereditarily paracompact. -/
theorem corsonCompact_weightLeAlephOne_completelyNormal_hereditarilyParacompact_of_open_alephOneCWH
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    {Γ : Type u} {e : X → (Γ → ℝ)} (hemb : IsEmbedding e)
    (hsupp : ∀ x : X, {γ : Γ | e x γ ≠ 0}.Countable)
    (hΓ : #Γ ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1))
    (hcwh : ∀ U : Set X, IsOpen U →
      ∀ D : Set U, IsClosed D → DiscreteTopology D →
        #D ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1) →
        ∃ O : D → Set U, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
          Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂)) :
    HereditarilyParacompactSpace X := by
  classical
  have : CorsonCompactSpace X := ⟨⟨inferInstance, inferInstance, Γ, e, hemb, hsupp⟩⟩
  -- Every closed discrete subset `D` of an open subspace `U ⊆ X` has `#D ≤ ℵ₁`, because `X` has a
  -- topological basis of cardinality `≤ ℵ₁` (finite rational coordinate boxes over `Γ`).
  let box (L : List (Γ × ℚ × ℚ)) : Set X :=
    {x : X | ∀ t ∈ L, (t.2.1 : ℝ) < e x t.1 ∧ e x t.1 < (t.2.2 : ℝ)}
  have hbox_basis : ∀ (O : Set X), IsOpen O → ∀ x ∈ O, ∃ L, x ∈ box L ∧ box L ⊆ O := by
    intro O hOo x hxO
    obtain ⟨V, hVo, rfl⟩ := hemb.isInducing.isOpen_iff.1 hOo
    have hVnhd : V ∈ 𝓝 (e x) := hVo.mem_nhds hxO
    rw [nhds_pi, Filter.mem_pi] at hVnhd
    obtain ⟨F, hFfin, G, hG, hFV⟩ := hVnhd
    have hrat : ∀ γ : Γ, ∃ ab : ℚ × ℚ,
        (ab.1 : ℝ) < e x γ ∧ e x γ < (ab.2 : ℝ) ∧ Ioo (ab.1 : ℝ) (ab.2 : ℝ) ⊆ G γ := fun γ ↦ by
      obtain ⟨W, hWG, hWo, hxW⟩ := mem_nhds_iff.1 (hG γ)
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hWo (e x γ) hxW
      obtain ⟨a, _, ha2⟩ := exists_rat_btwn (sub_lt_self (e x γ) hε)
      obtain ⟨b, hb1, _⟩ := exists_rat_btwn (lt_add_of_pos_right (e x γ) hε)
      refine ⟨(a, b), ha2, hb1, fun r ⟨hr1, hr2⟩ ↦ hWG (hball ?_)⟩
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith
    choose ab hab1 hab2 habG using hrat
    let L : List (Γ × ℚ × ℚ) := hFfin.toFinset.toList.map fun γ ↦ (γ, ab γ)
    refine ⟨L, fun t ht ↦ ?_, fun y hy ↦ hFV fun γ hγF ↦ ?_⟩
    · obtain ⟨γ, _, rfl⟩ := List.mem_map.1 ht
      exact ⟨hab1 γ, hab2 γ⟩
    · have hmem : (γ, ab γ) ∈ L :=
        List.mem_map.2 ⟨γ, Finset.mem_toList.2 (hFfin.mem_toFinset.2 hγF), rfl⟩
      exact habG γ (hy (γ, ab γ) hmem)
  have hLcard : #(List (Γ × ℚ × ℚ)) ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1) := by
    let μ : Cardinal.{u} := Cardinal.lift.{u, 0} (Cardinal.aleph 1)
    have hμinf : (ℵ₀ : Cardinal.{u}) ≤ μ := by
      simpa only [Cardinal.lift_aleph0] using Cardinal.lift_le.2 Cardinal.aleph0_lt_aleph_one.le
    have hprod : #(Γ × ℚ × ℚ) ≤ μ := by
      have h1 : #(Γ × ℚ × ℚ) = #Γ * (ℵ₀ * ℵ₀) := by simp only [mk_prod, Cardinal.lift_uzero,
          mk_eq_aleph0, lift_aleph0, Std.le_refl, mul_aleph0_eq]
      rw [h1, Cardinal.mul_aleph0_eq le_rfl]
      calc #Γ * ℵ₀ ≤ μ * μ := mul_le_mul' hΓ hμinf
        _ = μ := Cardinal.mul_eq_self hμinf
    exact (Cardinal.mk_list_le_max _).trans (max_le hμinf hprod)
  refine corsonCompact_completelyNormal_hereditarilyParacompact_of_open_cwh
    fun U hUo D hDc hDdisc ↦ ?_
  have hDcard : #D ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1) := by
    have hiso : ∀ d : D, ∃ L : List (Γ × ℚ × ℚ),
        d.val.val ∈ box L ∧ Subtype.val ⁻¹' box L ∩ D = {d.val} := fun d ↦ by
      obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.1 (isOpen_discrete ({d} : Set D))
      obtain ⟨O, hOo, hOeq⟩ := isOpen_induced_iff.1 hVo
      have hdO : d.val.val ∈ O := by
        have h1 : d.val ∈ V := by
          have : d ∈ Subtype.val ⁻¹' V := hVeq.symm ▸ mem_singleton d; exact this
        have : d.val ∈ Subtype.val ⁻¹' O := hOeq.symm ▸ h1
        exact this
      obtain ⟨L, hdL, hLO⟩ := hbox_basis O hOo d.val.val hdO
      refine ⟨L, hdL, Subset.antisymm ?_ (singleton_subset_iff.2 ⟨hdL, d.property⟩)⟩
      rintro y ⟨hyL, hyD⟩
      have hyV : y ∈ V := hOeq.symm ▸ hLO hyL
      have hEq : (⟨y, hyD⟩ : D) = d := mem_singleton_iff.1 (hVeq ▸ hyV)
      exact mem_singleton_iff.2 (congrArg Subtype.val hEq)
    choose Lof hLmem hLeq using hiso
    have hLinj : Injective Lof := fun d₁ d₂ hEq ↦ by
      have h1 : d₁.val ∈ ({d₂.val} : Set U) := by
        rw [← hLeq d₂, ← hEq]
        exact ⟨hLmem d₁, d₁.property⟩
      exact Subtype.ext (mem_singleton_iff.1 h1)
    exact (Cardinal.mk_le_of_injective hLinj).trans hLcard
  exact hcwh U hUo D hDc hDdisc hDcard

/-- Helper: given a Corson compactum embedded in `Σ(ℝ^Γ)` and a subset `B₀ ⊆ Γ`, there exists a
closed-under-retraction coordinate set `A ⊇ B₀` of cardinality `≤ max #B₀ ℵ₀` and a continuous
coordinate retraction `r : X → X` onto `A`. -/
private lemma corson_retract_exists {X : Type u} [TopologicalSpace X] [CompactSpace X]
    {Γ : Type u} {e : X → (Γ → ℝ)} (hemb : IsEmbedding e)
    (hsupp : ∀ x : X, {γ : Γ | e x γ ≠ 0}.Countable) (B₀ : Set Γ) :
    ∃ (A : Set Γ) (r : X → X),
      B₀ ⊆ A ∧ #A ≤ max #B₀ ℵ₀ ∧ Continuous r ∧
      (∀ x : X, ∀ γ ∈ A, e (r x) γ = e x γ) ∧ (∀ x : X, ∀ γ ∉ A, e (r x) γ = 0) := by
  classical
  let S : Set (Γ → ℝ) := range e
  have hSc : IsClosed S := (isCompact_range hemb.continuous).isClosed
  have hScnt : ∀ w ∈ S, {γ : Γ | w γ ≠ 0}.Countable := by
    rintro _ ⟨x, rfl⟩; exact hsupp x
  let box (L : List (Γ × ℚ × ℚ)) : Set (Γ → ℝ) :=
    {w : Γ → ℝ | ∀ t ∈ L, (t.2.1 : ℝ) < w t.1 ∧ w t.1 < (t.2.2 : ℝ)}
  let wit (L : List (Γ × ℚ × ℚ)) : Set Γ :=
    if h : (S ∩ box L).Nonempty then {γ : Γ | Classical.choose h γ ≠ 0} else ∅
  have hwit_cnt (L : List (Γ × ℚ × ℚ)) : (wit L).Countable := by
    dsimp only [wit]
    split_ifs with h
    · exact hScnt _ (Classical.choose_spec h).1
    · exact countable_empty
  let step (B : Set Γ) : Set Γ :=
    B ∪ ⋃ L : List (B × ℚ × ℚ), wit (L.map fun t ↦ (t.1.val, t.2))
  have hstep_card (B : Set Γ) : #(step B) ≤ max #B ℵ₀ := by
    let μ : Cardinal.{u} := max #B ℵ₀
    have hμinf : ℵ₀ ≤ μ := le_max_right _ _
    have hlist : #(List (B × ℚ × ℚ)) ≤ μ := by
      have hprod : #(B × ℚ × ℚ) ≤ μ := by
        have h1 : #(B × ℚ × ℚ) = #B * (ℵ₀ * ℵ₀) := by simp only [mk_prod, Cardinal.lift_uzero,
            mk_eq_aleph0, lift_aleph0, Std.le_refl, mul_aleph0_eq]
        rw [h1, Cardinal.mul_aleph0_eq le_rfl]
        exact (mul_le_mul' (le_max_left _ _) hμinf).trans_eq (Cardinal.mul_eq_self hμinf)
      exact (Cardinal.mk_list_le_max _).trans (max_le hμinf hprod)
    have hu : #(⋃ L : List (B × ℚ × ℚ), wit (L.map fun t ↦ (t.1.val, t.2)) : Set Γ) ≤ μ := by
      calc #(⋃ L : List (B × ℚ × ℚ), wit (L.map fun t ↦ (t.1.val, t.2)) : Set Γ)
          ≤ Cardinal.sum (fun L : List (B × ℚ × ℚ) ↦ #(wit (L.map fun t ↦ (t.1.val, t.2)))) :=
            Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _ : List (B × ℚ × ℚ) ↦ (ℵ₀ : Cardinal.{u})) :=
            Cardinal.sum_le_sum _ _ fun L ↦ Cardinal.le_aleph0_iff_set_countable.2 (hwit_cnt _)
        _ = #(List (B × ℚ × ℚ)) * ℵ₀ := by simp only [sum_const, lift_eq_id, id_eq]
        _ ≤ μ * μ := mul_le_mul' hlist hμinf
        _ = μ := Cardinal.mul_eq_self hμinf
    exact (Cardinal.mk_union_le _ _).trans
      ((add_le_add (le_max_left _ _) hu).trans_eq (Cardinal.add_eq_self hμinf))
  let An (n : ℕ) : Set Γ := step^[n] B₀
  have hAn_mono : Monotone An := monotone_nat_of_le_succ fun n ↦ by
    simpa only [An, Function.iterate_succ_apply'] using subset_union_left
  have hAn_card (n : ℕ) : #(An n) ≤ max #B₀ ℵ₀ := by
    induction n with
    | zero => exact le_max_left _ _
    | succ n ih =>
      have hEq : An (n + 1) = step (An n) := Function.iterate_succ_apply' step n B₀
      rw [hEq]
      exact (hstep_card (An n)).trans (max_le ih (le_max_right _ _))
  let A : Set Γ := ⋃ n : ℕ, An n
  have hB₀A : B₀ ⊆ A := subset_iUnion An 0
  have hAcard : #A ≤ max #B₀ ℵ₀ := by
    have hEq : A = ⋃ n : ULift.{u} ℕ, An n.down := by ext γ; simp only [mem_iUnion, ULift.exists, A]
    rw [hEq]
    calc #(⋃ n : ULift.{u} ℕ, An n.down : Set Γ)
        ≤ Cardinal.sum (fun n : ULift.{u} ℕ ↦ #(An n.down)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : ULift.{u} ℕ ↦ max #B₀ ℵ₀) :=
          Cardinal.sum_le_sum _ _ fun n ↦ hAn_card n.down
      _ = ℵ₀ * max #B₀ ℵ₀ := by simp only [sum_const, lift_eq_id, mk_eq_aleph0, id_eq,
          le_sup_right, aleph0_mul_eq]
      _ ≤ max #B₀ ℵ₀ * max #B₀ ℵ₀ := mul_le_mul' (le_max_right _ _) le_rfl
      _ = max #B₀ ℵ₀ := Cardinal.mul_eq_self (le_max_right _ _)
  have hAclosed : ∀ L : List (Γ × ℚ × ℚ), (∀ t ∈ L, t.1 ∈ A) → wit L ⊆ A := by
    intro L hLA
    have hfin : ∃ N : ℕ, ∀ t ∈ L, t.1 ∈ An N := by
      induction L with
      | nil => exact ⟨0, fun _ h ↦ (List.not_mem_nil h).elim⟩
      | cons t ts ih =>
        obtain ⟨n₁, hn₁⟩ := mem_iUnion.1 (hLA t List.mem_cons_self)
        obtain ⟨n₂, hn₂⟩ := ih fun s hs ↦ hLA s (List.mem_cons_of_mem t hs)
        refine ⟨max n₁ n₂, fun s hs ↦ ?_⟩
        rcases List.mem_cons.1 hs with rfl | hs'
        · exact hAn_mono (le_max_left _ _) hn₁
        · exact hAn_mono (le_max_right _ _) (hn₂ s hs')
    obtain ⟨N, hN⟩ := hfin
    let L' : List (An N × ℚ × ℚ) := L.attach.map fun p ↦ (⟨p.val.1, hN p.val p.property⟩, p.val.2)
    have hmap : L'.map (fun t ↦ (t.1.val, t.2)) = L := by
      refine List.ext_getElem (by simp [L']) fun i hi₁ hi₂ ↦ ?_
      simp only [List.map_map, List.getElem_map, List.getElem_attach, comp_apply, Prod.mk.eta, L']
    intro γ hγ
    refine mem_iUnion.2 ⟨N + 1, ?_⟩
    rw [show An (N + 1) = step (An N) from Function.iterate_succ_apply' step N B₀]
    exact Or.inr (mem_iUnion.2 ⟨L', hmap.symm ▸ hγ⟩)
  have hret_mem : ∀ x : X, (fun γ ↦ if γ ∈ A then e x γ else 0) ∈ S := by
    intro x
    let rx : Γ → ℝ := fun γ ↦ if γ ∈ A then e x γ else 0
    rw [← hSc.closure_eq, mem_closure_iff_nhds]
    intro V hV
    rw [nhds_pi, Filter.mem_pi] at hV
    obtain ⟨F, hFfin, O, hO, hFV⟩ := hV
    have hrat : ∀ γ : Γ, ∃ ab : ℚ × ℚ,
        (ab.1 : ℝ) < rx γ ∧ rx γ < (ab.2 : ℝ) ∧ Ioo (ab.1 : ℝ) (ab.2 : ℝ) ⊆ O γ := fun γ ↦ by
      obtain ⟨W, hWO, hWo, hxW⟩ := mem_nhds_iff.1 (hO γ)
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hWo (rx γ) hxW
      obtain ⟨a, _, ha2⟩ := exists_rat_btwn (sub_lt_self (rx γ) hε)
      obtain ⟨b, hb1, _⟩ := exists_rat_btwn (lt_add_of_pos_right (rx γ) hε)
      refine ⟨(a, b), ha2, hb1, fun r ⟨hr1, hr2⟩ ↦ hWO (hball ?_)⟩
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith
    choose ab hab1 hab2 habO using hrat
    let FA : Finset Γ := (hFfin.inter_of_left A).toFinset
    let L : List (Γ × ℚ × ℚ) := FA.toList.map fun γ ↦ (γ, ab γ)
    have hLA : ∀ t ∈ L, t.1 ∈ A := by
      intro t ht
      obtain ⟨γ, hγ, rfl⟩ := List.mem_map.1 ht
      exact ((hFfin.inter_of_left A).mem_toFinset.1 (Finset.mem_toList.1 hγ)).2
    have hxL : e x ∈ S ∩ box L := by
      refine ⟨⟨x, rfl⟩, fun t ht ↦ ?_⟩
      obtain ⟨γ, hγ, rfl⟩ := List.mem_map.1 ht
      have hγA : γ ∈ A := ((hFfin.inter_of_left A).mem_toFinset.1 (Finset.mem_toList.1 hγ)).2
      have h1 := hab1 γ; have h2 := hab2 γ
      simp only [rx, hγA, ↓reduceIte] at h1 h2
      exact ⟨h1, h2⟩
    have hne : (S ∩ box L).Nonempty := ⟨e x, hxL⟩
    let y : Γ → ℝ := Classical.choose hne
    have hyS : y ∈ S := (Classical.choose_spec hne).1
    have hyL : y ∈ box L := (Classical.choose_spec hne).2
    have hysupp : {γ : Γ | y γ ≠ 0} ⊆ A := by
      have hsub := hAclosed L hLA
      simpa only [wit, hne, ↓reduceDIte] using hsub
    refine ⟨y, hFV fun γ hγF ↦ ?_, hyS⟩
    by_cases hγA : γ ∈ A
    · have hmemL : (γ, ab γ) ∈ L := List.mem_map.2
        ⟨γ, Finset.mem_toList.2 ((hFfin.inter_of_left A).mem_toFinset.2 ⟨hγF, hγA⟩), rfl⟩
      exact habO γ (hyL (γ, ab γ) hmemL)
    · have hy0 : y γ = 0 := by by_contra hne0; exact hγA (hysupp hne0)
      have hr0 : rx γ = 0 := by simp only [hγA, ↓reduceIte, rx]
      rw [hy0, ← hr0]
      exact mem_of_mem_nhds (hO γ)
  choose r hr using hret_mem
  have hrcont : Continuous r := hemb.continuous_iff.2 <| by
    have hEq : e ∘ r = fun x γ ↦ if γ ∈ A then e x γ else 0 := funext hr
    rw [hEq]
    refine continuous_pi fun γ ↦ ?_
    by_cases hγ : γ ∈ A
    · simp only [hγ, ↓reduceIte]
      exact (continuous_apply γ).comp hemb.continuous
    · simp only [hγ, ↓reduceIte]
      exact continuous_const
  exact ⟨A, r, hB₀A, hAcard, hrcont,
    fun x γ hγ ↦ by rw [hr x]; simp only [hγ, ↓reduceIte],
    fun x γ hγ ↦ by rw [hr x]; simp only [hγ, ↓reduceIte]⟩

/-- **Coordinate-retraction reduction of `ℵ₁`-cwH to weight `≤ ℵ₁` (ZFC)**: if every open subspace
of every completely normal compact Hausdorff space embedded in `Σ(ℝ^A)` with `#A ≤ ℵ₁` is
`ℵ₁`-collectionwise Hausdorff, then every open subspace of every completely normal Corson compactum
(of arbitrary weight) is `ℵ₁`-collectionwise Hausdorff. -/
theorem corsonCompact_open_alephOneCWH_of_weightLeAlephOne
    {X : Type u} [TopologicalSpace X] [CorsonCompactSpace X] [CompletelyNormalSpace X]
    (hweight : ∀ (Y : Type u) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
      [CompletelyNormalSpace Y] (A : Type u) (eA : Y → (A → ℝ)),
      IsEmbedding eA → (∀ y : Y, {a : A | eA y a ≠ 0}.Countable) →
      #A ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1) →
      ∀ V : Set Y, IsOpen V → ∀ D : Set V, IsClosed D → DiscreteTopology D →
        #D ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1) →
        ∃ O : D → Set V, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
          Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂)) :
    ∀ U : Set X, IsOpen U → ∀ D : Set U, IsClosed D → DiscreteTopology D →
      #D ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1) →
      ∃ O : D → Set U, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
        Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂) := by
  classical
  have : CompactSpace X := corsonCompact_compact
  have : T2Space X := corsonCompact_t2
  rcases ‹CorsonCompactSpace X› with ⟨⟨_, _, Γ, e, hemb, hsupp⟩⟩
  intro U hUo D hDc hDdisc hDcard
  let μ : Cardinal.{u} := Cardinal.lift.{u, 0} (Cardinal.aleph 1)
  have hμinf : (ℵ₀ : Cardinal.{u}) ≤ μ := by
    simpa only [Cardinal.lift_aleph0] using Cardinal.lift_le.2 Cardinal.aleph0_lt_aleph_one.le
  let B₀ : Set Γ := ⋃ d : D, {γ : Γ | e d.val.val γ ≠ 0}
  have hB₀card : #B₀ ≤ μ := by
    calc #B₀ ≤ Cardinal.sum (fun d : D ↦ #{γ : Γ | e d.val.val γ ≠ 0}) :=
          Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : D ↦ (ℵ₀ : Cardinal.{u})) :=
          Cardinal.sum_le_sum _ _ fun d ↦ Cardinal.le_aleph0_iff_set_countable.2 (hsupp d.val.val)
      _ = #D * ℵ₀ := by simp only [sum_const, lift_eq_id, id_eq]
      _ ≤ μ * μ := mul_le_mul' hDcard hμinf
      _ = μ := Cardinal.mul_eq_self hμinf
  obtain ⟨A, r, hB₀A, hAcard, hrcont, hr_in, hr_out⟩ := corson_retract_exists hemb hsupp B₀
  have hAle : #A ≤ μ := hAcard.trans (max_le hB₀card hμinf)
  have hrd : ∀ d : D, r d.val.val = d.val.val := fun d ↦ by
    apply hemb.injective
    ext γ
    by_cases hγ : γ ∈ A
    · exact hr_in d.val.val γ hγ
    · rw [hr_out d.val.val γ hγ]
      by_contra hne
      exact hγ (hB₀A (mem_iUnion.2 ⟨d, Ne.symm hne⟩))
  let Y : Set X := range r
  have : CompactSpace Y := isCompact_iff_compactSpace.1 (isCompact_range hrcont)
  have : CompletelyNormalSpace Y := completelyNormalSpace_iff_forall_normalSpace.2 fun T ↦ by
    have : NormalSpace (Subtype.val '' T : Set X) :=
      completelyNormalSpace_iff_forall_normalSpace.1 inferInstance (Subtype.val '' T)
    let eT : T → (Subtype.val '' T : Set X) := fun t ↦ ⟨t.val.val, t.val, t.property, rfl⟩
    have heT_ind : IsInducing eT := by
      rw [isInducing_iff_nhds]
      intro t
      simp only [nhds_induced, Filter.comap_comap]
      rfl
    have heT_bij : Bijective eT :=
      ⟨fun _ _ h ↦ Subtype.ext (Subtype.ext
          (congrArg (fun p : (Subtype.val '' T : Set X) ↦ p.val) h)),
       fun ⟨_, y, hyT, rfl⟩ ↦ ⟨⟨y, hyT⟩, rfl⟩⟩
    exact (Equiv.ofBijective eT heT_bij).toHomeomorphOfIsInducing heT_ind
      |>.isClosedEmbedding.normalSpace
  let eA : Y → (A → ℝ) := fun y a ↦ e y.val a.val
  have heA_cont : Continuous eA :=
    continuous_pi fun a ↦ (continuous_apply a.val).comp (hemb.continuous.comp continuous_subtypeVal)
  have heA_inj : Injective eA := fun y₁ y₂ hEq ↦ by
    obtain ⟨x₁, hx₁⟩ := y₁.property
    obtain ⟨x₂, hx₂⟩ := y₂.property
    apply Subtype.ext
    apply hemb.injective
    ext γ
    by_cases hγ : γ ∈ A
    · exact congrFun hEq ⟨γ, hγ⟩
    · rw [← hx₁, ← hx₂, hr_out x₁ γ hγ, hr_out x₂ γ hγ]
  have heA_emb : IsEmbedding eA := (heA_cont.isClosedEmbedding heA_inj).isEmbedding
  have heA_supp : ∀ y : Y, {a : A | eA y a ≠ 0}.Countable := fun y ↦
    (hsupp y.val).preimage Subtype.val_injective
  let V : Set Y := Subtype.val ⁻¹' U
  have hVo : IsOpen V := hUo.preimage continuous_subtypeVal
  let ιVU : V → U := fun v ↦ ⟨v.val.val, v.property⟩
  have hιVU_cont : Continuous ιVU :=
    (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  let DY : Set V := ιVU ⁻¹' D
  have hDYc : IsClosed DY := hDc.preimage hιVU_cont
  have hDYdisc : DiscreteTopology DY := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro p
    obtain ⟨W, hWo, hWeq⟩ :=
      isOpen_induced_iff.1 (isOpen_discrete ({⟨ιVU p.val, p.property⟩} : Set D))
    refine isOpen_induced_iff.2 ⟨ιVU ⁻¹' W, hWo.preimage hιVU_cont, ?_⟩
    ext q
    simp only [mem_preimage, mem_singleton_iff]
    have hq : (⟨ιVU q.val, q.property⟩ : D) ∈ Subtype.val ⁻¹' W ↔
        (⟨ιVU q.val, q.property⟩ : D) = ⟨ιVU p.val, p.property⟩ := by
      rw [hWeq, mem_singleton_iff]
    exact ⟨fun hW ↦ Subtype.ext (Subtype.ext (Subtype.ext
        (congrArg (fun d : D ↦ d.val.val) (hq.1 hW)))),
      fun hEq ↦ hq.2 (hEq ▸ rfl)⟩
  have hDYcard : #DY ≤ μ := by
    refine (Cardinal.mk_le_of_injective (f := fun p : DY ↦ (⟨ιVU p.val, p.property⟩ : D))
      fun p₁ p₂ h ↦ Subtype.ext (Subtype.ext (Subtype.ext
        (congrArg (fun d : D ↦ d.val.val) h)))).trans hDcard
  obtain ⟨OY, hOYo, hDOY, hOYdisj⟩ :=
    hweight Y A eA heA_emb heA_supp hAle V hVo DY hDYc hDYdisc hDYcard
  let rY : X → Y := fun x ↦ ⟨r x, ⟨x, rfl⟩⟩
  have hrYcont : Continuous rY := hrcont.subtype_mk _
  let pOf (d : D) : DY :=
    ⟨⟨⟨d.val.val, ⟨d.val.val, hrd d⟩⟩, d.val.property⟩, d.property⟩
  have hpOf_inj : Injective pOf := fun d₁ d₂ h ↦
    Subtype.ext (Subtype.ext (congrArg (fun p : DY ↦ p.val.val.val) h))
  refine ⟨fun d ↦ Subtype.val ⁻¹' (rY ⁻¹' (Subtype.val '' OY (pOf d))),
    fun d ↦ ((hVo.isOpenMap_subtypeVal _ (hOYo (pOf d))).preimage hrYcont).preimage
      continuous_subtypeVal,
    fun d ↦ ?_,
    fun d₁ d₂ hne ↦ ((disjoint_image_of_injective Subtype.val_injective
      (hOYdisj fun h ↦ hne (hpOf_inj h))).preimage rY).preimage Subtype.val⟩
  refine ⟨(pOf d).val, hDOY (pOf d), ?_⟩
  exact Subtype.ext (hrd d).symm

/-! ## Part 4: Combinatorial and metacompact supporting infrastructure (ZFC) -/

/-- **Erdős–Hajnal countable chromatic number on `≤ ℵ₁` (ZFC)**: if a symmetric relation `R` on a
type `A` of cardinality `≤ ℵ₁` admits a finite-outdegree orientation `g : A → Finset A`, then `A`
admits a coloring `c : A → ℕ` with no monochromatic `R`-edge. -/
theorem exists_countable_coloring_of_finite_outDegree_omegaOne
    {A : Type u} (hA : #A ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1))
    {R : A → A → Prop} (hRirrefl : ∀ a, ¬R a a)
    {g : A → Finset A} (hg : ∀ a b : A, R a b → b ∈ g a ∨ a ∈ g b) :
    ∃ c : A → ℕ, ∀ a b : A, R a b → c a ≠ c b := by
  classical
  let IΩ := OrdinalCombinatorics.OmegaOne
  have hIΩ : #IΩ = Cardinal.aleph.{0} 1 := by
    simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0
  have hIΩ_cof : Order.cof IΩ ≠ ℵ₀ := by
    have h1 : Order.cof IΩ = Cardinal.aleph.{0} 1 := by
      simpa only [Nat.cast_zero, zero_add] using RudinDowker.cof_index 0
    rw [h1]
    exact Cardinal.aleph0_lt_aleph_one.ne'
  have hle : #A ≤ #(ULift.{u} IΩ) := by rw [Cardinal.mk_uLift, hIΩ]; exact hA
  obtain ⟨e0⟩ := (Cardinal.le_def _ _).1 hle
  let e : A → IΩ := fun a ↦ (e0 a).down
  have he : Injective e := fun a b h ↦ e0.injective (ULift.ext h)
  -- Push `g` forward to `IΩ` and choose a club `C ⊆ IΩ` closed under `g'`.
  let g' (α : IΩ) : Finset IΩ :=
    if h : ∃ a : A, e a = α then (g (Classical.choose h)).image e else ∅
  have hg'_mem : ∀ a b : A, b ∈ g a → e b ∈ g' (e a) := fun a b hb ↦ by
    have ha : ∃ a', e a' = e a := ⟨a, rfl⟩
    have ha_eq : Classical.choose ha = a := he (Classical.choose_spec ha)
    simp only [g', ha, ↓reduceDIte, ha_eq]
    exact Finset.mem_image_of_mem e hb
  have hbound : ∀ α : IΩ, ∃ γ : IΩ, ∀ β ∈ g' α, β < γ := fun α ↦
    OrdinalCombinatorics.exists_bound_of_countable (g' α).countable_toSet
  choose bd hbd using hbound
  let C : Set IΩ := {δ : IΩ | ∀ α < δ, bd α < δ}
  have hC : IsClub C := IsClub.diag hIΩ_cof fun α ↦ isClub_Ioi (bd α)
  have hnext_ne : ∀ γ : IΩ, {δ ∈ C | γ < δ}.Nonempty := fun γ ↦ by
    obtain ⟨δ, hδC, hγδ⟩ := (hC.inter_Ioi γ).nonempty
    exact ⟨δ, hδC, hγδ⟩
  let nextC (γ : IΩ) : IΩ := wellFounded_lt.min {δ ∈ C | γ < δ} (hnext_ne γ)
  have hnextC_mem (γ : IΩ) : nextC γ ∈ C ∧ γ < nextC γ :=
    wellFounded_lt.min_mem {δ ∈ C | γ < δ} (hnext_ne γ)
  have hnextC_le (γ δ : IΩ) (hδC : δ ∈ C) (hγδ : γ < δ) : nextC γ ≤ δ :=
    le_of_not_gt (wellFounded_lt.not_lt_min {δ ∈ C | γ < δ} ⟨hδC, hγδ⟩)
  let Bl (δ : IΩ) : Set IΩ := {γ : IΩ | nextC γ = δ}
  have hBl_cnt (δ : IΩ) : (Bl δ).Countable :=
    (Set.to_countable (Iio δ)).mono fun γ hγ ↦ hγ ▸ (hnextC_mem γ).2
  have heBl_ex (δ : IΩ) : ∃ f : Bl δ → ℕ, Injective f := by
    have : Countable (Bl δ) := countable_coe_iff.2 (hBl_cnt δ)
    exact exists_injective_nat (Bl δ)
  choose eBl heBl using heBl_ex
  -- Well-order `IΩ` by lexicographic `(nextC γ, eBl (nextC γ) γ)`.
  let rk (γ : IΩ) : IΩ × ℕ := (nextC γ, eBl (nextC γ) ⟨γ, rfl⟩)
  have hrk_inj : Injective rk := fun α β hEq ↦ by
    have h1 : nextC α = nextC β := congrArg Prod.fst hEq
    have h2 : eBl (nextC α) ⟨α, rfl⟩ = eBl (nextC β) ⟨β, rfl⟩ := congrArg Prod.snd hEq
    have hcast : ∀ {d : IΩ} (h : nextC α = d),
        eBl (nextC α) ⟨α, rfl⟩ = eBl d ⟨β, h1.symm.trans h⟩ →
        eBl d ⟨α, h⟩ = eBl d ⟨β, h1.symm.trans h⟩ := by
      rintro _ rfl h'; exact h'
    exact congrArg Subtype.val (heBl (nextC β) (hcast h1 h2))
  let Lt : IΩ → IΩ → Prop := InvImage (Prod.Lex (· < ·) (· < ·)) rk
  have hwf : WellFounded Lt :=
    InvImage.wf rk (WellFounded.prod_lex wellFounded_lt wellFounded_lt)
  have hLt_iff : ∀ α γ : IΩ, Lt α γ ↔
      nextC α < nextC γ ∨ (nextC α = nextC γ ∧
        eBl (nextC α) ⟨α, rfl⟩ < eBl (nextC γ) ⟨γ, rfl⟩) := fun α γ ↦ by
    change Prod.Lex (· < ·) (· < ·) (rk α) (rk γ) ↔ _
    rw [Prod.lex_def]
  -- Every `γ : IΩ` has only finitely many `Lt`-predecessors adjacent to it via `R`!
  let R' (α β : IΩ) : Prop := ∃ a b : A, e a = α ∧ e b = β ∧ (R a b ∨ R b a)
  have hpred_fin : ∀ γ : IΩ, ({α : IΩ | Lt α γ ∧ R' α γ}).Finite := by
    intro γ
    let FinBl : Set IΩ :=
      (fun p : Bl (nextC γ) ↦ p.val) ''
        {p : Bl (nextC γ) | eBl (nextC γ) p < eBl (nextC γ) ⟨γ, rfl⟩}
    have hFinBl : FinBl.Finite :=
      ((Set.finite_Iio (eBl (nextC γ) ⟨γ, rfl⟩)).preimage (heBl (nextC γ)).injOn).image _
    refine ((g' γ).finite_toSet.union hFinBl).subset ?_
    rintro α ⟨hLt, a, b, rfl, rfl, hRab⟩
    rcases (hLt_iff (e a) (e b)).1 hLt with hlt | ⟨hnc, hlt2⟩
    · left
      have hle : nextC (e a) ≤ e b :=
        le_of_not_gt fun hba ↦
          (hnextC_le (e b) (nextC (e a)) (hnextC_mem (e a)).1 hba).not_gt hlt
      have hnot : e b ∉ g' (e a) := fun hmem ↦ by
        have h1 : e b < bd (e a) := hbd (e a) (e b) hmem
        have h2 : bd (e a) < nextC (e a) := (hnextC_mem (e a)).1 (e a) (hnextC_mem (e a)).2
        exact (h1.trans h2).not_ge hle
      rcases hRab with h | h
      · rcases hg a b h with h1 | h2
        · exact (hnot (hg'_mem a b h1)).elim
        · exact hg'_mem b a h2
      · rcases hg b a h with h1 | h2
        · exact hg'_mem b a h1
        · exact (hnot (hg'_mem a b h2)).elim
    · right
      refine ⟨⟨e a, hnc⟩, ?_, rfl⟩
      have hcast : ∀ {d : IΩ} (h : nextC (e a) = d),
          eBl (nextC (e a)) ⟨e a, rfl⟩ < eBl d ⟨e b, hnc.symm.trans h⟩ →
          eBl d ⟨e a, h⟩ < eBl d ⟨e b, hnc.symm.trans h⟩ := by
        rintro _ rfl h'; exact h'
      exact hcast hnc hlt2
  -- Greedy coloring along `hwf`.
  let stepF (γ : IΩ) (f : ∀ α, Lt α γ → ℕ) : ℕ :=
    let used : Finset ℕ := (hpred_fin γ).toFinset.attach.image fun p ↦
      f p.val ((hpred_fin γ).mem_toFinset.1 p.property).1
    Nat.find (Infinite.exists_notMem_finset used)
  let colorI : IΩ → ℕ := hwf.fix stepF
  have hcolor_ne : ∀ α γ : IΩ, Lt α γ → R' α γ → colorI α ≠ colorI γ := by
    intro α γ hLt hR
    have hEq : colorI γ = stepF γ (fun β _ ↦ colorI β) := hwf.fix_eq stepF γ
    rw [hEq]
    intro hmem
    dsimp only [stepF] at hmem
    have hspec := Nat.find_spec (Infinite.exists_notMem_finset
      ((hpred_fin γ).toFinset.attach.image fun p ↦ colorI p.val))
    apply hspec
    rw [← hmem]
    exact Finset.mem_image.2 ⟨⟨α, (hpred_fin γ).mem_toFinset.2 ⟨hLt, hR⟩⟩,
      Finset.mem_attach _ _, rfl⟩
  refine ⟨fun a ↦ colorI (e a), fun a b hRab ↦ ?_⟩
  have hne : e a ≠ e b := fun h ↦ hRirrefl a (he h ▸ hRab)
  have hne_rk : rk (e a) ≠ rk (e b) := fun h ↦ hne (hrk_inj h)
  rcases lt_trichotomy (nextC (e a)) (nextC (e b)) with hlt | hEq | hgt
  · exact hcolor_ne (e a) (e b) ((hLt_iff _ _).2 (Or.inl hlt)) ⟨a, b, rfl, rfl, Or.inl hRab⟩
  · have hne2 : eBl (nextC (e a)) ⟨e a, rfl⟩ ≠ eBl (nextC (e b)) ⟨e b, rfl⟩ := fun h ↦
      hne_rk (Prod.ext hEq h)
    rcases lt_or_gt_of_ne hne2 with h2 | h2
    · exact hcolor_ne (e a) (e b) ((hLt_iff _ _).2 (Or.inr ⟨hEq, h2⟩))
        ⟨a, b, rfl, rfl, Or.inl hRab⟩
    · exact (hcolor_ne (e b) (e a) ((hLt_iff _ _).2 (Or.inr ⟨hEq.symm, h2⟩))
        ⟨b, a, rfl, rfl, Or.inr hRab⟩).symm
  · exact (hcolor_ne (e b) (e a) ((hLt_iff _ _).2 (Or.inl hgt))
      ⟨b, a, rfl, rfl, Or.inr hRab⟩).symm

/-- **Bounded-order decomposition of metacompact covers of size `≤ ℵ₁` (ZFC)**: every normal,
locally compact, Hausdorff space admitting a point-finite open cover of cardinality `≤ ℵ₁` by sets
with compact closures is a countable increasing union `⋃ n : ℕ, F n` of closed paracompact
subspaces (via Peg Daniels' theorem from Batch 11). -/
theorem normal_locallyCompact_t2_metacompact_sigmaClosedParacompact_of_card_le_alephOne
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [LocallyCompactSpace X] [T2Space X]
    {ι : Type v} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUpf : ∀ x : X, {i : ι | x ∈ U i}.Finite)
    (hUcov : (⋃ i, U i) = Set.univ)
    (hι : #ι ≤ Cardinal.lift.{v, 0} (Cardinal.aleph 1)) :
    ∃ F : ℕ → Set X,
      (∀ n, IsClosed (F n)) ∧
      Monotone F ∧
      (⋃ n, F n) = Set.univ ∧
      (∀ n, ParacompactSpace (F n)) := by
  classical
  let F (n : ℕ) : Set X := {x : X | ({i : ι | x ∈ U i}).encard ≤ n}
  have hFc : ∀ n, IsClosed (F n) := fun n ↦ by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hx
    have hgt : (n : ℕ∞) < ({i : ι | x ∈ U i}).encard := lt_of_not_ge hx
    have hfin := hUpf x
    have hcard : n + 1 ≤ hfin.toFinset.card := by
      rw [← hfin.coe_toFinset, Set.encard_coe_eq_coe_finsetCard] at hgt
      exact Nat.succ_le_of_lt (Nat.cast_lt.1 hgt)
    obtain ⟨E, hEs, hEc⟩ := Finset.exists_subset_card_eq hcard
    have hEo : IsOpen (⋂ i ∈ E, U i) := isOpen_biInter_finset fun i _ ↦ hUo i
    have hxE : x ∈ ⋂ i ∈ E, U i := mem_iInter₂.2 fun i hi ↦ hfin.mem_toFinset.1 (hEs hi)
    refine Filter.mem_of_superset (hEo.mem_nhds hxE) fun y hy hyF ↦ ?_
    have hsub : (E : Set ι) ⊆ {i : ι | y ∈ U i} := fun i hi ↦ mem_iInter₂.1 hy i hi
    have hle : (n + 1 : ℕ∞) ≤ ({i : ι | y ∈ U i}).encard := by
      have := Set.encard_mono hsub
      rwa [Set.encard_coe_eq_coe_finsetCard, hEc] at this
    exact (Nat.cast_lt.2 (Nat.lt_succ_self n)).not_ge (hle.trans hyF)
  have hFmono : Monotone F := fun m n hmn x hx ↦
    show ({i : ι | x ∈ U i}).encard ≤ (n : ℕ∞) from le_trans hx (Nat.cast_le.2 hmn)
  have hFcov : (⋃ n, F n) = Set.univ := eq_univ_of_forall fun x ↦ by
    have hfin := hUpf x
    refine mem_iUnion.2 ⟨hfin.toFinset.card, ?_⟩
    change ({i : ι | x ∈ U i}).encard ≤ (hfin.toFinset.card : ℕ∞)
    rw [← Set.encard_coe_eq_coe_finsetCard]
    exact Set.encard_le_encard fun i hi ↦ hfin.mem_toFinset.2 hi
  refine ⟨F, hFc, hFmono, hFcov, fun n ↦ ?_⟩
  have : NormalSpace (F n) := (hFc n).isClosedEmbedding_subtypeVal.normalSpace
  have : LocallyCompactSpace (F n) := (hFc n).locallyCompactSpace
  refine normal_locallyCompact_t2_boundedlyMetacompact_paracompact_of_card_le_alephOne n
    (U := fun i : ι ↦ (Subtype.val ⁻¹' U i : Set (F n)))
    (fun i ↦ (hUo i).preimage continuous_subtypeVal)
    (fun i ↦ by
      have hcl : IsClosed (Subtype.val '' closure (Subtype.val ⁻¹' U i : Set (F n))) :=
        (hFc n).isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_closure
      exact (hFc n).isClosedEmbedding_subtypeVal.isInducing.isCompact_iff.2
        ((hUcomp i).of_isClosed_subset hcl
          ((image_closure_subset_closure_image continuous_subtypeVal).trans
            (closure_mono (image_preimage_subset _ _)))))
    (fun x ↦ x.property)
    (by
      ext ⟨x, _⟩
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      exact mem_iUnion.1 (hUcov.symm ▸ mem_univ x))
    hι

end TopologyByExample.CompactHausdorff
