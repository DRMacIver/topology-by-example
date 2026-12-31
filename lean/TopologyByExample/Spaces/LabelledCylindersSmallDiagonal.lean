/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LabelledCylinders
public import TopologyByExample.Theorems.SmallDiagonalTests
import Mathlib.Order.Zorn

/-!
# A small diagonal without a Gδ diagonal

First thin an uncountable family of off-diagonal pairs so each point has a
basic neighbourhood whose square contains only countably many pairs. Then
use point-countability of the base to thin once more.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace PiNat

namespace TopologyByExample.LabelledCylinders

/-- Thin a family of pairs using a point-countable cover of the diagonal by squares. -/
theorem thin_square {X : Type*} [TopologicalSpace X] [T1Space X] {S : Set (X × X)}
    (hu : ¬ S.Countable) (hd : ∀ p ∈ S, p.1 ≠ p.2)
    {B : Set (Set X)} (ho : ∀ U ∈ B, IsOpen U) (hb : ∀ x, ∃ U ∈ B, x ∈ U)
    (hc : ∀ x, {U ∈ B | x ∈ U}.Countable) (hs : ∀ U ∈ B, (S ∩ U ×ˢ U).Countable) :
    ∃ T ⊆ S, ¬ T.Countable ∧ ∀ p ∈ closure T, p.1 ≠ p.2 := by
  let R (p q : X × X) := ∀ U ∈ B, p ∈ U ×ˢ U → q ∉ U ×ˢ U
  let : Std.Symm R := ⟨fun _ _ h U hu hq hp ↦ h U hu hp hq⟩
  let A := {T : Set (X × X) | T ⊆ S ∧ T.Pairwise R}
  obtain ⟨T, ⟨ht, hr⟩, hm⟩ := zorn_subset A (by
    intro C hC hchain
    refine ⟨⋃₀ C, ⟨sUnion_subset fun t h ↦ (hC h).1, ?_⟩, fun t h ↦ subset_sUnion_of_mem h⟩
    exact (pairwise_sUnion hchain.directedOn).mpr fun t h ↦ (hC h).2)
  refine ⟨T, ht, ?_, ?_⟩
  · intro hcnt
    let D (p : X × X) := ⋃ U ∈ {U ∈ B | p.1 ∈ U}, S ∩ U ×ˢ U
    have hdc (p : X × X) : (D p).Countable := (hc _).biUnion fun U h ↦ hs U h.1
    apply hu
    apply (hcnt.union (hcnt.biUnion fun p _ ↦ hdc p)).mono
    intro p hp
    by_contra h
    have hp' : insert p T ∈ A := by
      refine ⟨insert_subset hp ht, pairwise_insert_of_symm.mpr ⟨hr, ?_⟩⟩
      intro q hq _ U hv hpu hqu
      exact h (Or.inr (mem_iUnion₂.mpr ⟨q, hq, mem_iUnion₂.mpr
        ⟨U, ⟨hv, hqu.1⟩, hp, hpu⟩⟩))
    exact h (Or.inl (hm hp' (subset_insert _ _) (mem_insert _ _)))
  · intro p hp he
    obtain ⟨U, hv, hx⟩ := hb p.1
    have hs : (T ∩ U ×ˢ U).Subsingleton := by
      intro a ha b hb
      by_contra hne
      exact hr ha.1 hb.1 hne U hv ha.2 hb.2
    have hh : p ∈ closure (T ∩ U ×ˢ U) := by
      rw [inter_comm]
      exact ((ho _ hv).prod (ho _ hv)).inter_closure ⟨⟨hx, he ▸ hx⟩, hp⟩
    exact hd p (ht ((hs.finite.isClosed.closure_eq ▸ hh : p ∈ T ∩ U ×ˢ U).1)) he

variable {ι : Type} [Infinite ι]

open Space

private def bounded (p : Space ι × Space ι) (n : ℕ) : Prop :=
  p.2 ∉ basic p.1 n ∧ ∀ d : Word ι, p ∉ basic (ordinary d) n ×ˢ basic (ordinary d) n

private theorem exists_bound (p : Space ι × Space ι) (h : p.1 ≠ p.2) :
    ∃ n, bounded p n := by
  obtain ⟨m, hm⟩ := mem_nhds_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds
    (show p.1 ∈ ({p.2} : Set (Space ι))ᶜ from h))
  have hy : p.2 ∉ basic p.1 m := fun h' ↦ hm h' rfl
  obtain ⟨x, y⟩ := p
  cases x with
  | ordinary d =>
    refine ⟨m, hy, fun e he ↦ hy ?_⟩
    have heq : basic (ordinary d) m = basic (ordinary e) m :=
      congrArg enlarge (mem_cylinder_iff_eq.mp (show d ∈ cylinder e m from he.1))
    exact heq.symm ▸ he.2
  | added r =>
    refine ⟨max m (r.val.split + 1), fun hh ↦ hy (basic_anti _ (le_max_left _ _) hh),
      fun d hd ↦ ?_⟩
    obtain ⟨k, hk⟩ := r.val.avoids d
    obtain ⟨j, hj⟩ := hd.1
    obtain ⟨w, hw⟩ := r.val.tail_nonempty (max k j)
    exact disjoint_left.mp hk (r.val.tail_anti (le_max_left _ _) hw)
      (cylinder_anti _ (le_max_right _ _) (hj (r.val.tail_anti (le_max_right _ _) hw)))

/-- Apart from its centre, a tail neighbourhood is covered by the enlarged
cylinders that specify the splitting letter of each cell. -/
private theorem next_cylinder (r : family ι) {x : Space ι} (hx : x ∈ basic (added r) 0)
    (hne : x ≠ added r) : ∃ j, x ∈ basic (ordinary (r.val.word j)) (r.val.split + 1) := by
  obtain ⟨m, hm⟩ := mem_nhds_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds
    (show added r ∈ ({x} : Set (Space ι))ᶜ from Ne.symm hne))
  let B (j : ℕ) := basic (ordinary (r.val.word j)) (r.val.split + 1)
  by_contra! h
  have hc : IsClosed (⋃ j ∈ Iio m, B j) :=
    (finite_Iio m).isClosed_biUnion fun _ _ ↦ (isClopen_basic _ _).isClosed
  have hmiss : x ∉ ⋃ j ∈ Iio m, B j := by
    intro hh
    obtain ⟨j, _, hj⟩ := mem_iUnion₂.mp hh
    exact h j hj
  obtain ⟨w, hw, hw', hw''⟩ := (denseEmbedding (ι := ι)).2.exists_mem_open
    ((isOpen_basic (added r) 0).inter ((isClopen_basic (added r) m).isClosed.isOpen_compl.inter
      hc.isOpen_compl)) ⟨x, hx, fun hxm ↦ hm hxm rfl, hmiss⟩
  · obtain ⟨j, _, hj⟩ := hw
    have hjm : j < m := lt_of_not_ge fun h' ↦ hw' ⟨j, h', hj⟩
    exact hw'' (mem_iUnion₂.mpr ⟨j, hjm, cylinder_anti _ (r.val.lt_len j)
      (r.val.cell_subset j hj)⟩)

