/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Borel
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Deciders
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Operations on Borel predicates

Finite Boolean operations require no uniformity hypothesis. For a countable
family it suffices that the relation between an index and an input is first-order
over the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X A B C m I U : ZFSet.{u}}

/-- A union of two sets in a σ-algebra belongs to the algebra. -/
theorem SigmaClosed.union (h : SigmaClosed V U B) (hb : B ∈ V) (ha : A ∈ B) (hc : C ∈ B) :
    A ∪ C ∈ B := by
  have ha' := trans hb ha
  have hc' := trans hb hc
  rw [← ZFSet.sUnion_pair]
  refine h.join _ (upair_mem ha' hc') ?_ (isCountableIn_upair ha' hc')
  intro z hz
  rcases ZFSet.mem_pair.mp hz with rfl | rfl <;> assumption

/-- A definable countable disjunction is measurable in a σ-algebra if each instance is. -/
theorem SigmaClosed.indexed {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : SigmaClosed V U B) (hu : U ∈ V) (hi : I ∈ V) (hc : IsCountableIn V I)
    (hr : Definable2 V R) (hR : ∀ i ∈ I, ZFSet.sep (R i) U ∈ B) :
    ZFSet.sep (fun t ↦ ∃ i ∈ I, R i t) U ∈ B := by
  obtain ⟨E, he, hef, hh⟩ := collect_sets hi hu hr
  have hf (i) (hi : i ∈ I) : apply E i = ZFSet.sep (R i) U :=
    ZFSet.ext fun _ ↦ (hh _ hi _).trans ZFSet.mem_sep.symm
  have e : ZFSet.sep (fun t ↦ ∃ i ∈ I, R i t) U = ZFSet.sUnion (ran E) := by
    ext t
    rw [ZFSet.mem_sep, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨ht, i, hi, hr⟩
      exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hef hi⟩, (hh _ hi t).mpr ⟨ht, hr⟩⟩
    rintro ⟨Y, hy, ht⟩
    obtain ⟨i, hi, rfl⟩ := (CohenSymmetry.range_iff hef).mp hy
    obtain ⟨ht, hr⟩ := (hh _ hi _).mp ht
    exact ⟨ht, _, hi, hr⟩
  rw [e]
  refine h.join _ (ran_mem he) ?_ (isCountableIn_ran hi hc he hef)
  intro Y hy
  obtain ⟨i, hi, rfl⟩ := (CohenSymmetry.range_iff hef).mp hy
  rw [hf _ hi]
  exact hR _ hi

namespace Test

variable {P Q : ZFSet.{u} → Prop} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A test gives a set in the model. -/
theorem mem (h : Test V X m P) (hx : X ∈ V) (hm : m ∈ V) : ZFSet.sep P (tuples V X m) ∈ V :=
  trans (borel_mem _ hx _ hm) h

/-- A predicate can be changed off the domain. -/
theorem of_iff (h : Test V X m P) (e : ∀ t ∈ tuples V X m, P t ↔ Q t) :
    Test V X m Q := by
  have he : ZFSet.sep P (tuples V X m) = ZFSet.sep Q (tuples V X m) := by
    ext t
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    exact and_congr_right (e _)
  unfold Test at *
  exact he ▸ h

/-- Membership in a Borel set is a test. -/
theorem of_borel (hx : X ∈ V) (hm : m ∈ V) (ha : A ∈ borel V X m) :
    Test V X m (fun t ↦ t ∈ A) := by
  have he : ZFSet.sep (fun t ↦ t ∈ A) (tuples V X m) = A :=
    ZFSet.ext fun _ ↦ ZFSet.mem_sep.trans
      (and_iff_right_of_imp fun h ↦ borel_sub hx hm ha h)
  unfold Test
  rwa [he]

/-- Constant predicates are Borel. -/
theorem const (hx : X ∈ V) (hm : m ∈ V) (p : Prop) : Test V X m (fun _ ↦ p) := by
  by_cases h : p
  · exact (of_borel hx hm (borel_closed hx hm).full).of_iff
      fun _ ht ↦ iff_of_true ht h
  exact (of_borel hx hm (borel_closed hx hm).empty).of_iff
    fun _ _ ↦ iff_of_false (ZFSet.notMem_empty _) h

/-- Negation of a Borel predicate. -/
theorem not (h : Test V X m P) (hx : X ∈ V) (hm : m ∈ V) : Test V X m (fun t ↦ ¬ P t) := by
  refine (of_borel hx hm ((borel_closed hx hm).compl _ h)).of_iff fun t ht ↦ ?_
  rw [mem_neg, and_iff_right ht, ZFSet.mem_sep, and_iff_right ht]

/-- Disjunction of Borel predicates. -/
theorem or (h : Test V X m P) (h' : Test V X m Q) (hx : X ∈ V) (hm : m ∈ V) :
    Test V X m (fun t ↦ P t ∨ Q t) := by
  refine (of_borel hx hm ((borel_closed hx hm).union (borel_mem _ hx _ hm) h h')).of_iff
    fun t ht ↦ ?_
  rw [ZFSet.mem_union, ZFSet.mem_sep, ZFSet.mem_sep, and_iff_right ht, and_iff_right ht]

/-- Conjunction of Borel predicates. -/
theorem and (h : Test V X m P) (h' : Test V X m Q) (hx : X ∈ V) (hm : m ∈ V) :
    Test V X m (fun t ↦ P t ∧ Q t) := by
  refine (((h.not hx hm).or (h'.not hx hm) hx hm).not hx hm).of_iff fun _ _ ↦ ?_
  simp only [not_or, not_not]

/-- Implication between Borel predicates. -/
theorem imp (h : Test V X m P) (h' : Test V X m Q) (hx : X ∈ V) (hm : m ∈ V) :
    Test V X m (fun t ↦ P t → Q t) :=
  ((h.not hx hm).or h' hx hm).of_iff fun _ _ ↦ or_iff_not_imp_left.trans
    (by simp only [not_not])

/-- Equivalence between Borel predicates. -/
theorem iff (h : Test V X m P) (h' : Test V X m Q) (hx : X ∈ V) (hm : m ∈ V) :
    Test V X m (fun t ↦ P t ↔ Q t) :=
  ((h.imp h' hx hm).and (h'.imp h hx hm) hx hm).of_iff fun _ _ ↦ iff_iff_implies_and_implies.symm

/-- A countable existential quantifier. -/
theorem ex (hx : X ∈ V) (hm : m ∈ V) (hi : I ∈ V) (hc : IsCountableIn V I)
    (hr : Definable2 V R) (h : ∀ i ∈ I, Test V X m (R i)) :
    Test V X m (fun t ↦ ∃ i ∈ I, R i t) :=
  (borel_closed hx hm).indexed (tuples_mem _ hx _ hm) hi hc hr h

/-- A countable universal quantifier. -/
theorem all (hx : X ∈ V) (hm : m ∈ V) (hi : I ∈ V) (hc : IsCountableIn V I)
    (hr : Definable2 V R) (h : ∀ i ∈ I, Test V X m (R i)) :
    Test V X m (fun t ↦ ∀ i ∈ I, R i t) := by
  refine ((ex hx hm hi hc (R := fun i t ↦ ¬ R i t) (by zfdef [hr])
    (fun i hi ↦ (h i hi).not hx hm)).not hx hm).of_iff fun _ _ ↦ ?_
  simp only [not_exists, not_and, not_not]

end Test

end TopologyByExample.Forcing.CaptureTraces
