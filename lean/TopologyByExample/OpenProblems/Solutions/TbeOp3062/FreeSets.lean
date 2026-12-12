/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Combinatorics.Compactness
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.Fin

/-!
# Countably many free sets for a finite set mapping

A *set mapping* on a set `ι` assigns to each `a : ι` a set `A a` with `a ∉ A a`; a set `H` is
*free* if no element of `H` lies in `A a` for some `a ∈ H`. For set mappings with finite values,
`ι` is the union of countably many free sets (a special case of a theorem of G. Fodor). In the
language of colourings: there is `c : ι → ℕ` with `c b ≠ c a` whenever `b ∈ A a`
(`exists_coloring`).

The proof here is the standard compactness argument. On a finite set, the vertices with
`#(A a) = k` span a graph oriented with out-degrees at most `k`, which has a vertex of
in-degree at most `k`; removing it and colouring greedily gives a colouring with colours at most
`2k` (`exists_finite_coloring`). Rado's selection lemma (`Finset.rado_selection`) glues these
finite colourings, and pairing the colour with `#(A a)` separates vertices of different
out-degree.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Finset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3062

variable {ι : Type*}

/-- The colouring condition on a finite set, restricted to vertices of equal out-degree. -/
private def GoodOn (A : ι → Finset ι) (s : Finset ι) (g : ι → ℕ) : Prop :=
  (∀ a, g a ≤ 2 * (A a).card) ∧
    ∀ a ∈ s, ∀ b ∈ s, b ∈ A a → (A a).card = (A b).card → g a ≠ g b

/-- A finite set has a vertex whose in-degree, counted among vertices of the same out-degree,
is at most its out-degree. -/
private theorem exists_low_indegree [DecidableEq ι] (A : ι → Finset ι) (s : Finset ι)
    (hs : s.Nonempty) :
    ∃ v ∈ s, (s.filter fun u => v ∈ A u ∧ (A u).card = (A v).card).card ≤ (A v).card := by
  classical
  have key : ∑ v ∈ s, (s.filter fun u => v ∈ A u ∧ (A u).card = (A v).card).card ≤
      ∑ v ∈ s, (A v).card := by
    calc ∑ v ∈ s, (s.filter fun u => v ∈ A u ∧ (A u).card = (A v).card).card
        = ∑ v ∈ s, ∑ u ∈ s, if v ∈ A u ∧ (A u).card = (A v).card then 1 else 0 := by
          simp [Finset.card_filter]
      _ = ∑ u ∈ s, ∑ v ∈ s, if v ∈ A u ∧ (A u).card = (A v).card then 1 else 0 :=
          Finset.sum_comm
      _ ≤ ∑ u ∈ s, (A u).card := by
          refine Finset.sum_le_sum fun u _ => ?_
          calc ∑ v ∈ s, (if v ∈ A u ∧ (A u).card = (A v).card then 1 else 0)
              ≤ ∑ v ∈ s, (if v ∈ A u then 1 else 0) :=
                Finset.sum_le_sum fun v _ => by split_ifs <;> simp_all
            _ = (s.filter (· ∈ A u)).card := by simp [Finset.card_filter]
            _ ≤ (A u).card := Finset.card_le_card fun v hv => (Finset.mem_filter.1 hv).2
  obtain ⟨v, hv, h⟩ := Finset.exists_le_of_sum_le hs key
  exact ⟨v, hv, h⟩

