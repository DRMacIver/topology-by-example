/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Prefix
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Lifting a tuple at a coordinate in the submodel

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u v

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {α β R e T A θ K δ ξ m i t : ZFSet.{u}}
  {ι : Type v} {G : ι → Set ZFSet.{u}}

variable {hβ : β ∈ aleph2In M.carrier}

/-- All the presentation codes in a family of prefix extensions. -/
@[expose] def codes (B : Book M) (T A β : ZFSet.{u}) (G : ι → Set ZFSet.{u})
    (i : ι) : ZFSet.{u} := val (G i) (name B T A β)

theorem Setup.presentations (h : Setup B R e T A) (hk : Inside B T A θ K)
    (hb : β ∈ K) (hpos : ∅ ∈ β) (hg : ∀ i, IsGeneric (B.poset (B.index_lt hβ)) (G i))
    (ha : Agrees K G) (hf : Fresh B T K β G) (hp : PairsForRows (B.poset (B.index_lt hβ)) T) :
    ∃ d : ∀ i, Presentation (M.extend _ (hg i)).carrier (aleph1In M.carrier)
      (B.rel hβ (G i)) (codes B T A β G i),
      (∀ i j, Compares (d i) (d j) (K ∩ aleph1In M.carrier)) ∧ ∀ i, (d i).Reflects := by
  choose d ht hg' using fun i ↦ ((h.names.entry β hβ hpos).2.2 _ (hg i)).presentation
    (B.aleph1_stage _ (hg i)) (B.rel_mem_ext _ (hg i))
    (B.rel_isPre hβ (h.stages.good _ hβ) (hg i))
  exact ⟨d, h.compare hk hb hpos hg ha hf d ht hg',
    fun i ↦ h.reflects hpos (hg i) hp (d i) (ht i) (hg' i)⟩

/-- An arbitrary single condition can be extended to a matching tuple. -/
theorem Setup.lift (h : Setup B R e T A) (hk : Inside B T A θ K)
    (hb : β ∈ K) (hpos : ∅ ∈ β) (hg : ∀ i, IsGeneric (B.poset (B.index_lt hβ)) (G i))
    (ha : Agrees K G) (hf : Fresh B T K β G) (hp : PairsForRows (B.poset (B.index_lt hβ)) T)
    (i : ι) {a : ZFSet.{u}} (hx : a ∈ aleph1In M.carrier) :
    ∃ x : ι → ZFSet.{u}, x i = a ∧ (∀ j, x j ∈ aleph1In M.carrier) ∧
      SameView (fun j ↦ B.ext β (G j)) (codes B T A β G) (K ∩ aleph1In M.carrier) x := by
  classical
  obtain ⟨d, hc, -⟩ := h.presentations (hβ := hβ) hk hb hpos hg ha hf hp
  obtain ⟨t, ht⟩ := (d i).view hx
    (B.subset_ext _ (hg i) (inter_mem hk.internal aleph1In_mem))
  choose x hx' hxv using fun j ↦ (hc i j).lift hx ht
  refine ⟨Function.update x i a, Function.update_self .., fun j ↦ ?_, ⟨t, fun j ↦ ?_⟩⟩
  · by_cases hji : j = i
    · subst j
      simpa using hx
    rw [Function.update_of_ne hji]
    exact hx' j
  · by_cases hji : j = i
    · subst j
      rw [Function.update_self]
      exact ht
    rw [Function.update_of_ne hji]
    exact hxv j

/-- Extend the tuple of generics to an iteration coordinate in the submodel. -/
theorem Setup.coordinate [Finite ι] [Nonempty ι] (h : Setup B R e T A)
    (hk : Inside B T A θ K) (hb : β ∈ K) (hpos : ∅ ∈ β)
    (hg : ∀ i, IsGeneric (B.poset (B.index_lt hβ)) (G i))
    (ha : Agrees K G) (hf : Fresh B T K β G) (hp : PairsForRows (B.poset (B.index_lt hβ)) T)
    {x : ι → ZFSet.{u}} (hx : ∀ i, x i ∈ aleph1In M.carrier)
    (hm : SameView (fun i ↦ B.ext β (G i)) (codes B T A β G) (K ∩ aleph1In M.carrier) x) :
    ∃ g : ι → ZFSet.{u}, (∀ i, Hechler.IsGenericSet (B.ext β (G i)) (aleph1In M.carrier)
        (B.rel hβ (G i)) (g i)) ∧ (∀ i, x i ∈ g i) ∧
      (∀ i j, ∀ t ∈ K ∩ aleph1In M.carrier, t ∈ g i → t ∈ g j) ∧
      ∀ p : ι → ZFSet.{u}, (∀ i, p i ∈ g i) → ∃ q, (∀ i, q i ∈ g i) ∧
        (∀ i, ZFSet.pair (q i) (p i) ∈ B.rel hβ (G i)) ∧
          SameView (fun i ↦ B.ext β (G i)) (codes B T A β G) (K ∩ aleph1In M.carrier) q := by
  obtain ⟨d, hc, hr⟩ := h.presentations (hβ := hβ) hk hb hpos hg ha hf hp
  let _ : ∀ i, TransitiveModel (B.ext β (G i)) := fun i ↦ B.ext_model _ (hg i)
  exact exists_coordinate (d := d) hc hr (fun i ↦ (M.extend _ (hg i)).countable) hx hm

end TopologyByExample.Forcing.FreeQSet
