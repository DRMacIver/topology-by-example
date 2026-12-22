/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LargeCirclePower
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.SparseTwin013

/-!
# The disjoint sum of the positive-dimensional tori

The fundamental group of each component is free abelian of the corresponding
rank, giving infinitely many open orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.RisingTori

/-- The torus of dimension n + 1. -/
abbrev Block (n : ℕ) := Fin (n + 1) → Circle

/-- The sum of all positive-dimensional tori. -/
abbrev Space := Σ n, Block n

/-- The summands are open and connected. -/
theorem openComponents : LocalHomotopy.OpenComponents Space := by
  apply LocalHomotopy.components_iff.mpr
  rintro ⟨n, x⟩
  have he : connectedComponent (⟨n, x⟩ : Space) = range (Sigma.mk (β := Block) n) :=
    Subset.antisymm
      (isPreconnected_connectedComponent.subset_isClopen isClopen_range_sigmaMk
        ⟨_, mem_connectedComponent, mem_range_self x⟩)
      ((isPreconnected_range continuous_sigmaMk).subset_connectedComponent (mem_range_self x))
  rw [he]
  exact isOpen_range_sigmaMk

/-- Each summand is a compact neighbourhood of its points. -/
theorem weaklyLocallyCompact : WeaklyLocallyCompactSpace Space := by
  constructor
  rintro ⟨n, x⟩
  exact ⟨_, isCompact_range (continuous_sigmaMk (i := n)),
    isOpen_range_sigmaMk.mem_nhds (mem_range_self x)⟩

/-- A singleton cannot be open in a positive-dimensional torus. -/
theorem noIsolated : ¬HasIsolatedPoint Space := by
  intro h
  obtain ⟨⟨n, x⟩, hx⟩ := h.exists_isOpen_singleton
  have ho : IsOpen ({x} : Set (Block n)) := by
    have he : Sigma.mk (β := Block) n ⁻¹' {⟨n, x⟩} = {x} := by
      ext y
      exact sigma_mk_injective.eq_iff
    rw [← he]
    exact hx.preimage continuous_sigmaMk
  have hcl : IsClopen ({x} : Set (Block n)) := ⟨isClosed_singleton, ho⟩
  have : Nontrivial (Block n) := LargeCirclePower.nontrivial
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (show y ∈ ({x} : Set (Block n)) by rw [hcl.eq_univ ⟨x, rfl⟩]; trivial)

