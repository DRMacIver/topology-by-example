/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic

/-!
# Three mutually complementary topologies

The catalogue suggests the partitions of a three-element set into two blocks.
Any two partitions separate points and generate the discrete topology. Together
their non-singleton blocks connect all points, so common opens are trivial.
Any fourth complement could have no distinct comparable points in its
specialization preorder, so by finiteness would be discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Topology TopologicalSpace Filter Set

namespace TopologyByExample.OpenProblems.Resolved.WatsonThreePoints

open Opit1SetTheoretic

private abbrev X := Fin 3

private abbrev part (i : X) : TopologicalSpace X where
  IsOpen s := ∀ a b : X, a ≠ i → b ≠ i → a ∈ s → b ∈ s
  isOpen_univ := fun _ _ _ _ _ ↦ trivial
  isOpen_inter _ _ hs ht a b ha hb h := ⟨hs a b ha hb h.1, ht a b ha hb h.2⟩
  isOpen_sUnion _ hs a b ha hb h := by
    obtain ⟨s, hu, hx⟩ := mem_sUnion.mp h
    exact mem_sUnion.mpr ⟨s, hu, hs s hu a b ha hb hx⟩

private theorem discrete (t : TopologicalSpace X)
    (h : ∀ x y : X, pure x ≤ @nhds X t y → x = y) : t = ⊥ := by
  let _ := t
  have _ : T1Space X := t1Space_iff_specializes_imp_eq.mpr
    fun x y hxy ↦ h x y hxy.pure_le_nhds
  exact DiscreteTopology.eq_bot

private theorem cut (i x y : X) (h : pure x ≤ @nhds X (part i) y) : x = i ↔ y = i := by
  let _ := part i
  have ho := specializes_iff_forall_open.mp (specializes_iff_pure.mpr h)
  exact ⟨fun hx ↦ by
    by_contra hy
    exact ho {i}ᶜ (fun _ _ _ hb _ ↦ hb) hy hx,
    fun hy ↦ ho {i} (fun _ _ ha _ hh ↦ (ha hh).elim) hy⟩

private theorem pair (i j : X) (h : i ≠ j) :
    part i ⊓ part j = ⊥ ∧ part i ⊔ part j = ⊤ := by
  constructor
  · apply discrete
    intro x y hxy
    rw [nhds_inf (t₁ := part i) (t₂ := part j), le_inf_iff] at hxy
    have hi := cut i x y hxy.1
    have hj := cut j x y hxy.2
    unfold X at *
    omega
  · apply top_unique
    intro s hs
    obtain ⟨hi, hj⟩ := isOpen_sup.mp hs
    apply (isOpen_top_iff s).mpr
    rcases s.eq_empty_or_nonempty with he | ⟨x, hx⟩
    · exact Or.inl he
    right
    apply eq_univ_of_forall
    intro y
    obtain ⟨z, zi, zj⟩ : ∃ z : X, z ≠ i ∧ z ≠ j := by
      exact (by decide : ∀ i j : Fin 3, ∃ z, z ≠ i ∧ z ≠ j) i j
    have hz : z ∈ s := by
      by_cases hx' : x = i
      · exact hj x z (hx' ▸ h) zj hx
      exact hi x z hx' zi hx
    by_cases hy : y = i
    · exact hj z y zj (hy ▸ h) hz
    exact hi z y zi hy hz

private theorem different (i j : X) (h : i ≠ j) : part i ≠ part j := by
  intro he
  have ⟨ha, hb⟩ := pair i j h
  rw [he, inf_idem] at ha
  rw [he, sup_idem, ha] at hb
  have ho : IsOpen[(⊥ : TopologicalSpace X)] ({0} : Set X) := trivial
  rw [hb, isOpen_top_iff] at ho
  rcases ho with ho | ho
  · exact (Set.singleton_nonempty _).ne_empty ho
  have hx : (1 : X) ∈ ({0} : Set X) := ho.symm ▸ mem_univ _
  exact (by decide : (1 : X) ≠ 0) hx

/-- TBE-OP-4257. The three partitions give a maximal family of complements. -/
public theorem proved : WatsonMaximalTripleMutuallyComplementaryTopologies := by
  have ⟨a, b⟩ := pair 0 1 (by decide)
  have ⟨c, d⟩ := pair 0 2 (by decide)
  have ⟨e, f⟩ := pair 1 2 (by decide)
  refine ⟨X, part 0, part 1, part 2, different _ _ (by decide), different _ _ (by decide),
    different _ _ (by decide), a, b, c, d, e, f, ?_⟩
  rintro ⟨t, h₀, hs, h₁, _, h₂, _⟩
  have he : t = ⊥ := by
    apply discrete
    intro x y hxy
    obtain ⟨i, hi, hj⟩ := (by decide : ∀ x y : Fin 3, ∃ i, x ≠ i ∧ y ≠ i) x y
    have h : t ⊓ part i = ⊥ := by fin_cases i <;> assumption
    have hh : pure x ≤ @nhds X (t ⊓ part i) y := by
      rw [nhds_inf, le_inf_iff]
      let _ := part i
      exact ⟨hxy, specializes_iff_pure.mp (specializes_iff_forall_open.mpr
        fun _ ho ↦ ho y x hj hi)⟩
    rw [h] at hh
    let _ : TopologicalSpace X := ⊥
    exact (specializes_iff_pure.mpr hh).eq
  rw [he, bot_sup_eq] at hs
  rw [hs, top_inf_eq] at a
  rw [hs, top_inf_eq] at c
  exact different 1 2 (by decide) (a.trans c.symm)

end TopologyByExample.OpenProblems.Resolved.WatsonThreePoints
