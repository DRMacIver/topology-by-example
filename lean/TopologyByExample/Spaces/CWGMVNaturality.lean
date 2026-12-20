/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import all TopologyByExample.Theorems.SingularHomologyMayerVietoris
import Mathlib.Algebra.Homology.HomologySequenceLemmas

/-!
# Naturality of the Mayer–Vietoris boundary for an inverse image cover

A map to a space covered by two opens gives maps on the chains of the
intersection and of the two pieces. Pass to the cokernel to obtain the
map on small chains. It commutes with inclusion in all chains, so
naturality of the connecting map gives the result on singular homology.

The chain complex comparisons follow those of SingularHomologyMayerVietoris.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set CategoryTheory Limits

namespace TopologyByExample.CWGMV

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Restrict a map to the inverse image of a set. -/
def restrict (f : C(X, Y)) (U : Set Y) : C(↥(f ⁻¹' U), ↥U) :=
  ⟨fun x ↦ ⟨f x, x.property⟩, (f.continuous.comp continuous_subtypeVal).subtype_mk _⟩

variable (R : Type) [CommRing R]

private theorem chains_comp {Z : Type} [TopologicalSpace Z] (g : C(Y, Z)) (f : C(X, Y)) :
    concreteSingularChainMap R f ≫ concreteSingularChainMap R g =
      concreteSingularChainMap R (g.comp f) := by
  refine HomologicalComplex.hom_ext _ _ fun n ↦ ?_
  apply ModuleCat.hom_ext
  exact (concreteMapChain_comp R g f n).symm

section Pair

variable {K L M N : ChainComplex (ModuleCat.{0} R) ℕ} (a : K ⟶ M) (b : L ⟶ N)

private def onPair : prodChainComplex K L ⟶ prodChainComplex M N :=
  prodChainFst K L ≫ a ≫ prodChainInl M N + prodChainSnd K L ≫ b ≫ prodChainInr M N

private theorem inl_pair : prodChainInl K L ≫ onPair R a b = a ≫ prodChainInl M N := by
  rw [onPair, Preadditive.comp_add, ← Category.assoc, ← Category.assoc (prodChainInl K L),
    prodChainInl_fst, prodChainInl_snd, Category.id_comp, zero_comp, add_zero]

private theorem inr_pair : prodChainInr K L ≫ onPair R a b = b ≫ prodChainInr M N := by
  rw [onPair, Preadditive.comp_add, ← Category.assoc, ← Category.assoc (prodChainInr K L),
    prodChainInr_fst, prodChainInr_snd, Category.id_comp, zero_comp, zero_add]

private theorem pair_fst : onPair R a b ≫ prodChainFst M N = prodChainFst K L ≫ a := by
  rw [onPair, Preadditive.add_comp, Category.assoc, Category.assoc, Category.assoc,
    Category.assoc, prodChainInl_fst, prodChainInr_fst, Category.comp_id,
    comp_zero, comp_zero, add_zero]

private theorem pair_snd : onPair R a b ≫ prodChainSnd M N = prodChainSnd K L ≫ b := by
  rw [onPair, Preadditive.add_comp, Category.assoc, Category.assoc, Category.assoc,
    Category.assoc, prodChainInl_snd, prodChainInr_snd, Category.comp_id,
    comp_zero, comp_zero, zero_add]

end Pair

variable (f : C(X, Y))

private theorem onCovers (U V : Set Y) :
    ∃ p : mayerVietorisShortComplex R (f ⁻¹' U) (f ⁻¹' V) ⟶ mayerVietorisShortComplex R U V,
      p.τ₁ = concreteSingularChainMap R (restrict f (U ∩ V)) ∧
      p.τ₃ ≫ smallChainInclusion R U V =
        smallChainInclusion R (f ⁻¹' U) (f ⁻¹' V) ≫ concreteSingularChainMap R f := by
  let A := mayerVietorisShortComplex R (f ⁻¹' U) (f ⁻¹' V)
  let B := mayerVietorisShortComplex R U V
  let h := mayerVietorisShortExact R (f ⁻¹' U) (f ⁻¹' V)
  let a : A.X₁ ⟶ B.X₁ := concreteSingularChainMap R (restrict f (U ∩ V))
  let b : A.X₂ ⟶ B.X₂ := onPair R (concreteSingularChainMap R (restrict f U))
    (concreteSingularChainMap R (restrict f V))
  have ha : a ≫ B.f = A.f ≫ b := by
    dsimp only [A, B, a, b, mayerVietorisShortComplex]
    rw [Preadditive.comp_sub, Preadditive.sub_comp, Category.assoc, Category.assoc,
      inl_pair, inr_pair]
    simp only [← Category.assoc, chains_comp]
    erw [chains_comp R (mvInclUVToU U V) (restrict f (U ∩ V)),
      chains_comp R (mvInclUVToV U V) (restrict f (U ∩ V))]
    rfl
  have : Epi A.g := h.epi_g
  obtain ⟨c, hc⟩ := h.exact.desc' (b ≫ B.g) (by rw [← Category.assoc, ← ha,
    Category.assoc, B.zero, comp_zero])
  refine ⟨⟨a, b, c, ha, hc.symm⟩, rfl, ?_⟩
  change c ≫ _ = _
  apply (cancel_epi A.g).mp
  rw [← Category.assoc, hc, Category.assoc, ← Category.assoc A.g]
  dsimp only [A, B, b, mayerVietorisShortComplex]
  simp only [Preadditive.add_comp, Category.assoc, smallMapFromUChainMap_comp_incl,
    smallMapFromVChainMap_comp_incl, Preadditive.comp_add]
  rw [← Category.assoc (onPair ..), ← Category.assoc (onPair ..), pair_fst, pair_snd]
  simp only [Category.assoc, chains_comp]
  rfl

