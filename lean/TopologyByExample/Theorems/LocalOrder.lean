/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Theorems.SeparatedRealSubsets
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.IrregularLattice
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Spaces.ModifiedFort
public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph

/-!
# Locally orderable spaces

No locally orderable space admits a continuous injection from the plane. Otherwise
an orderable neighbourhood would contain a copy of a circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set TopologicalSpace Function

namespace TopologyByExample

/-- Each point has a neighbourhood carrying the order topology of some linear order. -/
class LocallyOrderableSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- The neighbourhood and its compatible order. -/
  out : ∀ x : X, ∃ U ∈ 𝓝 x, ∃ o : LinearOrder U, @OrderTopology U _ o.toPreorder

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace LocallyOrderableSpace

/-- Transport an orderable neighbourhood along an open embedding. -/
theorem image {f : X → Y} (hf : IsOpenEmbedding f) [h : LocallyOrderableSpace X] (x : X) :
    ∃ U ∈ 𝓝 (f x), ∃ o : LinearOrder U, @OrderTopology U _ o.toPreorder := by
  obtain ⟨U, hu, ho⟩ := h.out x
  exact ⟨f '' U, hf.image_mem_nhds.mpr hu,
    (Homeomorph.linearlyOrderable_iff (hf.isEmbedding.homeomorphImage U)).mp ho⟩

private theorem of_homeomorph (e : X ≃ₜ Y) [LocallyOrderableSpace X] : LocallyOrderableSpace Y :=
  ⟨e.surjective.forall.mpr (image e.isOpenEmbedding)⟩

