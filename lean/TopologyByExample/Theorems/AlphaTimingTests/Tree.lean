/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTimingTests.Step
import all TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Building a binary tree of ultrafilters

The choices at a stage are functions of the earlier sets. If two
branches led to the same ultrafilter, induction would force them
to choose the same bit at every stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function
open scoped TopologyByExample Cardinal

namespace TopologyByExample.Alpha.Timing.Ultra.Tree

open CardinalCharacteristics SetTheory

variable {ι : Type} [LinearOrder ι] [WellFoundedLT ι]

private def split (f : ℕ → ℕ) (F : Set (Set ℕ)) : Bool → Set ℕ := by
  classical
  exact if h : HasPseudoIntersection F then (choices f F h).choose else fun _ ↦ ∅

private theorem split_spec {f : ℕ → ℕ} {F : Set (Set ℕ)} (h : HasPseudoIntersection F) :
    (∀ b, Step f F (split f F b)) ∧ Disjoint (split f F false) (split f F true) := by
  classical
  rw [split, dite_eq_left h]
  exact (choices f F h).choose_spec

private def trace (f : ι → ℕ → ℕ) (a : ι → Bool) : ι → Set ℕ :=
  wellFounded_lt.fix fun i rec ↦ split (f i) (range fun j : Iio i ↦ rec j j.property) (a i)

private def past (f : ι → ℕ → ℕ) (a : ι → Bool) (i : ι) : Set (Set ℕ) :=
  range fun j : Iio i ↦ trace f a j

private theorem trace_eq (f : ι → ℕ → ℕ) (a : ι → Bool) (i : ι) :
    trace f a i = split (f i) (past f a i) (a i) := by
  rw [trace, WellFounded.fix_eq]
  rfl

variable (hc : ∀ i : ι, #(Iio i) < pseudoIntersectionNumber) (f : ι → ℕ → ℕ)

include hc in
private theorem valid (a : ι → Bool) (i : ι) :
    HasPseudoIntersection (past f a i) ∧ Step (f i) (past f a i) (trace f a i) := by
  induction i using WellFoundedLT.induction with
  | _ i ih =>
    have hp : HasPseudoIntersection (past f a i) := by
      refine short_chain (fun j : Iio i ↦ trace f a j) (fun j ↦ (ih _ j.property).2.infinite)
        (fun j k h ↦ (ih _ k.property).2.below _ ?_) (hc i)
      exact ⟨⟨j, h⟩, rfl⟩
    refine ⟨hp, ?_⟩
    rw [trace_eq]
    exact (split_spec hp).1 _

include hc in
/-- Distinct branches yield distinct free ultrafilters, each deciding
all the functions on the given list. -/
theorem branches :
    ∃ q : (ι → Bool) → Ultrafilter ℕ, Injective q ∧
      ∀ a, IsFreeUltrafilter (q a) ∧ ∀ i, ∃ A ∈ q a, Decides (f i) A := by
  choose q hq hm using fun a ↦ extend_chain (trace f a)
    (fun i ↦ (valid hc f a i).2.infinite)
    (fun i j h ↦ (valid hc f a j).2.below _ ⟨⟨i, h⟩, rfl⟩)
  refine ⟨q, ?_, fun a ↦ ⟨hq a, fun i ↦ ⟨_, hm a i, (valid hc f a i).2.decides⟩⟩⟩
  intro a b he
  have h (i : ι) : a i = b i ∧ trace f a i = trace f b i := by
    induction i using WellFoundedLT.induction with
    | _ i ih =>
      have hp : past f a i = past f b i :=
        congrArg Set.range (funext fun j : Iio i ↦ (ih j j.property).2)
      have ha := hm a i
      have hb := hm b i
      rw [he, trace_eq] at ha
      rw [trace_eq, ← hp] at hb
      obtain ⟨n, hn, hn'⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem ha hb)
      have hd := (split_spec (f := f i) (valid hc f a i).1).2
      have he' : a i = b i := by
        cases e : a i <;> cases e' : b i <;> try rfl
        · exact (disjoint_left.mp hd (e ▸ hn) (e' ▸ hn')).elim
        exact (disjoint_left.mp hd (e' ▸ hn') (e ▸ hn)).elim
      exact ⟨he', by rw [trace_eq, trace_eq f b, hp, he']⟩
  exact funext fun i ↦ (h i).1

end TopologyByExample.Alpha.Timing.Ultra.Tree
