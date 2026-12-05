import Engelking.Glossary.Ch6
import Engelking.Ch3.S3_7.I3_7_21
import Engelking.Ch3.S3_7.I3_7_24
import Engelking.Ch4.S4_4.I4_4_15
import Engelking.Ch5.S5_1.I5_1_33
import Engelking.Ch5.S5_1.I5_1_35
import Engelking.Ch6.S6_2.I6_2_22
open Set Topology
namespace Engelking

universe u v

-- LOCAL DEF: the map `h : Z → Y` of 6.2.22 with `h ∘ g = f`, on classes `[x]` given by `h [x] = f x`.
/-- Engelking 6.2.D.observe-Z-shared-properties. The map `h : Z → Y` of the factorisation `f = h ∘ g` of 6.2.22,
defined on the quotient `Z = X/E` by `h [x] = f x`. It is well defined because `E` relates only points of one fibre
of `f` (`fiberComponentRel_fiber`). -/
def fiberComponentFactor {X : Type u} {Y : Type v} [TopologicalSpace X] (f : X → Y) :
    FiberComponentSpace f → Y :=
  Quotient.lift f (fun a b h => (fiberComponentRel_fiber f (h : fiberComponentRel f a b)).symm)

/-! ### Auxiliary facts about the fibre-component quotient -/

/-- The quotient map onto the fibre-component space. -/
private abbrev qmk {X : Type u} {Y : Type v} [TopologicalSpace X] (f : X → Y) : X → FiberComponentSpace f :=
  Quotient.mk (fiberComponentSetoid f)

private lemma continuous_qmk {X : Type u} {Y : Type v} [TopologicalSpace X] (f : X → Y) :
    Continuous (qmk f) :=
  continuous_quotient_mk'

private lemma surj_fiberComponentMap {X : Type u} {Y : Type v} [TopologicalSpace X] (f : X → Y) :
    Function.Surjective (fiberComponentMap f) := by
  intro z
  obtain ⟨x, rfl⟩ := Quotient.exists_rep z
  exact ⟨x, rfl⟩

private lemma qmk_preimage {X : Type u} {Y : Type v} [TopologicalSpace X] {f : X → Y} (x : X) :
    qmk f ⁻¹' {qmk f x} = connectedComponentIn (f ⁻¹' {f x}) x := by
  ext x'
  rw [Set.mem_preimage, Set.mem_singleton_iff, Quotient.eq]
  exact ⟨fun h => fiberComponentRel_symm f h, fun h => fiberComponentRel_symm f h⟩

