/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveHomologyTransfer
public import TopologyByExample.Theorems.DispersionHomotopyTests
public import TopologyByExample.Spaces.Circle
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.PeanoRecognitionPinch
import TopologyByExample.Theorems.TinyBundle020

/-!
# Compact tests for the path components of curves

In each of the two classes considered here, a compact first-countable Hausdorff
test factors through a compact Hausdorff space of dimension at most one injecting
continuously into the target. A nontrivial loop then contains an injective circle
image, since otherwise its lift would contract in its own image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.CurveRank

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The two hypotheses under which we study circle images. -/
@[expose] def Test (X : Type*) [TopologicalSpace X] : Prop :=
  (WeakHausdorffSpace X ∧ DimAtMostOneSpace X) ∨
    (UniqueSequentialLimitsSpace X ∧ HasCountableDispersionSet X)

/-- Weak Hausdorff spaces of dimension at most one admit the compact tests. -/
theorem of_weak [WeakHausdorffSpace X] [DimAtMostOneSpace X] : Test X :=
  .inl ⟨inferInstance, inferInstance⟩

/-- Unique sequential limits and countable dispersion suffice for the compact tests. -/
theorem of_dispersion [UniqueSequentialLimitsSpace X] [HasCountableDispersionSet X] : Test X :=
  .inr ⟨inferInstance, inferInstance⟩

/-- Factor a map through a compact Hausdorff space of dimension at most one
which maps continuously and injectively to the target. -/
theorem Test.factor (ht : Test X) {A : Type} [TopologicalSpace A] [CompactSpace A]
    [T2Space A] [FirstCountableTopology A] (f : C(A, X)) :
    ∃ (K : Type u) (_ : TopologicalSpace K) (_ : CompactSpace K) (_ : T2Space K)
      (_ : DimAtMostOneSpace K) (g : C(A, K)) (i : C(K, X)), Injective i ∧ i.comp g = f := by
  rcases ht with ⟨hw, hd⟩ | ⟨hu, hc⟩
  · have : T2Space (range f) := CompactTests.t2_range_of_weakHausdorff f.continuous
    have : CompactSpace (range f) := isCompact_iff_compactSpace.mp (isCompact_range f.continuous)
    have : DimAtMostOneSpace (range f) := ⟨PolishSpaces.coveringDimLe_of_isClosedEmbedding
      (WeakHausdorffSpace.isClosed_range f.continuous).isClosedEmbedding_subtypeVal hd.out⟩
    exact ⟨range f, inferInstance, inferInstance, inferInstance, inferInstance,
      ⟨_, f.continuous.rangeFactorization⟩, ContinuousMap.subtypeVal _, Subtype.val_injective, rfl⟩
  let e : ULift.{u} A ≃ₜ A := Homeomorph.ulift
  have : FirstCountableTopology (ULift.{u} A) := e.isEmbedding.firstCountableTopology
  obtain ⟨K, t, hk, h₂, hd, g, i, hi, he⟩ := DispersionCompact.factor (f.comp e.toContinuousMap)
  exact ⟨K, t, hk, h₂, hd, g.comp e.symm.toContinuousMap, i, hi,
    ContinuousMap.ext fun a ↦ DFunLike.congr_fun he (e.symm a)⟩

/-- A loop whose range contains no injective circle image contracts. -/
theorem Test.contract_loop (ht : Test X) {x : X} (p : Path x x)
    (h : ∀ e : C(Circle, X), range e ⊆ range p → ¬Injective e) :
    p.Homotopic (Path.refl x) := by
  obtain ⟨K, t, hk, h₂, hd, g, i, hi, he⟩ := ht.factor p.toContinuousMap
  have hn : NoSimpleClosedCurve (range g) := by
    intro e hf
    refine h (i.comp ((ContinuousMap.subtypeVal (range g)).comp e)) ?_
      (hi.comp (Subtype.val_injective.comp hf))
    rintro _ ⟨z, rfl⟩
    obtain ⟨a, ha⟩ := (e z).property
    exact ⟨a, (DFunLike.congr_fun he a).symm.trans (congrArg i ha)⟩
  have hg (a : I) : i (g a) = p a := DFunLike.congr_fun he a
  let y : range g := ⟨g 0, mem_range_self _⟩
  let q : Path y y :=
    ⟨⟨_, g.continuous.rangeFactorization⟩, rfl, Subtype.ext (hi
      ((hg 1).trans (p.target.trans (p.source.symm.trans (hg 0).symm))))⟩
  have hq := (hn.subsingleton_fundamentalGroup y).elim (.of ⟦q⟧) 1
  exact LocalHomotopy.loop_map q p (i.comp (ContinuousMap.subtypeVal (range g)))
    (p.source.symm.trans (hg 0).symm)
    (Quotient.exact (congrArg CategoryTheory.End.asHom hq)) (fun a ↦ (hg a).symm)

/-- Every path component with nontrivial fundamental group contains an injective
circle image. -/
theorem exists_circle (ht : Test X) (x : X) (hx : ¬Subsingleton (FundamentalGroup X x)) :
    ∃ e : C(Circle, X), Injective e ∧ Joined x (e 1) := by
  by_contra hn
  apply hx
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, unitInterval.zero_mem⟩)
  have h1 (a : FundamentalGroup X x) : a = 1 := by
    obtain ⟨p, hp⟩ := Path.Homotopic.Quotient.mk_surjective a.toPath
    apply CategoryTheory.End.ext
    refine hp.symm.trans (Path.Homotopic.Quotient.eq.mpr (ht.contract_loop p ?_))
    intro e hs he
    exact hn ⟨e, he, ((isPathConnected_range p.continuous).joinedIn _ ⟨0, p.source⟩ _
      (hs (mem_range_self 1))).joined⟩
  exact ⟨fun a b ↦ (h1 a).trans (h1 b).symm⟩

/-- In a Hausdorff space, one injective circle image cannot properly contain another. -/
theorem eq_of_subset [T2Space X] (e f : C(Circle, X)) (he : Injective e) (hf : Injective f)
    (hs : range e ⊆ range f) : range e = range f := by
  choose g hg using fun z ↦ hs (mem_range_self z)
  have hc : Continuous g := (f.continuous.isClosedEmbedding hf).isInducing.continuous_iff.mpr
    ((show f ∘ g = e from funext hg).symm ▸ e.continuous)
  have hi : Injective g := fun _ _ h ↦ he ((hg _).symm.trans ((congrArg f h).trans (hg _)))
  refine Subset.antisymm hs ?_
  rintro _ ⟨z, rfl⟩
  by_contra hn
  obtain ⟨r, hr⟩ := PolishSpaces.extend_argument (isCompact_range hc).isClosed (p := z) (by
    rintro ⟨a, rfl⟩
    exact hn ⟨a, (hg a).symm⟩)
  apply Circle.not_injective_of_continuous (r ∘ g) (r.continuous.comp hc)
  intro a b h
  exact hi ((hr _ (mem_range_self a)).symm.trans
    ((congrArg Circle.exp h).trans (hr _ (mem_range_self b))))

end TopologyByExample.CurveRank
