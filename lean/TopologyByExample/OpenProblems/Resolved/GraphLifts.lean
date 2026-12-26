/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.OpenProblems.Resolved.NbhdSystem

/-!
# A boundary-compact sequence-covering map that is not `1`-sequence-covering

Let `D` be the set of all functions from `ℕ` to `ℕ` and let `K` be the space of ultrafilters on `D`,
which is compact and has only trivial convergent sequences. Add to `K` isolated points
`(φ, m, k)`, where `(φ, m, k)` with `k ≤ φ m` is close to the principal ultrafilter of `φ` if `m`
is large. Map `K` to the point at infinity of the countable metrizable space of all pairs `(m, k)`,
where the pairs with large `m` form the neighbourhoods of infinity, and `(φ, m, k)` to `(m, k)`.
A sequence that converges to infinity lies below some `φ`, so it lifts to a sequence that converges
to the principal ultrafilter of `φ`. Only sequences below `φ` lift to sequences with this limit. The
compact subsets of the domain have countable `sn`-networks, as there are only trivial
convergent sequences in `K`.

This answers Question 3.3(1) in the survey of S. Lin and J. Zhang on point-countable covers.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.GraphLifts

open SpmAndArxivSurveys

/-- The index set. -/
private abbrev D : Type := ℕ → ℕ

/-- The compact space. -/
private abbrev K : Type := Ultrafilter D

/-- The points of the domain. -/
private inductive X : Type
  | a (u : K)
  | b (t : D × ℕ × ℕ)

/-- The basic sets. -/
private def N (U : Set K) (n : ℕ) : Set X :=
  {z | match z with
    | .a u => u ∈ U
    | .b t => pure t.1 ∈ U ∧ t.2.2 ≤ t.1 t.2.1 ∧ n ≤ t.2.1}

private theorem N_mono {U W : Set K} {n m : ℕ} (h : U ⊆ W) (hn : m ≤ n) : N U n ⊆ N W m := by
  rintro (u | t) hz
  · exact h hz
  · exact ⟨h hz.1, hz.2.1, hn.trans hz.2.2⟩

