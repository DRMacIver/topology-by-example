/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Induction
public import TopologyByExample.Forcing.Capture.Frame.Start.Borel
public import TopologyByExample.Forcing.Capture.Steps.Branch.Fixed

/-!
# Evaluation at a single level

Any code with ground values in every extension can be read on one level.
In particular this applies to every name for a Borel trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

open CaptureVertices CaptureEvents

namespace Tall

variable {M : CTM.{u}} {G : Set ZFSet.{u}}
variable {Ω π α β γ k l a b n B C D E F X Y U R S T p q r x y z f m t : ZFSet.{u}}

variable (H : Tall M.carrier Ω π)
include H

/-- Each event taking old values is constant locally. -/
theorem locally (ht : T ∈ M.carrier) (he : Code H.poset T E)
    (hY : Y ∈ M.carrier) (hs : ∀ y ∈ Y, y ⊆ T)
    (hv : ∀ G, IsGeneric H.poset G → eval T E G ∈ Y)
    (hg : IsGeneric H.poset G) :
    ∃ p ∈ G, ∃ y ∈ Y, Same H.poset T E (ZFSet.prod H.poset.P y) p := by
  have hy := hv _ hg
  have hy' := trans hY hy
  have hc := const_code H.poset hy' (hs _ hy)
  obtain ⟨p, hp, hh⟩ := same_of_eq ht he hc hg (by
    ext t
    rw [hc.eval_iff, happens_const hg.toIsFilter])
  exact ⟨_, hp, _, hy, hh⟩

/-- Above one level all cones decide the value of the code. -/
theorem values_high (ht : T ∈ M.carrier) (he : Code H.poset T E)
    (hy : Y ∈ M.carrier) (hs : ∀ y ∈ Y, y ⊆ T)
    (hv : ∀ G, IsGeneric H.poset G → eval T E G ∈ Y) :
    ∃ α ∈ Ω, ∀ β ∈ Ω, α ⊆ β → ∀ k ∈ ZFSet.omega, ∃ y ∈ Y,
      Same H.poset T E (ZFSet.prod H.poset.P y) (cone Ω π β k) := by
  have hE := he.mem
  have hP := H.poset.P_mem
  have hd : Definable1 M.carrier fun p ↦
      ∃ y ∈ Y, Same H.poset T E (ZFSet.prod H.poset.P y) p := by
    zfdef [def_same H.poset ht, def_product, product_mem]
  obtain ⟨α, ha, hh⟩ := H.high hd (by
    intro p hp
    obtain ⟨G, hg, hp'⟩ := exists_generic M H.poset hp
    obtain ⟨q, hq, y, hy', he'⟩ := H.locally ht he hy hs hv hg
    obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp' hq
    exact ⟨_, hg.subset hr, hrp, _, hy', he'.mono hrq⟩)
  refine ⟨_, ha, ?_⟩
  intro β hb hab k hk
  obtain ⟨p, hp, hn, y, hy', hh'⟩ := hh _ hb hab _ hk
  exact ⟨_, hy', hh'.mono (cone_le H.levels hp hn)⟩

/-- The value on each node of one level can be selected internally. -/
theorem values (ht : T ∈ M.carrier) (he : Code H.poset T E)
    (hy : Y ∈ M.carrier) (hs : ∀ y ∈ Y, y ⊆ T)
    (hv : ∀ G, IsGeneric H.poset G → eval T E G ∈ Y) :
    ∃ α ∈ Ω, ∀ β ∈ Ω, α ⊆ β → ∃ f ∈ M.carrier, ZFSet.IsFunc ZFSet.omega Y f ∧
      ∀ k ∈ ZFSet.omega, ∀ G, IsGeneric H.poset G → cone Ω π β k ∈ G →
        eval T E G = apply f k := by
  obtain ⟨α, ha, hh⟩ := H.values_high ht he hy hs hv
  refine ⟨_, ha, ?_⟩
  intro β hb hab
  have hE := he.mem
  have hP := H.poset.P_mem
  have hβ := trans H.levels.indices hb
  have ho := H.levels.indices
  have hπ := H.levels.mem
  have hcone : ∀ β ∈ M.carrier, ∀ k ∈ M.carrier, cone Ω π β k ∈ M.carrier :=
    fun _ hb _ hk ↦ cone_mem ho hπ hb hk
  have hd : Definable2 M.carrier fun k y ↦
      Same H.poset T E (ZFSet.prod H.poset.P y) (cone Ω π β k) := by
    zfdef [def_same H.poset ht, def_product, product_mem, def_cone ho hπ, hcone]
  obtain ⟨f, hf, hff, he'⟩ := exists_selector_of_definable omega_mem hy hd (hh _ hb hab)
  refine ⟨_, hf, hff, ?_⟩
  intro k hk G hg hn
  have hfk := apply_mem_codomain hff hk
  have hc := const_code H.poset (trans hy hfk) (hs _ hfk)
  rw [(he' _ hk).eq ht he hc hg hn]
  exact ZFSet.ext fun _ ↦ hc.eval_iff.trans (happens_const hg.toIsFilter)

open CaptureTraces

/-- Every Borel name is a name for a member of the ground σ-algebra. -/
theorem old_borel (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (he : Borel H.poset X m E)
    (hg : IsGeneric H.poset G) : eval (tuples M.carrier X m) E G ∈ borel M.carrier X m := by
  rw [← (H.fixed hg).borel_eq hx hm]
  exact ((borel_iff hx hm).mp he).2 _ hg

/-- One level reads a name for a Borel trace. -/
theorem borel_level (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (he : Borel H.poset X m E) :
    ∃ α ∈ Ω, ∀ β ∈ Ω, α ⊆ β → ∃ f ∈ M.carrier,
      ZFSet.IsFunc ZFSet.omega (borel M.carrier X m) f ∧
      ∀ k ∈ ZFSet.omega, ∀ G, IsGeneric H.poset G → cone Ω π β k ∈ G →
        eval (tuples M.carrier X m) E G = apply f k :=
  H.values (tuples_mem _ hx _ (trans omega_mem hm)) ((borel_iff hx hm).mp he).1
    (borel_mem _ hx _ (trans omega_mem hm)) (fun _ ↦ borel_sub hx (trans omega_mem hm))
    fun _ ↦ H.old_borel hx hm he

end Tall


end TopologyByExample.Forcing.CaptureBranch
