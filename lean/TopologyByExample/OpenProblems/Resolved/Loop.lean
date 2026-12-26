/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Subdivision
import Mathlib.Tactic

/-!
# A polygonal circle and its cone

The polygonal circle with twelve vertices, together with an isolated vertex, is a subcomplex of the
cone over the circle with the isolated vertex as apex. The cone has only trivial edge cocycles. A
closed path of three edges in a complex gives a map of the polygonal circle to the second
subdivision of the complex.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.Cocycle

open TopologyByExample.OpenProblems.QagtPartQ1 Polyhedron

variable {A : Type} [AddCommGroup A]

/-- The edges of the polygonal circle. -/
def edge (i : Fin 12) : Finset (Fin 13) := {i.castSucc, (i + 1).castSucc}

/-- The polygonal circle with an isolated vertex. -/
def loop : Set (Finset (Fin 13)) := {s | s ⊆ {12} ∨ ∃ i, s ⊆ edge i}

/-- The cone over the polygonal circle. -/
def disc : Set (Finset (Fin 13)) := {s | ∃ i, s ⊆ insert 12 (edge i)}

theorem isSimplicialComplex_loop : IsSimplicialComplex 13 loop := by
  refine ⟨by norm_num, fun i ↦ ?_, fun s hs t hts ↦ ?_⟩
  · induction i using Fin.lastCases with
    | last => exact Or.inl (Finset.singleton_subset_iff.2 (by decide))
    | cast i => exact Or.inr ⟨i, by simp [edge]⟩
  · exact hs.imp hts.trans fun ⟨i, hi⟩ ↦ ⟨i, hts.trans hi⟩

theorem loop_subset_disc : loop ⊆ disc := by
  rintro s (h | ⟨i, h⟩)
  · exact ⟨0, h.trans (by simp)⟩
  · exact ⟨i, h.trans (Finset.subset_insert _ _)⟩

theorem isSimplicialComplex_disc : IsSimplicialComplex 13 disc :=
  ⟨by norm_num, fun i ↦ loop_subset_disc (isSimplicialComplex_loop.2.1 i),
    fun _ ⟨i, hi⟩ _ hts ↦ ⟨i, hts.trans hi⟩⟩

theorem card_le_of_mem_disc : ∀ s ∈ disc, s.card ≤ 3 := fun _ ⟨_, hi⟩ ↦
  (Finset.card_le_card hi).trans ((Finset.card_insert_le _ _).trans
    (Nat.succ_le_succ Finset.card_le_two))

theorem edgeAcyclic_disc : EdgeAcyclic A disc := fun g hg ↦ by
  refine ⟨fun v ↦ g 12 v, fun u v ⟨i, hi⟩ ↦ ?_⟩
  exact eq_sub_of_add_eq' (hg 12 u v ⟨i, Finset.insert_subset (Finset.mem_insert_self _ _) hi⟩)

/-- The sum of a coboundary along the circle vanishes. -/
theorem sum_eq_zero_of_coboundary {g : Fin 13 → Fin 13 → A} (h : EdgeCoboundary loop g) :
    ∑ i : Fin 12, g i.castSucc (i + 1).castSucc = 0 := by
  obtain ⟨b, hb⟩ := h
  have h1 : ∀ i : Fin 12, g i.castSucc (i + 1).castSucc =
      b (i + 1).castSucc - b i.castSucc := fun i ↦ hb _ _ (Or.inr ⟨i, Subset.rfl⟩)
  rw [Finset.sum_congr rfl fun i _ ↦ h1 i, Finset.sum_sub_distrib, sub_eq_zero]
  exact Equiv.sum_comp (Equiv.addRight (1 : Fin 12)) fun i ↦ b i.castSucc

