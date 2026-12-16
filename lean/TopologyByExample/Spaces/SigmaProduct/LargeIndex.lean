/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Spaces.SigmaProduct.FiniteDiscrete
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.KatetovSequence
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SparseTwin024
public import TopologyByExample.Theorems.SparseTwin085

/-!
# `TopologyByExample.Spaces.SigmaProduct.LargeIndex`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.SigmaProduct.Properties
section _Consolidated_001

/-!
# Further properties of the Σ-product of a group

For a group `M` and an index type `I`, `sigmaProduct I M` is the subgroup of `I → M` of the
elements with countable support. This file builds on Lucas Wiman’s
`SigmaProduct.Basic` and `SigmaProduct.FiniteDiscrete`.

* `single i m` is the element with value `m` at `i` and `1` elsewhere.
* `not_isGδ_singleton_one`: if `M` is nontrivial and `I` is uncountable, the identity is
  not a `Gδ` point. Countably many basic neighbourhoods of the identity together restrict
  only countably many coordinates. At a fresh coordinate, `single i m` with `m ≠ 1` belongs
  to all of them. If `M` is also T₁, this rules out perfect normality and first countability.
* `frechetUrysohnSpace_sigmaProduct`: the Σ-product of a second-countable group is
  Fréchet–Urysohn. By countable tightness a closure point of `A` is a closure point of a countable
  subset, and all the supports involved lie in one countable set `J` of coordinates. Restriction
  to `J` lands in the first-countable space `J → M`, and extension by `1` brings a convergent
  sequence back.
* `not_separableSpace`: for nontrivial T₁ `M` and uncountable `I`, a countable set misses
  the open set of elements nontrivial at a coordinate outside the union of its supports.
* `not_weaklyLocallyCompactSpace`: for nontrivial discrete `M` and uncountable `I`, a compact
  neighbourhood of the identity would be closed in `I → M` and contain a basic box whose
  closure has a point of uncountable support.
* `totallySeparatedSpace_sigmaProduct`: coordinates with values in a discrete group separate
  points by clopen sets.
* `not_weightAtMostContinuum`: for nontrivial T₀ `M`, fix `m ≠ 1`. The elements `single i m`
  distinguish the coordinates. If there are more than `2 ^ 𝔠` coordinates, the Σ-product
  has too many points to have a basis of cardinality at most `𝔠`.
* `glue`, `unglue` and `not_completelyNormalSpace_sum`: the Σ-product over `J ⊕ ℕ` contains a copy
  of the product of the Σ-product over `J` with the sequence space `ℕ → M`. By Katětov's theorem
  it is not completely normal when `J` is uncountable and `M` is finite, discrete and nontrivial.

These are standard facts about Σ-products.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample.SigmaProduct

universe u

variable {I J M : Type*} [Group M]

/-! ### Elements supported at one coordinate -/

open scoped Classical in
/-- The element with value `m` at the coordinate `i` and `1` elsewhere. -/
noncomputable def single (i : I) (m : M) : sigmaProduct I M :=
  ⟨fun j => if j = i then m else 1, (countable_singleton i).mono fun j hj => by
    by_contra h
    exact hj (ite_eq_right h)⟩

/-- The value of `single i m` at `i`. -/
@[simp]
theorem single_apply_same (i : I) (m : M) : (single i m).val i = m :=
  ite_eq_left rfl

/-- The value of `single i m` away from `i`. -/
theorem single_apply_of_ne {i j : I} (m : M) (h : j ≠ i) : (single i m).val j = 1 :=
  ite_eq_right h

/-- Distinct coordinates give distinct elements `single i m`, for `m ≠ 1`. -/
theorem single_injective {m : M} (hm : m ≠ 1) :
    Injective fun i : I => (single i m : sigmaProduct I M) := by
  intro i j hij
  by_contra hne
  have h : (single i m).val i = (single j m).val i := congrArg (fun x => x.val i) hij
  rw [single_apply_same, single_apply_of_ne m hne] at h
  exact hm h

