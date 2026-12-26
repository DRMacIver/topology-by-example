/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Letters
public import TopologyByExample.Forcing.Capture.Frame.Base.Recursion

/-!
# Positive sets of letters

For arbitrarily high orders, one fixed root admits certificates on arbitrarily
late places. This definition permits us to pass to either part of a partition
and retains the quantitative estimates on later certificates. Positivity adds
the requirement that finitely many prescribed signs can be imposed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Filter

variable {L x Y a b : ZFSet.{u}} {R T U : ZFSet.{u} → Prop} {q d j : ℕ}

/-- All active rows give letters satisfying the condition. -/
def Ticket.Keeps (u : Ticket q j) (L : ZFSet.{u}) (R : ZFSet.{u} → Prop) : Prop :=
  ∀ i ∈ u.live, R (letter L j (u.row i))

/-- Existence of the certificate at the prescribed place and resolution. -/
def Has (L : ZFSet.{u}) (R : ZFSet.{u} → Prop) (q d j : ℕ) : Prop :=
  ∃ u : Ticket q j, u.Valid d ∧ u.Keeps L R

/-- A set of letters is large if it has arbitrarily late certificates at arbitrarily
high orders. The same value of `d` works at all the selected places of a given order. -/
def Big (L : ZFSet.{u}) (R : ZFSet.{u} → Prop) : Prop :=
  ∃ᶠ q in atTop, ∃ d, ∃ᶠ j in atTop, Has L R q d j

/-- Prescribing finitely many additional signs always leaves a large set. -/
def PositiveFor (V : Set ZFSet.{u}) [TransitiveModel V] (L x Y : ZFSet.{u})
    (R : ZFSet.{u} → Prop) : Prop :=
  ∀ a ∈ pool (aleph1In V), Big L fun l ↦ R l ∧ Mask L x Y a l

omit [TransitiveModel V] in
theorem Big.witness (h : Big L R) (hl : Letters V L) : ∃ l ∈ ZFSet.omega, R l := by
  obtain ⟨q, d, hj⟩ := h.exists
  obtain ⟨j, u, hu, he⟩ := hj.exists
  obtain ⟨i, hi⟩ := hu.good.nonempty
  exact ⟨_, hl.nat (u.row i), he i hi⟩

omit [TransitiveModel V] in
theorem Big.mono (h : Big L R) (hl : Letters V L) (hr : ∀ l ∈ ZFSet.omega, R l → T l) :
    Big L T := by
  unfold Big at h
  refine h.mono ?_
  rintro q ⟨d, hj⟩
  refine ⟨d, hj.mono ?_⟩
  rintro j ⟨u, hu, he⟩
  exact ⟨u, hu, fun i hi ↦ hr _ (hl.nat _) (he i hi)⟩

theorem Ticket.Valid.has_of_many {u : Ticket q j} (h : u.Valid d)
    (hj : d + 1 ≤ j) {k : ℕ} (hk : k ≤ w (d + 1) j)
    (hr : Code.Many u.live k (fun i ↦ R (letter L j (u.row i)))) : Has L R q (d + 1) j := by
  obtain ⟨C, hs, hc, he⟩ := hr
  obtain ⟨D, hd⟩ := h.restrict hj hs (hc.trans (Nat.mul_le_mul_left _ hk))
  exact ⟨_, hd, he⟩

private theorem dichotomy {α : Type*} (C : Finset α) (P Q : α → Prop)
    (h : ∀ i ∈ C, P i ∨ Q i) : Code.Many C 2 P ∨ Code.Many C 2 Q := by
  classical
  by_cases he : C.card ≤ (C.filter P).card * 2
  · exact .inl ⟨_, Finset.filter_subset _ _, he, fun _ hi ↦ (Finset.mem_filter.mp hi).2⟩
  refine .inr ⟨C.filter (fun i ↦ ¬ P i), Finset.filter_subset _ _, ?_, ?_⟩
  · have hh := Finset.card_filter_add_card_filter_not (s := C) P
    omega
  · intro i hi
    obtain ⟨hc, hp⟩ := Finset.mem_filter.mp hi
    exact (h i hc).resolve_left hp

