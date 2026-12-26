/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeightLines.Selections
import Mathlib.Order.Zorn

/-!
# Completing the families at each cut

A maximal almost disjoint family of eligible sets includes every prescribed
transversal. Index its members injectively by vertical labels. Joining each
member to the corresponding upper side leaves no infinite set approaching
the cut almost disjoint from the entire family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.HeightLines

open SplitBranch

/-- An almost disjoint family of additional parts at a fixed cut. -/
def Admissible (t : Cut) (F : Set (Set Point)) : Prop :=
  (∀ A ∈ F, Eligible t A) ∧ F.Pairwise (fun A B ↦ (A ∩ B).Finite)

theorem exists_family (t : Cut) :
    ∃ F, range (transversal t) ⊆ F ∧ Maximal (Admissible t) F := by
  refine zorn_subset_nonempty {F | Admissible t F} ?_ _ ?_
  · intro c hc hch _
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
    · rintro A ⟨s, hs, hAs⟩
      exact (hc hs).1 A hAs
    · rintro A ⟨s, hs, hAs⟩ B ⟨u, hu, hBu⟩ hne
      rcases hch.total hs hu with h | h
      · exact (hc hu).2 (h hAs) hBu hne
      exact (hc hs).2 hAs (h hBu) hne
  · refine ⟨forall_mem_range.mpr (eligible_transversal t), ?_⟩
    rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ hne
    exact transversal_finite (mt (congrArg (transversal t)) hne)

/-- Fix one maximal extension at every cut. -/
def family (t : Cut) := (exists_family t).choose

/-- A member of the additional family comes with a countable enumeration. -/
abbrev Member (t : Cut) := ↥(family t)

theorem admissible (t : Cut) : Admissible t (family t) := (exists_family t).choose_spec.2.1

theorem eligible {t : Cut} (A : Member t) : Eligible t A.val :=
  (admissible t).1 _ A.property

theorem finite_inter {t : Cut} {A B : Member t} (hne : A ≠ B) : (A.val ∩ B.val).Finite :=
  (admissible t).2 A.property B.property (mt Subtype.ext hne)

theorem meets_member {t : Cut} {A : Set Point} (h : Eligible t A) :
    ∃ B : Member t, (A ∩ B.val).Infinite := by
  by_contra! hn
  have had : Admissible t (insert A (family t)) := by
    constructor
    · rintro B (rfl | hb)
      · exact h
      exact (admissible t).1 _ hb
    · rintro B (rfl | hb) C (rfl | hc) hne
      · exact (hne rfl).elim
      · exact hn ⟨C, hc⟩
      · rw [inter_comm]
        exact hn ⟨B, hb⟩
      exact (admissible t).2 hb hc hne
  have hm : A ∈ family t :=
    (exists_family t).choose_spec.2.2 had (subset_insert _ _) (mem_insert _ _)
  exact h.infinite (by simpa using hn ⟨A, hm⟩)

/-- A point can be recorded by a sequence of natural numbers. -/
def code : Point → Label
  | .base => fun _ ↦ 0
  | .node i n q => fun k ↦ Nat.casesOn k (Nat.pair n
      ((Countable.exists_injective_nat {r : ℚ // 0 < r}).choose q) + 1) i

theorem code_injective : Function.Injective code := by
  rintro (_ | ⟨i, n, q⟩) (_ | ⟨j, m, r⟩) h
  · rfl
  · exact (Nat.succ_ne_zero _ (congrFun h.symm 0)).elim
  · exact (Nat.succ_ne_zero _ (congrFun h 0)).elim
  have hi : i = j := funext fun k ↦ congrFun h (k + 1)
  obtain ⟨hn, hq⟩ := Nat.pair_eq_pair.mp (Nat.succ.inj (congrFun h 0))
  have he := (Countable.exists_injective_nat {r : ℚ // 0 < r}).choose_spec hq
  rw [hi, hn, he]

variable {t : Cut}

/-- An enumeration of the points of a member of the family. -/
def enumerate (A : Member t) : ℕ → Point :=
  ((eligible A).small.exists_eq_range (eligible A).infinite.nonempty).choose

theorem range_enumerate (A : Member t) : range (enumerate A) = A.val :=
  ((eligible A).small.exists_eq_range (eligible A).infinite.nonempty).choose_spec.symm

/-- Use disjoint coordinates to record the successive points. -/
def label (A : Member t) : Label := fun n ↦ code (enumerate A n.unpair.1) n.unpair.2

theorem label_injective : Function.Injective (label (t := t)) := by
  intro A B h
  have he : enumerate A = enumerate B := by
    funext i
    apply code_injective
    funext j
    simpa only [label, Nat.unpair_pair] using congrFun h (Nat.pair i j)
  exact Subtype.ext (by rw [← range_enumerate, ← range_enumerate, he])

open scoped Classical in
/-- Unused labels are assigned the empty set. -/
def assigned (t : Cut) (i : Label) : Set Point :=
  if h : ∃ A : Member t, label A = i then h.choose.val else ∅

theorem assigned_label (A : Member t) : assigned t (label A) = A.val := by
  have h : ∃ B : Member t, label B = label A := ⟨A, rfl⟩
  rw [assigned, dite_eq_left h, label_injective h.choose_spec]

theorem assigned_cases (t : Cut) (i : Label) :
    assigned t i = ∅ ∨ ∃ A : Member t, label A = i ∧ assigned t i = A.val := by
  by_cases h : ∃ A : Member t, label A = i
  · obtain ⟨A, rfl⟩ := h
    exact .inr ⟨A, rfl, assigned_label A⟩
  exact .inl (dite_eq_right h)

end TopologyByExample.HeightLines
