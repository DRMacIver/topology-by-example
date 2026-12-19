/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveRankTest
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps

/-!
# Injectivity on fundamental groups via compact targets

Factor the injection and a homotopy of two image loops through the same compact
Hausdorff space of dimension at most one. The lifted paths still satisfy the
boundary conditions of the square. A left inverse up to homotopy carries the
square back to the source, with the two loops mapped by a self-map homotopic
to the identity. This self-map induces an equivalence of fundamental groupoids,
so equality of the loop classes follows without fixing the basepoint during
the homotopy of the self-map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.GraphRecognition

universe u

/-- If every embedding of the compact source into a compact Hausdorff space of dimension at
most one admits a left inverse up to homotopy, a continuous injection into either class of
spaces satisfying the compact test induces injections on all fundamental groups. -/
theorem injective_fundamental {X : Type u} [TopologicalSpace X] (ht : CurveRank.Test X)
    {A : Type} [TopologicalSpace A] [CompactSpace A] [T2Space A] [FirstCountableTopology A]
    (e : C(A, X)) (he : Injective e)
    (hr : ∀ {K : Type u} [TopologicalSpace K] [CompactSpace K] [T2Space K] [DimAtMostOneSpace K]
      (i : C(A, K)), Injective i → ∃ r : C(K, A), (r.comp i).Homotopic (ContinuousMap.id A))
    (a : A) : Injective (FundamentalGroup.map e a) := by
  intro x y hxy
  obtain ⟨p, hp⟩ := Path.Homotopic.Quotient.mk_surjective x.toPath
  obtain ⟨q, hq⟩ := Path.Homotopic.Quotient.mk_surjective y.toPath
  have hx : FundamentalGroup.fromPath ⟦p⟧ = x := CategoryTheory.End.ext hp
  have hy : FundamentalGroup.fromPath ⟦q⟧ = y := CategoryTheory.End.ext hq
  subst x y
  have h : (p.map e.continuous).Homotopic (q.map e.continuous) :=
    Quotient.exact (congrArg CategoryTheory.End.asHom hxy)
  obtain ⟨H⟩ := h
  let F : C(A ⊕ I × I, X) :=
    ⟨Sum.elim e H, continuous_sum_dom.mpr ⟨e.continuous, H.continuous⟩⟩
  have : FirstCountableTopology (A ⊕ I × I) := DispersionCompact.firstCountable_sum
  obtain ⟨K, t, hk, h₂, hd, g, j, hj, hg⟩ := ht.factor F
  let i : C(A, K) := ⟨fun z ↦ g (.inl z), g.continuous.comp continuous_inl⟩
  have hi (z : A) : j (i z) = e z := DFunLike.congr_fun hg (.inl z)
  have hinj : Injective i := fun s t h ↦ he ((hi s).symm.trans ((congrArg j h).trans (hi t)))
  obtain ⟨r, hri⟩ := hr i hinj
  let G : C(I × I, K) := ⟨fun z ↦ g (.inr z), g.continuous.comp continuous_inr⟩
  have hG (z : I × I) : j (G z) = H z := DFunLike.congr_fun hg (.inr z)
  have leg (z : I × I) (w : A) (hz : H z = e w) : r (G z) = r (i w) :=
    congrArg r (hj ((hG z).trans (hz.trans (hi w).symm)))
  let b : ContinuousMap.HomotopyEquiv A A := ⟨r.comp i, ContinuousMap.id A, hri, hri⟩
  let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv b
  apply CategoryTheory.End.ext
  apply E.functor.map_injective
  change ⟦p.map (r.comp i).continuous⟧ = ⟦q.map (r.comp i).continuous⟧
  apply Path.Homotopic.Quotient.eq.mpr
  exact ⟨{ toFun := r.comp G
           continuous_toFun := (r.comp G).continuous
           map_zero_left := fun t ↦ leg _ _ (H.apply_zero t)
           map_one_left := fun t ↦ leg _ _ (H.apply_one t)
           prop' := fun t s hs ↦ leg _ _ (H.prop' t s hs) }⟩

end TopologyByExample.GraphRecognition