omit [TransitiveModel V] in
theorem Big.cover (h : Big L R) (hl : Letters V L)
    (hr : ∀ l ∈ ZFSet.omega, R l → T l ∨ U l) : Big L T ∨ Big L U := by
  apply frequently_or_distrib.mp
  unfold Big at h
  refine h.mono ?_
  rintro q ⟨d, hj⟩
  have hh : ∃ᶠ j in atTop, Has L T q (d + 1) j ∨ Has L U q (d + 1) j := by
    refine (hj.and_eventually (eventually_ge_atTop (d + 1))).mono ?_
    rintro j ⟨⟨u, hu, he⟩, hj⟩
    have hk : 2 ≤ w (d + 1) j := le_trans (by omega) (add_two_le_w hj)
    exact (dichotomy u.live (fun i ↦ T (letter L j (u.row i)))
      (fun i ↦ U (letter L j (u.row i))) (fun i hi ↦ hr _ (hl.nat _) (he i hi))).imp
      (hu.has_of_many hj hk) (hu.has_of_many hj hk)
  exact (frequently_or_distrib.mp hh).imp (fun h ↦ ⟨_, h⟩) (fun h ↦ ⟨_, h⟩)

namespace PositiveFor

theorem witness (h : PositiveFor V L x Y R) (hl : Letters V L) :
    ∃ l ∈ ZFSet.omega, R l := by
  obtain ⟨l, hl, hr, -⟩ := (h _ (mem_pool.mpr Small.empty)).witness hl
  exact ⟨l, hl, hr⟩

theorem mono (h : PositiveFor V L x Y R) (hl : Letters V L)
    (hr : ∀ l ∈ ZFSet.omega, R l → T l) : PositiveFor V L x Y T :=
  fun a ha ↦ (h a ha).mono hl fun l hl h ↦ ⟨hr l hl h.1, h.2⟩

theorem cover (h : PositiveFor V L x Y R) (hl : Letters V L)
    (hr : ∀ l ∈ ZFSet.omega, R l → T l ∨ U l) :
    PositiveFor V L x Y T ∨ PositiveFor V L x Y U := by
  by_contra! h'
  obtain ⟨ht, hu⟩ := h'
  unfold PositiveFor at ht hu
  push Not at ht hu
  obtain ⟨a, ha, ha'⟩ := ht
  obtain ⟨b, hb, hb'⟩ := hu
  have hc := mem_pool.mpr ((mem_pool.mp ha).union (mem_pool.mp hb))
  refine Or.elim ?_ ha' hb'
  refine (h _ hc).cover hl fun l hℓ he ↦ ?_
  exact (hr _ hℓ he.1).imp
    (fun ht ↦ ⟨ht, fun _ ha ↦ he.2 _ (ZFSet.mem_union.mpr (.inl ha))⟩)
    (fun hu ↦ ⟨hu, fun _ hb ↦ he.2 _ (ZFSet.mem_union.mpr (.inr hb))⟩)

theorem mask (h : PositiveFor V L x Y R) (hl : Letters V L) (ha : Small (aleph1In V) a) :
    PositiveFor V L x Y fun l ↦ R l ∧ Mask L x Y a l := by
  intro b hb
  refine (h _ (mem_pool.mpr (ha.union (mem_pool.mp hb)))).mono hl fun _ _ he ↦ ?_
  exact ⟨⟨he.1, fun _ hx ↦ he.2 _ (ZFSet.mem_union.mpr (.inl hx))⟩, fun _ hx ↦
    he.2 _ (ZFSet.mem_union.mpr (.inr hx))⟩

end PositiveFor

end TopologyByExample.Forcing.CaptureSmall
