import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_26
import Engelking.Ch3.S3_1.I3_1_3
import Engelking.Ch3.S3_2.I3_2_1

open Set Topology

namespace Engelking

universe u

/-- The bijection between the two-point discrete space and the two-point Alexandroff space. -/
private def twoToAlex : TwoPoint ≃ AlexandroffF := Equiv.refl Bool

/-- The identity map of the underlying sets, `D^m → F^m`, coordinatewise. -/
private def toAlexCube (m : Cardinal.{u}) : CantorCube m → AlexandroffCube m :=
  fun x i => twoToAlex (x i)

private theorem continuous_toAlexCube (m : Cardinal.{u}) : Continuous (toAlexCube m) :=
  continuous_pi fun i => continuous_of_discreteTopology.comp (continuous_apply i)

/-- The preimage in `D^m` of a finite cylinder of `F^m` is closed, since `D` is discrete. -/
private theorem isClosed_cylinder_preimage (m : Cardinal.{u}) (J : Finset m.out) :
    IsClosed (toAlexCube m ⁻¹' {y : AlexandroffCube m | ∀ a ∈ J, y a = alexZero}) := by
  have h : toAlexCube m ⁻¹' {y : AlexandroffCube m | ∀ a ∈ J, y a = alexZero} =
      ⋂ a, ⋂ (_ : a ∈ J), (fun x : CantorCube m => x a) ⁻¹' {b : TwoPoint | twoToAlex b = alexZero} := by
    ext x
    simp [toAlexCube]
  rw [h]
  exact isClosed_iInter fun a => isClosed_iInter fun _ =>
    (isClosed_discrete _).preimage (continuous_apply a)

/-- Compactness step of 3.2.2: if `K` is closed in `F^m` and misses the image of the compact space,
then the closure of the preimage of the image of `X` misses the preimage of `K`. The cover is
built from cylinders, which are clopen in `D^m`. -/
private theorem disjoint_closure_compl {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (m : Cardinal.{u}) (e : X → AlexandroffCube m) (he : Continuous e)
    (K : Set (AlexandroffCube m)) (hK : IsClosed K) (hdisj : ∀ x, e x ∉ K) :
    closure (toAlexCube m ⁻¹' range e) ∩ toAlexCube m ⁻¹' K = ∅ := by
  have hcov : ∀ x : X, ∃ U ∈ cylinderFamilyF m.out, e x ∈ U ∧ U ⊆ Kᶜ := fun x =>
    exists_mem_base_subset (isBase_cylinderFamilyF m.out) hK.isOpen_compl (hdisj x)
  choose U hUmem hxU hUK using hcov
  obtain ⟨T, hTfin, hTcov⟩ := isCompact_exists_finite_subcover (isCompact_range he) U
    (fun x => (isBase_cylinderFamilyF m.out).1 _ (hUmem x))
    (fun y hy => by
      obtain ⟨x, rfl⟩ := hy
      exact mem_iUnion.2 ⟨x, hxU x⟩)
  have hUc : ∀ s, IsClosed (toAlexCube m ⁻¹' U s) := by
    intro s
    have hs := hUmem s
    rw [cylinderFamilyF, Set.mem_range] at hs
    obtain ⟨J, hJ⟩ := hs
    rw [← hJ]
    exact isClosed_cylinder_preimage m J
  have hV : IsClosed (toAlexCube m ⁻¹' ⋃ s ∈ T, U s) := by
    rw [Set.preimage_iUnion₂]
    exact hTfin.isClosed_biUnion fun s _ => hUc s
  have hsub : toAlexCube m ⁻¹' range e ⊆ toAlexCube m ⁻¹' ⋃ s ∈ T, U s :=
    preimage_mono hTcov
  have hcl := closure_minimal hsub hV
  refine Set.eq_empty_iff_forall_notMem.2 fun z hz => ?_
  have hz2 : toAlexCube m z ∈ ⋃ s ∈ T, U s := hcl hz.1
  obtain ⟨s, _, hzs⟩ := mem_iUnion₂.1 hz2
  exact (hUK s hzs) hz.2

/-- Engelking 3.2.2. Every compact space `X` whose weight is an infinite cardinal `m` is a
continuous image of a closed subspace `C` of the Cantor cube `D^m`. -/
theorem isContinuousImage_closed_subspace_cantorCube (X : Type u) [TopologicalSpace X]
    (hX : IsCompactSpace X) (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (hw : weight X = m) :
    ∃ C : Set (CantorCube m), IsClosed C ∧ IsContinuousImage (↥C) X := by
  have : T2Space X := hX.1
  have : CompactSpace X := hX.2
  -- Y ⊂ F^m via Theorem 2.3.26
  obtain ⟨e, he⟩ : IsEmbeddableIn X (AlexandroffCube m) :=
    (alexandroffCube_isUniversalFor m hm).2 X ⟨inferInstance, hw⟩
  have hec : Continuous e := he.continuous
  have hcont := continuous_toAlexCube m
  let E := he.toHomeomorph
  let A : Set (CantorCube m) := toAlexCube m ⁻¹' range e
  let f0 : A → X := fun a => E.symm ⟨toAlexCube m a.1, a.2⟩
  have hf0 : Continuous f0 := by
    show Continuous (fun a : A => E.symm ⟨toAlexCube m a.1, a.2⟩)
    exact E.symm.continuous.comp (Continuous.subtype_mk (hcont.comp continuous_subtype_val) fun a => a.2)
  have hef0 : ∀ a : A, e (f0 a) = toAlexCube m a.1 := fun a => by
    have := congrArg Subtype.val (E.apply_symm_apply ⟨toAlexCube m a.1, a.2⟩)
    exact this
  -- closed sets of X are traces of closed sets of F^m
  have hKof : ∀ B : Set X, IsClosed B →
      ∃ K : Set (AlexandroffCube m), IsClosed K ∧ ∀ x, x ∈ B ↔ e x ∈ K := by
    intro B hB
    obtain ⟨K, hK, rfl⟩ := he.isInducing.isClosed_iff.1 hB
    exact ⟨K, hK, fun x => Iff.rfl⟩
  -- the extension problem inside the closure of A
  let A' : Set (closure A) := Subtype.val ⁻¹' A
  let f' : A' → X := fun a => f0 ⟨a.1.1, a.2⟩
  have hf' : Continuous f' :=
    hf0.comp (Continuous.subtype_mk (continuous_subtype_val.comp continuous_subtype_val) fun a => a.2)
  have hA' : Dense A' := by
    apply Subtype.dense_iff.2
    rw [Subtype.image_preimage_coe, Set.inter_eq_right.2 subset_closure]
  have hext : IsContinuouslyExtendable A' f' := by
    refine (isContinuouslyExtendable_iff_disjoint_closures_preimage A' hA' f' hf' hX).2 ?_
    intro B1 B2 hB1 hB2 hdis
    obtain ⟨K1, hK1, hK1B⟩ := hKof B1 hB1
    obtain ⟨K2, hK2, hK2B⟩ := hKof B2 hB2
    have hempty : ∀ x, e x ∉ K1 ∩ K2 := fun x hx =>
      Set.disjoint_left.1 hdis ((hK1B x).2 hx.1) ((hK2B x).2 hx.2)
    have hzero := disjoint_closure_compl m e hec (K1 ∩ K2) (hK1.inter hK2) hempty
    have key : ∀ (B : Set X) (K : Set (AlexandroffCube m)), IsClosed K →
        (∀ x, x ∈ B ↔ e x ∈ K) →
        ∀ z ∈ closure (Subtype.val '' (f' ⁻¹' B)), z.1 ∈ closure A ∩ toAlexCube m ⁻¹' K := by
      intro B K hK hBK z hz
      have hsub : Subtype.val '' (Subtype.val '' (f' ⁻¹' B)) ⊆
          A ∩ toAlexCube m ⁻¹' K := by
        rintro _ ⟨_, ⟨a, ha, rfl⟩, rfl⟩
        refine ⟨a.2, ?_⟩
        have h1 : e (f' a) ∈ K := (hBK _).1 ha
        have h2 : e (f' a) = toAlexCube m a.1.1 := hef0 ⟨a.1.1, a.2⟩
        show toAlexCube m a.1.1 ∈ K
        rw [← h2]
        exact h1
      have hz' : z.1 ∈ closure (Subtype.val '' (Subtype.val '' (f' ⁻¹' B))) :=
        closure_subset_preimage_closure_image continuous_subtype_val hz
      have hmem := closure_mono hsub hz'
      exact ⟨closure_mono Set.inter_subset_left hmem,
        closure_minimal Set.inter_subset_right (hK.preimage hcont) hmem⟩
    rw [Set.disjoint_left]
    intro z hz1 hz2
    have h1 := key B1 K1 hK1 hK1B z hz1
    have h2 := key B2 K2 hK2 hK2B z hz2
    have hmem : z.1 ∈ closure A ∩ toAlexCube m ⁻¹' (K1 ∩ K2) := ⟨h1.1, h1.2, h2.2⟩
    exact (Set.eq_empty_iff_forall_notMem.1 hzero) _ hmem
  obtain ⟨F, hF, hFf⟩ := hext
  refine ⟨closure A, isClosed_closure, F, hF, ?_⟩
  intro x
  let p : CantorCube m := fun i => twoToAlex.symm (e x i)
  have hpe : toAlexCube m p = e x := by
    funext i
    exact twoToAlex.apply_symm_apply (e x i)
  have hpA : p ∈ A := by
    show toAlexCube m p ∈ range e
    rw [hpe]
    exact mem_range_self x
  let z : closure A := ⟨p, subset_closure hpA⟩
  have hz : z ∈ A' := hpA
  refine ⟨z, ?_⟩
  have hFz : F z = f' ⟨z, hz⟩ := congrFun hFf ⟨z, hz⟩
  rw [hFz]
  show E.symm ⟨toAlexCube m p, hpA⟩ = x
  have hpt : (⟨toAlexCube m p, hpA⟩ : range e) = ⟨e x, mem_range_self x⟩ := Subtype.ext hpe
  rw [hpt]
  exact he.toHomeomorph_symm_apply x

end Engelking