private instance : TopologicalSpace X where
  IsOpen W := ∀ u : K, X.a u ∈ W → ∃ U, IsOpen U ∧ u ∈ U ∧ ∃ n, N U n ⊆ W
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, 0, subset_univ _⟩
  isOpen_inter A B hA hB u hu := by
    obtain ⟨U, hU, hu1, n, hn⟩ := hA u hu.1
    obtain ⟨W, hW, hu2, m, hm⟩ := hB u hu.2
    exact ⟨U ∩ W, hU.inter hW, ⟨hu1, hu2⟩, max n m,
      subset_inter ((N_mono inter_subset_left (le_max_left _ _)).trans hn)
        ((N_mono inter_subset_right (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion F hF u := by
    rintro ⟨A, hA, hu⟩
    obtain ⟨U, hU, hu1, n, hn⟩ := hF A hA u hu
    exact ⟨U, hU, hu1, n, hn.trans (subset_sUnion_of_mem hA)⟩

private theorem isOpen_iff {W : Set X} : IsOpen W ↔
    ∀ u : K, X.a u ∈ W → ∃ U, IsOpen U ∧ u ∈ U ∧ ∃ n, N U n ⊆ W := Iff.rfl

private theorem isOpen_N {U : Set K} (hU : IsOpen U) (n : ℕ) : IsOpen (N U n) :=
  isOpen_iff.mpr fun _ hu ↦ ⟨U, hU, hu, n, subset_rfl⟩

private theorem isOpen_inr (t : D × ℕ × ℕ) : IsOpen {X.b t} :=
  isOpen_iff.mpr fun _ hu ↦ absurd hu (by simp)

private theorem continuous_inl : Continuous (X.a : K → X) := by
  refine continuous_def.mpr fun W hW ↦ isOpen_iff_forall_mem_open.mpr fun u hu ↦ ?_
  obtain ⟨U, hU, hu1, n, hn⟩ := isOpen_iff.mp hW u hu
  exact ⟨U, fun v hv ↦ hn (show X.a v ∈ N U n from hv), hU, hu1⟩

private theorem isClosed_range_inl : IsClosed (range (X.a : K → X)) := by
  refine isOpen_compl_iff.mp (isOpen_iff.mpr fun u hu ↦ absurd ⟨u, rfl⟩ hu)

/-- The points of the range. -/
private inductive Y : Type
  | inf
  | q (d : ℕ × ℕ)

/-- Basic neighbourhoods in the range. -/
private def V (n : ℕ) : Y → Set Y
  | .inf => {z | ∀ d, z = Y.q d → n ≤ d.1}
  | .q d => {.q d}

private def S : NbhdSystem Y where
  g := V
  self n z := by
    cases z with
    | inf => exact fun d h ↦ absurd h (by simp)
    | q d => exact rfl
  anti z a b h := by
    cases z with
    | inf => exact fun z hz d hd ↦ h.trans (hz d hd)
    | q d => exact subset_rfl
  nbhd n z y hy := by
    cases z with
    | inf =>
      cases y with
      | inf => exact ⟨n, subset_rfl⟩
      | q d => exact ⟨0, singleton_subset_iff.mpr hy⟩
    | q d =>
      obtain rfl : y = Y.q d := hy
      exact ⟨n, subset_rfl⟩

private instance : TopologicalSpace Y := S.topology
private instance : S.Compatible := ⟨rfl⟩

/-- The map. -/
private def f : X → Y := fun
  | .a _ => .inf
  | .b t => .q t.2

private theorem continuous_f : Continuous f := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff.mpr fun u hu ↦ ?_
  obtain ⟨n, hn⟩ := S.isOpen_iff.mp hU .inf hu
  refine ⟨univ, isOpen_univ, mem_univ _, n, ?_⟩
  rintro (v | t) hz
  · exact hu
  · refine hn fun d hd ↦ ?_
    obtain rfl : t.2 = d := by simpa [f] using hd
    exact hz.2.2

private theorem boundaryCompact_f : IsBoundaryCompactMap f := by
  rintro (_ | d)
  · have h : f ⁻¹' {Y.inf} = range (X.a : K → X) := by
      ext z
      rcases z with u | t
      · exact ⟨fun _ ↦ ⟨u, rfl⟩, fun _ ↦ rfl⟩
      · exact ⟨fun h ↦ absurd h (by simp [f]), by rintro ⟨u, hu⟩; exact absurd hu (by simp)⟩
    rw [h]
    exact (isCompact_range continuous_inl).of_isClosed_subset isClosed_frontier
      isClosed_range_inl.frontier_subset
  · have ho : IsOpen (f ⁻¹' {Y.q d}) := (S.isOpen 0 (Y.q d)).preimage continuous_f
    have hc : IsClosed (f ⁻¹' {Y.q d}) := by
      refine IsClosed.preimage continuous_f (isOpen_compl_iff.mp (S.isOpen_iff.mpr fun z hz ↦ ?_))
      rcases z with _ | e
      · refine ⟨d.1 + 1, ?_⟩
        rintro _ hy rfl
        exact absurd (hy d rfl) (by omega)
      · exact ⟨0, singleton_subset_iff.mpr hz⟩
    rw [IsClopen.frontier_eq ⟨hc, ho⟩]
    exact isCompact_empty

private theorem sequenceCovering_f : IsSequenceCoveringMap f := by
  refine ⟨continuous_f, ?_, fun y z hy ↦ ?_⟩
  · rintro (_ | d)
    exacts [⟨.a (pure 0), rfl⟩, ⟨.b (0, d), rfl⟩]
  let l (φ : D) : Y → X := fun
    | .inf => .a (pure φ)
    | .q d => .b (φ, d)
  let c : Y → ℕ := fun
    | .inf => 0
    | .q d => d.2
  have hl (φ : D) (z : Y) : f (l φ z) = z := by rcases z with _ | d <;> rfl
  rcases z with _ | d
  · have hfin (m : ℕ) : {k | ∃ n, y n = Y.q (m, k)}.Finite := by
      obtain ⟨N, hN⟩ := eventually_atTop.mp (hy (S.mem_nhds (m + 1) .inf))
      refine ((Finset.range N).finite_toSet.image fun n ↦ c (y n)).subset ?_
      rintro k ⟨n, hn⟩
      refine ⟨n, ?_, (congrArg c hn :)⟩
      by_contra h
      have := hN n (by simpa using h) (m, k) hn
      omega
    choose φ hφ using fun m ↦ (hfin m).bddAbove
    refine ⟨fun n ↦ l φ (y n), X.a (pure φ), ?_, rfl, fun n ↦ hl φ _⟩
    refine tendsto_nhds.mpr fun W hW hu ↦ ?_
    obtain ⟨U, hU, hu1, n, hn⟩ := isOpen_iff.mp hW _ hu
    filter_upwards [hy (S.mem_nhds n .inf)] with j hj
    refine hn ?_
    change l φ (y j) ∈ N U n
    rcases h : y j with _ | ⟨m, k⟩
    · exact hu1
    · exact ⟨hu1, hφ m ⟨j, h⟩, hj (m, k) h⟩
  · refine ⟨fun n ↦ l 0 (y n), l 0 (Y.q d), tendsto_const_nhds.congr' ?_, hl 0 (.q d),
      fun n ↦ hl 0 _⟩
    filter_upwards [hy (S.mem_nhds 0 (Y.q d))] with n hn
    exact congrArg (l 0) (Eq.symm hn)

/-- Convergent sequences of ultrafilters are eventually constant. -/
private theorem eventually_eq {u : ℕ → K} {x : K} (h : Tendsto u atTop (𝓝 x)) :
    ∀ᶠ n in atTop, u n = x := by
  have := extremallyDisconnected_ultrafilter D
  have : SequentiallyDiscreteSpace K := SequentiallyDiscreteSpace.of_extremallyDisconnected
  exact SequentiallyDiscreteSpace.eventually_eq_of_tendsto u x h

/-- The projection of the points near `K` to `K`. -/
private def r : X → K := fun
  | .a u => u
  | .b t => pure t.1

private theorem eventually_near {s : ℕ → X} {u : K} (hs : Tendsto s atTop (𝓝 (.a u))) (n : ℕ) :
    ∀ᶠ j in atTop, s j ∈ N {u} n := by
  have hr : Tendsto (fun j ↦ r (s j)) atTop (𝓝 u) := by
    refine tendsto_nhds.mpr fun U hU hu ↦ ?_
    filter_upwards [hs ((isOpen_N hU 0).mem_nhds hu)] with j (hj : s j ∈ N U 0)
    change r (s j) ∈ U
    rcases h : s j with v | t <;> rw [h] at hj
    exacts [hj, hj.1]
  filter_upwards [eventually_eq hr, hs ((isOpen_N isOpen_univ n).mem_nhds (mem_univ u))]
    with j h1 (h2 : s j ∈ N univ n)
  rcases h : s j with v | t <;> rw [h] at h1 h2
  exacts [h1, ⟨h1, h2.2⟩]

private theorem compact_network (C : Set X) (hC : IsCompact C) : ∃ ℋ : Set (Set X), ℋ.Countable ∧
    (∀ P ∈ ℋ, ∀ x ∈ C, ∀ s : ℕ → X, Tendsto s atTop (𝓝 x) → ∀ᶠ n in atTop, s n ∈ P) ∧
    ∀ U : Set X, IsOpen U → C ⊆ U → ∃ P ∈ ℋ, C ⊆ P ∧ P ⊆ U := by
  let F : Set K := X.a ⁻¹' C
  have hF : IsCompact F := by
    have h1 : IsCompact (C ∩ range (X.a : K → X)) := hC.inter_right isClosed_range_inl
    have h2 : IsClosed F := by
      refine isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun u hu ↦ ?_)
      by_contra! H
      -- the compact set `C` accumulates at `u`
      have hne : (𝓝 u ⊓ 𝓟 F).NeBot := by
        refine inf_principal_neBot_iff.mpr fun U hU ↦ ?_
        obtain ⟨W, hWU, hW, huW⟩ := mem_nhds_iff.mp hU
        by_contra hd
        exact H W (fun v hv hvF ↦ hd ⟨v, hWU hv, hvF⟩) hW huW
      obtain ⟨z, hz, hcl⟩ := h1.exists_mapClusterPt (f := 𝓝 u ⊓ 𝓟 F) (u := X.a)
        (tendsto_principal.mpr (eventually_inf_principal.mpr (.of_forall fun v hv ↦ ⟨hv, v, rfl⟩)))
      obtain ⟨v, rfl⟩ := hz.2
      have huv : u ≠ v := fun h ↦ hu (h ▸ hz.1)
      obtain ⟨A, B, hA, hB, huA, hvB, hAB⟩ := t2_separation huv
      have h3 := hcl.frequently ((isOpen_N hB 0).mem_nhds hvB)
      obtain ⟨w, hw1, hw2⟩ := (h3.and_eventually (mem_inf_of_left (hA.mem_nhds huA))).exists
      exact disjoint_left.mp hAB hw2 hw1
    exact h2.isCompact
  let Q (n : ℕ) : Set X := C ∪ N F n
  refine ⟨range Q, countable_range _, ?_, fun U hU hCU ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩ (u | t) hx s hs
    · filter_upwards [eventually_near hs n] with j hj
      exact .inr (N_mono (singleton_subset_iff.mpr hx) le_rfl hj)
    · filter_upwards [hs ((isOpen_inr t).mem_nhds rfl)] with j hj
      exact .inl ((mem_singleton_iff.mp hj) ▸ hx)
  · choose! A hA hmem n hn using fun u (hu : u ∈ F) ↦ isOpen_iff.mp hU u (hCU hu)
    obtain ⟨T, hcov⟩ := hF.elim_nhds_subcover' (fun u _ ↦ A u)
      fun u hu ↦ (hA u hu).mem_nhds (hmem u hu)
    refine ⟨_, ⟨T.sup fun u ↦ n u, rfl⟩, subset_union_left, union_subset hCU ?_⟩
    rintro (u | t) hz
    · exact hCU hz
    · obtain ⟨u, hu, hut⟩ := mem_iUnion₂.mp (hcov (show pure t.1 ∈ F from hz.1))
      exact hn u u.property ⟨hut, hz.2.1, (Finset.le_sup (f := fun u : F ↦ n u) hu).trans hz.2.2⟩

/-- A boundary-compact sequence-covering map on a space whose compact subsets have countable
`sn`-networks need not be `1`-sequence-covering. -/
public theorem op4654 : ¬ LinZhangBoundaryCompactSeqCoveringCountableCompactSnNet := by
  intro H
  obtain ⟨-, -, h⟩ := H X Y f boundaryCompact_f sequenceCovering_f compact_network
  obtain ⟨x, hx, hs⟩ := h .inf
  rcases x with u | t
  swap
  · exact absurd hx (by simp [f])
  have hlim (φ : D) : Tendsto (fun m ↦ Y.q (m, φ m)) atTop (𝓝 .inf) := by
    refine (S.hasBasis _).tendsto_right_iff.mpr fun n _ ↦ ?_
    filter_upwards [eventually_ge_atTop n] with m hm d hd
    obtain rfl : (m, φ m) = d := by simpa using hd
    exact hm
  have key (φ : D) : ∃ ψ : D, pure ψ = u ∧ ∃ m, φ m ≤ ψ m := by
    obtain ⟨s, hsu, hsf⟩ := hs _ (hlim φ)
    obtain ⟨m, hm⟩ := (eventually_near hsu 0).exists
    have h1 := hsf m
    rcases hsm : s m with v | ⟨ψ, d⟩ <;> rw [hsm] at h1 hm
    · exact absurd h1 (by simp [f])
    · obtain rfl : d = (m, φ m) := by simpa [f] using h1
      exact ⟨ψ, hm.1, m, hm.2.1⟩
  obtain ⟨ψ, hψ, -⟩ := key 0
  obtain ⟨χ, hχ, m, hm⟩ := key fun m ↦ ψ m + 1
  obtain rfl : χ = ψ := Ultrafilter.pure_injective (hχ.trans hψ.symm)
  omega

end TopologyByExample.OpenProblems.Resolved.GraphLifts
