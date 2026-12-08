/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.TodorcevicStrongS
public import TopologyByExample.Theorems.CompactHausdorffBatch7Yakovlev
public import TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffHereditarilyParacompactTheorems
public import TopologyByExample.Theorems.DiamondLadders

/-!
# Locally compact paracompactness reductions and partial Gruenhage–Koszmider results

This file formalizes ZFC and `MA(ℵ₁)` structure theorems toward the Arkhangel'skiĭ–Tall and
Gruenhage–Koszmider (1996b) programme on normal locally compact metacompact and metalindelöf
spaces:

1. **Paracompactness criteria for regular locally compact spaces (ZFC)**:
   * `paracompactSpace_of_clopen_lindelof_partition` and
     `paracompactSpace_of_clopen_sigmaCompact_partition`: a regular space partitioned into
     pairwise disjoint clopen Lindelöf (in particular `σ`-compact) subspaces is paracompact.
   * `paracompactSpace_of_starCountable_compactClosure`: a regular space admitting a
     star-countable open cover by sets with compact closures is paracompact.
   * `paracompactSpace_of_sigmaLocallyFinite_compactClosure` and
     `paracompactSpace_of_sigmaDiscrete_compactClosure`: a regular space admitting a
     `σ`-locally-finite (or `σ`-discrete) open cover by sets with compact closures is paracompact.

2. **Tall's theorem (1974, ZFC) and its `MA(ℵ₁)` metalindelöf analogue**:
   * `countable_of_pointFinite_open_ccc_baire` (ZFC, Tall 1974): in a ccc Baire space, every
     point-finite family of nonempty open sets is countable.
   * `locallyCompact_t2_locallyCCC_metacompact_paracompact` (ZFC, Tall 1974): every locally
     compact, Hausdorff, locally ccc, metacompact space is paracompact.
   * `maAlephOne_countable_of_pointCountable_open_locallyCompact_t2_ccc` (`MA(ℵ₁)`): under
     `MA(ℵ₁)`, in any locally compact Hausdorff ccc space, every point-countable family of
     nonempty open sets is countable.
   * `maAlephOne_locallyCompact_t2_locallyCCC_metalindelof_paracompact` (`MA(ℵ₁)`): under
     `MA(ℵ₁)`, every locally compact, Hausdorff, locally ccc, metalindelöf space is paracompact.

3. **Michael–Nagami reduction for locally compact metacompact spaces (ZFC)**:
   * `normal_discrete_expansion_of_pairwiseDisjoint` and
     `normal_discrete_expansion_of_countable_union`: expanding discrete families of closed sets
     inside pairwise disjoint or `σ`-discrete open neighborhoods in normal spaces.
   * `normal_locallyCompact_t2_metacompact_paracompact_of_cwnCompact`: every normal, locally
     compact, Hausdorff, metacompact space that is collectionwise normal for discrete families of
     compact sets is paracompact.

4. **Fodor's lemma, Type I metalindelöf spaces, and dense `σ`-compact spaces (ZFC)**:
   * `fodor_omegaOne`, `not_countable_of_isStationary`, and `isStationary_inter_club`: pressing-down
     machinery on `OrdinalCombinatorics.OmegaOne`.
   * `typeI_paracompact_of_nonstationary_boundary` and
     `normal_metalindelof_typeI_paracompact_of_alephOneCWH`: every normal, `T₁`, metalindelöf
     Type I space that is `ℵ₁`-collectionwise Hausdorff is paracompact.
   * `normal_denseSigmaCompact_closedDiscrete_countable_of_alephOneCWH`: in a normal, `T₁`,
     `ℵ₁`-collectionwise Hausdorff space with a dense `σ`-compact subset, every closed discrete
     subset is countable.

5. **Peg Daniels' boundedly metacompact theorem for covers of size `≤ ℵ₁` (ZFC)**:
   * `clopen_sigmaCompact_partition_of_paracompact`: Engelking 5.1.27 clopen `σ`-compact partition
     of any paracompact space covered by open sets with compact closures.
   * `exists_finite_outDegree_orientation_of_cuts_omegaOne`: a relation on a type of cardinality
     `≤ ℵ₁` admits a global finite-outdegree orientation if every bipartition cut `(S, Sᶜ)` admits
     one.
   * `normal_locallyCompact_t2_boundedlyMetacompact_paracompact_of_card_le_alephOne`: every normal,
     locally compact, Hausdorff space admitting an open cover of finite bounded order `≤ n` by
     `≤ ℵ₁` sets with compact closures is paracompact.

## References

* P. Daniels, *Normal, locally compact, boundedly metacompact spaces are paracompact: an
  application of Pixley–Roy spaces*, Canad. J. Math. 35 (1983), 807–823.
* G. Gruenhage and P. Koszmider, *The Arkhangel'skiĭ–Tall problem under Martin's Axiom*,
  Fund. Math. 149 (1996), no. 3, 275–285.
* E. Michael, *Point-finite and locally finite coverings*, Canad. J. Math. 7 (1955), 275–279.
* K. Nagami, *Paracompactness and strong screenability*, Nagoya Math. J. 8 (1955), 83–88.
* F. D. Tall, *The countable chain condition versus separability — applications of Martin's
  Axiom*, Gen. Topology Appl. 4 (1974), 315–339.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Ordinal TopologicalSpace Function Order
open scoped TopologyByExample

namespace TopologyByExample.CompactHausdorff

universe u v

/-! ## Part 1: Paracompactness criteria for regular locally compact spaces (ZFC) -/

/-- A regular space partitioned into a set of pairwise disjoint clopen Lindelöf subsets is
paracompact. -/
theorem paracompactSpace_of_clopen_lindelof_sets {X : Type u} [TopologicalSpace X]
    [RegularSpace X] {Pset : Set (Set X)}
    (hPclopen : ∀ P ∈ Pset, IsClopen P)
    (hPdisj : Pset.PairwiseDisjoint id)
    (hPcov : ⋃₀ Pset = Set.univ)
    (hPlind : ∀ P ∈ Pset, IsLindelof P) :
    ParacompactSpace X := by
  classical
  refine ⟨fun α s hs hcov ↦ ?_⟩
  have hpiece : ∀ P : Pset, ∃ (β : Type u) (t : β → Set X),
      (∀ b, IsOpen (t b)) ∧
      (∀ b, t b ⊆ P.val) ∧
      (⋃ b, t b) = P.val ∧
      LocallyFinite t ∧
      (∀ b, ∃ a : α, t b ⊆ s a) := by
    intro P
    have : LindelofSpace P.val := isLindelof_iff_lindelofSpace.1 (hPlind P.val P.property)
    have : ParacompactSpace P.val :=
      TopologyByExample.paracompactSpace_of_regularSpace_of_lindelofSpace
    have hcovP : (⋃ a : α, (Subtype.val ⁻¹' s a : Set P.val)) = Set.univ := by
      ext ⟨x, _⟩
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      exact mem_iUnion.1 (hcov.symm ▸ mem_univ x)
    obtain ⟨β, t₀, ht₀o, ht₀cov, ht₀lf, ht₀ref⟩ :=
      ParacompactSpace.locallyFinite_refinement α (fun a ↦ (Subtype.val ⁻¹' s a : Set P.val))
        (fun a ↦ (hs a).preimage continuous_subtypeVal) hcovP
    let t : β → Set X := fun b ↦ Subtype.val '' t₀ b
    refine ⟨β, t, fun b ↦ (hPclopen P.val P.property).isOpen.isOpenMap_subtypeVal _ (ht₀o b),
      fun b ↦ Subtype.coe_image_subset P.val _, ?_, ?_, ?_⟩
    · ext x
      simp only [t, mem_iUnion, mem_image, Subtype.exists, exists_and_right, exists_eq_right]
      constructor
      · rintro ⟨_, hxP, _⟩
        exact hxP
      · intro hxP
        obtain ⟨b, hb⟩ := mem_iUnion.1 (ht₀cov.symm ▸ mem_univ (⟨x, hxP⟩ : P.val))
        exact ⟨b, hxP, hb⟩
    · intro x
      by_cases hxP : x ∈ P.val
      · obtain ⟨W, hWnhd, hWfin⟩ := ht₀lf ⟨x, hxP⟩
        obtain ⟨V, hVW, hVo, hxV⟩ := mem_nhds_iff.1 hWnhd
        let O : Set X := Subtype.val '' V
        have hOo : IsOpen O := (hPclopen P.val P.property).isOpen.isOpenMap_subtypeVal _ hVo
        refine ⟨O, hOo.mem_nhds ⟨⟨x, hxP⟩, hxV, rfl⟩, hWfin.subset ?_⟩
        rintro b ⟨y, hyb, ⟨z, hzV, rfl⟩⟩
        obtain ⟨w, hwb, hwy⟩ := hyb
        have hwz : w = z := Subtype.ext hwy
        exact ⟨z, hwz ▸ hwb, hVW hzV⟩
      · refine ⟨P.valᶜ, (hPclopen P.val P.property).isClosed.isOpen_compl.mem_nhds hxP,
          finite_empty.subset ?_⟩
        rintro b ⟨y, hyb, hyc⟩
        exact hyc (Subtype.coe_image_subset P.val _ hyb)
    · intro b
      obtain ⟨a, ha⟩ := ht₀ref b
      refine ⟨a, ?_⟩
      rintro _ ⟨z, hzb, rfl⟩
      exact ha hzb
  choose β t hto htsub htcov htlf htref using hpiece
  let ι : Type u := (P : Pset) × β P
  let T : ι → Set X := fun p ↦ t p.1 p.2
  refine ⟨ι, T, fun p ↦ hto p.1 p.2, ?_, ?_, fun p ↦ htref p.1 p.2⟩
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    obtain ⟨P, hPset, hxP⟩ := mem_sUnion.1 (hPcov.symm ▸ mem_univ x)
    have hxU : x ∈ ⋃ b, t ⟨P, hPset⟩ b := by rw [htcov ⟨P, hPset⟩]; exact hxP
    obtain ⟨b, hb⟩ := mem_iUnion.1 hxU
    exact ⟨⟨⟨P, hPset⟩, b⟩, hb⟩
  · intro x
    obtain ⟨P₀, hP₀set, hxP₀⟩ := mem_sUnion.1 (hPcov.symm ▸ mem_univ x)
    obtain ⟨O, hOnhd, hOfin⟩ := htlf ⟨P₀, hP₀set⟩ x
    refine ⟨O ∩ P₀, Filter.inter_mem hOnhd ((hPclopen P₀ hP₀set).isOpen.mem_nhds hxP₀), ?_⟩
    refine (hOfin.image fun b ↦ (⟨⟨P₀, hP₀set⟩, b⟩ : ι)).subset ?_
    rintro ⟨⟨P, hPset⟩, b⟩ ⟨y, hyb, hyO, hyP₀⟩
    have hPP₀ : P = P₀ := by
      by_contra hne
      exact disjoint_left.1 (hPdisj hPset hP₀set hne) (htsub ⟨P, hPset⟩ b hyb) hyP₀
    subst hPP₀
    exact ⟨b, ⟨y, hyb, hyO⟩, rfl⟩

/-- A regular space partitioned into pairwise disjoint clopen Lindelöf subspaces is paracompact. -/
theorem paracompactSpace_of_clopen_lindelof_partition {X : Type u} [TopologicalSpace X]
    [RegularSpace X] {ι : Type v} {P : ι → Set X}
    (hPclopen : ∀ i, IsClopen (P i))
    (hPdisj : Pairwise fun i j ↦ Disjoint (P i) (P j))
    (hPcov : (⋃ i, P i) = Set.univ)
    (hPlind : ∀ i, IsLindelof (P i)) :
    ParacompactSpace X := by
  let Pset : Set (Set X) := {S : Set X | S.Nonempty ∧ ∃ i : ι, P i = S}
  refine paracompactSpace_of_clopen_lindelof_sets (Pset := Pset) ?_ ?_ ?_ ?_
  · rintro _ ⟨_, i, rfl⟩; exact hPclopen i
  · rintro _ ⟨_, i, rfl⟩ _ ⟨_, j, rfl⟩ hne
    exact hPdisj (fun h ↦ hne (congrArg P h))
  · ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hPcov.symm ▸ mem_univ x)
    exact ⟨P i, ⟨⟨x, hi⟩, i, rfl⟩, hi⟩
  · rintro _ ⟨_, i, rfl⟩; exact hPlind i

/-- A countable union of compact sets is Lindelöf. -/
theorem isLindelof_iUnion_isCompact {X : Type u} [TopologicalSpace X] {ι : Type v} [Countable ι]
    {K : ι → Set X} (hK : ∀ i, IsCompact (K i)) : IsLindelof (⋃ i, K i) :=
  isLindelof_iUnion fun i ↦ (hK i).isLindelof

/-- A regular space partitioned into pairwise disjoint clopen `σ`-compact subspaces is
paracompact. -/
theorem paracompactSpace_of_clopen_sigmaCompact_partition {X : Type u} [TopologicalSpace X]
    [RegularSpace X] {ι : Type v} {P : ι → Set X}
    (hPclopen : ∀ i, IsClopen (P i))
    (hPdisj : Pairwise fun i j ↦ Disjoint (P i) (P j))
    (hPcov : (⋃ i, P i) = Set.univ)
    (hPσ : ∀ i, ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ (⋃ n, K n) = P i) :
    ParacompactSpace X :=
  paracompactSpace_of_clopen_lindelof_partition hPclopen hPdisj hPcov fun i ↦ by
    obtain ⟨K, hKc, hKcov⟩ := hPσ i
    exact hKcov ▸ isLindelof_iUnion_isCompact hKc

/-- `n`-step chain reachability along intersecting members of a family `U : ι → Set X`. -/
private def StarChain {ι : Type v} {X : Type u} (U : ι → Set X) : ℕ → ι → ι → Prop
  | 0, i, j => i = j
  | n + 1, i, j => ∃ k, StarChain U n i k ∧ (U k ∩ U j).Nonempty

private theorem starChain_add {ι : Type v} {X : Type u} {U : ι → Set X} {n m : ℕ} {i k j : ι}
    (h1 : StarChain U n i k) (h2 : StarChain U m k j) : StarChain U (n + m) i j := by
  induction m generalizing j with
  | zero => rw [Nat.add_zero]; exact h2 ▸ h1
  | succ m ih =>
    rcases h2 with ⟨l, hkl, hlj⟩
    exact ⟨l, ih hkl, hlj⟩

private theorem starChain_symm {ι : Type v} {X : Type u} {U : ι → Set X} {n : ℕ} {i j : ι}
    (h : StarChain U n i j) : StarChain U n j i := by
  induction n generalizing j with
  | zero => exact h.symm
  | succ n ih =>
    rcases h with ⟨k, hik, hkj⟩
    have h1 : StarChain U 1 j k := ⟨j, rfl, inter_comm (U k) (U j) ▸ hkj⟩
    have h2 : StarChain U (1 + n) j i := starChain_add h1 (ih hik)
    rwa [Nat.add_comm] at h2

private theorem countable_starChain {ι : Type v} {X : Type u} {U : ι → Set X}
    (hsc : ∀ i : ι, {j : ι | (U i ∩ U j).Nonempty}.Countable) (n : ℕ) (i : ι) :
    {j : ι | StarChain U n i j}.Countable := by
  induction n with
  | zero =>
    change {j : ι | i = j}.Countable
    exact (countable_singleton i).mono fun j h ↦ h.symm
  | succ n ih =>
    have hEq : {j : ι | StarChain U (n + 1) i j} =
        ⋃ k ∈ {k : ι | StarChain U n i k}, {j : ι | (U k ∩ U j).Nonempty} := by
      ext j; simp [StarChain]
    rw [hEq]
    exact ih.biUnion fun k _ ↦ hsc k

/-- A regular space admitting a star-countable open cover by sets with compact closures is
paracompact (its chaining components partition the space into clopen `σ`-compact pieces). -/
theorem paracompactSpace_of_starCountable_compactClosure {X : Type u} [TopologicalSpace X]
    [RegularSpace X] {ι : Type v} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUcov : (⋃ i, U i) = Set.univ)
    (hUsc : ∀ i, {j : ι | (U i ∩ U j).Nonempty}.Countable) :
    ParacompactSpace X := by
  classical
  let Rel : ι → ι → Prop := fun i j ↦ ∃ n : ℕ, StarChain U n i j
  have hRefl : ∀ i, Rel i i := fun i ↦ ⟨0, rfl⟩
  have hSymm : ∀ {i j}, Rel i j → Rel j i := fun ⟨n, h⟩ ↦ ⟨n, starChain_symm h⟩
  have hTrans : ∀ {a b c}, Rel a b → Rel b c → Rel a c :=
    fun ⟨n, h1⟩ ⟨m, h2⟩ ↦ ⟨n + m, starChain_add h1 h2⟩
  let cls : ι → Set ι := fun i ↦ {j : ι | Rel i j}
  have hcls_cnt : ∀ i, (cls i).Countable := fun i ↦ by
    have hEq : cls i = ⋃ n : ℕ, {j : ι | StarChain U n i j} := by ext j; simp [cls, Rel]
    rw [hEq]
    exact countable_iUnion fun n ↦ countable_starChain hUsc n i
  let Classes : Set (Set ι) := range cls
  let P : Classes → Set X := fun C ↦ ⋃ i ∈ C.val, U i
  have hPo : ∀ C : Classes, IsOpen (P C) := fun C ↦ isOpen_biUnion fun i _ ↦ hUo i
  have hPdisj : Pairwise fun C₁ C₂ : Classes ↦ Disjoint (P C₁) (P C₂) := by
    intro C₁ C₂ hne
    rw [disjoint_left]
    intro x hx₁ hx₂
    obtain ⟨i₁, hi₁, hxi₁⟩ := mem_iUnion₂.1 hx₁
    obtain ⟨i₂, hi₂, hxi₂⟩ := mem_iUnion₂.1 hx₂
    have h12 : Rel i₁ i₂ := ⟨1, i₁, rfl, x, hxi₁, hxi₂⟩
    apply hne
    apply Subtype.ext
    rcases C₁.property with ⟨a₁, ha₁⟩
    rcases C₂.property with ⟨a₂, ha₂⟩
    rw [← ha₁] at hi₁ ⊢
    rw [← ha₂] at hi₂ ⊢
    ext j
    exact ⟨fun hj ↦ hTrans hi₂ (hTrans (hSymm h12) (hTrans (hSymm hi₁) hj)),
      fun hj ↦ hTrans hi₁ (hTrans h12 (hTrans (hSymm hi₂) hj))⟩
  have hPcov : (⋃ C : Classes, P C) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ x)
    exact mem_iUnion.2 ⟨⟨cls i, i, rfl⟩, mem_iUnion₂.2 ⟨i, hRefl i, hi⟩⟩
  have hPclopen : ∀ C : Classes, IsClopen (P C) := fun C ↦ by
    refine ⟨?_, hPo C⟩
    rw [← isOpen_compl_iff]
    have hEq : (P C)ᶜ = ⋃ (C' : Classes) (_ : C' ≠ C), P C' := by
      ext x
      simp only [mem_compl_iff, mem_iUnion]
      constructor
      · intro hx
        obtain ⟨C', hxC'⟩ := mem_iUnion.1 (hPcov.symm ▸ mem_univ x)
        exact ⟨C', fun h ↦ hx (h ▸ hxC'), hxC'⟩
      · rintro ⟨C', hne, hxC'⟩ hxC
        exact disjoint_left.1 (hPdisj hne) hxC' hxC
    rw [hEq]
    exact isOpen_iUnion fun C' ↦ isOpen_iUnion fun _ ↦ hPo C'
  refine paracompactSpace_of_clopen_lindelof_partition hPclopen hPdisj hPcov fun C ↦ ?_
  have hPeq : P C = ⋃ i : C.val, closure (U i.val) := by
    refine Subset.antisymm ?_ ?_
    · intro x hx
      obtain ⟨i, hiC, hxi⟩ := mem_iUnion₂.1 hx
      exact mem_iUnion.2 ⟨⟨i, hiC⟩, subset_closure hxi⟩
    · refine iUnion_subset fun i ↦ ?_
      exact closure_minimal (subset_biUnion_of_mem i.property) (hPclopen C).isClosed
  rw [hPeq]
  rcases C.property with ⟨a, ha⟩
  have : Countable C.val := (ha ▸ hcls_cnt a).to_subtype
  exact isLindelof_iUnion_isCompact fun i ↦ hUcomp i.val

/-- A locally finite family meets any compact set in only finitely many indices. -/
theorem locallyFinite_finite_inter_compact {X : Type u} [TopologicalSpace X] {ι : Type v}
    {V : ι → Set X} (hlf : LocallyFinite V) {K : Set X} (hK : IsCompact K) :
    {i : ι | (K ∩ V i).Nonempty}.Finite := by
  have hcov : ∀ x ∈ K, ∃ O : Set X, IsOpen O ∧ x ∈ O ∧ {i : ι | (V i ∩ O).Nonempty}.Finite := by
    intro x _
    obtain ⟨t, ht, hfin⟩ := hlf x
    obtain ⟨O, hOt, hOo, hxO⟩ := mem_nhds_iff.1 ht
    exact ⟨O, hOo, hxO, hfin.subset fun i ⟨y, hyi, hyO⟩ ↦ ⟨y, hyi, hOt hyO⟩⟩
  choose O hOo hxO hOfin using hcov
  obtain ⟨F, hFcov⟩ := hK.elim_finite_subcover (fun x : K ↦ O x.val x.property)
    (fun x ↦ hOo x.val x.property) (fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, hxO x hx⟩)
  refine (F.finite_toSet.biUnion fun x _ ↦ hOfin x.val x.property).subset ?_
  rintro i ⟨y, hyK, hyi⟩
  obtain ⟨x, hxF, hyx⟩ := mem_iUnion₂.1 (hFcov hyK)
  exact mem_iUnion₂.2 ⟨x, hxF, y, hyi, hyx⟩

/-- A regular space admitting a `σ`-locally-finite open cover by sets with compact closures is
paracompact (every such cover is automatically star-countable). -/
theorem paracompactSpace_of_sigmaLocallyFinite_compactClosure {X : Type u} [TopologicalSpace X]
    [RegularSpace X] {ι : ℕ → Type v} {U : (n : ℕ) → ι n → Set X}
    (hUo : ∀ n i, IsOpen (U n i))
    (hUcomp : ∀ n i, IsCompact (closure (U n i)))
    (hUlf : ∀ n, LocallyFinite (U n))
    (hUcov : (⋃ n, ⋃ i, U n i) = Set.univ) :
    ParacompactSpace X := by
  refine paracompactSpace_of_starCountable_compactClosure
    (ι := (n : ℕ) × ι n) (U := fun p ↦ U p.1 p.2)
    (fun p ↦ hUo p.1 p.2) (fun p ↦ hUcomp p.1 p.2) ?_ ?_
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ x)
    obtain ⟨i, hi⟩ := mem_iUnion.1 hn
    exact ⟨⟨n, i⟩, hi⟩
  · rintro ⟨n, i⟩
    have hsub : {q : (m : ℕ) × ι m | (U n i ∩ U q.1 q.2).Nonempty} ⊆
        ⋃ m : ℕ, (fun j : ι m ↦ (⟨m, j⟩ : (k : ℕ) × ι k)) ''
          {j : ι m | (closure (U n i) ∩ U m j).Nonempty} := by
      rintro ⟨m, j⟩ ⟨y, hy1, hy2⟩
      exact mem_iUnion.2 ⟨m, j, ⟨y, subset_closure hy1, hy2⟩, rfl⟩
    exact (countable_iUnion fun m ↦
      ((locallyFinite_finite_inter_compact (hUlf m) (hUcomp n i)).countable).image _).mono hsub

