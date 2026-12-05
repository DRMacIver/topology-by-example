import Engelking.Glossary.Ch5
import Engelking.Ch2.S2_3.I2_3_23
import Engelking.Ch3.S3_5.I3_5_2
import Engelking.Ch5.S5_1.I5_1_5
import Engelking.Ch5.S5_1.I5_1_36
import Engelking.Ch5.S5_1.I5_1_38
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: the map `x ↦ (x, y₀)` is a closed embedding when the second factor is `T₁`. -/
private theorem isClosedEmbedding_pair_39 {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space Y] (y0 : Y) : IsClosedEmbedding (fun x : X => (x, y0)) := by
  have hemb : IsEmbedding (fun x : X => (x, y0)) :=
    Function.LeftInverse.isEmbedding (f := Prod.fst) (g := fun x : X => (x, y0))
      (fun _ => rfl) continuous_fst (continuous_id.prodMk continuous_const)
  refine ⟨hemb, ?_⟩
  have hr : Set.range (fun x : X => (x, y0)) = univ ×ˢ {y0} := by
    ext ⟨a, b⟩
    simp only [Set.mem_range, Prod.mk.injEq, Set.mem_prod, Set.mem_univ, Set.mem_singleton_iff,
      true_and]
    constructor
    · rintro ⟨x, rfl, rfl⟩
      exact rfl
    · rintro rfl
      exact ⟨a, rfl, rfl⟩
  rw [hr]
  exact isClosed_univ.prod isClosed_singleton

