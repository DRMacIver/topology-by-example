import Engelking.Glossary.Ch6
import Engelking.Ch1.S1_1.I1_1_15
import Engelking.Ch2.S2_3.I2_3_13
import Engelking.Ch2.S2_3.I2_3_20
import Engelking.Ch6.S6_2.I6_2_11
import Engelking.Ch6.S6_2.I6_2_14
open Set Topology
namespace Engelking

universe u

open scoped Classical

/-- If `x` lies in an open set `W`, some member of the base `B` lies between them. -/
private theorem exists_mem_base_subset_aux {X : Type u} [TopologicalSpace X] {B : Set (Set X)}
    (hB : IsBase B) {W : Set X} (hW : IsOpen W) {x : X} (hx : x ∈ W) :
    ∃ U ∈ B, x ∈ U ∧ U ⊆ W := by
  obtain ⟨A, hAB, hWA⟩ := hB.2 W hW ⟨x, hx⟩
  have hxA : x ∈ ⋃₀ A := by rw [← hWA]; exact hx
  obtain ⟨U, hUA, hxU⟩ := Set.mem_sUnion.1 hxA
  refine ⟨U, hAB hUA, hxU, ?_⟩
  rw [hWA]
  exact Set.subset_sUnion_of_mem hUA

/-- In a `T₁`-space, a base separates a point from any other point. -/
private theorem exists_mem_base_not_mem_aux {X : Type u} [TopologicalSpace X] [T1Space X]
    {B : Set (Set X)} (hB : IsBase B) {x y : X} (hxy : x ≠ y) :
    ∃ U ∈ B, x ∈ U ∧ y ∉ U := by
  obtain ⟨U, hU, hxU, hUsub⟩ :=
    exists_mem_base_subset_aux hB isOpen_compl_singleton (Set.mem_compl_singleton_iff.2 hxy)
  exact ⟨U, hU, hxU, fun hyU => hUsub hyU (Set.mem_singleton y)⟩

private instance finite_twoPoint_aux : Finite TwoPoint := inferInstanceAs (Finite Bool)

