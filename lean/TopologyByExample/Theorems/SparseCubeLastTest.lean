/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeLast
public import TopologyByExample.Theorems.SparseCubeModel

/-!
# A vanishing sequence of coordinates rules out weak Volterra

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.SparseCube

/-- A sequence of distinct coordinates converging to zero at every point
allows us to prescribe the last excursion from a fixed neighbourhood. -/
theorem Model.not_weaklyVolterra {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [MetrizableSpace Y] [Zero Y] [Nontrivial Y] (M : Model X D Y)
    {j : ℕ → D} (hj : Injective j)
    (h : ∀ x, Tendsto (fun n ↦ M.f x (j n)) atTop (𝓝 0)) : ¬WeaklyVolterraSpace X := by
  classical
  obtain ⟨v, hv⟩ := exists_ne (0 : Y)
  obtain ⟨V, W, ho, hw, hy, hz, hd⟩ := t2_separation hv
  let U (n : ℕ) := {x | M.f x (j n) ∈ V}
  apply not_weaklyVolterra_of_last U (fun n ↦ ho.preimage (M.eval _))
  · exact fun n ↦ ho.isClosed_compl.isGδ.preimage (M.eval (j n))
  · intro x
    obtain ⟨n, hn⟩ := eventually_atTop.1 (h x (hw.mem_nhds hz))
    exact (finite_Iio n).subset fun m hm ↦
      lt_of_not_ge fun e ↦ disjoint_left.mp hd hm (hn m e)
  intro i hi T ht hn
  obtain ⟨x, hx⟩ := hn
  obtain ⟨F, hf⟩ := M.control ht hx
  obtain ⟨k, hk⟩ := (F.finite_toSet.preimage hj.injOn).bddAbove
  let n := 2 * (k + 1) + i
  have hkn : k < n := by omega
  have hfree {m} (hm : j m ∈ F) : m ≤ k := hk hm
  let z (d : D) := if d ∈ F then M.f x d else if d = j n then v else 0
  have hs : support z ⊆ (↑F : Set D) ∪ {j n} := by
    intro d he
    by_contra ha
    exact he (by simp [z, show d ∉ F from fun h ↦ ha (.inl h),
      show d ≠ j n from fun h ↦ ha (.inr h)])
  obtain ⟨y, hy'⟩ := M.finite z ((F.finite_toSet.union (finite_singleton _)).subset hs)
  refine ⟨y, hf y (fun d h ↦ (congrFun hy' d).trans (ite_eq_left h)), n, ?_, by omega, ?_⟩
  · change M.f y (j n) ∈ V
    simpa only [hy', z, ite_eq_right (show j n ∉ F from fun e ↦ hkn.not_ge (hfree e)),
      ite_true] using hy
  intro m hm
  by_contra! hmn
  have he : M.f y (j m) = 0 := by
    rw [hy']
    exact (ite_eq_right (show j m ∉ F from fun e ↦ (hkn.trans hmn).not_ge (hfree e))).trans
      (ite_eq_right (show j m ≠ j n from hj.ne hmn.ne'))
  exact disjoint_left.mp hd (show M.f y (j m) ∈ V from hm) (he.symm ▸ hz)

end TopologyByExample.SparseCube
