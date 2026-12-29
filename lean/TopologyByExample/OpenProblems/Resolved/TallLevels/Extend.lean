/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TallLevels.Unions
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Inserting a predecessor

Add a fresh point z immediately below a prescribed point y and
below the points above y. When y equals z this simply adds a new
point incomparable with all old points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TallOrder

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {K p z y x t : ZFSet.{u}}

/-- Graft one new minimum of its upper cone. -/
def graft (K p z y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun x t ↦ Rel p x t ∨ x = z ∧ (t = z ∨ Rel p y t)) K K

theorem graft_mem (hk : K ∈ M) (hp : p ∈ M) (hz : z ∈ M) (hy : y ∈ M) :
    graft K p z y ∈ M := by
  unfold graft Rel
  exact pairSep_mem (by zfdef) hk hk

theorem graft_iff (hp : Shape K p) (hz : z ∈ K) :
    Rel (graft K p z y) x t ↔ Rel p x t ∨ x = z ∧ (t = z ∨ Rel p y t) := by
  refine ⟨fun h ↦ (pair_mem_pairSep.mp h).2.2, fun h ↦ pair_mem_pairSep.mpr ⟨?_, ?_, h⟩⟩
  · rcases h with h | ⟨rfl, _⟩
    · exact (hp.ends h).1
    exact hz
  rcases h with h | ⟨_, rfl | h⟩
  · exact (hp.ends h).2
  · exact hz
  exact (hp.ends h).2

theorem graft_order (hp : Shape K p) (hz : z ∈ K) (hnew : z ∉ dom p) (hzy : z ⊆ y) :
    Shape K (graft K p z y) ∧ End K (graft K p z y) p ∧ dom (graft K p z y) ⊆ insert z (dom p) := by
  let q := graft K p z y
  have iff {a b} : Rel q a b ↔ Rel p a b ∨ a = z ∧ (b = z ∨ Rel p y b) := graft_iff hp hz
  have sub {a b} (h : Rel p a b) : Rel q a b := iff.mpr (.inl h)
  have self : Rel q z z := iff.mpr (.inr ⟨rfl, .inl rfl⟩)
  have eq {a} (h : Rel q a z) : a = z :=
    (iff.mp h).elim (fun e ↦ (hnew (hp.mem e)).elim) And.left
  have old {a b} (h : Rel q a b) (ha : a ≠ z) : Rel p a b :=
    (iff.mp h).resolve_right fun he ↦ ha he.1
  have he : End K q p := by
    refine ⟨?_, fun a ha b hb w hw e f ↦ ?_⟩
    · intro w hw
      obtain ⟨a, _, b, _, rfl⟩ := mem_prod.mp (hp.1 hw)
      exact sub hw
    by_cases h : w = z
    · subst w
      have hy {a} (ha : a ∈ dom p) (e : Rel q z a) : Rel p y a :=
        ((iff.mp e).resolve_left fun e' ↦ hnew e'.mem).2.resolve_left fun h' ↦
          hnew (h' ▸ ha)
      have hya := hy ha e
      exact ⟨y, (hp.ends hya).1, hya, hy hb f, iff.mpr (.inr
        ⟨rfl, .inr (hp.refl hya.mem)⟩)⟩
    exact ⟨w, hw, old e h, old f h, sub (hp.refl (old e h).mem)⟩
  have ht {a b d} (e : Rel q a b) (f : Rel q b d) : Rel q a d := by
    by_cases h : b = z
    · subst b
      rwa [eq e]
    have f' := old f h
    rcases iff.mp e with e | ⟨rfl, g⟩
    · exact sub (hp.trans e f')
    exact iff.mpr (.inr ⟨rfl, .inr (hp.trans (g.resolve_left h) f')⟩)
  have hd : dom q ⊆ insert z (dom p) := by
    intro a ha
    obtain ⟨b, e⟩ := mem_dom.mp ha
    exact mem_insert_iff.mpr ((iff.mp e).elim (fun h ↦ Or.inr h.mem) (fun h ↦ Or.inl h.1))
  refine ⟨⟨?_, ?_, fun _ _ _ _ _ _ ↦ ht, ?_⟩, he, hd⟩
  · intro a ha
    obtain ⟨b, hb, t, ht, rfl, _⟩ := mem_pairSep.mp ha
    exact pair_mem_prod.mpr ⟨hb, ht⟩
  · intro a _ b _ e
    rcases iff.mp e with h | ⟨rfl, rfl | h⟩
    · exact ⟨hp.ord h, sub (hp.refl h.mem), sub (hp.refl (hp.mem h))⟩
    · exact ⟨subset_rfl, self, self⟩
    exact ⟨hzy.trans (hp.ord h), self, sub (hp.refl (hp.mem h))⟩
  intro a _ b _ w hw h₁ h₂
  by_cases ha : a = z
  · subst a
    exact ⟨z, hz, self, eq h₁ ▸ h₂, fun _ _ h _ ↦ h⟩
  by_cases hb : b = z
  · subst b
    exact ⟨z, hz, eq h₂ ▸ h₁, self, fun _ _ _ h ↦ h⟩
  have mem {v} (e : Rel q w v) (hne : v ≠ z) : v ∈ dom p :=
    (iff.mp e).elim hp.mem fun h ↦ hp.mem (h.2.resolve_left hne)
  obtain ⟨d, _, hda, hdb, _⟩ := he.2 _ (mem h₁ ha) _ (mem h₂ hb) w hw h₁ h₂
  obtain ⟨v, hva, hvb, hglb⟩ := hp.glb hda hdb
  refine ⟨v, (hp.ends hva).1, sub hva, sub hvb, fun u hu e f ↦ ?_⟩
  obtain ⟨r, _, g, g', h⟩ := he.2 _ (mem h₁ ha) _ (mem h₂ hb) u hu e f
  exact ht h (sub (hglb r g g'))

namespace Params

theorem graft_le (c : Params M) (hp : p ∈ c.pool) (hz : z ∈ c.K) (hy : y ∈ c.K)
    (hn : z ∉ dom p) (hzy : z ⊆ y) : c.poset.Le (graft c.K p z y) p := by
  obtain ⟨h, he, hd⟩ := graft_order (c.shape hp) hz hn hzy
  have hq := graft_mem c.km (c.obj hp) (c.kmem hz) (c.kmem hy)
  have hdom := dom_mem (c.obj hp)
  exact c.le_iff.mpr ⟨c.mem_pool.mpr ⟨hq, h, c.small_sub (dom_mem hq) (insert_mem (c.kmem hz)
    hdom) hd (c.small_insert hdom (c.kmem hz) (c.size hp))⟩, hp, he⟩

theorem include_point (c : Params M) (hp : p ∈ c.pool) (hy : y ∈ c.K) :
    ∃ q, c.poset.Le q p ∧ y ∈ dom q := by
  by_cases h : y ∈ dom p
  · exact ⟨p, .refl hp, h⟩
  have e : Rel (graft c.K p y y) y y := (graft_iff (c.shape hp) hy).mpr
    (.inr ⟨rfl, .inl rfl⟩)
  exact ⟨_, c.graft_le hp hy hy h subset_rfl, e.mem⟩

end Params

end TopologyByExample.Forcing.TallOrder
