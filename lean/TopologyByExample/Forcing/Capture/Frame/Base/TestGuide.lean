/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Ultrafilter

/-!
# Guides on a measurable alphabet

On an uncountable alphabet the decisions of a chain need only cover
the test algebra. Restrict the generated family to that algebra.
Every request is itself a test on the alphabet, so this restriction
preserves all limits and all the installed requests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture.Trace

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B X Y U I J A D C : ZFSet.{u}}
variable {P : (ZFSet.{u} → Prop) → Prop} {Γ Δ : ZFSet.{u} → ZFSet.{u} → Prop}
variable {R : ZFSet.{u} → Prop}

/-- Restrict a test to a measurable alphabet. -/
theorem Algebra.sep (h : Algebra S B) (hY : Y ∈ B) (hr : Unary S B R) : ZFSet.sep R Y ∈ B := by
  have he : ZFSet.sep R Y = ZFSet.sep (fun l ↦ l ∈ Y ∧ R l) S := by
    ext l
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    exact (and_iff_right_of_imp fun hl ↦ h.sub hY hl.1).symm
  rw [he]
  exact h.conj (h.pred hY .var) hr.test

/-- An ultrafilter on the tests included in the alphabet. -/
structure TestFilter (B Y U : ZFSet.{u}) : Prop where
  /-- Only tests are selected. -/
  test : U ⊆ B
  /-- Each selection lies in the alphabet. -/
  sub : ∀ A ∈ U, A ⊆ Y
  /-- The alphabet itself is selected. -/
  univ : Y ∈ U
  /-- Selections are closed under finite intersections. -/
  inter : ∀ A ∈ U, ∀ D ∈ U, A ∩ D ∈ U
  /-- A test containing a selection is selected. -/
  mono : ∀ A ∈ U, ∀ D ∈ B, D ⊆ Y → A ⊆ D → D ∈ U
  /-- Every test within the alphabet is decided. -/
  decide : ∀ A ∈ B, A ⊆ Y → A ∈ U ∨ Y \ A ∈ U
  /-- Each selection has a member. -/
  witness : ∀ A ∈ U, ∃ l, l ∈ A

/-- A guide for requests on a measurable alphabet. -/
structure TestGuide (V : Set ZFSet.{u}) (S B Y : ZFSet.{u})
    (P : (ZFSet.{u} → Prop) → Prop) (Γ : ZFSet.{u} → ZFSet.{u} → Prop) (U : ZFSet.{u}) :
    Prop extends TestFilter B Y U where
  /-- The guide is an internal set. -/
  mem : U ∈ V
  /-- Limits of binary tests are tests. -/
  limits : Measurable S B U
  /-- Every selection is positive. -/
  positive : ∀ A ∈ U, P (fun l ↦ l ∈ A)
  /-- The guide respects the initial requests. -/
  initial : ∀ u ∈ S, Large U (Γ u)

namespace Chain

variable {F : Frame V S X B}

/-- Select all tests included in the alphabet and containing one request. -/
def selections (S B C Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun A ↦ A ⊆ Y ∧ Along S C (fun l ↦ l ∈ A) Y) B

/-- Membership in the restricted family. -/
theorem mem_selections : A ∈ selections S B C Y ↔
    A ∈ B ∧ A ⊆ Y ∧ Along S C (fun l ↦ l ∈ A) Y := ZFSet.mem_sep

/-- A predicate is large exactly when it contains an individual request. -/
theorem large_selections (h : Chain S B P C Y) (ha : Algebra S B) (hY : Y ∈ B) :
    Large (selections S B C Y) R ↔ Along S C R Y := by
  constructor
  · rintro ⟨a, ha, he⟩
    exact (mem_selections.mp ha).2.2.mono fun l _ hl ↦ he l hl
  · rintro ⟨g, hg, u, hu, hh⟩
    have ht : Unary S B (row g u) := (binary_row ha (h.sub hg)).app (.const hu) (.var 0)
    exact ⟨_, mem_selections.mpr ⟨ha.sep hY ht, ZFSet.sep_subset, g, hg, u, hu,
      fun _ hl he ↦ ZFSet.mem_sep.mpr ⟨hl, he⟩⟩, fun _ hl ↦
        hh _ (ZFSet.mem_sep.mp hl).1 (ZFSet.mem_sep.mp hl).2⟩