variable [TopologicalSpace M]

/-! ### The identity is not a `Gδ` point -/

/-- Over an uncountable index type, the identity of the Σ-product of a nontrivial group is not a
`Gδ` point. -/
theorem not_isGδ_singleton_one [Nontrivial M] (hI : ¬ Countable I) :
    ¬ IsGδ ({1} : Set (sigmaProduct I M)) := by
  rintro ⟨T, hTo, hTc, hT⟩
  have key : ∀ t ∈ T, ∃ F : Finset I,
      ∀ y : sigmaProduct I M, (∀ i ∈ F, y.val i = 1) → y ∈ t := by
    intro t ht
    have h1 : (1 : sigmaProduct I M) ∈ t := by
      have h : (1 : sigmaProduct I M) ∈ ⋂₀ T := hT ▸ mem_singleton _
      exact h t ht
    obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.1 (hTo t ht)
    obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.1 hU _ h1
    refine ⟨F, fun y hy => hsub fun i hi => ?_⟩
    rw [hy i hi]
    exact (hu i hi).2
  choose! F hF using key
  have hJ : (⋃ t ∈ T, (F t : Set I)).Countable :=
    hTc.biUnion fun t _ => (F t).countable_toSet
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ t ∈ T, (F t : Set I) := by
    by_contra h
    push Not at h
    exact hI (countable_univ_iff.1 (hJ.mono fun i _ => h i))
  obtain ⟨m, hm⟩ := exists_ne (1 : M)
  have hmem : single i m ∈ ⋂₀ T := by
    intro t ht
    refine hF t ht _ fun j hj => single_apply_of_ne m ?_
    rintro rfl
    exact hi (mem_biUnion ht hj)
  rw [← hT, mem_singleton_iff] at hmem
  have h : (single i m).val i = (1 : sigmaProduct I M).val i := by rw [hmem]
  rw [single_apply_same] at h
  exact hm h

/-- Over an uncountable index type, the Σ-product of a nontrivial `T₁` group is not perfectly
normal. -/
theorem not_perfectlyNormalSpace [Nontrivial M] [T1Space M] (hI : ¬ Countable I) :
    ¬ PerfectlyNormalSpace (sigmaProduct I M) := fun _ =>
  not_isGδ_singleton_one hI
    (PerfectlyNormalSpace.closed_gdelta (isClosed_singleton (x := (1 : sigmaProduct I M))))

/-- Over an uncountable index type, the Σ-product of a nontrivial `T₁` group is not first
countable. -/
theorem not_firstCountableTopology [Nontrivial M] [T1Space M] (hI : ¬ Countable I) :
    ¬ FirstCountableTopology (sigmaProduct I M) := fun _ =>
  not_isGδ_singleton_one hI (IsGδ.singleton (1 : sigmaProduct I M))

/-! ### Sequences -/

/-- The Σ-product of a second-countable group is Fréchet–Urysohn. -/
instance frechetUrysohnSpace_sigmaProduct [SecondCountableTopology M] :
    FrechetUrysohnSpace (sigmaProduct I M) := by
  refine ⟨fun A x hx => ?_⟩
  obtain ⟨C, hCA, hCc, hxC⟩ := CountablyTightSpace.out A x hx
  set S : Set I := mulSupport x.val ∪ ⋃ c ∈ C, mulSupport c.val with hS
  have hSc : S.Countable := x.property.union (hCc.biUnion fun c _ => c.property)
  have : Countable S := hSc.to_subtype
  let r : sigmaProduct I M → S → M := fun y i => y.val i
  have hr : Continuous r :=
    continuous_pi fun i => (continuous_apply i.val).comp continuous_subtypeVal
  have h1 : r x ∈ closure (r '' C) :=
    image_closure_subset_closure_image hr (mem_image_of_mem r hxC)
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.1 h1
  choose c hc hcu using hu
  have hpc (n : ℕ) : pad S hSc (u n) = c n := by
    rw [← hcu n]
    exact pad_restrict S hSc (c n) fun i hi => Or.inr (mem_biUnion (hc n) hi)
  have hpx : pad S hSc (r x) = x := pad_restrict S hSc x subset_union_left
  refine ⟨c, fun n => hCA (hc n), ?_⟩
  have h2 := ((continuous_pad S hSc).tendsto (r x)).comp hlim
  rw [hpx] at h2
  exact h2.congr fun n => hpc n

