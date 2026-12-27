/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.TowerSpace

/-!
# A countable decomposition into linked families of cylinders

Each nonempty open set admits a finite cylinder described by a countable amount of data
with only countably many possibilities. Matching descriptions guarantee that the union of
the positive supports is still allowed and avoids both negative sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.TodorcevicPairs.Tower

structure Cylinder where
  pos : Set Index
  neg : Set Index
  small : (pos ∪ neg).Finite
  disj : Disjoint pos neg
  good : Allowed pos

namespace Cylinder

def Matches (c : Cylinder) (x : Space) : Prop :=
  c.pos ⊆ support x.val ∧ Disjoint c.neg (support x.val)

theorem basis {U : Set Space} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ c : Cylinder, ∀ x, c.Matches x → x ∈ U := by
  obtain ⟨x, hx⟩ := hu
  obtain ⟨F, hF⟩ := finite_tests IsInducing.subtypeVal (ho.mem_nhds hx)
  let A := (↑F : Set Index) ∩ support x.val
  let B := (↑F : Set Index) \ support x.val
  have hf : (A ∪ B).Finite := (F.finite_toSet.inter_of_left _).union (F.finite_toSet.sdiff)
  have hd : Disjoint A B := disjoint_left.mpr fun _ ha hb ↦ hb.2 ha.2
  refine ⟨⟨A, B, hf, hd, Allowed.mono x.property inter_subset_right⟩, fun y hy ↦
    hF y fun i hi ↦ ?_⟩
  by_cases h : x.val i = true
  · exact (show y.val i = true from hy.1 ⟨hi, h⟩).trans h.symm
  · have hn : y.val i ≠ true := disjoint_left.mp hy.2 (show i ∈ B from ⟨hi, h⟩)
    exact (Bool.eq_false_iff.mpr hn).trans (Bool.eq_false_iff.mpr h).symm

abbrev Mark := Σ L : ℕ, ℕ × Set (Fin L → Bool) × Set (Fin L → Bool)

structure Fits (c : Cylinder) (L m : ℕ) (P Q : Set (Fin L → Bool)) : Prop where
  bound : 2 * c.pos.ncard ≤ m
  high : m < L
  witness : ∀ i ∈ c.pos, m ∈ tower i
  left : traces L c.pos = P
  right : traces L c.neg = Q
  disj : Disjoint P Q

theorem describe (c : Cylinder) :
    ∃ p : Mark, Fits c p.1 p.2.1 p.2.2.1 p.2.2.2 := by
  obtain ⟨m, hm, hl⟩ := c.good.infinite_common.exists_gt (2 * c.pos.ncard)
  obtain ⟨L, hL, hs⟩ := separate c.small m
  refine ⟨⟨L, m, traces L c.pos, traces L c.neg⟩, hl.le, hL,
    mem_iInter₂.mp hm, rfl, rfl, disjoint_left.mpr ?_⟩
  rintro _ ⟨i, hi, rfl⟩ ⟨j, hj, he⟩
  have hij : j = i := hs (Or.inr hj) (Or.inl hi) he
  exact disjoint_left.mp c.disj hi (hij ▸ hj)

variable {c d : Cylinder} {L m : ℕ} {P Q : Set (Fin L → Bool)}

theorem join (hc : Fits c L m P Q) (hd : Fits d L m P Q) : Allowed (c.pos ∪ d.pos) := by
  have hp (i : Index) (hi : i ∈ c.pos ∪ d.pos) : ∃ j ∈ c.pos, stamp L j = stamp L i := by
    change stamp L i ∈ traces L c.pos
    rcases hi with hi | hi
    · exact mem_image_of_mem _ hi
    · rw [hc.left, ← hd.left]
      exact mem_image_of_mem _ hi
  intro k n hn
  rcases lt_or_ge k L with hk | hk
  · have hle : traces k (c.pos ∪ d.pos) ⊆ traces k c.pos := by
      rintro _ ⟨i, hi, rfl⟩
      obtain ⟨j, hj, he⟩ := hp i hi
      exact ⟨j, hj, stamp_shorter he hk.le⟩
    obtain ⟨a, ha, h⟩ := c.good k n (hn.trans (ncard_le_ncard hle))
    refine ⟨a, ha, fun i hi ↦ ?_⟩
    obtain ⟨j, hj, he⟩ := hp i hi
    exact (stamp_mem he (ha.2.trans_lt hk)).mp (h j hj)
  · have hf : (c.pos ∪ d.pos).Finite :=
      (c.small.subset subset_union_left).union (d.small.subset subset_union_left)
    have hle : n + 2 ≤ c.pos.ncard + d.pos.ncard :=
      hn.trans ((ncard_image_le hf).trans (ncard_union_le _ _))
    have hl₁ := hc.bound
    have hl₂ := hd.bound
    refine ⟨m, ⟨by omega, hc.high.le.trans hk⟩, fun i hi ↦ ?_⟩
    exact hi.elim (hc.witness i) (hd.witness i)

theorem avoids (hc : Fits c L m P Q) (hd : Fits d L m P Q) :
    Disjoint c.neg d.pos := by
  apply disjoint_left.mpr
  intro i hi hj
  have hp : stamp L i ∈ P := hd.left ▸ mem_image_of_mem _ hj
  have hq : stamp L i ∈ Q := hc.right ▸ mem_image_of_mem _ hi
  exact disjoint_left.mp hc.disj hp hq

theorem compatible (hc : Fits c L m P Q) (hd : Fits d L m P Q) :
    ∃ x, c.Matches x ∧ d.Matches x := by
  refine ⟨point _ (join hc hd), ?_⟩
  unfold Matches
  rw [support_point]
  exact ⟨⟨subset_union_left, disjoint_union_right.mpr ⟨c.disj.symm, avoids hc hd⟩⟩,
    ⟨subset_union_right, disjoint_union_right.mpr ⟨avoids hd hc, d.disj.symm⟩⟩⟩

end Cylinder

/-- Nonempty open sets with the same finite description meet, giving the countable chain
condition on the compactum. -/
public theorem ccc : ∀ S : Set (Set Space), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  classical
  intro S ho hd
  choose c hc using fun U : S ↦ Cylinder.basis (ho U U.property).1 (ho U U.property).2
  choose p hp using fun U : S ↦ Cylinder.describe (c U)
  have hi : Function.Injective p := by
    intro U V h
    have hU := hp U
    rw [h] at hU
    obtain ⟨x, hu, hv⟩ := Cylinder.compatible hU (hp V)
    exact Subtype.ext (hd.elim U.property V.property
      (not_disjoint_iff.mpr ⟨x, hc U x hu, hc V x hv⟩))
  exact countable_coe_iff.mp hi.countable

end TopologyByExample.TodorcevicPairs.Tower
