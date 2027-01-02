/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.Maximal
public import TopologyByExample.Forcing.CompactPoints.Internal

/-!
# Ultrafilters from maximal families without finite covers

For any internal set, the internal subsets omitted from a maximal noncovering
family form an ultrafilter. The statement uses the same algebraic clauses as
the forcing principle for compact points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X A J : ZFSet.{u}}
  {P Q : ZFSet.{u} → Prop}

/-- Membership in a set outside the maximal family is forced by finitely many
negative membership tests. -/
theorem outside_of_not_mem (hj : FiniteCover.Maximal M X (powersetIn M X) J)
    (ha : A ∈ powersetIn M X) (hn : A ∉ J) : Outside M X J fun x ↦ x ∈ A := by
  obtain ⟨F, hf, hs, he⟩ := hj.covers A ha hn
  refine ⟨F, hf, hs, fun x hx h ↦ ?_⟩
  by_contra hn'
  obtain ⟨U, hu, hxU⟩ := he x hx hn'
  exact h U hu hxU

theorem Outside.and (h : Outside M X J P) (h' : Outside M X J Q) (hX : X ∈ M) :
    Outside M X J fun x ↦ P x ∧ Q x := by
  obtain ⟨F, hf, hs, hp⟩ := h
  obtain ⟨G, hg, hs', hq⟩ := h'
  refine ⟨_, union_mem_finSubsetsIn (powersetIn_mem hX) hf hg, fun _ hx ↦
    (ZFSet.mem_union.mp hx).elim (hs ·) (hs' ·), fun x hx h ↦ ?_⟩
  exact ⟨hp x hx fun _ hu ↦ h _ (ZFSet.mem_union.mpr (.inl hu)),
    hq x hx fun _ hu ↦ h _ (ZFSet.mem_union.mpr (.inr hu))⟩

theorem Outside.exists (h : Outside M X J P)
    (hj : FiniteCover.Maximal M X (powersetIn M X) J) : ∃ x ∈ X, P x := by
  obtain ⟨F, hf, hs, hp⟩ := h
  obtain ⟨x, hx, he⟩ := hj.avoids F hf hs
  exact ⟨x, hx, hp x hx he⟩

/-- The dual of a maximal noncovering family is an ultrafilter. -/
theorem isUltraOn_of_maximal (hX : X ∈ M)
    (hj : FiniteCover.Maximal M X (powersetIn M X) J) :
    IsUltraOn X (powersetIn M X) (· ∈ powersetIn M X \ J) := by
  have ho {A} (ha : A ∈ powersetIn M X \ J) : Outside M X J fun x ↦ x ∈ A :=
    outside_of_not_mem hj (ZFSet.mem_sdiff.mp ha).1 (ZFSet.mem_sdiff.mp ha).2
  refine ⟨fun A _ B hb hs ha ↦ ZFSet.mem_sdiff.mpr
    ⟨hb, (ho ha).not_mem hX hj (fun _ _ h ↦ hs h)⟩, ?_, ?_⟩
  · intro A _ B _ C hc he ha hb
    exact ZFSet.mem_sdiff.mpr ⟨hc, ((ho ha).and (ho hb) hX).not_mem hX hj
      fun x hx ↦ (he x hx).mpr⟩
  · intro A ha B hb he
    constructor
    · intro hb' ha'
      obtain ⟨x, hx, h₁, h₂⟩ := ((ho ha').and (ho hb') hX).exists hj
      exact (he x hx).mp h₂ h₁
    · intro hn
      have h : A ∈ J := Classical.byContradiction fun h ↦ hn (ZFSet.mem_sdiff.mpr ⟨ha, h⟩)
      have h' : Outside M X J fun x ↦ x ∉ A :=
        ⟨_, singleton_mem_finSubsetsIn (powersetIn_mem hX) ha,
          fun _ h' ↦ ZFSet.mem_singleton.mp h' ▸ h,
          fun _ _ h' ↦ h' A (ZFSet.mem_singleton.mpr rfl)⟩
      exact ZFSet.mem_sdiff.mpr ⟨hb, h'.not_mem hX hj fun x hx ↦ (he x hx).mpr⟩

end TopologyByExample.Forcing.Internal
