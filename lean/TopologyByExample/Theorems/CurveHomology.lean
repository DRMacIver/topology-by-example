/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCircleHomology
public import TopologyByExample.Theorems.MonotoneSmallCircles
public import TopologyByExample.Theorems.FiniteHomologySupport
public import TopologyByExample.Theorems.DendriteFactor
import all TopologyByExample.Theorems.LocalOrderHomology
import TopologyByExample.Theorems.TinyBundle020

/-!
# Singular homology in dimension at most one

Following the factorisation argument of Eda and Kawamura, The singular
homology of the Hawaiian earring, Theorem 2.1, lift a class and its relation
to a finite model. Factor the map from that model through a compact space
locally without circles. Mayer–Vietoris suffices to analyse that space.
Only the compact Hausdorff tests need the dimension bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open TopologicalSpace Function Set CategoryTheory Topology

namespace TopologyByExample.CurveHomology

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every map from a compact first-countable Hausdorff space factors through
a Hausdorff space of dimension at most one. -/
@[expose] def CompactTest (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ {A : Type u} [TopologicalSpace A] [CompactSpace A] [T2Space A] [FirstCountableTopology A]
    (f : C(A, X)), ∃ (B : Type u) (_ : TopologicalSpace B) (_ : T2Space B)
      (_ : DimAtMostOneSpace B) (g : C(A, B)) (i : C(B, X)), i.comp g = f

/-- The finite model maps through a compact Hausdorff space locally without circles. -/
theorem factor (ht : CompactTest X) {A : Type u} [TopologicalSpace A] [CompactSpace A]
    [T2Space A] [SecondCountableTopology A] [LocallyPathConnectedSpace A]
    (hs : LocalHomotopy.SemiSimple A) (f : C(A, X)) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (_ : T2Space Y) (_ : CompactSpace Y)
      (p : C(A, Y)) (q : C(Y, X)), (∀ y : Y, ∃ U ∈ 𝓝 y, NoSimpleClosedCurve U) ∧
        q.comp p = f := by
  obtain ⟨B, t, hB, hd, g, i, hg⟩ := ht f
  obtain ⟨Y, tY, hY, p, q, hp, hc, hl, he⟩ := MonotoneLight.factorization g
  have : CompactSpace Y := hp.compactSpace p.continuous
  have : DimAtMostOneSpace Y := ⟨MonotoneLight.coveringDimLe_of_light q hl hd.out⟩
  have := PolishSpaces.fg_of_compact_semiSimple hs
  exact ⟨Y, tY, hY, inferInstance, p, i.comp q, PolishSpaces.monotone_locally_no_circle p hp hc,
    (congrArg (i.comp ·) he).trans hg⟩

private theorem lift_class (ht : CompactTest X) (j : ℕ) (hj : 0 < j) (k : ℕ)
    (v : SingularHomology ℤ X j) (hv : k • v = 0) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Conclusion Y ∧
      ∃ (q : C(Y, X)) (w : SingularHomology ℤ Y j), singularHomologyMap ℤ q j w = v ∧
        k • w = 0 := by
  obtain ⟨A, t, ha, hT, hc, hp, hs, f, z, hz, hz'⟩ :=
    finite_homology_support j hj (k : ℤ) v (by simpa using hv)
  obtain ⟨Y, tY, hY, hK, p, q, hn, he⟩ := factor ht hs f
  refine ⟨Y, tY, of_local hn, q, singularHomologyMap ℤ p j z, ?_, ?_⟩
  · rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, he, hz]
  · rw [← map_nsmul, show k • z = 0 by simpa using hz', map_zero]

/-- The compact test gives torsion-free integral homology, vanishing above degree one. -/
theorem of_compact_test (ht : CompactTest X) : Conclusion X := by
  constructor
  · constructor
    rintro (_ | j)
    · exact LocalOrderHomology.zero_torsion
    intro v k hk hv
    obtain ⟨Y, t, h, q, w, rfl, hw⟩ := lift_class ht _ (Nat.succ_pos j) k v hv
    rw [h.1.out _ w k hk hw, map_zero]
  intro j
  have hz (v : SingularHomology ℤ X (j + 2)) : v = 0 := by
    obtain ⟨Y, t, h, q, w, rfl, -⟩ := lift_class ht _ (by omega) 0 v (zero_smul ℕ v)
    rw [(h.2 j).elim w 0, map_zero]
  exact ⟨fun a b ↦ (hz a).trans (hz b).symm⟩

variable [WeakHausdorffSpace X] [DimAtMostOneSpace X]

/-- In a weak Hausdorff space the image itself is closed and Hausdorff. -/
theorem weak_test : CompactTest X := by
  intro A _ _ _ _ f
  have : T2Space (range f) := CompactTests.t2_range_of_weakHausdorff f.continuous
  have : DimAtMostOneSpace (range f) := ⟨PolishSpaces.coveringDimLe_of_isClosedEmbedding
    (WeakHausdorffSpace.isClosed_range f.continuous).isClosedEmbedding_subtypeVal
    DimAtMostOneSpace.out⟩
  exact ⟨range f, inferInstance, inferInstance, inferInstance, ⟨_, f.continuous.rangeFactorization⟩,
    ContinuousMap.subtypeVal (range f), rfl⟩

/-- Weak Hausdorff spaces of dimension at most one have torsion-free integral homology. -/
theorem torsionFree : TorsionFreeHomologySpace X :=
  (of_compact_test (X := X) weak_test).1

/-- Integral singular homology vanishes in every degree at least two. -/
theorem higher (n : ℕ) : Subsingleton (SingularHomology ℤ X (n + 2)) :=
  (of_compact_test (X := X) weak_test).2 n

end TopologyByExample.CurveHomology
