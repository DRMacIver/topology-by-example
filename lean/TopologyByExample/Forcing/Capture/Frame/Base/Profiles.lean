/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Arity
public import TopologyByExample.Forcing.Capture.Frame.Base.Sparsify
public import TopologyByExample.Forcing.Model.Elements
import Mathlib.Data.Set.Finite.Lattice

/-!
# Listing finite profiles

For a finite collection of parameters, the answers in a sparse matrix
at a fixed letter can be recorded by a finite set of triples. Its only
vertices come from the parameters. The frame therefore gives a uniform
countable listing of all possibilities, even for an uncountable alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture.Trace

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B X D e s d l : ZFSet.{u}} {b : ℕ → ℕ}
variable {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- The matrix entries at this letter agree with the indicated set of triples. -/
def Profile (e s d l : ZFSet.{u}) : Prop :=
  ∀ u ∈ s, ∀ j ∈ ZFSet.omega, ∀ x ∈ ZFSet.omega,
    entry e u l j x ↔ ZFSet.pair u (ZFSet.pair j x) ∈ d

/-- A profile is listed at the specified number using just the input parameters. -/
def recorded (S e : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (z i l : ZFSet.{u}) : Prop :=
  ∃ d ∈ S, E (unpack z).2 i d ∧ Profile e (unpack z).2 d l

omit [TransitiveModel V] in
/-- Checking a listed profile is measurable. -/
theorem recorded_test (F : Frame V S X B) (he : e ∈ B) (hE : Listing S B E) :
    Ternary S B (recorded S e E) := by
  have h := F.alg
  have hω := F.naturals
  unfold recorded Profile entry
  trace_def h [hE.test, binary_row h he]

/-- The relevant triples at any fixed parameter and letter form a finite set. -/
private theorem profile_finite (he : Matrix S B b e D) (hd : Sparse S D e)
    {u : ZFSet.{u}} (hu : u ∈ S) (hl : l ∈ D) :
    {a | ∃ j ∈ ZFSet.omega, ∃ x ∈ ZFSet.omega, entry e u l j x ∧
      a = ZFSet.pair u (ZFSet.pair j x)}.Finite := by
  obtain ⟨k, hk⟩ := Filter.eventually_atTop.mp (hd u hu l hl)
  let A j := {x | x ∈ ZFSet.omega ∧ entry e u l j x}
  let T j := (fun x ↦ ZFSet.pair u (ZFSet.pair j x)) '' A j
  have ht : (⋃ j ∈ {j | j ∈ zfNat k}, T j).Finite := by
    refine (finite_of_mem_omega (zfNat_mem_omega k)).biUnion fun j hj ↦ Set.Finite.image _ ?_
    have hj' := isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hj
    exact Set.Subsingleton.finite fun x hx y hy ↦
      he.unique u hu l hl _ hj' _ hx.1 _ hy.1 hx.2 hy.2
  refine ht.subset ?_
  rintro _ ⟨j, hj, x, hx, he, rfl⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  have hj : j < k := lt_of_not_ge fun h ↦ hk j h x hx he
  exact Set.mem_iUnion₂.mpr ⟨_, zfNat_mem_iff.mpr hj, x, ⟨hx, he⟩, rfl⟩

/-- There is a profile using no vertices outside the parameter set. -/
theorem Sparse.profile (hd : Sparse S D e) (F : Frame V S X B) (hV : Stored V S B)
    (he : Matrix S B b e D) (hs : Small S s) (hl : l ∈ D) :
    ∃ d ∈ S, F.supp d ⊆ F.supp s ∧ Profile e s d l := by
  let A u := {a | ∃ j ∈ ZFSet.omega, ∃ x ∈ ZFSet.omega, entry e u l j x ∧
    a = ZFSet.pair u (ZFSet.pair j x)}
  let T := ⋃ u ∈ {u | u ∈ s}, A u
  have ht : T.Finite := hs.1.biUnion fun _ hu ↦ profile_finite he hd (hs.2 hu) hl
  have hm {a} (ha : a ∈ T) : a ∈ S := by
    obtain ⟨u, hu, j, hj, x, hx, _, rfl⟩ := Set.mem_iUnion₂.mp ha
    exact F.alg.pair (hs.2 hu) (F.alg.pair (F.alg.nat hj) (F.alg.nat hx))
  obtain ⟨d, _, hh⟩ := PartitionForcing.finite_mem (V := V) ht fun _ ha ↦ trans hV.domain (hm ha)
  have hsmall : Small S d := ⟨ht.subset fun _ ha ↦ (hh _).mp ha,
    fun _ ha ↦ hm ((hh _).mp ha)⟩
  refine ⟨_, hsmall.mem F.alg.toDomain, ?_, ?_⟩
  · intro y hy
    obtain ⟨a, ha, hy⟩ := (F.members hsmall y).mp hy
    obtain ⟨u, hu, j, hj, x, hx, _, rfl⟩ := Set.mem_iUnion₂.mp ((hh _).mp ha)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
    rw [F.pair (hs.2 hu) (F.alg.pair (F.alg.nat hj) (F.alg.nat hx)),
      F.pair (F.alg.nat hj) (F.alg.nat hx), F.supp_nat, F.supp_nat, Set.union_empty,
      Set.union_empty] at hy
    exact (F.members hs y).mpr ⟨_, hu, hy⟩
  · intro u hu j hj x hx
    rw [hh]
    refine ⟨fun h ↦ Set.mem_iUnion₂.mpr ⟨_, hu, j, hj, x, hx, h, rfl⟩, ?_⟩
    intro h
    obtain ⟨v, _, i, _, y, _, h, eq⟩ := Set.mem_iUnion₂.mp h
    obtain ⟨hu', hp⟩ := ZFSet.pair_inj.mp eq
    obtain ⟨hj', hx'⟩ := ZFSet.pair_inj.mp hp
    rwa [hu', hj', hx']

/-- One measurable listing covers all letters for every finite set of parameters. -/
theorem Sparse.listing (hd : Sparse S D e) (F : Frame V S X B) (hV : Stored V S B)
    (he : Matrix S B b e D) :
    ∃ E, Listing S B E ∧ ∀ z ∈ S, Small S (unpack z).2 → ∀ l ∈ D,
      ∃ i ∈ ZFSet.omega, recorded S e E z i l := by
  obtain ⟨E, hE, hall⟩ := F.list ∅ F.no_constants
  refine ⟨E, hE, fun z hz hs l hl ↦ ?_⟩
  obtain ⟨d, h, ht, hp⟩ := hd.profile F hV he hs hl
  obtain ⟨i, hi, h'⟩ := hall _ (F.alg.projections hz).2 d h fun _ hx ↦ .inr (ht hx)
  exact ⟨_, hi, d, h, h', hp⟩

end TopologyByExample.Forcing.Capture.Trace
