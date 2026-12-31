/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Bisequential.Patterns
import Mathlib.Order.Filter.Finite
import Mathlib.Topology.Compactness.Compact

/-!
# Countable supports for choosing compact sets and open covers

Each support names a countable collection of ultrafilter sets and
a sample of points from them. It gives both a compact set meeting
the samples and a countable open cover whose members miss points
of every named set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Bisequential

universe u

open Set Filter Order
open SetTheory

/-- The two kinds of witnesses sought on each countable support. -/
structure Setup (X : Type u) [TopologicalSpace X] where
  /-- The ultrafilter providing the tests. -/
  q : Ultrafilter X
  /-- A countable sample associated with each test. -/
  pick : Set X → Set X
  /-- The samples are countable. -/
  count : ∀ A, (pick A).Countable
  /-- Meeting the tests with one compact set. -/
  compact : ∀ F : Set (Set X), F.Countable → F ⊆ {A | A ∈ q} →
    ∃ K : Set X, IsCompact K ∧ ∀ A ∈ F, (K ∩ (A ∩ pick A)).Nonempty
  /-- Missing the tests with the members of a countable k-cover. -/
  cover : ∀ F : Set (Set X), F.Countable → F ⊆ {A | A ∈ q} →
    (∀ E ⊆ F, E.Finite → ⋂₀ E ∈ F) →
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n)) ∧ (∀ K : Set X, IsCompact K → ∃ n, K ⊆ U n) ∧
      ∀ A ∈ F, ∀ n, ((U n)ᶜ ∩ (A ∩ ⋃ B ∈ F, pick B)).Nonempty

/-- Codes for the objects recorded by a support. -/
inductive Code (X : Type u)
  | pt (x : X)
  | test (A : Set X)
  | rule (P : Pattern X → Prop)
  | rank (α : OmegaOne)
  | model (e : ℕ → Code X)

variable {X : Type u}

open Code

theorem count_patterns {S : Set X} (hs : S.Countable) :
    {w : Pattern X | Within w S}.Countable := by
  have h := countable_ofPred_finite_subset ((countable_univ (α := ℕ)).prod hs)
  apply (h.preimage (show Function.Injective (fun w : Pattern X ↦ (w : Set _))
    from Finset.coe_injective)).mono
  exact fun w hw ↦ ⟨w.finite_toSet, fun a ha ↦ ⟨mem_univ _, hw a ha⟩⟩

namespace Setup

variable [TopologicalSpace X] (D : Setup X)

