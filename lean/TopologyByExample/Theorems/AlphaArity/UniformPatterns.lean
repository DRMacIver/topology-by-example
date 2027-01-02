/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaArity.Uniform

/-!
# Classifying products of an arbitrary family of countable spaces

In a space of size at most the continuum, its arrays of sequences can
be indexed by questions and its diagonals by answers. A diagonal through
an array in a product converges exactly when that single answer works for
all the questions. This gives a necessary and, under 𝔭 = 𝔠, sufficient
condition on the α₄ patterns of families of any cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology Cardinal

namespace TopologyByExample.Alpha.Arity.Uniform

open CardinalCharacteristics

variable {V J : Type} {Q : ∀ J : Type, (J → V) → Prop}

/-- The permitted product lists are the ones of length less than
the continuum satisfying a common-answer criterion. -/
def Representable (Q : ∀ J : Type, (J → V) → Prop) : Prop :=
  ∃ R : V → Rule, (∀ v, Total (R v)) ∧
    ∀ (J : Type) (f : J → V), Q J f ↔ #J < 𝔠 ∧ Compatible (R ∘ f)

private abbrev Diagonal := {p : (ℕ → ℕ) × (ℕ → ℕ) // StrictMono p.1}

private abbrev Question (X : Type) [TopologicalSpace X] :=
  {p : X × (ℕ → ℕ → X) // ∀ n, Tendsto (p.2 n) atTop (𝓝 p.1)}

private theorem diagonals : ∃ d : Branch → Diagonal, Surjective d := by
  have : Nonempty Diagonal := ⟨(id, id), strictMono_id⟩
  apply codes
  refine (mk_subtype_le _).trans ?_
  simp only [mk_prod, lift_id, mk_arrow, mk_nat, aleph0_power_aleph0, continuum_mul_self,
    le_refl]

private theorem questions {X : Type} [TopologicalSpace X] [Nonempty X] (h : #X ≤ 𝔠) :
    ∃ q : Branch → Question X, Surjective q := by
  let x := Classical.arbitrary X
  have : Nonempty (Question X) := ⟨(x, fun _ _ ↦ x), fun _ ↦ tendsto_const_nhds⟩
  apply codes
  refine (mk_subtype_le _).trans ?_
  have hm {Y : Type} (hy : #Y ≤ 𝔠) : #(ℕ → Y) ≤ 𝔠 := by
    rw [mk_arrow, lift_id, lift_id, mk_nat]
    exact (power_le_power_right hy).trans_eq continuum_power_aleph0
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' h (hm (hm h))).trans_eq continuum_mul_self

private def responds {X : Type} [TopologicalSpace X] (q : Question X) (p : Diagonal) :=
  Tendsto (fun k ↦ q.val.2 (p.val.1 k) (p.val.2 k)) atTop (𝓝 q.val.1)

private theorem criterion {X : J → Type} [∀ j, TopologicalSpace (X j)]
    {q : ∀ j, Branch → Question (X j)} (hq : ∀ j, Surjective (q j))
    {d : Branch → Diagonal} (hd : Surjective d) :
    Space .four (∀ j, X j) ↔
      Compatible (fun j b t ↦ responds (q j b) (d t)) := by
  rw [four_iff_diagonal]
  constructor
  · intro h b
    let x (j) := (q j (b j)).val.1
    let s (n m : ℕ) (j) := (q j (b j)).val.2 n m
    have hs (n) : Tendsto (s n) atTop (𝓝 x) :=
      tendsto_pi_nhds.mpr fun j ↦ (q j (b j)).property n
    obtain ⟨r, c, hr, ht⟩ := h x s hs
    obtain ⟨t, he⟩ := hd ⟨(r, c), hr⟩
    refine ⟨t, fun j ↦ ?_⟩
    change responds (q j (b j)) (d t)
    rw [he]
    exact tendsto_pi_nhds.mp ht j
  intro h x s hs
  let F (j) : Question (X j) := ⟨(x j, fun n m ↦ s n m j),
    fun n ↦ tendsto_pi_nhds.mp (hs n) j⟩
  choose b hb using fun j ↦ hq j (F j)
  obtain ⟨t, ht⟩ := h b
  refine ⟨(d t).val.1, (d t).val.2, (d t).property, tendsto_pi_nhds.mpr fun j ↦ ?_⟩
  change responds (F j) (d t)
  rw [← hb j]
  exact ht j

/-- In any family of nonempty non-indiscrete α₄ spaces, each of size
at most the continuum, the α₄ pattern of arbitrary products admits
a representation. There is no size bound on the indexing family. -/
theorem representable_of_products {X : V → Type} [∀ v, TopologicalSpace (X v)]
    [∀ v, Nonempty (X v)] [∀ v, NontrivialTopology (X v)]
    (hs : ∀ v, #(X v) ≤ 𝔠) (hx : ∀ v, Space .four (X v))
    (hp : ∀ (J : Type) (f : J → V), Space .four (∀ j, X (f j)) ↔ Q J f) :
    Representable Q := by
  choose q hq using fun v ↦ questions (hs v)
  obtain ⟨d, hd⟩ := diagonals
  let R (v : V) (b t : Branch) := responds (q v b) (d t)
  refine ⟨R, fun v b ↦ ?_, fun J f ↦ ?_⟩
  · obtain ⟨r, c, hr, ht⟩ :=
      four_iff_diagonal.mp (hx v) _ _ (q v b).property
    obtain ⟨t, he⟩ := hd ⟨(r, c), hr⟩
    refine ⟨t, ?_⟩
    unfold R
    rw [he]
    exact ht
  have hc : Space .four (∀ j, X (f j)) ↔ Compatible (R ∘ f) :=
    criterion (X := fun j ↦ X (f j)) (q := fun j ↦ q (f j)) (fun j ↦ hq (f j)) hd
  rw [← hp, ← hc]
  exact (and_iff_right_of_imp fun h ↦
    (small_of_four h).trans_le boundingNumber_le_continuum).symm

/-- Classification for arbitrary families of countable factors. Every
representable pattern is realised in the fourth gap with the same pattern
of sequentiality and both Fréchet properties in countable products. -/
theorem classify (h : pseudoIntersectionNumber = 𝔠) (Q : ∀ J : Type, (J → V) → Prop) :
    (∃ (X : V → Type) (_ : ∀ v, TopologicalSpace (X v)), (∀ v, Witness (X v)) ∧
      ∀ (J : Type) (f : J → V), Outcome J (∀ j, X (f j)) (Q J f)) ↔ Representable Q := by
  constructor
  · rintro ⟨X, t, hw, ho⟩
    have ha (v) := (hw v).almostDiscrete
    have ht (v) := (hw v).hausdorff
    have hc (v) := (hw v).countable
    have hn (v) : Nontrivial (X v) := AlmostDiscreteSpace.nontrivial
    exact representable_of_products (X := X)
      (fun _ ↦ mk_le_aleph0.trans aleph0_le_continuum) (fun v ↦ (hw v).gap.1)
      fun J f ↦ (ho J f).four
  rintro ⟨R, hr, hp⟩
  obtain ⟨X, t, hw, ho⟩ := realize_rules h
  exact ⟨X ∘ R, fun _ ↦ t _, fun v ↦ hw _ (hr v),
    fun J f ↦ (ho J (R ∘ f)).congr (hp J f).symm⟩

/-- Replace any number of α₄ spaces of size at most the continuum
by countable spaces in gap four, preserving the α₄ pattern exactly. -/
theorem simulate (h : pseudoIntersectionNumber = 𝔠)
    {X : V → Type} [∀ v, TopologicalSpace (X v)]
    [∀ v, Nonempty (X v)] [∀ v, NontrivialTopology (X v)]
    (hs : ∀ v, #(X v) ≤ 𝔠) (hx : ∀ v, Space .four (X v)) :
    ∃ (Y : V → Type) (_ : ∀ v, TopologicalSpace (Y v)), (∀ v, Witness (Y v)) ∧
      ∀ (J : Type) (f : J → V), Outcome J (∀ j, Y (f j)) (Space .four (∀ j, X (f j))) :=
  (classify h _).mpr (representable_of_products hs hx fun _ _ ↦ Iff.rfl)

end TopologyByExample.Alpha.Arity.Uniform