private theorem incl_small {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ∪ V = univ) (n : ℕ) (x : SingularHomology R X n) :
    HomologicalComplex.homologyMap (smallChainInclusion R U V) n (mvEquivX₃ R hU hV hUV n x) =
    (singularHomologyIsoConcrete R X n).hom x := by
  have := isIso_smallChainInclusion_homology R hU hV hUV n
  change (asIso (HomologicalComplex.homologyMap (smallChainInclusion R U V) n)).hom _ = _
  simp only [mvEquivX₃, LinearEquiv.trans_apply, Iso.toLinearEquiv_apply,
    Iso.symm_hom, Iso.inv_hom_id_apply]

/-- The connecting map commutes with projection to the original cover. -/
theorem boundary_map {U V : Set Y} (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = univ)
    (hA : IsOpen (f ⁻¹' U)) (hB : IsOpen (f ⁻¹' V)) (hAB : f ⁻¹' U ∪ f ⁻¹' V = univ)
    (n : ℕ) (x : SingularHomology R X (n + 1)) :
    singularHomologyMap R (restrict f (U ∩ V)) n (mayerVietorisBoundary R hA hB hAB n x) =
      mayerVietorisBoundary R hU hV hUV n (singularHomologyMap R f (n + 1) x) := by
  obtain ⟨p, hp, hq⟩ := onCovers R f U V
  have hsmall : HomologicalComplex.homologyMap p.τ₃ (n + 1)
      (mvEquivX₃ R hA hB hAB (n + 1) x) =
      mvEquivX₃ R hU hV hUV (n + 1) (singularHomologyMap R f (n + 1) x) := by
    have := isIso_smallChainInclusion_homology R hU hV hUV (n + 1)
    apply (asIso (HomologicalComplex.homologyMap
      (smallChainInclusion R U V) (n + 1))).toLinearEquiv.injective
    change (HomologicalComplex.homologyMap p.τ₃ (n + 1) ≫
      HomologicalComplex.homologyMap (smallChainInclusion R U V) (n + 1)) _ =
      HomologicalComplex.homologyMap (smallChainInclusion R U V) (n + 1) _
    rw [← HomologicalComplex.homologyMap_comp, hq, HomologicalComplex.homologyMap_comp,
      ModuleCat.comp_apply, incl_small, incl_small]
    exact congrArg (fun m ↦ m x) (singularHomologyIsoConcrete_naturality R f (n + 1)).symm
  have hs := mayerVietorisShortExact R (f ⁻¹' U) (f ⁻¹' V)
  have ht := mayerVietorisShortExact R U V
  have hd := HomologicalComplex.HomologySequence.δ_naturality p hs ht (n + 1) n (by simp)
  have hδ := congrArg (fun m ↦ m (mvEquivX₃ R hA hB hAB (n + 1) x)) hd
  rw [ModuleCat.comp_apply, ModuleCat.comp_apply, hsmall, hp] at hδ
  apply (mvEquivX₁ R U V n).injective
  have hi (z : SingularHomology R (f ⁻¹' U ∩ f ⁻¹' V : Set X) n) :
      mvEquivX₁ R U V n (singularHomologyMap R (restrict f (U ∩ V)) n z) =
      HomologicalComplex.homologyMap (concreteSingularChainMap R (restrict f (U ∩ V))) n
        (mvEquivX₁ R (f ⁻¹' U) (f ⁻¹' V) n z) :=
    congrArg (fun m ↦ m z) (singularHomologyIsoConcrete_naturality R (restrict f (U ∩ V)) n)
  rw [hi, mvEquiv_comm_δ, mvEquiv_comm_δ]
  exact hδ

end TopologyByExample.CWGMV
