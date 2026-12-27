/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
public import TopologyByExample.Forcing.PartitionForcing.Width

/-!
# Scheduling the finite covers

At level `k` of a product with `m` coordinates we can make the cover have size
`2 ^ (k * m)`. Put a coordinate of the name at the last level `k` for which
`k * (m + 1)` is at most the available logarithmic width. Each level has only finitely
many coordinates to decide. The extra factor ensures this also for the empty product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {l γ ρ : ZFSet.{u}} {m : ℕ}
  {c r : ℕ → ℕ}

/-- Products are formed internally. -/
theorem product_mem : ∀ a ∈ V, ∀ b ∈ V, ZFSet.prod a b ∈ V :=
  fun _ ha _ hb ↦ prod_mem ha hb

/-- The graph of the product operation is definable. -/
theorem def_product : Definable3 V fun z a b ↦ z = ZFSet.prod a b := by
  refine definable_op₂ ZFSet.prod product_mem ?_
  have h : Definable3 V fun z a b ↦ ∃ x ∈ a, ∃ y ∈ b, z = ZFSet.pair x y := by zfdef
  exact h.of_iff fun _ _ ↦ ZFSet.mem_prod.symm

/-- The coordinate `j` is scheduled at level `k`. -/
def Scheduled (V : Set ZFSet.{u}) (l ρ k j : ZFSet.{u}) : Prop :=
  HasInjectionIn V (ZFSet.prod k (insert l l)) (apply ρ j) ∧
    ¬ HasInjectionIn V (ZFSet.prod (insert k k) (insert l l)) (apply ρ j)

/-- The schedule belongs to the model. -/
theorem definable_scheduled (hl : l ∈ V) (hρ : ρ ∈ V) : Definable2 V (Scheduled V l ρ) := by
  unfold Scheduled
  zfdef [definable_hasInjectionIn, def_product, product_mem, def_app, app_mem]

/-- The numerical form of the schedule. -/
theorem scheduled_iff (hr : Width V r ρ) (m k j : ℕ) :
    Scheduled V (zfNat m) ρ (zfNat k) (zfNat j) ↔
      k * (m + 1) ≤ r j ∧ r j < (k + 1) * (m + 1) := by
  have hn (n : ℕ) := trans (omega_mem (M := V)) (zfNat_mem_omega n)
  have he (i : ℕ) : HasInjectionIn V (ZFSet.prod (zfNat i) (zfNat (m + 1)))
      (apply ρ (zfNat j)) ↔ i * (m + 1) ≤ r j := by
    rw [apply_eq_of_mem (isFunction_of_isFunc hr.func) (hr.val j),
      hasInjectionIn_iff_size (prod_mem (hn i) (hn (m+1))) (hn (r j))
        (size_ne_top_of_le (size_zfNat _).le), size_prod, size_zfNat, size_zfNat, size_zfNat]
    norm_cast
  exact and_congr (he k) ((not_congr (he (k+1))).trans not_le)

/-- Every coordinate has a level. -/
theorem exists_scheduled (hr : Width V r ρ) (m j : ℕ) :
    ∃ k : ℕ, Scheduled V (zfNat m) ρ (zfNat k) (zfNat j) :=
  ⟨r j / (m + 1), (scheduled_iff hr _ _ _).mpr
    ⟨Nat.div_mul_le_self _ _, (Nat.div_lt_iff_lt_mul (Nat.succ_pos _)).mp (Nat.lt_succ_self _)⟩⟩

/-- Only finitely many coordinates need decisions at a given level. -/
theorem scheduled_finite (hr : Width V r ρ) (hg : Grows r) (m k : ℕ) :
    {j : ℕ | Scheduled V (zfNat m) ρ (zfNat k) (zfNat j)}.Finite := by
  obtain ⟨b, hb⟩ := hg ((k + 1) * (m + 1))
  refine (Finset.range b).finite_toSet.subset fun j hj ↦ Finset.mem_range.mpr ?_
  exact lt_of_not_ge fun h ↦ ((scheduled_iff hr m k j).mp hj).2.not_ge (hb _ h)

/-- The cover for a scheduled coordinate fits the original width. -/
theorem scheduled_bound (hr : Width V r ρ) (hc : ∀ n, 2 ^ r n ≤ c n)
    {k j : ℕ} (h : Scheduled V (zfNat m) ρ (zfNat k) (zfNat j)) : (2 ^ k) ^ m ≤ c j := by
  have hle := ((scheduled_iff hr m k j).mp h).1
  rw [← pow_mul]
  exact le_trans (Nat.pow_le_pow_right (by decide) (le_trans
    (Nat.mul_le_mul_left k (Nat.le_succ m)) hle)) (hc j)

/-- The internal condition on the code for a growing positive width. -/
def Growing (γ : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc ZFSet.omega ZFSet.omega γ ∧
    (∀ j ∈ ZFSet.omega.{u}, ∅ ∈ apply γ j) ∧
    ∀ k ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, b ⊆ j → k ⊆ apply γ j

/-- The width condition is definable. -/
theorem definable_growing : Definable1 V Growing := by
  unfold Growing
  zfdef [def_app, app_mem]

omit [TransitiveModel V] in
/-- The code of a positive growing width satisfies the internal test. -/
theorem growing (hc : Width V c γ) (hg : Grows c) (h₁ : ∀ n, 1 ≤ c n) : Growing γ := by
  refine ⟨hc.func, fun j hj ↦ ?_, fun k hk ↦ ?_⟩
  · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    rw [apply_eq_of_mem (isFunction_of_isFunc hc.func) (hc.val j)]
    exact zfNat_mem_iff.mpr (show 0 < c j from h₁ j)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨b, hb⟩ := hg k
  refine ⟨_, zfNat_mem_omega b, fun j hj hbj ↦ ?_⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  rw [apply_eq_of_mem (isFunction_of_isFunc hc.func) (hc.val j)]
  exact zfNat_subset_iff.mpr (hb j (zfNat_subset_iff.mp hbj))

omit [TransitiveModel V] in
/-- The internal test yields an ordinary positive growing width. -/
theorem Growing.width (h : Growing γ) (hγ : γ ∈ V) :
    ∃ c, Width V c γ ∧ Grows c ∧ ∀ n, 1 ≤ c n := by
  choose c hc using fun n ↦ mem_omega_iff.mp (apply_mem_codomain h.1 (zfNat_mem_omega n))
  refine ⟨c, ⟨hγ, h.1, fun n ↦ hc n ▸ graph h.1 (zfNat_mem_omega n)⟩, fun k ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨b, hb, h'⟩ := h.2.2 _ (zfNat_mem_omega k)
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
    exact ⟨b, fun n hbn ↦ zfNat_subset_iff.mp
      (hc n ▸ h' _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr hbn))⟩
  exact zfNat_mem_iff.mp (show zfNat 0 ∈ zfNat.{u} (c n) from
    hc n ▸ h.2.1 _ (zfNat_mem_omega n))

end TopologyByExample.Forcing.CaptureVertices
