/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrRank.Card
public import TopologyByExample.OpenProblems.Resolved.BohrEmbedding.Cyclic

/-!
# Counting powers in cyclic direct sums

The direct sum of cyclic groups of order N contains one independent
nonzero q-th power at each coordinate for 0 < q < N. In a product
where the first group is killed by q, the q-th powers are determined
by the second component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrRank

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)
open BohrLocal

open Opit2Ch38To55 Multiplicative Finsupp
open Cardinal hiding univ

variable {G H I : Type} [CommGroup G] [CommGroup H] {N q : ℕ}

theorem bound_cyclic (h : IsCyclicDirectSum I N G) (x : G) : x ^ N = 1 := by
  obtain ⟨φ, hi, he⟩ := h
  have hx := he.subset (Set.mem_range_self (f := φ) x)
  apply hi
  rw [map_pow, map_one]
  exact funext hx.1

theorem model [NeZero N] (h : IsCyclicDirectSum I N G) :
    Nonempty (G ≃* Multiplicative (I →₀ ZMod N)) := by
  obtain ⟨φ, hi, he⟩ := h
  obtain ⟨ψ, hj, hf⟩ := BohrEmbedding.cyclic I N
  have hr : φ.range = ψ.range := SetLike.coe_injective (he.trans hf.symm)
  exact ⟨(MonoidHom.ofInjective hi).trans
    ((MulEquiv.subgroupCongr hr).trans (MonoidHom.ofInjective hj).symm)⟩

theorem card_cyclic [Infinite I] [NeZero N] [Fact (1 < N)] (h : IsCyclicDirectSum I N G) :
    #G ≤ #I := by
  obtain ⟨e⟩ := model h
  rw [Cardinal.mk_congr e.toEquiv]
  change #(I →₀ ZMod N) ≤ #I
  rw [mk_finsupp_of_infinite]
  exact max_le le_rfl (mk_le_aleph0.trans (aleph0_le_mk I))

theorem card_lower [NeZero N] (h : IsCyclicDirectSum I N G) (hq : 0 < q) (hN : q < N) :
    #I ≤ #(multiplesOf (Additive G) q) := by
  obtain ⟨e⟩ := model h
  let g (i : I) := e.symm (ofAdd (single i 1))
  let u (i : I) : multiplesOf (Additive G) q :=
    ⟨Additive.ofMul (g i ^ q), Additive.ofMul (g i), rfl⟩
  refine mk_le_of_injective (f := u) (fun i j he ↦ ?_)
  by_contra hne
  have hv : e (g i ^ q) = e (g j ^ q) := congrArg e (congrArg Subtype.val he)
  unfold g at hv
  rw [map_pow, map_pow, e.apply_symm_apply, e.apply_symm_apply] at hv
  have eq : q • (single i (1 : ZMod N) i) = q • (single j (1 : ZMod N) i) :=
    DFunLike.congr_fun (congrArg toAdd hv) i
  rw [single_eq_same, single_eq_of_ne hne, smul_zero, nsmul_eq_mul, mul_one] at eq
  exact hN.not_ge (Nat.le_of_dvd hq ((ZMod.natCast_eq_zero_iff q N).mp eq))

theorem first_trivial (h : ∀ x : G, x ^ q = 1) (v : multiplesOf (Additive (G × H)) q) :
    v.val.toMul.1 = 1 := by
  obtain ⟨x, hx⟩ := v.property
  rw [← hx]
  exact h x.toMul.1

theorem card_upper (h : ∀ x : G, x ^ q = 1) :
    #(multiplesOf (Additive (G × H)) q) ≤ #H := by
  refine mk_le_of_injective (f := fun v ↦ v.val.toMul.2) (fun x y he ↦ ?_)
  exact Subtype.ext (Additive.toMul.injective
    (Prod.ext ((first_trivial h x).trans (first_trivial h y).symm) he))

end TopologyByExample.OpenProblems.Resolved.BohrRank
