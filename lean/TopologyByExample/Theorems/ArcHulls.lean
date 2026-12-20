/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Analysis.Real.Cardinality

/-!
# Cardinal control of arc-connected hulls

Fixing one arc between each pair and iterating the resulting operation
preserves every infinite cardinal bound at least the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal
open scoped unitInterval

namespace TopologyByExample.ArcConnectedSpace

universe u

variable {X : Type u} [TopologicalSpace X] [ArcConnectedSpace X]

/-- A nondegenerate arc-connected space contains at least continuum many points. -/
theorem continuum_le [Nontrivial X] : 𝔠 ≤ #X := by
  obtain ⟨x, y, h⟩ := exists_pair_ne X
  obtain ⟨p, hp⟩ := exists_arc x y h
  have hle := lift_mk_le'.mpr (show Nonempty (I ↪ X) from ⟨⟨p, hp.injective⟩⟩)
  simpa only [mk_unitInterval, lift_continuum, lift_uzero] using hle

omit [ArcConnectedSpace X] in
private theorem hull_step {κ : Cardinal.{u}} (hk : 𝔠 ≤ κ) (p : ∀ x y : X, Path x y)
    (A : Set X) (ha : #A ≤ κ) :
    #(range (fun a : A × A × I ↦ p a.1 a.2.1 a.2.2)) ≤ κ := by
  have hk' := aleph0_le_continuum.trans hk
  refine mk_range_le.trans ?_
  simp only [mk_prod, mk_unitInterval, lift_continuum, lift_uzero, lift_id]
  exact (mul_le_mul' ha ((mul_le_mul' ha hk).trans_eq (mul_eq_self hk'))).trans_eq
    (mul_eq_self hk')

/-- A subset of size at most κ in an arc-connected space lies in an arc-connected
subspace of size at most κ whenever κ is at least the continuum. -/
theorem exists_hull {κ : Cardinal.{u}} (hk : 𝔠 ≤ κ) (A : Set X) (ha : #A ≤ κ) :
    ∃ S : Set X, A ⊆ S ∧ ArcConnectedSpace S ∧ #S ≤ κ := by
  classical
  have lift (x y : X) : ∃ p : Path x y, x ≠ y → IsEmbedding p := by
    by_cases h : x = y
    · subst y
      exact ⟨Path.refl x, fun h ↦ (h rfl).elim⟩
    obtain ⟨p, hp⟩ := exists_arc x y h
    exact ⟨p, fun _ ↦ hp⟩
  choose p hp using lift
  let step (B : Set X) := range (fun a : B × B × I ↦ p a.1 a.2.1 a.2.2)
  let S : ℕ → Set X := Nat.rec A (fun _ ↦ step)
  have inc : Monotone S := by
    apply monotone_nat_of_le_succ
    intro n x hx
    exact ⟨(⟨x, hx⟩, ⟨x, hx⟩, 0), (p x x).source⟩
  have size (n : ℕ) : #↥(S n) ≤ κ := by
    induction n with
    | zero => exact ha
    | succ n ih => exact hull_step hk p (S n) ih
  refine ⟨⋃ n, S n, subset_iUnion S 0, ⟨?_⟩, ?_⟩
  · intro x y hxy
    obtain ⟨i, hi⟩ := mem_iUnion.mp x.property
    obtain ⟨j, hj⟩ := mem_iUnion.mp y.property
    let n := max i j
    have hx : x.val ∈ S n := inc (le_max_left i j) hi
    have hy : y.val ∈ S n := inc (le_max_right i j) hj
    have hm (t : I) : p x y t ∈ ⋃ n, S n :=
      mem_iUnion.mpr ⟨n + 1, (⟨x.val, hx⟩, ⟨y.val, hy⟩, t), rfl⟩
    refine ⟨⟨⟨fun t ↦ ⟨p x y t, hm t⟩, (p x y).continuous.subtype_mk hm⟩,
      Subtype.ext (p x y).source, Subtype.ext (p x y).target⟩, ?_⟩
    exact (hp x y (fun h ↦ hxy (Subtype.ext h))).codRestrict _ hm
  · have h := mk_iUnion_le_lift S
    simp only [lift_uzero, mk_denumerable, lift_aleph0] at h
    have hκ := aleph0_le_continuum.trans hk
    exact h.trans ((mul_le_mul' hκ (ciSup_le size)).trans_eq (mul_eq_self hκ))

/-- A closed copy of a space of size at least the continuum stays closed
in an arc-connected subspace of that same size. -/
theorem exists_closed_hull {Y : Type u} [TopologicalSpace Y] {f : Y → X}
    (hf : IsClosedEmbedding f) (hY : 𝔠 ≤ #Y) :
    ∃ S : Set X, ArcConnectedSpace S ∧ #S = #Y ∧
      ∃ g : Y → S, IsClosedEmbedding g ∧ (Subtype.val ∘ g) = f := by
  obtain ⟨S, hs, ha, hle⟩ := exists_hull hY (range f) mk_range_le
  let g : Y → S := fun y ↦ ⟨f y, hs (mem_range_self y)⟩
  have hg : IsClosedEmbedding g := IsClosedEmbedding.of_comp IsEmbedding.subtypeVal hf
  exact ⟨S, ha, hle.antisymm (mk_le_of_injective hg.injective), g, hg, rfl⟩

end TopologyByExample.ArcConnectedSpace
