/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.OpenProblems.Resolved.CubeGrid
import TopologyByExample.OpenProblems.Resolved.CubePackets

/-!
# An uncountable Cantor cube without a continuous extension operator

We answer the universal t-embedding question for Cantor cubes in the
negative. For each n the grid argument provides an argument defeating
any n point evaluations on the vertex set. We allocate many packets of
these grids in one cube. Each grid constrains only countably many other
coordinates, so we can impose one grid for every n simultaneously.
Continuity of the extension operator at the zero function is now impossible.

The question is Arhangel'skii's Problem 36 in Chapter 31 of
*Open Problems in Topology* (1990), p. 612.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.Cube

private theorem combine {I κ : Type} (W : I → ℕ → Set κ)
    (y : I → ℕ → κ → unitInterval) (p : ℕ → I)
    (avoid : ∀ m n, m ≠ n → ∀ i ∈ W (p m) m, y (p n) n i = 0) :
    ∃ z : κ → unitInterval, ∀ m, EqOn z (y (p m) m) (W (p m) m) := by
  classical
  let z (i : κ) := if h : ∃ m, i ∈ W (p m) m then y (p h.choose) h.choose i else 0
  refine ⟨z, ?_⟩
  intro m i hi
  have he : ∃ n, i ∈ W (p n) n := ⟨m, hi⟩
  unfold z
  rw [dite_eq_left he]
  by_cases h : m = he.choose
  · rw [← h]
  · exact (avoid m _ h i hi).trans (avoid _ m (Ne.symm h) i he.choose_spec).symm

/-- TBE-OP-3500. There is a cardinal for which no continuous extension
operator exists from the Cantor cube to the corresponding unit cube. -/
public theorem op3500 :
    ¬ CpTheoryAndFunctionSpaces.UncountableCantorCubeTEmbeddedInTychonoffCube := by
  classical
  intro h
  obtain ⟨I, hI⟩ := packets
  choose K hK using grid
  let κ := ℝ ⊕ (I × (Σ n, K n))
  have hκ : ¬ Countable κ := by
    intro hc
    have hr : Countable ℝ := (show Injective (Sum.inl : ℝ → κ) from Sum.inl_injective).countable
    exact Cardinal.not_countable_real (countable_univ_iff.mpr hr)
  obtain ⟨e, hc, he⟩ := h κ hκ
  let T : Ext κ := ⟨e, hc, he⟩
  let g (i : I) (n : ℕ) : K n ↪ κ :=
    ⟨fun k ↦ Sum.inr (i, ⟨n, k⟩), fun _ _ h ↦
      eq_of_heq (Sigma.mk.inj (Prod.mk.inj (Sum.inr.inj h)).2).2⟩
  choose W y hw hy htest using fun (i : I) (n : ℕ) ↦ hK n (g i n) T
  let packet (i : I) : κ → I := Sum.elim (fun _ ↦ i) Prod.fst
  let D (i : I) := packet i '' (⋃ n, W i n)
  obtain ⟨p, -, hp⟩ := hI D (fun i ↦ (countable_iUnion (hw i)).image _)
  have ha (m n : ℕ) (hmn : m ≠ n) (x : κ) (hx : x ∈ W (p m) m) : y (p n) n x = 0 := by
    apply hy
    rintro ⟨k, rfl⟩
    exact hp m n hmn ⟨_, mem_iUnion.mpr ⟨m, hx⟩, rfl⟩
  obtain ⟨z, hz⟩ := combine W y p ha
  obtain ⟨P, hP⟩ := T.probes z (blank κ)
  let n := Fintype.card P
  let r : P ≃ Fin n := Fintype.equivFin P
  obtain ⟨h₀, h₁⟩ := htest (p n) n z (hz n)
  obtain ⟨f, hf, hv⟩ := h₁ (fun i ↦ (r.symm i).val)
  have hf' : ∀ x ∈ P, f.val x = (blank κ).val x := by
    intro x hx
    have hu := hf (r ⟨x, hx⟩)
    rw [r.symm_apply_apply] at hu
    exact hu
  have hc' := hP f hf'
  rw [abs_lt] at h₀ hv hc'
  linarith

end TopologyByExample.OpenProblems.Resolved.Cube