/-- A linearly orderable space is locally orderable. -/
theorem of_orderable (h : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    LocallyOrderableSpace X :=
  ⟨fun _ ↦ ⟨univ, Filter.univ_mem,
    (Homeomorph.linearlyOrderable_iff (Homeomorph.Set.univ X)).mpr h⟩⟩

/-- A linearly ordered space with its order topology is Hausdorff. -/
theorem locally_hausdorff [h : LocallyOrderableSpace X] : LocallyHausdorffSpace X := by
  constructor
  intro x
  obtain ⟨U, hu, o, ho⟩ := h.out x
  exact ⟨U, hu, inferInstance⟩

/-- A countable metrizable neighbourhood is orderable by the zero-dimensional theorem. -/
theorem of_countable_metrizable [h : LocallyCountableSpace X] [k : LocallyMetrizableSpace X] :
    LocallyOrderableSpace X := by
  constructor
  intro x
  obtain ⟨U, hu, hc⟩ := h.out x
  obtain ⟨V, hv, hm⟩ := k.out x
  have : Countable (U ∩ V : Set X) := (hc.mono inter_subset_left).to_subtype
  have : MetrizableSpace (U ∩ V : Set X) :=
    (IsEmbedding.inclusion inter_subset_right).metrizableSpace
  exact ⟨_, Filter.inter_mem hu hv,
    PolishSpaces.zeroDimensional_secondCountable_t1_linearlyOrderable⟩

/-- Both summands are open. -/
theorem sum [LocallyOrderableSpace X] [LocallyOrderableSpace Y] :
    LocallyOrderableSpace (X ⊕ Y) := by
  constructor
  rintro (x | y)
  · exact image IsOpenEmbedding.inl x
  · exact image IsOpenEmbedding.inr y

/-- A plane mapped continuously and injectively into a space obstructs local orderability. -/
theorem not_of_plane {f : ℝ × ℝ → X} (hf : Continuous f) (hi : Injective f) :
    ¬LocallyOrderableSpace X := by
  intro h
  obtain ⟨U, hu, ho⟩ := h.out (f 0)
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.mp (hf.continuousAt.preimage_mem_nhds hu)
  let b := OpenPartialHomeomorph.univBall (0 : ℝ × ℝ) r
  have bs : ∀ y, y ∈ b.source := by simp [b]
  have binj : Injective b := fun _ _ e ↦ b.injOn (bs _) (bs _) e
  have bu (y : ℝ × ℝ) : f (b y) ∈ U := by
    apply hb
    rw [← OpenPartialHomeomorph.univBall_target _ hr]
    exact b.map_source (bs y)
  let g : Circle → ℝ × ℝ := fun z ↦ Complex.equivRealProdCLM z.val
  have cg : Continuous g := Complex.equivRealProdCLM.continuous.comp continuous_subtypeVal
  have ig : Injective g := Complex.equivRealProdCLM.injective.comp Subtype.val_injective
  let j : Circle → U := fun z ↦ ⟨f (b (g z)), bu (g z)⟩
  have cj : Continuous j :=
    (hf.comp ((OpenPartialHomeomorph.continuous_univBall _ _).comp cg)).subtype_mk _
  have ij : Injective j := fun _ _ e ↦ ig (binj (hi (congrArg Subtype.val e)))
  obtain ⟨o, ht⟩ := ho
  exact CompactHausdorff.not_linearlyOrderable_of_circle_embedding j
    (cj.isClosedEmbedding ij).isEmbedding ⟨o, ht⟩

end LocallyOrderableSpace

/-- Local orderability is preserved under homeomorphisms. -/
theorem Homeomorph.locallyOrderableSpace_iff (e : X ≃ₜ Y) :
    LocallyOrderableSpace X ↔ LocallyOrderableSpace Y :=
  ⟨fun _ ↦ LocallyOrderableSpace.of_homeomorph e,
    fun _ ↦ LocallyOrderableSpace.of_homeomorph e.symm⟩

namespace LocalOrder

open LocallyOrderableSpace

/-- The plane contains a circle in every neighbourhood. -/
theorem plane : ¬LocallyOrderableSpace (ℝ × ℝ) :=
  not_of_plane continuous_id injective_id

/-- The Hilbert cube contains the plane. -/
theorem hilbertCube : ¬LocallyOrderableSpace (ℕ → unitInterval) := by
  obtain ⟨f, hf⟩ := HilbertCube.exists_isEmbedding (ℝ × ℝ)
  exact not_of_plane hf.continuous hf.injective

/-- A stereographic chart in the sphere. -/
theorem sphere : ¬LocallyOrderableSpace (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := by
  obtain ⟨e⟩ := Sphere.nonempty_onePoint_plane_homeomorph
  have h := e.isEmbedding.comp OnePoint.isOpenEmbedding_coe.isEmbedding
  exact not_of_plane h.continuous h.injective

/-- A product of two punctured circles in the torus. -/
theorem torus : ¬LocallyOrderableSpace (Circle × Circle) := by
  obtain ⟨e⟩ := Circle.nonempty_onePoint_real_homeomorph
  have h := e.isEmbedding.comp OnePoint.isOpenEmbedding_coe.isEmbedding
  exact not_of_plane (h.prodMap h).continuous (h.prodMap h).injective

/-- An affine chart in the real projective plane. -/
theorem projectivePlane : ¬LocallyOrderableSpace RealProjectivePlane := by
  let e := Homeomorph.finTwoArrow.symm.trans
    ((PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 2 ↦ ℝ)).symm.toHomeomorph.trans
      CWManifolds.rp2OpenUHomeomorph.symm)
  have h := IsEmbedding.subtypeVal.comp e.isEmbedding
  exact not_of_plane h.continuous h.injective

/-- The open strip in a half-open strip. -/
theorem halfPlane : ¬LocallyOrderableSpace (ℝ × Ico (0 : ℝ) 1) := by
  let e := (SeparatedRealSubsets.intervalReal 0 1 zero_lt_one).symm
  have h := (IsEmbedding.inclusion Ioo_subset_Ico_self).comp e.isEmbedding
  have k := (IsEmbedding.id (X := ℝ)).prodMap h
  exact not_of_plane k.continuous k.injective

open BoxRealPower in
/-- Two free coordinates in the box product. -/
theorem boxRealPower : ¬LocallyOrderableSpace BoxRealPower.Space := by
  let f : ℝ × ℝ → Space := fun z ↦ ⟨fun n ↦ if n = 0 then z.1 else if n = 1 then z.2 else 0⟩
  apply not_of_plane (f := f)
  · apply basis.continuous_iff.mpr
    rintro _ ⟨U, hU, rfl⟩
    by_cases h : ∀ n, n ≠ 0 → n ≠ 1 → (0 : ℝ) ∈ U n
    · have he : f ⁻¹' box U = U 0 ×ˢ U 1 := by
        ext z
        constructor
        · intro hz
          exact ⟨by simpa [f] using hz 0, by simpa [f] using hz 1⟩
        · intro hz n
          by_cases h0 : n = 0
          · simpa [f, h0] using hz.1
          by_cases h1 : n = 1
          · simpa [f, h1] using hz.2
          simp only [f, ite_eq_right h0, ite_eq_right h1]
          exact h n h0 h1
      rw [he]
      exact (hU 0).prod (hU 1)
    · have he : f ⁻¹' box U = ∅ := by
        apply eq_empty_of_forall_notMem
        intro z hz
        exact h fun n h0 h1 ↦ by simpa [f, h0, h1] using hz n
      rw [he]
      exact isOpen_empty
  · intro z w he
    exact Prod.ext (by simpa [f] using congrArg (fun x ↦ x.coord 0) he)
      (by simpa [f] using congrArg (fun x ↦ x.coord 1) he)


private theorem of_denseTrace {e : X ≃ ℝ} {D : Set ℝ} (h : RealExtension.DenseTrace e D)
    (k : ∀ x, e ⁻¹' insert (e x) D ∈ 𝓝 x) : LocallyOrderableSpace X := by
  constructor
  intro x
  let U := e ⁻¹' insert (e x) D
  let f : U → ℝ := e ∘ Subtype.val
  have hi : Injective f := e.injective.comp Subtype.val_injective
  have hf : IsInducing f := by
    apply isInducing_iff_nhds.mpr
    intro y
    refine le_antisymm (Filter.map_le_iff_le_comap.mp
      (h.continuous.comp continuous_subtypeVal).continuousAt) ?_
    rw [nhds_subtype_eq_comap]
    intro S hs
    obtain ⟨T, ht, hts⟩ := Filter.mem_comap.mp hs
    obtain ⟨V, hv, hvt⟩ := h.exists_subset _ T ht
    have hx : ∀ᶠ z in 𝓝 (f y), z = e x → e x ∈ e '' T := by
      by_cases he : e x ∈ e '' T
      · exact Filter.Eventually.of_forall fun _ _ ↦ he
      have hne : f y ≠ e x := fun hy ↦ he ⟨_, mem_of_mem_nhds ht, hy⟩
      exact (eventually_ne_nhds hne).mono fun _ hz eq ↦ (hz eq).elim
    refine Filter.mem_comap.mpr ⟨_, Filter.inter_mem hv hx, fun z hz ↦ hts ?_⟩
    rcases z.property with he | hd
    · exact (e.injective.mem_set_image).mp (show e z.val ∈ e '' T from
        by rw [show e z.val = e x from he]; exact hz.2 he)
    · exact hvt ⟨hd, hz.1⟩
  let := LinearOrder.lift' f hi
  refine ⟨U, k x, inferInstance, ⟨hf.eq_induced.trans ?_⟩⟩
  refine (induced_orderTopology f (fun {_ _} ↦ Iff.rfl) ?_).topology_eq_generate_intervals
  intro a b hab
  obtain ⟨z, hz, hz'⟩ := h.dense.exists_between hab
  exact ⟨⟨e.symm z, .inr (by simpa using hz)⟩, by simpa [f] using hz'⟩

/-- The irrationals together with the centre form an orderable neighbourhood. -/
theorem pointedIrrational : LocallyOrderableSpace PointedIrrationalExtension := by
  apply of_denseTrace PointedIrrationalExtension.denseTrace
  exact fun x ↦ PointedExtension.mem_nhds_iff'.mpr
    ⟨.inl rfl, univ, Filter.univ_mem, fun _ hz ↦ .inr hz.1⟩

open TopologyByExample.KTopology in
/-- Each point of the deleted sequence is isolated within that sequence. -/
theorem kTopology : LocallyOrderableSpace KTopology := by
  apply of_denseTrace (e := toReal) (D := kSetᶜ)
  · refine ⟨continuous_toReal, countable_kSet.dense_compl ℝ, ?_⟩
    intro x s hs
    obtain ⟨V, hvs, hv, hxv⟩ := mem_nhds_iff.mp hs
    obtain ⟨W, hw, B, hb, rfl⟩ := KTopology.isOpen_iff.mp hv
    exact ⟨W, hw.mem_nhds hxv.1, fun _ hz ↦ hvs ⟨hz.2, fun h ↦ hz.1 (hb h)⟩⟩
  · intro x
    by_cases hx : toReal x ∈ kSet
    · rw [nhds_eq_of_mem hx]
      exact Filter.preimage_mem_comap ((eventually_mem_kSet_imp_eq hx).mono fun y hy ↦
        or_iff_not_imp_left.mpr fun hne h ↦ hne (hy h))
    exact Filter.mem_of_superset (isOpen_compl_kSet.mem_nhds hx) fun _ hz ↦ .inr hz

/-- The two sheets are open orderable subspaces. -/
theorem doubled : LocallyOrderableSpace OmegaOnePlusOneDoubledEndpoint := by
  have := of_orderable OmegaOnePlusOne.linearlyOrderable
  constructor
  intro x
  obtain ⟨a, i, rfl⟩ := WithOrigins.exists_mk x
  exact LocallyOrderableSpace.image (WithOrigins.isOpenEmbedding_chart i) a

private theorem clopen_basis [T1Space X] (x : X) (h : ∀ y : X, y ≠ x → IsOpen {y}) :
    ZeroDimensionalSpace X := by
  apply zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
  apply isTopologicalBasis_of_isOpen_of_nhds (s := {s : Set X | IsClopen s}) (fun _ k ↦ k.2)
  intro y U hy hu
  by_cases he : y = x
  · subst y
    refine ⟨U, ⟨isOpen_compl_iff.mp ?_, hu⟩, hy, Subset.rfl⟩
    exact isOpen_iff_mem_nhds.mpr fun z hz ↦ Filter.mem_of_superset
      ((h z (fun e ↦ hz (e.symm ▸ hy))).mem_nhds (mem_singleton _)) (singleton_subset_iff.mpr hz)
  exact ⟨{y}, ⟨isClosed_singleton, h y he⟩, mem_singleton _, singleton_subset_iff.mpr hy⟩

open IrregularLattice in
/-- The standard basic neighbourhoods are countable with at most one nonisolated point. -/
theorem irregular : LocallyMetrizableSpace IrregularLattice := by
  constructor
  intro x
  obtain ⟨U, hu, hi⟩ : ∃ U ∈ 𝓝 x, ∀ y ∈ U, y ≠ x → IsOpen ({y} : Set IrregularLattice) := by
    cases x with
    | corner =>
      refine ⟨cornerNhd 0, (isOpen_cornerNhd _).mem_nhds corner_mem_cornerNhd, ?_⟩
      rintro (_ | j | ⟨i,k⟩) hy he
      · exact (he rfl).elim
      · exact (base_notMem_cornerNhd hy).elim
      · exact isOpen_singleton_iso i k
    | base i =>
      refine ⟨baseNhd i 0, (isOpen_baseNhd _ _).mem_nhds (by simp), ?_⟩
      rintro (_ | j | ⟨a,k⟩) hy he
      · exact (corner_notMem_baseNhd hy).elim
      · exact (he (congrArg base (base_mem_baseNhd.mp hy))).elim
      · exact isOpen_singleton_iso a k
    | iso i k =>
      exact ⟨_, (isOpen_singleton_iso i k).mem_nhds (mem_singleton _),
        fun _ hy he ↦ (he hy).elim⟩
  refine ⟨U, hu, ?_⟩
  have : ZeroDimensionalSpace U := by
    apply clopen_basis ⟨x, mem_of_mem_nhds hu⟩
    intro y he
    have hh := (hi y y.property (fun e ↦ he (Subtype.ext e))).preimage
      (continuous_subtypeVal (p := (· ∈ U)))
    have eq : (Subtype.val : U → IrregularLattice) ⁻¹' {y.val} = {y} := by
      ext z
      exact Subtype.val_injective.eq_iff
    rwa [eq] at hh
  infer_instance

open Filter

private theorem small_ray {A B : Type*} [TopologicalSpace B] [LinearOrder B] [OrderTopology B]
    {p : B} {f : A → B} (hf : Injective f) (ht : Tendsto f cofinite (𝓝 p)) :
    (f ⁻¹' Iio p).Countable := by
  have hfin (a : A) (ha : f a < p) : (f ⁻¹' Iic (f a)).Finite := by
    have k := mem_cofinite.mp (ht (Ioi_mem_nhds ha))
    simpa [← preimage_compl] using k
  let n : (f ⁻¹' Iio p) → ℕ := fun a ↦ (f ⁻¹' Iic (f a)).ncard
  have h (a b : f ⁻¹' Iio p) (hab : f a < f b) : n a < n b :=
    ncard_lt_ncard ⟨preimage_mono (Iic_subset_Iic.mpr hab.le),
      fun k ↦ hab.not_ge (k (show b.val ∈ f ⁻¹' Iic (f b) from le_rfl))⟩ (hfin b b.property)
  apply countable_coe_iff.mp
  apply Injective.countable (f := n)
  intro a b he
  rcases lt_trichotomy (f a) (f b) with h' | h' | h'
  · exact ((h a b h').ne he).elim
  · exact Subtype.ext (hf h')
  · exact ((h b a h').ne he.symm).elim

open scoped _root_.OnePoint

private theorem not_of_fort [DiscreteTopology X] [Uncountable X]
    {f : OnePoint X → Y} (hc : Continuous f) (hi : Injective f) :
    ¬LocallyOrderableSpace Y := by
  intro h
  obtain ⟨U, hu, o, ho⟩ := h.out (f ∞)
  let V := f ⁻¹' U
  have hv : V ∈ 𝓝 (∞ : OnePoint X) := hc.continuousAt.preimage_mem_nhds hu
  let p : V := ⟨∞, mem_of_mem_nhds hv⟩
  let g : V → U := fun v ↦ ⟨f v, v.property⟩
  have hg : Injective g := fun _ _ e ↦ Subtype.ext (hi (congrArg Subtype.val e))
  have ht : Tendsto g cofinite (𝓝 (g p)) := by
    have cg : Continuous g := (hc.comp continuous_subtypeVal).subtype_mk _
    refine (cg.tendsto p).mono_left ?_
    rw [nhds_subtype_eq_comap]
    exact (Subtype.val_injective.tendsto_cofinite.mono_right
      FortSpaces.nhds_infty_le_cofinite).le_comap
  have hl := small_ray hg ht
  have hr := small_ray (B := Uᵒᵈ) (f := g) (p := g p) hg ht
  have hV : Countable V := by
    apply countable_univ_iff.mp
    refine ((hl.union hr).insert p).mono fun z _ ↦ ?_
    rcases lt_trichotomy (g z) (g p) with h | h | h
    · exact .inr (.inl h)
    · exact .inl (hg h)
    · exact .inr (.inr h)
  have hVc := mem_cofinite.mp (FortSpaces.nhds_infty_le_cofinite hv)
  have hX := (countable_coe_iff.mp hV).union hVc.countable
  rw [union_compl_self] at hX
  have := countable_univ_iff.mp hX
  exact not_countable (OnePoint.coe_injective.countable : Countable X)

/-- No orderable neighbourhood of the point at infinity exists in an uncountable Fort space. -/
theorem fort [DiscreteTopology X] [Uncountable X] : ¬LocallyOrderableSpace (OnePoint X) :=
  not_of_fort continuous_id injective_id

/-- Restrict to the Fort space obtained by retaining just one point at infinity. -/
theorem modifiedFort : ¬LocallyOrderableSpace (ModifiedFort ℝ) := by
  let _ : TopologicalSpace ℝ := ⊥
  have : DiscreteTopology ℝ := ⟨rfl⟩
  have h := ModifiedFort.isOpenEmbedding_ofOnePoint (X := ℝ) false
  exact not_of_fort h.continuous h.injective

end LocalOrder

end TopologyByExample
