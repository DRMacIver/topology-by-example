/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LabelledCovering.Fresh
public import TopologyByExample.Forcing.IndependentSplitting.CohenStep
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# The covering property with labels at limit stages

The covering property with labels at all late stages below a limit gives this property at the limit.
It also holds for the data along a branch whose levels are unbounded in the limit, and it is kept by
the next stage if this stage adds new reals.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting.Labelled

open Forcing Forcing.TransitiveModel Forcing.Book CccPrecaliber

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {α a b p q s r d c e h i δ n w ξ F v ζ E Z U L O : ZFSet.{u}}

/-- A relation between countable ordinals and labels has one table in the ground model for all
earlier stages. -/
theorem exists_ground_label_table (hG : IsGeneric (B.poset B.index_top) G)
    (hZ : IsLabels M.carrier Z U) (hα : B.Index α) (hL : L ∈ St hG hα) :
    ∃ E ∈ M.carrier, ∀ P : ZFSet.{u}, IsTable P (fsIterLe M.carrier B.f α) (B.res G α)
      (ZFSet.prod (aleph1In M.carrier) Z) L E := by
  obtain ⟨E, hE, hmono, hEm⟩ := exists_decisions M _ (res_gen hG hα) hL
    (prod_mem (aleph1In_mem (M := M.carrier)) hZ.mem)
  exact ⟨E, hE, fun P ↦ ⟨fun p _ q _ i h h' ↦ hmono p q i h h', hEm⟩⟩

/-- The covering property with labels at all late stages below a limit gives this property at the
limit. -/
theorem limit_labelledCoveringIn (hG : IsGeneric (B.poset B.index_top) G)
    (hZ : IsLabels M.carrier Z U) (hα : α ∈ aleph2In M.carrier) (hl : IsLim α) (hζ : ζ ∈ α)
    (hi : IsIndexing (aleph1In M.carrier) e) (he : e ∈ M.carrier)
    (hh : h ∈ St hG (B.index_of_mem (B.index_lt hα) hζ))
    (hc : ∀ (ξ : ZFSet.{u}) (hξ : ξ ∈ α), ζ ∈ ξ →
      LabelledCoveringIn (St hG (B.index_of_mem (B.index_lt hα) hξ)) Z U e h) :
    LabelledCoveringIn (St hG (B.index_lt hα)) Z U e h := by
  intro L hL hLs hS
  have hα' := B.index_lt hα
  have hN := ground_subset hG hα'
  obtain ⟨i, hiM, hif, hii⟩ := exists_stage_injection hα
  obtain ⟨E, hE, hT⟩ := exists_ground_label_table hG hZ hα' hL
  have hE' := hN hE
  have hZN := hN hZ.mem
  have h1 := aleph1_st hG hα'
  obtain ⟨ξ, hξ, hζξ, hs⟩ := exists_reflect hG hα hl hζ hiM hif hii
    (Φ := fun p γ ↦ ∃ y ∈ Z, ZFSet.pair p (ZFSet.pair γ y) ∈ E) (by tvdef)
      (near_mem hZN hL (empty_mem _)) hS fun γ hγ ↦ by
        obtain ⟨hγ, y, hy, h2, -⟩ := mem_near.mp hγ
        obtain ⟨p, hp, h3⟩ := ((hT ∅).mem_iff _
          (ZFSet.pair_mem_prod.mpr ⟨h1 ▸ hγ, hy⟩)).mp h2
        exact ⟨p, hp, y, hy, h3⟩
  have hξ' := B.index_of_mem hα' hξ
  have hsub := B.subset_of_mem hα' hξ
  have h2 := aleph1_st hG hξ'
  have ho := B.index_ordinal hξ'
  have hT' := hT (quot G hξ' α)
  have hNξ := ground_subset hG hξ'
  rw [← h2] at hT' hs hi hif
  exact hasGood_of_supports (isGenExt_quot hG hξ' hα' hsub)
    (hasSupports_quot hG hξ' hα' hsub hiM (h2 ▸ hif)) (hZ.up hNξ h2) (hc ξ hξ hζξ) hi (hNξ he)
      (st_mono hG hξ' _ (ho.isTransitive _ hζξ) hh) (hNξ hE) hT' (h2 ▸ hs)

/-! ### New branches -/

/-- The table of the ordinals with a label in the neighbourhood given by `O`. -/
noncomputable def tableNear (P A Z O E : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p δ ↦ ∃ y ∈ Z, (∀ n ∈ O, n ∉ y) ∧ ZFSet.pair p (ZFSet.pair δ y) ∈ E) P A

/-- The condition `q` forces some `δ` with a label in the neighbourhood given by `O`, and catches
the predecessors of `δ` up to the elements of `A`, except for those in `F`. -/
def CatchesAll (M : CTM.{u}) (α i E e d c F v Z O A q : ZFSet.{u}) : Prop :=
  ∃ δ ∈ aleph1In M.carrier, (∃ y ∈ Z, (∀ n ∈ O, n ∉ y) ∧ ZFSet.pair q (ZFSet.pair δ y) ∈ E) ∧
    ∃ a ∈ α, IsSup α i a δ ∧ ∃ w ∈ aleph1In M.carrier, ZFSet.pair a w ∈ q ∧
      ∃ k ∈ cohen M.carrier, ZFSet.pair w k ∈ c ∧ ∀ β ∈ A, β ∈ δ ∧
        ∀ η ∈ δ, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair δ η) n ∈ e →
          (∀ m ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair δ β) m ∈ e → m ∉ n) → η ∈ F ∨
            ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair (ZFSet.pair δ n) ξ ∈ d → ZFSet.pair ξ v ∈ k

