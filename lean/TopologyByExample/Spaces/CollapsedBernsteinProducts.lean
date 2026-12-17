/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.FactorTransfers
public import TopologyByExample.Theorems.CountableOpenOrbits
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.InseparableActions
public import TopologyByExample.Theorems.LeafBundle017
public import TopologyByExample.Theorems.LeafBundle018
public import TopologyByExample.Theorems.LeafBundle032
public import TopologyByExample.Theorems.ScatteredActions
public import TopologyByExample.Theorems.SquareCompactOpen
public import TopologyByExample.Theorems.TinyBundle027
public import TopologyByExample.Theorems.TinyBundle037
public import TopologyByExample.Theorems.BlockWords
public import TopologyByExample.Theorems.LeafBundle015
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.NetworkValues
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.TinyBundle019
public import TopologyByExample.Theorems.TinyBundle036
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.Separation

/-!
# Products of the collapsed Bernstein set

Each row consists of points approaching a collapsed point in the first factor
paired with an infinite closed discrete subset of a small neighbourhood in the
second. The rows accumulate at a point not reached by sequences. In a convergent
sequence the second coordinates meet only finitely many entries per row, while
the first coordinates of any such selection form a closed discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample

section

variable {X Y : Type*} [MetricSpace X] [TopologicalSpace Y] [T3Space Y]
    [SecondCountableTopology Y] {D : Set X}

private theorem small_rows (hDc : IsClosed D) (hDd : IsDiscrete D)
    (e : ℕ ↪ D) : LocallyFinite fun n ↦ Metric.ball (e n : X) (1 / (n + 1)) := by
  intro y
  have : ∃ r > 0, ∀ z ∈ D, dist z y < r → z = y := by
    by_cases hy : y ∈ D
    · have : IsOpen ({(⟨y, hy⟩ : D)} : Set D) := by
        have := hDd.to_subtype
        exact isOpen_discrete _
      obtain ⟨U, hUo, hU⟩ := isOpen_induced_iff.1 this
      have hyU : y ∈ U := by
        have : (⟨y, hy⟩ : D) ∈ ((↑) : D → X) ⁻¹' U := by rw [hU]; rfl
        exact this
      obtain ⟨r, hr, hrU⟩ := Metric.isOpen_iff.1 hUo y hyU
      refine ⟨r, hr, fun z hz hzr ↦ ?_⟩
      have : (⟨z, hz⟩ : D) ∈ ((↑) : D → X) ⁻¹' U := hrU hzr
      rw [hU] at this
      exact congrArg Subtype.val this
    · obtain ⟨r, hr, hrD⟩ := Metric.isOpen_iff.1 hDc.isOpen_compl y hy
      exact ⟨r, hr, fun z hz hzr ↦ absurd hz (hrD hzr)⟩
  obtain ⟨r, hr, hrD⟩ := this
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hr)
  refine ⟨Metric.ball y (r / 2), Metric.ball_mem_nhds _ (half_pos hr), ?_⟩
  have hsub : {n | (e n : X) = y}.Subsingleton := fun n hn m hm ↦
    e.injective (Subtype.ext (hn.trans hm.symm))
  refine ((finite_lt_nat N).union hsub.finite).subset ?_
  rintro n ⟨x, hx, hxn⟩
  by_cases hnN : n < N
  · exact Or.inl hnN
  · right
    have hNn : (N : ℝ) ≤ n := by exact_mod_cast not_lt.1 hnN
    have h1 : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    refine hrD _ (e n).property ?_
    calc dist (e n : X) y ≤ dist (e n : X) x + dist x y := dist_triangle _ _ _
      _ < r / 2 + r / 2 := by
        refine add_lt_add ?_ (Metric.mem_ball.1 hxn)
        rw [dist_comm]
        exact (Metric.mem_ball.mp hx).trans_le (h1.trans hN.le)
      _ = r := add_halves r

