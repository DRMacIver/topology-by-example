/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoArcExtensionSwaps
public import TopologyByExample.Theorems.TinyBundle047

/-!
# Matching chains cut out by ambient open sets

Connectedness fills in consecutive intersections as soon as the two ends
are present. Using ambient links makes the hypotheses stable under small
motions of the underlying compactum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace
open PolishSpaces PseudoArcChains OpenProblems.Solutions.PseudoArcExtension

variable {X : Type*} [MetricSpace X] {n : ℕ} {F : Set X} {L : Fin n → Set X}

/-- The open region missing the closures of all links except possibly the given one. -/
def tip (L : Fin n → Set X) (k : ℕ) : Set X :=
  {x | ∀ i, x ∈ closure (L i) → i.val = k}

theorem isOpen_tip (L : Fin n → Set X) (k : ℕ) : IsOpen (tip L k) := by
  have h : tip L k = ⋂ i : Fin n, ⋂ (_ : i.val ≠ k), (closure (L i))ᶜ := by
    ext x
    simp only [tip, mem_ofPred_eq, mem_iInter, mem_compl_iff]
    exact forall_congr' fun _ ↦ not_imp_not.symm
  rw [h]
  exact isOpen_iInter_of_finite fun _ ↦
    isOpen_iInter_of_finite fun _ ↦ isClosed_closure.isOpen_compl

/-- An ambient family cutting out a taut chain on a connected set, with visible tips. -/
structure Links (F : Set X) (L : Fin n → Set X) : Prop where
  /-- All links are open. -/
  opened : ∀ i, IsOpen (L i)
  /-- The links cover the set. -/
  cover : ∀ x ∈ F, ∃ i, x ∈ L i
  /-- Only consecutive closed links can meet on the set. -/
  taut : ∀ x ∈ F, ∀ i j, x ∈ closure (L i) → x ∈ closure (L j) →
    i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1
  /-- Both tips are represented. -/
  ends : ∀ k, k = 0 ∨ k = n - 1 → (F ∩ tip L k).Nonempty

private theorem Links.step (h : Links F L) (hf : IsPreconnected F) (k : ℕ) (hk : k + 1 < n) :
    (F ∩ (L ⟨k, by omega⟩ ∩ L ⟨k + 1, hk⟩)).Nonempty := by
  let U := ⋃ i : Fin n, ⋃ (_ : i.val ≤ k), L i
  let V := ⋃ i : Fin n, ⋃ (_ : k < i.val), L i
  have hu : IsOpen U := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ h.opened i
  have hv : IsOpen V := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ h.opened i
  have hcov : F ⊆ U ∪ V := by
    intro x hx
    obtain ⟨i, hi⟩ := h.cover x hx
    rcases le_or_gt i.val k with a | a
    · exact Or.inl (mem_iUnion₂.mpr ⟨i, a, hi⟩)
    · exact Or.inr (mem_iUnion₂.mpr ⟨i, a, hi⟩)
  obtain ⟨a, ha, ha₀⟩ := h.ends 0 (.inl rfl)
  obtain ⟨b, hb, hb₁⟩ := h.ends (n - 1) (.inr rfl)
  obtain ⟨i, hi⟩ := h.cover a ha
  obtain ⟨j, hj⟩ := h.cover b hb
  have := ha₀ i (subset_closure hi)
  have := hb₁ j (subset_closure hj)
  obtain ⟨x, hx, hxu, hxv⟩ := hf U V hu hv hcov
    ⟨a, ha, mem_iUnion₂.mpr ⟨i, by omega, hi⟩⟩ ⟨b, hb, mem_iUnion₂.mpr ⟨j, by omega, hj⟩⟩
  obtain ⟨r, hr, hxr⟩ := mem_iUnion₂.mp hxu
  obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.mp hxv
  have := h.taut x hx r s (subset_closure hxr) (subset_closure hxs)
  have er : r = ⟨k, by omega⟩ := Fin.ext (by dsimp; omega)
  have es : s = ⟨k + 1, by omega⟩ := Fin.ext (by dsimp; omega)
  exact ⟨x, hx, er ▸ hxr, es ▸ hxs⟩

/-- Connectedness forces a meeting at each consecutive pair and fills all links. -/
theorem Links.induced (h : Links F L) (hn : 2 ≤ n) (hf : IsPreconnected F) :
    ∃ C : TautCoverChain F, ∃ e : C.length = n,
      ∀ i, C.link i = Subtype.val ⁻¹' L (finCongr e i) := by
  have pair (i j : Fin n) (hij : i.val ≤ j.val) (hji : j.val ≤ i.val + 1) :
      (F ∩ (L i ∩ L j)).Nonempty := by
    by_cases e : i = j
    · subst j
      rw [inter_self]
      by_cases hi : i.val + 1 < n
      · obtain ⟨x, hx, hxi, _⟩ := h.step hf i.val hi
        exact ⟨x, hx, hxi⟩
      · obtain ⟨x, hx, _, hxj⟩ := h.step hf (i.val - 1) (by omega)
        have ei : (⟨i.val - 1 + 1, by omega⟩ : Fin n) = i := Fin.ext (by dsimp; omega)
        exact ⟨x, hx, ei ▸ hxj⟩
    have e' : j = ⟨i.val + 1, by omega⟩ := Fin.ext (by dsimp; omega)
    rw [e']
    exact h.step hf i.val _
  let A (i : Fin n) : Set F := Subtype.val ⁻¹' L i
  have ht (i j : Fin n) (hij : (closure (A i) ∩ closure (A j)).Nonempty) :
      i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1 := by
    obtain ⟨x, hi, hj⟩ := hij
    exact h.taut x x.property i j
      (closure_minimal (show A i ⊆ Subtype.val ⁻¹' closure (L i) from
        fun _ hx ↦ subset_closure hx) (isClosed_closure.preimage continuous_subtypeVal) hi)
      (closure_minimal (show A j ⊆ Subtype.val ⁻¹' closure (L j) from
        fun _ hx ↦ subset_closure hx) (isClosed_closure.preimage continuous_subtypeVal) hj)
  refine ⟨⟨⟨n, by omega, A, fun i ↦ (h.opened i).preimage continuous_subtypeVal, ?_⟩,
    ?_, ht⟩, rfl, fun _ ↦ rfl⟩
  · intro i j
    refine ⟨fun ⟨x, hi, hj⟩ ↦ ht i j ⟨x, subset_closure hi, subset_closure hj⟩, fun hij ↦ ?_⟩
    have hne : (F ∩ (L i ∩ L j)).Nonempty := by
      rcases le_total i.val j.val with hle | hle
      · exact pair i j hle hij.2
      · rw [inter_comm (L i)]
        exact pair j i hle hij.1
    obtain ⟨x, hx, hi, hj⟩ := hne
    exact ⟨⟨x, hx⟩, hi, hj⟩
  · intro x _
    exact mem_iUnion.mpr (h.cover x x.property)

end TopologyByExample.FibreInterpolation
