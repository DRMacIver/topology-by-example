/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-!
# TBE-OP-3919: a Hausdorff ultrafilter topology from a non-idempotent ultrafilter

We prove `ArhangelskiiTkachenkoGroups1.At221NonIdempotentUltrafilterTopologyHausdorff`: there is
an infinite group `G` with a free ultrafilter `p` that is not an idempotent of `βG` and for which
the left-invariant ultrafilter topology `𝒯_p` is Hausdorff. This answers the second question of
Open Problem 2.2.1 of Arhangel'skii and Tkachenko's *Topological Groups and Related Structures*
(whether `𝒯_p` can be Hausdorff for a non-idempotent `p`; the first question, when `𝒯_p` is
Hausdorff, is not addressed). That question is answered (in a much stronger form) by Theorem 1
of I. V. Protasov, *Topologies on groups determined by right cancellable ultrafilters*, Comment.
Math. Univ. Carolin. 50 (2009), and explicitly by Example 2.4 of Li, Mou and Wang, Topology
Appl. 159 (2012). The existence statement has the short direct proof below.

## Proof

Take `G = ℤ` (written multiplicatively) and `p` the image of a free ultrafilter on `ℕ` under
`n ↦ 4ⁿ`, so that `p` contains `S = {4ⁿ}` and every tail `{4ⁿ : n ≥ N}`.

* Every residue class `a + 4ᴺℤ` is open in `𝒯_p`: for `v` in it, the translate
  `{x | v + x ∈ a + 4ᴺℤ}` is `4ᴺℤ`, which contains a tail of `S`. Distinct integers lie in
  distinct classes modulo `4ᴺ` once `4ᴺ` exceeds their distance, so `𝒯_p` is Hausdorff.
* `S ∩ (S + S) = ∅`, because `4ⁱ + 4ʲ` is never a power of `4`. Hence for `x ∈ S` the set
  `{y | x + y ∈ S}` misses `S` and is not in `p`; so `{x | {y | x + y ∈ S} ∈ p}` misses `S` and
  is not in `p`, although `S ∈ p`. Thus `p` is not idempotent.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3919

/-- A sum of two powers of `4` is never a power of `4`. -/
theorem four_pow_add_four_pow_ne (i j k : ℕ) : 4 ^ i + 4 ^ j ≠ 4 ^ k := by
  wlog hij : i ≤ j generalizing i j
  · rw [add_comm]; exact this j i (by omega)
  intro h
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hij
  have hik : i < k := by
    have : 4 ^ i < 4 ^ k := by
      have := pow_pos (by norm_num : (0:ℕ) < 4) (i + d)
      omega
    exact (Nat.pow_lt_pow_iff_right (by norm_num)).1 this
  obtain ⟨e, rfl⟩ := Nat.exists_eq_add_of_lt hik
  have h' : 1 + 4 ^ d = 4 * 4 ^ e := by
    have h4 : 0 < 4 ^ i := pow_pos (by norm_num : (0:ℕ) < 4) i
    apply Nat.eq_of_mul_eq_mul_left h4
    calc 4 ^ i * (1 + 4 ^ d) = 4 ^ i + 4 ^ (i + d) := by ring
      _ = 4 ^ (i + e + 1) := h
      _ = 4 ^ i * (4 * 4 ^ e) := by ring
  rcases d with _ | d
  · simp at h'; omega
  · rw [pow_succ] at h'; omega

/-- The map `n ↦ 4ⁿ` from `ℕ` into the multiplicative group of integers. -/
def four (n : ℕ) : Multiplicative ℤ := Multiplicative.ofAdd ((4 : ℤ) ^ n)

