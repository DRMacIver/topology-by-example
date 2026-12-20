/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveHomologyTransfer
public import TopologyByExample.Theorems.WeakSphere
import all TopologyByExample.Theorems.WeakSphere
import all TopologyByExample.Theorems.LocalOrderHomology
import Mathlib.Topology.Compactification.OnePoint.Sphere

/-!
# Factorisation up to homotopy on compact locally connected domains

Test a class of spaces by asking for factorisations up to free homotopy from compact
metrizable locally connected domains. This operation is idempotent and respects
homotopy domination. It preserves the vanishing of individual homotopy groups and
the absence of any specified torsion in positive-degree integral homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric CategoryTheory Topology TopologicalSpace
open scoped OnePoint unitInterval

namespace TopologyByExample.CurveTests

universe u

/-- Every map from a compact locally connected metrizable space factors up to
free homotopy through a space satisfying the indicated property. -/
@[expose] def Factors (P : ∀ Y : Type u, TopologicalSpace Y → Prop) (X : Type u)
    [TopologicalSpace X] : Prop :=
  ∀ {A : Type u} [TopologicalSpace A] [CompactSpace A] [T2Space A]
    [SecondCountableTopology A] [LocallyConnectedSpace A] (f : C(A, X)),
    ∃ (Y : Type u) (t : TopologicalSpace Y), P Y t ∧
      ∃ (g : C(A, Y)) (i : C(Y, X)), f.Homotopic (i.comp g)

/-- Hausdorff spaces of covering dimension at most one. -/
@[expose] def Curve (Y : Type u) (_ : TopologicalSpace Y) : Prop :=
  T2Space Y ∧ DimAtMostOneSpace Y

variable {P Q : ∀ Y : Type u, TopologicalSpace Y → Prop}
  {X : Type u} [t : TopologicalSpace X]

/-- An actual intermediate space is sufficient as its own model. -/
theorem factors_self (h : P X t) : Factors P X :=
  fun f ↦ ⟨X, t, h, f, ContinuousMap.id X, .refl _⟩

/-- Intermediate spaces may be replaced by further models depending on the map. -/
theorem Factors.trans (h : Factors P X)
    (k : ∀ Y : Type u, ∀ s : TopologicalSpace Y, P Y s → Factors Q Y) : Factors Q X := by
  intro A _ _ _ _ _ f
  obtain ⟨Y, s, hy, g, i, hf⟩ := h f
  obtain ⟨Z, r, hz, a, b, hg⟩ := k Y s hy g
  exact ⟨Z, r, hz, a, i.comp b, hf.trans ((ContinuousMap.Homotopic.refl i).comp hg)⟩

/-- Iterating the compact test does not change it. -/
theorem factors_factors_iff :
    Factors (fun Y _ ↦ Factors P Y) X ↔ Factors P X :=
  ⟨fun h ↦ h.trans fun _ _ k ↦ k, fun h ↦ factors_self (P := fun Y _ ↦ Factors P Y) @h⟩

/-- Spaces homotopy dominated by spaces passing the test also pass it. -/
theorem Factors.of_dominated {Y : Type u} [TopologicalSpace Y] (h : Factors P Y)
    (a : C(X, Y)) (b : C(Y, X)) (he : (b.comp a).Homotopic (ContinuousMap.id X)) :
    Factors P X := by
  intro A _ _ _ _ _ f
  obtain ⟨Z, r, hz, g, i, hf⟩ := h (a.comp f)
  exact ⟨Z, r, hz, g, b.comp i,
    (he.symm.comp (.refl f)).trans ((ContinuousMap.Homotopic.refl b).comp hf)⟩

/-- Apply the same test to a small space, for instance a Euclidean sphere. -/
theorem Factors.small (h : Factors P X) {A : Type} [TopologicalSpace A] [CompactSpace A]
    [T2Space A] [SecondCountableTopology A] [LocallyConnectedSpace A] (f : C(A, X)) :
    ∃ (Y : Type u) (s : TopologicalSpace Y), P Y s ∧
      ∃ (g : C(A, Y)) (i : C(Y, X)), f.Homotopic (i.comp g) := by
  let e : ULift.{u} A ≃ₜ A := Homeomorph.ulift
  have : SecondCountableTopology (ULift.{u} A) := e.secondCountableTopology
  have : LocallyConnectedSpace (ULift.{u} A) := e.locallyConnectedSpace
  obtain ⟨Y, s, hy, g, i, hf⟩ := h (f.comp e.toContinuousMap)
  exact ⟨Y, s, hy, g.comp e.symm.toContinuousMap, i, hf.comp (.refl e.symm.toContinuousMap)⟩

