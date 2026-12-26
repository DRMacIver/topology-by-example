/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DescendingSpheresLC
public import TopologyByExample.Spaces.LeafBundle003
import Mathlib.Tactic.FinCases

/-!
# A six-point retract of each neighbourhood

At the first chain point in the neighbourhood, use the four vertices of
that level and the two points below them. Collapse earlier levels to the
limit point, and later levels to the marked vertex. On each basic tail
the resulting retraction is a homotopy equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology ContinuousMap

namespace TopologyByExample.DescendingSpheres

open Point McCordSixPointTwoSphere

private def sectionAt (n : ℕ) (s : Space) : Point :=
  if s.level = 0 then (if s.side then r n else p)
  else vertex n (decide (s.level = 2)) s.side

private theorem section_mono (n : ℕ) {s t : Space} (h : s ≤ t) :
    below (sectionAt n s) (sectionAt n t) := by
  rcases h with rfl | h
  · exact below_refl _
  rcases s with ⟨i, a⟩
  rcases t with ⟨j, b⟩
  change i < j at h
  have hi : i = 0 ∨ i = 1 := by omega
  have hj : j ≠ 0 := by omega
  rcases hi with rfl | rfl
  · cases a <;> simp [sectionAt, hj, below]
  have : j = 2 := by omega
  subst j
  simp [sectionAt, below]

private theorem continuous_section (n : ℕ) : Continuous (sectionAt n) := by
  apply continuous_def.mpr
  intro U hu
  exact McCordSixPointTwoSphere.isOpen_iff.mpr
    (fun _ _ h hx ↦ hu.1 _ hx _ (section_mono n h))

private theorem section_cases (n : ℕ) (s : Space) :
    sectionAt n s = r n ∨ sectionAt n s ⤳ p := by
  unfold sectionAt
  split
  · split
    · exact .inl rfl
    exact .inr specializes_rfl
  exact .inr (specializes_iff.mpr trivial)

private def collapse (n : ℕ) : Point → Space
  | p => ⟨0, false⟩
  | r i => if i = n then ⟨0, true⟩ else ⟨1, false⟩
  | vertex i a b =>
    if i < n then ⟨0, false⟩ else if i = n then ⟨if a then 2 else 1, b⟩ else ⟨1, false⟩

private theorem leftInverse (n : ℕ) : Function.LeftInverse (collapse n) (sectionAt n) := by
  rintro ⟨i, b⟩
  fin_cases i <;> cases b <;> simp [sectionAt, collapse]

private theorem collapse_mono {n : ℕ} {x y : Point} (hx : x ∈ tail n) (h : below x y) :
    collapse n x ≤ collapse n y := by
  change collapse n x = collapse n y ∨ (collapse n x).level < (collapse n y).level
  cases x <;> cases y <;> simp [below, tail, collapse] at hx h ⊢ <;> grind

private theorem continuous_collapse {n : ℕ} {U : Set Point} (hu : U ⊆ tail n) :
    Continuous (fun x : U ↦ collapse n x.val) := by
  apply continuous_def.mpr
  intro V hv
  have hup := McCordSixPointTwoSphere.isOpen_iff.mp hv
  have ho : IsOpen (tail n ∩ collapse n ⁻¹' V) := by
    refine ⟨fun x hx y h ↦ ⟨tail_upper hx.1 h, hup (collapse_mono hx.1 h) hx.2⟩, fun hp ↦ ?_⟩
    refine ⟨n + 1, by simp [tail], ?_⟩
    change collapse n (r (n + 1)) ∈ V
    rw [collapse, ite_eq_right (Nat.succ_ne_self _)]
    exact hup (show (⟨0, false⟩ : Space) ≤ ⟨1, false⟩ from .inr (by decide)) hp.2
  convert ho.preimage (continuous_subtypeVal (p := fun x ↦ x ∈ U)) using 1
  ext x
  exact ⟨fun h ↦ ⟨hu x.property, h⟩, fun h ↦ h.2⟩

private theorem below_cross (n : ℕ) (x : Point) (hx : x ∈ tail n) :
    below (sectionAt n (collapse n x)) (cross n x) := by
  cases x with
  | p => simp [sectionAt, collapse, cross, below]
  | r i =>
    have hi := hx i rfl
    rcases hi.eq_or_lt with rfl | h
    · simp [sectionAt, collapse, cross, below]
    simp [sectionAt, collapse, cross, below, h, h.ne']
    omega
  | vertex i a b =>
    rcases lt_trichotomy i n with h | rfl | h
    · simp [sectionAt, collapse, cross, below, h]
    · cases a <;> simp [sectionAt, collapse, cross, below]
    simp [sectionAt, collapse, cross, below, h, h.ne', h.not_gt]

private theorem section_mem {U : Set Point} (hu : U ∈ 𝓝 p) {n : ℕ}
    (hn : r n ∈ U) (s : Space) : sectionAt n s ∈ U :=
  (section_cases n s).elim (fun h ↦ h.symm ▸ hn) (fun h ↦ mem_of_mem_nhds (h hu))

/-- Each basic neighbourhood has the homotopy type of McCord's six-point two-sphere. -/
theorem tail_equiv (n : ℕ) : Nonempty (HomotopyEquiv (tail n) Space) := by
  have hm := section_mem ((tail_open n).mem_nhds (p_mem n)) (n := n) (by simp [tail])
  let j : C(Space, tail n) := ⟨fun a ↦ ⟨_, hm a⟩, (continuous_section n).subtype_mk hm⟩
  let q : C(tail n, Space) := ⟨_, continuous_collapse (n := n) (Subset.refl _)⟩
  refine ⟨⟨q, j, ?_, ?_⟩⟩
  · refine ((homotopic_cross n).trans
      (SpecializationContractions.homotopic_of_specializes ?_)).symm
    intro x
    apply (subtype_specializes_iff _ _).mpr
    rw [crossMap_apply]
    exact specializes_iff.mpr (below_cross n x.val x.property)
  rw [show q.comp j = ContinuousMap.id Space from ContinuousMap.ext (leftInverse n)]

/-- There is a six-point retract even for neighbourhoods which are not open.
Only one point of its image need fail to specialise to the limit point. -/
theorem sphere_retract (U : Set Point) (hu : U ∈ 𝓝 p) :
    ∃ i : C(Space, U), ∃ q : C(U, Space), Function.LeftInverse q i ∧
      ∃ x ∈ U, ∀ a, (i a).val = x ∨ (i a).val ⤳ p := by
  classical
  obtain ⟨m, hm⟩ := tail_sub hu
  have he : ∃ n, r n ∈ U := ⟨m, hm (by simp [tail])⟩
  let n := Nat.find he
  have hn : r n ∈ U := Nat.find_spec he
  have hs : U ⊆ tail n := by
    intro x hx i hi
    subst x
    exact Nat.find_min' he hx
  have hi := section_mem hu hn
  exact ⟨⟨fun a ↦ ⟨_, hi a⟩, (continuous_section n).subtype_mk hi⟩,
    ⟨_, continuous_collapse hs⟩, leftInverse n, r n, hn, section_cases n⟩

end TopologyByExample.DescendingSpheres
