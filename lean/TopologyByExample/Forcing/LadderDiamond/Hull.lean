/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Submodels.CountableModel
import TopologyByExample.Forcing.Boolean.Elementary.Height
import TopologyByExample.Forcing.LadderRows.HeightModel
import TopologyByExample.Forcing.Submodels.SkolemClub

/-!
# Coding elementary submodels by their heights

Take the Skolem hull of a fixed set of parameters together with all countable ordinals.
Code its elements by countable ordinals. On a club of heights the elements whose codes
are below the height form a countable elementary submodel with exactly that height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderDiamond

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X e K x : ZFSet.{u}}

/-- The model `K` consists of exactly the elements of `X` coded below its height. -/
structure Cut (V : Set ZFSet.{u}) [TransitiveModel V] (X e K : ZFSet.{u}) : Prop where
  /-- Distinct elements of the ambient set have distinct ordinal codes. -/
  inj : IsInjection X (aleph1In V) e
  /-- The codes below the height recover precisely the elements of the submodel. -/
  mem : ∀ x, x ∈ K ↔ x ∈ X ∧ apply e x ∈ Model.height V K

/-- The coded set contains the submodel. -/
theorem Cut.sub (h : Cut V X e K) : K ⊆ X :=
  fun _ hx ↦ ((h.mem _).mp hx).1

/-- Every element of the submodel has code below the height. -/
theorem Cut.below (h : Cut V X e K) (hx : x ∈ K) : apply e x ∈ Model.height V K :=
  ((h.mem _).mp hx).2

/-- Membership in the Skolem hulls of the initial segments is a single relation in `V`. -/
private theorem exists_trace {H R S : ZFSet.{u}} (hH : H ∈ V) (hR : R ∈ V)
    (hS : S ∈ V) (hX : X ∈ V) :
    ∃ F ∈ V, ∀ x ∈ X, ∀ γ ∈ aleph1In V,
      ZFSet.pair x γ ∈ F ↔ x ∈ skolemHull H R (S ∪ γ) := by
  obtain ⟨P, hP, hp⟩ : ∃ P, Definable2 V P ∧ ∀ Y K, P Y K ↔ K = skolemHull H R Y :=
    ⟨_, definable2_skolemHull hH hR, fun _ _ ↦ Iff.rfl⟩
  let T (x γ : ZFSet.{u}) := ∃ Y ∈ V, P (S ∪ γ) Y ∧ x ∈ Y
  have ht : Definable2 V T := by unfold T; zfdef [hP]
  refine ⟨_, pairSep_mem ht hX aleph1In_mem, fun x hx γ hγ ↦ ?_⟩
  rw [pair_mem_pairSep, and_iff_right hx, and_iff_right hγ]
  exact ⟨fun ⟨Y, _, hy, h⟩ ↦ (hp _ _ |>.mp hy) ▸ h, fun h ↦
    ⟨_, skolemHull_mem hH hR (union_mem hS (trans aleph1In_mem hγ)), (hp _ _).mpr rfl, h⟩⟩

