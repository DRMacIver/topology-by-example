/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsClosure
public import TopologyByExample.Forcing.Examples.TaggedRowsFrame
public import TopologyByExample.Forcing.Examples.ThinBranchRelations

/-!
# Coding tagged matrices by sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.TaggedRows

open _root_.TopologyByExample.Forcing.ThinBranch

open Cardinal CohenSymmetry RankedP TopologyByExample.TaggedRows.Matrix

variable {T : Template} {P : ZFSet.{0}} (v : Coding (Condition T) P)

variable {A J : Type} {D I : ZFSet.{0}} (d : Coding A D) (e : Coding J I)

/-- Pairing two presentations. -/
def product : Coding (A × J) (ZFSet.prod D I) where
  enc x := ZFSet.pair (d.enc x.1) (e.enc x.2)
  inj := fun _ _ h ↦ Prod.ext (d.inj (ZFSet.pair_inj.mp h).1) (e.inj (ZFSet.pair_inj.mp h).2)
  mem _ := ZFSet.pair_mem_prod.mpr ⟨d.mem _, e.mem _⟩
  onto := by
    intro x hx
    obtain ⟨y, hy, z, hz, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨a, rfl⟩ := d.onto _ hy
    obtain ⟨j, rfl⟩ := e.onto _ hz
    exact ⟨(a, j), rfl⟩

/-- The coded preorder. -/
def order := encode v v (· ≤ ·)

theorem mem_order (p q : Condition T) :
    ZFSet.pair (v.enc p) (v.enc q) ∈ order v ↔ p ≤ q :=
  mem_encode _ _ _ _ _

/-- Encode a family of relations indexed by the conditions. -/
def entries (f : Condition T → Set (A × J)) :=
  encode v (product d e) fun p x ↦ x ∈ f p

theorem entry (f : Condition T → Set (A × J)) (p : Condition T) (a : A) (j : J) :
    Assign (entries v d e f) (v.enc p) (d.enc a) (e.enc j) ↔ (a, j) ∈ f p :=
  mem_encode v (product d e) _ p (a, j)

theorem persists (f : Condition T → Set (A × J)) (h : ∀ p q, p ≤ q → f q ⊆ f p) :
    Increasing I D P (order v) (entries v d e f) := by
  intro r hr p hp h' x hx y hy
  obtain ⟨r, rfl⟩ := v.onto _ hr
  obtain ⟨p, rfl⟩ := v.onto _ hp
  obtain ⟨x, rfl⟩ := d.onto _ hx
  obtain ⟨y, rfl⟩ := e.onto _ hy
  rw [entry, entry]
  exact fun hh ↦ h _ _ ((mem_order v _ _).mp h') hh

theorem closure : Closed P (order v) Set.univ ZFSet.omega := by
  intro f _ hf hd
  obtain ⟨u, hu⟩ := Coding.naturals.read_func v hf
  obtain ⟨q, hq⟩ := Condition.closed (f := u) fun n ↦
    (mem_order v _ _).mp (hd _ (zfNat_mem_omega n) _ (zfNat_mem_omega (n + 1))
      rfl _ (v.mem _) _ (v.mem _) (hu n) (hu (n + 1)))
  refine ⟨_, v.mem q, ?_⟩
  intro m hm x _ hx
  obtain ⟨n, rfl⟩ := Coding.naturals.onto _ hm
  obtain rfl := (hf.2 _ hm).unique hx (hu n)
  exact (mem_order v q (u n)).mpr (hq n)

theorem dense_in (F : ZFSet.{0} → Prop)
    (h : ∀ p, ∃ q ≤ p, F (v.enc q)) :
    ∃ Q ∈ (Set.univ : Set ZFSet.{0}), Dense P (order v) Q ∧ ∀ p ∈ Q, F p := by
  refine ⟨P.sep F, Set.mem_univ _, fun x hx ↦ ?_, fun _ hy ↦ (ZFSet.mem_sep.mp hy).2⟩
  obtain ⟨p, rfl⟩ := v.onto _ hx
  obtain ⟨q, hq, hh⟩ := h p
  exact ⟨_, ZFSet.mem_sep.mpr ⟨v.mem _, hh⟩, (mem_order v _ _).mpr hq⟩

end TopologyByExample.Forcing.TaggedRows
