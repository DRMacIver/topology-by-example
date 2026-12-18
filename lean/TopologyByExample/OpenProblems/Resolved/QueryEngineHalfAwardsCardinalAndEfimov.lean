/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.Diamond
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
public import TopologyByExample.Spaces.CompactHausdorffBatch9Ivanov
public import TopologyByExample.Spaces.SuslinCantorCone

/-!
# Query-engine half-award resolutions: cardinal comparisons and Efimov spaces

Six one-sided consistency (half-award) resolutions surfaced by the topological space query engine
after fixing axiom-sweep candidate pre-filtering, cardinal-bridge separation scoring, and
`OpenProblems/Definitions.lean` predicate mappings:

* `TBE-OP-0212`: `PearlA06CompactCellularityTightnessLtDensityZfc` (under a binary Souslin tree).
* `TBE-OP-1008`: `EfimovZeroDimensionalCccZfc` (under `◇`).
* `TBE-OP-1019`: `ArhangelskiiP19FirstCountableCompactDensityNeqCellularityZfc` (under a binary
  Souslin tree).
* `TBE-OP-1354`: `ArhangelskiiS13P1CompactRadialCellularityLtDensityZfc` (under a binary Souslin
  tree).
* `TBE-OP-1775`: `EfimovSeparableZfc` (under `◇`).
* `TBE-OP-1787`: `ArhangelskiiS41CorsonCompactCellularityLtWeightZfc` (under `CH`).

