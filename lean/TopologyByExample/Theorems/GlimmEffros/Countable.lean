/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Basic.Denumerable
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Algebra.MulAction
public import Mathlib.Algebra.Group.Units.Equiv

/-!
# Countable group actions reduce to permutation of sequences

Enumerate every orbit point with countably many repetitions. Translating the
starting point permutes this list, while even one common entry suffices to
prove the two points orbit equivalent.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.GlimmEffros

open MulAction

/-- Pointwise convergence of permutations of the natural numbers. -/
abbrev permTopology : TopologicalSpace (Equiv.Perm ℕ) :=
  TopologicalSpace.induced (fun σ : Equiv.Perm ℕ ↦ (σ : ℕ → ℕ)) Pi.topologicalSpace

variable {X : Type*}

/-- The permutation action on a sequence. -/
def permute (σ : Equiv.Perm ℕ) (x : ℕ → X) : ℕ → X := fun n ↦ x (σ.symm n)

theorem permute_one (x : ℕ → X) : permute 1 x = x := rfl

theorem permute_mul (σ τ : Equiv.Perm ℕ) (x : ℕ → X) :
    permute (σ * τ) x = permute σ (permute τ x) := rfl

attribute [local instance] permTopology

/-- The permutation action is jointly continuous. -/
theorem continuous_permute [TopologicalSpace X] :
    Continuous (fun p : Equiv.Perm ℕ × (ℕ → X) ↦ permute p.1 p.2) := by
  have hv : Continuous (fun σ : Equiv.Perm ℕ ↦ (σ : ℕ → ℕ)) := continuous_induced_dom
  refine continuous_pi fun n ↦ continuous_iff_continuousAt.mpr fun p ↦ ?_
  let k := p.1.symm n
  have hk : Continuous (fun q : Equiv.Perm ℕ × (ℕ → X) ↦ q.1 k) :=
    (continuous_apply k).comp (hv.comp continuous_fst)
  have h : Continuous (fun q : Equiv.Perm ℕ × (ℕ → X) ↦ q.2 k) :=
    (continuous_apply k).comp continuous_snd
  refine h.continuousAt.congr ?_
  have hp : p ∈ (fun q : Equiv.Perm ℕ × (ℕ → X) ↦ q.1 k) ⁻¹' {n} :=
    p.1.apply_symm_apply n
  filter_upwards [((isOpen_discrete _).preimage hk).mem_nhds hp] with q hq
  have he : k = q.1.symm n := q.1.eq_symm_apply.mpr hq
  exact congrArg q.2 he

variable {G : Type*} [Group G] [MulAction G X]

/-- An orbit listing indexed by a countable set of copies of the group. -/
def listing (e : ℕ ≃ G × ℕ) (x : X) : ℕ → X := fun n ↦ (e n).1 • x

theorem continuous_listing [TopologicalSpace X] [ContinuousConstSMul G X] (e : ℕ ≃ G × ℕ) :
    Continuous (listing (X := X) e) :=
  continuous_pi fun n ↦ continuous_const_smul (e n).1

theorem listing_iff (e : ℕ ≃ G × ℕ) (x y : X) :
    y ∈ orbit G x ↔ ∃ σ, permute σ (listing e x) = listing e y := by
  constructor
  · rintro ⟨g, rfl⟩
    let t := Equiv.prodCongr (Equiv.mulRight g) (Equiv.refl ℕ)
    refine ⟨((e.trans t).trans e.symm).symm, ?_⟩
    ext n
    change (e (e.symm (t (e n)))).1 • x = (e n).1 • (g • x)
    rw [e.apply_symm_apply, ← mul_smul]
    rfl
  · rintro ⟨σ, h⟩
    have he : (e (σ.symm 0)).1 • x = (e 0).1 • y := congrFun h 0
    apply mem_orbit_iff.mpr
    exact ⟨(e 0).1⁻¹ * (e (σ.symm 0)).1, by rw [mul_smul, he, inv_smul_smul]⟩

/-- Every countable group action by homeomorphisms
continuously reduces to the permutation action on sequences. -/
theorem countable_reduction (G X : Type*) [Group G] [Countable G] [TopologicalSpace X]
    [MulAction G X] [ContinuousConstSMul G X] :
    ∃ f : X → (ℕ → X), Continuous f ∧
      ∀ x y, y ∈ orbit G x ↔ ∃ σ, permute σ (f x) = f y := by
  let e : ℕ ≃ G × ℕ := nonempty_equiv_of_countable.some
  exact ⟨listing e, continuous_listing e, listing_iff e⟩

end TopologyByExample.GlimmEffros
