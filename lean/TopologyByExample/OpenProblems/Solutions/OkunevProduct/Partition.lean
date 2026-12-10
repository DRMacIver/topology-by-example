/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OkunevProduct.Cantor
public import TopologyByExample.Theorems.BernsteinRecursion

/-!
# An uncountable subset of the Cantor set avoided by no large closed set of tuples

We build, by a transfinite recursion of length continuum, an uncountable set `B` in the Cantor
space such that every closed set of `n`-tuples (for any `n`) each of whose members has some
coordinate in `B` is small, that is, covered by countably many coordinate slices. Writing
`A` for the complement of `B`, this says that every closed set of tuples missing `Aⁿ` is small.

The recursion lists all closed sets of tuples of all lengths (there are continuum many). At each
stage it marks for `A` the coordinates of one tuple of the current closed set, if that set is not
small, avoiding the points already reserved for `B` (possible by `exists_forall_not_mem`), and
reserves one fresh point for `B`. Okunev obtains a set with Lindelöf finite powers of `X_B`
from results of L. B. Lawrence; the direct recursion here was written for this development.

The outline of this argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by the agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace TopologyByExample.BernsteinRecursion

namespace TopologyByExample.OpenProblems.Solutions.OkunevProduct

/-- Every power of the Cantor space has a sequence of open sets of which every open set is a
union. -/
theorem exists_enum (n : ℕ) : ∃ f : ℕ → Set (Fin n → Cantor), (∀ k, IsOpen (f k)) ∧
    ∀ O, IsOpen O → O = ⋃ k ∈ {k | f k ⊆ O}, f k := by
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis (Fin n → Cantor)
  obtain ⟨f, hf⟩ := (hbc.insert ∅).exists_eq_range (insert_nonempty _ _)
  have hmem (k : ℕ) : f k ∈ insert ∅ b := hf ▸ mem_range_self k
  refine ⟨f, fun k ↦ ?_, fun O hO ↦ ?_⟩
  · rcases hmem k with h | h
    · exact h ▸ isOpen_empty
    · exact hb.isOpen h
  · refine Subset.antisymm (fun x hx ↦ ?_) (iUnion₂_subset fun k hk ↦ hk)
    obtain ⟨U, hU, hxU, hUO⟩ := hb.exists_subset_of_mem_open hx hO
    obtain ⟨k, hk⟩ : U ∈ range f := hf ▸ mem_insert_of_mem _ hU
    exact mem_iUnion₂.mpr ⟨k, by rw [mem_ofPred_eq, hk]; exact hUO, by rw [hk]; exact hxU⟩

/-- A fixed enumeration of open sets generating all open sets of the `n`-th power. -/
def enum (n : ℕ) : ℕ → Set (Fin n → Cantor) := (exists_enum n).choose

/-- The closed set of tuples coded by `p = (n, S)`: the complement of the union of the coded
open sets indexed by `S`. -/
def closedOf (p : ℕ × Set ℕ) : Set (Fin p.1 → Cantor) := (⋃ k ∈ p.2, enum p.1 k)ᶜ

theorem isClosed_closedOf (p : ℕ × Set ℕ) : IsClosed (closedOf p) :=
  (isOpen_biUnion fun k _ ↦ (exists_enum p.1).choose_spec.1 k).isClosed_compl

theorem closedOf_eq {n : ℕ} {F : Set (Fin n → Cantor)} (hF : IsClosed F) :
    closedOf (n, {k | enum n k ⊆ Fᶜ}) = F := by
  have h : (⋃ k ∈ {k | enum n k ⊆ Fᶜ}, enum n k) = Fᶜ :=
    ((exists_enum n).choose_spec.2 _ hF.isOpen_compl).symm
  change (⋃ k ∈ {k | enum n k ⊆ Fᶜ}, enum n k)ᶜ = F
  rw [h, compl_compl]

/-- The data chosen at one stage: a tuple whose coordinates are marked, and a reserved point. -/
abbrev Data : Type := (Σ m : ℕ, Fin m → Cantor) × Cantor

/-- The points marked at a stage. -/
def marks (d : Data) : Set Cantor := range d.1.2

theorem marks_countable (d : Data) : (marks d).Countable := countable_range _

