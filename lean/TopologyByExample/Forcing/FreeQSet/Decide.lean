/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Names
public import TopologyByExample.Forcing.FreeQSet.View
public import TopologyByExample.Forcing.FreeHechler.Submodel
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.Boolean.Maximum

/-!
# Deciding the visible part of a condition

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {α β R e T A θ K δ ξ m i t : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- All generic filters through a given condition give the indicated view. -/
@[expose] def Shows (B : Book M) (T A δ : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier)
    (p i t : ZFSet.{u}) : Prop :=
  ∀ G, ∀ hg : IsGeneric (B.poset (B.index_lt hβ)) G, p ∈ G →
    View (M.extend _ hg).carrier (val G (name B T A β)) δ i t

/-- An extension can decide what part of the stem lies below the cut. -/
theorem Names.decide (h : Names B T A) (hβ : β ∈ aleph2In M.carrier) (hpos : ∅ ∈ β)
    (hg : IsGeneric (B.poset (B.index_lt hβ)) G) (hd : δ ∈ M.carrier)
    (hi : i ∈ aleph1In M.carrier) :
    ∃ p ∈ G, ∃ t, Shows B T A δ hβ p i t := by
  let P := B.poset (B.index_lt hβ)
  obtain ⟨ht, hn, hv⟩ := h.entry β hβ hpos
  have ho := B.aleph1_stage _ hg
  obtain ⟨t, hT, hc⟩ := (hv G hg).view ho hd (by rwa [ho])
  let ρ : ℕ → P.Name
    | 0 => ⟨_, ht, hn⟩
    | 1 => P.checkName hd
    | 2 => P.checkName (trans aleph1In_mem hi)
    | _ + 3 => P.checkName hT
  obtain ⟨p, hpg, hforce⟩ := P.on_cone ρ _ uniform_view hg (by
    simp only [ρ, ForcingPoset.Name.eval_checkName]
    exact hc)
  refine ⟨p, hpg, t, fun H hh hph ↦ ?_⟩
  have he := hforce H hh hph
  simp only [ρ, ForcingPoset.Name.eval_checkName] at he
  exact he

/-- Every true reading can be forced by some member of the current generic. -/
theorem Names.stable (h : Names B T A) (hβ : β ∈ aleph2In M.carrier)
    (hpos : ∅ ∈ β) (hb : B.Good β) (hg : IsGeneric (B.poset (B.index_lt hβ)) G)
    (hd : δ ∈ M.carrier) (hi : i ∈ aleph1In M.carrier)
    (ht : View (M.extend _ hg).carrier (val G (name B T A β)) δ i t) :
    ∃ p ∈ G, Shows B T A δ hβ p i t := by
  obtain ⟨p, hp, a, hshow⟩ := h.decide hβ hpos hg hd hi
  have h₀ := (h.entry β hβ hpos).2.2 G hg
  have ho := B.aleph1_stage _ hg
  have eq := h₀.unique (by rw [ho]; exact B.rel_isPre hβ hb hg) (by rwa [ho]) ht
    (hshow G hg hp)
  exact ⟨_, hp, eq.symm ▸ hshow⟩

/-- Extra parameters needed to read the stage presentations in the submodel. -/
structure Inside (B : Book M) (T A θ K : ZFSet.{u}) : Prop extends B.Submodel A θ K where
  table : T ∈ K
  book : B.f ∈ K
  names_mem : A ∈ K

theorem Names.inside (h : Names B T A) (ht : T ∈ M.carrier) (l : List ZFSet.{u})
    (hl : ∀ x ∈ l, x ∈ M.carrier) :
    ∃ θ K, Inside B T A θ K ∧ ∀ x ∈ l, x ∈ K := by
  obtain ⟨θ, K, hk, h'⟩ := B.exists_submodel h.mem (T :: B.f :: A :: l)
    (by simpa [ht, B.mem, h.mem] using hl)
  simp only [List.forall_mem_cons] at h'
  exact ⟨_, _, ⟨hk, h'.1, h'.2.1, h'.2.2.1⟩, h'.2.2.2⟩

theorem Inside.name_mem (hk : Inside B T A θ K) (hβ : β ∈ aleph2In M.carrier) (hkβ : β ∈ K) :
    name B T A β ∈ K := by
  have hs := hk.stage β hkβ (B.index_lt hβ)
  exact hk.lookup hk.names_mem
    (hk.pair hs.points (hk.pair hs.order (hk.pair hk.table (hk.lookup hk.book hkβ))))

end TopologyByExample.Forcing.FreeQSet