This file was written by Antigravity (Google DeepMind's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter Cardinal TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Resolved.QueryEngineHalfAwardsCardinalAndEfimov

/-! ### Helper lemmas for unfloored cardinal invariants -/

private theorem topCellularity_le_aleph0_of_ccc {X : Type} [TopologicalSpace X]
    (hccc : ∀ 𝒰 : Set (Set X),
      (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) → 𝒰.PairwiseDisjoint id → 𝒰.Countable) :
    topCellularity X ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro κ ⟨𝒰, hopen, hdisj, rfl⟩
  exact Cardinal.mk_le_aleph0_iff.mpr (hccc 𝒰 hopen hdisj)

private theorem aleph0_lt_topDensity_of_not_separable {X : Type} [TopologicalSpace X]
    (hns : ¬ SeparableSpace X) : ℵ₀ < topDensity X := by
  by_contra hle
  push Not at hle
  have hne : {κ : Cardinal.{0} | ∃ D : Set X, Dense D ∧ #D = κ}.Nonempty :=
    ⟨#(univ : Set X), univ, dense_univ, rfl⟩
  obtain ⟨D, hD_dense, hD_eq⟩ := csInf_mem hne
  have hD_cnt : D.Countable := Cardinal.mk_le_aleph0_iff.mp (hD_eq.trans_le hle)
  exact hns ⟨⟨D, hD_cnt, hD_dense⟩⟩

private theorem aleph0_lt_topWeight_of_not_secondCountable {X : Type} [TopologicalSpace X]
    (hnsc : ¬ SecondCountableTopology X) : ℵ₀ < topWeight X := by
  by_contra hle
  push Not at hle
  have hne : {κ : Cardinal.{0} | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ}.Nonempty :=
    ⟨#{U : Set X | IsOpen U}, {U : Set X | IsOpen U}, isTopologicalBasis_opens, rfl⟩
  obtain ⟨B, hB_basis, hB_eq⟩ := csInf_mem hne
  have hB_cnt : B.Countable := Cardinal.mk_le_aleph0_iff.mp (hB_eq.trans_le hle)
  exact hnsc ⟨⟨B, hB_cnt, hB_basis.eq_generateFrom⟩⟩

private theorem not_isOpen_singleton_of_connected_nontrivial {X : Type} [TopologicalSpace X]
    [ConnectedSpace X] [Nontrivial X] [T1Space X] (x : X) : ¬ IsOpen ({x} : Set X) := by
  intro hopen
  have hclopen : IsClopen ({x} : Set X) := ⟨isClosed_singleton, hopen⟩
  rcases isClopen_iff.mp hclopen with hemp | huniv
  · exact (Set.singleton_nonempty x).ne_empty hemp
  · obtain ⟨y, hy⟩ := exists_ne x
    have : y ∈ ({x} : Set X) := huniv ▸ mem_univ y
    exact hy (mem_singleton_iff.mp this)

private theorem infinite_open_of_connected_nontrivial {X : Type} [TopologicalSpace X]
    [ConnectedSpace X] [Nontrivial X] [T1Space X] {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) :
    U.Infinite := by
  intro hfin
  obtain ⟨x, hx⟩ := hne
  have hclosed : IsClosed (U \ {x}) := (hfin.sdiff).isClosed
  have hopen : IsOpen ({x} : Set X) := by
    have heq : ({x} : Set X) = U ∩ (U \ {x})ᶜ := by
      ext y
      simp only [mem_singleton_iff, mem_inter_iff, mem_compl_iff, Set.mem_sdiff]
      constructor
      · rintro rfl; exact ⟨hx, fun h ↦ h.2 rfl⟩
      · rintro ⟨hyU, hnot⟩
        by_contra hne'
        exact hnot ⟨hyU, hne'⟩
    rw [heq]
    exact hU.inter hclosed.isOpen_compl
  exact not_isOpen_singleton_of_connected_nontrivial x hopen

private theorem topTightness_eq_aleph0_of_firstCountable_connected {X : Type} [TopologicalSpace X]
    [FirstCountableTopology X] [ConnectedSpace X] [Nontrivial X] [T1Space X] :
    topTightness X = ℵ₀ := by
  apply le_antisymm
  · refine csInf_le (OrderBot.bddBelow _) ?_
    intro A x hx
    obtain ⟨u, huA, hutend⟩ := mem_closure_iff_seq_limit.mp hx
    refine ⟨range u, range_subset_iff.mpr huA, Cardinal.mk_range_le.trans (by simp), ?_⟩
    exact mem_closure_of_tendsto hutend (Eventually.of_forall fun n ↦ mem_range_self n)
  · refine le_csInf ?_ ?_
    · refine ⟨#X, fun A x hx ↦ ⟨A, Subset.rfl, Cardinal.mk_set_le A, hx⟩⟩
    · intro κ hκ
      by_contra hlt
      push Not at hlt
      obtain ⟨x⟩ := (inferInstance : Nonempty X)
      have hxcl : x ∈ closure ({x}ᶜ : Set X) := by
        rw [mem_closure_iff]
        intro U hU hxU
        have hinf := infinite_open_of_connected_nontrivial hU ⟨x, hxU⟩
        obtain ⟨y, hyU, hyne⟩ := (hinf.sdiff (finite_singleton x)).nonempty
        exact ⟨y, hyU, hyne⟩
      obtain ⟨B, hBsub, hBcard, hxB⟩ := hκ ({x}ᶜ) x hxcl
      have hBfin : B.Finite := Cardinal.lt_aleph0_iff_set_finite.mp (lt_of_le_of_lt hBcard hlt)
      rw [hBfin.isClosed.closure_eq] at hxB
      exact hBsub hxB rfl

private theorem radialSpace_of_firstCountable {X : Type} [TopologicalSpace X]
    [FirstCountableTopology X] : RadialSpace X := by
  refine RadialSpace.of_net fun A x hx ↦ ?_
  obtain ⟨u, huA, hutend⟩ := mem_closure_iff_seq_limit.mp hx
  exact ⟨ℕ, inferInstance, inferInstance, inferInstance, u, huA, hutend⟩

/-! ### Compact Suslin interval `H := SuslinCantorCone.Height (SuslinLine.chosenLine h)` -/

private theorem suslinHeight_ccc (h : SuslinLine.ExistsBinarySouslinTree) :
    let H := SuslinCantorCone.Height (SuslinLine.chosenLine h)
    ∀ 𝒰 : Set (Set H),
      (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) → 𝒰.PairwiseDisjoint id → 𝒰.Countable := by
  intro H 𝒰 hopen hdisj
  let L := SuslinLine.chosenLine h
  let I : Set L.Reduced := Ioo (default : L.Reduced) (SuslinCantorCone.upper L)
  let φ : 𝒰 → Set L.Reduced := fun U ↦ Subtype.val '' (U.val ∩ (Subtype.val ⁻¹' I))
  have hφ_open : ∀ U : 𝒰, IsOpen (φ U) := by
    intro U
    obtain ⟨V, hVopen, hVeq⟩ := isOpen_induced_iff.mp (hopen U.val U.property).1
    have heq : φ U = V ∩ I := by
      ext z
      simp only [φ, mem_image, mem_inter_iff, mem_preimage, ← hVeq]
      constructor
      · rintro ⟨⟨w, _⟩, ⟨hwV, hwI⟩, rfl⟩; exact ⟨hwV, hwI⟩
      · rintro ⟨hzV, hzI⟩; exact ⟨⟨z, Ioo_subset_Icc_self hzI⟩, ⟨hzV, hzI⟩, rfl⟩
    rw [heq]
    exact hVopen.inter isOpen_Ioo
  have hφ_ne : ∀ U : 𝒰, (φ U).Nonempty := by
    intro U
    have hinf :=
      infinite_open_of_connected_nontrivial (hopen U.val U.property).1 (hopen U.val U.property).2
    have hfin2 : ({(⊥ : H), (⊤ : H)} : Set H).Finite := (finite_singleton _).insert _
    obtain ⟨y, hyU, hynot⟩ := (hinf.sdiff hfin2).nonempty
    have hyI : (y : L.Reduced) ∈ I := by
      refine ⟨lt_of_le_of_ne y.property.1 ?_, lt_of_le_of_ne y.property.2 ?_⟩
      · intro heq; exact hynot (Or.inl (Subtype.ext heq.symm))
      · intro heq; exact hynot (Or.inr (Subtype.ext heq))
    exact ⟨y.val, y, ⟨hyU, hyI⟩, rfl⟩
  have hφ_disj : ∀ U₁ U₂ : 𝒰, U₁ ≠ U₂ → Disjoint (φ U₁) (φ U₂) := by
    intro U₁ U₂ hne
    rw [Set.disjoint_left]
    rintro z ⟨y₁, ⟨hy₁U, _⟩, rfl⟩ ⟨y₂, ⟨hy₂U, _⟩, hyEq⟩
    have hy : y₁ = y₂ := Subtype.ext hyEq.symm
    exact Set.disjoint_left.mp
      (hdisj U₁.property U₂.property (fun h ↦ hne (Subtype.ext h))) hy₁U (hy ▸ hy₂U)
  have hφ_inj : Function.Injective φ := by
    intro U₁ U₂ heq
    by_contra hne
    obtain ⟨z, hz⟩ := hφ_ne U₁
    exact Set.disjoint_left.mp (hφ_disj U₁ U₂ hne) hz (heq ▸ hz)
  have hrange_cnt : (range φ).Countable := by
    refine L.reduced_ccc (range φ) ?_ ?_
    · rintro _ ⟨U, rfl⟩; exact ⟨hφ_open U, hφ_ne U⟩
    · rintro _ ⟨U₁, rfl⟩ _ ⟨U₂, rfl⟩ hne
      exact hφ_disj U₁ U₂ (fun h ↦ hne (congrArg φ h))
  have : Countable (range φ) := hrange_cnt.to_subtype
  exact Set.countable_coe_iff.mp
    (Function.Injective.countable (f := fun U : 𝒰 ↦ (⟨φ U, mem_range_self U⟩ : range φ))
      (fun _ _ h ↦ hφ_inj (congrArg Subtype.val h)))

private theorem suslinHeight_aleph0_le_topCellularity (h : SuslinLine.ExistsBinarySouslinTree) :
    ℵ₀ ≤ topCellularity (SuslinCantorCone.Height (SuslinLine.chosenLine h)) := by
  let L := SuslinLine.chosenLine h
  let H := SuslinCantorCone.Height L
  -- Build a strictly increasing sequence in `H` using density of the connected linear order `H`.
  have hbetween : ∀ a b : H, a < b → ∃ c : H, a < c ∧ c < b := by
    intro a b hab
    by_contra hnone
    push Not at hnone
    have hclopen : IsClopen (Iic a) := by
      refine ⟨isClosed_Iic, ?_⟩
      have heq : Iic a = Iio b := by
        ext x
        simp only [mem_Iic, mem_Iio]
        exact ⟨fun hxa ↦ lt_of_le_of_lt hxa hab,
          fun hxb ↦ not_lt.mp fun hax ↦ not_lt_of_ge (hnone x hax) hxb⟩
      rw [heq]
      exact isOpen_Iio
    rcases isClopen_iff.mp hclopen with hemp | huniv
    · exact (nonempty_Iic (a := a)).ne_empty hemp
    · have hb : b ∈ Iic a := huniv ▸ mem_univ b
      exact not_le_of_gt hab hb
  let next : {x : H // x < ⊤} → {x : H // x < ⊤} := fun p ↦
    ⟨(hbetween p.val ⊤ p.property).choose, (hbetween p.val ⊤ p.property).choose_spec.2⟩
  let seq : ℕ → {x : H // x < ⊤} := fun n ↦
    next^[n] ⟨⊥, SuslinCantorCone.default_lt_upper L⟩
  have hseq_lt : ∀ n, (seq n).val < (seq (n + 1)).val := by
    intro n
    have hdef : seq (n + 1) = next (seq n) := Function.iterate_succ_apply' next n _
    rw [hdef]
    exact (hbetween (seq n).val ⊤ (seq n).property).choose_spec.1
  have hseq_strict : StrictMono (fun n ↦ (seq n).val) := strictMono_nat_of_lt_succ hseq_lt
  let U : ℕ → Set H := fun n ↦ Ioo (seq n).val (seq (n + 1)).val
  have hU_ne : ∀ n, (U n).Nonempty := fun n ↦ by
    obtain ⟨c, hc1, hc2⟩ := hbetween (seq n).val (seq (n + 1)).val (hseq_lt n)
    exact ⟨c, hc1, hc2⟩
  have hU_disj : Pairwise (fun i j ↦ Disjoint (U i) (U j)) := by
    intro i j hij
    wlog hlt : i < j generalizing i j
    · exact (this hij.symm (lt_of_le_of_ne (not_lt.mp hlt) hij.symm)).symm
    rw [Set.disjoint_left]
    intro x hxi hxj
    have hle : (seq (i + 1)).val ≤ (seq j).val := hseq_strict.monotone (Nat.succ_le_of_lt hlt)
    exact not_lt_of_ge hle (lt_trans hxj.1 hxi.2)
  have hU_inj : Function.Injective U := by
    intro i j heq
    by_contra hne
    obtain ⟨c, hc⟩ := hU_ne i
    exact Set.disjoint_left.mp (hU_disj hne) hc (heq ▸ hc)
  have hmem : #(range U) ∈ {κ : Cardinal.{0} | ∃ 𝒰 : Set (Set H),
      (∀ V ∈ 𝒰, IsOpen V ∧ V.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ} := by
    refine ⟨range U, ?_, ?_, rfl⟩
    · rintro _ ⟨n, rfl⟩; exact ⟨isOpen_Ioo, hU_ne n⟩
    · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
      exact hU_disj (fun h ↦ hne (congrArg U h))
  have hbdd : BddAbove {κ : Cardinal.{0} | ∃ 𝒰 : Set (Set H),
      (∀ V ∈ 𝒰, IsOpen V ∧ V.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ} :=
    ⟨ℵ₀, fun κ hκ ↦ by
      obtain ⟨𝒰, h1, h2, rfl⟩ := hκ
      exact Cardinal.mk_le_aleph0_iff.mpr (suslinHeight_ccc h 𝒰 h1 h2)⟩
  have hcard : #(range U) = ℵ₀ := by
    rw [Cardinal.mk_range_eq U hU_inj, Cardinal.mk_nat]
  exact hcard ▸ le_csSup hbdd hmem

/-! ### The six half-award resolutions -/

/-- `TBE-OP-0212` (consistent side): under a binary Souslin tree, the compact Suslin interval
satisfies `c(X) = t(X) = ℵ₀ < d(X)`. -/
theorem tbe_op_0212 (h : SuslinLine.ExistsBinarySouslinTree) :
    PearlTopologyProceedings1.PearlA06CompactCellularityTightnessLtDensityZfc := by
  let H := SuslinCantorCone.Height (SuslinLine.chosenLine h)
  have hc : topCellularity H = ℵ₀ :=
    le_antisymm (topCellularity_le_aleph0_of_ccc (suslinHeight_ccc h))
      (suslinHeight_aleph0_le_topCellularity h)
  have ht : topTightness H = ℵ₀ := topTightness_eq_aleph0_of_firstCountable_connected
  have hd : ℵ₀ < topDensity H :=
    aleph0_lt_topDensity_of_not_separable (SuslinCantorCone.height_not_separable _)
  exact ⟨H, inferInstance, inferInstance, inferInstance, hc.trans ht.symm, ht.symm ▸ hd⟩

/-- `TBE-OP-1019` (consistent side): under a binary Souslin tree, the compact Suslin interval
is compact Hausdorff first-countable with `d(X) ≠ c(X)`. -/
theorem tbe_op_1019 (h : SuslinLine.ExistsBinarySouslinTree) :
    PearlTopologyProceedings2.ArhangelskiiP19FirstCountableCompactDensityNeqCellularityZfc := by
  let H := SuslinCantorCone.Height (SuslinLine.chosenLine h)
  have hc : topCellularity H ≤ ℵ₀ := topCellularity_le_aleph0_of_ccc (suslinHeight_ccc h)
  have hd : ℵ₀ < topDensity H :=
    aleph0_lt_topDensity_of_not_separable (SuslinCantorCone.height_not_separable _)
  exact ⟨H, inferInstance, inferInstance, inferInstance, inferInstance,
    ne_of_gt (lt_of_le_of_lt hc hd)⟩

/-- `TBE-OP-1354` (consistent side): under a binary Souslin tree, the compact Suslin interval
is compact Hausdorff radial with `c(X) < d(X)`. -/
theorem tbe_op_1354 (h : SuslinLine.ExistsBinarySouslinTree) :
    PearlTopologyProceedings2.ArhangelskiiS13P1CompactRadialCellularityLtDensityZfc := by
  let H := SuslinCantorCone.Height (SuslinLine.chosenLine h)
  have hc : topCellularity H ≤ ℵ₀ := topCellularity_le_aleph0_of_ccc (suslinHeight_ccc h)
  have hd : ℵ₀ < topDensity H :=
    aleph0_lt_topDensity_of_not_separable (SuslinCantorCone.height_not_separable _)
  exact ⟨H, inferInstance, inferInstance, inferInstance, radialSpace_of_firstCountable,
    lt_of_le_of_lt hc hd⟩

/-- `TBE-OP-1787` (consistent side): under `CH`, the cube of Kunen's `CH` ccc Corson compactum
is a Corson compactum with `c(X) < w(X)`. -/
theorem tbe_op_1787 (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    PearlTopologyProceedings2.ArhangelskiiS41CorsonCompactCellularityLtWeightZfc := by
  let X := KunenChCorsonCube.Space h
  have hc : topCellularity X ≤ ℵ₀ :=
    topCellularity_le_aleph0_of_ccc (KunenChCorsonCube.ccc (h := h))
  have hnsc : ¬ SecondCountableTopology X := fun _ ↦
    KunenChCorsonCube.not_separableSpace (h := h) inferInstance
  have hw : ℵ₀ < topWeight X := aleph0_lt_topWeight_of_not_secondCountable hnsc
  exact ⟨X, inferInstance, KunenChCorsonCube.corsonCompactSpace (h := h), lt_of_le_of_lt hc hw⟩

/-- `TBE-OP-1008` (consistent side): under `◇`, Ivanov's zero-dimensional compactum is a
zero-dimensional ccc Efimov space. -/
theorem tbe_op_1008 (h : OrdinalCombinatorics.Diamond) :
    CompactaAndHomogeneity.EfimovZeroDimensionalCccZfc := by
  let X := IvanovZd.Space h
  have hinf : Infinite X := not_finite_iff_infinite.mp (IvanovZd.not_finite (h := h))
  have hef : IsEfimovSpace X :=
    ⟨hinf, IvanovZd.compactSpace, IvanovZd.t2Space,
      IvanovZd.not_hasNontrivialConvergentSequence, IvanovZd.not_containsBetaNat⟩
  have hc : topCellularity X ≤ ℵ₀ :=
    topCellularity_le_aleph0_of_ccc (IvanovZd.ccc (h := h))
  exact ⟨X, inferInstance, hef, IvanovZd.zeroDimensionalSpace, hc⟩

/-- `TBE-OP-1775` (consistent side): under `◇`, Ivanov's zero-dimensional compactum is a
separable Efimov space. -/
theorem tbe_op_1775 (h : OrdinalCombinatorics.Diamond) :
    CompactaAndHomogeneity.EfimovSeparableZfc := by
  let X := IvanovZd.Space h
  have hinf : Infinite X := not_finite_iff_infinite.mp (IvanovZd.not_finite (h := h))
  have hef : IsEfimovSpace X :=
    ⟨hinf, IvanovZd.compactSpace, IvanovZd.t2Space,
      IvanovZd.not_hasNontrivialConvergentSequence, IvanovZd.not_containsBetaNat⟩
  exact ⟨X, inferInstance, hef, IvanovZd.separableSpace⟩

end TopologyByExample.OpenProblems.Resolved.QueryEngineHalfAwardsCardinalAndEfimov
