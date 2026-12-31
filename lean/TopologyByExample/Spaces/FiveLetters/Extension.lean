/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FlatBundle.Cover
public import Mathlib.GroupTheory.SemidirectProduct

/-!
# The split covering group of a flat bundle

Suppose the action on the fibre lifts to a regular covering of the
fibre and is compatible with an action on its deck group. The two
covering groups combine to act on the product by a semidirect product.
The orbit projection is a regular covering of the total space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Filter

namespace TopologyByExample.FlatBundle

variable {Γ N U V X F : Type} [Group Γ] [Group N] [MulAction Γ U] [MulAction Γ V]
  [MulAction N V] [MulAction Γ F] {φ : Γ →* MulAut N}
  (h : ∀ (g : Γ) (n : N) (v : V), g • n • v = φ g n • g • v)

/-- The semidirect product acts on the product of the two covers. -/
@[instance_reducible]
def extensionAction : MulAction (N ⋊[φ] Γ) (U × V) where
  smul a x := (a.right • x.1, a.left • a.right • x.2)
  one_smul x := by
    change ((1 : Γ) • x.1, (1 : N) • (1 : Γ) • x.2) = x
    rw [one_smul, one_smul, one_smul]
  mul_smul a b x := by
    change ((a.right * b.right) • x.1, (a.left * φ a.right b.left) •
      (a.right * b.right) • x.2) =
      (a.right • b.right • x.1, a.left • a.right • b.left • b.right • x.2)
    rw [mul_smul, mul_smul, mul_smul, h]

variable [TopologicalSpace U] [TopologicalSpace X] [TopologicalSpace F] [TopologicalSpace V]
  {p : U → X} {q : V → F}

/-- Project the second variable to the fibre and then take the orbit. -/
def projectCover (Γ : Type) [Group Γ] [MulAction Γ U] [MulAction Γ F] (q : V → F) :
    U × V → Total Γ U F := mk Γ ∘ Prod.map id q

omit [MulAction Γ V] in
theorem projectCover_quotient (hq : IsQuotientCoveringMap q N) :
    IsQuotientMap (projectCover Γ (U := U) q) := by
  have he : IsQuotientMap (mk Γ (U := U) (F := F)) := isQuotientMap_quotient_mk'
  refine he.comp ((IsOpenMap.id.prodMap hq.isCoveringMap.isOpenMap).isQuotientMap
    (continuous_id.prodMap hq.continuous) ?_)
  rintro ⟨u, y⟩
  obtain ⟨v, rfl⟩ := hq.surjective y
  exact ⟨(u, v), rfl⟩

omit [TopologicalSpace U] in
theorem projectCover_eq (hq : IsQuotientCoveringMap q N)
    (he : ∀ (g : Γ) v, q (g • v) = g • q v) (x y : U × V) :
    projectCover Γ q x = projectCover Γ q y ↔
      ∃ a : N ⋊[φ] Γ, (a.right • y.1, a.left • a.right • y.2) = x := by
  change mk Γ (x.1, q x.2) = mk Γ (y.1, q y.2) ↔ _
  rw [mk_eq]
  constructor
  · rintro ⟨g, hg⟩
    have hv : q x.2 = q (g • y.2) := (congrArg Prod.snd hg).symm.trans (he g _).symm
    obtain ⟨n, hn⟩ := hq.apply_eq_iff_mem_orbit.mp hv
    have hu : g • y.1 = x.1 := congrArg Prod.fst hg
    exact ⟨⟨n, g⟩, Prod.ext hu hn⟩
  rintro ⟨a, rfl⟩
  exact ⟨a.right, Prod.ext rfl ((he a.right _).symm.trans (hq.map_smul a.left).symm)⟩

/-- The regular covering of a flat bundle by the product of the covers. -/
theorem splitExtensionCover [ContinuousConstSMul Γ V] (hp : IsQuotientCoveringMap p Γ)
    (hq : IsQuotientCoveringMap q N) (he : ∀ (g : Γ) v, q (g • v) = g • q v) :
    letI := extensionAction (U := U) h
    IsQuotientCoveringMap (projectCover Γ (U := U) q) (N ⋊[φ] Γ) := by
  let := extensionAction (U := U) h
  exact {
    toIsQuotientMap := projectCover_quotient hq
    continuous_const_smul a := by
      have := hp.toContinuousConstSMul
      have := hq.toContinuousConstSMul
      exact ((continuous_const_smul a.right).comp continuous_fst).prodMk
        ((continuous_const_smul a.left).comp ((continuous_const_smul a.right).comp continuous_snd))
    apply_eq_iff_mem_orbit := projectCover_eq hq he _ _
    disjoint x := by
      obtain ⟨S, hs, hS⟩ := hp.disjoint x.1
      obtain ⟨T, ht, hT⟩ := hq.disjoint x.2
      refine ⟨S ×ˢ T, prod_mem_nhds hs ht, ?_⟩
      rintro a ⟨_, ⟨y, hy, rfl⟩, hu, hv⟩
      have hr : a.right = 1 := hS _ ⟨_, ⟨y.1, hy.1, rfl⟩, hu⟩
      change a.left • a.right • y.2 ∈ T at hv
      rw [hr, one_smul] at hv
      have hl : a.left = 1 := hT _ ⟨_, ⟨y.2, hy.2, rfl⟩, hv⟩
      exact SemidirectProduct.ext hl hr }

end TopologyByExample.FlatBundle
