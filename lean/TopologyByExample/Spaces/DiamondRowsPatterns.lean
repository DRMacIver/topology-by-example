/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsApproximation
public import TopologyByExample.Spaces.DiamondRowsLate

/-!
# A countable set of tests for all finite patterns

The guessed family need not itself be a test. A sequence of tuples
can be taken from it by approximating a tuple of sufficiently late
labels, and the truncated limit rows preserve the earlier tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.DiamondRows

open Tsaban

/-- A countable selection of the tuples realizes every finite pattern
on distinct rows outside a countable exceptional set. -/
def CoversPatterns (X : Set Cantor) {m : ℕ} (F : Set (Fin m → Ω)) : Prop :=
  ∃ E : Set Cantor, E.Countable ∧ ∃ G ⊆ F, G.Countable ∧
    ∀ A ⊆ X \ E, A.Finite → ∀ u : Cantor → Fin m → Bool,
      ∃ s ∈ G, ∀ y ∈ A, y ∈ cyl (u y) s

/-- The simultaneous pattern condition for disjoint uncountable families. -/
def Simultaneous (X : Set Cantor) : Prop :=
  ∀ ⦃m : ℕ⦄, 0 < m → ∀ F : Set (Fin m → Ω), (¬ F.Countable) →
    (∀ s ∈ F, Function.Injective s) → PairwiseDisjointTuples F → CoversPatterns X F

namespace Construction

variable (C : Construction)

/-- A test installed at a stage realizes all required patterns on later rows. -/
theorem covers {a : Ω} {T : Test} (ht : (C.blocks a).test = some T) :
    CoversPatterns (range C.x) (C.oracle.schedule.tuples a T.m) := by
  obtain ⟨-, hs, v, -, hv, -⟩ := (C.legal a).valid T ht
  refine ⟨_, C.small_early a, T.family, hs, hv ▸ countable_range _, ?_⟩
  intro A hA hf u
  have h : A ⊆ later C.blocks a := by
    intro y hy
    exact Classical.byContradiction fun hn ↦ (hA hy).2 ⟨(hA hy).1, hn⟩
  have hl := full_later C.legal ht
  simp only [Oracle.schedule, sdiff_empty] at hl
  obtain ⟨s, hm, hp⟩ := (hl A h hf u).nonempty
  exact ⟨s, hm, hp⟩

/-- Every uncountable family of disjoint tuples is correctly guessed at a
stage at which an admissible sample exists. -/
theorem simultaneous : Simultaneous (range C.x) := by
  intro m hm F hu hi hd
  obtain ⟨f, hf⟩ := approximate hm F C.x C.toRun.below C.toRun.small
  obtain ⟨a, ha, hl, hc, he, hg⟩ := C.oracle.predict_family F f
  obtain ⟨t, ht, ht'⟩ := exists_missing hu hd (C.labels.small a)
  have late (i) : a ≤ (C.labels.slot (t i)).1 := le_of_not_gt (ht' i)
  have hn : ¬ TupleBelow a t :=
    fun h ↦ (h ⟨0, hm⟩).not_ge ((late _).trans (C.labels.le _))
  obtain ⟨v, hv, hF, hp⟩ := hf a ha hl hc t ht hn
  have hs : range v ⊆ F := range_subset_iff.mpr fun n ↦ (hF n).1
  let T : Test := ⟨m, hm, range v, fun s h ↦ hi s (hs h), hd.mono hs,
    infinite_range_of_injective hv⟩
  let j (n : ℕ) : Fin m := if h : n < m then ⟨n, h⟩ else ⟨0, hm⟩
  let u (n : ℕ) := trunc a (C.x (t (j n)))
  have hsample : Sample C.oracle.schedule C.labels C.blocks a u T := by
    refine ⟨he, ?_, v, hv, rfl, ?_⟩
    · change range v ⊆ C.oracle.schedule.tuples a m
      rw [hg]
      exact range_subset_iff.mpr hF
    intro i
    have hj : j i.val = i := dite_eq_left i.isLt
    change Tendsto _ atTop (𝓝 (trunc a (C.x (t (j i.val)))))
    rw [hj]
    exact hp i
  obtain ⟨P, hP⟩ := (C.legal a).active u T
    (C.admits_trunc (q := t ∘ j) fun n ↦ late (j n)) hsample
  have hsize := ((C.legal a).valid P hP).1.symm.trans he
  have H := C.covers hP
  rw [hsize, hg] at H
  obtain ⟨E, hE, G, hG, hGc, h⟩ := H
  exact ⟨E, hE, G, fun _ hs ↦ (hG hs).1, hGc, h⟩

end Construction

end TopologyByExample.DiamondRows
