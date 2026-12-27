/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LaverModel
public import TopologyByExample.Forcing.ProperPreservation.TreeSouslin
import TopologyByExample.Forcing.Laver.TreeFusion
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.Souslin.Levels

/-!
# Laver forcing preserves Souslin trees

Let `D` be a dense set of pairs of a Laver condition and a node of a Souslin tree `S`. Choose a
node `x` of `S` which settles, for every node `t` of a Laver tree `T`, whether some condition
with stem `t` has a predense row of `D`. Each node must then have such a condition for `x`.
Otherwise prune `T` to the nodes that do not. A pair in `D` below the pruned tree gives a
contradiction at its stem. So Laver forcing and its countable support iterations preserve Souslin
trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TreeFusion

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S T D x₀ : ZFSet.{u}}

private theorem definable_color (hT : IsLaverTree N T) (hD : D ∈ N) :
    Definable2 N (fun t x ↦ LaverHasColor N T (row (laverPoset N).P D x) t) := by
  let P := laverPoset N
  have hp : DefinablePred N (fun ρ ↦ ∀ r ∈ P.P, P.Le r (ρ 0) → ∃ d ∈ P.P,
      ZFSet.pair d (ρ 2) ∈ D ∧ P.Compat r d) :=
    (Delta0Pred.ball_const trans P.P_mem ((P.delta0_le 0 1).imp
      (Delta0Pred.bex_const trans P.P_mem ((Delta0Pred.pair_mem_const trans nonempty hD 0 4).and
        (P.delta0_compat 1 0))))).toDefinable
  refine (DefinablePred.bex_const trans P.P_mem
    (((definable2_laver_le_stem hT).reindex (fun | 0 => 1 | _ => 0)).and hp)).of_iff
      fun ρ _ ↦ ⟨fun ⟨V, _, h, h'⟩ ↦ ⟨V, h.1, h.2, fun r hr ↦ ?_⟩,
        fun ⟨V, h, hs, h'⟩ ↦ ⟨V, h.mem_left, ⟨h, hs⟩, fun r _ hr ↦ ?_⟩⟩
  · obtain ⟨d, hd, hdx, hc⟩ := h' r hr.mem_left hr
    exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, hdx⟩, hc⟩
  · obtain ⟨d, hd, hc⟩ := h' r hr
    exact ⟨d, (ZFSet.mem_sep.mp hd).1, (ZFSet.mem_sep.mp hd).2, hc⟩