private theorem group {n : ℕ} (x : Block n) :
    Nonempty (FundamentalGroup (Block n) x ≃* Multiplicative (Fin (n + 1) → ℤ)) := by
  let e : FundamentalGroup (Block n) x ≃* ∀ i, FundamentalGroup Circle (x i) :=
    { toFun := fun g i ↦ FundamentalGroup.map (ContinuousMap.eval i) x g
      invFun := fun g ↦ .of (Path.Homotopic.pi fun i ↦ (g i).toPath)
      left_inv := fun g ↦ by
        ext1
        exact Path.Homotopic.pi_proj g.toPath
      right_inv := fun g ↦ by
        funext i
        ext1
        exact Path.Homotopic.proj_pi i _
      map_mul' := fun g h ↦ funext fun i ↦
        map_mul (FundamentalGroup.map (ContinuousMap.eval i) x) g h }
  let j : (Fin (n + 1) → Multiplicative ℤ) ≃* Multiplicative (Fin (n + 1) → ℤ) :=
    { toFun := fun f ↦ Multiplicative.ofAdd (fun i ↦ (f i).toAdd)
      invFun := fun a i ↦ Multiplicative.ofAdd (a.toAdd i)
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      map_mul' := fun _ _ ↦ rfl }
  exact ⟨(e.trans (MulEquiv.piCongrRight fun i ↦
    (Circle.nonempty_fundamentalGroup_mulEquiv_int (x i)).some)).trans j⟩

private theorem same_rank {n m : ℕ} (e : Block n ≃ₜ Block m) : n = m := by
  obtain ⟨a⟩ := group (1 : Block n)
  obtain ⟨b⟩ := group (e 1)
  let u := (a.symm.trans (fundamentalGroupMulEquivOfHomeomorph e 1)).trans b
  let v : (Fin (n + 1) → ℤ) ≃+ (Fin (m + 1) → ℤ) := u.toAdditive
  simpa using v.toIntLinearEquiv.finrank_eq

private theorem preserves (e : Space ≃ₜ Space) (z : Space) : z.1 = (e z).1 := by
  obtain ⟨i, f, hf, h⟩ :=
    (e.continuous.comp (continuous_sigmaMk (σ := Block) (i := z.1))).exists_lift_sigma
  obtain ⟨j, g, hg, k⟩ :=
    (e.symm.continuous.comp (continuous_sigmaMk (σ := Block) (i := i))).exists_lift_sigma
  have a (x) : e ⟨z.1, x⟩ = ⟨i, f x⟩ := congrFun h x
  have b (y) : e.symm ⟨i, y⟩ = ⟨j, g y⟩ := congrFun k y
  have c (x) : (⟨j, g (f x)⟩ : Space) = ⟨z.1, x⟩ := by
    rw [← b, ← a, e.symm_apply_apply]
  obtain rfl : j = z.1 := congrArg Sigma.fst (c z.2)
  let t : Block z.1 ≃ₜ Block i :=
    { toFun := f
      invFun := g
      left_inv := fun x ↦ sigma_mk_injective (c x)
      right_inv := fun y ↦ sigma_mk_injective (by rw [← a, ← b, e.apply_symm_apply])
      continuous_toFun := hf
      continuous_invFun := hg }
  exact (same_rank t).trans (congrArg Sigma.fst (a z.2)).symm

/-- Distinct dimensions cannot occur in a single orbit. -/
theorem not_finitelyManyOrbits : ¬FinitelyManyOrbitsSpace Space := by
  intro h
  obtain ⟨S, hs, hcover⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  apply infinite_univ (α := ℕ)
  apply (hs.image Sigma.fst).subset
  intro n _
  obtain ⟨z, hz, e, he⟩ := hcover ⟨n, 1⟩
  exact ⟨z, hz, (preserves e z).trans (congrArg Sigma.fst he)⟩

private def onBlocks (g : ∀ n, Block n ≃ₜ Block n) : Space ≃ₜ Space where
  toEquiv := Equiv.sigmaCongrRight fun i ↦ (g i).toEquiv
  continuous_toFun := continuous_sigma fun i ↦ continuous_sigmaMk.comp (g i).continuous
  continuous_invFun := continuous_sigma fun i ↦ continuous_sigmaMk.comp (g i).symm.continuous

/-- A half turn on all coordinates moves every point. -/
theorem not_hfpp : ¬ HomeomorphismFixedPointProperty Space := by
  intro h
  obtain ⟨⟨n, x⟩, he⟩ := h.out (onBlocks fun n ↦ Homeomorph.mulRight (-1 : Block n))
  have hx : x * (-1) = x := sigma_mk_injective he
  have hu : (-1 : Block n) = 1 := mul_left_cancel (hx.trans (mul_one x).symm)
  exact Circle.one_ne_neg_one (congrFun hu.symm 0)

/-- The local motions on the tori extend by the identity. -/
theorem slh : StronglyLocallyHomogeneousSpace Space := by
  refine ⟨?_⟩
  rintro ⟨n, x⟩ W hw hx
  have hs : StronglyLocallyHomogeneousSpace (Block n) := LargeCirclePower.slh
  obtain ⟨V, hv, hxv, hsub, ht⟩ := hs.out x
    (Sigma.mk n ⁻¹' W) (hw.preimage continuous_sigmaMk) hx
  refine ⟨Sigma.mk n '' V, isOpenMap_sigmaMk V hv, mem_image_of_mem _ hxv,
    image_subset_iff.mpr hsub, ?_⟩
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  obtain ⟨e, he, hfix⟩ := ht a ha b hb
  let g : ∀ i, Block i ≃ₜ Block i := Function.update (fun _ ↦ Homeomorph.refl _) n e
  refine ⟨onBlocks g, ?_, ?_⟩
  · change Sigma.mk n (g n a) = _
    simp only [g, Function.update_self, he]
  · rintro ⟨i, y⟩ hy
    change Sigma.mk i (g i y) = _
    by_cases h : i = n
    · subst i
      rw [show g n = e from Function.update_self .., hfix y (fun hu ↦ hy ⟨y, hu, rfl⟩)]
    · rw [show g i = Homeomorph.refl _ from Function.update_of_ne h ..]
      rfl

end TopologyByExample.RisingTori
