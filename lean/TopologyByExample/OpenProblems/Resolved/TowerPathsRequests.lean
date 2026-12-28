/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsRestriction

/-!
# Dense requests for interval traces

Force a single choice of side for each requested interval by adding a
triple with its cutoff past the finitely many conflicts.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Dow

open TransitiveModel Hechler Avoid


namespace IntervalOrder

variable {N : Set ZFSet.{u}} [TransitiveModel N]
  {A C I K X Y F G : ZFSet.{u}}

/-- An interval request with cutoff k in F puts label j on this side. -/
@[expose] def Marks (K I F j : ZFSet.{u}) : Prop :=
  ∃ i ∈ I, ∃ k ∈ ZFSet.omega, ZFSet.pair i k ∈ F ∧ ZFSet.pair i j ∈ K ∧ j ∉ k

/-- Disjointness expressed using labels. -/
@[expose] def Apart (K I F G : ZFSet.{u}) : Prop :=
  ∀ j, Marks K I F j → Marks K I G j → False

/-- Opposite requests have almost disjoint traces. -/
@[expose] def Compatible (K X Y : ZFSet.{u}) : Prop :=
  ∀ i ∈ X, ∀ y ∈ Y, ∃ b ∈ ZFSet.omega, ∀ j, ZFSet.pair i j ∈ K → ZFSet.pair y j ∈ K → j ∈ b

/-- A family of ordinal intervals with traces recorded in K. -/
structure Codes (N : Set ZFSet.{u}) [TransitiveModel N] (A C I K : ZFSet.{u}) : Prop where
  valid : ∀ i ∈ I, ∀ k ∈ ZFSet.omega, ZFSet.pair i k ∈ nsvTriplesIn N C
  basic : ∀ i ∈ I, ∃ x y, i = ZFSet.pair x y ∧
    ∀ j, ZFSet.pair i j ∈ K ↔ j ∈ apply A y ∧ j ∉ apply A x

private theorem mark_iff (h : Codes N A C I K) (hF : Allowed I F) (j : ZFSet.{u}) :
    Marks K I F j ↔ ∃ x y k, ZFSet.pair (ZFSet.pair x y) k ∈ F ∧ j ∈ nsvBasicSet A x y k := by
  constructor
  · rintro ⟨i, hi, k, -, hk, hj, hnj⟩
    obtain ⟨x, y, rfl, he⟩ := h.basic i hi
    exact ⟨x, y, k, hk, nsvBasicSet_mem_iff.mpr
      ⟨((he j).mp hj).1, ((he j).mp hj).2, hnj⟩⟩
  rintro ⟨x, y, k, hk, hj⟩
  obtain ⟨hi, hkw⟩ := ZFSet.pair_mem_prod.mp (hF hk)
  obtain ⟨a, b, he, hh⟩ := h.basic _ hi
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨hy, hx, hnj⟩ := nsvBasicSet_mem_iff.mp hj
  exact ⟨_, hi, k, hkw, hk, (hh j).mpr ⟨hy, hx⟩, hnj⟩