/-- The fibre-component class of a point is closed in `X`. -/
private lemma isClosed_fiberComponentIn {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsPerfectMapping f) (x : X) :
    IsClosed (connectedComponentIn (f ⁻¹' {f x}) x) := by
  have := hf.t2Space
  have : CompactSpace ↥(f ⁻¹' {f x}) := isCompact_iff_compactSpace.1 (hf.2.2 (f x))
  have hx : x ∈ f ⁻¹' {f x} := Set.mem_singleton (f x)
  rw [connectedComponentIn_eq_image hx]
  exact ((isClosed_connectedComponent (x := (⟨x, hx⟩ : ↥(f ⁻¹' {f x})))).isCompact.image
    continuous_subtype_val).isClosed

private lemma qmk_isClosedMapping {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsPerfectMapping f) : IsClosedMapping (qmk f) :=
  isClosedMapping_iff.2 ⟨continuous_qmk f, isClosedEquivalence_iff.1 (isClosedEquivalence_fiberComponentSetoid hf)⟩

private lemma continuous_fiberComponentFactor {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsPerfectMapping f) : Continuous (fiberComponentFactor f) :=
  hf.continuous.quotient_lift (fun _ _ hab => (fiberComponentRel_fiber f hab).symm)

/-- The fibres of the quotient map are compact. -/
private lemma qmk_fibre_compact {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsPerfectMapping f) (z : FiberComponentSpace f) : IsCompact (qmk f ⁻¹' {z}) := by
  obtain ⟨x, rfl⟩ := Quotient.exists_rep z
  show IsCompact (qmk f ⁻¹' {qmk f x})
  rw [qmk_preimage]
  exact (hf.2.2 (f x)).of_isClosed_subset (isClosed_fiberComponentIn hf x) (connectedComponentIn_subset _ _)

/-- The fibre-component map is a perfect mapping. -/
private lemma isPerfectMapping_qmk {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsPerfectMapping f) : IsPerfectMapping (fiberComponentMap f) := by
  unfold IsPerfectMapping
  exact ⟨hf.1, qmk_isClosedMapping hf, fun z => qmk_fibre_compact hf z⟩

/-- The space `Z` of 6.2.22 is Hausdorff. -/
private lemma t2Space_fiberComponentSpace {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : IsPerfectMapping f) : T2Space (FiberComponentSpace f) :=
  t2Space_isInvariantOf_perfectMapping X (FiberComponentSpace f) (fiberComponentMap f)
    (isPerfectMapping_qmk hf) (isPerfectMapping_qmk hf).continuous (surj_fiberComponentMap f) hf.1

/-- The map `h : Z → Y` of the factorisation is a perfect mapping. -/
private lemma isPerfectMapping_fiberComponentFactor_aux {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsPerfectMapping f) :
    IsPerfectMapping (fiberComponentFactor f) := by
  have hhclosed : IsClosedMapping (fiberComponentFactor f) := by
    refine isClosedMapping_iff.2 ⟨continuous_fiberComponentFactor hf, fun A hA => ?_⟩
    have himg : fiberComponentFactor f '' A = f '' (qmk f ⁻¹' A) := by
      ext y
      constructor
      · rintro ⟨z, hz, rfl⟩
        obtain ⟨x, rfl⟩ := Quotient.exists_rep z
        exact ⟨x, hz, rfl⟩
      · rintro ⟨x, hx, rfl⟩
        exact ⟨qmk f x, hx, rfl⟩
    rw [himg]
    exact (hf.2.1 : Continuous f ∧ ∀ A : Set X, IsClosed A → IsClosed (f '' A)).2 _
      (hA.preimage (continuous_qmk f))
  have hhfib : ∀ y : Y, IsCompact (fiberComponentFactor f ⁻¹' {y}) := by
    intro y
    have hset : fiberComponentFactor f ⁻¹' {y} = qmk f '' (f ⁻¹' {y}) := by
      ext z
      constructor
      · intro hz
        obtain ⟨x, rfl⟩ := Quotient.exists_rep z
        exact ⟨x, hz, rfl⟩
      · rintro ⟨x, hx, rfl⟩
        exact hx
    rw [hset]
    exact (hf.2.2 y).image (continuous_qmk f)
  unfold IsPerfectMapping
  exact ⟨t2Space_fiberComponentSpace f hf, hhclosed, hhfib⟩

/-- Local compactness of the base `Y` passes to `Z` under a perfect mapping `h : Z → Y`
(the argument of 3.7.24, with the universes of `Z` and `Y` kept apart). -/
private lemma isLocallyCompactSpace_of_perfect_base {Z : Type u} {Y : Type v} [TopologicalSpace Z]
    [TopologicalSpace Y] {h : Z → Y} (hf : IsPerfectMapping h) (hY : IsLocallyCompactSpace Y) :
    IsLocallyCompactSpace Z := by
  unfold IsLocallyCompactSpace at hY ⊢
  intro x
  obtain ⟨U, ⟨hUo, hfxU⟩, hUc⟩ := hY (h x)
  have hK : IsCompactSpace ↥(h ⁻¹' closure U) := isCompactSpace_preimage_of_isPerfectMapping hf hUc
  have hKc : IsCompact (h ⁻¹' closure U) := isCompact_iff_compactSpace.2 hK.2
  have hVo : IsOpen (h ⁻¹' U) := hUo.preimage hf.continuous
  have hxV : x ∈ h ⁻¹' U := hfxU
  refine ⟨h ⁻¹' U, ⟨hVo, hxV⟩, ?_⟩
  have hcl : IsCompact (closure (h ⁻¹' U)) :=
    hKc.of_isClosed_subset isClosed_closure (hf.continuous.closure_preimage_subset U)
  have hZt : T2Space Z := hf.t2Space
  exact ⟨inferInstance, isCompact_iff_compactSpace.1 hcl⟩

/-- Paracompactness of the base `Y` passes to `Z` under a perfect mapping `h : Z → Y` (the argument of 5.1.35).
The refinement produced there is indexed by pairs in the universe of `Y`; it is re-indexed by the set of its
distinct members, which are subsets of `Z` and so live in the universe of `Z`. -/
private lemma paracompactSpace_of_perfect_base {Z : Type u} {Y : Type v} [TopologicalSpace Z]
    [TopologicalSpace Y] {h : Z → Y} (hcont : Continuous h) (hcm : IsClosedMapping h)
    (hfib : ∀ y : Y, IsCompact (h ⁻¹' {y})) (hY : ParacompactSpace Y) : ParacompactSpace Z := by
  refine ⟨fun α s hs hcov => ?_⟩
  have hS : ∀ y : Y, ∃ F : Finset α, h ⁻¹' {y} ⊆ ⋃ i ∈ F, s i := fun y =>
    (hfib y).elim_finite_subcover s hs (fun x _ => by rw [hcov]; exact mem_univ x)
  choose S hS using hS
  have hV : ∀ y : Y, ∃ V : Set Y, IsNbhd y V ∧ h ⁻¹' V ⊆ ⋃ i ∈ S y, s i := fun y =>
    (isClosedMapping_iff_forall_nbhd_preimage_subset hcont).1 hcm y _
      (isOpen_biUnion fun i _ => hs i) (hS y)
  choose V hV using hV
  have hVo : ∀ y, IsOpen (V y) := fun y => (hV y).1.1
  have hVcov : ⋃ y, V y = univ := eq_univ_of_forall fun y => mem_iUnion.2 ⟨y, (hV y).1.2⟩
  obtain ⟨β, W, hWo, hWcov, hWf, hWV⟩ := hY.locallyFinite_refinement Y V hVo hVcov
  choose yb hyb using hWV
  let t : (Σ b : β, ↥(S (yb b))) → Set Z := fun p => h ⁻¹' (W p.1) ∩ s p.2.1
  have ht_open : ∀ p, IsOpen (t p) := fun p => ((hWo p.1).preimage hcont).inter (hs _)
  have ht_cov : ∀ z : Z, ∃ p, z ∈ t p := by
    intro z
    have hz : h z ∈ ⋃ b, W b := by rw [hWcov]; exact mem_univ _
    obtain ⟨b, hb⟩ := mem_iUnion.1 hz
    have hzS : z ∈ ⋃ i ∈ S (yb b), s i := (hV (yb b)).2 (hyb b hb)
    obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.1 hzS
    exact ⟨⟨b, ⟨i, hi⟩⟩, hb, hzi⟩
  refine ⟨↥(Set.range t), fun c => c.1, ?_, ?_, ?_, ?_⟩
  · rintro ⟨_, p, rfl⟩
    exact ht_open p
  · refine eq_univ_of_forall fun z => ?_
    obtain ⟨p, hp⟩ := ht_cov z
    exact mem_iUnion.2 ⟨⟨t p, p, rfl⟩, hp⟩
  · intro x
    obtain ⟨N, hN, hNf⟩ := hWf (h x)
    refine ⟨h ⁻¹' N, hcont.continuousAt.preimage_mem_nhds hN, ?_⟩
    have hfin : {p : (Σ b : β, ↥(S (yb b))) | (t p ∩ h ⁻¹' N).Nonempty}.Finite := by
      refine (hNf.biUnion fun b _ => Set.finite_range (Sigma.mk b)).subset ?_
      rintro ⟨b, i⟩ ⟨z, ⟨⟨hzW, _⟩, hzN⟩⟩
      exact mem_iUnion₂.2 ⟨b, ⟨h z, hzW, hzN⟩, ⟨i, rfl⟩⟩
    refine Set.Finite.of_finite_image (f := fun c : ↥(Set.range t) => c.1)
      ((hfin.image t).subset ?_) Subtype.val_injective.injOn
    rintro _ ⟨c, hc, rfl⟩
    obtain ⟨p, hp⟩ := c.2
    refine ⟨p, ?_, hp⟩
    show (t p ∩ h ⁻¹' N).Nonempty
    rw [hp]
    exact hc
  · rintro ⟨_, p, rfl⟩
    exact ⟨p.2.1, Set.inter_subset_right⟩

/-! ### The statements of 6.2.D.observe-Z-shared-properties -/

/-- Engelking 6.2.D.observe-Z-shared-properties. For a perfect mapping `f : X → Y`, the space `Z` is a continuous image
of `X` under a perfect mapping, namely the natural map `g : X → Z`. -/
theorem isPerfectMapping_fiberComponentMap {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : IsPerfectMapping f) :
    IsPerfectMapping (fiberComponentMap f) := by
  exact isPerfectMapping_qmk hf

/-- Engelking 6.2.D.observe-Z-shared-properties. For a perfect mapping `f : X → Y`, the space `Z` is an inverse image of
`Y` under a perfect mapping, namely the map `h : Z → Y` of the factorisation `f = h ∘ g`. -/
theorem isPerfectMapping_fiberComponentFactor {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : IsPerfectMapping f) :
    IsPerfectMapping (fiberComponentFactor f) := by
  exact isPerfectMapping_fiberComponentFactor_aux hf

/-- Engelking 6.2.D.observe-Z-shared-properties. For a perfect mapping `f : X → Y`, if `X` or `Y` is compact, then so
is `Z`. -/
theorem isCompactSpace_fiberComponentSpace {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : IsPerfectMapping f) (hXY : IsCompactSpace X ∨ IsCompactSpace Y) :
    IsCompactSpace (FiberComponentSpace f) := by
  unfold IsCompactSpace
  refine ⟨t2Space_fiberComponentSpace f hf, ?_⟩
  rcases hXY with hX | hY
  · have : CompactSpace X := hX.2
    have hu : IsCompact (fiberComponentMap f '' univ) := isCompact_univ.image (continuous_qmk f)
    rw [Set.image_univ_of_surjective (surj_fiberComponentMap f)] at hu
    exact isCompact_univ_iff.1 hu
  · have hfac := isPerfectMapping_fiberComponentFactor f hf
    have : CompactSpace Y := hY.2
    have hu : IsCompact (fiberComponentFactor f ⁻¹' univ) :=
      (isPerfectMapping_iff_isProperMap.1 hfac).2.isCompact_preimage isCompact_univ
    rw [Set.preimage_univ] at hu
    exact isCompact_univ_iff.1 hu

/-- Engelking 6.2.D.observe-Z-shared-properties. For a perfect mapping `f : X → Y`, if `X` or `Y` is locally compact,
then so is `Z`. -/
theorem isLocallyCompactSpace_fiberComponentSpace {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : IsPerfectMapping f) (hXY : IsLocallyCompactSpace X ∨ IsLocallyCompactSpace Y) :
    IsLocallyCompactSpace (FiberComponentSpace f) := by
  rcases hXY with hX | hY
  · exact isLocallyCompactSpace_isInvariantOf_perfectMapping X (FiberComponentSpace f) (fiberComponentMap f)
      (isPerfectMapping_qmk hf) (isPerfectMapping_qmk hf).continuous (surj_fiberComponentMap f) hX
  · exact isLocallyCompactSpace_of_perfect_base (isPerfectMapping_fiberComponentFactor f hf) hY

/-- Engelking 6.2.D.observe-Z-shared-properties. For a perfect mapping `f : X → Y`, if `X` or `Y` is paracompact,
then so is `Z`. -/
theorem isParacompact_fiberComponentSpace {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : IsPerfectMapping f) (hXY : IsParacompact X ∨ IsParacompact Y) :
    IsParacompact (FiberComponentSpace f) := by
  rcases hXY with hX | hY
  · exact isParacompact_of_isClosedMapping_surjective hX (fiberComponentMap f) (isPerfectMapping_qmk hf).2.1
      (surj_fiberComponentMap f)
  · have hfac := isPerfectMapping_fiberComponentFactor f hf
    exact isParacompact_iff.2 ⟨t2Space_fiberComponentSpace f hf,
      paracompactSpace_of_perfect_base hfac.continuous hfac.2.1 hfac.2.2 (isParacompact_iff.1 hY).2⟩

/-- Engelking 6.2.D.observe-Z-shared-properties. For a perfect mapping `f : X → Y` with `X` metrizable, the space `Z`
is metrizable. -/
theorem isMetrizable_fiberComponentSpace {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : IsPerfectMapping f) (hX : IsMetrizable X) :
    IsMetrizable (FiberComponentSpace f) :=
  isMetrizable_of_isPerfectMapping (fiberComponentMap f) (isPerfectMapping_qmk hf)
    (surj_fiberComponentMap f) hX

end Engelking
