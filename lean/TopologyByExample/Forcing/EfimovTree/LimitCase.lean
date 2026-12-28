/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.Refine
public import TopologyByExample.Forcing.Combinatorics.Filtration
import TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Families with levels which are cofinal in a limit

Suppose that the levels of a family are cofinal in a limit `κ`, and that the family has been
replaced by a set `F` of the stage `κ`. For almost all `x` the part of `F` below `x` belongs to each
stage which contains the levels of all members with indices below `x`. So a new real of such a stage
splits the tests from this part, and the family has a refinement.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs

variable {M : CTM.{u}} {U : BookFrame M} {B : Book M U} {G : Set ZFSet.{u}}
  {I d c γ δ κ a b s τ 𝒦 S i n q x φ ρ F A X : ZFSet.{u}}

variable (hG : IsGeneric (B.poset B.index_top) G)

/-- The levels of the family are cofinal in `κ`. -/
def Cofinal (φ κ : ZFSet.{u}) : Prop :=
  ∀ β ∈ κ, ∃ x s a, Member φ x s a ∧ ∃ ρ ∈ κ, HasLevel hG ρ s ∧ β ⊆ ρ

/-- The part below `x` of a set of the stage `κ` belongs to each stage above the levels of the
members with indices below `x`, for almost all `x`. -/
theorem exists_club_initial [Book.Ccc B] (hφ : IsFamily (St hG B.index_top) δ γ φ)
    (hκ : κ ∈ aleph2In M.carrier) (hl : IsLim κ) (hne : ∃ ζ, ζ ∈ κ) (hcof : Cofinal hG φ κ)
    {D : ZFSet.{u} → ZFSet.{u}} (hD : CountableFiltration M.carrier D)
    (hX : X ∈ St hG (B.index_lt hκ)) :
    ∃ C ∈ St hG B.index_top, IsClubIn (St hG B.index_top) C ∧ ∀ x ∈ C, ∀ (ρ : ZFSet.{u})
      (hρ : B.Index ρ), ρ ⊆ κ → (∀ w ∈ x, ∀ s a, Member φ w s a → ∀ ρ' ∈ κ,
        HasLevel hG ρ' s → ρ' ⊆ ρ) →
          D x ∩ X ∈ St hG hρ := by
  have hT := aleph1_st hG B.index_top
  have hN := ground_subset hG B.index_top
  have hOM := aleph1In_mem (M := M.carrier)
  have hOT := hN hOM
  have hκi := B.index_lt hκ
  have hφT := hφ.mem
  have hPT := powersetIn_mem hOT
  obtain ⟨Y, hY, -, hYm⟩ := exists_decisions M _ (res_gen hG hκi) hX hD.top
  have hYT := hN hY
  have hWT := hN U.frame.W_mem
  have hκT := hN (B.index_mem hκi)
  have hgT := st_mono hG B.index_top hκi (B.index_subset hκi) (gs_mem hG hκi)
  have hXT := st_mono hG B.index_top hκi (B.index_subset hκi) hX
  have hlev := definable_hasLevel hG
  obtain ⟨C, hC, hCc, hCm⟩ := hD.exists_club hN hT (Q := fun p v ↦
    p ∈ X → ∃ s ∈ powersetIn (St hG B.index_top) (aleph1In M.carrier), ∃ a ∈ aleph1In M.carrier,
      Member φ v s a ∧ ∃ ρ' ∈ κ, HasLevel hG ρ' s ∧
        ∃ q ∈ gs (G := G) hκi, ZFSet.pair q p ∈ Y ∧ ∀ β ∈ κ, ∀ ξ ∈ U.frame.W,
          ZFSet.pair β ξ ∈ q → β ∈ ρ') (by
      unfold Member
      generalize powersetIn (St hG B.index_top) (aleph1In M.carrier) = P, aleph1In M.carrier = O,
        gs (G := G) hκi = g, U.frame.W = W at *
      tvdef [hlev]) fun p hp ↦ by
    by_cases hpX : p ∈ X
    · obtain ⟨q, hq, hqY⟩ := (hYm _ hp).mp hpX
      have hqd := hq.2
      obtain ⟨ζ, hζ⟩ := hne
      obtain ⟨β, hβ, -, hb⟩ := exists_bound_lim hκi hl hζ (dom_finite hκi hqd)
        fun β h ↦ dom_subset hκi hqd h
      obtain ⟨v, s, a, hm, ρ', hρ', hlv, hβρ⟩ := hcof β hβ
      obtain ⟨hv, ha, -, hs, -⟩ := hφ.at_top hG hm
      exact ⟨v, hT ▸ hv, fun _ ↦ ⟨s, hs, a, ha, hm, ρ', hρ', hlv, q, (mem_gs hG hκi).mpr hq,
          hqY, fun β' _ ξ _ h ↦ hβρ (hb β' (mem_dom.mpr ⟨ξ, h⟩))⟩⟩
    · exact ⟨∅, zero_mem_aleph1, fun h ↦ (hpX h).elim⟩
  refine ⟨C, hC, hCc, fun x hx ρ hρ hρκ hlow ↦ ?_⟩
  have hxO : x ∈ aleph1In M.carrier := hT ▸ hCc.1 hx
  have hNρ := ground_subset hG hρ
  have hYρ := hNρ hY
  have hgρ := gs_mem hG hρ
  have he : D x ∩ X = ZFSet.sep (fun p ↦ ∃ q ∈ gs (G := G) hρ, ZFSet.pair q p ∈ Y) (D x) := by
    ext p
    refine ZFSet.mem_inter.trans (Iff.trans (and_congr_right fun hp ↦ ?_) ZFSet.mem_sep.symm)
    constructor
    · intro h
      obtain ⟨v, hv, h'⟩ := hCm x hx p hp
      obtain ⟨s, -, a, -, hm, ρ', hρ', hlv, q, hq, hqY, hd⟩ := h' h
      obtain ⟨hqG, hqd⟩ := (mem_gs hG hκi).mp hq
      refine ⟨q, (mem_gs hG hρ).mpr ⟨hqG, mem_domain_of_dom hκi hρ hρκ hqd fun β ξ h ↦ ?_⟩, hqY⟩
      have h₁ := dom_subset hκi hqd (mem_dom.mpr ⟨ξ, h⟩)
      have h₂ := (dom_apply_label hκi hqd (mem_dom.mpr ⟨ξ, h⟩)).1
      rw [apply_eq hκi hqd h] at h₂
      exact hlow v hv s a hm ρ' hρ' hlv (hd β h₁ ξ h₂ h)
    · rintro ⟨q, hq, hqY⟩
      obtain ⟨hqG, hqd⟩ := (mem_gs hG hρ).mp hq
      exact (hYm _ ((hD.stage x hxO).2.2 hp)).mpr
        ⟨q, ⟨hqG, domain_mono_label hκi hρ hρκ hqd⟩, hqY⟩
  rw [he]
  exact sep_mem_of_definable (by tvdef) (hNρ (hD.stage x hxO).1)

