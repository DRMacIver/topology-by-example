/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaReplacement.Tests
import all TopologyByExample.Operators.AlphaTransfers
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaReflection

/-!
# One-point compactifications of sums of compacta

On any countable support only countably many summands matter.
A sequence converges to the added point precisely when it leaves
each summand eventually. The added point has α₁, so each of the
five α-properties holds exactly when it holds in all summands.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.Alpha.CompactSum

variable {I : Type*} {K : I → Type*} [∀ i, TopologicalSpace (K i)]
  {X : Type*} [TopologicalSpace X]

/-- The compactified sum of a family. -/
abbrev SumSpace (K : I → Type*) := OnePoint (Σ i, K i)

/-- The inclusion into the compactified sum. -/
def incl (i : I) (x : K i) : SumSpace K := (Sigma.mk i x : Σ j, K j)

/-- Every summand is open. -/
theorem embedding (i : I) : IsOpenEmbedding (incl (K := K) i) :=
  isOpenEmbedding_coe.comp IsOpenEmbedding.sigmaMk

variable [∀ i, CompactSpace (K i)] [∀ i, T2Space (K i)]

omit [∀ i, T2Space (K i)] in
/-- The disjoint sum has compact neighbourhoods. -/
scoped instance locallyCompact : WeaklyLocallyCompactSpace (Σ i, K i) where
  exists_compact_mem_nhds := by
    rintro ⟨i, x⟩
    have h : IsOpenEmbedding (@Sigma.mk I K i) := IsOpenEmbedding.sigmaMk
    exact ⟨_, isCompact_range h.continuous, h.isOpen_range.mem_nhds (mem_range_self x)⟩

/-- Convergence to the new point can be tested summand by summand. -/
theorem tendsto_iff {a : ℕ → SumSpace K} :
    Tendsto a atTop (𝓝 ∞) ↔ ∀ i, ∀ᶠ n in atTop, a n ∉ range (incl i) := by
  constructor
  · intro h i
    apply h (U := (range (incl i))ᶜ)
    exact (isCompact_range (embedding i).continuous).isClosed.isOpen_compl.mem_nhds
      (by rintro ⟨x, hx⟩; exact coe_ne_infty _ hx)
  intro h V hv
  obtain ⟨F, hf, hs⟩ := hasBasis_nhds_infty.mem_iff.mp hv
  rw [← compl_image_coe] at hs
  obtain ⟨s, t, ht, _, rfl⟩ := IsCompact.sigma_exists_finite_sigma_eq _ hf.2
  apply mem_of_superset ((eventually_all_finite ht).mpr fun i _ ↦ h i)
  intro n hn
  apply hs
  rintro ⟨⟨i, x⟩, hix, he⟩
  exact hn i hix.1 ⟨x, he⟩

/-- Countably many Boolean tests suffice at the new point on each support. -/
theorem read_top (x : X) (D : Set (SumSpace K)) (hd : D.Countable) :
    SimulatesOn ∞ D (X × (ℕ → Bool)) := by
  let E := Sigma.fst '' ((↑) ⁻¹' D : Set (Σ i, K i))
  have : Countable E := (hd.preimage coe_injective).image Sigma.fst
  let B (i : E) := (range (incl (K := K) i.val))ᶜ
  refine SimulatesOn.of_tests (fun _ ↦ x) B ?_ fun a ha ↦ ?_
  · rintro _ ⟨v, hv⟩
    exact coe_ne_infty _ hv
  rw [tendsto_iff]
  refine ⟨fun ht ↦ ⟨tendsto_const_nhds, fun i ↦ ht i⟩, fun ⟨_, ht⟩ i ↦ ?_⟩
  by_cases hi : i ∈ E
  · exact ht ⟨i, hi⟩
  refine Eventually.of_forall fun n hn ↦ hi ?_
  obtain ⟨v, hv⟩ := hn
  exact ⟨⟨i, v⟩, show incl i v ∈ D from hv.symm ▸ ha n, rfl⟩

/-- The new point satisfies the strongest selection requirement. -/
theorem top_one : Selects .one (∞ : SumSpace K) :=
  Simulates.selects (read_top true) nofun firstCountable

/-- The whole compactified sum has the common properties of its summands. -/
theorem space_iff {k : Kind} : Space k (SumSpace K) ↔ ∀ i, Space k (K i) := by
  refine ⟨fun _ i ↦ of_embedding (embedding i).isEmbedding, fun h ↦ ⟨?_⟩⟩
  rintro (_ | ⟨i, x⟩)
  · exact top_one.weaken (by cases k <;> decide)
  exact amalgamate (embedding i) (h i) x

/-- Simultaneously read all summands and the new point. -/
theorem back (x : X) (h : ∀ i, Simulates (K i) (X × (ℕ → Bool))) :
    Simulates (SumSpace K) (X × (ℕ → Bool)) := by
  rintro (_ | ⟨i, y⟩) D hd
  · exact read_top x D hd
  exact SimulatesOn.of_open (embedding i) y hd (h i)

end TopologyByExample.Alpha.CompactSum