/-- A regular space admitting a `σ`-discrete open cover by sets with compact closures is
paracompact. -/
theorem paracompactSpace_of_sigmaDiscrete_compactClosure {X : Type u} [TopologicalSpace X]
    [RegularSpace X] {ι : ℕ → Type v} {U : (n : ℕ) → ι n → Set X}
    (hUo : ∀ n i, IsOpen (U n i))
    (hUcomp : ∀ n i, IsCompact (closure (U n i)))
    (hUdisc : ∀ n, ∀ x : X, ∃ O : Set X, IsOpen O ∧ x ∈ O ∧
      {i : ι n | (U n i ∩ O).Nonempty}.Subsingleton)
    (hUcov : (⋃ n, ⋃ i, U n i) = Set.univ) :
    ParacompactSpace X :=
  paracompactSpace_of_sigmaLocallyFinite_compactClosure hUo hUcomp
    (fun n x ↦ by
      obtain ⟨O, hOo, hxO, hsub⟩ := hUdisc n x
      exact ⟨O, hOo.mem_nhds hxO, hsub.finite⟩) hUcov

/-! ## Part 2: Tall's theorem (1974, ZFC) and its `MA(ℵ₁)` metalindelöf analogue -/

private theorem encard_subtype_preimage_le {α : Type v} {s : Set α} (t : Set α) :
    (Subtype.val ⁻¹' t : Set s).encard ≤ t.encard := by
  calc (Subtype.val ⁻¹' t : Set s).encard
      = (Subtype.val '' (Subtype.val ⁻¹' t : Set s)).encard :=
        (Subtype.val_injective.injOn.encard_image).symm
    _ ≤ t.encard := Set.encard_mono (image_preimage_subset _ _)

/-- Helper for Tall's theorem: in a ccc space, any open family of finite bounded order `≤ n`
consisting of nonempty open sets is countable. -/
private theorem countable_of_boundedOrder_open_ccc :
    ∀ n : ℕ, ∀ (X : Type u) [TopologicalSpace X],
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) →
      ∀ (ι : Type v) (U : ι → Set X),
      (∀ i, IsOpen (U i) ∧ (U i).Nonempty) →
      (∀ x : X, ({i : ι | x ∈ U i}).encard ≤ n) →
      Countable ι := by
  intro n
  induction n with
  | zero =>
    intro X _ _ ι U hU hord
    refine ⟨⟨fun _ ↦ 0, fun i _ _ ↦ ?_⟩⟩
    exfalso
    obtain ⟨x, hxi⟩ := (hU i).2
    have h0 := hord x
    have hpos : (1 : ℕ∞) ≤ ({k : ι | x ∈ U k}).encard :=
      Set.one_le_encard_iff_nonempty.2 ⟨i, hxi⟩
    exact (lt_of_lt_of_le (by decide : (0 : ℕ∞) < 1) hpos).not_ge h0
  | succ n ih =>
    intro X _ hccc ι U hU hord
    classical
    let Top : Set X := {x : X | ({i : ι | x ∈ U i}).encard = (n + 1 : ℕ)}
    let W (E : Finset ι) : Set X := ⋂ i ∈ E, U i
    have hWo : ∀ E : Finset ι, IsOpen (W E) := fun E ↦
      isOpen_biInter_finset fun i _ ↦ (hU i).1
    have hWtop : ∀ E : Finset ι, E.card = n + 1 → W E ⊆ Top := by
      intro E hEc x hx
      have hsub : (E : Set ι) ⊆ {i : ι | x ∈ U i} := fun i hi ↦ mem_iInter₂.1 hx i hi
      have hle1 : (n + 1 : ℕ∞) ≤ ({i : ι | x ∈ U i}).encard := by
        have := Set.encard_mono hsub
        rwa [Set.encard_coe_eq_coe_finsetCard, hEc] at this
      exact le_antisymm (hord x) hle1
    have hWdisj : ∀ E₁ E₂ : Finset ι, E₁.card = n + 1 → E₂.card = n + 1 → E₁ ≠ E₂ →
        Disjoint (W E₁) (W E₂) := by
      intro E₁ E₂ h1 h2 hne
      rw [disjoint_left]
      intro x hx₁ hx₂
      have hsub : ((E₁ ∪ E₂ : Finset ι) : Set ι) ⊆ {i : ι | x ∈ U i} := by
        intro i hi
        rcases Finset.mem_union.1 (Finset.mem_coe.1 hi) with h | h
        · exact mem_iInter₂.1 hx₁ i h
        · exact mem_iInter₂.1 hx₂ i h
      have hgt : n + 1 < (E₁ ∪ E₂).card := by
        by_contra hle
        push Not at hle
        have hEq1 : E₁ = E₁ ∪ E₂ :=
          Finset.eq_of_subset_of_card_le Finset.subset_union_left (by omega)
        have hEq2 : E₂ = E₁ ∪ E₂ :=
          Finset.eq_of_subset_of_card_le Finset.subset_union_right (by omega)
        exact hne (hEq1.trans hEq2.symm)
      have hcard := Set.encard_mono hsub
      rw [Set.encard_coe_eq_coe_finsetCard] at hcard
      have hle2 : ((E₁ ∪ E₂).card : ℕ∞) ≤ (n + 1 : ℕ) := hcard.trans (hord x)
      exact (Nat.cast_lt.2 hgt).not_ge hle2
    let GoodE : Set (Finset ι) := {E : Finset ι | E.card = n + 1 ∧ (W E).Nonempty}
    have hGoodE_cnt : GoodE.Countable := by
      have hWinj : InjOn W GoodE := by
        intro E₁ h₁ E₂ h₂ hEq
        by_contra hne
        obtain ⟨x, hx⟩ := h₁.2
        exact disjoint_left.1 (hWdisj E₁ E₂ h₁.1 h₂.1 hne) hx (hEq ▸ hx)
      have himg : (W '' GoodE).Countable := hccc (W '' GoodE)
        (by rintro _ ⟨E, hE, rfl⟩; exact ⟨hWo E, hE.2⟩)
        (by
          rintro _ ⟨E₁, h₁, rfl⟩ _ ⟨E₂, h₂, rfl⟩ hne
          exact hWdisj E₁ E₂ h₁.1 h₂.1 fun h ↦ hne (congrArg W h))
      exact countable_of_injective_of_countable_image hWinj himg
    let I₁ : Set ι := ⋃ E ∈ GoodE, (E : Set ι)
    have hI₁_cnt : I₁.Countable := hGoodE_cnt.biUnion fun E _ ↦ E.countable_toSet
    have hTop_eq : Top = ⋃ E ∈ GoodE, W E := by
      ext x
      constructor
      · intro hx
        have hfin : ({i : ι | x ∈ U i}).Finite :=
          Set.finite_of_encard_eq_coe hx
        let E : Finset ι := hfin.toFinset
        have hEc : E.card = n + 1 := by
          have h1 : (E.card : ℕ∞) = (n + 1 : ℕ) := by
            rw [← Set.encard_coe_eq_coe_finsetCard, hfin.coe_toFinset]
            exact hx
          exact Nat.cast_injective h1
        have hxW : x ∈ W E := mem_iInter₂.2 fun i hi ↦ hfin.mem_toFinset.1 hi
        exact mem_iUnion₂.2 ⟨E, ⟨hEc, ⟨x, hxW⟩⟩, hxW⟩
      · intro hx
        obtain ⟨E, hE, hxW⟩ := mem_iUnion₂.1 hx
        exact hWtop E hE.1 hxW
    have hTopo : IsOpen Top := hTop_eq ▸ isOpen_biUnion fun E _ ↦ hWo E
    let O : Set X := (closure Top)ᶜ
    have hOo : IsOpen O := isClosed_closure.isOpen_compl
    have hOccc : ∀ S : Set (Set O), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable := by
      intro S hSo hSdisj
      let f : Set O → Set X := fun s ↦ Subtype.val '' s
      have hfinj : InjOn f S := fun s₁ _ s₂ _ hEq ↦ Set.image_injective.2 Subtype.val_injective hEq
      have hcnt : (f '' S).Countable := hccc (f '' S)
        (by
          rintro _ ⟨s, hs, rfl⟩
          exact ⟨hOo.isOpenMap_subtypeVal _ (hSo s hs).1, (hSo s hs).2.image _⟩)
        (by
          rintro _ ⟨s₁, h₁, rfl⟩ _ ⟨s₂, h₂, rfl⟩ hne
          exact (hSdisj h₁ h₂ (fun h ↦ hne (congrArg f h))).image Subtype.val_injective.injOn
            (subset_univ _) (subset_univ _))
      exact countable_of_injective_of_countable_image hfinj hcnt
    let I₂ : Set ι := {i : ι | (U i ∩ O).Nonempty}
    have hI₂_cnt : I₂.Countable := by
      have : Countable I₂ := ih O hOccc I₂ (fun i ↦ Subtype.val ⁻¹' U i.val)
        (fun i ↦ ⟨(hU i.val).1.preimage continuous_subtypeVal, by
          obtain ⟨x, hxU, hxO⟩ := i.property
          exact ⟨⟨x, hxO⟩, hxU⟩⟩)
        (fun ⟨x, hxO⟩ ↦ by
          have hxnotTop : x ∉ Top := fun h ↦ hxO (subset_closure h)
          have hlt : ({i : ι | x ∈ U i}).encard < (n + 1 : ℕ) :=
            lt_of_le_of_ne (hord x) hxnotTop
          have hle_n : ({i : ι | x ∈ U i}).encard ≤ n := by
            have hfin : ({i : ι | x ∈ U i}).Finite :=
              Set.finite_of_encard_le_coe (hord x)
            have h1 : (hfin.toFinset.card : ℕ∞) < (n + 1 : ℕ) := by
              rwa [← Set.encard_coe_eq_coe_finsetCard, hfin.coe_toFinset]
            have h2 : hfin.toFinset.card ≤ n := Nat.lt_succ_iff.1 (Nat.cast_lt.1 h1)
            rw [← hfin.coe_toFinset, Set.encard_coe_eq_coe_finsetCard]
            exact Nat.cast_le.2 h2
          have hsub : {i : I₂ | (⟨x, hxO⟩ : O) ∈ Subtype.val ⁻¹' U i.val} ⊆
              Subtype.val ⁻¹' {i : ι | x ∈ U i} := fun _ h ↦ h
          calc ({i : I₂ | (⟨x, hxO⟩ : O) ∈ Subtype.val ⁻¹' U i.val}).encard
              ≤ (Subtype.val ⁻¹' {i : ι | x ∈ U i} : Set I₂).encard := Set.encard_mono hsub
            _ ≤ ({i : ι | x ∈ U i}).encard := encard_subtype_preimage_le _
            _ ≤ n := hle_n)
      exact countable_coe_iff.1 this
    have hcov_ι : (Set.univ : Set ι) ⊆ I₁ ∪ I₂ := by
      intro i _
      by_cases hO : (U i ∩ O).Nonempty
      · exact Or.inr hO
      · left
        have hsub_cl : U i ⊆ closure Top := fun x hx ↦ by
          by_contra hxO
          exact hO ⟨x, hx, hxO⟩
        obtain ⟨x, hxUi⟩ := (hU i).2
        obtain ⟨y, hyUi, hyTop⟩ := mem_closure_iff.1 (hsub_cl hxUi) (U i) (hU i).1 hxUi
        obtain ⟨E, hE, hyW⟩ := mem_iUnion₂.1 (hTop_eq ▸ hyTop)
        have hiE : i ∈ E := by
          by_contra hiE
          have hsub : ((insert i E : Finset ι) : Set ι) ⊆ {k : ι | y ∈ U k} := by
            intro k hk
            rcases Finset.mem_insert.1 (Finset.mem_coe.1 hk) with rfl | hkE
            · exact hyUi
            · exact mem_iInter₂.1 hyW k hkE
          have hle := (Set.encard_mono hsub).trans (hord y)
          rw [Set.encard_coe_eq_coe_finsetCard, Finset.card_insert_of_notMem hiE, hE.1] at hle
          have hlt : (n + 1 : ℕ) < n + 1 + 1 := Nat.lt_succ_self _
          exact (Nat.cast_lt.2 hlt).not_ge hle
        exact mem_iUnion₂.2 ⟨E, hE, hiE⟩
    exact countable_univ_iff.1 ((hI₁_cnt.union hI₂_cnt).mono hcov_ι)

/-- **Tall's theorem (1974, Proposition 8.3, ZFC)**: in any ccc Baire space, every point-finite
family of nonempty open sets is countable. -/
theorem countable_of_pointFinite_open_ccc_baire {X : Type u} [TopologicalSpace X] [BaireSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    {ι : Type v} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i) ∧ (U i).Nonempty)
    (hpf : ∀ x : X, {i : ι | x ∈ U i}.Finite) :
    Countable ι := by
  classical
  let F (n : ℕ) : Set X := {x : X | ({i : ι | x ∈ U i}).encard ≤ n}
  have hFc : ∀ n, IsClosed (F n) := fun n ↦ by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hx
    have hgt : (n : ℕ∞) < ({i : ι | x ∈ U i}).encard := lt_of_not_ge hx
    have hfin := hpf x
    have hcard : n + 1 ≤ hfin.toFinset.card := by
      rw [← hfin.coe_toFinset, Set.encard_coe_eq_coe_finsetCard] at hgt
      exact Nat.succ_le_of_lt (Nat.cast_lt.1 hgt)
    obtain ⟨E, hEs, hEc⟩ := Finset.exists_subset_card_eq hcard
    have hEo : IsOpen (⋂ i ∈ E, U i) := isOpen_biInter_finset fun i _ ↦ (hUo i).1
    have hxE : x ∈ ⋂ i ∈ E, U i := mem_iInter₂.2 fun i hi ↦ hfin.mem_toFinset.1 (hEs hi)
    refine Filter.mem_of_superset (hEo.mem_nhds hxE) fun y hy ↦ ?_
    have hsub : (E : Set ι) ⊆ {i : ι | y ∈ U i} := fun i hi ↦ mem_iInter₂.1 hy i hi
    have hle : (n + 1 : ℕ∞) ≤ ({i : ι | y ∈ U i}).encard := by
      have := Set.encard_mono hsub
      rwa [Set.encard_coe_eq_coe_finsetCard, hEc] at this
    exact fun hyF ↦ (Nat.cast_lt.2 (Nat.lt_succ_self n)).not_ge (hle.trans hyF)
  have hFcov : (⋃ n : ℕ, F n) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    have hfin := hpf x
    refine mem_iUnion.2 ⟨hfin.toFinset.card, ?_⟩
    change ({i : ι | x ∈ U i}).encard ≤ (hfin.toFinset.card : ℕ∞)
    have hEq : ({i : ι | x ∈ U i}).encard = (hfin.toFinset.card : ℕ∞) := by
      rw [← Set.encard_coe_eq_coe_finsetCard, hfin.coe_toFinset]
    exact hEq.le
  let W : Set X := ⋃ n : ℕ, interior (F n)
  have hWdense : Dense W := by
    rw [dense_iff_inter_open]
    intro V hVo hVne
    by_contra hdisj
    have hsub : V ⊆ ⋃ n : ℕ, frontier (F n) := fun x hxV ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.1 (hFcov.symm ▸ mem_univ x)
      refine mem_iUnion.2 ⟨n, (hFc n).closure_eq.symm ▸ hn, fun hxint ↦ ?_⟩
      exact hdisj ⟨x, hxV, mem_iUnion.2 ⟨n, hxint⟩⟩
    have hnd : ∀ n, Dense (F n \ interior (F n))ᶜ := fun n ↦ by
      rw [dense_iff_inter_open]
      intro G hGo hGne
      by_contra hGdisj
      have hGsub : G ⊆ F n \ interior (F n) := fun x hxG ↦ by
        by_contra hnot
        exact hGdisj ⟨x, hxG, hnot⟩
      obtain ⟨x, hxG⟩ := hGne
      have hxint : x ∈ interior (F n) :=
        interior_maximal (hGsub.trans sdiff_subset) hGo hxG
      exact (hGsub hxG).2 hxint
    have hdense_inter : Dense (⋂ n : ℕ, (F n \ interior (F n))ᶜ) :=
      dense_iInter_of_isOpen (fun n ↦ ((hFc n).sdiff isOpen_interior).isOpen_compl) hnd
    obtain ⟨x, hxV, hx1⟩ := (dense_iff_inter_open.1 hdense_inter) V hVo hVne
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hsub hxV)
    have hmem : x ∈ F n \ interior (F n) := ⟨(hFc n).closure_eq ▸ hn.1, hn.2⟩
    exact (mem_iInter.1 hx1 n) hmem
  let I (n : ℕ) : Set ι := {i : ι | (U i ∩ interior (F n)).Nonempty}
  have hI_cnt : ∀ n, (I n).Countable := fun n ↦ by
    let O : Set X := interior (F n)
    have hOo : IsOpen O := isOpen_interior
    have hOccc : ∀ S : Set (Set O), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable := by
      intro S hSo hSdisj
      let f : Set O → Set X := fun s ↦ Subtype.val '' s
      have hfinj : InjOn f S := fun s₁ _ s₂ _ hEq ↦ Set.image_injective.2 Subtype.val_injective hEq
      have hcnt : (f '' S).Countable := hccc (f '' S)
        (by
          rintro _ ⟨s, hs, rfl⟩
          exact ⟨hOo.isOpenMap_subtypeVal _ (hSo s hs).1, (hSo s hs).2.image _⟩)
        (by
          rintro _ ⟨s₁, h₁, rfl⟩ _ ⟨s₂, h₂, rfl⟩ hne
          exact (hSdisj h₁ h₂ (fun h ↦ hne (congrArg f h))).image Subtype.val_injective.injOn
            (subset_univ _) (subset_univ _))
      exact countable_of_injective_of_countable_image hfinj hcnt
    have : Countable (I n) := countable_of_boundedOrder_open_ccc n O hOccc (I n)
      (fun i ↦ Subtype.val ⁻¹' U i.val)
      (fun i ↦ ⟨(hUo i.val).1.preimage continuous_subtypeVal, by
        obtain ⟨x, hxU, hxO⟩ := i.property
        exact ⟨⟨x, hxO⟩, hxU⟩⟩)
      (fun ⟨x, hxO⟩ ↦ by
        have hxFn : ({i : ι | x ∈ U i}).encard ≤ n := interior_subset hxO
        have hsub : {i : I n | (⟨x, hxO⟩ : O) ∈ Subtype.val ⁻¹' U i.val} ⊆
            Subtype.val ⁻¹' {i : ι | x ∈ U i} := fun _ h ↦ h
        exact (Set.encard_mono hsub).trans ((encard_subtype_preimage_le _).trans hxFn))
    exact countable_coe_iff.1 this
  have hcov : (Set.univ : Set ι) ⊆ ⋃ n : ℕ, I n := fun i _ ↦ by
    obtain ⟨x, hxUi, hxW⟩ := hWdense.inter_open_nonempty (U i) (hUo i).1 (hUo i).2
    obtain ⟨n, hn⟩ := mem_iUnion.1 hxW
    exact mem_iUnion.2 ⟨n, x, hxUi, hn⟩
  exact countable_univ_iff.1 ((countable_iUnion hI_cnt).mono hcov)

/-- **Tall's theorem (1974, Corollary 8.4, ZFC)**: every locally compact, Hausdorff, locally ccc
space admitting a point-finite open cover by ccc sets with compact closures (in particular, every
locally compact, Hausdorff, locally ccc, metacompact space) is paracompact. -/
theorem locallyCompact_t2_locallyCCC_metacompact_paracompact {X : Type u} [TopologicalSpace X]
    [LocallyCompactSpace X] [T2Space X]
    (hlocCCC : ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
      ∀ S : Set (Set V), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
    (hmeta : ∀ (𝒰 : Set (Set X)), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = Set.univ →
      ∃ (ι : Type u) (V : ι → Set X),
        (∀ i, IsOpen (V i)) ∧ (∀ i, ∃ U ∈ 𝒰, V i ⊆ U) ∧
        (∀ x : X, {i : ι | x ∈ V i}.Finite) ∧ (⋃ i, V i) = Set.univ) :
    ParacompactSpace X := by
  classical
  let 𝒰 : Set (Set X) :=
    {U : Set X | IsOpen U ∧ IsCompact (closure U) ∧
      ∀ S : Set (Set U), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable}
  have h𝒰cov : ⋃₀ 𝒰 = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨V, hVo, hxV, hVccc⟩ := hlocCCC x
    obtain ⟨K, hKcomp, hKnhd⟩ := exists_compact_mem_nhds x
    obtain ⟨W, hWK, hWo, hxW⟩ := mem_nhds_iff.1 hKnhd
    let U : Set X := V ∩ W
    have hUo : IsOpen U := hVo.inter hWo
    have hUcomp : IsCompact (closure U) :=
      hKcomp.of_isClosed_subset isClosed_closure
        (closure_minimal (inter_subset_right.trans hWK) hKcomp.isClosed)
    have hUccc : ∀ S : Set (Set U), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable := by
      intro S hSo hSdisj
      let incl : U → V := Set.inclusion inter_subset_left
      have hincl_open : IsOpenMap incl := by
        intro s hs
        have h1 : IsOpen (Subtype.val '' s) := hUo.isOpenMap_subtypeVal _ hs
        rw [isOpen_induced_iff]
        refine ⟨Subtype.val '' s, h1, ?_⟩
        ext ⟨y, hyV⟩
        simp only [mem_preimage, mem_image, incl]
        constructor
        · rintro ⟨⟨z, hzU⟩, hzS, hzy⟩
          have hEq : z = y := hzy
          subst hEq
          exact ⟨⟨z, hzU⟩, hzS, rfl⟩
        · rintro ⟨⟨z, hzU⟩, hzS, hzy⟩
          have hEq : z = y := congrArg Subtype.val hzy
          subst hEq
          exact ⟨⟨z, hzU⟩, hzS, rfl⟩
      let f : Set U → Set V := fun s ↦ incl '' s
      have hfinj : InjOn f S := fun _ _ _ _ hEq ↦
        Set.image_injective.2 (Set.inclusion_injective _) hEq
      have hcnt : (f '' S).Countable := hVccc (f '' S)
        (by rintro _ ⟨s, hs, rfl⟩; exact ⟨hincl_open _ (hSo s hs).1, (hSo s hs).2.image _⟩)
        (by
          rintro _ ⟨s₁, h₁, rfl⟩ _ ⟨s₂, h₂, rfl⟩ hne
          exact (hSdisj h₁ h₂ (fun h ↦ hne (congrArg f h))).image
            (Set.inclusion_injective _).injOn (subset_univ _) (subset_univ _))
      exact countable_of_injective_of_countable_image hfinj hcnt
    exact mem_sUnion.2 ⟨U, ⟨hUo, hUcomp, hUccc⟩, hxV, hxW⟩
  obtain ⟨ι, V, hVo, hVref, hVpf, hVcov⟩ := hmeta 𝒰 (fun _ h ↦ h.1) h𝒰cov
  have hVcomp : ∀ i, IsCompact (closure (V i)) := fun i ↦ by
    obtain ⟨U, hU𝒰, hVU⟩ := hVref i
    exact hU𝒰.2.1.of_isClosed_subset isClosed_closure (closure_mono hVU)
  refine paracompactSpace_of_starCountable_compactClosure hVo hVcomp hVcov fun i ↦ ?_
  obtain ⟨U, hU𝒰, hViU⟩ := hVref i
  have : LocallyCompactSpace U := hU𝒰.1.locallyCompactSpace
  have : BaireSpace U := inferInstance
  let J : Set ι := {j : ι | (U ∩ V j).Nonempty}
  have hJcnt : J.Countable := by
    have : Countable J := countable_of_pointFinite_open_ccc_baire hU𝒰.2.2
      (U := fun j : J ↦ (Subtype.val ⁻¹' V j.val : Set U))
      (fun j ↦ ⟨(hVo j.val).preimage continuous_subtypeVal, by
        obtain ⟨x, hxU, hxVj⟩ := j.property
        exact ⟨⟨x, hxU⟩, hxVj⟩⟩)
      (fun ⟨x, _⟩ ↦ (hVpf x).preimage Subtype.val_injective.injOn)
    exact countable_coe_iff.1 this
  exact hJcnt.mono fun j hj ↦ by
    obtain ⟨x, hxi, hxj⟩ := hj
    exact ⟨x, hViU hxi, hxj⟩

section CaliberOmegaOne

private lemma mk_omegaOne_gk : #OmegaOne = Cardinal.aleph.{0} 1 := by
  change #(ω₁ : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- Universe-polymorphic `Type 0` forcing poset for caliber `ω₁` of a family `W : OmegaOne → Set X`
inside a fixed base open set `W α₀`. -/
private structure CaliberCond {X : Type u} (W : OmegaOne → Set X) (α₀ : OmegaOne) where
  S : Finset OmegaOne
  hne : (W α₀ ∩ ⋂ α ∈ S, W α).Nonempty

private instance instPreorderCaliberCond {X : Type u} (W : OmegaOne → Set X) (α₀ : OmegaOne) :
    Preorder (CaliberCond W α₀) where
  le p q := p.S ⊆ q.S
  le_refl _ := subset_rfl
  le_trans _ _ _ h1 h2 := h1.trans h2

/-- Under `MA(ℵ₁)`, every ccc space in any universe `Type u` has caliber `ω₁`. -/
theorem maAlephOne_ccc_caliber_omegaOne_univ {X : Type u} [TopologicalSpace X]
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph.{0} 1))
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    {W : OmegaOne → Set X} (hWo : ∀ α, IsOpen (W α)) (hWne : ∀ α, (W α).Nonempty) :
    ∃ I : Set OmegaOne, ¬I.Countable ∧
      ∀ F : Finset OmegaOne, (F : Set OmegaOne) ⊆ I → (⋂ α ∈ F, W α).Nonempty := by
  classical
  let ℱ : Set (Set X) :=
    {V : Set X | IsOpen V ∧ V.Nonempty ∧ {α : OmegaOne | (V ∩ W α).Nonempty}.Countable}
  obtain ⟨M, ⟨hMF, hMdisj⟩, hMmax⟩ :=
    zorn_subset {M : Set (Set X) | M ⊆ ℱ ∧ M.PairwiseDisjoint id} fun c hc hch ↦ by
      refine ⟨⋃₀ c, ⟨sUnion_subset fun M hMc ↦ (hc hMc).1, ?_⟩,
        fun M hMc ↦ subset_sUnion_of_mem hMc⟩
      intro U₁ hU₁ U₂ hU₂ hne
      rcases mem_sUnion.1 hU₁ with ⟨M₁, hM₁, h₁⟩
      rcases mem_sUnion.1 hU₂ with ⟨M₂, hM₂, h₂⟩
      rcases hch.total hM₁ hM₂ with h | h
      · exact (hc hM₂).2 (h h₁) h₂ hne
      · exact (hc hM₁).2 h₁ (h h₂) hne
  have hMc : M.Countable := hccc M (fun V hV ↦ ⟨(hMF hV).1, (hMF hV).2.1⟩) hMdisj
  let Bad : Set OmegaOne := ⋃ V ∈ M, {α : OmegaOne | (V ∩ W α).Nonempty}
  have hBadc : Bad.Countable := hMc.biUnion fun V hV ↦ (hMF hV).2.2
  have hex₀ : ∃ α₀ : OmegaOne, α₀ ∉ Bad := by
    by_contra h
    push Not at h
    have hω1 : (Set.univ : Set OmegaOne).Countable := hBadc.mono fun α _ ↦ h α
    have hcard : #OmegaOne ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 hω1)
    rw [mk_omegaOne_gk] at hcard
    exact Cardinal.aleph0_lt_aleph_one.not_ge hcard
  obtain ⟨α₀, hα₀⟩ := hex₀
  have hgood : ∀ V ⊆ W α₀, IsOpen V → V.Nonempty →
      ¬{α : OmegaOne | (V ∩ W α).Nonempty}.Countable := by
    intro V hVsub hVo hVne hVcnt
    have hdisj : ∀ U ∈ M, Disjoint V U := fun U hUM ↦ disjoint_left.2 fun x hxV hxU ↦
      hα₀ (mem_iUnion₂.2 ⟨U, hUM, x, hxU, hVsub hxV⟩)
    have hM' : insert V M ⊆ ℱ ∧ (insert V M).PairwiseDisjoint id :=
      ⟨insert_subset ⟨hVo, hVne, hVcnt⟩ hMF,
        pairwiseDisjoint_insert.2 ⟨hMdisj, fun U hUM _ ↦ hdisj U hUM⟩⟩
    have hVM : V ∈ M := (hMmax hM' (subset_insert V M)) (mem_insert V M)
    exact hVne.ne_empty (disjoint_self.1 (hdisj V hVM))
  have : Nonempty (CaliberCond W α₀) := ⟨⟨∅, by simpa using hWne α₀⟩⟩
  have hPccc : SetTheory.CCC (CaliberCond W α₀) := by
    intro A hA
    let val : CaliberCond W α₀ → Set X := fun p ↦ W α₀ ∩ ⋂ α ∈ p.S, W α
    have hvalo : ∀ p, IsOpen (val p) := fun p ↦
      (hWo α₀).inter (isOpen_biInter_finset fun α _ ↦ hWo α)
    have hdisj : ∀ p ∈ A, ∀ q ∈ A, p ≠ q → Disjoint (val p) (val q) := by
      intro p hp q hq hpq
      rw [disjoint_left]
      intro x hxp hxq
      have hne : (W α₀ ∩ ⋂ α ∈ p.S ∪ q.S, W α).Nonempty := by
        refine ⟨x, hxp.1, mem_iInter₂.2 fun α hα ↦ ?_⟩
        rcases Finset.mem_union.1 hα with h | h
        · exact mem_iInter₂.1 hxp.2 α h
        · exact mem_iInter₂.1 hxq.2 α h
      exact hA p hp q hq hpq ⟨⟨p.S ∪ q.S, hne⟩, Finset.subset_union_left, Finset.subset_union_right⟩
    have hvinj : InjOn val A := by
      intro p hp q hq hEq
      by_contra hne
      obtain ⟨x, hx⟩ := p.hne
      exact disjoint_left.1 (hdisj p hp q hq hne) hx (hEq ▸ hx)
    have himg : (val '' A).Countable := hccc (val '' A)
      (by rintro _ ⟨p, _, rfl⟩; exact ⟨hvalo p, p.hne⟩)
      (by
        rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hne
        exact hdisj p hp q hq fun h ↦ hne (congrArg val h))
    exact countable_of_injective_of_countable_image hvinj himg
  let D (γ : OmegaOne) : Set (CaliberCond W α₀) := {p | ∃ α : OmegaOne, γ < α ∧ α ∈ p.S}
  have hD : ∀ d ∈ range D, IsUpperSet d ∧ IsCofinal d := by
    rintro _ ⟨γ, rfl⟩
    refine ⟨fun _ _ hpq ⟨α, hγα, hα⟩ ↦ ⟨α, hγα, hpq hα⟩, fun p ↦ ?_⟩
    let V : Set X := W α₀ ∩ ⋂ α ∈ p.S, W α
    have hVo : IsOpen V := (hWo α₀).inter (isOpen_biInter_finset fun α _ ↦ hWo α)
    have hnc : ¬{α : OmegaOne | (V ∩ W α).Nonempty}.Countable :=
      hgood V inter_subset_left hVo p.hne
    have hex : ∃ α : OmegaOne, γ < α ∧ (V ∩ W α).Nonempty := by
      by_contra h
      push Not at h
      have hIic : (Iic γ : Set OmegaOne).Countable := by
        have hEq : (Iic γ : Set OmegaOne) = insert γ (Iio γ) := by ext β; simp [le_iff_eq_or_lt]
        rw [hEq]
        exact (OmegaOne.countable_Iio γ).insert γ
      refine hnc (hIic.mono fun α hα ↦ ?_)
      by_contra hgt
      exact hα.ne_empty (h α (lt_of_not_ge hgt))
    obtain ⟨α, hγα, x, hxV, hxW⟩ := hex
    have hne' : (W α₀ ∩ ⋂ β ∈ insert α p.S, W β).Nonempty := by
      refine ⟨x, hxV.1, mem_iInter₂.2 fun β hβ ↦ ?_⟩
      rcases Finset.mem_insert.1 hβ with rfl | hβp
      · exact hxW
      · exact mem_iInter₂.1 hxV.2 β hβp
    exact ⟨⟨insert α p.S, hne'⟩, ⟨α, hγα, Finset.mem_insert_self _ _⟩, Finset.subset_insert _ _⟩
  have hDcard : #(range D) ≤ Cardinal.aleph.{0} 1 :=
    Cardinal.mk_range_le.trans (le_of_eq TodorcevicStrongSSpace.cardinality)
  obtain ⟨G, ⟨⟨p₀, hp₀G⟩, hGdir, _⟩, hGmeet⟩ := hMA (CaliberCond W α₀) hPccc (range D) hD hDcard
  let I : Set OmegaOne := {α : OmegaOne | ∃ p ∈ G, α ∈ p.S}
  refine ⟨I, ?_, ?_⟩
  · intro hIc
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hIc
    obtain ⟨p, hpG, α, hγα, hαp⟩ := hGmeet (D γ) ⟨γ, rfl⟩
    exact not_lt_of_ge (hγ ⟨p, hpG, hαp⟩) hγα
  · intro F hFI
    have hpick : ∀ α : F, ∃ p : CaliberCond W α₀, p ∈ G ∧ α.val ∈ p.S := fun α ↦ hFI α.property
    choose q hqG hqS using hpick
    have hfin : ∃ p ∈ G, ∀ α : F, (q α).S ⊆ p.S := by
      have hGfin : ∀ t : Finset F, ∃ p ∈ G, ∀ α ∈ t, (q α).S ⊆ p.S := by
        intro t
        induction t using Finset.induction_on with
        | empty => exact ⟨p₀, hp₀G, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
        | insert a s _ ih =>
          obtain ⟨p₁, hp₁G, hp₁⟩ := ih
          obtain ⟨p₂, hp₂G, h1, h2⟩ := hGdir p₁ hp₁G (q a) (hqG a)
          refine ⟨p₂, hp₂G, fun α hα ↦ ?_⟩
          rcases Finset.mem_insert.1 hα with rfl | hαs
          · exact h2
          · exact (hp₁ α hαs).trans h1
      obtain ⟨p, hpG, hp⟩ := hGfin Finset.univ
      exact ⟨p, hpG, fun α ↦ hp α (Finset.mem_univ α)⟩
    obtain ⟨p, _, hp⟩ := hfin
    obtain ⟨x, _, hxS⟩ := p.hne
    exact ⟨x, mem_iInter₂.2 fun α hαF ↦ mem_iInter₂.1 hxS α (hp ⟨α, hαF⟩ (hqS ⟨α, hαF⟩))⟩

end CaliberOmegaOne

/-- Under `MA(ℵ₁)`, in any locally compact Hausdorff ccc space, every point-countable family of
nonempty open sets is countable. -/
theorem maAlephOne_countable_of_pointCountable_open_locallyCompact_t2_ccc
    {X : Type u} [TopologicalSpace X] [LocallyCompactSpace X] [T2Space X]
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph.{0} 1))
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    {ι : Type v} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i) ∧ (U i).Nonempty)
    (hpc : ∀ x : X, {i : ι | x ∈ U i}.Countable) :
    Countable ι := by
  classical
  by_contra hnc
  have hgt : (ℵ₀ : Cardinal.{v}) < #ι := by
    rwa [Cardinal.aleph0_lt_mk_iff, not_countable_iff.symm]
  have hle : Cardinal.lift.{v, 0} #OmegaOne ≤ Cardinal.lift.{0, v} #ι := by
    rw [mk_omegaOne_gk, Cardinal.lift_uzero, Cardinal.lift_aleph, Ordinal.lift_one]
    have hsucc : Order.succ (ℵ₀ : Cardinal.{v}) ≤ #ι := Order.succ_le_of_lt hgt
    rwa [Cardinal.succ_aleph0] at hsucc
  obtain ⟨⟨emb, hemb⟩⟩ := Cardinal.lift_mk_le'.1 hle
  have hshrink : ∀ α : OmegaOne, ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧
      IsCompact (closure W) ∧ closure W ⊆ U (emb α) := by
    intro α
    obtain ⟨x, hxU⟩ := (hUo (emb α)).2
    obtain ⟨K, hKcomp, hKnhd⟩ := exists_compact_mem_nhds x
    obtain ⟨L, hLnhd, hLc, hLU⟩ :=
      exists_mem_nhds_isClosed_subset (Filter.inter_mem ((hUo (emb α)).1.mem_nhds hxU) hKnhd)
    obtain ⟨W, hWL, hWo, hxW⟩ := mem_nhds_iff.1 hLnhd
    have hWcl : closure W ⊆ U (emb α) ∩ K := (closure_minimal hWL hLc).trans hLU
    exact ⟨W, hWo, ⟨x, hxW⟩,
      hKcomp.of_isClosed_subset isClosed_closure (hWcl.trans inter_subset_right),
      hWcl.trans inter_subset_left⟩
  choose W hWo hWne hWcomp hWsub using hshrink
  obtain ⟨I, hInc, hIfip⟩ := maAlephOne_ccc_caliber_omegaOne_univ hMA hccc hWo hWne
  have hIne : I.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    exact hInc (hemp ▸ countable_empty)
  obtain ⟨α₀, hα₀I⟩ := hIne
  have hne : (closure (W α₀) ∩ ⋂ α : ULift.{u} I, closure (W α.down.val)).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    have hdisj : Disjoint (closure (W α₀)) (⋂ α : ULift.{u} I, closure (W α.down.val)) :=
      disjoint_iff_inter_eq_empty.2 hemp
    obtain ⟨t, ht⟩ := isCompact_iff_finite_subfamily_closed.1 (hWcomp α₀)
      (fun α : ULift.{u} I ↦ closure (W α.down.val)) (fun _ ↦ isClosed_closure) hdisj
    let F : Finset OmegaOne := insert α₀ (t.image fun α ↦ α.down.val)
    have hFI : (F : Set OmegaOne) ⊆ I := by
      intro α hα
      rcases Finset.mem_insert.1 (Finset.mem_coe.1 hα) with rfl | hαt
      · exact hα₀I
      · rcases Finset.mem_image.1 hαt with ⟨β, _, rfl⟩
        exact β.down.property
    obtain ⟨x, hx⟩ := hIfip F hFI
    have hx₀ : x ∈ closure (W α₀) :=
      subset_closure (mem_iInter₂.1 hx α₀ (Finset.mem_insert_self _ _))
    have hxt : x ∈ ⋂ α ∈ t, closure (W α.down.val) := mem_iInter₂.2 fun α hαt ↦
      subset_closure (mem_iInter₂.1 hx α.down.val
        (Finset.mem_insert_of_mem (Finset.mem_image_of_mem (fun β : ULift.{u} I ↦ β.down.val) hαt)))
    exact disjoint_left.1 ht hx₀ hxt
  obtain ⟨x, _, hxI⟩ := hne
  have hsub : emb '' I ⊆ {i : ι | x ∈ U i} := by
    rintro _ ⟨α, hαI, rfl⟩
    exact hWsub α (mem_iInter.1 hxI (ULift.up ⟨α, hαI⟩))
  exact hInc (countable_of_injective_of_countable_image hemb.injOn ((hpc x).mono hsub))

/-- Under `MA(ℵ₁)`, every locally compact, Hausdorff, locally ccc, metalindelöf space is
paracompact. -/
theorem maAlephOne_locallyCompact_t2_locallyCCC_metalindelof_paracompact
    {X : Type u} [TopologicalSpace X] [LocallyCompactSpace X] [T2Space X]
    (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph.{0} 1))
    (hlocCCC : ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
      ∀ S : Set (Set V), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
    (hml : ∀ (𝒰 : Set (Set X)), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = Set.univ →
      ∃ (ι : Type u) (V : ι → Set X),
        (∀ i, IsOpen (V i)) ∧ (∀ i, ∃ U ∈ 𝒰, V i ⊆ U) ∧
        (∀ x : X, {i : ι | x ∈ V i}.Countable) ∧ (⋃ i, V i) = Set.univ) :
    ParacompactSpace X := by
  classical
  let 𝒰 : Set (Set X) :=
    {U : Set X | IsOpen U ∧ IsCompact (closure U) ∧
      ∀ S : Set (Set U), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable}
  have h𝒰cov : ⋃₀ 𝒰 = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨V, hVo, hxV, hVccc⟩ := hlocCCC x
    obtain ⟨K, hKcomp, hKnhd⟩ := exists_compact_mem_nhds x
    obtain ⟨W, hWK, hWo, hxW⟩ := mem_nhds_iff.1 hKnhd
    let U : Set X := V ∩ W
    have hUo : IsOpen U := hVo.inter hWo
    have hUcomp : IsCompact (closure U) :=
      hKcomp.of_isClosed_subset isClosed_closure
        (closure_minimal (inter_subset_right.trans hWK) hKcomp.isClosed)
    have hUccc : ∀ S : Set (Set U), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable := by
      intro S hSo hSdisj
      let incl : U → V := Set.inclusion inter_subset_left
      have hincl_open : IsOpenMap incl := by
        intro s hs
        have h1 : IsOpen (Subtype.val '' s) := hUo.isOpenMap_subtypeVal _ hs
        rw [isOpen_induced_iff]
        refine ⟨Subtype.val '' s, h1, ?_⟩
        ext ⟨y, hyV⟩
        simp only [mem_preimage, mem_image, incl]
        constructor
        · rintro ⟨⟨z, hzU⟩, hzS, hzy⟩
          have hEq : z = y := hzy
          subst hEq
          exact ⟨⟨z, hzU⟩, hzS, rfl⟩
        · rintro ⟨⟨z, hzU⟩, hzS, hzy⟩
          have hEq : z = y := congrArg Subtype.val hzy
          subst hEq
          exact ⟨⟨z, hzU⟩, hzS, rfl⟩
      let f : Set U → Set V := fun s ↦ incl '' s
      have hfinj : InjOn f S := fun _ _ _ _ hEq ↦
        Set.image_injective.2 (Set.inclusion_injective _) hEq
      have hcnt : (f '' S).Countable := hVccc (f '' S)
        (by rintro _ ⟨s, hs, rfl⟩; exact ⟨hincl_open _ (hSo s hs).1, (hSo s hs).2.image _⟩)
        (by
          rintro _ ⟨s₁, h₁, rfl⟩ _ ⟨s₂, h₂, rfl⟩ hne
          exact (hSdisj h₁ h₂ (fun h ↦ hne (congrArg f h))).image
            (Set.inclusion_injective _).injOn (subset_univ _) (subset_univ _))
      exact countable_of_injective_of_countable_image hfinj hcnt
    exact mem_sUnion.2 ⟨U, ⟨hUo, hUcomp, hUccc⟩, hxV, hxW⟩
  obtain ⟨ι, V, hVo, hVref, hVpc, hVcov⟩ := hml 𝒰 (fun _ h ↦ h.1) h𝒰cov
  have hVcomp : ∀ i, IsCompact (closure (V i)) := fun i ↦ by
    obtain ⟨U, hU𝒰, hVU⟩ := hVref i
    exact hU𝒰.2.1.of_isClosed_subset isClosed_closure (closure_mono hVU)
  refine paracompactSpace_of_starCountable_compactClosure hVo hVcomp hVcov fun i ↦ ?_
  obtain ⟨U, hU𝒰, hViU⟩ := hVref i
  have : LocallyCompactSpace U := hU𝒰.1.locallyCompactSpace
  let J : Set ι := {j : ι | (U ∩ V j).Nonempty}
  have hJcnt : J.Countable := by
    have : Countable J :=
      maAlephOne_countable_of_pointCountable_open_locallyCompact_t2_ccc hMA hU𝒰.2.2
        (U := fun j : J ↦ (Subtype.val ⁻¹' V j.val : Set U))
        (fun j ↦ ⟨(hVo j.val).preimage continuous_subtypeVal, by
          obtain ⟨x, hxU, hxVj⟩ := j.property
          exact ⟨⟨x, hxU⟩, hxVj⟩⟩)
        (fun ⟨x, _⟩ ↦ (hVpc x).preimage Subtype.val_injective)
    exact countable_coe_iff.1 this
  exact hJcnt.mono fun j hj ↦ by
    obtain ⟨x, hxi, hxj⟩ := hj
    exact ⟨x, hViU hxi, hxj⟩

/-! ## Part 3: Michael–Nagami reduction for locally compact metacompact spaces (ZFC) -/

/-- The union of a discrete family of closed sets is closed. -/
theorem isClosed_iUnion_of_discrete {X : Type u} [TopologicalSpace X] {α : Type v}
    {K : α → Set X} (hKc : ∀ a, IsClosed (K a))
    (hKdisc : ∀ x : X, ∃ O : Set X, IsOpen O ∧ x ∈ O ∧
      {a : α | (K a ∩ O).Nonempty}.Subsingleton) :
    IsClosed (⋃ a, K a) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨O, hOo, hxO, hsub⟩ := hKdisc x
  by_cases hex : ∃ a : α, (K a ∩ O).Nonempty
  · obtain ⟨a, ha⟩ := hex
    have hxa : x ∉ K a := fun h ↦ hx (mem_iUnion.2 ⟨a, h⟩)
    refine Filter.mem_of_superset ((hOo.sdiff (hKc a)).mem_nhds ⟨hxO, hxa⟩) ?_
    rintro y ⟨hyO, hyKa⟩ hyU
    obtain ⟨b, hyKb⟩ := mem_iUnion.1 hyU
    have hba : b = a := hsub ⟨y, hyKb, hyO⟩ ha
    exact hyKa (hba ▸ hyKb)
  · push Not at hex
    refine Filter.mem_of_superset (hOo.mem_nhds hxO) fun y hyO hyU ↦ ?_
    obtain ⟨a, hyKa⟩ := mem_iUnion.1 hyU
    exact (not_nonempty_iff_eq_empty.2 (hex a)) ⟨y, hyKa, hyO⟩

/-- In a normal space, any discrete family of closed sets admitting pairwise disjoint open
neighbourhoods admits a discrete open expansion whose closures stay inside those neighbourhoods. -/
theorem normal_discrete_expansion_of_pairwiseDisjoint {X : Type u} [TopologicalSpace X]
    [NormalSpace X] {α : Type v} {K O : α → Set X}
    (hKc : ∀ a, IsClosed (K a))
    (hKdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {a : α | (K a ∩ W).Nonempty}.Subsingleton)
    (hOo : ∀ a, IsOpen (O a))
    (hKO : ∀ a, K a ⊆ O a)
    (hOdisj : Pairwise fun a b ↦ Disjoint (O a) (O b)) :
    ∃ V : α → Set X,
      (∀ a, IsOpen (V a)) ∧
      (∀ a, K a ⊆ V a) ∧
      (∀ a, closure (V a) ⊆ O a) ∧
      (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : α | (V a ∩ W).Nonempty}.Subsingleton) := by
  have hUnionK : IsClosed (⋃ a, K a) := isClosed_iUnion_of_discrete hKc hKdisc
  have hComplO : IsClosed (⋃ a, O a)ᶜ := (isOpen_iUnion hOo).isClosed_compl
  have hdisj : Disjoint (⋃ a, K a) (⋃ a, O a)ᶜ := by
    rw [disjoint_left]
    intro x hxK hxC
    obtain ⟨a, hxa⟩ := mem_iUnion.1 hxK
    exact hxC (mem_iUnion.2 ⟨a, hKO a hxa⟩)
  obtain ⟨H₁, H₂, hH₁o, hH₂o, hKH₁, hCH₂, hHdisj⟩ :=
    normal_separation hUnionK hComplO hdisj
  let V : α → Set X := fun a ↦ H₁ ∩ O a
  refine ⟨V, fun a ↦ hH₁o.inter (hOo a),
    fun a x hxa ↦ ⟨hKH₁ (mem_iUnion.2 ⟨a, hxa⟩), hKO a hxa⟩, ?_, ?_⟩
  · intro a x hxcl
    have hxnotH₂ : x ∉ H₂ := fun hxH₂ ↦
      disjoint_left.1 (hHdisj.closure_left hH₂o) (closure_mono inter_subset_left hxcl) hxH₂
    have hxU : x ∈ ⋃ b, O b := by
      by_contra hxnot
      exact hxnotH₂ (hCH₂ hxnot)
    obtain ⟨b, hxb⟩ := mem_iUnion.1 hxU
    have hba : b = a := by
      by_contra hne
      obtain ⟨y, hyOb, hyVa⟩ := mem_closure_iff.1 hxcl (O b) (hOo b) hxb
      exact disjoint_left.1 (hOdisj hne) hyOb hyVa.2
    exact hba ▸ hxb
  · intro x
    by_cases hxU : x ∈ ⋃ a, O a
    · obtain ⟨a, hxa⟩ := mem_iUnion.1 hxU
      refine ⟨O a, hOo a, hxa, fun b hb c hc ↦ ?_⟩
      obtain ⟨y, hyVb, hyOa⟩ := hb
      obtain ⟨z, hzVc, hzOa⟩ := hc
      have hba : b = a := by
        by_contra hne
        exact disjoint_left.1 (hOdisj hne) hyVb.2 hyOa
      have hca : c = a := by
        by_contra hne
        exact disjoint_left.1 (hOdisj hne) hzVc.2 hzOa
      exact hba.trans hca.symm
    · refine ⟨H₂, hH₂o, hCH₂ hxU, fun b hb _ _ ↦ ?_⟩
      obtain ⟨y, hyVb, hyH₂⟩ := hb
      exact (disjoint_left.1 hHdisj hyVb.1 hyH₂).elim

/-- In a normal space, if a discrete family of closed sets is a countable union of subfamilies each
admitting a pairwise disjoint open separation, then the entire family admits a discrete open
expansion. -/
theorem normal_discrete_expansion_of_countable_union {X : Type u} [TopologicalSpace X]
    [NormalSpace X] {α : Type v} {K : α → Set X}
    (hKc : ∀ a, IsClosed (K a))
    (hKdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {a : α | (K a ∩ W).Nonempty}.Subsingleton)
    {P : ℕ → Set α} (hPcov : (⋃ n, P n) = Set.univ)
    (hPsep : ∀ n, ∃ O : P n → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a.val ⊆ O a) ∧
      Pairwise fun a b ↦ Disjoint (O a) (O b)) :
    ∃ V : α → Set X,
      (∀ a, IsOpen (V a)) ∧ (∀ a, K a ⊆ V a) ∧
      (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : α | (V a ∩ W).Nonempty}.Subsingleton) := by
  classical
  have hstep : ∀ n : ℕ, ∃ G : P n → Set X,
      (∀ a, IsOpen (G a)) ∧ (∀ a, K a.val ⊆ G a) ∧
      (∀ a, ∀ b : α, b ≠ a.val → Disjoint (closure (G a)) (K b)) ∧
      (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
        {a : P n | (G a ∩ W).Nonempty}.Subsingleton) := by
    intro n
    obtain ⟨O, hOo, hKO, hOdisj⟩ := hPsep n
    let O' : P n → Set X := fun a ↦ O a \ ⋃ (b : α) (_ : b ≠ a.val), K b
    have hO'o : ∀ a, IsOpen (O' a) := fun a ↦ by
      have hcl : IsClosed (⋃ b : {b : α // b ≠ a.val}, K b.val) :=
        isClosed_iUnion_of_discrete (fun b ↦ hKc b.val) fun x ↦ by
          obtain ⟨W, hWo, hxW, hsub⟩ := hKdisc x
          exact ⟨W, hWo, hxW, fun b₁ hb₁ b₂ hb₂ ↦ Subtype.ext (hsub hb₁ hb₂)⟩
      have hEq : (⋃ (b : α) (_ : b ≠ a.val), K b) = ⋃ b : {b : α // b ≠ a.val}, K b.val := by
        ext x; simp
      dsimp only [O']
      rw [hEq]
      exact (hOo a).sdiff hcl
    have hKO' : ∀ a, K a.val ⊆ O' a := fun a x hxa ↦ ⟨hKO a hxa, fun hxU ↦ by
      obtain ⟨b, hba, hxb⟩ := mem_iUnion₂.1 hxU
      obtain ⟨W, _, hxW, hsub⟩ := hKdisc x
      exact hba (hsub ⟨x, hxb, hxW⟩ ⟨x, hxa, hxW⟩)⟩
    have hO'disj : Pairwise fun a b : P n ↦ Disjoint (O' a) (O' b) := fun _ _ hne ↦
      (hOdisj hne).mono sdiff_subset sdiff_subset
    have hKndisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
        {a : P n | (K a.val ∩ W).Nonempty}.Subsingleton := fun x ↦ by
      obtain ⟨W, hWo, hxW, hsub⟩ := hKdisc x
      exact ⟨W, hWo, hxW, fun a₁ h₁ a₂ h₂ ↦ Subtype.ext (hsub h₁ h₂)⟩
    obtain ⟨G, hGo, hKG, hGcl, hGdisc⟩ :=
      normal_discrete_expansion_of_pairwiseDisjoint (fun a : P n ↦ hKc a.val) hKndisc
        hO'o hKO' hO'disj
    refine ⟨G, hGo, hKG, fun a b hba ↦ ?_, hGdisc⟩
    rw [disjoint_left]
    intro x hxG hxKb
    exact (hGcl a hxG).2 (mem_iUnion₂.2 ⟨b, hba, hxKb⟩)
  choose G hGo hKG hGdisjK hGdisc using hstep
  have hclUnion : ∀ n : ℕ, IsClosed (⋃ a : P n, closure (G n a)) := fun n ↦
    isClosed_iUnion_of_discrete (fun _ ↦ isClosed_closure) fun x ↦ by
      obtain ⟨W, hWo, hxW, hsub⟩ := hGdisc n x
      refine ⟨W, hWo, hxW, fun a₁ h₁ a₂ h₂ ↦ ?_⟩
      obtain ⟨y₁, hy₁cl, hy₁W⟩ := h₁
      obtain ⟨z₁, hz₁W, hz₁G⟩ := mem_closure_iff.1 hy₁cl W hWo hy₁W
      obtain ⟨y₂, hy₂cl, hy₂W⟩ := h₂
      obtain ⟨z₂, hz₂W, hz₂G⟩ := mem_closure_iff.1 hy₂cl W hWo hy₂W
      exact hsub ⟨z₁, hz₁G, hz₁W⟩ ⟨z₂, hz₂G, hz₂W⟩
  let idx (a : α) : ℕ := Nat.find (mem_iUnion.1 (hPcov.symm ▸ mem_univ a))
  have hidx_mem (a : α) : a ∈ P (idx a) := Nat.find_spec (mem_iUnion.1 (hPcov.symm ▸ mem_univ a))
  have hidx_min (a : α) {m : ℕ} (hm : m < idx a) : a ∉ P m :=
    Nat.find_min (mem_iUnion.1 (hPcov.symm ▸ mem_univ a)) hm
  let O : α → Set X := fun a ↦ G (idx a) ⟨a, hidx_mem a⟩ \ ⋃ m < idx a, ⋃ b : P m, closure (G m b)
  have hOo : ∀ a, IsOpen (O a) := fun a ↦
    (hGo (idx a) ⟨a, hidx_mem a⟩).sdiff
      ((finite_lt_nat (idx a)).isClosed_biUnion fun m _ ↦ hclUnion m)
  have hKO : ∀ a, K a ⊆ O a := fun a x hxa ↦ ⟨hKG (idx a) ⟨a, hidx_mem a⟩ hxa, fun hxU ↦ by
    obtain ⟨m, hm, hx1⟩ := mem_iUnion₂.1 hxU
    obtain ⟨b, hxb⟩ := mem_iUnion.1 hx1
    have hne : a ≠ b.val := fun h ↦ hidx_min a hm (h ▸ b.property)
    exact disjoint_left.1 (hGdisjK m b a hne) hxb hxa⟩
  have hOdisj : Pairwise fun a b : α ↦ Disjoint (O a) (O b) := by
    intro a b hab
    rw [disjoint_left]
    intro x hxa hxb
    rcases lt_trichotomy (idx a) (idx b) with hlt | hEq | hgt
    · exact hxb.2 (mem_iUnion₂.2 ⟨idx a, hlt, mem_iUnion.2 ⟨⟨a, hidx_mem a⟩, subset_closure hxa.1⟩⟩)
    · obtain ⟨W, _, hxW, hsub⟩ := hGdisc (idx a) x
      have castG : ∀ {n m : ℕ} (h : n = m) {hm : b ∈ P m},
          x ∈ G m ⟨b, hm⟩ → x ∈ G n ⟨b, h ▸ hm⟩ := by
        rintro _ _ rfl _ h
        exact h
      have hxb' : x ∈ G (idx a) ⟨b, hEq ▸ hidx_mem b⟩ := castG hEq hxb.1
      have heqSub : (⟨a, hidx_mem a⟩ : P (idx a)) = ⟨b, hEq ▸ hidx_mem b⟩ :=
        hsub ⟨x, hxa.1, hxW⟩ ⟨x, hxb', hxW⟩
      exact hab (congrArg Subtype.val heqSub)
    · exact hxa.2 (mem_iUnion₂.2 ⟨idx b, hgt, mem_iUnion.2 ⟨⟨b, hidx_mem b⟩, subset_closure hxb.1⟩⟩)
  obtain ⟨V, hVo, hKV, _, hVdisc⟩ :=
    normal_discrete_expansion_of_pairwiseDisjoint hKc hKdisc hOo hKO hOdisj
  exact ⟨V, hVo, hKV, hVdisc⟩

/-- **Michael–Nagami reduction for locally compact metacompact spaces (ZFC)**: every normal,
locally compact, Hausdorff space admitting a point-finite open cover by sets with compact closures
that is collectionwise normal with respect to discrete families of compact sets is paracompact. -/
theorem normal_locallyCompact_t2_metacompact_paracompact_of_cwnCompact
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X]
    {ι : Type v} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUpf : ∀ x : X, {i : ι | x ∈ U i}.Finite)
    (hUcov : (⋃ i, U i) = Set.univ)
    (hcwn : ∀ (α : Type v) (K : α → Set X),
      (∀ a, IsCompact (K a)) →
      (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : α | (K a ∩ W).Nonempty}.Subsingleton) →
      ∃ O : α → Set X, (∀ a, IsOpen (O a)) ∧ (∀ a, K a ⊆ O a) ∧
        Pairwise fun a b ↦ Disjoint (O a) (O b)) :
    ParacompactSpace X := by
  classical
  -- Build by `Nat.rec` on `n` a sequence of discrete open families `V n` with compact closures
  -- such that `⋃ k < n, ⋃ E, V k E` covers all points of order `≤ n`.
  let Idx (n : ℕ) : Type v := {E : Finset ι // E.card = n + 1}
  let Step (n : ℕ) : Type (max u v) :=
    {V : (k : Fin n) → Idx k.val → Set X //
      (∀ k E, IsOpen (V k E)) ∧
      (∀ k E, IsCompact (closure (V k E))) ∧
      (∀ k, ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
        {E : Idx k.val | (V k E ∩ W).Nonempty}.Subsingleton) ∧
      (∀ x : X, ({i : ι | x ∈ U i}).encard ≤ n → ∃ k E, x ∈ V k E)}
  have hnext_ex : ∀ (n : ℕ), Step n → Nonempty (Step (n + 1)) := by
    intro n prev
    let Wprev : Set X := ⋃ k : Fin n, ⋃ E : Idx k.val, prev.val k E
    have hWprevo : IsOpen Wprev :=
      isOpen_iUnion fun k ↦ isOpen_iUnion fun E ↦ prev.property.1 k E
    let K : Idx n → Set X := fun E ↦ Wprevᶜ ∩ (⋃ (i : ι) (_ : i ∉ E.val), U i)ᶜ
    have hKc : ∀ E : Idx n, IsClosed (K E) := fun E ↦
      hWprevo.isClosed_compl.inter
        (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hUo i).isClosed_compl
    have hK_exact : ∀ (E : Idx n) (x : X), x ∈ K E → {i : ι | x ∈ U i} = (E.val : Set ι) := by
      intro E x ⟨hxnotW, hxnotOut⟩
      have hsub : {i : ι | x ∈ U i} ⊆ (E.val : Set ι) := fun i hxi ↦ by
        by_contra hiE
        exact hxnotOut (mem_iUnion₂.2 ⟨i, hiE, hxi⟩)
      have hgt : (n : ℕ∞) < ({i : ι | x ∈ U i}).encard := by
        by_contra hle
        push Not at hle
        obtain ⟨k, E', hmem⟩ := prev.property.2.2.2 x hle
        exact hxnotW (mem_iUnion.2 ⟨k, mem_iUnion.2 ⟨E', hmem⟩⟩)
      have hfin := hUpf x
      have hge : n + 1 ≤ hfin.toFinset.card := by
        rw [← hfin.coe_toFinset, Set.encard_coe_eq_coe_finsetCard] at hgt
        exact Nat.succ_le_of_lt (Nat.cast_lt.1 hgt)
      have hsubf : hfin.toFinset ⊆ E.val := fun i hi ↦ hsub (hfin.mem_toFinset.1 hi)
      have hEqf : hfin.toFinset = E.val :=
        Finset.eq_of_subset_of_card_le hsubf (by rw [E.property]; exact hge)
      rw [← hfin.coe_toFinset, hEqf]
    have hKsubU : ∀ E : Idx n, K E ⊆ ⋂ i ∈ E.val, U i := fun E x hx ↦
      mem_iInter₂.2 fun i hi ↦ by
        have hEq := hK_exact E x hx
        have : i ∈ (E.val : Set ι) := hi
        rw [← hEq] at this
        exact this
    have hKcomp : ∀ E : Idx n, IsCompact (K E) := fun E ↦ by
      have hne : E.val.Nonempty := Finset.card_pos.1 (by rw [E.property]; omega)
      obtain ⟨i₀, hi₀⟩ := hne
      have hsub : K E ⊆ closure (U i₀) := fun x hx ↦
        subset_closure (mem_iInter₂.1 (hKsubU E hx) i₀ hi₀)
      exact (hUcomp i₀).of_isClosed_subset (hKc E) hsub
    have hKdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
        {E : Idx n | (K E ∩ W).Nonempty}.Subsingleton := by
      intro x
      by_cases hxW : x ∈ Wprev
      · refine ⟨Wprev, hWprevo, hxW, fun E hE _ _ ↦ ?_⟩
        obtain ⟨y, hyK, hyW⟩ := hE
        exact (hyK.1 hyW).elim
      · have hgt : (n : ℕ∞) < ({i : ι | x ∈ U i}).encard := by
          by_contra hle
          push Not at hle
          obtain ⟨k, E', hmem⟩ := prev.property.2.2.2 x hle
          exact hxW (mem_iUnion.2 ⟨k, mem_iUnion.2 ⟨E', hmem⟩⟩)
        have hfin := hUpf x
        have hge : n + 1 ≤ hfin.toFinset.card := by
          rw [← hfin.coe_toFinset, Set.encard_coe_eq_coe_finsetCard] at hgt
          exact Nat.succ_le_of_lt (Nat.cast_lt.1 hgt)
        by_cases hcard : hfin.toFinset.card = n + 1
        · let O : Set X := ⋂ i ∈ hfin.toFinset, U i
          have hOo : IsOpen O := isOpen_biInter_finset fun i _ ↦ hUo i
          have hxO : x ∈ O := mem_iInter₂.2 fun i hi ↦ hfin.mem_toFinset.1 hi
          refine ⟨O, hOo, hxO, fun E₁ h₁ E₂ h₂ ↦ ?_⟩
          have hEqE : ∀ E : Idx n, (K E ∩ O).Nonempty → E.val = hfin.toFinset := by
            rintro E ⟨y, hyK, hyO⟩
            have hsub : hfin.toFinset ⊆ E.val := fun i hi ↦ by
              have hyi : y ∈ U i := mem_iInter₂.1 hyO i hi
              have hEq := hK_exact E y hyK
              have : i ∈ {k : ι | y ∈ U k} := hyi
              rw [hEq] at this
              exact this
            exact (Finset.eq_of_subset_of_card_le hsub (by rw [E.property, hcard])).symm
          exact Subtype.ext ((hEqE E₁ h₁).trans (hEqE E₂ h₂).symm)
        · have hge2 : n + 2 ≤ hfin.toFinset.card := by omega
          obtain ⟨F, hFs, hFc⟩ := Finset.exists_subset_card_eq hge2
          let O : Set X := ⋂ i ∈ F, U i
          have hOo : IsOpen O := isOpen_biInter_finset fun i _ ↦ hUo i
          have hxO : x ∈ O := mem_iInter₂.2 fun i hi ↦ hfin.mem_toFinset.1 (hFs hi)
          refine ⟨O, hOo, hxO, fun E hE _ _ ↦ ?_⟩
          obtain ⟨y, hyK, hyO⟩ := hE
          have hsub : F ⊆ E.val := fun i hi ↦ by
            have hyi : y ∈ U i := mem_iInter₂.1 hyO i hi
            have hEq := hK_exact E y hyK
            have : i ∈ {k : ι | y ∈ U k} := hyi
            rw [hEq] at this
            exact this
          have hle := Finset.card_le_card hsub
          rw [hFc, E.property] at hle
          omega
    obtain ⟨O, hOo, hKO, hOdisj⟩ := hcwn (Idx n) K hKcomp hKdisc
    let O' : Idx n → Set X := fun E ↦ O E ∩ ⋂ i ∈ E.val, U i
    have hO'o : ∀ E, IsOpen (O' E) := fun E ↦
      (hOo E).inter (isOpen_biInter_finset fun i _ ↦ hUo i)
    have hKO' : ∀ E, K E ⊆ O' E := fun E x hx ↦ ⟨hKO E hx, hKsubU E hx⟩
    have hO'disj : Pairwise fun E₁ E₂ : Idx n ↦ Disjoint (O' E₁) (O' E₂) := fun _ _ hne ↦
      (hOdisj hne).mono inter_subset_left inter_subset_left
    obtain ⟨Vn, hVno, hKVn, hVncl, hVndisc⟩ :=
      normal_discrete_expansion_of_pairwiseDisjoint hKc hKdisc hO'o hKO' hO'disj
    have hVncomp : ∀ E : Idx n, IsCompact (closure (Vn E)) := fun E ↦ by
      have hne : E.val.Nonempty := Finset.card_pos.1 (by rw [E.property]; omega)
      obtain ⟨i₀, hi₀⟩ := hne
      have hsub : closure (Vn E) ⊆ closure (U i₀) :=
        (hVncl E).trans (inter_subset_right.trans
          (fun x hx ↦ subset_closure (mem_iInter₂.1 hx i₀ hi₀)))
      exact (hUcomp i₀).of_isClosed_subset isClosed_closure hsub
    refine ⟨⟨fun k ↦ Fin.lastCases Vn (fun j ↦ prev.val j) k, ?_, ?_, ?_, ?_⟩⟩
    · intro k
      refine Fin.lastCases (motive := fun k : Fin (n + 1) ↦ ∀ E : Idx k.val,
        IsOpen (Fin.lastCases Vn (fun j ↦ prev.val j) k E))
        (by simpa using hVno) (fun j ↦ by simpa using prev.property.1 j) k
    · intro k
      refine Fin.lastCases (motive := fun k : Fin (n + 1) ↦ ∀ E : Idx k.val,
        IsCompact (closure (Fin.lastCases Vn (fun j ↦ prev.val j) k E)))
        (by simpa using hVncomp) (fun j ↦ by simpa using prev.property.2.1 j) k
    · intro k
      refine Fin.lastCases (motive := fun k : Fin (n + 1) ↦ ∀ x : X,
        ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
          {E : Idx k.val | (Fin.lastCases Vn (fun j ↦ prev.val j) k E ∩ W).Nonempty}.Subsingleton)
        (by simpa using hVndisc) (fun j ↦ by simpa using prev.property.2.2.1 j) k
    · intro x hord
      by_cases hxW : x ∈ Wprev
      · obtain ⟨k, hk⟩ := mem_iUnion.1 hxW
        obtain ⟨E, hE⟩ := mem_iUnion.1 hk
        exact ⟨k.castSucc, E, by simpa using hE⟩
      · have hgt : (n : ℕ∞) < ({i : ι | x ∈ U i}).encard := by
          by_contra hle
          push Not at hle
          obtain ⟨k, E', hmem⟩ := prev.property.2.2.2 x hle
          exact hxW (mem_iUnion.2 ⟨k, mem_iUnion.2 ⟨E', hmem⟩⟩)
        have hfin := hUpf x
        have hcard : hfin.toFinset.card = n + 1 := by
          rw [← hfin.coe_toFinset, Set.encard_coe_eq_coe_finsetCard] at hgt hord
          have h1 : n < hfin.toFinset.card := Nat.cast_lt.1 hgt
          have h2 : hfin.toFinset.card ≤ n + 1 := Nat.cast_le.1 hord
          omega
        let E₀ : Idx n := ⟨hfin.toFinset, hcard⟩
        have hxK : x ∈ K E₀ := ⟨hxW, fun hxOut ↦ by
          obtain ⟨i, hiE₀, hxi⟩ := mem_iUnion₂.1 hxOut
          exact hiE₀ (hfin.mem_toFinset.2 hxi)⟩
        exact ⟨Fin.last n, E₀, by simpa using hKVn E₀ hxK⟩
  let hnext (n : ℕ) (prev : Step n) : Step (n + 1) := Classical.choice (hnext_ex n prev)
  let build : ∀ n : ℕ, Step n := Nat.rec
    ⟨fun k ↦ k.elim0, fun k ↦ k.elim0, fun k ↦ k.elim0, fun k ↦ k.elim0, fun x h0 ↦ by
      exfalso
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ x)
      have hpos : (1 : ℕ∞) ≤ ({k : ι | x ∈ U k}).encard :=
        Set.one_le_encard_iff_nonempty.2 ⟨i, hi⟩
      exact (lt_of_lt_of_le (by decide : (0 : ℕ∞) < 1) hpos).not_ge h0⟩
    hnext
  refine paracompactSpace_of_sigmaLocallyFinite_compactClosure
    (ι := fun n ↦ (k : Fin (n + 1)) × Idx k.val)
    (U := fun n p ↦ (build (n + 1)).val p.1 p.2)
    (fun n p ↦ (build (n + 1)).property.1 p.1 p.2)
    (fun n p ↦ (build (n + 1)).property.2.1 p.1 p.2)
    (fun n x ↦ ?_) ?_
  · have hpick : ∀ k : Fin (n + 1), ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
        {E : Idx k.val | ((build (n + 1)).val k E ∩ W).Nonempty}.Subsingleton :=
      fun k ↦ (build (n + 1)).property.2.2.1 k x
    choose W hWo hxW hWsub using hpick
    let O : Set X := ⋂ k : Fin (n + 1), W k
    have hOo : IsOpen O := isOpen_iInter_of_finite hWo
    have hxO : x ∈ O := mem_iInter.2 hxW
    refine ⟨O, hOo.mem_nhds hxO, ?_⟩
    have hsub : {p : (k : Fin (n + 1)) × Idx k.val | ((build (n + 1)).val p.1 p.2 ∩ O).Nonempty} ⊆
        ⋃ k : Fin (n + 1), (fun E : Idx k.val ↦ (⟨k, E⟩ : (j : Fin (n + 1)) × Idx j.val)) ''
          {E : Idx k.val | ((build (n + 1)).val k E ∩ W k).Nonempty} := by
      rintro ⟨k, E⟩ ⟨y, hyV, hyO⟩
      exact mem_iUnion.2 ⟨k, E, ⟨y, hyV, mem_iInter.1 hyO k⟩, rfl⟩
    exact (Set.finite_iUnion fun k ↦ (hWsub k).finite.image _).subset hsub
  · refine eq_univ_of_forall fun x ↦ ?_
    have hfin := hUpf x
    have hord : ({i : ι | x ∈ U i}).encard ≤ (hfin.toFinset.card + 1 : ℕ) := by
      have hEq : ({i : ι | x ∈ U i}).encard = (hfin.toFinset.card : ℕ∞) := by
        rw [← Set.encard_coe_eq_coe_finsetCard, hfin.coe_toFinset]
      rw [hEq]
      exact Nat.cast_le.2 (Nat.le_succ _)
    obtain ⟨k, E, hmem⟩ := (build (hfin.toFinset.card + 1)).property.2.2.2 x hord
    exact mem_iUnion.2 ⟨hfin.toFinset.card, mem_iUnion.2 ⟨⟨k, E⟩, hmem⟩⟩

/-! ## Part 4: Fodor's lemma, Type I metalindelöf spaces, and dense `σ`-compact spaces (ZFC) -/

section FodorAndTypeI

private abbrev IΩ := OrdinalCombinatorics.OmegaOne

private lemma cof_IΩ_ne_aleph0 : Order.cof IΩ ≠ ℵ₀ := by
  simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
    Cardinal.aleph0_lt_aleph_one.ne'

private lemma mk_IΩ : #IΩ = Cardinal.aleph.{0} 1 := by
  simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index 0

/-- **Fodor's pressing-down lemma** on `OrdinalCombinatorics.OmegaOne`: every regressive function
on a stationary set is constant on a stationary subset. -/
theorem fodor_omegaOne {S : Set OrdinalCombinatorics.OmegaOne} (hS : IsStationary S)
    {f : OrdinalCombinatorics.OmegaOne → OrdinalCombinatorics.OmegaOne}
    (hreg : ∀ α ∈ S, f α < α) :
    ∃ β : OrdinalCombinatorics.OmegaOne, IsStationary {α ∈ S | f α = β} := by
  classical
  by_contra hno
  push Not at hno
  have hclub : ∀ β : IΩ, ∃ C : Set IΩ, IsClub C ∧ Disjoint C {α ∈ S | f α = β} := by
    intro β
    have hns : ¬∀ C : Set IΩ, IsClub C → ({α ∈ S | f α = β} ∩ C).Nonempty := hno β
    push Not at hns
    obtain ⟨C, hC, hemp⟩ := hns
    exact ⟨C, hC, disjoint_iff_inter_eq_empty.2 (by rw [inter_comm]; exact hemp)⟩
  choose C hC hCdisj using hclub
  let D : Set IΩ := {α : IΩ | ∀ β < α, α ∈ C β}
  have hD : IsClub D := IsClub.diag cof_IΩ_ne_aleph0 hC
  obtain ⟨α, hαS, hαD⟩ := hS hD
  have hmem : α ∈ C (f α) := hαD (f α) (hreg α hαS)
  exact disjoint_left.1 (hCdisj (f α)) hmem ⟨hαS, rfl⟩

/-- Every stationary subset of `OrdinalCombinatorics.OmegaOne` is uncountable. -/
theorem not_countable_of_isStationary {S : Set OrdinalCombinatorics.OmegaOne}
    (hS : IsStationary S) : ¬S.Countable := by
  intro hSc
  obtain ⟨γ, hγ⟩ := OrdinalCombinatorics.exists_bound_of_countable hSc
  obtain ⟨α, hαS, hγα⟩ := hS (isClub_Ioi γ)
  exact not_lt_of_gt (show α < γ from hγ hαS) (show γ < α from hγα)

/-- Every stationary subset of `OrdinalCombinatorics.OmegaOne` intersects any club in a stationary
subset. -/
theorem isStationary_inter_club {S C : Set OrdinalCombinatorics.OmegaOne}
    (hS : IsStationary S) (hC : IsClub C) :
    IsStationary (S ∩ C) := fun D hD ↦ by
  obtain ⟨α, hαS, hαC, hαD⟩ := hS (hC.inter cof_IΩ_ne_aleph0 hD)
  exact ⟨α, ⟨hαS, hαC⟩, hαD⟩

/-- **Nonstationary boundary criterion for Type I spaces (ZFC)**: if a space is covered by an
increasing continuous `ω₁`-filtration `(V α)` of open `σ`-compact sets and the set of limit stages
`l` where `V l` is not closed is nonstationary, then the space is paracompact. -/
theorem typeI_paracompact_of_nonstationary_boundary
    {X : Type u} [TopologicalSpace X] [RegularSpace X]
    {V : OrdinalCombinatorics.OmegaOne → Set X}
    (hVo : ∀ α, IsOpen (V α))
    (hVmono : Monotone V)
    (hVlim : ∀ l : OrdinalCombinatorics.OmegaOne, IsSuccLimit l → V l = ⋃ α : Iio l, V α.val)
    (hVcov : (⋃ α, V α) = Set.univ)
    (hVσ : ∀ α, ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ (⋃ n, K n) = V α)
    (hns : ¬IsStationary {l : OrdinalCombinatorics.OmegaOne |
      IsSuccLimit l ∧ (closure (V l) \ V l).Nonempty}) :
    ParacompactSpace X := by
  classical
  let := SuccOrder.ofLinearWellFoundedLT IΩ
  let := WellFoundedLT.toOrderBot IΩ
  let S : Set IΩ := {l : IΩ | IsSuccLimit l ∧ (closure (V l) \ V l).Nonempty}
  have hC0 : ∃ C₀ : Set IΩ, IsClub C₀ ∧ Disjoint C₀ S := by
    have hns' : ¬∀ C₀ : Set IΩ, IsClub C₀ → (S ∩ C₀).Nonempty := hns
    push Not at hns'
    obtain ⟨C₀, hC₀, hemp⟩ := hns'
    exact ⟨C₀, hC₀, disjoint_iff_inter_eq_empty.2 (by rw [inter_comm]; exact hemp)⟩
  obtain ⟨C₀, hC₀, hC₀disj⟩ := hC0
  let C : Set IΩ := C₀ ∩ {l : IΩ | IsSuccLimit l}
  have hC : IsClub C := hC₀.inter cof_IΩ_ne_aleph0 OrdinalCombinatorics.isClub_limitStages
  have hVclopen : ∀ δ ∈ C, IsClopen (V δ) := fun δ hδC ↦ by
    refine ⟨?_, hVo δ⟩
    rw [← closure_eq_iff_isClosed]
    refine Subset.antisymm (fun x hx ↦ ?_) subset_closure
    by_contra hxnot
    exact disjoint_left.1 hC₀disj hδC.1 ⟨hδC.2, ⟨x, hx, hxnot⟩⟩
  let prevC (δ : IΩ) : Set X := ⋃ ν ∈ C ∩ Iio δ, V ν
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
        let Ubs : Set IΩ := {γ : IΩ | ∀ ν ∈ C, ν < δ.val → ν ≤ γ}
        have hUbs_ne : Ubs.Nonempty := ⟨β, hβub⟩
        let μ : IΩ := wellFounded_lt.min Ubs hUbs_ne
        have hμ_ub : ∀ ν ∈ C, ν < δ.val → ν ≤ μ := wellFounded_lt.min_mem Ubs hUbs_ne
        have hμ_le : μ ≤ β := le_of_not_gt (wellFounded_lt.not_lt_min Ubs hβub)
        have hμ_lt : μ < δ.val := lt_of_le_of_lt hμ_le hβlt
        have hLUB : IsLUB (C ∩ Iio δ.val) μ :=
          ⟨fun ν hν ↦ hμ_ub ν hν.1 hν.2,
           fun γ hγ ↦ le_of_not_gt
             (wellFounded_lt.not_lt_min Ubs fun ν hνC hνlt ↦ hγ ⟨hνC, hνlt⟩)⟩
        have hμC : μ ∈ C := hC.isLUB_mem inter_subset_left hprev hLUB
        have hEq : prevC δ.val = V μ := by
          refine Subset.antisymm (iUnion₂_subset fun ν hν ↦ hVmono (hμ_ub ν hν.1 hν.2)) ?_
          exact subset_biUnion_of_mem ⟨hμC, hμ_lt⟩
        change IsClopen (V δ.val \ prevC δ.val)
        rw [hEq]
        exact (hVclopen δ.val δ.property).diff (hVclopen μ hμC)
    · have hEq : prevC δ.val = ∅ := by
        ext x
        simp only [prevC, mem_iUnion, mem_empty_iff_false, iff_false, not_exists]
        intro ν hν _
        exact hprev ⟨ν, hν⟩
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
  have hPcov : (⋃ δ : C, P δ) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    have hne : {δ : IΩ | δ ∈ C ∧ x ∈ V δ}.Nonempty := by
      obtain ⟨α, hα⟩ := mem_iUnion.1 (hVcov.symm ▸ mem_univ x)
      obtain ⟨δ, hδC, hαδ⟩ := hC.isCofinal α
      exact ⟨δ, hδC, hVmono hαδ hα⟩
    let δ₀ : IΩ := wellFounded_lt.min _ hne
    have hδ₀ : δ₀ ∈ C ∧ x ∈ V δ₀ := wellFounded_lt.min_mem _ hne
    refine mem_iUnion.2 ⟨⟨δ₀, hδ₀.1⟩, hδ₀.2, fun hxprev ↦ ?_⟩
    obtain ⟨ν, ⟨hνC, hνlt⟩, hxVν⟩ := mem_iUnion₂.1 hxprev
    exact wellFounded_lt.not_lt_min {δ : IΩ | δ ∈ C ∧ x ∈ V δ} ⟨hνC, hxVν⟩ hνlt
  refine paracompactSpace_of_clopen_lindelof_partition hPclopen hPdisj hPcov fun δ ↦ ?_
  obtain ⟨K, hKc, hKcov⟩ := hVσ δ.val
  have hVlind : IsLindelof (V δ.val) := hKcov ▸ isLindelof_iUnion_isCompact hKc
  exact hVlind.of_isClosed_subset (hPclopen δ).isClosed sdiff_subset

private lemma typeI_nonstationary_acc_boundary
    {X : Type u} [TopologicalSpace X]
    {V : IΩ → Set X} (hVmono : Monotone V)
    (hml : ∃ (ι : Type u) (W : ι → Set X),
      (∀ i, IsOpen (W i)) ∧ (∀ i, ∃ α : IΩ, W i ⊆ V α) ∧
      (∀ x : X, {i : ι | x ∈ W i}.Countable) ∧ (⋃ i, W i) = Set.univ)
    (S : Set IΩ) (x : IΩ → X) :
    ¬IsStationary {l : IΩ | IsSuccLimit l ∧
      ((closure (V l) \ V l) ∩ closure (x '' (S ∩ Iio l))).Nonempty} := by
  classical
  let := WellFoundedLT.toOrderBot IΩ
  let T : Set IΩ :=
    {l : IΩ | IsSuccLimit l ∧ ((closure (V l) \ V l) ∩ closure (x '' (S ∩ Iio l))).Nonempty}
  intro hTstat
  obtain ⟨ι, W, hWo, hWref, hWpc, hWcov⟩ := hml
  choose γW hγW using hWref
  have hpick : ∀ l : T, ∃ (y : X) (i : ι) (α : IΩ),
      y ∈ closure (V l.val) \ V l.val ∧ y ∈ W i ∧ α ∈ S ∧ α < l.val ∧ x α ∈ W i := by
    intro l
    obtain ⟨y, hyB, hycl⟩ := l.property.2
    obtain ⟨i, hyi⟩ := mem_iUnion.1 (hWcov.symm ▸ mem_univ y)
    obtain ⟨_, hzW, α, ⟨hαS, hαl⟩, rfl⟩ := mem_closure_iff.1 hycl (W i) (hWo i) hyi
    exact ⟨y, i, α, hyB, hyi, hαS, hαl, hzW⟩
  choose yT iT αT hyTB hyTW hαTS hαTlt hxαW using hpick
  let reg : IΩ → IΩ := fun l ↦ if h : l ∈ T then αT ⟨l, h⟩ else ⊥
  have hreg : ∀ l ∈ T, reg l < l := fun l hl ↦ by
    simp only [reg, hl, ↓reduceDIte]; exact hαTlt ⟨l, hl⟩
  obtain ⟨α₀, hα₀stat⟩ := fodor_omegaOne hTstat hreg
  let T' : Set IΩ := {l ∈ T | reg l = α₀}
  have hT'nc : ¬T'.Countable := not_countable_of_isStationary hα₀stat
  have hsub : T' ⊆ ⋃ i ∈ {i : ι | x α₀ ∈ W i}, Iic (γW i) := by
    intro l hl
    have hlT : l ∈ T := hl.1
    have hregEq : αT ⟨l, hlT⟩ = α₀ := by
      have := hl.2
      simpa only [reg, hlT, ↓reduceDIte] using this
    have hx₀W : x α₀ ∈ W (iT ⟨l, hlT⟩) := hregEq ▸ hxαW ⟨l, hlT⟩
    refine mem_iUnion₂.2 ⟨iT ⟨l, hlT⟩, hx₀W, ?_⟩
    change l ≤ γW (iT ⟨l, hlT⟩)
    by_contra hgt
    push Not at hgt
    have hyV : yT ⟨l, hlT⟩ ∈ V l := hVmono hgt.le (hγW (iT ⟨l, hlT⟩) (hyTW ⟨l, hlT⟩))
    exact (hyTB ⟨l, hlT⟩).2 hyV
  have hT'c : T'.Countable :=
    ((hWpc (x α₀)).biUnion fun i _ ↦ by
      have hIic : (Iic (γW i) : Set IΩ) = insert (γW i) (Iio (γW i)) := by
        ext β; simp [le_iff_eq_or_lt]
      rw [hIic]
      exact (Set.to_countable (Iio (γW i))).insert (γW i)).mono hsub
  exact hT'nc hT'c

/-- **Type I + metalindelöf + `ℵ₁`-cwH `⇒` paracompact (ZFC)**:
let `X` be a normal, `T₁`, metalindelöf Type I space, witnessed by an increasing continuous
`ω₁`-filtration `(V α)` of open `σ`-compact sets with `closure (V α) ⊆ V β` for `α < β` and
`⋃ α, V α = univ`. If every closed discrete subset of `X` of cardinality `≤ ℵ₁` can be separated
by pairwise disjoint open sets, then `X` is paracompact. -/
theorem normal_metalindelof_typeI_paracompact_of_alephOneCWH
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T1Space X]
    {V : OrdinalCombinatorics.OmegaOne → Set X}
    (hVo : ∀ α, IsOpen (V α))
    (hVmono : Monotone V)
    (hVcl : ∀ α β, α < β → closure (V α) ⊆ V β)
    (hVlim : ∀ l : OrdinalCombinatorics.OmegaOne, IsSuccLimit l → V l = ⋃ α : Iio l, V α.val)
    (hVcov : (⋃ α, V α) = Set.univ)
    (hVσ : ∀ α, ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ (⋃ n, K n) = V α)
    (hml : ∃ (ι : Type u) (W : ι → Set X),
      (∀ i, IsOpen (W i)) ∧ (∀ i, ∃ α : OrdinalCombinatorics.OmegaOne, W i ⊆ V α) ∧
      (∀ x : X, {i : ι | x ∈ W i}.Countable) ∧ (⋃ i, W i) = Set.univ)
    (hcwh : ∀ D : Set X, IsClosed D → DiscreteTopology D →
      #D ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1) →
      ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
        Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂)) :
    ParacompactSpace X := by
  classical
  let := SuccOrder.ofLinearWellFoundedLT IΩ
  let := WellFoundedLT.toOrderBot IΩ
  let S : Set IΩ := {l : IΩ | IsSuccLimit l ∧ (closure (V l) \ V l).Nonempty}
  by_cases hSstat : IsStationary S
  · exfalso
    have hSne : ∀ l : S, (closure (V l.val) \ V l.val).Nonempty := fun l ↦ l.property.2
    let xS (l : S) : X := Classical.choose (hSne l)
    have hxS (l : S) : xS l ∈ closure (V l.val) \ V l.val := Classical.choose_spec (hSne l)
    have hXne : Nonempty X := by
      obtain ⟨l₀, hl₀, _⟩ := hSstat (isClub_Ioi ⊥)
      exact ⟨xS ⟨l₀, hl₀⟩⟩
    let x (l : IΩ) : X := if h : l ∈ S then xS ⟨l, h⟩ else Classical.choice hXne
    have hx_mem : ∀ l ∈ S, x l ∈ closure (V l) \ V l := fun l hl ↦ by
      simp only [x, hl, ↓reduceDIte]
      exact hxS ⟨l, hl⟩
    let T : Set IΩ :=
      {l : IΩ | IsSuccLimit l ∧
        ((closure (V l) \ V l) ∩ closure (x '' (S ∩ Iio l))).Nonempty}
    have hTnot : ¬IsStationary T := typeI_nonstationary_acc_boundary hVmono hml S x
    have hC0 : ∃ C₀ : Set IΩ, IsClub C₀ ∧ Disjoint C₀ T := by
      have hns : ¬∀ C₀ : Set IΩ, IsClub C₀ → (T ∩ C₀).Nonempty := hTnot
      push Not at hns
      obtain ⟨C₀, hC₀, hemp⟩ := hns
      exact ⟨C₀, hC₀, disjoint_iff_inter_eq_empty.2 (by rw [inter_comm]; exact hemp)⟩
    obtain ⟨C₀, hC₀, hC₀disj⟩ := hC0
    let C : Set IΩ := C₀ ∩ {l : IΩ | IsSuccLimit l}
    have hC : IsClub C := hC₀.inter cof_IΩ_ne_aleph0 OrdinalCombinatorics.isClub_limitStages
    let S' : Set IΩ := S ∩ C
    have hS'stat : IsStationary S' := isStationary_inter_club hSstat hC
    have hcl_sub_V : ∀ μ ∈ C, closure (x '' (S' ∩ Iio μ)) ⊆ V μ := by
      intro μ hμC z hz
      have hsub1 : x '' (S' ∩ Iio μ) ⊆ V μ := by
        rintro _ ⟨α, ⟨⟨hαS, _⟩, hαμ⟩, rfl⟩
        exact hVcl α μ hαμ (hx_mem α hαS).1
      have hzclV : z ∈ closure (V μ) := closure_mono hsub1 hz
      by_contra hznotV
      have hzcl2 : z ∈ closure (x '' (S ∩ Iio μ)) :=
        closure_mono (image_mono (inter_subset_inter_left _ inter_subset_left)) hz
      exact disjoint_left.1 hC₀disj hμC.1 ⟨hμC.2, ⟨z, ⟨hzclV, hznotV⟩, hzcl2⟩⟩
    have hx_inj : InjOn x S' := by
      intro α hα β hβ hEq
      rcases lt_trichotomy α β with hlt | rfl | hgt
      · exfalso
        exact (hx_mem β hβ.1).2 (hEq ▸ hVcl α β hlt (hx_mem α hα.1).1)
      · rfl
      · exfalso
        exact (hx_mem α hα.1).2 (hEq.symm ▸ hVcl β α hgt (hx_mem β hβ.1).1)
    let D : Set X := x '' S'
    have hloc_one : ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ (O ∩ D).Subsingleton := by
      intro z
      have hneC : {μ : IΩ | μ ∈ C ∧ z ∈ V μ}.Nonempty := by
        obtain ⟨α, hα⟩ := mem_iUnion.1 (hVcov.symm ▸ mem_univ z)
        obtain ⟨μ, hμC, hαμ⟩ := hC.isCofinal α
        exact ⟨μ, hμC, hVmono hαμ hα⟩
      let μ₀ : IΩ := wellFounded_lt.min _ hneC
      have hμ₀ : μ₀ ∈ C ∧ z ∈ V μ₀ := wellFounded_lt.min_mem _ hneC
      have hμ₀_min : ∀ ν ∈ C, ν < μ₀ → z ∉ V ν := fun ν hνC hνlt hzV ↦
        wellFounded_lt.not_lt_min {μ : IΩ | μ ∈ C ∧ z ∈ V μ} ⟨hνC, hzV⟩ hνlt
      by_cases hprev : (C ∩ Iio μ₀).Nonempty
      · have hnotcof : ∃ β < μ₀, ∀ ν ∈ C, ν < μ₀ → ν ≤ β := by
          obtain ⟨⟨β, hβlt⟩, hzVβ⟩ := mem_iUnion.1 ((hVlim μ₀ hμ₀.1.2) ▸ hμ₀.2)
          refine ⟨β, hβlt, fun ν hνC hνlt ↦ ?_⟩
          by_contra hgt; push Not at hgt
          exact hμ₀_min ν hνC hνlt (hVmono hgt.le hzVβ)
        obtain ⟨β, hβlt, hβmax⟩ := hnotcof
        let Ubs : Set IΩ := {γ : IΩ | ∀ ν ∈ C, ν < μ₀ → ν ≤ γ}
        have hUbs_ne : Ubs.Nonempty := ⟨β, hβmax⟩
        let μ₁ : IΩ := wellFounded_lt.min Ubs hUbs_ne
        have hμ₁_ub : ∀ ν ∈ C, ν < μ₀ → ν ≤ μ₁ := wellFounded_lt.min_mem Ubs hUbs_ne
        have hμ₁_lt : μ₁ < μ₀ :=
          lt_of_le_of_lt (le_of_not_gt (wellFounded_lt.not_lt_min Ubs hβmax)) hβlt
        have hLUB : IsLUB (C ∩ Iio μ₀) μ₁ :=
          ⟨fun ν hν ↦ hμ₁_ub ν hν.1 hν.2,
           fun γ hγ ↦ le_of_not_gt
             (wellFounded_lt.not_lt_min Ubs fun ν hνC hνlt ↦ hγ ⟨hνC, hνlt⟩)⟩
        have hμ₁C : μ₁ ∈ C := hC.isLUB_mem inter_subset_left hprev hLUB
        let O : Set X := V μ₀ \ closure (x '' (S' ∩ Iio μ₁))
        refine ⟨O, (hVo μ₀).sdiff isClosed_closure,
          ⟨hμ₀.2, fun h ↦ hμ₀_min μ₁ hμ₁C hμ₁_lt (hcl_sub_V μ₁ hμ₁C h)⟩,
          fun a ⟨haO, α, hαS', hαeq⟩ b ⟨hbO, γ, hγS', hγeq⟩ ↦ ?_⟩
        have hEqμ₁ : ∀ δ ∈ S', x δ ∈ O → δ = μ₁ := by
          intro δ hδS' hδO
          have hδlt : δ < μ₀ := by
            by_contra hge; push Not at hge
            exact (hx_mem δ hδS'.1).2 (hVmono hge hδO.1)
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
        refine Filter.mem_of_superset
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
    have hDcard : #D ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1) := by
      have h1 : #D ≤ Cardinal.lift.{u, 0} #S' := by
        have hsurj : Surjective
            (fun a : ULift.{u} S' ↦ (⟨x a.down.val, ⟨a.down.val, a.down.property, rfl⟩⟩ : D)) := by
          rintro ⟨_, α, hα, rfl⟩; exact ⟨⟨⟨α, hα⟩⟩, rfl⟩
        simpa only [Cardinal.mk_uLift] using Cardinal.mk_le_of_surjective hsurj
      exact h1.trans (Cardinal.lift_le.2
        ((Cardinal.mk_le_of_injective (Subtype.val_injective (p := (· ∈ S')))).trans
          (le_of_eq mk_IΩ)))
    obtain ⟨O, hOo, hDO, hOdisj⟩ := hcwh D hDc hDdisc hDcard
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
    let reg₂ : IΩ → IΩ := fun l ↦ if h : l ∈ S' then βhit ⟨l, h⟩ else ⊥
    obtain ⟨β₀, hβ₀stat⟩ := fodor_omegaOne hS'stat (f := reg₂) fun l hl ↦ by
      simp only [reg₂, hl, ↓reduceDIte]; exact hβlt ⟨l, hl⟩
    let S'' : Set IΩ := {l ∈ S' | reg₂ l = β₀}
    obtain ⟨K, hKc, hKcov⟩ := hVσ β₀
    have hGmeet_cnt : {d : D | (V β₀ ∩ G d).Nonempty}.Countable := by
      have hsub : {d : D | (V β₀ ∩ G d).Nonempty} ⊆ ⋃ n : ℕ, {d : D | (K n ∩ G d).Nonempty} := by
        rintro d ⟨y, hyV, hyG⟩
        obtain ⟨n, hyn⟩ := mem_iUnion.1 (hKcov.symm ▸ hyV)
        exact mem_iUnion.2 ⟨n, y, hyn, hyG⟩
      exact (countable_iUnion fun n ↦
        (locallyFinite_finite_inter_compact hGlf (hKc n)).countable).mono hsub
    have hS''sub : (fun l : S'' ↦ (⟨x l.val, ⟨l.val, l.property.1, rfl⟩⟩ : D)) '' Set.univ ⊆
        {d : D | (V β₀ ∩ G d).Nonempty} := by
      rintro _ ⟨⟨l, hlS', hregEq⟩, _, rfl⟩
      have hEq : βhit ⟨l, hlS'⟩ = β₀ := by simpa only [reg₂, hlS', ↓reduceDIte] using hregEq
      obtain ⟨y, hyG, hyV⟩ := hβne ⟨l, hlS'⟩
      exact ⟨y, hEq ▸ hyV, hyG⟩
    have hinj'' : Injective (fun l : S'' ↦ (⟨x l.val, ⟨l.val, l.property.1, rfl⟩⟩ : D)) :=
      fun l₁ l₂ hEq ↦ Subtype.ext (hx_inj l₁.property.1 l₂.property.1 (congrArg Subtype.val hEq))
    exact not_countable_of_isStationary hβ₀stat <| countable_coe_iff.1 <| countable_univ_iff.1 <|
      countable_of_injective_of_countable_image hinj''.injOn (hGmeet_cnt.mono hS''sub)
  · exact typeI_paracompact_of_nonstationary_boundary hVo hVmono hVlim hVcov hVσ hSstat

/-- In a normal space that is `ℵ₁`-collectionwise Hausdorff and has a dense `σ`-compact subset,
every closed discrete subset is countable (ZFC). -/
theorem normal_denseSigmaCompact_closedDiscrete_countable_of_alephOneCWH
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T1Space X]
    {K : ℕ → Set X} (hKc : ∀ n, IsCompact (K n)) (hKdense : Dense (⋃ n, K n))
    (hcwh : ∀ D : Set X, IsClosed D → DiscreteTopology D →
      #D ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1) →
      ∃ O : D → Set X, (∀ d, IsOpen (O d)) ∧ (∀ d, d.val ∈ O d) ∧
        Pairwise fun d₁ d₂ ↦ Disjoint (O d₁) (O d₂))
    {D : Set X} (hDc : IsClosed D) [hDdisc : DiscreteTopology D] :
    D.Countable := by
  classical
  by_contra hDnc
  have hgt : (ℵ₀ : Cardinal.{u}) < #D := by
    by_contra hle
    exact hDnc (Cardinal.le_aleph0_iff_set_countable.1 (not_lt.1 hle))
  have hale1 : Cardinal.lift.{u, 0} (Cardinal.aleph 1) ≤ #D := by
    have hsucc : Order.succ (ℵ₀ : Cardinal.{u}) ≤ #D := Order.succ_le_of_lt hgt
    have hEq : Order.succ (ℵ₀ : Cardinal.{u}) = Cardinal.lift.{u, 0} (Cardinal.aleph 1) := by
      rw [← Cardinal.succ_aleph0, Cardinal.lift_succ, Cardinal.lift_aleph0]
    exact hEq ▸ hsucc
  obtain ⟨D₁, hD₁sub, hD₁card⟩ := Cardinal.le_mk_iff_exists_subset.1 hale1
  have hD₁disc : DiscreteTopology D₁ := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨x, hxD₁⟩
    obtain ⟨O, hOo, hOeq⟩ :=
      isOpen_induced_iff.1 (isOpen_discrete ({⟨x, hD₁sub hxD₁⟩} : Set D))
    rw [isOpen_induced_iff]
    refine ⟨O, hOo, ?_⟩
    ext ⟨y, hyD₁⟩
    simp only [mem_preimage, mem_singleton_iff]
    have hmem : y ∈ O ↔ (⟨y, hD₁sub hyD₁⟩ : D) = ⟨x, hD₁sub hxD₁⟩ := by
      have : (⟨y, hD₁sub hyD₁⟩ : D) ∈ Subtype.val ⁻¹' O ↔
          (⟨y, hD₁sub hyD₁⟩ : D) ∈ ({⟨x, hD₁sub hxD₁⟩} : Set D) := by rw [hOeq]
      exact this
    exact ⟨fun hyO ↦ Subtype.ext (congrArg (fun d : D ↦ d.val) (hmem.1 hyO)),
      fun hEq ↦ hmem.2 (Subtype.ext (congrArg (fun d : D₁ ↦ d.val) hEq))⟩
  have hD₁c : IsClosed D₁ := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hx
    by_cases hxD : x ∈ D
    · obtain ⟨O, hOo, hOeq⟩ := isOpen_induced_iff.1 (isOpen_discrete ({⟨x, hxD⟩} : Set D))
      have hxO : x ∈ O := by
        have : (⟨x, hxD⟩ : D) ∈ Subtype.val ⁻¹' O := by rw [hOeq]; rfl
        exact this
      refine Filter.mem_of_superset (hOo.mem_nhds hxO) fun y hyO hyD₁ ↦ ?_
      have hyD : y ∈ D := hD₁sub hyD₁
      have hyEq : (⟨y, hyD⟩ : D) = ⟨x, hxD⟩ := by
        have : (⟨y, hyD⟩ : D) ∈ Subtype.val ⁻¹' O := hyO
        rwa [hOeq, mem_singleton_iff] at this
      have hyx : y = x := congrArg (fun d : D ↦ d.val) hyEq
      exact hx (hyx ▸ hyD₁)
    · exact Filter.mem_of_superset (hDc.isOpen_compl.mem_nhds hxD) fun y hy hyD₁ ↦ hy (hD₁sub hyD₁)
  obtain ⟨O, hOo, hDO, hOdisj⟩ := hcwh D₁ hD₁c hD₁disc hD₁card.le
  have hD₁_disc_fam : ∀ z : X, ∃ W : Set X, IsOpen W ∧ z ∈ W ∧
      {d : D₁ | (({d.val} : Set X) ∩ W).Nonempty}.Subsingleton := by
    intro z
    by_cases hz : z ∈ D₁
    · obtain ⟨W, hWo, hWeq⟩ := isOpen_induced_iff.1 (isOpen_discrete ({⟨z, hz⟩} : Set D₁))
      have hzW : z ∈ W := by
        have : (⟨z, hz⟩ : D₁) ∈ Subtype.val ⁻¹' W := by rw [hWeq]; rfl
        exact this
      refine ⟨W, hWo, hzW, fun d₁ ⟨y₁, hy₁, hy₁W⟩ d₂ ⟨y₂, hy₂, hy₂W⟩ ↦ ?_⟩
      rw [mem_singleton_iff] at hy₁ hy₂; subst hy₁; subst hy₂
      have h1 : d₁ = ⟨z, hz⟩ := by
        have : d₁ ∈ Subtype.val ⁻¹' W := hy₁W; rwa [hWeq, mem_singleton_iff] at this
      have h2 : d₂ = ⟨z, hz⟩ := by
        have : d₂ ∈ Subtype.val ⁻¹' W := hy₂W; rwa [hWeq, mem_singleton_iff] at this
      exact h1.trans h2.symm
    · refine ⟨D₁ᶜ, hD₁c.isOpen_compl, hz, fun d ⟨y, hy, hyc⟩ _ _ ↦ ?_⟩
      rw [mem_singleton_iff] at hy; subst hy; exact (hyc d.property).elim
  obtain ⟨G, hGo, hDG, _, hGdisc⟩ :=
    normal_discrete_expansion_of_pairwiseDisjoint
      (K := fun d : D₁ ↦ ({d.val} : Set X)) (fun _ ↦ isClosed_singleton) hD₁_disc_fam hOo
      (fun d _ hy ↦ by rw [mem_singleton_iff] at hy; exact hy ▸ hDO d) hOdisj
  have hGlf : LocallyFinite G := fun z ↦ by
    obtain ⟨W, hWo, hzW, hsub⟩ := hGdisc z
    exact ⟨W, hWo.mem_nhds hzW, hsub.finite⟩
  have hcov : (Set.univ : Set D₁) ⊆ ⋃ n : ℕ, {d : D₁ | (K n ∩ G d).Nonempty} := by
    intro d _
    obtain ⟨y, hyG, hyU⟩ := hKdense.inter_open_nonempty (G d) (hGo d) ⟨d.val, hDG d rfl⟩
    obtain ⟨n, hyn⟩ := mem_iUnion.1 hyU
    exact mem_iUnion.2 ⟨n, y, hyn, hyG⟩
  have hD₁cnt : D₁.Countable := countable_coe_iff.1 <| countable_univ_iff.1 <|
    (countable_iUnion fun n ↦ (locallyFinite_finite_inter_compact hGlf (hKc n)).countable).mono hcov
  have hle0 : Cardinal.lift.{u, 0} (Cardinal.aleph 1) ≤ (ℵ₀ : Cardinal.{u}) :=
    hD₁card ▸ Cardinal.le_aleph0_iff_set_countable.2 hD₁cnt
  have hle : Cardinal.aleph 1 ≤ (ℵ₀ : Cardinal.{0}) := Cardinal.lift_le.1 (by
    simpa only [Cardinal.lift_aleph0] using hle0)
  exact Cardinal.aleph0_lt_aleph_one.not_ge hle

end FodorAndTypeI

/-! ## Part 5: Peg Daniels' theorem for boundedly metacompact spaces of cover size `≤ ℵ₁` (ZFC) -/

section BoundedlyMetacompact

/-- Every paracompact space covered by open sets with compact closures partitions into pairwise
disjoint nonempty clopen `σ`-compact subsets (Engelking 5.1.27). -/
theorem clopen_sigmaCompact_partition_of_paracompact
    {Y : Type u} [TopologicalSpace Y] [ParacompactSpace Y]
    {ι : Type v} {U : ι → Set Y}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUcov : (⋃ i, U i) = Set.univ) :
    ∃ (A : Type u) (P : A → Set Y) (K : A → ℕ → Set Y),
      (∀ a, IsClopen (P a)) ∧
      (∀ a, (P a).Nonempty) ∧
      (Pairwise fun a b ↦ Disjoint (P a) (P b)) ∧
      (⋃ a, P a) = Set.univ ∧
      (∀ a m, IsCompact (K a m)) ∧
      (∀ a, (⋃ m, K a m) = P a) := by
  classical
  let 𝒰 : Set (Set Y) := Set.range U
  have h𝒰o : ∀ u ∈ 𝒰, IsOpen u := by rintro _ ⟨i, rfl⟩; exact hUo i
  have h𝒰c : ∀ u ∈ 𝒰, IsCompact (closure u) := by rintro _ ⟨i, rfl⟩; exact hUcomp i
  have h𝒰cov : ⋃₀ 𝒰 = Set.univ := by rw [sUnion_range, hUcov]
  obtain ⟨𝒱, h𝒱o, h𝒱cov, h𝒱lf, h𝒱ref⟩ := paracompactSpace_iff_sets.1 inferInstance 𝒰 h𝒰o h𝒰cov
  let β : Type u := {v : 𝒱 // v.val.Nonempty}
  let V : β → Set Y := fun b ↦ b.val.val
  have hVo : ∀ b, IsOpen (V b) := fun b ↦ h𝒱o b.val.val b.val.property
  have hVcomp : ∀ b, IsCompact (closure (V b)) := fun b ↦ by
    obtain ⟨u, hu𝒰, hvu⟩ := h𝒱ref b.val.val b.val.property
    exact (h𝒰c u hu𝒰).of_isClosed_subset isClosed_closure (closure_mono hvu)
  have hVcov : (⋃ b, V b) = Set.univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨v, hv𝒱, hyv⟩ := mem_sUnion.1 (h𝒱cov.symm ▸ mem_univ y)
    exact mem_iUnion.2 ⟨⟨⟨v, hv𝒱⟩, ⟨y, hyv⟩⟩, hyv⟩
  have hVlf : LocallyFinite V := fun y ↦ by
    obtain ⟨t, ht, hfin⟩ := h𝒱lf y
    refine ⟨t, ht, ?_⟩
    have hinj : Injective (fun b : β ↦ b.val) := Subtype.val_injective
    exact hfin.preimage hinj.injOn
  have hVstar : ∀ b : β, {c : β | (V b ∩ V c).Nonempty}.Finite := fun b ↦
    (locallyFinite_finite_inter_compact hVlf (hVcomp b)).subset
      fun c ⟨y, hyb, hyc⟩ ↦ ⟨y, subset_closure hyb, hyc⟩
  let step : β → β → Prop := fun b c ↦ (V b ∩ V c).Nonempty
  let reachN : ℕ → β → β → Prop :=
    Nat.rec (fun b c ↦ b = c) (fun _ prev b c ↦ ∃ d, prev b d ∧ step d c)
  have hreachN_fin : ∀ n b, {c : β | reachN n b c}.Finite := by
    intro n
    induction n with
    | zero => intro b; simp [reachN]
    | succ n ih =>
      intro b
      have hEq : {c : β | reachN (n + 1) b c} =
          ⋃ d ∈ {d : β | reachN n b d}, {c : β | step d c} := by
        ext c; simp [reachN]
      rw [hEq]
      exact (ih b).biUnion fun d _ ↦ hVstar d
  let r : β → β → Prop := Relation.ReflTransGen step
  have hr_symm : ∀ {b c}, r b c → r c b := by
    intro b c h
    induction h with
    | refl => exact Relation.ReflTransGen.refl
    | tail _ hstep ih =>
      obtain ⟨y, hy1, hy2⟩ := hstep
      exact Relation.ReflTransGen.head ⟨y, hy2, hy1⟩ ih
  have hr_cnt : ∀ b : β, {c : β | r b c}.Countable := fun b ↦ by
    have hsub : {c : β | r b c} ⊆ ⋃ n : ℕ, {c : β | reachN n b c} := by
      intro c hc
      induction hc with
      | refl => exact mem_iUnion.2 ⟨0, rfl⟩
      | @tail d e _ hde ih =>
        obtain ⟨n, hn⟩ := mem_iUnion.1 ih
        exact mem_iUnion.2 ⟨n + 1, d, hn, hde⟩
    exact (countable_iUnion fun n ↦ (hreachN_fin n b).countable).mono hsub
  let s : Setoid β :=
    ⟨r, ⟨fun _ ↦ Relation.ReflTransGen.refl, hr_symm, Relation.ReflTransGen.trans⟩⟩
  let A : Type u := Quotient s
  let P : A → Set Y := fun a ↦ ⋃ (b : β) (_ : Quotient.mk s b = a), V b
  have hPo : ∀ a, IsOpen (P a) := fun a ↦ isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ hVo _
  have hPdisj : Pairwise fun a₁ a₂ : A ↦ Disjoint (P a₁) (P a₂) := by
    intro a₁ a₂ hne
    rw [disjoint_left]
    intro y hy₁ hy₂
    obtain ⟨b₁, hb₁, hyb₁⟩ := mem_iUnion₂.1 hy₁
    obtain ⟨b₂, hb₂, hyb₂⟩ := mem_iUnion₂.1 hy₂
    have hr12 : r b₁ b₂ := Relation.ReflTransGen.single ⟨y, hyb₁, hyb₂⟩
    exact hne (hb₁.symm.trans ((Quotient.sound hr12).trans hb₂))
  have hPcov : (⋃ a, P a) = Set.univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨b, hyb⟩ := mem_iUnion.1 (hVcov.symm ▸ mem_univ y)
    exact mem_iUnion.2 ⟨Quotient.mk s b, mem_iUnion₂.2 ⟨b, rfl, hyb⟩⟩
  have hPclopen : ∀ a, IsClopen (P a) := fun a ↦ by
    refine ⟨?_, hPo a⟩
    rw [← isOpen_compl_iff]
    have hcompl : (P a)ᶜ = ⋃ (a' : A) (_ : a' ≠ a), P a' := by
      ext y
      constructor
      · intro hy
        obtain ⟨a', hya'⟩ := mem_iUnion.1 (hPcov.symm ▸ mem_univ y)
        exact mem_iUnion₂.2 ⟨a', fun h ↦ hy (h ▸ hya'), hya'⟩
      · intro hy hya
        obtain ⟨a', hne, hya'⟩ := mem_iUnion₂.1 hy
        exact disjoint_left.1 (hPdisj hne) hya' hya
    rw [hcompl]
    exact isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ hPo _
  have hPne : ∀ a, (P a).Nonempty := fun a ↦ by
    obtain ⟨b, rfl⟩ := Quotient.exists_rep a
    obtain ⟨y, hy⟩ := b.property
    exact ⟨y, mem_iUnion₂.2 ⟨b, rfl, hy⟩⟩
  have hcls_cnt : ∀ a : A, {b : β | Quotient.mk s b = a}.Countable := fun a ↦ by
    obtain ⟨b₀, rfl⟩ := Quotient.exists_rep a
    exact (hr_cnt b₀).mono fun b hb ↦ hr_symm (Quotient.exact hb)
  have hcls_ne : ∀ a : A, {b : β | Quotient.mk s b = a}.Nonempty := fun a ↦ by
    obtain ⟨b₀, rfl⟩ := Quotient.exists_rep a; exact ⟨b₀, rfl⟩
  have hex_enum : ∀ a : A, ∃ f : ℕ → β,
      (∀ m, Quotient.mk s (f m) = a) ∧ (∀ b, Quotient.mk s b = a → ∃ m, f m = b) := fun a ↦ by
    obtain ⟨e, he⟩ := (hcls_cnt a).exists_surjective (hcls_ne a)
    exact ⟨fun m ↦ (e m).val, fun m ↦ (e m).property, fun b hb ↦ by
      obtain ⟨m, hm⟩ := he ⟨b, hb⟩; exact ⟨m, congrArg Subtype.val hm⟩⟩
  choose f hf_mem hf_surj using hex_enum
  refine ⟨A, P, fun a m ↦ closure (V (f a m)), hPclopen, hPne, hPdisj, hPcov,
    fun a m ↦ hVcomp (f a m), fun a ↦ ?_⟩
  refine Subset.antisymm (iUnion_subset fun m ↦ ?_) fun y hy ↦ ?_
  · exact (hPclopen a).isClosed.closure_subset_iff.2 fun y hy ↦
      mem_iUnion₂.2 ⟨f a m, hf_mem a m, hy⟩
  · obtain ⟨b, hb, hyb⟩ := mem_iUnion₂.1 hy
    obtain ⟨m, rfl⟩ := hf_surj a b hb
    exact mem_iUnion.2 ⟨m, subset_closure hyb⟩

private lemma exists_finite_outDegree_orientation_omegaOne
    (R : OrdinalCombinatorics.OmegaOne → OrdinalCombinatorics.OmegaOne → Prop)
    (hcuts : ∀ S : Set OrdinalCombinatorics.OmegaOne,
      ∃ f : OrdinalCombinatorics.OmegaOne → Finset OrdinalCombinatorics.OmegaOne,
        ∀ α ∈ S, ∀ β ∉ S, R α β → β ∈ f α ∨ α ∈ f β) :
    ∃ g : OrdinalCombinatorics.OmegaOne → Finset OrdinalCombinatorics.OmegaOne,
      ∀ α β : OrdinalCombinatorics.OmegaOne, R α β → β ∈ g α ∨ α ∈ g β := by
  classical
  let := WellFoundedLT.toOrderBot OrdinalCombinatorics.OmegaOne
  let B : Set OrdinalCombinatorics.OmegaOne :=
    {δ | ∃ β, δ ≤ β ∧ ({α | α < δ ∧ (R α β ∨ R β α)}).Infinite}
  have hBnot : ¬IsStationary B := by
    intro hBstat
    have hpick : ∀ δ : B, ∃ β, δ.val ≤ β ∧ ({α | α < δ.val ∧ (R α β ∨ R β α)}).Infinite :=
      fun δ ↦ δ.property
    choose βB hβge hβinf using hpick
    let β : OrdinalCombinatorics.OmegaOne → OrdinalCombinatorics.OmegaOne :=
      fun δ ↦ if h : δ ∈ B then βB ⟨δ, h⟩ else δ
    have hβ_ge : ∀ δ, δ ≤ β δ := fun δ ↦ by
      by_cases h : δ ∈ B
      · simp only [β, h, ↓reduceDIte]; exact hβge ⟨δ, h⟩
      · simp only [β, h, ↓reduceDIte]; exact le_refl δ
    have hβ_inf : ∀ δ ∈ B, ({α | α < δ ∧ (R α (β δ) ∨ R (β δ) α)}).Infinite := fun δ h ↦ by
      simpa only [β, h, ↓reduceDIte] using hβinf ⟨δ, h⟩
    let C₀ : Set OrdinalCombinatorics.OmegaOne := {γ | ∀ δ < γ, β δ < γ}
    have hC₀ : IsClub C₀ := IsClub.diag cof_IΩ_ne_aleph0 fun δ ↦ isClub_Ioi (β δ)
    let B' : Set OrdinalCombinatorics.OmegaOne := B ∩ C₀
    have hB'stat : IsStationary B' := isStationary_inter_club hBstat hC₀
    have hβ_strict : StrictMonoOn β B' := fun δ₁ h₁ δ₂ h₂ hlt ↦
      lt_of_lt_of_le (h₂.2 δ₁ hlt) (hβ_ge δ₂)
    let inS : OrdinalCombinatorics.OmegaOne → Prop := wellFounded_lt.fix fun x ih ↦
      ∃ δ ∈ B', β δ = x ∧ ¬({α | α < δ ∧ (R α x ∨ R x α) ∧ ∃ h : α < x, ih α h}).Infinite
    have hinS_eq (x : OrdinalCombinatorics.OmegaOne) :
        inS x ↔ ∃ δ ∈ B', β δ = x ∧ ¬({α | α < δ ∧ (R α x ∨ R x α) ∧ inS α}).Infinite := by
      rw [show inS x = _ from wellFounded_lt.fix_eq _ x]
      constructor
      · rintro ⟨δ, hδ, hβeq, hfin⟩
        refine ⟨δ, hδ, hβeq, fun hinf ↦ hfin (hinf.mono ?_)⟩
        rintro α ⟨hαδ, hR, hαin⟩
        exact ⟨hαδ, hR, lt_of_lt_of_le hαδ (hβeq ▸ hβ_ge δ), hαin⟩
      · rintro ⟨δ, hδ, hβeq, hfin⟩
        refine ⟨δ, hδ, hβeq, fun hinf ↦ hfin (hinf.mono ?_)⟩
        rintro α ⟨hαδ, hR, _, hαin⟩
        exact ⟨hαδ, hR, hαin⟩
    let S : Set OrdinalCombinatorics.OmegaOne := {x | inS x}
    obtain ⟨f₁, hf₁⟩ := hcuts S
    obtain ⟨f₂, hf₂⟩ := hcuts Sᶜ
    let f : OrdinalCombinatorics.OmegaOne → Finset OrdinalCombinatorics.OmegaOne :=
      fun x ↦ f₁ x ∪ f₂ x
    have hf : ∀ u v, (u ∈ S ↔ v ∉ S) → (R u v ∨ R v u) → v ∈ f u ∨ u ∈ f v := by
      intro u v hdiff hR
      by_cases hu : u ∈ S
      · have hv : v ∉ S := hdiff.1 hu
        rcases hR with hR | hR
        · rcases hf₁ u hu v hv hR with h | h
          · exact Or.inl (Finset.mem_union_left _ h)
          · exact Or.inr (Finset.mem_union_left _ h)
        · rcases hf₂ v hv u (by simpa using hu) hR with h | h
          · exact Or.inr (Finset.mem_union_right _ h)
          · exact Or.inl (Finset.mem_union_right _ h)
      · have hv : v ∈ S := by_contra fun hnv ↦ hu (hdiff.2 hnv)
        rcases hR with hR | hR
        · rcases hf₂ u hu v (by simpa using hv) hR with h | h
          · exact Or.inl (Finset.mem_union_right _ h)
          · exact Or.inr (Finset.mem_union_right _ h)
        · rcases hf₁ v hv u hu hR with h | h
          · exact Or.inr (Finset.mem_union_left _ h)
          · exact Or.inl (Finset.mem_union_left _ h)
    have hreg_ex : ∀ δ : B', ∃ α < δ.val, β δ.val ∈ f α := by
      intro δ
      have hiff : β δ.val ∈ S ↔
          ¬({α | α < δ.val ∧ (R α (β δ.val) ∨ R (β δ.val) α) ∧ α ∈ S}).Infinite := by
        change inS (β δ.val) ↔ _
        rw [hinS_eq]
        constructor
        · rintro ⟨δ', hδ', hβeq, hfin⟩
          have hEq : δ' = δ.val := hβ_strict.injOn hδ' δ.property hβeq
          exact hEq ▸ hfin
        · intro hfin
          exact ⟨δ.val, δ.property, rfl, hfin⟩
      have hdiff_inf : ({α | α < δ.val ∧ (R α (β δ.val) ∨ R (β δ.val) α) ∧
          (β δ.val ∈ S ↔ α ∉ S)}).Infinite := by
        by_cases hmem : β δ.val ∈ S
        · have hfinS : ({α | α < δ.val ∧ (R α (β δ.val) ∨ R (β δ.val) α) ∧ α ∈ S}).Finite :=
            Set.not_infinite.1 (hiff.1 hmem)
          have hsub : {α | α < δ.val ∧ (R α (β δ.val) ∨ R (β δ.val) α)} \
              {α | α < δ.val ∧ (R α (β δ.val) ∨ R (β δ.val) α) ∧ α ∈ S} ⊆
              {α | α < δ.val ∧ (R α (β δ.val) ∨ R (β δ.val) α) ∧ (β δ.val ∈ S ↔ α ∉ S)} := by
            rintro α ⟨⟨hαlt, hR⟩, hnot⟩
            refine ⟨hαlt, hR, ⟨fun _ hαS ↦ hnot ⟨hαlt, hR, hαS⟩, fun _ ↦ hmem⟩⟩
          exact ((hβ_inf δ.val δ.property.1).sdiff hfinS).mono hsub
        · have hinfS : ({α | α < δ.val ∧ (R α (β δ.val) ∨ R (β δ.val) α) ∧ α ∈ S}).Infinite := by
            by_contra hnot; exact hmem (hiff.2 hnot)
          refine hinfS.mono ?_
          rintro α ⟨hαlt, hR, hαS⟩
          exact ⟨hαlt, hR, ⟨fun h ↦ (hmem h).elim, fun h ↦ (h hαS).elim⟩⟩
      obtain ⟨α, ⟨hαlt, hR, hdiff⟩, hαnotf⟩ :=
        (hdiff_inf.sdiff (f (β δ.val)).finite_toSet).nonempty
      rcases hf (β δ.val) α hdiff hR.symm with h | h
      · exact (hαnotf h).elim
      · exact ⟨α, hαlt, h⟩
    choose αB hαlt hβin using hreg_ex
    let reg : OrdinalCombinatorics.OmegaOne → OrdinalCombinatorics.OmegaOne :=
      fun δ ↦ if h : δ ∈ B' then αB ⟨δ, h⟩ else ⊥
    obtain ⟨α₀, hα₀stat⟩ := fodor_omegaOne hB'stat (f := reg) fun δ hδ ↦ by
      simp only [reg, hδ, ↓reduceDIte]; exact hαlt ⟨δ, hδ⟩
    let B'' : Set OrdinalCombinatorics.OmegaOne := {δ ∈ B' | reg δ = α₀}
    have hsub : β '' B'' ⊆ (f α₀ : Set OrdinalCombinatorics.OmegaOne) := by
      rintro _ ⟨δ, ⟨hδB', hregEq⟩, rfl⟩
      have hEq : αB ⟨δ, hδB'⟩ = α₀ := by simpa only [reg, hδB', ↓reduceDIte] using hregEq
      exact hEq ▸ hβin ⟨δ, hδB'⟩
    have hB''cnt : B''.Countable :=
      countable_of_injective_of_countable_image
        (hβ_strict.injOn.mono fun _ h ↦ h.1) ((f α₀).countable_toSet.mono hsub)
    exact not_countable_of_isStationary hα₀stat hB''cnt
  have hCex : ∃ C : Set OrdinalCombinatorics.OmegaOne, IsClub C ∧ Disjoint C B := by
    have hns : ¬∀ C, IsClub C → (B ∩ C).Nonempty := hBnot
    push Not at hns
    obtain ⟨C, hC, hemp⟩ := hns
    exact ⟨C, hC, disjoint_iff_inter_eq_empty.2 (by rw [inter_comm]; exact hemp)⟩
  obtain ⟨C, hC, hCdisj⟩ := hCex
  have hnext_ne : ∀ γ : OrdinalCombinatorics.OmegaOne, {δ ∈ C | γ < δ}.Nonempty := fun γ ↦ by
    obtain ⟨δ, hδC, hγδ⟩ := (hC.inter_Ioi γ).nonempty
    exact ⟨δ, hδC, hγδ⟩
  let nextC (γ : OrdinalCombinatorics.OmegaOne) : OrdinalCombinatorics.OmegaOne :=
    wellFounded_lt.min {δ ∈ C | γ < δ} (hnext_ne γ)
  have hnextC_mem (γ : OrdinalCombinatorics.OmegaOne) : nextC γ ∈ C ∧ γ < nextC γ :=
    wellFounded_lt.min_mem {δ ∈ C | γ < δ} (hnext_ne γ)
  have hnextC_le (γ δ : OrdinalCombinatorics.OmegaOne) (hδC : δ ∈ C) (hγδ : γ < δ) :
      nextC γ ≤ δ :=
    le_of_not_gt (wellFounded_lt.not_lt_min {δ ∈ C | γ < δ} ⟨hδC, hγδ⟩)
  let Bl (δ : OrdinalCombinatorics.OmegaOne) : Set OrdinalCombinatorics.OmegaOne :=
    {γ | nextC γ = δ}
  have hBl_cnt (δ : OrdinalCombinatorics.OmegaOne) : (Bl δ).Countable :=
    (Set.to_countable (Iio δ)).mono fun γ hγ ↦ hγ ▸ (hnextC_mem γ).2
  have he_ex (δ : OrdinalCombinatorics.OmegaOne) : ∃ e : Bl δ → ℕ, Injective e := by
    have : Countable (Bl δ) := countable_coe_iff.2 (hBl_cnt δ)
    exact exists_injective_nat (Bl δ)
  choose eBl heBl using he_ex
  let gIn (γ : OrdinalCombinatorics.OmegaOne) : Finset OrdinalCombinatorics.OmegaOne :=
    have hfin : ({α : OrdinalCombinatorics.OmegaOne | ∃ h : α ∈ Bl (nextC γ),
        eBl (nextC γ) ⟨α, h⟩ ≤ eBl (nextC γ) ⟨γ, rfl⟩}).Finite := by
      let Sfin : Set (Bl (nextC γ)) := {a | eBl (nextC γ) a ≤ eBl (nextC γ) ⟨γ, rfl⟩}
      have hSfin : Sfin.Finite :=
        (Set.finite_Iic (eBl (nextC γ) ⟨γ, rfl⟩)).preimage (heBl (nextC γ)).injOn
      refine (hSfin.image Subtype.val).subset ?_
      rintro α ⟨hα, hle⟩
      exact ⟨⟨α, hα⟩, hle, rfl⟩
    hfin.toFinset
  let gOut (γ : OrdinalCombinatorics.OmegaOne) : Finset OrdinalCombinatorics.OmegaOne :=
    if hne : (C ∩ Iic γ).Nonempty then
      let Ubs : Set OrdinalCombinatorics.OmegaOne := {ν | ∀ ξ ∈ C, ξ ≤ γ → ξ ≤ ν}
      have hUbs : Ubs.Nonempty := ⟨γ, fun _ _ h ↦ h⟩
      let μ : OrdinalCombinatorics.OmegaOne := wellFounded_lt.min Ubs hUbs
      have hμ_ub : ∀ ξ ∈ C, ξ ≤ γ → ξ ≤ μ := wellFounded_lt.min_mem Ubs hUbs
      have hμ_le : μ ≤ γ := le_of_not_gt (wellFounded_lt.not_lt_min Ubs fun _ _ h ↦ h)
      have hμC : μ ∈ C := hC.isLUB_mem inter_subset_left hne
        ⟨fun ξ hξ ↦ hμ_ub ξ hξ.1 hξ.2,
         fun ν hν ↦ le_of_not_gt (wellFounded_lt.not_lt_min Ubs fun ξ hξC hξγ ↦ hν ⟨hξC, hξγ⟩)⟩
      have hfin : ({α : OrdinalCombinatorics.OmegaOne | α < μ ∧ (R α γ ∨ R γ α)}).Finite := by
        by_contra hinf
        exact disjoint_left.1 hCdisj hμC ⟨γ, hμ_le, Set.not_finite.1 hinf⟩
      hfin.toFinset
    else ∅
  have hgIn_mem (γ α : OrdinalCombinatorics.OmegaOne) (h : α ∈ Bl (nextC γ))
      (hle : eBl (nextC γ) ⟨α, h⟩ ≤ eBl (nextC γ) ⟨γ, rfl⟩) : α ∈ gIn γ :=
    (Set.Finite.mem_toFinset _).2 ⟨h, hle⟩
  have hgOut_mem (γ α : OrdinalCombinatorics.OmegaOne) (hne : (C ∩ Iic γ).Nonempty)
      (hlt : α < wellFounded_lt.min {ν | ∀ ξ ∈ C, ξ ≤ γ → ξ ≤ ν} ⟨γ, fun _ _ h ↦ h⟩)
      (hR : R α γ ∨ R γ α) : α ∈ gOut γ := by
    simp only [gOut, hne, ↓reduceDIte]
    exact (Set.Finite.mem_toFinset _).2 ⟨hlt, hR⟩
  refine ⟨fun γ ↦ gIn γ ∪ gOut γ, fun α β hR ↦ ?_⟩
  rcases lt_trichotomy (nextC α) (nextC β) with hlt | hEq | hgt
  · right
    have hαleβ : nextC α ≤ β :=
      le_of_not_gt fun hβα ↦ (hnextC_le β (nextC α) (hnextC_mem α).1 hβα).not_gt hlt
    have hne : (C ∩ Iic β).Nonempty := ⟨nextC α, (hnextC_mem α).1, hαleβ⟩
    have hμ_ub := wellFounded_lt.min_mem {ν | ∀ ξ ∈ C, ξ ≤ β → ξ ≤ ν} ⟨β, fun _ _ h ↦ h⟩
    exact Finset.mem_union_right _ (hgOut_mem β α hne
      (lt_of_lt_of_le (hnextC_mem α).2 (hμ_ub (nextC α) (hnextC_mem α).1 hαleβ)) (Or.inl hR))
  · rcases le_total (eBl (nextC β) ⟨α, hEq⟩) (eBl (nextC β) ⟨β, rfl⟩) with hle | hle
    · exact Or.inr (Finset.mem_union_left _ (hgIn_mem β α hEq hle))
    · refine Or.inl (Finset.mem_union_left _ (hgIn_mem α β hEq.symm ?_))
      have hcast : ∀ {d : OrdinalCombinatorics.OmegaOne} (hd : nextC α = d),
          eBl d ⟨β, hEq.symm.trans hd⟩ ≤ eBl d ⟨α, hd⟩ →
          eBl (nextC α) ⟨β, hEq.symm⟩ ≤ eBl (nextC α) ⟨α, rfl⟩ := by
        rintro _ rfl h; exact h
      exact hcast hEq hle
  · left
    have hβleα : nextC β ≤ α :=
      le_of_not_gt fun hαβ ↦ (hnextC_le α (nextC β) (hnextC_mem β).1 hαβ).not_gt hgt
    have hne : (C ∩ Iic α).Nonempty := ⟨nextC β, (hnextC_mem β).1, hβleα⟩
    have hμ_ub := wellFounded_lt.min_mem {ν | ∀ ξ ∈ C, ξ ≤ α → ξ ≤ ν} ⟨α, fun _ _ h ↦ h⟩
    exact Finset.mem_union_right _ (hgOut_mem α β hne
      (lt_of_lt_of_le (hnextC_mem β).2 (hμ_ub (nextC β) (hnextC_mem β).1 hβleα)) (Or.inr hR))

/-- **Cut-to-global finite-outdegree orientation on sets of size `≤ ℵ₁` (ZFC)**:
if a relation `R` on a type `A` with `#A ≤ ℵ₁` admits a finite-outdegree orientation on every
cut `(S, Sᶜ)`, then `R` admits a single global finite-outdegree orientation. -/
theorem exists_finite_outDegree_orientation_of_cuts_omegaOne
    {A : Type u} (hA : #A ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1))
    (R : A → A → Prop)
    (hcuts : ∀ S : Set A, ∃ f : A → Finset A, ∀ a ∈ S, ∀ b ∉ S, R a b → b ∈ f a ∨ a ∈ f b) :
    ∃ g : A → Finset A, ∀ a b : A, R a b → b ∈ g a ∨ a ∈ g b := by
  classical
  have hle : #A ≤ #(ULift.{u} OrdinalCombinatorics.OmegaOne) := by
    rw [Cardinal.mk_uLift, mk_IΩ]; exact hA
  obtain ⟨e0⟩ := (Cardinal.le_def _ _).1 hle
  let e : A → OrdinalCombinatorics.OmegaOne := fun a ↦ (e0 a).down
  have he : Injective e := fun a b h ↦ e0.injective (ULift.ext h)
  let R' : OrdinalCombinatorics.OmegaOne → OrdinalCombinatorics.OmegaOne → Prop :=
    fun α β ↦ ∃ a b, e a = α ∧ e b = β ∧ R a b
  have hcuts' : ∀ S' : Set OrdinalCombinatorics.OmegaOne,
      ∃ f' : OrdinalCombinatorics.OmegaOne → Finset OrdinalCombinatorics.OmegaOne,
        ∀ α ∈ S', ∀ β ∉ S', R' α β → β ∈ f' α ∨ α ∈ f' β := by
    intro S'
    obtain ⟨f, hf⟩ := hcuts (e ⁻¹' S')
    refine ⟨fun α ↦ if h : ∃ a, e a = α then (f (Classical.choose h)).image e else ∅, ?_⟩
    rintro α hα β hβ ⟨a, b, rfl, rfl, hRab⟩
    have ha : ∃ a', e a' = e a := ⟨a, rfl⟩
    have hb : ∃ b', e b' = e b := ⟨b, rfl⟩
    have ha_eq : Classical.choose ha = a := he (Classical.choose_spec ha)
    have hb_eq : Classical.choose hb = b := he (Classical.choose_spec hb)
    rcases hf a hα b hβ hRab with h | h
    · left; simp only [ha, ↓reduceDIte, ha_eq]; exact Finset.mem_image_of_mem e h
    · right; simp only [hb, ↓reduceDIte, hb_eq]; exact Finset.mem_image_of_mem e h
  obtain ⟨g', hg'⟩ := exists_finite_outDegree_orientation_omegaOne R' hcuts'
  refine ⟨fun a ↦ (g' (e a)).preimage e fun x _ y _ h ↦ he h, fun a b hRab ↦ ?_⟩
  rcases hg' (e a) (e b) ⟨a, b, rfl, rfl, hRab⟩ with h | h
  · exact Or.inl (Finset.mem_preimage.2 h)
  · exact Or.inr (Finset.mem_preimage.2 h)

private lemma bounded_order_separate_sigmaCompact_level
    {X : Type u} [TopologicalSpace X] [NormalSpace X] [T2Space X]
    {ι : Type v} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    {n : ℕ} (hUord : ∀ x : X, ({i : ι | x ∈ U i}).encard ≤ n + 1)
    {A : Type u} (hA : #A ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1))
    {Y : A → Set X}
    (hYc : ∀ a, IsClosed (Y a))
    (hYdisj : Pairwise fun a b ↦ Disjoint (Y a) (Y b))
    (hYdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : A | (Y a ∩ W).Nonempty}.Subsingleton)
    (hYcov : (⋃ a, Y a) = (⋃ E : {E : Finset ι // E.card = n + 1}, ⋂ i ∈ E.val, U i)ᶜ)
    {K : A → Set X} (hKcomp : ∀ a, IsCompact (K a)) (hKsub : ∀ a, K a ⊆ Y a)
    (hKcov : ∀ a, K a ⊆ ⋃ i, U i) :
    ∃ G : A → Set X, (∀ a, IsOpen (G a)) ∧ (∀ a, K a ⊆ G a) ∧
      (∀ a, IsCompact (closure (G a))) ∧
      (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {a : A | (G a ∩ W).Nonempty}.Subsingleton) := by
  classical
  let Idx := {E : Finset ι // E.card = n + 1}
  let B (E : Idx) : Set X := ⋂ i ∈ E.val, U i
  have hBo : ∀ E, IsOpen (B E) := fun E ↦ isOpen_biInter_finset fun i _ ↦ hUo i
  have hB_mem : ∀ (E : Idx) (k : ι), (B E ∩ U k).Nonempty → k ∈ E.val := by
    rintro E k ⟨x, hxB, hxk⟩
    by_contra hkE
    have hsub : ((insert k E.val : Finset ι) : Set ι) ⊆ {i : ι | x ∈ U i} := by
      intro i hi
      rcases Finset.mem_insert.1 hi with rfl | hiE
      · exact hxk
      · exact mem_iInter₂.1 hxB i hiE
    have hle : ((insert k E.val).card : ℕ∞) ≤ ((n + 1 : ℕ) : ℕ∞) := by
      rw [← Set.encard_coe_eq_coe_finsetCard]
      simpa [Nat.cast_add] using (Set.encard_le_encard hsub).trans (hUord x)
    have hle' : (insert k E.val).card ≤ n + 1 := Nat.cast_le.1 hle
    have hcard : (insert k E.val).card = n + 2 := by
      rw [Finset.card_insert_of_notMem hkE, E.property]
    omega
  have hYlf : LocallyFinite Y := fun x ↦ by
    obtain ⟨W, hWo, hxW, hsub⟩ := hYdisc x
    exact ⟨W, hWo.mem_nhds hxW, hsub.finite⟩
  have hF_ex : ∀ a : A, ∃ F : Finset ι,
      K a ⊆ (⋃ i ∈ F, U i) ∧ ∀ i ∈ F, (K a ∩ U i).Nonempty := fun a ↦ by
    obtain ⟨F₀, hF₀⟩ := (hKcomp a).elim_finite_subcover U hUo (hKcov a)
    let F : Finset ι := F₀.filter fun i ↦ (K a ∩ U i).Nonempty
    refine ⟨F, fun x hx ↦ ?_, fun i hi ↦ (Finset.mem_filter.1 hi).2⟩
    obtain ⟨i, hiF₀, hxi⟩ := mem_iUnion₂.1 (hF₀ hx)
    exact mem_iUnion₂.2 ⟨i, Finset.mem_filter.2 ⟨hiF₀, ⟨x, hx, hxi⟩⟩, hxi⟩
  choose F hKF hFne using hF_ex
  have hF_fin : ∀ i : ι, {a : A | i ∈ F a}.Finite := fun i ↦
    (locallyFinite_finite_inter_compact hYlf (hUcomp i)).subset fun a ha ↦ by
      obtain ⟨x, hxK, hxi⟩ := hFne a i ha
      exact ⟨x, subset_closure hxi, hKsub a hxK⟩
  have hV_ex : ∀ a : A, ∃ V : Set X, IsOpen V ∧ K a ⊆ V ∧
      closure V ⊆ (⋃ i ∈ F a, U i) \ ⋃ (b : A) (_ : b ≠ a), Y b := fun a ↦ by
    let Z : Set X := ⋃ (b : A) (_ : b ≠ a), Y b
    have hZc : IsClosed Z := by
      have hEq : Z = ⋃ b : {b : A // b ≠ a}, Y b.val := by ext x; simp [Z]
      rw [hEq]
      refine isClosed_iUnion_of_discrete (fun b ↦ hYc b.val) fun x ↦ ?_
      obtain ⟨W, hWo, hxW, hsub⟩ := hYdisc x
      exact ⟨W, hWo, hxW, fun b₁ h₁ b₂ h₂ ↦ Subtype.ext (hsub h₁ h₂)⟩
    let O : Set X := (⋃ i ∈ F a, U i) \ Z
    have hOo : IsOpen O := (isOpen_biUnion fun i _ ↦ hUo i).sdiff hZc
    have hKO : K a ⊆ O := fun x hx ↦ ⟨hKF a hx, fun hxZ ↦ by
      obtain ⟨b, hne, hxb⟩ := mem_iUnion₂.1 hxZ
      exact disjoint_left.1 (hYdisj hne) hxb (hKsub a hx)⟩
    obtain ⟨V, W', hVo, hW'o, hKV, hOcW', hdisj⟩ :=
      normal_separation (hKcomp a).isClosed hOo.isClosed_compl
        (disjoint_compl_right_iff_subset.2 hKO)
    refine ⟨V, hVo, hKV, ?_⟩
    exact (hW'o.isClosed_compl.closure_subset_iff.2 hdisj.subset_compl_right).trans
      (compl_subset_comm.1 hOcW')
  choose V hVo hKV hVcl using hV_ex
  have hVcomp : ∀ a, IsCompact (closure (V a)) := fun a ↦
    ((F a).finite_toSet.isCompact_biUnion fun i _ ↦ hUcomp i).of_isClosed_subset isClosed_closure
      ((hVcl a).trans (sdiff_subset.trans
        (iUnion₂_subset fun i hi ↦ subset_biUnion_of_mem (u := fun j ↦ closure (U j)) hi |>.trans'
          subset_closure)))
  let R : A → A → Prop := fun a b ↦ a ≠ b ∧ (V a ∩ V b).Nonempty
  have hcuts : ∀ S : Set A, ∃ f : A → Finset A,
      ∀ a ∈ S, ∀ b ∉ S, R a b → b ∈ f a ∨ a ∈ f b := by
    intro S
    let YS : Set X := ⋃ a : S, Y a.val
    let YSc : Set X := ⋃ b : (Sᶜ : Set A), Y b.val
    have hYSc : IsClosed YS := isClosed_iUnion_of_discrete (fun a ↦ hYc a.val) fun x ↦ by
      obtain ⟨W, hWo, hxW, hsub⟩ := hYdisc x
      exact ⟨W, hWo, hxW, fun a₁ h₁ a₂ h₂ ↦ Subtype.ext (hsub h₁ h₂)⟩
    have hYScc : IsClosed YSc := isClosed_iUnion_of_discrete (fun b ↦ hYc b.val) fun x ↦ by
      obtain ⟨W, hWo, hxW, hsub⟩ := hYdisc x
      exact ⟨W, hWo, hxW, fun b₁ h₁ b₂ h₂ ↦ Subtype.ext (hsub h₁ h₂)⟩
    have hYSdisj : Disjoint YS YSc := by
      rw [disjoint_left]
      intro x hx₁ hx₂
      obtain ⟨a, hxa⟩ := mem_iUnion.1 hx₁
      obtain ⟨b, hxb⟩ := mem_iUnion.1 hx₂
      exact disjoint_left.1 (hYdisj (show a.val ≠ b.val from fun h ↦ b.property (h ▸ a.property)))
        hxa hxb
    obtain ⟨WS, WSc, hWSo, hWSco, hYSW, hYScW, hWdisj⟩ := normal_separation hYSc hYScc hYSdisj
    have hside : ∀ (T : Set A) (WT : Set X), IsOpen WT → (∀ a ∈ T, Y a ⊆ WT) →
        ∀ a ∈ T, ∃ fa : Finset A, ∀ b : A, b ∉ fa → V a ∩ V b ⊆ WT := by
      intro T WT hWTo hYT a haT
      have hCcomp : IsCompact (closure (V a) \ WT) := (hVcomp a).diff hWTo
      have hCcov : closure (V a) \ WT ⊆ ⋃ E : Idx, B E := by
        intro x ⟨hxcl, hxnotW⟩
        by_contra hxnotB
        have hxY : x ∈ ⋃ b, Y b := by rw [hYcov]; exact hxnotB
        obtain ⟨b, hxb⟩ := mem_iUnion.1 hxY
        by_cases hba : b = a
        · exact hxnotW (hYT a haT (hba ▸ hxb))
        · exact (hVcl a hxcl).2 (mem_iUnion₂.2 ⟨b, hba, hxb⟩)
      obtain ⟨Φ, hΦ⟩ := hCcomp.elim_finite_subcover B hBo hCcov
      let fa : Finset A := Φ.biUnion fun E ↦ E.val.biUnion fun i ↦ (hF_fin i).toFinset
      refine ⟨fa, fun b hbfa x ⟨hxa, hxb⟩ ↦ ?_⟩
      by_contra hxnotW
      obtain ⟨E, hEΦ, hxBE⟩ := mem_iUnion₂.1 (hΦ ⟨subset_closure hxa, hxnotW⟩)
      obtain ⟨k, hkFb, hxk⟩ := mem_iUnion₂.1 (hVcl b (subset_closure hxb)).1
      have hkE : k ∈ E.val := hB_mem E k ⟨x, hxBE, hxk⟩
      exact hbfa (Finset.mem_biUnion.2 ⟨E, hEΦ,
        Finset.mem_biUnion.2 ⟨k, hkE, (hF_fin k).mem_toFinset.2 hkFb⟩⟩)
    have hf1_ex : ∀ a : A, ∃ fa : Finset A, a ∈ S → ∀ b, b ∉ fa → V a ∩ V b ⊆ WS := fun a ↦ by
      by_cases ha : a ∈ S
      · obtain ⟨fa, hfa⟩ := hside S WS hWSo (fun c hc ↦ (subset_iUnion (fun c : S ↦ Y c.val)
          ⟨c, hc⟩).trans hYSW) a ha
        exact ⟨fa, fun _ ↦ hfa⟩
      · exact ⟨∅, fun h ↦ (ha h).elim⟩
    have hf2_ex : ∀ b : A, ∃ fb : Finset A, b ∉ S → ∀ a, a ∉ fb → V b ∩ V a ⊆ WSc := fun b ↦ by
      by_cases hb : b ∉ S
      · obtain ⟨fb, hfb⟩ := hside Sᶜ WSc hWSco (fun c hc ↦ (subset_iUnion
          (fun c : (Sᶜ : Set A) ↦ Y c.val) ⟨c, hc⟩).trans hYScW) b hb
        exact ⟨fb, fun _ ↦ hfb⟩
      · exact ⟨∅, fun h ↦ (hb h).elim⟩
    choose f₁ hf₁ using hf1_ex
    choose f₂ hf₂ using hf2_ex
    refine ⟨fun a ↦ f₁ a ∪ f₂ a, fun a ha b hb ⟨_, x, hxa, hxb⟩ ↦ ?_⟩
    by_contra hnot
    push Not at hnot
    have hx1 : x ∈ WS := hf₁ a ha b (fun h ↦ hnot.1 (Finset.mem_union_left _ h)) ⟨hxa, hxb⟩
    have hx2 : x ∈ WSc := hf₂ b hb a (fun h ↦ hnot.2 (Finset.mem_union_right _ h)) ⟨hxb, hxa⟩
    exact disjoint_left.1 hWdisj hx1 hx2
  obtain ⟨g₀, hg₀⟩ := exists_finite_outDegree_orientation_of_cuts_omegaOne hA R hcuts
  let g (a : A) : Finset A := (g₀ a).erase a
  let O (a : A) : Set X := V a \ ⋃ b ∈ g a, closure (V b)
  have hOo : ∀ a, IsOpen (O a) := fun a ↦
    (hVo a).sdiff ((g a).finite_toSet.isClosed_biUnion fun _ _ ↦ isClosed_closure)
  have hKO : ∀ a, K a ⊆ O a := fun a x hx ↦ ⟨hKV a hx, fun hxU ↦ by
    obtain ⟨b, hbg, hxcl⟩ := mem_iUnion₂.1 hxU
    have hne : a ≠ b := (Finset.mem_erase.1 hbg).1.symm
    exact (hVcl b hxcl).2 (mem_iUnion₂.2 ⟨a, hne, hKsub a hx⟩)⟩
  have hOdisj : Pairwise fun a b : A ↦ Disjoint (O a) (O b) := by
    intro a b hab
    rw [disjoint_left]
    intro x hxa hxb
    rcases hg₀ a b ⟨hab, x, hxa.1, hxb.1⟩ with h | h
    · exact hxa.2 (mem_iUnion₂.2 ⟨b, Finset.mem_erase.2 ⟨hab.symm, h⟩, subset_closure hxb.1⟩)
    · exact hxb.2 (mem_iUnion₂.2 ⟨a, Finset.mem_erase.2 ⟨hab, h⟩, subset_closure hxa.1⟩)
  have hKdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {a : A | (K a ∩ W).Nonempty}.Subsingleton := fun x ↦ by
    obtain ⟨W, hWo, hxW, hsub⟩ := hYdisc x
    exact ⟨W, hWo, hxW, hsub.anti fun a ⟨y, hyK, hyW⟩ ↦ ⟨y, hKsub a hyK, hyW⟩⟩
  obtain ⟨G, hGo, hKG, hGcl, hGdisc⟩ :=
    normal_discrete_expansion_of_pairwiseDisjoint
      (fun a ↦ (hKcomp a).isClosed) hKdisc hOo hKO hOdisj
  refine ⟨G, hGo, hKG, fun a ↦ (hVcomp a).of_isClosed_subset isClosed_closure
    ((hGcl a).trans (sdiff_subset.trans subset_closure)), hGdisc⟩

private lemma card_le_alephOne_of_finite_hits
    {A : Type u} {ι : Type v} (Hit : ι → Set A)
    (hHit_fin : ∀ i, (Hit i).Finite)
    (hcov : ∀ a : A, ∃ i : ι, a ∈ Hit i)
    (hι : #ι ≤ Cardinal.lift.{v, 0} (Cardinal.aleph 1)) :
    #A ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1) := by
  have hsurj : Surjective (fun p : (i : ι) × Hit i ↦ ULift.up.{v} p.2.val) := by
    rintro ⟨a⟩
    obtain ⟨i, hi⟩ := hcov a
    exact ⟨⟨i, ⟨a, hi⟩⟩, rfl⟩
  have h1 : Cardinal.lift.{v, u} #A ≤ #((i : ι) × Hit i) := by
    simpa only [Cardinal.mk_uLift] using Cardinal.mk_le_of_surjective hsurj
  have h2 : #((i : ι) × Hit i) ≤ Cardinal.lift.{u, v} #ι * ℵ₀ := by
    rw [Cardinal.mk_sigma]
    have hsum : Cardinal.sum (fun i : ι ↦ #(Hit i)) ≤
        Cardinal.sum (fun _ : ι ↦ (ℵ₀ : Cardinal.{u})) :=
      Cardinal.sum_le_sum _ _ fun i ↦
        Cardinal.le_aleph0_iff_set_countable.2 (hHit_fin i).countable
    simpa only [Cardinal.sum_const, Cardinal.lift_aleph0] using hsum
  have h3 : Cardinal.lift.{u, v} #ι * ℵ₀ ≤ Cardinal.lift.{max u v, 0} (Cardinal.aleph 1) := by
    have hι' : Cardinal.lift.{u, v} #ι ≤ Cardinal.lift.{max u v, 0} (Cardinal.aleph 1) := by
      simpa only [Cardinal.lift_lift] using Cardinal.lift_le.{u, v}.2 hι
    calc Cardinal.lift.{u, v} #ι * ℵ₀
        ≤ Cardinal.lift.{max u v, 0} (Cardinal.aleph 1) * ℵ₀ :=
          mul_le_mul_of_nonneg_right hι' (bot_le : (0 : Cardinal.{max u v}) ≤ _)
      _ = Cardinal.lift.{max u v, 0} (Cardinal.aleph 1 * ℵ₀) := by
          simp only [Cardinal.lift_mul, Cardinal.lift_aleph0]
      _ = Cardinal.lift.{max u v, 0} (Cardinal.aleph 1) := by
          rw [Cardinal.mul_eq_left (Cardinal.aleph0_le_aleph 1)
            (Cardinal.aleph0_le_aleph 1) Cardinal.aleph0_ne_zero]
  have h4 : Cardinal.lift.{v, u} #A ≤
      Cardinal.lift.{v, u} (Cardinal.lift.{u, 0} (Cardinal.aleph 1)) := by
    simpa only [Cardinal.lift_lift] using h1.trans (h2.trans h3)
  exact Cardinal.lift_le.1 h4

/-- **Peg Daniels' boundedly metacompact theorem for covers of size `≤ ℵ₁` (ZFC)**:
every normal, locally compact, Hausdorff space admitting an open cover of bounded finite order
`≤ n` by `≤ ℵ₁` sets with compact closures is paracompact. -/
theorem normal_locallyCompact_t2_boundedlyMetacompact_paracompact_of_card_le_alephOne
    (n : ℕ) {X : Type u} [TopologicalSpace X] [NormalSpace X] [LocallyCompactSpace X] [T2Space X]
    {ι : Type v} {U : ι → Set X}
    (hUo : ∀ i, IsOpen (U i))
    (hUcomp : ∀ i, IsCompact (closure (U i)))
    (hUord : ∀ x : X, ({i : ι | x ∈ U i}).encard ≤ n)
    (hUcov : (⋃ i, U i) = Set.univ)
    (hι : #ι ≤ Cardinal.lift.{v, 0} (Cardinal.aleph 1)) :
    ParacompactSpace X := by
  classical
  induction n generalizing X with
  | zero =>
    refine paracompactSpace_of_clopen_lindelof_partition (ι := PEmpty.{1}) (P := PEmpty.elim)
      (fun a ↦ a.elim) (fun a ↦ a.elim) (eq_univ_of_forall fun x ↦ ?_) (fun a ↦ a.elim)
    exfalso
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ x)
    have hpos : (1 : ℕ∞) ≤ ({k : ι | x ∈ U k}).encard :=
      Set.one_le_encard_iff_nonempty.2 ⟨i, hi⟩
    exact (lt_of_lt_of_le (by decide : (0 : ℕ∞) < 1) hpos).not_ge (hUord x)
  | succ n ih =>
    let Idx := {E : Finset ι // E.card = n + 1}
    let B (E : Idx) : Set X := ⋂ i ∈ E.val, U i
    have hBo : ∀ E, IsOpen (B E) := fun E ↦ isOpen_biInter_finset fun i _ ↦ hUo i
    have hBdisj : Pairwise fun E₁ E₂ : Idx ↦ Disjoint (B E₁) (B E₂) := by
      intro E₁ E₂ hne
      rw [disjoint_left]
      intro x hx₁ hx₂
      have hsub : ((E₁.val ∪ E₂.val : Finset ι) : Set ι) ⊆ {i : ι | x ∈ U i} := by
        intro i hi
        rcases Finset.mem_union.1 hi with h | h
        · exact mem_iInter₂.1 hx₁ i h
        · exact mem_iInter₂.1 hx₂ i h
      have hle : ((E₁.val ∪ E₂.val).card : ℕ∞) ≤ n + 1 := by
        rw [← Set.encard_coe_eq_coe_finsetCard]
        exact (Set.encard_le_encard hsub).trans (hUord x)
      have hle' : (E₁.val ∪ E₂.val).card ≤ E₁.val.card := by
        rw [E₁.property]; exact Nat.cast_le.1 hle
      have hEq1 : E₁.val = E₁.val ∪ E₂.val :=
        Finset.eq_of_subset_of_card_le Finset.subset_union_left hle'
      have hsub2 : E₂.val ⊆ E₁.val := hEq1 ▸ Finset.subset_union_right
      exact hne (Subtype.ext (Finset.eq_of_subset_of_card_le hsub2
        (by rw [E₁.property, E₂.property])).symm)
    let W : Set X := ⋃ E : Idx, B E
    have hWo : IsOpen W := isOpen_iUnion hBo
    let Yset : Set X := Wᶜ
    have hYc : IsClosed Yset := hWo.isClosed_compl
    have : NormalSpace Yset := hYc.isClosedEmbedding_subtypeVal.normalSpace
    have : LocallyCompactSpace Yset := hYc.locallyCompactSpace
    let UY : ι → Set Yset := fun i ↦ Subtype.val ⁻¹' U i
    have hUYo : ∀ i, IsOpen (UY i) := fun i ↦ (hUo i).preimage continuous_subtypeVal
    have hUYcomp : ∀ i, IsCompact (closure (UY i)) := fun i ↦ by
      have hsub : Subtype.val '' closure (UY i) ⊆ closure (U i) :=
        (image_closure_subset_closure_image continuous_subtypeVal).trans
          (closure_mono (image_preimage_subset _ _))
      have hcl : IsClosed (Subtype.val '' closure (UY i)) :=
        hYc.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_closure
      exact hYc.isClosedEmbedding_subtypeVal.isInducing.isCompact_iff.2
        ((hUcomp i).of_isClosed_subset hcl hsub)
    have hUYord : ∀ y : Yset, ({i : ι | y ∈ UY i}).encard ≤ n := fun y ↦ by
      by_contra hgt
      push Not at hgt
      have hfin : ({i : ι | y.val ∈ U i}).Finite :=
        Set.finite_of_encard_le_coe ((hUord y.val).trans_eq (by norm_cast))
      have hcard_ge : n + 1 ≤ hfin.toFinset.card := by
        have hEq : ({i : ι | y ∈ UY i}).encard = (hfin.toFinset.card : ℕ∞) := by
          rw [← Set.encard_coe_eq_coe_finsetCard, hfin.coe_toFinset]; rfl
        rw [hEq] at hgt
        exact Nat.succ_le_of_lt (Nat.cast_lt.1 hgt)
      obtain ⟨E, hEs, hEc⟩ := Finset.exists_subset_card_eq hcard_ge
      have hyB : y.val ∈ B ⟨E, hEc⟩ := mem_iInter₂.2 fun i hi ↦ hfin.mem_toFinset.1 (hEs hi)
      exact y.property (mem_iUnion.2 ⟨⟨E, hEc⟩, hyB⟩)
    have hUYcov : (⋃ i, UY i) = Set.univ := by
      refine eq_univ_of_forall fun y ↦ ?_
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ y.val)
      exact mem_iUnion.2 ⟨i, hi⟩
    have : ParacompactSpace Yset := ih hUYo hUYcomp hUYord hUYcov
    obtain ⟨A, P, Ksub, hPclopen, hPne, hPdisj, hPcov, hKcomp, hKcov⟩ :=
      clopen_sigmaCompact_partition_of_paracompact hUYo hUYcomp hUYcov
    let Y (a : A) : Set X := Subtype.val '' P a
    have hYcl : ∀ a, IsClosed (Y a) := fun a ↦
      hYc.isClosedEmbedding_subtypeVal.isClosedMap _ (hPclopen a).isClosed
    have hYdisj : Pairwise fun a b ↦ Disjoint (Y a) (Y b) := fun a b hab ↦
      disjoint_left.2 fun _ ⟨y₁, h₁, hEq1⟩ ⟨y₂, h₂, hEq2⟩ ↦
        disjoint_left.1 (hPdisj hab) h₁ (Subtype.ext (hEq2.trans hEq1.symm) ▸ h₂)
    have hYcov : (⋃ a, Y a) = Yset := by
      rw [← image_iUnion, hPcov, image_univ, Subtype.range_val]
    have hYdisc : ∀ x : X, ∃ O : Set X, IsOpen O ∧ x ∈ O ∧
        {a : A | (Y a ∩ O).Nonempty}.Subsingleton := by
      intro x
      by_cases hx : x ∈ Yset
      · obtain ⟨a₀, ha₀⟩ := mem_iUnion.1 (hPcov.symm ▸ mem_univ (⟨x, hx⟩ : Yset))
        obtain ⟨O, hOo, hOeq⟩ := isOpen_induced_iff.1 (hPclopen a₀).isOpen
        have hxO : x ∈ O := by
          have : (⟨x, hx⟩ : Yset) ∈ Subtype.val ⁻¹' O := hOeq.symm ▸ ha₀
          exact this
        refine ⟨O, hOo, hxO, ?_⟩
        rintro a₁ ⟨_, ⟨⟨z₁, hz₁⟩, hz₁P, rfl⟩, hy₁O⟩ a₂ ⟨_, ⟨⟨z₂, hz₂⟩, hz₂P, rfl⟩, hy₂O⟩
        have h1 : (⟨z₁, hz₁⟩ : Yset) ∈ P a₀ := hOeq ▸ hy₁O
        have h2 : (⟨z₂, hz₂⟩ : Yset) ∈ P a₀ := hOeq ▸ hy₂O
        have heq1 : a₁ = a₀ := by_contra fun h ↦ disjoint_left.1 (hPdisj h) hz₁P h1
        have heq2 : a₂ = a₀ := by_contra fun h ↦ disjoint_left.1 (hPdisj h) hz₂P h2
        exact heq1.trans heq2.symm
      · refine ⟨W, hWo, not_not.1 hx, fun a ⟨y, hyY, hyW⟩ _ _ ↦ ?_⟩
        have hyYs : y ∈ Yset := hYcov ▸ mem_iUnion.2 ⟨a, hyY⟩
        exact (hyYs hyW).elim
    have hYlf : LocallyFinite Y := fun x ↦ by
      obtain ⟨O, hOo, hxO, hsub⟩ := hYdisc x
      exact ⟨O, hOo.mem_nhds hxO, hsub.finite⟩
    have hAcard : #A ≤ Cardinal.lift.{u, 0} (Cardinal.aleph 1) :=
      card_le_alephOne_of_finite_hits (fun i ↦ {a : A | (closure (U i) ∩ Y a).Nonempty})
        (fun i ↦ locallyFinite_finite_inter_compact hYlf (hUcomp i))
        (fun a ↦ by
          obtain ⟨y, hy⟩ := hPne a
          obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov.symm ▸ mem_univ y.val)
          exact ⟨i, y.val, subset_closure hi, y, hy, rfl⟩)
        hι
    have hsep : ∀ m : ℕ, ∃ G : A → Set X, (∀ a, IsOpen (G a)) ∧
        (∀ a, Subtype.val '' Ksub a m ⊆ G a) ∧
        (∀ a, IsCompact (closure (G a))) ∧
        (∀ x : X, ∃ O : Set X, IsOpen O ∧ x ∈ O ∧ {a : A | (G a ∩ O).Nonempty}.Subsingleton) :=
      fun m ↦ bounded_order_separate_sigmaCompact_level hUo hUcomp hUord hAcard hYcl hYdisj hYdisc
        hYcov (fun a ↦ (hKcomp a m).image continuous_subtypeVal)
        (fun a ↦ image_mono (hKcov a ▸ subset_iUnion (Ksub a) m))
        (fun _ _ _ ↦ hUcov.symm ▸ mem_univ _)
    choose G hGo hKG hGcomp hGdisc using hsep
    let Gall : Set X := ⋃ (m : ℕ) (a : A), G m a
    have hGallo : IsOpen Gall := isOpen_iUnion fun m ↦ isOpen_iUnion fun a ↦ hGo m a
    have hYsubG : Yset ⊆ Gall := by
      intro x hx
      rw [← hYcov] at hx
      obtain ⟨a, y, hyP, rfl⟩ := mem_iUnion.1 hx
      obtain ⟨m, hym⟩ := mem_iUnion.1 ((hKcov a).symm ▸ hyP)
      exact mem_iUnion.2 ⟨m, mem_iUnion.2 ⟨a, hKG m a ⟨y, hym, rfl⟩⟩⟩
    let L (E : Idx) : Set X := Gallᶜ ∩ B E
    have hLc : ∀ E, IsClosed (L E) := fun E ↦ by
      rw [← isOpen_compl_iff]
      have hEq : (L E)ᶜ = Gall ∪ ⋃ (E' : Idx) (_ : E' ≠ E), B E' := by
        ext x
        simp only [L, mem_compl_iff, mem_inter_iff, not_and, mem_union, mem_iUnion]
        constructor
        · intro h
          by_cases hxG : x ∈ Gall
          · exact Or.inl hxG
          · right
            have hxW : x ∈ W := not_not.1 fun hxY ↦ hxG (hYsubG hxY)
            obtain ⟨E', hxE'⟩ := mem_iUnion.1 hxW
            exact ⟨E', fun hEq ↦ h hxG (hEq ▸ hxE'), hxE'⟩
        · rintro (hxG | ⟨E', hne, hxE'⟩) hxnotG hxE
          · exact hxnotG hxG
          · exact disjoint_left.1 (hBdisj hne) hxE' hxE
      rw [hEq]
      exact hGallo.union (isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ hBo _)
    have hLdisc : ∀ x : X, ∃ O : Set X, IsOpen O ∧ x ∈ O ∧
        {E : Idx | (L E ∩ O).Nonempty}.Subsingleton := by
      intro x
      by_cases hxG : x ∈ Gall
      · exact ⟨Gall, hGallo, hxG, fun E ⟨y, hyL, hyG⟩ _ _ ↦ (hyL.1 hyG).elim⟩
      · have hxW : x ∈ W := not_not.1 fun hxY ↦ hxG (hYsubG hxY)
        obtain ⟨E₀, hxE₀⟩ := mem_iUnion.1 hxW
        refine ⟨B E₀, hBo E₀, hxE₀, fun E₁ ⟨y₁, hy₁L, hy₁B⟩ E₂ ⟨y₂, hy₂L, hy₂B⟩ ↦ ?_⟩
        have h1 : E₁ = E₀ := by_contra fun h ↦ disjoint_left.1 (hBdisj h) hy₁L.2 hy₁B
        have h2 : E₂ = E₀ := by_contra fun h ↦ disjoint_left.1 (hBdisj h) hy₂L.2 hy₂B
        exact h1.trans h2.symm
    obtain ⟨H, hHo, hLH, hHcl, hHdisc⟩ := normal_discrete_expansion_of_pairwiseDisjoint
      hLc hLdisc hBo (fun _ ↦ inter_subset_right) hBdisj
    have hHcomp : ∀ E : Idx, IsCompact (closure (H E)) := fun E ↦ by
      obtain ⟨i₀, hi₀⟩ := Finset.card_pos.1 (by rw [E.property]; omega)
      exact (hUcomp i₀).of_isClosed_subset isClosed_closure
        ((hHcl E).trans fun x hx ↦ subset_closure (mem_iInter₂.1 hx i₀ hi₀))
    let ιFin : ℕ → Type (max u v)
      | 0 => ULift.{u} Idx
      | _ + 1 => ULift.{v} A
    let UFin : ∀ k : ℕ, ιFin k → Set X
      | 0, E => H E.down
      | m + 1, a => G m a.down
    refine paracompactSpace_of_sigmaDiscrete_compactClosure (ι := ιFin) (U := UFin)
      (fun k ↦ by
        cases k with
        | zero => exact fun E ↦ hHo E.down
        | succ m => exact fun a ↦ hGo m a.down)
      (fun k ↦ by
        cases k with
        | zero => exact fun E ↦ hHcomp E.down
        | succ m => exact fun a ↦ hGcomp m a.down)
      (fun k x ↦ by
        cases k with
        | zero =>
          obtain ⟨O, hOo, hxO, hsub⟩ := hHdisc x
          exact ⟨O, hOo, hxO, fun E₁ h₁ E₂ h₂ ↦ ULift.ext (hsub h₁ h₂)⟩
        | succ m =>
          obtain ⟨O, hOo, hxO, hsub⟩ := hGdisc m x
          exact ⟨O, hOo, hxO, fun a₁ h₁ a₂ h₂ ↦ ULift.ext (hsub h₁ h₂)⟩)
      (eq_univ_of_forall fun x ↦ ?_)
    by_cases hxG : x ∈ Gall
    · obtain ⟨m, hm⟩ := mem_iUnion.1 hxG
      obtain ⟨a, ha⟩ := mem_iUnion.1 hm
      exact mem_iUnion.2 ⟨m + 1, mem_iUnion.2 ⟨⟨a⟩, ha⟩⟩
    · have hxW : x ∈ W := not_not.1 fun hxY ↦ hxG (hYsubG hxY)
      obtain ⟨E, hxE⟩ := mem_iUnion.1 hxW
      exact mem_iUnion.2 ⟨0, mem_iUnion.2 ⟨⟨E⟩, hLH E ⟨hxG, hxE⟩⟩⟩

end BoundedlyMetacompact

end TopologyByExample.CompactHausdorff
