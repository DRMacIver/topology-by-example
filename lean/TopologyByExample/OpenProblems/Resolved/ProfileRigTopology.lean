/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileRigGroup
import Mathlib.Tactic

/-!
# A topology with an open product of discrete groups

The neighbourhoods at the identity impose zero central coordinate and
diagonal translations everywhere. Initial rows must be trivial, and all
remaining actions belong to the pointwise kernels.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Rigidity

@[expose] public noncomputable section


namespace Family
namespace J

variable {F : Family}


/-- A decreasing basis of subgroups. -/
def B (F : Family) (n : ℕ) : Subgroup F.J where
  carrier := {g | g.c = 0 ∧ (∀ i, (g.v.val i).1 = (g.v.val i).2) ∧
    (∀ i, g.d.val i ∈ F.K i) ∧ ∀ i < n, g.v.val i = 0 ∧ g.d.val i = 1}
  one_mem' := ⟨rfl, fun _ ↦ rfl, fun i ↦ (F.K i).one_mem, fun _ _ ↦ ⟨rfl, rfl⟩⟩
  mul_mem' := by
    rintro g h ⟨hc, hv, hd, hi⟩ ⟨hc', hv', hd', hi'⟩
    simp only [mem_ofPred_eq, mul_c, mul_v, mul_d, actRow_fix hd, hc, hc',
      pair_diag hv hv', zero_add,
      AddSubgroup.coe_add, Pi.add_apply, Prod.fst_add, Prod.snd_add, Subgroup.coe_mul, Pi.mul_apply]
    exact ⟨True.intro, fun i ↦ congrArg₂ (· + ·) (hv i) (hv' i),
      fun i ↦ (F.K i).mul_mem (hd i) (hd' i),
      fun i h ↦ by rw [(hi i h).1, (hi' i h).1, (hi i h).2, (hi' i h).2]; simp⟩
  inv_mem' := by
    rintro g ⟨hc, hv, hd, hi⟩
    have ha (i) : (g.d⁻¹).val i ∈ F.K i := (F.K i).inv_mem (hd i)
    simp only [mem_ofPred_eq, inv_c, inv_v, inv_d, actRow_fix ha, hc, pair_diag hv hv,
      neg_zero, zero_add]
    exact ⟨True.intro, fun i ↦ congrArg Neg.neg (hv i), ha,
      fun i h ↦ by simp [(hi i h).1, (hi i h).2]⟩

theorem down {m n : ℕ} (h : m ≤ n) : B F n ≤ B F m := fun _ hg ↦
  ⟨hg.1, hg.2.1, hg.2.2.1, fun i hi ↦ hg.2.2.2 i (hi.trans_le h)⟩

theorem conjugate (g : F.J) (n : ℕ) :
    ∃ m, ∀ b ∈ B F m, g * b * g⁻¹ ∈ B F n := by
  obtain ⟨k, hk⟩ := tail g
  refine ⟨max k n, fun b hb ↦ ?_⟩
  have hl (i) (hi : i < k) := (hb.2.2.2 i (hi.trans_le (le_max_left _ _))).1
  have ht : actRow g.d b.v = b.v := by
    apply Subtype.ext
    funext i
    rw [actRow_val]
    rcases lt_or_ge i k with h | h
    · simp [hl i h]
    exact move_eq (hk i h).2 _
  have hp : pair g.v b.v = 0 := pair_vanish fun i ↦ by
    rcases lt_or_ge i k with h | h
    · rw [hl i h, form_zero]
    exact form_diag (hk i h).1 (hb.2.1 i)
  have hq : pair b.v g.v = 0 := pair_vanish fun i ↦ by
    rcases lt_or_ge i k with h | h
    · rw [hl i h, zero_form]
    exact form_diag (hb.2.1 i) (hk i h).1
  let d := g.d * b.d * g.d⁻¹
  have hd (i) : d.val i ∈ F.K i := Subgroup.Normal.conj_mem
    (b.d.val i) (hb.2.2.1 i) (g.d.val i)
  have he : g * b * g⁻¹ = (⟨0, b.v, d⟩ : F.J) := by
    rw [mul_inv_eq_iff_eq_mul]
    apply J.ext
    · simp only [mul_c, hb.1, ht, hp, actRow_fix hd, hq, add_zero, zero_add]
    · rw [mul_v, mul_v, ht, show (⟨0, b.v, d⟩ : F.J).d = d from rfl, actRow_fix hd]
      exact add_comm _ _
    · exact (inv_mul_cancel_right (g.d * b.d) g.d).symm
  rw [he]
  refine ⟨rfl, hb.2.1, hd, fun i h ↦ ?_⟩
  obtain ⟨hu, hv⟩ := hb.2.2.2 i (h.trans_le (le_max_right _ _))
  exact ⟨hu, show d.val i = 1 by simp [d, hv]⟩

/-- The group basis. -/
@[instance_reducible] def base (F : Family) : GroupFilterBasis F.J where
  sets := {U | ∃ n, U = (B F n : Set F.J)}
  nonempty := ⟨_, 0, rfl⟩
  inter_sets := by
    rintro _ _ ⟨m, rfl⟩ ⟨n, rfl⟩
    exact ⟨_, ⟨max m n, rfl⟩, subset_inter (down (le_max_left _ _)) (down (le_max_right _ _))⟩
  one' := by rintro _ ⟨n, rfl⟩; exact (B F n).one_mem
  mul' := by
    rintro _ ⟨n, rfl⟩
    exact ⟨_, ⟨n, rfl⟩, Set.mul_subset_iff.mpr (fun _ h _ h' ↦ (B F n).mul_mem h h')⟩
  inv' := by
    rintro _ ⟨n, rfl⟩
    exact ⟨_, ⟨n, rfl⟩, fun _ h ↦ (B F n).inv_mem h⟩
  conj' := by
    rintro g _ ⟨n, rfl⟩
    obtain ⟨m, hm⟩ := conjugate g n
    exact ⟨_, ⟨m, rfl⟩, hm⟩

instance : TopologicalSpace F.J := (base F).topology

instance : IsTopologicalGroup F.J := (base F).isTopologicalGroup

/-- Basis criterion for neighbourhoods. -/
theorem basic {U : Set F.J} : U ∈ 𝓝 1 ↔ ∃ n, (B F n : Set F.J) ⊆ U := by
  rw [(base F).nhds_one_hasBasis.mem_iff]
  constructor
  · rintro ⟨_, ⟨n, rfl⟩, h⟩
    exact ⟨n, h⟩
  rintro ⟨n, h⟩
  exact ⟨_, ⟨n, rfl⟩, h⟩

theorem basic_mem (n : ℕ) : (B F n : Set F.J) ∈ 𝓝 1 := basic.mpr ⟨n, subset_rfl⟩

instance : T2Space F.J := by
  refine IsTopologicalGroup.t2Space_of_one_sep fun g hg ↦ ?_
  by_contra! h
  exact hg (J.ext (h _ (basic_mem 0)).1
    (Subtype.ext (funext fun i ↦ ((h _ (basic_mem (i+1))).2.2.2 i (Nat.lt_succ_self _)).1))
    (Subtype.ext (funext fun i ↦ ((h _ (basic_mem (i+1))).2.2.2 i (Nat.lt_succ_self _)).2)))

/-- The action on individual rows has open stabilizers. -/
theorem open_stab (x : Places F) : {g : F.J | g • x = x} ∈ 𝓝 1 := by
  obtain ⟨i, u⟩ := x
  refine basic.mpr ⟨i + 1, fun g hg ↦ congrArg (Sigma.mk i) ?_⟩
  obtain ⟨hv, hd⟩ := hg.2.2.2 i (Nat.lt_succ_self _)
  change applyRow g i u = u
  rw [applyRow, hv, hd, move_one, zero_add]

end J

end Family

end

end TopologyByExample.OpenProblems.Resolved.Rigidity
