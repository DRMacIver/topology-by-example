/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Uniform.Masters

/-!
# Composition of uniform extensions

After choosing a trace inside the next model we can keep masterhood
for all the remaining models. The new event projects onto the old
one and can therefore be used for another extension.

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

/-- The piece of the extension assertion needed for composition. -/
def Advances (P Q : ForcingPoset V) (T U g f : ZFSet.{u}) :=
  event P T g ⊆ cover P Q (event Q U f)

/-- Lowering the number of master requirements weakens the event. -/
theorem event_mono (P : ForcingPoset V) (g : ZFSet.{u}) (hs : T ⊆ U) :
    event P U g ⊆ event P T g := by
  intro p hp
  obtain ⟨hm, hb⟩ := ZFSet.mem_inter.mp hp
  obtain ⟨hp, hh⟩ := mem_masters.mp hm
  exact ZFSet.mem_inter.mpr ⟨mem_masters.mpr ⟨hp, fun _ h ↦ hh _ (hs h)⟩, hb⟩

/-- Masterhood for all the remaining models can be restored. -/
theorem Extends.advance (h : Extends P Q K T g p f) (hc : Cut P Q) (hn : Normal Q)
    (he : Equipped P Q θ N) (hf : f ∈ N) (hi : Interval P Q U)
    (hN : N ∈ U) (hs : ∀ L ∈ U, N ⊆ L) (ht : T ⊆ Y) (hu : U ⊆ Y) :
    Advances P Q Y U g f := by
  intro a ha
  exact he.restore hc (he.bounds_mem hf) (bounds_value hn f) hN hs hi
    (ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp (event_mono P g hu ha)).1,
      h.projects (event_mono P g ht ha)⟩)

/-- The projected trace is again possible. -/
theorem Projects.positive (h : Projects P Q T g f) (hp : Positive P T g) :
    ∃ r, r ∈ bounds Q f := by
  obtain ⟨p, hp⟩ := hp
  obtain ⟨hp, hh⟩ := mem_cover.mp (h hp)
  obtain ⟨r, hr, -⟩ := hh p hp (.refl hp)
  exact ⟨_, hr⟩

/-- The residual event stays positive. -/
theorem Advances.positive (h : Advances P Q T U g f) (hp : Positive P T g) :
    Positive Q U f := by
  obtain ⟨p, hp⟩ := hp
  obtain ⟨hp, hh⟩ := mem_cover.mp (h hp)
  obtain ⟨r, hr, -⟩ := hh p hp (.refl hp)
  exact ⟨_, hr⟩

/-- Every event condition extends every trace member. -/
theorem le_of_event (hp : p ∈ event P T g) (hq : q ∈ g) : P.Le p q :=
  (mem_bounds.mp (ZFSet.mem_inter.mp hp).2).2 _ hq

/-- The projection inequalities compose. -/
theorem Advances.trans (h : Advances P Q T U g f) (h' : Projects Q R U f e)
    (hc : Cut P Q) (hc' : Cut Q R) : Projects P R T g e := by
  unfold Projects
  rw [← hc.project hc']
  exact fun _ hp ↦ cover_mono P Q h' (h hp)

/-- A lower bound and a trace condition witnessing a reduction put the
entire event below the shadow. -/
theorem Ready.sub (h : Ready P Q g p) (hc : Cut P Q) (T : ZFSet.{u}) :
    event P T g ⊆ shadow P Q p := by
  obtain ⟨d, hd, he⟩ := h
  exact fun _ h ↦ (hc.principal _).down (le_of_event h hd) he

/-- A lower bound remains a lower bound after dropping the master requirements. -/
theorem event_sub (P : ForcingPoset V) (T g : ZFSet.{u}) : event P T g ⊆ bounds P g :=
  fun _ h ↦ (ZFSet.mem_inter.mp h).2

end TopologyByExample.Forcing.CaptureNoNew
