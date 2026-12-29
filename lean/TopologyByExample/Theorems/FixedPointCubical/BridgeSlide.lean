/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Freedom
public import TopologyByExample.Theorems.FixedPointCubical.AlongEdge

/-!
# Clear a bridge without losing any reached vertices

The bridge has precisely one reachable endpoint. Protecting the earlier
clear component and both anchors leaves the rest of the segment free.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Steps
open scoped Topology

variable {S O U V B : Set Pt} {a b x y : Pt} {h r t u : ℝ} {i j k : Axis}

namespace Tiling

variable (A : Tiling S h) {C D : Set A.E} {e d : A.E} {p q : A.N}

theorem bridge_open (hr : A.Room O p q) (hq : Agree C p.val q.val)
    {v : A.N} (h : ∀ w : A.N, Agree C p.val w.val → A.pt w ∈ A.bar e → A.pt w = A.pt v) :
    A.bar e \ {A.pt v} ⊆ A.free O (core C p.val) := by
  rintro x ⟨hx, hn⟩
  refine ⟨hr.covers x (A.bar_subset e hx) ?_ ?_, ?_⟩
  · rintro rfl
    exact hn (h p (.refl _ _) hx)
  · rintro rfl
    exact hn (h q hq hx)
  intro he
  obtain ⟨d, hd, hy⟩ := mem_iUnion₂.mp he
  have hne : d ≠ e := by
    intro he
    subst d
    exact A.distinct e ((h _ hd.2 (A.bar_left e)).trans
      (h _ (core_stop hd) (A.bar_right e)).symm)
  rcases A.bar_meet hy hx hne with rfl | rfl
  · exact hn (h _ hd.2 hx)
  · exact hn (h _ (core_stop hd) hx)

theorem clear_bridge (hr : A.Room O p q) (hb : IsCompact B) (hn : A.pt p ∉ B)
    (hc : A.Possible O B C) (hq : Agree C p.val q.val) (he : Bridge C p.val e) :
    A.Possible O B (insert e (core C p.val)) := by
  obtain ⟨g, hg, hh⟩ := hc
  have aux (v w : A.N) (hv : Agree C p.val v.val) (hne : A.pt v ≠ A.pt w)
      (hbar : A.bar e = segment ℝ (A.pt v) (A.pt w))
      (hu : ∀ z : A.N, Agree C p.val z.val → A.pt z ∈ A.bar e → A.pt z = A.pt v) :
      A.Possible O B (insert e (core C p.val)) := by
    have hv' := A.reached hh (p := p) (v := v) (slide_fixed hg hr.left hn) hv
    have ht := A.bridge_open hr hq hu
    have hs := A.bar_subset e
    rw [hbar] at ht hs
    obtain ⟨f, hf, hm⟩ :=
      Slide.compress A.sphere (A.open_free hr.open_region _) hne hs ht
        ((hb.image g.continuous).isClosed.isOpen_compl.mem_nhds hv')
    exact A.cleared hg (fun d hd ↦ hh d hd.1) hf (hbar.symm ▸ hm)
  rcases he with ⟨ha, hb⟩ | ⟨ha, hb⟩
  · apply aux (A.foot e) (A.head e) ha (A.distinct _) rfl
    intro z hz hx
    rcases A.vertex_bar hx with rfl | rfl
    · rfl
    exact (hb hz).elim
  apply aux (A.head e) (A.foot e) ha (A.distinct _).symm (segment_symm ..)
  intro z hz hx
  rcases A.vertex_bar hx with rfl | rfl
  · exact (hb hz).elim
  rfl

end Tiling

end TopologyByExample.FixedPointIndex.Cubical
