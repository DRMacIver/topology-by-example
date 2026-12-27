/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BetterQuasiOrder.Middle
public import TopologyByExample.Theorems.BetterQuasiOrder.WordRules

/-!
# Sums of intervals in a word

The generation rules on words imply the elementary interval sum
rules on the positions of each fixed word.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BetterQuasiOrder

namespace Word

variable {Q : Type*} {r : Q → Q → Prop} (a : Word Q)

/-- A family of ordered pieces of S which cover S describes its subword as a sum. -/
def sumParts {I : Type} [LinearOrder I] (S : Set a.carrier) (f : I → Set a.carrier)
    (hsub : ∀ i, f i ⊆ S) (hcov : ∀ x ∈ S, ∃ i, x ∈ f i)
    (hsep : ∀ ⦃i j⦄, i < j → Before (f i) (f j)) :
    SumData (a.part S) (fun i ↦ a.part (f i)) where
  inc := fun i x ↦ ⟨x.val, hsub i x.property⟩
  mono := fun _ _ _ h ↦ h
  sep := fun _ _ hij x y ↦ hsep hij _ x.property _ y.property
  lab := fun _ _ ↦ rfl
  cover := by
    intro x
    obtain ⟨i, hi⟩ := hcov _ x.property
    exact ⟨i, ⟨x.val, hi⟩, rfl⟩

private theorem small (r : Q → Q → Prop) {S : Set a.carrier} (hs : S.Subsingleton) :
    Generated r (a.part S) := generated_short r hs.coe_sort

private theorem forward (f : ℕ → Set a.carrier)
    (hsep : ∀ ⦃i j⦄, i < j → Before (f i) (f j))
    (h : ∀ n, Generated r (a.part (f n))) : Generated r (a.part (⋃ n, f n)) :=
  (a.sumParts _ f (subset_iUnion f) (fun _ hx ↦ mem_iUnion.mp hx) hsep).generated h

private theorem backward (f : ℕ → Set a.carrier)
    (hsep : ∀ ⦃i j⦄, i < j → Before (f j) (f i))
    (h : ∀ n, Generated r (a.part (f n))) : Generated r (a.part (⋃ n, f n)) :=
  (a.sumParts _ (fun i : ℕᵒᵈ ↦ f i.ofDual) (fun i ↦ subset_iUnion f i.ofDual)
    (fun _ hx ↦ mem_iUnion.mp hx) (fun _ _ hij ↦ hsep hij)).generated_rev fun n ↦ h n.ofDual

private def firstTwo (S T : Set a.carrier) : ℕ → Set a.carrier
  | 0 => S
  | 1 => T
  | _ + 2 => ∅

private theorem pair {S T : Set a.carrier} (hsep : Before S T)
    (hs : Generated r (a.part S)) (ht : Generated r (a.part T)) :
    Generated r (a.part (S ∪ T)) := by
  let f := a.firstTwo S T
  have hc : ∀ n, f n ⊆ S ∪ T := by
    rintro (_ | _ | n)
    · exact subset_union_left
    · exact subset_union_right
    · exact empty_subset _
  have he : S ∪ T = ⋃ n, f n := by
    refine Subset.antisymm ?_ (iUnion_subset hc)
    exact union_subset (subset_iUnion f 0) (subset_iUnion f 1)
  rw [he]
  apply a.forward
  · rintro i (_ | _ | j) hij x hx y hy
    · exact (Nat.not_lt_zero i hij).elim
    · obtain rfl := Nat.eq_zero_of_le_zero (Nat.lt_succ_iff.mp hij)
      exact hsep _ hx _ hy
    · exact (notMem_empty _ hy).elim
  · rintro (_ | _ | n)
    · exact hs
    · exact ht
    · exact a.small r subsingleton_empty

/-- Sets of positions inducing generated words are closed under interval sums. -/
theorem sumClosed (r : Q → Q → Prop) :
    SumClosed (fun S ↦ Generated r (a.part S)) where
  small := a.small r
  pair := a.pair
  forward := a.forward
  backward := a.backward

/-- Return from the subword on the whole set of positions to the original word. -/
theorem generated_of_univ (h : Generated r (a.part univ)) : Generated r a := by
  let f : ℕ → Set a.carrier := fun n ↦ if n = 0 then univ else ∅
  have d : Nonempty (SumData a fun n ↦ a.part (f n)) := by
    refine ⟨⟨fun _ x ↦ x.val, fun _ _ _ h ↦ h, ?_, fun _ _ ↦ rfl,
      fun x ↦ ⟨0, ⟨x, mem_univ _⟩, rfl⟩⟩⟩
    rintro i (_ | j) hij x y
    · exact (Nat.not_lt_zero i hij).elim
    · exact (notMem_empty _ y.property).elim
  obtain ⟨d⟩ := d
  apply d.generated
  rintro (_ | n)
  · exact h
  · exact a.small r subsingleton_empty

end Word

end TopologyByExample.BetterQuasiOrder
