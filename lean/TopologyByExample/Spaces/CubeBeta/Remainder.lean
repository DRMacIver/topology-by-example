/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Data.Nat.Pairing

/-!
# Copies of βℕ in the free remainder

Split an infinite set into disjoint infinite blocks and choose a free
ultrafilter on each block. The resulting continuous extension embeds
the whole of βℕ into the corresponding relatively clopen part of ℕ*.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.CubeBeta

theorem infinite_mem {p : Ultrafilter ℕ} (hp : p.toFilter ≤ cofinite)
    {A : Set ℕ} (ha : A ∈ p) : A.Infinite :=
  fun h ↦ Filter.compl_notMem (show A ∈ p.toFilter from ha) (hp h.compl_mem_cofinite)

private theorem bind_continuous (q : ℕ → Ultrafilter ℕ) :
    Continuous (fun p : Ultrafilter ℕ ↦ p.bind q) := by
  apply continuous_generateFrom_iff.mpr
  rintro _ ⟨A, rfl⟩
  exact ultrafilter_isOpen_basic {i | A ∈ q i}

theorem embed_star {A : Set ℕ} (ha : A.Infinite) :
    ∃ e : Ultrafilter ℕ → Ultrafilter ℕ, IsEmbedding e ∧
      ∀ p, (e p).toFilter ≤ cofinite ∧ A ∈ e p := by
  let b := ha.natEmbedding A
  let g (i j : ℕ) := (b (Nat.pair i j)).val
  have hg {i j k l : ℕ} (h : g i j = g k l) : i = k ∧ j = l :=
    Nat.pair_eq_pair.mp (b.injective (Subtype.ext h))
  let q (i : ℕ) := (hyperfilter ℕ).map (g i)
  have hq (i) : (q i).toFilter ≤ cofinite := by
    have hi : Injective (g i) := fun _ _ h ↦ (hg h).2
    exact hi.tendsto_cofinite.mono_left hyperfilter_le_cofinite
  let code (B : Set ℕ) := {n | ∃ i ∈ B, ∃ j, g i j = n}
  have hc (B : Set ℕ) : {i | code B ∈ q i} = B := by
    ext i
    change g i ⁻¹' code B ∈ (hyperfilter ℕ).toFilter ↔ _
    constructor
    · intro h
      obtain ⟨j, k, hk, l, he⟩ := Filter.nonempty_of_mem h
      exact (hg he).1 ▸ hk
    exact fun h ↦ Filter.mem_of_superset univ_mem fun j _ ↦ ⟨i, h, j, rfl⟩
  let e (p : Ultrafilter ℕ) := p.bind q
  have he (B : Set ℕ) (p : Ultrafilter ℕ) : code B ∈ e p ↔ B ∈ p := by
    change {i | code B ∈ q i} ∈ p ↔ _
    rw [hc]
  have hi : Injective e := by
    intro p r h
    ext B
    rw [← he B p, ← he B r, h]
  refine ⟨e, ((bind_continuous q).isClosedEmbedding hi).isEmbedding, fun p ↦ ⟨?_, ?_⟩⟩
  · intro B hb
    change {i | B ∈ q i} ∈ p.toFilter
    exact mem_of_superset univ_mem fun i _ ↦ hq i hb
  change {i | A ∈ q i} ∈ p.toFilter
  refine mem_of_superset univ_mem fun i _ ↦ ?_
  change g i ⁻¹' A ∈ (hyperfilter ℕ).toFilter
  exact mem_of_superset univ_mem fun j _ ↦ (b _).property

theorem embed_in_remainder_open {V : Set (Ultrafilter ℕ)} (hv : IsOpen V)
    {u : Ultrafilter ℕ} (hu : u.toFilter ≤ cofinite) (hx : u ∈ V) :
    ∃ e : Ultrafilter ℕ → Ultrafilter ℕ, IsEmbedding e ∧
      ∀ p, (e p).toFilter ≤ cofinite ∧ e p ∈ V := by
  obtain ⟨_, ⟨A, rfl⟩, ha, h⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp (hv.mem_nhds hx)
  obtain ⟨e, he, hp⟩ := embed_star (infinite_mem hu ha)
  exact ⟨e, he, fun p ↦ ⟨(hp p).1, h (hp p).2⟩⟩

end TopologyByExample.CubeBeta
