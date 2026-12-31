/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.Closed
public import TopologyByExample.Forcing.Preservation.Cardinals
public import TopologyByExample.Forcing.CohenSymmetry.Closure
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Partial orders of countable support

A condition is an order on a countable subset of ω₂, respecting
the ordinal ordering, in which each nonempty intersection of two
principal ideals is principal. Extensions preserve the old intersections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TallOrder

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Comparison in the coded relation. -/
def Rel (p x y : ZFSet.{u}) : Prop := pair x y ∈ p

/-- The relations allowed on a subset of K. -/
def Shape (K p : ZFSet.{u}) : Prop :=
  p ⊆ prod K K ∧
  (∀ x ∈ K, ∀ y ∈ K, Rel p x y → x ⊆ y ∧ Rel p x x ∧ Rel p y y) ∧
  (∀ x ∈ K, ∀ y ∈ K, ∀ z ∈ K, Rel p x y → Rel p y z → Rel p x z) ∧
  ∀ x ∈ K, ∀ y ∈ K, ∀ z ∈ K, Rel p z x → Rel p z y →
    ∃ b ∈ K, Rel p b x ∧ Rel p b y ∧ ∀ w ∈ K, Rel p w x → Rel p w y → Rel p w b

/-- Every new common predecessor lies below an old common predecessor. -/
def End (K q p : ZFSet.{u}) : Prop :=
  p ⊆ q ∧ ∀ x ∈ dom p, ∀ y ∈ dom p, ∀ z ∈ K,
    Rel q z x → Rel q z y → ∃ b ∈ K, Rel p b x ∧ Rel p b y ∧ Rel q z b

variable {K p q r x y z : ZFSet.{u}}

theorem Rel.mem (h : Rel p x y) : x ∈ dom p := mem_dom.mpr ⟨y, h⟩

theorem Shape.ends (h : Shape K p) (e : Rel p x y) : x ∈ K ∧ y ∈ K :=
  pair_mem_prod.mp (h.1 e)

theorem Shape.sub (h : Shape K p) : dom p ⊆ K := by
  intro a ha
  obtain ⟨b, hab⟩ := mem_dom.mp ha
  exact (h.ends hab).1

theorem Shape.ord (h : Shape K p) (e : Rel p x y) : x ⊆ y :=
  (h.2.1 _ (h.ends e).1 _ (h.ends e).2 e).1

theorem Shape.mem (h : Shape K p) (e : Rel p x y) : y ∈ dom p :=
  (h.2.1 _ (h.ends e).1 _ (h.ends e).2 e).2.2.mem

theorem Shape.refl (h : Shape K p) (hx : x ∈ dom p) : Rel p x x := by
  obtain ⟨y, e⟩ := mem_dom.mp hx
  exact (h.2.1 _ (h.sub hx) _ (h.ends e).2 e).2.1

theorem Shape.trans (h : Shape K p) (e : Rel p x y) (f : Rel p y z) : Rel p x z :=
  h.2.2.1 _ (h.ends e).1 _ (h.ends e).2 _ (h.ends f).2 e f

theorem Shape.glb (h : Shape K p) (e : Rel p z x) (f : Rel p z y) :
    ∃ b, Rel p b x ∧ Rel p b y ∧ ∀ w, Rel p w x → Rel p w y → Rel p w b := by
  obtain ⟨b, _, hb, hc, he⟩ := h.2.2.2 _ (h.ends e).2 _ (h.ends f).2 _ (h.ends e).1 e f
  exact ⟨b, hb, hc, fun _ hw ↦ he _ (h.ends hw).1 hw⟩

theorem End.sub (h : End K q p) : dom p ⊆ dom q := by
  intro a ha
  obtain ⟨b, hb⟩ := mem_dom.mp ha
  exact mem_dom.mpr ⟨b, h.1 hb⟩

theorem End.up (h : End K q p) (e : Rel p x y) : Rel q x y := h.1 e

theorem End.down (h : End K q p) (hp : Shape K p) (hq : Shape K q)
    (hx : x ∈ dom p) (hy : y ∈ dom p) (e : Rel q x y) : Rel p x y := by
  obtain ⟨b, _, hb, hb', he⟩ := h.2 _ hx _ hy _ (hp.sub hx) (h.up (hp.refl hx)) e
  rwa [subset_antisymm (hq.ord he) (hp.ord hb)]

theorem End.refl (h : Shape K p) : End K p p :=
  ⟨subset_rfl, fun _ _ _ _ z hz hx hy ↦ ⟨z, hz, hx, hy, h.refl hx.mem⟩⟩

theorem End.trans (h : End K r q) (g : End K q p) (hr : Shape K r) : End K r p := by
  refine ⟨g.1.trans h.1, fun x hx y hy z hz hzx hzy ↦ ?_⟩
  obtain ⟨b, hb, hb₁, hb₂, he⟩ := h.2 x (g.sub hx) y (g.sub hy) z hz hzx hzy
  obtain ⟨c, hc, hc₁, hc₂, hbc⟩ := g.2 x hx y hy b hb hb₁ hb₂
  exact ⟨c, hc, hc₁, hc₂, hr.trans he (h.up hbc)⟩

theorem definable_shape (hk : K ∈ M) : Definable1 M (Shape K) := by
  unfold Shape Rel
  zfdef

theorem definable_end (hk : K ∈ M) : Definable2 M (End K) := by
  unfold End Rel
  zfdef

end TopologyByExample.Forcing.TallOrder
