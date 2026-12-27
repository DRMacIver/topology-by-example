/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointNodes
public import TopologyByExample.Spaces.IdealPointBounded

/-!
# Sparsity of the well-founded trees

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

open RankedSupports Copies

namespace Grid

variable (G : Grid)

/-- All labels for finite descents in one of the enumerated well-orders. -/
def dataSet (a : OmegaOne) (n : ℕ) : Set Label :=
  {d | ∃ (f : ℕ → ℕ) (k : ℕ), Desc a f k ∧ d = (G.node n f k).val}

theorem data_countable (a n) : (G.dataSet a n).Countable := by
  refine (countable_range fun T ↦ (G.finite_node n T).choose.val).mono ?_
  rintro d ⟨f, k, -, rfl⟩
  exact ⟨digits f k, rfl⟩

/-- At a test label choose one omitted cell in each column. Testing just finitely many
of those coordinates already bounds the length of a descending word. -/
theorem sparse (a n) (b : Index) : SparseAt (G.dataSet a n) b.val := by
  choose u hu using G.omitted b n
  obtain ⟨N, hN⟩ := bounded a u
  let K := (fun i ↦ G.key n (i, u i + 1)) '' Iio N
  let v := digits u N
  let L := (fun T ↦ (G.finite_node n T).choose.val) '' (v.powerset : Set _)
  have hk : K.Finite := (finite_Iio N).image _
  have hl : L.Finite := v.powerset.finite_toSet.image _
  refine ⟨_, hk.union hl, ?_⟩
  rintro _ ⟨f, k, hd, rfl⟩ he
  have hlt (i : ℕ) (hi : i < k) (hi' : i < N) : f i ≤ u i := by
    by_contra! h
    have hm := (G.key_mem n f k i (u i)).mpr ⟨hi, h.le⟩
    have hmem : G.key n (i, u i + 1) ∈ K := ⟨i, hi', rfl⟩
    exact hu i ((code_true _ _).mp
      ((he (Or.inl hmem)).symm.trans ((code_true _ _).mpr hm)))
  have hkn : k < N := by
    by_contra! hn
    exact hN f (fun i hi ↦ hd _ (hi.trans_le hn)) (fun i hi ↦ hlt i (hi.trans_le hn) hi)
  refine Or.inr ⟨digits f k, Finset.mem_powerset.mpr ?_, rfl⟩
  intro p hp
  rw [mem_digits] at hp
  refine mem_digits.mpr (hp.imp_right fun h ↦ ?_)
  exact ⟨h.1.trans hkn, h.2.trans (Nat.add_le_add_right (hlt p.1 h.1 (h.1.trans hkn)) 1)⟩

end Grid

end Ranked.Tree

end TopologyByExample.IdealPoint
