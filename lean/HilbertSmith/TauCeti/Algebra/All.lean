/-
Copyright (c) 2026 The Tau Ceti contributors, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors, Lucas Wiman
-/
module

public import Mathlib.Algebra.BigOperators.Pi
public import Mathlib.Algebra.Category.ModuleCat.AB
public import Mathlib.Algebra.Homology.HomologicalComplex
public import Mathlib.Algebra.Homology.HomologicalComplexLimits
public import Mathlib.Algebra.Homology.Homotopy
public import Mathlib.Algebra.Homology.ShortComplex.FunctorEquivalence
public import Mathlib.Algebra.Homology.ShortComplex.HomologicalComplex
public import Mathlib.Algebra.Homology.ShortComplex.Limits
public import Mathlib.Algebra.Homology.ShortComplex.PreservesHomology
public import Mathlib.CategoryTheory.Abelian.FunctorCategory
public import Mathlib.CategoryTheory.Abelian.GrothendieckAxioms.Basic
public import Mathlib.CategoryTheory.Limits.Shapes.Kernels

/-!
# `TauCeti.Algebra.All`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TauCeti.Algebra.Homology.HomologicalComplex
section _Consolidated_001

/-!
# Powers of homological complex endomorphisms

Degreewise recursion for powers of a complex endomorphism. This only needs a category with
zero morphisms, so it is available independently of additive structure and chain homotopies.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open CategoryTheory Limits

universe v u

namespace HomologicalComplex

variable {C : Type u} [Category.{v} C] [HasZeroMorphisms C] {ι : Type*}
  {c : ComplexShape ι} {K : HomologicalComplex C c} {s : K ⟶ K}