/-- Disjointness of labelled traces is exactly NSV disjointness. -/
theorem apart_iff (h : Codes N A C I K) (hF : Allowed I F) (hG : Allowed I G) :
    Apart K I F G ↔ NSVDisjoint A F G := by
  constructor
  · rintro ha _ ht _ hs x y k rfl u v l rfl j hj hj'
    exact ha j ((mark_iff h hF j).mpr ⟨x, y, k, ht, hj⟩)
      ((mark_iff h hG j).mpr ⟨u, v, l, hs, hj'⟩)
  intro hd j hj hj'
  obtain ⟨x, y, k, ht, h₁⟩ := (mark_iff h hF j).mp hj
  obtain ⟨u, v, l, hs, h₂⟩ := (mark_iff h hG j).mp hj'
  exact hd _ ht _ hs x y k rfl u v l rfl j h₁ h₂

/-- Weakening the restriction on allowed triples. -/
theorem enlarge (hf : Allowed X F) (hs : X ⊆ I) : Allowed I F := by
  intro z hz
  obtain ⟨i, hi, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hf hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hs hi, hk⟩

private theorem cutoff {i : ZFSet.{u}} (h : Compatible K X Y) (hi : i ∈ X)
    (hg : G.toSet.Finite) (hs : Allowed Y G) :
    ∃ b ∈ ZFSet.omega, ∀ j, ZFSet.pair i j ∈ K → Marks K I G j → j ∈ b := by
  have aux (S : Set ZFSet.{u}) (hf : S.Finite)
      (hs : ∀ z ∈ S, z ∈ ZFSet.prod Y ZFSet.omega) :
      ∃ b ∈ ZFSet.omega, ∀ y k, ZFSet.pair y k ∈ S → ∀ j,
        ZFSet.pair i j ∈ K → ZFSet.pair y j ∈ K → j ∈ b := by
    induction S, hf using Set.Finite.induction_on with
    | empty => exact ⟨_, ZFSet.omega_zero, fun _ _ h ↦ h.elim⟩
    | @insert z S _ _ ih =>
      obtain ⟨y, hy, k, -, rfl⟩ := ZFSet.mem_prod.mp (hs z (Set.mem_insert _ _))
      obtain ⟨b, hb, h₁⟩ := h i hi y hy
      obtain ⟨c, hc, h₂⟩ := ih fun z hz ↦ hs z (Set.mem_insert_of_mem _ hz)
      refine ⟨_, omega_union hb hc, fun y' k' hk' j hj hj' ↦ ?_⟩
      rcases Set.mem_insert_iff.mp hk' with he | ht
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ZFSet.mem_union.mpr (.inl (h₁ j hj hj'))
      exact ZFSet.mem_union.mpr (.inr (h₂ y' k' ht j hj hj'))
  obtain ⟨b, hb, h'⟩ := aux _ hg (fun _ hz ↦ hs hz)
  exact ⟨b, hb, fun j hj ⟨y, _, k, _, hk, hyj, _⟩ ↦ h' y k hk j hj hyj⟩

/-- A single request. -/
@[expose] def Has (i F : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, ZFSet.pair i k ∈ F

/-- Add i to the first list if requested, leaving the second alone. -/
theorem add (hc : C ∈ N) (h : Codes N A C I K) (hx : X ⊆ I)
    (hd : Compatible K X Y) (hf : F ∈ nsvFinSubsetsIn N (nsvTriplesIn N C))
    (hg : G ∈ nsvFinSubsetsIn N (nsvTriplesIn N C))
    (hF : Allowed X F) (hG : Allowed Y G) (ha : Apart K I F G) (i : ZFSet.{u}) :
    ∃ U ∈ nsvFinSubsetsIn N (nsvTriplesIn N C),
      F ⊆ U ∧ Allowed X U ∧ Apart K I U G ∧ (i ∈ X → Has i U) := by
  by_cases hi : i ∈ X
  · have ht := nsvTriplesIn_mem hc
    obtain ⟨hm, hs, hfin⟩ := (mem_nsvFinSubsetsIn ht).mp hf
    obtain ⟨b, hb, hcut⟩ := cutoff (I := I) hd hi
      ((mem_nsvFinSubsetsIn ht).mp hg).2.2.finite hG
    have hv := h.valid i (hx hi) b hb
    have hp := trans ht hv
    refine ⟨insert (ZFSet.pair i b) F, (mem_nsvFinSubsetsIn ht).mpr
      ⟨insert_mem hp hm, ?_, isFiniteIn_insert hp hm hfin⟩, fun _ h ↦
        ZFSet.mem_insert_of_mem _ h, ?_, ?_, fun _ ↦ ⟨b, hb, ZFSet.mem_insert _ _⟩⟩
    · intro z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      exacts [hv, hs hz]
    · intro z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      exacts [ZFSet.pair_mem_prod.mpr ⟨hi, hb⟩, hF hz]
    · rintro j ⟨y, hy, k, hk, ht, hj, hn⟩ hg
      rcases ZFSet.mem_insert_iff.mp ht with he | ht
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact hn (hcut j hj hg)
      exact ha j ⟨y, hy, k, hk, ht, hj, hn⟩ hg
  exact ⟨_, hf, fun _ h ↦ h, hF, ha, fun h ↦ (hi h).elim⟩

end IntervalOrder

end TopologyByExample.Forcing.Dow
