/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Theorems.SouslinPowers.Requirements

/-!
# Bounding the witnesses to reflection

Encode all finite tuples in the first uncountable ordinal.
At each height the tuples below it form a countable set, so one
can simultaneously bound their codes and a choice of coherent
extensions meeting the relation.

The original argument for pairs was written by Claude Opus 5.6 (Anthropic's AI model)
working under the direction of Deklan Webster.

Codex (OpenAI's AI model), working under the direction of David R. MacIver,
adapted that argument here to arbitrary finite tuples.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectivePowers

open Order

open OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {f : Ω → Row} {n : ℕ}

/-- Diamond need only guess subsets of the countable ordinals. -/
theorem coding : ∃ e : (Σ n, Fin n → Node) → Ω, Injective e := by
  have h₀ : Cardinal.aleph0 ≤ Cardinal.mk Ω := by
    change _ ≤ Cardinal.mk (RudinDowker.Index 0)
    rw [RudinDowker.cardinal_index]
    exact Cardinal.aleph0_le_aleph _
  have h : Cardinal.mk (Σ n, Fin n → Node) ≤ Cardinal.mk Ω := by
    rw [Cardinal.mk_sigma]
    refine (Cardinal.sum_le_mk_mul_iSup _).trans
      ((mul_le_mul' (Cardinal.mk_nat.le.trans h₀) (ciSup_le' ?_)).trans_eq
        (Cardinal.mul_eq_self h₀))
    intro m
    rw [Cardinal.mk_arrow,Cardinal.lift_id,Cardinal.lift_id,Cardinal.mk_fintype (Fin m),
      Cardinal.power_natCast]
    change Cardinal.mk (Ω × ℕ) ^ _ ≤ _
    rw [Cardinal.mk_prod,Cardinal.lift_id,Cardinal.lift_id,Cardinal.mk_nat,
      Cardinal.mul_aleph0_eq h₀]
    exact Cardinal.power_nat_le h₀
  obtain ⟨e⟩ := h
  exact ⟨e,e.injective⟩

/-- Above a given countable level, find a strict bound for all
codes and chosen witnesses over tuples of low nodes. -/
theorem bound (e : (Fin n → Node) → Ω) (R : Set (Fin n → Node)) (t : Ω) (f : Ω → Row) :
    ∃ s > t, ∀ u : Fin n → Node, (∀ i, (u i).1 ≤ t) →
      e u < s ∧ ∀ π : Fin n → ℕ,
        (∃ q, Coherent π q ∧ (∀ i, Le f (u i) (q i)) ∧ Meets f R q) →
        ∃ q, Coherent π q ∧ (∀ i, (q i).1 < s) ∧ (∀ i, Le f (u i) (q i)) ∧ Meets f R q := by
  classical
  let A := {u : Node | u.1 ≤ t}
  have hc : A.Countable := by
    have h : (Iic t).Countable := by
      rw [← insert_Iio]
      exact (to_countable (Iio t)).insert _
    refine (h.prod (countable_univ (α := ℕ))).mono ?_
    exact fun u hu ↦ ⟨hu,mem_univ _⟩
  have := hc.to_subtype
  let val (u : Fin n → A) (i) := (u i).val
  let H (u : Fin n → A) (π : Fin n → ℕ) (q : Fin n → Node) :=
    Coherent π q ∧ (∀ i, Le f (val u i) (q i)) ∧ Meets f R q
  let w (u : Fin n → A) (π : Fin n → ℕ) :=
    if h : ∃ q, H u π q then h.choose else val u
  let B := ⋃ u, ⋃ π, range (fun i ↦ (w u π i).1)
  have hb : B.Countable :=
    countable_iUnion fun _ ↦ countable_iUnion fun _ ↦ countable_range _
  obtain ⟨s,hs⟩ := OrdinalCombinatorics.exists_bound_of_countable
    ((hb.union (countable_range (e ∘ val))).insert t)
  refine ⟨s,hs (mem_insert _ _),fun u hu ↦ ?_⟩
  let v (i) : A := ⟨u i,hu i⟩
  refine ⟨hs (mem_insert_of_mem _ (.inr ⟨v,rfl⟩)),fun π h ↦ ?_⟩
  have he : ∃ q, H v π q := h
  have hw : H v π (w v π) := by
    rw [show w v π = he.choose from dite_eq_left he]
    exact he.choose_spec
  exact ⟨w v π,hw.1,fun i ↦ hs (mem_insert_of_mem _ (.inl
    (mem_iUnion₂.mpr ⟨v,π,mem_range_self i⟩))),hw.2⟩

/-- Closure points of an ordinal-valued function form a club. -/
theorem closed_club (φ : Ω → Ω) : IsClub {a : Ω | ∀ t < a, φ t < a} := by
  have : IsRegularCardinalOrder Ω := ⟨by
    rw [RudinDowker.cof_index 0,Cardinal.ord_aleph]
    exact (Ordinal.type_toType _).le⟩
  refine IsClub.diag ?_ fun t ↦ isClub_Ioi (φ t)
  rw [RudinDowker.cof_index 0,Nat.cast_zero,zero_add]
  exact Cardinal.aleph0_lt_aleph_one.ne'

end TopologyByExample.ProjectivePowers
