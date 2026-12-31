/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Bits
public import TopologyByExample.Forcing.Extension.Model

/-!
# The reals added by the pseudo-product

At each coordinate take the set of positions assigned a one by a condition
in the generic filter. Distinct coordinates yield different sets because
the filter meets the dense set separating them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CohenPseudoProduct

open ZFSet TransitiveModel

variable {V : CTM.{u}} {κ i j : ZFSet.{u}} {hk : κ ∈ V.carrier} {G : Set ZFSet.{u}}

theorem separates_generic (hg : IsGeneric (poset hk) G)
    (hi : i ∈ κ) (hj : j ∈ κ) (hne : i ≠ j) :
    ∃ n ∈ omega, (∃ p ∈ G, Bit p i n (zfNat 1)) ∧ ¬ ∃ p ∈ G, Bit p j n (zfNat 1) := by
  have him := trans hk hi
  have hjm := trans hk hj
  have hd : Definable1 V.carrier fun q ↦
      ∃ n ∈ omega, Bit q i n (zfNat 1) ∧ Bit q j n (zfNat 0) := by
    unfold Bit
    zfdef
  obtain ⟨q, hq, ⟨n, hn, h₁, h₀⟩, -⟩ := hg.meets_definable_denseBelow hg.one_mem hd
    (fun _ hp _ ↦ separate hp hi hj hne)
  refine ⟨n, hn, ⟨q, hq, h₁⟩, ?_⟩
  rintro ⟨p, hp, h⟩
  obtain ⟨r, hr, hrq, hrp⟩ := hg.directed hq hp
  have hf := ((mem_finPartialFunsIn omega_mem zfNat_two_mem).mp
    (total_word (hg.subset hr) j)).2.2.1
  exact Nat.zero_ne_one (zfNat_injective (hf.2 _ _ _ (h₀.mono hrq).2 (h.mono hrp).2))

/-- The index set injects into the reals of the extension. -/
theorem reals (hg : IsGeneric (poset hk) G) :
    HasInjectionIn (V.extend (poset hk) hg).carrier κ
      (powersetIn (V.extend (poset hk) hg).carrier omega) := by
  let P := poset hk
  let W := (V.extend P hg).carrier
  let H := genericSet P G
  have hH : H ∈ W := genericSet_mem_genericExtension P hg.toIsFilter
  have hk' : κ ∈ W := subset_genericExtension P hg.one_mem hk
  have ho : omega ∈ W := omega_mem
  let R (i S : ZFSet.{u}) := ∀ n ∈ omega, n ∈ S ↔ ∃ p ∈ H, Bit p i n (zfNat 1)
  have hd : Definable2 W R := by unfold R Bit; zfdef
  refine hasInjectionIn_of_selector hk' (powersetIn_mem ho) hd (fun i hi ↦ ?_)
    (fun i hi j hj S _ hs ht ↦ ?_)
  · have hm := trans hk' hi
    let S := ZFSet.sep (fun n ↦ ∃ p ∈ H, Bit p i n (zfNat 1)) omega
    have hS : S ∈ W := sep_mem_of_definable (by unfold Bit; zfdef) ho
    exact ⟨S, (mem_powersetIn ho).mpr ⟨hS, sep_subset⟩,
      fun n hn ↦ ⟨fun h ↦ (mem_sep.mp h).2, fun h ↦ mem_sep.mpr ⟨hn, h⟩⟩⟩
  by_contra hne
  obtain ⟨n, hn, ⟨p, hp, hbit⟩, hno⟩ := separates_generic hg hi hj hne
  obtain ⟨q, hq, hbit'⟩ := (ht n hn).mp ((hs n hn).mpr
    ⟨p, (mem_genericSet hg.subset).mpr hp, hbit⟩)
  exact hno ⟨q, (mem_genericSet hg.subset).mp hq, hbit'⟩

end TopologyByExample.Forcing.CohenPseudoProduct
