/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiPairs
import Mathlib.Topology.Compactness.Lindelof

/-!
# Only countably many pairs can register a difference

For any selected set of indices J, the tests carried by the endpoints from
J separate the closure of these endpoints. Lindelöfness of the square cuts
this to countably many tests for pairs distinguished by a fixed real
function. Each test uses only finitely many of the earlier endpoints, so
transfinite induction makes the set of distinguished indices countable.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set
open TopologyByExample.OpenProblems.Resolved.Retractions

namespace TopologyByExample.OpenProblems.Resolved.PsiLabels

variable {X I : Type} [TopologicalSpace X] [LinearOrder I]
  {S : System X} {p : I → X × X}

private theorem test_small (ha : Agrees S p) {J : Set I}
    (hJ : ∀ j ∈ J, (J ∩ Iio j).Countable) (t : S.T) (ht : t ∈ tests S (ends p J)) :
    {i ∈ J | S.fn t (p i).1 ≠ S.fn t (p i).2}.Countable := by
  let B (x : X) := {i ∈ J | x ∉ ends p (Iio i)}
  have hb (x : X) (hx : x ∈ S.supp t) : (B x).Countable := by
    obtain ⟨j, hj, he⟩ : ∃ j ∈ J, (p j).1 = x ∨ (p j).2 = x := by
      rcases ht hx with ⟨j, hj, he⟩ | ⟨j, hj, he⟩
      · exact ⟨j, hj, Or.inl he⟩
      · exact ⟨j, hj, Or.inr he⟩
    refine ((hJ j hj).insert j).mono ?_
    rintro i ⟨hi, hn⟩
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact Or.inr ⟨hi, hij⟩
    · exact Or.inl rfl
    · apply (hn _).elim
      exact he.imp (fun e ↦ ⟨j, hji, e⟩) (fun e ↦ ⟨j, hji, e⟩)
  refine ((S.supp t).countable_toSet.biUnion hb).mono ?_
  rintro i ⟨hi, hn⟩
  by_contra hu
  exact hn (ha i t fun x hx ↦ by
    by_contra h
    exact hu (mem_biUnion hx ⟨hi, h⟩))

private theorem step [LindelofSpace (X × X)] (ha : Agrees S p)
    {f : X → ℝ} (hf : Continuous f) (J : Set I)
    (hd : ∀ i ∈ J, f (p i).1 ≠ f (p i).2)
    (hJ : ∀ j ∈ J, (J ∩ Iio j).Countable) : J.Countable := by
  let A := closure (ends p J)
  let R := {z : X × X | f z.1 = f z.2}
  have hG : IsGδ R := isClosed_diagonal.isGδ.preimage (hf.prodMap hf)
  have hL : IsLindelof ((A ×ˢ A) ∩ Rᶜ) := by
    obtain ⟨V, ho, he⟩ := hG.eq_iInter_nat
    rw [he, compl_iInter, inter_iUnion]
    exact isLindelof_iUnion fun n ↦
      ((isClosed_closure.prod isClosed_closure).inter (ho n).isClosed_compl).isLindelof
  let T := tests S (ends p J)
  let U (t : T) := {z : X × X | S.fn t z.1 ≠ S.fn t z.2}
  have ho (t : T) : IsOpen (U t) :=
    isOpen_ne_fun ((S.continuous_fn t).comp continuous_fst)
      ((S.continuous_fn t).comp continuous_snd)
  have hc : (A ×ˢ A) ∩ Rᶜ ⊆ ⋃ t, U t := by
    rintro ⟨x, y⟩ ⟨⟨hx, hy⟩, h⟩
    by_contra hn
    apply h
    exact congrArg f (S.separates _ _ _ hx hy fun t ht ↦ by
      by_contra hne
      exact hn (mem_iUnion.mpr ⟨⟨t, ht⟩, hne⟩))
  obtain ⟨C, hC, hsub⟩ := hL.elim_countable_subcover U ho hc
  refine (hC.biUnion fun t _ ↦ test_small ha hJ t.val t.property).mono ?_
  intro i hi
  have hp : p i ∈ (A ×ˢ A) ∩ Rᶜ := ⟨⟨subset_closure (Or.inl ⟨i, hi, rfl⟩),
    subset_closure (Or.inr ⟨i, hi, rfl⟩)⟩, hd i hi⟩
  obtain ⟨t, ht, he⟩ := mem_iUnion₂.mp (hsub hp)
  exact mem_iUnion₂.mpr ⟨t, ht, hi, he⟩

/-- Every continuous real function distinguishes only countably many of the pairs. -/
public theorem sparse [LindelofSpace (X × X)] [WellFoundedLT I] (ha : Agrees S p)
    (f : X → ℝ) (hf : Continuous f) :
    {i | f (p i).1 ≠ f (p i).2}.Countable := by
  let J := {i | f (p i).1 ≠ f (p i).2}
  have small (i : I) : (J ∩ Iio i).Countable := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      refine step ha hf (J ∩ Iio i) (fun _ h ↦ h.1) ?_
      intro j hj
      have hc : (J ∩ Iio j).Countable := ih j hj.2
      exact hc.mono (show J ∩ Iio i ∩ Iio j ⊆ J ∩ Iio j from fun _ h ↦ ⟨h.1.1, h.2⟩)
  exact step ha hf J (fun _ h ↦ h) fun i _ ↦ small i

end TopologyByExample.OpenProblems.Resolved.PsiLabels
