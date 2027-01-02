/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.UltraSequence

/-!
# Sequential compactness of represented families

The family attached to a sequentially closed subset containing the sequence is
sequentially compact in the form required by the forcing principle. If the limit
ultrafilter contains one side of a far pair, some neighbourhood of its point
misses all terms on the other side. Hence the ultrafilters of the subsequence
eventually omit that other side.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S : Space M}
  {d : S.Sequence} {H : S.Part} (p : UltraFamily d H)

namespace UltraFamily

/-- Transfer sequential compactness to the real-indexed family of ultrafilters. -/
theorem seqCompact (hc : SeqCompact M S.carrier S.opens)
    (hh : SeqClosed M S.carrier S.opens H.val) (hd : d.range ⊆ H) :
    IsSeqCompactFamilyOn M ZFSet.omega (powersetIn M ZFSet.omega)
      d.farRelation p.relation := by
  constructor
  · intro n hn
    obtain ⟨i, hi, he⟩ := p.index (hd (d.mem_range hn))
    refine ⟨i, hi, fun A _ B hb hab hnA hB ↦ ?_⟩
    have ht := (p.represents i hi).2 B hb ((p.mem_relation hi).mp hB)
    rw [he] at ht
    exact d.of_mem_farRelation hab _ (apply_mem_codomain d.func hn) (.of_mem hnA) ht
  · intro s hs
    obtain ⟨b, hb, hi, i, hi', h⟩ := p.subsequence hc hh hs
    refine ⟨b, hb, hi.2, i, hi', fun A ha B hb' hab hA ↦ ?_⟩
    have ht := (p.represents i hi').2 A ha ((p.mem_relation hi').mp hA)
    obtain ⟨U, hu, hx, he⟩ := missing_trace
      (d.of_mem_farRelation hab _ (H.subset (p.mem hi')) ht)
    obtain ⟨k, hk, hl⟩ := h U hu hx
    refine ⟨k, hk, fun n hn hkn t ht hrow hB ↦ ?_⟩
    have hy : apply p.points t ∈ U := by
      rw [eq_realRow ht hrow]
      exact hl n hn hkn
    obtain ⟨m, hm, h⟩ :=
      (p.represents t ht).2 B hb' ((p.mem_relation ht).mp hB) U hu hy
    exact he m hm h

/-- Agreement with a point of the family yields membership in the indexed set. -/
theorem mem_of_point {x z : ZFSet.{u}}
    (hc : Compact M S.carrier S.opens) (hh : Hausdorff S.carrier S.opens)
    (hx : x ∈ S.carrier) (hz : UltraAt M S.opens d.graph x z)
    (hp : IsPointOn (powersetIn M ZFSet.omega) d.farRelation p.relation z) : x ∈ H.val := by
  obtain ⟨i, hi, he⟩ := hp
  have h := p.mem hi
  have heq : x = apply p.points i :=
    hz.eq (p.represents i hi) hc hh hx (H.subset h) fun A ha B hb hab hA hB ↦
      he A ha B hb hab hA ((p.mem_relation hi).mpr hB)
  exact heq.symm ▸ h

end UltraFamily

end TopologyByExample.Forcing.Internal