theorem image_mem_of_edges {m : ℕ} {Q : Set (Finset (Fin m))} (hQ : IsSimplicialComplex m Q)
    {θ : Fin 13 → Fin m} (h : ∀ i : Fin 12, {θ i.castSucc, θ (i + 1).castSucc} ∈ Q) :
    ∀ s ∈ loop, s.image θ ∈ Q := by
  rintro s (hs | ⟨i, hi⟩)
  · refine hQ.2.2 _ (hQ.2.1 (θ 12)) _ ?_
    exact (Finset.image_subset_image hs).trans (by simp)
  · refine hQ.2.2 _ (h i) _ ((Finset.image_subset_image hi).trans ?_)
    simp [edge, Finset.image_insert]

variable {m : ℕ} {K : Set (Finset (Fin m))}

/-- A closed path of three edges gives a map of the circle to the second subdivision. -/
theorem exists_loop_sd (hK : IsSimplicialComplex m K) {a b c : Fin m} (hab : {a, b} ∈ K)
    (hbc : {b, c} ∈ K) (hca : {c, a} ∈ K) :
    ∃ θ : Fin 13 → Fin (sdCard (sd K)), (∀ s ∈ loop, s.image θ ∈ sd (sd K)) ∧
      ∀ g : Fin m → Fin m → A, EdgeCocycle K g →
        ∑ i : Fin 12, g (sdMap (θ i.castSucc)) (sdMap (θ (i + 1).castSucc)) =
          g a b + g b c + g c a := by
  have hsd := isSimplicialComplex_sd hK
  have hsd2 := isSimplicialComplex_sd hsd
  choose e he using fun v ↦ exists_sdVert (hK.2.1 v) (Finset.singleton_nonempty v)
  choose x hx using fun v ↦ exists_sdVert (hsd.2.1 (e v)) (Finset.singleton_nonempty (e v))
  have hxv : ∀ v, sdMap (x v) = v := fun v ↦ by
    have := sdMap_mem (x v) (e v) (by simp [hx])
    simpa [he] using this
  -- the vertices between two adjacent vertices
  have key : ∀ u v, {u, v} ∈ K → ∃ y z w : Fin (sdCard (sd K)), {x u, y} ∈ sd (sd K) ∧
      {y, z} ∈ sd (sd K) ∧ {z, w} ∈ sd (sd K) ∧ {w, x v} ∈ sd (sd K) ∧
      ∀ g : Fin m → Fin m → A, EdgeCocycle K g → g u (sdMap y) + g (sdMap y) (sdMap z) +
        g (sdMap z) (sdMap w) + g (sdMap w) v = g u v := by
    intro u v huv
    obtain ⟨i, hi⟩ := exists_sdVert huv ⟨u, by simp⟩
    have hui : {e u, i} ∈ sd K := pair_mem_sd (by simp [he, hi])
    have hvi : {e v, i} ∈ sd K := pair_mem_sd (by simp [he, hi])
    obtain ⟨y, hy⟩ := exists_sdVert hui ⟨i, by simp⟩
    obtain ⟨z, hz⟩ := exists_sdVert (hsd.2.1 i) (Finset.singleton_nonempty i)
    obtain ⟨w, hw⟩ := exists_sdVert hvi ⟨i, by simp⟩
    refine ⟨y, z, w, pair_mem_sd (by simp [hx, hy]), ?_, pair_mem_sd (by simp [hz, hw]), ?_,
      fun g hg ↦ ?_⟩
    · rw [Finset.pair_comm]
      exact pair_mem_sd (by simp [hz, hy])
    · rw [Finset.pair_comm]
      exact pair_mem_sd (by simp [hx, hw])
    · have h1 : sdMap y = u := by
        have := sdMap_mem y (e u) (by simp [hy])
        simpa [he] using this
      have h2 : sdMap w = v := by
        have := sdMap_mem w (e v) (by simp [hw])
        simpa [he] using this
      have h3 : sdMap z ∈ ({u, v} : Finset (Fin m)) := hi ▸ sdMap_mem z i (by simp [hz])
      have hself : ∀ v, g v v = 0 := fun v ↦ by
        simpa using hg v v v (by simpa using hK.2.1 v)
      rw [h1, h2, hself, hself, zero_add, add_zero]
      refine hg _ _ _ (hK.2.2 _ huv _ ?_)
      exact Finset.insert_subset (by simp) (Finset.insert_subset h3 (by simp))
  obtain ⟨y₁, z₁, w₁, h₁, h₂, h₃, h₄, hg₁⟩ := key a b hab
  obtain ⟨y₂, z₂, w₂, h₅, h₆, h₇, h₈, hg₂⟩ := key b c hbc
  obtain ⟨y₃, z₃, w₃, h₉, h₁₀, h₁₁, h₁₂, hg₃⟩ := key c a hca
  let θ : Fin 13 → Fin (sdCard (sd K)) :=
    ![x a, y₁, z₁, w₁, x b, y₂, z₂, w₂, x c, y₃, z₃, w₃, x a]
  refine ⟨θ, image_mem_of_edges hsd2 fun i ↦ ?_, fun g hg ↦ ?_⟩
  · fin_cases i
    exacts [h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈, h₉, h₁₀, h₁₁, h₁₂]
  · rw [← hg₁ g hg, ← hg₂ g hg, ← hg₃ g hg]
    have h : ∑ i : Fin 12, g (sdMap (θ i.castSucc)) (sdMap (θ (i + 1).castSucc)) =
        g (sdMap (x a)) (sdMap y₁) + g (sdMap y₁) (sdMap z₁) + g (sdMap z₁) (sdMap w₁) +
        g (sdMap w₁) (sdMap (x b)) + g (sdMap (x b)) (sdMap y₂) + g (sdMap y₂) (sdMap z₂) +
        g (sdMap z₂) (sdMap w₂) + g (sdMap w₂) (sdMap (x c)) + g (sdMap (x c)) (sdMap y₃) +
        g (sdMap y₃) (sdMap z₃) + g (sdMap z₃) (sdMap w₃) + g (sdMap w₃) (sdMap (x a)) := by
      simp only [Fin.sum_univ_castSucc, Fin.sum_univ_zero, zero_add]
      rfl
    rw [h, hxv, hxv, hxv]
    abel

