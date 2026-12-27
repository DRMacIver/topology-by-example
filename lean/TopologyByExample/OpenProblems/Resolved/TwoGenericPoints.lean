/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Theorems.FiniteCovers
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# A separable P-space that is not locally contractible

Add two open points `e₁`, `e₂` to a discrete uncountable set with one limit point `∞`, whose
neighbourhoods have countable complement, and let every open set that meets the old space contain
both. This is a separable P-space. An open neighbourhood of `∞` contains an old isolated point `r`.
Sending `e₁`, `e₂` and `r` to three points of the pseudocircle and everything else to the fourth
gives a retraction onto the pseudocircle, which is not contractible.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TwoGenericPoints

/-- Two generic points, a point at infinity, and the real numbers. -/
private inductive Space : Type
  | gen (b : Bool)
  | inf
  | real (x : ℝ)

open Space

private instance : TopologicalSpace Space where
  IsOpen U := (inf ∈ U → (∀ b, gen b ∈ U) ∧ {x | real x ∉ U}.Countable) ∧
    ∀ x, real x ∈ U → ∀ b, gen b ∈ U
  isOpen_univ := ⟨fun _ ↦ ⟨fun _ ↦ trivial, by simp⟩, fun _ _ _ ↦ trivial⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun h ↦ ⟨fun b ↦ ⟨(hU.1 h.1).1 b, (hV.1 h.2).1 b⟩, ?_⟩,
      fun x hx b ↦ ⟨hU.2 x hx.1 b, hV.2 x hx.2 b⟩⟩
    refine ((hU.1 h.1).2.union (hV.1 h.2).2).mono fun x hx ↦ ?_
    by_contra hn
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hn
    exact hx hn
  isOpen_sUnion S hS := by
    refine ⟨fun ⟨U, hU, h⟩ ↦ ⟨fun b ↦ ⟨U, hU, ((hS U hU).1 h).1 b⟩, ?_⟩,
      fun x ⟨U, hU, h⟩ b ↦ ⟨U, hU, (hS U hU).2 x h b⟩⟩
    refine Countable.mono ?_ ((hS U hU).1 h).2
    exact fun x hx hxU ↦ hx ⟨U, hU, hxU⟩

private theorem isOpen_iff {U : Set Space} : IsOpen U ↔
    (inf ∈ U → (∀ b, gen b ∈ U) ∧ {x | real x ∉ U}.Countable) ∧
      ∀ x, real x ∈ U → ∀ b, gen b ∈ U := Iff.rfl

private instance : PSpace Space where
  isOpen_of_isGδ := by
    rintro _ ⟨T, hT, hc, rfl⟩
    refine isOpen_iff.2 ⟨fun h ↦ ⟨fun b U hU ↦ ((hT U hU).1 (h U hU)).1 b, ?_⟩,
      fun x h b U hU ↦ (hT U hU).2 x (h U hU) b⟩
    refine (hc.biUnion fun U hU ↦ ((hT U hU).1 (h U hU)).2).mono fun x hx ↦ ?_
    simp only [mem_ofPred_eq, mem_sInter, not_forall] at hx
    obtain ⟨U, hU, hxU⟩ := hx
    exact mem_iUnion₂.2 ⟨U, hU, hxU⟩

private instance : SeparableSpace Space := by
  refine ⟨range gen, countable_range _, fun x ↦ mem_closure_iff.2 fun U hU hx ↦ ?_⟩
  suffices ∃ b, gen b ∈ U from this.imp' gen fun b hb ↦ ⟨hb, mem_range_self b⟩
  cases x with
  | gen b => exact ⟨b, hx⟩
  | inf => exact ⟨true, ((isOpen_iff.1 hU).1 hx).1 _⟩
  | real x => exact ⟨true, (isOpen_iff.1 hU).2 x hx _⟩

open scoped Classical in
/-- The retraction onto the pseudocircle that isolates the real number `r`. -/
private noncomputable def ret (r : ℝ) : Space → Pseudocircle
  | gen true => .b₀
  | gen false => .b₁
  | inf => .a₁
  | real x => if x = r then .a₀ else .a₁

