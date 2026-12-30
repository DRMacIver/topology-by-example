/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Axis.Residue
public import TopologyByExample.Theorems.RadialMore

/-!
# A countable closed partition of a midpoint axis

Combining the outside tails, the closed gaps and the closed
residual set gives a countable partition with more than one part.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Axis

open Midpoint

open Gaps

private theorem unique_open_union {X ι : Type*} [TopologicalSpace X] [Countable ι]
    (h : RadialMore.SigmaConnected X) (P : ι → Set X) (hc : ∀ i, IsClosed (P i))
    (ho : IsOpen (⋃ i, P i)) (hd : ∀ x i j, x ∈ P i → x ∈ P j → i = j)
    {x y : X} {i j : ι} (hx : x ∈ P i) (hy : y ∈ P j) : i = j := by
  classical
  let L (x : X) := if e : ∃ k, x ∈ P k then some e.choose else none
  have mem (x : X) (k : ι) : L x = some k ↔ x ∈ P k := by
    unfold L
    split_ifs with he
    · rw [Option.some.injEq]
      exact ⟨fun ht ↦ ht ▸ he.choose_spec, fun hk ↦ hd x _ _ he.choose_spec hk⟩
    exact iff_of_false (by simp) (fun hk ↦ he ⟨k, hk⟩)
  have closed (a : Option ι) : IsClosed {x | L x = a} := by
    cases a with
    | some k =>
      simp only [mem]
      exact hc k
    | none =>
      have he : {x | L x = none} = (⋃ i, P i)ᶜ := by
        ext x
        simp [L]
      rw [he]
      exact ho.isClosed_compl
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (Option ι)
  have hn (n : ℕ) : IsClosed {x | (e ∘ L) x = n} := by
    by_cases hh : n ∈ range e
    · obtain ⟨a, rfl⟩ := hh
      simp only [Function.comp_apply, he.eq_iff]
      exact closed a
    have he' : {x | (e ∘ L) x = n} = ∅ :=
      eq_empty_iff_forall_notMem.mpr fun x hx ↦ hh ⟨L x, hx⟩
    rw [he']
    exact isClosed_empty
  exact Option.some.inj (((mem x i).mpr hx).symm.trans
    ((he (h.out _ hn x y)).trans ((mem y j).mpr hy)))

/-- For sites throughout the open interval the midpoint axis
admits a nontrivial countable partition into closed sets. -/
theorem not_sigma_connected {E : Set ℝ} (h : Throughout E) :
    ¬RadialMore.SigmaConnected (Points E) := by
  intro hc
  obtain ⟨s⟩ := root h
  let c := (cutAt h s).c
  let p := atPos E c (abs_le.mpr (Ioo_subset_Icc_self (h.sub (cutAt h s).hc)))
  have hp : p ∈ part h s (some []) := left_mem_Icc.mpr (cutAt h s).cd.le
  have hq : atPos E (-1) (by simp) ∈ part h s none :=
    fun hn ↦ (h.sub s.left).1.not_gt hn.1
  cases unique_open_union hc (part h s) (closed_part h s)
    (open_parts h s) (fun _ _ _ ↦ unique_part h s) hp hq

end Axis

end TopologyByExample.LuzinResolution
