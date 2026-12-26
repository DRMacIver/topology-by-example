/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Total
public import TopologyByExample.Forcing.Boolean.Quotient.Evaluation

/-!
# Evaluation of a table of Boolean comparisons

The carrier and weakest label stay fixed. The generic selects the
ordered pairs whose Boolean values it meets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace BooleanStage

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {L : GroundLabels M.carrier}
  (F : BooleanStage P L) {p q r x y z : ZFSet.{u}}
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

/-- Order the ground labels according to the selected comparison table. -/
def eval : ForcingPoset (M.extend P hG).carrier where
  P := L.X
  le := P.readRelation G (ZFSet.prod L.X L.X) F.table
  one := L.one
  P_mem := subset_genericExtension P hG.one_mem L.mem
  le_mem := ForcingPoset.readRelation_mem hG (prod_mem L.mem L.mem) F.table_mem
  one_mem := subset_genericExtension P hG.one_mem (trans L.mem L.one_mem)
  one_mem_P := L.one_mem
  le_subset := ZFSet.sep_subset
  le_refl x hx := (ForcingPoset.mem_readRelation hG.subset).mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩, _, hG.one_mem, F.entry_refl P.one_mem_P hx⟩
  le_one x hx := (ForcingPoset.mem_readRelation hG.subset).mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hx, L.one_mem⟩, _, hG.one_mem, F.entry_one P.one_mem_P hx⟩
  le_trans := by
    intro a b c hab hbc
    obtain ⟨hm, p, hp, ht⟩ := (ForcingPoset.mem_readRelation hG.subset).mp hab
    obtain ⟨hn, q, hq, hu⟩ := (ForcingPoset.mem_readRelation hG.subset).mp hbc
    obtain ⟨ha, hb⟩ := ZFSet.pair_mem_prod.mp hm
    have hc := (ZFSet.pair_mem_prod.mp hn).2
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    have hv := F.entry_trans hrp ha ha hb (F.entry_refl hrp.mem_left ha) ht
    exact (ForcingPoset.mem_readRelation hG.subset).mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hc⟩, r, hr, F.entry_trans hrq ha hb hc hv hu⟩

theorem eval_le (a b : L.Label) :
    (F.eval hG).Le (L.val a) (L.val b) ↔ hG.point (F.rel a b) := by
  change ZFSet.pair _ _ ∈ P.readRelation G _ _ ↔ _
  rw [ForcingPoset.mem_readRelation hG.subset, and_iff_right
    (ZFSet.pair_mem_prod.mpr ⟨L.val_mem a, L.val_mem b⟩)]
  exact exists_congr fun _ => and_congr_right fun h => F.entry (hG.subset h) a b

theorem entry_iff (hp : p ∈ P.P) (hx : x ∈ L.X) (hy : y ∈ L.X) :
    ZFSet.pair p (ZFSet.pair x y) ∈ F.table ↔
      ∀ G, ∀ h : IsGeneric P G, p ∈ G → (F.eval h).Le x y := by
  let a : L.Label := ⟨x, hx⟩
  let b : L.Label := ⟨y, hy⟩
  rw [F.entry hp a b, ForcingPoset.mem_openCode hp, ← RO.principal_le_iff]
  change P.atCondition hp ≤ F.rel a b ↔ _
  rw [ForcingPoset.le_iff_point]
  exact forall_congr' fun _ => forall_congr' fun h =>
    imp_congr (h.point_atCondition hp) (F.eval_le h a b).symm

end BooleanStage

end TopologyByExample.Forcing