private theorem discrete_row {y : Y} {V : Set Y} (hv : V ∈ 𝓝 y)
    (hy : ∀ K : Set Y, IsCompact K → K ∉ 𝓝 y) :
    ∃ t : ℕ → Y, (∀ m, t m ∈ V) ∧ ∀ K : Set Y, IsCompact K → (t ⁻¹' K).Finite := by
  obtain ⟨W, hw, hc, hs⟩ := exists_mem_nhds_isClosed_subset hv
  have hn : ¬CompactSpace W := fun h ↦ hy W (isCompact_iff_compactSpace.mpr h) hw
  obtain ⟨E, hi, he, hd⟩ := exists_infinite_closed_discrete_of_not_compact W hn
  let e := hi.natEmbedding
  let f (m : ℕ) := (e m).val
  refine ⟨fun m ↦ (f m).val, fun m ↦ hs (f m).property, fun K hk ↦ ?_⟩
  have hu := hc.isClosedEmbedding_subtypeVal.isCompact_preimage hk
  have hf := (hu.inter_right he).finite (hd.mono inter_subset_right)
  have hinj : Injective f := Subtype.val_injective.comp e.injective
  exact (hf.preimage hinj.injOn).subset fun m hm ↦ ⟨hm,(e m).property⟩

private theorem sequences [PerfectSpace X] (hDd : IsDiscrete D)
    (e : ℕ ↪ D) :
    ∃ x : ℕ → ℕ → X, (∀ n m, x n m ∉ D) ∧
      (∀ n, Tendsto (x n) atTop (𝓝 (e n : X))) ∧
      ∀ n m, x n m ∈ Metric.ball (e n : X) (1 / (n + 1)) := by
  have h (n : ℕ) : (e n : X) ∈ closure
      (Dᶜ ∩ Metric.ball (e n : X) (1 / (n + 1))) := by
    have he : (e n : X) ∈ closure Dᶜ := by
      rw [closure_compl, interior_eq_empty_of_isDiscrete hDd]
      simp
    exact mem_closure_iff_nhds.mpr fun s hs ↦ by
      obtain ⟨z, ⟨hz, hb⟩, hD⟩ := mem_closure_iff_nhds.mp he _
        (inter_mem hs (Metric.ball_mem_nhds _ (show 0 < (1 : ℝ) / (n + 1) by positivity)))
      exact ⟨z,hz,hD,hb⟩
  choose x hx he using fun n ↦ mem_closure_iff_seq_limit.mp (h n)
  exact ⟨x, fun n m ↦ (hx n m).1, he, fun n m ↦ (hx n m).2⟩

omit [SecondCountableTopology Y] in
private theorem rows_seqClosed (hc : IsClosed D)
    (x : ℕ → ℕ → X) (t : ℕ → ℕ → Y) (hx : ∀ n m, x n m ∉ D)
    (hl : LocallyFinite fun n ↦ range (x n))
    (ht : ∀ n K, IsCompact K → (t n ⁻¹' K).Finite) :
    IsSeqClosed (range fun p : ℕ × ℕ ↦ (Collapse.mk D (x p.1 p.2), t p.1 p.2)) := by
  intro u y hu hy
  have : T1Space (Collapse D) := Collapse.t1Space hc
  let q := Collapse.mk D
  let K := insert y.2 (range fun j ↦ (u j).2)
  have hk : IsCompact K := hy.snd_nhds.isCompact_insert_range
  let M (n) := t n ⁻¹' K
  let F (n) := (x n '' M n) \ (q ⁻¹' {y.1})
  have hf : IsClosed (⋃ n, F n) := by
    refine (hl.subset fun n ↦ ?_).isClosed_iUnion fun n ↦
      (((ht n K hk).image (x n)).sdiff).isClosed
    exact sdiff_subset.trans (image_subset_range _ _)
  have hg : y.1 ∉ q '' (⋃ n, F n) := by
    rintro ⟨w,hw,he⟩
    obtain ⟨n,hn⟩ := mem_iUnion.mp hw
    exact hn.2 he
  have he : ∀ᶠ j in atTop, (u j).1 = y.1 := by
    filter_upwards [hy.fst_nhds.eventually
      ((Collapse.isClosedMap_mk hc _ hf).isOpen_compl.mem_nhds hg)]
      with j hj
    obtain ⟨⟨n,m⟩,hn⟩ := hu j
    have hm : m ∈ M n := show t n m ∈ K from
      (show (u j).2 = t n m from (congrArg Prod.snd hn).symm) ▸
        mem_insert_of_mem _ (mem_range_self j)
    by_contra hne
    exact hj ⟨x n m, mem_iUnion.mpr ⟨n,mem_image_of_mem _ hm, fun h ↦
      hne ((congrArg Prod.fst hn).symm.trans h)⟩,congrArg Prod.fst hn⟩
  obtain ⟨j,hj⟩ := he.exists
  obtain ⟨⟨a,b⟩,hab⟩ := hu j
  have hq : q (x a b) = y.1 := (congrArg Prod.fst hab).trans hj
  let N := {n | x a b ∈ range (x n)}
  have hn : N.Finite := by
    obtain ⟨U,hU,hf⟩ := hl (x a b)
    exact hf.subset fun n h ↦ ⟨_,h,mem_of_mem_nhds hU⟩
  let R (n : ℕ) (m : ℕ) := (q (x n m), t n m)
  have hR := hn.biUnion fun n _ ↦ (ht n K hk).image (R n)
  have hmem : y ∈ ⋃ n ∈ N, R n '' M n := by
    apply hR.isClosed.mem_of_tendsto hy
    filter_upwards [he] with i hi
    obtain ⟨⟨n,m⟩,h⟩ := hu i
    have hm : m ∈ M n := show t n m ∈ K from
      (show (u i).2 = t n m from (congrArg Prod.snd h).symm) ▸
        mem_insert_of_mem _ (mem_range_self i)
    have h' : q (x n m) = q (x a b) := (congrArg Prod.fst h).trans (hi.trans hq.symm)
    exact mem_biUnion (show n ∈ N from
      ⟨m, Collapse.eq_of_mk_eq_mk_of_notMem h' (hx n m)⟩) ⟨m,hm,h⟩
  obtain ⟨n,_,m,_,h⟩ := mem_iUnion₂.mp hmem
  exact ⟨(n,m),h⟩

/-- A closed discrete collapse obstructs sequentiality in products with non-σ-compact
second countable regular Hausdorff spaces. -/
theorem Collapse.not_sequential_prod [PerfectSpace X] (hi : D.Infinite) (hc : IsClosed D)
    (hd : IsDiscrete D) (hs : ¬SigmaCompactSpace Y) : ¬SequentialSpace (Collapse D × Y) := by
  intro h
  obtain ⟨y,_,hy⟩ := HomeoGroups.exists_not_mem_nhds_compact_of_not_sigmaCompact hs finite_empty
  obtain ⟨V,hv⟩ := (𝓝 y).exists_antitone_basis
  choose t ht hk using fun n ↦ discrete_row (hv.mem n) hy
  let e := hi.natEmbedding
  obtain ⟨x,hx,hlim,hb⟩ := sequences hd e
  have hl : LocallyFinite fun n ↦ range (x n) :=
    (small_rows hc hd e).subset fun n ↦ range_subset_iff.mpr (hb n)
  have hcl := isSeqClosed_iff_isClosed.mp (rows_seqClosed hc x t hx hl hk)
  let q := Collapse.mk D
  have hm : (q (e 0),y) ∈ closure (range fun p : ℕ × ℕ ↦ (q (x p.1 p.2),t p.1 p.2)) := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨L,hL,R,hR,hsub⟩ := mem_nhds_prod_iff.mp hu
    obtain ⟨n,_,hn⟩ := hv.toHasBasis.mem_iff.mp hR
    have he : q (e n) = q (e 0) := Collapse.mk_eq_mk_of_mem (e n).property (e 0).property
    have hq : Tendsto (q ∘ x n) atTop (𝓝 (q (e 0))) := by
      rw [← he]
      exact (Collapse.continuous_mk.tendsto _).comp (hlim n)
    obtain ⟨m,hm⟩ := (hq.eventually hL).exists
    exact ⟨_,hsub (mk_mem_prod hm (hn (ht n m))),⟨(n,m),rfl⟩⟩
  obtain ⟨⟨n,m⟩,he⟩ := hcl.closure_subset hm
  exact hx n m (Collapse.mem_of_mk_eq_mk_of_mem (congrArg Prod.fst he) (e 0).property)

end

namespace CollapsedBernstein

local notation "B" => BernsteinPlane.carrier

private theorem data_set :
    collapsedSet.Infinite ∧ IsClosed collapsedSet ∧ IsDiscrete collapsedSet :=
  exists_set.choose_spec

private theorem nontrivial_base : Nontrivial B := by
  rw [← Cardinal.one_lt_iff_nontrivial, BernsteinPlane.cardinal_carrier]
  exact Cardinal.one_lt_aleph0.trans_le Cardinal.aleph0_le_continuum

/-- The product with the original Bernstein set fails sequentiality. -/
theorem not_sequential_prod : ¬ SequentialSpace (Space × B) := by
  have := nontrivial_base
  have : ConnectedSpace B := ⟨inferInstance⟩
  exact Collapse.not_sequential_prod data_set.1 data_set.2.1 data_set.2.2
    BernsteinPlane.not_sigmaCompactSpace

private theorem closed_piece :
    ∃ F : Set B, IsClosed F ∧ Disjoint F collapsedSet ∧ ¬SigmaCompactSpace F := by
  obtain ⟨U,ho,he⟩ := data_set.2.1.isGδ.eq_iInter_nat
  by_contra! h
  have hs (n) : IsSigmaCompact (U n)ᶜ := by
    have hd : Disjoint (U n)ᶜ collapsedSet :=
      disjoint_left.mpr fun _ hn hx ↦ hn (mem_iInter.mp (he ▸ hx) n)
    exact isSigmaCompact_iff_sigmaCompactSpace.mpr (h _ (ho n).isClosed_compl hd)
  have hc : IsSigmaCompact collapsedSet := by
    suffices IsSigmaCompact (⋃ i ∈ collapsedSet, {i}) by simpa using this
    exact isSigmaCompact_biUnion countable_collapsedSet fun _ _ ↦ isCompact_singleton.isSigmaCompact
  have ht : IsSigmaCompact collapsedSetᶜ := by
    rw [he, compl_iInter]
    exact isSigmaCompact_iUnion _ hs
  apply BernsteinPlane.not_sigmaCompactSpace
  obtain ⟨A,ha,hA⟩ := hc
  obtain ⟨T,ht,hT⟩ := ht
  refine ⟨fun n ↦ A n ∪ T n, fun n ↦ (ha n).union (ht n), ?_⟩
  rw [iUnion_union_distrib, hA, hT, union_compl_self]

/-- The square contains a closed copy of a product with a non-σ-compact metric factor. -/
theorem not_sequential_square : ¬SequentialSpace (Space × Space) := by
  intro h
  obtain ⟨F,hF,hd,hs⟩ := closed_piece
  let f : F → Space := fun x ↦ Collapse.mk collapsedSet x.val
  have hf : IsClosedEmbedding f := by
    refine IsClosedEmbedding.of_continuous_injective_isClosedMap
      (Collapse.continuous_mk.comp continuous_subtypeVal) ?_
      ((Collapse.isClosedMap_mk data_set.2.1).comp hF.isClosedEmbedding_subtypeVal.isClosedMap)
    exact fun x _ he ↦ Subtype.ext (Collapse.eq_of_mk_eq_mk_of_notMem he
      (hd.notMem_of_mem_left x.property))
  have := nontrivial_base
  have : ConnectedSpace B := ⟨inferInstance⟩
  exact Collapse.not_sequential_prod data_set.1 data_set.2.1 data_set.2.2 hs
    (PointExtension.sequential_closed (IsClosedEmbedding.id.prodMap hf))

private theorem image_properties {Y : Type} [TopologicalSpace Y] [RegularSpace Y]
    {f : B × B → Y} (hf : Continuous f) (hs : Surjective f) :
    PerfectlyNormalSpace Y ∧ CountablyTightSpace Y ∧ LindelofSpace Y := by
  have : CountableNetwork Y :=
    CountableNetwork.of_two_pieces hf hf (by rw [hs.range_eq, union_self])
  have := CountableNetwork.hereditarilySeparable (X := Y)
  have := CountableNetwork.hereditarilyLindelof (X := Y)
  exact ⟨perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace,
    CompactHausdorff.hereditarilySeparable_countablyTight, inferInstance⟩

/-- The product has a countable network inherited from the square of the Bernstein set. -/
theorem prod_properties : PerfectlyNormalSpace (Space × B) ∧ CountablyTightSpace (Space × B) ∧
    LindelofSpace (Space × B) :=
  image_properties (Collapse.continuous_mk.prodMap continuous_id)
    (Collapse.surjective_mk.prodMap surjective_id)

/-- The square has a countable network inherited from the square of the Bernstein set. -/
theorem square_properties :
    PerfectlyNormalSpace (Space × Space) ∧ CountablyTightSpace (Space × Space) ∧
      LindelofSpace (Space × Space) :=
  image_properties (Collapse.continuous_mk.prodMap Collapse.continuous_mk)
    (Collapse.surjective_mk.prodMap Collapse.surjective_mk)

end CollapsedBernstein
end TopologyByExample