/-- Degreewise recursion for the powers of a chain endomorphism. -/
lemma pow_f_succ (m : ℕ) (i : ι) :
    (End.of s ^ (m + 1)).asHom.f i = (End.of s ^ m).asHom.f i ≫ s.f i := by
  rw [pow_succ', End.mul_asHom, comp_f]

end HomologicalComplex

end

end _Consolidated_001

-- Source: TauCeti.Algebra.Homology.Homotopy
section _Consolidated_002

/-!
# Constructions on chain homotopies

Three constructions of chain homotopies: two produce new homotopies from old ones, and the
third assembles a null-homotopy from components given all at once.

`Homotopy.descCokernel` descends a homotopy along a degreewise cokernel.  Let `p : L ⟶ M` exhibit
`M` in each degree as the cokernel of `u : K ⟶ L`, and let `p' : L' ⟶ M'` be any morphism of
complexes.  A chain homotopy between morphisms `L ⟶ L'` whose components send the image of `u`
into the kernel of `p'` then descends to a chain homotopy between the induced morphisms `M ⟶ M'`.
Only the source side is assumed to be a degreewise cokernel; on the target side the hypothesis is
the bare vanishing `u.f i ≫ HL.hom i j ≫ p'.f j = 0`, which is what the universal property needs.
This is the mechanism behind homotopy invariance of relative homology, where `M` is the relative
chain complex of a pair, that is, the degreewise cokernel of the chains of the subspace, and the
vanishing holds because the homotopy restricts to the subspace.

`Homotopy.idPow` iterates a chain homotopy from the identity of `K` to an endomorphism `s`: it
exhibits every power `sᵐ` as homotopic to the identity, through the explicit operator
`∑_{k < m} sᵏ ≫ h`.  Its components are needed, and not just the existence of some homotopy, when
`m` is allowed to vary from one summand of `K` to another, as in the proof that small singular
chains for an open cover include as a chain homotopy equivalence.

`Homotopy.mkChainComplex` builds a null-homotopy of a chain map between `ℕ`-indexed chain
complexes from its components `h n : P.X n ⟶ Q.X (n + 1)`, given all at once together with the
homotopy identities in degree zero and in positive degrees.  It is the non-inductive counterpart of
Mathlib's `Homotopy.mkInductive`, for the situation where the components are constructed by a
recursion of their own rather than one degree at a time from the previous two.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

noncomputable section

open CategoryTheory Limits

universe v u

namespace Homotopy

variable {C : Type u} [Category.{v} C] [Preadditive C] {ι : Type*} {c : ComplexShape ι}
  {K L M L' M' : HomologicalComplex C c}
  {fL gL : L ⟶ L'} {fM gM : M ⟶ M'}
  (HL : Homotopy fL gL)
  (u : K ⟶ L) (p : L ⟶ M) (p' : L' ⟶ M')
  (hw : ∀ i, u.f i ≫ p.f i = 0)
  (hp : ∀ i, IsColimit (CokernelCofork.ofπ (p.f i) (hw i)))
  (hcomm : ∀ i j, u.f i ≫ HL.hom i j ≫ p'.f j = 0)

include hw hp hcomm

/-- The components of the chain homotopy that `Homotopy.descCokernel` obtains on the quotient
complex `M`. -/
@[no_expose]
def descCokernelHom (i j : ι) : M.X i ⟶ M'.X j :=
  (CokernelCofork.IsColimit.desc' (hp i) (HL.hom i j ≫ p'.f j) (hcomm i j)).1

@[reassoc (attr := simp)]
lemma π_descCokernelHom (i j : ι) :
    p.f i ≫ descCokernelHom HL u p p' hw hp hcomm i j = HL.hom i j ≫ p'.f j :=
  (CokernelCofork.IsColimit.desc' (hp i) (HL.hom i j ≫ p'.f j) (hcomm i j)).2

private lemma π_comp_dNext (i : ι) :
    p.f i ≫ dNext i (descCokernelHom HL u p p' hw hp hcomm) = dNext i HL.hom ≫ p'.f i := by
  rw [← dNext_comp_left, ← dNext_comp_right]
  exact congrArg (fun F ↦ dNext i F) (by funext a b; exact π_descCokernelHom ..)

private lemma π_comp_prevD (i : ι) :
    p.f i ≫ prevD i (descCokernelHom HL u p p' hw hp hcomm) = prevD i HL.hom ≫ p'.f i := by
  rw [← prevD_comp_left, ← prevD_comp_right]
  exact congrArg (fun F ↦ prevD i F) (by funext a b; exact π_descCokernelHom ..)

/-- A chain homotopy on the total complexes whose components kill the subcomplex after composing
with `p'` descends to a chain homotopy on the quotient complex `M`. -/
@[no_expose]
def descCokernel (hf : p ≫ fM = fL ≫ p') (hg : p ≫ gM = gL ≫ p') : Homotopy fM gM where
  hom := descCokernelHom HL u p p' hw hp hcomm
  zero i j hij := Cofork.IsColimit.hom_ext (hp i) (by simp [HL.zero i j hij])
  comm i := Cofork.IsColimit.hom_ext (hp i) (by
    simp only [Cofork.π_ofπ, Preadditive.comp_add, π_comp_dNext, π_comp_prevD,
      ← HomologicalComplex.comp_f p fM, ← HomologicalComplex.comp_f p gM, hf, hg,
      HomologicalComplex.comp_f]
    rw [← Preadditive.add_comp, ← Preadditive.add_comp, ← HL.comm i])

@[simp]
lemma descCokernel_hom (hf : p ≫ fM = fL ≫ p') (hg : p ≫ gM = gL ≫ p') :
    (descCokernel HL u p p' hw hp hcomm hf hg).hom = descCokernelHom HL u p p' hw hp hcomm := (rfl)

@[reassoc]
lemma π_descCokernel_hom (hf : p ≫ fM = fL ≫ p') (hg : p ≫ gM = gL ≫ p') (i j : ι) :
    p.f i ≫ (descCokernel HL u p p' hw hp hcomm hf hg).hom i j = HL.hom i j ≫ p'.f j :=
  π_descCokernelHom HL u p p' hw hp hcomm i j

end Homotopy

section Pow

variable {C : Type u} [Category.{v} C] {ι : Type*} {c : ComplexShape ι}

namespace Homotopy

variable [Preadditive C] {K : HomologicalComplex C c} {s : K ⟶ K}

/-- Iterating a chain homotopy from the identity.  If `h` is a chain homotopy from the identity of
`K` to a chain endomorphism `s`, then `h.idPow m` is a chain homotopy from the identity to the
`m`-th power of `s`, whose operator in bidegree `(i, j)` is `∑_{k < m} (sᵏ)ᵢ ≫ hᵢⱼ`. -/
@[no_expose]
def idPow (h : Homotopy (𝟙 K) s) (m : ℕ) : Homotopy (𝟙 K) (End.of s ^ m).asHom where
  hom i j := ∑ k ∈ Finset.range m, (End.of s ^ k).asHom.f i ≫ h.hom i j
  zero i j hij := by simp [h.zero i j hij]
  comm i := by
    have hdn : dNext i (fun a b ↦ ∑ k ∈ Finset.range m, (End.of s ^ k).asHom.f a ≫ h.hom a b) =
        ∑ k ∈ Finset.range m, (End.of s ^ k).asHom.f i ≫ dNext i h.hom := by
      simpa only [Finset.sum_fn, dNext_comp_left] using
        map_sum (dNext i) (fun k a b ↦ (End.of s ^ k).asHom.f a ≫ h.hom a b) (Finset.range m)
    have hpv : prevD i (fun a b ↦ ∑ k ∈ Finset.range m, (End.of s ^ k).asHom.f a ≫ h.hom a b) =
        ∑ k ∈ Finset.range m, (End.of s ^ k).asHom.f i ≫ prevD i h.hom := by
      simpa only [Finset.sum_fn, prevD_comp_left] using
        map_sum (prevD i) (fun k a b ↦ (End.of s ^ k).asHom.f a ≫ h.hom a b) (Finset.range m)
    have hstep : ∀ k ∈ Finset.range m, (End.of s ^ k).asHom.f i ≫ dNext i h.hom +
        (End.of s ^ k).asHom.f i ≫ prevD i h.hom =
        (End.of s ^ k).asHom.f i - (End.of s ^ (k + 1)).asHom.f i := fun k _ ↦ by
      have hsum : dNext i h.hom + prevD i h.hom = 𝟙 (K.X i) - s.f i := by
        have hc := h.comm i
        rw [HomologicalComplex.id_f] at hc
        rw [hc]
        abel
      rw [← Preadditive.comp_add, hsum, Preadditive.comp_sub, Category.comp_id,
        HomologicalComplex.pow_f_succ]
    rw [hdn, hpv, ← Finset.sum_add_distrib, Finset.sum_congr rfl hstep,
      Finset.sum_range_sub' (fun k ↦ (End.of s ^ k).asHom.f i) m, pow_zero, End.one_asHom,
      HomologicalComplex.id_f]
    abel

@[simp]
lemma idPow_hom (h : Homotopy (𝟙 K) s) (m : ℕ) (i j : ι) :
    (h.idPow m).hom i j = ∑ k ∈ Finset.range m, (End.of s ^ k).asHom.f i ≫ h.hom i j := (rfl)

end Homotopy

end Pow

section MkChainComplex

variable {C : Type u} [Category.{v} C] [Preadditive C] {P Q : ChainComplex C ℕ}

namespace Homotopy

/-- A null-homotopy of a chain map `e : P ⟶ Q` between `ℕ`-indexed chain complexes, from its
components `h n : P.X n ⟶ Q.X (n + 1)` and the homotopy identities `e.f 0 = h 0 ≫ d` and
`e.f (n + 1) = d ≫ h n + h (n + 1) ≫ d`. The components are given all at once; compare
`Homotopy.mkInductive`, which constructs them one degree at a time. -/
@[no_expose]
def mkChainComplex (e : P ⟶ Q) (h : ∀ n, P.X n ⟶ Q.X (n + 1)) (comm_zero : e.f 0 = h 0 ≫ Q.d 1 0)
    (comm_succ : ∀ n, e.f (n + 1) = P.d (n + 1) n ≫ h n + h (n + 1) ≫ Q.d (n + 2) (n + 1)) :
    Homotopy e 0 where
  hom i j := if hij : i + 1 = j then h i ≫ eqToHom (congrArg Q.X hij) else 0
  zero i j hij := dite_eq_right (by simpa [ComplexShape.down_Rel] using hij)
  comm i := by
    cases i with
    | zero =>
        rw [dNext_zero_chainComplex, prevD_chainComplex]
        simpa using comm_zero
    | succ i =>
        rw [dNext_succ_chainComplex, prevD_chainComplex]
        simpa using comm_succ i

@[simp]
lemma mkChainComplex_hom_succ (e : P ⟶ Q) (h : ∀ n, P.X n ⟶ Q.X (n + 1))
    (comm_zero : e.f 0 = h 0 ≫ Q.d 1 0)
    (comm_succ : ∀ n, e.f (n + 1) = P.d (n + 1) n ≫ h n + h (n + 1) ≫ Q.d (n + 2) (n + 1))
    (n : ℕ) : (mkChainComplex e h comm_zero comm_succ).hom n (n + 1) = h n := by
  simp [mkChainComplex]

end Homotopy

end MkChainComplex

end
end

end _Consolidated_002

-- Source: TauCeti.Algebra.Homology.ShortComplex.Colimit
section _Consolidated_003

/-!
# Homology and exact colimits

This file proves that homology of short complexes in an abelian category, and hence homology of
homological complexes, commutes with colimits of every shape whose colimits are exact. It also
supplies the small-universe AB5 instance for module categories in which the ring and its modules
live in unrelated universes.

## Main results

* `TauCeti.moduleCat_ab5OfSize`: small filtered colimits of modules are exact.
* `TauCeti.shortComplexHomologyFunctor_preservesColimitsOfShape`: homology of short complexes
  preserves colimits of any exact shape.
* `TauCeti.homologicalComplexShortComplexFunctor_preservesColimitsOfShape`: the short complex
  associated to a homological complex preserves all existing colimits.
* `TauCeti.homologicalComplexHomologyFunctor_preservesColimitsOfShape`: homology of homological
  complexes preserves colimits of any exact shape.

## Implementation notes

A diagram `F : J ⥤ ShortComplex C` corresponds under `ShortComplex.functorEquivalence` to a short
complex `S` of diagrams, and the colimit cocone used here is the image of `S` under
`colim : (J ⥤ C) ⥤ C`, with legs assembled from the counit of that equivalence. Working with the
counit rather than with the definitional identification of the two presentations keeps every
intermediate statement well typed for `rw` and `simp`: in a general category, unlike in a concrete
one, neither the unit laws nor associativity hold definitionally, so the composites appearing here
cannot be manipulated by `rfl` alone.

Exactness of `J`-shaped colimits makes `colim` preserve homology, which turns the homology of that
cocone into the chosen colimit of the pointwise homology diagram.

Mathlib's AB5 instance for `ModuleCat.{u} R` asks for `R : Type u`. The instance here removes the
corresponding restriction on the module universe for small filtered shapes by transporting
exactness along the forgetful functor to abelian groups.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TauCeti

open CategoryTheory CategoryTheory.Limits

universe u v w u' v'

variable {R : Type u} [Ring R]

/-- Small filtered colimits of `R`-modules are exact, with no relation imposed between the
universe of the ring and the universe of the modules. -/
instance moduleCat_ab5OfSize : AB5OfSize.{0, 0} (ModuleCat.{v} R) where
  ofShape J _ _ := by
    have : AB5OfSize.{0, 0} AddCommGrpCat.{v} :=
      AB5OfSize_of_univLE.{0, 0, v, v, v, v + 1} _
    exact HasExactColimitsOfShape.domain_of_functor J
      (forget₂ (ModuleCat.{v} R) AddCommGrpCat.{v})

variable {C : Type u'} [Category.{v'} C] [Abelian C]
variable {J : Type w} [Category.{w} J] [HasColimitsOfShape J C]
  [HasExactColimitsOfShape J C]

private noncomputable abbrev shortComplexDiagram
    (F : J ⥤ ShortComplex C) : ShortComplex (J ⥤ C) :=
  (ShortComplex.functorEquivalence J C).inverse.obj F

omit [HasColimitsOfShape J C] [HasExactColimitsOfShape J C] in
/-- Evaluating the short complex of diagrams attached to `F` at `j` gives back `F.obj j`. This is
the corresponding component of the counit of `ShortComplex.functorEquivalence`, stated with the
evaluated short complex as its source so that later composites are well typed. -/
private noncomputable def shortComplexDiagramEvaluationIso
    (F : J ⥤ ShortComplex C) (j : J) :
    (shortComplexDiagram F).map ((evaluation J C).obj j) ≅ F.obj j :=
  ((ShortComplex.functorEquivalence J C).counitIso.app F).app j

omit [HasColimitsOfShape J C] [HasExactColimitsOfShape J C] in
private theorem shortComplexDiagramEvaluationIso_hom_naturality
    (F : J ⥤ ShortComplex C) {X Y : J} (f : X ⟶ Y) :
    (shortComplexDiagram F).mapNatTrans ((evaluation J C).map f) ≫
        (shortComplexDiagramEvaluationIso F Y).hom =
      (shortComplexDiagramEvaluationIso F X).hom ≫ F.map f :=
  ((ShortComplex.functorEquivalence J C).counitIso.app F).hom.naturality f

omit [HasColimitsOfShape J C] [HasExactColimitsOfShape J C] in
private theorem shortComplexDiagramEvaluationIso_inv_naturality
    (F : J ⥤ ShortComplex C) {X Y : J} (f : X ⟶ Y) :
    F.map f ≫ (shortComplexDiagramEvaluationIso F Y).inv =
      (shortComplexDiagramEvaluationIso F X).inv ≫
        (shortComplexDiagram F).mapNatTrans ((evaluation J C).map f) := by
  rw [Iso.comp_inv_eq, Category.assoc, shortComplexDiagramEvaluationIso_hom_naturality,
    Iso.inv_hom_id_assoc]

omit [HasExactColimitsOfShape J C] in
private theorem mapNatTrans_evaluation_comp_colim
    (F : J ⥤ ShortComplex C) {X Y : J} (f : X ⟶ Y) :
    (shortComplexDiagram F).mapNatTrans ((evaluation J C).map f) ≫
        (shortComplexDiagram F).mapNatTrans (colim.ι Y) =
      (shortComplexDiagram F).mapNatTrans (colim.ι X) := by
  ext <;>
    simp only [ShortComplex.comp_τ₁, ShortComplex.comp_τ₂, ShortComplex.comp_τ₃,
      ShortComplex.mapNatTrans_τ₁, ShortComplex.mapNatTrans_τ₂, ShortComplex.mapNatTrans_τ₃,
      evaluation_map_app, colim.ι_app] <;>
    exact colimit.w _ f

/-- The cocone on `F : J ⥤ ShortComplex C` obtained by applying `colim` to the associated short
complex of diagrams. -/
private noncomputable def shortComplexColimCocone (F : J ⥤ ShortComplex C) : Cocone F where
  pt := (shortComplexDiagram F).map colim
  ι :=
    { app := fun j ↦ (shortComplexDiagramEvaluationIso F j).inv ≫
        (shortComplexDiagram F).mapNatTrans (colim.ι j)
      naturality := fun _ _ f ↦ by
        dsimp
        rw [Category.comp_id, ← Category.assoc,
          shortComplexDiagramEvaluationIso_inv_naturality, Category.assoc,
          mapNatTrans_evaluation_comp_colim] }

/-- The cocone `shortComplexColimCocone F` is colimiting: each of its three components is the
chosen colimit cocone of the corresponding diagram in `C`, up to the identities contributed by the
counit of `ShortComplex.functorEquivalence`. -/
private noncomputable def isColimitShortComplexColimCocone (F : J ⥤ ShortComplex C) :
    IsColimit (shortComplexColimCocone F) :=
  ShortComplex.isColimitOfIsColimitπ _
    (IsColimit.ofIsoColimit (colimit.isColimit (F ⋙ ShortComplex.π₁))
      (Cocone.ext (Iso.refl _) fun _ ↦ (Category.comp_id _).trans (Category.id_comp _).symm))
    (IsColimit.ofIsoColimit (colimit.isColimit (F ⋙ ShortComplex.π₂))
      (Cocone.ext (Iso.refl _) fun _ ↦ (Category.comp_id _).trans (Category.id_comp _).symm))
    (IsColimit.ofIsoColimit (colimit.isColimit (F ⋙ ShortComplex.π₃))
      (Cocone.ext (Iso.refl _) fun _ ↦ (Category.comp_id _).trans (Category.id_comp _).symm))

omit [HasColimitsOfShape J C] [HasExactColimitsOfShape J C] in
private theorem mapHomologyIso_evaluation_naturality
    (F : J ⥤ ShortComplex C) {X Y : J} (f : X ⟶ Y) :
    ShortComplex.homologyMap
          ((shortComplexDiagram F).mapNatTrans ((evaluation J C).map f)) ≫
        ((shortComplexDiagram F).mapHomologyIso ((evaluation J C).obj Y)).hom =
      ((shortComplexDiagram F).mapHomologyIso ((evaluation J C).obj X)).hom ≫
        (shortComplexDiagram F).homology.map f := by
  -- The transition map of the homology diagram is the component of `(evaluation J C).map f`.
  have h : ShortComplex.homologyMap
        ((shortComplexDiagram F).mapNatTrans ((evaluation J C).map f)) ≫
      ((shortComplexDiagram F).mapHomologyIso ((evaluation J C).obj Y)).hom =
      ((shortComplexDiagram F).mapHomologyIso ((evaluation J C).obj X)).hom ≫
        ((evaluation J C).map f).app (shortComplexDiagram F).homology := by
    rw [NatTrans.app_homology ((evaluation J C).map f) (shortComplexDiagram F)]
    simp
  exact h

/-- The pointwise homology diagram of `F` is the homology of the associated short complex of
diagrams, because evaluation preserves homology. -/
private noncomputable def shortComplexHomologyDiagramIso (F : J ⥤ ShortComplex C) :
    F ⋙ ShortComplex.homologyFunctor C ≅ (shortComplexDiagram F).homology :=
  NatIso.ofComponents
    (fun j ↦ ShortComplex.homologyMapIso (shortComplexDiagramEvaluationIso F j).symm ≪≫
      (shortComplexDiagram F).mapHomologyIso ((evaluation J C).obj j))
    (fun {X Y} f ↦ by
      have h : ShortComplex.homologyMap (F.map f) ≫
            (ShortComplex.homologyMap (shortComplexDiagramEvaluationIso F Y).inv ≫
              ((shortComplexDiagram F).mapHomologyIso ((evaluation J C).obj Y)).hom) =
          (ShortComplex.homologyMap (shortComplexDiagramEvaluationIso F X).inv ≫
              ((shortComplexDiagram F).mapHomologyIso ((evaluation J C).obj X)).hom) ≫
            (shortComplexDiagram F).homology.map f := by
        rw [Category.assoc, ← mapHomologyIso_evaluation_naturality, ← Category.assoc,
          ← Category.assoc, ← ShortComplex.homologyMap_comp, ← ShortComplex.homologyMap_comp,
          shortComplexDiagramEvaluationIso_inv_naturality]
      exact h)

private theorem shortComplex_mapHomologyIso_colimit (F : J ⥤ ShortComplex C) (j : J) :
    ((shortComplexDiagram F).mapHomologyIso ((evaluation J C).obj j)).hom ≫
        colimit.ι (shortComplexDiagram F).homology j ≫
          ((shortComplexDiagram F).mapHomologyIso colim).inv =
      ShortComplex.homologyMap ((shortComplexDiagram F).mapNatTrans (colim.ι j)) := by
  -- The middle map is the component at `(shortComplexDiagram F).homology` of the natural
  -- transformation `colim.ι j`, so `NatTrans.app_homology` applies.
  change _ ≫ (colim.ι j).app (shortComplexDiagram F).homology ≫ _ = _
  rw [NatTrans.app_homology (colim.ι j) (shortComplexDiagram F)]
  simp

private theorem shortComplexHomologyColimit_compatibility
    (F : J ⥤ ShortComplex C) (j : J) :
    ((ShortComplex.homologyMap (shortComplexDiagramEvaluationIso F j).inv ≫
            ((shortComplexDiagram F).mapHomologyIso ((evaluation J C).obj j)).hom) ≫
          colimit.ι (shortComplexDiagram F).homology j) ≫
        ((shortComplexDiagram F).mapHomologyIso colim).inv =
      ShortComplex.homologyMap ((shortComplexDiagramEvaluationIso F j).inv ≫
        (shortComplexDiagram F).mapNatTrans (colim.ι j)) := by
  rw [Category.assoc, Category.assoc, shortComplex_mapHomologyIso_colimit,
    ShortComplex.homologyMap_comp]

/-- Homology of the colimit cocone `shortComplexColimCocone F` is the chosen colimit of the
pointwise homology diagram of `F`. -/
private noncomputable def shortComplexHomologyColimitCoconeIso (F : J ⥤ ShortComplex C) :
    (Cocone.precompose (shortComplexHomologyDiagramIso F).hom).obj
        (colimit.cocone (shortComplexDiagram F).homology) ≅
      (ShortComplex.homologyFunctor C).mapCocone (shortComplexColimCocone F) :=
  Cocone.ext ((shortComplexDiagram F).mapHomologyIso colim).symm
    (fun j ↦ shortComplexHomologyColimit_compatibility F j)

/-- Homology of short complexes preserves colimits of any exact shape. -/
instance shortComplexHomologyFunctor_preservesColimitsOfShape :
    PreservesColimitsOfShape J (ShortComplex.homologyFunctor C) where
  preservesColimit {F} :=
    preservesColimit_of_preserves_colimit_cocone
      (isColimitShortComplexColimCocone F)
      ((IsColimit.equivOfNatIsoOfIso
        (shortComplexHomologyDiagramIso F).symm
        (colimit.cocone (shortComplexDiagram F).homology)
        ((ShortComplex.homologyFunctor C).mapCocone (shortComplexColimCocone F))
        (shortComplexHomologyColimitCoconeIso F)) (colimit.isColimit _))

variable {I D : Type*} [Category D] [HasZeroMorphisms D] [HasColimitsOfShape J D]
  (c : ComplexShape I) (q : I)

/-- Sending a homological complex to its short complex at one degree preserves all existing
colimits. -/
instance homologicalComplexShortComplexFunctor_preservesColimitsOfShape :
    PreservesColimitsOfShape J
      (HomologicalComplex.shortComplexFunctor D c q) where
  preservesColimit {F} := by
    apply preservesColimit_of_preserves_colimit_cocone (colimit.isColimit F)
    apply ShortComplex.isColimitOfIsColimitπ
    · exact isColimitOfPreserves (HomologicalComplex.eval D c (c.prev q))
        (colimit.isColimit F)
    · exact isColimitOfPreserves (HomologicalComplex.eval D c q)
        (colimit.isColimit F)
    · exact isColimitOfPreserves (HomologicalComplex.eval D c (c.next q))
        (colimit.isColimit F)

/-- Homology in any degree of a homological complex preserves colimits of any exact shape. -/
instance homologicalComplexHomologyFunctor_preservesColimitsOfShape :
    PreservesColimitsOfShape J
      (HomologicalComplex.homologyFunctor C c q) := by
  exact preservesColimitsOfShape_of_natIso
    (HomologicalComplex.homologyFunctorIso C c q).symm

end TauCeti

end

end _Consolidated_003
