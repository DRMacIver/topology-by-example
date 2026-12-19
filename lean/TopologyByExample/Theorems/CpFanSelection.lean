/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFanIndexed
public import TopologyByExample.Theorems.CpBoolCover
import all TopologyByExample.Theorems.CpBoolCover
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Fan tightness of pointwise convergence

Each block of rows handles a different approximation scale. Conversely, functions
constant outside one member of a cover encode the cover in a closure problem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

open CoverGames

variable {r : Size}

private theorem select_approx {Z : Type*} [MetricSpace Z] (h : Wins .omega r .sequence X)
    {f : PointwiseFunctionSpace X Z} {S : ℕ → Set (PointwiseFunctionSpace X Z)}
    (hS : ∀ n, f ∈ closure (S n)) {ε : ℝ} (hε : 0 < ε) :
    ∃ B : ℕ → Set (PointwiseFunctionSpace X Z), (∀ n, B n ⊆ S n) ∧
      (∀ n, r.allows (B n)) ∧ ∀ s : Set X, s.Finite → ∃ n, ∃ g ∈ B n,
        ∀ x ∈ s, dist (g.toFun x) (f.toFun x) < ε := by
  let U (n : ℕ) (g : S n) := {x : X | dist (g.val.toFun x) (f.toFun x) < ε}
  have ho (n : ℕ) (g : S n) : IsOpen (U n g) := isOpen_lt
    (g.val.toContinuousMap.continuous.dist f.toContinuousMap.continuous) continuous_const
  have hc (n : ℕ) (s : Set X) (hs : s.Finite) : ∃ g : S n, s ⊆ U n g := by
    obtain ⟨g, hg, hv⟩ := exists_mem_of_mem_closure (hS n) hs
      (fun x ↦ Metric.ball (f.toFun x) ε) (fun _ ↦ Metric.isOpen_ball)
      (fun _ ↦ Metric.mem_ball_self hε)
    exact ⟨⟨g, hg⟩, fun x hx ↦ hv x hx⟩
  obtain ⟨I, hI, hcov⟩ := h.select_omega_indexed U ho hc
  refine ⟨fun n ↦ Subtype.val '' I n, fun _ ↦ image_subset_iff.mpr fun g _ ↦ g.property,
    fun n ↦ Size.allows_image (hI n) _, fun s hs ↦ ?_⟩
  obtain ⟨n, g, hg, hsg⟩ := hcov s hs
  exact ⟨n, _, mem_image_of_mem _ hg, fun x hx ↦ hsg hx⟩

/-- For metrizable targets an ω-selection principle implies the corresponding
form of countable fan tightness in the pointwise function space. -/
theorem fanTightness_of_omega (h : Wins .omega r .sequence X) (hm : MetrizableSpace Y) :
    FanTightness r (PointwiseFunctionSpace X Y) := by
  let := metrizableSpaceMetric Y
  constructor
  intro f S hS
  let ε (k : ℕ) := 1 / ((k : ℝ) + 1)
  have hε (k : ℕ) : 0 < ε k := by unfold ε; positivity
  choose B hb hr hcov using fun k ↦
    select_approx h (fun n ↦ hS (Nat.pair k n)) (hε k)
  let A (n : ℕ) := B n.unpair.1 n.unpair.2
  refine ⟨A, fun n ↦ ?_, fun n ↦ hr _ _, mem_closure_iff.mpr fun N hN hf ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using hb n.unpair.1 n.unpair.2
  obtain ⟨s, V, hv, hs⟩ := exists_finset_nhds (hN.mem_nhds hf)
  have he : ∀ᶠ k in atTop, ∀ x ∈ s, Metric.ball (f.toFun x) (ε k) ⊆ V x := by
    refine (eventually_all_finset s).mpr fun x _ ↦ ?_
    obtain ⟨δ, hδ, hsub⟩ := Metric.mem_nhds_iff.mp (hv x)
    exact (tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const hδ).mono
      fun _ hn ↦ (Metric.ball_subset_ball hn.le).trans hsub
  obtain ⟨k, hk⟩ := he.exists
  obtain ⟨n, g, hg, hsg⟩ := hcov k s s.finite_toSet
  refine ⟨g, hs g (fun x hx ↦ hk x hx (hsg x hx)), mem_iUnion.mpr ⟨Nat.pair k n, ?_⟩⟩
  simpa only [A, Nat.unpair_pair] using hg

