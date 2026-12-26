/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Analysis.Normed.Group.Basic
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Tactic

/-!
# Free actions by automorphisms of an integer grid

Let a group act freely on a finite power of the real line by permuting the coordinates,
changing signs and adding integers. The action is properly discontinuous, so the quotient map
is a covering. If the group contains translations in every coordinate direction then the
quotient is compact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.FlatGrid

/-- A free action by automorphisms of the integer grid, with translations in every coordinate
direction. -/
class Grid (I N : Type) [Group N] [MulAction N (I → ℝ)] : Prop where
  /-- Coordinates are permuted, reflected and shifted by integers. -/
  form : ∀ g : N, ∃ (σ : Equiv.Perm I) (e : I → ℤˣ) (t : I → ℤ),
    ∀ (v : I → ℝ) (i : I), (g • v) (σ i) = ((e i : ℤ) : ℝ) * v i + t i
  /-- Only the identity has a fixed point. -/
  free : ∀ (g : N) (v : I → ℝ), g • v = v → g = 1
  /-- Multiples of one positive translation in each direction. -/
  shift : ∀ i : I, ∃ k : ℤ, 0 < k ∧ ∀ m : ℤ, ∃ g : N, ∀ v : I → ℝ,
    (g • v) i = v i + ((m * k : ℤ) : ℝ) ∧ ∀ j ≠ i, (g • v) j = v j

variable {I N : Type} [Group N] [MulAction N (I → ℝ)]

theorem unit_abs (e : ℤˣ) : |((e : ℤ) : ℝ)| = 1 := by
  rcases Int.units_eq_one_or e with rfl | rfl <;> simp

variable [Grid I N]

instance : ContinuousConstSMul N (I → ℝ) where
  continuous_const_smul g := by
    obtain ⟨σ, e, t, h⟩ := Grid.form (I := I) g
    refine continuous_pi fun j ↦ ?_
    have : (fun v : I → ℝ ↦ (g • v) j) =
        fun v ↦ ((e (σ.symm j) : ℤ) : ℝ) * v (σ.symm j) + t (σ.symm j) := by
      funext v
      rw [← h, Equiv.apply_symm_apply]
    rw [this]
    fun_prop

instance : IsCancelSMul N (I → ℝ) := by
  refine ⟨fun a b x hab ↦ ?_⟩
  exact (inv_mul_eq_one.mp (Grid.free (b⁻¹ * a) x (by rw [mul_smul, hab, inv_smul_smul]))).symm

/-- An element is determined by its action. -/
theorem eq_of_smul {g h : N} (H : ∀ v : I → ℝ, g • v = h • v) : g = h :=
  IsCancelSMul.right_cancel g h (0 : I → ℝ) (H 0)

variable [Finite I]

