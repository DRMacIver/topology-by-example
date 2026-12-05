module

public import Mathlib
public import Engelking.Glossary.S1_3
public import Engelking.Glossary.S2_3
public import Engelking.Glossary.S3_1

@[expose] public section

/-!
# Glossary for Engelking, Section 3.5 (Compactifications)

Conventions (book pp. 172–178):

* A *compact space* is Engelking's compact space: Hausdorff and quasi-compact (§3.1, `Engelking.IsCompactSpace`).
  Hence the space `Y` of a compactification is Hausdorff, as well as compact.
* A *compactification* of `X` is a pair `(Y, c)`: `Y` a compact space, `c : X → Y` a homeomorphic embedding with
  `closure (c(X)) = Y`. Following the working convention of p. 173, we take the pair itself as the structure
  `Engelking.Compactification X`; `K.Y` is the compact space and `K.c` the embedding. The coercion of `K` to a type
  is `K.Y`.
* Universe: the space `Y` of a compactification lives in the same universe as `X`. (Every compactification is equivalent to
  one in this universe, by the bound `|Y| ≤ exp exp d(X)` of 3.5.3.)
* `C(X)` (3.5.D.C(X)) is the family of *classes* of equivalent compactifications which are subspaces of the Tychonoff cube
  `I^{exp d(X)}`. Lean: `CompactificationClass X`, a quotient of the subtype of cube-embeddable compactifications.
* Compactifications are ordered as in 3.5.D.order. The class order is a `Preorder`; antisymmetry (3.5.4) is not proved here.
* Item ids refer to `items/3.5.json`.
-/

open Set Filter Topology TopologicalSpace

namespace Engelking

universe u

/-! ## Compactifications (3.5.D.compactification, 3.5.D.notation, 3.5.D.compactification-convention) -/

/-- Engelking 3.5.D.compactification: a *compactification* of `X` is a pair `(Y, c)`, where `Y` is a compact space
(Hausdorff and quasi-compact, as in §3.1) and `c : X → Y` is a homeomorphic embedding with `closure (c(X)) = Y`.
Engelking's notation 3.5.D.notation: `c : X → cX`, `c|X` a homeomorphism onto `c(X)`, `cX` the compact space `Y`.
Here `K.Y` is `cX` and `K.c` is `c`. -/
structure Compactification (X : Type u) [TopologicalSpace X] where
  /-- the compact space `cX` -/
  Y : Type u
  [top : TopologicalSpace Y]
  [t2 : T2Space Y]
  [compact : CompactSpace Y]
  /-- the homeomorphic embedding `c : X → cX` -/
  c : X → Y
  isEmbedding : IsEmbedding c
  /-- `closure (c(X)) = cX`, i.e. `c(X)` is dense in `cX` -/
  dense : DenseRange c

attribute [instance] Compactification.top Compactification.t2 Compactification.compact

/-- Engelking 3.5.D.notation: a compactification is regarded as the compact space `cX` (its underlying type). -/
instance {X : Type u} [TopologicalSpace X] : CoeSort (Compactification X) (Type u) :=
  ⟨Compactification.Y⟩

/-- Engelking 3.5.D.compactification (bridge): the compact space `cX` is Engelking-compact, i.e. `IsCompactSpace`
(Hausdorff plus quasi-compact, §3.1). -/
theorem Compactification.isCompactSpace_Y {X : Type u} [TopologicalSpace X] (K : Compactification X) :
    IsCompactSpace K.Y :=
  ⟨inferInstance, inferInstance⟩

/-- Engelking 3.5.D.remainder: the *remainder* `cX \ c(X)` of a compactification `cX`, i.e. the points of `cX`
outside the image of `X`. (Defined for a representative; up to homeomorphism it depends only on the class.) -/
def Compactification.remainder {X : Type u} [TopologicalSpace X] (K : Compactification X) : Set K.Y :=
  (Set.range K.c)ᶜ