theorem definable_catchesAll {N : Set ZFSet.{u}} [TransitiveModel N] {A : ZFSet.{u}}
    (hN : M.carrier ⊆ N) (hα : α ∈ N) (hi : i ∈ N) (hE : E ∈ N) (he : e ∈ N)
    (hd : d ∈ N) (hc : c ∈ N) (hF : F ∈ N) (hZ : Z ∈ N) (hO : O ∈ N) (hA : A ∈ N) (hv : v ∈ N) :
    Definable1 N (CatchesAll M α i E e d c F v Z O A) := by
  have h1 := definable_isSup hα hi
  have h2 := hN (aleph1In_mem (M := M.carrier))
  have h3 := hN (cohen_mem (N := M.carrier))
  have h4 := omega_mem (M := N)
  unfold CatchesAll
  generalize aleph1In M.carrier = O', cohen M.carrier = Q at *
  tvdef [h1]

theorem mem_tableNear {P A : ZFSet.{u}} : ZFSet.pair p δ ∈ tableNear P A Z O E ↔ p ∈ P ∧ δ ∈ A ∧
    ∃ y ∈ Z, (∀ n ∈ O, n ∉ y) ∧ ZFSet.pair p (ZFSet.pair δ y) ∈ E := Filling.pair_mem_pairSep

