/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.FiniteFamilies

/-!
# All but finitely many elements in a membership model

Cofiniteness is witnessed by an internal finite set. The predicate
itself need not be definable to use the elementary filter rules.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

/-- P holds off a finite subset of A. -/
abbrev CofiniteOn (M : MembershipModel.{u}) (w A : M.Domain) (P : M.Domain → Prop) : Prop :=
  ∃ D, FinitePart M w A D ∧ ∀ x ∈ A, x ∉ D → P x

namespace CofiniteOn

variable {M : MembershipModel.{u}} {w A x : M.Domain} {P Q : M.Domain → Prop}

theorem mono (h : CofiniteOn M w A P) (e : ∀ x ∈ A, P x → Q x) : CofiniteOn M w A Q := by
  obtain ⟨D, hd, k⟩ := h
  exact ⟨D, hd, fun x hx hn => e x hx (k x hx hn)⟩

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem of_all (hw : M.Naturals w) (h : ∀ x ∈ A, P x) : CofiniteOn M w A P := by
  obtain ⟨o, _, ho⟩ := hw.zero
  exact ⟨o, ⟨ho.subset _, Finite.zero hw ho⟩, fun x hx _ => h x hx⟩

theorem except (hw : M.Naturals w) (hx : x ∈ A) (h : ∀ y ∈ A, y ≠ x → P y) :
    CofiniteOn M w A P := by
  refine ⟨M.single x, ⟨?_, Finite.single hw x⟩, ?_⟩
  · intro y hy
    obtain rfl := (M.mem_single x y).mp hy
    exact hx
  exact fun _ hy hn => h _ hy fun e => hn ((M.mem_single _ _).mpr e)

theorem and (h : CofiniteOn M w A P) (k : CofiniteOn M w A Q) (hw : M.Naturals w) :
    CofiniteOn M w A fun x => P x ∧ Q x := by
  obtain ⟨B, ⟨hs, hb⟩, h⟩ := h
  obtain ⟨C, ⟨ht, hc⟩, k⟩ := k
  exact ⟨M.join B C, ⟨fun _ hy => (mem_join.mp hy).elim (hs _) (ht _), hb.join hc hw⟩,
    fun x hx hn => ⟨h x hx fun e => hn (mem_join.mpr (.inl e)),
      k x hx fun e => hn (mem_join.mpr (.inr e))⟩⟩

end CofiniteOn

end Topology

end TopologyByExample.Forcing.MembershipModel
