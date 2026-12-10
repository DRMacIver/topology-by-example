/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.Topology.DiscreteSubset
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# Auxiliary lemmas for the `σ`-discreteness of free topological groups

Algebraic and topological lemmas used to show that the Markov free topological group of a
Tychonoff `σ`-discrete space is `σ`-discrete:

* `factorWord`, `eq_map_of_mk_factorWord`: if a list of factors, each trivial or a single letter
  with a sign, multiplies to a reduced word with as many letters as there are factors, then every
  factor is the corresponding letter of that word, with the corresponding sign;
* `list_prod_map_eq_of_unique`: a product in which at most one factor is nontrivial;
* `lift_surjective`: the canonical image of `X` generates the Markov free topological group;
* `exists_isolating`: disjoint open neighbourhoods of the points of a finite set, each meeting a
  given discrete set only in its point, with bump functions;
* `isSigmaDiscreteSpace_of_cover`: a cover by countably many discrete sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set FreeGroup

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3572

section Words

variable {α : Type*}

/-- The word formed by the nontrivial factors of a list of optional letters with signs. -/
def factorWord (ys : List (Option α × Bool)) : List (α × Bool) :=
  ys.filterMap fun p => p.1.map fun a => (a, p.2)

/-- The free group element of one factor: trivial for `none`, a signed letter for `some a`. -/
def factor (p : Option α × Bool) : FreeGroup α :=
  mk (p.1.toList.map fun a => (a, p.2))

/-- A factor `some a` with sign `b` is the letter `a` or its inverse. -/
theorem factor_some (a : α) (b : Bool) : factor (some a, b) = cond b (of a) (of a)⁻¹ := by
  cases b <;> simp [factor, of, inv_mk, invRev]

/-- A factor `none` is trivial. -/
theorem factor_none (b : Bool) : factor ((none : Option α), b) = 1 := by
  simp [factor, one_eq_mk]

/-- The product of the factors is the class of the word of nontrivial factors. -/
theorem prod_map_factor (ys : List (Option α × Bool)) :
    (ys.map factor).prod = mk (factorWord ys) := by
  induction ys with
  | nil => simp [factorWord, one_eq_mk]
  | cons p ys ih =>
    rcases p with ⟨_ | a, b⟩
    · simp [factorWord, factor, ih]
    · simp [factorWord, factor, ih, mul_mk]

/-- The word of nontrivial factors is no longer than the list of factors. -/
theorem length_factorWord_le (ys : List (Option α × Bool)) :
    (factorWord ys).length ≤ ys.length :=
  List.length_filterMap_le _ _

/-- If no factor is dropped, every factor is a letter of the word of nontrivial factors. -/
theorem eq_map_of_length_factorWord (ys : List (Option α × Bool))
    (h : (factorWord ys).length = ys.length) :
    ys = (factorWord ys).map fun p => (some p.1, p.2) := by
  induction ys with
  | nil => rfl
  | cons p ys ih =>
    rcases p with ⟨_ | a, b⟩
    · have := length_factorWord_le ys
      simp only [factorWord, List.filterMap_cons, Option.map_none, List.length_cons] at h this
      omega
    · simp only [factorWord, List.filterMap_cons, Option.map_some, List.length_cons,
        Nat.add_right_cancel_iff] at h ⊢
      simp only [List.map_cons, List.cons.injEq, true_and]
      exact ih h

/-- **Word lemma.** If factors, each trivial or a signed letter, multiply to a reduced word `W`
whose length is the number of factors, then each factor is the matching signed letter of `W`. -/
theorem eq_map_of_mk_factorWord [DecidableEq α] {ys : List (Option α × Bool)} {W : List (α × Bool)}
    (hW : reduce W = W) (h : mk (factorWord ys) = mk W) (hlen : ys.length = W.length) :
    ys = W.map fun p => (some p.1, p.2) := by
  have hred : Red (factorWord ys) W := by
    have := reduce.red (L := factorWord ys)
    rwa [reduce.sound h, hW] at this
  have hsub := hred.sublist
  have hle := length_factorWord_le ys
  have heq : W = factorWord ys := hsub.eq_of_length (by have := hsub.length_le; omega)
  have h2 := eq_map_of_length_factorWord ys (by rw [← heq]; omega)
  rw [h2, ← heq]

