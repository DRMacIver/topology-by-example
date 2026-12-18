/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatterOrder

/-!
# Realising the prescribed tests at a single rank

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter

namespace TopologyByExample.Scatter

private theorem eventually_root (u : ℕ → Cond) (F : Rank → ℕ → Tag → Set ℝ → Prop)
    (hf : ∀ n i P, (i, P) ∈ (u n).root → ∀ᶠ a in atTop, F a n i P) :
    ∀ᶠ a in atTop, ∀ n i P, (i, P) ∈ (u n).root → F a n i P := by
  apply eventually_countable_forall.mpr
  intro n
  let := (u n).root_countable.to_subtype
  have h : ∀ᶠ a in atTop, ∀ v : (u n).root, F a n v.val.1 v.val.2 :=
    eventually_countable_forall.mpr fun v ↦ hf n _ _ v.property
  exact h.mono fun _ ha i P hi ↦ ha ⟨(i, P), hi⟩

/-- At all sufficiently large ranks a single code satisfies the requirements of
all approximations in a countable chain, and the trace inclusions hold there. -/
public theorem slice_exists (u : ℕ → Cond) (he : ∀ n m, n ≤ m → (u m).Extends (u n)) :
    ∀ᶠ a in atTop, ∃ z : ℝ,
      (∀ n i P, (i, P) ∈ (u n).root → decode z i = (false, distFn P)) ∧
      (∀ n i c, (i, c) ∈ (u n).row a → decode z i = c) ∧
      (∀ n i P, (i, P) ∈ (u n).root → ∀ x, i.center = some x → r x < a) ∧
      (∀ n i P, (i, P) ∈ (u n).root → ∀ x, r x = a → (u n).E i.stage x →
        h x ∈ (u n).trace i.stage i.input → x ∈ i.input) := by
  have h₁ : ∀ᶠ a in atTop, ∀ n i P, (i, P) ∈ (u n).root →
      ∀ x, i.center = some x → r x < a := by
    apply eventually_root
    intro n i P _
    cases hx : i.center with
    | none => exact Eventually.of_forall fun _ _ h ↦ by cases h
    | some y =>
      exact (eventually_gt_atTop (r y)).mono fun _ ha x h ↦ Option.some.inj h ▸ ha
  have h₂ : ∀ᶠ a in atTop, ∀ n i P, (i, P) ∈ (u n).root → ∀ x, r x = a →
      (u n).E i.stage x → h x ∈ (u n).trace i.stage i.input → x ∈ i.input :=
    eventually_root u _ fun n i _ _ ↦ (u n).trace_tail i.stage i.input
  have h₃ : ∀ᶠ a in atTop, ∀ n i P, (i, P) ∈ (u n).root →
      ∀ m c, (i, c) ∉ (u m).row a :=
    eventually_root u _ fun _ i _ _ ↦
      eventually_countable_forall.mpr fun m ↦ (u m).bounded i
  have h₄ : ∀ᶠ a in atTop, ∀ n, (u n).row a ⊆ (u (n + 1)).row a :=
    eventually_countable_forall.mpr fun n ↦ (he n (n + 1) n.le_succ).2
  filter_upwards [h₁, h₂, h₃, h₄] with a ha hb hc hd
  have hm : Monotone fun n ↦ (u n).row a := monotone_nat_of_le_succ hd
  let R := ⋃ n, (u n).root
  let S := ⋃ n, (u n).row a
  let f (v : Tag × Set ℝ) : Tag × Cmd := (v.1, false, distFn v.2)
  have hR : R.Countable := countable_iUnion fun n ↦ (u n).root_countable
  have hS : S.Countable := countable_iUnion fun n ↦ (u n).row_countable a
  have hdj : ∀ i P c, (i, P) ∈ R → (i, c) ∈ S → False := by
    intro i P c hP hC
    obtain ⟨n, hn⟩ := mem_iUnion.mp hP
    obtain ⟨m, hm'⟩ := mem_iUnion.mp hC
    exact hc n i P hn m c hm'
  have unique : ∀ i c d, (i, c) ∈ f '' R ∪ S → (i, d) ∈ f '' R ∪ S → c = d := by
    rintro i c d (⟨⟨j, P⟩, hP, eq⟩ | hC) (⟨⟨k, Q⟩, hQ, eq'⟩ | hD)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj eq
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj eq'
      obtain ⟨n, hn⟩ := mem_iUnion.mp hP
      obtain ⟨m, hm'⟩ := mem_iUnion.mp hQ
      have ht := (u (max n m)).root_unique ((he n _ (le_max_left n m)).1 hn)
        ((he m _ (le_max_right n m)).1 hm')
      rw [ht]
    · exact (hdj _ _ _ hP ((Prod.mk.inj eq).1.symm ▸ hD)).elim
    · exact (hdj _ _ _ hQ ((Prod.mk.inj eq').1.symm ▸ hC)).elim
    · obtain ⟨n, hn⟩ := mem_iUnion.mp hC
      obtain ⟨m, hm'⟩ := mem_iUnion.mp hD
      exact (u (max n m)).row_unique (hm (le_max_left n m) hn) (hm (le_max_right n m) hm')
  obtain ⟨z, hz⟩ := decode_exists _ ((hR.image f).union hS) unique
  refine ⟨z, ?_, ?_, ha, hb⟩
  · exact fun n i P hi ↦ hz _ _ (.inl ⟨(i, P), mem_iUnion.mpr ⟨n, hi⟩, rfl⟩)
  · exact fun n i c hi ↦ hz _ _ (.inr (mem_iUnion.mpr ⟨n, hi⟩))

end TopologyByExample.Scatter
