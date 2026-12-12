/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Trapping.Limit

/-!
# Uniform control of subgroups near a compact subgroup

We use the compact group separation property from Peter–Weyl in the form
of a closed subgroup and an open neighbourhood that contains no larger
subgroup. A finite intersection and the tube lemma give the ambient
neighbourhood needed in both steps of subgroup trapping.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Function Filter
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

namespace Trapping

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The pointwise separation property supplied by Peter–Weyl. -/
def Detectors : Prop :=
  ∀ {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    [CompactSpace H] [T2Space H] (x : H), x ≠ 1 →
      ∃ W : Set H, IsOpen W ∧ 1 ∈ W ∧ ∃ N : Subgroup H, N.Normal ∧ IsClosed (N : Set H) ∧
        x ∉ N ∧ (N : Set H) ⊆ W ∧ ∀ K : Subgroup H, (K : Set H) ⊆ W → K ≤ N

private theorem compact_separate [CompactSpace G] [T2Space G] (hd : Detectors)
    {V : Set G} (ho : IsOpen V) (hv : 1 ∈ V) :
    ∃ N : Subgroup G, IsClosed (N : Set G) ∧ (N : Set G) ⊆ V ∧
      ∃ W : Set G, IsOpen W ∧ (N : Set G) ⊆ W ∧
        ∀ K : Subgroup G, (K : Set G) ⊆ W → K ≤ N := by
  let p (S : Set G) := ∃ N : Subgroup G, IsClosed (N : Set G) ∧ (N : Set G) ⊆ Sᶜ ∧
    ∃ W : Set G, IsOpen W ∧ (N : Set G) ⊆ W ∧
      ∀ K : Subgroup G, (K : Set G) ⊆ W → K ≤ N
  suffices h : p Vᶜ by simpa only [p, compl_compl] using h
  refine ho.isClosed_compl.isCompact.induction_on (p := p) ?_ ?_ ?_ ?_
  · exact ⟨⊤, by simp, by simp, univ, isOpen_univ, subset_univ _, fun _ _ => le_top⟩
  · rintro S T hst ⟨N, hc, hn, hw⟩
    exact ⟨N, hc, hn.trans (compl_subset_compl.mpr hst), hw⟩
  · rintro S T ⟨N, hc, hn, W, hw, hN, h⟩ ⟨M, hc', hm, Z, hz, hM, h'⟩
    refine ⟨N ⊓ M, hc.inter hc', ?_, W ∩ Z, hw.inter hz, inter_subset_inter hN hM, ?_⟩
    · exact fun x hx hx' => hx'.elim (hn hx.1) (hm hx.2)
    · exact fun K hK => le_inf (h K (hK.trans inter_subset_left))
        (h' K (hK.trans inter_subset_right))
  · intro x hx
    obtain ⟨W, hw, _, N, _, hc, hN, hn, h⟩ := hd x (fun e => hx (e.symm ▸ hv))
    exact ⟨(N : Set G)ᶜ, mem_nhdsWithin_of_mem_nhds (hc.isOpen_compl.mem_nhds hN),
      N, hc, by simp, W, hw, hn, h⟩

private theorem compact_mul {N : Subgroup G} (hc : IsCompact (N : Set G))
    {U : Set G} (ho : IsOpen U) (hn : (N : Set G) ⊆ U) :
    ∃ W : Set G, IsOpen W ∧ (N : Set G) ⊆ W ∧ W ^ 2 ⊆ U := by
  have h : (N : Set G) ×ˢ (N : Set G) ⊆ (fun z : G × G => z.1 * z.2) ⁻¹' U :=
    fun _ hz => hn (N.mul_mem hz.1 hz.2)
  obtain ⟨A, B, ha, hb, hA, hB, hs⟩ := generalized_tube_lemma hc hc
    (ho.preimage continuous_mul) h
  refine ⟨A ∩ B, ha.inter hb, subset_inter hA hB, ?_⟩
  rw [sq, mul_subset_iff]
  exact fun x hx y hy => hs (show (x, y) ∈ A ×ˢ B from ⟨hx.1, hy.2⟩)

variable [T2Space G] [LocallyCompactSpace G]

/-- A compact subgroup has arbitrarily small compact symmetric neighbourhoods
whose fifth powers remain in the prescribed ambient open set. -/
theorem compact_neighbourhood {N : Subgroup G} (hc : IsCompact (N : Set G))
    {U : Set G} (ho : IsOpen U) (hn : (N : Set G) ⊆ U) :
    ∃ L : Set G, IsCompact L ∧ (N : Set G) ⊆ interior L ∧ L⁻¹ = L ∧ L ^ 5 ⊆ U := by
  obtain ⟨W, hw, hw', hW⟩ := compact_mul hc ho hn
  obtain ⟨Z, hz, hz', hZ⟩ := compact_mul hc hw hw'
  obtain ⟨Y, hy, hy', hY⟩ := compact_mul hc hz hz'
  obtain ⟨K, hK, hk, hky⟩ := exists_compact_between hc hy hy'
  let L := K ∩ K⁻¹
  have hl : (N : Set G) ⊆ interior L := by
    rw [show L = K ∩ K⁻¹ from rfl, interior_inter]
    intro x hx
    exact ⟨hk hx, interior_maximal (inv_subset_inv.mpr interior_subset)
      isOpen_interior.inv (mem_inv.mpr (hk (N.inv_mem hx)))⟩
  refine ⟨L, hK.inter hK.inv, hl, ?_, ?_⟩
  · ext x
    simp [L, and_comm]
  · have h₈ : Y ^ 8 ⊆ U := by
      rw [show (8 : ℕ) = 2 * 2 * 2 from rfl, pow_mul, pow_mul]
      exact (pow_subset_pow_left ((pow_subset_pow_left hY).trans hZ)).trans hW
    exact (pow_subset_pow (inter_subset_left.trans hky) (hy' N.one_mem)
      (show 5 ≤ 8 by decide)).trans h₈

/-- Inside a compact subgroup H one can impose a uniform neighbourhood condition
forcing all smaller subgroups into a single compact subgroup N near the identity. -/
theorem compact_trap (hd : Detectors) {H : Subgroup G} (hH : IsCompact (H : Set G))
    {V : Set G} (hv : V ∈ 𝓝 (1 : G)) :
    ∃ N : Subgroup G, N ≤ H ∧ IsCompact (N : Set G) ∧
      ∃ L : Set G, IsCompact L ∧ (N : Set G) ⊆ interior L ∧ L⁻¹ = L ∧ L ^ 5 ⊆ V ∧
        ∀ K : Subgroup G, K ≤ H → (K : Set G) ⊆ L ^ 5 → K ≤ N := by
  have : CompactSpace H := isCompact_iff_compactSpace.mp hH
  obtain ⟨U, hU, ho, h₁⟩ := mem_nhds_iff.mp hv
  let f : H → G := Subtype.val
  obtain ⟨M, hc, hm, W, hw, hmw, hsub⟩ := compact_separate hd
    (ho.preimage (show Continuous f from continuous_subtypeVal))
    (show (1 : H) ∈ f ⁻¹' U from h₁)
  obtain ⟨O, hO, he⟩ := isOpen_induced_iff.mp hw
  let N := M.map H.subtype
  have hN : IsCompact (N : Set G) := hc.isCompact.image continuous_subtypeVal
  have hn : (N : Set G) ⊆ U ∩ O := by
    rintro x ⟨y, hy, rfl⟩
    have hy' : y ∈ f ⁻¹' O := by rw [show f ⁻¹' O = W from he]; exact hmw hy
    exact ⟨hm hy, hy'⟩
  obtain ⟨L, hL, hl, hs, h₅⟩ := compact_neighbourhood hN (ho.inter hO) hn
  refine ⟨N, Subgroup.map_subtype_le M, hN, L, hL, hl, hs,
    h₅.trans (inter_subset_left.trans hU), ?_⟩
  intro K hK hk x hx
  have hkw : (K.subgroupOf H : Set H) ⊆ W := by
    rw [← he]
    exact fun _ h => (h₅ (hk (Subgroup.mem_subgroupOf.mp h))).2
  exact ⟨⟨x, hK hx⟩, hsub (K.subgroupOf H) hkw (Subgroup.mem_subgroupOf.mpr hx), rfl⟩

/-- For every compact symmetric identity neighbourhood U one can shrink the
neighbourhood so that the small subgroups jointly generate a subgroup in U. -/
theorem trapping_symmetric (hd : Detectors) (hw : Weighted G)
    {U : Set G} (hc : IsCompact U) (hu : U ∈ 𝓝 (1 : G)) (hs : U⁻¹ = U) :
    ∃ V ∈ 𝓝 (1 : G), (words V : Set G) ⊆ U := by
  by_contra! h
  obtain ⟨H, hH, hb⟩ := compact_obstruction hw hc hu hs h
  obtain ⟨N, _, _, L, hL, hn, hsym, h₅, hsub⟩ := compact_trap hd hH hu
  have h₁ := hn N.one_mem
  have hle : L ⊆ U := (subset_pow (interior_subset h₁) (by decide : 5 ≠ 0)).trans h₅
  obtain ⟨x, hx, hpow⟩ := hb L hL (mem_interior_iff_mem_nhds.mp h₁) hsym hle
  have hzp : (Subgroup.zpowers (x : G) : Set G) ⊆ L ^ 5 := by
    intro y hy
    obtain ⟨j, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
    exact hpow j
  exact hx (hn (hsub _ (Subgroup.zpowers_le.mpr x.property) hzp
    (Subgroup.mem_zpowers (x : G))))

end Trapping

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
