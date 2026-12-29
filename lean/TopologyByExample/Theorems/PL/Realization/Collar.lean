/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Cone
import Mathlib.Topology.Path
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Extending a conical parametrization by a collar

A cone over a compact base stays a cone when a product collar is attached
to that base. Concatenating the radial paths with the collar fibres gives a
parametrization fixing the new base. The empty base is allowed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set Topology
open scoped unitInterval

namespace IsCone

variable {B X Y : Type*} [TopologicalSpace B] [TopologicalSpace X] [TopologicalSpace Y]

/-- A compact space indexing radial paths can be identified with their endpoints. -/
theorem of_parametrization [CompactSpace B] [T2Space X] (c : X) (e : B → X)
    (r : I × B → X) (hr : Continuous r)
    (h₀ : ∀ b, r (0, b) = c) (h₁ : ∀ b, r (1, b) = e b)
    (hn : ∀ t b, t ≠ 0 → r (t, b) ≠ c)
    (hi : ∀ t u a b, t ≠ 0 → u ≠ 0 → r (t, a) = r (u, b) → t = u ∧ a = b)
    (ho : ∀ x, x = c ∨ ∃ t b, r (t, b) = x) :
    IsCone (range e) := by
  have he : Continuous e :=
    (hr.comp (continuous_const.prodMk continuous_id)).congr h₁
  have hei : Function.Injective e := fun a b h ↦
    (hi 1 1 a b one_ne_zero one_ne_zero ((h₁ a).trans (h.trans (h₁ b).symm))).2
  let f : B ≃ₜ range e := (he.isClosedEmbedding hei).isEmbedding.toHomeomorph
  refine ⟨c, fun p ↦ r (p.1, f.symm p.2),
    hr.comp (continuous_fst.prodMk (f.symm.continuous.comp continuous_snd)),
    fun x ↦ h₀ _, fun x ↦ ?_, fun t x ↦ hn _ _, fun t u x y ht hu h ↦ ?_, fun x ↦ ?_⟩
  · exact (h₁ _).trans (congrArg Subtype.val (f.apply_symm_apply x))
  · exact (hi t u _ _ ht hu h).imp_right (fun hxy ↦ f.symm.injective hxy)
  · rcases ho x with h | ⟨t, b, h⟩
    · exact Or.inl h
    · exact Or.inr ⟨t, f b, by dsimp only; rw [f.symm_apply_apply, h]⟩

private def low (t : I) : I :=
  ⟨t.val / 2, div_nonneg t.property.1 zero_le_two, by linarith only [t.property.2]⟩

private def high (t : I) : I :=
  ⟨(t.val + 1) / 2, by linarith only [t.property.1], by linarith only [t.property.2]⟩

private theorem low_zero : low 0 = 0 := Subtype.ext (zero_div _)

private theorem split_interval (t : I) :
    (∃ u, t = low u) ∨ ∃ u, u ≠ 0 ∧ t = high u := by
  rcases le_or_gt (t : ℝ) (1 / 2) with h | h
  · let u : I := ⟨2 * t.val, by linarith only [t.property.1], by linarith only [h]⟩
    exact Or.inl ⟨u, Subtype.ext (by change t.val = 2 * t.val / 2; ring)⟩
  · let u : I := ⟨2 * t.val - 1, by linarith only [h], by linarith only [t.property.2]⟩
    have hu : 0 < 2 * t.val - 1 := by linarith only [h]
    exact Or.inr ⟨u, fun he ↦ hu.ne' (congrArg Subtype.val he),
      Subtype.ext (by change t.val = (2 * t.val - 1 + 1) / 2; ring)⟩

private theorem trans_low {x y z : X} (p : Path x y) (q : Path y z) (t : I) :
    (p.trans q) (low t) = p t := by
  have ht : (low t : ℝ) ≤ 1 / 2 := div_le_div_of_nonneg_right t.property.2 zero_le_two
  have he : 2 * (low t : ℝ) = (t : ℝ) := by change 2 * (t.val / 2) = _; ring
  rw [← Path.extend_apply _ (low t).property, Path.extend_trans_of_le_half _ _ ht, he,
    Path.extend_apply _ t.property]

private theorem trans_high {x y z : X} (p : Path x y) (q : Path y z) (t : I) :
    (p.trans q) (high t) = q t := by
  have ht : 1 / 2 ≤ (high t : ℝ) :=
    div_le_div_of_nonneg_right (le_add_of_nonneg_left t.property.1) zero_le_two
  have he : 2 * (high t : ℝ) - 1 = (t : ℝ) := by
    change 2 * ((t.val + 1) / 2) - 1 = _
    ring
  rw [← Path.extend_apply _ (high t).property, Path.extend_trans_of_half_le _ _ ht, he,
    Path.extend_apply _ t.property]

