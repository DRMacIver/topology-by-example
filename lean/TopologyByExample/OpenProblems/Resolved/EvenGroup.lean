/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.Resolved.EDSubgroups
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.SparseTwin008
import TopologyByExample.Theorems.TinyBundle009

/-!
# A separable extremally disconnected group with a large closed discrete subset

Under the Continuum Hypothesis there is an extremally disconnected Hausdorff topology on the
Boolean group `Q ⊕ H`, where `Q` is countable and dense and `H` has a basis `x_ξ`, `ξ < ω₁`, whose
tails generate the neighbourhoods of `0` in `H`. This is a construction in the style of V. Malykhin.

Let `G` be the subgroup of the elements whose component in `H` is the sum of an even number of
basis elements. It contains `Q`, so it is dense and separable, and it is extremally disconnected.
The elements `x₀ + x_ξ` with `ξ ≠ 0` form a closed discrete subset of `G` which has the size of the
continuum: in the large group their only accumulation point is `x₀`, which does not belong to `G`.
By the lemma of F. B. Jones `G` is not normal, and by a similar argument of W. G. Fleissner it is
not countably paracompact. Since `G` is separable, it is not metacompact. Finally `0` belongs to the
closure of the set of the other elements of `H ∩ G`, but not to the closure of a countable subset of
it. So `G` is not countably tight.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.EvenGroup

open ExtremallyDisconnectedSubgroups

variable {I : Type}

/-- The parity of the number of basis elements in the second component. -/
def parity : Prd I →+ ZMod 2 :=
  (Finsupp.liftAddHom fun _ : I ↦ AddMonoidHom.id (ZMod 2)).comp (AddMonoidHom.snd _ _)

theorem parity_single (q : ℕ →₀ ZMod 2) (i : I) : parity (q, Finsupp.single i 1) = 1 := by
  simp [parity]

/-- The subgroup of even elements. -/
def even (I : Type) : AddSubgroup (Prd I) := parity.ker

theorem mem_even {g : Prd I} : g ∈ even I ↔ parity g = 0 := Iff.rfl

theorem fst_mem_even (q : ℕ →₀ ZMod 2) : ((q, 0) : Prd I) ∈ even I := by
  simp [mem_even, parity]

theorem pair_mem_even (i j : I) :
    ((0, Finsupp.single i 1 + Finsupp.single j 1) : Prd I) ∈ even I := by
  have h : ((0, Finsupp.single i 1 + Finsupp.single j 1) : Prd I) =
      (0, Finsupp.single i 1) + (0, Finsupp.single j 1) := Prod.ext (add_zero _).symm rfl
  rw [mem_even, h, map_add, parity_single, parity_single]
  decide

variable [LinearOrder I] {u : I → Set (ℕ →₀ ZMod 2)} {K : I → AddSubgroup (Prd I)}
  [TopologicalSpace (Prd I)] [IsTopologicalAddGroup (Prd I)]

/-- The countable subgroup is dense in the even subgroup. -/
theorem separable (hN : ∀ O : Set (Prd I), O ∈ 𝓝 0 ↔
      ∃ (n : ℕ) (F : Finset I), (nbd K n F : Set (Prd I)) ⊆ O)
    (hK : ∀ i, Good u i K (K i)) : SeparableSpace (even I) := by
  refine ⟨range fun q : ℕ →₀ ZMod 2 ↦ (⟨(q, 0), fst_mem_even q⟩ : even I), countable_range _,
    fun g ↦ mem_closure_iff_nhds.mpr fun O hO ↦ ?_⟩
  obtain ⟨V, hV, hVO⟩ := (mem_nhds_subtype _ _ _).mp hO
  obtain ⟨q, -, hq⟩ := exists_mem_open hN hK hV
  exact ⟨⟨(q, 0), fst_mem_even q⟩, hVO hq, q, rfl⟩

/-- The even subgroup is extremally disconnected. -/
theorem extremallyDisconnected_even [ExtremallyDisconnected (Prd I)]
    (hN : ∀ O : Set (Prd I), O ∈ 𝓝 0 ↔
      ∃ (n : ℕ) (F : Finset I), (nbd K n F : Set (Prd I)) ⊆ O)
    (hK : ∀ i, Good u i K (K i)) : ExtremallyDisconnected (even I) := by
  refine ExtremallyDisconnected.of_isInducing_of_denseRange (f := ((↑) : even I → Prd I))
    .subtypeVal fun g ↦ mem_closure_iff_nhds.mpr fun O hO ↦ ?_
  obtain ⟨q, -, hq⟩ := exists_mem_open hN hK hO
  exact ⟨(q, 0), hq, ⟨(q, 0), fst_mem_even q⟩, rfl⟩

