module

public import Mathlib
public import Engelking.Glossary.S1_1
public import Engelking.Glossary.S1_2
public import Engelking.Glossary.S1_3
public import Engelking.Glossary.S1_4
public import Engelking.Glossary.S1_5
public import Engelking.Glossary.S1_6
public import Engelking.Glossary.S2_1
public import Engelking.Glossary.S2_2
public import Engelking.Glossary.S2_3

@[expose] public section

/-!
# Glossary for Engelking, Section 2.4 (Quotient spaces, quotient mappings, adjunction spaces)

Conventions as in `S1_1`. Item ids refer to `items/2.4.json`.

Summary of choices:
* An equivalence relation `E` on `X` is a Mathlib `Setoid X`; the quotient space `X/E` is
  Mathlib's `Quotient E` with the quotient topology `instTopologicalSpaceQuotient`; the natural
  mapping `q : X → X/E` is `Quotient.mk E`; the relation `E(f)` of a map is `Setoid.ker f`.
* Quotient mappings (`IsQuotientMapping`) are defined as in the book: a continuous map of the form
  `f' ∘ q` with `f'` a homeomorphism. The bridge `isQuotientMapping_iff` identifies them with
  Mathlib's `IsQuotientMap` (for continuous maps).
* Closed and open equivalence relations are closed/open natural mappings (`IsClosedEquivalence`,
  `IsOpenEquivalence`), with the bridge to 2.4.9(ii) in the closed case.
* Decompositions are families of pairwise disjoint non-empty sets covering `X`
  (`IsDecomposition`). Upper/lower semicontinuous decompositions are defined through the
  characterisation 2.4.9(ii) of closed/open equivalence relations (see the docs for the reasoning).
* `X/A` (identifying a set `A` to a point) is `collapseSpace A`; the adjunction space `X ∪_f Y` is
  `adjunctionSpace M f`, built as the quotient of the sum `X ⊕ Y`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u v

/-! ### Quotient spaces and quotient mappings -/

