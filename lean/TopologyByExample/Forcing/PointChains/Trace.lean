/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Agree
public import TopologyByExample.Forcing.PointChains.Coding
public import TopologyByExample.Forcing.Sequence.NaturalNumbers

/-!
# Corresponding values in two extensions

If two generics agree on the dense sets of a countable submodel, evaluation
of the same name gives a correspondence between its two extensions. The
correspondence preserves bounded formulas. In particular a subset of the
square of the natural numbers is unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel PPointLimit NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
variable {C θ K x y z x' y' z' : ZFSet.{u}}

/-- The two sets are values of the same name from the submodel. -/
@[expose] def Link (P : ForcingPoset M.carrier) (K : ZFSet.{u}) (G H : Set ZFSet.{u})
    (x y : ZFSet.{u}) : Prop :=
  ∃ a ∈ names P K, val G a = x ∧ val H a = y

theorem Link.symm (h : Link P K G H x x') : Link P K H G x' x := by
  obtain ⟨a, ha, h, h'⟩ := h
  exact ⟨a, ha, h', h⟩

theorem Link.of_name (G H : Set ZFSet.{u}) (hx : x ∈ names P K) :
    Link P K G H (val G x) (val H x) := ⟨x, hx, rfl, rfl⟩

/-- Agreement on the dense sets and the two extended submodels. -/
structure Bridge (P : ForcingPoset M.carrier) (C θ K : ZFSet.{u}) (G H : Set ZFSet.{u}) : Prop where
  base : Base P C θ K
  source : IsGeneric P G
  target : IsGeneric P H
  left : Model (M.extend P source).carrier θ (genericSubmodel P K G)
  right : Model (M.extend P target).carrier θ (genericSubmodel P K H)
  agree : Agree P K G H

namespace Bridge

variable (B : Bridge P C θ K G H)

include B

theorem symm : Bridge P C θ K H G := ⟨B.base, B.target, B.source, B.right, B.left, B.agree.symm⟩

theorem mem_left (h : Link P K G H x x') : x ∈ genericSubmodel P K G := by
  obtain ⟨a, ha, rfl, -⟩ := h
  obtain ⟨h₁, h₂⟩ := mem_names.mp ha
  exact (mem_genericSubmodel_iff P B.source.one_mem).mpr ⟨a, h₁, h₂, rfl⟩

theorem mem_right (h : Link P K G H x x') : x' ∈ genericSubmodel P K H :=
  B.symm.mem_left h.symm

theorem image (h : x ∈ genericSubmodel P K G) : ∃ x', Link P K G H x x' := by
  obtain ⟨a, ha, hn, rfl⟩ := (mem_genericSubmodel_iff P B.source.one_mem).mp h
  exact ⟨_, Link.of_name _ _ (mem_names.mpr ⟨ha, hn⟩)⟩

theorem preimage (h : x' ∈ genericSubmodel P K H) : ∃ x, Link P K G H x x' := by
  obtain ⟨x, hx⟩ := B.symm.image h
  exact ⟨x, hx.symm⟩

omit B in
private theorem of_list {s t : List ZFSet.{u}} (hl : List.Forall₂ (Link P K G H) s t) :
    ∃ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ names P K) ∧ l.map (val G) = s ∧ l.map (val H) = t := by
  induction hl with
  | nil => exact ⟨[], by simp⟩
  | cons h _ ih =>
    obtain ⟨l, hl, hl₁, hl₂⟩ := ih
    obtain ⟨a, ha, ha₁, ha₂⟩ := h
    exact ⟨a :: l, by simpa [ha] using hl, by simp [ha₁, hl₁], by simp [ha₂, hl₂]⟩

/-- Transfer any bounded formula about corresponding values. -/
theorem transfer {s t : List ZFSet.{u}} {R : (ℕ → ZFSet.{u}) → Prop} (hR : PureDelta0 R)
    (hl : List.Forall₂ (Link P K G H) s t) : R (envOfList s) ↔ R (envOfList t) := by
  obtain ⟨l, hl', rfl, rfl⟩ := of_list hl
  exact B.base.transfer B.source B.target B.agree hR l hl'

theorem unique (h : Link P K G H x x') (h' : Link P K G H x y') : x' = y' :=
  (B.transfer (PureDelta0.eq 0 1) (.cons h (.cons h' .nil))).mp rfl

theorem mem_iff (hx : Link P K G H x x') (hy : Link P K G H y y') : x ∈ y ↔ x' ∈ y' :=
  B.transfer (PureDelta0.mem 0 1) (.cons hx (.cons hy .nil))

theorem pair (hx : Link P K G H x x') (hy : Link P K G H y y') :
    Link P K G H (ZFSet.pair x y) (ZFSet.pair x' y') := by
  obtain ⟨z, hz⟩ := B.image (B.left.pair (B.mem_left hx) (B.mem_left hy))
  have he : z = ZFSet.pair x' y' :=
    (B.transfer (PureDelta0.isPair 0 1 2) (.cons hx (.cons hy (.cons hz .nil)))).mp rfl
  exact he ▸ hz

theorem unpair (h : Link P K G H (ZFSet.pair x y) (ZFSet.pair x' y')) :
    Link P K G H x x' ∧ Link P K G H y y' := by
  obtain ⟨hx, hy⟩ := B.left.unpair (B.mem_left h)
  obtain ⟨a, ha⟩ := B.image hx
  obtain ⟨b, hb⟩ := B.image hy
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (B.unique h (B.pair ha hb))
  exact ⟨ha, hb⟩

theorem old (h : x ∈ K) : Link P K G H x x :=
  ⟨check P.one x, B.base.check_mem h, val_check B.source.one_mem _, val_check B.target.one_mem _⟩

theorem omega : Link P K G H ZFSet.omega ZFSet.omega :=
  B.old (B.base.model.omega_mem B.base.P_mem)

theorem nat (h : x ∈ ZFSet.omega) : Link P K G H x x :=
  B.old (B.base.model.countable_subset (B.base.model.omega_mem B.base.P_mem) isCountableIn_omega h)

theorem real (h : Link P K G H x x') (hx : x ⊆ ZFSet.omega) (hx' : x' ⊆ ZFSet.omega) :
    x = x' := ZFSet.ext fun _ ↦ ⟨fun hm ↦ (B.mem_iff (B.nat (hx hm)) h).mp hm,
      fun hm ↦ (B.mem_iff (B.nat (hx' hm)) h).mpr hm⟩

theorem square (h : Link P K G H x x') (hx : x ⊆ natPairs) (hx' : x' ⊆ natPairs) :
    x = x' := by
  have hmem {z} (hz : z ∈ natPairs) : z ∈ x ↔ z ∈ x' := by
    obtain ⟨m, hm, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
    exact B.mem_iff (B.pair (B.nat hm) (B.nat hn)) h
  exact ZFSet.ext fun _ ↦ ⟨fun hm ↦ (hmem (hx hm)).mp hm, fun hm ↦ (hmem (hx' hm)).mpr hm⟩

end Bridge

end TopologyByExample.Forcing.PointProduct.Single