/-! ## Equivalence of compactifications (3.5.D.equivalent, 3.5.D.equiv-relation) -/

/-- Engelking 3.5.D.equivalent: compactifications `K₁` and `K₂` of `X` are *equivalent* if there is a homeomorphism
`f : K₁.Y → K₂.Y` with `f (c₁ x) = c₂ x` for every `x ∈ X`. -/
def CompactificationEquiv {X : Type u} [TopologicalSpace X] (K₁ K₂ : Compactification X) : Prop :=
  ∃ f : K₁.Y ≃ₜ K₂.Y, ∀ x : X, f (K₁.c x) = K₂.c x

/-- Engelking 3.5.D.equiv-relation: equivalence is reflexive. -/
theorem CompactificationEquiv.refl {X : Type u} [TopologicalSpace X] (K : Compactification X) :
    CompactificationEquiv K K :=
  ⟨Homeomorph.refl _, fun _ => rfl⟩

/-- Engelking 3.5.D.equiv-relation: equivalence is symmetric. -/
theorem CompactificationEquiv.symm {X : Type u} [TopologicalSpace X] {K₁ K₂ : Compactification X}
    (h : CompactificationEquiv K₁ K₂) : CompactificationEquiv K₂ K₁ := by
  obtain ⟨f, hf⟩ := h
  exact ⟨f.symm, fun x => by rw [← hf x, Homeomorph.symm_apply_apply]⟩

/-- Engelking 3.5.D.equiv-relation: equivalence is transitive. -/
theorem CompactificationEquiv.trans {X : Type u} [TopologicalSpace X] {K₁ K₂ K₃ : Compactification X}
    (h₁ : CompactificationEquiv K₁ K₂) (h₂ : CompactificationEquiv K₂ K₃) :
    CompactificationEquiv K₁ K₃ := by
  obtain ⟨f, hf⟩ := h₁
  obtain ⟨g, hg⟩ := h₂
  exact ⟨f.trans g, fun x => by simp only [Homeomorph.trans_apply, hf x, hg x]⟩

/-- Engelking 3.5.D.equiv-relation (bridge): equivalence of compactifications is an equivalence relation. -/
theorem compactificationEquiv_equivalence {X : Type u} [TopologicalSpace X] :
    Equivalence (fun K₁ K₂ : Compactification X => CompactificationEquiv K₁ K₂) :=
  ⟨CompactificationEquiv.refl, fun h => CompactificationEquiv.symm h,
    fun h₁ h₂ => CompactificationEquiv.trans h₁ h₂⟩

/-! ## The Tychonoff cube and the family C(X) (3.5.D.subspace-cube, 3.5.D.C(X)) -/

/-- Engelking 3.5.D.subspace-cube, 3.5.D.C(X): a compactification is a *subspace of the Tychonoff cube* `I^{exp d(X)}`
(with `exp κ = 2^κ` and `d(X)` the density, `Engelking.density`) if its space embeds in
`Engelking.TychonoffCube (2 ^ density X)` (from S2_3). -/
def InTychonoffCube {X : Type u} [TopologicalSpace X] (K : Compactification X) : Prop :=
  ∃ e : K.Y → TychonoffCube ((2 : Cardinal.{u}) ^ density X), IsEmbedding e