/-- Add the members of recorded supports, the samples of named sets,
finite intersections, and all tests at patterns of named points. -/
def steps (s : Set (Code X)) : Set (Code X) :=
  (⋃ e ∈ model ⁻¹' s, range e) ∪
  (⋃ A ∈ test ⁻¹' s, pt '' D.pick A) ∪
  ((fun E ↦ test (⋂₀ E)) '' {E | Set.Finite E ∧ E ⊆ test ⁻¹' s}) ∪
  ⋃ P ∈ rule ⁻¹' s, ⋃ w ∈ {w | Within w (pt ⁻¹' s)},
    range fun t : ℕ × List ℕ ↦ test (Pattern.test D.q P w t.1 t.2)

theorem count_steps {s : Set (Code X)} (hs : s.Countable) : (D.steps s).Countable := by
  have hm := hs.preimage (show Function.Injective (@model X) from fun _ _ ↦ model.inj)
  have ht := hs.preimage (show Function.Injective (@test X) from fun _ _ ↦ test.inj)
  have hp := hs.preimage (show Function.Injective (@pt X) from fun _ _ ↦ pt.inj)
  have hr := hs.preimage (show Function.Injective (@rule X) from fun _ _ ↦ rule.inj)
  exact (((hm.biUnion fun _ _ ↦ countable_range _).union
    (ht.biUnion fun A _ ↦ (D.count A).image pt)).union
    ((countable_ofPred_finite_subset ht).image _)).union
    (hr.biUnion fun _ _ ↦ (count_patterns hp).biUnion fun _ _ ↦ countable_range _)

/-- A countable set of codes closed under the recording rules. -/
structure Support where
  /-- The codes recorded. -/
  val : Set (Code X)
  /-- Countability. -/
  count : val.Countable
  /-- Each finite subset gives the required codes. -/
  closed : ∀ s ⊆ val, s.Finite → D.steps s ⊆ val

variable {D}

namespace Support

variable (M : D.Support)

/-- The points named by the support. -/
def pts : Set X := pt ⁻¹' M.val

/-- The named members of the ultrafilter. -/
def tests : Set (Set X) := {A | A ∈ D.q} ∩ (test ⁻¹' M.val)

theorem tests_count : M.tests.Countable :=
  (M.count.preimage (show Function.Injective (@test X) from fun _ _ ↦ test.inj)).mono
    inter_subset_right

theorem inter_mem {E : Set (Set X)} (he : E ⊆ M.tests) (hf : E.Finite) :
    ⋂₀ E ∈ M.tests := by
  refine ⟨(Filter.sInter_mem hf).mpr fun A ha ↦ (he ha).1, ?_⟩
  exact M.closed (test '' E) (image_subset_iff.mpr fun _ h ↦ (he h).2) (hf.image _)
    (Or.inl (Or.inr ⟨E, ⟨hf, subset_preimage_image _ _⟩, rfl⟩))

theorem picks {A : Set X} (h : A ∈ M.tests) : D.pick A ⊆ M.pts := by
  intro y hy
  exact M.closed {test A} (singleton_subset_iff.mpr h.2) (finite_singleton _)
    (Or.inl (Or.inl (Or.inr (mem_iUnion₂.mpr ⟨A, rfl, mem_image_of_mem pt hy⟩))))

theorem model_mem {e : ℕ → Code X} (h : model e ∈ M.val) : range e ⊆ M.val :=
  fun _ he ↦ M.closed {model e} (singleton_subset_iff.mpr h) (finite_singleton _)
    (Or.inl (Or.inl (Or.inl (mem_iUnion₂.mpr ⟨e, rfl, he⟩))))

theorem rule_mem {P : Pattern X → Prop} {w : Pattern X} (h : rule P ∈ M.val)
    (hw : Within w M.pts) (c l) : Pattern.test D.q P w c l ∈ M.tests := by
  let S : Set (Code X) := insert (rule P) ((fun a ↦ pt a.2) '' (w : Set (ℕ × X)))
  have hs : S ⊆ M.val := insert_subset h (image_subset_iff.mpr hw)
  have hf : S.Finite := (w.finite_toSet.image _).insert _
  have hp : Within w (pt ⁻¹' S) := fun a ha ↦
    mem_insert_of_mem _ ⟨a, ha, rfl⟩
  refine ⟨Pattern.side_mem _ _, M.closed S hs hf (Or.inr ?_)⟩
  exact mem_iUnion₂.mpr ⟨P, mem_insert _ _,
    mem_iUnion₂.mpr ⟨w, hp, ⟨(c, l), rfl⟩⟩⟩

/-- The chosen compact set. -/
def K := (D.compact M.tests M.tests_count inter_subset_left).choose

theorem compact_K : IsCompact M.K :=
  (D.compact M.tests M.tests_count inter_subset_left).choose_spec.1

/-- The chosen open sets. -/
def U := (D.cover M.tests M.tests_count inter_subset_left
  (fun _ h ↦ M.inter_mem h)).choose

theorem open_U (n) : IsOpen (M.U n) :=
  (D.cover M.tests M.tests_count inter_subset_left
    (fun _ h ↦ M.inter_mem h)).choose_spec.1 n

theorem cofinal_U (K : Set X) (h : IsCompact K) : ∃ n, K ⊆ M.U n :=
  (D.cover M.tests M.tests_count inter_subset_left
    (fun _ h ↦ M.inter_mem h)).choose_spec.2.1 K h

/-- A later compact set can be used even when choosing points in an earlier support. -/
theorem ready_K {N : D.Support} (h : M.val ⊆ N.val) {P : Pattern X → Prop}
    (hp : rule P ∈ M.val) : Pattern.Ready D.q P N.K M.pts := by
  intro w hw c l
  have ht := M.rule_mem hp hw c l
  have hn : Pattern.test D.q P w c l ∈ N.tests := ⟨ht.1, h ht.2⟩
  obtain ⟨x, hx, ha, hy⟩ :=
    (D.compact N.tests N.tests_count inter_subset_left).choose_spec.2 _ hn
  exact ⟨x, hx, ha, M.picks ht hy⟩

theorem ready_U {P : Pattern X → Prop} (hp : rule P ∈ M.val) (n) :
    Pattern.Ready D.q P (M.U n)ᶜ M.pts := by
  intro w hw c l
  obtain ⟨x, hx, ha, hy⟩ := (D.cover M.tests M.tests_count inter_subset_left
    (fun _ h ↦ M.inter_mem h)).choose_spec.2.2 _ (M.rule_mem hp hw c l) n
  obtain ⟨A, he, hy⟩ := mem_iUnion₂.mp hy
  exact ⟨x, hx, ha, M.picks he hy⟩

end Support

end Setup

end TopologyByExample.Bisequential
