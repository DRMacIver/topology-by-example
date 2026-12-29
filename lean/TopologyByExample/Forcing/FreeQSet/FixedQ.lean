/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Basic
public import TopologyByExample.Forcing.FreeHechler.Bridge

/-!
# Fixed conditions of the separation orders

An elementary bridge fixes countable relations on the naturals in its source.
This applies to finite binary strings and Cantor reals, hence also to both
coordinates of a separation condition in the source.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {θ K A X x Y e R δ t : ZFSet.{u}}

private theorem fixed_relation (b : ElemBridge V W θ K) (hx : x ∈ K)
    (hs : x ⊆ ZFSet.prod ZFSet.omega (zfNat 2)) : b.map x = x := by
  have sub : x ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := by
    intro p hp
    obtain ⟨n, hn, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hs hp)
    exact ZFSet.pair_mem_prod.mpr
      ⟨hn, isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega 2)⟩
  have hc := isCountableIn_of_subset (b.source.inside hx) (prod_mem omega_mem omega_mem) sub
    (isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega)
  refine b.fixed_countable hx hc fun p hp ↦ ?_
  obtain ⟨n, hn, k, hk, rfl⟩ := ZFSet.mem_prod.mp (sub hp)
  obtain ⟨hn', hk'⟩ := b.source.unpair (b.source.countable_sub hx hc hp)
  rw [b.pair hn' hk', b.fixed_omega hn, b.fixed_omega hk]

/-- Every Cantor real in the source submodel is fixed. -/
theorem fixed_cantor (b : ElemBridge V W θ K) (hx : x ∈ K) (hs : x ∈ cantorRealsIn V) :
    b.map x = x :=
  fixed_relation b hx (mem_cantorRealsIn.mp hs).2.1

/-- The two sets of allowed reals agree on the reals in the submodel. -/
theorem mem_map_iff (b : ElemBridge V W θ K) (hy : Y ∈ K)
    (hx : x ∈ K) (hs : x ∈ cantorRealsIn V) : x ∈ Y ↔ x ∈ b.map Y := by
  rw [b.mem hx hy, fixed_cantor b hx hs]

private theorem fixed_list (b : ElemBridge V W θ K) (ha : A ∈ K) (hx : X ∈ V)
    (hf : A ∈ finSubsetsIn V (ZFSet.prod ZFSet.omega X))
    (hs : ∀ y ∈ X, y ⊆ ZFSet.prod ZFSet.omega (zfNat 2)) : b.map A = A := by
  obtain ⟨hsub, hfin⟩ := (mem_finSubsetsIn_iff (prod_mem omega_mem hx)).mp hf
  have hc := isCountableIn_of_finite (b.source.inside ha) hfin
  refine b.fixed_countable ha hc fun p hp ↦ ?_
  obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsub hp)
  obtain ⟨hn', hy'⟩ := b.source.unpair (b.source.countable_sub ha hc hp)
  rw [b.pair hn' hy', b.fixed_omega hn, fixed_relation b hy' (hs y hy)]

/-- The two presentations read the same full condition on each fixed index. -/
theorem fixed_q (b : ElemBridge V W θ K) (h : Copy V Y R e)
    (hy : Y ∈ K) (hs : Y ⊆ cantorRealsIn V) (he : e ∈ K)
    (hδ : δ = K ∩ aleph1In V) (hfix : ∀ x ∈ δ, b.map x = x) (ht : t ∈ δ) :
    apply e t = apply (b.map e) t := by
  obtain ⟨htk, hto⟩ := ZFSet.mem_inter.mp (hδ ▸ ht : t ∈ K ∩ aleph1In V)
  obtain ⟨a, ha, B, hB, hv, -⟩ := exists_of_mem_sepP (apply_mem_codomain h.func hto)
  have hpair := b.source.lookup he htk
  rw [hv] at hpair
  obtain ⟨hak, hBk⟩ := b.source.unpair hpair
  have hba : b.map a = a := by
    refine fixed_list b hak rndBinSeqs_mem ha fun y hy ↦ ?_
    obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hy
    intro p hp
    obtain ⟨n, hn, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive.mem_trans hn hm, hk⟩
  have hbB : b.map B = B :=
    fixed_list b hBk (b.source.inside hy) hB fun _ hy ↦ (mem_cantorRealsIn.mp (hs hy)).2.1
  have hv' := b.lookup he htk
  rw [hv, b.pair hak hBk, hba, hbB, hfix _ ht] at hv'
  exact hv.trans hv'

end TopologyByExample.Forcing.FreeQSet
