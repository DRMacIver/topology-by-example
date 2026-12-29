/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Naturals
public import TopologyByExample.Forcing.Model.Functions
import TopologyByExample.Forcing.Combinatorics.Often

/-!
# Clopen annuli at a point of a countably based space

List the clopen basis by the natural numbers. A point outside the intersection
of the basic neighbourhoods of `s` has a first test at which it misses such a
neighbourhood. The resulting index is locally constant and exceeds each fixed
integer on some neighbourhood of `s`, wherever it is defined.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Colour

open TransitiveModel

variable {K B e s x y m n : ZFSet.{u}}

/-- A basis of clopen sets with a distinguished point. -/
structure Puncture (K B s : ZFSet.{u}) : Prop where
  /-- Basic sets consist of points of the space. -/
  sub : ∀ b ∈ B, b ⊆ K
  /-- The whole space belongs to the basis. -/
  top : K ∈ B
  /-- The intersection of two basic neighbourhoods is a neighbourhood. -/
  refine : ∀ b ∈ B, ∀ c ∈ B, ∀ x ∈ b, x ∈ c → ∃ d ∈ B, x ∈ d ∧ d ⊆ b ∩ c
  /-- The complement of a basic set is open. -/
  compl : ∀ b ∈ B, ∀ x ∈ K, x ∉ b → ∃ d ∈ B, x ∈ d ∧ ∀ y ∈ d, y ∉ b
  /-- The distinguished point belongs to the space. -/
  point : s ∈ K

/-- Some neighbourhood of the distinguished point misses `x`. -/
def Outside (B s x : ZFSet.{u}) : Prop := ∃ b ∈ B, s ∈ b ∧ x ∉ b

/-- An enumeration of the basis. -/
def Lists (B e : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc ZFSet.omega B e ∧ ∀ b ∈ B, ∃ n ∈ ZFSet.omega, apply e n = b

/-- The first test containing `s` but missing `x` is test `m`. -/
def Annulus (e s x m : ZFSet.{u}) : Prop :=
  s ∈ apply e m ∧ x ∉ apply e m ∧ ∀ n ∈ m, s ∈ apply e n → x ∈ apply e n

/-- The first failed test exists. -/
theorem Lists.exists_annulus (he : Lists B e) (hx : Outside B s x) :
    ∃ m ∈ ZFSet.omega, Annulus e s x m := by
  obtain ⟨b, hb, hsb, hxb⟩ := hx
  obtain ⟨n, hn, rfl⟩ := he.2 b hb
  obtain ⟨m, hm, ⟨hsm, hxm⟩, hi⟩ :=
    Hechler.exists_least (P := fun i ↦ s ∈ apply e i ∧ x ∉ apply e i) hn ⟨hsb, hxb⟩
  exact ⟨m, hm, hsm, hxm, fun i hii hs ↦ by_contra fun h ↦ hi i hii ⟨hs, h⟩⟩

/-- No point lies in two distinct annuli. -/
theorem Annulus.unique (h : Annulus e s x m) (hm : m ∈ ZFSet.omega)
    (h' : Annulus e s x n) (hn : n ∈ ZFSet.omega) : m = n := by
  rcases (isOrdinal_omega.mem hm).mem_trichotomous (isOrdinal_omega.mem hn) with hl | rfl | hl
  · exact (h.2.1 (h'.2.2 m hl h.1)).elim
  · rfl
  · exact (h'.2.1 (h.2.2 n hl h'.1)).elim

namespace Puncture

variable (h : Puncture K B s)
include h

/-- Meet finitely many neighbourhood requirements. -/
theorem finite {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hx : x ∈ K) (hn : n ∈ ZFSet.omega)
    (hq : ∀ i ∈ n, ∃ b ∈ B, x ∈ b ∧ ∀ y ∈ b, Q i y) :
    ∃ b ∈ B, x ∈ b ∧ ∀ y ∈ b, ∀ i ∈ n, Q i y := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  clear hn
  induction n with
  | zero => exact ⟨K, h.top, hx, fun _ _ i hi ↦ (ZFSet.notMem_empty i hi).elim⟩
  | succ n ih =>
    obtain ⟨b, hb, hxb, hq'⟩ := ih fun _ hi ↦ hq _ (ZFSet.mem_insert_of_mem _ hi)
    obtain ⟨c, hc, hxc, hc'⟩ := hq (zfNat n) (ZFSet.mem_insert _ _)
    obtain ⟨d, hd, hxd, hs⟩ := h.refine b hb c hc x hxb hxc
    refine ⟨d, hd, hxd, fun y hy i hi ↦ ?_⟩
    obtain ⟨hyb, hyc⟩ := ZFSet.mem_inter.mp (hs hy)
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · exact hc' y hyc
    · exact hq' y hyb i hi

/-- Agreement on any initial finite list of tests is a neighbourhood condition. -/
theorem agree (he : Lists B e) (hx : x ∈ K) (hn : n ∈ ZFSet.omega) :
    ∃ b ∈ B, x ∈ b ∧ ∀ y ∈ b, ∀ i ∈ n, x ∈ apply e i ↔ y ∈ apply e i := by
  refine h.finite (Q := fun i y ↦ x ∈ apply e i ↔ y ∈ apply e i) hx hn fun i hi ↦ ?_
  have hb := apply_mem_codomain he.1 (isOrdinal_omega.isTransitive _ hn hi)
  by_cases hxb : x ∈ apply e i
  · exact ⟨_, hb, hxb, fun _ hy ↦ iff_of_true hxb hy⟩
  obtain ⟨b, hb, hxb', hs⟩ := h.compl _ hb _ hx hxb
  exact ⟨b, hb, hxb', fun y hy ↦ iff_of_false hxb (hs y hy)⟩

/-- A neighbourhood of `s` disjoint from all annuli up to and including `n`. -/
theorem near (he : Lists B e) (hn : n ∈ ZFSet.omega) :
    ∃ b ∈ B, s ∈ b ∧ ∀ x ∈ b, ∀ m ∈ ZFSet.omega, Annulus e s x m → n ∈ m := by
  obtain ⟨b, hb, hsb, hs⟩ := h.agree he h.point (ZFSet.omega_succ hn)
  refine ⟨b, hb, hsb, fun x hx m hm ha ↦ ?_⟩
  rcases (isOrdinal_omega.mem hn).mem_trichotomous (isOrdinal_omega.mem hm) with hl | rfl | hl
  · exact hl
  · exact (ha.2.1 ((hs x hx _ (ZFSet.mem_insert _ _)).mp ha.1)).elim
  · exact (ha.2.1 ((hs x hx _ (ZFSet.mem_insert_of_mem _ hl)).mp ha.1)).elim

end Puncture

end TopologyByExample.Forcing.Tracked.Colour
