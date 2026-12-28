/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# The almost P property of the lexicographic cubes

Countably many restrictions on initial segments leave two free
coordinates in the lexicographic binary cube. A three-point chain
therefore survives in each nonempty Gδ, with its endpoints still
distinct under the jump quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

namespace LexicographicCubeKappa

private theorem bounded_indices (i : ℕ → KappaIdx) : ∃ a, ∀ n, i n < a := by
  by_contra! h
  let trim : Space → ℕ → evConst := fun x n ↦
    ⟨⟨fun j ↦ if j ≤ i n then x.val j else false⟩,
      Order.succ (i n), false, fun j hj ↦ ite_eq_right ((Order.lt_succ _).trans_le hj).not_ge⟩
  have hi : Function.Injective trim := by
    intro x y he
    apply Space.ext
    funext j
    obtain ⟨n, hn⟩ := h j
    have he' := congrFun (congrArg Space.val (congrArg Subtype.val (congrFun he n))) j
    simpa only [trim, ite_eq_left hn] using he'
  apply not_cardinalityAtMostContinuum
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_arrow, mk_nat, lift_id, lift_id]
  exact (power_le_power_right card_evConst_le_continuum).trans_eq continuum_power_aleph0

private theorem bound_nhds {x : Space} {U : Set Space} (hu : U ∈ 𝓝 x) :
    ∃ i : KappaIdx, ∀ a b : Space, (∀ j ≤ i, a.val j = x.val j) →
      (∀ j ≤ i, b.val j = x.val j) → Icc a b ⊆ U := by
  have low (l : Space) (hl : l < x) :
      ∃ i, ∀ a : Space, (∀ j ≤ i, a.val j = x.val j) → l < a := by
    obtain ⟨i, he, hf, ht⟩ := hl
    exact ⟨i, fun a ha ↦ ⟨i, fun j hj ↦ (he j hj).trans (ha j hj.le).symm,
      hf, (ha i le_rfl).trans ht⟩⟩
  have high (r : Space) (hr : x < r) :
      ∃ i, ∀ a : Space, (∀ j ≤ i, a.val j = x.val j) → a < r := by
    obtain ⟨i, he, hf, ht⟩ := hr
    exact ⟨i, fun a ha ↦ ⟨i, fun j hj ↦ (ha j hj.le).trans (he j hj),
      (ha i le_rfl).trans hf, ht⟩⟩
  rcases CompactHausdorff.orderTopology_nhds_cases hu with
    hall | ⟨l, hl, hs⟩ | ⟨r, hr, hs⟩ | ⟨l, r, hl, hr, hs⟩
  · exact ⟨⊥, fun _ _ _ _ y _ ↦ hall y⟩
  · obtain ⟨i, hi⟩ := low l hl
    exact ⟨i, fun a _ ha _ _ hy ↦ hs ((hi a ha).trans_le hy.1)⟩
  · obtain ⟨i, hi⟩ := high r hr
    exact ⟨i, fun _ b _ hb _ hy ↦ hs (hy.2.trans_lt (hi b hb))⟩
  obtain ⟨i, hi⟩ := low l hl
  obtain ⟨k, hk⟩ := high r hr
  exact ⟨max i k, fun a b ha hb _ hy ↦ hs
    ⟨(hi a fun j hj ↦ ha j (hj.trans (le_max_left _ _))).trans_le hy.1,
      hy.2.trans_lt (hk b fun j hj ↦ hb j (hj.trans (le_max_right _ _)))⟩⟩

/-- Each nonempty Gδ contains a closed interval with nonempty interior. -/
theorem gdelta_interval {A : Set Space} (hg : IsGδ A) (hn : A.Nonempty) :
    ∃ a b c, a < b ∧ b < c ∧ Icc a c ⊆ A := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨U, ho, rfl⟩ := hg.eq_iInter_nat
  choose i hi using fun n ↦ bound_nhds ((ho n).mem_nhds (mem_iInter.mp hx n))
  obtain ⟨k, hk⟩ := bounded_indices i
  obtain ⟨l, hl⟩ := exists_gt k
  let a : Space := ⟨fun j ↦ if j < k then x.val j else false⟩
  let b : Space := ⟨fun j ↦ if j = l then true else a.val j⟩
  let c : Space := ⟨fun j ↦ if j = k then true else a.val j⟩
  refine ⟨a, b, c, ⟨l, fun j hj ↦ by simp [b, hj.ne], by simp [a, hl.not_gt], by simp [b]⟩,
    ⟨k, fun j hj ↦ by simp [b, c, hj.ne, (hj.trans hl).ne], by simp [b, a, hl.ne],
      by simp [c]⟩, ?_⟩
  intro y hy
  refine mem_iInter.mpr fun n ↦ hi n a c ?_ ?_ hy
  · exact fun j hj ↦ ite_eq_left (hj.trans_lt (hk n))
  intro j hj
  have h := hj.trans_lt (hk n)
  simp [c, a, h.ne, h]

/-- The lexicographic binary cube is an almost P-space. -/
theorem almostP : AlmostPSpace Space := by
  intro A hg hn
  obtain ⟨a, b, c, hab, hbc, hs⟩ := gdelta_interval hg hn
  exact ⟨b, interior_maximal (Ioo_subset_Icc_self.trans hs) isOpen_Ioo ⟨hab, hbc⟩⟩

/-- In particular no singleton is open. -/
theorem no_isolated : ¬HasIsolatedPoint Space := by
  rintro ⟨x, ho⟩
  obtain ⟨a, b, c, hab, hbc, hs⟩ := gdelta_interval ho.isGδ (singleton_nonempty _)
  have h := hab.trans hbc
  exact h.ne ((mem_singleton_iff.mp (hs (left_mem_Icc.mpr h.le))).trans
    (mem_singleton_iff.mp (hs (right_mem_Icc.mpr h.le))).symm)

end LexicographicCubeKappa

namespace ConnectedLexicographicCubeKappa

/-- Identifying jumps preserves the nonempty open interval in each nonempty Gδ. -/
theorem almostP : AlmostPSpace Space := by
  rintro A hg ⟨p, hp⟩
  obtain ⟨x, rfl⟩ := Quotient.exists_rep p
  obtain ⟨a, b, c, hab, hbc, hs⟩ :=
    LexicographicCubeKappa.gdelta_interval (hg.preimage continuous_proj) ⟨x, hp⟩
  have hac := hab.trans hbc
  have hpac : proj a < proj c := by
    apply lt_of_le_of_ne (monotone_proj hac.le)
    intro he
    have hr : jumpRel a c := Quotient.exact he
    rcases hr with h | ⟨_, h⟩ | ⟨h, _⟩
    · exact hac.ne h
    · exact (show (Ioo a c).Nonempty from ⟨b, hab, hbc⟩).ne_empty h
    exact hac.not_gt h
  apply (nonempty_Ioo.mpr hpac).mono
  refine interior_maximal ?_ isOpen_Ioo
  intro y hy
  obtain ⟨z, rfl⟩ := Quotient.exists_rep y
  exact hs ⟨(lt_of_not_ge fun h ↦ hy.1.not_ge (monotone_proj h)).le,
    (lt_of_not_ge fun h ↦ hy.2.not_ge (monotone_proj h)).le⟩

end ConnectedLexicographicCubeKappa

end TopologyByExample
