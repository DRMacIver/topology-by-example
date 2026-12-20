/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Piecewise
public import Mathlib.Topology.LocallyConstant.Algebra

/-!
# Recognising the fibres of discrete sums of rigid spaces

Clopen partial homeomorphisms of a rigid space are trivial. Therefore every
homeomorphism of its product with a discrete space preserves the first coordinate.
The fibres can be recovered intrinsically as orbits. A nonempty finite discrete
factor can even be cancelled against an arbitrary second space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.RigidSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem glue {D : Set X} [DecidablePred (· ∈ D)] (hD : IsClopen D) {f g : X → X}
    (hf : Continuous f) (hg : Continuous g) : Continuous (D.piecewise f g) :=
  Continuous.piecewise (fun _ hx ↦ by rw [hD.frontier_eq] at hx; exact hx.elim) hf hg

variable [RigidSpace X]

private theorem domain_subset {D R : Set X} {f g : X → X} (hD : IsClopen D) (hR : IsClopen R)
    (hf : Continuous f) (hg : Continuous g)
    (h : ∀ x ∈ D, f x ∈ R ∧ g (f x) = x) (k : ∀ x ∈ R, g x ∈ D ∧ f (g x) = x) :
    D ⊆ R := by
  classical
  let A := D \ R
  let B := R ∩ g ⁻¹' A
  have hA : IsClopen A := hD.diff hR
  have hB : IsClopen B := hR.inter (hA.preimage hg)
  let s := A.piecewise f (B.piecewise g id)
  have hc : Continuous s := glue hA hf (glue hB hg continuous_id)
  have sa (x : X) (hx : x ∈ A) : s x = f x := piecewise_eq_of_mem _ _ _ hx
  have sb (x : X) (hx : x ∈ B) : s x = g x := by
    have hn : x ∉ A := fun h' ↦ h'.2 hx.1
    simp only [s, piecewise, ite_eq_right hn, ite_eq_left hx]
  have inv : Function.Involutive s := by
    intro x
    by_cases ha : x ∈ A
    · obtain ⟨hr, he⟩ := h x ha.1
      have hb : f x ∈ B := ⟨hr, show g (f x) ∈ A by rwa [he]⟩
      rw [sa x ha, sb _ hb, he]
    by_cases hb : x ∈ B
    · rw [sb x hb, sa _ hb.2, (k x hb.1).2]
    simp only [s, piecewise, ite_eq_right ha, ite_eq_right hb, id_eq]
  let e : X ≃ₜ X := ⟨⟨s, s, inv, inv⟩, hc, hc⟩
  intro x hx
  by_contra hn
  have he : s x = x := congrArg (fun u : X ≃ₜ X ↦ u x) (RigidSpace.out e)
  rw [sa x ⟨hx, hn⟩] at he
  exact hn (he ▸ (h x hx).1)

/-- Continuous maps inducing mutually inverse maps between two clopens of a rigid space
fix every point in their respective domains. -/
theorem clopen_partial_identity {D R : Set X} {f g : X → X} (hD : IsClopen D)
    (hR : IsClopen R) (hf : Continuous f) (hg : Continuous g)
    (h : ∀ x ∈ D, f x ∈ R ∧ g (f x) = x) (k : ∀ x ∈ R, g x ∈ D ∧ f (g x) = x) :
    D = R ∧ EqOn f id D := by
  classical
  have he := Subset.antisymm (domain_subset hD hR hf hg h k) (domain_subset hR hD hg hf k h)
  refine ⟨he, ?_⟩
  subst R
  let e : X ≃ₜ X :=
    { toFun := D.piecewise f id
      invFun := D.piecewise g id
      left_inv := by
        intro x
        by_cases hx : x ∈ D
        · simp only [piecewise, ite_eq_left hx, ite_eq_left (h x hx).1, (h x hx).2]
        simp only [piecewise, ite_eq_right hx, id_eq]
      right_inv := by
        intro x
        by_cases hx : x ∈ D
        · simp only [piecewise, ite_eq_left hx, ite_eq_left (k x hx).1, (k x hx).2]
        simp only [piecewise, ite_eq_right hx, id_eq]
      continuous_toFun := glue hD hf continuous_id
      continuous_invFun := glue hD hg continuous_id }
  intro x hx
  have h' : D.piecewise f id x = x := congrArg (fun u : X ≃ₜ X ↦ u x) (RigidSpace.out e)
  simpa only [piecewise, ite_eq_left hx, id_eq] using h'

variable {I : Type*} [TopologicalSpace I] [DiscreteTopology I]

omit [RigidSpace X] [DiscreteTopology I] in
private theorem section_inverse (e : X × I ≃ₜ X × I) (i j : I) (x : X)
    (hx : (e (x, i)).2 = j) : e.symm ((e (x, i)).1, j) = (x, i) := by
  subst j
  exact e.symm_apply_apply _

