/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.IndependentSplitting.CohenStep
public import TopologyByExample.Forcing.RandomSplitting.New
import TopologyByExample.Forcing.RandomSouslin.Unbounded
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# The uniform covering property at limit stages

Let `α < ω₂` be a limit stage of a finite support iteration. The uniform covering property holds in
`V_α` for the data along a new branch, that is, a pair of subsets of `ω₁` whose levels are smaller
than `α` and unbounded in `α`. For data from an earlier stage the property at the later stages below
`α` gives the property in `V_α`. If new reals are added at `α`, then the property holds in `V_{α+1}`
for the data along all pairs in `V_α`.

* `newBranch_strongIn`, `limit_strongIn`, `cohenStep_strongIn`.

The arguments follow the proofs of `newBranch_stationaryCoveringIn`, `limit_stationaryCoveringIn`
and `cohenStep_stationaryCoveringIn`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Book CccPrecaliber
open TopologyByExample.Forcing (mem_aleph1In_trans)

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {α a s r d c e h i v ζ ξ E F T' S : ZFSet.{u}}

/-- If stationarily many ordinals have ready conditions with one bound and one finite set `F`, then
`F` works for each set into which these conditions force the ordinals. -/
theorem works_of_ready (hG : IsGeneric (B.poset B.index_top) G)
    (hi : IsIndexing (aleph1In M.carrier) e) (he : e ∈ M.carrier) (hd : IsBlocks M.carrier d)
    (hc : IsCohenCode M c) (hα : α ∈ aleph2In M.carrier) (hl : IsLim α)
    (hC : ∀ (a : ZFSet.{u}) (ha : a ∈ aleph2In M.carrier), a ∈ α → IsLim a →
      B.Good a ∧ CohenAt B c ha) (hdata : IsDataSet M d c (gs (G := G) B.index_top) s r h)
    (hiM : i ∈ M.carrier) (hif : ZFSet.IsFunc α (aleph1In M.carrier) i)
    (hii : ∀ β γ η, ZFSet.pair β η ∈ i → ZFSet.pair γ η ∈ i → β = γ) (hv : v ∈ two)
    (hE : E ∈ M.carrier) (hEm : ∀ p ∈ fsDomain M.carrier α, ∀ q ∈ fsDomain M.carrier α, ∀ δ,
      (B.poset (B.index_lt hα)).Le q p → ZFSet.pair p δ ∈ E → ZFSet.pair q δ ∈ E)
    (hES : ∀ δ ∈ aleph1In M.carrier, ∀ q ∈ B.res G α, ZFSet.pair q δ ∈ E → δ ∈ S ∧
      (v = {∅} ↔ δ ∉ s) ∧ ∃ a ∈ α, IsLevel M (gs (G := G) B.index_top) a (s ∩ δ) (r ∩ δ) ∧
        IsSup α i a δ) (hζ : ζ ∈ α) (hF : F ∈ finSubsetsIn M.carrier (aleph1In M.carrier))
    (hT' : T' ∈ St hG (B.index_lt hα)) (hT's : IsStationaryIn (St hG (B.index_lt hα)) T')
    (hT'r : ∀ δ ∈ T', ∃ p ∈ B.res G α, Ready M α i E e d c ζ F p δ) :
    Works (St hG (B.index_lt hα)) e h S F := by
  have hα' := B.index_lt hα
  have hN := ground_subset hG hα'
  have h1 := aleph1_st hG hα'
  have hiF := isFunction_of_isFunc hif
  have hip {ξ : ZFSet.{u}} (hξ : ξ ∈ α) : ZFSet.pair ξ (apply i ξ) ∈ i :=
    pair_apply_mem hiF ((dom_eq_of_isFunc hif).symm ▸ hξ)
  obtain ⟨ξ, hξ, hζξ, hst⟩ := exists_reflect hG hα hl hζ hiM hif hii
    (definable_ready hN (hN (B.index_mem hα')) (hN hiM) (hN hE) (hN he) (hN hd.mem) (hN hc.mem)
      (trans (hN (B.index_mem hα')) hζ) (hN (mem_of_mem_finSubsetsIn aleph1In_mem hF))) hT' hT's
      hT'r
  have hξ' := B.index_of_mem hα' hξ
  have hsub := B.subset_of_mem hα' hξ
  have hNξ := ground_subset hG hξ'
  have h2 := aleph1_st hG hξ'
  have hX := isGenExt_quot hG hξ' hα' hsub
  obtain ⟨p₀, hp₀⟩ := hX.nonempty
  refine (hX.works_of_dense (h2.symm ▸ hi) (definable_catches hNξ (hNξ (B.index_mem hα')) (hNξ hiM)
      (hNξ hE) (hNξ he) (hNξ hd.mem) (hNξ hc.mem) (hNξ (mem_of_mem_finSubsetsIn aleph1In_mem hF))
        (hNξ (trans (two_mem M.carrier) hv))) hp₀ (fun β hβ q hq _ ↦ ?_)
          fun β hβ q hq hcat ↦ ?_)
  · have hqd := ((mem_quot hG hξ' hα' hsub).mp hq).1
    obtain ⟨γ, hγ, hb⟩ := exists_aleph1In_above_finite (M := St hG hξ')
      ((((dom_finite hα' hqd).image (apply i)).insert (apply i ξ)).insert β) fun x hx ↦ by
        rcases hx with rfl | rfl | ⟨b, hb, rfl⟩
        exacts [hβ, h2.symm ▸ apply_mem_codomain hif hξ,
          h2.symm ▸ apply_mem_codomain hif (dom_subset hα' hqd hb)]
    obtain ⟨δ, hδ, hγδ⟩ := hst.2 _ (isClubIn_above hγ).1 (isClubIn_above hγ).2
    have hδ1 := hst.1 hδ
    have hγδ := (ZFSet.mem_sep.mp hγδ).2
    obtain ⟨-, p, hp, hpr, -⟩ := ZFSet.mem_sep.mp hδ
    have hbδ {x : ZFSet.{u}} (hx : x ∈ insert β (insert (apply i ξ) (apply i '' {b | b ∈ dom q}))) :
        x ∈ δ := mem_aleph1In_trans hδ1 (hb x hx) hγδ
    obtain ⟨q', hq', h3, h4⟩ := hpr.exists_catches hG hi hd hc hα' (fun a ha hal ↦
      hC a (B.index_subset hα' ha) ha hal) hξ ((B.index_ordinal hξ').isTransitive _ hζξ) hEm hv
        hq hp (h2 ▸ hδ1) (hbδ (.inl rfl)) (fun b hbq ↦ ⟨_, hbδ (.inr (.inr ⟨b, hbq, rfl⟩)),
          hip (dom_subset hα' hqd hbq)⟩) ⟨_, hbδ (.inr (.inl rfl)), hip hξ⟩
    exact ⟨q', hq', h3, h4⟩
  · obtain ⟨δ, hδ, hβδ, hqE, a, ha, hsup, w, hw, haw, k, hk, hwk, hcat⟩ := hcat
    obtain ⟨hδS, hvs, a', ha', hla, hsup'⟩ := hES δ hδ q hq hqE
    obtain rfl := hsup.unique hα' ha ha' hsup'
    have ha2 := B.index_subset hα' ha
    obtain ⟨hg, hCa⟩ := hC a ha2 ha hla.1
    refine ⟨{δ}, singleton_mem_finSubsetsIn aleph1In_mem (h2.symm ▸ hδ), fun x hx ↦
      ZFSet.mem_singleton.mp hx ▸ hδS, coversBy_singleton hβδ fun η hη hle ↦ ?_⟩
    have hn := zfNat_mem_omega (idx e δ η)
    refine (hcat η hη _ hn ((hi.pair_mem_iff hδ hη).mpr rfl) fun m hm hmβ hlt ↦ ?_).imp_right
      fun h3 ↦ (hdata δ hδ _ hn).mpr ?_
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
      obtain rfl := (hi.pair_mem_iff hδ hβδ).mp hmβ
      exact hle.not_gt (zfNat_mem_iff.mp hlt)
    · have h4 := h3 _ (hd.place_mem hδ (natural_mem_slot hn))
        ((hd.pair_iff hδ (natural_mem_slot hn)).mpr rfl)
      rw [dataAt_iff hG B.index_top ha2 hla, bitAt_iff_of_mem hG hd ha2 hg hc hCa hδ hn hq.1 haw hk
        hwk h4, hvs]
      tauto

/-- A relation between `ω₁` and a set of the ground model has one table in the ground model for all
earlier stages. -/
theorem exists_ground_table_prod (hG : IsGeneric (B.poset B.index_top) G) (hα : B.Index α)
    {D C : ZFSet.{u}} (hD : D ∈ M.carrier) (hC : C ∈ St hG hα) :
    ∃ E ∈ M.carrier, ∀ P : ZFSet.{u}, IsTable P (fsIterLe M.carrier B.f α) (B.res G α)
      (ZFSet.prod (aleph1In M.carrier) D) C E := by
  obtain ⟨E, hE, hmono, hEm⟩ := exists_decisions M _ (res_gen hG hα) hC
    (prod_mem (aleph1In_mem (M := M.carrier)) hD)
  exact ⟨E, hE, fun P ↦ ⟨fun p _ q _ i h h' ↦ hmono p q i h h', hEm⟩⟩

/-- The uniform covering property for the data along a branch whose levels are smaller than the
limit `α` and unbounded in `α`. -/
theorem newBranch_strongIn (hG : IsGeneric (B.poset B.index_top) G)
    (hi : IsIndexing (aleph1In M.carrier) e) (he : e ∈ M.carrier) (hd : IsBlocks M.carrier d)
    (hc : IsCohenCode M c) (hα : α ∈ aleph2In M.carrier) (hl : IsLim α)
    (hC : ∀ (a : ZFSet.{u}) (ha : a ∈ aleph2In M.carrier), a ∈ α → IsLim a →
      B.Good a ∧ CohenAt B c ha)
    (hs : s ⊆ aleph1In M.carrier) (hr : r ⊆ aleph1In M.carrier) (hsα : s ∈ St hG (B.index_lt hα))
    (hrα : r ∈ St hG (B.index_lt hα))
    (hdata : IsDataSet M d c (gs (G := G) B.index_top) s r h)
    (hsmall : ∀ δ ∈ aleph1In M.carrier, ∃ a ∈ α, IsLevel M (gs (G := G) B.index_top) a
      (s ∩ δ) (r ∩ δ))
    (hlarge : ∀ ξ ∈ α, ∃ δ ∈ aleph1In M.carrier, ∀ a ∈ α, IsLevel M (gs (G := G) B.index_top) a
      (s ∩ δ) (r ∩ δ) → ξ ∈ a) : StrongIn M.carrier (St hG (B.index_lt hα)) e h := by
  intro D hD _ K hK hKc U hU f hf hfs hst
  have hα' := B.index_lt hα
  have hN := ground_subset hG hα'
  have h1 := aleph1_st hG hα'
  have hO := aleph1In_mem (M := M.carrier)
  have hON := hN hO
  have hDN := hN hD
  have hUN := hN hU
  obtain ⟨i, hiM, hif, hii⟩ := exists_stage_injection hα
  have h0 : ∅ ∈ α := by
    obtain ⟨a, ha, -⟩ := hsmall ∅ zero_mem_aleph1
    rcases mem_or_eq_of_transitive (B := B) (b := ∅) hα' (fun x hx ↦ (ZFSet.notMem_empty x hx).elim)
      fun x hx ↦ (ZFSet.notMem_empty x hx).elim with h | h
    · exact h
    · exact (ZFSet.notMem_empty a (h ▸ ha)).elim
  have hSm := supp_mem (aleph1In_mem (M := St hG hα')) hDN hf
  obtain ⟨v, hv, T₀, hT₀, hT₀s, hT₀S, hvs⟩ := exists_stationary_side hSm hst hsα
  obtain ⟨C, hCN, hCc, hCa⟩ := exists_level_club hG hα hl hiM hif hii hs hr hsα hrα hsmall hlarge
  have hT := inter_mem hT₀ hCN
  have hTs := hT₀s.inter_club hCN hCc
  have hlev {δ : ZFSet.{u}} (hδ : δ ∈ T₀ ∩ C) := hCa δ (ZFSet.mem_inter.mp hδ).2
  -- the restriction of the function to this set
  let T := T₀ ∩ C
  have hf'm {δ ρ : ZFSet.{u}} : ZFSet.pair δ ρ ∈ ZFSet.pairSep (fun δ ρ ↦ ZFSet.pair δ ρ ∈ f) T D ↔
      δ ∈ T ∧ ρ ∈ D ∧ ZFSet.pair δ ρ ∈ f := pair_mem_pairSep
  obtain ⟨Y, hY, hTY⟩ := exists_ground_table_prod hG hα' hD
    (pairSep_mem (P := fun δ ρ ↦ ZFSet.pair δ ρ ∈ f) (by tvdef) hT hDN)
  have hYm := (hTY (fsDomain M.carrier α)).mono
  have hYi {δ ρ : ZFSet.{u}} (hδ : δ ∈ aleph1In M.carrier) (hρ : ρ ∈ D) :
      (δ ∈ T ∧ ZFSet.pair δ ρ ∈ f) ↔ ∃ q ∈ B.res G α, ZFSet.pair q (ZFSet.pair δ ρ) ∈ Y := by
    rw [← (hTY ∅).mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨hδ, hρ⟩), hf'm]
    simp only [hρ, true_and]
  have hDm := fsDomain_mem (M := M.carrier) (B.index_mem hα')
  -- the relation which decides that a value exists
  have hEm₀ {p δ : ZFSet.{u}} : ZFSet.pair p δ ∈ ZFSet.pairSep (fun p δ ↦ ∃ ρ ∈ D,
      ZFSet.pair p (ZFSet.pair δ ρ) ∈ Y) (fsDomain M.carrier α) (aleph1In M.carrier) ↔
        p ∈ fsDomain M.carrier α ∧ δ ∈ aleph1In M.carrier ∧ ∃ ρ ∈ D,
          ZFSet.pair p (ZFSet.pair δ ρ) ∈ Y := pair_mem_pairSep
  obtain ⟨ζ, hζ, F, hF, T', hT', hT'T, hT's, hT'r⟩ := exists_ready hG hi he hd hc hα' hiM hif h0 hii
    hT hTs (pairSep_mem (P := fun p δ ↦ ∃ ρ ∈ D, ZFSet.pair p (ZFSet.pair δ ρ) ∈ Y) (by tvdef) hDm
      hO) (fun δ hδ ↦ by
        obtain ⟨h2, ρ, hρ, h3⟩ := mem_supp.mp (hT₀S (ZFSet.mem_inter.mp hδ).1)
        obtain ⟨p, hp, h4⟩ := (hYi (h1 ▸ h2) hρ).mp ⟨hδ, h3⟩
        exact ⟨p, hp, hEm₀.mpr ⟨hp.2, h1 ▸ h2, ρ, hρ, h4⟩⟩) (fun p hp q hq δ hqp h2 ↦ by
          obtain ⟨-, h3, ρ, hρ, h4⟩ := hEm₀.mp h2
          exact hEm₀.mpr ⟨hq, h3, ρ, hρ, hYm p hp q hq _ hqp h4⟩) fun δ hδ ↦
            let ⟨a, ha, h2, h3⟩ := hlev hδ; ⟨a, ha, h2.1, h3⟩
  obtain ⟨δ, hδ, ρ, hρ, hδr, hcell⟩ := exists_value hT' hT's hDN (hN hK)
    (let ⟨f, hf, hf'⟩ := hKc; ⟨f, hN hf, hf'⟩) hUN hf
      (fun x hx ↦ hT₀S (ZFSet.mem_inter.mp (hT'T hx)).1)
  refine ⟨δ, hT's.1 hδ, ρ, hρ, hδr, F, h1.symm ▸ fin_up hN hO hF, fun k hk hkρ β hβ ↦ ?_⟩
  have hkM := trans hK hk
  have hβ₁ := h1 ▸ hβ
  have hβM := trans hO hβ₁
  have hkN := hN hkM
  have hβN := hN hβM
  have hEk {p δ : ZFSet.{u}} : ZFSet.pair p δ ∈ ZFSet.pairSep (fun p δ ↦ β ∈ δ ∧ ∃ ρ ∈ D,
      ZFSet.pair k ρ ∈ U ∧ ZFSet.pair p (ZFSet.pair δ ρ) ∈ Y) (fsDomain M.carrier α)
        (aleph1In M.carrier) ↔ p ∈ fsDomain M.carrier α ∧ δ ∈ aleph1In M.carrier ∧ β ∈ δ ∧ ∃ ρ ∈ D,
          ZFSet.pair k ρ ∈ U ∧ ZFSet.pair p (ZFSet.pair δ ρ) ∈ Y := pair_mem_pairSep
  refine works_of_ready hG hi he hd hc hα hl hC hdata hiM hif hii hv
    (pairSep_mem (P := fun p δ ↦ β ∈ δ ∧ ∃ ρ ∈ D, ZFSet.pair k ρ ∈ U ∧
      ZFSet.pair p (ZFSet.pair δ ρ) ∈ Y) (by tvdef) hDm hO) (fun p hp q hq δ hqp h2 ↦ ?_)
    (fun δ hδ q hq h2 ↦ ?_) hζ hF (sep_mem_of_definable (P := fun δ ↦ β ∈ δ) (by tvdef)
      (sep_mem_of_definable (by tvdef) hT')) ((hcell k hk hkρ).above hβ) fun δ hδ ↦ ?_
  · obtain ⟨-, h3, h4, ρ, hρ, h5, h6⟩ := hEk.mp h2
    exact hEk.mpr ⟨hq, h3, h4, ρ, hρ, h5, hYm p hp q hq _ hqp h6⟩
  · obtain ⟨-, -, h4, ρ, hρ, h5, h6⟩ := hEk.mp h2
    obtain ⟨h7, h8⟩ := (hYi hδ hρ).mpr ⟨q, hq, h6⟩
    exact ⟨mem_cell.mpr ⟨h1 ▸ hδ, h4, ρ, hρ, h5, h8⟩, hvs δ (ZFSet.mem_inter.mp h7).1, hlev h7⟩
  · obtain ⟨h2, h3⟩ := ZFSet.mem_sep.mp hδ
    obtain ⟨h2, ρ, hρ, h4, h5⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨p, hp, h6, h7⟩ := hT'r δ h2
    obtain ⟨h8, h9, ρ', hρ', h10⟩ := hEm₀.mp h6
    obtain rfl := hfs δ (h1 ▸ h9) ρ' hρ' ρ hρ ((hYi h9 hρ').mpr ⟨p, hp, h10⟩).2 h5
    exact ⟨p, hp, hEk.mpr ⟨h8, h9, h3, ρ', hρ', h4, h10⟩, h7⟩

/-- The uniform covering property at all late stages below a limit gives the property at the
limit. -/
theorem limit_strongIn (hG : IsGeneric (B.poset B.index_top) G) (hα : α ∈ aleph2In M.carrier)
    (hl : IsLim α) (hζ : ζ ∈ α) (hi : IsIndexing (aleph1In M.carrier) e) (he : e ∈ M.carrier)
    (hh : h ∈ St hG (B.index_of_mem (B.index_lt hα) hζ))
    (hc : ∀ (ξ : ZFSet.{u}) (hξ : ξ ∈ α), ζ ∈ ξ →
      StrongIn M.carrier (St hG (B.index_of_mem (B.index_lt hα) hξ)) e h) :
    StrongIn M.carrier (St hG (B.index_lt hα)) e h := by
  intro D hD hDi K hK hKc U hU f hf hfs hst
  have hα' := B.index_lt hα
  have hN := ground_subset hG hα'
  obtain ⟨i, hiM, hif, hii⟩ := exists_stage_injection hα
  obtain ⟨E, hE, hT⟩ := exists_ground_table_prod hG hα' hD hf
  have hE' := hN hE
  have hDN := hN hD
  have h1 := aleph1_st hG hα'
  obtain ⟨ξ, hξ, hζξ, hs⟩ := exists_reflect hG hα hl hζ hiM hif hii
    (Φ := fun p γ ↦ ∃ ρ ∈ D, ZFSet.pair p (ZFSet.pair γ ρ) ∈ E) (by tvdef)
    (supp_mem aleph1In_mem hDN hf) hst fun γ hγ ↦ by
      obtain ⟨h2, ρ, hρ, h3⟩ := mem_supp.mp hγ
      obtain ⟨p, hp, h4⟩ := ((hT ∅).mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨h1 ▸ h2, hρ⟩)).mp h3
      exact ⟨p, hp, ρ, hρ, h4⟩
  have hξ' := B.index_of_mem hα' hξ
  have hsub := B.subset_of_mem hα' hξ
  have h2 := aleph1_st hG hξ'
  have ho := B.index_ordinal hξ'
  have hT' := hT (quot G hξ' α)
  rw [← h2] at hT' hs hi hif
  exact (isGenExt_quot hG hξ' hα' hsub).uniformAt_of_supports
    (hasSupports_quot hG hξ' hα' hsub hiM (h2 ▸ hif)) (ground_subset hG hξ') (hc ξ hξ hζξ) hi
      (ground_subset hG hξ' he) (st_mono hG hξ' _ (ho.isTransitive _ hζξ) hh) hD hDi hK hKc hU
        (ground_subset hG hξ' hE) hT' (h2 ▸ hs)

/-- The uniform covering property after a stage which adds new reals. -/
theorem cohenStep_strongIn (hG : IsGeneric (B.poset B.index_top) G)
    (hi : IsIndexing (aleph1In M.carrier) e) (he : e ∈ M.carrier) (hd : IsBlocks M.carrier d)
    (hc : IsCohenCode M c) (hα : α ∈ aleph2In M.carrier) (hl : IsLim α) (hg : B.Good α)
    (hC : CohenAt B c hα) (hC' : ∀ (a : ZFSet.{u}) (ha : a ∈ aleph2In M.carrier), a ∈ α →
      B.Good a ∧ CentredAt hG ha ∧ (IsLim a → CohenAt B c ha))
    (hs : s ⊆ aleph1In M.carrier) (hr : r ⊆ aleph1In M.carrier) (hsα : s ∈ St hG (B.index_lt hα))
    (hrα : r ∈ St hG (B.index_lt hα))
    (hind : ∀ (a : ZFSet.{u}) (ha : a ∈ α), IsLim a →
      s ∈ St hG (B.index_of_mem (B.index_lt hα) ha) →
      r ∈ St hG (B.index_of_mem (B.index_lt hα) ha) → StrongIn M.carrier (St hG (B.index_lt hα)) e
        (dataSet M d c (gs (G := G) B.index_top) s r)) :
    StrongIn M.carrier (St hG (B.index_succ hα)) e
      (dataSet M d c (gs (G := G) B.index_top) s r) := by
  have hα' := B.index_lt hα
  have hN := ground_subset hG hα'
  have h1 := aleph1_st hG hα'
  obtain ⟨H, hX, hH, hbit⟩ := isGenExt_cohen hG hc hα hg hC
  have hstep (hh : dataSet M d c (gs (G := G) B.index_top) s r ∈ St hG hα')
      (h : StrongIn M.carrier (St hG hα') e (dataSet M d c (gs (G := G) B.index_top) s r)) :=
    hX.cohen_strongIn hH hN h1 (h1.symm ▸ hi) (hN he) hh h
  by_cases hA : ∃ (a : ZFSet.{u}) (ha : a ∈ α), IsLim a ∧ s ∈ St hG (B.index_of_mem hα' ha) ∧
      r ∈ St hG (B.index_of_mem hα' ha)
  · obtain ⟨a, ha, hal, hsa, hra⟩ := hA
    have ha2 := B.index_subset hα' ha
    exact hstep (st_mono hG hα' (B.index_succ ha2) (fun z hz ↦ by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      exacts [ha, B.subset_of_mem hα' ha hz])
        (dataSet_mem_succ hG hd hc ha2 hal hs hr hsa hra)) (hind a ha hal hsa hra)
  by_cases hB : ∀ δ ∈ aleph1In M.carrier, ∃ a ∈ α, IsLevel M (gs (G := G) B.index_top) a
      (s ∩ δ) (r ∩ δ)
  · refine hstep ?_ (newBranch_strongIn hG hi he hd hc hα hl (fun a ha h h' ↦
      ⟨(hC' a ha h).1, (hC' a ha h).2.2 h'⟩) hs hr hsα hrα isDataSet_dataSet hB fun ξ hξ ↦ ?_)
    · rw [← dataSet_eq hG hα' hs hr hB]
      exact dataSet_mem hN (gs_mem hG hα') (hN hd.mem) (hN hc.mem) hsα hrα
    · by_contra! hno
      have hξ' := B.index_of_mem hα' hξ
      have ho := B.index_ordinal hα'
      have hoξ := B.index_ordinal hξ'
      -- the supremum of the limits up to `ξ`
      let μ := ZFSet.sep (fun η ↦ ∃ a ∈ insert ξ ξ, IsLim a ∧ η ∈ a) ξ
      have hsub {a : ZFSet.{u}} (ha : a ∈ insert ξ ξ) : a ⊆ ξ :=
        (ZFSet.mem_insert_iff.mp ha).elim (· ▸ fun _ h ↦ h) (hoξ.isTransitive _ ·)
      have haμ {a : ZFSet.{u}} (ha : a ∈ insert ξ ξ) (hal : IsLim a) : a ⊆ μ := fun z hz ↦
        ZFSet.mem_sep.mpr ⟨hsub ha hz, a, ha, hal, hz⟩
      have hμ : μ ∈ α := (mem_or_eq_of_transitive hξ' ZFSet.sep_subset fun x hx y hy ↦ by
        obtain ⟨hxξ, a, ha, hal, hxa⟩ := ZFSet.mem_sep.mp hx
        have ha' : B.Index a := (ZFSet.mem_insert_iff.mp ha).elim (· ▸ hξ')
          (B.index_of_mem hξ' ·)
        exact haμ ha hal ((B.index_ordinal ha').isTransitive _ hxa hy)).elim
          (B.subset_of_mem hα' hξ ·)
            fun h ↦ (show μ = ξ from h) ▸ hξ
      have hμl : IsLim μ := fun x hx ↦
        let ⟨_, a, ha, hal, hxa⟩ := ZFSet.mem_sep.mp hx; haμ ha hal (hal x hxa)
      have hμ' := B.index_of_mem hα' hμ
      have hμs := B.subset_of_mem hα' hμ
      have key {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In M.carrier) :
          s ∩ δ ∈ St hG hμ' ∧ r ∩ δ ∈ St hG hμ' := by
        obtain ⟨a, ha, hla, hξa⟩ := hno δ hδ
        have ha' := B.index_of_mem hα' ha
        have h2 := (isLevel_iff hG B.index_top ha' (B.index_subset ha') (inter_sub hs)
          (inter_sub hr)).mp hla
        have haξ : a ∈ insert ξ ξ := by
          rcases (ho.mem ha).mem_trichotomous (ho.mem hξ) with h | h | h
          · exact ZFSet.mem_insert_of_mem _ h
          · exact h ▸ ZFSet.mem_insert _ _
          · exact (hξa h).elim
        have h3 := st_mono hG hμ' ha' (haμ haξ h2.1)
        exact ⟨h3 h2.2.1, h3 h2.2.2.1⟩
      have hinit {x : ZFSet.{u}} (hx : x ⊆ aleph1In M.carrier) (hxα : x ∈ St hG hα')
          (h : ∀ δ ∈ aleph1In M.carrier, x ∩ δ ∈ St hG hμ') : x ∈ St hG hμ' :=
        mem_of_initial hG hα hμ' hμs (fun b hb hbα ↦ ⟨(hC' b hb hbα).1, (hC' b hb hbα).2.1⟩) hx hxα
          fun δ hδ ↦ ⟨_, h δ hδ, fun η hη ↦ ZFSet.mem_inter.trans (and_iff_left hη)⟩
      exact hA ⟨μ, hμ, hμl, hinit hs hsα fun δ hδ ↦ (key hδ).1, hinit hr hrα fun δ hδ ↦ (key hδ).2⟩
  · push Not at hB
    obtain ⟨γ₀, hγ₀, hno⟩ := hB
    refine hX.cohen_strongIn_new hH hN h1 (h1.symm ▸ hi) (hN he) (γ₀ := γ₀) (d := d) ?_ hsα
      (h1.symm ▸ hγ₀)
      fun δ hδ hγδ n hn ↦ ?_
    · exact hd.up hN h1
    · rw [h1] at hδ
      have hδN := hN (trans aleph1In_mem hδ)
      have hlev : IsLevel M (gs (G := G) B.index_top) α (s ∩ δ) (r ∩ δ) := by
        refine (isLevel_iff hG B.index_top hα' (B.index_subset hα') (inter_sub hs)
          (inter_sub hr)).mpr ⟨hl, inter_mem hsα hδN, inter_mem hrα hδN, fun b hb hbl h2 ↦ ?_⟩
        have hb' := B.index_of_mem hα' hb
        obtain ⟨a, ha, hla⟩ := exists_isLevel_inter hG hb' hbl (inter_sub hs) (inter_sub hr)
          h2.1 h2.2 hγ₀
        have he {x : ZFSet.{u}} : (x ∩ δ) ∩ γ₀ = x ∩ γ₀ := by
          ext z
          simp only [ZFSet.mem_inter]
          exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, mem_aleph1In_trans hδ h.2 hγδ⟩, h.2⟩⟩
        rw [he, he] at hla
        exact hno a ((ZFSet.mem_insert_iff.mp ha).elim (· ▸ hb) (B.subset_of_mem hα' hb ·)) hla
      rw [isDataSet_dataSet δ hδ n hn, dataAt_iff hG B.index_top hα hlev, hbit d hd δ hδ n hn]

end TopologyByExample.IndependentSplitting
