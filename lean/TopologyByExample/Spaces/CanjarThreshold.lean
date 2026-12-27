/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarBasic

/-!
# Finite intersection tests on compact pieces

A decreasing sequence of closed sets eventually passes any one prescribed
finite intersection test if its intersection belongs to a fixed ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

variable {I J : Type}

/-- Tuples choosing one element from each old piece, and further entries from the new one. -/
def valid (L : I → Set Bits) (V : Set Bits) :
    Set ((I → Bits) × (J → Bits)) := {u | (∀ i, u.1 i ∈ L i) ∧ ∀ j, u.2 j ∈ V}

/-- Tuples that are positive throughout at a given coordinate. -/
def hit (k : ℕ) : Set ((I → Bits) × (J → Bits)) :=
  {u | (∀ i, u.1 i k = true) ∧ ∀ j, u.2 j k = true}

private theorem isClosed_valid (L : I → Set Bits) (V : Set Bits)
    (hL : ∀ i, IsClosed (L i)) (hV : IsClosed V) :
    IsClosed (valid (J := J) L V) := by
  have he : valid (J := J) L V =
      (⋂ i, {u | u.1 i ∈ L i}) ∩ (⋂ j, {u | u.2 j ∈ V}) := by
    ext
    simp [valid]
  rw [he]
  exact (isClosed_iInter fun i ↦
    (hL i).preimage ((continuous_apply i).comp continuous_fst)).inter
      (isClosed_iInter fun j ↦ hV.preimage ((continuous_apply j).comp continuous_snd))

private theorem isOpen_hit [Finite I] [Finite J] (k : ℕ) : IsOpen (hit (I := I) (J := J) k) := by
  have he : hit (I := I) (J := J) k =
      (⋂ i, {u | u.1 i k = true}) ∩ (⋂ j, {u | u.2 j k = true}) := by
    ext
    simp [hit]
  rw [he]
  have ho := isOpen_discrete ({true} : Set Bool)
  have hfirst (i : I) : Continuous (fun u : (I → Bits) × (J → Bits) ↦ u.1 i k) :=
    (continuous_apply k).comp ((continuous_apply i).comp continuous_fst)
  have hsecond (j : J) : Continuous (fun u : (I → Bits) × (J → Bits) ↦ u.2 j k) :=
    (continuous_apply k).comp ((continuous_apply j).comp continuous_snd)
  exact (isOpen_iInter_of_finite fun i ↦ ho.preimage (hfirst i)).inter
    (isOpen_iInter_of_finite fun j ↦ ho.preimage (hsecond j))

/-- A test asks for a common positive bit on all choices from the given pieces and a
fixed number of points in the new piece. -/
def Test (L : I → Set Bits) (J : Type) (m : ℕ) (V : Set Bits) : Prop :=
  ∀ u : (I → Bits) × (J → Bits), u ∈ valid L V → ∃ k ≥ m, u ∈ hit k

/-- Restricting a new piece preserves the intersection test. -/
theorem Test.mono {L : I → Set Bits} {V W : Set Bits} {m : ℕ} (h : Test L J m W)
    (hv : V ⊆ W) : Test L J m V :=
  fun u hu ↦ h u ⟨hu.1, fun j ↦ hv (hu.2 j)⟩

/-- The test holds eventually along a descending sequence of closed sets whose
intersection and whose old parameters belong to a fixed free ultrafilter. -/
theorem threshold [Finite I] {p : Ultrafilter ℕ} (hp : p.toFilter ≤ cofinite)
    (L : I → Set Bits) (hL : ∀ i, IsClosed (L i)) (hLp : ∀ i, L i ⊆ members p)
    (V : ℕ → Set Bits) (hV : ∀ j, IsClosed (V j)) (hmono : Antitone V)
    (hVp : (⋂ j, V j) ⊆ members p) (J : Type) [Finite J] (m : ℕ) :
    ∃ n, Test L J m (V n) := by
  let bad (n : ℕ) := valid (J := J) L (V n) ∩ (⋃ k ≥ m, hit k)ᶜ
  have hc (n) : IsClosed (bad n) :=
    (isClosed_valid L _ hL (hV n)).inter
      (isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ isOpen_hit k).isClosed_compl
  have hd (n) : bad (n + 1) ⊆ bad n :=
    fun _ hu ↦ ⟨⟨hu.1.1, fun j ↦ hmono n.le_succ (hu.1.2 j)⟩, hu.2⟩
  by_contra! h
  have hn (n) : (bad n).Nonempty := by
    have hh := h n
    unfold Test at hh
    push Not at hh
    obtain ⟨u, hu, hh⟩ := hh
    exact ⟨u, hu, fun he ↦ by
      obtain ⟨k, hk, hku⟩ := mem_iUnion₂.mp he
      exact hh k hk hku⟩
  obtain ⟨u, hu⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    bad hd hn (hc 0).isCompact hc
  have hu' (n) := mem_iInter.mp hu n
  obtain ⟨k, hk, hku⟩ := common hp ((finite_range u.1).union (finite_range u.2)) (by
    rintro _ (⟨i, rfl⟩ | ⟨j, rfl⟩)
    · exact hLp i ((hu' 0).1.1 i)
    · exact hVp (mem_iInter.mpr fun n ↦ (hu' n).1.2 j)) m
  exact (hu' 0).2 (mem_iUnion₂.mpr ⟨k, hk, fun i ↦ hku _ (Or.inl (mem_range_self i)),
    fun j ↦ hku _ (Or.inr (mem_range_self j))⟩)

end TopologyByExample.Canjar
