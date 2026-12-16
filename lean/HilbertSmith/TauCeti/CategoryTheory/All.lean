/-
Copyright (c) 2026 The Tau Ceti contributors, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors, Lucas Wiman
-/
module

public import Mathlib.Algebra.Homology.ShortComplex.Exact
public import Mathlib.Algebra.Homology.ShortComplex.ShortExact
public import Mathlib.CategoryTheory.Abelian.DiagramLemmas.KernelCokernelComp
public import Mathlib.CategoryTheory.Limits.Shapes.Products
public import Mathlib.CategoryTheory.Limits.Shapes.ZeroMorphisms

/-!
# `TauCeti.CategoryTheory.All`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TauCeti.CategoryTheory.Limits.Shapes.Products
section _Consolidated_001

/-!
# Split maps between coproducts, and cokernels of maps between coproducts

## Reindexing a coproduct along an injection is split

Let `X : I → C` be a family of objects of a category with zero morphisms and coproducts, and let
`f : J → I` be injective.  Reindexing along `f` gives a map `∐ (X ∘ f) ⟶ ∐ X`, and this file
shows that it is a split monomorphism: the retraction sends the summand indexed by `f j` back to
the one indexed by `j`, and kills the summands indexed outside the range of `f`.

Mathlib's `CategoryTheory.Limits.MonoCoprod.mono_map'_of_injective` proves the same map is a
monomorphism in a category satisfying `MonoCoprod`; the splitting below needs zero morphisms
instead, and is the stronger statement in the situations where both apply.

Chain complexes built as coproducts over a set of simplices, singular or simplicial, get their
degreewise splittings this way: for a pair of spaces the singular simplices of the subspace form a
subset of those of the ambient space, so the short exact sequence of chains of the pair is split in
each degree, and therefore stays exact after applying a contravariant `Hom(-, M)`.

## The kernel of the codiagonal

Let `R` be an object of a preadditive category with a zero object, and let `ι` be a type with a
distinguished element `i₀`.  The codiagonal `Sigma.desc (fun _ ↦ 𝟙 R) : ∐ (fun _ : ι ↦ R) ⟶ R`,
the identity on every summand, is a split epimorphism with section the inclusion of the summand
`i₀`, and its kernel is the coproduct of the summands indexed by `i ≠ i₀`, embedded through the
differences `ι_i - ι_{i₀}` of coproduct inclusions (`TauCeti.sigmaιSubι`).  The short complex
`∐_{i ≠ i₀} R ⟶ ∐_ι R ⟶ R` is split (`TauCeti.sigmaDescIdSplitting`), which identifies the kernel
of the codiagonal with `∐_{i ≠ i₀} R` (`TauCeti.kernelSigmaDescIdIso`).

Reduced homology in degree zero is the kernel of an augmentation of this form, so this identifies
it with a coproduct indexed by the path components other than that of a chosen basepoint.

## Cokernels commute with coproducts

In a category with zero morphisms, let `f i : X i ⟶ Y i` be a family of morphisms with cokernels
`c i`, and let `g : ∐ X ⟶ ∐ Y` be the morphism between coproducts induced by the `f i`.  A cokernel
of `g` is then a coproduct of the cokernels `c i`, with legs induced by the coproduct inclusions
(`TauCeti.isColimitCofanMkCokernelCofork`).  The relative chains of a pair are the cokernel of the
map from the chains of the subspace to those of the ambient space, so this is how additivity
passes from absolute to relative chains.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open CategoryTheory Limits

universe w

namespace TauCeti

section Reindex

variable {C : Type*} [Category* C] [HasZeroMorphisms C] [HasCoproducts.{w} C]

open scoped Classical in
/-- Reindexing a coproduct along an injective map of index types is a split monomorphism. -/
instance isSplitMono_sigmaMap' {I J : Type w} (X : I → C) (f : J ⟶ I) [Mono f] :
    IsSplitMono (Sigma.map' f fun j ↦ 𝟙 ((X ∘ f) j)) :=
  IsSplitMono.mk'
    { retraction := Sigma.desc fun i ↦
        if h : i ∈ Set.range f then
          eqToHom (congrArg X h.choose_spec).symm ≫ Sigma.ι (X ∘ f) h.choose
        else 0
      id := by
        refine Sigma.hom_ext _ _ fun j ↦ ?_
        have h : f j ∈ Set.range f := ⟨j, rfl⟩
        have hj : h.choose = j := (mono_iff_injective f).1 ‹_› h.choose_spec
        rw [← Category.assoc, Sigma.ι_comp_map', Category.id_comp, Sigma.ι_comp_desc,
          dite_eq_left h, Category.comp_id]
        exact Sigma.eqToHom_comp_ι (X ∘ f) hj }

end Reindex

noncomputable section Codiagonal

variable {C : Type*} [Category* C] [Preadditive C] [HasCoproducts.{w} C] (R : C) {ι : Type w}
  (i₀ : ι)

/-- The morphism `∐_{i ≠ i₀} R ⟶ ∐_ι R` whose component at `i` is the difference `ι_i - ι_{i₀}`
of coproduct inclusions.  It is a kernel of the codiagonal `∐_ι R ⟶ R`
(`TauCeti.isKernelSigmaιSubι`). -/
def sigmaιSubι : (∐ fun _ : {i // i ≠ i₀} ↦ R) ⟶ ∐ fun _ : ι ↦ R :=
  Sigma.desc fun i ↦ Sigma.ι (fun _ : ι ↦ R) i.1 - Sigma.ι (fun _ : ι ↦ R) i₀

@[reassoc (attr := simp)]
lemma ι_sigmaιSubι (i : {i // i ≠ i₀}) :
    Sigma.ι (fun _ : {i // i ≠ i₀} ↦ R) i ≫ sigmaιSubι R i₀ =
      Sigma.ι (fun _ : ι ↦ R) i.1 - Sigma.ι (fun _ : ι ↦ R) i₀ :=
  Sigma.ι_comp_desc _ _

/-- The differences of coproduct inclusions are killed by the codiagonal. -/
@[reassoc (attr := simp)]
lemma sigmaιSubι_desc_id : sigmaιSubι R i₀ ≫ Sigma.desc (fun _ ↦ 𝟙 R) = 0 := by
  ext i
  simp [Preadditive.sub_comp]

open scoped Classical in
/-- The retraction of `TauCeti.sigmaιSubι`: the identity on the summands indexed by `i ≠ i₀` and
zero on the summand indexed by `i₀`. -/
def sigmaιSubιRetraction : (∐ fun _ : ι ↦ R) ⟶ ∐ fun _ : {i // i ≠ i₀} ↦ R :=
  Sigma.desc fun i ↦ if h : i = i₀ then 0 else Sigma.ι (fun _ : {i // i ≠ i₀} ↦ R) ⟨i, h⟩

@[reassoc (attr := simp)]
lemma ι_sigmaιSubιRetraction_of_ne {i : ι} (h : i ≠ i₀) :
    Sigma.ι (fun _ : ι ↦ R) i ≫ sigmaιSubιRetraction R i₀ =
      Sigma.ι (fun _ : {i // i ≠ i₀} ↦ R) ⟨i, h⟩ := by
  simp [sigmaιSubιRetraction, h]

@[reassoc (attr := simp)]
lemma ι_sigmaιSubιRetraction_self :
    Sigma.ι (fun _ : ι ↦ R) i₀ ≫ sigmaιSubιRetraction R i₀ = 0 := by
  simp [sigmaιSubιRetraction]

/-- The short complex `∐_{i ≠ i₀} R ⟶ ∐_ι R ⟶ R` formed by the differences of coproduct
inclusions and the codiagonal. -/
abbrev sigmaDescIdShortComplex : ShortComplex C :=
  ShortComplex.mk (sigmaιSubι R i₀) (Sigma.desc fun _ ↦ 𝟙 R) (sigmaιSubι_desc_id R i₀)

/-- The short complex `∐_{i ≠ i₀} R ⟶ ∐_ι R ⟶ R` is split: the inclusion of the summand `i₀`
sections the codiagonal, and `TauCeti.sigmaιSubιRetraction` retracts the differences. -/
def sigmaDescIdSplitting : (sigmaDescIdShortComplex R i₀).Splitting where
  r := sigmaιSubιRetraction R i₀
  s := Sigma.ι (fun _ : ι ↦ R) i₀
  f_r := by
    ext ⟨i, hi⟩
    simp [Preadditive.sub_comp, hi]
  s_g := by simp
  id := by
    ext i
    by_cases h : i = i₀
    · subst h
      simp
    · simp [Preadditive.comp_add, h]

variable [HasZeroObject C]

/-- The differences of coproduct inclusions form a kernel of the codiagonal. -/
def isKernelSigmaιSubι :
    IsLimit (KernelFork.ofι (sigmaιSubι R i₀) (sigmaιSubι_desc_id R i₀)) :=
  (sigmaDescIdSplitting R i₀).fIsKernel

/-- The kernel of the codiagonal `∐_ι R ⟶ R` is the coproduct of the copies of `R` indexed by
`i ≠ i₀`. -/
def kernelSigmaDescIdIso [HasKernel (Sigma.desc fun _ : ι ↦ 𝟙 R)] :
    kernel (Sigma.desc fun _ : ι ↦ 𝟙 R) ≅ ∐ fun _ : {i // i ≠ i₀} ↦ R :=
  IsLimit.conePointUniqueUpToIso (kernelIsKernel _) (isKernelSigmaιSubι R i₀)

@[reassoc (attr := simp)]
lemma kernelSigmaDescIdIso_inv_ι [HasKernel (Sigma.desc fun _ : ι ↦ 𝟙 R)] :
    (kernelSigmaDescIdIso R i₀).inv ≫ kernel.ι (Sigma.desc fun _ : ι ↦ 𝟙 R) =
      sigmaιSubι R i₀ :=
  IsLimit.conePointUniqueUpToIso_inv_comp _ _ WalkingParallelPair.zero

end Codiagonal

section Cokernel

variable {C : Type*} [Category* C] [HasZeroMorphisms C] {ι : Type*} {X Y : ι → C}
  {f : ∀ i, X i ⟶ Y i} {c : ∀ i, CokernelCofork (f i)} (hc : ∀ i, IsColimit (c i))
  {cX : Cofan X} (hX : IsColimit cX) {cY : Cofan Y} (hY : IsColimit cY) {g : cX.pt ⟶ cY.pt}
  (hg : ∀ i, cX.inj i ≫ g = f i ≫ cY.inj i) {c' : CokernelCofork g} (hc' : IsColimit c')
  (φ : ∀ i, (c i).pt ⟶ c'.pt) (hφ : ∀ i, (c i).π ≫ φ i = cY.inj i ≫ c'.π)

include hX hg in
private lemma comp_cofanDesc_eq_zero (s : Cofan fun i ↦ (c i).pt) :
    g ≫ Cofan.IsColimit.desc hY (fun i ↦ (c i).π ≫ s.inj i) = 0 :=
  Cofan.IsColimit.hom_ext hX _ _ fun i ↦ by
    rw [reassoc_of% (hg i), Cofan.IsColimit.fac, CokernelCofork.condition_assoc, zero_comp,
      comp_zero]

include hX hg hφ in
/-- **Cokernels commute with coproducts.**  Let `f i : X i ⟶ Y i` be a family of morphisms with
cokernels `c i`, and let `g : ∐ X ⟶ ∐ Y` be the morphism between coproducts induced by the `f i`.
Then a cokernel `c'` of `g` is the coproduct of the cokernels `c i`, with legs the maps
`φ i : (c i).pt ⟶ c'.pt` induced by the coproduct inclusions `Y i ⟶ ∐ Y`. -/
def isColimitCofanMkCokernelCofork : IsColimit (Cofan.mk c'.pt φ) :=
  Cofan.IsColimit.mk _
    (fun s ↦ hc'.desc (CokernelCofork.ofπ _ (comp_cofanDesc_eq_zero hX hY hg s)))
    (fun s i ↦ Cofork.IsColimit.hom_ext (hc i) <| by
      rw [cofan_mk_inj, reassoc_of% (hφ i), Cofork.IsColimit.π_desc, Cofork.π_ofπ,
        Cofan.IsColimit.fac])
    (fun s m hm ↦ Cofork.IsColimit.hom_ext hc' <| Cofan.IsColimit.hom_ext hY _ _ fun i ↦ by
      rw [Cofork.IsColimit.π_desc, Cofork.π_ofπ, Cofan.IsColimit.fac, ← reassoc_of% (hφ i), ← hm,
        cofan_mk_inj])

end Cokernel

end TauCeti

end

end _Consolidated_001

-- Source: TauCeti.CategoryTheory.Limits.Shapes.ZeroMorphisms
section _Consolidated_002

/-!
# Vanishing of maps induced on quotients

In a category with zero morphisms, a composite of two maps induced on quotients vanishes as soon as
the final quotient map kills the morphism inducing the first one.  This is the complex condition
for sequences of quotients such as `coker f ⟶ coker (f ≫ g) ⟶ coker g`.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open CategoryTheory Limits

universe v u

namespace TauCeti

variable {C : Type u} [Category.{v} C] [HasZeroMorphisms C] {Y Z Q₁ Q₂ Q₃ : C} {g : Y ⟶ Z}
  {π₁ : Y ⟶ Q₁} {π₂ : Z ⟶ Q₂} {π₃ : Z ⟶ Q₃} {u : Q₁ ⟶ Q₂} {v : Q₂ ⟶ Q₃}

/-- If `π₁`, `π₂` and `π₃` are quotient maps making `u` and `v` the maps induced on quotients by
`g` and by the identity, and `π₃` kills the image of `g`, then `u ≫ v = 0`. -/
theorem comp_eq_zero_of_epi (hπ₁ : Epi π₁) (w₃ : g ≫ π₃ = 0) (hu : π₁ ≫ u = g ≫ π₂)
    (hv : π₂ ≫ v = π₃) : u ≫ v = 0 := by
  have := hπ₁
  rw [← cancel_epi π₁, ← Category.assoc, hu, Category.assoc, hv, w₃, comp_zero]

end TauCeti

end

end _Consolidated_002

-- Source: TauCeti.CategoryTheory.Abelian.DiagramLemmas.CokernelComp
section _Consolidated_003

/-!
# Quotients by a composite of monomorphisms

For composable morphisms `f : X ⟶ Y` and `g : Y ⟶ Z` in an abelian category with `g` a
monomorphism, the sequence of cokernels

`0 ⟶ coker f ⟶ coker (f ≫ g) ⟶ coker g ⟶ 0`

is short exact.  For submodules `X ⊆ Y ⊆ Z` this is the third isomorphism theorem, and for
singular chain complexes it is what produces the long exact homology sequence of a triple of
topological spaces.

The two short exactness statements below differ only in how the three cokernels are presented:
`TauCeti.shortExact_cokernel_comp` uses the chosen cokernels, while
`TauCeti.shortExact_of_isColimit_cokernelCofork` takes arbitrary colimit cokernel coforks, which
is what a consumer whose quotients are produced by some other colimit construction needs.

Adapted from Tau Ceti for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

noncomputable section

open CategoryTheory Limits

universe v u

namespace TauCeti

variable {C : Type u} [Category.{v} C] [Abelian C] {X Y Z : C}

/-- For composable morphisms `f` and `g` in an abelian category with `g` a monomorphism, the
sequence `coker f ⟶ coker (f ≫ g) ⟶ coker g` is short exact. -/
theorem shortExact_cokernel_comp (f : X ⟶ Y) (g : Y ⟶ Z) [Mono g] :
    (ShortComplex.mk (cokernel.map f (f ≫ g) (𝟙 X) g (by simp))
      (cokernel.map (f ≫ g) g f (𝟙 Z) (by simp))
      ((kernelCokernelCompSequence_exact f g).toIsComplex.zero' 3 4 5)).ShortExact where
  -- The three objects and two maps here are the last three terms of
  -- `CategoryTheory.kernelCokernelCompSequence f g`, so the exactness and the epimorphism
  -- below are read off from that sequence directly.
  exact := (kernelCokernelCompSequence_exact f g).exact' 3 4 5
  mono_f := by
    -- The preceding map in that sequence is the connecting morphism out of `ker g`, which
    -- vanishes because `g` is a monomorphism; exactness there then forces `mono`.
    have hδ : kernelCokernelCompSequence.δ f g = 0 := by
      rw [kernelCokernelCompSequence.δ_fac, kernel.ι_of_mono, zero_comp, neg_zero]
    exact (ShortComplex.exact_iff_mono _ hδ).mp
      ((kernelCokernelCompSequence_exact f g).exact' 2 3 4)
  epi_g := inferInstanceAs (Epi ((kernelCokernelCompSequence f g).map' 4 5))

variable {f : X ⟶ Y} {g : Y ⟶ Z} {k : X ⟶ Z} {c₁ : CokernelCofork f} {c₂ : CokernelCofork k}
  {c₃ : CokernelCofork g} {u : c₁.pt ⟶ c₂.pt} {v : c₂.pt ⟶ c₃.pt}

/-- The version of `TauCeti.shortExact_cokernel_comp` for arbitrary colimit cokernel coforks: if
`c₁`, `c₂` and `c₃` exhibit cokernels of `f`, of `f ≫ g` and of `g`, and `u` and `v` are the maps
induced between their points, then `c₁.pt ⟶ c₂.pt ⟶ c₃.pt` is short exact.  The monomorphism
hypothesis on `g` is explicit because the three cokernels typically present `g` in forms that
agree only up to unfolding. -/
theorem shortExact_of_isColimit_cokernelCofork (hk : f ≫ g = k) (hg : Mono g)
    (h₁ : IsColimit c₁) (h₂ : IsColimit c₂) (h₃ : IsColimit c₃)
    (hu : Cofork.π c₁ ≫ u = g ≫ Cofork.π c₂) (hv : Cofork.π c₂ ≫ v = Cofork.π c₃) :
    (ShortComplex.mk u v (comp_eq_zero_of_epi (Cofork.IsColimit.epi h₁)
      (CokernelCofork.condition c₃) hu hv)).ShortExact := by
  subst hk
  have := hg
  have h₁' : cokernel.π f ≫ (IsColimit.coconePointUniqueUpToIso (cokernelIsCokernel f) h₁).hom
      = Cofork.π c₁ :=
    IsColimit.comp_coconePointUniqueUpToIso_hom (cokernelIsCokernel _) _ WalkingParallelPair.one
  have h₂' : cokernel.π (f ≫ g) ≫
      (IsColimit.coconePointUniqueUpToIso (cokernelIsCokernel (f ≫ g)) h₂).hom = Cofork.π c₂ :=
    IsColimit.comp_coconePointUniqueUpToIso_hom (cokernelIsCokernel _) _ WalkingParallelPair.one
  have h₃' : cokernel.π g ≫ (IsColimit.coconePointUniqueUpToIso (cokernelIsCokernel g) h₃).hom
      = Cofork.π c₃ :=
    IsColimit.comp_coconePointUniqueUpToIso_hom (cokernelIsCokernel _) _ WalkingParallelPair.one
  refine ShortComplex.shortExact_of_iso (ShortComplex.isoMk
    (IsColimit.coconePointUniqueUpToIso (cokernelIsCokernel f) h₁)
    (IsColimit.coconePointUniqueUpToIso (cokernelIsCokernel (f ≫ g)) h₂)
    (IsColimit.coconePointUniqueUpToIso (cokernelIsCokernel g) h₃) ?_ ?_)
    (shortExact_cokernel_comp f g)
  · rw [← cancel_epi (cokernel.π f), ← Category.assoc, h₁', hu]
    simp [← h₂']
  · rw [← cancel_epi (cokernel.π (f ≫ g)), ← Category.assoc, h₂', hv]
    simp [← h₃']

end TauCeti

end
end

end _Consolidated_003
