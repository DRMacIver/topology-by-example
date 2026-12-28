/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Names.LettersFilter
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Present
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Uniform

/-!
# Positive sets with reserved tests

In the coding case one must keep the basic positivity assertion after
imposing arbitrary further columns. In the ordinary case the further
requirements hold identically. The same selection assertion applies in
both cases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Language Walsh CaptureFrame CaptureTraces

/-- Predicates of largeness on the letters. -/
abbrev Size := (ZFSet.{u} → Prop) → Prop

/-- The optional additional columns in a test of largeness. -/
abbrev Columns := ZFSet.{u} → ZFSet.{u} → Prop

/-- The positive sets are tested by a weaker assertion after imposing
an arbitrary further finite prescription. -/
structure Reserve (V : Set ZFSet.{u}) [TransitiveModel V] (P J : Size.{u})
    (K : Columns.{u}) : Prop where
  /-- The weak assertion passes to supersets. -/
  mono : ∀ ⦃R T⦄, J R → (∀ l ∈ ZFSet.omega, R l → T l) → J T
  /-- The columns are definable. -/
  definition : Definable2 V K
  /-- A mask is the conjunction of the corresponding columns. -/
  union : ∀ a b l, K (a ∪ b) l ↔ K a l ∧ K b l
  /-- Positivity means largeness with arbitrary additional columns. -/
  positive : ∀ R, P R ↔ ∀ a ∈ pool (aleph1In V), J fun l ↦ R l ∧ K a l
  /-- The weak assertion can be checked internally. -/
  internal : ∃ I, Presents V J I

namespace Reserve

open Germ CaptureGuides Filter

variable {P J : Size.{u}} {K : Columns.{u}} {U a : ZFSet.{u}} {R : ZFSet.{u} → Prop}

variable (h : Reserve V P J K)
include h

theorem basic (hr : P R) : J R :=
  h.mono ((h.positive R).mp hr _ (mem_pool.mpr Small.empty)) fun _ _ he ↦ he.1

theorem extra (hr : P R) (ha : Small (aleph1In V) a) : P fun l ↦ R l ∧ K a l := by
  refine (h.positive _).mpr fun b hb ↦
    h.mono ((h.positive _).mp hr _ (mem_pool.mpr (ha.union (mem_pool.mp hb)))) fun l _ he ↦ ?_
  obtain ⟨h₁, h₂⟩ := (h.union _ _ _).mp he.2
  exact ⟨⟨he.1, h₁⟩, h₂⟩

theorem auxiliary (ha : a ∈ V) : ZFSet.sep (K a) ZFSet.omega ∈ V := by
  exact sep_mem_of_definable (by zfdef [h.definition]) omega_mem

theorem test (D : Frame V S X B) (hs : Stored V S B) (ha : a ∈ V) :
    Unary S B fun l ↦ l ∈ ZFSet.omega ∧ K a l := by
  have hm := hs.real D.alg (h.auxiliary ha) ZFSet.sep_subset
  exact Read.of_iff D.alg.toDomain (Read.pred D.alg hm (.var 0)) fun _ _ ↦ ZFSet.mem_sep