private theorem exists_good (A : ι → Finset ι) (hA : ∀ a, a ∉ A a) :
    ∀ s : Finset ι, ∃ g, GoodOn A s g := by
  classical
  intro s
  induction s using Finset.strongInduction with
  | H s ih =>
    rcases s.eq_empty_or_nonempty with rfl | hs
    · exact ⟨fun _ => 0, fun _ => Nat.zero_le _, by simp⟩
    obtain ⟨v, hv, hin⟩ := exists_low_indegree A s hs
    obtain ⟨g, hgb, hg⟩ := ih (s.erase v) (Finset.erase_ssubset hv)
    set k := (A v).card
    let N := (s.erase v).filter fun u => (u ∈ A v ∨ v ∈ A u) ∧ (A u).card = k
    have hN : N.card ≤ 2 * k := by
      have hsub : N ⊆ (A v) ∪ (s.filter fun u => v ∈ A u ∧ (A u).card = k) := by
        intro u hu
        obtain ⟨hu, h1 | h1, h2⟩ := Finset.mem_filter.1 hu
        · exact Finset.mem_union_left _ h1
        · exact Finset.mem_union_right _ (Finset.mem_filter.2 ⟨Finset.mem_of_mem_erase hu, h1, h2⟩)
      calc N.card ≤ _ := Finset.card_le_card hsub
        _ ≤ (A v).card + _ := Finset.card_union_le _ _
        _ ≤ k + k := Nat.add_le_add_left hin _
        _ = 2 * k := by omega
    obtain ⟨c, hc, hcN⟩ : ∃ c ∈ Finset.range (2 * k + 1), c ∉ N.image g := by
      apply Finset.exists_mem_notMem_of_card_lt_card
      calc (N.image g).card ≤ N.card := Finset.card_image_le
        _ < 2 * k + 1 := by omega
        _ = _ := (Finset.card_range _).symm
    refine ⟨Function.update g v c, fun a => ?_, ?_⟩
    · by_cases h : a = v
      · subst h; simpa [k, Nat.lt_succ_iff] using hc
      · simpa [h] using hgb a
    · intro a ha b hb hab hcard
      have hne : a ≠ b := fun h => hA a (h ▸ hab)
      by_cases hav : a = v
      · subst hav
        have hbv : b ≠ a := Ne.symm hne
        have hbN : b ∈ N := Finset.mem_filter.2
          ⟨Finset.mem_erase.2 ⟨hbv, hb⟩, Or.inl hab, hcard.symm⟩
        simp only [Function.update_self, Function.update_of_ne hbv]
        exact fun h => hcN (Finset.mem_image.2 ⟨b, hbN, h.symm⟩)
      · by_cases hbv : b = v
        · subst hbv
          have haN : a ∈ N := Finset.mem_filter.2
            ⟨Finset.mem_erase.2 ⟨hav, ha⟩, Or.inr hab, hcard⟩
          simp only [Function.update_self, Function.update_of_ne hav]
          exact fun h => hcN (Finset.mem_image.2 ⟨a, haN, h⟩)
        · simp only [Function.update_of_ne hav, Function.update_of_ne hbv]
          exact hg a (Finset.mem_erase.2 ⟨hav, ha⟩) b (Finset.mem_erase.2 ⟨hbv, hb⟩) hab hcard

/-- A finite set mapping has a colouring by natural numbers in which no point has the colour of
a point of its image: equivalently, its domain is a countable union of free sets. -/
theorem exists_coloring (A : ι → Finset ι) (hA : ∀ a, a ∉ A a) :
    ∃ c : ι → ℕ, ∀ a, ∀ b ∈ A a, c b ≠ c a := by
  classical
  have h := exists_good A hA
  choose g hg using h
  let g' : Finset ι → (a : ι) → Fin (2 * (A a).card + 1) :=
    fun s a => ⟨g s a, Nat.lt_succ_of_le ((hg s).1 a)⟩
  have : ∀ a, Finite (Fin (2 * (A a).card + 1)) := fun _ => Finite.of_fintype _
  obtain ⟨χ, hχ⟩ := Finset.rado_selection g'
  refine ⟨fun a => Nat.pair (A a).card (χ a), fun a b hb h => ?_⟩
  obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.1 h
  obtain ⟨t, hst, ht⟩ := hχ {a, b}
  have ha := ht a (by simp)
  have hb' := ht b (by simp)
  refine (hg t).2 a (hst (by simp)) b (hst (by simp)) hb h1.symm ?_
  have := congrArg Fin.val ha
  have := congrArg Fin.val hb'
  simp only [g'] at *
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp3062
