/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Exclusion.Tower
public import TopologyByExample.Theorems.SmallWeightPseudo
public import TopologyByExample.Theorems.SparseTwin088
public import TopologyByExample.Theorems.HereditaryCovering
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Obstructions to a compact core under CH

In compact Hausdorff spaces of weight at most the continuum with
at most continuum many orbits but no copy of βℕ, the failure of
pseudoradiality under CH forces large orbits and rules out homogeneity,
countable tightness and hereditary separability.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function Cardinal

namespace TopologyByExample.CubeBeta

open CompactHausdorff RadialMore CdhLocallyCompact
open scoped TopologyByExample

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

private theorem tower_eq (hch : Cardinal.continuum.{0} = aleph 1) : 𝔱 = 𝔠 :=
  (towerNumber_eq_aleph_one_of_continuum_eq hch).trans hch.symm

/-- A sequence with no convergent subsequences eventually has all its
terms in orbits of size greater than the continuum. -/
theorem large_orbits_eventually (ht : 𝔱 = 𝔠) (hc : #(Quotient (homeoOrbitSetoid X)) ≤ 𝔠)
    {u : ℕ → X} (hu : ¬∃ (x : X) (φ : ℕ → ℕ), StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x)) :
    ∀ᶠ n in atTop, 𝔠 < #(orbit (u n)) := by
  have hh : ¬∃ᶠ n in atTop, u n ∈ smallOrbits X := fun h ↦ hu (subseq_small_orbits ht hc h)
  exact (not_frequently.mp hh).mono fun _ he ↦ lt_of_not_ge he

variable [WeightAtMostContinuum X]

theorem homogeneous_pseudo_ch [HomogeneousSpace X] (hch : Cardinal.continuum.{0} = aleph 1)
    (hb : ¬ContainsBetaNat X) : Pseudo X := by
  have := homogeneous_sequentially_compact_tower (tower_eq hch) hb
  exact pseudo_of_small_weight_ch hch