/-- Vanishing at all basepoints in any one positive homotopy degree passes the test. -/
theorem Factors.homotopy (h : Factors P X) (n : ℕ)
    (k : ∀ Y : Type u, ∀ s : TopologicalSpace Y, P Y s →
      ∀ y : Y, Subsingleton (HomotopyGroup.Pi (n + 1) Y y)) (x : X) :
    Subsingleton (HomotopyGroup.Pi (n + 1) X x) := by
  let N := Fin (n + 1)
  let e : OnePoint (N → ℝ) ≃ₜ EuclSphere (n + 1) := onePointEquivSphereOfFinrankEq (by simp [N])
  let q := CubeBoundary.cubicalSphere N
  have hq := IsQuotientMap.of_surjective_continuous
    (CubeBoundary.cubicalSphere_surjective N) q.continuous
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : LocallyConnectedSpace (EuclSphere (n + 1)) :=
    (e.isQuotientMap.comp hq).isCoinducing.locallyConnectedSpace
  have trivial (p : GenLoop N X x) : GenLoop.Homotopic p GenLoop.const := by
    have fac : Function.FactorsThrough p.val q := by
      intro a b hab
      obtain rfl | ⟨ha, hb⟩ := CubeBoundary.eq_or_boundary_of_cubicalSphere_eq N hab
      · rfl
      exact (p.property _ ha).trans (p.property _ hb).symm
    let f := (hq.lift p.val fac).comp e.symm.toContinuousMap
    obtain ⟨Y, s, hy, g, i, hf⟩ := h.small f
    have hg := CubeBoundary.nullhomotopic_of_subsingleton (g.comp e.toContinuousMap) (k Y s hy _)
    have hn : f.Nullhomotopic := by
      have he : (g.comp e.toContinuousMap).comp e.symm.toContinuousMap = g :=
        ContinuousMap.ext fun y ↦ congrArg g (e.apply_symm_apply y)
      have hc := hg.comp (.refl e.symm.toContinuousMap)
      rw [he, ContinuousMap.const_comp] at hc
      exact (show (i.comp g).Nullhomotopic from
        (show g.Nullhomotopic from ⟨_, hc⟩).comp_right i).imp fun _ h ↦ hf.trans h
    obtain ⟨y, hy⟩ := hn
    obtain ⟨F, hF⟩ := SphereExtension.exists_extension_of_nullhomotopic ⟨e ∞⟩ f y hy
    let v := SphereExtension.inclusion.comp (e.toContinuousMap.comp q)
    let w := SphereExtension.inclusion (e ∞)
    have hw : ∀ a ∈ Cube.boundary N, v a = w := by
      intro a ha
      change SphereExtension.inclusion (e (q a)) = w
      rw [CubeBoundary.cubicalSphere_boundary _ ha]
    have he : F.comp v = p.val := by
      ext a
      change (F.comp SphereExtension.inclusion) (e (q a)) = p.val a
      rw [hF]
      change (hq.lift p.val fac) (e.symm (e (q a))) = p.val a
      rw [e.symm_apply_apply]
      exact DFunLike.congr_fun (hq.lift_comp p.val fac) a
    have hew : F w = x := by
      let a : N → I := fun _ ↦ 0
      have ha : a ∈ Cube.boundary N := ⟨0, Or.inl rfl⟩
      rw [← hw a ha]
      exact (DFunLike.congr_fun he a).trans (p.property a ha)
    have hs := (LocalHomotopy.segment_to_point v w hw).comp_continuousMap F
    rw [he, ContinuousMap.comp_const, hew] at hs
    exact hs
  exact ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦
    Quotient.sound ((trivial p).trans (trivial q).symm)⟩

/-- For a positive integral homology degree, any specified relation on one class
can be realised in an intermediate space. Zero as multiplier allows every class. -/
theorem Factors.lift (h : Factors P X) (j : ℕ) (hj : 0 < j) (m : ℤ)
    (v : SingularHomology ℤ X j) (hv : m • v = 0) :
    ∃ (Y : Type u) (s : TopologicalSpace Y), P Y s ∧
      ∃ (i : C(Y, X)) (w : SingularHomology ℤ Y j),
        singularHomologyMap ℤ i j w = v ∧ m • w = 0 := by
  obtain ⟨A, u, ha, ht, hc, hp, _, f, z, hz, hz'⟩ := finite_homology_support j hj m v hv
  obtain ⟨Y, s, hy, g, i, hf⟩ := h f
  refine ⟨Y, s, hy, i, singularHomologyMap ℤ g j z, ?_, ?_⟩
  · rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp,
      ← singularHomologyMap_congr_homotopic ℤ hf, hz]
  · rw [← map_zsmul, hz', map_zero]

/-- The absence of homology classes killed by a specified multiplier passes the test. -/
theorem Factors.homology_relation (h : Factors P X) (j : ℕ) (hj : 0 < j) (m : ℤ)
    (k : ∀ Y : Type u, ∀ s : TopologicalSpace Y, P Y s →
      ∀ w : SingularHomology ℤ Y j, m • w = 0 → w = 0)
    (v : SingularHomology ℤ X j) (hv : m • v = 0) : v = 0 := by
  obtain ⟨Y, s, hy, i, w, rfl, hw⟩ := h.lift j hj m v hv
  rw [k Y s hy w hw, map_zero]

/-- Both integral homology conclusions pass through models of a compact test. -/
theorem Factors.homology (h : Factors P X)
    (k : ∀ Y : Type u, ∀ s : TopologicalSpace Y, P Y s → CurveHomology.Conclusion Y) :
    CurveHomology.Conclusion X := by
  constructor
  · constructor
    rintro (_ | j)
    · exact LocalOrderHomology.zero_torsion
    intro v m hm hv
    refine h.homology_relation _ (Nat.succ_pos j) (m : ℤ) ?_ v (by simpa using hv)
    exact fun Y s hy w hw ↦ (k Y s hy).1.out _ w m hm (by simpa using hw)
  intro j
  have hz (v : SingularHomology ℤ X (j + 2)) : v = 0 := by
    exact h.homology_relation _ (by omega) 0
      (fun Y s hy w _ ↦ ((k Y s hy).2 j).elim w 0) v (zero_smul ℤ v)
  exact ⟨fun a b ↦ (hz a).trans (hz b).symm⟩

/-- Strict compact factorisations through Hausdorff spaces suffice for the test. -/
theorem of_strict (h : CurveHomology.CompactTest X) : Factors Curve X := by
  intro A _ _ _ _ _ f
  obtain ⟨Y, s, hy, hd, g, i, he⟩ := h f
  exact ⟨Y, s, ⟨hy, hd⟩, g, i, he ▸ .refl _⟩

end TopologyByExample.CurveTests
