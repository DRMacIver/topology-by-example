/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.AlphaSelection
import TopologyByExample.Theorems.CompactHausdorffCore
import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import Mathlib.Topology.Compactness.CountablyCompact
import TopologyByExample.Operators.Product
import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.Theorems.SeparationVariants

/-!
# A punctured product of a Fort space and the space of ultrafilters

Remove the pair of the compactifying point and a free ultrafilter.
The surviving part of the fibre is closed and discrete. Its complement
is countably compact and contains a dense countable union of compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology OnePoint

namespace TopologyByExample.FortBeta

/-- The uncountable discrete factor. -/
abbrev Index := WithDiscreteTopology ℝ

/-- A free ultrafilter on the naturals. -/
def p : Ultrafilter ℕ := Ultrafilter.of cofinite

/-- The punctured product. -/
abbrev Space := {z : OnePoint Index × Ultrafilter ℕ // z ≠ (∞, p)}

/-- Projection to the ultrafilters. -/
def q (x : Space) : Ultrafilter ℕ := x.val.2

/-- The remaining part of the punctured fibre. -/
def edge : Set Space := q ⁻¹' {p}

private theorem continuous_q : Continuous q := continuous_snd.comp continuous_subtypeVal

private theorem closed_edge : IsClosed edge := isClosed_singleton.preimage continuous_q

private theorem pure_ne (n : ℕ) : pure n ≠ p := by
  intro h
  have hn : {n}ᶜ ∈ p := Ultrafilter.of_le cofinite (finite_singleton n).compl_mem_cofinite
  rw [← h] at hn
  simp at hn

/-- A sequence with no cluster point off the exceptional fibre would
have second coordinates tending to the chosen free ultrafilter. -/
theorem countablyCompact : IsCountablyCompact edgeᶜ := by
  rw [Subtype.isCountablyCompact_iff]
  have he : Subtype.val '' edgeᶜ =
      {x : OnePoint Index × Ultrafilter ℕ | x.2 ≠ p} := by
    ext x
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact hz
    · intro hx
      exact ⟨⟨x, fun h ↦ hx (congrArg Prod.snd h)⟩, hx, rfl⟩
  rw [he]
  apply IsCountablyCompact.of_seq_clusterPt
  intro u hu
  by_contra! h
  have ht : Tendsto (Prod.snd ∘ u) atTop (𝓝 p) := by
    intro U hU
    obtain ⟨V, hV, ho, hp⟩ := mem_nhds_iff.mp hU
    by_contra hn
    have hf : ∃ᶠ n in atTop, u n ∈ Prod.snd ⁻¹' Vᶜ :=
      fun hbad ↦ hn (show ∀ᶠ n in atTop, (u n).2 ∈ U from
        hbad.mono fun n hmem ↦ hV (not_not.mp hmem))
    obtain ⟨a, ha, hc⟩ :=
      (ho.isClosed_compl.preimage (continuous_snd (X := OnePoint Index))).isCompact
        |>.exists_mapClusterPt_of_frequently hf
    exact h a (fun e ↦ ha (e.symm ▸ hp)) hc
  have := extremallyDisconnected_ultrafilter ℕ
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := Ultrafilter ℕ)
  obtain ⟨n, hn, heq⟩ :=
    (hu.and (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ p ht)).exists
  exact hn heq

/-- Real functions are bounded since the image of the dense countably compact
part is compact. -/
private theorem pseudo_of_dense (hd : Dense edgeᶜ) : PseudocompactSpace Space := by
  refine ⟨fun f ↦ ?_⟩
  have hc := (countablyCompact.image f.continuous).isSeqCompact.isCompact
  have hs : range f ⊆ f '' edgeᶜ := by
    rintro _ ⟨x, rfl⟩
    exact hc.isClosed.closure_eq ▸ image_closure_subset_closure_image f.continuous
      (mem_image_of_mem f (hd x))
  exact ⟨hc.bddAbove.mono hs, hc.bddBelow.mono hs⟩

