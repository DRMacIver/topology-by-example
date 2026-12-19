/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin014
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Subpath
import Mathlib.Tactic.TypeStar

/-!
# Injective paths and fixed points in products

An injective path in the second factor can be traversed in both directions.
Taking the last visit of a first-coordinate path to the closure of its start
separates the two legs. A second product criterion gives fixed points when
every continuous map from the first factor to the second is constant.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ProductPaths

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private noncomputable def step {x z : X} (h : x ⤳ z) : Path x z where
  toFun := Set.piecewise {1} (fun _ ↦ z) (fun _ ↦ x)
  continuous_toFun := isClosed_singleton.continuous_piecewise_of_specializes
    continuous_const continuous_const fun _ ↦ h
  source' := by simp [Set.piecewise]
  target' := by simp [Set.piecewise]

private theorem last_visit {x y : X} (hxy : x ≠ y) (γ : Path x y) :
    ∃ z, x ⤳ z ∧ ∃ q : Path z y, ∀ t, t ≠ 0 → q t ≠ x := by
  let S := γ ⁻¹' closure ({x} : Set X)
  have hc : IsClosed S := isClosed_closure.preimage γ.continuous
  have h0 : (0 : I) ∈ S := by
    change γ 0 ∈ closure ({x} : Set X)
    rw [γ.source]
    exact subset_closure (mem_singleton _)
  obtain ⟨u, hu, hmax⟩ := hc.isCompact.exists_isGreatest ⟨0, h0⟩
  refine ⟨γ u, specializes_iff_mem_closure.mpr hu, (γ.subpath u 1).cast rfl γ.target.symm, ?_⟩
  intro t ht he
  change γ (Icc.convexComb u 1 t) = x at he
  by_cases h : u = 1
  · subst u
    have h1 : Icc.convexComb (1 : I) 1 t = 1 := by
      apply Subtype.ext
      simp
    rw [h1, γ.target] at he
    exact hxy he.symm
  have hle : Icc.convexComb u 1 t ≤ u :=
    hmax (show γ (Icc.convexComb u 1 t) ∈ closure ({x} : Set X) by
      rw [he]; exact subset_closure (mem_singleton _))
  have ht' : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 fun h ↦ ht (Subtype.ext h.symm)
  have hu' : (u : ℝ) < 1 := lt_of_le_of_ne u.property.2 fun he ↦ h (Subtype.ext he)
  change (1 - (t : ℝ)) * u + (t : ℝ) * 1 ≤ u at hle
  linarith [mul_pos ht' (sub_pos.mpr hu')]

/-- One nontrivial injectively path connected factor suffices for a product of
path connected spaces to be injectively path connected. -/
theorem injective [PathPreconnectedSpace X] [InjectivelyPathConnectedSpace Y] [Nontrivial Y] :
    InjectivelyPathConnectedSpace (X × Y) := by
  refine ⟨fun ⟨x, i⟩ ⟨y, j⟩ hxy ↦ ?_⟩
  obtain ⟨γ⟩ := PathPreconnectedSpace.joined x y
  by_cases hij : i = j
  · subst j
    obtain ⟨z, hx, q, hq⟩ := last_visit (fun h ↦ hxy (Prod.ext h rfl)) γ
    obtain ⟨w, hw⟩ := exists_ne i
    obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path i w hw.symm
    let a := (step hx).prod p
    let b := q.prod p.symm
    have ha : Function.Injective a := fun _ _ h ↦ hp (congrArg Prod.snd h)
    have hb : Function.Injective b := fun _ _ h ↦
      (hp.comp unitInterval.symm_bijective.injective) (congrArg Prod.snd h)
    refine ⟨a.trans b, injective_trans ha hb ?_⟩
    intro s t h
    by_cases hs : s = 1
    · exact hs.symm ▸ a.target
    by_cases ht : t = 0
    · exact h.trans (ht.symm ▸ b.source)
    have he : (step hx) s = q t := congrArg Prod.fst h
    exact (hq t ht (by simpa [step, Set.piecewise, hs] using he.symm)).elim
  · obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path i j hij
    exact ⟨γ.prod p, fun _ _ h ↦ hp (congrArg Prod.snd h)⟩

/-- The product criterion with nontriviality supplied by a nonconstant path. -/
theorem right [PathPreconnectedSpace X] [InjectivelyPathConnectedSpace Y]
    (hY : ¬ TotallyPathDisconnectedSpace Y) : InjectivelyPathConnectedSpace (X × Y) := by
  rcases subsingleton_or_nontrivial Y with h | h
  · exact (hY inferInstance).elim
  · exact injective

/-- The same product criterion with the factors exchanged. -/
theorem left [PathPreconnectedSpace Y] [InjectivelyPathConnectedSpace X]
    (hX : ¬ TotallyPathDisconnectedSpace X) : InjectivelyPathConnectedSpace (X × Y) :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.prodComm X Y)).mpr (right hX)

/-- Strong connectedness of one factor and functional Hausdorff separation of
the other preserve the fixed-point property in their product. -/
theorem fixed [FixedPointProperty X] [FixedPointProperty Y] [StronglyConnectedSpace X]
    [FunctionallyHausdorffSpace Y] : FixedPointProperty (X × Y) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, -⟩ := FixedPointProperty.out (id : X → X) continuous_id
  have hg (a : X) : Continuous fun b ↦ (f (a, b)).2 :=
    (hf.comp (continuous_const.prodMk continuous_id)).snd
  obtain ⟨b, hb⟩ := FixedPointProperty.out _ (hg x)
  have hh : Continuous fun a ↦ (f (a, b)).1 :=
    (hf.comp (continuous_id.prodMk continuous_const)).fst
  obtain ⟨a, ha⟩ := FixedPointProperty.out _ hh
  refine ⟨(a, b), Prod.ext ha (Eq.trans ?_ hb)⟩
  by_contra hn
  obtain ⟨u, hu⟩ := (functionallyHausdorffSpace_iff_real.mp
    (inferInstance : FunctionallyHausdorffSpace Y)) _ _ hn
  let v : C(X, ℝ) := ⟨fun t ↦ u (f (t, b)).2,
    u.continuous.comp (hf.comp (continuous_id.prodMk continuous_const)).snd⟩
  exact hu (StronglyConnectedSpace.apply_eq_apply v a x)

/-- The fixed-point criterion with the factors exchanged. -/
theorem fixed_swap [FixedPointProperty X] [FixedPointProperty Y] [StronglyConnectedSpace Y]
    [FunctionallyHausdorffSpace X] : FixedPointProperty (X × Y) :=
  (Homeomorph.fixedPointProperty_iff (Homeomorph.prodComm X Y)).mpr fixed

end TopologyByExample.ProductPaths