/-- A family defined before the next Cohen real automatically splits there. -/
theorem splits_of_definable [Book.Ccc B] (hM : IsNodeModel hG I d c) (hρ : ρ ∈ aleph2In M.carrier)
    (hb : b ∈ aleph1In M.carrier) (hs : s ⊆ b) (hl : HasLevel hG ρ s)
    {Q : ZFSet.{u} → Prop} (hQ : Definable1 (St hG (B.index_lt hρ)) Q)
    (hfin : ∀ L, Q L → L ∈ finSubsetsIn M.carrier b) :
    Splits M I d c (gs (G := G) B.index_top) s b Q := by
  have hi := B.index_lt hρ
  have hbM := trans aleph1In_mem hb
  have hN := ground_subset hG hi
  have hF := hN (finSubsetsIn_mem hbM)
  have hL := (hl.mem hG (fun _ hz ↦ mem_aleph1_trans (hs hz) hb) hi).1
  obtain ⟨H, hX, -, hbit⟩ := hM.cohen ρ hρ hL
  have h0 : (∅ : ZFSet.{u}) ∈ cohen (St hG hi) := mem_cohen.mpr
    ⟨by simp, ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  have h0H : (∅ : ZFSet.{u}) ∈ H := by
    obtain ⟨p, hp⟩ := hX.nonempty
    exact hX.upward p hp ∅ h0 (pair_mem_pairSep.mpr ⟨hX.subset p hp, h0, ZFSet.empty_subset _⟩)
  refine splits_of_table hG hM hρ hX hbit hb hs hl
    (K := ZFSet.pairSep (fun _ L ↦ Q L) {∅} (finSubsetsIn M.carrier b))
    (pairSep_mem (by tvdef [hQ]) (singleton_mem (empty_mem _)) hF) (fun p L h ↦ ?_) fun L ↦ ?_
  · obtain ⟨hp, hL, -⟩ := pair_mem_pairSep.mp h
    obtain rfl := ZFSet.mem_singleton.mp hp
    exact ⟨cohen_eq (M := M) (aleph1_st hG hi) ▸ h0, hL, fun _ _ _ ↦ ZFSet.notMem_empty _⟩
  exact ⟨fun h ↦ ⟨∅, h0H, pair_mem_pairSep.mpr ⟨ZFSet.mem_singleton.mpr rfl, hfin L h, h⟩⟩,
    fun ⟨_, _, h⟩ ↦ (pair_mem_pairSep.mp h).2.2⟩

