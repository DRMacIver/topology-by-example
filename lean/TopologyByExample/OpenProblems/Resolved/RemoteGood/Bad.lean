/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RemoteGood.Columns
import Mathlib.Tactic

/-!
# Bounding the number of bad columns

Divide the columns into blocks. Suppose a set S of rows still realizes
all small prescriptions outside some blocks. Given a fresh block and a
target value at each row, intersect S with the set of rows where one
column of this block hits its target. For all but at most as many
columns as there are rows the result still realizes all small
prescriptions outside the enlarged set of blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.RemoteGood

open Cardinal hiding univ

variable {J B L : Type} {μ : Cardinal.{0}}

/-- Rows realize arbitrary prescriptions outside the listed blocks. -/
def Rich (μ : Cardinal.{0}) (v : J → L × Set J → B) (t : Set L) (S : Set J) : Prop :=
  ∀ s : Set (L × Set J), #s ≤ μ → (∀ h ∈ s, h.1 ∉ t) → ∀ f : L × Set J → B,
    ∀ E : Set J, #E ≤ μ → ∃ j ∈ S, j ∉ E ∧ ∀ h ∈ s, v j h = f h

variable {v : J → L × Set J → B} {t : Set L} {S T : Set J}

theorem Rich.mono (hr : Rich μ v t S) (h : S ⊆ T) : Rich μ v t T := by
  intro s hs ht f E he
  obtain ⟨j, hj, hje, hp⟩ := hr s hs ht f E he
  exact ⟨j, h hj, hje, hp⟩

theorem bound_union {α β : Type} (hm : ℵ₀ ≤ μ) (ha : #α ≤ μ)
    (s : α → Set β) (hs : ∀ i, #(s i) ≤ μ) : #(⋃ i, s i) ≤ μ :=
  (mk_iUnion_le _).trans ((mul_le_mul' ha (ciSup_le' hs)).trans_eq (mul_eq_self hm))

/-- A large family has a large subfamily with the same representative row. -/
theorem pigeon [Infinite J] {D : Type} (hd : #J < #D) (r : D → J) (hb : #B ≤ #J) :
    ∃ j : J, ∃ d : B ↪ D, ∀ b, r (d b) = j := by
  classical
  let A (j : J) := {x : D | r x = j}
  obtain ⟨j, hj⟩ : ∃ j, #J < #(A j) := by
    by_contra! h
    have he : (⋃ j, A j) = univ :=
      Set.eq_univ_iff_forall.mpr fun x ↦ mem_iUnion.mpr ⟨r x, rfl⟩
    have hle := bound_union (aleph0_le_mk J) le_rfl A h
    rw [he, mk_univ] at hle
    exact hd.not_ge hle
  obtain ⟨i⟩ := (le_def _ _).mp (hb.trans hj.le)
  exact ⟨j, i.trans (Function.Embedding.subtype _), fun b ↦ (i b).property⟩

/-- A column is bad if requiring a hit destroys richness outside the enlarged list. -/
def bad (μ : Cardinal.{0}) (v : J → L × Set J → B) (t : Set L)
    (S : Set J) (a : L) (g : J → B) : Set (Set J) :=
  {c | ¬Rich μ v (insert a t) (S ∩ {j | v j (a, c) = g j})}

theorem small_bad [Infinite J] (hm : ℵ₀ ≤ μ) (hb : #B ≤ μ) (hj : μ ≤ #J)
    (hr : Rich μ v t S) {a : L} (ha : a ∉ t) (g : J → B) :
    #(bad μ v t S a g) ≤ #J := by
  classical
  let D := bad μ v t S a g
  by_contra! h
  have witness (c : D) : ∃ (s : Set (L × Set J)) (E : Set J) (r : J),
      #s ≤ μ ∧ (∀ k ∈ s, k.1 ∉ insert a t) ∧ #E ≤ μ ∧
      ∀ j ∈ S, j ∉ E → (∀ k ∈ s, v j k = v r k) → v j (a, c.val) ≠ g j := by
    have hc : ¬Rich μ v (insert a t) (S ∩ {j | v j (a, c.val) = g j}) := c.property
    unfold Rich at hc
    push Not at hc
    obtain ⟨s, hs, ht, f, E, he, hf⟩ := hc
    obtain ⟨r, -, -, hp⟩ := hr s hs
      (fun k hk hkt ↦ ht k hk (mem_insert_of_mem _ hkt)) f E he
    refine ⟨s, E, r, hs, ht, he, fun j hj hj' hq heq ↦ ?_⟩
    have hx := hf j ⟨hj, heq⟩ hj'
    exact hx.elim fun k hk ↦ hk.2 ((hq k hk.1).trans (hp k hk.1))
  choose s E r hs ht he hw using witness
  obtain ⟨u, d, hd⟩ := pigeon h r (hb.trans hj)
  let z (b : B) : L × Set J := (a, (d b).val)
  have hz : Function.Injective z := fun _ _ heq ↦
    d.injective (Subtype.ext (congrArg Prod.snd heq))
  let T := (⋃ b, s (d b)) ∪ range z
  have hT : #T ≤ μ :=
    (mk_union_le _ _).trans ((add_le_add (bound_union hm hb _ fun b ↦ hs (d b))
      (mk_range_le.trans hb)).trans_eq (add_eq_self hm))
  have hdis (k : L × Set J) (hk : k ∈ T) : k.1 ∉ t := by
    rcases hk with hk | ⟨b, rfl⟩
    · obtain ⟨b, hkb⟩ := mem_iUnion.mp hk
      exact fun hkt ↦ ht _ k hkb (mem_insert_of_mem _ hkt)
    exact ha
  let F := Function.extend z id (v u)
  obtain ⟨j, hj', hjE, hjF⟩ := hr T hT hdis F (⋃ b, E (d b))
    (bound_union hm hb _ fun b ↦ he (d b))
  let b := g j
  apply hw (d b) j hj' (fun hje ↦ hjE (mem_iUnion.mpr ⟨b, hje⟩))
  · intro k hk
    rw [hd b, hjF k (Or.inl (mem_iUnion.mpr ⟨b, hk⟩))]
    exact Function.extend_apply' _ _ _ (by
      rintro ⟨b', rfl⟩
      exact ht _ _ hk (mem_insert _ _))
  · exact (hjF (z b) (Or.inr (mem_range_self b))).trans (hz.extend_apply _ _ _)

end TopologyByExample.OpenProblems.Resolved.RemoteGood