/-- Engelking 3.5.D.C(X) (helper): the subtype of compactifications of `X` that are subspaces of the Tychonoff cube. -/
abbrev CubeCompactification (X : Type u) [TopologicalSpace X] : Type (u + 1) :=
  {K : Compactification X // InTychonoffCube K}

/-- Engelking 3.5.D.identification (helper): equivalence of compactifications, as a setoid on the cube-embeddable ones. -/
instance cubeSetoid (X : Type u) [TopologicalSpace X] : Setoid (CubeCompactification X) where
  r A B := CompactificationEquiv A.1 B.1
  iseqv := ⟨fun A => CompactificationEquiv.refl A.1, fun h => CompactificationEquiv.symm h,
    fun h₁ h₂ => CompactificationEquiv.trans h₁ h₂⟩

/-- Engelking 3.5.D.C(X): the family `C(X)` of all classes of equivalent compactifications of `X` which are subspaces
of the Tychonoff cube. Each class is a `Quotient` of `CubeCompactification X` by `cubeSetoid`.
Engelking identifies equivalent compactifications (3.5.D.identification); the quotient does exactly this. -/
abbrev CompactificationClass (X : Type u) [TopologicalSpace X] : Type (u + 1) :=
  Quotient (cubeSetoid X)

/-- Engelking 3.5.D.C(X) (helper): the class of a compactification which lies in the Tychonoff cube. -/
def classOf {X : Type u} [TopologicalSpace X] (K : Compactification X) (h : InTychonoffCube K) :
    CompactificationClass X :=
  Quotient.mk (cubeSetoid X) ⟨K, h⟩

/-! ## The order on compactifications (3.5.D.order, 3.5.D.transitivity) -/

/-- Engelking 3.5.D.order: `K₁ ≤ K₂` (in the book's notation `c₁X ≤ c₂X`, reading the book's `c₂X ≤ c₁X` as
`K₁ ≤ K₂`) if there is a continuous map `f : K₂.Y → K₁.Y` with `f ∘ c₂ = c₁`. In words: `K₂` maps onto `K₁`, fixing `X`
pointwise. -/
def CompactificationLE {X : Type u} [TopologicalSpace X] (K₁ K₂ : Compactification X) : Prop :=
  ∃ f : K₂.Y → K₁.Y, Continuous f ∧ ∀ x : X, f (K₂.c x) = K₁.c x

/-- Engelking 3.5.D.order (reflexivity, used by the preorder). -/
theorem compactificationLE_refl {X : Type u} [TopologicalSpace X] (K : Compactification X) :
    CompactificationLE K K :=
  ⟨id, continuous_id, fun _ => rfl⟩

/-- Engelking 3.5.D.transitivity: `≤` is transitive on compactifications. -/
theorem compactificationLE_trans {X : Type u} [TopologicalSpace X] {K₁ K₂ K₃ : Compactification X}
    (h₁ : CompactificationLE K₁ K₂) (h₂ : CompactificationLE K₂ K₃) : CompactificationLE K₁ K₃ := by
  obtain ⟨f, hf, hfc⟩ := h₁
  obtain ⟨g, hg, hgc⟩ := h₂
  refine ⟨f ∘ g, hf.comp hg, fun x => ?_⟩
  show f (g (K₃.c x)) = K₁.c x
  rw [hgc x, hfc x]

/-- Engelking 3.5.D.order (congruence): `≤` only depends on the equivalence class in its first argument. -/
theorem compactificationLE_congr_left {X : Type u} [TopologicalSpace X] {K₁ K₁' K₂ : Compactification X}
    (h : CompactificationEquiv K₁ K₁') : CompactificationLE K₁ K₂ ↔ CompactificationLE K₁' K₂ := by
  obtain ⟨g, hg⟩ := h
  constructor
  · rintro ⟨f, hf, hfc⟩
    exact ⟨g ∘ f, g.continuous.comp hf, fun x => by simp only [Function.comp_apply, hfc x, hg x]⟩
  · rintro ⟨f, hf, hfc⟩
    refine ⟨g.symm ∘ f, g.symm.continuous.comp hf, fun x => ?_⟩
    show g.symm (f (K₂.c x)) = K₁.c x
    rw [hfc x, ← hg x, Homeomorph.symm_apply_apply]

/-- Engelking 3.5.D.order (congruence): `≤` only depends on the equivalence class in its second argument. -/
theorem compactificationLE_congr_right {X : Type u} [TopologicalSpace X] {K₁ K₂ K₂' : Compactification X}
    (h : CompactificationEquiv K₂ K₂') : CompactificationLE K₁ K₂ ↔ CompactificationLE K₁ K₂' := by
  obtain ⟨g, hg⟩ := h
  constructor
  · rintro ⟨f, hf, hfc⟩
    refine ⟨f ∘ g.symm, hf.comp g.symm.continuous, fun x => ?_⟩
    show f (g.symm (K₂'.c x)) = K₁.c x
    rw [← hg x, Homeomorph.symm_apply_apply, hfc x]
  · rintro ⟨f, hf, hfc⟩
    refine ⟨f ∘ g, hf.comp g.continuous, fun x => ?_⟩
    show f (g (K₂.c x)) = K₁.c x
    rw [hg x, hfc x]

/-- Engelking 3.5.D.C(X) (order on classes): the order `≤` on `C(X)`, lifted from compactifications along the
quotient. Engelking's `≤` on classes is well defined by 3.5.D.order. -/
instance compactificationClassLE (X : Type u) [TopologicalSpace X] : LE (CompactificationClass X) :=
  ⟨Quotient.lift₂ (fun A B : CubeCompactification X => CompactificationLE A.1 B.1)
    (fun _ _ _ _ h₁ h₂ => propext ((compactificationLE_congr_left h₁).trans
      (compactificationLE_congr_right h₂)))⟩

/-- Engelking 3.5.D.order (bridge): the order on classes is the order on representatives. -/
theorem classOf_le_classOf_iff {X : Type u} [TopologicalSpace X] {K₁ K₂ : Compactification X}
    (h₁ : InTychonoffCube K₁) (h₂ : InTychonoffCube K₂) :
    classOf K₁ h₁ ≤ classOf K₂ h₂ ↔ CompactificationLE K₁ K₂ :=
  Iff.rfl

/-- Engelking 3.5.D.transitivity (bridge): `C(X)` is a preorder under Engelking's `≤`. The antisymmetry needed for a
partial order is Engelking's 3.5.4 and is not proved here. -/
instance compactificationClassPreorder (X : Type u) [TopologicalSpace X] :
    Preorder (CompactificationClass X) where
  toLE := compactificationClassLE X
  le_refl a := Quotient.inductionOn a fun A => compactificationLE_refl A.1
  le_trans a b c := Quotient.inductionOn₃ a b c fun A B C h₁ h₂ => compactificationLE_trans h₁ h₂

/-! ## The Čech–Stone compactification (3.5.D.beta)

Engelking's `βX`, the largest element of `C(X)`, is a class `K` with `IsTop K` (Mathlib, for the preorder above).
Its existence is 3.5.10 and its uniqueness up to equivalence needs antisymmetry (3.5.4); neither is proved here. -/

/-! ## The Alexandroff compactification (3.5.D.alexandroff) -/

/-- Engelking 3.5.D.alexandroff: for a non-compact locally compact Hausdorff space `X`, the Alexandroff compactification
`ωX = X ∪ {∞}`, with open sets the open sets of `X` together with the sets `{∞} ∪ (X \ F)` for compact `F ⊆ X`. This is
Mathlib's `OnePoint X`, and the inclusion of `X` is `c`. -/
def alexandroff (X : Type u) [TopologicalSpace X] [T2Space X] [LocallyCompactSpace X] [NoncompactSpace X] :
    Compactification X where
  Y := OnePoint X
  c := fun x : X => (x : OnePoint X)
  isEmbedding := OnePoint.isOpenEmbedding_coe.isEmbedding
  dense := OnePoint.denseRange_coe

/-- Engelking 3.5.D.alexandroff (bridge): the remainder of the Alexandroff compactification is the single point `∞`. -/
theorem remainder_alexandroff (X : Type u) [TopologicalSpace X] [T2Space X] [LocallyCompactSpace X]
    [NoncompactSpace X] : (alexandroff X).remainder = {OnePoint.infty} := by
  show (Set.range (fun x : X => (x : OnePoint X)))ᶜ = {OnePoint.infty}
  exact OnePoint.compl_range_coe

end Engelking