/-- Attach a product collar to a conical space, keeping the outer edge of
the collar as the new base. The collar may meet the old space only at its
initial edge. -/
theorem attach_collar [CompactSpace B] [T2Space Y] {e : B → X}
    (hs : IsCone (range e)) (he : Continuous e)
    (f : X → Y) (hf : Continuous f) (hfi : Function.Injective f)
    (g : I × B → Y) (hg : Continuous g) (hgi : Function.Injective g)
    (h₀ : ∀ b, g (0, b) = f (e b)) (hn : ∀ t b, t ≠ 0 → g (t, b) ∉ range f)
    (ho : ∀ y, y ∈ range f ∨ y ∈ range g) :
    IsCone (range fun b ↦ g (1, b)) := by
  obtain ⟨c, r, hr, r₀, r₁, rn, ri, ro⟩ := hs
  have hei : Function.Injective e := fun a b h ↦
    congrArg Prod.snd (hgi ((h₀ a).trans ((congrArg f h).trans (h₀ b).symm)))
  let k := rangeFactorization e
  have hk : Continuous k := he.rangeFactorization
  let p (b : B) : Path (f c) (f (e b)) :=
    { toFun := fun t ↦ f (r (t, k b))
      continuous_toFun := hf.comp (hr.comp (continuous_id.prodMk continuous_const))
      source' := congrArg f (r₀ _)
      target' := congrArg f (r₁ _) }
  let q (b : B) : Path (f (e b)) (g (1, b)) :=
    { toFun := fun t ↦ g (t, b)
      continuous_toFun := hg.comp (continuous_id.prodMk continuous_const)
      source' := h₀ b
      target' := rfl }
  let H : I × B → Y := fun t ↦ ((p t.2).trans (q t.2)) t.1
  have hH : Continuous H := by
    have hp : Continuous ↿p := hf.comp (hr.comp (continuous_snd.prodMk
      (hk.comp continuous_fst)))
    have hq : Continuous ↿q := hg.comp continuous_swap
    exact (Path.trans_continuous_family p hp q hq).comp continuous_swap
  have hl (t : I) (b : B) : H (low t, b) = f (r (t, k b)) := trans_low (p b) (q b) t
  have hh (t : I) (b : B) : H (high t, b) = g (t, b) := trans_high (p b) (q b) t
  refine of_parametrization (f c) _ H hH (fun _ ↦ Path.source _) (fun _ ↦ Path.target _)
    (fun t b ht ↦ ?_) (fun t u a b ht hu heq ↦ ?_) (fun y ↦ ?_)
  · rcases split_interval t with ⟨s, rfl⟩ | ⟨s, hs, rfl⟩
    · rw [hl]
      exact hfi.ne (rn _ _ fun he ↦ ht (he.symm ▸ low_zero))
    · rw [hh]
      exact fun he ↦ hn s b hs ⟨c, he.symm⟩
  · rcases split_interval t with ⟨s, rfl⟩ | ⟨s, hs, rfl⟩ <;>
      rcases split_interval u with ⟨v, rfl⟩ | ⟨v, hv, rfl⟩
    · rw [hl, hl] at heq
      obtain ⟨hsv, hab⟩ := ri s v _ _ (fun he ↦ ht (he.symm ▸ low_zero))
        (fun he ↦ hu (he.symm ▸ low_zero)) (hfi heq)
      exact ⟨congrArg low hsv, (rangeFactorization_injective.mpr hei) hab⟩
    · rw [hl, hh] at heq
      exact (hn v b hv ⟨_, heq⟩).elim
    · rw [hh, hl] at heq
      exact (hn s a hs ⟨_, heq.symm⟩).elim
    · rw [hh, hh] at heq
      exact ⟨congrArg high (congrArg Prod.fst (hgi heq)), congrArg Prod.snd (hgi heq)⟩
  · rcases ho y with ⟨x, rfl⟩ | ⟨⟨t, b⟩, rfl⟩
    · rcases ro x with hx | ⟨t, ⟨_, b, rfl⟩, hx⟩
      · exact Or.inl (congrArg f hx)
      · exact Or.inr ⟨low t, b, (hl t b).trans (congrArg f hx)⟩
    · exact Or.inr ⟨high t, b, hh t b⟩

end IsCone

end TopologyByExample.PL
