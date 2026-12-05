import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_23
import Engelking.Ch3.S3_2.I3_2_5
import Engelking.Ch3.S3_2.I3_2_6
open Set Topology
namespace Engelking

universe u

/-- An embedding does not increase weight: pulling back a base of the target along an embedding
gives a base of the source. (A local copy of the helper used in 2.3.23.) -/
private theorem weight_le_of_isEmbedding_local {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Topology.IsEmbedding f) : weight X ≤ weight Y := by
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

/-- A T1 space of finite weight is finite: the map `x ↦ {U ∈ B | x ∈ U}` into the subsets of a
finite base `B` is injective. -/
private theorem finite_of_weight_lt_aleph0 (X : Type u) [TopologicalSpace X] [T1Space X]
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

/-- Engelking 3.5.2. Every Tychonoff space `X` has a compactification `(Y, c)` whose
weight equals the weight of `X`. -/
theorem exists_compactification_weight_eq (X : Type u) [TopologicalSpace X] (hX : IsTychonoff X) :
    ∃ K : Compactification X, weight K.Y = weight X := by
  have hT1 : T1Space X := (isTychonoff_iff.1 hX).1
  by_cases hfin : weight X < Cardinal.aleph0
  · -- Finite weight: `X` is finite, hence discrete and compact; take `X` itself.
    have : Finite X := finite_of_weight_lt_aleph0 X hfin
    have : DiscreteTopology X := inferInstance
    exact ⟨{ Y := X, c := id, isEmbedding := Topology.IsEmbedding.id, dense := denseRange_id },
      rfl⟩
  · -- Infinite weight: close up `X` inside the Tychonoff cube of weight `w(X)`.
    have hm : Cardinal.aleph0 ≤ weight X := not_lt.1 hfin
    obtain ⟨f, hf⟩ := isEmbeddableIn_tychonoffCube (weight X) hm X ⟨hX, rfl⟩
    have : CompactSpace (closure (Set.range f)) :=
      isCompact_iff_compactSpace.mp isClosed_closure.isCompact
    have hcod : Topology.IsEmbedding
        (fun x : X => (⟨f x, subset_closure ⟨x, rfl⟩⟩ : closure (Set.range f))) :=
      (Topology.IsEmbedding.of_comp_iff (f := fun x : X =>
        (⟨f x, subset_closure ⟨x, rfl⟩⟩ : closure (Set.range f)))
        Topology.IsEmbedding.subtypeVal).1 hf
    refine ⟨{ Y := closure (Set.range f),
              c := fun x : X => ⟨f x, subset_closure ⟨x, rfl⟩⟩,
              isEmbedding := hcod,
              dense := ?_ }, ?_⟩
    · intro y
      have himg : Subtype.val '' Set.range
          (fun x : X => (⟨f x, subset_closure ⟨x, rfl⟩⟩ : closure (Set.range f)))
          = Set.range f := (Set.range_comp Subtype.val _).symm
      rw [closure_subtype, himg]
      exact y.2
    · show weight (closure (Set.range f)) = weight X
      apply le_antisymm
      · calc weight (closure (Set.range f))
            ≤ weight (TychonoffCube (weight X)) :=
              weight_le_of_isEmbedding_local Topology.IsEmbedding.subtypeVal
          _ = weight X := weight_tychonoffCube (weight X) hm
      · exact weight_le_of_isEmbedding_local hcod

end Engelking