end Words

section Prod

/-- A list product in which every factor other than the one at `a` is trivial. -/
theorem list_prod_map_eq_of_forall_ne {M β : Type*} [Monoid M] (g : β → M) (a : β) :
    ∀ l : List β, l.Nodup → a ∈ l → (∀ b ∈ l, b ≠ a → g b = 1) → (l.map g).prod = g a
  | [], _, ha, _ => absurd ha List.not_mem_nil
  | b :: l, hl, ha, h => by
    rw [List.nodup_cons] at hl
    by_cases hba : b = a
    · subst hba
      have : (l.map g).prod = 1 :=
        List.prod_eq_one fun x hx => by
          obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hx
          exact h y (List.mem_cons_of_mem _ hy) fun e => hl.1 (e ▸ hy)
      simp [this]
    · rw [List.map_cons, List.prod_cons, h b List.mem_cons_self hba, one_mul]
      exact list_prod_map_eq_of_forall_ne g a l hl.2 ((List.mem_cons.1 ha).resolve_left
        (Ne.symm hba)) fun c hc => h c (List.mem_cons_of_mem _ hc)

/-- A list product in which at most one factor is nontrivial is trivial or equals that factor. -/
theorem list_prod_map_eq_of_unique {M β : Type*} [Monoid M] (g : β → M) (l : List β)
    (hl : l.Nodup) (h : ∀ a ∈ l, ∀ b ∈ l, g a ≠ 1 → g b ≠ 1 → a = b) :
    (l.map g).prod = 1 ∨ ∃ a ∈ l, g a ≠ 1 ∧ (l.map g).prod = g a := by
  by_cases hex : ∃ a ∈ l, g a ≠ 1
  · obtain ⟨a, ha, hga⟩ := hex
    refine Or.inr ⟨a, ha, hga, list_prod_map_eq_of_forall_ne g a l hl ha fun b hb hba => ?_⟩
    by_contra hgb
    exact hba (h b hb a ha hgb hga)
  · simp only [not_exists, not_and, not_not] at hex
    exact Or.inl (List.prod_eq_one fun x hx => by
      obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hx
      exact hex y hy)

end Prod

section Generation

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-- The canonical image of `X` generates the Markov free topological group `G`: the lift of the
inclusion to the discrete free group is surjective. -/
theorem lift_surjective {X G : Type} [TopologicalSpace X] [Group G] [TopologicalSpace G]
    {ι : X → G} (h : IsMarkovFreeTopGroup X G ι) : Function.Surjective (FreeGroup.lift ι) := by
  obtain ⟨hG, hT2, hemb, hU⟩ := h
  set S : Subgroup G := Subgroup.closure (Set.range ι)
  have hS : ∀ x, ι x ∈ S := fun x => Subgroup.subset_closure ⟨x, rfl⟩
  obtain ⟨φ, ⟨hφc, hφ⟩, -⟩ := hU S inferInstance inferInstance (fun x => ⟨ι x, hS x⟩)
    (hemb.continuous.subtype_mk _)
  obtain ⟨ψ, -, huniq⟩ := hU G hG hT2 ι hemb.continuous
  have h1 : S.subtype.comp φ = ψ :=
    huniq _ ⟨continuous_subtypeVal.comp hφc, fun x => by simp [hφ]⟩
  have h2 : MonoidHom.id G = ψ := huniq _ ⟨continuous_id, fun _ => rfl⟩
  intro g
  have hg : g ∈ S := by
    have : S.subtype (φ g) = g := by
      rw [← MonoidHom.comp_apply, h1, ← h2, MonoidHom.id_apply]
    rw [← this]
    exact (φ g).property
  have hg' : g ∈ (FreeGroup.lift ι).range := by
    rw [FreeGroup.range_lift_eq_closure]
    exact hg
  exact hg'

end Generation

section Topology

variable {X : Type*} [TopologicalSpace X]