/-- Auxiliary: if `X × Y` is normal and `Y` is `T₁`, then `X` is normal. -/
private theorem isNormalSpace_left_of_prod_39 {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [T1Space Y] (hN : IsNormalSpace (X × Y)) (y0 : Y) : IsNormalSpace X := by
  have : T1Space (X × Y) := (isNormalSpace_iff.1 hN).1
  have : NormalSpace (X × Y) := (isNormalSpace_iff.1 hN).2
  exact isNormalSpace_iff.2
    ⟨(isClosedEmbedding_pair_39 (X := X) y0).isEmbedding.t1Space,
      (isClosedEmbedding_pair_39 (X := X) y0).normalSpace⟩

/-- Auxiliary: a discrete space has weight equal to its cardinality. -/
private theorem weight_of_discrete_39 (X : Type u) [TopologicalSpace X] [DiscreteTopology X] :
    weight X = Cardinal.mk X := by
  apply le_antisymm
  · have hB : IsBase (Set.range fun x : X => ({x} : Set X)) := by
      refine ⟨?_, fun V _ _ => ⟨(fun x => ({x} : Set X)) '' V, ?_, ?_⟩⟩
      · rintro _ ⟨x, rfl⟩
        exact isOpen_discrete _
      · rintro _ ⟨x, _, rfl⟩
        exact ⟨x, rfl⟩
      · ext y
        simp
    exact (weight_le_mk hB).trans Cardinal.mk_range_le
  · obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
    have hsing : ∀ x : X, ({x} : Set X) ∈ B := by
      intro x
      obtain ⟨A, hAB, hA⟩ := hB.2 {x} (isOpen_discrete _) (Set.singleton_nonempty x)
      have hxA : x ∈ ⋃₀ A := by
        rw [← hA]
        exact Set.mem_singleton x
      obtain ⟨S, hS, hxS⟩ := Set.mem_sUnion.1 hxA
      have hS1 : S ⊆ {x} := by
        have := Set.subset_sUnion_of_mem hS
        rwa [← hA] at this
      have hSx : S = {x} := Set.Subset.antisymm hS1 (Set.singleton_subset_iff.2 hxS)
      have hmem : S ∈ B := hAB hS
      rw [hSx] at hmem
      exact hmem
    have hinj : Function.Injective (fun x : X => (⟨{x}, hsing x⟩ : B)) := by
      intro x y hxy
      have := congrArg Subtype.val hxy
      exact Set.singleton_injective this
    calc Cardinal.mk X ≤ Cardinal.mk B := Cardinal.mk_le_of_injective hinj
      _ = weight X := hcard

/-- Auxiliary: a nonempty space has nonzero weight. -/
private theorem weight_ne_zero_of_nonempty_39 (X : Type u) [TopologicalSpace X] [Nonempty X] :
    weight X ≠ 0 := by
  intro h0
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
  rw [h0] at hcard
  have hBe : IsEmpty B := Cardinal.mk_eq_zero_iff.1 hcard
  have hBe' : B = ∅ := Set.isEmpty_coe_sort.1 hBe
  obtain ⟨A, hAB, hA⟩ := hB.2 univ isOpen_univ Set.univ_nonempty
  have hA0 : A = ∅ := Set.subset_empty_iff.1 (hBe' ▸ hAB)
  obtain ⟨x⟩ := ‹Nonempty X›
  have hx : x ∈ (⋃₀ A : Set X) := by
    rw [← hA]
    trivial
  rw [hA0] at hx
  simp at hx

/-- Auxiliary: a `T₁` space of finite weight is finite. -/
private theorem finite_of_weight_lt_aleph0_39 (X : Type u) [TopologicalSpace X] [T1Space X]
    (h : weight X < Cardinal.aleph0) : Finite X := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
  have hBfin : Finite B := Cardinal.lt_aleph0_iff_finite.1 (hcard ▸ h)
  let φ : X → Set B := fun x => {U : B | x ∈ (U : Set X)}
  have hinj : Function.Injective φ := by
    intro x y hxy
    by_contra hne
    have hxc : x ∈ ({y}ᶜ : Set X) := fun hx => hne (Set.mem_singleton_iff.1 hx)
    obtain ⟨U, hUB, hxU, hUsub⟩ :=
      (isBase_iff_forall_isNbhd.1 hB).2 x {y}ᶜ ⟨isOpen_compl_singleton, hxc⟩
    have h2 : (⟨U, hUB⟩ : B) ∈ φ y := by
      rw [← hxy]
      exact hxU
    exact hUsub h2 (Set.mem_singleton y)
  exact Finite.of_injective φ hinj

/-- Auxiliary: a finite `T₁` space is paracompact (it is discrete and compact). -/
private theorem isParacompact_of_t1_finite_weight_39 (X : Type u) [TopologicalSpace X]
    [T1Space X] (h : weight X < Cardinal.aleph0) : IsParacompact X := by
  have : Finite X := finite_of_weight_lt_aleph0_39 X h
  have : DiscreteTopology X := inferInstance
  exact isParacompact_iff.2 ⟨inferInstance, inferInstance⟩

/-- Auxiliary: if `X × Y` is normal for every compact `Y` of weight at most `w(X)`, and `w(X)` is
finite, then `X` is paracompact. The witness is a discrete space of cardinality `w(X)`. -/
private theorem isParacompact_of_finite_weight_of_normal_39 (X : Type u) [TopologicalSpace X]
    (h : ∀ (Y : Type u) [TopologicalSpace Y], IsCompactSpace Y → weight Y ≤ weight X →
      IsNormalSpace (X × Y)) (hfin : weight X < Cardinal.aleph0) : IsParacompact X := by
  rcases isEmpty_or_nonempty X with hE | hne
  · exact isParacompact_iff.2 ⟨inferInstance, inferInstance⟩
  · have : Nonempty X := hne
    let : TopologicalSpace (weight X).out := ⊥
    have : DiscreteTopology (weight X).out := ⟨rfl⟩
    have : Finite (weight X).out :=
      Cardinal.lt_aleph0_iff_finite.1 (by rw [Cardinal.mk_out]; exact hfin)
    have hw : weight (weight X).out ≤ weight X := by
      rw [weight_of_discrete_39, Cardinal.mk_out]
    have hcompY : IsCompactSpace (weight X).out := ⟨inferInstance, inferInstance⟩
    have hN := h (weight X).out hcompY hw
    have : Nonempty (weight X).out :=
      Cardinal.mk_ne_zero_iff.1 (by rw [Cardinal.mk_out]; exact weight_ne_zero_of_nonempty_39 X)
    have hNX : IsNormalSpace X :=
      isNormalSpace_left_of_prod_39 hN (Classical.arbitrary _)
    have : T1Space X := hNX.1
    exact isParacompact_of_t1_finite_weight_39 X hfin

/-- Auxiliary: if `X × I^{w(X)}` is normal, then `X` is paracompact (Tychonoff case via 5.1.38). -/
private theorem isParacompact_of_normal_cube_39 (X : Type u) [TopologicalSpace X]
    (hN : IsNormalSpace (X × TychonoffCube (weight X))) : IsParacompact X := by
  by_cases hfin : weight X < Cardinal.aleph0
  · have hNX : IsNormalSpace X := isNormalSpace_left_of_prod_39 hN (fun _ => (0 : unitInterval))
    have : T1Space X := hNX.1
    exact isParacompact_of_t1_finite_weight_39 X hfin
  · have hm : Cardinal.aleph0 ≤ weight X := not_lt.1 hfin
    have hNX : IsNormalSpace X := isNormalSpace_left_of_prod_39 hN (fun _ => (0 : unitInterval))
    have hX : IsTychonoff X := by
      have : T4Space X := isNormalSpace_iff_t4Space.1 hNX
      exact isTychonoff_iff_t35Space.2 inferInstance
    obtain ⟨K, hwK⟩ := exists_compactification_weight_eq X hX
    have hKT : IsTychonoff K.Y := by
      have : T4Space K.Y := inferInstance
      exact isTychonoff_iff_t35Space.2 inferInstance
    obtain ⟨f, hf⟩ := isEmbeddableIn_tychonoffCube (weight X) hm K.Y ⟨hKT, hwK⟩
    have hclosed : IsClosed (Set.range f) := (isCompact_range hf.continuous).isClosed
    have hEmb : IsEmbedding (Prod.map (id : X → X) f) := IsEmbedding.prodMap IsEmbedding.id hf
    have hrange : IsClosed (Set.range (Prod.map (id : X → X) f)) := by
      rw [Set.range_prodMap, Set.range_id]
      exact isClosed_univ.prod hclosed
    have : NormalSpace (X × TychonoffCube (weight X)) := (isNormalSpace_iff.1 hN).2
    have hNK : NormalSpace (X × K.Y) :=
      (IsClosedEmbedding.mk hEmb hrange).normalSpace
    have hK : IsNormalSpace (X × K.Y) := by
      have : T1Space X := hNX.1
      exact isNormalSpace_iff.2 ⟨inferInstance, hNK⟩
    have htf := tfae_isParacompact_isNormalSpace_prod_compactification hX
    have hiff : (∃ K' : Compactification X, IsNormalSpace (X × K'.Y)) ↔ IsParacompact X :=
      htf.out 4 1
    exact hiff.1 ⟨K, hK⟩

/-- Engelking 5.1.39. For a topological space `X`, the following are equivalent: `X` is paracompact;
for every compact space `Y`, the product `X × Y` is normal; the same for compact `Y` with
`w(Y) ≤ w(X)`; and the product `X × I^{w(X)}` is normal, where `I^{w(X)}` is the Tychonoff cube of
weight `w(X)`. -/
theorem isParacompact_tfae (X : Type u) [TopologicalSpace X] :
    List.TFAE
      [ IsParacompact X,
        ∀ (Y : Type u) [TopologicalSpace Y], IsCompactSpace Y → IsNormalSpace (X × Y),
        ∀ (Y : Type u) [TopologicalSpace Y], IsCompactSpace Y → weight Y ≤ weight X →
          IsNormalSpace (X × Y),
        IsNormalSpace (X × TychonoffCube (weight X)) ] := by
  tfae_have 1 → 2 := fun hP Y _ hY =>
    isNormalSpace_of_isParacompact (isParacompact_prod_of_isParacompact_of_isCompactSpace hP hY)
  tfae_have 2 → 3 := fun h Y _ hY _ => h Y hY
  tfae_have 3 → 4 := fun h => by
    by_cases hfin : weight X < Cardinal.aleph0
    · have hP := isParacompact_of_finite_weight_of_normal_39 X h hfin
      exact isNormalSpace_of_isParacompact
        (isParacompact_prod_of_isParacompact_of_isCompactSpace hP ⟨inferInstance, inferInstance⟩)
    · have hm : Cardinal.aleph0 ≤ weight X := not_lt.1 hfin
      exact h (TychonoffCube (weight X)) ⟨inferInstance, inferInstance⟩ (weight_tychonoffCube _ hm).le
  tfae_have 4 → 1 := isParacompact_of_normal_cube_39 X
  tfae_finish

end Engelking
