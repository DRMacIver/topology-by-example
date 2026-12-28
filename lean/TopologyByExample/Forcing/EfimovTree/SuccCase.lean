/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.EfimovTree.Refine
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Families with constant level

Suppose that all members of a family have the level `κ`, and that the family has been replaced by a
set `F` of the stage after `κ`. This stage is an extension of the stage `κ` by finite partial
functions. On a stationary set the conditions which put the members into `F` have the same finite
part below their indices, and this part is decided by one condition of the generic filter. The other
parts do not mention the blocks of the nodes, so the new reals split the drops, and the family has a
refinement.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EfimovTree

open TransitiveModel Book CccPrecaliber IndependentSplitting Runs

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {I d c γ δ κ a b s s' t w D D' e i n q x φ ρ F A : ZFSet.{u}}

/-- For almost all `x` a place belongs to `x` only if its block does. -/
theorem exists_club_blocks {N : Set ZFSet.{u}} [TransitiveModel N] (hd : IsBlocks N d) :
    ∃ C ∈ N, IsClubIn N C ∧ ∀ x ∈ C, ∀ b ∈ aleph1In N, ∀ n ∈ ZFSet.omega.{u},
      place d b n ∈ x → b ∈ x := by
  have hO := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hdN := hd.mem
  have hn' {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :
      n ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}) := ZFSet.mem_insert_of_mem _ hn
  obtain ⟨C, hC, hCc, hCm⟩ := exists_club_closed (M := N) (R := fun ξ β ↦ ∀ b ∈ aleph1In N,
    ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair b n) ξ ∈ d → b = β) (by tvdef) fun ξ hξ ↦ by
      by_cases h : ∃ b ∈ aleph1In N, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair b n) ξ ∈ d
      · obtain ⟨b, hb, n, hn, h⟩ := h
        exact ⟨b, hb, fun b' _ n' _ h' ↦ (ZFSet.pair_inj.mp (hd.inj _ _ _ h' h)).1⟩
      · exact ⟨∅, zero_mem_aleph1, fun b hb n hn h' ↦ (h ⟨b, hb, n, hn, h'⟩).elim⟩
  refine ⟨C, hC, hCc, fun x hx b hb n hn h ↦ ?_⟩
  obtain ⟨β, hβ, -, β', hβ', h'⟩ := (hCm x hx).2 _ h
  exact h' b hb n hn ((hd.pair_iff hb (hn' hn)).mpr rfl) ▸ mem_aleph1In_trans (hCc.1 hx) hβ' hβ

/-- The drops depend only on the part of the branch below a bound of the places. -/
theorem drops_inter (hx : x ∈ aleph1In M.carrier) (hb : b ∈ aleph1In M.carrier)
    (h : ∀ q ∈ x, q ∈ δ → q ∈ b) : Drops δ w s' D' x (s ∩ b) q ↔ Drops δ w s' D' x s q := by
  refine and_congr_right fun hqx ↦ and_congr_right fun hqδ ↦ ?_
  have hqb := h q hqx hqδ
  have hm {z : ZFSet.{u}} (hz : z ∈ b) : z ∈ s ∩ b ↔ z ∈ s :=
    ZFSet.mem_inter.trans (and_iff_left hz)
  have _ := hx
  refine or_congr (and_congr_right fun _ ↦ and_congr (iff_congr (hm hqb) Iff.rfl)
    (forall₂_congr fun z hz ↦ iff_congr (hm (mem_aleph1In_trans hb hz hqb)) Iff.rfl))
      (and_congr_right fun he ↦ and_congr_right fun hw ↦ forall₂_congr fun z hz ↦
        iff_congr (hm (mem_aleph1In_trans hb (he ▸ hw z hz) hqb)) Iff.rfl)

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

variable (hG : IsGeneric (B.poset B.index_top) G)

/-- The condition `p` puts `(w, t)` into the set with table `Y`, and its places below `w` belong to
`K`. -/
def Puts (Y K p w t : ZFSet.{u}) : Prop :=
  ZFSet.pair p (ZFSet.pair w t) ∈ Y ∧ ∀ ξ ∈ w, ∀ j ∈ two, ZFSet.pair ξ j ∈ p → ξ ∈ K

