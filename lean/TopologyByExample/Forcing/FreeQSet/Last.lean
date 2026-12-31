/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Empty
public import TopologyByExample.Forcing.FreeQSet.SyncFamily
import TopologyByExample.Forcing.FreeHechler.Bit

/-!
# Choosing the last coordinate

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {α β R e T A θ K δ ξ m i t : ZFSet.{u}}
  {ι : Type} {G : ι → Set ZFSet.{u}} {c : ι → Bool} {p q : ι → ZFSet.{u}}

open Book Hechler

/-- The relation imposed on the labels at a coordinate, after the earlier
generic filters have been chosen. -/
@[expose] def Ready (B : Book M) (e T A K ξ m : ZFSet.{u}) (c : ι → Bool)
    (β : ZFSet.{u}) (G : ι → Set ZFSet.{u}) (x : ι → ZFSet.{u}) : Prop :=
  (β = ∅ → Sync M e (K ∩ aleph1In M.carrier) ξ m c x) ∧
  (∅ ∈ β → β ∈ K →
    SameView (fun i ↦ B.ext β (G i)) (codes B T A β G) (K ∩ aleph1In M.carrier) x)

variable {hβ : β ∈ aleph2In M.carrier} {x g : ι → ZFSet.{u}}

/-- Filters on the last coordinate agree below the cut when that coordinate is in
the submodel. They admit cofinally many tuples with the requisite matching. -/
structure Last (B : Book M) (e T A K ξ m : ZFSet.{u}) (c : ι → Bool)
    (hβ : β ∈ aleph2In M.carrier) (G : ι → Set ZFSet.{u}) (g : ι → ZFSet.{u}) : Prop where
  generic : ∀ i, IsGenericSet (B.ext β (G i)) (aleph1In M.carrier) (B.rel hβ (G i)) (g i)
  agree : β ∈ K → ∀ i j, ∀ t ∈ K ∩ aleph1In M.carrier, t ∈ g i → t ∈ g j
  cofinal : ∀ p : ι → ZFSet.{u}, (∀ i, p i ∈ g i) → ∃ q, (∀ i, q i ∈ g i) ∧
    (∀ i, ZFSet.pair (q i) (p i) ∈ B.rel hβ (G i)) ∧ Ready B e T A K ξ m c β G q

/-- At the first coordinate use the two kinds of Cohen rows. At later coordinates
outside the submodel the filters can be chosen independently. -/
theorem Setup.last [Finite ι] [Nonempty ι] (h : Setup B R e T A)
    (hk : Frame B e T A θ K ξ)
    (hg : ∀ i, IsGeneric (B.poset (B.index_lt hβ)) (G i)) (ha : Agrees K G)
    (hf : ∅ ∈ β → Fresh B T K β G) (hp : ∅ ∈ β → PairsForRows (B.poset (B.index_lt hβ)) T)
    (hx : ∀ i, x i ∈ aleph1In M.carrier) (hr : Ready B e T A K ξ m c β G x) :
    ∃ g, (∀ i, x i ∈ g i) ∧ Last B e T A K ξ m c hβ G g := by
  have pre (i) := B.rel_isPre hβ (h.stages.good _ hβ) (hg i)
  by_cases hz : β = ∅
  · subst β
    have he (i) := h.stages.first hβ _ (hg i)
    obtain ⟨i⟩ := ‹Nonempty ι›
    have hpre := pre i
    rw [he] at hpre
    obtain ⟨g, hg₁, hx', ht, hco⟩ := (hr.1 rfl).exists_family h.cohen h.start.mem hpre
      hk.toCountableElemModel hk.enumeration (fun ha ↦ hk.high (ZFSet.mem_inter.mp ha).1) hx
    refine ⟨g, hx', ⟨fun j ↦ ?_, fun _ ↦ ht, fun p hp ↦ ?_⟩⟩
    · rw [he, ext_zero (h₀ := B.index_lt hβ) (hg j)]
      exact hg₁ j
    obtain ⟨q, hq, hl, hs⟩ := hco p hp
    exact ⟨q, hq, fun j ↦ by rw [he]; exact hl j,
      fun _ ↦ hs, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
  have hpos := empty_mem_of_isOrdinal (B.index_ordinal (B.index_lt hβ)) hz
  by_cases hb : β ∈ K
  · obtain ⟨g, hg, hx', he, hco⟩ := h.coordinate (hβ := hβ) hk.toInside hb hpos hg ha
      (hf hpos) (hp hpos) hx (hr.2 hpos hb)
    refine ⟨g, hx', ⟨hg, fun _ ↦ he, fun p hp ↦ ?_⟩⟩
    obtain ⟨q, hq, hl, hs⟩ := hco p hp
    exact ⟨q, hq, hl, fun h ↦ (hz h).elim, fun _ _ ↦ hs⟩
  choose g hg' hx' using fun i ↦ exists_genericSet_mem (N := M.extend _ (hg i))
    (B.subset_ext _ (hg i) aleph1In_mem) (B.rel_mem_ext hβ (hg i)) (pre i) (hx i)
  exact ⟨g, hx', ⟨hg', fun h ↦ (hb h).elim, fun p hp ↦ ⟨p, hp,
    fun i ↦ (pre i).refl _ ((hg' i).sub (hp i)), fun h ↦ (hz h).elim,
    fun _ h ↦ (hb h).elim⟩⟩⟩

end TopologyByExample.Forcing.FreeQSet