theorem ready_congr {E' : ZFSet.{u}} (hr : Ready M α i E e d c ζ F p δ)
    (h : ZFSet.pair p δ ∈ E') : Ready M α i E' e d c ζ F p δ := ⟨h, hr.2⟩

/-- A ready condition and a condition with small support have a common extension which catches all
predecessors up to the elements of a finite set. -/
theorem exists_catchesAll (hG : IsGeneric (B.poset B.index_top) G)
    (hi : IsIndexing (aleph1In M.carrier) e) (hd : IsBlocks M.carrier d) (hc : IsCohenCode M c)
    (hα : B.Index α) (hC : ∀ (a : ZFSet.{u}) (ha : a ∈ α), IsLim a →
      B.Good a ∧ CohenAt B c (B.index_subset hα ha)) (hξ : ξ ∈ α) (hζ : ζ ⊆ ξ)
    (hE : ∀ p ∈ fsDomain M.carrier α, ∀ q ∈ fsDomain M.carrier α, ∀ x, (B.poset hα).Le q p →
      ZFSet.pair p x ∈ E → ZFSet.pair q x ∈ E) (hv : v ∈ two)
    (hq : q ∈ quot G (B.index_of_mem hα hξ) α) (hp : p ∈ quot G (B.index_of_mem hα hξ) α)
    (hδ : δ ∈ aleph1In M.carrier)
    (hr : Ready M α i (tableNear (fsDomain M.carrier α) (aleph1In M.carrier) Z O E) e d c ζ F p δ)
    {A : ZFSet.{u}} (hA : {β | β ∈ A}.Finite) (hAδ : ∀ β ∈ A, β ∈ δ)
    (hqi : ∀ b ∈ dom q, ∃ η ∈ δ, ZFSet.pair b η ∈ i) (hξi : ∃ η ∈ δ, ZFSet.pair ξ η ∈ i) :
    ∃ q' ∈ quot G (B.index_of_mem hα hξ) α, (B.poset hα).Le q' q ∧
      CatchesAll M α i E e d c F v Z O A q' := by
  let E' := ZFSet.pairSep (fun p x ↦ x = δ ∧ ∃ y ∈ Z, (∀ n ∈ O, n ∉ y) ∧
    ZFSet.pair p (ZFSet.pair x y) ∈ E) (fsDomain M.carrier α) (aleph1In M.carrier)
  have hE' {p x : ZFSet.{u}} : ZFSet.pair p x ∈ E' ↔ p ∈ fsDomain M.carrier α ∧
      x ∈ aleph1In M.carrier ∧ x = δ ∧ ∃ y ∈ Z, (∀ n ∈ O, n ∉ y) ∧
        ZFSet.pair p (ZFSet.pair x y) ∈ E := Filling.pair_mem_pairSep
  obtain ⟨h1, h2, h3⟩ := mem_tableNear.mp hr.1
  -- the member of `A` with the largest number
  obtain ⟨β, hβ, hmax⟩ : ∃ β ∈ δ, ∀ β' ∈ A, idx e δ β' ≤ idx e δ β := by
    by_cases hne : {β | β ∈ A}.Nonempty
    · obtain ⟨β, hβ, hm⟩ := hA.exists_maximalFor (idx e δ) _ hne
      exact ⟨β, hAδ β hβ, fun β' hβ' ↦ (le_total _ _).elim id fun h ↦ hm hβ' h⟩
    · obtain ⟨η, hη, -⟩ := hξi
      exact ⟨η, hη, fun β' hβ' ↦ (hne ⟨β', hβ'⟩).elim⟩
  obtain ⟨q', hq', hle, δ', hδ', -, hqE, a, ha, hsup, w, hw, haw, k, hk, hwk, hcat⟩ :=
    Ready.exists_catches hG hi hd hc hα hC hξ hζ (E := E') (fun p hp q hq x hqp h ↦ by
      obtain ⟨-, h4, h5, y, hy, h6, h7⟩ := hE'.mp h
      exact hE'.mpr ⟨hq, h4, h5, y, hy, h6, hE p hp q hq _ hqp h7⟩) hv hq hp hδ
      (ready_congr hr (hE'.mpr ⟨h1, h2, rfl, h3⟩)) hβ hqi hξi
  obtain ⟨-, -, rfl, h4⟩ := hE'.mp hqE
  refine ⟨q', hq', hle, δ', hδ', h4, a, ha, hsup, w, hw, haw, k, hk, hwk, fun β' hβ' ↦
    ⟨hAδ β' hβ', fun η hη n hn h5 h6 ↦ hcat η hη n hn h5 fun m hm h7 h8 ↦ ?_⟩⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain rfl := (hi.pair_mem_iff hδ hβ).mp h7
  refine h6 _ (zfNat_mem_omega _) ((hi.pair_mem_iff hδ (hAδ β' hβ')).mpr rfl) ?_
  exact zfNat_mem_iff.mpr ((hmax β' hβ').trans_lt (zfNat_mem_iff.mp h8))

/-- The covering property with labels holds for the data along a branch whose levels are smaller
than the limit `α` and unbounded in `α`. -/
theorem newBranch_labelledCoveringIn (hG : IsGeneric (B.poset B.index_top) G)
    (hZ : IsLabels M.carrier Z U)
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
      (s ∩ δ) (r ∩ δ) → ξ ∈ a) : LabelledCoveringIn (St hG (B.index_lt hα)) Z U e h := by
  intro L hL hLs hS
  have hα' := B.index_lt hα
  have hN := ground_subset hG hα'
  have h1 := aleph1_st hG hα'
  have hZN := hN hZ.mem
  have hZ' := hZ.up hN h1
  have hO := hN (aleph1In_mem (M := M.carrier))
  obtain ⟨i, hiM, hif, hii⟩ := exists_stage_injection hα
  have hiF := isFunction_of_isFunc hif
  have hip {ξ : ZFSet.{u}} (hξ : ξ ∈ α) : ZFSet.pair ξ (apply i ξ) ∈ i :=
    pair_apply_mem hiF ((dom_eq_of_isFunc hif).symm ▸ hξ)
  have h0 : ∅ ∈ α := by
    obtain ⟨a, ha, -⟩ := hsmall ∅ zero_mem_aleph1
    rcases mem_or_eq_of_transitive (B := B) (b := ∅) hα' (fun x hx ↦ (ZFSet.notMem_empty x hx).elim)
      fun x hx ↦ (ZFSet.notMem_empty x hx).elim with h | h
    · exact h
    · exact (ZFSet.notMem_empty a (h ▸ ha)).elim
  obtain ⟨v, hv, T₀, hT₀, hT₀s, hT₀S, hvs⟩ := exists_stationary_side
    (near_mem hZN hL (empty_mem _)) hS hsα
  obtain ⟨C, hCN, hCc, hCa⟩ := exists_level_club hG hα hl hiM hif hii hs hr hsα hrα hsmall hlarge
  have hT := inter_mem hT₀ hCN
  have hTs := hT₀s.inter_club hCN hCc
  have hlev {δ : ZFSet.{u}} (hδ : δ ∈ T₀ ∩ C) := hCa δ (ZFSet.mem_inter.mp hδ).2
  -- the relation restricted to these ordinals
  let L₀ := ZFSet.pairSep (fun γ y ↦ γ ∈ T₀ ∩ C ∧ ZFSet.pair γ y ∈ L) (aleph1In M.carrier) Z
  have hL₀ : L₀ ∈ St hG hα' := pairSep_mem (by tvdef) hO hZN
  have hL₀m {γ y : ZFSet.{u}} : ZFSet.pair γ y ∈ L₀ ↔ γ ∈ aleph1In M.carrier ∧ y ∈ Z ∧
      γ ∈ T₀ ∩ C ∧ ZFSet.pair γ y ∈ L := Filling.pair_mem_pairSep
  obtain ⟨E, hE, hTE⟩ := exists_ground_label_table hG hZ hα' hL₀
  have hEN := hN hE
  have hD := fsDomain_mem (M := M.carrier) (B.index_mem hα')
  have hEm : ∀ p ∈ fsDomain M.carrier α, ∀ q ∈ fsDomain M.carrier α, ∀ x,
      (B.poset hα').Le q p → ZFSet.pair p x ∈ E → ZFSet.pair q x ∈ E :=
    (hTE (fsDomain M.carrier α)).mono
  let E₁ (O : ZFSet.{u}) := tableNear (fsDomain M.carrier α) (aleph1In M.carrier) Z O E
  have hE₁ {O : ZFSet.{u}} (hO : O ∈ M.carrier) : E₁ O ∈ M.carrier := by
    have hZM := hZ.mem
    exact pairSep_mem (by tvdef) hD aleph1In_mem
  obtain ⟨ζ, hζ, F, hF, T', hT', hT'T, hT's, hT'r⟩ := exists_ready hG hi he hd hc hα' hiM hif h0 hii
    hT hTs (hE₁ (empty_mem _)) (fun δ hδ ↦ by
      have hδ1 := h1 ▸ hTs.1 hδ
      obtain ⟨-, y, hy, h2, -⟩ := mem_near.mp (hT₀S (ZFSet.mem_inter.mp hδ).1)
      obtain ⟨p, hp, h3⟩ := ((hTE ∅).mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨hδ1, hy⟩)).mp
        (hL₀m.mpr ⟨hδ1, hy, hδ, h2⟩)
      exact ⟨p, hp, mem_tableNear.mpr ⟨hp.2, hδ1, y, hy, avoids_empty, h3⟩⟩)
    (fun p hp q hq x hqp h ↦ by
      obtain ⟨-, h4, y, hy, h5, h6⟩ := mem_tableNear.mp h
      exact mem_tableNear.mpr ⟨hq, h4, y, hy, h5, hEm p hp q hq _ hqp h6⟩)
    fun δ hδ ↦ let ⟨a, ha, h2, h3⟩ := hlev hδ; ⟨a, ha, h2.1, h3⟩
  have hFM := fin_mem aleph1In_mem hF
  have hg := gs_mem hG hα'
  have hrd {O : ZFSet.{u}} (hO : O ∈ M.carrier) := definable_ready hN (hN (B.index_mem hα'))
    (hN hiM) (hN (hE₁ hO)) (hN he) (hN hd.mem) (hN hc.mem) (trans (hN (B.index_mem hα')) hζ)
      (hN hFM)
  have hrd0 := hrd (empty_mem M.carrier)
  let L₁ := ZFSet.pairSep (fun γ y ↦ γ ∈ T' ∧ ∃ p ∈ gs (G := G) hα',
    ZFSet.pair p (ZFSet.pair γ y) ∈ E ∧ Ready M α i (E₁ ∅) e d c ζ F p γ) (aleph1In M.carrier) Z
  have hL₁ : L₁ ∈ St hG hα' := pairSep_mem (by tvdef [hrd0]) hO hZN
  have hL₁m {γ y : ZFSet.{u}} : ZFSet.pair γ y ∈ L₁ ↔ γ ∈ aleph1In M.carrier ∧ y ∈ Z ∧ γ ∈ T' ∧
      ∃ p ∈ gs (G := G) hα', ZFSet.pair p (ZFSet.pair γ y) ∈ E ∧
        Ready M α i (E₁ ∅) e d c ζ F p γ := Filling.pair_mem_pairSep
  have hden := exists_dense hZ' hL₁ (hT's.mono (fun δ hδ ↦ by
    obtain ⟨p, hp, hpr⟩ := hT'r δ hδ
    obtain ⟨-, hδ1, y, hy, -, h3⟩ := mem_tableNear.mp hpr.1
    exact mem_near.mpr ⟨h1.symm ▸ hδ1, y, hy, hL₁m.mpr ⟨hδ1, hy, hδ, p, (mem_gs hG hα').mpr hp, h3,
      hpr⟩, avoids_empty⟩) near_subset)
  obtain ⟨γ₁, hγ₁, -⟩ := hden.2 _ (isClubIn_above zero_mem_aleph1).1
    (isClubIn_above zero_mem_aleph1).2
  obtain ⟨-, y₁, -, hγy, hy₁⟩ := ZFSet.mem_sep.mp hγ₁
  have hEL {p δ y : ZFSet.{u}} (hp : p ∈ B.res G α) (hδ : δ ∈ aleph1In M.carrier) (hy : y ∈ Z)
      (h : ZFSet.pair p (ZFSet.pair δ y) ∈ E) : ZFSet.pair δ y ∈ L₀ :=
    ((hTE ∅).mem_iff _ (ZFSet.pair_mem_prod.mpr ⟨hδ, hy⟩)).mpr ⟨p, hp, h⟩
  refine ⟨F, h1.symm ▸ fin_up hN aleph1In_mem hF, γ₁, y₁, ?_, fun O hOU ha ↦ ?_⟩
  · obtain ⟨h2, h3, -, p, hp, h4, -⟩ := hL₁m.mp hγy
    exact (hL₀m.mp (hEL ((mem_gs hG hα').mp hp) h2 h3 h4)).2.2.2
  have hOM := trans hZ.nbhd_mem hOU
  obtain ⟨ξ, hξ, hζξ, hst⟩ := exists_reflect hG hα hl hζ hiM hif hii (hrd hOM)
    (near_mem hZN hL₁ (hN hOM)) (hy₁.stationary hOU ha) fun γ hγ ↦ by
      obtain ⟨-, y, hy, h2, h3⟩ := mem_near.mp hγ
      obtain ⟨h4, -, -, p, hp, h5, h6⟩ := hL₁m.mp h2
      have hp := (mem_gs hG hα').mp hp
      exact ⟨p, hp, ready_congr h6 (mem_tableNear.mpr ⟨hp.2, h4, y, hy, h3, h5⟩)⟩
  have hξ' := B.index_of_mem hα' hξ
  have hsub := B.subset_of_mem hα' hξ
  have hNξ := ground_subset hG hξ'
  have h2 := aleph1_st hG hξ'
  have hX := isGenExt_quot hG hξ' hα' hsub
  obtain ⟨p₀, hp₀⟩ := hX.nonempty
  rw [h1]
  refine joint_of_catch fun A hA hAO ↦ ?_
  obtain ⟨A', hA', hAm⟩ := exists_fin (aleph1In_mem (M := M.carrier)) hA hAO
  have hA'f := finite_of_mem_fin aleph1In_mem hA'
  refine Exists.elim (hX.meets_below (definable_catchesAll hNξ (hNξ (B.index_mem hα')) (hNξ hiM)
    (hNξ hE) (hNξ he) (hNξ hd.mem) (hNξ hc.mem) (hNξ hFM) (hNξ hZ.mem) (hNξ hOM)
      (hNξ (fin_mem aleph1In_mem hA')) (hNξ (trans (two_mem M.carrier) hv))) hp₀
        fun q hq _ ↦ ?_) ?_
  · have hqd := ((mem_quot hG hξ' hα' hsub).mp hq).1
    obtain ⟨γ, hγ, hb⟩ := exists_finite_bound (N := St hG hξ')
      ((((dom_finite hα' hqd).image (apply i)).insert (apply i ξ)).union hA) fun x hx ↦ by
        rcases hx with (rfl | ⟨b, hb, rfl⟩) | hx
        exacts [h2.symm ▸ apply_mem_codomain hif hξ,
          h2.symm ▸ apply_mem_codomain hif (dom_subset hα' hqd hb), h2.symm ▸ hAO x hx]
    obtain ⟨δ, hδ, hγδ⟩ := hst.2 _ (isClubIn_above hγ).1 (isClubIn_above hγ).2
    have hδ1 := hst.1 hδ
    have hγδ := (ZFSet.mem_sep.mp hγδ).2
    obtain ⟨-, p, hp, hpr, -⟩ := ZFSet.mem_sep.mp hδ
    have hbδ {x : ZFSet.{u}} (hx : x ∈ insert (apply i ξ) (apply i '' {b | b ∈ dom q}) ∪ A) :
        x ∈ δ := mem_trans_aleph1 hδ1 (hb x hx) hγδ
    exact exists_catchesAll hG hi hd hc hα' (fun a ha hal ↦
      hC a (B.index_subset hα' ha) ha hal) hξ ((B.index_ordinal hξ').isTransitive _ hζξ) hEm hv
        hq hp (h2 ▸ hδ1) hpr hA'f (fun β hβ ↦ hbδ (.inr ((hAm β).mp hβ)))
          (fun b hbq ↦ ⟨_, hbδ (.inl (.inr ⟨b, hbq, rfl⟩)), hip (dom_subset hα' hqd hbq)⟩)
            ⟨_, hbδ (.inl (.inl rfl)), hip hξ⟩
  · rintro q ⟨hq, -, δ, hδ, ⟨y, hy, hyO, hqE⟩, a, ha, hsup, w, hw, haw, k, hk, hwk, hcat⟩
    obtain ⟨-, -, hδT, hδL⟩ := hL₀m.mp (hEL hq hδ hy hqE)
    obtain ⟨a', ha', hla, hsup'⟩ := hlev hδT
    obtain rfl := hsup.unique hα' ha ha' hsup'
    have ha2 := B.index_subset hα' ha
    obtain ⟨hg, hCa⟩ := hC a ha2 ha hla.1
    refine ⟨δ, mem_near.mpr ⟨h1.symm ▸ hδ, y, hy, hδL, hyO⟩, fun β hβ ↦ ?_⟩
    obtain ⟨hβδ, hcat⟩ := hcat β ((hAm β).mpr hβ)
    refine ⟨hβδ, fun η hη hle ↦ ?_⟩
    have hn := zfNat_mem_omega (idx e δ η)
    refine (hcat η hη _ hn ((hi.pair_mem_iff hδ hη).mpr rfl) fun m hm hmβ hlt ↦ ?_).imp_right
      fun h3 ↦ (hdata δ hδ _ hn).mpr ?_
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
      obtain rfl := (hi.pair_mem_iff hδ hβδ).mp hmβ
      exact hle.not_gt (zfNat_mem_iff.mp hlt)
    · have h4 := h3 _ (hd.place_mem hδ (natural_mem_slot hn))
        ((hd.pair_iff hδ (natural_mem_slot hn)).mpr rfl)
      rw [dataAt_iff hG B.index_top ha2 hla, bitAt_iff_of_mem hG hd ha2 hg hc hCa hδ hn hq.1 haw hk
        hwk h4, hvs δ (ZFSet.mem_inter.mp hδT).1]
      tauto

end TopologyByExample.IndependentSplitting.Labelled
