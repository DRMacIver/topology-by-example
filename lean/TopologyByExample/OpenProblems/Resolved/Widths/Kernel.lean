/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Widths.Power

/-!
# Sizes of torsion subgroups of bounded groups

If multiplication by k has an infinite kernel, then each subgroup killed
by a power of k has cardinality at most that of this kernel. In a bounded
group an appropriate power of k repeats. Its difference from an earlier
power exhibits a homomorphic image containing the kernel and killed by a
power of k.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Widths

variable {G : Type} [AddCommGroup G]

/-- Multiplication by a natural number as an additive map. -/
def times (G : Type) [AddCommGroup G] (n : ℕ) : G →+ G where
  toFun x := n • x
  map_zero' := smul_zero _
  map_add' := smul_add n

theorem killed_bound (k : ℕ) (hi : Infinite (times G k).ker)
    (a : ℕ) (H : AddSubgroup G) (h : ∀ x ∈ H, k ^ a • x = 0) :
    #H ≤ #(times G k).ker := by
  have hκ := aleph0_le_mk (times G k).ker
  induction a generalizing H with
  | zero =>
    have : Subsingleton H := ⟨fun x y ↦ Subtype.ext (by
      have hx : x.val = 0 := by simpa using h _ x.property
      have hy : y.val = 0 := by simpa using h _ y.property
      exact hx.trans hy.symm)⟩
    exact mk_le_aleph0.trans hκ
  | succ a ih =>
    let f := (times G k).comp H.subtype
    have he : #f.ker ≤ #(times G k).ker :=
      mk_le_of_injective (f := fun x : f.ker ↦ (⟨x.val.val, x.property⟩ : (times G k).ker))
        fun _ _ h ↦ Subtype.ext (Subtype.ext (congrArg (fun x : (times G k).ker ↦ x.val) h))
    have hf : #f.range ≤ #(times G k).ker := by
      apply ih
      rintro y ⟨x, rfl⟩
      change k ^ a • k • x.val = 0
      rw [← mul_smul, ← pow_succ]
      exact h _ x.property
    rw [mk_congr (AddSubgroup.addGroupEquivQuotientProdAddSubgroup (s := f.ker)),
      mk_prod, lift_id, lift_id, mk_congr (QuotientAddGroup.quotientKerEquivRange f).toEquiv]
    exact mul_le_of_le hκ hf he

theorem repeat_power {N : ℕ} (hn : 0 < N) (h : ∀ x : G, N • x = 0) (k : ℕ) :
    ∃ a b : ℕ, 0 < b ∧ ∀ x : G, k ^ a • x = k ^ a • k ^ b • x := by
  let f (n : ℕ) : Fin N := ⟨k ^ n % N, Nat.mod_lt _ hn⟩
  obtain ⟨i, j, hij, hne⟩ := Function.not_injective_iff.mp (not_injective_infinite_finite f)
  obtain ⟨a, b, hab, he⟩ : ∃ a b, a < b ∧ f a = f b :=
    (lt_or_gt_of_ne hne).elim (fun h ↦ ⟨i, j, h, hij⟩) (fun h ↦ ⟨j, i, h, hij.symm⟩)
  refine ⟨a, b - a, Nat.sub_pos_of_lt hab, fun x ↦ ?_⟩
  rw [← mul_smul, ← pow_add, Nat.add_sub_of_le hab.le, nsmul_eq_mod_nsmul (k ^ a) (h x),
    nsmul_eq_mod_nsmul (k ^ b) (h x), show k ^ a % N = k ^ b % N from congrArg Fin.val he]

variable [TopologicalSpace G] [IsTopologicalAddGroup G]

theorem continuous_times (k : ℕ) : Continuous (times G k) := continuous_id.const_smul k

omit [IsTopologicalAddGroup G] in
theorem pseudo_range [PseudocompactSpace G] {f : G →+ G} (hf : Continuous f) :
    PseudocompactSpace f.range :=
  PseudocompactSpace.of_surjective (hf.subtype_mk fun x ↦
    (show f x ∈ f.range from ⟨x, rfl⟩)) f.rangeRestrict_surjective

variable [T2Space G] [PseudocompactSpace G]

theorem kernel_power (hg : Cardinals.GCH.{0}) {N : ℕ} (hn : 0 < N)
    (h : ∀ x : G, N • x = 0) (k : ℕ) (hi : Infinite (times G k).ker) :
    #(times G k).ker ^ ℵ₀ ≤ #(times G k).ker := by
  obtain ⟨a, b, hb, he⟩ := repeat_power hn h k
  let f := AddMonoidHom.id G - times G (k ^ b)
  have hs : (times G k).ker ≤ f.range := by
    intro x hx
    have hx' : k • x = 0 := hx
    refine ⟨x, ?_⟩
    change x - k ^ b • x = x
    obtain ⟨b, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hb.ne'
    rw [pow_succ, mul_smul, hx', smul_zero, sub_zero]
  have hm : #f.range ≤ #(times G k).ker := by
    apply killed_bound k hi a
    rintro y ⟨x, rfl⟩
    change k ^ a • (x - k ^ b • x) = 0
    rw [smul_sub, ← he, sub_self]
  have hl : #(times G k).ker ≤ #f.range := mk_le_mk_of_subset hs
  have : Infinite f.range := aleph0_le_mk_iff.mp ((aleph0_le_mk _).trans hl)
  have : PseudocompactSpace f.range := pseudo_range (continuous_id.sub (continuous_times _))
  exact (power_le_power_right hl).trans ((power_le (G := f.range) hg).trans hm)

end TopologyByExample.OpenProblems.Resolved.Widths
