/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Stages.Graph

/-!
# Rules for naming the orders of the mixed iteration

The successor order is formed before taking the next horizontal
extension. At a limit we first pass to the extension at the limit
itself. All parameters are tables of sets in the original model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStages

open TransitiveModel TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}

/-- The initial, one-point forcing. -/
def start (V : Set ZFSet.{u}) [TransitiveModel V] : ForcingPoset V where
  P := {∅}
  le := {ZFSet.pair ∅ ∅}
  one := ∅
  P_mem := singleton_mem (empty_mem V)
  le_mem := singleton_mem (pair_mem (empty_mem V) (empty_mem V))
  one_mem := empty_mem _
  one_mem_P := ZFSet.mem_singleton.mpr rfl
  le_subset := fun _ h ↦ by rw [ZFSet.mem_singleton.mp h]; simp
  le_refl := fun _ hp ↦ by rw [ZFSet.mem_singleton.mp hp]; simp
  le_trans := by
    intro p q r hl hk
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hl)
    exact hk
  le_one := fun _ hp ↦ by rw [ZFSet.mem_singleton.mp hp]; simp

/-- The initial order has the required form. -/
theorem start_stage : Stage (start V) ∅ where
  normal := by
    intro p q h
    rw [ZFSet.mem_singleton.mp h.1, ZFSet.mem_singleton.mp h.2.1]
    exact ZFSet.mem_singleton.mpr rfl
  top := rfl
  labels := fun _ hp ↦ Or.inl (ZFSet.mem_singleton.mp hp)

/-- A nonzero stage which is not a successor. -/
def Limit (i : ZFSet.{u}) := ∅ ∈ i ∧ ZFSet.sUnion i ∉ i

/-- The predecessor of a successor ordinal. -/
theorem previous (ho : i.IsOrdinal) : ZFSet.sUnion (insert i i) = i := by
  ext j
  rw [ZFSet.mem_sUnion]
  refine ⟨?_, fun h ↦ ⟨_, ZFSet.mem_insert_iff.mpr (Or.inl rfl), h⟩⟩
  rintro ⟨k, hk, hj⟩
  rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
  exacts [hj, ho.mem_trans hj hk]

/-- A nonzero limit ordinal is closed under successors. -/
theorem Limit.succ (h : Limit i) (ho : i.IsOrdinal) (hj : j ∈ i) : insert j j ∈ i := by
  have he : ZFSet.sUnion i = i :=
    ((isOrdinal_sUnion (fun _ ha ↦ ho.mem ha)).subset_iff_eq_or_mem ho).mp
      (ZFSet.isTransitive_iff_sUnion_subset.mp ho.isTransitive) |>.resolve_right h.2
  obtain ⟨k, hk, hjk⟩ := ZFSet.mem_sUnion.mp (show j ∈ ZFSet.sUnion i by rwa [he])
  apply (ZFSet.isOrdinal_succ (ho.mem hj)).mem_of_subset_of_mem ho _ hk
  intro a ha
  rcases ZFSet.mem_insert_iff.mp ha with rfl | ha
  exacts [hjk, (ho.mem hk).mem_trans ha hjk]

/-- The trichotomy used for the recursion. -/
theorem split (ho : i.IsOrdinal) : i = ∅ ∨ (∃ j, i = insert j j ∧ j.IsOrdinal) ∨ Limit i := by
  rcases (ZFSet.isOrdinal_empty.subset_iff_eq_or_mem ho).mp (ZFSet.empty_subset _) with he | hz
  · exact Or.inl he.symm
  by_cases h : ZFSet.sUnion i ∈ i
  · refine Or.inr (Or.inl ⟨_, ?_, ho.mem h⟩)
    ext j
    rw [ZFSet.mem_insert_iff]
    constructor
    · intro hj
      exact ((ho.mem hj).subset_iff_eq_or_mem (ho.mem h)).mp
        (fun _ ha ↦ ZFSet.mem_sUnion.mpr ⟨_, hj, ha⟩)
    rintro (rfl | hj)
    exacts [h, ho.mem_trans hj h]
  exact Or.inr (Or.inr ⟨hz, h⟩)

/-- The selection at a cut with horizontal forcing code `U`. -/
def Pick (R : Requirement.{u}) (V : Set ZFSet.{u}) (U b c d a : ZFSet.{u}) :=
  Read V U fun A L o ↦ Canonical R V A L o b c d a

/-- Uniform selection from the code of an order. -/
theorem pick (R : Requirement.{u}) (U b c d a : ℕ) :
    Uniform.{u} fun V _ ρ ↦ Pick R V (ρ U) (ρ b) (ρ c) (ρ d) (ρ a) := by
  unfold Pick Read triple
  uform [canonical R]

/-- Substitution of a triple of names into the selection formula. -/
theorem pick_terms (R : Requirement.{u})
    {U b c d a : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hU : Term U) (hb : Term b) (hc : Term c) (hd : Term d) (ha : Term a) :
    Uniform fun V _ ρ ↦ Pick R V (U V ρ) (b V ρ) (c V ρ) (d V ρ) (a V ρ) := by
  have h : Uniform.{u} fun V _ ρ ↦
      Read V (ρ 1) fun x y z ↦ Pick R V (ρ 0) x y z (ρ 2) := by
    unfold Read triple
    uform [pick R]
  exact (app₃ (R := fun V _ U X a ↦ Read V X fun x y z ↦ Pick R V U x y z a)
    h hU (hb.pair (hc.pair hd)) ha).of_iff fun V _ ρ hρ ↦
      read_iff (hb.mem V ρ hρ) (hc.mem V ρ hρ) (hd.mem V ρ hρ)

/-- Given the horizontal orders `E` and remaining pattern orders `T`,
determine the new name from the table `f` of previous names. -/
def Rule (Φ : Recipe.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] (E T i f a : ZFSet.{u}) :=
  (i = ∅ ∧ a = check ∅ (record (start V))) ∨
  (∃ j ∈ i, j = ZFSet.sUnion i ∧
    Pick (next Φ) V (apply E j) (apply f j) (check ∅ (apply T j)) (check ∅ i) a) ∨
  (Limit i ∧ Pick finish V (apply E i) (pack i f) (check ∅ i) (check ∅ ∅) a)

/-- A single formula for the recursion, including the tests for the case split. -/
theorem rule (Φ : Recipe.{u}) : Uniform.{u} fun V _ ρ ↦
    Rule Φ V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold Rule Limit
  have h₀ : Term.{u} fun V _ _ ↦ record (start V) := by
    exact (Term.insert .empty .empty).pair
      ((Term.insert (Term.pair .empty .empty) .empty).pair .empty)
  uform [h₀, checkTerm, Term.value, pick_terms (next Φ), pick_terms finish]
  exact ⟨fun _ _ ρ hρ ↦ pack_mem (hρ _) (hρ _),
    app₃ (R := fun _ _ a i f ↦ a = pack i f) pack_formula (.var 0)
      (.var (2 + 1)) (.var (3 + 1))⟩

end TopologyByExample.Forcing.CaptureStages
