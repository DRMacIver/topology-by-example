/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaPairedLimits
import all TopologyByExample.Theorems.AlphaInjection

/-!
# The two ingredients of diagonal selection for iterated limits

Compared with the common-limit case, asking for one paired diagonal in
an iterated limit adds exactly the idempotence of sequential closure.
The Baire property of the pair colourings promotes this condition to
the Ramsey property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample.Alpha

/-- Every iterated limit has a convergent paired diagonal. -/
def PairedLimits (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (s : ℕ → ℕ → X) (y : ℕ → X), (∀ i, Tendsto (s i) atTop (𝓝 (y i))) →
    Tendsto y atTop (𝓝 x) → ∃ t, StrictMono t ∧ Tendsto (paired s t) atTop (𝓝 x)

variable {X : Type*} [TopologicalSpace X]

/-- A convergent triangle gives the corresponding paired diagonal. -/
theorem Ramsey.pairedLimits (h : Ramsey X) : PairedLimits X := by
  intro x s y hs hy
  obtain ⟨M, hm, ht⟩ := h x s y hs hy
  let A : Ellentuck := ⟨M, hm⟩
  exact ⟨enumeration A, enumeration_strictMono A, triangle_iff_paired.mp ht _
    (enumeration_strictMono A) (enumeration_range A).subset⟩

/-- Constant row limits give the fourth α-property. -/
theorem PairedLimits.four (h : PairedLimits X) : Space .four X :=
  ⟨fun x ↦ four_iff_paired.mpr fun s hs ↦ h x s (fun _ ↦ x) hs tendsto_const_nhds⟩

/-- One application of sequential closure suffices. -/
theorem PairedLimits.idempotent (h : PairedLimits X) (A : Set X) :
    IsSeqClosed (seqClosure A) := by
  intro y x hy ht
  choose s hs hl using hy
  obtain ⟨t, -, he⟩ := h x s y hl ht
  exact ⟨paired s t, fun _ ↦ hs _ _, he⟩

/-- With idempotent sequential closure, selecting in the tails of the
upper triangle reduces the iterated limit to a common-limit matrix. -/
theorem Space.paired_of_idempotent (h : Space .four X)
    (hc : ∀ A : Set X, IsSeqClosed (seqClosure A)) {x : X}
    {s : ℕ → ℕ → X} {y : ℕ → X} (hs : ∀ i, Tendsto (s i) atTop (𝓝 (y i)))
    (hy : Tendsto y atTop (𝓝 x)) (M : Set ℕ) (hm : M.Infinite) :
    ∃ t, StrictMono t ∧ range t ⊆ M ∧ Tendsto (paired s t) atTop (𝓝 x) := by
  let A (n : ℕ) := {z | ∃ i ∈ M, ∃ j ∈ M, n ≤ i ∧ i < j ∧ s i j = z}
  choose e he hl using fun n ↦ hm.exists_gt n
  let g (n k : ℕ) := e (n + k)
  have hg (n : ℕ) : Tendsto (g n) atTop atTop :=
    tendsto_atTop_mono (fun k ↦ (Nat.le_add_left _ _).trans (hl _).le) tendsto_id
  have hx (n) : x ∈ seqClosure (A n) := by
    refine hc (A n) ?_ (hy.comp (hg n))
    intro k
    let i := g n k
    exact ⟨s i ∘ g i, fun l ↦
      ⟨i, he _, _, he (i + l), (Nat.le_add_right _ _).trans (hl _).le,
        (Nat.le_add_right _ _).trans_lt (hl _), rfl⟩, (hs i).comp (hg i)⟩
  choose z hz ht using hx
  obtain ⟨t, hi, he⟩ := four_iff_paired.mp (show Selects .four x from h.out x) z ht
  apply paired_of_selection he
  intro n
  obtain ⟨i, hi', j, hj, hle, hlt, he⟩ := hz (t (2 * n)) (t (2 * n + 1))
  exact ⟨i, hi', j, hj, (show n ≤ 2 * n by omega).trans ((hi.id_le _).trans hle), hlt, he⟩

/-- Exact cost of varying the row limits. -/
theorem pairedLimits_iff :
    PairedLimits X ↔ Space .four X ∧ ∀ A : Set X, IsSeqClosed (seqClosure A) := by
  refine ⟨fun h ↦ ⟨h.four, h.idempotent⟩, ?_⟩
  rintro ⟨h, hc⟩ x s y hs hy
  obtain ⟨t, ht, -, hl⟩ := h.paired_of_idempotent hc hs hy univ infinite_univ
  exact ⟨t, ht, hl⟩

/-- For a regular colouring, diagonal selection gives the whole triangle. -/
theorem ramsey_iff_of_pairColor
    (hb : ∀ (x : X) (s : ℕ → ℕ → X), BaireMeasurableSet (pairColor x s)) :
    Ramsey X ↔ Space .four X ∧ ∀ A : Set X, IsSeqClosed (seqClosure A) := by
  refine ⟨fun h ↦ pairedLimits_iff.mp h.pairedLimits, ?_⟩
  rintro ⟨h, hc⟩ x s y hs hy
  obtain ⟨M, -, hm, hl⟩ := triangle_of_baireMeasurableSet (hb x s)
    (h.paired_of_idempotent hc hs hy) (A := univ) infinite_univ
  exact ⟨M, hm, hl⟩

end TopologyByExample.Alpha