omit [TransitiveModel V] in
/-- The selected tests of a deciding chain form a filter. -/
theorem testFilter (h : Chain S B P C Y) (hP : Positive S B P Y) (hd : Deciding F C Y) :
    TestFilter B Y (selections S B C Y) := by
  have ha := F.alg
  have hY := hP.letters
  have dec (A) (ht : A ∈ B) (hs : A ⊆ Y) :
      A ∈ selections S B C Y ∨ Y \ A ∈ selections S B C Y := by
    rcases dichotomy_test (ha.sub hY) hd ht with hh | hh
    · exact .inl (mem_selections.mpr ⟨ht, hs, hh⟩)
    have hr : Unary S B (fun l ↦ l ∉ A) := Read.not ha (Read.pred ha ht (.var 0))
    exact .inr (mem_selections.mpr ⟨ha.sep hY hr, fun _ hl ↦ (ZFSet.mem_sdiff.mp hl).1,
      hh.mono fun _ hl hn ↦ ZFSet.mem_sdiff.mpr ⟨hl, hn⟩⟩)
  refine ⟨ZFSet.sep_subset, fun _ he ↦ (mem_selections.mp he).2.1, ?_, ?_, ?_, dec, ?_⟩
  · obtain ⟨g, hg⟩ := h.exists_mem
    exact mem_selections.mpr ⟨hY, fun _ h ↦ h, g, hg, ∅, ha.empty, fun _ hl _ ↦ hl⟩
  · intro A hA D hD
    obtain ⟨ht, hs, hA⟩ := mem_selections.mp hA
    obtain ⟨hu, _, hD⟩ := mem_selections.mp hD
    have he : A ∩ D ∈ B := ha.sep ht (Read.pred ha hu (.var 0))
    refine (dec _ he fun _ hl ↦ hs (ZFSet.mem_inter.mp hl).1).resolve_right fun hn ↦ ?_
    obtain ⟨l, _, h₁, h₂, h₃⟩ := h.triple hP hA hD (mem_selections.mp hn).2.2
    exact (ZFSet.mem_sdiff.mp h₃).2 (ZFSet.mem_inter.mpr ⟨h₁, h₂⟩)
  · intro A hA D ht hs he
    exact mem_selections.mpr ⟨ht, hs, (mem_selections.mp hA).2.2.mono fun _ _ hl ↦ he hl⟩
  · intro A hA
    obtain ⟨l, -, hl⟩ := hP.witness (h.positive hP (mem_selections.mp hA).2.2)
    exact ⟨l, hl⟩

/-- Every deciding chain generates a guide respecting all its requests. -/
theorem toTestGuide (F : Frame V S X B) (hs : Stored V S B) (hP : Positive S B P Y)
    (hc : C ∈ V) (h : Chain S B P C Y) (hd : Deciding F C Y)
    (hi : ∀ u ∈ S, Along S C (Γ u) Y) : TestGuide V S B Y P Γ (selections S B C Y) := by
  have hS := hs.domain
  have hY := trans hs.tests hP.letters
  have he {R} := h.large_selections (R := R) F.alg hP.letters
  refine ⟨h.testFilter hP hd, ?_, ?_, fun _ ha ↦
    h.positive hP (mem_selections.mp ha).2.2, fun u hu ↦ he.mpr (hi u hu)⟩
  · exact sep_mem_of_definable (by unfold Along Requires row; zfdef) hs.tests
  intro E hE
  refine Read.of_iff F.alg.toDomain (h.measurable hs hc hd hP E hE) fun ρ _ ↦ ?_
  exact (large_iff hS hc hY).trans he.symm

end Chain

/-- Construct a guide on any measurable alphabet, with additional dense tasks. -/
theorem testGuide (F : Frame V S X B) (hs : Stored V S B) (hP : Positive S B P Y)
    (hi : Presents V P I Y) (hΓ : Scheme S B P Γ) (hΔ : Tasks V J Δ) :
    ∃ U, TestGuide V S B Y P Γ U ∧ ∀ j ∈ J, Dense S B P (Δ j) Y →
      ∃ g ∈ B, Δ j g ∧ ∀ u ∈ S, Large U (row g u) := by
  obtain ⟨C, hc, h, hd, hi', hmore⟩ := deciding_chain F hs hP hi hΓ hΔ
  refine ⟨_, h.toTestGuide F hs hP hc hd hi', ?_⟩
  intro j hj hdense
  obtain ⟨g, hg, hh⟩ := hmore j hj hdense
  exact ⟨g, h.sub hg, hh, fun u hu ↦
    (h.large_selections F.alg hP.letters).mpr ⟨g, hg, u, hu, fun _ _ ↦ id⟩⟩

end TopologyByExample.Forcing.Capture.Trace