private def good (S : Set (Space ι × Space ι)) (z : Space ι) : Prop :=
  ∃ U ∈ basis ι, z ∈ U ∧ (S ∩ U ×ˢ U).Countable

private theorem good_mono {S T : Set (Space ι × Space ι)} (ht : T ⊆ S)
    {z : Space ι} (h : good S z) : good T z := by
  obtain ⟨U, hu, hz, hc⟩ := h
  exact ⟨U, hu, hz, hc.mono (inter_subset_inter ht Subset.rfl)⟩

private theorem thin_level {S : Set (Space ι × Space ι)} (hu : ¬ S.Countable)
    {n : ℕ} (hn : ∀ p ∈ S, bounded p n) (k : ℕ) :
    ∃ T ⊆ S, ¬ T.Countable ∧ ∀ r : family ι, r.val.split = k → good T (added r) := by
  let C (d : Word ι) := basic (ordinary d) (k + 1)
  let W (d : Word ι) := {p ∈ S | p.1 ∈ C d}
  by_cases hall : ∀ d, (W d).Countable
  · refine ⟨S, Subset.rfl, hu, fun r hr ↦ ⟨_, ⟨added r, n, rfl⟩,
      self_mem_basic _ _, ?_⟩⟩
    apply (countable_iUnion fun j ↦ hall (r.val.word j)).mono
    rintro p ⟨hp, hx, hy⟩
    have hne : p.1 ≠ added r := fun he ↦ (hn p hp).1 (he.symm ▸ hy)
    obtain ⟨j, hj⟩ := next_cylinder r (basic_anti _ (Nat.zero_le _) hx) hne
    rw [hr] at hj
    exact mem_iUnion.mpr ⟨j, hp, hj⟩
  obtain ⟨d, hd⟩ := not_forall.mp hall
  refine ⟨W d, fun _ h ↦ h.1, hd, fun r hr ↦ ?_⟩
  obtain ⟨j, hj⟩ := r.val.avoids d
  rw [hr] at hj
  refine ⟨_, ⟨added r, j, rfl⟩, self_mem_basic _ _, ?_⟩
  apply countable_empty.mono
  exact fun _ hp ↦ (disjoint_left.mp (enlarge_disjoint hj) hp.2.1 hp.1.2).elim

