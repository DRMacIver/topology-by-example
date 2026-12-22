/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.ArtinianModelHomology
import TopologyByExample.Theorems.SparseTwin013
import TopologyByExample.Theorems.WeakSphere

/-!
# Detecting homotopy groups with compact tests

A retract which preserves free homotopy classes on compact Hausdorff domains
induces bijections on all positive homotopy groups. A sphere test is enough
to detect the kernel, by transport along the path followed by the basepoint.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open scoped OnePoint unitInterval

namespace TopologyByExample.ArtinianSpace

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private theorem along (g : C(X, X))
    (h : ∀ {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K] (f : C(K, X)),
      f.Homotopic (g.comp f)) (n : ℕ) {x : X} (p : GenLoop (Fin (n + 1)) X x) :
    ∃ c : Path x (g x), FreelyHomotopicAlong c p (genLoopMap g x p) := by
  let N := Fin (n + 1)
  let q := CubeBoundary.cubicalSphere N
  have hq := IsQuotientMap.of_surjective_continuous
    (CubeBoundary.cubicalSphere_surjective N) q.continuous
  have hf : Function.FactorsThrough p.val q := by
    intro a b hab
    obtain rfl | ⟨ha, hb⟩ := CubeBoundary.eq_or_boundary_of_cubicalSphere_eq N hab
    · rfl
    exact (p.property _ ha).trans (p.property _ hb).symm
  let f := hq.lift p.val hf
  have he : f.comp q = p.val := hq.lift_comp p.val hf
  have hx : f ∞ = x := by
    let a : N → I := fun _ ↦ 0
    have ha : a ∈ Cube.boundary N := ⟨0, Or.inl rfl⟩
    rw [← CubeBoundary.cubicalSphere_boundary _ ha]
    exact (DFunLike.congr_fun he a).trans (p.property a ha)
  obtain ⟨H⟩ := h f
  let c : Path x (g x) := ⟨⟨fun t ↦ H (t, ∞), H.continuous.comp
    (continuous_id.prodMk continuous_const)⟩, (H.apply_zero _).trans hx,
    (H.apply_one _).trans (congrArg g hx)⟩
  refine ⟨c, ⟨⟨fun z ↦ H (z.1, q z.2), H.continuous.comp
    (continuous_fst.prodMk (q.continuous.comp continuous_snd))⟩, fun a ↦ ?_, fun a ↦ ?_⟩, ?_⟩
  · exact (H.apply_zero _).trans (DFunLike.congr_fun he a)
  · exact (H.apply_one _).trans (congrArg g (DFunLike.congr_fun he a))
  intro t a ha
  change H (t, CubeBoundary.cubicalSphere N a) = H (t, ∞)
  rw [CubeBoundary.cubicalSphere_boundary _ ha]

private theorem test_injective (r : C(X, Y)) (i : C(Y, X))
    (h : ∀ {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K] (f : C(K, X)),
      f.Homotopic ((i.comp r).comp f)) (x : X) (n : ℕ) :
    Function.Injective (homotopyGroupMapHom (N := Fin (n + 1)) r x) := by
  refine (injective_iff_map_eq_one _).mpr ?_
  intro a
  induction a using Quotient.inductionOn with
  | h p =>
    intro hp
    obtain ⟨c, hc⟩ := along _ h n p
    apply (homotopyGroupTransport (N := Fin (n + 1)) c).injective
    rw [map_one, homotopyGroupTransport_mk]
    refine (Quotient.sound hc.homotopic_genLoopTransport.symm).trans ?_
    have he := congrArg (homotopyGroupMapHom (N := Fin (n + 1)) i (r x)) hp
    rw [map_one] at he
    exact he

