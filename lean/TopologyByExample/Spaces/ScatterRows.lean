/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatterOrder

/-!
# Simultaneous extension of commands on a tail of the ranks

Countably many tags can be excluded at each countable rank. By recursion this
allows each new command to use a tag unused by earlier additions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter

namespace TopologyByExample.Scatter

private theorem fresh_rows (G : Rank → Set (Tag × Cmd) → Prop)
    (he : ∀ a : Rank, ∀ D : Set Tag, D.Countable →
      ∃ s : Set (Tag × Cmd), s.Finite ∧ (∀ z ∈ s, z.1 ∉ D) ∧ G a s) :
    ∃ S : Rank → Set (Tag × Cmd), (∀ a, (S a).Finite ∧ G a (S a)) ∧
      ∀ i : Tag, ∀ᶠ a in atTop, ∀ c, (i, c) ∉ S a := by
  classical
  let W := fun a ↦ {s : Set (Tag × Cmd) // s.Finite ∧ G a s}
  let D := fun (a : Rank) (F : ∀ b : Rank, b < a → W b) ↦
    ⋃ b : Iio a, Prod.fst '' (F b.val b.property).val
  have hstep (a : Rank) (F : ∀ b : Rank, b < a → W b) :
      ∃ s : W a, ∀ z ∈ s.val, z.1 ∉ D a F := by
    let : Countable (Iio a) := (countable_Iio a).to_subtype
    have hd : (D a F).Countable := countable_iUnion fun b ↦
      ((F b.val b.property).property.1.image _).countable
    obtain ⟨s, hs, hf, hg⟩ := he a (D a F) hd
    exact ⟨⟨s, hs, hg⟩, hf⟩
  let F : ∀ a, W a := wellFounded_lt.fix (C := W) fun a f ↦ (hstep a f).choose
  have hF (a : Rank) : ∀ z ∈ (F a).val, z.1 ∉ D a (fun b _ ↦ F b) := by
    have eq : F a = (hstep a fun b _ ↦ F b).choose :=
      WellFounded.fix_eq (C := W) wellFounded_lt (fun a f ↦ (hstep a f).choose) a
    rw [eq]
    exact (hstep a fun b _ ↦ F b).choose_spec
  refine ⟨fun a ↦ (F a).val, fun a ↦ (F a).property, ?_⟩
  intro i
  by_cases hi : ∃ a c, (i, c) ∈ (F a).val
  · obtain ⟨a, c, ha⟩ := hi
    filter_upwards [eventually_gt_atTop a] with b hab d hd
    exact hF b _ hd (mem_iUnion.mpr ⟨⟨a, hab⟩, ⟨(i, c), ha, rfl⟩⟩)
  · exact Eventually.of_forall fun a c h ↦ hi ⟨a, c, h⟩

/-- A supply of finite prescriptions avoiding any given countable set of tags forces
an open interval into the decided trace. -/
public theorem strengthen_rows (p : Cond) (ξ : Stage) (A : Set X) (J : Set ℝ)
    (hp : p.Legal ξ) (ho : IsOpen J)
    (he : ∀ᶠ a in atTop, ∀ D : Set Tag, D.Countable → ∃ s : Set (Tag × Cmd),
      s.Finite ∧ (∀ z ∈ s, z.1 ∉ D ∧ z.1.stage < ξ ∧ Valid z.1) ∧ s.InjOn Prod.fst ∧
      ∀ x, r x = a → p.E ξ x → (∀ z ∈ s, read x z.1 = z.2) → h x ∈ J → x ∈ A)
    (hd : p.Decides ξ A) : J ⊆ p.trace ξ A := by
  classical
  obtain ⟨a₀, ha₀⟩ := eventually_atTop.1 he
  let G := fun a (s : Set (Tag × Cmd)) ↦
    (∀ z ∈ s, z.1 ∉ Prod.fst '' p.row a ∧ z.1.stage < ξ) ∧ s.InjOn Prod.fst ∧
      (a₀ ≤ a → ∀ x, r x = a → p.E ξ x → (∀ z ∈ s, read x z.1 = z.2) → h x ∈ J → x ∈ A)
  have hall (a : Rank) (D : Set Tag) (hD : D.Countable) :
      ∃ s : Set (Tag × Cmd), s.Finite ∧ (∀ z ∈ s, z.1 ∉ D) ∧ G a s := by
    by_cases h : a₀ ≤ a
    · obtain ⟨s, hs, hf, hu, hw⟩ := ha₀ a h _ (hD.union ((p.row_countable a).image Prod.fst))
      exact ⟨s, hs, fun z hz h' ↦ (hf z hz).1 (.inl h'), fun z hz ↦
        ⟨fun h' ↦ (hf z hz).1 (.inr h'), (hf z hz).2.1⟩, hu, fun _ ↦ hw⟩
    · exact ⟨∅, finite_empty, by simp, by simp [G, h]⟩
  obtain ⟨S, hS, hb⟩ := fresh_rows G hall
  have hdj (a : Rank) {i : Tag} {c d : Cmd} (h : (i, c) ∈ p.row a) (h' : (i, d) ∈ S a) :
      False := ((hS a).2.1 _ h').1 ⟨_, h, rfl⟩
  let q : Cond := {
    root := p.root
    row := fun a ↦ p.row a ∪ S a
    root_countable := p.root_countable
    root_unique := p.root_unique
    row_countable := fun a ↦ (p.row_countable a).union (hS a).1.countable
    row_unique := by
      intro a i c d h h'
      rcases h with h | h <;> rcases h' with h' | h'
      · exact p.row_unique h h'
      · exact (hdj a h h').elim
      · exact (hdj a h' h).elim
      · exact congrArg Prod.snd ((hS a).2.2.1 h h' rfl)
    bounded := fun i ↦ ((p.bounded i).and (hb i)).mono fun _ h c h' ↦
      Or.elim h' (h.1 c) (h.2 c) }
  have hq : q.Extends p := ⟨Subset.rfl, Eventually.of_forall fun _ ↦ subset_union_left⟩
  rw [← hd q (hq.atStage ξ) (hp.same_root hq rfl)]
  apply q.subset_trace ξ A ho
  filter_upwards [eventually_ge_atTop a₀] with a ha x hx hE hj
  refine (hS a).2.2.2 ha x hx ⟨hE.1, fun i c h hl ↦ hE.2 i c (.inl h) hl⟩ ?_ hj
  intro z hz
  exact hE.2 z.1 z.2 (.inr (hx.symm ▸ hz)) ((hS a).2.1 z hz).2

end TopologyByExample.Scatter