/-- Every automorphism of a discrete sum of copies of a rigid space is over the base. -/
theorem fst_eq (e : X × I ≃ₜ X × I) (x : X) (i : I) : (e (x, i)).1 = x := by
  let j := (e (x, i)).2
  have hf : Continuous (fun y ↦ e (y, i)) :=
    e.continuous.comp (continuous_id.prodMk continuous_const)
  have hg : Continuous (fun y ↦ e.symm (y, j)) :=
    e.symm.continuous.comp (continuous_id.prodMk continuous_const)
  have hD := (isClopen_discrete ({j} : Set I)).preimage hf.snd
  have hR := (isClopen_discrete ({i} : Set I)).preimage hg.snd
  apply (clopen_partial_identity hD hR hf.fst hg.fst ?_ ?_).2 (show x ∈ _ from rfl)
  · intro y hy
    exact ⟨congrArg Prod.snd (section_inverse e i j y hy),
      congrArg Prod.fst (section_inverse e i j y hy)⟩
  · intro y hy
    have hs := congrArg Prod.snd (section_inverse e.symm j i y hy)
    exact ⟨hs,
      congrArg Prod.fst (section_inverse e.symm j i y hy)⟩

/-- A discrete factor makes the fibres into precisely the orbits. -/
theorem same_orbit_iff (p q : X × I) : (∃ e : X × I ≃ₜ X × I, e p = q) ↔ p.1 = q.1 := by
  classical
  obtain ⟨x, i⟩ := p
  obtain ⟨y, j⟩ := q
  constructor
  · rintro ⟨e, he⟩
    rw [← he]
    exact (fst_eq e x i).symm
  · intro he
    refine ⟨(Homeomorph.refl X).prodCongr (Equiv.swap i j).toHomeomorphOfDiscrete, ?_⟩
    exact Prod.ext he (Equiv.swap_apply_left i j)

/-- Maps into a sum of copies of a rigid space carry a whole fibre into a fibre,
even when the source base has nontrivial homeomorphisms. -/
theorem map_fibre (e : Y × I ≃ₜ X × I) (y : Y) (i j : I) :
    (e (y, i)).1 = (e (y, j)).1 := by
  classical
  let t := (Homeomorph.refl Y).prodCongr (Equiv.swap i j).toHomeomorphOfDiscrete
  have ht : t (y, i) = (y, j) := Prod.ext rfl (Equiv.swap_apply_left i j)
  apply (same_orbit_iff _ _).mp
  refine ⟨(e.symm.trans t).trans e, ?_⟩
  change e (t (e.symm (e (y, i)))) = _
  rw [e.symm_apply_apply, ht]

/-- Cancellation of any nonempty finite discrete factor when just one base is rigid. -/
def cancelDiscrete [Finite I] [Nonempty I] (e : Y × I ≃ₜ X × I) : Y ≃ₜ X := by
  let i : I := Classical.arbitrary I
  refine
    { toFun := fun y ↦ (e (y, i)).1
      invFun := fun x ↦ (e.symm (x, i)).1
      continuous_toFun := (e.continuous.comp (continuous_id.prodMk continuous_const)).fst
      continuous_invFun := (e.symm.continuous.comp (continuous_id.prodMk continuous_const)).fst
      left_inv := ?_
      right_inv := ?_ }
  · intro y
    have hi : Function.Injective (fun k ↦ (e (y, k)).2) := by
      intro j k he
      exact congrArg Prod.snd (e.injective (Prod.ext (map_fibre e y j k) he))
    obtain ⟨k, hk⟩ := Finite.surjective_of_injective hi i
    have h : e (y, k) = ((e (y, i)).1, i) := Prod.ext (map_fibre e y k i) hk
    change (e.symm ((e (y, i)).1, i)).1 = y
    rw [← h, e.symm_apply_apply]
  · intro x
    change (e ((e.symm (x, i)).1, i)).1 = x
    rw [map_fibre e _ i (e.symm (x, i)).2, Prod.mk.eta, e.apply_symm_apply]

end TopologyByExample.RigidSpace

/-!
## Sheet actions over a rigid base

For a discrete index set the full group consists of families of permutations
whose values on each index are locally constant. For finitely many sheets we
obtain a group isomorphism with the group of locally constant permutations.
-/

open Filter Topology

namespace TopologyByExample.RigidSpace

variable {X I : Type*} [TopologicalSpace X] [TopologicalSpace I] [DiscreteTopology I]

/-- Pointwise continuity of permutations on a discrete space implies pointwise continuity
of the inverse permutations. -/
theorem continuous_inverse_evaluation (σ : X → Equiv.Perm I)
    (hσ : ∀ i : I, Continuous fun x ↦ σ x i) (i : I) :
    Continuous fun x ↦ (σ x).symm i := by
  rw [← IsLocallyConstant.iff_continuous, IsLocallyConstant.iff_eventually_eq]
  intro x
  have h := (IsLocallyConstant.iff_continuous _).mpr (hσ ((σ x).symm i))
  filter_upwards [h.eventually_eq x] with y hy
  exact (σ y).symm_apply_eq.mpr (hy.trans ((σ x).apply_symm_apply i)).symm