/-- The four points of the pseudocircle in the space. -/
private def sec (r : ℝ) : Pseudocircle → Space
  | .b₀ => gen true
  | .b₁ => gen false
  | .a₁ => inf
  | .a₀ => real r

private theorem low_le {x : Pseudocircle} (hx : Pseudocircle.IsLow x) (r : ℝ) (b : Bool) :
    x ≤ ret r (gen b) := by
  cases b <;> exact Or.inr ⟨hx, id⟩

private theorem continuous_ret (r : ℝ) : Continuous (ret r) := by
  refine continuous_def.2 fun V hV ↦ isOpen_iff.2 ?_
  have hV := Pseudocircle.isOpen_iff.1 hV
  refine ⟨fun h ↦ ⟨fun b ↦ hV (low_le (x := .a₁) trivial r b) h, ?_⟩, fun x h b ↦ ?_⟩
  · refine (countable_singleton r).mono fun x hx ↦ ?_
    by_contra hne
    refine hx ?_
    change (if x = r then Pseudocircle.a₀ else .a₁) ∈ V
    rw [ite_eq_right (show ¬x = r from hne)]
    exact h
  · refine hV (low_le ?_ r b) h
    change Pseudocircle.IsLow (if x = r then Pseudocircle.a₀ else .a₁)
    split_ifs <;> trivial

private theorem continuous_sec (r : ℝ) : Continuous (sec r) := by
  refine continuous_def.2 fun V hV ↦ Pseudocircle.isOpen_iff.2 fun x y hxy hx ↦ ?_
  rcases hxy with rfl | ⟨hx', hy⟩
  · exact hx
  have hg : ∀ b, gen b ∈ V := by
    cases x with
    | a₀ => exact (isOpen_iff.1 hV).2 r hx
    | a₁ => exact ((isOpen_iff.1 hV).1 hx).1
    | b₀ => exact hx'.elim
    | b₁ => exact hx'.elim
  cases y with
  | a₀ => exact (hy trivial).elim
  | a₁ => exact (hy trivial).elim
  | b₀ => exact hg _
  | b₁ => exact hg _

private theorem ret_sec (r : ℝ) (x : Pseudocircle) : ret r (sec r x) = x := by
  cases x <;> simp [ret, sec]

private theorem not_contractible : ¬ContractibleSpace Pseudocircle := fun _ ↦
  Pseudocircle.not_finite ⟨fun _ ↦ inferInstance⟩

private theorem not_locallyContractible : ¬LocalHomotopy.LocalContractible Space := by
  intro h
  obtain ⟨s, hs, ho, -, hc⟩ := h inf univ univ_mem
  have hinf : inf ∈ s := mem_of_mem_nhds hs
  obtain ⟨hg, hcount⟩ := (isOpen_iff.1 ho).1 hinf
  obtain ⟨r, hr⟩ : ∃ r, real r ∈ s := by
    by_contra! h
    exact not_countable_univ (hcount.mono fun x _ ↦ h x)
  have hsec (x : Pseudocircle) : sec r x ∈ s := by
    cases x with
    | a₀ => exact hr
    | a₁ => exact hinf
    | b₀ => exact hg _
    | b₁ => exact hg _
  let i : C(Pseudocircle, s) := ⟨fun x ↦ ⟨sec r x, hsec x⟩, (continuous_sec r).subtype_mk _⟩
  let q : C(s, Pseudocircle) := ⟨fun x ↦ ret r x, (continuous_ret r).comp continuous_subtypeVal⟩
  have hid : q.comp ((ContinuousMap.id s).comp i) = ContinuousMap.id Pseudocircle :=
    ContinuousMap.ext (ret_sec r)
  apply not_contractible
  rw [contractible_iff_id_nullhomotopic, ← hid]
  exact ((id_nullhomotopic s).comp_left i).comp_right q

open FrontierMined in
/-- A separable P-space need not be locally contractible. -/
theorem op11370 : RankedTriple0529 :=
  ⟨Space, inferInstance, not_locallyContractible, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.TwoGenericPoints