instance : ProperlyDiscontinuousSMul N (I → ℝ) where
  finite_disjoint_inter_image := by
    intro K L hK hL
    have := Fintype.ofFinite I
    obtain ⟨A, hA⟩ := hK.isBounded.exists_norm_le
    obtain ⟨B, hB⟩ := hL.isBounded.exists_norm_le
    choose σ e t h using Grid.form (I := I) (N := N)
    let f (g : N) : Equiv.Perm I × (I → ℤˣ) × (I → ℤ) := (σ g, e g, t g)
    have hf : Function.Injective f := by
      intro g g' hg
      apply eq_of_smul (I := I)
      intro v
      funext j
      have h1 : σ g = σ g' := congrArg Prod.fst hg
      have h2 : e g = e g' := congrArg (fun p : Equiv.Perm I × (I → ℤˣ) × (I → ℤ) ↦ p.2.1) hg
      have h3 : t g = t g' := congrArg (fun p : Equiv.Perm I × (I → ℤˣ) × (I → ℤ) ↦ p.2.2) hg
      obtain ⟨i, rfl⟩ := (σ g).surjective j
      rw [h g v i]
      rw [h1, h g' v i, h2, h3]
    refine Set.Finite.of_finite_image (f := f) ?_ hf.injOn
    let C : ℤ := ⌈A + B⌉
    have hC : (univ ×ˢ univ ×ˢ Set.pi univ fun _ : I ↦ Icc (-C) C :
        Set (Equiv.Perm I × (I → ℤˣ) × (I → ℤ))).Finite :=
      (Set.toFinite _).prod ((Set.toFinite _).prod (Set.Finite.pi fun _ ↦ finite_Icc _ _))
    refine hC.subset ?_
    rintro _ ⟨g, ⟨w, ⟨v, hv, rfl⟩, hw⟩, rfl⟩
    refine ⟨mem_univ _, mem_univ _, fun i _ ↦ ?_⟩
    have h1 : |v i| ≤ A := by simpa using (norm_le_pi_norm v i).trans (hA v hv)
    have h2 : |(g • v) (σ g i)| ≤ B := by
      simpa using (norm_le_pi_norm (g • v) (σ g i)).trans (hB _ hw)
    have h3 : |((t g i : ℤ) : ℝ)| ≤ A + B := by
      have h4 : ((t g i : ℤ) : ℝ) = (g • v) (σ g i) - ((e g i : ℤ) : ℝ) * v i := by
        rw [h g v i]
        ring
      rw [h4]
      refine (abs_sub _ _).trans ?_
      rw [abs_mul, unit_abs, one_mul]
      linarith
    have h5 : |((t g i : ℤ) : ℝ)| ≤ C := h3.trans (Int.le_ceil _)
    rw [abs_le] at h5
    exact ⟨by exact_mod_cast h5.1, by exact_mod_cast h5.2⟩

variable (I N) in
/-- The space of orbits. -/
abbrev Orbits : Type := Quotient (MulAction.orbitRel N (I → ℝ))

/-- The projection to the space of orbits. -/
def proj : (I → ℝ) → Orbits I N := Quotient.mk _

theorem covering : IsQuotientCoveringMap (proj (I := I) (N := N)) N :=
  isQuotientCoveringMap_quotientMk_of_properlyDiscontinuousSMul

instance : T2Space (Orbits I N) := inferInstance

theorem proj_eq {v w : I → ℝ} : proj (N := N) v = proj w ↔ ∃ g : N, g • v = w := by
  rw [eq_comm, covering.apply_eq_iff_mem_orbit]
  rfl

/-- Every orbit meets a fixed box. -/
theorem exists_box : ∃ B : ℝ, ∀ v : I → ℝ, ∃ g : N, ∀ i, 0 ≤ (g • v) i ∧ (g • v) i ≤ B := by
  classical
  have := Fintype.ofFinite I
  choose k hk ht using Grid.shift (I := I) (N := N)
  refine ⟨∑ i, (k i : ℝ), fun v ↦ ?_⟩
  have key (s : Finset I) : ∃ g : N, ∀ i ∈ s, 0 ≤ (g • v) i ∧ (g • v) i ≤ ∑ i, (k i : ℝ) := by
    induction s using Finset.induction with
    | empty => exact ⟨1, by simp⟩
    | insert i s hi ih =>
      obtain ⟨g, hg⟩ := ih
      have hp : (0 : ℝ) < k i := by exact_mod_cast hk i
      obtain ⟨a, ha⟩ := ht i (-⌊(g • v) i / k i⌋)
      refine ⟨a * g, fun j hj ↦ ?_⟩
      rw [mul_smul]
      by_cases h : j = i
      · subst h
        rw [(ha _).1]
        have h1 := Int.floor_le ((g • v) j / k j)
        have h2 := Int.lt_floor_add_one ((g • v) j / k j)
        rw [le_div_iff₀ hp] at h1
        rw [div_lt_iff₀ hp] at h2
        have h3 : (k j : ℝ) ≤ ∑ i, (k i : ℝ) :=
          Finset.single_le_sum (f := fun i ↦ (k i : ℝ))
            (fun i _ ↦ by exact_mod_cast (hk i).le) (Finset.mem_univ j)
        push_cast
        constructor <;> nlinarith
      · rw [(ha _).2 j h]
        exact hg j ((Finset.mem_insert.mp hj).resolve_left h)
  obtain ⟨g, hg⟩ := key Finset.univ
  exact ⟨g, fun i ↦ hg i (Finset.mem_univ i)⟩

instance : CompactSpace (Orbits I N) := by
  obtain ⟨B, hB⟩ := exists_box (I := I) (N := N)
  have hK : IsCompact (Set.pi univ fun _ : I ↦ Icc 0 B) := isCompact_univ_pi fun _ ↦ isCompact_Icc
  refine ⟨?_⟩
  have h : proj (N := N) '' (Set.pi univ fun _ : I ↦ Icc 0 B) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, rfl⟩ := covering.surjective x
    obtain ⟨g, hg⟩ := hB v
    exact ⟨g • v, fun i _ ↦ hg i, (proj_eq.mpr ⟨g, rfl⟩).symm⟩
  rw [← h]
  exact hK.image covering.isCoveringMap.continuous

instance : PathConnectedSpace (Orbits I N) :=
  covering.surjective.pathConnectedSpace covering.isCoveringMap.continuous

end TopologyByExample.OpenProblems.Resolved.FlatGrid
