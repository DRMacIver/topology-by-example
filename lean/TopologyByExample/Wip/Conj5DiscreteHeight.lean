/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgeCountable
public import Mathlib.Topology.TietzeExtension
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# An unbounded height on every nondegenerate connected set

Use the countable family to obtain a closed discrete set which every
nondegenerate connected subset meets infinitely often. Give the marked
points distinct natural numbers as heights and extend continuously.
Thus every such subset crosses every sufficiently high level.
Composing the height with a growing oscillation gives a map
taking every real value on each of these subsets above every cutoff.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Metric Filter

namespace TopologyByExample.Conj5Spikes

open OpenProblems.FrontierMined Conj5Bridge

variable {X : Type*} [TopologicalSpace X]

/-- A closed countable discrete set admits a continuous height on the
ambient normal space with only finitely many marked points below each bound. -/
theorem exists_height [NormalSpace X] {D : Set X} (hc : D.Countable)
    (hcl : IsClosed D) (hd : IsDiscrete D) :
    ∃ h : X → ℝ, Continuous h ∧ (∀ x, 0 ≤ h x) ∧
      (∀ x ∈ D, ∃ n : ℕ, h x = n) ∧ ∀ b : ℝ, {x ∈ D | h x ≤ b}.Finite := by
  let : Countable D := hc.to_subtype
  let : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hd
  obtain ⟨u, hu⟩ := Countable.exists_injective_nat D
  let f : C(D, ℝ) := ⟨fun x ↦ u x, continuous_of_discreteTopology⟩
  have hf (x) : f x ∈ Ici (0 : ℝ) := Nat.cast_nonneg _
  obtain ⟨g, hg, he⟩ := f.exists_restrict_eq_forall_mem_of_closed hf nonempty_Ici hcl
  have hval (x : D) : g x = u x := DFunLike.congr_fun he x
  refine ⟨g, g.continuous, hg, fun x hx ↦ ⟨_, hval ⟨x, hx⟩⟩, ?_⟩
  intro b
  obtain ⟨n, hn⟩ := exists_nat_gt b
  refine (((finite_Iio n).preimage hu.injOn).image Subtype.val).subset ?_
  rintro x ⟨hx, hxb⟩
  exact ⟨⟨x, hx⟩, Nat.cast_lt (α := ℝ) |>.mp
    ((hval ⟨x, hx⟩).symm.trans_lt (hxb.trans_lt hn)), rfl⟩

/-- Every tail of the real line is mapped onto the line by a growing oscillation. -/
theorem oscillates (b a : ℝ) :
    ∃ t : ℝ, b < t ∧ t * Real.cos (t * Real.pi) = a := by
  obtain ⟨n, hn⟩ := exists_nat_gt (max b |a|)
  have h₀ := Nat.cast_nonneg (α := ℝ) n
  obtain ⟨h₁, h₂⟩ := max_lt_iff.mp hn
  obtain ⟨h₃, h₄⟩ := abs_lt.mp h₂
  let f (t : ℝ) := t * Real.cos (t * Real.pi)
  have hf : Continuous f := by unfold f; fun_prop
  have hlo : f (2 * n + 1) ≤ a := by
    unfold f
    rw [show (2 * (n : ℝ) + 1) * Real.pi = (n : ℝ) * (2 * Real.pi) + Real.pi by ring,
      Real.cos_add_pi, Real.cos_nat_mul_two_pi]
    linarith
  have hhi : a ≤ f (2 * n) := by
    unfold f
    rw [show 2 * (n : ℝ) * Real.pi = (n : ℝ) * (2 * Real.pi) by ring,
      Real.cos_nat_mul_two_pi]
    linarith
  have hle : 2 * (n : ℝ) ≤ 2 * n + 1 := by linarith
  obtain ⟨t, ht, ht'⟩ := isPreconnected_Icc.intermediate_value (right_mem_Icc.mpr hle)
    (left_mem_Icc.mpr hle) hf.continuousOn ⟨hlo, hhi⟩
  exact ⟨t, by linarith [ht.1], ht'⟩