section Quotient

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.4.D.quotient-topology (bridge): `U ⊆ X/E` is open in the quotient topology iff
its preimage under the natural mapping `q` is open in `X`. -/
theorem isOpen_quotient_iff {E : Setoid X} {U : Set (Quotient E)} :
    IsOpen U ↔ IsOpen (Quotient.mk E ⁻¹' U) :=
  isOpen_coinduced

/-- Engelking 2.4.D.quotient-topology (bridge): the quotient topology is the finest topology on
`X/E` that makes the natural mapping continuous: every topology `T` on `X/E` for which `q` is
continuous has all its open sets open in the quotient topology. -/
theorem quotient_topology_finest {E : Setoid X} (T : TopologicalSpace (Quotient E))
    (hT : @Continuous X (Quotient E) _ T (Quotient.mk E)) (U : Set (Quotient E))
    (hU : IsOpen[T] U) : @IsOpen (Quotient E) instTopologicalSpaceQuotient U :=
  isOpen_quotient_iff.2 (hT.isOpen_preimage U hU)

/-- Engelking 2.4.D.quotient-mapping: a continuous mapping `f : X → Y` onto `Y` is a *quotient
mapping* if there are an equivalence relation `E` on `X` and a homeomorphism `f' : X/E → Y` with
`f = f' ∘ q`, where `q` is the natural mapping. -/
def IsQuotientMapping {Y : Type v} [TopologicalSpace Y] (f : X → Y) : Prop :=
  Continuous f ∧
    ∃ (E : Setoid X) (f' : Quotient E → Y), IsHomeomorphism f' ∧ ∀ x, f x = f' (Quotient.mk E x)

/-- Engelking 2.4.D.quotient-mapping (bridge): a mapping is quotient (in the book's sense) iff it
is continuous and is a quotient map in Mathlib's sense (`Topology.IsQuotientMap`). -/
theorem isQuotientMapping_iff {Y : Type v} [TopologicalSpace Y] {f : X → Y} :
    IsQuotientMapping f ↔ Continuous f ∧ IsQuotientMap f := by
  constructor
  · rintro ⟨hc, E, f', hf', hfx⟩
    refine ⟨hc, ?_⟩
    have hfeq : f = f' ∘ Quotient.mk E := funext hfx
    rw [hfeq]
    exact (isHomeomorphism_iff.1 hf').isQuotientMap.comp (isQuotientMap_quotient_mk' (s := E))
  · rintro ⟨hc, hq⟩
    refine ⟨hc, Setoid.ker f, ?_⟩
    have hs : IsStrictMap f := (isQuotientMap_iff_isStrictMap_surjective.1 hq).1
    have hrange : Set.range f = univ := hq.surjective.range_eq
    let h : Quotient (Setoid.ker f) ≃ₜ Y :=
      (Homeomorph.quotientKerEquivRange hs).trans
        ((Homeomorph.setCongr hrange).trans (Homeomorph.Set.univ Y))
    refine ⟨h, isHomeomorphism_iff_exists_homeomorph.2 ⟨h, rfl⟩, fun x => ?_⟩
    rfl

/-- Engelking 2.4.D.closed-open-equivalence-relation: an equivalence relation `E` on `X` is
*closed* if the natural mapping `q : X → X/E` is a closed mapping. -/
def IsClosedEquivalence (E : Setoid X) : Prop := IsClosedMapping (Quotient.mk E)

/-- Engelking 2.4.D.closed-open-equivalence-relation: an equivalence relation `E` on `X` is
*open* if the natural mapping `q : X → X/E` is an open mapping. -/
def IsOpenEquivalence (E : Setoid X) : Prop := IsOpenMapping (Quotient.mk E)

/-- Engelking 2.4.D.closed-open-equivalence-relation (bridge): `E` is closed iff the natural
mapping is a closed map in Mathlib's sense (the natural mapping is always continuous). -/
theorem isClosedEquivalence_iff {E : Setoid X} :
    IsClosedEquivalence E ↔ IsClosedMap (Quotient.mk E) :=
  ⟨fun h => h.2, fun h => ⟨continuous_quotient_mk' (s := E), h⟩⟩

/-- Engelking 2.4.9(i)⇔(ii) for closed relations (bridge): `E` is closed iff for every closed
`A ⊆ X` the union of the equivalence classes meeting `A` is closed. -/
theorem isClosedEquivalence_iff_union {E : Setoid X} :
    IsClosedEquivalence E ↔ ∀ A : Set X, IsClosed A → IsClosed {x | ∃ a ∈ A, E a x} := by
  have hpre : ∀ A : Set X, Quotient.mk E ⁻¹' (Quotient.mk E '' A) = {x | ∃ a ∈ A, E a x} := by
    intro A
    ext x
    simp only [mem_preimage, mem_image, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨a, ha, hax⟩
      exact ⟨a, ha, Quotient.exact hax⟩
    · rintro ⟨a, ha, hax⟩
      exact ⟨a, ha, Quotient.sound hax⟩
  have hq : IsQuotientMap (Quotient.mk E) := isQuotientMap_quotient_mk' (s := E)
  rw [isClosedEquivalence_iff]
  constructor
  · intro h A hA
    have h1 : IsClosed (Quotient.mk E ⁻¹' (Quotient.mk E '' A)) :=
      hq.isCoinducing.isClosed_preimage.2 (h A hA)
    rwa [hpre A] at h1
  · intro h A hA
    apply hq.isCoinducing.isClosed_preimage.1
    rw [hpre A]
    exact h A hA

/-- Engelking 2.4.D.hereditarily-quotient: a continuous mapping `f : X → Y` of `X` onto `Y` is
*hereditarily quotient* if for every `B ⊆ Y` the restriction `f_B : f⁻¹(B) → B` is a quotient
mapping. -/
def IsHereditarilyQuotient {Y : Type v} [TopologicalSpace Y] (f : X → Y) : Prop :=
  Continuous f ∧ Function.Surjective f ∧ ∀ B : Set Y, IsQuotientMapping (B.restrictPreimage f)

/-- Engelking 2.4.D.hereditarily-quotient (bridge): the definition unfolds to Mathlib's
`IsQuotientMap` for each restriction. -/
theorem isHereditarilyQuotient_iff {Y : Type v} [TopologicalSpace Y] {f : X → Y} :
    IsHereditarilyQuotient f ↔
      Continuous f ∧ Function.Surjective f ∧ ∀ B : Set Y, IsQuotientMap (B.restrictPreimage f) := by
  constructor
  · rintro ⟨hc, hs, h⟩
    exact ⟨hc, hs, fun B => (isQuotientMapping_iff.1 (h B)).2⟩
  · rintro ⟨hc, hs, h⟩
    exact ⟨hc, hs, fun B => isQuotientMapping_iff.2 ⟨hc.restrictPreimage, h B⟩⟩

omit [TopologicalSpace X] in
/-- Engelking 2.4.D.restriction-equivalence-E-q (bridge): `E|A` is the equivalence relation
`E(q|A)` determined by the restricted natural mapping. -/
theorem restriction_eq_ker {E : Setoid X} {A : Set X} :
    Setoid.comap (Subtype.val : A → X) E = Setoid.ker (fun a : A => Quotient.mk E (a : X)) := by
  ext a b
  show E (a : X) (b : X) ↔ Quotient.mk E (a : X) = Quotient.mk E (b : X)
  exact Quotient.eq.symm

end Quotient

/-! ### Products of equivalence relations -/

section Product

/-- Engelking 2.4.D.product-relation-equals-E-of-product (bridge): the Cartesian product of
equivalence relations `∏ E_s` (Mathlib's `piSetoid`) is the kernel of the product of the natural
mappings. -/
theorem piSetoid_eq_ker {S : Type*} {X : S → Type u} (E : ∀ s, Setoid (X s)) :
    (@piSetoid _ _ E : Setoid (∀ s, X s)) =
      Setoid.ker (fun x : (∀ s, X s) => fun s => Quotient.mk (E s) (x s)) := by
  ext x y
  simp only [Setoid.piSetoid_apply, Setoid.ker_def]
  constructor
  · intro h; funext s; exact Quotient.sound (h s)
  · intro h s; exact Quotient.exact (congrFun h s)

end Product

/-! ### Decompositions, semicontinuity and identification -/

section Decomposition

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.4.D.semicontinuous-decomposition (auxiliary): a *decomposition* of `X` is a family
of pairwise disjoint non-empty sets whose union is `X` (the classes of an equivalence relation). -/
def IsDecomposition (𝓔 : Set (Set X)) : Prop :=
  (∀ E ∈ 𝓔, E.Nonempty) ∧ 𝓔.PairwiseDisjoint id ∧ ⋃₀ 𝓔 = univ

/-- Engelking 2.4.D.identification (auxiliary): the equivalence relation of a decomposition,
`x ~ y` iff `x` and `y` lie in a common member of `𝓔`. -/
def decompositionSetoid {𝓔 : Set (Set X)} (h : IsDecomposition 𝓔) : Setoid X where
  r x y := ∃ E ∈ 𝓔, x ∈ E ∧ y ∈ E
  iseqv := by
    refine ⟨fun x => ?_, fun ⟨E, hE, hx, hy⟩ => ⟨E, hE, hy, hx⟩, ?_⟩
    · have hx' : x ∈ ⋃₀ 𝓔 := h.2.2.symm ▸ mem_univ x
      obtain ⟨E, hE, hxE⟩ := hx'
      exact ⟨E, hE, hxE, hxE⟩
    · rintro x y z ⟨E, hE, hxE, hyE⟩ ⟨F, hF, hyF, hzF⟩
      have hEF : E = F := by
        by_contra hne
        exact Set.disjoint_left.1 (h.2.1 hE hF hne) hyE hyF
      subst hEF
      exact ⟨E, hE, hxE, hzF⟩

/-- Engelking 2.4.D.identification: the space `X/E` obtained from a decomposition `𝓔` by
identifying each element of `𝓔` to a point, i.e. the quotient by `decompositionSetoid`. -/
abbrev identificationSpace {𝓔 : Set (Set X)} (h : IsDecomposition 𝓔) : Type u :=
  Quotient (decompositionSetoid h)

/-- Engelking 2.4.D.semicontinuous-decomposition: a decomposition `𝓔` of `X` is *upper
semicontinuous* if the corresponding equivalence relation is closed (Proposition 2.4.9 gives the
equivalent condition on unions of members meeting a closed set). -/
def IsUpperSemicontinuousDecomposition (𝓔 : Set (Set X)) : Prop :=
  ∃ h : IsDecomposition 𝓔, IsClosedEquivalence (decompositionSetoid h)

/-- Engelking 2.4.D.semicontinuous-decomposition: a decomposition `𝓔` of `X` is *lower
semicontinuous* if the corresponding equivalence relation is open. -/
def IsLowerSemicontinuousDecomposition (𝓔 : Set (Set X)) : Prop :=
  ∃ h : IsDecomposition 𝓔, IsOpenEquivalence (decompositionSetoid h)

end Decomposition

/-! ### Collapsing a subset and adjunction spaces -/

section Collapse

variable {X : Type u}

open Classical in
/-- Engelking 2.4.D.X-over-A (auxiliary): the equivalence relation with the single class `A` and
the other points as singleton classes, i.e. `x ~ y ↔ x = y ∨ (x ∈ A ∧ y ∈ A)`. -/
noncomputable def collapseSetoid (A : Set X) : Setoid X :=
  Setoid.ker (fun x : X => if x ∈ A then (none : Option X) else some x)

/-- Engelking 2.4.D.X-over-A (bridge): the relation of `collapseSetoid A`. -/
theorem collapseSetoid_rel {A : Set X} {x y : X} :
    collapseSetoid A x y ↔ x = y ∨ (x ∈ A ∧ y ∈ A) := by
  unfold collapseSetoid
  by_cases hx : x ∈ A <;> by_cases hy : y ∈ A <;> simp [Setoid.ker_def, hx, hy] <;> rintro rfl <;>
    contradiction

/-- Engelking 2.4.D.X-over-A: the space `X/A` obtained by identifying a subset `A` of `X` to a point
(the book uses it for closed `A`). -/
abbrev collapseSpace (A : Set X) : Type u := Quotient (collapseSetoid A)

end Collapse

section Adjunction

variable {X : Type u} [TopologicalSpace X]

open Classical in
/-- Engelking 2.4.D.adjunction-space (auxiliary): for `M ⊆ X` and `f : M → Y`, the map
`φ : X ⊕ Y → X ⊕ Y` sending `m ∈ M` to `inr (f m)` and fixing all other points. Its kernel is the
equivalence relation of the book: the classes are the singletons `{x}` (`x ∈ X \ M`) and the sets
`{y} ∪ f⁻¹(y)` (`y ∈ Y`). -/
noncomputable def adjunctionMap {Y : Type v} (M : Set X) (f : M → Y) : X ⊕ Y → X ⊕ Y
  | Sum.inl x => if h : x ∈ M then Sum.inr (f ⟨x, h⟩) else Sum.inl x
  | Sum.inr y => Sum.inr y

/-- Engelking 2.4.D.adjunction-space: the adjunction space `X ∪_f Y` for `f : M → Y` with
`M ⊆ X` (closed in the book), i.e. the quotient `(X ⊕ Y)/E` by the kernel of `adjunctionMap`. -/
noncomputable abbrev adjunctionSpace {Y : Type v} [TopologicalSpace Y] (M : Set X) (f : M → Y) :
    Type (max u v) :=
  Quotient (Setoid.ker (adjunctionMap M f))

/-- Engelking 2.4.D.j-k-notation: the map `j = q ∘ i_X : X → X ∪_f Y`. -/
noncomputable def adjunctionJ {Y : Type v} [TopologicalSpace Y] (M : Set X) (f : M → Y) :
    X → adjunctionSpace M f :=
  fun x => Quotient.mk _ (Sum.inl x)

/-- Engelking 2.4.D.j-k-notation: the map `k = q ∘ i_Y : Y → X ∪_f Y`. -/
noncomputable def adjunctionK {Y : Type v} [TopologicalSpace Y] (M : Set X) (f : M → Y) :
    Y → adjunctionSpace M f :=
  fun y => Quotient.mk _ (Sum.inr y)

/-- Engelking 2.4.D.j-k-notation (bridge): `C ⊆ X ∪_f Y` is open iff `j⁻¹(C)` and `k⁻¹(C)` are
open in `X` and `Y`. -/
theorem isOpen_adjunction_iff {Y : Type v} [TopologicalSpace Y] {M : Set X} {f : M → Y}
    {C : Set (adjunctionSpace M f)} :
    IsOpen C ↔ IsOpen (adjunctionJ M f ⁻¹' C) ∧ IsOpen (adjunctionK M f ⁻¹' C) := by
  rw [isOpen_quotient_iff, _root_.isOpen_sum_iff]
  rfl

/-- Engelking 2.4.D.j-k-notation (bridge): `C ⊆ X ∪_f Y` is closed iff `j⁻¹(C)` and `k⁻¹(C)` are
closed in `X` and `Y`. -/
theorem isClosed_adjunction_iff {Y : Type v} [TopologicalSpace Y] {M : Set X} {f : M → Y}
    {C : Set (adjunctionSpace M f)} :
    IsClosed C ↔ IsClosed (adjunctionJ M f ⁻¹' C) ∧ IsClosed (adjunctionK M f ⁻¹' C) := by
  have hq : IsQuotientMap (Quotient.mk (Setoid.ker (adjunctionMap M f))) :=
    isQuotientMap_quotient_mk'
  rw [← hq.isCoinducing.isClosed_preimage, isClosed_sum_iff]
  rfl

end Adjunction

end Engelking

end
