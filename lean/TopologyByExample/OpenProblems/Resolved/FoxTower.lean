/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ColourForm
public import TopologyByExample.OpenProblems.Resolved.Thinning
import Mathlib.Tactic.Group

/-!
# A tower of quotients of a free group

The normal subgroups `Tw E j` of a free group are defined by `Tw E 0 = ⊤` and
`Tw E (j + 1) = next E (Tw E j)`. The form of a colouring on level `j` defines a normal subgroup
`M j` between `Tw E (j + 2)` and `Tw E (j + 1)`. The image of `Tw E (j + 1)` in the
quotient by `M j` is central of order at most two.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function
open scoped commutatorElement

namespace TopologyByExample.OpenProblems.Resolved.CrossedHom

variable {K : Type}

/-- The tower together with its stability properties. -/
def tower (E : K → K → Prop) : ℕ → {N : Subgroup (FreeGroup K) // N.Normal ∧ Stable N}
  | 0 => ⟨⊤, inferInstance, inferInstance⟩
  | j + 1 =>
    have := (tower E j).property.1
    have := (tower E j).property.2
    ⟨next E (tower E j).val, inferInstance, inferInstance⟩

/-- The normal subgroups of the tower. -/
def Tw (E : K → K → Prop) (j : ℕ) : Subgroup (FreeGroup K) := (tower E j).val

instance (E : K → K → Prop) (j : ℕ) : (Tw E j).Normal := (tower E j).property.1

instance (E : K → K → Prop) (j : ℕ) : Stable (Tw E j) := (tower E j).property.2

variable {E : K → K → Prop}

theorem mem_Tw_zero (u : FreeGroup K) : u ∈ Tw E 0 := Subgroup.mem_top u

theorem Tw_succ (j : ℕ) : Tw E (j + 1) = next E (Tw E j) := rfl

theorem Tw_antitone : Antitone (Tw E) := antitone_nat_of_succ_le fun j ↦ next_le (N := Tw E j)

/-- The elements that are products of generators `ξ` with `F ⊆ S ξ`. -/
def KF (S : K → Finset K) (F : Finset K) : Subgroup (FreeGroup K) where
  carrier := {u | ρ {ξ | F ⊆ S ξ} u = u}
  one_mem' := map_one _
  mul_mem' := fun h1 h2 ↦ by
    change ρ _ _ = _
    rw [map_mul, h1, h2]
  inv_mem' := fun h ↦ by
    change ρ _ _ = _
    rw [map_inv, h]

theorem KF_anti {S : K → Finset K} {F F' : Finset K} (h : F ⊆ F') : KF S F' ≤ KF S F :=
  fun _ hu ↦ ρ_eq_of_subset (fun _ hξ ↦ h.trans hξ) hu

theorem exists_support {S : K → Finset K} {F : Finset K} {u : FreeGroup K} (hu : u ∈ KF S F) :
    ∃ D : Finset K, ρ (D : Set K) u = u ∧ ∀ η ∈ D, F ⊆ S η := by
  classical
  obtain ⟨B, hB⟩ := exists_finset u
  refine ⟨B.filter fun ξ ↦ F ⊆ S ξ, ?_, fun η hη ↦ (Finset.mem_filter.1 hη).2⟩
  have h : ((B.filter fun ξ ↦ F ⊆ S ξ : Finset K) : Set K) = (B : Set K) ∩ {ξ | F ⊆ S ξ} := by
    ext
    simp
  have h1 : ρ {ξ | F ⊆ S ξ} u = u := hu
  rw [h, ← ρ_ρ, h1, hB]

section Quotient

variable (f : K → ℕ → ℕ) (c : K → K → Option ℕ)
  (code : ℕ × List ℕ × FreeGroup (List ℕ) × List ℕ → ℕ) (S : K → Finset K) (j : ℕ)

/-- The normal subgroup given by the form of the colouring. -/
noncomputable def M : Subgroup (FreeGroup K) :=
  twist (cform_smul (E := Rel S) (N := Tw (Rel S) j) (seg f) c code)
    (cform_related (E := Rel S) (N := Tw (Rel S) j) (seg f) c code)

instance : (M f c code S j).Normal := normal_twist _ _

variable {f c code S j}

theorem M_le : M f c code S j ≤ Tw (Rel S) (j + 1) := fun _ h ↦ h.1

theorem Tw_le_M : Tw (Rel S) (j + 2) ≤ M f c code S j :=
  next_next_le (cform_smul (E := Rel S) (N := Tw (Rel S) j) (seg f) c code) (cform_related _ c code)

theorem central {z : FreeGroup K} (hz : z ∈ Tw (Rel S) (j + 1)) (g : FreeGroup K ⧸ M f c code S j) :
    g * (z : FreeGroup K ⧸ M f c code S j) = z * g := by
  obtain ⟨w, rfl⟩ := QuotientGroup.mk_surjective g
  refine (QuotientGroup.eq (s := M f c code S j) (a := z * w) (b := w * z)).2 ?_ |>.symm
  have h1 : (z * w)⁻¹ * (w * z) ∈ Tw (Rel S) (j + 1) := by
    have h2 : (z * w)⁻¹ * (w * z) = (w⁻¹ * z⁻¹ * w⁻¹⁻¹) * z := by group
    rw [h2]
    exact mul_mem ((inferInstance : (Tw (Rel S) (j + 1)).Normal).conj_mem _ (inv_mem hz) _) hz
  refine ⟨h1, ?_⟩
  have hb := cform_smul (E := Rel S) (N := Tw (Rel S) j) (seg f) c code
  have hE := cform_related (E := Rel S) (N := Tw (Rel S) j) (seg f) c code
  have h3 := t_mul_right hb hE h1 (z * w)
  rw [mul_inv_cancel_left, t_mul_left hb hE hz, t_mul_right hb hE hz, add_comm] at h3
  exact left_eq_add.1 h3

theorem inv_mul_mem {z w : FreeGroup K} (hz : z ∈ Tw (Rel S) (j + 1))
    (hw : w ∈ Tw (Rel S) (j + 1)) (hz' : z ∉ M f c code S j) (hw' : w ∉ M f c code S j) :
    z⁻¹ * w ∈ M f c code S j := by
  have hb := cform_smul (E := Rel S) (N := Tw (Rel S) j) (seg f) c code
  have hE := cform_related (E := Rel S) (N := Tw (Rel S) j) (seg f) c code
  have h1 {u : FreeGroup K} (h2 : u ∈ Tw (Rel S) (j + 1)) (h3 : u ∉ M f c code S j) :
      t hb hE u = 1 := by
    have h4 : t hb hE u ≠ 0 := fun h ↦ h3 ⟨h2, h⟩
    revert h4
    generalize t hb hE u = a
    revert a
    decide
  have h2 : z⁻¹ * w ∈ Tw (Rel S) (j + 1) := mul_mem (inv_mem hz) hw
  refine ⟨h2, ?_⟩
  have h3 := t_mul_left hb hE hz (z⁻¹ * w)
  rw [mul_inv_cancel_left, h1 hz hz', h1 hw hw'] at h3
  exact left_eq_add.1 h3

theorem commutator_mul {G : Type*} [Group G] {a b : G} (ha : ∀ g, g * a = a * g)
    (hb : ∀ g, g * b = b * g) (x y : G) : ⁅x * a, y * b⁆ = ⁅x, y⁆ := by
  refine mul_right_cancel (b := (y * b) * (x * a)) ?_
  have h1 : ⁅x * a, y * b⁆ * ((y * b) * (x * a)) = x * (a * y) * b := by
    rw [commutatorElement_def]
    group
  have h2 : ⁅x, y⁆ * ((y * b) * (x * a)) = x * y * x⁻¹ * (b * x) * a := by
    rw [commutatorElement_def]
    group
  rw [h1, h2, ← ha, ← hb]
  calc x * (y * a) * b = x * y * (a * b) := by group
    _ = x * y * (b * a) := by rw [hb]
    _ = _ := by group

end Quotient

end TopologyByExample.OpenProblems.Resolved.CrossedHom
