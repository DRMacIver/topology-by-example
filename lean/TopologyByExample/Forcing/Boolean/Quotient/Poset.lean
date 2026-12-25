/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Reduction

/-!
# The quotient poset in the intermediate model

After forcing with `P`, retain those conditions of `Q` compatible with
the image of every member of the generic. This is an upward closed set
obtained by reading the ground reduction relation. Intersecting the old
order with the square of this set gives the quotient order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open TransitiveModel

section Set

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q : ForcingPoset M}
  (i : CompleteEmbedding P Q) {G : Set ZFSet.{u}} {p q r : ZFSet.{u}}

/-- Conditions of the large forcing surviving in the intermediate extension. -/
def quotientSet (G : Set ZFSet.{u}) : ZFSet.{u} := P.readRelation G Q.P i.reductions

theorem quotientSet_mem (hG : IsGeneric P G) :
    i.quotientSet G ∈ genericExtension M P.P G :=
  ForcingPoset.readRelation_mem hG Q.P_mem i.reductions_mem

theorem mem_quotientSet_iff_reduces (hG : IsGeneric P G) :
    q ∈ i.quotientSet G ↔ ∃ p ∈ G, i.Reduces p q := by
  simp only [quotientSet, ForcingPoset.mem_readRelation hG.subset, i.mem_reductions]
  exact ⟨And.right, fun h ↦ ⟨by obtain ⟨_, _, hr⟩ := h; exact hr.mem, h⟩⟩

theorem mem_quotientSet (hG : IsGeneric P G) :
    q ∈ i.quotientSet G ↔ q ∈ Q.P ∧ ∀ p ∈ G, Q.Compat (apply i.fn p) q := by
  rw [i.mem_quotientSet_iff_reduces hG]
  refine ⟨fun h ↦ ?_, fun h ↦ (i.exists_reduction_iff hG h.1).mpr h.2⟩
  obtain ⟨p, hp, hr⟩ := h
  exact ⟨hr.mem, (i.exists_reduction_iff hG hr.mem).mp ⟨p, hp, hr⟩⟩

theorem one_mem_quotientSet (hG : IsGeneric P G) : Q.one ∈ i.quotientSet G :=
  (i.mem_quotientSet hG).mpr ⟨Q.one_mem_P, fun _ hp ↦
    .of_le (ForcingPoset.le_one' (i.apply_mem_P (hG.subset hp)))⟩

theorem quotientSet_upward (hG : IsGeneric P G) (hq : q ∈ i.quotientSet G)
    (hle : Q.Le q r) : r ∈ i.quotientSet G := by
  obtain ⟨p, hp, hr⟩ := (i.mem_quotientSet_iff_reduces hG).mp hq
  exact (i.mem_quotientSet_iff_reduces hG).mpr ⟨p, hp, hr.weaken hle⟩

theorem mem_quotientSet_apply_iff (hG : IsGeneric P G) (hp : p ∈ P.P) :
    apply i.fn p ∈ i.quotientSet G ↔ p ∈ G := by
  rw [i.mem_quotientSet hG]
  refine ⟨fun h ↦ hG.mem_of_compat hp fun r hr ↦
    i.compat_of_apply (hG.subset hr) hp (h.2 r hr), fun h ↦ ⟨i.apply_mem_P hp, fun r hr ↦ ?_⟩⟩
  obtain ⟨s, hs, hsr, hsp⟩ := hG.directed hr h
  exact ⟨_, i.apply_mem_P (hG.subset hs), i.mono _ (hG.subset hs) _ (hG.subset hr) hsr,
    i.mono _ (hG.subset hs) _ hp hsp⟩

end Set

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
  (i : CompleteEmbedding P Q) {G : Set ZFSet.{u}} (hG : IsGeneric P G) {p q r : ZFSet.{u}}

/-- The quotient forcing in the actual generic extension of `M` by `P`. -/
def quotient : ForcingPoset (M.extend P hG).carrier where
  P := i.quotientSet G
  le := ZFSet.prod (i.quotientSet G) (i.quotientSet G) ∩ Q.le
  one := Q.one
  P_mem := i.quotientSet_mem hG
  le_mem := inter_mem (prod_mem (i.quotientSet_mem hG) (i.quotientSet_mem hG))
    (subset_genericExtension P hG.one_mem Q.le_mem)
  one_mem := subset_genericExtension P hG.one_mem Q.one_mem
  one_mem_P := i.one_mem_quotientSet hG
  le_subset := fun _ h ↦ (ZFSet.mem_inter.mp h).1
  le_refl := fun q hq ↦ ZFSet.mem_inter.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hq⟩,
    Q.le_refl q ((i.mem_quotientSet hG).mp hq).1⟩
  le_trans := by
    intro p q r hpq hqr
    obtain ⟨hp, hpq⟩ := ZFSet.mem_inter.mp hpq
    obtain ⟨hr, hqr⟩ := ZFSet.mem_inter.mp hqr
    exact ZFSet.mem_inter.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.pair_mem_prod.mp hp).1, (ZFSet.pair_mem_prod.mp hr).2⟩, Q.le_trans hpq hqr⟩
  le_one := fun q hq ↦ ZFSet.mem_inter.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, i.one_mem_quotientSet hG⟩,
    Q.le_one q ((i.mem_quotientSet hG).mp hq).1⟩

theorem mem_quotient :
    q ∈ (i.quotient hG).P ↔ q ∈ Q.P ∧ ∀ p ∈ G, Q.Compat (apply i.fn p) q :=
  i.mem_quotientSet hG

theorem quotient_le_iff :
    (i.quotient hG).Le q r ↔ q ∈ (i.quotient hG).P ∧ Q.Le q r := by
  refine ⟨fun h ↦ ⟨h.mem_left, (ZFSet.mem_inter.mp h).2⟩, fun h ↦ ?_⟩
  exact ZFSet.mem_inter.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨h.1, i.quotientSet_upward hG h.1 h.2⟩, h.2⟩

end TopologyByExample.Forcing.CompleteEmbedding