/-- The product has a clopen base and this passes to the punctured space. -/
theorem zero : ZeroDimensionalSpace Space := by
  have := extremallyDisconnected_ultrafilter ℕ
  have := zeroDimensionalSpace_of_extremallyDisconnected_of_semiregularSpace
    (X := Ultrafilter ℕ)
  exact zeroDimensionalSpace_of_isInducing (f := (Subtype.val : Space → _))
    ⟨rfl⟩

/-- The complement of a singleton in the compact Hausdorff product is locally compact. -/
theorem localCompact : LocallyCompactSpace Space :=
  (isClosed_singleton (x := ((∞ : OnePoint Index), p))).isOpen_compl
    |>.isOpenEmbedding_subtypeVal.locallyCompactSpace

open Cardinal

/-- The punctured plank inherits α₁ from the product. -/
theorem alphaOne : Alpha.Space .one Space := by
  have : Alpha.Space .one (OnePoint Index) := Alpha.fort
  have := StoneCechNaturals.extremallyDisconnected
  have : SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
    SequentiallyDiscreteSpace.of_extremallyDisconnected
  have : Alpha.Space .one (Ultrafilter ℕ) :=
    Alpha.of_no_sequence CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence
  have : Alpha.Space .one (OnePoint Index × Ultrafilter ℕ) := Alpha.one_prod
  exact Alpha.of_embedding IsEmbedding.subtypeVal

