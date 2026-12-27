/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reading.Enumeration
public import TopologyByExample.Forcing.Boolean.SetOrder
public import TopologyByExample.Forcing.Capture.Iteration.Basic.EntryNames

/-!
# Guides for a family of inclusion orders

A guide specifies a set of conditions closed under intersection.
The family of guides covers the iterand. Forcing can change the iterand
and the guides. The prefix only needs a name for the family of sets and
a table of names enumerating the members of each set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel CapturePatterns


variable {V : Set ZFSet.{u}} [TransitiveModel V] {D S : ZFSet.{u}}

/-- A cover by families closed under intersection. -/
structure GuideCover (Q : ForcingPoset V) (D S : ZFSet.{u}) : Prop where
  order : Q.SetOrder
  subset : ∀ ⦃d⦄, d ∈ D → apply S d ⊆ Q.P
  meet : ∀ ⦃d p q⦄, d ∈ D → p ∈ apply S d → q ∈ apply S d → p ∩ q ∈ apply S d
  cover : ∀ ⦃p⦄, p ∈ Q.P → ∃ d ∈ D, p ∈ apply S d

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {wide : Bool} {X n ξ η p a b e : ZFSet.{u}}

/-- A name for a family of guides and a complete list of entries. -/
structure GuideTable (P : ForcingPoset M.carrier) (W : P.Name)
    (X : ZFSet.{u}) (wide : Bool) : Prop where
  table : P.NameTable (letters M.carrier wide) (aleph1In M.carrier) X W.row
  covers : ∀ G, ∀ hg : IsGeneric P G, ∃ Q : ForcingPoset (M.extend _ hg).carrier,
    GuideCover Q (letters M.carrier wide) (W.eval hg)

namespace GuideTable

variable {W : P.Name} (H : GuideTable P W X wide)
include H

theorem names : EntryNames P X wide :=
  ⟨H.table.mem, fun _ he ↦
    ⟨apply_mem H.table.mem (trans (entries_mem wide) he), H.table.name he⟩⟩

theorem tag (hg : IsGeneric P G) (hn : n ∈ letters M.carrier wide)
    (hp : p ∈ apply (W.eval hg) n) :
    ∃ i ∈ aleph1In M.carrier, val G (apply X (ZFSet.pair n i)) = p := by
  obtain ⟨Q, hq⟩ := H.covers G hg
  exact H.table.tag ⟨_, omega_subset_aleph1In ZFSet.omega_zero⟩ hn hg
    (trans Q.P_mem (hq.subset hn hp)) hp

theorem encode (hn : n ∈ letters M.carrier wide) (τ : P.Name)
    (h : ∀ G, ∀ hg : IsGeneric P G, ∃ i ∈ aleph1In M.carrier,
      τ.eval hg = val G (apply X (ZFSet.pair n i))) :
    ∃ i ∈ aleph1In M.carrier, ∀ G, ∀ hg : IsGeneric P G,
      val G (apply X (ZFSet.pair n i)) = τ.eval hg := by
  refine H.table.complete hn τ fun G hg ↦ ?_
  obtain ⟨_, hi, he⟩ := h G hg
  rw [he]
  exact H.table.valid hn hi hg

theorem meet (hn : n ∈ letters M.carrier wide) (hξ : ξ ∈ aleph1In M.carrier)
    (hη : η ∈ aleph1In M.carrier) :
    ∃ ζ ∈ aleph1In M.carrier, ∀ G, IsGeneric P G → val G (apply X (ZFSet.pair n ζ)) =
      val G (apply X (ZFSet.pair n ξ)) ∩ val G (apply X (ZFSet.pair n η)) := by
  let a := H.names.entry (mem_entries.mpr ⟨hn, hξ⟩)
  let b := H.names.entry (mem_entries.mpr ⟨hn, hη⟩)
  let τ := name% P [s := a, t := b] in _V => s ∩ t
  have he (G) (hg : IsGeneric P G) : τ.eval hg = a.eval hg ∩ b.eval hg := by
    simp only [τ, forcing_simps]
  obtain ⟨i, hi, h⟩ := H.table.complete hn τ fun G hg ↦ by
    obtain ⟨_, hq⟩ := H.covers G hg
    rw [he G hg]
    exact hq.meet hn (H.table.valid hn hξ hg) (H.table.valid hn hη hg)
  exact ⟨i, hi, fun G hg ↦ (h G hg).trans (he G hg)⟩

end GuideTable

end TopologyByExample.Forcing.CaptureIteration