/-- On a stationary set the conditions which put the members of the family into `F` have their
places below the indices in one finite set. -/
theorem Reduct.exists_finite_part (hκ : κ ∈ aleph2In M.carrier)
    {hκ' : insert κ κ ∈ aleph2In M.carrier}
    (hR : Reduct hG I d c δ γ n i φ e F A (insert κ κ) hκ') (he : e ∈ St hG (B.index_lt hκ))
    {H : Set ZFSet.{u}} {Hs Y : ZFSet.{u}} (hHs : Hs ∈ St hG (B.index_succ hκ))
    (hHm : ∀ p, p ∈ Hs ↔ p ∈ H) (hH : ∀ p ∈ H, p ∈ cohen (St hG (B.index_lt hκ)))
    (hY : Y ∈ St hG (B.index_lt hκ))
    (hYF : ∀ z ∈ F, ∃ p ∈ H, ZFSet.pair p z ∈ Y) :
    ∃ K ∈ St hG (B.index_lt hκ), K ⊆ aleph1In M.carrier ∧ {ξ | ξ ∈ K}.Finite ∧
      ∃ A' ∈ St hG B.index_top, A' ⊆ A ∧ IsStationaryIn (St hG B.index_top) A' ∧
        ∀ x ∈ A', ∀ s a D, Member φ x s a D → ∃ p ∈ Hs, ∃ t ∈ aleph1In M.carrier,
          CodeOf e s a D t ∧ Puts Y K p x t := by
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
  have hmO {x s a D : ZFSet.{u}} (hm : Member φ x s a D) : a ∈ aleph1In M.carrier ∧
      D ∈ aleph1In M.carrier ∧ s ∈ powersetIn (St hG B.index_top) (aleph1In M.carrier) := by
    obtain ⟨-, h₂, h₃, h₄, h₅, -⟩ := hφ.member hm
    rw [hT] at h₃ h₄
    exact ⟨h₃, h₄, (mem_powersetIn hOT).mpr ⟨h₂, fun z hz ↦ mem_aleph1_trans (h₅ hz) h₃⟩⟩
  generalize powersetIn (St hG B.index_top) (aleph1In M.carrier) = P at *
  obtain ⟨K₀, hK₀, hst⟩ := hR.stationary.press_finite hAT (R := fun K x ↦ ∃ p ∈ Hs,
    ∃ t ∈ aleph1In M.carrier, ∃ s ∈ P, ∃ a ∈ aleph1In M.carrier, ∃ D ∈ aleph1In M.carrier,
      Member φ x s a D ∧ CodeOf e s a D t ∧ Puts Y K p x t) (by
        unfold Member CodeOf Puts
        generalize aleph1In M.carrier = O, two = b2 at *
        tvdef) fun x hx ↦ by
    obtain ⟨s, a, D, hm⟩ := hφ.exists_member (hR.index_subset hx)
    obtain ⟨h₂, h₃, h₄⟩ := hmO hm
    obtain ⟨t, hc, ht⟩ := hR.follows x hx s a D hm
    obtain ⟨p, hp, hpY⟩ := hYF _ ht
    obtain ⟨K, hK, hKm⟩ := exists_mem_finSubsetsIn (M := St hG B.index_top) aleph1In_mem
      (S := {ξ | ξ ∈ x ∧ ∃ j, ZFSet.pair ξ j ∈ p}) ((finite_dom_cohen (hH p hp)).subset
        fun _ h ↦ h.2) fun ξ hξ ↦ mem_aleph1_trans hξ.1 (hR.stationary.1 hx)
    exact ⟨K, hK, fun ξ hξ ↦ ((hKm ξ).mp hξ).1, p, (hHm p).mpr hp, t,
      (ZFSet.pair_mem_prod.mp (hR.subset ht)).2, s, h₄, a, h₂, D, h₃, hm, hc, hpY,
        fun ξ hξ j _ h ↦ (hKm ξ).mpr ⟨hξ, j, h⟩⟩
  have hK₀f := finite_of_mem_finSubsetsIn aleph1In_mem hK₀
  have hK₀O : K₀ ⊆ aleph1In M.carrier := hT ▸ subset_of_mem_finSubsetsIn aleph1In_mem hK₀
  have hK₀κ : K₀ ∈ St hG hκi := mem_of_mem_finSubsetsIn hO (mem_finSubsetsIn_of_finite hO hK₀f hK₀O)
  have hK₀T := hκT hK₀κ
  refine ⟨K₀, hK₀κ, hK₀O, hK₀f, _, sep_mem_of_definable ?_ hAT, ZFSet.sep_subset, hst,
    fun x hx s a D hm ↦ ?_⟩
  · unfold Member CodeOf Puts
    generalize aleph1In M.carrier = O, two = b2 at *
    tvdef
  · obtain ⟨-, p, hp, t, ht, s', -, a', -, D', -, hm', hc, hpt⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨rfl, rfl, rfl⟩ := hφ.member_unique hm hm'
    exact ⟨p, hp, t, ht, hc, hpt⟩

/-- **Refinements for a constant level.** -/
theorem Reduct.exists_isRefinement_succ (hM : IsNodeModel hG I d c) (hκ : κ ∈ aleph2In M.carrier)
    {hκ' : insert κ κ ∈ aleph2In M.carrier}
    (hR : Reduct hG I d c δ γ n i φ e F A (insert κ κ) hκ') (hl : IsLim κ)
    (hlev : ∀ x ∈ A, ∀ s a D, Member φ x s a D → HasLevel hG κ s)
    (he : e ∈ St hG (B.index_lt hκ)) :
    ∃ A₁ H, A₁ ⊆ A ∧ IsRefinement hG I d c δ n i φ A₁ H := by
  classical
  have hT := aleph1_st hG B.index_top
  have hOM := aleph1In_mem (M := M.carrier)
  have hκi := B.index_lt hκ
  have hsi := B.index_succ hκ
  have h1 := aleph1_st hG hκi
  have hN := ground_subset hG hκi
  have hO := hN hOM
  have hP := powersetIn_mem hO
  have h2 := two_mem (St hG hκi)
  have hφ := hR.family
  have hκT := st_mono hG B.index_top hκi (B.index_subset hκi)
  have hsT := st_mono hG B.index_top hsi (B.index_subset hsi)
  have hsO {x s a D : ZFSet.{u}} (hm : Member φ x s a D) : s ⊆ aleph1In M.carrier := fun z hz ↦
    hT ▸ mem_aleph1_trans ((hφ.member hm).2.2.2.2.1 hz) (hφ.member hm).2.2.1
  have hsm (x) (hx : x ∈ A) (s a D) (hm : Member φ x s a D) : s ∈ St hG hκi :=
    ((hlev x hx s a D hm).mem hG (hsO hm) hκi).2
  obtain ⟨H, hX, ⟨Hs, hHs, hHm⟩, hbit⟩ := hM.cohen κ hκ hl
  have hcoh := cohen_eq (M := M) h1
  have hQ := cohen_mem (N := St hG hκi)
  obtain ⟨Y, hY, hYt⟩ := hX.exists_table_of_injection (prod_mem aleph1In_mem aleph1In_mem)
    hasInjectionIn_square hR.mem
  have hHT := hsT hHs
  have hYT := hκT hY
  have heT := hκT he
  have hOT := hκT hO
  have h2T := hκT h2
  have hPT := hκT hP
  have hφT := hφ.mem
  have hAT := hR.index_mem
  have hpO {p ξ j : ZFSet.{u}} (hp : p ∈ cohen (St hG hκi)) (h : ZFSet.pair ξ j ∈ p) :
      ξ ∈ aleph1In M.carrier ∧ j ∈ two :=
    h1 ▸ ZFSet.pair_mem_prod.mp ((mem_cohen.mp hp).2.1 h)
  have hsubH {p q : ZFSet.{u}} (hp : p ∈ H) (hq : q ⊆ p) : q ∈ H := mem_of_subset_cohen hX hp hq
  generalize hPe : powersetIn (St hG hκi) (aleph1In M.carrier) = P at *
  have hmO {x s a D : ZFSet.{u}} (hx : x ∈ A) (hm : Member φ x s a D) : x ∈ aleph1In M.carrier ∧
      a ∈ aleph1In M.carrier ∧ D ∈ aleph1In M.carrier ∧ s ∈ P := by
    obtain ⟨h₁, h₂, h₃, h₄, h₅, -⟩ := hφ.member hm
    rw [hT] at h₁ h₃ h₄
    exact ⟨h₁, h₃, h₄, hPe ▸ (mem_powersetIn hO).mpr ⟨hsm x hx s a D hm, hsO hm⟩⟩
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
  -- the reduced set of pairs
  obtain ⟨C₁, hC₁, hCc₁, hCm₁⟩ := hM.blocks.exists_club
  have hC₁κ := hN hC₁
  have hC₁T := hκT hC₁κ
  have hγ : γ ∈ aleph1In M.carrier := hT ▸ hφ.bound'
  have hγκ := hN (TransitiveModel.trans hOM hγ)
  have hγT := hκT hγκ
  have hFm {w t : ZFSet.{u}} := pair_mem_pairSep (a := w) (b := t) (A := aleph1In M.carrier)
    (B := aleph1In M.carrier) (R := fun w t ↦ w ∈ C₁ ∧ γ ∈ w ∧ ∃ p ∈ Hs, Puts Y K₀ p w t)
  have hFs := Filling.pairSep_subset (A := aleph1In M.carrier) (B := aleph1In M.carrier)
    (R := fun w t ↦ w ∈ C₁ ∧ γ ∈ w ∧ ∃ p ∈ Hs, Puts Y K₀ p w t)
  have hF' : ZFSet.pairSep (fun w t ↦ w ∈ C₁ ∧ γ ∈ w ∧ ∃ p ∈ Hs, Puts Y K₀ p w t)
      (aleph1In M.carrier) (aleph1In M.carrier) ∈ St hG B.index_top := by
    refine pairSep_mem ?_ hOT hOT
    unfold Puts
    generalize two = b2 at *
    tvdef
  generalize ZFSet.pairSep (fun w t ↦ w ∈ C₁ ∧ γ ∈ w ∧ ∃ p ∈ Hs, Puts Y K₀ p w t)
      (aleph1In M.carrier) (aleph1In M.carrier) = F' at hFm hFs hF'
  have hFF : F' ⊆ F := by
    intro z hz
    obtain ⟨w, -, t, -, rfl⟩ := ZFSet.mem_prod.mp (hFs hz)
    obtain ⟨hw, ht, -, -, p, hp, hpY, -⟩ := hFm.mp hz
    exact (hYt.mem_iff _ (h1.symm ▸ ZFSet.pair_mem_prod.mpr ⟨hw, ht⟩)).mpr ⟨p, (hHm p).mp hp, hpY⟩
  obtain ⟨C₂, hC₂, hCc₂, hCm₂⟩ := exists_club_triples (N := St hG B.index_top) (Q := fun z v ↦
    ∃ w ∈ aleph1In M.carrier, ∃ t ∈ aleph1In M.carrier, ∃ y ∈ aleph1In M.carrier,
      z = ZFSet.pair w (ZFSet.pair t y) ∧ (ZFSet.pair w t ∈ F' → ∃ p ∈ Hs, Puts Y K₀ p w t ∧
        ∀ ξ ∈ aleph1In M.carrier, ∀ j ∈ two, ZFSet.pair ξ j ∈ p → ξ ∈ v)) (by
          unfold Puts
          generalize aleph1In M.carrier = O, two = b2 at *
          tvdef) fun w hw t ht y hy ↦ by
    rw [hT] at hw ht hy ⊢
    by_cases h : ZFSet.pair w t ∈ F'
    · obtain ⟨-, -, -, -, p, hp, h⟩ := hFm.mp h
      have hpc := hX.subset p ((hHm p).mp hp)
      obtain ⟨v, hv, hb⟩ := exists_aleph1In_above_finite (M := M.carrier) (finite_dom_cohen hpc)
        fun ξ ⟨j, hj⟩ ↦ (hpO hpc hj).1
      exact ⟨v, hv, w, hw, t, ht, y, hy, rfl, fun _ ↦ ⟨p, hp, h, fun ξ _ j _ hj ↦ hb ξ ⟨j, hj⟩⟩⟩
    · exact ⟨∅, zero_mem_aleph1, w, hw, t, ht, y, hy, rfl, fun h' ↦ (h h').elim⟩
  obtain ⟨C₃, hC₃, hCc₃, hCm₃⟩ := exists_club_blocks hM.blocks
  have hC₃T := hκT (hN hC₃)
  obtain ⟨w₀, hw₀⟩ : ∃ w₀, w₀ ∈ A := by
    obtain ⟨h₁, h₂⟩ := isClubIn_above (M := St hG B.index_top) zero_mem_aleph1
    obtain ⟨w₀, h, -⟩ := hR.stationary.2 _ h₁ h₂
    exact ⟨w₀, h⟩
  have hw₀O := hR.stationary.1 hw₀
  have hst' := ((((hA'st.inter_club hC₁T ((isClubIn_congr hT).mpr hCc₁)).inter_club hC₂
    hCc₂).inter_club hC₃T ((isClubIn_congr hT).mpr hCc₃)).inter_club
      (isClubIn_above hφ.bound').1 (isClubIn_above hφ.bound').2).inter_club
        (isClubIn_above hw₀O).1 (isClubIn_above hw₀O).2
  have hA' := inter_mem (inter_mem (inter_mem (inter_mem (inter_mem hA'T hC₁T) hC₂) hC₃T)
    (isClubIn_above hφ.bound').1) (isClubIn_above hw₀O).1
  refine Exists.imp (fun A₁ ↦ Exists.imp fun H ↦ And.imp_left fun h x hx ↦ ?_)
    (hR.exists_isRefinement hG hκ (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) he hF' hFF hA'
      (fun x hx ↦ ?_) hst' hsm (fun x hx s a D hm ↦ ?_) fun x hx s a D hm b hb hab ↦ ?_)
  · have := h hx
    simp only [ZFSet.mem_inter, ZFSet.mem_sep] at this
    exact hA'A this.1.1.1.1.1
  · simp only [ZFSet.mem_inter, ZFSet.mem_sep] at hx
    exact hA'A hx.1.1.1.1.1
  · simp only [ZFSet.mem_inter, ZFSet.mem_sep] at hx
    obtain ⟨⟨⟨⟨⟨hxA, h₁⟩, -⟩, -⟩, -, h₂⟩, -⟩ := hx
    obtain ⟨p, hp, t, ht, hc, hpt⟩ := hA'm x hxA s a D hm
    exact ⟨t, hc, hFm.mpr ⟨(hmO (hA'A hxA) hm).1, ht, h₁, h₂, p, hp, hpt⟩⟩
  simp only [ZFSet.mem_inter, ZFSet.mem_sep] at hx
  obtain ⟨⟨⟨⟨⟨hxA', hx₁⟩, hx₂⟩, hx₃⟩, -, hγx⟩, -, hwx⟩ := hx
  have hxA := hA'A hxA'
  obtain ⟨hxO, haO, hDO, hsP⟩ := hmO hxA hm
  obtain ⟨-, -, -, -, hsa, -, hthin⟩ := hφ.member hm
  have hbO : b ∈ aleph1In M.carrier := (ZFSet.mem_insert_iff.mp hb).elim (· ▸ haO)
    (mem_aleph1_trans · haO)
  have hls := hlev x hxA s a D hm
  have hsκ := hsm x hxA s a D hm
  have hxκ := hN (TransitiveModel.trans hOM hxO)
  have hbκ := hN (TransitiveModel.trans hOM hbO)
  have hsbκ := inter_mem hsκ hbκ
  obtain ⟨ρ, hρi, hρ, hlρ⟩ := exists_hasLevel hG (inter_sub (hsO hm)) hκi hl hsbκ
  rcases hρ with hρ | rfl
  · obtain ⟨s₀, a₀, D₀, hm₀⟩ := hφ.exists_member (hR.index_subset hw₀)
    exact .inl ⟨w₀, hwx, s₀, a₀, D₀, hm₀, ρ, B.index_subset hκi hρ, κ, hκ, hlρ,
      hlev w₀ hw₀ s₀ a₀ D₀ hm₀, hρ⟩
  right
  rw [hPe]
  have hδκ : δ ∈ St hG hκi := by
    rcases ZFSet.mem_insert_iff.mp hφ.bound with h | h
    · exact h ▸ hT ▸ hO
    · exact hN (TransitiveModel.trans hOM (hT ▸ h))
  have hdκ := hN hM.blocks.mem
  -- the table of the drops
  let R (r q : ZFSet.{u}) : Prop := ∃ w ∈ x, ∃ t ∈ x, w ∈ C₁ ∧ γ ∈ w ∧
    (∃ p ∈ cohen (St hG hκi), Puts Y K₀ p w t ∧ (∀ z ∈ p, z ∈ p₀ ∨ z ∈ r)) ∧
      (∀ m ∈ ZFSet.omega.{u}, ∀ ξ ∈ aleph1In M.carrier, ∀ j ∈ two,
        ZFSet.pair (ZFSet.pair b m) ξ ∈ d → ZFSet.pair ξ j ∉ r) ∧
          ∃ s' ∈ P, ∃ a' ∈ aleph1In M.carrier, ∃ D' ∈ aleph1In M.carrier, CodeOf e s' a' D' t ∧
            (∀ z ∈ s', z ∈ a') ∧ Drops δ w s' D' x (s ∩ b) q
  have hKm {r q : ZFSet.{u}} := pair_mem_pairSep (a := r) (b := q)
    (A := cohen (St hG hκi)) (B := b) (R := R)
  have hω {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega.{u}) :
      m ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}) := ZFSet.mem_insert_of_mem _ hm
  refine splits_of_table hG hM hκ hX hbit hbO (fun z hz ↦ (ZFSet.mem_inter.mp hz).2) hlρ
    (K := ZFSet.pairSep R (cohen (St hG hκi)) b) (pairSep_mem ?_ hQ hbκ) (fun r q h ↦ ?_)
      fun q ↦ ⟨fun h ↦ ?_, fun ⟨r, hr, h⟩ ↦ ?_⟩
  · unfold R CodeOf Puts Drops
    generalize s ∩ b = s₀, cohen (St hG hκi) = Q, aleph1In M.carrier = O, two = b2 at *
    tvdef
  · obtain ⟨hr, hq, w, -, t, -, -, -, -, h, -⟩ := hKm.mp h
    refine ⟨hcoh ▸ hr, hq, fun m hm j hj ↦ ?_⟩
    obtain ⟨h₁, h₂⟩ := hpO hr hj
    exact h m hm _ h₁ j h₂ ((hM.blocks.pair_iff hbO (hω hm)).mpr rfl) hj
  · obtain ⟨w, hw, t, ht, hwt, s', hs', a', ha', D', hD', hc', hsa', hdr⟩ := h
    obtain ⟨hwO, htO, hwC, hγw, -⟩ := hFm.mp hwt
    obtain ⟨v, hv, w', -, t', -, y, -, h, h'⟩ := hCm₂ x hx₂ w hw t ht t ht
    obtain ⟨rfl, h₀⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h₀
    obtain ⟨p, hp, hpt, hpv⟩ := h' hwt
    have hpH := (hHm p).mp hp
    have hpc := hX.subset p hpH
    let r := ZFSet.sep (fun z ↦ z ∉ p₀) p
    have hrH : r ∈ H := hsubH hpH ZFSet.sep_subset
    refine ⟨r, hrH, hKm.mpr ⟨hX.subset r hrH, hab q hdr.1 hdr.2.1, w, hw, t, ht, hwC, hγw,
      ⟨p, hpc, hpt, fun z hz ↦ or_iff_not_imp_left.mpr fun h ↦ ZFSet.mem_sep.mpr ⟨hz, h⟩⟩,
        fun m hm' ξ hξ j hj hd hr ↦ ?_, s', hs', a', ha', D', hD', hc', hsa',
          (drops_inter hxO hbO hab).mpr hdr⟩⟩
    obtain ⟨hjp, hjn⟩ := ZFSet.mem_sep.mp hr
    have hξK : ξ ∉ K₀ := fun h ↦ hjn (hagree hpH h hjp)
    obtain rfl := (hM.blocks.pair_iff hbO (hω hm')).mp hd
    have hbx := hCm₃ x hx₃ b hbO m hm' (mem_aleph1In_trans hxO (hpv _ hξ j hj hjp) hv)
    rcases hthin with h | h
    · exact ZFSet.mem_irrefl _ (hab b hbx (h ▸ hT ▸ hbO))
    · have hbγ : b ⊆ γ := fun z hz ↦ h ((ZFSet.mem_insert_iff.mp hb).elim (· ▸ hz)
        (mem_aleph1In_trans haO hz ·))
      have hbw : b ∈ w := by
        rcases lt_trichotomy_aleph1 hbO hγ with h' | h' | h'
        · exact mem_aleph1In_trans hwO h' hγw
        · exact h' ▸ hγw
        · exact (ZFSet.mem_irrefl _ (hbγ h')).elim
      exact hξK (hpt.2 _ ((hCm₁ w hwC m (hω hm')).2 b hbw) j hj hjp)
  · obtain ⟨-, -, w, hw, t, ht, hwC, hγw, ⟨p, hp, hpt, hpr⟩, -, s', hs', a', ha', D', hD', hc',
      hsa', hdr⟩ := hKm.mp h
    obtain ⟨h, hh, h₁, h₂⟩ := hX.directed p₀ hp₀ r hr
    have h₁ := (pair_mem_pairSep.mp h₁).2.2
    have h₂ := (pair_mem_pairSep.mp h₂).2.2
    have hpH := hsubH hh fun z hz ↦ (hpr z hz).elim (h₁ ·) (h₂ ·)
    exact ⟨w, hw, t, ht, hFm.mpr ⟨mem_aleph1_trans hw hxO, mem_aleph1_trans ht hxO, hwC, hγw, p,
      (hHm p).mpr hpH, hpt⟩, s', hs', a', ha', D', hD', hc', hsa',
        (drops_inter hxO hbO hab).mp hdr⟩

end TopologyByExample.Forcing.EfimovTree
