/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalOrderCover
public import TopologyByExample.Theorems.LeafBundle022
public import TopologyByExample.Theorems.OrderPairs
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.OneManifoldClassification
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Theorems.HighLeverageImplications
import all TopologyByExample.Theorems.HighLeverageImplications
import all TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import all TopologyByExample.Theorems.ExistingCharacterisations
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Recognising a circle by its fundamental group

In a locally orderable space with unique sequential limits, the image of a path is a
Hausdorff second-countable locally path connected space. It inherits local orderability.
A loop which is not null-homotopic therefore traces out a circle. The image of this
circle is both open and closed in the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.OrderedRecognition

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- In a radial space with unique sequential limits, continuous maps from compact
second-countable spaces are closed. -/
theorem closedMap [RadialSpace X] [UniqueSequentialLimitsSpace X]
    [CompactSpace Y] [SecondCountableTopology Y] {f : Y → X} (hf : Continuous f) :
    IsClosedMap f := by
  intro K hK
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨D, hDc, hDK, hKD⟩ := exists_countable_dense_subset K
  have hxd : x ∈ closure (f '' D) :=
    closure_minimal ((image_mono hKD).trans (image_closure_subset_closure_image hf))
      isClosed_closure hx
  obtain ⟨S, hne, o, hwf, hS, ht⟩ := RadialSpace.out _ _ hxd
  have : Countable S := ((hDc.image f).mono hS).to_subtype
  obtain ⟨u, hu⟩ := (atTop : Filter S).exists_seq_tendsto
  choose v hv he using fun n ↦ hS (u n).property
  have ht' : Tendsto (f ∘ v) atTop (𝓝 x) := by
    rw [show f ∘ v = Subtype.val ∘ u from funext he]
    exact ht.comp hu
  obtain ⟨y, hy, φ, hφ, hlim⟩ := hK.isCompact.tendsto_subseq (fun n ↦ hDK (hv n))
  exact ⟨y, hy, UniqueSequentialLimitsSpace.eq_of_tendsto
    ((hf.tendsto y).comp hlim) (ht'.comp hφ.tendsto_atTop)⟩

private theorem hausdorff [T1Space X] [NormalSpace Y] {f : Y → X}
    (hf : Continuous f) (hc : IsClosedMap f) (hs : Surjective f) : T2Space X := by
  constructor
  intro x y hxy
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := normal_separation
    (isClosed_singleton (x := x) |>.preimage hf)
    (isClosed_singleton (x := y) |>.preimage hf)
    ((disjoint_singleton.mpr hxy).preimage f)
  refine ⟨(f '' Uᶜ)ᶜ, (f '' Vᶜ)ᶜ, (hc _ hu.isClosed_compl).isOpen_compl,
    (hc _ hv.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
  · rintro ⟨z, hz, h⟩
    exact hz (hx h)
  · rintro ⟨z, hz, h⟩
    exact hz (hy h)
  · apply disjoint_left.mpr
    intro w hw hw'
    obtain ⟨z, rfl⟩ := hs w
    exact disjoint_left.mp hd (not_not.mp fun hz ↦ hw ⟨z, hz, rfl⟩)
      (not_not.mp fun hz ↦ hw' ⟨z, hz, rfl⟩)

variable [LocallyOrderableSpace X]

/-- A locally path connected subspace inherits local orderability. -/
theorem localOrder [LocallyPathConnectedSpace Y] {f : Y → X} (hf : IsEmbedding f) :
    LocallyOrderableSpace Y := by
  constructor
  intro y
  obtain ⟨W, hw, o, ho⟩ := LocallyOrderableSpace.out (f y)
  obtain ⟨U, ⟨hu, hp⟩, hs⟩ := (path_connected_basis y).mem_iff.mp
    ((hf.continuous.tendsto y) hw)
  let g : U → W := fun z ↦ ⟨f z.val, hs z.property⟩
  have hg : IsEmbedding g := IsEmbedding.subtypeVal.of_comp_iff.mp
    (hf.comp IsEmbedding.subtypeVal)
  have : PathConnectedSpace U := isPathConnected_iff_pathConnectedSpace.mp hp
  have : OrdConnected (range g) := (isPreconnected_range hg.continuous).ordConnected
  exact ⟨U, hu, (Homeomorph.linearlyOrderable_iff hg.toHomeomorph).mpr
    ⟨inferInstance, inferInstance⟩⟩

variable [UniqueSequentialLimitsSpace X]

local instance : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace

/-- A path image is Hausdorff, second countable and locally path connected. -/
theorem curve {f : I → X} (hf : Continuous f) :
    T2Space (range f) ∧ SecondCountableTopology (range f) ∧
      LocallyPathConnectedSpace (range f) := by
  have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
  have : RadialSpace X := radial_local_order
  have hc : IsClosedMap (rangeFactorization f) := by
    intro K hK
    rw [← preimage_image_eq (rangeFactorization f '' K) Subtype.val_injective, ← image_comp]
    exact (closedMap hf _ hK).preimage continuous_subtypeVal
  have : T2Space (range f) :=
    hausdorff hf.rangeFactorization hc rangeFactorization_surjective
  exact ⟨this, CompactHausdorff.secondCountable_of_continuous_surjective_compact_t2
    hf.rangeFactorization rangeFactorization_surjective,
    (hc.isQuotientMap hf.rangeFactorization
      rangeFactorization_surjective).locallyPathConnectedSpace⟩

private theorem openLine [LinearOrder Y] [OrderTopology Y] {f : ℝ → Y} (hf : Continuous f)
    (hi : Injective f) : IsOpen (range f) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨t, rfl⟩
  obtain ⟨a, ha⟩ := exists_lt t
  obtain ⟨b, hb⟩ := exists_gt t
  have hL := ((isPreconnected_Iic (a := t)).image f hf.continuousOn).ordConnected
  have hR := ((isPreconnected_Ici (a := t)).image f hf.continuousOn).ordConnected
  have hLa := mem_image_of_mem f (show a ∈ Iic t from ha.le)
  have hLt := mem_image_of_mem f (show t ∈ Iic t from le_rfl)
  have hRb := mem_image_of_mem f (show b ∈ Ici t from hb.le)
  have hRt := mem_image_of_mem f (show t ∈ Ici t from le_rfl)
  have haR : f a ∉ f '' Ici t := by
    rintro ⟨z, hz, he⟩
    exact ha.not_ge (hi he ▸ hz : t ≤ a)
  have hbL : f b ∉ f '' Iic t := by
    rintro ⟨z, hz, he⟩
    exact hb.not_ge (hi he ▸ hz : b ≤ t)
  have hc := (isPreconnected_range hf).ordConnected
  rcases le_total (f a) (f b) with h | h
  · have hl : f a < f t := lt_of_not_ge fun he ↦ haR (hR.out hRt hRb ⟨he, h⟩)
    have hr : f t < f b := lt_of_not_ge fun he ↦ hbL (hL.out hLa hLt ⟨h, he⟩)
    exact mem_of_superset (Icc_mem_nhds hl hr) (hc.out (mem_range_self a) (mem_range_self b))
  · have hl : f b < f t := lt_of_not_ge fun he ↦ hbL (hL.out hLt hLa ⟨he, h⟩)
    have hr : f t < f a := lt_of_not_ge fun he ↦ haR (hR.out hRb hRt ⟨h, he⟩)
    exact mem_of_superset (Icc_mem_nhds hl hr) (hc.out (mem_range_self b) (mem_range_self a))

omit [UniqueSequentialLimitsSpace X] in
/-- An embedded one-manifold without boundary is open in a locally orderable space. -/
theorem openManifold {f : Y → X} (hf : Continuous f) (hi : Injective f)
    (h : LocalModels.Charts Y ℝ) : IsOpen (range f) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨y, rfl⟩
  obtain ⟨W, hw, o, ho⟩ := LocallyOrderableSpace.out (f y)
  obtain ⟨e, he⟩ := h.out y
  have ht := e.map_source he
  have hW : W ∈ 𝓝 (f (e.symm (e y))) := by rwa [e.left_inv he]
  obtain ⟨a, b, hy, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (inter_mem
    (e.open_target.mem_nhds ht) ((hf.tendsto _ |>.comp (e.continuousAt_symm ht)) hW))
  let g : Ioo a b → W := fun t ↦ ⟨f (e.symm t.val), (hs t.property).2⟩
  have hg : Continuous g :=
    (hf.comp (e.continuousOn_symm.comp_continuous continuous_subtypeVal
      fun t ↦ (hs t.property).1)).subtype_mk _
  have hgi : Injective g := fun p q hpq ↦ Subtype.ext
    (e.symm.injOn (hs p.property).1 (hs q.property).1 (hi (congrArg Subtype.val hpq)))
  let d := Characterisations.homeomorphRealOfIoo (hy.1.trans hy.2)
  have hgO : IsOpen (range g) := by
    simpa only [d.symm.surjective.range_comp] using openLine (hg.comp d.symm.continuous)
      (hgi.comp d.symm.injective)
  let p : W := g ⟨e y, hy⟩
  have heq : p.val = f y := congrArg f (e.left_inv he)
  rw [← heq, ← nhdsWithin_eq_nhds.mpr (show W ∈ 𝓝 p.val by rwa [heq]),
    ← map_nhds_subtypeVal p]
  apply mem_of_superset (image_mem_map (hgO.mem_nhds (mem_range_self (⟨e y, hy⟩ : Ioo a b))))
  rintro _ ⟨_, ⟨s, rfl⟩, rfl⟩
  exact mem_range_self _

local instance : PathConnectedSpace I :=
  isPathConnected_iff_pathConnectedSpace.mp ((convex_Icc (0 : ℝ) 1).isPathConnected
    ⟨0, unitInterval.zero_mem⟩)

/-- A nonconstant path traces out an arc or a circle. -/
theorem arc_or_circle {f : I → X} (hf : Continuous f) [Nontrivial (range f)] :
    Nonempty (range f ≃ₜ I) ∨ Nonempty (range f ≃ₜ Circle) := by
  obtain ⟨ht, hs, hp⟩ := curve hf
  have : CompactSpace (range f) := isCompact_iff_compactSpace.mp (isCompact_range hf)
  have : PathConnectedSpace (range f) :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_range hf)
  have : LocallyOrderableSpace (range f) :=
    localOrder (IsEmbedding.subtypeVal (p := (· ∈ range f)))
  by_cases hm : LocalModels.Charts (range f) ℝ
  · exact Or.inr (Characterisations.compact_connected_oneManifold hm
      (not_isEmpty_iff.mpr inferInstance))
  have hn : ¬ HasIsolatedPoint (range f) := by
    intro h
    obtain ⟨z, hz⟩ := h.exists_isOpen_singleton
    obtain ⟨w, hw⟩ := exists_ne z
    have he := IsClopen.eq_univ ⟨isClosed_singleton, hz⟩ (singleton_nonempty z)
    exact hw (show w ∈ ({z} : Set (range f)) from he.symm ▸ mem_univ w)
  exact Or.inl (Characterisations.compact_connected_oneManifold_with_boundary_not_manifold
    (LocallyOrderableSpace.pathHalfLine hn) hm)

private theorem essential {x : X} (p : Path x x) (hn : ¬p.Homotopic (Path.refl x)) :
    Nonempty (range p ≃ₜ Circle) := by
  let y : range p := ⟨x, 0, p.source⟩
  let q : Path y y :=
    ⟨⟨rangeFactorization p, p.continuous.rangeFactorization⟩, Subtype.ext p.source,
      Subtype.ext p.target⟩
  have hc : ¬ContractibleSpace (range p) := by
    intro h
    exact hn ((SimplyConnectedSpace.paths_homotopic q (Path.refl y)).map
      ⟨Subtype.val, continuous_subtypeVal⟩)
  rcases subsingleton_or_nontrivial (range p) with hs | ht
  · have : Nonempty (range p) := ⟨y⟩
    exact (hc inferInstance).elim
  rcases arc_or_circle p.continuous with h | h
  · obtain ⟨e⟩ := h
    have : ContractibleSpace I :=
      (convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, unitInterval.zero_mem⟩
    exact absurd e.contractibleSpace hc
  exact h

/-- If the fundamental group at a point is nontrivial, its path component is a clopen
circle. In particular, it is also a connected component. -/
theorem circleComponent (x : X) (hn : ¬Subsingleton (FundamentalGroup X x)) :
    IsClopen (pathComponent x) ∧ Nonempty (pathComponent x ≃ₜ Circle) := by
  have hloop : ∃ p : Path x x, ¬p.Homotopic (Path.refl x) := by
    by_contra! h
    apply hn
    constructor
    rintro ⟨p⟩ ⟨q⟩
    refine Quotient.inductionOn₂ p q fun s t ↦ ?_
    exact congrArg CategoryTheory.End.of (Quotient.sound ((h s).trans (h t).symm))
  obtain ⟨p, hp⟩ := hloop
  obtain ⟨e⟩ := essential p hp
  have : RadialSpace X := radial_local_order
  have hc : IsClopen (range p) := by
    refine ⟨(closedMap p.continuous).isClosed_range, ?_⟩
    simpa only [Subtype.range_val] using openManifold
      (continuous_subtypeVal (p := (· ∈ range p))) Subtype.val_injective
      ((LocalModels.charts_iff e).mpr LocalModels.circle)
  have hx : x ∈ range p := ⟨0, p.source⟩
  have he : pathComponent x = range p :=
    Subset.antisymm ((pathComponent_subset_component x).trans (hc.connectedComponent_subset hx))
      ((isPathConnected_range p.continuous).subset_pathComponent hx)
  rw [he]
  exact ⟨hc, ⟨e⟩⟩

/-- Every nontrivial fundamental group is infinite cyclic. -/
theorem cyclic (x : X) (hn : ¬Subsingleton (FundamentalGroup X x)) :
    Nonempty (FundamentalGroup X x ≃* Multiplicative ℤ) := by
  obtain ⟨e⟩ := (circleComponent x hn).2
  let y : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  obtain ⟨φ⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int (e y)
  exact ⟨(HighLeverage.fundamentalGroupPathComponentEquiv x).symm.trans
    ((Homeomorph.fundamentalGroupMulEquiv e y).trans φ)⟩

/-- Every fundamental group is abelian. -/
theorem abelian : AbelianFundamentalGroupSpace X := by
  refine ⟨fun x a b ↦ ?_⟩
  by_cases hs : Subsingleton (FundamentalGroup X x)
  · exact Subsingleton.elim _ _
  obtain ⟨φ⟩ := cyclic x hs
  exact φ.injective (by rw [map_mul, map_mul, mul_comm])

/-- Every fundamental group is finitely generated. -/
theorem finitelyGenerated : FinitelyGeneratedFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  by_cases hs : Subsingleton (FundamentalGroup X x)
  · exact inferInstance
  obtain ⟨φ⟩ := cyclic x hs
  exact Group.fg_of_surjective (f := φ.symm.toMonoidHom) φ.symm.surjective

/-- A connected locally orderable space with unique sequential limits and an infinite
fundamental group is a circle. -/
theorem circle [PreconnectedSpace X] (hn : ¬FiniteFundamentalGroupSpace X) :
    Nonempty (X ≃ₜ Circle) := by
  by_contra hc
  apply hn
  refine ⟨fun x ↦ ?_⟩
  by_cases hs : Subsingleton (FundamentalGroup X x)
  · exact inferInstance
  obtain ⟨h, ⟨e⟩⟩ := circleComponent x hs
  have he := h.eq_univ ⟨x, mem_pathComponent_self x⟩
  exact absurd ⟨(Homeomorph.Set.univ X).symm.trans ((Homeomorph.setCongr he.symm).trans e)⟩ hc

/-- Nonzero first homology also recognises the circle. -/
theorem circleOfHomology [PreconnectedSpace X] (hn : ¬TrivialFirstHomologySpace X) :
    Nonempty (X ≃ₜ Circle) := by
  apply circle
  intro h
  have : TorsionFreeFundamentalGroupSpace X := LocalOrderCover.torsionFree
  exact hn
    HighLeverage.finiteFundamentalGroup_torsionFreeFundamentalGroup_implies_trivialFirstHomology

end TopologyByExample.OrderedRecognition
