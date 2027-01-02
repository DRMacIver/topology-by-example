/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiStrategy

/-!
# Convergent strong Choquet strategies on open images

Lift each marked point into the interior of the preceding reply. The lifted
neighbourhoods converge in the source, and the images of the interiors of
the replies force convergence in the target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample.ConvergentlyStronglyChoquetSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem exists_lift {f : X → Y} (hf : IsOpenQuotientMap f)
    (A : Set X) (p : Y × Set Y) :
    ∃ q : X × Set X, f q.1 = p.1 ∧ q.2 ⊆ f ⁻¹' p.2 ∧
      (p.2 ∈ 𝓝 p.1 → q.2 ∈ 𝓝 q.1) ∧ (p.1 ∈ f '' interior A → q.2 ⊆ A) := by
  by_cases h : p.1 ∈ f '' interior A
  · obtain ⟨x, hx, he⟩ := h
    refine ⟨(x, f ⁻¹' p.2 ∩ A), he, inter_subset_left, fun hp ↦ ?_, fun _ ↦ inter_subset_right⟩
    exact inter_mem (hf.continuous.continuousAt.preimage_mem_nhds (by rwa [he]))
      (mem_interior_iff_mem_nhds.mp hx)
  · obtain ⟨x, he⟩ := hf.surjective p.1
    refine ⟨(x, f ⁻¹' p.2), he, Subset.rfl, fun hp ↦ ?_, fun h' ↦ (h h').elim⟩
    exact hf.continuous.continuousAt.preimage_mem_nhds (by rwa [he])

section Simulation

variable (L : Set X → Y × Set Y → X × Set X)
  (V : (n : ℕ) → (Fin n → X × Set X) → X × Set X → Set X)

/-- Recover the lifted moves and the last reply in a finite play. -/
private def simulate : (n : ℕ) → (Fin n → Y × Set Y) → (Fin n → X × Set X) × Set X
  | 0, _ => (Fin.elim0, univ)
  | n + 1, t =>
    let s := simulate n (t ∘ Fin.castSucc)
    let q := L s.2 (t (Fin.last n))
    (Fin.snoc (α := fun _ ↦ X × Set X) s.1 q, V n s.1 q)

private def traceMoves (p : ℕ → Y × Set Y) (n : ℕ) : X × Set X :=
  L (simulate L V n (fun i ↦ p i)).2 (p n)

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem simulate_history (p : ℕ → Y × Set Y) (n : ℕ) :
    (simulate L V n (fun i ↦ p i)).1 = fun i : Fin n ↦ traceMoves L V p i := by
  induction n with
  | zero => exact funext fun i ↦ i.elim0
  | succ n ih =>
    have hc : (fun i : Fin (n + 1) ↦ p i) ∘ Fin.castSucc = fun i : Fin n ↦ p i := rfl
    funext j
    refine Fin.lastCases ?_ (fun i ↦ ?_) j
    · simp only [simulate, Fin.snoc_last, hc]
      rfl
    · simp only [simulate, Fin.snoc_castSucc, hc]
      rw [ih]
      rfl

end Simulation

/-- A continuous open surjection preserves convergent strong Choquet strategies. -/
theorem openImage (h : ConvergentlyStronglyChoquetSpace X) {f : X → Y}
    (hf : IsOpenQuotientMap f) : ConvergentlyStronglyChoquetSpace Y := by
  obtain ⟨V, hv, hw⟩ := h
  choose L hl using exists_lift hf
  let S := simulate L V
  refine ⟨fun n t p ↦ f '' interior (V n (S n t).1 (L (S n t).2 p)),
    fun n t p hp ↦ ?_, fun p hp hs ↦ ?_⟩
  · obtain ⟨he, hsub, hh, _⟩ := hl (S n t).2 p
    obtain ⟨hm, hn⟩ := hv n (S n t).1 (L (S n t).2 p) (hh hp)
    have hmem := hf.isOpenMap.image_mem_nhds (interior_mem_nhds.mpr hm)
    rw [he] at hmem
    exact ⟨hmem, image_subset_iff.mpr (interior_subset.trans (hn.trans hsub))⟩
  let q := traceMoves L V p
  let s (n : ℕ) := S n (fun i ↦ p i)
  have hsim (n) : (s n).1 = fun i : Fin n ↦ q i := simulate_history L V p n
  have h₁ (n) : (q n).2 ⊆ f ⁻¹' (p n).2 := (hl (s n).2 (p n)).2.1
  have h₂ (n) : (q n).2 ∈ 𝓝 (q n).1 := (hl (s n).2 (p n)).2.2.1 (hp n)
  have h₃ (n) : (p (n + 1)).2 ⊆ f '' interior (V n (s n).1 (q n)) := hs n
  have h₄ (n) : (q (n + 1)).2 ⊆ V n (s n).1 (q n) :=
    (hl (s (n + 1)).2 (p (n + 1))).2.2.2 (h₃ n (mem_of_mem_nhds (hp (n + 1))))
  obtain ⟨x, hx, hb⟩ := hw q h₂ fun n ↦ by rw [← hsim n]; exact h₄ n
  refine ⟨f x, fun n ↦ h₁ n (hx n), fun U hU ↦ ?_⟩
  obtain ⟨n, hn⟩ := hb _ (hf.continuous.continuousAt.preimage_mem_nhds hU)
  exact ⟨n + 1, (h₃ n).trans <| image_subset_iff.mpr <| interior_subset.trans
    ((hv n (s n).1 (q n) (h₂ n)).2.trans hn)⟩

/-- Passing to the Kolmogorov quotient preserves and reflects convergent play. -/
theorem quotient_iff : ConvergentlyStronglyChoquetSpace (SeparationQuotient X) ↔
    ConvergentlyStronglyChoquetSpace X :=
  ⟨fun h ↦ h.of_inducing SeparationQuotient.isInducing_mk isClosed_univ isOpen_univ.isGδ
    (by rw [inter_univ, range_eq_univ.mpr SeparationQuotient.surjective_mk]),
    fun h ↦ h.openImage SeparationQuotient.isOpenQuotientMap_mk⟩

/-- The projections of a nonempty binary product are continuous open surjections. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    ConvergentlyStronglyChoquetSpace (X × Y) ↔
      ConvergentlyStronglyChoquetSpace X ∧ ConvergentlyStronglyChoquetSpace Y :=
  ⟨fun h ↦ ⟨h.openImage isOpenQuotientMap_fst, h.openImage isOpenQuotientMap_snd⟩,
    fun ⟨h, k⟩ ↦ h.prod k⟩

end TopologyByExample.ConvergentlyStronglyChoquetSpace
