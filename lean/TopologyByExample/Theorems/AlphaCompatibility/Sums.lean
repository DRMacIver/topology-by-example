/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaReplacement.Sums
public import TopologyByExample.Theorems.AlphaReplacement.Pi
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Testing products of compactified sums componentwise

At an ordinary point use the summand containing it. At the added
point use any summand. With one extra Cantor coordinate per factor
this is enough to read any countable array. For the four levels
stable under multiplication by α₁ spaces one can therefore test a
product by taking just one summand in each coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.Alpha.CompactSum

variable {I : Type*} {K : I → Type*} [∀ i, TopologicalSpace (K i)]
  [∀ i, CompactSpace (K i)] [∀ i, T2Space (K i)]
  {Z : Type*} [TopologicalSpace Z] {k : Kind}

/-- A single summand suffices once the target point is specified. -/
theorem read [Nonempty I] [∀ i, Nonempty (K i)] (z : SumSpace K) :
    ∃ i, ∀ D : Set (SumSpace K), D.Countable → SimulatesOn z D (K i × (ℕ → Bool)) := by
  induction z using OnePoint.rec with
  | infty =>
    let i := Classical.arbitrary I
    exact ⟨i, read_top (Classical.arbitrary (K i))⟩
  | coe z =>
    obtain ⟨i, x⟩ := z
    refine ⟨i, fun D hd ↦ SimulatesOn.of_open (embedding i) x hd ?_⟩
    exact fun _ _ hc ↦ ((Simulates.refl (K i)) _ _ hc).embed
      (isEmbedding_prodMkLeft (fun _ : ℕ ↦ true))

/-- Four levels in products with an arbitrary partner. -/
theorem stable [Nonempty I] [∀ i, Nonempty (K i)] (hk : k ≠ .half) :
    Space k (Z × SumSpace K) ↔ ∀ i, Space k (Z × K i) := by
  refine ⟨fun _ i ↦ of_embedding (IsEmbedding.id.prodMap (embedding i).isEmbedding),
    fun h ↦ ⟨?_⟩⟩
  rintro ⟨z, p⟩
  obtain ⟨i, hi⟩ := read p
  have he : Space k (Z × (K i × (ℕ → Bool))) :=
    (Alpha.space_iff (Homeomorph.prodAssoc _ _ _)).mp
      (Companion.prod_one hk (h i) firstCountable)
  exact Simulates.selects (fun D hd ↦ SimulatesOn.prod
    (Simulates.refl Z _ _ (hd.image _)) (hi _ (hd.image _))) hk he

variable {J : Type} {L : J → Type*} {P : ∀ j, L j → Type*} [∀ j i, TopologicalSpace (P j i)]
  [∀ j i, CompactSpace (P j i)] [∀ j i, T2Space (P j i)] [∀ j i, Nontrivial (P j i)]
  [∀ j, Nonempty (L j)]

/-- Test a product of compactified sums by taking one component from each. -/
theorem stable_pi (hk : k ≠ .half) :
    Space k (∀ j, SumSpace (P j)) ↔ ∀ f : ∀ j, L j, Space k (∀ j, P j (f j)) := by
  refine ⟨fun _ f ↦ of_embedding (IsEmbedding.piMap fun j ↦
    (embedding (K := P j) (f j)).isEmbedding), fun h ↦ ⟨?_⟩⟩
  intro p
  choose f hf using fun j ↦ read (p j)
  have he : Space k (∀ j, P j (f j) × (ℕ → Bool)) :=
    Replacement.unzip.space hk (Companion.prod_one hk (h f) (Replacement.auxiliary (h f)))
  exact Simulates.selects (fun D hd ↦ SimulatesOn.pi
    (fun j ↦ hf j _ (hd.image _))) hk he

/-- The α₄ case with no restrictions on the number of components. -/
theorem four_pi :
    Space .four (∀ j, SumSpace (P j)) ↔ ∀ f : ∀ j, L j, Space .four (∀ j, P j (f j)) :=
  stable_pi nofun

end TopologyByExample.Alpha.CompactSum