/-- A point of a discrete set has an open neighbourhood meeting the set only in that point. -/
theorem exists_isOpen_inter_subset {s : Set X} (hs : IsDiscrete s) {a : X} (ha : a ∈ s) :
    ∃ V : Set X, IsOpen V ∧ a ∈ V ∧ V ∩ s ⊆ {a} := by
  obtain ⟨V, hV, hVs⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hs a ha
  refine ⟨V, hV, ?_, hVs.subset⟩
  have : a ∈ V ∩ s := hVs ▸ rfl
  exact this.1

/-- Disjoint open neighbourhoods `O a` of the points of a finite set `A`, each meeting the
discrete set `D (c a)` only in `a`, with continuous bump functions `u a` into `[0, 1]` equal to
`1` at `a` and positive only on `O a`. -/
theorem exists_isolating [T2Space X] [CompletelyRegularSpace X] (D : ℕ → Set X)
    (hD : ∀ n, IsDiscrete (D n)) (c : X → ℕ) (hc : ∀ x, x ∈ D (c x)) (A : Finset X) :
    ∃ (O : X → Set X) (u : X → X → ℝ), (∀ a, IsOpen (O a)) ∧
      (A : Set X).PairwiseDisjoint O ∧ (∀ a ∈ A, a ∈ O a) ∧ (∀ a ∈ A, O a ∩ D (c a) ⊆ {a}) ∧
      (∀ a, Continuous (u a)) ∧ (∀ a x, 0 ≤ u a x ∧ u a x ≤ 1) ∧ (∀ a ∈ A, u a a = 1) ∧
      (∀ a x, 0 < u a x → x ∈ O a) := by
  classical
  obtain ⟨U, hU, hdisj⟩ := (A : Set X).toFinite.t2_separation
  choose V hV haV hVD using fun a => exists_isOpen_inter_subset (hD (c a)) (hc a)
  set O : X → Set X := fun a => U a ∩ V a
  have hO : ∀ a, IsOpen (O a) := fun a => (hU a).2.inter (hV a)
  have haO : ∀ a, a ∈ O a := fun a => ⟨(hU a).1, haV a⟩
  choose f hf hfa hfO using fun a =>
    CompletelyRegularSpace.completely_regular_isOpen a (O a) (hO a) (haO a)
  refine ⟨O, fun a x => if a ∈ A then 1 - (f a x : ℝ) else 0, hO,
    hdisj.mono fun a => inter_subset_left, fun a _ => haO a,
    fun a _ => (inter_subset_inter_left _ inter_subset_right).trans (hVD a), fun a => ?_,
    fun a x => ?_, fun a ha => ?_, fun a x hx => ?_⟩
  · dsimp only
    split_ifs
    · exact continuous_const.sub (continuous_subtypeVal.comp (hf a))
    · exact continuous_const
  · dsimp only
    split_ifs
    · have h0 := (f a x).property.1
      have h1 := (f a x).property.2
      constructor <;> linarith
    · simp
  · simp [ha, hfa a]
  · by_contra hxO
    have : f a x = 1 := hfO a hxO
    dsimp only at hx
    split_ifs at hx
    · simp [this] at hx
    · exact lt_irrefl _ hx

end Topology

section Cover

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-- A space covered by a family of discrete sets indexed by an encodable type is `σ`-discrete. -/
theorem isSigmaDiscreteSpace_of_cover {G : Type} [TopologicalSpace G] {β : Type*} [Encodable β]
    (E : β → Set G) (hcov : ∀ g, ∃ s, g ∈ E s) (hE : ∀ s, IsDiscrete (E s)) :
    IsSigmaDiscreteSpace G := by
  refine ⟨fun n => (Encodable.decode (α := β) n).elim ∅ E, ?_, fun n => ?_⟩
  · refine eq_univ_of_forall fun g => ?_
    obtain ⟨s, hs⟩ := hcov g
    exact mem_iUnion.2 ⟨Encodable.encode s, by simpa [Encodable.encodek] using hs⟩
  · change IsDiscrete ((Encodable.decode (α := β) n).elim ∅ E)
    generalize Encodable.decode (α := β) n = o
    rcases o with _ | s
    · exact isDiscrete_iff_forall_mem_exists_isOpen.2 (by simp)
    · exact hE s

end Cover

end TopologyByExample.OpenProblems.Solutions.TbeOp3572
