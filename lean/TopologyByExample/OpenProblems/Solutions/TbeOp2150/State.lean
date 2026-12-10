/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import TopologyByExample.Theorems.OKUltrafilters

/-!
# States of Simon's construction

A state is a pair of families of filters on `ℕ` indexed by finite sequences: the filters
`𝓕 φ` approximating the points and the filters `𝒢 φ` approximating the index ultrafilters.
The invariant asks that each `𝓕 φ` be the `𝒢 φ`-limit of its children and that all the filters
be independent for the linked matrix on the available columns. The proof of
`realization_infinite` is adapted from `row_pattern_infinite` in `Theorems/LinkedRowFilter.lean`,
written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2150

open LinkedFilters LinkedMatrix

/-- A fixed enumeration of the nodes of the linked matrix by the natural numbers. -/
def nodeEquiv : ℕ ≃ Node :=
  letI : Encodable Node := Encodable.ofCountable Node
  letI : Denumerable Node := Denumerable.ofEncodableOfInfinite Node
  (Denumerable.eqv Node).symm

/-- The continuum by continuum independent linked matrix, transported to `ℕ`. -/
def mat (x y : Index) (n : ℕ) : Set ℕ := nodeEquiv ⁻¹' entry x y n

theorem mat_mono (x y : Index) : Monotone (mat x y) :=
  fun _ _ h ↦ preimage_mono (entry_mono x y h)

theorem mat_finite_excess (y : Index) (n : ℕ) (E : Finset Index) (hE : E.card = n + 1) :
    (⋂ x ∈ E, mat x y n).Finite := by
  have h := (finite_excess_intersection y n E hE).preimage nodeEquiv.injective.injOn
  simpa [mat, preimage_iInter₂] using h

/-- Every finite admissible pattern is realized by infinitely many natural numbers. -/
theorem realization_infinite (p : Pattern Index) : (p.realization mat).Infinite := by
  obtain ⟨K, hK⟩ := realizes_finite_pattern p.columns p.rows p.degree p.admissible
  let f (k : ℕ) : Node := (hK (k + K) (by omega)).choose
  have hf (k : ℕ) := (hK (k + K) (by omega)).choose_spec
  have hinj : Function.Injective f := by
    intro i j hij
    have he := congrArg Sigma.fst hij
    change (f i).1 = (f j).1 at he
    rw [(hf i).1, (hf j).1] at he
    omega
  have hinf : (range f).Infinite := infinite_range_of_injective hinj
  have hsub : range f ⊆ nodeEquiv '' p.realization mat := by
    rintro z ⟨k, rfl⟩
    refine ⟨nodeEquiv.symm (f k), ?_, by simp⟩
    intro y hy x hx
    simpa [mat] using (hf k).2 y hy x hx
  exact fun h ↦ hinf ((h.image _).subset hsub)

/-- The cofinite filter is independent on all columns. -/
theorem cofinite_independent : Independent mat (cofinite : Filter ℕ) univ := by
  intro p _
  rw [← frequently_iff_neBot]
  exact (realization_infinite p).frequently_cofinite

/-- A state: filters approximating the points and filters approximating the index
ultrafilters, both indexed by finite sequences. -/
abbrev State := (List ℕ → Filter ℕ) × (List ℕ → Filter ℕ)

/-- Simon's invariant: each point filter is the limit of its children along its index filter,
and all filters are independent on the available columns. -/
structure Inv (s : State) (I K : Set Index) : Prop where
  /-- The limit condition. -/
  lim : ∀ φ F, F ∈ s.1 φ → {j | F ∈ s.1 (φ ++ [j])} ∈ s.2 φ
  /-- The point filters are independent on the columns `I`. -/
  indepF : ∀ φ, Independent mat (s.1 φ) I
  /-- The index filters are independent on the columns `K`. -/
  indepG : ∀ φ, Independent mat (s.2 φ) K

theorem Inv.restrict {s : State} {I K I' K' : Set Index} (h : Inv s I K) (hI : I' ⊆ I)
    (hK : K' ⊆ K) : Inv s I' K' :=
  ⟨h.lim, fun φ ↦ (h.indepF φ).restrict hI, fun φ ↦ (h.indepG φ).restrict hK⟩

theorem State.le_iff {s t : State} : s ≤ t ↔ (∀ φ, s.1 φ ≤ t.1 φ) ∧ ∀ φ, s.2 φ ≤ t.2 φ := by
  simp [Prod.le_def, Pi.le_def]

/-- A directed limit of states satisfying the invariant on common columns satisfies it. -/
theorem Inv.iInf {τ : Type} [Nonempty τ] (s : τ → State) {I K : Set Index}
    (hd : Directed (· ≥ ·) s) (h : ∀ t, Inv (s t) I K) : Inv (⨅ t, s t) I K := by
  have hd1 (φ : List ℕ) : Directed (· ≥ ·) (fun t ↦ (s t).1 φ) := by
    intro a b
    obtain ⟨c, hca, hcb⟩ := hd a b
    exact ⟨c, (State.le_iff.mp hca).1 φ, (State.le_iff.mp hcb).1 φ⟩
  have hd2 (φ : List ℕ) : Directed (· ≥ ·) (fun t ↦ (s t).2 φ) := by
    intro a b
    obtain ⟨c, hca, hcb⟩ := hd a b
    exact ⟨c, (State.le_iff.mp hca).2 φ, (State.le_iff.mp hcb).2 φ⟩
  have e1 (φ : List ℕ) : (⨅ t, s t).1 φ = ⨅ t, (s t).1 φ := by simp [Prod.fst_iInf]
  have e2 (φ : List ℕ) : (⨅ t, s t).2 φ = ⨅ t, (s t).2 φ := by simp [Prod.snd_iInf]
  refine ⟨fun φ F hF ↦ ?_, fun φ ↦ ?_, fun φ ↦ ?_⟩
  · rw [e1, mem_iInf_of_directed (hd1 φ)] at hF
    obtain ⟨t, ht⟩ := hF
    have hsub : {j | F ∈ (s t).1 (φ ++ [j])} ⊆ {j | F ∈ (⨅ t, s t).1 (φ ++ [j])} := by
      intro j hj
      change F ∈ (⨅ t, s t).1 (φ ++ [j])
      rw [e1]
      exact mem_iInf_of_mem t hj
    rw [e2]
    exact mem_iInf_of_mem t (mem_of_superset ((h t).lim φ F ht) hsub)
  · rw [e1]
    exact Independent.iInf (fun t ↦ (h t).indepF φ) (hd1 φ)
  · rw [e2]
    exact Independent.iInf (fun t ↦ (h t).indepG φ) (hd2 φ)

end TopologyByExample.OpenProblems.Solutions.TbeOp2150