theorem exists_not_mem {Q : Set Cantor} (h : #Q < 𝔠) : ∃ y, y ∉ Q := by
  by_contra hn
  push Not at hn
  have := mk_le_mk_of_subset (fun y (_ : y ∈ (univ : Set Cantor)) ↦ hn y)
  rw [mk_univ, mk_cantor] at this
  exact h.not_ge this

/-- A fixed bijection between the stages and the codes of closed sets. -/
def code : Index ≃ ℕ × Set ℕ :=
  Classical.choice <| Cardinal.eq.mp <| by
    rw [cardinal_index, mk_prod, lift_id, lift_id, mk_set, mk_nat, two_power_aleph0,
      aleph0_mul_continuum]

/-- One stage of the recursion. -/
theorem exists_stage (a : Index) (old : ∀ c, c < a → Data) :
    ∃ d : Data, (¬ Small (closedOf (code a)) → ∃ x ∈ closedOf (code a), ∀ j, x j ∈ marks d) ∧
      (∀ c (hc : c < a), (old c hc).2 ∉ marks d) ∧ d.2 ∉ marks d ∧
      (∀ c (hc : c < a), d.2 ∉ marks (old c hc)) ∧ ∀ c (hc : c < a), d.2 ≠ (old c hc).2 := by
  classical
  set R : Set Cantor := range fun c : Iio a ↦ (old c c.property).2
  have hR : #R < 𝔠 := mk_range_le.trans_lt (cardinal_initial a)
  have hx : ∃ t : Σ m : ℕ, Fin m → Cantor, (¬ Small (closedOf (code a)) →
      ∃ x ∈ closedOf (code a), ∀ j, x j ∈ range t.2) ∧ ∀ y ∈ range t.2, y ∉ R := by
    by_cases hs : Small (closedOf (code a))
    · exact ⟨⟨0, Fin.elim0⟩, fun h ↦ (h hs).elim, by rintro _ ⟨j, -⟩; exact j.elim0⟩
    · obtain ⟨x, hxF, hxR⟩ := exists_forall_not_mem (isClosed_closedOf _) hs hR
      exact ⟨⟨_, x⟩, fun _ ↦ ⟨x, hxF, fun j ↦ ⟨j, rfl⟩⟩, by rintro _ ⟨j, rfl⟩; exact hxR j⟩
  obtain ⟨t, ht, htR⟩ := hx
  set Q : Set Cantor := R ∪ (⋃ c : Iio a, marks (old c c.property)) ∪ range t.2
  have hQ : #Q < 𝔠 := by
    have h1 : #(⋃ c : Iio a, marks (old c c.property)) < 𝔠 := by
      refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_le_continuum (cardinal_initial a)
        ((ciSup_le' fun c ↦ (marks_countable _).le_aleph0).trans_lt aleph0_lt_continuum))
    have h2 : #(range t.2) < 𝔠 := (countable_range _).le_aleph0.trans_lt aleph0_lt_continuum
    exact (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum
      ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum hR h1)) h2)
  obtain ⟨b, hb⟩ := exists_not_mem hQ
  refine ⟨(t, b), ht, fun c hc hm ↦ htR _ hm ⟨⟨c, hc⟩, rfl⟩, fun hm ↦ hb (Or.inr hm),
    fun c hc hm ↦ hb (Or.inl (Or.inr (mem_iUnion.mpr ⟨⟨c, hc⟩, hm⟩))),
    fun c hc he ↦ hb (Or.inl (Or.inl ⟨⟨c, hc⟩, he.symm⟩))⟩

/-- The recursion. -/
def stage : Index → Data :=
  wellFounded_lt.fix fun a old ↦ (exists_stage a old).choose

theorem stage_spec (a : Index) :
    (¬ Small (closedOf (code a)) → ∃ x ∈ closedOf (code a), ∀ j, x j ∈ marks (stage a)) ∧
      (∀ c < a, (stage c).2 ∉ marks (stage a)) ∧ (stage a).2 ∉ marks (stage a) ∧
      (∀ c < a, (stage a).2 ∉ marks (stage c)) ∧ ∀ c < a, (stage a).2 ≠ (stage c).2 := by
  rw [stage, WellFounded.fix_eq]
  exact (exists_stage a fun c _ ↦ stage c).choose_spec

/-- The reserved set `B`. -/
def reserved : Set Cantor := range fun a ↦ (stage a).2

theorem marks_disjoint_reserved (a : Index) : ∀ y ∈ marks (stage a), y ∉ reserved := by
  rintro y hy ⟨c, rfl⟩
  rcases lt_trichotomy c a with h | rfl | h
  · exact (stage_spec a).2.1 c h hy
  · exact (stage_spec c).2.2.1 hy
  · exact (stage_spec c).2.2.2.1 a h hy

theorem not_countable_reserved : ¬ reserved.Countable := by
  intro h
  have hinj : Function.Injective fun a ↦ (stage a).2 := by
    intro a c he
    rcases lt_trichotomy a c with h | h | h
    · exact ((stage_spec c).2.2.2.2 a h he.symm).elim
    · exact h
    · exact ((stage_spec a).2.2.2.2 c h he).elim
  have h1 := mk_range_eq _ hinj
  rw [cardinal_index] at h1
  have h2 := h.le_aleph0
  rw [reserved, h1] at h2
  exact aleph0_lt_continuum.not_ge h2

/-- **The partition.** There is an uncountable set `B` in the Cantor space such that every
closed set of tuples, each member of which has a coordinate in `B`, is small. -/
theorem exists_reserved : ∃ B : Set Cantor, ¬ B.Countable ∧ ∀ (n : ℕ)
    (F : Set (Fin n → Cantor)), IsClosed F → (∀ x ∈ F, ∃ j, x j ∈ B) → Small F := by
  refine ⟨reserved, not_countable_reserved, fun n F hF hB ↦ ?_⟩
  by_contra hs
  rw [← closedOf_eq hF] at hs hB
  have h := (stage_spec (code.symm (n, {k | enum n k ⊆ Fᶜ}))).1
  rw [Equiv.apply_symm_apply] at h
  obtain ⟨x, hxF, hx⟩ := h hs
  obtain ⟨j, hj⟩ := hB x hxF
  exact marks_disjoint_reserved _ _ (hx j) hj

end TopologyByExample.OpenProblems.Solutions.OkunevProduct