private theorem laver_predense_row (hS : S ∈ N) (hB : IsBinarySouslinTreeIn N S)
    (hT : IsLaverTree N T) (hD : D ∈ N)
    (hd : ∀ r, (laverPoset N).Le r T → ∀ x ∈ S,
      ∃ r' y, (laverPoset N).Le r' r ∧ y ∈ S ∧ x ⊆ y ∧ ZFSet.pair r' y ∈ D)
    (hm : ∀ r y z, ZFSet.pair r y ∈ D → y ⊆ z → z ∈ S → ZFSet.pair r z ∈ D) (n : ℕ)
    (hx : x₀ ∈ S) :
    ∃ x ∈ S, x₀ ⊆ x ∧ ∃ q, LaverLeAt N (zfNat n) q T ∧
      IsPredenseBelow (laverPoset N) (row (laverPoset N).P D x) q := by
  let P := laverPoset N
  let C (t x) := LaverHasColor N T (row P.P D x) t
  have hmono {t y z} (hz : z ∈ S) (hyz : y ⊆ z) (h : C t y) : C t z := by
    obtain ⟨V, hV, hs, hp⟩ := h
    refine ⟨V, hV, hs, fun r hr ↦ ?_⟩
    obtain ⟨d, hd, hc⟩ := hp r hr
    exact ⟨d, ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hd).1,
      hm _ _ _ (ZFSet.mem_sep.mp hd).2 hyz hz⟩, hc⟩
  have hrow {x} (h : x ∈ S) : row P.P D x ∈ N := row_mem P.P_mem hD (trans hS h)
  obtain ⟨x, hxS, hx0, hset⟩ := hB.exists_settling hS hT.1
    (isCountableIn_of_subset hT.1 (finSeqs_mem_of_mem omega_mem) hT.2.1
      isCountableIn_finSeqs_omega) (definable_color hT hD)
    (fun t _ y _ z hz hyz h ↦ hmono hz hyz h) hx
  obtain ⟨q, hq, F, hF, hc⟩ := laver_keep_pieces_at hT n (P := IsPredenseBelow P (row P.P D x))
    fun s hs t ht hst ↦ by
      by_contra hno
      have hbad : ¬ C t x := fun ⟨V, hV, hs, hp⟩ ↦ hno ⟨V, hV, hs, hp⟩
      obtain ⟨hU, hu⟩ := isLaverTree_laverSubtree hT hs ht hst
      have hUT := laverPoset_le_iff.mpr ⟨hU, hT, laverSubtree_subset _ _⟩
      obtain ⟨R, hR, hRs, hall⟩ := laver_prune hU hu
        (P := fun v ↦ ¬ C v x) (definable1_laverHasColor hT (hrow hxS)).not hbad
        fun v hv htv hvb N hN ↦ by
          have hvT := laverSubtree_subset _ _ hv
          have hn := mt (LaverHasColor.of_succ hT (hrow hxS) hvT) hvb
          push Not at hn
          obtain ⟨B, hBw, hb⟩ := hn
          obtain ⟨k, hk, hkN, hkU⟩ := hu.2.2 v hv htv (N ∪ B)
            (union_mem_of_isOrdinal isOrdinal_omega hN hBw)
          have hnk := mem_of_union_mem_omega hN hBw hk hkN
          exact ⟨k, hk, hnk.1, hkU, hb k hk hnk.2 (laverSubtree_subset _ _ hkU)⟩
      obtain ⟨W, y, hW, hy, hxy, hWy⟩ := hd R (hR.trans hUT) x hxS
      obtain ⟨hWt, hRt, hsub⟩ := laverPoset_le_iff.mp hW
      obtain ⟨w, hw⟩ := hWt.2.2.2
      have hwR := hsub hw.1
      have hCw : C w y := ⟨W, (hW.trans hR).trans hUT, hw, fun r hr ↦
        ⟨W, ZFSet.mem_sep.mpr ⟨hW.mem_left, hWy⟩, .of_le hr⟩⟩
      rcases hset w ((laverPoset_le_iff.mp (hR.trans hUT)).2.2 hwR) with h | h
      · exact hall w hwR (hw.subset_of_tree_subset hRt.2.1 hsub hRs) h
      · exact h y hy hxy hCw
  refine ⟨x, hxS, hx0, q, hq, fun r hr ↦ ?_⟩
  obtain ⟨i, w, hw, hwr, hwi⟩ := hc r hr
  obtain ⟨d, hd, v, hv, hvw, hvd⟩ := (hF i).2 w hwi
  exact ⟨d, hd, v, hv, hvw.trans hwr, hvd⟩

/-- **Laver forcing preserves Souslin trees.** -/
theorem LaverAlternation.preservesSouslin_laver (N : CTM.{u}) :
    PartitionForcing.Different.PreservesSouslin N (laverPoset N.carrier) :=
  letI := laverTreeFusion.{u}
  TreeFusion.preservesSouslin N (fun n hS hB hp hD hd hm hx ↦
    laver_predense_row hS hB (mem_laverP.mp hp) hD hd hm n hx) laverPoset_isProper

/-- The countable-support iteration of Laver forcing keeps every normal binary Souslin tree
Souslin. -/
theorem laverIter_preserves_binarySouslinTree (M : CTM.{u}) (hS : S ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (laverIterPoset M) G) :
    IsBinarySouslinTreeIn (M.extend (laverIterPoset M) hG).carrier S :=
  (ProperIteration.supplies_laver.mono fun _ _ h ↦
    h ▸ LaverAlternation.preservesSouslin_laver _).preserves_binarySouslinTree
      (laverIterSpec_allProper M) hS hT hG

end TopologyByExample.Forcing
