/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Uniform.Advance

/-!
# Transporting traces

The model at a larger cut can contain additional dense sets, even
when its conditions from an old forcing are unchanged. Transfer of
masterhood shows that any realizable trace meets these sets too.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureNoNew

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

/-- A trace with a lower bound persists when masters remain masters
and the intersection with the order is unchanged. -/
theorem Trace.transfer (ht : Trace P K g) (hk : Model V θ K) (hp : P.P ∈ K)
    (hl : P.le ∈ K) (hsub : K ⊆ L) (hback : ∀ p ∈ P.P, p ∈ L → p ∈ K)
    (hma : ∀ p, IsNGenericIn V P K p → IsNGenericIn V P L p)
    (hb : ∃ p, p ∈ bounds P g) : Trace P L g := by
  refine ⟨fun _ h ↦ ⟨(ht.sub _ h).1, hsub (ht.sub _ h).2⟩,
    fun _ h _ h' he ↦ ht.up _ h _ (hback _ he.mem_right h') he, ?_⟩
  intro D hd hs hh
  obtain ⟨p, hb⟩ := hb
  have hm := hma p (ht.master hb)
  obtain ⟨d, hd', w, hw, hwp, hwd⟩ := hm.2 D hd hs hh _ (.refl hm.1)
  obtain ⟨hd', hdL⟩ := ZFSet.mem_inter.mp hd'
  exact ⟨_, hd', ht.mem hk hp hl (hback d (hs hd') hdL) fun _ ht ↦
    ⟨_, hw, hwp.trans ((mem_bounds.mp hb).2 _ ht), hwd⟩⟩

/-- Traces are absolute once the order and model are fixed. -/
theorem Trace.later (ht : Trace P K g) (hw : V ⊆ W) : Trace (later P hw) K g :=
  ⟨ht.sub, ht.up, ht.meets⟩

/-- On a single order a reduction into a principal value suffices
for membership in the trace. -/
theorem Trace.contains (ht : Trace P K g) (hn : Normal P)
    (hp : p ∈ P.P) (hk : p ∈ K) (hr : Ready P P g p) : p ∈ g := by
  obtain ⟨d, hd, hs⟩ := hr
  obtain ⟨hd', hh⟩ := mem_shadow.mp hs
  exact ht.up _ hd _ hk (hn ⟨hd', hp, hh⟩)

/-- At the same endpoint the starting trace is its own extension. -/
theorem Trace.extends_self (ht : Trace P K g) (hn : Normal P) (hg : g ∈ V)
    (hp : p ∈ P.P) (hk : p ∈ K) (hr : Ready P P g p) :
    Extends P P K T g p g :=
  ⟨hg, ht, ht.contains hn hp hk hr, fun _ h ↦
    into_cover (bounds_value hn g).sub (event_sub P T g h)⟩

/-- Transport an extension to a larger universe and model. -/
theorem Extends.transfer (h : Extends P Q K T g p f) (hw : V ⊆ W)
    (hk : Model V θ K) (hp : Q.P ∈ K) (hl : Q.le ∈ K) (hsub : K ⊆ L)
    (hback : ∀ q ∈ Q.P, q ∈ L → q ∈ K)
    (hma : ∀ q, IsNGenericIn V Q K q → IsNGenericIn V Q L q)
    (hpos : Positive P T g) :
    Extends (later P hw) (later Q hw) L T g p f :=
  ⟨hw h.mem,
    (h.trace.transfer hk hp hl hsub hback hma (h.projects.positive hpos)).later hw,
    h.start, h.projects⟩

end TopologyByExample.Forcing.CaptureNoNew
