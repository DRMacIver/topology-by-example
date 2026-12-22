/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBottomBlockArcs
import all TopologyByExample.Theorems.ProjectionGroups

/-!
# Homeomorphisms of the marked star

A homeomorphism preserves the sizes of the indistinguishability
classes, so fixes the hub in the quotient. Each arm maps into one arm.
The marks at rational heights determine the arm and those heights,
and continuity fixes the remaining heights. Every open set is therefore
invariant, so every compact-open test on homeomorphisms is constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.IndependentProjection

namespace Block

open Space

private def desc (e : Marked ≃ₜ Marked) (x : Space) : Space := proj (e (sheet false x))

private theorem desc_cont (e : Marked ≃ₜ Marked) : Continuous (desc e) :=
  induces.continuous.comp (e.continuous.comp (sheet_embed false).continuous)

private theorem eq_proj (x y : Marked) : proj x = proj y ↔ Inseparable x y := by
  rw [← induces.inseparable_iff, inseparable_iff_eq]

private theorem desc_proj (e : Marked ≃ₜ Marked) (x : Marked) :
    desc e (proj x) = proj (e x) :=
  (eq_proj _ _).mpr (((eq_proj (sheet false (proj x)) x).mp rfl).map e.continuous)

private def fibre (x : Space) : Fin (width x) ≃ {z : Marked // proj z = x} :=
  Equiv.ofBijective (fun m ↦ ⟨⟨x, m⟩, rfl⟩) (by
    constructor
    · intro m n h
      exact Fin.ext (congrArg (fun z : {z : Marked // proj z = x} ↦ z.val.2.val) h)
    rintro ⟨⟨y, m⟩, hy⟩
    change y = x at hy
    subst y
    exact ⟨m, rfl⟩)

private theorem desc_width (e : Marked ≃ₜ Marked) (x : Space) : width x = width (desc e x) := by
  let g : {z : Marked // proj z = x} ≃ {z : Marked // proj z = desc e x} :=
    Equiv.subtypeEquiv e.toEquiv (by
      intro z
      change proj z = x ↔ proj (e z) = desc e x
      constructor
      · intro h
        rw [← desc_proj, h]
      intro h
      have hs := congrArg (desc e.symm) h
      unfold desc at hs
      change desc e.symm (proj (e z)) = desc e.symm (proj (e (sheet false x))) at hs
      simpa only [desc_proj, Homeomorph.symm_apply_apply, proj_sheet] using hs)
  simpa only [Fintype.card_fin] using
    Fintype.card_congr ((fibre x).trans (g.trans (fibre (desc e x)).symm))

private theorem desc_arm (e : Marked ≃ₜ Marked) (i : Index) (t : ℝ) :
    ∃ j u, desc e (arm i t) = arm j u := by
  have h := arm_width i t
  rw [desc_width e] at h
  cases he : desc e (arm i t) with
  | hub =>
    rw [he] at h
    exact (by decide : ¬ (3 : ℕ) ≤ 2) h |>.elim
  | arm j u => exact ⟨j, u, rfl⟩

private theorem same_arm (e : Marked ≃ₜ Marked) (i : Index) :
    ∃ j, ∀ t, ∃ u, desc e (arm i t) = arm j u := by
  obtain ⟨j, u, hu⟩ := desc_arm e i 0
  let g := desc e ∘ arm i
  have hc := (desc_cont e).comp (arm_cont i)
  have h : IsClopen (g ⁻¹' range (arm j)) := by
    refine ⟨isOpen_compl_iff.mp ?_, (arm_embed j).isOpen_range.preimage hc⟩
    apply isOpen_iff_forall_mem_open.mpr
    intro t ht
    obtain ⟨k, v, hv⟩ := desc_arm e i t
    have hk : j ≠ k := fun he ↦ ht ⟨v, by rw [he]; exact hv.symm⟩
    refine ⟨g ⁻¹' range (arm k), ?_, (arm_embed k).isOpen_range.preimage hc, v, hv.symm⟩
    rintro s ⟨a, ha⟩ ⟨b, hb⟩
    exact hk (arm.inj (hb.trans ha.symm)).1
  have he := h.eq_univ ⟨0, u, hu.symm⟩
  refine ⟨j, fun t ↦ ?_⟩
  obtain ⟨v, hv⟩ := show t ∈ g ⁻¹' range (arm j) by rw [he]; trivial
  exact ⟨v, hv.symm⟩

private theorem desc_fixed (e : Marked ≃ₜ Marked) (x : Space) : desc e x = x := by
  cases x with
  | hub =>
    have hw := desc_width e hub
    cases he : desc e hub with
    | hub => rfl
    | arm i t =>
      have ha := arm_width i t
      rw [he] at hw
      change 2 = width (arm i t) at hw
      omega
  | arm i t =>
    obtain ⟨j, hj⟩ := same_arm e i
    have rat (q : ℚ) :
        desc e (arm i q) = arm j q ∧ ((q : ℝ) < code i ↔ (q : ℝ) < code j) := by
      obtain ⟨u, hu⟩ := hj q
      have h := desc_width e (arm i q)
      rw [hu] at h
      obtain ⟨ht, he⟩ := width_rat_eq h
      exact ⟨hu.trans (congrArg (arm j) ht.symm), he⟩
    have he : i = j := by
      apply code.injective
      rcases lt_trichotomy (code i) (code j) with h | h | h
      · obtain ⟨q, h₁, h₂⟩ := exists_rat_btwn h
        exact (h₁.not_gt ((rat q).2.mpr h₂)).elim
      · exact h
      obtain ⟨q, h₁, h₂⟩ := exists_rat_btwn h
      exact (h₁.not_gt ((rat q).2.mp h₂)).elim
    subst j
    have heq : desc e ∘ arm i = arm i :=
      Rat.denseRange_cast.equalizer ((desc_cont e).comp (arm_cont i)) (arm_cont i)
        (funext fun q ↦ (rat q).1)
    exact congrFun heq t

theorem proj_fixed (e : Marked ≃ₜ Marked) (z : Marked) : proj (e z) = proj z :=
  (desc_proj e z).symm.trans (desc_fixed e _)

attribute [local instance] compactOpenHomeoTopology

private theorem all_tend {A : Type} {l : Filter A} {f : A → (Marked ≃ₜ Marked)}
    {h : Marked ≃ₜ Marked} : Tendsto f l (𝓝 h) := by
  apply tendsto_iff.mpr
  intro K _ U hu hs
  obtain ⟨V, _, rfl⟩ := induces.isOpen_iff.mp hu
  exact Eventually.of_forall fun a z hz ↦ by
    simpa only [mem_preimage, proj_fixed] using hs hz

theorem marked_group : CompactOpenHomeoGroup Marked :=
  ⟨continuous_iff_continuousAt.mpr fun _ ↦ all_tend,
    continuous_iff_continuousAt.mpr fun _ ↦ all_tend⟩

open Cardinal in
theorem base (k : ℕ) (hk : k = 14 ∨ k = 23) : Bottom.Base Marked [5, k, 17] := by
  refine ⟨iff_of_true extended_arcs ?_, marked_radial, iff_of_true marked_alpha ?_,
    iff_of_true (marked_size.trans_lt (cantor _)) ?_, iff_of_false marked_not_weight (by simp),
    marked_baire, iff_of_true marked_pi ?_, induces.completelyNormalSpace, marked_dim, marked_group⟩
  all_goals simp; omega

end Block

/-- Open extension of the marked star with countable exceptions per block. -/
theorem inputs_bottomBlock : Inputs (Generators.changes [5, 14, 17]) :=
  (Block.base 14 (.inl rfl)).openInputs (by decide) (by decide) (by simp)

/-- A sphere at the focal point of the extended marked star. -/
theorem inputs_bottomBlockSphere : Inputs (Generators.changes [5, 17, 23]) := by
  rw [show Generators.changes [5, 17, 23] = Generators.changes [5, 23, 17] by
    funext i; simp [Generators.changes, or_comm]]
  exact (Block.base 23 (.inr rfl)).tagInputs (by decide) (by decide) (by simp)

end TopologyByExample.IndependentProjection
