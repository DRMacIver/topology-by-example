/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovTree.Reduce

/-!
# Refinements of families

A refinement assigns a family of finite sets of places to each index in a stationary set.
It includes all tests on the stationary set, and each member has a place avoiding a prescribed
side. Restrictions of nodes simultaneously split these families unless they have smaller level
than some earlier member.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs

variable {M : CTM.{u}} {U : BookFrame M} {B : Book M U} {G : Set ZFSet.{u}}
  {I d c γ δ τ 𝒦 lam a b s i n x φ ρ F F' S A A' K : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- The restriction of `s` to `b` has a smaller level than a member of the family with an index
in `x`. -/
def Covered (φ x s b : ZFSet.{u}) : Prop :=
  ∃ w ∈ x, ∃ s' a', Member φ w s' a' ∧ ∃ ρ ∈ aleph2In M.carrier,
    ∃ ρ' ∈ aleph2In M.carrier, HasLevel hG ρ (s ∩ b) ∧ HasLevel hG ρ' s' ∧ ρ ∈ ρ'

/-- A stationary subfamily with families of finite sets containing the tests. -/
structure IsRefinement (I d c δ τ 𝒦 n i φ A H : ZFSet.{u}) : Prop where
  index_mem : A ∈ St hG B.index_top
  mem : H ∈ St hG B.index_top
  subset : A ⊆ dom φ
  stationary : IsStationaryIn (St hG B.index_top) A
  tests : IsTests M.carrier δ τ 𝒦
  tests_mem : 𝒦 ∈ St hG B.index_top
  below : ∀ x L, ZFSet.pair x L ∈ H → ∀ q ∈ L, q ∈ x ∧ q ∈ δ
  avoids : ∀ x ∈ A, ∀ s a, Member φ x s a → ∀ L, ZFSet.pair x L ∈ H →
    ∃ q ∈ L, Avoids M I d c (gs (G := G) B.index_top) s a n i q
  drops : ∀ x ∈ A, ∀ w ∈ A, w ∈ x → ∀ s a s' a', Member φ x s a → Member φ w s' a' →
    ∀ q, Drops τ w s' s q → ZFSet.pair x {q} ∈ H
  places : ∀ x ∈ A, ∀ L ∈ 𝒦, L ⊆ x → ZFSet.pair x L ∈ H
  good : ∀ x ∈ A, ∀ s a, Member φ x s a → ∀ b ∈ insert a a, (∀ q ∈ x, q ∈ δ → q ∈ b) →
    Covered hG φ x s b ∨ Splits M I d c (gs (G := G) B.index_top) (s ∩ b) b (ZFSet.pair x · ∈ H)

/-- Restricting the reflected graph to a subrelation is harmless when it still reads the
actual branches on a stationary set. -/
theorem Reduct.exists_isRefinement [Book.Ccc B] {hlam : lam ∈ aleph2In M.carrier}
    (hR : Reduct hG I d c δ γ τ 𝒦 n i φ S F A lam hlam) (hS : S ∈ St hG B.index_top)
    (hF' : F' ∈ St hG B.index_top) (hFF : F' ⊆ F) (hA' : A' ∈ St hG B.index_top)
    (hAA : A' ⊆ A) (hst : IsStationaryIn (St hG B.index_top) A')
    (hfol : ∀ x ∈ A', ∀ s a, Member φ x s a →
      ∃ t, Reads (aleph1In M.carrier) S t s ∧ ZFSet.pair x t ∈ F')
    (hgood : ∀ x ∈ A', ∀ s a, Member φ x s a → ∀ b ∈ insert a a,
      (∀ q ∈ x, q ∈ δ → q ∈ b) → Covered hG φ x s b ∨
        Splits M I d c (gs (G := G) B.index_top) (s ∩ b) b (Test S F' τ 𝒦 x s)) :
    ∃ A₁ H, A₁ ⊆ A' ∧ IsRefinement hG I d c δ τ 𝒦 n i φ A₁ H := by
  have hT := aleph1_st hG B.index_top
  have hN := ground_subset hG B.index_top
  have hO := hN (aleph1In_mem (M := M.carrier))
  have hP := powersetIn_mem hO
  have hd := hN (finSubsetsIn_mem (aleph1In_mem (M := M.carrier)))
  have hφ := hR.family
  have hφT := hφ.mem
  have hτ := hN hR.tests.mem
  have h𝒦 := st_mono hG B.index_top (B.index_lt hlam) (B.index_subset (B.index_lt hlam))
    hR.tests_mem
  obtain ⟨C, hC, hCc, hCm⟩ := exists_club_select hA' (R := fun x t ↦
    ∃ s ∈ powersetIn (St hG B.index_top) (aleph1In M.carrier), ∃ a ∈ aleph1In M.carrier,
      Member φ x s a ∧ Reads (aleph1In M.carrier) S t s ∧ ZFSet.pair x t ∈ F') (by
        unfold Member Reads
        generalize powersetIn (St hG B.index_top) (aleph1In M.carrier) = P, aleph1In M.carrier = O
          at *
        tvdef) fun x hx ↦ by
      obtain ⟨s, a, hm⟩ := hφ.exists_member (hR.index_subset (hAA hx))
      obtain ⟨-, ha, -, hs, -⟩ := hφ.at_top hG hm
      obtain ⟨t, hr, ht⟩ := hfol x hx s a hm
      exact ⟨t, hT ▸ (ZFSet.pair_mem_prod.mp (hR.subset (hFF ht))).2, s, hs, a, ha, hm, hr, ht⟩
  let R (x L : ZFSet.{u}) := ∃ s ∈ powersetIn (St hG B.index_top) (aleph1In M.carrier),
    ∃ a ∈ aleph1In M.carrier, Member φ x s a ∧ Test S F' τ 𝒦 x s L
  let H := ZFSet.pairSep R (aleph1In M.carrier) (finSubsetsIn M.carrier (aleph1In M.carrier))
  have hH : H ∈ St hG B.index_top := by
    refine pairSep_mem ?_ hO hd
    unfold R Member Test Diverges
    generalize powersetIn (St hG B.index_top) (aleph1In M.carrier) = P, aleph1In M.carrier = O at *
    tvdef [DefTerm.singleton]
  have hiff {x s a L} (hm : Member φ x s a) :
      ZFSet.pair x L ∈ H ↔ Test S F' τ 𝒦 x s L := by
    obtain ⟨hx, ha, -, hs, -⟩ := hφ.at_top hG hm
    refine pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨hx, ?_, s, hs, a, ha, hm, h⟩⟩
    · rintro ⟨-, -, s', -, a', -, hm', h'⟩
      exact (hφ.member_unique hm hm').1 ▸ h'
    · exact (mem_finSubsetsIn_iff aleph1In_mem).mpr
        ⟨fun q hq ↦ mem_aleph1_trans (h.below hR.tests hx q hq).1 hx, h.finite hR.tests⟩
  have sub : A' ∩ C ⊆ A' := fun _ hx ↦ (ZFSet.mem_inter.mp hx).1
  refine ⟨A' ∩ C, H, sub, inter_mem hA' hC, hH, sub.trans (hAA.trans hR.index_subset),
    hst.inter_club hC hCc, hR.tests, h𝒦, fun x L h ↦ ?_, fun x hx s a hm L h ↦ ?_,
    fun x hx w hw hwx s a s' a' hm hm' q hq ↦ ?_, fun x hx L hL hl ↦ ?_,
    fun x hx s a hm b hb hab ↦ ?_⟩
  · obtain ⟨hx, -, _, -, _, -, -, ht⟩ := pair_mem_pairSep.mp h
    exact ht.below hR.tests hx
  · exact hR.obeys x (hAA (sub hx)) s a hm L (((hiff hm).mp h).mono hFF)
  · obtain ⟨t, ht, s₁, -, a₁, -, hm₁, hr, hwt⟩ := hCm x (ZFSet.mem_inter.mp hx).2 w hwx (sub hw)
    obtain ⟨rfl, rfl⟩ := hφ.member_unique hm' hm₁
    have hqO := mem_aleph1_trans hq.1 (hφ.at_top hG hm').1
    exact (hiff hm).mpr (.inl ⟨w, hwx, t, ht, hwt, q, hq.1, hq.2.1,
      (hr.diverges hqO).mpr hq.2.2, rfl⟩)
  · obtain ⟨s, a, hm⟩ := hφ.exists_member (hR.index_subset (hAA (sub hx)))
    exact (hiff hm).mpr (.inr ⟨hL, hl⟩)
  · refine (hgood x (sub hx) s a hm b hb hab).imp_right fun h ↦ ?_
    have : (ZFSet.pair x · ∈ H) = Test S F' τ 𝒦 x s := funext fun _ ↦ propext (hiff hm)
    exact this ▸ h

/-- A new real simultaneously splits finite sets given by a table at the stage of the real,
if the table does not mention the block of the node. -/
theorem splits_of_table [Book.Ccc B] (hM : IsNodeModel hG I d c) (hρ : ρ ∈ aleph2In M.carrier)
    {H : Set ZFSet.{u}} (hX : IsGenExt (St hG (B.index_lt hρ)) (St hG (B.index_succ hρ))
      (cohen (St hG (B.index_lt hρ))) (cohenLe (St hG (B.index_lt hρ))) H)
    (hbit : ∀ δ ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u},
      (Bit H (place d δ n) {∅} ↔ BitAt M d c (gs (G := G) B.index_top) ρ δ n))
    (hb : b ∈ aleph1In M.carrier) (hs : s ⊆ b) (hl : HasLevel hG ρ s) {Q : ZFSet.{u} → Prop}
    (hK : K ∈ St hG (B.index_lt hρ)) (hKp : ∀ p L, ZFSet.pair p L ∈ K → p ∈ cohen M.carrier ∧
      L ∈ finSubsetsIn M.carrier b ∧ ∀ m ∈ ZFSet.omega.{u}, ∀ j, ZFSet.pair (place d b m) j ∉ p)
    (hQ : ∀ L, Q L ↔ ∃ p ∈ H, ZFSet.pair p L ∈ K) :
    Splits M I d c (gs (G := G) B.index_top) s b Q := by
  intro C hC hinf R k hk
  obtain ⟨L, p, hp, hL, h⟩ := exists_split hG hM.blocks hM.num hM.num_mem hM.code_mem hρ hX hbit
    hb hs hl hC hK hKp (fun k hk ↦ by
      obtain ⟨L, hL, h⟩ := hinf k hk
      obtain ⟨p, hp, h'⟩ := (hQ L).mp hL
      exact ⟨L, p, hp, h', h⟩) R hk
  refine ⟨L, (hQ L).mpr ⟨p, hp, hL⟩, fun q hq ↦ ?_⟩
  obtain ⟨n, hn, hkn, h₁, h₂⟩ := h q hq
  have hqb := ((mem_finSubsetsIn_iff (trans aleph1In_mem hb)).mp (hKp p L hL).2.1).1 hq
  refine ⟨⟨n, hn, hkn, h₂⟩, Iff.trans (hC b hb q hqb) (Iff.trans ?_ h₁)⟩
  exact ⟨fun ⟨m, hm, h, h'⟩ ↦ h.unique h₂ hm hn ▸ h', fun h ↦ ⟨n, hn, h₂, h⟩⟩

end TopologyByExample.Forcing.EfimovTree
