/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FlatBundle.Projection
public import TopologyByExample.Theorems.FlatBundle.Product
public import TopologyByExample.Theorems.FlatBundle.Labels

/-!
# Inserting one factor of a permuted power bundle

Given a permutation action of a deck group, the stabilizer of
one letter defines an intermediate cover. Vary just that marked
coordinate in the fibre. This gives a map from the product of
the intermediate cover and a single factor to the total space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FlatBundle

universe u

variable {Γ U X B M ι : Type u} [Group Γ] [TopologicalSpace U] [TopologicalSpace X]
  [TopologicalSpace B] [TopologicalSpace M] [MulAction Γ U] [MulAction Γ (ι → M)]
  [ContinuousConstSMul Γ (ι → M)] {p : U → X} {q : U → B} {K : Subgroup Γ}
  (hp : IsQuotientCoveringMap p Γ) (hq : IsQuotientCoveringMap q K)
  (ρ : Γ →* Equiv.Perm ι) (o : ι) (hK : ∀ g, g ∈ K ↔ ρ g o = o)
  (hρ : ∀ (g : Γ) (x : ι → M) i, (g • x) i = x ((ρ g)⁻¹ i)) (m : M)

/-- The orbit projection as a bundled continuous map. -/
def totalMap (hp : IsQuotientCoveringMap p Γ) : C(U × (ι → M), Total Γ U (ι → M)) :=
  ⟨mk Γ, (cover hp).continuous⟩

/-- Translate the lift of the base point to the marked sheet and read the
corresponding coordinate of the fibre. -/
def read [ContinuousConstSMul Γ U] (t : ι → Γ) (i : ι) :
    C(U × (ι → M), B × M) :=
  ⟨fun z ↦ (q (t i • z.1), z.2 i),
    (hq.continuous.comp ((continuous_const_smul (t i)).comp continuous_fst)).prodMk
      ((continuous_apply i).comp continuous_snd)⟩

omit [ContinuousConstSMul Γ (ι → M)] in
include hp hK hρ in
theorem read_permuted [ContinuousConstSMul Γ U] (t : ι → Γ)
    (ht : ∀ i, (ρ (t i))⁻¹ o = i) (g : Γ) :
    ∃ σ : Equiv.Perm ι, ∀ i (z : U × (ι → M)), read hq t i (g • z) = read hq t (σ i) z := by
  refine ⟨(ρ g)⁻¹, fun i z ↦ Prod.ext ?_ (hρ g z.2 i)⟩
  change q (t i • g • z.1) = q (t ((ρ g)⁻¹ i) • z.1)
  rw [← mul_smul, sameSheet hp hq ρ o hK, map_mul, mul_inv_rev,
    Equiv.Perm.mul_apply, ht, ht]

variable [DecidableEq ι]

/-- Insert the variable in the marked slot and the default point elsewhere. -/
def insertSlot (o : ι) (m : M) : C(U × M, U × (ι → M)) :=
  ⟨fun z ↦ (z.1, fun i ↦ if i = o then z.2 else m),
    continuous_fst.prodMk (continuous_pi fun i ↦ by
      by_cases hi : i = o
      · simp only [ite_eq_left hi]
        exact continuous_snd
      simp only [ite_eq_right hi]
      exact continuous_const)⟩

/-- The chosen intermediate covering times the identity on a single factor. -/
def markedProduct (hq : IsQuotientCoveringMap q K) : C(U × M, B × M) :=
  ⟨Prod.map q id, hq.continuous.prodMap continuous_id⟩

include hK hρ in
theorem exists_insertion : ∃ j : C(B × M, Total Γ U (ι → M)),
    j.comp (markedProduct hq) = (totalMap hp).comp (insertSlot o m) := by
  let := firstAction M K U
  have hc : IsQuotientCoveringMap (markedProduct (M := M) hq) K := productCover M hq
  let f := (totalMap hp).comp (insertSlot (U := U) o m)
  have hf (g : K) (x : U × M) : f (g • x) = f x := by
    refine mk_eq.mpr ⟨g.val, Prod.ext rfl (funext fun i ↦ ?_)⟩
    change (g.val • (fun k ↦ if k = o then x.2 else m)) i = if i = o then x.2 else m
    simp only [hρ, Equiv.Perm.inv_eq_iff_eq, (hK _).mp g.property]
  exact ⟨descend hc f hf, ContinuousMap.ext fun z ↦ descend_apply hc f hf z⟩

end TopologyByExample.FlatBundle
