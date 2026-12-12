/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
import all TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems

/-!
# Dow's obstruction for large separable compacta

We follow Juhász, Soukup and Szentmiklóssy, *Combinatorial principles from
adding Cohen reals*, Lemma 4.9 and Theorem 4.11. The external model supplies
the cardinal arithmetic and a two-column restriction of D(𝔠). We code small
neighbourhood traces, extract independent closed pairs and embed βℕ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.CompactHausdorff.Cohen

/-- Two columns of the matrix principle. The sets containing some entry
cofinally often are centred, here witnessed by a proper filter. -/
def TwoColumns (I : Type) [LinearOrder I] : Prop :=
  ∀ (A B : I → Set ℕ) (L : Filter ℕ), L.NeBot →
    (∀ E : Set ℕ, (∀ i, ∃ j ≥ i, A j ⊆ E ∨ B j ⊆ E) → E ∈ L) →
    ∃ u : Set ℕ → I, ∀ F G : Finset (Set ℕ), Disjoint F G →
      ∃ n : ℕ, (∀ S ∈ F, n ∈ A (u S)) ∧ (∀ S ∈ G, n ∈ B (u S))

/-- In the Cohen model take I to be ω₂. An initial segment of an
enumeration of the reals has at most ℵ₁ entries, so its subsets, even
tagged with their stage, can all be coded by reals. -/
def Hypothesis : Prop :=
  ∃ (I : Type) (_ : LinearOrder I) (C : I → Set (Set ℕ)),
    (∀ E, ∃ i, ∀ j ≥ i, E ∈ C j) ∧
    Nonempty ((Σ i, Set (C i)) ↪ Set ℕ) ∧ TwoColumns I

private theorem similar {I X : Type} (C : I → Set (Set ℕ))
    (e : (Σ i, Set (C i)) ↪ Set ℕ) (L : X → Filter ℕ) (hb : ¬ #X ≤ 𝔠) :
    ∃ x : X, ∀ i, ∃ y : X, x ≠ y ∧ ∀ E ∈ C i, E ∈ L x ↔ E ∈ L y := by
  classical
  by_contra! h
  choose i hi using h
  let code (x : X) : Σ j, Set (C j) := ⟨i x, {s | s.val ∈ L x}⟩
  have hinj : Function.Injective code := by
    intro x y he
    by_contra hne
    obtain ⟨E, hE, hd⟩ := hi x y hne
    have he' : ∀ p : Σ j, Set (C j), p = code y →
        ∀ h : E ∈ C p.1, (⟨E, h⟩ ∈ p.2 ↔ E ∈ L y) := by
      rintro _ rfl _
      exact Iff.rfl
    have hiff : E ∈ L x ↔ E ∈ L y := he' _ he hE
    exact hd.elim (fun h ↦ h.2 (hiff.mp h.1)) (fun h ↦ h.1 (hiff.mpr h.2))
  apply hb
  refine (Cardinal.mk_le_of_injective (e.injective.comp hinj)).trans ?_
  simp

/-- The topological conclusion in the Cohen model. -/
theorem containsBetaNat (h : Hypothesis) {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [SeparableSpace X]
    (hb : ¬ CardinalityAtMostContinuum X) : ContainsBetaNat X := by
  classical
  obtain ⟨I, _, C, hc, ⟨e⟩, hd⟩ := h
  have : Nonempty X := by
    by_contra hem
    have := not_nonempty_iff.mp hem
    apply hb
    simp [CardinalityAtMostContinuum]
  let d := denseSeq X
  let L := fun x : X ↦ comap d (𝓝 x)
  obtain ⟨x, hx⟩ := similar C e L hb
  have hn : (L x).NeBot := by
    apply comap_neBot_iff.mpr
    intro U hU
    obtain ⟨_, hy, n, rfl⟩ := mem_closure_iff_nhds.mp (denseRange_denseSeq X x) U hU
    exact ⟨n, hy⟩
  choose y hxy hy using hx
  have hp (i : I) : ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧
      A ∈ 𝓝 x ∧ B ∈ 𝓝 (y i) := by
    obtain ⟨U, V, hu, hv, xu, yv, huv⟩ := t2_separation (hxy i)
    obtain ⟨A, ha, ca, au⟩ := exists_mem_nhds_isClosed_subset (hu.mem_nhds xu)
    obtain ⟨B, hb, cb, bv⟩ := exists_mem_nhds_isClosed_subset (hv.mem_nhds yv)
    exact ⟨A, B, ca, cb, huv.mono au bv, ha, hb⟩
  choose A B ca cb disj ha hB using hp
  have hm (E : Set ℕ) (he : ∀ i, ∃ j ≥ i, d ⁻¹' A j ⊆ E ∨ d ⁻¹' B j ⊆ E) : E ∈ L x := by
    obtain ⟨i, hi⟩ := hc E
    obtain ⟨j, hj, hj'⟩ := he i
    rcases hj' with h | h
    · exact ⟨A j, ha j, h⟩
    exact (hy j E (hi j hj)).mpr ⟨B j, hB j, h⟩
  obtain ⟨u, hu⟩ := hd (fun i ↦ d ⁻¹' A i) (fun i ↦ d ⁻¹' B i) (L x) hn hm
  apply containsBetaNat_of_independent_closed_pairs (A := A ∘ u) (B := B ∘ u)
    (fun S ↦ ca _) (fun S ↦ cb _) (fun S ↦ disj _)
  intro F G hfg
  obtain ⟨n, hf, hg⟩ := hu F G hfg
  exact ⟨d n, mem_iInter₂.mpr hf, mem_iInter₂.mpr hg⟩

end TopologyByExample.CompactHausdorff.Cohen
