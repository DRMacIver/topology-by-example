/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1772.Fibers
public import Mathlib.MeasureTheory.Measure.RegularityCompacts
public import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
public import Mathlib.MeasureTheory.Measure.Typeclasses.NullSingletonClass
public import TopologyByExample.Theorems.EventualBounds
public import TopologyByExample.Spaces.OmegaOne

/-!
# Choosing a projecting Hurewicz set by transfinite recursion

At a countable ordinal the accumulated restrictions still have conull vertical fibers.
We select a point in a prescribed fiber, omit one point of a prescribed uncountable closed
set, and handle one array of open sets. If an array can cover the final set, we choose one
term per row and retain only points eventually covered by these terms.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter MeasureTheory Topology Function
open scoped ENNReal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1772

/-- Cantor space. -/
abbrev C := ℕ → Bool
/-- The square of Cantor space. -/
abbrev Z := C × C

/-- An array of open sets with increasing rows. -/
structure Array where
  /-- The entries of the array. -/
  U : ℕ → ℕ → Set Z
  /-- Each entry is open. -/
  op : ∀ n m, IsOpen (U n m)
  /-- Each row increases with the column index. -/
  mono : ∀ n, Monotone (U n)

/-- Every row covers the designated set. -/
def Array.Covers (u : Array) (s : Set Z) : Prop := ∀ z ∈ s, ∀ n, ∃ m, z ∈ u.U n m

/-- A selection of one column per row eventually covers every point. -/
def Array.Captures (u : Array) (s : Set Z) : Prop :=
  ∃ g : ℕ → ℕ, ∀ z ∈ s, ∀ᶠ n in atTop, z ∈ u.U n (g n)

/-- Each vertical section contains almost every point of Cantor space. -/
def Full (μ : Measure C) (R : Set Z) := ∀ x : C, ∀ᵐ y ∂μ, (x, y) ∈ R

private theorem capture_old (u : Array) (P : Set Z) (hc : P.Countable) (h : u.Covers P) :
    u.Captures P := by
  classical
  choose k hk using fun (z : P) n ↦ h z z.property n
  let : Countable P := hc.to_subtype
  obtain ⟨g, hg⟩ := CardinalCharacteristics.isEventuallyBounded_of_countable
    (countable_range k)
  exact ⟨g, fun z hz ↦ (hg (k ⟨z, hz⟩) (mem_range_self _)).mono
    fun n hn ↦ u.mono n hn (hk ⟨z, hz⟩ n)⟩

variable (μ : Measure C) [IsProbabilityMeasure μ]
  [NullSingletonClass μ]

/-- The points and restrictions introduced at one stage of the recursion. -/
structure Stage where
  /-- The points selected at this stage. -/
  take : Set Z
  /-- Only finitely many points are selected at one stage. -/
  finite_take : take.Finite
  /-- All later stages must select points from this set. -/
  allow : Set Z
  /-- The new restriction leaves every vertical section conull. -/
  full : Full μ allow

private def Valid (u : Array) (x : C) (H P R : Set Z) (s : Stage μ) : Prop :=
  s.take ⊆ R ∧ (∃ y, (x, y) ∈ s.take) ∧
  (∃ z ∈ H, z ∉ P ∧ z ∉ s.take ∧ z ∉ s.allow) ∧
  (¬ u.Covers (P ∪ s.take) ∨ u.Captures (P ∪ s.take ∪ s.allow))

private theorem step_exists (u : Array) (x : C) (H P R : Set Z)
    (hH : ¬ H.Countable) (hP : P.Countable) (hR : Full μ R) :
    ∃ s : Stage μ, Valid μ u x H P R s := by
  classical
  obtain ⟨y, hy⟩ := (hR x).exists
  let p : Z := (x, y)
  have hp : p ∈ R := hy
  have avoid (T : Set Z) (ht : T.Finite) : ∃ z ∈ H, z ∉ P ∧ z ∉ T := by
    by_contra! h
    exact hH ((hP.union ht.countable).mono (fun z hz ↦ or_iff_not_imp_left.mpr (h z hz)))
  have full_compl (z : Z) : Full μ ({z}ᶜ : Set Z) := by
    intro a
    filter_upwards [μ.ae_ne z.2] with b hb
    exact fun he ↦ hb (congrArg Prod.snd he)
  by_cases hh : u.Covers (P ∪ R)
  · obtain ⟨g, hg⟩ := uniform_diagonal μ u.U u.op u.mono fun n a ↦
      (hR a).mono (fun b hb ↦ hh (a, b) (Or.inr hb) n)
    obtain ⟨f, hf⟩ := capture_old u (P ∪ {p}) (hP.union (countable_singleton _))
      fun z hz n ↦ hh z (hz.imp_right (fun he ↦ by simpa only [mem_singleton_iff.mp he] using hp)) n
    let W : Set Z := {z | ∀ᶠ n in atTop, z ∈ u.U n (g n)}
    obtain ⟨b, hb, hbP, hbp⟩ := avoid {p} (finite_singleton _)
    refine ⟨⟨{p}, finite_singleton _, W ∩ {b}ᶜ, fun a ↦ (hg a).and (full_compl b a)⟩,
      singleton_subset_iff.mpr hp, ⟨y, rfl⟩, ⟨b, hb, hbP, hbp, fun h ↦ h.2 rfl⟩,
      Or.inr ⟨fun n ↦ max (f n) (g n), ?_⟩⟩
    rintro z (hz | hz)
    · exact (hf z hz).mono fun n hn ↦ u.mono n (le_max_left _ _) hn
    · exact hz.1.mono fun n hn ↦ u.mono n (le_max_right _ _) hn
  · unfold Array.Covers at hh
    push Not at hh
    obtain ⟨z, hz, n, hn⟩ := hh
    let T : Set Z := insert p ({z} ∩ R)
    have ht : T.Finite := ((finite_singleton z).inter_of_left R).insert p
    obtain ⟨b, hb, hbP, hbT⟩ := avoid T ht
    refine ⟨⟨T, ht, {b}ᶜ, full_compl b⟩, insert_subset hp inter_subset_right, ⟨y, Or.inl rfl⟩,
      ⟨b, hb, hbP, hbT, fun he ↦ he rfl⟩, Or.inl ?_⟩
    intro hc
    have hzin : z ∈ P ∪ T := hz.imp_right (fun hr ↦ Or.inr ⟨rfl, hr⟩)
    exact (hc z hzin n).elim fun m hm ↦ hn m hm