/-- **Refinements for levels cofinal in a limit.** -/
theorem Reduct.exists_isRefinement_limit [Book.Ccc B] (hM : IsNodeModel hG I d c)
    {hκ : κ ∈ aleph2In M.carrier} (hR : Reduct hG I d c δ γ τ 𝒦 n i φ S F A κ hκ)
    (hl : IsLim κ) (hne : ∃ ζ, ζ ∈ κ) (hcof : Cofinal hG φ κ) (hS : S ∈ St hG (B.index_lt hκ)) :
    ∃ A₁ H, A₁ ⊆ A ∧ IsRefinement hG I d c δ τ 𝒦 n i φ A₁ H := by
  classical
  have hOM := aleph1In_mem (M := M.carrier)
  have hκi := B.index_lt hκ
  have hN := st_mono hG B.index_top hκi (B.index_subset hκi)
  have hφ := hR.family
  obtain ⟨C₁, hC₁, hCc₁, h₁⟩ := exists_club_initial hG hφ hκ hl hne hcof
    CountableFiltration.pairs hS
  obtain ⟨C₂, hC₂, hCc₂, h₂⟩ := exists_club_initial hG hφ hκ hl hne hcof
    CountableFiltration.pairs hR.mem
  obtain ⟨C₃, hC₃, hCc₃, h₃⟩ := exists_club_initial hG hφ hκ hl hne hcof
    CountableFiltration.finite hR.tests_mem
  have hst := ((hR.stationary.inter_club hC₁ hCc₁).inter_club hC₂ hCc₂).inter_club hC₃ hCc₃
  have hA := inter_mem (inter_mem (inter_mem hR.index_mem hC₁) hC₂) hC₃
  have hmem {x : ZFSet.{u}} (hx : x ∈ A ∩ C₁ ∩ C₂ ∩ C₃) : x ∈ A ∧ x ∈ C₁ ∧ x ∈ C₂ ∧ x ∈ C₃ := by
    simpa only [ZFSet.mem_inter, and_assoc] using hx
  obtain ⟨A₁, H, hA₁, h⟩ := hR.exists_isRefinement hG (hN hS) (hN hR.mem) (fun _ h ↦ h) hA
      (fun x hx ↦ (hmem hx).1) hst (fun x hx ↦ hR.follows x (hmem hx).1)
        fun x hx s a hm b hb hab ↦ by
    by_cases hcov : Covered hG φ x s b
    · exact .inl hcov
    right
    obtain ⟨hxA, hx₁, hx₂, hx₃⟩ := hmem hx
    obtain ⟨hxO, haO, hsa, -⟩ := hφ.at_top hG hm
    have hbO : b ∈ aleph1In M.carrier := (ZFSet.mem_insert_iff.mp hb).elim (· ▸ haO)
      (mem_aleph1_trans · haO)
    have hsO : s ⊆ aleph1In M.carrier := fun _ hz ↦ mem_aleph1_trans (hsa hz) haO
    obtain ⟨ρs, hρs, hls⟩ := hR.level x hxA s a hm
    have hρsi := B.index_of_mem hκi hρs
    obtain ⟨hlρs, hsρs⟩ := hls.mem hG hsO hρsi
    obtain ⟨ρ, hρi, hρ, hlρ⟩ := exists_hasLevel hG (inter_sub hsO) hρsi hlρs
      (inter_mem hsρs (ground_subset hG hρsi (TransitiveModel.trans hOM hbO)))
    have hρκ : ρ ∈ κ := hρ.elim ((B.index_ordinal hκi).isTransitive _ hρs ·) (· ▸ hρs)
    have hρ2 := B.index_subset hκi hρκ
    have hρsub := B.subset_of_mem hκi hρκ
    have hlow (w) (hw : w ∈ x) (s' a') (hm' : Member φ w s' a') (ρ') (hρ' : ρ' ∈ κ)
        (hl' : HasLevel hG ρ' s') : ρ' ⊆ ρ := by
      rcases (B.index_ordinal (B.index_of_mem hκi hρ')).mem_trichotomous (B.index_ordinal hρi) with
        h | h | h
      · exact (B.index_ordinal hρi).isTransitive _ h
      · exact h ▸ fun _ h ↦ h
      · exact (hcov ⟨w, hw, s', a', hm', ρ, hρ2, ρ', B.index_subset hκi hρ', hlρ, hl', h⟩).elim
    have hi := B.index_lt hρ2
    have h₁ := h₁ x hx₁ ρ hi hρsub hlow
    have h₂ := h₂ x hx₂ ρ hi hρsub hlow
    have h₃ := h₃ x hx₃ ρ hi hρsub hlow
    have hNρ := ground_subset hG hi
    have hxρ := hNρ (trans hOM hxO)
    have hτρ := hNρ hR.tests.mem
    have hsρ := (hlρ.mem hG (inter_sub hsO) hi).2
    have hp {T w t : ZFSet.{u}} (hw : w ∈ x) (ht : t ∈ x) :
        ZFSet.pair w t ∈ ZFSet.prod x x ∩ T ↔ ZFSet.pair w t ∈ T :=
      ZFSet.mem_inter.trans (and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hw, ht⟩))
    have hK (L : ZFSet.{u}) :
        (L ∈ finSubsetsIn M.carrier x ∩ 𝒦 ∧ L ⊆ x) ↔ (L ∈ 𝒦 ∧ L ⊆ x) := by
      refine and_congr_left fun hL ↦ ZFSet.mem_inter.trans (and_iff_right_of_imp fun h ↦ ?_)
      exact (mem_finSubsetsIn_iff (trans hOM hxO)).mpr
        ⟨hL, ((mem_finSubsetsIn_iff hOM).mp (hR.tests.finite h)).2⟩
    refine splits_of_definable hG hM hρ2 hbO (fun _ hz ↦ (ZFSet.mem_inter.mp hz).2) hlρ ?_
      fun _ h ↦ h.mem_fin hR.tests hxO hbO hab
    have he : Test S F τ 𝒦 x s = Test (ZFSet.prod x x ∩ S) (ZFSet.prod x x ∩ F) τ
        (finSubsetsIn M.carrier x ∩ 𝒦) x (s ∩ b) :=
      funext fun _ ↦ propext (test_congr hR.tests hxO hbO hab (fun _ hw _ ht ↦ hp hw ht)
        (fun _ hw _ ht ↦ hp hw ht) hK).symm
    rw [he]
    unfold Test Diverges
    generalize ZFSet.prod x x ∩ S = S₀, ZFSet.prod x x ∩ F = F₀,
      finSubsetsIn M.carrier x ∩ 𝒦 = K₀, s ∩ b = s₀ at *
    tvdef [DefTerm.singleton]
  exact ⟨A₁, H, fun x hx ↦ (hmem (hA₁ hx)).1, h⟩

end TopologyByExample.Forcing.EfimovTree
