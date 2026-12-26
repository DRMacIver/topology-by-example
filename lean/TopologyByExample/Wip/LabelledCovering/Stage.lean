/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LabelledCovering.Branch

/-!
# The covering property with labels after a Cohen stage

A stage which adds new Cohen reals keeps the covering property with labels for the data along the
branches of earlier limits, and gives it for the data along the new branches.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting.Labelled

open Forcing Forcing.TransitiveModel Forcing.Book CccPrecaliber

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {α a s r d c e h h' Z U : ZFSet.{u}}

/-- The covering property with labels depends only on the values of the coded sets of numbers. -/
theorem labelledCoveringIn_congr {N : Set ZFSet.{u}} [TransitiveModel N] {O : ZFSet.{u}}
    (hO : aleph1In N = O)
    (h1 : ∀ δ ∈ O, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair δ n ∈ h ↔ ZFSet.pair δ n ∈ h')
    (hc : LabelledCoveringIn N Z U e h) : LabelledCoveringIn N Z U e h' := by
  subst hO
  intro L hL hLs hS
  obtain ⟨F, hF, γ, y, h2, h3⟩ := hc L hL hLs hS
  refine ⟨F, hF, γ, y, h2, fun O hO ha K hK hKt ↦ ?_⟩
  have hst {W : Set ZFSet.{u}} {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In N) :
      Hits (· ∈ ·) (idx e) (fun γ n ↦ ZFSet.pair γ (zfNat n) ∈ h') W γ ↔
        Hits (· ∈ ·) (idx e) (fun γ n ↦ ZFSet.pair γ (zfNat n) ∈ h) W γ := by
    unfold Hits
    simp only [h1 γ hγ _ (zfNat_mem_omega _)]
  obtain ⟨γ, hγ, h4⟩ := h3 O hO ha K hK fun W hW ↦ by
    obtain ⟨h4, h5⟩ := hKt W hW
    exact ⟨⟨h4.subset, fun γ hγ h2 ↦ h4.mem_of_hits γ hγ ((hst hγ).mpr h2)⟩, h5⟩
  exact ⟨γ, hγ, fun W hW ↦ (hst (near_subset hγ)).mpr (h4 W hW)⟩

/-- The covering property with labels after a stage which adds new reals. -/
theorem cohenStep_labelledCoveringIn (hG : IsGeneric (B.poset B.index_top) G)
    (hZ : IsLabels M.carrier Z U)
    (hi : IsIndexing (aleph1In M.carrier) e) (he : e ∈ M.carrier) (hd : IsBlocks M.carrier d)
    (hc : IsCohenCode M c) (hα : α ∈ aleph2In M.carrier) (hl : IsLim α) (hg : B.Good α)
    (hC : CohenAt B c hα) (hC' : ∀ (a : ZFSet.{u}) (ha : a ∈ aleph2In M.carrier), a ∈ α →
      B.Good a ∧ CentredAt hG ha ∧ (IsLim a → CohenAt B c ha))
    (hs : s ⊆ aleph1In M.carrier) (hr : r ⊆ aleph1In M.carrier) (hsα : s ∈ St hG (B.index_lt hα))
    (hrα : r ∈ St hG (B.index_lt hα))
    (hind : ∀ (a : ZFSet.{u}) (ha : a ∈ α), IsLim a →
      s ∈ St hG (B.index_of_mem (B.index_lt hα) ha) →
      r ∈ St hG (B.index_of_mem (B.index_lt hα) ha) → LabelledCoveringIn (St hG (B.index_lt hα)) Z U
        e (dataSet M d c (gs (G := G) B.index_top) s r)) :
    LabelledCoveringIn (St hG (B.index_succ hα)) Z U e
      (dataSet M d c (gs (G := G) B.index_top) s r) := by
  have hα' := B.index_lt hα
  have hN := ground_subset hG hα'
  have h1 := aleph1_st hG hα'
  obtain ⟨H, hX, hH, hbit⟩ := isGenExt_cohen hG hc hα hg hC
  have hstep (hh : dataSet M d c (gs (G := G) B.index_top) s r ∈ St hG hα')
      (h : LabelledCoveringIn (St hG hα') Z U e (dataSet M d c (gs (G := G) B.index_top) s r)) :=
    cohen_old hX hH (hZ.up hN h1) (h1.symm ▸ hi) (hN he) hh h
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
  · refine hstep ?_ (newBranch_labelledCoveringIn hG hZ hi he hd hc hα hl (fun a ha h h' ↦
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
    refine cohen_new hX hH (hZ.up hN h1) (h1.symm ▸ hi) (hN he) (γ₀ := γ₀) (d := d) ?_ hsα
      (h1.symm ▸ hγ₀) fun δ hδ hγδ n hn ↦ ?_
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
          exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, mem_trans_aleph1 hδ h.2 hγδ⟩, h.2⟩⟩
        rw [he, he] at hla
        exact hno a ((ZFSet.mem_insert_iff.mp ha).elim (· ▸ hb) (B.subset_of_mem hα' hb ·)) hla
      rw [isDataSet_dataSet δ hδ n hn, dataAt_iff hG B.index_top hα hlev, hbit d hd δ hδ n hn]

end TopologyByExample.IndependentSplitting.Labelled
