/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Internal.PiBound
public import TopologyByExample.Forcing.Internal.UpperTests

/-!
# The three alternatives on bounded spaces

Injective convergent sequences pass to the ambient space. For a βℕ
witness, closedness excludes every new common adherent point. A point
of countable π-character need not pass to the ambient space, so that
alternative is handled before applying the bounded test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M}
  {x y U V A B : ZFSet.{u}}


namespace Space.Part

variable (Y : S.Part) {f : ZFSet.{u}}

theorem sequence_ambient (hf : f ∈ funsIn M ZFSet.omega Y.val) :
    f ∈ funsIn M ZFSet.omega S.carrier := by
  obtain ⟨hm, hf⟩ := (mem_funsIn omega_mem Y.mem).mp hf
  exact (mem_funsIn omega_mem S.carrier_mem).mpr ⟨hm, isFunc_mono_right hf Y.subset⟩

theorem nontrivial_ambient (h : NontrivialSequence M Y.val Y.traces) :
    NontrivialSequence M S.carrier S.opens := by
  obtain ⟨f, hf, x, hx, hi, hc⟩ := h
  exact ⟨f, Y.sequence_ambient hf, x, Y.subset hx, hi, Y.converges_of_subspace hx hc⟩

theorem adherent_image_of_closed (hy : Y.IsClosed) (hx : x ∈ S.carrier)
    (hf : f ∈ funsIn M ZFSet.omega Y.val) (hs : A ⊆ ZFSet.omega)
    (h : AdherentImage S.opens f A x) : x ∈ Y.val ∧ AdherentImage Y.traces f A x := by
  have hm := ((mem_funsIn omega_mem Y.mem).mp hf).2
  constructor
  · by_contra hn
    obtain ⟨n, hn, hh⟩ := h _ hy (ZFSet.mem_sdiff.mpr ⟨hx, hn⟩)
    exact (ZFSet.mem_sdiff.mp hh).2 (apply_mem_codomain hm (hs hn))
  intro V hv hxv
  obtain ⟨U, hu, rfl⟩ := Y.mem_traces.mp hv
  obtain ⟨n, hn, hh⟩ := h _ hu (ZFSet.mem_inter.mp hxv).1
  exact ⟨n, hn, ZFSet.mem_inter.mpr ⟨hh, apply_mem_codomain hm (hs hn)⟩⟩

theorem beta_ambient (hy : Y.IsClosed) (hf : f ∈ funsIn M ZFSet.omega Y.val)
    (h : BetaSequence M Y.val Y.traces f) : BetaSequence M S.carrier S.opens f := by
  intro A ha x hx hl hr
  obtain ⟨hyx, hl'⟩ := Y.adherent_image_of_closed hy hx hf ((mem_powersetIn omega_mem).mp ha).2 hl
  exact h A ha x hyx hl' (Y.adherent_image_of_closed hy hx hf
    (fun _ hh ↦ (ZFSet.mem_sdiff.mp hh).1) hr).2

end Space.Part

/-- Test on closed subspaces of size at most the triple power set of ω. -/
noncomputable def TestBound.pi : TestBound.{u} where
  val := piBound
  mem := piBound_mem
  same := piBound_eq

theorem I.reduces : SpaceLaw.Reduces.{u} I.law TestBound.pi := by
  intro M N _ _ e h hp
  refine ForSpaces.iff_forall.mpr fun S hf hc hh ↦ ?_
  by_cases hpi : ∃ x ∈ S.carrier, CountablePiCharacter M S.opens x
  · exact .inr (.inl hpi)
  push Not at hpi
  have hx : S.carrier ≠ ∅ := fun he ↦ hf (he.symm ▸ isFiniteIn_empty)
  obtain ⟨Y, hi, hy, hfy, hn⟩ := hc.no_pi_subspace (S := S) hh h hx hpi
  rcases hp _ Y.mem _ Y.traces_mem Y.traces_topology hi hfy (hc.closed_subspace hy)
      (hh.subspace Y) with ⟨f, hf, hb⟩ | ⟨x, hx, hp⟩ | hs
  · exact .inl ⟨f, Y.sequence_ambient hf, Y.beta_ambient hy hf hb⟩
  · exact (hn x hx hp).elim
  · exact .inr (.inr (Y.nontrivial_ambient hs))

theorem I.middle {G : CTM.{u}} {E : Symmetric.Interval G}
    (h : E.Protects (piBound G.carrier)) : I E.middle.carrier ↔ I G.carrier :=
  I.reduces.middle h

end TopologyByExample.Forcing.Internal
