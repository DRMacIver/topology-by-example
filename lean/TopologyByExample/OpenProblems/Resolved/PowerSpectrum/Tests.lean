/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PowerSpectrum.Span

/-!
# Simultaneous equations on a Boolean group

A countable family of linear limit requirements can be imposed without losing
separation. The test at one ultrafilter only needs to examine linear combinations
of the sequences assigned to that ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function

namespace TopologyByExample.OpenProblems.Resolved.PowerSpectrum

open UltrafilterProperties
open FinitePowerDrop (Equivalent)

open Submodule

variable {I V : Type} [AddCommGroup V] [Module Bit V]

/-- A labelled family of sequences is admissible if no linear combination
at one label is almost everywhere a fixed nonzero vector. -/
def Avoids (P : Labels I) (E : Set (I × (ℕ → V))) : Prop :=
  ∀ i, ∀ s ∈ span Bit {s | (i, s) ∈ E}, ∀ x : V, x ≠ 0 →
    ∀ᶠ n in (P.p i : Filter ℕ), s n ≠ x

/-- Impose the indicated null limits, retaining a functional nonzero at `x`. -/
theorem solve {P : Labels I} {E : Set (I × (ℕ → V))}
    (hE : E.Countable) (h : Avoids P E) {x : V} (hx : x ≠ 0) :
    ∃ θ : V →ₗ[Bit] Bit, θ x ≠ 0 ∧ ∀ z ∈ E,
      ∀ᶠ n in (P.p z.1 : Filter ℕ), θ (z.2 n) = 0 := by
  classical
  let D := Prod.fst '' E
  have : Countable D := (hE.image _).to_subtype
  have : Countable E := hE.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat E
  let initial (k : ℕ) := {z : E | e z ≤ k}
  have hf k : (initial k).Finite := (finite_Iic k).preimage he.injOn
  let rows (i : D) (k : ℕ) :=
    (fun z : E ↦ z.val.2) '' {z : E | z ∈ initial k ∧ z.val.1 = i.val}
  have hfin i k : (span Bit (rows i k) : Set (ℕ → V)).Finite :=
    finite_span (Set.Finite.image _ ((hf k).subset (fun _ hz ↦ hz.1)))
  let past (k : ℕ) := insert x (⋃ n < k, (fun z : E ↦ z.val.2 n) '' initial k)
  have hp k : (span Bit (past k) : Set V).Finite := by
    apply finite_span
    exact ((finite_Iio k).biUnion fun n _ ↦ (hf k).image _).insert x
  let R (i : D) (k n : ℕ) := ∀ s ∈ span Bit (rows i k),
    ∀ y ∈ span Bit (past k), y ≠ 0 → s n ≠ y
  have hr (i : D) (k : ℕ) : ∀ᶠ n in ((P.restrict D).p i : Filter ℕ), R i k n := by
    refine (eventually_all_finite (hfin i k)).mpr fun s hs ↦
      (eventually_all_finite (hp k)).mpr fun y _ ↦ ?_
    by_cases hy : y = 0
    · exact .of_forall fun _ h ↦ (h hy).elim
    refine (h i.val s (span_mono ?_ hs) y hy).mono fun _ hh _ ↦ hh
    rintro _ ⟨z, ⟨_, he⟩, rfl⟩
    rw [← he]
    exact z.property
  obtain ⟨W, k, hw, hkt, hk, htest, hu, hgap⟩ := (P.restrict D).thin R hr
  let C n := {v : V | ∃ i : D, n ∈ W i ∧ ∃ s ∈ rows i (k n), s n = v}
  have hd m (y : V) (hy : y ∈ span Bit (C m))
      (hY : y ∈ span Bit (insert x (⋃ n < m, C n))) : y = 0 := by
    by_cases hmem : ∃ i, m ∈ W i
    · obtain ⟨i, hi⟩ := hmem
      have hsub : C m ⊆ (fun s : ℕ → V ↦ s m) '' rows i (k m) := by
        rintro v ⟨j, hj, s, hs, rfl⟩
        obtain rfl := hu _ _ _ hj hi
        exact ⟨s, hs, rfl⟩
      obtain ⟨s, hs, rfl⟩ := from_span_eval (n := m) (span_mono hsub hy)
      by_contra hne
      refine htest i m hi s hs _ (span_mono ?_ hY) hne rfl
      refine insert_subset_insert ?_
      intro z hz
      obtain ⟨n, hn, j, hj, t, ⟨w, ⟨hw, -⟩, rfl⟩, rfl⟩ := mem_iUnion₂.mp hz
      have h' := hgap j i n m hj hi hn
      exact mem_iUnion₂.mpr ⟨n, h', w, (show e w ≤ k n from hw).trans ((hk n).trans h'.le), rfl⟩
    have hem : C m = ∅ := eq_empty_of_forall_notMem fun _ ⟨i, hi, _⟩ ↦ hmem ⟨i, hi⟩
    simpa [hem] using hy
  obtain ⟨θ, hθ, hkill⟩ := separate_blocks hx C hd
  refine ⟨θ, hθ, fun z hz ↦ ?_⟩
  let i : D := ⟨z.1, mem_image_of_mem _ hz⟩
  have hm : W i ∈ P.p z.1 := hw i
  filter_upwards [hm, (P.tails z.1) (hkt (eventually_ge_atTop (e ⟨z, hz⟩)))] with n hn hge
  exact hkill n _ ⟨i, hn, z.2, ⟨⟨z, hz⟩, ⟨hge, rfl⟩, rfl⟩, rfl⟩

end TopologyByExample.OpenProblems.Resolved.PowerSpectrum
