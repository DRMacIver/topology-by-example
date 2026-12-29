/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Selections.Guard
public import TopologyByExample.Forcing.Tracked.Projection

/-!
# A section over a guarded point

If the section of a product closure at the omitted point meets the remainder,
then its part in the dense space accumulates there. Otherwise after restricting
the first coordinate the section would be supported on the remainder. A
countable subrelation still approaches the omitted point. Its refinement then
forces the section to meet a compact basic set in the dense space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Selections

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells Track

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}}
  {R k z : ZFSet.{u}}

/-- A guarded ultrafilter suffices for the joint preparation. -/
theorem Guard.reaches (hg : Guard V T.B R k z) (hT : T.Good V)
    (hX : T.X = aleph1In V) (hc : T.Close V) (S : PointList V R k)
    (hF : NoFree V R) (hz : z ∈ V) (hzu : IsUltra V (· ∈ z)) :
    ReachesUltra V T R k z := by
  intro E hE _ p hp he
  refine reached hT hc S hF hz hzu hE hp ?_
  by_contra ha
  obtain ⟨F, hFv, hs, hpF⟩ := supported hT S hzu hE hp he ha
  obtain ⟨c, hc, hpc⟩ := hT.cover p (ZFSet.mem_sep.mp hpF).1
  let A := F ∩ ZFSet.prod T.X (aleph1In V)
  have hA : A ∈ V := inter_mem hFv (prod_mem hT.x_mem aleph1In_mem)
  obtain ⟨d, hd, hh⟩ := tight_box hT S hF hz hzu hA hc fun W hW hi ↦ by
    obtain ⟨y, hy, η, hη, hyc, hi, hf⟩ := (ZFSet.mem_sep.mp hpF).2 c hc hpc W hW hi
    exact ⟨y, hy, η, hη, hyc, hi, ZFSet.mem_inter.mpr ⟨hf, ZFSet.pair_mem_prod.mpr ⟨hy, hη⟩⟩⟩
  obtain ⟨hdv, hds, hdc⟩ := (mem_cntSubsetsIn hA).mp hd
  obtain ⟨r, hr, hh'⟩ := hg.2 d hdv (by
    rw [← hX]
    intro u hu
    have h := (ZFSet.mem_inter.mp (hds hu)).2
    rwa [← hX] at h) hdc
  rcases hh' with ⟨U, hU, hf, hu⟩ | ⟨b, hb, hs', hh'⟩
  · have harr : Around V R z (co U) := ⟨r, (hg.1 r hr).1, hr, by
      rwa [co_co (sub_omega hU)]⟩
    obtain ⟨x, hx, ξ, hξ, -, hi, hd⟩ := hh _ (co_mem hU) harr
    have hm := hu _ (hX ▸ hx) _ hξ hd
    obtain ⟨n, hn⟩ := (S.isUltra hξ).nonempty ((S.isUltra hξ).inter hm hi)
    exact (mem_co.mp (ZFSet.mem_inter.mp hn).2).2 (ZFSet.mem_inter.mp hn).1
  rw [← hX] at hs'
  have hmiss (x) (hx : x ∈ b) (hx' : x ∈ sectionAt V T R k z F) : False :=
    (ZFSet.mem_sdiff.mp (hT.rem ▸ hs hx')).2 (hs' hx)
  obtain ⟨U, hU, ⟨W, hW, hw, hf⟩, hm⟩ := miss_projection hT S hz hzu hFv
    (trans hT.b_mem hb) (hT.clopen b hb).1 hmiss
  have hu : Covers V k d b (co U) := by
    intro x hx ξ hξ hxd
    refine ((S.isUltra hξ).ultra hU).resolve_left fun h ↦ hm x hx ?_
    exact fun c _ hxc ↦ ⟨x, hs' hx, ξ, hξ, hxc, h, (ZFSet.mem_inter.mp (hds hxd)).1⟩
  refine hh' _ (co_mem hU) hu W hW hf fun m hm ↦ ?_
  obtain ⟨n, hn, hmn⟩ := hg.1 _ (hzu.inter hr hw) |>.2 m hm
  exact ⟨n, (ZFSet.mem_inter.mp hn).1, hmn, (ZFSet.mem_inter.mp hn).2⟩

end TopologyByExample.Forcing.Tracked.Selections
