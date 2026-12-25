/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.NhdsSet
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Compact spaces as coset spaces of their homeomorphism groups

Let `X` be a compact Hausdorff space. With the compact-open topology the group of all
homeomorphisms of `X` is a Hausdorff topological group. Suppose that `X` is homogeneous and that
for some point `x₀` and each neighbourhood `N` of the identity the points `h x₀`, `h ∈ N`, form a
neighbourhood of `x₀`. Then `X` is the coset space of this group by the stabilizer of `x₀`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.HomeoCosets

variable {X : Type} [TopologicalSpace X]

/-- A homeomorphism as a continuous map. -/
private def toC (h : X ≃ₜ X) : C(X, X) := ⟨h, h.continuous⟩

/-- A homeomorphism whose graph is close to the diagonal is close to the identity. -/
private theorem exists_nhds_diagonal [T2Space X] {N : Set (X ≃ₜ X)}
    (hN : N ∈ (𝓝 (toC (1 : X ≃ₜ X))).comap toC) :
    ∃ E : Set (X × X), IsOpen E ∧ (∀ x, (x, x) ∈ E) ∧
      ∀ h : X ≃ₜ X, (∀ x, (x, h x) ∈ E) → h ∈ N := by
  let F : Filter C(X, X) :=
    { sets := {N | ∃ E : Set (X × X), IsOpen E ∧ (∀ x, (x, x) ∈ E) ∧
        ∀ h : C(X, X), (∀ x, (x, h x) ∈ E) → h ∈ N}
      univ_sets := ⟨univ, isOpen_univ, fun _ ↦ trivial, fun _ _ ↦ trivial⟩
      sets_of_superset := fun ⟨E, h1, h2, h3⟩ h ↦ ⟨E, h1, h2, fun g hg ↦ h (h3 g hg)⟩
      inter_sets := fun ⟨E, h1, h2, h3⟩ ⟨E', h1', h2', h3'⟩ ↦
        ⟨E ∩ E', h1.inter h1', fun x ↦ ⟨h2 x, h2' x⟩, fun g hg ↦
          ⟨h3 g fun x ↦ (hg x).1, h3' g fun x ↦ (hg x).2⟩⟩ }
  have hF : Tendsto id F (𝓝 (toC (1 : X ≃ₜ X))) := by
    rw [ContinuousMap.tendsto_nhds_compactOpen]
    intro K hK U hU hKU
    refine ⟨Prod.fst ⁻¹' Kᶜ ∪ Prod.snd ⁻¹' U,
      (hK.isClosed.isOpen_compl.preimage continuous_fst).union (hU.preimage continuous_snd),
      fun x ↦ ?_, fun h hh x hx ↦ (hh x).resolve_left fun h1 ↦ h1 hx⟩
    by_cases hx : x ∈ K
    · exact .inr (hKU hx)
    · exact .inl hx
  obtain ⟨M, hM, hMN⟩ := mem_comap.1 hN
  obtain ⟨E, h1, h2, h3⟩ := hF hM
  exact ⟨E, h1, h2, fun h hh ↦ hMN (h3 (toC h) hh)⟩

/-- A homogeneous compact space whose points can be moved to all near points by small
homeomorphisms is a coset space. -/
theorem exists_coset [CompactSpace X] [T2Space X] (hX : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y) (x₀ : X)
    (hs : ∀ E : Set (X × X), IsOpen E → (∀ x, (x, x) ∈ E) →
      ∀ᶠ y in 𝓝 x₀, ∃ h : X ≃ₜ X, h x₀ = y ∧ ∀ x, (x, h x) ∈ E) :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (H : Subgroup G),
      IsTopologicalGroup G ∧ T2Space G ∧ IsClosed (H : Set G) ∧
      ∃ q : G → X, Continuous q ∧ IsOpenMap q ∧ Function.Surjective q ∧
        ∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H := by
  let T : TopologicalSpace (X ≃ₜ X) := .induced toC inferInstance
  have hi : IsInducing (toC : (X ≃ₜ X) → C(X, X)) := ⟨rfl⟩
  have hmul : Continuous fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1 * p.2 := by
    rw [hi.continuous_iff]
    have hcomp : Continuous fun p : C(X, X) × C(X, X) ↦ p.1.comp p.2 :=
      ContinuousMap.continuous_comp'.comp (continuous_snd.prodMk continuous_fst)
    exact hcomp.comp (hi.continuous.prodMap hi.continuous)
  have hinv : Continuous fun h : X ≃ₜ X ↦ h⁻¹ := by
    rw [hi.continuous_iff, continuous_iff_continuousAt]
    intro h
    rw [ContinuousAt, ContinuousMap.tendsto_nhds_compactOpen]
    intro K hK U hU hKU
    have h1 : ∀ᶠ g in 𝓝 h, MapsTo (toC g) Uᶜ Kᶜ := by
      have h2 := (ContinuousMap.isOpen_setOfPred_mapsTo hU.isClosed_compl.isCompact
        hK.isClosed.isOpen_compl).preimage hi.continuous
      refine h2.mem_nhds fun x hx hxK ↦ hx ?_
      have h3 : h.symm (h x) ∈ U := hKU hxK
      rwa [h.symm_apply_apply] at h3
    filter_upwards [h1] with g hg x hx
    by_contra hU
    refine hg hU ?_
    change g (g.symm x) ∈ K
    rwa [g.apply_symm_apply]
  have hG : IsTopologicalGroup (X ≃ₜ X) := { continuous_mul := hmul, continuous_inv := hinv }
  have hev (x : X) : Continuous fun h : X ≃ₜ X ↦ h x :=
    (continuous_eval_const (F := C(X, X)) x).comp hi.continuous
  have hT : T2Space (X ≃ₜ X) := T2Space.of_injective_continuous
    (f := toC) (fun g h hgh ↦ Homeomorph.ext fun x ↦ DFunLike.congr_fun hgh x) hi.continuous
  let H : Subgroup (X ≃ₜ X) :=
    { carrier := {h | h x₀ = x₀}
      mul_mem' := fun {g h} hg hh ↦ by
        change g (h x₀) = x₀
        rw [show h x₀ = x₀ from hh]
        exact hg
      one_mem' := rfl
      inv_mem' := fun {g} hg ↦ by
        change g.symm x₀ = x₀
        rw [g.symm_apply_eq]
        exact (show g x₀ = x₀ from hg).symm }
  refine ⟨X ≃ₜ X, inferInstance, T, H, hG, hT, isClosed_eq (hev x₀) continuous_const,
    fun h ↦ h x₀, hev x₀, ?_, fun y ↦ hX x₀ y, fun g h ↦ ?_⟩
  · rw [isOpenMap_iff_nhds_le]
    intro g N hN
    have h1 : (fun h : X ≃ₜ X ↦ g * h) ⁻¹' ((fun h ↦ h x₀) ⁻¹' N) ∈ 𝓝 (1 : X ≃ₜ X) :=
      (hmul.comp (continuous_const.prodMk continuous_id)).continuousAt.preimage_mem_nhds
        (by rw [Function.comp_apply, id, mul_one]; exact hN)
    rw [hi.nhds_eq_comap] at h1
    obtain ⟨E, hE, hE', h2⟩ := exists_nhds_diagonal h1
    have h3 : ∀ᶠ y in 𝓝 (g x₀), ∃ h : X ≃ₜ X, h x₀ = g.symm y ∧ ∀ x, (x, h x) ∈ E := by
      have h4 := g.symm.continuous.tendsto (g x₀)
      rw [g.symm_apply_apply] at h4
      exact h4.eventually (hs E hE hE')
    refine mem_of_superset h3 ?_
    rintro y ⟨h, hy, hh⟩
    have h4 : g (h x₀) ∈ N := h2 h hh
    rwa [hy, g.apply_symm_apply] at h4
  · change g x₀ = h x₀ ↔ g.symm (h x₀) = x₀
    rw [g.symm_apply_eq, eq_comm]

end TopologyByExample.OpenProblems.Resolved.HomeoCosets
