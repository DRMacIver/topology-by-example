/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.MiddleRise
public import TopologyByExample.Theorems.LuzinResolution.Boxes

/-!
# Contracting the midpoint section

Whenever a small uniform push stays inside a region, contractibility
of the positive slice suffices for contractibility on the whole
midpoint section of that region.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

open scoped unitInterval

variable {E : Set ℝ}

/-- Every intermediate point stays in the midpoint section. -/
theorem push_mem (s : I) (p : Section E) : (zero E).push s p.val ∈ core E := by
  rcases s.property.1.eq_or_lt with hs | hs
  · rw [show s = 0 from Subtype.ext hs.symm, Correction.push_zero]
    exact p.property
  exact positive ((zero E).positive _ hs _)

/-- The vertical motion as a homotopy of the midpoint section, with its
base coordinates, the bound on every fibre coordinate, and positivity. -/
theorem motion (E : Set ℝ) : ∃ H : C(I × Section E, Section E),
    (∀ (s : I) (p : Section E), t (H (s, p)).val = t p.val ∧
      u (H (s, p)).val = u p.val ∧
      v (H (s, p)).val = max (v p.val) ((s : ℝ) ^ 2)) ∧
    (∀ (s : I) (p : Section E) (x : E), |z x (H (s, p)).val| ≤ |z x p.val|) ∧
    ∀ (s : I) (p : Section E), 0 < (s : ℝ) → 0 < v (H (s, p)).val :=
  ⟨⟨fun a ↦ ⟨(zero E).push a.1 a.2.val, push_mem a.1 a.2⟩,
      (continuous_push E).subtype_mk _⟩,
    fun s p ↦ ⟨(zero E).t_push s p.val, u_zero s p.val, height s p.val⟩,
    fun s p x ↦ decreases s p.val x,
    fun s p hs ↦ (zero E).positive s hs p.val⟩

/-- Contract the trace of a region by raising to positive height. -/
theorem contracts {U : Set (Space E)} (hc : ContractibleSpace (above U))
    (δ : I) (hδ : 0 < (δ : ℝ))
    (hstab : ∀ s : I, s ≤ δ → ∀ p ∈ U, (zero E).push s p ∈ U) :
    ContractibleSpace ((Subtype.val : Section E → Space E) ⁻¹' U) := by
  let V := (Subtype.val : Section E → Space E) ⁻¹' U
  let f : C(V, above U) := ⟨fun p ↦ ⟨(zero E).push δ p.val.val,
    (zero E).positive _ hδ _, hstab _ le_rfl _ p.property⟩,
    ((continuous_push E).comp (continuous_const.prodMk continuous_subtypeVal)).subtype_mk _⟩
  let j : C(above U, V) := ⟨fun q ↦ ⟨⟨q.val, positive q.property.1⟩, q.property.2⟩,
    (continuous_subtypeVal.subtype_mk _).subtype_mk _⟩
  let H (a : I × V) := (zero E).push (a.1 * δ) a.2.val.val
  have hH : Continuous H := (continuous_push E).comp
    ((continuous_fst.mul continuous_const).prodMk (continuous_subtypeVal.comp continuous_snd))
  have hh : (ContinuousMap.id V).Homotopic (j.comp f) := by
    refine ⟨⟨⟨fun a ↦ ⟨⟨H a, push_mem _ a.2.val⟩,
      hstab _ unitInterval.mul_le_right _ a.2.property⟩, (hH.subtype_mk _).subtype_mk _⟩,
      fun p ↦ Subtype.ext (Subtype.ext ?_), fun p ↦ Subtype.ext (Subtype.ext ?_)⟩⟩
    · change (zero E).push (0 * δ) p.val.val = p.val.val
      rw [zero_mul, Correction.push_zero]
    change (zero E).push (1 * δ) p.val.val = (zero E).push δ p.val.val
    rw [one_mul]
  obtain ⟨p, hp⟩ := ((id_nullhomotopic (above U)).comp_right j).comp_left f
  exact (contractible_iff_id_nullhomotopic V).mpr ⟨p, hh.trans hp⟩

/-- The midpoint section is contractible for arbitrary sets of sites. -/
theorem contractible (E : Set ℝ) : ContractibleSpace (Section E) :=
  (Homeomorph.Set.univ _).contractibleSpace_iff.mp
    (contracts (whole_contracts E) 1 zero_lt_one fun _ _ _ _ ↦ mem_univ _)

end Midpoint

end TopologyByExample.LuzinResolution