omit [TopologicalSpace (Prd I)] [IsTopologicalAddGroup (Prd I)] in
/-- An element of the second factor with trace in a chosen subgroup vanishes on an initial
segment. -/
theorem cut_eq_zero (hK : ∀ i, Good u i K (K i)) {i : I} {g : Prd I} (h : cut i g ∈ K i)
    (h1 : g.1 = 0) : cut i g = 0 := by
  by_contra hne
  exact (hK i).fst_ne _ h hne h1

/-- The set of all sums of a fixed basis element and another one is closed and discrete. -/
theorem exists_closed_discrete [T2Space (Prd I)] (hI : #I = (ℵ₁ : Cardinal.{0}))
    (hi : ∀ S : Set I, S.Countable → ∃ i, ∀ s ∈ S, s < i)
    (hN : ∀ O : Set (Prd I), O ∈ 𝓝 0 ↔
      ∃ (n : ℕ) (F : Finset I), (nbd K n F : Set (Prd I)) ⊆ O)
    (hK : ∀ i, Good u i K (K i)) :
    ∃ s : Set (even I), IsClosed s ∧ IsDiscrete s ∧ (ℵ₁ : Cardinal.{0}) ≤ #s := by
  obtain ⟨o, -⟩ := hi ∅ countable_empty
  let d (i : I) : even I := ⟨(0, Finsupp.single o 1 + Finsupp.single i 1), pair_mem_even o i⟩
  have hd : Function.Injective d := fun i j h ↦ by
    have h1 : Finsupp.single o (1 : ZMod 2) + Finsupp.single i 1 =
        Finsupp.single o 1 + Finsupp.single j 1 := congrArg (fun g : even I ↦ g.val.2) h
    exact (Finsupp.single_left_inj one_ne_zero).mp (add_left_cancel h1)
  have key (g : even I) : ∃ U ∈ 𝓝 g, (U ∩ range d).Subsingleton := by
    by_cases h1 : g.val.1 = 0
    · obtain ⟨m, hm⟩ := hi (insert o (g.val.2.support : Set I))
        (g.val.2.support.countable_toSet.insert o)
      have hU : {x : even I | -g.val + x.val ∈ nbd K 0 {m}} ∈ 𝓝 g := by
        have h2 : {x : Prd I | -g.val + x ∈ nbd K 0 {m}} ∈ 𝓝 g.val := by
          rw [SubgroupTopology.mem_nhds_iff_add]
          refine (hN _).2 ⟨0, {m}, fun x hx ↦ ?_⟩
          change -g.val + (g.val + x) ∈ nbd K 0 {m}
          rwa [neg_add_cancel_left]
        exact continuous_subtypeVal.continuousAt.preimage_mem_nhds h2
      have h3 {i : I} (hd : -g.val + (d i).val ∈ nbd K 0 {m}) :
          i < m ∧ ∀ j < m, g.val.2 j = (d i).val.2 j := by
        have h4 := cut_eq_zero hK (hd.2 m (Finset.mem_singleton_self m)) <| by
          change -g.val.1 + 0 = 0
          rw [h1, neg_zero, add_zero]
        have h5 : ∀ j < m, g.val.2 j = (d i).val.2 j := fun j hj ↦ by
          have h6 : (cut m (-g.val + (d i).val)).2 j = 0 := by rw [h4]; rfl
          rw [cut_snd_of_lt hj] at h6
          exact neg_add_eq_zero.1 h6
        refine ⟨?_, h5⟩
        by_contra him
        have h7 : g.val = (0, Finsupp.single o 1) := by
          refine Prod.ext h1 (Finsupp.ext fun j ↦ ?_)
          by_cases hj : j < m
          · rw [h5 j hj]
            change (Finsupp.single o 1 + Finsupp.single i 1 : I →₀ ZMod 2) j =
              (Finsupp.single o 1 : I →₀ ZMod 2) j
            rw [Finsupp.add_apply, Finsupp.single_eq_of_ne (hj.trans_le (not_lt.mp him)).ne,
              add_zero]
          · have h8 : j ∉ g.val.2.support := fun h ↦ hj (hm j (Or.inr (Finset.mem_coe.mpr h)))
            rw [Finsupp.notMem_support_iff.mp h8]
            exact (Finsupp.single_eq_of_ne ((hm o (Or.inl rfl)).trans_le (not_lt.mp hj)).ne').symm
        have h8 := mem_even.mp g.property
        rw [h7, parity_single] at h8
        exact one_ne_zero h8
      refine ⟨_, hU, ?_⟩
      rintro _ ⟨hx, i, rfl⟩ _ ⟨hy, j, rfl⟩
      obtain ⟨him, h4⟩ := h3 hx
      obtain ⟨hjm, h5⟩ := h3 hy
      congr 1
      have h6 : (Finsupp.single o 1 + Finsupp.single i 1 : I →₀ ZMod 2) i =
          (Finsupp.single o 1 + Finsupp.single j 1 : I →₀ ZMod 2) i :=
        (h4 i him).symm.trans (h5 i him)
      rw [Finsupp.add_apply, Finsupp.add_apply, Finsupp.single_eq_same] at h6
      by_contra hij
      rw [Finsupp.single_eq_of_ne hij] at h6
      exact one_ne_zero (add_left_cancel h6)
    · obtain ⟨k, hk⟩ := Finsupp.ne_iff.1 h1
      have hU : {x : even I | -g.val + x.val ∈ nbd K (k + 1) ∅} ∈ 𝓝 g := by
        have h2 : {x : Prd I | -g.val + x ∈ nbd K (k + 1) ∅} ∈ 𝓝 g.val := by
          rw [SubgroupTopology.mem_nhds_iff_add]
          refine (hN _).2 ⟨k + 1, ∅, fun x hx ↦ ?_⟩
          change -g.val + (g.val + x) ∈ nbd K (k + 1) ∅
          rwa [neg_add_cancel_left]
        exact continuous_subtypeVal.continuousAt.preimage_mem_nhds h2
      refine ⟨_, hU, ?_⟩
      rintro _ ⟨hx, i, rfl⟩
      have h2 : -g.val.1 k + 0 = 0 := hx.1 k k.lt_succ_self
      rw [add_zero, neg_eq_zero] at h2
      exact absurd h2 hk
  have h1 : IsClosed (range d) ∧ IsDiscrete (range d) := by
    refine isClosed_and_discrete_iff.mpr fun g ↦ disjoint_principal_right.mpr ?_
    obtain ⟨U, hU, hs⟩ := key g
    have h2 : ((U ∩ range d) \ {g}).Finite := hs.finite.subset sdiff_subset
    refine mem_nhdsWithin.mpr ⟨_, h2.isClosed.isOpen_compl.inter isOpen_interior,
      ⟨fun h ↦ h.2 rfl, mem_interior_iff_mem_nhds.mpr hU⟩, ?_⟩
    rintro x ⟨⟨h3, h4⟩, h5⟩ h6
    exact h3 ⟨⟨interior_subset h4, h6⟩, h5⟩
  exact ⟨range d, h1.1, h1.2, by rw [mk_range_eq d hd, hI]⟩

omit [IsTopologicalAddGroup (Prd I)] in
/-- The even subgroup is not countably tight. -/
theorem not_countablyTight (hi : ∀ S : Set I, S.Countable → ∃ i, ∀ s ∈ S, s < i)
    (hN : ∀ O : Set (Prd I), O ∈ 𝓝 0 ↔
      ∃ (n : ℕ) (F : Finset I), (nbd K n F : Set (Prd I)) ⊆ O)
    (hK : ∀ i, Good u i K (K i)) : ¬ CountablyTightSpace (even I) := by
  intro h
  let A : Set (even I) := {g | g.val.1 = 0 ∧ g.val ≠ 0}
  have h0 : (0 : even I) ∈ closure A := by
    refine mem_closure_iff_nhds.mpr fun O hO ↦ ?_
    obtain ⟨V, hV, hVO⟩ := (mem_nhds_subtype _ _ _).mp hO
    obtain ⟨n, F, hF⟩ := (hN _).mp hV
    obtain ⟨i, hi1⟩ := hi (F : Set I) F.countable_toSet
    obtain ⟨j, hj⟩ := hi {i} (countable_singleton i)
    have hij : i < j := hj i rfl
    refine ⟨⟨(0, Finsupp.single i 1 + Finsupp.single j 1), pair_mem_even i j⟩,
      hVO (hF ⟨fun _ _ ↦ rfl, fun k hk ↦ ?_⟩), rfl, fun h1 ↦ ?_⟩
    · have h2 : cut k ((0, Finsupp.single i 1 + Finsupp.single j 1) : Prd I) = 0 := by
        refine Prod.ext rfl (Finsupp.ext fun l ↦ ?_)
        by_cases hl : l < k
        · rw [cut_snd_of_lt hl]
          change (Finsupp.single i 1 + Finsupp.single j 1 : I →₀ ZMod 2) l = 0
          have hli : l < i := hl.trans (hi1 k hk)
          rw [Finsupp.add_apply, Finsupp.single_eq_of_ne hli.ne,
            Finsupp.single_eq_of_ne (hli.trans hij).ne, add_zero]
        · rw [cut_snd_of_not_lt hl]
          rfl
      rw [h2]
      exact zero_mem _
    · have h2 : (Finsupp.single i 1 + Finsupp.single j 1 : I →₀ ZMod 2) i = 0 :=
        DFunLike.congr_fun (congrArg Prod.snd h1) i
      rw [Finsupp.add_apply, Finsupp.single_eq_same, Finsupp.single_eq_of_ne hij.ne,
        add_zero] at h2
      exact one_ne_zero h2
  obtain ⟨C, hCA, hC, h1⟩ := h.out A 0 h0
  obtain ⟨m, hm⟩ := hi (⋃ g ∈ C, (g.val.2.support : Set I))
    (hC.biUnion fun g _ ↦ g.val.2.support.countable_toSet)
  have hU : ((↑) ⁻¹' (nbd K 0 {m} : Set (Prd I)) : Set (even I)) ∈ 𝓝 0 :=
    continuous_subtypeVal.continuousAt.preimage_mem_nhds ((hN _).2 ⟨0, {m}, Subset.rfl⟩)
  obtain ⟨g, hg, hgC⟩ := mem_closure_iff_nhds.mp h1 _ hU
  have h2 := cut_eq_zero hK (hg.2 m (Finset.mem_singleton_self m)) (hCA hgC).1
  refine (hCA hgC).2 ?_
  rw [← h2, cut_of_vanish fun j hj ↦ ?_]
  by_contra hne
  exact (hm j (mem_iUnion₂.mpr ⟨g, hgC, Finset.mem_coe.2 (Finsupp.mem_support_iff.2 hne)⟩)).not_ge
    hj

omit [LinearOrder I] [TopologicalSpace (Prd I)] [IsTopologicalAddGroup (Prd I)] in
/-- Under the Continuum Hypothesis there is a separable extremally disconnected group which has a
closed discrete subset of the size of the continuum and is not countably tight. -/
theorem exists_group (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (G : Type) (_ : TopologicalSpace G), AdmitsTopologicalGroupStructure G ∧
      ExtremallyDisconnected G ∧ SeparableSpace G ∧ T2Space G ∧ ¬ CountablyTightSpace G ∧
      ∃ s : Set G, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  obtain ⟨I, _, _, hI, hc⟩ := GraphSubgroups.exists_index
  have hcard : #(Set (ℕ →₀ ZMod 2)) ≤ (ℵ₁ : Cardinal.{0}) := by
    rw [mk_set, ← hCH, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  obtain ⟨u, hu⟩ := GraphSubgroups.exists_bookkeeping hI hc hcard
  obtain ⟨K, hK⟩ := GraphSubgroups.exists_recursion (fun i K X ↦ Good u i K X)
    (fun i f g X h hX ↦ hX.congr h) fun i K hK ↦ exists_good hc i hK
  have hi := fun (S : Set I) (hS : S.Countable) ↦ GraphSubgroups.exists_gt hI hc hS
  let _ : TopologicalSpace (Prd I) := SubgroupTopology.topology (family K)
  have : IsTopologicalAddGroup (Prd I) := SubgroupTopology.isTopologicalAddGroup (family K)
  have hN := mem_nhds_family K
  have hT2 : T2Space (Prd I) := t2Space hi hN hK
  have hED : ExtremallyDisconnected (Prd I) := extremallyDisconnected hi hu hN hK
  have hs := exists_closed_discrete hI hi hN hK
  rw [← hCH] at hs
  exact ⟨even I, inferInstance, PolishSpaces.admitsTopologicalGroupStructure_of_addGroup,
    extremallyDisconnected_even hN hK, separable hN hK, inferInstance,
    not_countablyTight hi hN hK, hs⟩

/-- Under the Continuum Hypothesis there is an extremally disconnected topological group which is
not normal. -/
public theorem op9484 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : FrontierMined.Curated100Frontier9484 := by
  obtain ⟨G, _, hg, he, hs, -, -, h⟩ := exists_group hCH
  exact ⟨G, inferInstance, hg, he, not_normalSpace_of_exists_closed_discrete_continuum_le h⟩

/-- Under the Continuum Hypothesis there is an extremally disconnected topological group which is
not fully T₄. -/
public theorem op8901 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : FrontierMined.Curated100Frontier8901 := by
  obtain ⟨G, _, hg, he, hs, -, -, h⟩ := exists_group hCH
  exact ⟨G, inferInstance, hg, he,
    fun _ ↦ not_normalSpace_of_exists_closed_discrete_continuum_le h inferInstance⟩

/-- Under the Continuum Hypothesis there is an extremally disconnected topological group which is
not completely normal. -/
public theorem op9317 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : FrontierMined.Curated100Frontier9317 := by
  obtain ⟨G, _, hg, he, hs, -, -, h⟩ := exists_group hCH
  exact ⟨G, inferInstance, hg, he,
    fun _ ↦ not_normalSpace_of_exists_closed_discrete_continuum_le h inferInstance⟩

/-- Under the Continuum Hypothesis there is an extremally disconnected topological group which is
not perfectly normal. -/
public theorem op9366 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : FrontierMined.Curated100Frontier9366 := by
  obtain ⟨G, _, hg, he, hs, -, -, h⟩ := exists_group hCH
  exact ⟨G, inferInstance, hg, he,
    fun _ ↦ not_normalSpace_of_exists_closed_discrete_continuum_le h inferInstance⟩

/-- Under the Continuum Hypothesis there is an extremally disconnected topological group which is
not hereditarily paracompact. -/
public theorem op8902 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : FrontierMined.Curated100Frontier8902 := by
  obtain ⟨G, _, hg, he, hs, h2, -, h⟩ := exists_group hCH
  refine ⟨G, inferInstance, hg, he, fun hp ↦
    not_normalSpace_of_exists_closed_discrete_continuum_le h ?_⟩
  have h1 : ParacompactSpace (univ : Set G) := hp.out univ
  have : ParacompactSpace G := (Homeomorph.Set.univ G).paracompactSpace_iff.mp h1
  infer_instance

/-- Under the Continuum Hypothesis there is an extremally disconnected topological group which is
not metacompact. -/
public theorem op9265 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : FrontierMined.Curated100Frontier9265 := by
  obtain ⟨G, _, hg, he, hs, h2, -, s, hc, hd, hle⟩ := exists_group hCH
  refine ⟨G, inferInstance, hg, he, fun _ ↦ ?_⟩
  have : LindelofSpace G := lindelofSpace_of_separableSpace_of_metacompactSpace
  have := hd.to_subtype
  exact aleph0_lt_continuum.not_ge
    (hle.trans (le_aleph0_iff_set_countable.mpr (hc.isLindelof.countable inferInstance)))

/-- Under the Continuum Hypothesis there is an extremally disconnected topological group which is
not countably paracompact. -/
public theorem op9053 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : FrontierMined.Curated100Frontier9053 := by
  obtain ⟨G, _, hg, he, hs, -, -, h⟩ := exists_group hCH
  exact ⟨G, inferInstance, hg, he,
    not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le h⟩

/-- Under the Continuum Hypothesis there is an extremally disconnected topological group which is
not countably tight. -/
public theorem op9266 (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) : FrontierMined.Curated100Frontier9266 := by
  obtain ⟨G, _, hg, he, -, -, ht, -⟩ := exists_group hCH
  exact ⟨G, inferInstance, hg, he, ht⟩

end TopologyByExample.OpenProblems.Resolved.EvenGroup
