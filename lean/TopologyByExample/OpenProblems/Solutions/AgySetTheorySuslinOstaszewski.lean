/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Spaces.CompactHausdorffOstaszewski
public import TopologyByExample.Spaces.CompactSuslinInterval

/-!
# Refutations of Fremlin's and Gruenhage's Problems via Suslin and Ostaszewski Spaces

This module proves two S-tier consistent negative resolutions (half-awards) from
`SetTheoreticFlagship`:

1. `TBE-OP-0039` (`FremlinPerfectlyNormalCompacta`, `consistent_not` under
   `SuslinLine.ExistsBinarySouslinTree`, paired with
   `TopologyByExample.Forcing.binarySouslinTreeIndependentOfZFC`): we prove in ZFC that every
   compact Hausdorff perfectly normal space admitting a continuous at-most-2-to-1 map to a
   metrizable space is separable (choosing a minimal closed `K` mapping onto `range f` via
   Zorn's lemma, observing `K` is separable while `f` is injective on the `F_σ`-set `Kᶜ`). The
   compact Suslin interval `SuslinProductCone.Interval` therefore refutes Fremlin's problem.
2. `TBE-OP-0065` (`GruenhageFirstCountableBasis`, `consistent_not` under `◇`, paired with
   `TopologyByExample.Forcing.diamondIndependentOfZFC`): in Ostaszewski's space
   `Ostaszewski.OstaszewskiSpace`, every open set is countable or co-countable, so no two
   disjoint uncountable subsets can be separated by a relatively open set. Yet every uncountable
   discrete space and every uncountable subspace of `ℝ` or `SorgenfreyLine` splits into two
   disjoint uncountable subsets separated by an open set.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheorySuslinOstaszewski

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.SetTheoreticFlagship

/-! ### 1. Fremlin's problem refuted by a Suslin line (TBE-OP-0039) -/

/-- Any compact Hausdorff perfectly normal space admitting a continuous at-most-2-to-1 map to a
metrizable space is separable. -/
theorem separableSpace_of_compact_perfectlyNormal_atMostTwoToOne
    {X M : Type} [TopologicalSpace X] [TopologicalSpace M]
    [CompactSpace X] [PerfectlyNormalSpace X] [MetrizableSpace M]
    (f : X → M) (hf : Continuous f) (h2 : ∀ y : M, #(f ⁻¹' {y}) ≤ 2) :
    SeparableSpace X := by
  classical
  -- Step 1: By Zorn's lemma, choose a minimal closed `K ⊆ X` with `f '' K = range f`.
  let 𝒮 : Set (Set X) := {K : Set X | IsClosed K ∧ f '' K = range f}
  have hzorn : ∃ K ∈ 𝒮, ∀ L ∈ 𝒮, L ⊆ K → L = K := by
    obtain ⟨K, hKmem, hKmin⟩ := zorn_superset 𝒮 fun c hc𝒮 hchain => by
      by_cases hne : c.Nonempty
      · refine ⟨⋂₀ c, ⟨isClosed_sInter fun L hL => (hc𝒮 hL).1, ?_⟩,
          fun L hL => sInter_subset_of_mem hL⟩
        apply Subset.antisymm (image_subset_range f _)
        rintro y ⟨x₀, rfl⟩
        have : Nonempty c := hne.to_subtype
        let t : c → Set X := fun L => L.val ∩ f ⁻¹' {f x₀}
        have htcl : ∀ L : c, IsClosed (t L) := fun L =>
          (hc𝒮 L.property).1.inter (isClosed_singleton.preimage hf)
        have htdir : Directed (· ⊇ ·) t := fun L₁ L₂ => by
          rcases hchain.total L₁.property L₂.property with hsub | hsub
          · exact ⟨L₁, Subset.rfl, inter_subset_inter_left _ hsub⟩
          · exact ⟨L₂, inter_subset_inter_left _ hsub, Subset.rfl⟩
        have htne : ∀ L : c, (t L).Nonempty := fun L => by
          have hy : f x₀ ∈ f '' L.val := by
            rw [(hc𝒮 L.property).2]
            exact mem_range_self x₀
          obtain ⟨z, hzL, hfz⟩ := hy
          exact ⟨z, hzL, hfz⟩
        obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
          t htdir htne (fun L => (htcl L).isCompact) htcl
        obtain ⟨L₀, hL₀⟩ := hne
        exact ⟨z, fun L hL => (mem_iInter.mp hz ⟨L, hL⟩).1, (mem_iInter.mp hz ⟨L₀, hL₀⟩).2⟩
      · refine ⟨univ, ⟨isClosed_univ, image_univ⟩, fun L hL => (hne ⟨L, hL⟩).elim⟩
    exact ⟨K, hKmem, fun L hL hLK => le_antisymm hLK (hKmin hL hLK)⟩
  obtain ⟨K, ⟨hKclosed, hKimg⟩, hKmin⟩ := hzorn
  -- Step 2: `K` is separable because `range f` is compact metrizable hence separable.
  have : CompactSpace (range f) := isCompact_iff_compactSpace.mp (isCompact_range hf)
  have : SecondCountableTopology (range f) := inferInstance
  have : SeparableSpace (range f) := inferInstance
  obtain ⟨DM, hDMcount, hDMdense⟩ := TopologicalSpace.exists_countable_dense (range f)
  have hpick : ∀ y : range f, ∃ x ∈ K, f x = y.val := fun y => by
    have : y.val ∈ f '' K := by rw [hKimg]; exact y.property
    exact this
  let D : Set X := (fun y : range f => (hpick y).choose) '' DM
  have hDcount : D.Countable := hDMcount.image _
  have hDK : D ⊆ K := by
    rintro _ ⟨y, _, rfl⟩
    exact (hpick y).choose_spec.1
  have hclDK : closure D ⊆ K := closure_minimal hDK hKclosed
  have hclDimg : f '' closure D = range f := by
    apply Subset.antisymm (image_subset_range f _)
    have hfcl : IsClosed (f '' closure D) := (isClosed_closure.isCompact.image hf).isClosed
    have hDMsub : ((↑) : range f → M) '' DM ⊆ f '' closure D := by
      rintro _ ⟨y, hyDM, rfl⟩
      exact ⟨(hpick y).choose, subset_closure ⟨y, hyDM, rfl⟩, (hpick y).choose_spec.2⟩
    intro y hy
    apply closure_minimal hDMsub hfcl
    have hy' : (⟨y, hy⟩ : range f) ∈ closure DM := by
      rw [hDMdense.closure_eq]; trivial
    exact image_closure_subset_closure_image continuous_subtypeVal ⟨⟨y, hy⟩, hy', rfl⟩
  have hclD_eq : closure D = K := hKmin (closure D) ⟨isClosed_closure, hclDimg⟩ hclDK
  have hKsep : IsSeparable K := ⟨D, hDcount, hclD_eq.symm.subset⟩
  -- Step 3: On `Kᶜ`, `f` is injective because every image point already has a preimage in `K`.
  have hfinj : InjOn f Kᶜ := by
    intro x₁ hx₁ x₂ hx₂ hfeq
    by_contra hne
    have hmem : f x₁ ∈ f '' K := by rw [hKimg]; exact mem_range_self x₁
    obtain ⟨z, hzK, hfz⟩ := hmem
    have hzx₁ : z ≠ x₁ := fun h => hx₁ (h ▸ hzK)
    have hzx₂ : z ≠ x₂ := fun h => hx₂ (h ▸ hzK)
    let g : Fin 3 → ↥(f ⁻¹' {f x₁}) := fun i =>
      match i with
      | ⟨0, _⟩ => ⟨x₁, rfl⟩
      | ⟨1, _⟩ => ⟨x₂, hfeq.symm⟩
      | ⟨2, _⟩ => ⟨z, hfz⟩
    have hginj : Function.Injective g := by
      intro i j hij
      have hval : (g i).val = (g j).val := congrArg Subtype.val hij
      fin_cases i <;> fin_cases j <;> dsimp only [g] at hval
      · rfl
      · exact (hne hval).elim
      · exact (hzx₁ hval.symm).elim
      · exact (hne hval.symm).elim
      · rfl
      · exact (hzx₂ hval.symm).elim
      · exact (hzx₁ hval).elim
      · exact (hzx₂ hval).elim
      · rfl
    have h3le : (3 : Cardinal.{0}) ≤ #(f ⁻¹' {f x₁}) := by
      simpa using Cardinal.mk_le_of_injective hginj
    have h3le2 : (3 : Cardinal.{0}) ≤ 2 := h3le.trans (h2 (f x₁))
    norm_num at h3le2
  -- Step 4: Since `X` is perfectly normal, `K` is `G_δ`, so `Kᶜ` is a countable union of closed
  -- compact sets each embedding into `M`.
  obtain ⟨U, hUopen, hUeq⟩ := hKclosed.isGδ.eq_iInter_nat
  have hKc_sep : IsSeparable Kᶜ := by
    have hKceq : Kᶜ = ⋃ n : ℕ, (U n)ᶜ := by
      rw [hUeq, compl_iInter]
    rw [hKceq]
    refine IsSeparable.iUnion fun n => ?_
    have hFclosed : IsClosed (U n)ᶜ := (hUopen n).isClosed_compl
    have hFsub : (U n)ᶜ ⊆ Kᶜ := compl_subset_compl.mpr (hUeq.symm ▸ iInter_subset U n)
    have hFcomp : IsCompact (U n)ᶜ := hFclosed.isCompact
    have : CompactSpace ↥(U n)ᶜ := isCompact_iff_compactSpace.mp hFcomp
    have hF_inj : Function.Injective (fun x : ↥(U n)ᶜ => f x.val) :=
      fun a b hab => Subtype.ext (hfinj (hFsub a.property) (hFsub b.property) hab)
    have hF_emb : IsInducing (fun x : ↥(U n)ᶜ => f x.val) :=
      (hf.comp continuous_subtypeVal).isClosedEmbedding hF_inj |>.isInducing
    have : CompactSpace (f '' (U n)ᶜ) := isCompact_iff_compactSpace.mp (hFcomp.image hf)
    have : SecondCountableTopology (f '' (U n)ᶜ) := inferInstance
    let g : ↥(U n)ᶜ → f '' (U n)ᶜ := fun x => ⟨f x.val, mem_image_of_mem f x.property⟩
    have hg_ind : IsInducing g := by
      refine ⟨?_⟩
      change instTopologicalSpaceSubtype = induced g (induced Subtype.val _)
      rw [induced_compose]
      exact hF_emb.eq_induced
    have : SecondCountableTopology ↥(U n)ᶜ := hg_ind.secondCountableTopology
    exact IsSeparable.of_subtype (U n)ᶜ
  exact isSeparable_univ_iff.mp (by rw [← union_compl_self K]; exact hKsep.union hKc_sep)

/-- Under the existence of a normal binary Souslin tree, the compact Suslin interval refutes
`FremlinPerfectlyNormalCompacta` (D. H. Fremlin). -/
theorem not_fremlinPerfectlyNormalCompacta_of_binarySouslinTree
    (h : SuslinLine.ExistsBinarySouslinTree) : ¬ FremlinPerfectlyNormalCompacta := by
  intro hFrem
  obtain ⟨M, _, _, f, hf, h2⟩ :=
    hFrem (SuslinProductCone.Interval h) inferInstance inferInstance inferInstance
  exact SuslinProductCone.interval_not_separable h
    (separableSpace_of_compact_perfectlyNormal_atMostTwoToOne f hf h2)

/-! ### 2. Gruenhage's basis problem refuted by Ostaszewski's space under ◇ (TBE-OP-0065) -/

/-- Every open subset of Ostaszewski's space is countable or co-countable. -/
private theorem isOpen_countable_or_compl_countable (h : OrdinalCombinatorics.Diamond)
    {U : Set (Ostaszewski.OstaszewskiSpace h)} (hUo : IsOpen U) :
    U.Countable ∨ Uᶜ.Countable := by
  let D := Ostaszewski.chosenDiamondData h
  let e := Ostaszewski.ostaszewskiHomeomorph h
  let F : Set (Ostaszewski.RawSpace D) := e.symm ⁻¹' Uᶜ
  have hFclosed : IsClosed F := hUo.isClosed_compl.preimage e.symm.continuous
  rcases Ostaszewski.countable_or_tail_subset_of_isClosed D hFclosed with hFc | ⟨γ, hγ⟩
  · refine Or.inr ?_
    have hpre : Uᶜ = e ⁻¹' F := by
      ext x; simp [F]
    rw [hpre]
    exact hFc.preimage e.injective
  · refine Or.inl ?_
    have hsub : U ⊆ e ⁻¹' CHScattered.belowOf (Ostaszewski.unitStageData D) γ := by
      intro x hxU
      by_contra hnot
      have hxF : e x ∈ F := hγ hnot
      simp only [F, mem_preimage, e.symm_apply_apply, mem_compl_iff] at hxF
      exact hxF hxU
    exact ((Conj3ScatteredNormalZD.countable_below γ).preimage e.injective).mono hsub

/-- Every uncountable subset of `ℝ` has a rational cut with uncountably many points on both
sides. -/
private theorem exists_rat_split_uncountable {T : Set ℝ} (hT : ¬ T.Countable) :
    ∃ q : ℚ, ¬ (T ∩ Iio (q : ℝ)).Countable ∧ ¬ (T ∩ Ioi (q : ℝ)).Countable := by
  by_contra h
  push Not at h
  let QL : Set ℚ := {q : ℚ | (T ∩ Iio (q : ℝ)).Countable}
  let QR : Set ℚ := {q : ℚ | (T ∩ Ioi (q : ℝ)).Countable}
  have hcover : ∀ q : ℚ, q ∈ QL ∨ q ∈ QR := by
    intro q
    by_cases hL : q ∈ QL
    · exact Or.inl hL
    · exact Or.inr (h q hL)
  have hQL_ne_univ : QL ≠ univ := by
    intro huniv
    apply hT
    have hsub : T ⊆ ⋃ q : ℚ, (T ∩ Iio (q : ℝ)) := by
      intro x hxT
      obtain ⟨q, hxq⟩ := exists_rat_gt x
      exact mem_iUnion.mpr ⟨q, hxT, hxq⟩
    refine (countable_iUnion fun q : ℚ => ?_).mono hsub
    have hq : q ∈ QL := huniv.symm ▸ mem_univ q
    exact hq
  have hQR_ne_univ : QR ≠ univ := by
    intro huniv
    apply hT
    have hsub : T ⊆ ⋃ q : ℚ, (T ∩ Ioi (q : ℝ)) := by
      intro x hxT
      obtain ⟨q, hqx⟩ := exists_rat_lt x
      exact mem_iUnion.mpr ⟨q, hxT, hqx⟩
    refine (countable_iUnion fun q : ℚ => ?_).mono hsub
    have hq : q ∈ QR := huniv.symm ▸ mem_univ q
    exact hq
  have hQL_ne : QL.Nonempty := by
    have ⟨q, hq⟩ : ∃ q : ℚ, q ∉ QR := by
      by_contra hall; push Not at hall
      exact hQR_ne_univ (eq_univ_iff_forall.mpr hall)
    exact ⟨q, (hcover q).resolve_right hq⟩
  have hQR_ne : QR.Nonempty := by
    have ⟨q, hq⟩ : ∃ q : ℚ, q ∉ QL := by
      by_contra hall; push Not at hall
      exact hQL_ne_univ (eq_univ_iff_forall.mpr hall)
    exact ⟨q, (hcover q).resolve_left hq⟩
  have hle : ∀ a ∈ QL, ∀ b ∈ QR, (a : ℝ) ≤ (b : ℝ) := by
    intro a ha b hb
    by_contra hlt
    have hba : (b : ℝ) < (a : ℝ) := lt_of_not_ge hlt
    apply hT
    have hsub : T ⊆ (T ∩ Iio (a : ℝ)) ∪ (T ∩ Ioi (b : ℝ)) := by
      intro x hxT
      by_cases hxa : x < (a : ℝ)
      · exact Or.inl ⟨hxT, hxa⟩
      · exact Or.inr ⟨hxT, lt_of_lt_of_le hba (not_lt.mp hxa)⟩
    exact (ha.union hb).mono hsub
  let A : Set ℝ := ((↑) : ℚ → ℝ) '' QL
  have hAne : A.Nonempty := hQL_ne.image _
  have hAbdd : BddAbove A := by
    obtain ⟨b, hb⟩ := hQR_ne
    refine ⟨(b : ℝ), ?_⟩
    rintro _ ⟨a, ha, rfl⟩
    exact hle a ha b hb
  let r : ℝ := sSup A
  have hleft : (T ∩ Iio r).Countable := by
    have hsub : T ∩ Iio r ⊆ ⋃ a ∈ QL, (T ∩ Iio (a : ℝ)) := by
      rintro x ⟨hxT, hxr⟩
      obtain ⟨_, ⟨a, ha, rfl⟩, hxa⟩ := (lt_csSup_iff hAbdd hAne).mp hxr
      exact mem_biUnion ha ⟨hxT, hxa⟩
    exact ((countable_univ.mono (subset_univ QL)).biUnion fun a ha => ha).mono hsub
  have hright : (T ∩ Ioi r).Countable := by
    have hsub : T ∩ Ioi r ⊆ ⋃ b ∈ QR, (T ∩ Ioi (b : ℝ)) := by
      rintro x ⟨hxT, hrx⟩
      obtain ⟨b, hrb, hbx⟩ := exists_rat_btwn hrx
      have hbnotL : b ∉ QL := fun hbL =>
        hrb.not_ge (le_csSup hAbdd ⟨b, hbL, rfl⟩)
      exact mem_biUnion ((hcover b).resolve_left hbnotL) ⟨hxT, hbx⟩
    exact ((countable_univ.mono (subset_univ QR)).biUnion fun b hb => hb).mono hsub
  apply hT
  have hsub : T ⊆ (T ∩ Iio r) ∪ {r} ∪ (T ∩ Ioi r) := by
    intro x hxT
    rcases lt_trichotomy x r with hlt | rfl | hgt
    · exact Or.inl (Or.inl ⟨hxT, hlt⟩)
    · exact Or.inl (Or.inr rfl)
    · exact Or.inr ⟨hxT, hgt⟩
  exact ((hleft.union (countable_singleton r)).union hright).mono hsub

/-- Under `◇`, Ostaszewski's space refutes `GruenhageFirstCountableBasis`. -/
theorem not_gruenhageFirstCountableBasis_of_diamond (h : OrdinalCombinatorics.Diamond) :
    ¬ GruenhageFirstCountableBasis := by
  intro hGru
  let X := Ostaszewski.OstaszewskiSpace h
  have hXuncount : ¬ Countable X := by
    intro _
    have hle : #X ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [Ostaszewski.cardinal_ostaszewskiSpace h] at hle
    exact Cardinal.aleph0_lt_aleph_one.not_ge hle
  have hno_sep : ∀ {S₁ S₂ U : Set X}, ¬ S₁.Countable → ¬ S₂.Countable →
      IsOpen U → S₁ ⊆ U → Disjoint U S₂ → False := by
    intro S₁ S₂ U hS₁ hS₂ hUo hsub hdisj
    rcases isOpen_countable_or_compl_countable h hUo with hUc | hUcc
    · exact hS₁ (hUc.mono hsub)
    · exact hS₂ (hUcc.mono hdisj.subset_compl_left)
  rcases hGru X hXuncount inferInstance inferInstance inferInstance with
      ⟨D, hDu, hDdisc⟩ | ⟨S, T, hSu, ⟨e⟩⟩ | ⟨S, T, hSu, ⟨e⟩⟩
  · -- Case 1: uncountable discrete subspace `D` splits into two disjoint uncountable parts.
    have hDinf : ℵ₀ ≤ #D := by
      have hlt : ℵ₀ < #D := by
        by_contra hle
        exact hDu (Cardinal.le_aleph0_iff_set_countable.mp (not_lt.mp hle))
      exact hlt.le
    have heq : #(D ⊕ D) = #D := by
      simp only [Cardinal.mk_sum, Cardinal.lift_id]
      exact Cardinal.add_eq_self hDinf
    obtain ⟨φ⟩ := Cardinal.eq.mp heq
    let D₁ : Set X := Subtype.val '' (φ '' range Sum.inl)
    let D₂ : Set X := Subtype.val '' (φ '' range Sum.inr)
    have hD₁u : ¬ D₁.Countable := by
      intro hc
      apply hDu
      have hinj : Function.Injective (fun d : D => (φ (Sum.inl d)).val) :=
        fun a b hab => Sum.inl.inj (φ.injective (Subtype.ext hab))
      have hpre : (univ : Set D) ⊆ (fun d : D => (φ (Sum.inl d)).val) ⁻¹' D₁ := fun d _ =>
        ⟨φ (Sum.inl d), ⟨Sum.inl d, ⟨d, rfl⟩, rfl⟩, rfl⟩
      have : Countable D := countable_univ_iff.mp ((hc.preimage hinj).mono hpre)
      exact countable_coe_iff.mp inferInstance
    have hD₂u : ¬ D₂.Countable := by
      intro hc
      apply hDu
      have hinj : Function.Injective (fun d : D => (φ (Sum.inr d)).val) :=
        fun a b hab => Sum.inr.inj (φ.injective (Subtype.ext hab))
      have hpre : (univ : Set D) ⊆ (fun d : D => (φ (Sum.inr d)).val) ⁻¹' D₂ := fun d _ =>
        ⟨φ (Sum.inr d), ⟨Sum.inr d, ⟨d, rfl⟩, rfl⟩, rfl⟩
      have : Countable D := countable_univ_iff.mp ((hc.preimage hinj).mono hpre)
      exact countable_coe_iff.mp inferInstance
    have hdisj : Disjoint D₁ D₂ := by
      rw [disjoint_left]
      rintro x ⟨a, ⟨_, ⟨d₁, rfl⟩, rfl⟩, rfl⟩ ⟨b, ⟨_, ⟨d₂, rfl⟩, rfl⟩, hba⟩
      have hab : φ (Sum.inl d₁) = φ (Sum.inr d₂) := Subtype.ext hba.symm
      exact Sum.inl_ne_inr (φ.injective hab)
    have hopen_each : ∀ d : D₁, ∃ U : Set X, IsOpen U ∧ d.val ∈ U ∧ U ∩ D = {d.val} := by
      intro d
      obtain ⟨a, -, hda⟩ := d.property
      have hdD : d.val ∈ D := hda ▸ a.property
      have hsing : IsOpen ({(⟨d.val, hdD⟩ : D)} : Set D) := by
        have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hDdisc
        exact isOpen_discrete _
      obtain ⟨U, hUo, hUD⟩ := isOpen_induced_iff.mp hsing
      have hdU : d.val ∈ U := by
        have : (⟨d.val, hdD⟩ : D) ∈ Subtype.val ⁻¹' U := by rw [hUD]; rfl
        exact this
      refine ⟨U, hUo, hdU, ?_⟩
      ext x
      simp only [mem_inter_iff, mem_singleton_iff]
      constructor
      · rintro ⟨hxU, hxD⟩
        have : (⟨x, hxD⟩ : D) ∈ ({(⟨d.val, hdD⟩ : D)} : Set D) := by rw [← hUD]; exact hxU
        exact congrArg Subtype.val (mem_singleton_iff.mp this)
      · rintro rfl
        exact ⟨hdU, hdD⟩
    choose U hUo hUmem hUint using hopen_each
    refine hno_sep hD₁u hD₂u (isOpen_iUnion hUo)
      (fun x hx => mem_iUnion.mpr ⟨⟨x, hx⟩, hUmem ⟨x, hx⟩⟩) ?_
    rw [disjoint_left]
    intro x hxU hxD₂
    obtain ⟨d, hxd⟩ := mem_iUnion.mp hxU
    have hxD₂' := hxD₂
    obtain ⟨b, -, hxb⟩ := hxD₂'
    have hxD : x ∈ D := hxb ▸ b.property
    have hxeq : x = d.val := mem_singleton_iff.mp (hUint d ▸ ⟨hxd, hxD⟩)
    exact disjoint_left.mp hdisj d.property (hxeq ▸ hxD₂)
  · -- Case 2: uncountable subspace `S ≃ₜ T ⊆ ℝ`.
    have hTu : ¬ T.Countable := fun hc => by
      have : Countable T := hc.to_subtype
      have : Countable S := Countable.of_equiv T e.symm.toEquiv
      exact hSu (countable_coe_iff.mp inferInstance)
    obtain ⟨q, hL, hR⟩ := exists_rat_split_uncountable hTu
    let A : Set T := {t : T | t.val < (q : ℝ)}
    have hAo : IsOpen A := isOpen_Iio.preimage continuous_subtypeVal
    have hpre_o : IsOpen (e ⁻¹' A) := hAo.preimage e.continuous
    obtain ⟨U, hUo, hUS⟩ := isOpen_induced_iff.mp hpre_o
    let S₁ : Set X := Subtype.val '' (e ⁻¹' A)
    let S₂ : Set X := Subtype.val '' (e ⁻¹' {t : T | (q : ℝ) < t.val})
    have hS₁u : ¬ S₁.Countable := fun hc => hL <| by
      have hsub : T ∩ Iio (q : ℝ) ⊆ (fun x : S => (e x).val) '' (Subtype.val ⁻¹' S₁) := by
        rintro y ⟨hyT, hyq⟩
        refine ⟨e.symm ⟨y, hyT⟩, ?_, by simp⟩
        refine ⟨e.symm ⟨y, hyT⟩, ?_, rfl⟩
        change (e (e.symm ⟨y, hyT⟩)).val < (q : ℝ)
        simpa using hyq
      exact ((hc.preimage Subtype.val_injective).image _).mono hsub
    have hS₂u : ¬ S₂.Countable := fun hc => hR <| by
      have hsub : T ∩ Ioi (q : ℝ) ⊆ (fun x : S => (e x).val) '' (Subtype.val ⁻¹' S₂) := by
        rintro y ⟨hyT, hyq⟩
        refine ⟨e.symm ⟨y, hyT⟩, ?_, by simp⟩
        refine ⟨e.symm ⟨y, hyT⟩, ?_, rfl⟩
        change (q : ℝ) < (e (e.symm ⟨y, hyT⟩)).val
        simpa using hyq
      exact ((hc.preimage Subtype.val_injective).image _).mono hsub
    refine hno_sep hS₁u hS₂u hUo ?_ ?_
    · rintro _ ⟨x, hx, rfl⟩
      exact (hUS.symm ▸ hx : x ∈ Subtype.val ⁻¹' U)
    · rw [disjoint_left]
      rintro _ hxU ⟨x, hxR, rfl⟩
      have hxL : (e x).val < (q : ℝ) := by
        have hmem : x ∈ Subtype.val ⁻¹' U := hxU
        rw [hUS] at hmem
        exact hmem
      have hxR' : (q : ℝ) < (e x).val := hxR
      exact (lt_asymm hxL hxR').elim
  · -- Case 3: uncountable subspace `S ≃ₜ T ⊆ SorgenfreyLine`.
    let Treal : Set ℝ := SorgenfreyLine.toReal '' T
    have hTu : ¬ Treal.Countable := fun hc => by
      have hTc : T.Countable :=
        (hc.preimage SorgenfreyLine.toReal.injective).mono (subset_preimage_image _ _)
      have : Countable T := hTc.to_subtype
      have : Countable S := Countable.of_equiv T e.symm.toEquiv
      exact hSu (countable_coe_iff.mp inferInstance)
    obtain ⟨q, hL, hR⟩ := exists_rat_split_uncountable hTu
    let qS : TopologyByExample.SorgenfreyLine := SorgenfreyLine.toReal.symm (q : ℝ)
    let A : Set T := {t : T | qS ≤ t.val}
    have hAo : IsOpen A := (SorgenfreyLine.isOpen_Ici qS).preimage continuous_subtypeVal
    have hpre_o : IsOpen (e ⁻¹' A) := hAo.preimage e.continuous
    obtain ⟨U, hUo, hUS⟩ := isOpen_induced_iff.mp hpre_o
    let S₁ : Set X := Subtype.val '' (e ⁻¹' A)
    let S₂ : Set X := Subtype.val '' (e ⁻¹' {t : T | t.val < qS})
    have hS₁u : ¬ S₁.Countable := fun hc => hR <| by
      have hsub : Treal ∩ Ioi (q : ℝ) ⊆
          (fun x : S => SorgenfreyLine.toReal (e x).val) '' (Subtype.val ⁻¹' S₁) := by
        rintro _ ⟨⟨y, hyT, rfl⟩, hyq⟩
        refine ⟨e.symm ⟨y, hyT⟩, ?_, by simp⟩
        refine ⟨e.symm ⟨y, hyT⟩, ?_, rfl⟩
        change qS ≤ (e (e.symm ⟨y, hyT⟩)).val
        rw [e.apply_symm_apply, ← SorgenfreyLine.toReal_le_toReal]
        simpa [qS] using hyq.le
      exact ((hc.preimage Subtype.val_injective).image _).mono hsub
    have hS₂u : ¬ S₂.Countable := fun hc => hL <| by
      have hsub : Treal ∩ Iio (q : ℝ) ⊆
          (fun x : S => SorgenfreyLine.toReal (e x).val) '' (Subtype.val ⁻¹' S₂) := by
        rintro _ ⟨⟨y, hyT, rfl⟩, hyq⟩
        refine ⟨e.symm ⟨y, hyT⟩, ?_, by simp⟩
        refine ⟨e.symm ⟨y, hyT⟩, ?_, rfl⟩
        change (e (e.symm ⟨y, hyT⟩)).val < qS
        rw [e.apply_symm_apply, ← SorgenfreyLine.toReal_lt_toReal]
        simpa [qS] using hyq
      exact ((hc.preimage Subtype.val_injective).image _).mono hsub
    refine hno_sep hS₁u hS₂u hUo ?_ ?_
    · rintro _ ⟨x, hx, rfl⟩
      exact (hUS.symm ▸ hx : x ∈ Subtype.val ⁻¹' U)
    · rw [disjoint_left]
      rintro _ hxU ⟨x, hxL, rfl⟩
      have hxR : qS ≤ (e x).val := by
        have hmem : x ∈ Subtype.val ⁻¹' U := hxU
        rw [hUS] at hmem
        exact hmem
      have hxL' : (e x).val < qS := hxL
      exact (not_lt_of_ge hxR hxL').elim

end TopologyByExample.OpenProblems.Solutions.AgySetTheorySuslinOstaszewski