/-- A stationary set contains the height of a model cut out by one fixed coding of a
Skolem hull. The ambient set and its coding are chosen before the stationary set. -/
theorem exists_coding (xs : List ZFSet.{u}) (hxs : ∀ x ∈ xs, x ∈ V) :
    ∃ X ∈ V, ∃ e ∈ V, ∀ T, IsStationaryIn V T →
      ∃ θ K, Model V θ K ∧ Model.height V K ∈ T ∧ (∀ x ∈ xs, x ∈ K) ∧ Cut V X e K := by
  obtain ⟨S, hS, hf, hs⟩ := exists_isFiniteIn_of_finite (M := V) (K := {x | x ∈ xs})
    (List.finite_toSet xs) hxs
  obtain ⟨θ, hθ, hr, h1, hSH⟩ := exists_regular_uncountable_cardinal_with hS
  let H := heredCardLtIn V θ
  have hH : H ∈ V := heredCardLtIn_mem hθ
  have hsH : S ⊆ H := heredCardLtIn_isTransitive hθ hr.1 _ hSH
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hoH : aleph1In V ⊆ H := fun _ h ↦
    ordinal_mem_heredCardLtIn hθ hr.1 (hr.1.1.isTransitive.mem_trans h h1)
  obtain ⟨R, hR, hw⟩ := exists_strictWellOrder_mem hH
  let A (γ : ZFSet.{u}) := skolemHull H R (S ∪ γ)
  let X := A (aleph1In V)
  have hX : X ∈ V := skolemHull_mem hH hR (union_mem hS ho)
  have hsub {γ : ZFSet.{u}} (hg : γ ⊆ aleph1In V) : S ∪ γ ⊆ H :=
    fun _ h ↦ (ZFSet.mem_union.mp h).elim (hsH ·) fun h ↦ hoH (hg h)
  have hmono {α β : ZFSet.{u}} (ha : α ⊆ β) (hb : β ⊆ aleph1In V) : A α ⊆ A β :=
    skolemHull_mono (hsub fun _ h ↦ hb (ha h)) (hsub hb) fun _ h ↦
      ZFSet.mem_union.mpr ((ZFSet.mem_union.mp h).imp_right (ha ·))
  have hc := isCountableIn_of_isFiniteIn hS hf
  have hcard := isCardinalIn_aleph1In (M := V)
  have hω := omega_subset_aleph1In (M := V)
  obtain ⟨e, he, hi⟩ := hasInjectionIn_skolemHull hH hR (union_mem hS ho)
    (hsub subset_rfl) hw ho hcard hω (hasInjectionIn_union_of_card ho hcard hω hS ho
      (hasInjectionIn_trans hS omega_mem ho hc (hasInjectionIn_of_subset omega_mem hω))
      (hasInjectionIn_refl ho))
  obtain ⟨F, hF, ht⟩ := exists_trace hH hR hS hX
  refine ⟨X, hX, e, he, fun T hT ↦ ?_⟩
  obtain ⟨c, hcv, hcl⟩ := PPointLimit.exists_parameter (V := V) (xs := [X, e, F])
    (by simp [hX, he, hF])
  obtain ⟨θ', hθ', hr', h1', hcH⟩ := exists_regular_uncountable_cardinal_with (singleton_mem hcv)
  obtain ⟨L, hL, hcL, hLT⟩ := exists_model_height hθ' hr' h1' (singleton_mem hcv)
    (heredCardLtIn_isTransitive hθ' hr'.1 _ hcH) (isCountableIn_singleton hcv) hT
  have hl := hcl θ' L hL (hcL (ZFSet.mem_singleton.mpr rfl))
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
  obtain ⟨hXL, heL, hFL⟩ := hl
  have hm : Elementary.ElemModel V θ' L :=
    ⟨⟨hL.mem, hL.regular, hL.large⟩, hL.elem.1, hL.elem.2.2, X, hXL⟩
  let δ := Model.height V L
  have hδ : δ ∈ aleph1In V := hL.height_mem
  have hδs : δ ⊆ aleph1In V := isOrdinal_aleph1In.isTransitive _ hδ
  have hδH : δ ⊆ H := fun _ h ↦ hoH (hδs h)
  have hx {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In V) : Model V θ (A γ) :=
    model_hull hθ hr h1 hR hw (union_mem hS (trans ho hγ))
      (hsub (isOrdinal_aleph1In.isTransitive _ hγ))
      (isCountableIn_union hS (trans ho hγ) hc (isCountableIn_of_mem_aleph1In hγ))
  have hsL : A δ ⊆ L := by
    have h0 : ∅ ∈ δ := ZFSet.mem_inter.mpr ⟨hm.empty, hω ZFSet.omega_zero⟩
    have hlim (β : ZFSet.{u}) (hβ : β ∈ δ) : ∃ γ ∈ δ, β ∈ γ := by
      obtain ⟨hβL, hβo⟩ := ZFSet.mem_inter.mp hβ
      obtain ⟨γ, hγL, hγo, h⟩ := hL.witness (hL.aleph1 hXL) (P := fun γ ↦ β ∈ γ)
        (PureDelta0.mem 1 0) [β] (by simp [hβL]) (fun _ _ ↦ Iff.rfl)
        ⟨_, succ_mem_aleph1 hβo, ZFSet.mem_insert _ _⟩
      exact ⟨γ, ZFSet.mem_inter.mpr ⟨hγL, hγo⟩, h⟩
    intro x h
    obtain ⟨γ, hγ, hxγ⟩ := (mem_skolemHull_union_iff hsH hδH (isOrdinal_aleph1In.mem hδ)
      (fun he ↦ ZFSet.notMem_empty _ (he ▸ h0)) hlim).mp h
    obtain ⟨hγL, hγo⟩ := ZFSet.mem_inter.mp hγ
    have hAL : A γ ∈ L := by
      have hsep := hL.sep hXL (P := fun x ↦ ZFSet.pair x γ ∈ F) (PureDelta0.pair_mem 0 1 2)
        [γ, F] (by simp [hγL, hFL]) (fun _ _ ↦ Iff.rfl)
      have heq : ZFSet.sep (fun x ↦ ZFSet.pair x γ ∈ F) X = A γ := by
        ext y
        rw [ZFSet.mem_sep]
        exact ⟨fun h ↦ (ht _ h.1 _ hγo).mp h.2, fun h ↦
          let hy := hmono (isOrdinal_aleph1In.isTransitive _ hγo) subset_rfl h
          ⟨hy, (ht _ hy _ hγo).mpr h⟩⟩
      exact heq ▸ hsep
    exact hL.countable_subset hAL (hx hγo).elem.2.1 hxγ
  have hb : S ∪ δ ⊆ A δ := skolemHull_subset_base (hsub hδs)
  have hheight : Model.height V (A δ) = δ := ZFSet.ext fun x ↦ by
    rw [Model.height, ZFSet.mem_inter]
    exact ⟨fun h ↦ ZFSet.mem_inter.mpr ⟨hsL h.1, h.2⟩, fun h ↦
      ⟨hb (ZFSet.mem_union.mpr (.inr h)), hδs h⟩⟩
  refine ⟨θ, A δ, hx hδ, hheight.symm ▸ hLT, fun x h ↦
    hb (ZFSet.mem_union.mpr (.inl ((hs x).mpr h))), hi, fun x ↦ ?_⟩
  rw [hheight]
  constructor
  · intro h
    have hxX : x ∈ X := hmono hδs subset_rfl h
    exact ⟨hxX, ZFSet.mem_inter.mpr ⟨hm.lookup heL (hsL h), apply_mem_codomain hi.1 hxX⟩⟩
  · rintro ⟨hxX, ha⟩
    have hxL := (hm.apply_mem_iff heL hi hxX).mp (ZFSet.mem_inter.mp ha).1
    obtain ⟨γ, hγ, hxγ⟩ := (mem_skolemHull_union_iff hsH hoH isOrdinal_aleph1In
      isLimitOrdinal_aleph1In.2.1 (fun β hβ ↦ ⟨_, succ_mem_aleph1 hβ, ZFSet.mem_insert _ _⟩)).mp hxX
    obtain ⟨β, hβL, hβ, h⟩ := hL.witness (hL.aleph1 hXL)
      (P := fun β ↦ ZFSet.pair x β ∈ F) (PureDelta0.pair_mem 1 0 2) [x, F]
      (by simp [hxL, hFL]) (fun _ _ ↦ Iff.rfl) ⟨γ, hγ, (ht _ hxX _ hγ).mpr hxγ⟩
    exact hmono ((isOrdinal_aleph1In.mem hδ).isTransitive _ (ZFSet.mem_inter.mpr ⟨hβL, hβ⟩))
      hδs ((ht _ hxX _ hβ).mp h)

end TopologyByExample.Forcing.LadderDiamond