/-- The cardinality of the punctured plank is at most two to the continuum. -/
theorem cardinality_le : #Space ≤ 2 ^ 𝔠 := by
  have hi : #(OnePoint Index) = 𝔠 := by
    let e : OnePoint Index ≃ Option ℝ := Equiv.optionCongr (WithTopology.equiv ℝ ⊥)
    rw [mk_congr e, mk_option, mk_real, add_one_eq aleph0_le_continuum]
  refine (mk_subtype_le _).trans_eq ?_
  rw [mk_prod, lift_id, lift_id, hi, mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
  exact Cardinal.mul_eq_right (aleph0_le_continuum.trans (cantor 𝔠).le) (cantor 𝔠).le
    continuum_ne_zero


private def row (n : ℕ) (x : OnePoint Index) : Space :=
  ⟨(x, pure n), fun h ↦ pure_ne n (congrArg Prod.snd h)⟩

private def grid (z : Index × ℕ) : Space := row z.2 z.1

private theorem isolated (z : Index × ℕ) : IsOpen ({grid z} : Set Space) := by
  have hu : IsOpen ({pure z.2} : Set (Ultrafilter ℕ)) := by
    convert ultrafilter_isOpen_basic ({z.2} : Set ℕ) using 1
    ext u
    change u = pure z.2 ↔ {z.2} ∈ (u : Filter ℕ)
    rw [← Ultrafilter.coe_injective.eq_iff, Ultrafilter.coe_pure, NeBot.eq_pure_iff]
    infer_instance
  have he : ({grid z} : Set Space) =
      Subtype.val ⁻¹' ({(z.1 : OnePoint Index)} ×ˢ ({pure z.2} : Set (Ultrafilter ℕ))) :=
    Set.ext fun _ ↦ ⟨fun h ↦ by rw [mem_singleton_iff.mp h]; exact ⟨rfl, rfl⟩,
      fun h ↦ Subtype.ext (Prod.ext h.1 h.2)⟩
  rw [he]
  exact ((FortSpaces.isOpen_singleton_coe z.1).prod hu).preimage continuous_subtypeVal

private theorem tending_columns (x : OnePoint Index) :
    ∃ e : ℕ → Index, Tendsto (fun n ↦ (e n : OnePoint Index)) atTop (𝓝 x) := by
  cases x with
  | coe i => exact ⟨fun _ ↦ i, tendsto_const_nhds⟩
  | infty =>
    let e := Infinite.natEmbedding Index
    exact ⟨e, FortSpaces.tendsto_infty_of_injective (coe_injective.comp e.injective)⟩

private theorem local_grid (x : Space) :
    ∃ e : ℕ → Index, ∀ U : Set Space, IsOpen U → x ∈ U →
      ∃ i n : ℕ, grid (e i, n) ∈ U := by
  obtain ⟨e, he⟩ := tending_columns x.val.1
  refine ⟨e, ?_⟩
  intro U ho hx
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨A, B, ha, hb, hxa, hxb, hsub⟩ := isOpen_prod_iff.mp hw _ _ hx
  obtain ⟨i, hi⟩ := (he.eventually (ha.eventually_mem hxa)).exists
  obtain ⟨_, hn, n, rfl⟩ := mem_closure_iff.mp (denseRange_pure x.val.2) B hb hxb
  exact ⟨i, n, hsub ⟨hi, hn⟩⟩

/-- The isolated points in countably many columns give a local π-base. -/
theorem piCharacter : CountablePiCharacter Space := by
  constructor
  intro x
  obtain ⟨e, he⟩ := local_grid x
  let U : ℕ × ℕ → Set Space := fun z ↦ {grid (e z.1, z.2)}
  refine ⟨range U, ⟨?_, ?_⟩, countable_range _⟩
  · rintro _ ⟨z, rfl⟩
    exact ⟨isolated _, singleton_nonempty _⟩
  · intro W ho hx
    obtain ⟨i, n, hin⟩ := he W ho hx
    exact ⟨U (i, n), mem_range_self _, singleton_subset_iff.mpr hin⟩

private theorem dense_grid : Dense (range grid) := by
  intro x
  obtain ⟨e, he⟩ := local_grid x
  apply mem_closure_iff.mpr
  intro U ho hx
  obtain ⟨i, n, hin⟩ := he U ho hx
  exact ⟨_, hin, mem_range_self _⟩

/-- The rows over principal ultrafilters avoid the punctured edge. -/
private theorem dense : Dense edgeᶜ := by
  refine dense_grid.mono ?_
  rintro _ ⟨z, rfl⟩
  exact pure_ne z.2

/-- The grid has cardinality at most the continuum. -/
theorem density : Cardinals.density Space ≤ 𝔠 := by
  refine (Cardinals.density_le_iff aleph0_le_continuum).mpr ⟨_, dense_grid,
    mk_range_le.trans ?_⟩
  have hi : #Index = 𝔠 := (mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real
  rw [mk_prod, lift_id, lift_id, hi, mk_nat, continuum_mul_aleph0]

/-- The dense union of countably many compact rows is Lindelöf. -/
theorem weaklyLindelof : WeaklyLindelofSpace Space := by
  refine WeaklyLindelofSpace.of_dense (s := ⋃ n, range (row n))
    (dense_grid.mono ?_) (isLindelof_iUnion fun n ↦ ?_)
  · rintro _ ⟨z, rfl⟩
    exact mem_iUnion.mpr ⟨z.2, mem_range_self _⟩
  · have hc : Continuous (row n) := (continuous_id.prodMk continuous_const).subtype_mk _
    exact (isCompact_range hc).isLindelof


/-- The points of the edge lie in distinct open columns. -/
private theorem columns : ∃ U : edge → Set Space, (∀ i, IsOpen (U i)) ∧
    (∀ i, i.val ∈ U i) ∧ Pairwise fun i j ↦ Disjoint (U i) (U j) := by
  let f (z : Space) := z.val.1
  have hf : Continuous f := continuous_fst.comp continuous_subtypeVal
  refine ⟨fun i ↦ f ⁻¹' {f i.val}, ?_, fun _ ↦ rfl, ?_⟩
  · intro i
    have hn : f i.val ≠ ∞ := fun h ↦ i.val.property (Prod.ext h i.property)
    apply IsOpen.preimage hf
    rw [OnePoint.isOpen_iff_of_notMem (show ∞ ∉ {f i.val} from hn.symm)]
    exact isOpen_discrete _
  · intro i j hij
    apply Disjoint.preimage
    apply disjoint_singleton.mpr
    intro he
    have hi : q i.val = p := i.property
    have hj : q j.val = p := j.property
    exact hij (Subtype.ext (Subtype.ext (Prod.ext he (hi.trans hj.symm))))

/-- Each column isolates its edge point in the edge. -/
theorem discrete_edge : IsDiscrete edge := by
  obtain ⟨U, ho, hm, hd⟩ := columns
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  let i : edge := ⟨x, hx⟩
  refine ⟨U i, ho i, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hm i, hx⟩)⟩
  rintro y ⟨hy, h⟩
  let j : edge := ⟨y, h⟩
  by_contra hn
  exact disjoint_left.mp (hd (show i ≠ j from fun he ↦ hn (congrArg Subtype.val he.symm)))
    hy (hm j)