theorem eventual (hc : Positive S B P) (hu : Ultra V U)
    (hp : ∀ d ∈ U, P (fun l ↦ l ∈ d)) (ha : Small (aleph1In V) a) :
    ∀ᶠ l in letters hu, K a l := by
  have hm := trans (pool_mem aleph1In_mem) (mem_pool.mpr ha)
  rcases decides hu (h.auxiliary hm) ZFSet.sep_subset with he | he
  · exact he.mono fun _ hh ↦ (ZFSet.mem_sep.mp hh).2
  obtain ⟨b, hb, hh⟩ := he
  obtain ⟨l, hl, hl', hk⟩ := hc.witness (h.extra (hp b hb) ha)
  exact (hh l hl' (ZFSet.mem_sep.mpr ⟨hl, hk⟩)).elim

end Reserve

/-- Sufficiently high further columns, at most the prescribed number. -/
def Beyond (V : Set ZFSet.{u}) [TransitiveModel V] (ξ : ZFSet.{u}) (k : ℕ) (b : ZFSet.{u}) :=
  Small (aleph1In V) b ∧ {α | α ∈ b}.ncard ≤ k ∧ ∀ α ∈ b, ξ ⊆ α

/-- Numerical selection for a positive class, with an upper bound on
the exceptional columns. -/
def Selects (V : Set ZFSet.{u}) [TransitiveModel V] (m : Language.{u}) (J : Size.{u})
    (K : Columns.{u}) :=
  ∀ {n p : ℕ} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    {x : ZFSet.{u} → ZFSet.{u} → Fin n → ℕ}
    {G : ZFSet.{u} → ZFSet.{u} → Fin p → Series ℕ},
    Binary m.space m.tests R → m.Labels x → m.Fields G →
    ∀ (r : ℕ) (e : Fin n → Bool) (k : ℕ),
    ∃ ξ ∈ aleph1In V, ∃ A : ZFSet.{u} → Exam ℕ, m.Scalar (fun t _ ↦ A t) ∧
      ∀ t ∈ m.space, (∀ n, J (Screen (R t) (x t) (G t) n)) →
      (∀ l, R t l → Function.Injective (x t l)) →
      ∀ (d : ℕ) (C : ℝ), (∀ l, R t l → ∀ i, Weight (G t l i) d C) →
      ∀ z, MeetsExam (A t) z → ∀ b, Beyond V ξ k b →
        J (fun l ↦ Pass (R t) (x t) e (G t) (threshold r) z l ∧ K b l)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {L q Y : ZFSet.{u}}

theorem ordinary_reserve (V : Set ZFSet.{u}) [TransitiveModel V] :
    Reserve V inhabited inhabited (fun _ _ ↦ True) := by
  refine ⟨?_, by zfdef, by simp, ?_, presents_inhabited V⟩
  · rintro _ _ ⟨l, hl, he⟩ h
    exact ⟨l, hl, h l hl he⟩
  intro R
  simp only [and_true]
  exact ⟨fun h _ _ ↦ h, fun h ↦ h _ (mem_pool.mpr Small.empty)⟩

theorem coding_reserve (h : Data V L q Y) (hs : S ∈ V) (hd : Domain S) :
    Reserve V (PositiveFor V L q Y) (Big L) (Mask L q Y) := by
  refine ⟨fun _ _ h' ↦ h'.mono h.letters, h.mask_def, ?_, fun _ ↦ Iff.rfl, ?_⟩
  · intro a b l
    simp only [Mask, ZFSet.mem_union]
    grind
  let D (t : ZFSet.{u}) := Big L fun l ↦ l ∈ t
  have he : Definable2 V fun z _ ↦ D z :=
    h.big_def hs hd (G := fun z _ l ↦ l ∈ z) (by zfdef)
  have hD : Definable1 V D := by zfdef [he]
  have hω := omega_mem (M := V)
  refine ⟨_, sep_mem_of_definable hD (powersetIn_mem hω), fun R hr ↦ ?_⟩
  rw [ZFSet.mem_sep, and_iff_right ((mem_powersetIn hω).mpr ⟨hr, ZFSet.sep_subset⟩)]
  exact ⟨fun hp ↦ hp.mono h.letters (fun _ hl he ↦ ZFSet.mem_sep.mpr ⟨hl, he⟩),
    fun hp ↦ Big.mono hp h.letters fun _ _ he ↦ (ZFSet.mem_sep.mp he).2⟩

variable (h : Base V X S) (D : Frame V S X (tests V X S))
  (hs : Stored V S (tests V X S)) (hcc : TraceCCC V X)
include h hs hcc

theorem select_ordinary : Selects V (language D) inhabited (fun _ _ ↦ True) := by
  intro n p R x G hr hx hf r e k
  obtain ⟨A, ha, he⟩ := ordinary_arrays h D hs hcc hr hx hf r e
  refine ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, _, ha, ?_⟩
  intro t ht hh hi d C hw z hz b hb
  obtain ⟨l, hl, he'⟩ := he t ht hh hi d C hw z hz
  exact ⟨l, hl, he', trivial⟩

theorem select_coding (hD : Data V L q Y) (hmv : M ⊆ V)
    (hl : Localizes M V S (tests V X S)) :
    Selects V (language D) (Big L) (Mask L q Y) := by
  intro n p R x G hr hx hf r e k
  obtain ⟨ξ, hξ, A, ha, he⟩ := robust_arrays h D hs hcc hD hmv hl hr hx hf r e k
  exact ⟨_, hξ, _, ha, fun t ht hh hi d C hw z hz b hb ↦
    he t ht hh hi d C hw z hz b hb.1 hb.2.1 hb.2.2⟩

end TopologyByExample.Forcing.CaptureSmall