private theorem transport (r : C(X, Y)) {x y : X} (c : Path x y) {n : ℕ}
    (a : HomotopyGroup.Pi (n + 1) X x) :
    homotopyGroupMapHom r y (homotopyGroupTransport c a) =
      homotopyGroupTransport (c.map r.continuous) (homotopyGroupMapHom r x a) := by
  induction a using Quotient.inductionOn with
  | h p =>
    refine congrArg (fun q ↦ (⟦q⟧ : HomotopyGroup.Pi (n + 1) Y (r y))) ?_
    exact GenLoop.ext (genLoopMap r y (genLoopTransport c p))
      (genLoopTransport (c.map r.continuous) (genLoopMap r x p)) fun t ↦ by
        rw [genLoopMap_apply, genLoopTransport_apply, genLoopTransport_apply]
        split_ifs <;> rfl

private theorem section_surjective (r : C(X, Y)) (i : C(Y, X)) (hr : ∀ y, r (i y) = y)
    (y : Y) (n : ℕ) :
    Function.Surjective (homotopyGroupMapHom (N := Fin (n + 1)) r (i y)) := by
  intro a
  induction a using Quotient.inductionOn with
  | h p =>
    let q : GenLoop (Fin (n + 1)) X (i y) := ⟨i.comp p.val, fun t ht ↦
      congrArg i ((p.property t ht).trans (hr y))⟩
    refine ⟨⟦q⟧, ?_⟩
    exact congrArg (fun q ↦ (⟦q⟧ : HomotopyGroup.Pi (n + 1) Y (r (i y))))
      (GenLoop.ext (genLoopMap r (i y) q) p fun t ↦ hr (p t))

/-- A retraction which preserves the free homotopy classes of all compact
Hausdorff tests induces isomorphisms on the positive homotopy groups. -/
theorem test_bijective (r : C(X, Y)) (i : C(Y, X)) (hr : ∀ y, r (i y) = y)
    (h : ∀ {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K] (f : C(K, X)),
      f.Homotopic ((i.comp r).comp f)) (x : X) (n : ℕ) :
    Function.Bijective (homotopyGroupMapHom (N := Fin (n + 1)) r x) := by
  refine ⟨test_injective r i h x n, fun b ↦ ?_⟩
  obtain ⟨H⟩ := h (ContinuousMap.const Unit x)
  let c : Path x (i (r x)) :=
    ⟨⟨fun t ↦ H (t, ()), H.continuous.comp (continuous_id.prodMk continuous_const)⟩,
      H.apply_zero (), H.apply_one ()⟩
  obtain ⟨a, ha⟩ := section_surjective r i hr (r x) n
    (homotopyGroupTransport (c.map r.continuous) b)
  refine ⟨(homotopyGroupTransport c).symm a, ?_⟩
  apply (homotopyGroupTransport (N := Fin (n + 1)) (c.map r.continuous)).injective
  rw [← transport, MulEquiv.apply_symm_apply, ha]

/-- An Artinian space retracts onto a finite T₀ subspace, preserving path components,
all homotopy groups and singular homology over every commutative ring. -/
theorem finite_weak_retract [ArtinianSpace X] :
    ∃ S : Set X, S.Finite ∧ T0Space S ∧ ∃ r : C(X, S), (∀ y : S, r y.val = y) ∧
      (∀ x, Joined x (r x).val) ∧
      (∀ x n, Function.Bijective (homotopyGroupMapHom (N := Fin (n + 1)) r x)) ∧
      ∀ (R : Type) [CommRing R] (n : ℕ), CategoryTheory.IsIso (singularHomologyMap R r n) := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  obtain ⟨S, hs, ht, r, hr, hu, h⟩ := finite_test_retract.{u,0} (X := X)
  have : Finite S := hs
  refine ⟨S, hs, ht, r, hr, fun x ↦ ?_, test_bijective r (ContinuousMap.subtypeVal S) hr h,
    fun R _ ↦ iso_of_principal R r (fun y ↦ ⟨y.val, hr y⟩) hu⟩
  obtain ⟨H⟩ := h (ContinuousMap.const Unit x)
  exact ⟨⟨⟨fun t ↦ H (t, ()), H.continuous.comp (continuous_id.prodMk continuous_const)⟩,
    H.apply_zero (), H.apply_one ()⟩⟩

end TopologyByExample.ArtinianSpace