/-- The map `n ↦ 4ⁿ` is injective. -/
theorem four_injective : Function.Injective four := by
  intro m n h
  have h' : ((4 ^ m : ℕ) : ℤ) = ((4 ^ n : ℕ) : ℤ) := by
    have := congrArg Multiplicative.toAdd h
    simpa [four] using this
  exact Nat.pow_right_injective (by norm_num : 2 ≤ 4) (by exact_mod_cast h')

/-- The ultrafilter `p`: the image of a free ultrafilter on `ℕ` under `n ↦ 4ⁿ`. -/
def p : Ultrafilter (Multiplicative ℤ) := (hyperfilter ℕ).map four

/-- `p` is free. -/
theorem p_ne_pure (g : Multiplicative ℤ) : p ≠ pure g := by
  intro h
  have hmem : ({g} : Set (Multiplicative ℤ)) ∈ p := by rw [h]; exact Ultrafilter.mem_pure.2 rfl
  have hfin : (four ⁻¹' {g}).Finite :=
    (Set.subsingleton_singleton.preimage four_injective).finite
  exact notMem_hyperfilter_of_finite hfin (Ultrafilter.mem_map.1 hmem)

/-- Every tail `{4ⁿ : n ≥ N}` of `S` belongs to `p`, in the form: a set containing it is in `p`. -/
theorem mem_p_of_tail {A : Set (Multiplicative ℤ)} (N : ℕ) (hA : ∀ n ≥ N, four n ∈ A) :
    A ∈ p :=
  Ultrafilter.mem_map.2 <|
    mem_of_superset (Nat.hyperfilter_le_atTop (Ici_mem_atTop N)) fun n hn => hA n hn

/-- The residue class of `a` modulo `4ᴺ`. -/
def resClass (a : Multiplicative ℤ) (N : ℕ) : Set (Multiplicative ℤ) :=
  {x | (4 : ℤ) ^ N ∣ Multiplicative.toAdd x - Multiplicative.toAdd a}

/-- Residue classes modulo `4ᴺ` are open in `𝒯_p`. -/
theorem isOpen_resClass (a : Multiplicative ℤ) (N : ℕ) :
    @IsOpen _ (ultrafilterLeftTopology p) (resClass a N) := by
  apply TopologicalSpace.isOpen_generateFrom_of_mem
  intro v hv
  refine mem_p_of_tail N fun n hn => ?_
  have hdvd : (4 : ℤ) ^ N ∣ (4 : ℤ) ^ n := pow_dvd_pow 4 hn
  simp only [resClass, mem_ofPred_eq, four, toAdd_mul, toAdd_ofAdd] at hv ⊢
  have : Multiplicative.toAdd v + 4 ^ n - Multiplicative.toAdd a =
      (Multiplicative.toAdd v - Multiplicative.toAdd a) + 4 ^ n := by ring
  rw [this]
  exact dvd_add hv hdvd

/-- `𝒯_p` is Hausdorff. -/
theorem t2Space : @T2Space _ (ultrafilterLeftTopology p) := by
  let _i := ultrafilterLeftTopology p
  refine ⟨fun x y hxy => ?_⟩
  set N := (Multiplicative.toAdd x - Multiplicative.toAdd y).natAbs
  refine ⟨resClass x N, resClass y N, isOpen_resClass x N, isOpen_resClass y N, by simp [resClass],
    by simp [resClass], Set.disjoint_left.2 fun z hzx hzy => hxy ?_⟩
  simp only [resClass, mem_ofPred_eq] at hzx hzy
  have hd : (4 : ℤ) ^ N ∣ Multiplicative.toAdd x - Multiplicative.toAdd y := by
    have := dvd_sub hzy hzx
    rwa [show Multiplicative.toAdd z - Multiplicative.toAdd y -
      (Multiplicative.toAdd z - Multiplicative.toAdd x) =
      Multiplicative.toAdd x - Multiplicative.toAdd y by ring] at this
  have hlt : (Multiplicative.toAdd x - Multiplicative.toAdd y).natAbs < ((4 : ℤ) ^ N).natAbs := by
    rw [Int.natAbs_pow]
    exact Nat.lt_pow_self (by norm_num)
  have h0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd hlt
  have : Multiplicative.toAdd x = Multiplicative.toAdd y := by omega
  exact Multiplicative.toAdd.injective this

/-- `p` is not an idempotent of `βG`. -/
theorem not_isIdempotentUltrafilter : ¬ IsIdempotentUltrafilter p := by
  intro h
  have hS : range four ∈ p := mem_p_of_tail 0 fun n _ => mem_range_self n
  obtain ⟨x, ⟨i, rfl⟩, hx⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem hS ((h _).1 hS))
  obtain ⟨y, ⟨j, rfl⟩, k, hk⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem hS hx)
  apply four_pow_add_four_pow_ne i j k
  have := congrArg Multiplicative.toAdd hk
  simp only [four, toAdd_mul, toAdd_ofAdd] at this
  exact_mod_cast this.symm

/-- The answer to Open Problem 2.2.1 of Arhangel'skii and Tkachenko is positive. -/
theorem proved : At221NonIdempotentUltrafilterTopologyHausdorff :=
  ⟨Multiplicative ℤ, inferInstance, p,
    Infinite.of_injective _ Multiplicative.ofAdd.injective, p_ne_pure,
    not_isIdempotentUltrafilter, t2Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3919