/-! ### Separability -/

/-- Over an uncountable index type, the Σ-product of a nontrivial `T₁` group is not separable. -/
theorem not_separableSpace [Nontrivial M] [T1Space M] (hI : ¬ Countable I) :
    ¬ SeparableSpace (sigmaProduct I M) := by
  intro h
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense (sigmaProduct I M)
  have hJ : (⋃ d ∈ D, mulSupport d.val).Countable := hDc.biUnion fun d _ => d.property
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ d ∈ D, mulSupport d.val := by
    by_contra h
    push Not at h
    exact hI (countable_univ_iff.1 (hJ.mono fun i _ => h i))
  obtain ⟨m, hm⟩ := exists_ne (1 : M)
  have ho : IsOpen {y : sigmaProduct I M | y.val i ≠ 1} :=
    isOpen_compl_singleton.preimage ((continuous_apply i).comp continuous_subtypeVal)
  have hne : {y : sigmaProduct I M | y.val i ≠ 1}.Nonempty :=
    ⟨single i m, (single_apply_same i m).trans_ne hm⟩
  obtain ⟨d, hd, hdD⟩ := hD.inter_open_nonempty _ ho hne
  exact hi (mem_biUnion hdD hd)

/-! ### Compact neighbourhoods -/

/-- Over an uncountable index type, no neighbourhood of the identity of the Σ-product of a
nontrivial discrete group is compact. -/
theorem not_weaklyLocallyCompactSpace [DiscreteTopology M] [Nontrivial M] (hI : ¬ Countable I) :
    ¬ WeaklyLocallyCompactSpace (sigmaProduct I M) := by
  classical
  intro h
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds (1 : sigmaProduct I M)
  obtain ⟨U, hU, hUK⟩ := (mem_nhds_subtype _ _ _).1 hKn
  obtain ⟨V, hVU, hV, h1V⟩ := mem_nhds_iff.1 hU
  obtain ⟨F, u, hu, hFV⟩ := isOpen_pi_iff.1 hV _ h1V
  obtain ⟨m, hm⟩ := exists_ne (1 : M)
  let z : I → M := fun i => if i ∈ F then 1 else m
  have hcl : IsClosed (Subtype.val '' K : Set (I → M)) :=
    (hK.image continuous_subtypeVal).isClosed
  have hz : z ∈ closure (Subtype.val '' K : Set (I → M)) := by
    rw [mem_closure_iff_cylinder]
    intro G
    have hsupp : (fun i => if i ∈ G then z i else 1) ∈ sigmaProduct I M := by
      refine mem_sigmaProduct.2 (G.countable_toSet.mono fun i hi => ?_)
      by_contra hiG
      exact hi (ite_eq_right hiG)
    refine ⟨_, ⟨⟨_, hsupp⟩, hUK (hVU (hFV fun i hi => ?_)), rfl⟩, fun i hi => ite_eq_left hi⟩
    change (if i ∈ G then z i else 1) ∈ u i
    have hval : (if i ∈ G then z i else 1) = 1 := by
      split_ifs with hG
      · exact ite_eq_left (Finset.mem_coe.1 hi)
      · rfl
    rw [hval]
    exact (hu i hi).2
  rw [hcl.closure_eq] at hz
  obtain ⟨y, -, hy⟩ := hz
  have hsub : (↑F : Set I)ᶜ ⊆ mulSupport y.val := by
    intro i hi
    have hiF : i ∉ F := hi
    rw [hy]
    change (if i ∈ F then 1 else m) ≠ 1
    rw [ite_eq_right hiF]
    exact hm
  have hall : (univ : Set I).Countable := by
    rw [← union_compl_self (↑F : Set I)]
    exact F.countable_toSet.union (y.property.mono hsub)
  exact hI (countable_univ_iff.1 hall)

