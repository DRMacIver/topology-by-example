/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanRanks
public import TopologyByExample.Spaces.TransversalFanPseudo
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Many isolated points near each tip

At any prescribed level, vary the tail of a second branch after
choosing a different successor. Such branches require different nodes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Cardinal Set Space Function

variable {K : Type} {M : Data K} [Nontrivial K]

theorem Full.injection (h : M.Full) (x : ℕ → K) (n : ℕ) :
    ∃ u : Set ℕ → M.Node, Injective u ∧ ∀ A, (u A).n = n ∧ x ∈ (u A).points := by
  obtain ⟨b, hb⟩ := exists_ne (x n)
  let y (A : Set ℕ) (i : ℕ) := if i < n then x i else if i = n then b
    else binary b (x n) A (i - (n + 1))
  have hy (A : Set ℕ) : y A n = b := by simp [y]
  have hs (A : Set ℕ) : Split n x (y A) :=
    ⟨fun i hi ↦ by simp [y, hi], by rw [hy]; exact hb.symm⟩
  choose u hu hv using fun A ↦ h x (y A) (hs A).ne
  have hn (A) := ((u A).split (hu A) (hv A) (hs A).ne).unique (hs A)
  refine ⟨u, ?_, fun A ↦ ⟨hn A, hu A⟩⟩
  intro A B he
  have heq : y A = y B := by
    by_contra hne
    have hne' := ((u B).split (he ▸ hv A) (hv B) hne).2
    exact hne' (by rw [hn, hy, hy])
  apply binary_injective hb
  funext i
  have hl : ¬ i + (n + 1) < n := by omega
  have hne : i + (n + 1) ≠ n := by omega
  simpa [y, hl, hne] using congrFun heq (i + (n + 1))

theorem Full.rank_lower (h : M.Full) (x : ℕ → K) (n : ℕ) :
    𝔠 ≤ #(M.rank n ∩ M.basic x n : Set M.Space) := by
  obtain ⟨u, hi, hu⟩ := h.injection x n
  let f (A : Set ℕ) : ↥(M.rank n ∩ M.basic x n : Set M.Space) :=
    ⟨node (u A), ⟨_, (hu A).1, rfl⟩, node_mem_basic.mpr ⟨(hu A).1.ge, (hu A).2⟩⟩
  have hf : Injective f := fun _ _ he ↦ hi (Space.node.inj (congrArg Subtype.val he))
  exact mk_set_nat.ge.trans (mk_le_of_injective hf)

end TopologyByExample.TransversalFans.Data
