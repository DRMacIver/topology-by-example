/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ContinuousChoice.Marks

/-!
# Single points at limits of marked levels

At a cut where two points were chosen, shrink to disjoint clopen
neighbourhoods. Adding back the earlier levels in just one neighbourhood
forces another choice in the other one by lower semicontinuity. Uniform
bounds on the ranks chosen rule out such a choice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ContinuousChoice

open RecentProgress3Part2


namespace Run

variable {X I : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X]
    [LinearOrder I] [WellFoundedLT I] {p : Choice X} (a : Run p I)
    {V : Set X} {i : I}

/-- If a clopen set has a single point left at a limit stage, arrange the
marks so that every limiting mark also has at most one point at its rank
in the clopen set. -/
theorem singleton_marks (hv : IsClopen V) (hs : (V ∩ a.F i).Subsingleton)
    (hn : (a.B i ∩ V).Nonempty) (hi : ∃ j, j < i)
    (hstep : ∀ j < i, ∃ k, j < k ∧ k < i) :
    ∃ t : Advance i, ∀ d, t.Mark d → t.Acc d → (V ∩ a.B d).Subsingleton := by
  have : TotallyDisconnectedSpace X := p.disconnected
  obtain ⟨s, hbound⟩ := a.control hv hs hstep
  obtain ⟨b, hb, hmeet⟩ := a.eventually_meets hi hv.2 hn
  let t : Advance i :=
    ⟨fun j => max b (s.f j), fun _ _ h => max_le_max le_rfl (s.mono h),
      fun j hj => ⟨(s.step _ hj).1.trans_le (le_max_right _ _),
        max_lt hb (s.step _ hj).2⟩, by rw [s.stop, max_eq_right hb.le]⟩
  refine ⟨t, fun d hd ha => ?_⟩
  rcases hd.1.eq_or_lt with rfl | hdi
  · exact fun x hx y hy => hs ⟨hx.1, (show a.rank x = d from hx.2).ge⟩
      ⟨hy.1, (show a.rank y = d from hy.2).ge⟩
  have hcut := t.cut_of_acc hd ha
  obtain ⟨u, hu⟩ := ha.1
  have hbd : b < d := (le_max_left _ _).trans_lt (hcut u hu)
  intro x hx y hy
  by_contra hxy
  obtain ⟨U, hU, hux, hu'⟩ := exists_isClopen_mem_of_isOpen
    (hv.2.sdiff isClosed_singleton) (show x ∈ V \ {y} from ⟨hx.1, hxy⟩)
  obtain ⟨j₁, hj₁, h₁⟩ := a.eventually_meets ha.1 hU.2 ⟨x, hx.2, hux⟩
  let W := V \ U
  have hW : IsOpen W := hv.2.sdiff hU.1
  have hyw : y ∈ W := ⟨hy.1, fun he => (hu' he).2 rfl⟩
  have ne : (a.F d).Nonempty := ⟨x, (show a.rank x = d from hx.2).ge⟩
  have hp : ((p.Φ ⟨a.F d, a.closed d, ne⟩).val ∩ W).Nonempty := by
    rw [← p.pick_eq, show p.pick (a.F d) = a.B d from (a.level d).symm]
    exact ⟨y, hy.2, hyw⟩
  obtain ⟨j₂, hj₂, h₂⟩ := a.approach ha.1 ne (p.lower W hW) hp
  let j := max j₁ j₂
  have hj : j < d := max_lt hj₁ hj₂
  let G : VietorisHyperspace X :=
    ⟨a.F d ∪ (U \ a.L j), (a.closed d).union (hU.1.sdiff (a.open_L j)),
      ne.mono subset_union_left⟩
  have hlow (z) (hz : z ∈ G.val) : j₂ < a.rank z := by
    apply lt_of_le_of_lt (show j₂ ≤ j from le_max_right _ _)
    exact hz.elim (fun h => hj.trans_le h) fun h => lt_of_not_ge h.2
  have hg : G ∈ a.hits V i j := by
    intro k hjk hk
    rcases lt_or_ge k d with hkd | hkd
    · obtain ⟨z, he, hz⟩ := h₁ k (lt_of_le_of_lt (le_max_left _ _) hjk) hkd.le
      have hl : j < a.rank z := hjk.trans_le (show a.rank z = k from he).ge
      exact ⟨z, Or.inr ⟨hz, hl.not_ge⟩, he, (hu' hz).1⟩
    · obtain ⟨z, he, hz⟩ := hmeet k (hbd.trans_le hkd) hk.le
      exact ⟨z, Or.inl (hkd.trans (show a.rank z = k from he).ge), he, hz⟩
  obtain ⟨z, hz, hzw⟩ := h₂ G subset_union_left hlow
  have hsel := (p.sel G).1 hz
  have hge : d ≤ a.rank z := hsel.resolve_right fun he => hzw.2 he.1
  have hle : a.rank z ≤ s.f j := hbound j (hj.trans hdi) G hg ⟨hz, hzw.1⟩
  exact (hcut j hj).not_ge (hge.trans (hle.trans (le_max_right _ _)))

end Run

end TopologyByExample.OpenProblems.Resolved.ContinuousChoice