/-- The height and its oscillation can be chosen uniformly for all
nondegenerate connected sets, including non-Polish ones. -/
theorem maps_of_infinite_traces [NormalSpace X] {D : Set X} (hc : D.Countable)
    (hcl : IsClosed D) (hd : IsDiscrete D)
    (hit : ∀ C : Set X, IsPreconnected C → C.Nontrivial → (C ∩ D).Infinite) :
    ∃ h f : X → ℝ, Continuous h ∧ Continuous f ∧ (∀ x, 0 ≤ h x) ∧
      (∀ b : ℝ, {x ∈ D | h x ≤ b}.Finite) ∧
      (∀ b : ℝ, IsTotallyDisconnected (D ∩ {x | b < h x})ᶜ) ∧
      ∀ C : Set X, IsPreconnected C → C.Nontrivial →
        ∀ b a : ℝ, ∃ x ∈ C, b < h x ∧ f x = a := by
  obtain ⟨h, hh, hn, _, hfin⟩ := exists_height hc hcl hd
  have hup (C : Set X) (hC : IsPreconnected C) (hN : C.Nontrivial) (b : ℝ) :
      ∃ x ∈ C, x ∈ D ∧ b < h x := by
    obtain ⟨x, ⟨hx, hxD⟩, hxb⟩ := ((hit C hC hN).sdiff (hfin b)).nonempty
    exact ⟨x, hx, hxD, lt_of_not_ge fun h ↦ hxb ⟨hxD, h⟩⟩
  refine ⟨h, fun x ↦ h x * Real.cos (h x * Real.pi), hh, by fun_prop, hn, hfin, ?_, ?_⟩
  · intro b C hs hp
    by_contra! hnt
    obtain ⟨x, hx, hxD, hb⟩ := hup C hp hnt b
    exact hs hx ⟨hxD, hb⟩
  intro C hp hnt b a
  obtain ⟨z, hz⟩ := hnt.nonempty
  obtain ⟨t, ht, ha⟩ := oscillates (max b (h z)) a
  obtain ⟨y, hy, _, hty⟩ := hup C hp hnt t
  obtain ⟨x, hx, he⟩ := hp.intermediate_value hz hy hh.continuousOn
    ⟨(max_lt_iff.mp ht).2.le, hty.le⟩
  exact ⟨x, hx, by simpa only [he] using And.intro (max_lt_iff.mp ht).1 ha⟩

/-- In the existence problem it suffices to consider spaces with one height
and one real-valued map satisfying the asserted simultaneous properties. -/
theorem lipham_iff_height :
    LiphamPolishBiconnectedNoDispersion ↔
      ∃ (X : Type) (_ : TopologicalSpace X), PolishSpace X ∧ Nontrivial X ∧
        BiconnectedSpace X ∧ ¬HasDispersionPoint X ∧
        ∃ (D : Set X) (h f : X → ℝ), D.Countable ∧ IsClosed D ∧ IsDiscrete D ∧
          Continuous h ∧ Continuous f ∧ (∀ x, 0 ≤ h x) ∧
          (∀ b : ℝ, {x ∈ D | h x ≤ b}.Finite) ∧
          (∀ b : ℝ, IsTotallyDisconnected (D ∩ {x | b < h x})ᶜ) ∧
          ∀ C : Set X, IsPreconnected C → C.Nontrivial →
            ∀ b a : ℝ, ∃ x ∈ C, b < h x ∧ f x = a := by
  constructor
  · intro h
    obtain ⟨X, t, hp, hn, hb, hd, D, _, hc, hcl, hdis, hit, _⟩ := lipham_iff_compact_avoidance.mp h
    have htrace (C : Set X) (hC : IsPreconnected C) (hN : C.Nontrivial) :
        (C ∩ ⋃ i, D i).Infinite :=
      (hit 0 C hC hN).mono (inter_subset_inter_right _ (subset_iUnion D 0))
    obtain ⟨g, f, hm⟩ := maps_of_infinite_traces hc hcl hdis htrace
    exact ⟨X, t, hp, hn, hb, hd, _, g, f, hc, hcl, hdis, hm⟩
  · rintro ⟨X, t, hp, hn, hb, hd, _⟩
    exact ⟨X, t, hn, inferInstance, inferInstance, hb, hd⟩

end TopologyByExample.Conj5Spikes
