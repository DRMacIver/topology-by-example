/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.HSpaceCaps
public import TopologyByExample.Theorems.HSpaceCapChains
public import TopologyByExample.Theorems.HSpaceSupport

/-!
# Bounds on cap length from multiplicity

If each member of a finite family contracts in the ambient space,
each cap with a functional vanishing on the unit can be represented
one layer deeper in the intersections of that family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf.Split

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u


open Set

variable {X : Type u} [TopologicalSpace X]

private theorem base_natural (U : Set X) (y : V (SX U)) :
    let f := singMap (baseMap U)
    (δ X).app (f.app y) = (tmap f f).app ((δ U).app y) :=
  diag.nat (TopCat.ofHom (baseMap U)) y

private theorem Side.step_within (a : Side) (ψ : V (SX X) →ₗ[𝕜] 𝕜)
    (U : Set X) (x : V (SX X)) (hx : Within U x) :
    Within U (a.step (sing X) ψ ((δ X).app x)) := by
  rw [← restrictChain_right U x hx, base_natural, a.step_map]
  exact within_image _ _

variable (s : Split X)

private theorem project_cap (a : Side) (u : V (SX X) →ₗ[𝕜] 𝕜)
    {x : V (SX X)} (hx : (sing X).d x = 0) :
    s.P (a.apply (sing X) (u.comp s.P) ((δ X).app x)) =
      a.apply (sing X) u (s.com.app (s.P x)) := by
  have he : s.com.app x = s.com.app (s.P x) :=
    through (δ X) s.retraction (s.retraction.tensor s.retraction) hx
  rw [← he]
  exact (a.apply_map s.retraction.R u _).symm

variable [HSpace X] [PathConnectedSpace X]

private theorem cap_on_subset (a : Side) (u : V (SX X) →ₗ[𝕜] 𝕜) (hu : u s.U = 0)
    {U : Set X} (h : (baseMap U).Nullhomotopic) {x : V (SX X)} (hw : Within U x) :
    ∃ (ψ : V (SX X) →ₗ[𝕜] 𝕜) (b : V (SX X)),
      a.step (sing X) ψ ((δ X).app ((sing X).d x)) =
        a.apply (sing X) (u.comp s.P) ((δ X).app x) + (sing X).d b := by
  obtain ⟨ψ, hψ⟩ := s.exists_local_primitive u hu h
  let f := singMap (baseMap U)
  have hp : (u.comp s.P).comp f.app = (ψ.comp (sing X).d).comp f.app := by
    apply LinearMap.ext
    intro c
    simp only [LinearMap.comp_apply, f.d]
    exact hψ c
  have he : a.apply (sing X) (u.comp s.P) ((δ X).app x) =
      a.apply (sing X) (ψ.comp (sing X).d) ((δ X).app x) := by
    rw [← restrictChain_right U x hw, base_natural, a.apply_map, a.apply_map, hp]
  obtain ⟨b, hb⟩ := a.step_boundary ψ ((δ X).app x)
  rw [(δ X).d, ← he] at hb
  exact ⟨ψ, b, hb⟩

variable {m k : ℕ} {A : Fin m → Set X}

private theorem lift_cap (a : Side) (u : V (SX X) →ₗ[𝕜] 𝕜) (hu : u s.U = 0)
    (h : ∀ i, (baseMap (A i)).Nullhomotopic) (hk : 0 < k)
    {x : V (SX X)} (hx : (sing X).d x = 0) (hl : Layer A k x) :
    ∃ y, (sing X).d y = 0 ∧ Layer A (k + 1) y ∧
      s.P y = a.apply (sing X) u (s.com.app (s.P x)) := by
  obtain ⟨c, hc, hw, hd⟩ := hl.decompose hx
  have he (S : Packet m k) : (baseMap (overlap A S.val)).Nullhomotopic := by
    obtain ⟨i, hi⟩ := Finset.card_pos.mp (show 0 < S.val.card by rw [S.property]; exact hk)
    exact (h i).comp_left
      (⟨fun x : overlap A S.val ↦ ⟨x.val, x.property i hi⟩, continuous_subtypeVal.subtype_mk _⟩ :
        C(overlap A S.val, A i))
  choose ψ b hb using fun S ↦ s.cap_on_subset a u hu (he S) (hw S)
  let y := ∑ S, a.step (sing X) (ψ S) ((δ X).app ((sing X).d (c S)))
  have hy : y = a.apply (sing X) (u.comp s.P) ((δ X).app x) + (sing X).d (∑ S, b S) := by
    unfold y
    simp only [hb, Finset.sum_add_distrib, ← map_sum, hc]
  refine ⟨y, ?_, ?_, ?_⟩
  · rw [hy, map_add, (sing X).dd, add_zero]
    apply a.cycle
    · intro t
      rw [LinearMap.comp_apply, s.kills, map_zero]
    rw [(δ X).d, hx, map_zero]
  · exact Layer.sum fun S ↦ (hd S).map ((a.step (sing X) (ψ S)).comp (δ X).app)
      (a.step_within _)
  rw [hy, map_add, s.kills, add_zero, s.project_cap a u hx]

/-- A cycle small for a family of multiplicity at most `b` represents a
class annihilated by any `b` successive caps vanishing on the unit. -/
theorem capLevel_of_layer {b n : ℕ} (h : ∀ i, (baseMap (A i)).Nullhomotopic)
    (hm : ∀ x, {i | x ∈ A i}.ncard ≤ b) (hk : 0 < k) (hn : b < k + n)
    {x : V (SX X)} (hx : (sing X).d x = 0) (hl : Layer A k x) :
    s.P x ∈ s.capLevel n := by
  induction n generalizing k x with
  | zero =>
    have he : x = 0 := by
      ext i
      change x i = 0
      by_contra hi
      obtain ⟨S, hs, hu⟩ := hl i (Finsupp.mem_support_iff.mpr hi)
      let p := i.2 (.single 0)
      have hsub : (S : Set (Fin m)) ⊆ {j | p ∈ A j} :=
        fun j hj ↦ hu ⟨_, rfl⟩ j hj
      exact hn.not_ge (hs.trans (by
        rw [← Set.ncard_coe_finset]
        exact (Set.ncard_le_ncard hsub).trans (hm p)))
    rw [he, map_zero]
    exact Submodule.zero_mem _
  | succ n ih =>
    refine (s.mem_capLevel_succ).2 ⟨s.idempotent x, fun u hu ↦ ?_⟩
    have hav (a : Side) : a.apply (sing X) u (s.com.app (s.P x)) ∈ s.capLevel n := by
      obtain ⟨y, hd, hy, he⟩ := s.lift_cap a u hu h hk hx hl
      rw [← he]
      exact ih (Nat.succ_pos _) (by omega) hd hy
    exact ⟨hav .left, hav .right⟩

end TopologyByExample.CWComplexes.Hopf.Split