/-- The surviving points above the free ultrafilter include one for each real. -/
theorem closedDiscreteContinuum :
    ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ continuum ≤ #s := by
  let f : Index → edge := fun x ↦
    ⟨⟨(x, p), fun h ↦ coe_ne_infty x (congrArg Prod.fst h)⟩, rfl⟩
  have hf : Function.Injective f := fun _ _ h ↦
    OnePoint.coe_injective (congrArg (fun z : edge ↦ z.val.val.1) h)
  have he : #Index = continuum := (mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real
  exact ⟨edge, closed_edge, discrete_edge, he.ge.trans (mk_le_of_injective hf)⟩

private theorem finite_off_edge (hc : IsCountablyCompact edgeᶜ) {D : Set Space}
    (hD : IsClosed D) (hd : IsDiscrete D) : (D ∩ edgeᶜ).Finite := by
  by_contra hi
  obtain ⟨x, _, hx⟩ := hc.exists_accPt_of_infinite inter_subset_right hi
  have ha := hx.mono (principal_mono.mpr (inter_subset_left : D ∩ edgeᶜ ⊆ D))
  have hm : x ∈ D := hD.closure_eq ▸ mem_closure_iff_clusterPt.mpr ha.clusterPt
  exact ha.ne (discreteTopology_subtype_iff.mp (isDiscrete_iff_discreteTopology.mp hd) x hm)

/-- Separate the finitely many exceptional points from one another in the plank
and from all edge points by their second coordinates. -/
theorem collectionwiseHausdorff :
    CollectionwiseHausdorffSpace Space := by
  classical
  constructor
  intro D hD hd
  obtain ⟨U, ho, hm, hu⟩ := columns
  have hfin := finite_off_edge countablyCompact hD hd
  obtain ⟨V, hv, hvd⟩ := hfin.t2_separation
  have hsep : Disjoint {p} (q '' (D ∩ edgeᶜ)) := by
    rw [disjoint_singleton_left]
    rintro ⟨x, hx, hxq⟩
    exact hx.2 hxq
  obtain ⟨A, B, hA, hB, ha, hb, hab⟩ :=
    SeparatedNhds.of_finite (finite_singleton _) (hfin.image q) hsep
  let W (i : D) := if h : i.val ∈ edge then U ⟨i.val, h⟩ ∩ q ⁻¹' A
    else V i.val ∩ q ⁻¹' B
  refine ⟨W, ?_, ?_, ?_⟩
  · intro i
    dsimp only [W]
    split
    · exact (ho _).inter (hA.preimage continuous_q)
    · exact (hv _).2.inter (hB.preimage continuous_q)
  · intro i
    dsimp only [W]
    split
    next h => exact ⟨hm _, ha h⟩
    next h => exact ⟨(hv _).1, hb (mem_image_of_mem q ⟨i.property, h⟩)⟩
  · intro i j hij
    dsimp only [W]
    split <;> split
    · exact (hu (fun he ↦ hij (Subtype.ext (congrArg (fun x : edge ↦ x.val) he)))).mono
        inter_subset_left inter_subset_left
    · exact (hab.preimage q).mono inter_subset_right inter_subset_right
    · exact (hab.symm.preimage q).mono inter_subset_right inter_subset_right
    next hi hj =>
      exact (hvd ⟨i.property, hi⟩ ⟨j.property, hj⟩ (fun he ↦ hij (Subtype.ext he))).mono
        inter_subset_left inter_subset_left


