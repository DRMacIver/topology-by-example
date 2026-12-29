/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Coinvariants
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Norm
public import Mathlib.GroupTheory.OrderOfElement

/-!
# Norm kernels on permutation modules

Projection to the cyclic orbits makes the norm multiplication
by the period. The quotient is free abelian, so the kernel of
the norm consists precisely of differences by the generator.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open Finset Subgroup

variable {G S : Type} [Group G] [MulAction G S]

/-- Translation on orbit labels under a normal subgroup. -/
@[instance_reducible] def orbitAction (K : Subgroup G) [K.Normal] (S : Type) [MulAction G S] :
    MulAction G (Orbits K S) where
  smul := perm K
  one_smul x := by
    obtain ⟨s, rfl⟩ := orbitOf_surjective K x
    exact congrArg (orbitOf K) (one_smul G s)
  mul_smul g h x := by
    obtain ⟨s, rfl⟩ := orbitOf_surjective K x
    exact congrArg (orbitOf K) (mul_smul g h s)

/-- Translation on integral chains of a group action. -/
def permutation (G S : Type) [Group G] [MulAction G S] : Rep G (Ch S) where
  toFun g := push (g • ·)
  map_one' := by
    apply on_atoms
    intro s
    rw [push_atom, one_smul]
    rfl
  map_mul' g h := by
    apply on_atoms
    intro s
    rw [mul_apply_eq_comp, push_atom, push_atom, push_atom, mul_smul]

theorem permute_atom (g : G) (s : S) : permutation G S g (atom s) = atom (g • s) :=
  push_atom _ _

theorem norm_kernel {g : G} {n : ℕ} (hn : 0 < n) (hg : g ^ n = 1)
    (x : Ch S) (hx : norm (permutation G S) g n x = 0) :
    ∃ y, permutation G S g y - y = x := by
  have hd : descend (zpowers g) x = 0 := by
    have he := congrArg (descend (zpowers g)) hx
    have eq (i : ℕ) : descend (zpowers g) (permutation G S (g ^ i) x) =
        descend (zpowers g) x :=
      descend_smul (⟨_, npow_mem_zpowers g i⟩ : zpowers g) x
    rw [norm_apply, map_sum, map_zero] at he
    simp only [eq, sum_const, card_range, ← Nat.cast_smul_eq_nsmul ℤ] at he
    exact (smul_eq_zero_iff_right (Int.ofNat_ne_zero.mpr hn.ne')).mp he
  let U := LinearMap.range (permutation G S g - LinearMap.id)
  have hfin : IsOfFinOrder g := isOfFinOrder_iff_pow_eq_one.mpr ⟨n, hn, hg⟩
  have hs (k : zpowers g) (s : S) : atom (k • s) - atom s ∈ U := by
    obtain ⟨m, hm⟩ := hfin.mem_powers_iff_mem_zpowers.mpr k.property
    change g ^ m = k.val at hm
    refine ⟨norm (permutation G S) g m (atom s), ?_⟩
    rw [LinearMap.sub_apply, LinearMap.id_apply, difference_norm, permute_atom, hm]
    rfl
  exact descend_mem U hs x hd

end TopologyByExample.TriangleGroups.Dual.Twisted