private theorem omega_of_fanTightness_of_interpolation [T1Space Y] {a b : Y} (hab : a ≠ b)
    (hc : ∀ {U : Set (Set X)}, Legal .omega U →
      (⟨ContinuousMap.const X a⟩ : PointwiseFunctionSpace X Y) ∈
        closure {g : PointwiseFunctionSpace X Y | ∃ u ∈ U, ∀ x ∉ u, g.toFun x = b})
    (h : FanTightness r (PointwiseFunctionSpace X Y)) :
    Wins .omega r .sequence X := by
  apply Wins.of_selections
  intro U hu
  obtain ⟨B, hB, hr, hz⟩ := h.out _ _ (fun n ↦ hc (hu n))
  choose u hU he using fun n (g : B n) ↦ hB n g.property
  refine ⟨fun n ↦ range (u n), fun n ↦
    ⟨range_subset_iff.mpr (hU n), Size.allows_range (hr n) _⟩, fun s hs ↦ ?_⟩
  obtain ⟨g, hg, hn⟩ := exists_mem_of_mem_closure hz hs
    (fun _ ↦ {b}ᶜ) (fun _ ↦ isClosed_singleton.isOpen_compl) (fun _ ↦ hab)
  obtain ⟨n, hgn⟩ := mem_iUnion.mp hg
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_range_self (f := u n) ⟨g, hgn⟩⟩, fun x hx ↦
    by_contra fun hxu ↦ hn x hx (he n ⟨g, hgn⟩ x hxu)⟩

/-- A nonconstant path allows the pointwise fan condition to recover selection
from ω-covers of a completely regular domain. -/
theorem omega_of_fanTightness [CompletelyRegularSpace X] [T1Space Y]
    (hp : ¬TotallyPathDisconnectedSpace Y)
    (h : FanTightness r (PointwiseFunctionSpace X Y)) :
    Wins .omega r .sequence X := by
  rw [totallyPathDisconnectedSpace_iff] at hp
  push Not at hp
  obtain ⟨a, b, ⟨p⟩, hab⟩ := hp
  exact omega_of_fanTightness_of_interpolation hab (const_mem_closure_of_omega p) h

/-- The two alternatives forced by fan tightness over a completely regular domain. -/
theorem fanTightness_domain (hx : CompletelyRegularSpace X) (hy : T1Space Y)
    (h : FanTightness r (PointwiseFunctionSpace X Y)) :
    Wins .omega r .sequence X ∨ TotallyPathDisconnectedSpace Y :=
  or_iff_not_imp_right.mpr fun hp ↦ omega_of_fanTightness hp h

/-- For zero-dimensional domains any pair of different target points suffices. -/
theorem fanTightness_domain_of_zeroDimensional (hx : ZeroDimensionalSpace X) (hy : T1Space Y)
    (h : FanTightness r (PointwiseFunctionSpace X Y)) :
    Wins .omega r .sequence X ∨ Subsingleton Y := by
  rcases subsingleton_or_nontrivial Y with ht | ht
  · exact Or.inr ht
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  exact Or.inl (omega_of_fanTightness_of_interpolation hab
    const_mem_closure_of_zeroDimensional h)

/-- Countable (strong) fan tightness of real-valued pointwise convergence
is equivalent to the corresponding ω-selection principle on the domain. -/
theorem fanTightness_iff_omega [CompletelyRegularSpace X] :
    FanTightness r (PointwiseFunctionSpace X ℝ) ↔ Wins .omega r .sequence X :=
  ⟨omega_of_fanTightness fun ht ↦ zero_ne_one
    (ht.eq_of_joined 0 1 (PathConnectedSpace.joined 0 1)),
    fun h ↦ fanTightness_of_omega h inferInstance⟩

end TopologyByExample.PointwiseFunctionSpace
