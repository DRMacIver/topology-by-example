/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInflationActions
import TopologyByExample.Theorems.InseparableActions

/-!
# Small homeomorphism groups for spaces with indiscrete fibres

Only finitely many points may belong to nonsingleton fibres if there
are countably many homeomorphisms. The remaining part of the action
is determined by its projection to the base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Cardinal Function Set

namespace TopologyByExample.IndiscreteFibres

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

/-- The homeomorphisms of the base preserving the sizes. -/
abbrev Preserving (m : X → Cardinal.{u}) :=
  {d : X ≃ₜ X // ∀ x, m x = m (d x)}

variable [T0Space X] (h : IndiscreteFibres m p)

include h

private theorem projection :
    ∃ D : (Y ≃ₜ Y) → Preserving m, Surjective D ∧ ∀ e y, p (e y) = (D e).val (p y) := by
  choose d hd hm using h.descend
  refine ⟨fun e ↦ ⟨d e, hm e⟩, ?_, hd⟩
  rintro ⟨f, hf⟩
  obtain ⟨e, he, -⟩ := h.lift f hf
  refine ⟨e, Subtype.ext (Homeomorph.ext fun x ↦ ?_)⟩
  obtain ⟨y, rfl⟩ := h.surjective x
  exact (hd e y).symm.trans (he y)

private theorem small [CountableHomeomorphismGroup Y] :
    {y : Y | m (p y) ≠ 1}.Finite := by
  refine HomeoGroups.finite_inseparable_points.subset fun y hy ↦ ?_
  have : Nontrivial {z // p z = p y} :=
    not_subsingleton_iff_nontrivial.mp (mt (h.singleton_iff _).mpr hy)
  obtain ⟨z, hz⟩ := exists_ne (⟨y, rfl⟩ : {z // p z = p y})
  exact ⟨z, fun he ↦ hz (Subtype.ext he), h.inseparable_iff.mpr z.property.symm⟩

private theorem restrict :
    ∃ r : (Y ≃ₜ Y) → Preserving m × ({y // m (p y) ≠ 1} → {y // m (p y) ≠ 1}), Injective r := by
  obtain ⟨D, -, hd⟩ := h.projection
  let g (e : Y ≃ₜ Y) (y : {y // m (p y) ≠ 1}) : {y // m (p y) ≠ 1} :=
    ⟨e y, by rw [hd, ← (D e).property]; exact y.property⟩
  refine ⟨fun e ↦ (D e, g e), fun e f he ↦ Homeomorph.ext fun y ↦ ?_⟩
  have heq : D e = D f := congrArg Prod.fst he
  by_cases hy : m (p y) = 1
  · have hm : m (p (e y)) = 1 := by rw [hd, ← (D e).property, hy]
    have hh : p (f y) = p (e y) := by rw [hd, hd, heq]
    have := (h.singleton_iff _).mp hm
    exact congrArg Subtype.val (Subsingleton.elim (⟨e y, rfl⟩ : {z // p z = p (e y)}) ⟨f y, hh⟩)
  exact congrArg Subtype.val (congrFun (show g e = g f from congrArg Prod.snd he) ⟨y, hy⟩)

omit [T0Space X] in
private theorem support_iff :
    {y : Y | m (p y) ≠ 1}.Finite ↔ (∀ x, m x < ℵ₀) ∧ {x | m x ≠ 1}.Finite := by
  constructor
  · intro hs
    refine ⟨fun x ↦ ?_, (hs.image p).subset fun x hx ↦ ?_⟩
    · by_cases hx : m x = 1
      · rw [hx]
        exact one_lt_aleph0
      rw [← h.size, mk_lt_aleph0_iff]
      exact (hs.subset (show {y | p y = x} ⊆ _ from fun y hy ↦ by
        change p y = x at hy
        exact show m (p y) ≠ 1 by rw [hy]; exact hx)).to_subtype
    obtain ⟨y, rfl⟩ := h.surjective x
    exact ⟨y, hx, rfl⟩
  rintro ⟨hf, hs⟩
  have hp (x : X) : {y | p y = x}.Finite :=
    finite_coe_iff.mp (mk_lt_aleph0_iff.mp ((h.size x).trans_lt (hf x)))
  exact (hs.biUnion (fun x _ ↦ hp x)).subset fun y hy ↦ mem_iUnion₂.mpr ⟨p y, hy, rfl⟩

/-- Finiteness of the size-preserving group on the base, finite fibres,
and finitely many nonsingleton fibres characterize finiteness upstairs. -/
theorem finite_group_iff :
    FiniteHomeomorphismGroup Y ↔ Finite (Preserving m) ∧
      (∀ x, m x < ℵ₀) ∧ {x | m x ≠ 1}.Finite := by
  rw [← h.support_iff]
  constructor
  · intro hg
    have := hg.out
    have : CountableHomeomorphismGroup Y := ⟨inferInstance⟩
    obtain ⟨D, hs, -⟩ := h.projection
    exact ⟨Finite.of_surjective D hs, h.small⟩
  rintro ⟨hg, hs⟩
  have := hs.to_subtype
  obtain ⟨r, hr⟩ := h.restrict
  exact ⟨Finite.of_injective r hr⟩

/-- Countability differs only in the permitted size of the group on the base. -/
theorem countable_group_iff :
    CountableHomeomorphismGroup Y ↔ Countable (Preserving m) ∧
      (∀ x, m x < ℵ₀) ∧ {x | m x ≠ 1}.Finite := by
  rw [← h.support_iff]
  constructor
  · intro hg
    have := hg.out
    obtain ⟨D, hs, -⟩ := h.projection
    exact ⟨hs.countable, h.small⟩
  rintro ⟨hg, hs⟩
  have := hs.to_subtype
  obtain ⟨r, hr⟩ := h.restrict
  exact ⟨hr.countable⟩

/-- Finiteness and countability tests for the homeomorphism group. -/
theorem size_group :
    (FiniteHomeomorphismGroup Y ↔ Finite (Preserving m) ∧
      (∀ x, m x < ℵ₀) ∧ {x | m x ≠ 1}.Finite) ∧
    (CountableHomeomorphismGroup Y ↔ Countable (Preserving m) ∧
      (∀ x, m x < ℵ₀) ∧ {x | m x ≠ 1}.Finite) :=
  ⟨h.finite_group_iff, h.countable_group_iff⟩

end TopologyByExample.IndiscreteFibres
