/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DescendingSpheres

/-!
# Relative local contractions in the descending two-spheres

On the `n`th tail, lower each of the later chain points one step and then
move it to the marked vertex at its new level. This deforms the identity
and moves the next tail entirely above `p`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology ContinuousMap

namespace TopologyByExample.DescendingSpheres

open Point SpecializationContractions

private def shift (n : ℕ) : Point → Point
  | r i => if n < i then r (i - 1) else r i
  | x => x

/-- Move later chain points to marked vertices one level lower. -/
@[expose] def cross (n : ℕ) : Point → Point
  | r i => if n < i then vertex (i - 1) false false else r i
  | x => x

private theorem shift_cont (n : ℕ) : Continuous (shift n) := by
  apply continuous_def.mpr
  intro U hu
  refine ⟨fun x hx y h ↦ hu.1 _ hx _ ?_, fun hp ↦ ?_⟩
  · cases x <;> cases y <;> simp only [shift, below] at h ⊢ <;> grind [below]
  obtain ⟨m, hm⟩ := hu.2 hp
  refine ⟨max n m + 1, ?_⟩
  change shift n (r _) ∈ U
  rw [shift, ite_eq_left (Nat.lt_succ_of_le (le_max_left _ _))]
  exact hu.1 _ hm _ (le_max_right _ _)

private theorem cross_cont (n : ℕ) : Continuous (cross n) := by
  apply continuous_def.mpr
  intro U hu
  refine ⟨fun x hx y h ↦ hu.1 _ hx _ ?_, fun hp ↦ ?_⟩
  · cases x <;> cases y <;> simp only [cross, below] at h ⊢ <;> grind [below]
  exact ⟨n + 1, by
    change cross n (r (n + 1)) ∈ U
    rw [cross, ite_eq_left (Nat.lt_succ_self _)]
    exact hu.1 p hp _ trivial⟩

private theorem shift_mem (n : ℕ) (x : tail n) : shift n x.val ∈ tail n := by
  rcases x with ⟨_ | i | _, hx⟩
  · exact p_mem n
  · by_cases hi : n < i
    · rw [shift, ite_eq_left hi]
      exact fun j he ↦ r.inj he ▸ Nat.le_sub_one_of_lt hi
    rw [shift, ite_eq_right hi]
    exact hx
  exact fun _ h ↦ by contradiction

private theorem cross_mem (n : ℕ) (x : tail n) : cross n x.val ∈ tail n := by
  rcases x with ⟨_ | i | _, hx⟩
  · exact p_mem n
  · by_cases hi : n < i
    · rw [cross, ite_eq_left hi]
      exact fun _ h ↦ by contradiction
    rw [cross, ite_eq_right hi]
    exact hx
  exact fun _ h ↦ by contradiction

/-- The crossing restricted to a self-map of the tail. -/
def crossMap (n : ℕ) : C(tail n, tail n) :=
  ⟨fun x ↦ ⟨cross n x.val, cross_mem n x⟩,
    ((cross_cont n).comp continuous_subtypeVal).subtype_mk _⟩

theorem crossMap_apply (n : ℕ) (x : tail n) : (crossMap n x).val = cross n x.val := by rfl

/-- On a whole tail the crossing map is homotopic to the identity. -/
theorem homotopic_cross (n : ℕ) :
    (ContinuousMap.id (tail n)).Homotopic (crossMap n) := by
  let s : C(tail n, tail n) := ⟨fun x ↦ ⟨shift n x.val, shift_mem n x⟩,
    ((shift_cont n).comp continuous_subtypeVal).subtype_mk _⟩
  have hs : (ContinuousMap.id (tail n)).Homotopic s := by
    apply homotopic_of_specializes
    intro x
    refine (subtype_specializes_iff _ _).mpr (specializes_iff.mpr ?_)
    change below (shift n x.val) x.val
    cases x.val with
    | r i =>
      rw [shift]
      split
      · exact Nat.sub_le i 1
      exact below_refl _
    | _ => exact below_refl _
  refine hs.trans (Homotopic.symm (homotopic_of_specializes ?_))
  intro x
  refine (subtype_specializes_iff _ _).mpr (specializes_iff.mpr ?_)
  change below (shift n x.val) (cross n x.val)
  cases x.val with
  | r i => rw [shift, cross]; split <;> exact le_rfl
  | _ => exact below_refl _

/-- The inclusion of the next tail into this one. -/
theorem tail_succ_subset (n : ℕ) : tail (n + 1) ⊆ tail n :=
  fun _ hx i hi ↦ (Nat.le_succ n).trans (hx i hi)

/-- The inclusion of the next tail contracts inside the current tail. -/
theorem tail_nullhomotopic (n : ℕ) :
    (ContinuousMap.inclusion (tail_succ_subset n)).Nullhomotopic := by
  let f := ContinuousMap.inclusion (tail_succ_subset n)
  refine ⟨⟨p, p_mem n⟩, ((homotopic_cross n).comp (Homotopic.refl f)).trans ?_⟩
  apply homotopic_of_specializes
  rintro ⟨x, hx⟩
  refine (subtype_specializes_iff _ _).mpr (specializes_iff.mpr ?_)
  change below p (cross n x)
  cases x with
  | r i => rw [cross, ite_eq_left (show n < i from hx i rfl)]; trivial
  | _ => trivial

/-- Every neighbourhood contains one that contracts in it. -/
theorem lc : LocallyContractibleSpace Point := by
  intro x U hu
  by_cases he : x = p
  · subst x
    obtain ⟨n, hn⟩ := tail_sub hu
    exact ⟨_, (tail_succ_subset n).trans hn, (tail_open _).mem_nhds (p_mem _),
      (tail_nullhomotopic n).comp_right (ContinuousMap.inclusion hn)⟩
  have := cone_contractible x
  exact ⟨_, cone_sub hu, (cone_open he).mem_nhds (below_refl _),
    (id_nullhomotopic _).comp_right (ContinuousMap.inclusion (cone_sub hu))⟩

end TopologyByExample.DescendingSpheres
