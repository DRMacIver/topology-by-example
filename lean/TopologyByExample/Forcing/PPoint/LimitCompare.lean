/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitFollow
public import TopologyByExample.Forcing.PPoint.LimitFusion
import all TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Iteration.Splice

/-!
# The union respects every selected continuation

Above a chosen prefix, a coordinate of the chosen label is already
visible at a later stage of the sequence. Before that coordinate we
can decide the later label on a dense set. Splicing there leaves the
value at the coordinate unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {θ N k₀ w v a γ : ZFSet.{u}} {q F : ℕ → ZFSet.{u}}

open Setup

namespace Labelled

variable {H : PrefixSequence S hβ θ N w} (L : Labelled H D B p r q F)

include L

omit L in
private theorem find_interval (H : PrefixSequence S hβ θ N w)
    (i : ℕ) (hγ : γ ∈ β) (hγN : γ ∈ N) (hnot : γ ∉ stage w i) :
    ∃ j ≥ i, stage w j ⊆ γ ∧ γ ∈ stage w (j + 1) := by
  classical
  have hx := H.cof γ hγN hγ
  let n := Nat.find hx
  have hn : γ ∈ stage w n := Nat.find_spec hx
  have hi : i < n := by
    by_contra! h
    exact hnot (H.mono h hn)
  have hpred : γ ∉ stage w (n-1) := Nat.find_min hx (by omega : n-1 < n)
  refine ⟨n-1, by omega, ?_, by rwa [show n-1+1 = n by omega]⟩
  have hg := (csIter_isOrdinal S hβ).mem hγ
  rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal S (H.index (n-1))) hg with
    h | h | h
  · exact hg.isTransitive _ h
  · rw [h]
  exact (hpred h).elim

/-- Read the order at a coordinate using a sealed label at the
last prefix ending at or before that coordinate. -/
theorem at_coordinate (j : ℕ) (hv : (P S hβ).Le v r) (ht : Tracks H F v s j)
    (hs : s ∈ (P S hβ).P) (hg : γ ∈ β) (hd : γ ∈ dom s)
    (hbefore : stage w j ⊆ γ) (hafter : γ ∈ stage w (j + 1))
    {G : Set ZFSet.{u}} (hG : IsGeneric (P S (ZFSet.mem_insert_of_mem _
      (csIter_subset_kappa S hβ hg))) G) (hvg : restrict v γ ∈ G) :
    γ ∈ dom v ∧ ((csIterStageQ M S (csIter_subset_kappa S hβ hg)).eval hG).Le
      (val G (apply v γ)) (val G (apply s γ)) := by
  have hγ := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hβ hg)
  have hsub := (csIter_isOrdinal S hβ).isTransitive _ hg
  obtain ⟨t, htg, htp, b, hbs, hseal⟩ := L.seal_in_generic j hv ht hγ hbefore hG hvg
  obtain ⟨u, hug, huv, hut⟩ := hG.directed hvg htg
  let z := csIterConcat u γ v
  obtain ⟨hz, hzres, hzv, hzu⟩ := csIterConcat_props S hγ hβ hsub huv.mem_left hv.mem_left huv
  have hzt := hzu.trans (lift_le hβ hsub hut)
  have htl := (lift_le (H.index (j + 1)) (H.grow j)
    ((P S (H.index j)).le_refl _ htp)).mem_left
  have hw := L.restrict_le (hzv.trans hv) (j + 1)
  have hbj := lift_le hβ (H.sub (j + 1)) hw
  have hwb := hseal _ hbj.mem_left (res_self hw.mem_left).symm hbj
    (lift_le hβ (H.sub (j + 1)) (proj_le (H.index (j + 1)) hzt htl))
  have hle := ((L.valid (j + 1)).labels _ hbj.mem_left b hbs.mem_left hwb).1
  have hzs := ((csIter_le_restrict_self S (H.index (j + 1)) hβ (H.sub _) hz).trans hle).trans
    (lift_le hβ (H.sub (j + 1)) (csIter_le_restrict S (H.index (j + 1)) hβ hbs))
  have hds : γ ∈ dom (restrict s (stage w (j + 1))) := by
    rw [dom_restrict]
    exact ZFSet.mem_inter.mpr ⟨hd, hafter⟩
  have hzg : restrict z γ ∈ G := hzres.symm ▸ hug
  obtain ⟨hdz, hval⟩ := eval_le hzs hg hds hG hzg
  have hdv : γ ∈ dom v := by
    obtain ⟨σ, hσ⟩ := mem_dom.mp hdz
    rcases ZFSet.mem_union.mp hσ with h | h
    · exact (ZFSet.mem_irrefl _ (((mem_csIterP S hγ).mp huv.mem_left).2.2.1
        (mem_dom.mpr ⟨_, h⟩))).elim
    exact mem_dom.mpr ⟨_, (ZFSet.mem_sep.mp h).1⟩
  rw [CSIter.concat_apply ((mem_csIterP S hβ).mp hv.mem_left).2.1
    ((mem_csIterP S hβ).mp hz).2.1 hdv (ZFSet.mem_irrefl _),
    apply_restrict ((mem_csIterP S hβ).mp hs).2.1 hd hafter] at hval
  exact ⟨hdv, hval⟩

