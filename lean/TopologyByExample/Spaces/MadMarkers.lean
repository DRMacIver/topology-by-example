/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin015
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.GenericPoints
public import Mathlib.Analysis.Real.Cardinality

/-!
# Rows and markers over a maximal almost disjoint family

An open set containing a marker can omit only finitely many rows. In the
flat space, a row or marker requires cofinitely many markers. In the layered
space each marker requires every marker at a strictly higher level.

The root belongs to the closure of the natural-number points but is not the
limit of any sequence of them. The maximal almost disjoint family is the one
used in the sequential Noetherian example.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MadMarkers

open MadSequentialNoetherian

/-- Two arrangements of the markers. -/
inductive Arrangement
  | flat
  | layered

open Arrangement

/-- A root and continuum many markers at each positive level. -/
inductive Marker
  | root
  | test (k : ℕ) (r : ℝ)

/-- The level of a marker. -/
def Marker.level : Marker → ℕ
  | root => 0
  | test k _ => k + 1

/-- Real labels allow arbitrary sequences to be assigned to markers. -/
def Marker.label : Marker → ℝ
  | root => 0
  | test _ r => r

instance : Infinite Marker :=
  Infinite.of_injective (Marker.test 0) fun _ _ h ↦ (Marker.test.inj h).2

theorem mk_marker : #Marker ≤ 𝔠 := by
  let f : Marker → Option (ℕ × ℝ)
    | .root => none
    | .test k r => some (k, r)
  have hi : Function.Injective f := by
    rintro (_ | ⟨k, r⟩) (_ | ⟨l, s⟩) <;> simp [f]
  refine (mk_le_of_injective hi).trans_eq ?_
  rw [mk_option, mk_prod, lift_id, lift_id, mk_nat, mk_real, aleph0_mul_continuum,
    add_one_eq aleph0_le_continuum]

theorem mk_rows : #mad ≤ 𝔠 := by
  refine (mk_subtype_le _).trans_eq ?_
  rw [mk_set, mk_nat, two_power_aleph0]

/-- In the layered version retain the marker and all strictly higher markers.
In the flat version keep all levels available. -/
def above (a : Arrangement) (p : Marker) : Set Marker :=
  {q | q = p ∨ a = flat ∨ p.level < q.level}

theorem mem_above (a : Arrangement) (p : Marker) : p ∈ above a p := Or.inl rfl

theorem above_root (a : Arrangement) (p : Marker) : p ∈ above a .root := by
  cases p with
  | root => exact Or.inl rfl
  | test k _ => exact Or.inr (Or.inr (Nat.zero_lt_succ k))

