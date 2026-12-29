/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Fibres.Capacity

/-!
# Passing free rank and cardinal estimates to a summand

If neither part has enough independent elements, take small sets meeting
positive multiples on each side and lift them to the extension. For the
cardinality estimates we count fibres of the quotient map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

open Widths MixedGroups

variable {G D R : Type} [AddCommGroup G] [AddCommGroup D] [AddCommGroup R]
    {κ : Cardinal.{0}}

theorem size_of_map (f : G →+ R) : #G = #f.range * #f.ker := by
  rw [mk_congr (AddSubgroup.addGroupEquivQuotientProdAddSubgroup (s := f.ker)), mk_prod,
    lift_id, lift_id, mk_congr (QuotientAddGroup.quotientKerEquivRange f).toEquiv]

theorem supply_split (hκ : ℵ₀ < κ) (h : Supply G κ 0)
    (δ : D →+ G) (φ : G →+ R) (hs : Surjective φ) (hk : ∀ g, φ g = 0 ↔ g ∈ δ.range) :
    Supply D κ 0 ∨ Supply R κ 0 := by
  by_contra! hn
  obtain ⟨X, hx, hX⟩ := small_meeting hn.1
  obtain ⟨Y, hy, hY⟩ := small_meeting hn.2
  choose σ hσ using hs
  let H := AddSubgroup.closure ((δ '' X) ∪ (σ '' Y))
  have hH : #H < κ := (mk_closure _).trans_lt (max_lt
    ((mk_union_le _ _).trans_lt (Cardinal.add_lt_of_lt hκ.le
      (mk_image_le.trans_lt hX) (mk_image_le.trans_lt hY))) hκ)
  obtain ⟨x, -, -, he⟩ := h H hH
  obtain ⟨n, hn, hx'⟩ := hy (φ x)
  have hδ : n • x - σ (n • φ x) ∈ δ.range :=
    (hk _).mp (by rw [map_sub, map_nsmul, hσ, sub_self])
  obtain ⟨y, heq⟩ := hδ
  obtain ⟨m, hm, hy'⟩ := hx y
  have hmem : δ (m • y) + m • σ (n • φ x) ∈ H :=
    H.add_mem (AddSubgroup.subset_closure (.inl ⟨_, hy', rfl⟩))
      (H.nsmul_mem (AddSubgroup.subset_closure (.inr ⟨_, hx', rfl⟩)) _)
  rw [map_nsmul, heq, smul_sub, sub_add_cancel, ← mul_smul] at hmem
  have hne := he ((m * n : ℕ) : ℤ) (by rwa [natCast_zsmul])
  exact (Nat.mul_pos hm hn).ne' (by simpa using hne)

theorem image_supply (h : Supply G κ 0) {n : ℕ} (hn : 0 < n) {H : AddSubgroup G}
    (he : (times G n).range ≤ H) : Supply H κ 0 := by
  intro T hT
  obtain ⟨x, -, -, hx⟩ := h (T.map H.subtype) (lt_of_le_of_lt mk_image_le hT)
  let y : H := ⟨n • x, he ⟨x, rfl⟩⟩
  have hall (q : ℤ) (hq : q • y ∈ T) : (↑(0 : ℕ) : ℤ) ∣ q := by
    have hm : (q * n) • x ∈ T.map H.subtype :=
      ⟨_, hq, by rw [mul_smul, natCast_zsmul]; rfl⟩
    simpa [hn.ne'] using hx _ hm
  refine ⟨y, fun hy ↦ ?_, zero_smul _ _, hall⟩
  simpa using hall 1 (by simpa using hy)

end TopologyByExample.OpenProblems.Resolved.Fibres