theorem large_orbit_ch (hch : Cardinal.continuum.{0} = aleph 1)
    (hc : #(Quotient (homeoOrbitSetoid X)) ≤ 𝔠) (hp : ¬Pseudo X) :
    ∃ x : X, 𝔠 < #(orbit x) ∧ ∀ y ∈ orbit x, ℵ₀ < OpenProblems.topPiCharacterAt X y := by
  have ht : ¬smallOrbits X = Set.univ := by
    intro he
    have hk := card_small_orbits hc
    rw [he, mk_univ] at hk
    have : SeqCompactSpace X := towerNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
      (tower_eq hch) hk
    exact hp (pseudo_of_small_weight_ch hch)
  obtain ⟨x, hx⟩ := not_forall.mp (mt eq_univ_of_forall ht)
  refine ⟨x, lt_of_not_ge hx, ?_⟩
  rintro _ ⟨e, rfl⟩
  exact lt_of_not_ge fun h ↦ hx ((small_orbits_invariant e).mp (small_pi_orbit h))

theorem no_countable_dense_ch (hch : Cardinal.continuum.{0} = aleph 1)
    (hc : #(Quotient (homeoOrbitSetoid X)) ≤ 𝔠) (hp : ¬Pseudo X)
    {D : Set X} (hd : D.Countable) (hs : D ⊆ smallPi X) : ¬Dense D := by
  intro he
  have hh := card_closure_of_small_orbits hc hd (hs.trans small_pi_orbit)
  rw [he.closure_eq, mk_univ] at hh
  have : SeqCompactSpace X :=
    towerNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact (tower_eq hch) hh
  exact hp (pseudo_of_small_weight_ch hch)

theorem not_countably_tight_ch (hch : Cardinal.continuum.{0} = aleph 1)
    (hc : #(Quotient (homeoOrbitSetoid X)) ≤ 𝔠) (hp : ¬Pseudo X) :
    ¬CountablyTightSpace X := by
  intro _
  obtain ⟨x, _, hx⟩ := large_orbit_ch hch hc hp
  exact (hx x (mem_orbit_self x)).not_ge
    (Sapirovskii.topPiCharacterAt_le_aleph0_of_countablyTightSpace x)

theorem not_hereditarily_separable_ch (hch : Cardinal.continuum.{0} = aleph 1)
    (hc : #(Quotient (homeoOrbitSetoid X)) ≤ 𝔠) (hp : ¬Pseudo X) (hb : ¬ContainsBetaNat X) :
    ¬HereditarilySeparableSpace X := by
  intro _
  obtain ⟨D, hs, hd, he⟩ :=
    HereditarilySeparableSpace.exists_countable_subset_closure (smallPi X)
  refine no_countable_dense_ch hch hc hp hd hs fun x ↦ ?_
  exact closure_minimal he isClosed_closure (small_pi_dense hch hb x)

/-- Complete list of the restrictions in the compact-core criterion.
The hypotheses allow up to continuum many orbits and dispense with
zero-dimensionality and α₄. -/
theorem restriction_ch (hch : Cardinal.continuum.{0} = aleph 1)
    (hc : #(Quotient (homeoOrbitSetoid X)) ≤ 𝔠) (hb : ¬ContainsBetaNat X) :
    #(smallPi X) ≤ 𝔠 ∧
    (∀ F : Set X, IsGδ F → F.Nonempty → (F ∩ smallPi X).Nonempty) ∧
    Dense (smallPi X) ∧
    (¬Pseudo X →
      smallPi X ≠ Set.univ ∧ ¬HomogeneousSpace X ∧ ¬CountablyTightSpace X ∧
      (∀ D ⊆ smallPi X, D.Countable → ¬Dense D) ∧ ¬HereditarilySeparableSpace X) := by
  refine ⟨card_small_pi hc, fun _ ↦ small_pi_gdelta_dense hch hb, small_pi_dense hch hb,
    fun hp ↦ ⟨?_, fun _ ↦ hp (homogeneous_pseudo_ch hch hb), not_countably_tight_ch hch hc hp,
      fun _ hs hd ↦ no_countable_dense_ch hch hc hp hd hs,
      not_hereditarily_separable_ch hch hc hp hb⟩⟩
  intro he
  obtain ⟨x, _, hx⟩ := large_orbit_ch hch hc hp
  exact (hx x (mem_orbit_self x)).not_ge (show x ∈ smallPi X from he.symm ▸ mem_univ x)

/-- If each clopen cuts at most finitely many pieces with nonempty interior,
then every sequence picked from them has a convergent subsequence. -/
theorem subseq_pieces [ZeroDimensionalSpace X] (ht : 𝔱 = 𝔠)
    (hc : #(Quotient (homeoOrbitSetoid X)) ≤ 𝔠) (hb : ¬ContainsBetaNat X)
    {P : ℕ → Set X} (hi : ∀ n, (interior (P n)).Nonempty)
    (hcut : ∀ C : Set X, IsClopen C → {n | (P n ∩ C).Nonempty ∧ (P n \ C).Nonempty}.Finite)
    (u : ℕ → X) (hu : ∀ n, u n ∈ P n) :
    ∃ (x : X) (φ : ℕ → ℕ), StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x) := by
  choose v hv hs using fun n ↦ many_small_orbits_tower ht hb isOpen_interior.isGδ (hi n)
  obtain ⟨x, φ, hφ, h⟩ := subseq_small_orbits ht hc (u := v)
    (Eventually.of_forall hs).frequently
  refine ⟨x, φ, hφ, (nhds_basis_isClopen x).tendsto_right_iff.mpr ?_⟩
  rintro C ⟨ho, hx⟩
  have he := (hcut C ho).compl_mem_cofinite
  rw [Nat.cofinite_eq_atTop] at he
  filter_upwards [hφ.tendsto_atTop he, h (ho.isOpen.mem_nhds hx)] with n hn hv'
  by_contra hn'
  exact hn ⟨⟨_, interior_subset (hv _), hv'⟩, _, hu _, hn'⟩

/-- In particular no nonpseudoradial candidate admits a compatible group law. -/
theorem group_pseudo_ch [AdmitsTopologicalGroupStructure X]
    (hch : Cardinal.continuum.{0} = aleph 1) (hb : ¬ContainsBetaNat X) : Pseudo X := by
  have : HomogeneousSpace X := by
    constructor
    intro x y
    obtain ⟨e, he, _⟩ := PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous.out x y
    exact ⟨e, he⟩
  exact homogeneous_pseudo_ch hch hb

/-- In the case of finitely many orbits there must be distinct orbits of
small and large cardinality. -/
theorem two_orbits_ch [h : FinitelyManyOrbitsSpace X] (hch : Cardinal.continuum.{0} = aleph 1)
    (hb : ¬ContainsBetaNat X) (hp : ¬Pseudo X) :
    ∃ x y : X, x ∈ smallPi X ∧ #(orbit x) ≤ 𝔠 ∧ 𝔠 < #(orbit y) ∧ y ∉ orbit x := by
  have := h.out
  obtain ⟨y, hy, _⟩ :=
    large_orbit_ch hch (mk_le_aleph0.trans aleph0_le_continuum) hp
  obtain ⟨x, hx⟩ := (small_pi_dense hch hb).nonempty_iff.mpr ⟨y⟩
  have hs : #(orbit x) ≤ 𝔠 := small_pi_orbit hx
  refine ⟨x, y, hx, hs, hy, ?_⟩
  rintro ⟨e, rfl⟩
  rw [same_orbit] at hy
  exact hy.not_ge hs

end TopologyByExample.CubeBeta