/-! ### Clopen separation -/

/-- The Σ-product of a discrete group is totally separated. -/
instance totallySeparatedSpace_sigmaProduct [DiscreteTopology M] :
    TotallySeparatedSpace (sigmaProduct I M) := by
  rw [totallySeparatedSpace_iff_exists_isClopen]
  intro x y hxy
  obtain ⟨i, hi⟩ : ∃ i, x.val i ≠ y.val i := by
    by_contra h
    push Not at h
    exact hxy (Subtype.ext (funext h))
  have hc : Continuous fun z : sigmaProduct I M => z.val i :=
    (continuous_apply i).comp continuous_subtypeVal
  exact ⟨(fun z : sigmaProduct I M => z.val i) ⁻¹' {x.val i},
    (isClopen_discrete _).preimage hc, rfl, fun h => hi (Eq.symm h)⟩

/-! ### Weight -/

open scoped Cardinal in
/-- Over an index type of cardinality greater than `2 ^ 𝔠`, the Σ-product of a nontrivial `T₀`
group has no basis of cardinality at most `𝔠`. -/
theorem not_weightAtMostContinuum {I M : Type u} [Group M] [TopologicalSpace M] [T0Space M]
    [Nontrivial M] (hI : 2 ^ 𝔠 < #I) : ¬ WeightAtMostContinuum (sigmaProduct I M) := by
  intro h
  obtain ⟨m, hm⟩ := exists_ne (1 : M)
  have h1 : #I ≤ #(sigmaProduct I M) := Cardinal.mk_le_of_injective (single_injective hm)
  exact (hI.trans_le h1).not_ge h.mk_le_two_power

/-! ### Splitting off countably many coordinates -/

/-- Glue an element of the Σ-product over `J` and a sequence into an element of the Σ-product
over `J ⊕ ℕ`. -/
def glue (p : sigmaProduct J M × (ℕ → M)) : sigmaProduct (J ⊕ ℕ) M :=
  ⟨Sum.elim p.1.val p.2, ((p.1.property.image Sum.inl).union (countable_range Sum.inr)).mono
    fun s hs => by
      cases s with
      | inl j => exact Or.inl ⟨j, hs, rfl⟩
      | inr n => exact Or.inr ⟨n, rfl⟩⟩

/-- Split an element of the Σ-product over `J ⊕ ℕ` into its part over `J` and its sequence. -/
def unglue (z : sigmaProduct (J ⊕ ℕ) M) : sigmaProduct J M × (ℕ → M) :=
  (⟨fun j => z.val (Sum.inl j), (z.property.preimage Sum.inl_injective).mono fun _ hj => hj⟩,
    fun n => z.val (Sum.inr n))

omit [TopologicalSpace M] in
/-- Splitting undoes gluing. -/
theorem unglue_glue (p : sigmaProduct J M × (ℕ → M)) : unglue (glue p) = p :=
  rfl

/-- Gluing is continuous. -/
theorem continuous_glue : Continuous (glue : sigmaProduct J M × (ℕ → M) → _) := by
  refine Continuous.subtype_mk (continuous_pi fun s => ?_) _
  cases s with
  | inl j => exact (continuous_apply j).comp (continuous_subtypeVal.comp continuous_fst)
  | inr n => exact (continuous_apply n).comp continuous_snd

/-- Splitting is continuous. -/
theorem continuous_unglue : Continuous (unglue : sigmaProduct (J ⊕ ℕ) M → _) := by
  have h1 : Continuous fun z : sigmaProduct (J ⊕ ℕ) M => (unglue z).1 :=
    continuous_induced_rng.2 (continuous_pi fun j =>
      (continuous_apply (Sum.inl j)).comp continuous_subtypeVal)
  have h2 : Continuous fun z : sigmaProduct (J ⊕ ℕ) M => (unglue z).2 :=
    continuous_pi fun n => (continuous_apply (Sum.inr n)).comp continuous_subtypeVal
  exact h1.prodMk h2

/-- Gluing is an embedding. -/
theorem isEmbedding_glue : IsEmbedding (glue : sigmaProduct J M × (ℕ → M) → _) :=
  .of_leftInverse unglue_glue continuous_unglue continuous_glue

/-- The Σ-product over `J ⊕ ℕ` of a finite nontrivial discrete group is not completely normal
when `J` is uncountable: it contains the product of a space that is not perfectly normal with the
sequence space `ℕ → M`. -/
theorem not_completelyNormalSpace_sum [DiscreteTopology M] [Finite M] [Nontrivial M]
    (hJ : ¬ Countable J) : ¬ CompletelyNormalSpace (sigmaProduct (J ⊕ ℕ) M) := by
  intro h
  have hp : CompletelyNormalSpace (sigmaProduct J M × (ℕ → M)) :=
    (isEmbedding_glue (J := J) (M := M)).isInducing.completelyNormalSpace
  refine not_completelyNormalSpace_prod_of_firstCountable (X := sigmaProduct J M) (Y := ℕ → M)
    (not_perfectlyNormalSpace hJ) (fun hd => ?_) hp
  have : Finite (ℕ → M) := finite_of_compact_of_discrete
  exact not_finite (ℕ → M)

end TopologyByExample.SigmaProduct

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.SigmaProduct.LargeIndex
section _Consolidated_002

/-!
# A countably compact group that is not realcompact

`Space` is the Σ-product of copies of the two-element discrete group over the index type
`Set (Set ℝ) ⊕ ℕ`: the functions to the two-element group that are trivial off a countable set of
coordinates, as a subspace of the product. It is a Hausdorff topological group.

The index type has more than `2 ^ 𝔠` elements, so the weight of `Space` exceeds `𝔠`, and its
summand `ℕ` splits off a copy of the Cantor group, which is used for the failure of complete
normality.

`Space` is normal, sequentially compact, countably compact, Fréchet–Urysohn, countably tight and
totally separated. It is not Lindelöf. A realcompact pseudocompact space is compact, and so is a
countably compact paracompact or metacompact space, so `Space` is not realcompact, paracompact or
metacompact. It is not separable, weakly locally compact, first countable, perfectly normal or
completely normal, and has no basis of cardinality at most `𝔠`.

The general statements are in `SigmaProduct.Basic`, `SigmaProduct.FiniteDiscrete` and
`SigmaProduct.Properties`. These are standard facts about Σ-products.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function TopologicalSpace
open TopologyByExample.SigmaProduct
open scoped Cardinal

namespace TopologyByExample.SigmaProduct.LargeIndex

/-- The two-element discrete group. -/
abbrev Two := Multiplicative (ZMod 2)

instance : Nontrivial Two := inferInstanceAs (Nontrivial (ZMod 2))

instance : Finite Two := inferInstanceAs (Finite (ZMod 2))

/-- The index type: more than `2 ^ 𝔠` coordinates, with a countably infinite block split off. -/
abbrev Index : Type := Set (Set ℝ) ⊕ ℕ

/-- The Σ-product of copies of the two-element group over `Index`. -/
abbrev Space : Type := sigmaProduct Index Two

/-- The first block of coordinates is uncountable. -/
theorem not_countable_block : ¬ Countable (Set (Set ℝ)) := fun _ =>
  have : Countable (Set ℝ) := (singleton_injective (α := Set ℝ)).countable
  have : Countable ℝ := (singleton_injective (α := ℝ)).countable
  Cardinal.not_countable_real (countable_univ_iff.2 this)

/-- The index type is uncountable. -/
theorem not_countable_index : ¬ Countable Index := fun _ =>
  not_countable_block (Sum.inl_injective (α := Set (Set ℝ)) (β := ℕ)).countable

/-- The index type has more than `2 ^ 𝔠` elements. -/
theorem two_power_continuum_lt_mk_index : 2 ^ 𝔠 < #Index :=
  calc (2 : Cardinal) ^ 𝔠 < 2 ^ (2 : Cardinal) ^ 𝔠 := Cardinal.cantor _
    _ = #(Set (Set ℝ)) := by rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]
    _ ≤ #Index := Cardinal.mk_le_of_injective Sum.inl_injective

/-- `Space` is a topological group. -/
theorem has_admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure Space :=
  ⟨⟨inferInstance, inferInstance⟩⟩

/-- `Space` is Hausdorff. -/
theorem has_t2 : T2Space Space :=
  inferInstance

/-- `Space` is normal. -/
theorem has_normal : NormalSpace Space :=
  inferInstance

/-- `Space` is countably compact. -/
theorem has_countablyCompact : CountablyCompactSpace Space :=
  inferInstance

/-- `Space` is sequentially compact. -/
theorem has_sequentiallyCompact : SeqCompactSpace Space :=
  inferInstance

/-- `Space` has countable tightness. -/
theorem has_countableTightness : CountablyTightSpace Space :=
  inferInstance

/-- `Space` is totally separated. -/
theorem has_totallySeparated : TotallySeparatedSpace Space :=
  inferInstance

/-- `Space` is not Lindelöf. -/
theorem no_lindelof : ¬(LindelofSpace Space) :=
  not_lindelofSpace not_countable_index

/-- `Space` is not compact. -/
theorem no_compact : ¬(CompactSpace Space) := fun _ =>
  no_lindelof inferInstance

/-- `Space` is not realcompact: it is pseudocompact and not compact. -/
theorem no_realcompact : ¬(RealcompactSpace Space) := fun _ =>
  no_compact RealcompactSpace.compactSpace

/-- `Space` is not separable. -/
theorem no_separable : ¬(SeparableSpace Space) :=
  not_separableSpace not_countable_index

/-- `Space` is not weakly locally compact. -/
theorem no_weaklyLocallyCompact : ¬(WeaklyLocallyCompactSpace Space) :=
  not_weaklyLocallyCompactSpace not_countable_index

/-- `Space` has no basis of cardinality at most `𝔠`. -/
theorem no_weightAtMostC : ¬(WeightAtMostContinuum Space) :=
  not_weightAtMostContinuum two_power_continuum_lt_mk_index

/-- `Space` is Fréchet–Urysohn. -/
theorem has_frechetUrysohn : FrechetUrysohnSpace Space :=
  inferInstance

/-- `Space` is not completely normal. -/
theorem no_completelyNormal : ¬(CompletelyNormalSpace Space) :=
  not_completelyNormalSpace_sum not_countable_block

/-- `Space` is not first countable. -/
theorem no_firstCountable : ¬(FirstCountableTopology Space) :=
  not_firstCountableTopology not_countable_index

/-- `Space` is not perfectly normal. -/
theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace Space) :=
  not_perfectlyNormalSpace not_countable_index

/-- `Space` is not metacompact: it is countably compact and not compact. -/
theorem no_metacompact : ¬(MetacompactSpace Space) := fun _ =>
  no_compact compactSpace_of_metacompactSpace_of_countablyCompactSpace

/-- `Space` is not paracompact: it is countably compact and not compact. -/
theorem no_paracompact : ¬(ParacompactSpace Space) := fun _ =>
  no_compact compactSpace_of_paracompactSpace_of_countablyCompactSpace

end TopologyByExample.SigmaProduct.LargeIndex

end
end _Consolidated_002