include μ in
/-- The recursion selects a projecting set, omits a point of each designated
uncountable set and meets the eventual-selection requirement for every designated array. -/
theorem select_set (u : OmegaOne → Array) (x : OmegaOne → C)
    (H : OmegaOne → Set Z) (hH : ∀ a, ¬ (H a).Countable) :
    ∃ X : Set Z, (∀ a, ∃ y, (x a, y) ∈ X) ∧ (∀ a, ¬ H a ⊆ X) ∧
      ∀ a, (u a).Covers X → (u a).Captures X := by
  classical
  let step (a : OmegaOne) (p : ∀ b, b < a → Stage μ) := by
    let P := ⋃ i : Iio a, (p i.val i.property).take
    let R := ⋂ i : Iio a, (p i.val i.property).allow
    let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    have hP : P.Countable := countable_iUnion fun i ↦ (p i i.property).finite_take.countable
    have hR : Full μ R := by
      intro b
      simpa [R] using (ae_all_iff.mpr (fun i : Iio a ↦ (p i i.property).full b))
    exact (step_exists μ (u a) (x a) (H a) P R (hH a) hP hR).choose
  let t : OmegaOne → Stage μ := wellFounded_lt.fix step
  let P (a : OmegaOne) := ⋃ i : Iio a, (t i).take
  let R (a : OmegaOne) := ⋂ i : Iio a, (t i).allow
  have hv (a : OmegaOne) : Valid μ (u a) (x a) (H a) (P a) (R a) (t a) := by
    have heq : t a = step a (fun b _ ↦ t b) := wellFounded_lt.fix_eq _ _
    rw [heq]
    exact Classical.choose_spec _
  let X := ⋃ a, (t a).take
  have ht (a : OmegaOne) : (t a).take ⊆ X := subset_iUnion (fun b ↦ (t b).take) a
  have hprev (a : OmegaOne) : P a ⊆ X := iUnion_subset fun i ↦ ht i
  have hlater {a b : OmegaOne} (hab : a < b) : (t b).take ⊆ (t a).allow := by
    exact (hv b).1.trans (iInter_subset _ (⟨a, hab⟩ : Iio b))
  refine ⟨X, ?_, ?_, ?_⟩
  · intro a
    obtain ⟨y, hy⟩ := (hv a).2.1
    exact ⟨y, ht a hy⟩
  · intro a hsub
    obtain ⟨z, hz, hP, hT, hA⟩ := (hv a).2.2.1
    obtain ⟨b, hb⟩ := mem_iUnion.mp (hsub hz)
    rcases lt_trichotomy b a with h | rfl | h
    · exact hP (mem_iUnion.mpr ⟨⟨b, h⟩, hb⟩)
    · exact hT hb
    · exact hA (hlater h hb)
  · intro a hcov
    have hs : P a ∪ (t a).take ⊆ X := union_subset (hprev a) (ht a)
    obtain ⟨g, hg⟩ := (hv a).2.2.2.resolve_left
      (fun he ↦ he (fun z hz n ↦ hcov z (hs hz) n))
    refine ⟨g, ?_⟩
    rintro z hz
    obtain ⟨b, hb⟩ := mem_iUnion.mp hz
    apply hg z
    rcases lt_trichotomy b a with h | rfl | h
    · exact Or.inl (Or.inl (mem_iUnion.mpr ⟨⟨b, h⟩, hb⟩))
    · exact Or.inl (Or.inr hb)
    · exact Or.inr (hlater h hb)

end TopologyByExample.OpenProblems.Solutions.TbeOp1772
