/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Frame.Events

/-!
# Approximating a valid row along a family of conditions

Suppose that in the family one can decide the pattern on any finite set. Compactness
gives a branch each of whose neighbourhoods can be forced in the family. In particular
all decisions already made agree with the branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Frame

open TransitiveModel FarRelationRows PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {H J R θ K i p s x y U B E : ZFSet.{u}}

/-- Each finite pattern is attainable from the indicated condition in the family. -/
def Approx (P : ForcingPoset V) (R E p i x : ZFSet.{u}) : Prop :=
  ∀ B ∈ basic V (aleph1In V), Hits x B → ∃ q ∈ E, P.Le q p ∧ Fixes P R q i B

/-- Extensions in the family can decide any finite pattern. -/
def Decides (P : ForcingPoset V) (R E : ZFSet.{u}) : Prop :=
  ∀ p ∈ E, ∀ i ∈ aleph1In V, ∀ s ∈ finSubsetsIn V (aleph1In V),
    ∃ r ∈ E, P.Le r p ∧ ∃ t ∈ finSubsetsIn V (aleph1In V), t ⊆ s ∧
      Fixes P R r i (ZFSet.pair s t)

theorem Approx.matches (h : Approx P R E p i x) : Matches P R p i x := by
  intro k hk
  have hb := hood_mem (x := x) aleph1In_mem (singleton_mem_finSubsetsIn aleph1In_mem hk)
  obtain ⟨q, -, hle, hf⟩ := h _ hb hits_self
  obtain ⟨h₁, h₂⟩ := (fixes_iff hb).mp hf k (by rw [hood, fst_pair]; simp)
  rw [hood, snd_pair] at h₁ h₂
  exact ⟨fun h ↦ Classical.byContradiction fun hn ↦
    (h.mono hle).not_off hle.mem_left (h₂ fun h ↦ hn (ZFSet.mem_inter.mp h).1),
    fun h hy ↦ (h₁ (ZFSet.mem_inter.mpr ⟨hy, ZFSet.mem_singleton.mpr rfl⟩)).not_off
      hle.mem_left (h.mono hle)⟩

theorem Fixes.restrict (hf : Fixes P R p i B) (hb : B ∈ basic V (aleph1In V))
    (hu : U ∈ basic V (aleph1In V)) (hs : fst U ⊆ fst B)
    (hh : Hits x B) (hh' : Hits x U) : Fixes P R p i U := by
  refine (fixes_iff hu).mpr fun k hk ↦ ?_
  have he := ((hits_iff_bit hu).mp hh' k hk).symm.trans ((hits_iff_bit hb).mp hh k (hs hk))
  rw [he]
  exact (fixes_iff hb).mp hf k (hs hk)

variable (h : Frame H J P R θ K)
include h

theorem approx (hE : E ∈ V) (hd : Decides P R E) (hp : p ∈ E)
    (hi : i ∈ aleph1In V) (hv : Valid P H J R p i) :
    ∃ x ∈ branches V H, Approx P R E p i x := by
  let A (B x : ZFSet.{u}) := Hits x B → ∃ q ∈ E, P.Le q p ∧ Fixes P R q i B
  have hA : Definable2 V A := by
    have := trans hE hp
    have := trans aleph1In_mem hi
    have := P.le_mem
    unfold A ForcingPoset.Le
    zfdef [h.definable_fixes]
  obtain ⟨x, hx, hh⟩ := h.system.closed_branches.clusterFor aleph1In_mem
    (branches_mem h.system.mem) (basic_mem aleph1In_mem) hA fun S hS hs ↦ by
      have hf := hS.biUnion fun U hu ↦
        finite_of_mem_finSubsetsIn aleph1In_mem (mem_basic (hs U hu)).2.1
      obtain ⟨s, hs', he⟩ := exists_mem_finSubsetsIn aleph1In_mem hf (by
        intro k hk
        obtain ⟨U, hu, hk⟩ := Set.mem_iUnion₂.mp hk
        exact basic_support aleph1In_mem (hs _ hu) hk)
      obtain ⟨q, hq, hqp, t, ht, ht', hf⟩ := hd p hp i hi s hs'
      have hb := pair_mem_basic.mpr ⟨hs', ht, ht'⟩
      obtain ⟨y, hy, hy'⟩ := (hv.mono hqp).possible hqp.mem_left h.system hb hf
      refine ⟨y, hy, fun U hu hyu ↦ ⟨q, hq, hqp, hf.restrict hb (hs _ hu) ?_ hy' hyu⟩⟩
      rw [fst_pair]
      exact fun k hk ↦ (he k).mpr (Set.mem_iUnion₂.mpr ⟨U, hu, hk⟩)
  refine ⟨x, hx, fun B hb hb' ↦ ?_⟩
  obtain ⟨y, _, hy, hy'⟩ := hh B hb hb' B hb
  exact hy' hy

theorem exists_matching (hp : p ∈ P.P) (hi : i ∈ aleph1In V) (hv : Valid P H J R p i) :
    ∃ x ∈ branches V H, Matches P R p i x := by
  obtain ⟨x, hx, he⟩ := h.approx P.P_mem
    (fun _ hq j _ _ hs ↦ fixes_extension hq R j hs) hp hi hv
  exact ⟨x, hx, he.matches⟩

/-- A valid row forced into a cylinder also satisfies every consequence on the branches. -/
theorem fixes_of_implication (hi : i ∈ aleph1In V) (hv : Valid P H J R p i)
    (hb : B ∈ basic V (aleph1In V)) (hf : Fixes P R p i B)
    (hu : U ∈ basic V (aleph1In V)) (he : ∀ x ∈ branches V H, Hits x B → Hits x U) :
    Fixes P R p i U := by
  refine (fixes_iff hu).mpr fun k hk ↦ ?_
  have hk' := basic_support aleph1In_mem hu hk
  constructor
  · intro hpos q hq hle hn
    obtain ⟨x, hx, hm⟩ := h.exists_matching hq hi (hv.mono hle)
    have hxu := he x hx (hm.hits hb (hf.mono hle))
    exact (hm k hk').2 hn (((hits_iff_bit hu).mp hxu k hk).mpr hpos)
  intro hneg q hq hle hy
  obtain ⟨x, hx, hm⟩ := h.exists_matching hq hi (hv.mono hle)
  have hxu := he x hx (hm.hits hb (hf.mono hle))
  exact hneg (((hits_iff_bit hu).mp hxu k hk).mp ((hm k hk').1 hy.on))

end TopologyByExample.Forcing.SplittingLimit.Frame