theorem above_trans {a : Arrangement} {p q r : Marker}
    (h : q ∈ above a p) (h' : r ∈ above a q) : r ∈ above a p := by
  rcases h with rfl | ha | hpq
  · exact h'
  · exact Or.inr (Or.inl ha)
  rcases h' with rfl | ha | hqr
  · exact Or.inr (Or.inr hpq)
  · exact Or.inr (Or.inl ha)
  exact Or.inr (Or.inr (hpq.trans hqr))

/-- A generic point, natural-number points, rows and markers. -/
inductive Space (a : Arrangement)
  | hub
  | cell (n : ℕ)
  | row (A : mad)
  | mark (p : Marker)

open Space

variable {a : Arrangement}

instance : Nontrivial (Space a) := ⟨hub, cell 0, by intro h; cases h⟩

/-- Indices of the rows in a set. -/
def rows (U : Set (Space a)) : Set mad := {A | row A ∈ U}

/-- Indices of the natural-number points in a set. -/
def cells (U : Set (Space a)) : Set ℕ := {n | cell n ∈ U}

/-- Indices of the markers in a set. -/
def marks (U : Set (Space a)) : Set Marker := {p | mark p ∈ U}

private theorem finite_compl_inter {X : Type} {S T : Set X} (hs : Sᶜ.Finite) (ht : Tᶜ.Finite) :
    (S ∩ T)ᶜ.Finite := by
  rw [compl_inter]
  exact hs.union ht

instance : TopologicalSpace (Space a) where
  IsOpen U := (∀ x ∈ U, hub ∈ U) ∧
    (∀ A ∈ rows U, (A.val \ cells U).Finite ∧ (a = flat → (marks U)ᶜ.Finite)) ∧
    (∀ p ∈ marks U, (rows U)ᶜ.Finite ∧ (a = flat → (marks U)ᶜ.Finite) ∧
      (a = layered → above a p ⊆ marks U))
  isOpen_univ := by
    have h : (marks (univ : Set (Space a)))ᶜ.Finite :=
      finite_empty.subset fun _ h ↦ h trivial
    refine ⟨fun _ _ ↦ trivial, fun _ _ ↦ ⟨?_, fun _ ↦ h⟩,
      fun _ _ ↦ ⟨?_, fun _ ↦ h, fun _ _ _ ↦ trivial⟩⟩
    · exact finite_empty.subset fun _ h ↦ h.2 trivial
    exact finite_empty.subset fun _ h ↦ h trivial
  isOpen_inter U V hu hv := by
    refine ⟨fun x hx ↦ ⟨hu.1 x hx.1, hv.1 x hx.2⟩, fun A ha ↦ ?_, fun p hp ↦ ?_⟩
    · obtain ⟨hf, hm⟩ := hu.2.1 A ha.1
      obtain ⟨hg, hn⟩ := hv.2.1 A ha.2
      refine ⟨(hf.union hg).subset ?_, fun he ↦ finite_compl_inter (hm he) (hn he)⟩
      intro n h
      by_cases hx : n ∈ cells U
      · exact Or.inr ⟨h.1, fun hy ↦ h.2 ⟨hx, hy⟩⟩
      exact Or.inl ⟨h.1, hx⟩
    obtain ⟨hf, hm, hi⟩ := hu.2.2 p hp.1
    obtain ⟨hg, hn, hj⟩ := hv.2.2 p hp.2
    exact ⟨finite_compl_inter hf hg, fun he ↦ finite_compl_inter (hm he) (hn he),
      fun he _ h ↦ ⟨hi he h, hj he h⟩⟩
  isOpen_sUnion _ ho := by
    refine ⟨fun x hx ↦ ?_, fun A ha ↦ ?_, fun p hp ↦ ?_⟩
    · obtain ⟨U, hu, h⟩ := mem_sUnion.mp hx
      exact subset_sUnion_of_mem hu ((ho U hu).1 x h)
    · obtain ⟨U, hu, h⟩ := mem_sUnion.mp ha
      obtain ⟨hf, hm⟩ := (ho U hu).2.1 A h
      exact ⟨hf.subset fun _ hn ↦ ⟨hn.1, fun hx ↦ hn.2 (subset_sUnion_of_mem hu hx)⟩,
        fun he ↦ (hm he).subset fun _ hn hx ↦ hn (subset_sUnion_of_mem hu hx)⟩
    obtain ⟨U, hu, h⟩ := mem_sUnion.mp hp
    obtain ⟨hf, hm, hi⟩ := (ho U hu).2.2 p h
    exact ⟨hf.subset fun _ hn hx ↦ hn (subset_sUnion_of_mem hu hx),
      fun he ↦ (hm he).subset fun _ hn hx ↦ hn (subset_sUnion_of_mem hu hx),
      fun he _ hq ↦ subset_sUnion_of_mem hu (hi he hq)⟩

instance : HasGenericPoint (Space a) :=
  ⟨hub, fun x ↦ specializes_iff_forall_open.mpr fun _ ho hx ↦ ho.1 x hx⟩

theorem isOpen_hub : IsOpen ({hub} : Set (Space a)) := by
  refine ⟨fun _ _ ↦ rfl, ?_, ?_⟩
  · intro _ h
    cases h
  intro _ h
  cases h

/-- The singleton of the hub is open and dense. -/
theorem denseIsolatedPoints : DenseIsolatedPoints (Space a) :=
  DenseIsolatedPoints.iff.mpr fun _ ho ⟨x, hx⟩ ↦ ⟨hub, ho.1 x hx, isOpen_hub⟩

/-- A non-marker distinct from the hub is closed. In the flat version every marker
is closed as well. -/
theorem isClosed_point {x : Space a} (h : x ≠ hub) (hm : a = layered → x ∉ range mark) :
    IsClosed ({x} : Set (Space a)) := by
  have hf {T : Type} (f : T → Space a) (hi : Function.Injective f) :
      (f ⁻¹' {x}).Finite :=
    (finite_singleton _).preimage hi.injOn
  have hf' : (marks ({x}ᶜ))ᶜ.Finite :=
    (hf mark (fun _ _ he ↦ mark.inj he)).subset fun _ hn ↦ not_not.mp hn
  apply isOpen_compl_iff.mp
  refine ⟨fun _ _ he ↦ h (Eq.symm he), fun A _ ↦ ⟨?_, fun _ ↦ hf'⟩,
    fun p _ ↦ ⟨?_, fun _ ↦ hf', ?_⟩⟩
  · exact (hf cell (fun _ _ he ↦ cell.inj he)).subset fun _ hn ↦ not_not.mp hn.2
  · exact (hf row (fun _ _ he ↦ row.inj he)).subset fun _ hn ↦ not_not.mp hn
  exact fun ha q _ he ↦ hm ha ⟨q, he⟩

/-- The flat space has open or closed singletons. -/
theorem tHalf : THalfSpace (Space flat) := by
  intro x
  by_cases hx : x = hub
  · subst x
    exact Or.inl isOpen_hub
  exact Or.inr (isClosed_point hx fun he ↦ by cases he)

/-- Delete one row, the corresponding natural-number points and finitely many more. -/
def omitRow (A : mad) (F : Set ℕ) : Set (Space a) :=
  {x | match x with
    | row B => B ≠ A
    | cell n => n ∉ A.val ∪ F
    | _ => True}

theorem isOpen_omitRow (A : mad) {F : Set ℕ} (hf : F.Finite) :
    IsOpen (omitRow (a := a) A F) := by
  have h : (marks (omitRow (a := a) A F))ᶜ.Finite := finite_empty.subset fun _ hn ↦ hn trivial
  refine ⟨fun _ _ ↦ trivial, fun B hb ↦ ⟨?_, fun _ ↦ h⟩, fun _ _ ↦
    ⟨(finite_singleton A).subset fun B hn ↦ by_contra hn, fun _ ↦ h, fun _ _ _ ↦ trivial⟩⟩
  refine ((finite_inter (show B ≠ A from hb)).union hf).subset fun n hn ↦ ?_
  rcases (show n ∈ A.val ∪ F from not_not.mp hn.2) with ha | h
  · exact Or.inl ⟨hn.1, ha⟩
  exact Or.inr h

/-- Every open neighbourhood of the root contains a row and almost all its terms. -/
theorem root_mem_closure (a : Arrangement) :
    mark .root ∈ closure (range (cell : ℕ → Space a)) := by
  have : Infinite mad := mad_infinite.to_subtype
  apply mem_closure_iff.mpr
  intro U ho hx
  obtain ⟨A, ha⟩ := (ho.2.2 .root hx).1.exists_notMem
  have hrow := (ho.2.1 A (not_not.mp ha)).1
  obtain ⟨n, hn, hm⟩ := (mad_isAD.1 A.val A.property).exists_notMem_finite hrow
  exact ⟨cell n, by_contra fun h ↦ hm ⟨hn, h⟩, mem_range_self n⟩

/-- Maximality blocks any sequence of natural-number points converging to the root. -/
theorem not_tendsto_root (a : Arrangement) (f : ℕ → ℕ) :
    ¬ Tendsto (fun i ↦ cell (f i)) atTop (𝓝 (mark .root : Space a)) := by
  intro h
  by_cases hf : (range f).Finite
  · obtain ⟨A, ha⟩ := mad_infinite.nonempty
    obtain ⟨i, hi⟩ := (h.eventually
      ((isOpen_omitRow (a := a) ⟨A, ha⟩ hf).eventually_mem
        (show mark .root ∈ _ from trivial))).exists
    exact hi (Or.inr (mem_range_self i))
  obtain ⟨A, ha, hi⟩ := mad_max hf
  obtain ⟨k, hk⟩ := eventually_atTop.mp (h.eventually
    ((isOpen_omitRow (a := a) ⟨A, ha⟩ finite_empty).eventually_mem
      (show mark .root ∈ _ from trivial)))
  apply hi
  refine ((finite_Iio k).image f).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, show n < k from lt_of_not_ge fun he ↦ hk n he (Or.inl hn), rfl⟩

/-- The root witnesses the failure of the Fréchet–Urysohn property. -/
theorem not_frechet : ¬ FrechetUrysohnSpace (Space a) := by
  intro _
  obtain ⟨s, hs, ht⟩ := mem_closure_iff_seq_limit.mp (root_mem_closure a)
  choose f hf using hs
  exact not_tendsto_root a f ((funext hf).symm ▸ ht)

end TopologyByExample.MadMarkers