private theorem thin_levels (k : ℕ) {S : Set (Space ι × Space ι)} (hu : ¬ S.Countable)
    {n : ℕ} (hn : ∀ p ∈ S, bounded p n) :
    ∃ T ⊆ S, ¬ T.Countable ∧ ∀ r : family ι, r.val.split < k → good T (added r) := by
  induction k with
  | zero => exact ⟨S, Subset.rfl, hu, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
  | succ k ih =>
    obtain ⟨R, hr, hur, hgr⟩ := ih
    obtain ⟨T, ht, hut, hgt⟩ := thin_level hur (fun p hp ↦ hn p (hr hp)) k
    refine ⟨T, ht.trans hr, hut, fun r h ↦ ?_⟩
    exact (Nat.le_of_lt_succ h).eq_or_lt.elim (hgt r)
      fun hlt ↦ good_mono ht (hgr r hlt)
/-- The diagonal is small even though it is not Gδ. -/
theorem smallDiagonal : SmallDiagonal (Space ι) := by
  intro S hu hd
  let W (n : ℕ) := {p ∈ S | bounded p n}
  obtain ⟨n, hn⟩ : ∃ n, ¬ (W n).Countable := by
    by_contra! h
    apply hu
    refine (countable_iUnion h).mono fun p hp ↦ ?_
    obtain ⟨n, hep⟩ := exists_bound p (hd p hp)
    exact mem_iUnion.mpr ⟨n, hp, hep⟩
  obtain ⟨T, ht, htu, hgood⟩ := thin_levels n hn (n := n) (fun _ h ↦ h.2)
  have hcov (z : Space ι) : good T z := by
    have hstep (d : Word ι) (hz : z ∈ basic (ordinary d) n) : good T z := by
      refine ⟨_, ⟨ordinary d, n, rfl⟩, hz, countable_empty.mono fun p hp ↦ ?_⟩
      exact ((ht hp.1).2.2 d hp.2).elim
    cases z with
    | ordinary d => exact hstep d (self_mem_basic _ _)
    | added r =>
      rcases lt_or_ge r.val.split n with h | h
      · exact hgood r h
      apply hstep (r.val.word 0)
      refine ⟨0, ?_⟩
      rintro d ⟨j, -, hj⟩
      exact cylinder_anti _ h (Row.agrees hj)
  let B := {U ∈ basis ι | (T ∩ U ×ˢ U).Countable}
  have hc (z : Space ι) : ∃ U ∈ B, z ∈ U := by
    obtain ⟨U, hv, hz, hm⟩ := hcov z
    exact ⟨U, ⟨hv, hm⟩, hz⟩
  have he : T ⊆ S := fun _ hp ↦ (ht hp).1
  have hcnt (x : Space ι) : {U ∈ B | x ∈ U}.Countable := by
    apply (LabelledCylinders.basis_countable x).mono
    intro U h
    exact ⟨h.1.1, h.2⟩
  obtain ⟨D, hd', hp⟩ := thin_square htu (fun p hp ↦ hd p (he hp)) (B := B)
    (fun _ h ↦ isTopologicalBasis.isOpen h.1) hc
    hcnt (fun _ h ↦ h.2)
  exact ⟨D, hd'.trans he, hp⟩

end TopologyByExample.LabelledCylinders