/-- A countably compact complement and disjoint open neighbourhoods of the
remaining points give point-finite open refinements of countable covers. -/
private theorem countablyMetacompact_of_disjoint {X : Type*} [TopologicalSpace X] {D : Set X}
    (h : IsCountablyCompact Dᶜ)
    (hc : ∃ U : D → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, i.val ∈ U i) ∧
      Pairwise fun i j ↦ Disjoint (U i) (U j)) :
    CountablyMetacompactSpace X := by
  obtain ⟨U, ho, hm, hd⟩ := hc
  refine ⟨fun V hv hvo hvu ↦ ?_⟩
  obtain ⟨F, hF, hf, hcover⟩ := h.elim_finite_subcover_image hv (U := id) hvo
    (by rw [show (⋃ v ∈ V, id v) = ⋃₀ V from sUnion_eq_biUnion.symm, hvu]; exact subset_univ _)
  have hmem (i : D) : ∃ v ∈ V, i.val ∈ v :=
    mem_sUnion.mp (hvu ▸ mem_univ i.val : i.val ∈ ⋃₀ V)
  choose v hvv hiv using hmem
  let W (i : D) := U i ∩ v i
  refine ⟨F ∪ range W, ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_, ?_⟩
  · rintro s (hs | ⟨i, rfl⟩)
    · exact hvo s (hF hs)
    exact (ho i).inter (hvo _ (hvv i))
  · by_cases hx : x ∈ D
    · let i : D := ⟨x, hx⟩
      exact mem_sUnion.mpr ⟨W i, Or.inr (mem_range_self i), hm i, hiv i⟩
    obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.mp (hcover hx)
    exact mem_sUnion.mpr ⟨s, Or.inl hs, hxs⟩
  · have hs : {i : D | x ∈ U i}.Subsingleton :=
      fun _ hi _ hj ↦ by_contra fun hne ↦ disjoint_left.mp (hd hne) hi hj
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (hf.union (hs.finite.image W)).subset
    rintro _ ⟨⟨s, h | ⟨i, rfl⟩⟩, hx, rfl⟩
    · exact Or.inl h
    exact Or.inr ⟨i, hx.1, rfl⟩
  · rintro s (hs | ⟨i, rfl⟩)
    · exact ⟨s, hF hs, subset_rfl⟩
    exact ⟨v i, hvv i, inter_subset_right⟩

/-- The grid is nonempty. -/
instance : Nonempty Space := ⟨grid (WithTopology.toTopology ⊥ 0, 0)⟩

/-- There is an isolated point at every grid intersection. -/
theorem hasIsolated : HasIsolatedPoint Space :=
  ⟨_, isolated (WithTopology.toTopology ⊥ 0, 0)⟩

/-- Each ordinary column is a copy of the ultrafilter space. -/
theorem contains : ContainsBetaNat Space := by
  let a : Index := WithTopology.toTopology ⊥ 0
  let j (u : Ultrafilter ℕ) : Space :=
    ⟨(a, u), fun h ↦ OnePoint.coe_ne_infty a (congrArg Prod.fst h)⟩
  have hj : Continuous j := (continuous_const.prodMk continuous_id).subtype_mk _
  exact ⟨j, IsEmbedding.of_leftInverse (f := q) (fun _ ↦ rfl) continuous_q hj⟩

/-- Countably many cover elements can be refined point-finitely. -/
theorem countablyMetacompact : CountablyMetacompactSpace Space :=
  countablyMetacompact_of_disjoint countablyCompact columns

/-- Every continuous real function is bounded. -/
theorem pseudo : PseudocompactSpace Space := pseudo_of_dense dense

end TopologyByExample.FortBeta
