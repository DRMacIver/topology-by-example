/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.ChainCondition
public import TopologyByExample.Forcing.Sorted.Codes
import TopologyByExample.Forcing.Sequence.Finite

/-!
# Reading a sorting witness

Any finite sequence of pairs of elements of a transitive model can be encoded by
a set of triples in that model. Thus the internal tests imply the link property
for arbitrary finite chains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Sorted

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {Y R : ZFSet.{u}}

private theorem exists_entries {k : ℕ} {v p : ℕ → ZFSet.{u}}
    (hv : ∀ i < k, v i ∈ N) (hp : ∀ i < k, p i ∈ N) :
    ∃ A ∈ N, ∀ (i : ℕ) x y, Entry A (zfNat i) x y ↔ i < k ∧ x = v i ∧ y = p i := by
  let f (i : ℕ) := ZFSet.pair (ZFSet.pair (zfNat i) (v i)) (p i)
  obtain ⟨A, hA, -, hAe⟩ := exists_isFiniteIn_of_finite (M := N)
      ((Finset.range k).finite_toSet.image f) (by
        rintro _ ⟨i, hi, rfl⟩
        replace hi : i < k := Finset.mem_range.mp hi
        exact pair_mem (pair_mem (zfNat_mem _) (hv i hi)) (hp i hi))
  refine ⟨A, hA, fun i x y ↦ ?_⟩
  rw [Entry, hAe]
  constructor
  · rintro ⟨j, hj, he⟩
    obtain ⟨he₁, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨he₂, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain rfl := zfNat_injective he₂
    exact ⟨Finset.mem_range.mp hj, rfl, rfl⟩
  · rintro ⟨hi, rfl, rfl⟩
    exact ⟨i, Finset.mem_range.mpr hi, rfl⟩

/-- A sorting witness need only have been tested in a transitive model containing `ω₁`.
The chain condition is checked in the intended model. -/
theorem SortCode.isSortedOfMem {V : Set ZFSet.{u}} [TransitiveModel V]
    (h : SortCode V ZFSet.omega (aleph1In N) R Y ∅) (hV : aleph1In N ∈ V) (hY : Y ∈ N)
    (hcc : FSFrame.RelCCC N (aleph1In N) R) : ∃ C Cl Bd, IsSorted N (aleph1In N) R C Cl Bd := by
  have hO := aleph1In_mem (M := N)
  have hz := empty_mem N
  refine ⟨ZFSet.sep (Marked Y ∅) (aleph1In N), SortAt Y, Entry Y ∅,
    sep_mem_of_definable (by unfold Marked Entry; tvdef) hO, ⟨ZFSet.sep_subset, ?_, ?_⟩,
    by unfold SortAt Entry; tvdef, by unfold Entry; tvdef, ?_, h.bounds, hcc, ?_⟩
  · intro x hx
    obtain ⟨u, hu, hc, hxu⟩ := h.unbounded x hx
    exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, hc⟩, hxu⟩
  · intro u hu hn hl
    refine ZFSet.mem_sep.mpr ⟨hu, h.closed u hu hn fun v hv ↦ ?_⟩
    obtain ⟨t, ht, hvt, htu⟩ := hl v hv
    exact ⟨t, (ZFSet.mem_sep.mp ht).1, (ZFSet.mem_sep.mp ht).2, hvt, htu⟩
  · intro u hu
    exact h.sorts u (ZFSet.mem_sep.mp hu).1 (ZFSet.mem_sep.mp hu).2
  intro ξ hξ
  obtain ⟨m, hm, hlink⟩ := h.links ξ hξ
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  refine ⟨k, fun v p u q hc hs hu hq hsq ↦ ?_⟩
  obtain ⟨A, hA, hAe⟩ := exists_entries (v := v) (p := p)
    (fun i hi ↦ trans hV (hs i hi).1) (fun i hi ↦ trans hV (hc.mem i hi))
  have ht : TestsChain (aleph1In N) R Y ∅ A ξ u (zfNat k) := by
    constructor
    · intro i hi
      obtain ⟨j, hj, rfl⟩ := mem_zfNat_nat_iff.mp hi
      exact ⟨_, (hs j hj).1, _, hc.mem j hj, (hAe _ _ _).mpr ⟨hj, rfl, rfl⟩, (hs j hj).2⟩
    intro j hj i hi a _ b _ c _ d _ hab hcd
    obtain ⟨l, hl, rfl⟩ := mem_zfNat_nat_iff.mp hj
    obtain ⟨n, hn, rfl⟩ := mem_zfNat_nat_iff.mp hi
    obtain ⟨-, rfl, rfl⟩ := (hAe _ _ _).mp hab
    obtain ⟨-, rfl, rfl⟩ := (hAe _ _ _).mp hcd
    exact ⟨hc.lt n l hn hl, hc.bound n l hn hl, hc.meet n l hn hl⟩
  obtain ⟨hu, he⟩ := ZFSet.mem_sep.mp hu
  obtain ⟨i, hi, x, -, y, -, hxy, hmeet⟩ := hlink u hu he q hq hsq A hA ht
  obtain ⟨j, hj, rfl⟩ := mem_zfNat_nat_iff.mp hi
  obtain ⟨-, -, rfl⟩ := (hAe _ _ _).mp hxy
  exact ⟨j, hj, hmeet⟩

/-- A ccc relation on `ω₁` with a sorting witness is sorted. -/
theorem SortCode.isSorted (h : SortCode N ZFSet.omega (aleph1In N) R Y ∅) (hY : Y ∈ N)
    (hcc : FSFrame.RelCCC N (aleph1In N) R) : ∃ C Cl Bd, IsSorted N (aleph1In N) R C Cl Bd :=
  h.isSortedOfMem aleph1In_mem hY hcc

end TopologyByExample.Forcing.Sorted
