/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# Closure on a countable union of discrete subspaces

In a subspace of a proximal space, a countable decomposition into discrete
subspaces gives closure rules with finite inputs and countable outputs.
In the proximal game we alternate moves near a candidate limit with moves
from the same discrete piece as that limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace UniformSpace
open scoped Uniformity SetRel

namespace TopologyByExample.Subspaces

variable {X Y R : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If a subspace of a proximal space is the union of countably many discrete
pieces, one can assign a countable set of points to each finite set so that
every set closed under the assignment is topologically closed. -/
theorem closure_rules_of_proximal [hp : ProximalSpace X] {f : Y → X}
    (hf : IsInducing f) [Countable R] (r : Y → R)
    (hr : ∀ y, ∀ᶠ z in 𝓝 y, r z = r y → z = y) :
    ∃ H : Finset Y → Set Y, (∀ F, (H F).Countable) ∧
      ∀ M : Set Y, (∀ F : Finset Y, (F : Set Y) ⊆ M → H F ⊆ M) → IsClosed M := by
  classical
  have hwY := WSpace.of_inducing (h := ProximalSpace.wSpace (X := X)) hf
  obtain ⟨u, he, D, hd, hw⟩ := hp.out
  subst_vars
  let I := Σ n, Fin n → Y
  let prev (n : ℕ) (t : Fin n → Y) : I :=
    match n with
    | 0 => ⟨0, Fin.elim0⟩
    | n + 1 => ⟨n, t ∘ Fin.castSucc⟩
  choose E hE hs hcomp using fun i : I ↦
    comp_symm_mem_uniformity_sets (hd i.1 (f ∘ i.2))
  let B (n : ℕ) (t : Fin n → Y) := E ⟨n, t⟩ ∩ E (prev n t)
  have hB (n t) : B n t ∈ 𝓤 X := inter_mem (hE _) (hE _)
  choose L hL hsL hLL using fun n t ↦ comp_symm_mem_uniformity_sets (hB n t)
  have pick (n : ℕ) (t : Fin n → Y) (a : Y) (i : R) :
      ∃ z : Y, (∃ w, r w = i ∧ (f w, f a) ∈ L n t) →
        r z = i ∧ (f z, f a) ∈ L n t := by
    by_cases h : ∃ w, r w = i ∧ (f w, f a) ∈ L n t
    · obtain ⟨w, hw⟩ := h
      exact ⟨w, fun _ ↦ hw⟩
    · exact ⟨a, fun hw ↦ (h hw).elim⟩
  choose b hb using pick
  let H (F : Finset Y) := range fun i : Σ n, (Fin n → F) × F × R ↦
    b i.1 (Subtype.val ∘ i.2.1) i.2.2.1 i.2.2.2
  refine ⟨H, fun F ↦ countable_range _, fun M hM ↦ isClosed_of_closure_subset ?_⟩
  intro y hy
  have inside (n : ℕ) (t : Fin n → M) (a : M) : b n (Subtype.val ∘ t) a (r y) ∈ M := by
    let F := insert a.val (Finset.univ.image (Subtype.val ∘ t))
    have ht (j) : (t j).val ∈ F := Finset.mem_insert_of_mem
      (Finset.mem_image.mpr ⟨j, Finset.mem_univ _, rfl⟩)
    refine hM F ?_ ⟨⟨n, (fun j ↦ ⟨(t j).val, ht j⟩), ⟨a.val, Finset.mem_insert_self ..⟩,
      r y⟩, rfl⟩
    intro z hz
    rcases Finset.mem_insert.mp hz with rfl | hz'
    · exact a.property
    · obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hz'
      exact (t j).property
  obtain ⟨U, hu, hwin⟩ := hwY.out y
  let ev (n : ℕ) (t : Fin n → M) (i : Fin (n / 2)) : Y :=
    (t ⟨2 * i, by omega⟩).val
  have step (n : ℕ) (t : Fin n → M) :
      {z : M | (f z, f y) ∈ B n (Subtype.val ∘ t) ∧
        (n % 2 = 0 → z.val ∈ U (n / 2) (ev n t)) ∧
        (n % 2 ≠ 0 → r z = r y)}.Nonempty := by
    let p := Subtype.val ∘ t
    by_cases hn : n % 2 = 0
    · obtain ⟨a, ⟨ha, hU⟩, haM⟩ := mem_closure_iff_nhds.mp hy _
        (inter_mem (hf.continuous.continuousAt.preimage_mem_nhds
          (mem_nhds_right (f y) (hB n p))) (hu _ (ev n t)))
      exact ⟨⟨a, haM⟩, ha, fun _ ↦ hU, fun h ↦ (h hn).elim⟩
    · obtain ⟨a, ha, haM⟩ := mem_closure_iff_nhds.mp hy _
        (hf.continuous.continuousAt.preimage_mem_nhds (mem_nhds_right (f y) (hL n p)))
      have := hsL n p
      have h := hb n p a (r y) ⟨y, rfl, SetRel.symm _ ha⟩
      exact ⟨⟨b n p a (r y), inside n t ⟨a, haM⟩⟩, hLL n p ⟨f a, h.2, ha⟩,
        fun h ↦ (hn h).elim, fun _ ↦ h.1⟩
  obtain ⟨s, hplay⟩ := WSpace.play _ step
  let a : ℕ → Y := Subtype.val ∘ s
  have ha (n) : (f (a n), f y) ∈ B n (past a n) := (hplay n).1
  have legal (n) : (f (a n), f (a (n + 1))) ∈ D n (past (f ∘ a) n) := by
    have := hs ⟨n, past a n⟩
    exact hcomp ⟨n, past a n⟩ ⟨f y, (ha n).1, SetRel.symm _ (ha (n + 1)).2⟩
  obtain ⟨z, hz⟩ := hw (f ∘ a) legal (f y) fun n ↦
    hcomp ⟨n, past a n⟩ ⟨f y, (ha n).1, refl_mem_uniformity (hE _)⟩
  have heven (n j : ℕ) (hj : n / 2 = j) (hn : n % 2 = 0) :
      a n ∈ U j (past (fun k ↦ a (2 * k)) j) := by
    subst j
    exact (hplay n).2.1 hn
  have even : StrictMono (fun n : ℕ ↦ 2 * n) := fun i j h ↦ by dsimp only; omega
  have ht := hwin (fun k ↦ a (2 * k)) fun k ↦ heven (2 * k) k (by omega) (by omega)
  have eq := tendsto_nhds_unique_inseparable (hz.comp even.tendsto_atTop)
    (hf.continuous.continuousAt.tendsto.comp ht)
  have ta : Tendsto a atTop (𝓝 y) := hf.tendsto_nhds_iff.mpr (hz.mono_right eq.le)
  have odd : StrictMono (fun n : ℕ ↦ 2 * n + 1) := fun i j h ↦ by dsimp only; omega
  obtain ⟨n, hn⟩ := ((ta.comp odd.tendsto_atTop).eventually (hr y)).exists
  exact (hn ((hplay (2 * n + 1)).2.2 (by omega))) ▸ (s (2 * n + 1)).property

end TopologyByExample.Subspaces