/-- Once a prefix is selected the whole condition extends its label.
The support of the label, being countable and in N, lies in N. -/
theorem below_choice (i : ℕ) (hv : (P S hβ).Le v r) (ha : a ∈ (P S (H.index i)).P)
    (hva : (P S hβ).Le v a) (hs : s ∈ (P S hβ).P) (has : ZFSet.pair a s ∈ F i) :
    (P S hβ).Le v s := by
  obtain ⟨haS, hsN, -⟩ := (L.valid i).labels a hva.mem_right s hs has
  have hle := proj_le (H.index i) (hva.trans haS) (res_mem (H.index i) hs)
  refine le_of_tail hv.mem_left hs hle ?_
  intro γ hg hnk hd hi K hK hvg
  have hss := (mem_csIterP S hβ).mp hs
  have hdom := elemSubmodel_dom_subset H.model.mem H.model.regular H.model.omega
    H.model.elem hsN hss.1 hss.2.2.2.1
  obtain ⟨j, hij, hbefore, hafter⟩ := find_interval H i hg (hdom hd) hnk
  have ht : Tracks H F v s j := by
    clear hbefore hafter
    induction hij with
    | refl => exact L.start_track i hv ha hva hs has
    | @step j _ ih => exact L.next_track j hv ih
  exact L.at_coordinate j hv ht hs hg hd hbefore hafter hK hvg

end Labelled

namespace Fusion

variable {H : Setup S hβ U D k₀ p B θ N w} (L : Fusion H r q F)

include L

/-- The P-point fusion has coherent labels. -/
theorem labelled : Labelled (S := S) (hβ := hβ) (θ := θ) (N := N) (w := w)
    ⟨H.model, H.index, H.sub, H.grow, H.cof⟩ D B p r q F :=
  ⟨L.mem, L.res, L.internal, L.valid, L.step⟩

/-- For each finite cut, strengthenings which decide all requested
bits up to the cut are dense below the union. -/
theorem decide (i : ℕ) (hv : (P S hβ).Le v r) :
    ∃ z, (P S hβ).Le z v ∧ (P S hβ).Le z p ∧ Covers D z B (zfNat i) := by
  obtain ⟨a, ha, s, hs, has⟩ :=
    (dense_iff (H.index i) (H.sub i) (L.labelled.prefix_mem i)).mp (L.valid i).dense _
      (L.labelled.restrict_le hv i)
  obtain ⟨_, _, hzv, hza⟩ := csIterConcat_props S (H.index i) hβ (H.sub i)
    ha.mem_left hv.mem_left ha
  have hzs := L.labelled.below_choice i (hzv.trans hv) ha.mem_left hza hs has
  obtain ⟨-, -, hsp, hc, -⟩ := (L.valid i).labels a hza.mem_right s hs has
  exact ⟨_, hzv, hzs.trans hsp, fun n hn hi ↦ H.colour.table.mono hzs (hc n hn hi)⟩

end Fusion

end TopologyByExample.Forcing.PPointLimit
