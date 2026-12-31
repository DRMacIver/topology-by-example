/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.EfimovTree.Refine
public import TopologyByExample.Forcing.Combinatorics.Filtration
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Families with constant level

Suppose that all members of a family have the level `κ`, and that the family has been replaced by a
set `F` of the stage after `κ`. This stage is an extension of the stage `κ` by finite partial
functions. On a stationary set the conditions which put the members into `F` have the same finite
part below their indices, and this part is decided by one condition of the generic filter. The other
parts do not mention the blocks of the nodes, so the new reals split the tests, and the family has a
refinement.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs

variable {M : CTM.{u}} {U : BookFrame M} {B : Book M U} {G : Set ZFSet.{u}}
  {I d c γ δ κ a b s s' t w τ 𝒦 S i n q x φ ρ F A : ZFSet.{u}}

/-- A generic filter for finite partial functions contains the parts of its conditions. -/
theorem mem_of_subset_cohen {N N' H : Set ZFSet.{u}} [TransitiveModel N]
    [TransitiveModel N'] (hX : IsGenExt N N' (cohen N) (cohenLe N) H)
    {p q : ZFSet.{u}} (hp : p ∈ H) (hq : q ⊆ p) : q ∈ H := by
  have hpc := hX.subset p hp
  have hqc : q ∈ cohen N := by
    obtain ⟨h₁, h₂, h₃⟩ := mem_cohen.mp hpc
    exact mem_cohen.mpr ⟨h₁.subset fun z hz ↦ hq hz, fun z hz ↦ h₂ (hq hz),
      fun ξ h h' ↦ h₃ ξ (hq h) (hq h')⟩
  exact hX.upward p hp q hqc (pair_mem_pairSep.mpr ⟨hpc, hqc, hq⟩)

/-- On a club, each positive decision about earlier arguments can be witnessed by a
condition entirely supported below the ordinal in question. -/
theorem exists_club_cohen {T : Set ZFSet.{u}} [TransitiveModel T] {Hs Z : ZFSet.{u}}
    (hT : M.carrier ⊆ T) (h1 : aleph1In T = aleph1In M.carrier)
    {D : ZFSet.{u} → ZFSet.{u}} (hD : CountableFiltration M.carrier D)
    (hHs : Hs ∈ T) (hH : ∀ p ∈ Hs, p ∈ cohen M.carrier) (hZ : Z ∈ T)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 T R)
    (h : ∀ z ∈ Z, ∃ p ∈ Hs, R p z) :
    ∃ C ∈ T, IsClubIn T C ∧ ∀ x ∈ C, ∀ z ∈ D x, z ∈ Z → ∃ p ∈ Hs, R p z ∧
      ∀ ξ j, ZFSet.pair ξ j ∈ p → ξ ∈ x := by
  have hO := hT aleph1In_mem
  have h2 := two_mem T
  obtain ⟨C, hC, hCc, hc⟩ := hD.exists_club hT h1 (Q := fun z v ↦ z ∈ Z →
    ∃ p ∈ Hs, R p z ∧ ∀ ξ ∈ aleph1In M.carrier, ∀ j ∈ two, ZFSet.pair ξ j ∈ p → ξ ∈ v)
    (by generalize aleph1In M.carrier = O, two = b2 at *; tvdef [hR]) fun z _ ↦ by
      by_cases hz : z ∈ Z
      · obtain ⟨p, hp, hp'⟩ := h z hz
        obtain ⟨v, hv, hb⟩ := exists_aleph1In_above_finite (M := M.carrier)
          (finite_dom_cohen (hH p hp)) fun ξ ⟨j, hj⟩ ↦
            (ZFSet.pair_mem_prod.mp ((mem_cohen.mp (hH p hp)).2.1 hj)).1
        exact ⟨v, h1 ▸ hv, fun _ ↦ ⟨p, hp, hp', fun ξ _ j _ hj ↦ hb ξ ⟨j, hj⟩⟩⟩
      exact ⟨∅, zero_mem_aleph1, fun h' ↦ (hz h').elim⟩
  refine ⟨C, hC, hCc, fun x hx z hz hz' ↦ ?_⟩
  obtain ⟨v, hv, h'⟩ := hc x hx z hz
  obtain ⟨p, hp, hR, h⟩ := h' hz'
  refine ⟨p, hp, hR, fun ξ j hj ↦ ?_⟩
  obtain ⟨hξ, hj'⟩ := ZFSet.pair_mem_prod.mp ((mem_cohen.mp (hH p hp)).2.1 hj)
  exact mem_aleph1In_trans (hCc.1 hx) (h ξ hξ j hj' hj) hv

variable (hG : IsGeneric (B.poset B.index_top) G)

/-- A definable rule deciding membership by conditions off the block suffices to split. -/
theorem splits_of_rule [Book.Ccc B] (hM : IsNodeModel hG I d c) (hκ : κ ∈ aleph2In M.carrier)
    {H : Set ZFSet.{u}} (hX : IsGenExt (St hG (B.index_lt hκ)) (St hG (B.index_succ hκ))
      (cohen (St hG (B.index_lt hκ))) (cohenLe (St hG (B.index_lt hκ))) H)
    (hbit : ∀ δ ∈ aleph1In M.carrier, ∀ n ∈ ZFSet.omega.{u},
      (Bit H (place d δ n) {∅} ↔ BitAt M d c (gs (G := G) B.index_top) κ δ n))
    (hb : b ∈ aleph1In M.carrier) (hs : s ⊆ b) (hl : HasLevel hG κ s)
    {Q : ZFSet.{u} → Prop} {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 (St hG (B.index_lt hκ)) R)
    (hfin : ∀ L, Q L → L ∈ finSubsetsIn M.carrier b)
    (hdec : ∀ L, Q L → ∃ p ∈ H, R p L ∧ ∀ m ∈ ZFSet.omega.{u}, ∀ j ∈ two,
      ZFSet.pair (place d b m) j ∉ p)
    (hpos : ∀ L ∈ finSubsetsIn M.carrier b, ∀ p ∈ H, R p L → Q L) :
    Splits M I d c (gs (G := G) B.index_top) s b Q := by
  have hN := ground_subset hG (B.index_lt hκ)
  have hP := hN (cohen_mem (N := M.carrier))
  have hbM := trans aleph1In_mem hb
  have hd := hN hM.blocks.mem
  have hb' := hN hbM
  have h2 := two_mem (St hG (B.index_lt hκ))
  refine splits_of_table hG hM hκ hX hbit hb hs hl
    (K := ZFSet.pairSep (fun p L ↦ R p L ∧ ∀ m ∈ ZFSet.omega.{u}, ∀ j ∈ two,
      ZFSet.pair (place d b m) j ∉ p) (cohen M.carrier) (finSubsetsIn M.carrier b))
    (pairSep_mem ?_ hP (hN (finSubsetsIn_mem hbM))) (fun p L h ↦ ?_) fun L ↦ ?_
  · unfold place
    generalize two = b2 at *
    tvdef [hR, DefTerm.apply]
  · obtain ⟨hp, hL, -, h⟩ := pair_mem_pairSep.mp h
    exact ⟨hp, hL, fun m hm j hj ↦
      h m hm j (ZFSet.pair_mem_prod.mp ((mem_cohen.mp hp).2.1 hj)).2 hj⟩
  · constructor
    · intro h
      obtain ⟨p, hp, h'⟩ := hdec L h
      exact ⟨p, hp, pair_mem_pairSep.mpr ⟨
        cohen_eq (M := M) (aleph1_st hG (B.index_lt hκ)) ▸ hX.subset _ hp,
        hfin L h, h'⟩⟩
    · rintro ⟨p, hp, hpL⟩
      obtain ⟨-, hL, h, -⟩ := pair_mem_pairSep.mp hpL
      exact hpos L hL p hp h

/-- The condition `p` puts `(w, t)` into the set with table `Y`, and its places below `w` belong to
`K`. -/
def Puts (Y K p w t : ZFSet.{u}) : Prop :=
  ZFSet.pair p (ZFSet.pair w t) ∈ Y ∧ ∀ ξ ∈ w, ∀ j ∈ two, ZFSet.pair ξ j ∈ p → ξ ∈ K

/-- On a stationary set the conditions which put the members of the family into `F` have their
places below the indices in one finite set. -/
theorem Reduct.exists_finite_part [Book.Ccc B] (hκ : κ ∈ aleph2In M.carrier)
    {hκ' : insert κ κ ∈ aleph2In M.carrier}
    (hR : Reduct hG I d c δ γ τ 𝒦 n i φ S F A (insert κ κ) hκ') (he : S ∈ St hG (B.index_lt hκ))
    {H : Set ZFSet.{u}} {Hs Y : ZFSet.{u}} (hHs : Hs ∈ St hG (B.index_succ hκ))
    (hHm : ∀ p, p ∈ Hs ↔ p ∈ H) (hH : ∀ p ∈ H, p ∈ cohen (St hG (B.index_lt hκ)))
    (hY : Y ∈ St hG (B.index_lt hκ))
    (hYF : ∀ z ∈ F, ∃ p ∈ H, ZFSet.pair p z ∈ Y) :
    ∃ K ∈ St hG (B.index_lt hκ), K ⊆ aleph1In M.carrier ∧ {ξ | ξ ∈ K}.Finite ∧
      ∃ A' ∈ St hG B.index_top, A' ⊆ A ∧ IsStationaryIn (St hG B.index_top) A' ∧
        ∀ x ∈ A', ∀ s a, Member φ x s a → ∃ p ∈ Hs, ∃ t ∈ aleph1In M.carrier,
          Reads (aleph1In M.carrier) S t s ∧ Puts Y K p x t := by
  have hT := aleph1_st hG B.index_top
  have hκi := B.index_lt hκ
  have hsi := B.index_succ hκ
  have hO := ground_subset hG hκi (aleph1In_mem (M := M.carrier))
  have hφ := hR.family
  have hκT := st_mono hG B.index_top hκi (B.index_subset hκi)
  have hHT := st_mono hG B.index_top hsi (B.index_subset hsi) hHs
  have hYT := hκT hY
  have heT := hκT he
  have hOT := hκT hO
  have h2T := two_mem (St hG B.index_top)
  have hPT := powersetIn_mem hOT
  have hφT := hφ.mem
  have hAT := hR.index_mem
  obtain ⟨K₀, hK₀, hst⟩ := hR.stationary.press_finite hAT (R := fun K x ↦ ∃ p ∈ Hs,
    ∃ t ∈ aleph1In M.carrier, ∃ s ∈ powersetIn (St hG B.index_top) (aleph1In M.carrier),
    ∃ a ∈ aleph1In M.carrier,
      Member φ x s a ∧ Reads (aleph1In M.carrier) S t s ∧ Puts Y K p x t) (by
        unfold Member Reads Puts
        generalize powersetIn (St hG B.index_top) (aleph1In M.carrier) = P,
          aleph1In M.carrier = O, two = b2 at *
        tvdef) fun x hx ↦ by
    obtain ⟨s, a, hm⟩ := hφ.exists_member (hR.index_subset hx)
    obtain ⟨-, h₂, -, h₄, -⟩ := hφ.at_top hG hm
    obtain ⟨t, hc, ht⟩ := hR.follows x hx s a hm
    obtain ⟨p, hp, hpY⟩ := hYF _ ht
    obtain ⟨K, hK, hKm⟩ := exists_mem_finSubsetsIn (M := St hG B.index_top) aleph1In_mem
      (S := {ξ | ξ ∈ x ∧ ∃ j, ZFSet.pair ξ j ∈ p}) ((finite_dom_cohen (hH p hp)).subset
        fun _ h ↦ h.2) fun ξ hξ ↦ mem_aleph1_trans hξ.1 (hR.stationary.1 hx)
    exact ⟨K, hK, fun ξ hξ ↦ ((hKm ξ).mp hξ).1, p, (hHm p).mpr hp, t,
      (ZFSet.pair_mem_prod.mp (hR.subset ht)).2, s, h₄, a, h₂, hm, hc, hpY,
        fun ξ hξ j _ h ↦ (hKm ξ).mpr ⟨hξ, j, h⟩⟩
  have hK₀f := finite_of_mem_finSubsetsIn aleph1In_mem hK₀
  have hK₀O : K₀ ⊆ aleph1In M.carrier := hT ▸ subset_of_mem_finSubsetsIn aleph1In_mem hK₀
  have hK₀κ : K₀ ∈ St hG hκi := mem_of_mem_finSubsetsIn hO (mem_finSubsetsIn_of_finite hO hK₀f hK₀O)
  have hK₀T := hκT hK₀κ
  refine ⟨K₀, hK₀κ, hK₀O, hK₀f, _, sep_mem_of_definable ?_ hAT, ZFSet.sep_subset, hst,
    fun x hx s a hm ↦ ?_⟩
  · unfold Member Reads Puts
    generalize powersetIn (St hG B.index_top) (aleph1In M.carrier) = P,
      aleph1In M.carrier = O, two = b2 at *
    tvdef
  · obtain ⟨-, p, hp, t, ht, s', -, a', -, hm', hc, hpt⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨rfl, rfl⟩ := hφ.member_unique hm hm'
    exact ⟨p, hp, t, ht, hc, hpt⟩

/-- **Refinements for a constant level.** -/
theorem Reduct.exists_isRefinement_succ [Book.Ccc B]
    (hM : IsNodeModel hG I d c) (hκ : κ ∈ aleph2In M.carrier)
    {hκ' : insert κ κ ∈ aleph2In M.carrier}
    (hR : Reduct hG I d c δ γ τ 𝒦 n i φ S F A (insert κ κ) hκ') (hl : IsLim κ)
    (hlev : ∀ x ∈ A, ∀ s a, Member φ x s a → HasLevel hG κ s)
    (he : S ∈ St hG (B.index_lt hκ)) :
    ∃ A₁ H, A₁ ⊆ A ∧ IsRefinement hG I d c δ τ 𝒦 n i φ A₁ H := by
  classical
  have hT := aleph1_st hG B.index_top
  have hOM := aleph1In_mem (M := M.carrier)
  have hκi := B.index_lt hκ
  have hsi := B.index_succ hκ
  have h1 := aleph1_st hG hκi
  have hN := ground_subset hG hκi
  have hO := hN hOM
  have h2 := two_mem (St hG hκi)
  have hκT := st_mono hG B.index_top hκi (B.index_subset hκi)
  have hsT := st_mono hG B.index_top hsi (B.index_subset hsi)
  have hφ := hR.family
  obtain ⟨H, hX, ⟨Hs, hHs, hHm⟩, hbit⟩ := hM.cohen κ hκ hl
  have hcoh := cohen_eq (M := M) h1
  have hQ := cohen_mem (N := St hG hκi)
  obtain ⟨Y, hY, hYt⟩ := hX.exists_table_of_injection (prod_mem aleph1In_mem aleph1In_mem)
    Sorted.hasInjectionIn_square hR.mem
  obtain ⟨Z, hZ, hZt⟩ := hX.exists_table_of_injection (finSubsetsIn_mem aleph1In_mem)
    (hasInjectionIn_finSubsetsIn aleph1In_mem aleph1In_mem isCardinalIn_aleph1In
      omega_subset_aleph1In (hasInjectionIn_refl aleph1In_mem)) hR.tests_mem
  rw [h1, finSubsetsIn_eq_of_subset hN hOM] at hZt
  have hHT := hsT hHs
  have hYT := hκT hY
  have hZT := hκT hZ
  have hOT := hκT hO
  have h2T := hκT h2
  have hH (p) (hp : p ∈ Hs) : p ∈ cohen M.carrier := hcoh ▸ hX.subset p ((hHm p).mp hp)
  obtain ⟨K₀, hK₀κ, hK₀O, hK₀f, A', hA'T, hA'A, hA'st, hA'm⟩ := hR.exists_finite_part hG hκ he
    hHs hHm hX.subset hY fun z hz ↦ (hYt.mem_iff z (h1.symm ▸ hR.subset hz)).mp hz
  have hK₀T := hκT hK₀κ
  obtain ⟨p₁, hp₁⟩ := hX.nonempty
  obtain ⟨p₀, hp₀, -, hdecide⟩ := exists_decide hX hK₀f (fun ξ hξ ↦ h1.symm ▸ hK₀O hξ) hp₁
  have hp₀κ := TransitiveModel.trans hQ (hX.subset p₀ hp₀)
  have hagree {p ξ j : ZFSet.{u}} (hp : p ∈ H) (hξ : ξ ∈ K₀) (h : ZFSet.pair ξ j ∈ p) :
      ZFSet.pair ξ j ∈ p₀ := by
    obtain ⟨i, -, hi⟩ := hdecide ξ hξ
    exact Bit.unique hX ⟨p, hp, h⟩ ⟨p₀, hp₀, hi⟩ ▸ hi
  -- Keep earlier witnesses whose support below the index lies in the common finite set.
  obtain ⟨C, hC, hCc, hCm⟩ := hM.blocks.exists_club_iff
  have hCκ := hN hC
  have hCT := hκT hCκ
  have hγ : γ ∈ aleph1In M.carrier := hT ▸ hφ.bound'
  have hγκ := hN (TransitiveModel.trans hOM hγ)
  have hγT := hκT hγκ
  let F' := ZFSet.pairSep (fun w t ↦ w ∈ C ∧ γ ∈ w ∧ ∃ p ∈ Hs, Puts Y K₀ p w t)
    (aleph1In M.carrier) (aleph1In M.carrier)
  have hFm {w t} : ZFSet.pair w t ∈ F' ↔ w ∈ aleph1In M.carrier ∧ t ∈ aleph1In M.carrier ∧
      w ∈ C ∧ γ ∈ w ∧ ∃ p ∈ Hs, Puts Y K₀ p w t := pair_mem_pairSep
  have hF' : F' ∈ St hG B.index_top := by
    refine pairSep_mem ?_ hOT hOT
    unfold Puts
    generalize two = b2 at *
    tvdef
  have hFF : F' ⊆ F := by
    intro z hz
    obtain ⟨w, -, t, -, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
    obtain ⟨hw, ht, -, -, p, hp, hpY, -⟩ := hFm.mp hz
    exact (hYt.mem_iff _ (h1.symm ▸ ZFSet.pair_mem_prod.mpr ⟨hw, ht⟩)).mpr ⟨p, (hHm p).mp hp, hpY⟩
  have hNT := ground_subset hG B.index_top
  obtain ⟨C₂, hC₂, hCc₂, hCm₂⟩ := exists_club_cohen (M := M) hNT hT CountableFiltration.pairs
    hHT hH hF' (R := fun p z ↦ ∃ w ∈ aleph1In M.carrier, ∃ t ∈ aleph1In M.carrier,
      z = ZFSet.pair w t ∧ Puts Y K₀ p w t) (by
        unfold Puts
        generalize aleph1In M.carrier = O, two = b2 at *
        tvdef) fun z hz ↦ by
      obtain ⟨w, hw, t, ht, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
      obtain ⟨-, -, -, -, p, hp, h⟩ := hFm.mp hz
      exact ⟨p, hp, w, hw, t, ht, rfl, h⟩
  obtain ⟨C₃, hC₃, hCc₃, hCm₃⟩ := exists_club_cohen (M := M) hNT hT CountableFiltration.finite
    hHT hH (hsT hR.tests_mem) (R := fun p z ↦ ZFSet.pair p z ∈ Z) (by tvdef) fun z hz ↦ by
      obtain ⟨p, hp, h⟩ := (hZt.mem_iff z (hR.tests.finite hz)).mp hz
      exact ⟨p, (hHm p).mpr hp, h⟩
  obtain ⟨w₀, hw₀, -⟩ := hR.stationary.2 _ (isClubIn_above zero_mem_aleph1).1
    (isClubIn_above zero_mem_aleph1).2
  have hw₀O := hR.stationary.1 hw₀
  have hst' := ((((hA'st.inter_club hCT ((isClubIn_congr hT).mpr hCc)).inter_club hC₂
    hCc₂).inter_club hC₃ hCc₃).inter_club (isClubIn_above hφ.bound').1
      (isClubIn_above hφ.bound').2).inter_club (isClubIn_above hw₀O).1 (isClubIn_above hw₀O).2
  have hA' := inter_mem (inter_mem (inter_mem (inter_mem (inter_mem hA'T hCT) hC₂) hC₃)
    (isClubIn_above hφ.bound').1) (isClubIn_above hw₀O).1
  refine Exists.imp (fun A₁ ↦ Exists.imp fun H ↦ And.imp_left fun h x hx ↦ ?_)
    (hR.exists_isRefinement hG (hκT he) hF' hFF hA' (fun x hx ↦ ?_) hst'
      (fun x hx s a hm ↦ ?_) fun x hx s a hm b hb hab ↦ ?_)
  · have := h hx
    simp only [ZFSet.mem_inter, ZFSet.mem_sep] at this
    exact hA'A this.1.1.1.1.1
  · simp only [ZFSet.mem_inter, ZFSet.mem_sep] at hx
    exact hA'A hx.1.1.1.1.1
  · simp only [ZFSet.mem_inter, ZFSet.mem_sep] at hx
    obtain ⟨⟨⟨⟨⟨hxA, h₁⟩, -⟩, -⟩, -, h₂⟩, -⟩ := hx
    obtain ⟨p, hp, t, ht, hc, hpt⟩ := hA'm x hxA s a hm
    exact ⟨t, hc, hFm.mpr ⟨(hφ.at_top hG hm).1, ht, h₁, h₂, p, hp, hpt⟩⟩
  simp only [ZFSet.mem_inter, ZFSet.mem_sep] at hx
  obtain ⟨⟨⟨⟨⟨hxA', hx₁⟩, hx₂⟩, hx₃⟩, -, -⟩, -, hwx⟩ := hx
  have hxA := hA'A hxA'
  obtain ⟨hxO, haO, hsa, -, -, hthin⟩ := hφ.at_top hG hm
  have hsO : s ⊆ aleph1In M.carrier := fun _ hz ↦ mem_aleph1_trans (hsa hz) haO
  have hbO : b ∈ aleph1In M.carrier := (ZFSet.mem_insert_iff.mp hb).elim (· ▸ haO)
    (mem_aleph1_trans · haO)
  have hls := hlev x hxA s a hm
  have hsκ := (hls.mem hG hsO hκi).2
  have hxκ := hN (TransitiveModel.trans hOM hxO)
  have hbκ := hN (TransitiveModel.trans hOM hbO)
  have hsbκ := inter_mem hsκ hbκ
  obtain ⟨ρ, hρi, hρ, hlρ⟩ := exists_hasLevel hG (inter_sub hsO) hκi hl hsbκ
  rcases hρ with hρ | rfl
  · obtain ⟨s₀, a₀, hm₀⟩ := hφ.exists_member (hR.index_subset hw₀)
    exact .inl ⟨w₀, hwx, s₀, a₀, hm₀, ρ, B.index_subset hκi hρ, κ, hκ, hlρ,
      hlev w₀ hw₀ s₀ a₀ hm₀, hρ⟩
  right
  have hτκ := hN hR.tests.mem
  have hbelow {m} (hm : m ∈ ZFSet.omega.{u}) (h : place d b m ∈ x) : b ∈ x :=
    (hCm x hx₁ b hbO m (ZFSet.mem_insert_of_mem _ hm)).mp h
  have hnot (h : δ = aleph1In M.carrier) (hb : b ∈ x) : False :=
    ZFSet.mem_irrefl _ (hab b hb (h ▸ hbO))
  -- Each first difference can be witnessed with the fixed part of a condition omitted.
  let R (r L : ZFSet.{u}) : Prop :=
    (∃ w ∈ x, ∃ t ∈ x, w ∈ C ∧ γ ∈ w ∧
      (∃ p ∈ cohen (St hG hκi), Puts Y K₀ p w t ∧ (∀ z ∈ p, z ∈ p₀ ∨ z ∈ r)) ∧
      ∃ q ∈ w, q ∈ τ ∧ Diverges S t (s ∩ b) q ∧ L = {q}) ∨ (ZFSet.pair r L ∈ Z ∧ L ⊆ x)
  refine splits_of_rule hG hM hκ hX hbit hbO (fun _ hz ↦ (ZFSet.mem_inter.mp hz).2) hlρ
    (R := R) ?_ (fun L h ↦ h.mem_fin hR.tests hxO hbO hab) ?_ ?_
  · unfold R Puts Diverges
    generalize s ∩ b = s₀, cohen (St hG hκi) = Q, two = b2 at *
    tvdef [DefTerm.singleton]
  · rintro L (⟨w, hw, t, ht, hwt, q, hq, hqτ, hdiv, rfl⟩ | ⟨hL, hlx⟩)
    · obtain ⟨hwO, -, hwC, hγw, -⟩ := hFm.mp hwt
      obtain ⟨p, hp, ⟨w', -, t', -, heq, hpt⟩, hpv⟩ := hCm₂ x hx₂ _
        (ZFSet.pair_mem_prod.mpr ⟨hw, ht⟩) hwt
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      have hpH := (hHm p).mp hp
      have hqb := hab q (mem_aleph1In_trans hxO hq hw) (hR.tests.subset hqτ)
      refine ⟨p \ p₀, mem_of_subset_cohen hX hpH (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1),
        .inl ⟨w, hw, t, ht, hwC, hγw, ⟨p, hX.subset p hpH, hpt, fun z hz ↦
          or_iff_not_imp_left.mpr fun h ↦ ZFSet.mem_sdiff.mpr ⟨hz, h⟩⟩, q, hq, hqτ,
          (Diverges.inter hqb hbO).mpr hdiv, rfl⟩, fun m hm j hj hr ↦ ?_⟩
      obtain ⟨hjp, hjn⟩ := ZFSet.mem_sdiff.mp hr
      have hbx := hbelow hm (hpv _ j hjp)
      rcases hthin with h | h
      · exact hnot h hbx
      have hbγ : b ⊆ γ := fun z hz ↦ h ((ZFSet.mem_insert_iff.mp hb).elim (· ▸ hz)
        (mem_aleph1In_trans haO hz ·))
      have hbw : b ∈ w := by
        rcases lt_trichotomy_aleph1 hbO hγ with h' | h' | h'
        · exact mem_aleph1In_trans hwO h' hγw
        · exact h' ▸ hγw
        · exact (ZFSet.mem_irrefl _ (hbγ h')).elim
      exact hjn (hagree hpH (hpt.2 _ ((hCm w hwC b hbO m
        (ZFSet.mem_insert_of_mem _ hm)).mpr hbw) j hj hjp) hjp)
    · have hfin := ((mem_finSubsetsIn_iff hOM).mp (hR.tests.finite hL)).2
      obtain ⟨p, hp, hpL, hpv⟩ := hCm₃ x hx₃ L
        ((mem_finSubsetsIn_iff (trans hOM hxO)).mpr ⟨hlx, hfin⟩) hL
      exact ⟨p, (hHm p).mp hp, .inr ⟨hpL, hlx⟩, fun m hm j _ hr ↦
        hnot (hR.tests.full hL) (hbelow hm (hpv _ j hr))⟩
  · rintro L hL r hr (⟨w, hw, t, ht, hwC, hγw, ⟨p, -, hpt, hpr⟩, q, hq, hqτ, hdiv, rfl⟩ |
      ⟨hrL, hlx⟩)
    · obtain ⟨h, hh, h₁, h₂⟩ := hX.directed p₀ hp₀ r hr
      have h₁ := (pair_mem_pairSep.mp h₁).2.2
      have h₂ := (pair_mem_pairSep.mp h₂).2.2
      have hpH := mem_of_subset_cohen hX hh (q := p) fun z hz ↦ (hpr z hz).elim (h₁ ·) (h₂ ·)
      have hqb := hab q (mem_aleph1In_trans hxO hq hw) (hR.tests.subset hqτ)
      exact .inl ⟨w, hw, t, ht, hFm.mpr ⟨mem_aleph1_trans hw hxO, mem_aleph1_trans ht hxO,
        hwC, hγw, p, (hHm p).mpr hpH, hpt⟩, q, hq, hqτ, (Diverges.inter hqb hbO).mp hdiv, rfl⟩
    · have hf := ((mem_finSubsetsIn_iff (trans hOM hbO)).mp hL).2
      exact .inr ⟨(hZt.mem_iff L ((mem_finSubsetsIn_iff hOM).mpr
        ⟨fun _ hz ↦ mem_aleph1_trans (hlx hz) hxO, hf⟩)).mpr ⟨r, hr, hrL⟩, hlx⟩

end TopologyByExample.Forcing.EfimovTree