/-- The map from the second subdivision is simplicial. -/
theorem image_sdMap_mem (hK : IsSimplicialComplex m K) {σ : Finset (Fin (sdCard (sd K)))}
    (hσ : σ ∈ sd (sd K)) : σ.image sdMap ∈ K := by
  classical
  rcases σ.eq_empty_or_nonempty with rfl | hn
  · exact hK.2.2 _ (hK.2.1 ⟨0, hK.1⟩) _ (by simp)
  · refine hK.2.2 _ (image_star_mem hK hn) _ (Finset.image_subset_image fun i hi ↦ ?_)
    simpa [hi] using hσ

/-- A closed path of three edges, traversed with constant pieces, as a map of the circle. -/
theorem exists_loop (hK : IsSimplicialComplex m K) {a b c : Fin m} (hab : {a, b} ∈ K)
    (hbc : {b, c} ∈ K) (hca : {c, a} ∈ K) :
    ∃ θ : Fin 13 → Fin m, (∀ s ∈ loop, s.image θ ∈ K) ∧
      ∀ g : Fin m → Fin m → A, EdgeCocycle K g →
        ∑ i : Fin 12, g (θ i.castSucc) (θ (i + 1).castSucc) = g a b + g b c + g c a := by
  obtain ⟨θ, hθ, h⟩ := exists_loop_sd (A := A) hK hab hbc hca
  refine ⟨fun i ↦ sdMap (θ i), fun s hs ↦ ?_, h⟩
  have := image_sdMap_mem hK (hθ s hs)
  rwa [Finset.image_image] at this

end TopologyByExample.OpenProblems.Resolved.Cocycle
