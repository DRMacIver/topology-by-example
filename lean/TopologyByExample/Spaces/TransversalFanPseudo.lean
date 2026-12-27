/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanCapture
public import TopologyByExample.Spaces.TransversalFanBranch
public import TopologyByExample.Spaces.TransversalFanSeparation
public import TopologyByExample.Theorems.SeparationMore

/-!
# Two symbols obstruct pseudonormality

Separate the finite binary supports from their complement among
the tips. The diagonal branch construction finds a finite support
and an infinite one retained at the same node.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set Space

variable {K : Type}

/-- Choose one of two symbols according to membership in the support. -/
def binary (a b : K) (A : Set ℕ) (i : ℕ) : K := by
  classical
  exact if i ∈ A then a else b

theorem binary_injective {a b : K} (h : a ≠ b) :
    Function.Injective (binary a b) := by
  intro A B he
  ext i
  have hi := congrFun he i
  by_cases ha : i ∈ A <;> by_cases hb : i ∈ B <;> simp_all [binary, h.symm]

variable {M : Data K}

theorem Full.diagonal (h : M.Full) [Nontrivial K] :
    ∃ D : Set (ℕ → K), D.Countable ∧ ∀ g : (ℕ → K) → ℕ,
      ∃ x ∈ D, ∃ y ∉ D, ∃ u : M.Node, node u ∈ M.basic x (g x) ∧
        node u ∈ M.basic y (g y) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne K
  let d (P : Finset ℕ) := binary a b P
  refine ⟨range d, countable_range d, fun g ↦ ?_⟩
  obtain ⟨A, hinf, ha⟩ := branch fun P ↦ g (binary a b P)
  obtain ⟨P, n, hn, hp, he, hi, ho⟩ := ha (g (binary a b A))
  have hs : Split n (binary a b P) (binary a b A) := by
    refine ⟨fun i hi' ↦ ?_, ?_⟩
    · simp [binary, he i hi']
    simp [binary, hi, ho, hab.symm]
  obtain ⟨u, hx, hy⟩ := h _ _ hs.ne
  obtain rfl := hs.unique (u.split hx hy hs.ne)
  refine ⟨_, mem_range_self P, binary a b A, ?_, u, node_mem_basic.mpr ⟨hp, hx⟩,
    node_mem_basic.mpr ⟨hn, hy⟩⟩
  rintro ⟨Q, hq⟩
  have h' : (Q : Set ℕ) = A := binary_injective hab hq
  exact hinf (h' ▸ Q.finite_toSet)

theorem Full.not_pseudonormal (h : M.Full) [Nontrivial K] : ¬ PseudonormalSpace M.Space := by
  intro hp
  obtain ⟨D, hd, hg⟩ := h.diagonal
  have he : Disjoint ((tip : (ℕ → K) → M.Space) '' D) (tip '' Dᶜ) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, hyx⟩
    exact hy (tip.inj hyx ▸ hx)
  obtain ⟨U, V, hu, hv, hf, hh, hsep⟩ := hp.out (hd.image tip)
    (M.closed_family D) (M.closed_family Dᶜ) he
  have aux (x : ℕ → K) : ∃ k, (x ∈ D → M.basic x k ⊆ U) ∧ (x ∉ D → M.basic x k ⊆ V) := by
    by_cases hx : x ∈ D
    · obtain ⟨k, hk⟩ := basic_of_open hu (hf (mem_image_of_mem _ hx))
      exact ⟨k, fun _ ↦ hk, fun h' ↦ (h' hx).elim⟩
    obtain ⟨k, hk⟩ := basic_of_open hv (hh (mem_image_of_mem _ hx))
    exact ⟨k, fun h' ↦ (hx h').elim, fun _ ↦ hk⟩
  choose f hf' using aux
  obtain ⟨x, hx, y, hy, u, hu', hv'⟩ := hg f
  exact disjoint_left.mp hsep ((hf' x).1 hx hu') ((hf' y).2 hy hv')

end TopologyByExample.TransversalFans.Data