/-- Joint continuity follows by testing the individual indices. -/
theorem continuous_evaluation (σ : X → Equiv.Perm I)
    (hσ : ∀ i : I, Continuous fun x ↦ σ x i) :
    Continuous fun p : X × I ↦ (p.1, σ p.1 p.2) := by
  apply continuous_fst.prodMk
  rw [← IsLocallyConstant.iff_continuous, IsLocallyConstant.iff_eventually_eq]
  intro p
  have h := (IsLocallyConstant.iff_continuous _).mpr
    (show Continuous fun q : X × I ↦ σ q.1 p.2 from (hσ p.2).comp continuous_fst)
  have k := (IsLocallyConstant.iff_continuous (Prod.snd : X × I → I)).mpr continuous_snd
  filter_upwards [h.eventually_eq p, k.eventually_eq p] with q hq he
  exact (congrArg (σ q.1) he).trans hq

/-- Act on the sheets by a pointwise continuous family of permutations. -/
def act (σ : X → Equiv.Perm I) (hσ : ∀ i : I, Continuous fun x ↦ σ x i) :
    X × I ≃ₜ X × I where
  toFun p := (p.1, σ p.1 p.2)
  invFun p := (p.1, (σ p.1).symm p.2)
  left_inv p := Prod.ext rfl ((σ p.1).symm_apply_apply _)
  right_inv p := Prod.ext rfl ((σ p.1).apply_symm_apply _)
  continuous_toFun := continuous_evaluation σ hσ
  continuous_invFun := continuous_evaluation _ (continuous_inverse_evaluation σ hσ)

variable [RigidSpace X]

/-- The permutation of one fibre under an arbitrary homeomorphism. -/
def permAt (e : X × I ≃ₜ X × I) (x : X) : Equiv.Perm I where
  toFun i := (e (x, i)).2
  invFun i := (e.symm (x, i)).2
  left_inv i := by
    have h : e.symm (x, (e (x, i)).2) = (x, i) := by
      apply e.symm_apply_eq.mpr
      exact Prod.ext (fst_eq e x i).symm rfl
    exact congrArg Prod.snd h
  right_inv i := by
    have h : e (x, (e.symm (x, i)).2) = (x, i) := by
      apply e.eq_symm_apply.mp
      exact Prod.ext (fst_eq e.symm x i).symm rfl
    exact congrArg Prod.snd h

/-- The permutations extracted from a homeomorphism vary continuously at each index. -/
theorem continuous_permAt (e : X × I ≃ₜ X × I) (i : I) :
    Continuous fun x ↦ permAt e x i :=
  (e.continuous.comp (continuous_id.prodMk continuous_const)).snd

/-- Every homeomorphism of the discrete sum is recovered by its permutations. -/
theorem act_permAt (e : X × I ≃ₜ X × I) : act (permAt e) (continuous_permAt e) = e := by
  apply Homeomorph.ext
  intro p
  exact Prod.ext (fst_eq e p.1 p.2).symm rfl

variable [Finite I]

/-- For a finite discrete factor the whole permutation is locally constant. -/
theorem isLocallyConstant_permAt (e : X × I ≃ₜ X × I) : IsLocallyConstant (permAt e) := by
  rw [IsLocallyConstant.iff_eventually_eq]
  intro x
  have h : ∀ᶠ y in 𝓝 x, ∀ i, permAt e y i = permAt e x i :=
    eventually_all.mpr fun i ↦
      ((IsLocallyConstant.iff_continuous _).mpr (continuous_permAt e i)).eventually_eq x
  exact h.mono fun _ hy ↦ Equiv.ext hy

/-- The full group of a finite sum of copies of a rigid space, with its pointwise
multiplication law. -/
def actionEquiv : (X × I ≃ₜ X × I) ≃* LocallyConstant X (Equiv.Perm I) where
  toFun e := ⟨permAt e, isLocallyConstant_permAt e⟩
  invFun σ := act σ (fun i ↦ (σ.isLocallyConstant.comp (fun u ↦ u i)).continuous)
  left_inv := act_permAt
  right_inv _ := rfl
  map_mul' e g := by
    apply LocallyConstant.ext
    intro x
    apply Equiv.ext
    intro i
    change (e (g (x, i))).2 = (e (x, (g (x, i)).2)).2
    have h : g (x, i) = (x, (g (x, i)).2) := Prod.ext (fst_eq g x i) rfl
    exact congrArg (fun p ↦ (e p).2) h

/-- The action of the permutation group expressed in the original coordinates. -/
theorem actionEquiv_symm_apply (σ : LocallyConstant X (Equiv.Perm I)) (x : X) (i : I) :
    actionEquiv.symm σ (x, i) = (x, σ x i) := rfl

end TopologyByExample.RigidSpace
