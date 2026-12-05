import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_8
import Engelking.Ch3.S3_1.I3_1_17
import Engelking.Ch3.S3_2.I3_2_5
open Set Topology
namespace Engelking

universe u

-- Helper (copy of the weight-monotonicity argument of 2.3.23, which is private there).
private theorem weight_le_of_isEmbedding_15 {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Topology.IsEmbedding f) : weight X ≤ weight Y := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hB' : IsBase ((fun U : Set Y => f ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.1 U hU).preimage hf.continuous
    · intro V hV hne
      obtain ⟨W, hW, rfl⟩ := (hf.isInducing.isOpen_iff).1 hV
      have hWne : W.Nonempty := by
        obtain ⟨x, hx⟩ := hne
        exact ⟨f x, hx⟩
      obtain ⟨A, hAB, hA⟩ := hB.2 W hW hWne
      refine ⟨(fun U : Set Y => f ⁻¹' U) '' A, ?_, ?_⟩
      · rintro _ ⟨U, hU, rfl⟩
        exact ⟨U, hAB hU, rfl⟩
      · rw [hA]
        ext x
        simp
  calc weight X ≤ Cardinal.mk ((fun U : Set Y => f ⁻¹' U) '' B) := weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight Y := hcard

-- Helper: a subspace has weight at most the weight of the ambient space.
private theorem weight_subtype_le_15 {X : Type u} [TopologicalSpace X] (S : Set X) :
    weight S ≤ weight X :=
  weight_le_of_isEmbedding_15 Topology.IsEmbedding.subtypeVal

-- Helper (copy of the separating-family argument of 2.3.23, which is private there).
private theorem family_of_isTychonoff_15 {Y : Type u} [TopologicalSpace Y] {m : Cardinal.{u}}
    (hT : IsTychonoff Y) (hw : weight Y ≤ m) :
    ∃ f : m.out → Y → unitInterval, (∀ s, Continuous (f s)) ∧
      FamilySeparatesPoints f ∧ FamilySeparatesPointsAndClosedSets f := by
  obtain ⟨hT1, hTy⟩ := hT
  have _h1 := hT1
  -- The functionally open sets form a base.
  let Fn : Set (Set Y) := {U | ∃ g : Y → unitInterval, Continuous g ∧ U = {y | g y ≠ 0}}
  have hFn : IsBase Fn := by
    rw [isBase_iff_forall_isNbhd]
    refine ⟨?_, ?_⟩
    · rintro _ ⟨g, hg, rfl⟩
      exact (isOpen_ne (x := (0 : unitInterval))).preimage hg
    · intro x V hxV
      obtain ⟨f, hf, hfx, hf1⟩ := hTy x Vᶜ hxV.1.isClosed_compl (fun h => h hxV.2)
      refine ⟨{y | unitInterval.symm (f y) ≠ 0},
        ⟨fun y => unitInterval.symm (f y), unitInterval.continuous_symm.comp hf, rfl⟩, ?_, ?_⟩
      · show unitInterval.symm (f x) ≠ 0
        rw [hfx, unitInterval.symm_zero]
        exact one_ne_zero
      · intro y hy
        by_contra hyV
        have h1 : f y = 1 := hf1 y hyV
        have hy' : unitInterval.symm (f y) ≠ 0 := hy
        rw [h1, unitInterval.symm_one] at hy'
        exact hy' rfl
  obtain ⟨B₀, hB₀, hcard, hsub⟩ := exists_isBase_subset_card_le_of_weight_le hw hFn
  have hG : ∀ U ∈ B₀, ∃ g : Y → unitInterval, Continuous g ∧ U = {y | g y ≠ 0} :=
    fun U hU => hsub hU
  choose! g hgc hgU using hG
  -- An injection of the base into the index set `m.out`.
  have hle : Cardinal.mk B₀ ≤ Cardinal.mk m.out := hcard.trans (Cardinal.mk_out m).ge
  obtain ⟨ι⟩ := (Cardinal.le_def _ _).1 hle
  let fam : m.out → Y → unitInterval :=
    Function.extend ι (fun U : B₀ => g U.1) (fun _ => fun _ => 0)
  have hfam : ∀ (U : Set Y) (hU : U ∈ B₀), fam (ι ⟨U, hU⟩) = g U :=
    fun U hU => Function.Injective.extend_apply ι.injective _ _ _
  have hcont : ∀ s, Continuous (fam s) := by
    intro s
    by_cases hs : ∃ U : B₀, ι U = s
    · rcases hs with ⟨⟨U, hU⟩, rfl⟩
      rw [hfam U hU]
      exact hgc U hU
    · rw [show fam s = fun _ => 0 from Function.extend_apply' _ _ _ hs]
      exact continuous_const
  have hsepc : FamilySeparatesPointsAndClosedSets (Y := fun _ : m.out => unitInterval) fam := by
    intro x F hF hxF
    obtain ⟨U, hUB, hxU, hUF⟩ := (isBase_iff_forall_isNbhd.1 hB₀).2 x Fᶜ
      ⟨hF.isOpen_compl, hxF⟩
    have hx0 : g U x ≠ 0 := by
      have h := hxU
      rw [hgU U hUB] at h
      exact h
    refine ⟨ι ⟨U, hUB⟩, ?_⟩
    rw [hfam U hUB]
    intro hmem
    have hsub0 : g U '' F ⊆ {0} := by
      rintro _ ⟨y, hyF, rfl⟩
      rw [Set.mem_singleton_iff]
      by_contra hne
      have hyU : y ∈ U := by
        rw [hgU U hUB]
        exact hne
      exact hUF hyU hyF
    have h0 := closure_minimal hsub0 isClosed_singleton hmem
    exact hx0 (Set.mem_singleton_iff.1 h0)
  have hsep : FamilySeparatesPoints (Y := fun _ : m.out => unitInterval) fam := by
    intro x y hxy
    obtain ⟨s, hs⟩ := hsepc x {y} isClosed_singleton
      (fun h => hxy (Set.mem_singleton_iff.1 h))
    refine ⟨s, fun h => hs ?_⟩
    rw [Set.image_singleton, h]
    exact subset_closure (Set.mem_singleton _)
  exact ⟨fam, hcont, hsep, hsepc⟩

-- Helper: a compact Hausdorff space of weight at most `m` embeds in the Tychonoff cube `I^m`.
private theorem embed_tychonoffCube_of_weight_le_15 (m : Cardinal.{u})
    {Y : Type u} [TopologicalSpace Y] [T2Space Y] [CompactSpace Y] (hw : weight Y ≤ m) :
    ∃ e : Y → TychonoffCube m, Topology.IsEmbedding e := by
  have hT : IsTychonoff Y := isTychonoff_iff.mpr ⟨inferInstance, inferInstance⟩
  obtain ⟨fam, hcont, hsep, hsepc⟩ := family_of_isTychonoff_15 hT hw
  exact ⟨diagonalMap fam,
    isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets fam hcont hsep hsepc⟩

-- Helper: if `f × id_T` is closed for the Tychonoff cube `T = I^m`, then `f × id_Y` is closed for
-- every compact Hausdorff `Y` of weight at most `m`. Embed `Y` into `T` and pull back the closed set.
private theorem isClosedMapping_prodMap_of_tychonoff_15 {X Z : Type u} [TopologicalSpace X]
    [TopologicalSpace Z] {f : X → Z} (hf : Continuous f) (m : Cardinal.{u})
    (hT : IsClosedMapping (Prod.map f (id : TychonoffCube m → TychonoffCube m)))
    {Y : Type u} [TopologicalSpace Y] (hYc : IsCompactSpace Y) (hw : weight Y ≤ m) :
    IsClosedMapping (Prod.map f (id : Y → Y)) := by
  obtain ⟨h2, hc⟩ := hYc
  have := h2
  have := hc
  obtain ⟨e, he⟩ := embed_tychonoffCube_of_weight_le_15 m hw
  have heC : Topology.IsClosedEmbedding e :=
    Continuous.isClosedEmbedding he.continuous he.injective
  have hJ : Topology.IsClosedEmbedding (Prod.map (id : X → X) e) :=
    Topology.IsClosedEmbedding.prodMap Topology.IsClosedEmbedding.id heC
  rw [isClosedMapping_iff]
  refine ⟨hf.prodMap continuous_id, fun D hD => ?_⟩
  have hD' : IsClosed (Prod.map (id : X → X) e '' D) := hJ.isClosedMap D hD
  have hcl : IsClosed (Prod.map f (id : TychonoffCube m → TychonoffCube m) ''
      (Prod.map (id : X → X) e '' D)) :=
    (isClosedMapping_iff.mp hT).2 _ hD'
  have hkey : Prod.map f (id : Y → Y) '' D = (fun p : Z × Y => (p.1, e p.2)) ⁻¹'
      (Prod.map f (id : TychonoffCube m → TychonoffCube m) ''
        (Prod.map (id : X → X) e '' D)) := by
    ext ⟨z, y⟩
    constructor
    · rintro ⟨⟨x, y'⟩, hxy, heq⟩
      have hfx : f x = z := congrArg Prod.fst heq
      have hyy : y' = y := congrArg Prod.snd heq
      refine ⟨(x, e y'), ⟨(x, y'), hxy, rfl⟩, ?_⟩
      show (f x, e y') = (z, e y)
      rw [hfx, hyy]
    · rintro ⟨q, ⟨p, hp, rfl⟩, heq⟩
      obtain ⟨x, y''⟩ := p
      have hfx : f x = z := congrArg Prod.fst heq
      have hee : e y'' = e y := congrArg Prod.snd heq
      have hyy : y'' = y := he.injective hee
      refine ⟨(x, y''), hp, ?_⟩
      show (f x, y'') = (z, y)
      rw [hfx, hyy]
  rw [hkey]
  exact hcl.preimage (continuous_fst.prodMk (he.continuous.comp continuous_snd))

-- Key lemma: `f : X → Z` (X Hausdorff) is perfect as soon as `f × id_Y` is closed for every compact
-- Y of weight at most `w(X)`. The cited test space gives the fibre compactness.
private theorem isPerfectMapping_of_closed_testSpaces_15 {X Z : Type u} [TopologicalSpace X]
    [TopologicalSpace Z] [T2Space X] {f : X → Z} (hf : Continuous f)
    (hY : Cited.exists_compact_weight_le_not_isClosedMapping_snd.{u})
    (hclosed : ∀ (Y : Type u) [TopologicalSpace Y], IsCompactSpace Y → weight Y ≤ weight X →
      IsClosedMapping (Prod.map f (id : Y → Y))) :
    IsPerfectMapping f := by
  -- Step 1: `f` is closed. Test with a one-point subspace when `X` is nonempty.
  have hfClosed : IsClosedMap f := by
    intro A hA
    rcases isEmpty_or_nonempty X with hX | ⟨⟨x0⟩⟩
    · have hA0 : A = ∅ := Set.eq_empty_iff_forall_notMem.mpr fun x _ => isEmptyElim x
      rw [hA0, Set.image_empty]
      exact isClosed_empty
    · have hpt : IsCompactSpace ↥({x0} : Set X) :=
        isCompactSpace_iff.mpr ⟨inferInstance, isCompact_iff_compactSpace.mp isCompact_singleton⟩
      have hg := hclosed ↥({x0} : Set X) hpt (weight_subtype_le_15 _)
      have hAY : IsClosed (A ×ˢ (univ : Set ↥({x0} : Set X))) := hA.prod isClosed_univ
      have hcl := (isClosedMapping_iff.mp hg).2 _ hAY
      have hset : f '' A = (fun z : Z => (z, (⟨x0, rfl⟩ : ↥({x0} : Set X)))) ⁻¹'
          (Prod.map f (id : ↥({x0} : Set X) → ↥({x0} : Set X)) '' (A ×ˢ univ)) := by
        ext z
        constructor
        · rintro ⟨a, ha, rfl⟩
          exact ⟨(a, ⟨x0, rfl⟩), ⟨ha, Set.mem_univ _⟩, rfl⟩
        · rintro ⟨⟨a, y⟩, ⟨ha, _⟩, h⟩
          exact ⟨a, ha, congrArg Prod.fst h⟩
      rw [hset]
      exact hcl.preimage (continuous_id.prodMk continuous_const)
  -- Step 2: every fibre is compact. If `f⁻¹{z}` were not compact, the cited test space `Y` for it
  -- would give a non-closed projection, but the closed set `E` below would contradict that.
  have hfib : ∀ z : Z, IsCompact (f ⁻¹' {z}) := by
    intro z
    by_contra hnc
    have hnc' : ¬ IsCompactSpace ↥(f ⁻¹' {z}) := fun h =>
      hnc (isCompact_iff_compactSpace.mpr (isCompactSpace_iff.mp h).2)
    obtain ⟨Y, tY, hYc, hw, hnot⟩ := hY ↥(f ⁻¹' {z}) inferInstance hnc'
    have hg := hclosed Y hYc (hw.trans (weight_subtype_le_15 _))
    apply hnot
    rw [isClosedMapping_iff]
    refine ⟨continuous_snd, fun C hC => ?_⟩
    have hj : Topology.IsInducing (Prod.map (Subtype.val : ↥(f ⁻¹' {z}) → X) (id : Y → Y)) :=
      Topology.IsInducing.subtypeVal.prodMap Topology.IsInducing.id
    obtain ⟨E, hE, hEC⟩ := hj.isClosed_iff.mp hC
    have hcl : IsClosed (Prod.map f (id : Y → Y) '' E) := (isClosedMapping_iff.mp hg).2 E hE
    have hslice : Prod.snd '' C = (fun y : Y => (z, y)) ⁻¹' (Prod.map f (id : Y → Y) '' E) := by
      ext y
      constructor
      · rintro ⟨⟨x', y'⟩, hp, rfl⟩
        have hp' : (x'.1, y') ∈ E := by
          rw [← hEC] at hp
          exact hp
        have hx' : f x'.1 = z := x'.2
        exact ⟨(x'.1, y'), hp', Prod.ext hx' rfl⟩
      · rintro ⟨⟨x, y'⟩, hxy, heq⟩
        have hfx : f x = z := congrArg Prod.fst heq
        have hyy : y' = y := congrArg Prod.snd heq
        have hxyE : (x, y) ∈ E := by
          rw [← hyy]
          exact hxy
        refine ⟨(⟨x, Set.mem_singleton_iff.mpr hfx⟩, y), ?_, rfl⟩
        rw [← hEC]
        exact hxyE
    rw [hslice]
    exact hcl.preimage (continuous_const.prodMk continuous_id)
  unfold IsPerfectMapping
  exact ⟨inferInstance, isClosedMapping_iff.mpr ⟨hf, hfClosed⟩, hfib⟩

/-- Engelking 3.7.15. Perfectness of a continuous map `f : X → Z` from a Hausdorff space `X` can be
tested by taking the product of `f` with the identity of every compact space `Y` whose weight does
not exceed that of `X`: `f` is perfect exactly when all these product maps are closed. Like the book
("from Remark 3.1.17 it follows"), this rests on the test space cited in 3.1.17. -/
theorem isPerfectMapping_iff_prodMap_isClosedMapping_compact {X Z : Type u}
    [TopologicalSpace X] [TopologicalSpace Z] [T2Space X] {f : X → Z} (hf : Continuous f)
    (hY : Cited.exists_compact_weight_le_not_isClosedMapping_snd.{u}) :
    IsPerfectMapping f ↔
      ∀ (Y : Type u) [TopologicalSpace Y], IsCompactSpace Y → weight Y ≤ weight X →
        IsClosedMapping (Prod.map f (id : Y → Y)) := by
  constructor
  · -- Perfect maps are proper, and products of proper maps are proper.
    intro h Y _ _ _
    have hp : IsProperMap f := (isPerfectMapping_iff_isProperMap.mp h).2
    have hprod : IsProperMap (Prod.map f (id : Y → Y)) := hp.prodMap isProperMap_id
    exact isClosedMapping_iff.mpr ⟨hprod.continuous, hprod.isClosedMap⟩
  · intro h
    exact isPerfectMapping_of_closed_testSpaces_15 hf hY h

/-- Engelking 3.7.15. Perfectness of a continuous map `f : X → Z` from a Hausdorff space `X` can be
tested by taking the product of `f` with the identity of the Tychonoff cube of weight `w(X)`: `f` is
perfect exactly when this product map is closed. -/
theorem isPerfectMapping_iff_prodMap_isClosedMapping_tychonoffCube {X Z : Type u}
    [TopologicalSpace X] [TopologicalSpace Z] [T2Space X] {f : X → Z} (hf : Continuous f)
    (hY : Cited.exists_compact_weight_le_not_isClosedMapping_snd.{u}) :
    IsPerfectMapping f ↔
      IsClosedMapping (Prod.map f (id : TychonoffCube (weight X) → TychonoffCube (weight X))) := by
  constructor
  · -- Perfect maps are proper, and products of proper maps are proper.
    intro h
    have hp : IsProperMap f := (isPerfectMapping_iff_isProperMap.mp h).2
    have hprod : IsProperMap (Prod.map f (id : TychonoffCube (weight X) → TychonoffCube (weight X))) :=
      hp.prodMap isProperMap_id
    exact isClosedMapping_iff.mpr ⟨hprod.continuous, hprod.isClosedMap⟩
  · intro hT
    refine isPerfectMapping_of_closed_testSpaces_15 hf hY ?_
    intro Y _ hYc hw
    exact isClosedMapping_prodMap_of_tychonoff_15 hf (weight X) hT hYc hw

end Engelking
