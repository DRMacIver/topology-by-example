/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Base
public import TopologyByExample.OpenProblems.Resolved.Tripods
import TopologyByExample.OpenProblems.Resolved.IndependentChoice
import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Theorems.SparseTwin022

/-!
# Subspaces that meet every transversal Cantor set

We work in the product of a power of a space `V`, whose coordinates are visible, and an invisible
space `U`. The diagonal construction provides a subspace `B` of `V` for each visible coordinate,
and a linear map from `V` to `U`, with the following properties. The graph over the product of the
subspaces meets every Cantor set on which the visible coordinates are injective, and a point of
the graph can be found where a given continuous prescription leaves the subspace. Finitely or
countably many values of the linear map may be prescribed.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace Cardinal
open scoped unitInterval NNReal

namespace TopologyByExample.SharpGraphs

section

variable (F : Type) [NormedField F] {M' : Type} [AddCommGroup M'] [Module F M']
  [TopologicalSpace M'] (M : Submodule F M') (K U : Type)

/-- The ambient space of a visible coordinate. -/
abbrev Visible (M' : Type) : Type := (Fin 5 → Base F) × M'

/-- The product of the visible coordinates with an invisible factor. -/
abbrev Ambient : Type := (K → Visible F M) × U

variable {F M K U}

/-- A visible coordinate of a point. -/
def vis (k : K) (e : Ambient F M K U) : Visible F M' := ((e.1 k).1, (e.1 k).2.val)

theorem continuous_vis [TopologicalSpace U] (k : K) :
    Continuous (vis k : Ambient F M K U → Visible F M') := by
  unfold vis
  fun_prop

omit [TopologicalSpace M'] in
theorem vis_inj {k : K} {e e' : Ambient F M K U} (h : vis k e = vis k e') : e.1 k = e'.1 k :=
  Prod.ext (Prod.ext_iff.mp h).1 (Subtype.ext (Prod.ext_iff.mp h).2)

theorem continuous_to_ambient [TopologicalSpace U] {Z : Type} [TopologicalSpace Z]
    {f : Z → Ambient F M K U} (h1 : ∀ k, Continuous fun z ↦ ((f z).1 k).1)
    (h2 : ∀ k, Continuous fun z ↦ ((f z).1 k).2.val) (h3 : Continuous fun z ↦ (f z).2) :
    Continuous f :=
  (continuous_pi fun k ↦ (h1 k).prodMk (continuous_induced_rng.mpr (h2 k))).prodMk h3

/-- The distinguished vector of a visible coordinate. -/
noncomputable def theta : Visible F M' := (Pi.single 0 (Base.upTo 1), 0)

omit [Module F M'] [TopologicalSpace M'] in
theorem theta_fst_zero : (theta : Visible F M').1 0 = Base.upTo 1 := 
  Pi.single_eq_same (M := fun _ : Fin 5 ↦ Base F) 0 _

omit [Module F M'] [TopologicalSpace M'] in
@[simp] theorem theta_snd : (theta : Visible F M').2 = 0 := rfl

/-- The result of the diagonal construction. -/
structure Skeleton (M : Submodule F M') (K : Type) (k₀ : K) (U : Type) [AddCommGroup U]
    [Module F U] [TopologicalSpace U] (Q : M → U) {A : K → Type} (a : ∀ k, A k → M)
    (w : A k₀ → U) where
  /-- The subspace of a visible coordinate. -/
  B : K → Submodule F (Visible F M')
  /-- The linear part of the invisible coordinate. -/
  lam : Visible F M' →ₗ[F] U
  /-- The subspaces are contained in the ambient space. -/
  mem_of_mem : ∀ k, ∀ v ∈ B k, v.2 ∈ M
  /-- The distinguished vector is not used. -/
  theta_notMem : ∀ k, theta ∉ B k
  /-- The linear part vanishes at the distinguished vector. -/
  lam_theta : lam theta = 0
  /-- The prescribed vectors belong to the subspaces. -/
  seed_mem : ∀ k i, ((0, (a k i).val) : Visible F M') ∈ B k
  /-- The linear part has the prescribed values. -/
  lam_seed : ∀ i, lam (0, (a k₀ i).val) = w i
  /-- The graph meets every transversal Cantor set. -/
  meets : ∀ φ : (ℕ → Bool) → Ambient F M K U, Continuous φ → (∀ k, Injective (vis k ∘ φ)) →
    ∃ z, (∀ k, vis k (φ z) ∈ B k) ∧ (φ z).2 = Q ((φ z).1 k₀).2 + lam (vis k₀ (φ z))
  /-- Every prescription is violated on the graph. -/
  escapes : ∀ (k : K) (φ : (ℕ → Bool) → Ambient F M K U) (y : (ℕ → Bool) → Visible F M'),
    Continuous φ → Continuous y → (∀ j, Injective (vis j ∘ φ)) →
    (∀ t : F, Injective fun z ↦ y z - t • vis k (φ z)) →
    ∃ z, (∀ k, vis k (φ z) ∈ B k) ∧ (φ z).2 = Q ((φ z).1 k₀).2 + lam (vis k₀ (φ z)) ∧
      y z ∉ Submodule.span F (insert theta (B k : Set (Visible F M')))

end

private theorem mk_continuousMap_le {E : Type} [TopologicalSpace E] [T2Space E] (hE : #E ≤ 𝔠) :
    #C(ℕ → Bool, E) ≤ 𝔠 := by
  obtain ⟨D, hD, hd⟩ := exists_countable_dense (ℕ → Bool)
  have : Countable D := hD.to_subtype
  have : #C(ℕ → Bool, E) ≤ #(D → E) := by
    refine mk_le_of_injective (f := fun φ d ↦ φ d.val) fun φ ψ h ↦ ?_
    exact ContinuousMap.coe_injective (φ.continuous.ext_on hd ψ.continuous
      fun d hd ↦ congrFun h ⟨d, hd⟩)
  refine this.trans ?_
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right hE).trans ((power_le_power_left continuum_ne_zero
    mk_le_aleph0).trans_eq continuum_power_aleph0)

theorem mk_cantor : #(ℕ → Bool) = 𝔠 := by simp [mk_pi, two_power_aleph0]

section

variable {F : Type} [NormedField F] [TrivialNorm F] [Countable F]
  {M' : Type} [AddCommGroup M'] [Module F M']
  [TopologicalSpace M'] [T2Space M'] {M : Submodule F M'} {K U : Type} [Countable K] {k₀ : K}
  [AddCommGroup U] [Module F U] [TopologicalSpace U] [T2Space U]

omit [TrivialNorm F] in
theorem mk_base_le : #(Base F) ≤ 𝔠 := cardinal_mk_le_continuum_of_secondCountable_t0

omit [TrivialNorm F] [Countable F] in
theorem upTo_one_ne_zero : (Base.upTo 1 : Base F) ≠ 0 := by
  intro h
  have := Base.norm_upTo (F := F) (right_mem_Icc.mpr zero_le_one)
  simp [h] at this

omit [TrivialNorm F] in
/-- The diagonal construction. -/
theorem nonempty_skeleton (hM : #M' ≤ 𝔠) (hU : #U ≤ 𝔠) (Q : M → U) {A : K → Type}
    [∀ k, Countable (A k)] (a : ∀ k, A k → M)
    (ha : ∀ k, LinearIndependent F fun i ↦ (a k i).val) (w : A k₀ → U) :
    Nonempty (Skeleton M K k₀ U Q a w) := by
  classical
  have hV : #(Visible F M') ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id]
    refine mul_le_of_le aleph0_le_continuum ?_ hM
    rw [mk_arrow, lift_id, lift_id]
    exact (power_le_power_right mk_base_le).trans ((power_le_power_left continuum_ne_zero
      mk_le_aleph0).trans_eq continuum_power_aleph0)
  have hE : #(Ambient F M K U) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id]
    refine mul_le_of_le aleph0_le_continuum ?_ hU
    rw [mk_arrow, lift_id, lift_id]
    have : #(Visible F M) ≤ 𝔠 := (mk_le_of_injective (f := fun v : Visible F M ↦
      ((v.1, v.2.val) : Visible F M')) fun v v' h ↦ Prod.ext (Prod.ext_iff.mp h).1
        (Subtype.ext (Prod.ext_iff.mp h).2)).trans hV
    exact (power_le_power_right this).trans ((power_le_power_left continuum_ne_zero
      mk_le_aleph0).trans_eq continuum_power_aleph0)
  -- the requests
  let R₁ := {φ : C(ℕ → Bool, Ambient F M K U) // ∀ k, Injective (vis k ∘ φ)}
  let R₂ := {q : (K × C(ℕ → Bool, Visible F M')) × C(ℕ → Bool, Ambient F M K U) //
    (∀ k, Injective (vis k ∘ q.2)) ∧
      ∀ t : F, Injective fun z ↦ q.1.2 z - t • vis q.1.1 (q.2 z)}
  have hR : #(R₁ ⊕ R₂) ≤ 𝔠 := by
    rw [mk_sum, lift_id, lift_id]
    refine add_le_of_le aleph0_le_continuum ((mk_subtype_le _).trans (mk_continuousMap_le hE))
      ((mk_subtype_le _).trans ?_)
    rw [mk_prod, mk_prod, lift_id, lift_id, lift_id, lift_id]
    exact mul_le_of_le aleph0_le_continuum (mul_le_of_le aleph0_le_continuum
      (mk_le_aleph0.trans aleph0_le_continuum) (mk_continuousMap_le hV)) (mk_continuousMap_le hE)
  let Φ : R₁ ⊕ R₂ → C(ℕ → Bool, Ambient F M K U) := Sum.elim (fun φ ↦ φ.val) fun q ↦ q.val.2
  have hΦ (r) (k) : Injective (vis k ∘ Φ r) := by
    rcases r with φ | q
    · exact φ.property k
    · exact q.property.1 k
  let κ : R₁ ⊕ R₂ → Option K := Sum.elim (fun _ ↦ none) fun q ↦ some q.val.1.1
  let y : R₁ ⊕ R₂ → K → (ℕ → Bool) → Visible F M' :=
    Sum.elim (fun _ _ _ ↦ 0) fun q _ ↦ q.val.1.2
  -- the prescribed vectors
  let b (k : K) (i : A k) : Visible F M' := (0, (a k i).val)
  have hb (k) : LinearIndependent F (b k) :=
    (ha k).of_comp (LinearMap.snd F (Fin 5 → Base F) M')
  let s (k : K) (o : Option (A k)) : Visible F M' := o.elim theta (b k)
  have hs (k) : LinearIndependent F (s k) := by
    have : theta ∉ Submodule.span F (range (b k)) := by
      intro h
      have h0 : Submodule.span F (range (b k)) ≤
          LinearMap.ker (LinearMap.fst F (Fin 5 → Base F) M') :=
        Submodule.span_le.mpr (range_subset_iff.mpr fun i ↦ rfl)
      have := congrFun (show (theta : Visible F M').1 = 0 from h0 h) 0
      exact upTo_one_ne_zero (F := F) (theta_fst_zero.symm.trans this)
    exact linearIndependent_option.mpr ⟨hb k, this⟩
  obtain ⟨J, r, z, hr, hli, hy⟩ := exists_independent_choice (F := F) mk_cantor hR s hs
    (fun r k t ↦ vis k (Φ r t)) (fun r k ↦ hΦ r k) κ y (by
      rintro (φ | q) k hk t
      · cases hk
      · cases hk
        exact q.property.2 t)
  let p (j : J) : Ambient F M K U := Φ (r j) (z j)
  let B (k : K) : Submodule F (Visible F M') :=
    Submodule.span F (range (b k) ∪ range fun j ↦ vis k (p j))
  have hBle (k) : Submodule.span F (insert theta (B k : Set (Visible F M'))) ≤
      Submodule.span F (range (s k) ∪ range fun j ↦ vis k (p j)) := by
    refine Submodule.span_le.mpr (insert_subset (Submodule.subset_span (.inl ⟨none, rfl⟩)) ?_)
    refine Submodule.span_mono (union_subset_union_left _ ?_)
    rintro _ ⟨i, rfl⟩
    exact ⟨some i, rfl⟩
  -- the linear part
  let f (k : K) : Option (A k) ⊕ J → Visible F M' := Sum.elim (s k) fun j ↦ vis k (p j)
  let val : Option (A k₀) ⊕ J → U := Sum.elim (fun o ↦ o.elim 0 w)
    fun j ↦ (p j).2 - Q ((p j).1 k₀).2
  obtain ⟨lam, hlam⟩ := LinearMap.exists_extend
    ((Module.Basis.span (hli k₀)).constr F val)
  have hval (i) : lam (f k₀ i) = val i := by
    have h1 := LinearMap.congr_fun hlam (Module.Basis.span (hli k₀) i)
    rw [Module.Basis.constr_basis] at h1
    rw [← h1, LinearMap.comp_apply, Submodule.subtype_apply, Module.Basis.span_apply]
  have hpB (j k) : vis k (p j) ∈ B k := Submodule.subset_span (.inr ⟨j, rfl⟩)
  have hpu (j) : (p j).2 = Q ((p j).1 k₀).2 + lam (vis k₀ (p j)) := by
    have := hval (.inr j)
    change lam (vis k₀ (p j)) = _ - _ at this
    rw [this, add_sub_cancel]
  refine ⟨⟨B, lam, fun k v hv ↦ ?_, fun k h ↦ ?_, hval (.inl none), fun k i ↦ ?_,
    fun i ↦ hval (.inl (some i)), fun φ hφ hi ↦ ?_, fun k φ y' hφ hy' hi hd ↦ ?_⟩⟩
  · have h0 : B k ≤ M.comap (LinearMap.snd F (Fin 5 → Base F) M') := by
      refine Submodule.span_le.mpr (union_subset ?_ ?_)
      · rintro _ ⟨i, rfl⟩
        exact (a k i).property
      · rintro _ ⟨j, rfl⟩
        exact ((p j).1 k).2.property
    exact h0 hv
  · refine (hli k).notMem_span_image (s := {.inl none}ᶜ) (x := .inl none) (by simp) ?_
    refine Submodule.span_mono ?_ h
    rintro _ (⟨i, rfl⟩ | ⟨j, rfl⟩)
    · exact ⟨.inl (some i), by simp, rfl⟩
    · exact ⟨.inr j, by simp, rfl⟩
  · exact Submodule.subset_span (.inl ⟨i, rfl⟩)
  · obtain ⟨j, hj⟩ := hr (.inl ⟨⟨φ, hφ⟩, hi⟩)
    have : p j = φ (z j) := by simp [p, hj, Φ]
    exact ⟨z j, this ▸ ⟨hpB j, hpu j⟩⟩
  · obtain ⟨j, hj⟩ := hr (.inr ⟨((k, ⟨y', hy'⟩), ⟨φ, hφ⟩), hi, hd⟩)
    have : p j = φ (z j) := by simp [p, hj, Φ]
    refine ⟨z j, this ▸ hpB j, this ▸ hpu j, fun h ↦ ?_⟩
    have h1 := hy j k (by simp [hj, κ])
    refine h1 (?_ : y (r j) k (z j) ∈ _)
    have : y (r j) k (z j) = y' (z j) := by simp [hj, y]
    rw [this]
    exact hBle k h

end

end TopologyByExample.SharpGraphs
