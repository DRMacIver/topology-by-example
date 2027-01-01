/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.DoubleNorm
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Amalgamating a system with its image

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R p q h E F a b x y : ZFSet.{u}} {j : ℕ}

namespace IsDouble

variable (ht : IsThinTree V T R) (hp : IsSys T R p) (m : Mirrors T R p h) (d : IsDouble p h q)

include d in
private theorem level (hp : IsSys T R p) (j : ℕ) :
    {z | ∃ E a, z = ZFSet.pair E a ∧ Nd q j E a}.Finite := by
  let S := fun z ↦ {w | ∃ E a, z = ZFSet.pair E a ∧ w = ZFSet.pair (dup h E) (dup h a)}
  refine ((hp.level j).biUnion (t := S) ?_).subset ?_
  · rintro _ ⟨E, a, rfl, -⟩
    refine (Set.finite_singleton (ZFSet.pair (dup h E) (dup h a))).subset ?_
    rintro w ⟨F, b, he, rfl⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact Set.mem_singleton _
  · rintro _ ⟨F, b, rfl, hn⟩
    obtain ⟨E, a, hn', rfl, rfl⟩ := d.nd.mp hn
    exact Set.mem_iUnion₂.mpr ⟨ZFSet.pair E a, ⟨E, a, rfl, hn'⟩, E, a, rfl, rfl⟩

include ht hp m d

theorem isSys : IsSys T R q where
  shape := d.shape
  sub := by
    intro j F b hn
    obtain ⟨E, a, hn', rfl, rfl⟩ := d.nd.mp hn
    exact m.sub (hp.sub hn') fun _ hx ↦ hn'.inDom hx
  fin := by
    intro j F b hn
    obtain ⟨E, a, hn', rfl, rfl⟩ := d.nd.mp hn
    exact finite_dup h (hp.fin hn')
  mem := by
    intro j F b hn
    obtain ⟨E, a, hn', rfl, rfl⟩ := d.nd.mp hn
    exact dup_mono h (hp.mem hn')
  anti := by
    intro j F b hn x hx0 y hy0 hxy
    obtain ⟨E, a, hn', rfl, rfl⟩ := d.nd.mp hn
    have hd : ∀ x ∈ a, InDom p x := fun _ h ↦ hn'.inDom (hp.mem hn' h)
    rcases mem_dup.mp hx0 with hx | ⟨x, hx, rfl⟩ <;>
      rcases mem_dup.mp hy0 with hy | ⟨y, hy, rfl⟩
    · exact hp.anti hn' _ hx _ hy hxy
    · have hfix := m.cross (hd _ hx) (hd _ hy) (.inl hxy)
      rw [hfix] at hxy ⊢
      exact hp.anti hn' _ hx _ hy hxy
    · have hfix := m.cross (hd _ hy) (hd _ hx) (.inr hxy)
      rw [hfix] at hxy ⊢
      exact hp.anti hn' _ hx _ hy hxy
    · exact congrArg (apply h) (hp.anti hn' _ hx _ hy (m.le (hd _ hx) (hd _ hy) hxy))
  root := by
    obtain ⟨E, a, h0, hu⟩ := hp.root
    refine ⟨_, _, d.lift h0, fun F b hn ↦ ?_⟩
    obtain ⟨E', a', hn', rfl, rfl⟩ := d.nd.mp hn
    obtain ⟨rfl, rfl⟩ := hu _ _ hn'
    exact ⟨rfl, rfl⟩
  level := d.level hp
  pred := by
    intro j F b hn
    obtain ⟨E, a, hn', rfl, rfl⟩ := d.nd.mp hn
    obtain ⟨_, _, hs, ha⟩ := hp.pred hn'
    exact ⟨_, _, d.lift hs, m.above ht hp hs hn' ha⟩
  sep := by
    intro j F b F' b' hn hs he
    obtain ⟨E, a, hn', rfl, rfl⟩ := d.nd.mp hn
    obtain ⟨E', a', hs', rfl, rfl⟩ := d.nd.mp hs
    have h1 : ∀ x ∈ a, InDom p x := fun _ hx ↦ hn'.inDom (hp.mem hn' hx)
    have h2 : ∀ x ∈ a', InDom p x := fun _ hx ↦ hs'.inDom (hp.mem hs' hx)
    obtain ⟨rfl, rfl⟩ := hp.sep hn' hs' fun x hx hx' ↦
      (m.orig ht hp h1 (hn'.inDom hx)).symm.trans
        ((he x (dup_sub _ _ hx) (dup_sub _ _ hx')).trans (m.orig ht hp h2 (hs'.inDom hx')))
    exact ⟨rfl, rfl⟩
  norm n := by
    obtain ⟨i, hi⟩ := hp.norm (n + n)
    refine ⟨i, fun j hj {F b} hn ↦ ?_⟩
    obtain ⟨E, a, hn', rfl, rfl⟩ := d.nd.mp hn
    exact m.norm ht hp d hn' (hi j hj hn')
  succ := by
    intro j F b hn
    obtain ⟨E, a, hn', rfl, rfl⟩ := d.nd.mp hn
    exact m.norm ht hp d hn' (hp.succ hn')
  full := by
    intro x hx
    rcases d.dom.mp hx with hx | ⟨y, hy, rfl⟩
    · obtain ⟨i, hi⟩ := hp.full hx
      refine ⟨i, fun {F b} hn ↦ ?_⟩
      obtain ⟨E, a, hn', rfl, rfl⟩ := d.nd.mp hn
      exact dup_sub _ _ (hi hn')
    · obtain ⟨i, hi⟩ := hp.full hy
      refine ⟨i, fun {F b} hn ↦ ?_⟩
      obtain ⟨E, a, hn', rfl, rfl⟩ := d.nd.mp hn
      exact dup_image _ (hi hn')
  down := by
    intro x y hx hy hyx
    rcases d.dom.mp hx with hx | ⟨z, hz, rfl⟩
    · exact d.dom.mpr (.inl (hp.down hx hy hyx))
    · exact d.dom.mpr (.inr (m.down hz hy hyx))

theorem below : Below q p := by
  refine ⟨fun _ hx ↦ d.dom.mpr (.inl hx), fun j F b hn ↦ ?_⟩
  obtain ⟨E, a, hn', rfl, rfl⟩ := d.nd.mp hn
  exact ⟨j, E, a, hn', dup_sub _ _, fun x hx hxd ↦
    (m.orig ht hp (fun _ hz ↦ hn'.inDom hz) hxd).mp hx, fun x hxd ↦
      m.orig ht hp (fun _ hz ↦ hn'.inDom (hp.mem hn' hz)) hxd⟩

end IsDouble

assert_standard_axioms IsDouble.isSys
assert_standard_axioms IsDouble.below

end TopologyByExample.Forcing.CompactLSpaces
