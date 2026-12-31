/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.RuleImage
public import TopologyByExample.Theorems.FixedPointFlatTranslation
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.Abel

/-!
# Linear projection of a finite family of flats

Project into a space of at least the given dimension bound. On
a dense open set every preimage on these flats comes from one
of finitely many affine sections. If the inequality is strict,
a dense open set misses the image altogether.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Module

namespace TopologyByExample.FixedPointIndex.Sweep

variable {X Y : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [FiniteDimensional ℝ X]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y] [FiniteDimensional ℝ Y]
  {S : Set X} {f : X → Y}

theorem generic_miss {M : Submodule ℝ Y} (a : Y) (hd : finrank ℝ M < finrank ℝ Y) :
    IsOpen {y | y - a ∉ M} ∧ Dense {y | y - a ∉ M} := by
  have hs : OnFlats (finrank ℝ M) {y | y - a ∈ M} :=
    OnFlats.of_submodule a le_rfl (fun _ h ↦ h)
  exact ⟨(M.isClosed_of_finiteDimensional.preimage (continuous_id.sub
    (continuous_const (y := a)))).isOpen_compl, hs.dense_compl hd⟩

theorem projection_flat (p : X →ₗ[ℝ] Y) (a : X) (M : Submodule ℝ X)
    (hd : finrank ℝ M ≤ finrank ℝ Y) :
    ∃ U : Set Y, IsOpen U ∧ Dense U ∧ ∃ b : (Y →ₗ[ℝ] X) × X,
      ∀ x, x - a ∈ M → p x ∈ U → x = b.1 (p x) + b.2 := by
  let q := p.comp M.subtype
  by_cases h : Surjective q
  · have he := hd.antisymm (LinearMap.finrank_le_finrank_of_surjective h)
    have hi := (LinearMap.injective_iff_surjective_of_finrank_eq_finrank he).mpr h
    let e := LinearEquiv.ofBijective q ⟨hi, h⟩
    let r := M.subtype.comp e.symm.toLinearMap
    refine ⟨univ, isOpen_univ, dense_univ, (r, a - r (p a)), fun x hx _ ↦ ?_⟩
    have hr : r (p (x - a)) = x - a :=
      congrArg Subtype.val (e.symm_apply_apply ⟨x - a, hx⟩)
    rw [map_sub, map_sub] at hr
    change x = r (p x) + (a - r (p a))
    rw [show r (p x) + (a - r (p a)) = r (p x) - r (p a) + a by abel, hr, sub_add_cancel]
  · have hl : finrank ℝ (LinearMap.range q) < finrank ℝ Y :=
      (LinearMap.range q).finrank_le.lt_of_ne fun e ↦
        h (LinearMap.range_eq_top.mp (Submodule.eq_top_of_finrank_eq e))
    obtain ⟨ho, hu⟩ := generic_miss (p a) hl
    refine ⟨_, ho, hu, (0, 0), fun x hx hy ↦ ?_⟩
    exact (hy ⟨⟨x - a, hx⟩, map_sub p x a⟩).elim

theorem projection_rules {k : ℕ} (hs : OnFlats k S) (p : X →ₗ[ℝ] Y)
    (hd : k ≤ finrank ℝ Y) :
    ∃ U : Set Y, IsOpen U ∧ Dense U ∧
      ∃ F : Set ((Y →ₗ[ℝ] X) × X), F.Finite ∧
        ∀ x ∈ S, p x ∈ U → ∃ b ∈ F, x = b.1 (p x) + b.2 := by
  obtain ⟨A, ha, hA, h⟩ := hs
  let := ha.to_subtype
  have hp := fun a : A ↦ projection_flat p a.val.1 a.val.2 ((hA _ a.property).trans hd)
  choose U ho hu b hb using hp
  refine ⟨_, isOpen_iInter_of_finite ho, dense_iInter_of_isOpen ho hu, _, finite_range b, ?_⟩
  intro x hx hy
  obtain ⟨a, ha, h⟩ := h x hx
  exact ⟨_, mem_range_self ⟨a, ha⟩, hb _ x h (mem_iInter.mp hy _)⟩

theorem projection_finite {k : ℕ} (hs : OnFlats k S) (p : X →ₗ[ℝ] Y)
    (hd : k ≤ finrank ℝ Y) :
    ∃ U : Set Y, IsOpen U ∧ Dense U ∧ ∀ y ∈ U, {x ∈ S | p x = y}.Finite := by
  obtain ⟨U, ho, hu, F, hF, hf⟩ := projection_rules hs p hd
  refine ⟨U, ho, hu, fun y hy ↦ (hF.image fun a ↦ a.1 y + a.2).subset ?_⟩
  rintro x ⟨hx, e⟩
  subst y
  obtain ⟨b, hb, h⟩ := hf x hx hy
  exact ⟨b, hb, h.symm⟩

end TopologyByExample.FixedPointIndex.Sweep