/-- A space of finite weight is finite when it is `T₁`. -/
private theorem finite_of_weight_lt_aleph0_aux {X : Type u} [TopologicalSpace X] [T1Space X]
    {m : Cardinal.{u}} (hw : weight X = m) (hm : m < Cardinal.aleph0) : Finite X := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
  have hfinB : Finite B := Cardinal.lt_aleph0_iff_finite.1 (by rw [hcard, hw]; exact hm)
  refine Finite.of_injective (fun x : X => ({U : B | x ∈ (U : Set X)} : Set B)) ?_
  intro x y hxy
  by_contra hne
  obtain ⟨U, hU, hxU, hyU⟩ := exists_mem_base_not_mem_aux hB hne
  have hxy' : ({U : B | x ∈ (U : Set X)} : Set B) = {U : B | y ∈ (U : Set X)} := hxy
  have h3 : x ∈ U ↔ y ∈ U := by
    have h4 : (⟨U, hU⟩ : B) ∈ ({U : B | x ∈ (U : Set X)} : Set B) ↔
        (⟨U, hU⟩ : B) ∈ ({U : B | y ∈ (U : Set X)} : Set B) := by
      rw [hxy']
    exact h4
  exact hyU (h3.1 hxU)

/-- The weight of a subspace is at most the weight of the ambient space. -/
private theorem weight_le_of_isEmbedding_aux {A Z : Type u} [TopologicalSpace A]
    [TopologicalSpace Z] (f : A → Z) (hf : Topology.IsEmbedding f) : weight A ≤ weight Z := by
  obtain ⟨T, hT, hTcard⟩ := exists_isBase_mk_eq_weight (X := Z)
  have hTB : TopologicalSpace.IsTopologicalBasis T := isBase_iff_isTopologicalBasis.1 hT
  have hA : IsBase ((preimage f) '' T) :=
    isBase_iff_isTopologicalBasis.2 (hf.isInducing.isTopologicalBasis hTB)
  calc weight A ≤ Cardinal.mk ((preimage f) '' T) := weight_le_mk hA
    _ ≤ Cardinal.mk T := Cardinal.mk_image_le
    _ = weight Z := hTcard

/-- The two-point discrete space, lifted to the universe `u`, has weight at most `ℵ₀`. -/
private theorem weight_uliftTwoPoint_le_aleph0_aux :
    weight (ULift.{u} TwoPoint) ≤ Cardinal.aleph0 := by
  have : Finite (ULift.{u} TwoPoint) := Finite.of_equiv TwoPoint Equiv.ulift.symm
  refine weight_le_iff.2 ⟨{s | ∃ x : ULift.{u} TwoPoint, (s : Set (ULift.{u} TwoPoint)) = {x}},
    isBase_iff_isTopologicalBasis.2 (isTopologicalBasis_singletons (ULift.{u} TwoPoint)), ?_⟩
  exact Cardinal.mk_le_aleph0

/-- Distinct values of the two-point space. -/
private theorem twoPoint_ne_aux : (true : TwoPoint) ≠ (false : TwoPoint) :=
  fun h => Bool.noConfusion h

/-- The characteristic function of a clopen set is continuous into the two-point space. -/
private theorem continuous_ite_mem_aux {X : Type u} [TopologicalSpace X] {V : Set X}
    (hV : IsClopen V) :
    Continuous (fun x : X => if x ∈ V then (true : TwoPoint) else (false : TwoPoint)) := by
  rw [continuous_discrete_rng]
  intro c
  cases c
  · have h : (fun x : X => if x ∈ V then (true : TwoPoint) else (false : TwoPoint)) ⁻¹'
        {(false : TwoPoint)} = Vᶜ := by
      ext x
      by_cases hx : x ∈ V <;> simp [hx]
    rw [h]
    exact hV.1.isOpen_compl
  · have h : (fun x : X => if x ∈ V then (true : TwoPoint) else (false : TwoPoint)) ⁻¹'
        {(true : TwoPoint)} = V := by
      ext x
      by_cases hx : x ∈ V <;> simp [hx]
    rw [h]
    exact hV.2

/-- Engelking 6.2.17. Every zero-dimensional space `X` of weight `m` has a zero-dimensional
compactification (in the sense of 3.5.D.compactification) which also has weight `m`. -/
theorem exists_isZeroDimensional_compactification_weight {X : Type u} [TopologicalSpace X]
    (hX : IsZeroDimensional X) (m : Cardinal.{u}) (hm : weight X = m) :
    ∃ K : Compactification X, IsZeroDimensional K.Y ∧ weight K.Y = m := by
  obtain ⟨hne, hT1, B, hB, hcl⟩ := id hX
  by_cases hfin : m < Cardinal.aleph0
  · -- finite weight: the space is finite, hence compact, and it is its own compactification
    have : Finite X := finite_of_weight_lt_aleph0_aux hm hfin
    have : DiscreteTopology X := Finite.instDiscreteTopology
    refine ⟨{ Y := X, c := id, isEmbedding := Topology.IsEmbedding.id, dense := denseRange_id },
      hX, hm⟩
  · -- infinite weight: embed `X` in a Cantor cube of weight `m`, and take the closure of the image
    have hℵ : Cardinal.aleph0 ≤ m := not_lt.1 hfin
    have hmne : m ≠ 0 := ne_of_gt (lt_of_lt_of_le Cardinal.aleph0_pos hℵ)
    obtain ⟨B₀, hB₀, hcard, hsub⟩ := exists_isBase_subset_card_le_of_weight_le hm.le hB
    have hle : Cardinal.mk B₀ ≤ Cardinal.mk m.out := by
      rw [Cardinal.mk_out]
      exact hcard
    obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
    have hcl₀ : ∀ U ∈ B₀, IsClopen U := fun U hU => hcl U (hsub hU)
    obtain ⟨V, hV⟩ : ∃ V : m.out → Set X,
        ∀ s x, x ∈ V s ↔ ∃ b : B₀, e b = s ∧ x ∈ (b : Set X) :=
      ⟨fun s => {x | ∃ b : B₀, e b = s ∧ x ∈ (b : Set X)}, fun s x => Iff.rfl⟩
    have hVe : ∀ b : B₀, V (e b) = (b : Set X) := by
      intro b
      ext x
      rw [hV]
      constructor
      · rintro ⟨b', hb', hx⟩
        have hbb : b' = b := e.injective hb'
        rw [hbb] at hx
        exact hx
      · intro hx
        exact ⟨b, rfl, hx⟩
    have hVclopen : ∀ s, IsClopen (V s) := by
      intro s
      by_cases h : ∃ b : B₀, e b = s
      · obtain ⟨b, rfl⟩ := h
        rw [hVe b]
        exact hcl₀ _ b.2
      · have hempty : V s = ∅ := by
          ext x
          simp only [hV, Set.mem_empty_iff_false, iff_false]
          rintro ⟨b, hb, -⟩
          exact h ⟨b, hb⟩
        rw [hempty]
        exact isClopen_empty
    obtain ⟨f, hf⟩ : ∃ f : m.out → X → ULift.{u} TwoPoint,
        ∀ s x, f s x = ULift.up (if x ∈ V s then (true : TwoPoint) else (false : TwoPoint)) :=
      ⟨fun s x => ULift.up (if x ∈ V s then (true : TwoPoint) else (false : TwoPoint)),
        fun _ _ => rfl⟩
    have hfc : ∀ s, Continuous (f s) := by
      intro s
      have hfs : f s = fun x : X =>
          ULift.up (if x ∈ V s then (true : TwoPoint) else (false : TwoPoint)) :=
        funext (hf s)
      rw [hfs]
      exact continuous_uliftUp.comp (continuous_ite_mem_aux (hVclopen s))
    have hsep : FamilySeparatesPoints f := by
      intro x y hxy
      obtain ⟨U, hU, hxU, hyU⟩ := exists_mem_base_not_mem_aux hB₀ hxy
      refine ⟨e ⟨U, hU⟩, ?_⟩
      have hVU : V (e ⟨U, hU⟩) = U := hVe ⟨U, hU⟩
      have h1 : x ∈ V (e ⟨U, hU⟩) := by rw [hVU]; exact hxU
      have h2 : y ∉ V (e ⟨U, hU⟩) := by rw [hVU]; exact hyU
      have e1 : f (e ⟨U, hU⟩) x = ULift.up (true : TwoPoint) := by
        rw [hf]
        simp only [h1, ↓reduceIte]
        rfl
      have e2 : f (e ⟨U, hU⟩) y = ULift.up (false : TwoPoint) := by
        rw [hf]
        simp only [h2, ↓reduceIte]
        rfl
      rw [e1, e2]
      intro h
      exact twoPoint_ne_aux (ULift.up.inj h)
    have hsepc : FamilySeparatesPointsAndClosedSets f := by
      intro x F hF hxF
      obtain ⟨U, hU, hxU, hUF⟩ := exists_mem_base_subset_aux hB₀ hF.isOpen_compl hxF
      refine ⟨e ⟨U, hU⟩, ?_⟩
      have hVU : V (e ⟨U, hU⟩) = U := hVe ⟨U, hU⟩
      have h1 : x ∈ V (e ⟨U, hU⟩) := by rw [hVU]; exact hxU
      have hfx : f (e ⟨U, hU⟩) x = ULift.up (true : TwoPoint) := by
        rw [hf]
        simp only [h1, ↓reduceIte]
        rfl
      have hsub' : f (e ⟨U, hU⟩) '' F ⊆ {ULift.up (false : TwoPoint)} := by
        rintro _ ⟨y, hyF, rfl⟩
        have h2 : y ∉ V (e ⟨U, hU⟩) := by
          rw [hVU]
          intro hyU
          exact (hUF hyU) hyF
        have e2 : f (e ⟨U, hU⟩) y = ULift.up (false : TwoPoint) := by
          rw [hf]
          simp only [h2, ↓reduceIte]
          rfl
        rw [e2]
        exact Set.mem_singleton _
      intro hmem
      have hcl' := closure_minimal hsub' isClosed_singleton hmem
      rw [hfx] at hcl'
      exact twoPoint_ne_aux (ULift.up.inj (Set.mem_singleton_iff.1 hcl'))
    have hemb : Topology.IsEmbedding (diagonalMap f) :=
      isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets f hfc hsep hsepc
    obtain ⟨Φ, hΦemb⟩ : ∃ Φ : X → (m.out → ULift.{u} TwoPoint), Topology.IsEmbedding Φ :=
      ⟨diagonalMap f, hemb⟩
    have hΦR : ∀ x, Φ x ∈ closure (Set.range Φ) := fun x =>
      subset_closure (Set.mem_range_self x)
    have hcemb : Topology.IsEmbedding
        (fun x : X => (⟨Φ x, hΦR x⟩ : closure (Set.range Φ))) :=
      hΦemb.codRestrict (closure (Set.range Φ)) hΦR
    have : Finite (ULift.{u} TwoPoint) := Finite.of_equiv TwoPoint Equiv.ulift.symm
    have : CompactSpace (ULift.{u} TwoPoint) := inferInstance
    have : CompactSpace (m.out → ULift.{u} TwoPoint) := inferInstance
    have : CompactSpace (closure (Set.range Φ)) :=
      isCompact_iff_compactSpace.1 isClosed_closure.isCompact
    have hne_out : Nonempty m.out := Cardinal.mk_ne_zero_iff.1 (by rw [Cardinal.mk_out]; exact hmne)
    have hCZD : IsZeroDimensional (m.out → ULift.{u} TwoPoint) :=
      (isZeroDimensional_pi_iff hne_out (fun _ : m.out => ULift.{u} TwoPoint)
        (fun _ => ⟨ULift.up (false : TwoPoint)⟩)).2
        (fun _ => isZeroDimensional_iff.2 ⟨⟨ULift.up (false : TwoPoint)⟩, inferInstance, inferInstance⟩)
    have hRZD : IsZeroDimensional (closure (Set.range Φ)) :=
      isZeroDimensional_subtype_of_isZeroDimensional hCZD _ ⟨Φ hne.some, hΦR hne.some⟩
    have hwC : weight (m.out → ULift.{u} TwoPoint) ≤ m :=
      weight_pi_le_of_forall_weight_le (X := fun _ : m.out => ULift.{u} TwoPoint) hℵ
        (fun _ => weight_uliftTwoPoint_le_aleph0_aux.trans hℵ) (Cardinal.mk_out m).le
    refine ⟨⟨closure (Set.range Φ), (fun x : X => (⟨Φ x, hΦR x⟩ : closure (Set.range Φ))),
      hcemb, ?_⟩, hRZD, ?_⟩
    · have himg : Subtype.val '' Set.range (fun x : X => (⟨Φ x, hΦR x⟩ : closure (Set.range Φ)))
          = Set.range Φ := by
        ext y
        constructor
        · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
          exact ⟨x, rfl⟩
        · rintro ⟨x, rfl⟩
          exact ⟨_, ⟨x, rfl⟩, rfl⟩
      rw [denseRange_iff_closure_range,
        Topology.IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, himg]
      exact Subtype.coe_preimage_self _
    · apply le_antisymm
      · exact (weight_le_of_isEmbedding_aux Subtype.val Topology.IsEmbedding.subtypeVal).trans hwC
      · calc m = weight X := hm.symm
          _ ≤ weight (closure (Set.range Φ)) :=
            weight_le_of_isEmbedding_aux (fun x : X => (⟨Φ x, hΦR x⟩ : closure (Set.range Φ)))
              hcemb

end Engelking
