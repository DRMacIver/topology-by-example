/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PairedCubes.Glue

/-!
# Recursion through the countable ordinals

A prescription for each stage determines a coherent family of columns
meeting all viable guesses. The hypotheses at a stage refer only to the
columns below it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.PairedCubes

variable {R : Seeds} {A B : I → Col} {a : I} {W : Request} {s : Bool}

/-- Reading an earlier coordinate requires only the entry of the column family
at that particular stage. -/
theorem read_eq (R : Seeds) (s : Bool) (v : Word) (p : Coord) (h : A p.1 = B p.1) :
    read R A s v p = read R B s v p := by
  change test (column R A s p) v = test (column R B s p) v
  simp only [column, h]

/-- Readiness depends only on the earlier columns. -/
theorem Ready.congr (h : Ready R A a W s) (he : ∀ b < a, A b = B b) : Ready R B a W s := by
  intro i hi F hf
  obtain ⟨b, hb, v, hv, ⟨hm, hm'⟩, hj⟩ := h i hi F hf
  exact ⟨b, hb, v, hv, ⟨hm, fun p hp ↦
    (read_eq R s v p (he p.1 (hf p hp))).symm.trans (hm' p hp)⟩, hj⟩

/-- A sequence chosen in an initial segment retains its prescribed behavior. -/
theorem Handles.congr {x : Col} (h : Handles R A a W s x)
    (he : ∀ b < a, A b = B b) : Handles R B a W s x := by
  obtain ⟨u, hu, hb, hv, hz⟩ := h
  refine ⟨u, hu, hb, fun p hp ↦ ?_, hz⟩
  exact (hv p hp).mono fun n hn ↦ (read_eq R s (u n) p (he p.1 hp)).symm.trans hn

/-- The recursion requirements at one stage. -/
def Stage (R : Seeds) (A : I → Col) (a : I) (W : Request) (x : Col) : Prop :=
  (∀ b < a, Agrees R b x (A b)) ∧
  ((Iio a).Nonempty → (∃ s, Ready R A a W s) → ∃ s, Handles R A a W s x)

private theorem step (R : Seeds) (A : I → Col) (a : I) (W : Request) :
    ∃ x, Coherent R A a → Stage R A a W x := by
  by_cases hc : Coherent R A a
  · by_cases ha : (Iio a).Nonempty
    · by_cases h : ∃ s, Ready R A a W s
      · obtain ⟨s, hs⟩ := h
        obtain ⟨x, hx, hx'⟩ := next_column hc ha W s
        exact ⟨x, fun _ ↦ ⟨hx, fun _ _ ↦ ⟨s, hx' hs⟩⟩⟩
      · obtain ⟨x, hx, -⟩ := next_column hc ha W false
        exact ⟨x, fun _ ↦ ⟨hx, fun _ h' ↦ (h h').elim⟩⟩
    · exact ⟨0, fun _ ↦ ⟨fun b hb ↦ (ha ⟨b, hb⟩).elim, fun h ↦ (ha h).elim⟩⟩
  · exact ⟨0, fun h ↦ (hc h).elim⟩

private def initial (a : I) (u : ∀ b, b < a → Col) : I → Col :=
  fun b ↦ if h : b < a then u b h else 0

/-- A single coherent system realizing all viable guesses. -/
theorem build (R : Seeds) (G : I → Request) :
    ∃ A : I → Col, ∀ a, Stage R A a (G a) (A a) := by
  choose next hn using fun a : I ↦ fun u : ∀ b, b < a → Col ↦
    step R (initial a u) a (G a)
  let A : I → Col := wellFounded_lt.fix next
  refine ⟨A, ?_⟩
  intro a
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    let B := initial a fun b _ ↦ A b
    have he (b : I) (hb : b < a) : B b = A b := by simp [B, initial, hb]
    have hc : Coherent R B a := by
      intro b hb c hc
      rw [he b hb, he c (hc.trans hb)]
      exact (ih b hb).1 c hc
    have hx : Stage R B a (G a) (A a) := by
      have h : A a = next a (fun b _ ↦ A b) := WellFounded.fix_eq _ _ _
      rw [h]
      exact hn _ _ hc
    refine ⟨fun b hb ↦ ?_, fun ha h ↦ ?_⟩
    · rw [← he b hb]
      exact hx.1 b hb
    · obtain ⟨s, hs⟩ := h
      obtain ⟨t, ht⟩ := hx.2 ha ⟨s, hs.congr (fun b hb ↦ (he b hb).symm)⟩
      exact ⟨t, ht.congr he⟩

end TopologyByExample.OpenProblems.Resolved.PairedCubes
