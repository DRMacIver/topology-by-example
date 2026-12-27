/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltranormalClopenBases
public import TopologyByExample.Theorems.TinyBundle009
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.TypeStar

/-!
# Ultranormal subspaces of a metrizable space

For a positive real threshold, discard the points attaining that value
under positive integer multiples of distance functions. Local finiteness
makes the exceptional set of thresholds at each point countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric

namespace TopologyByExample
private theorem positive_on_open {X : Type*} [MetricSpace X] {U : Set X} (hu : IsOpen U) :
    ∃ f : X → ℝ, Continuous f ∧ ∀ x, 0 < f x ↔ x ∈ U := by
  rcases Uᶜ.eq_empty_or_nonempty with he | hn
  · refine ⟨fun _ ↦ 1, continuous_const, fun x ↦ ?_⟩
    have hu' : U = univ := by rw [← compl_compl U, he, compl_empty]
    simp [hu']
  refine ⟨fun x ↦ infDist x Uᶜ, continuous_infDist_pt _, fun x ↦ ?_⟩
  simpa only [mem_compl_iff, not_not] using (hu.isClosed_compl.notMem_iff_infDist_pos
    (x := x) hn).symm

/-- A metrizable space admits a family of ultranormal subspaces indexed by the
positive real numbers such that each point belongs to all but countably many. -/
theorem ultranormal_subspaces_of_metrizableSpace {X : Type*} [TopologicalSpace X]
    [MetrizableSpace X] :
    ∃ S : Ioi (0 : ℝ) → Set X, (∀ t, UltranormalSpace (S t)) ∧
      ∀ x, {t | x ∉ S t}.Countable := by
  let := TopologicalSpace.metrizableSpaceMetric X
  have : SigmaLocallyFiniteBase X := sigmaLocallyFiniteBase_of_metrizableSpace
  obtain ⟨B, hb, hl⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  choose f hc hf using fun n (b : B n) ↦ positive_on_open
    (hb.isOpen (mem_iUnion.mpr ⟨n, b.property⟩))
  let g (n k : ℕ) (b : B n) (x : X) := ((k : ℝ) + 1) * f n b x
  have ho (n k : ℕ) (b : B n) : Continuous (g n k b) := continuous_const.mul (hc n b)
  have hp (n k : ℕ) (b : B n) x : 0 < g n k b x ↔ x ∈ b.val := by
    have h : 0 < (k : ℝ) + 1 := add_pos_of_nonneg_of_pos (Nat.cast_nonneg _) zero_lt_one
    exact (mul_pos_iff_of_pos_left h).trans (hf n b x)
  let S (t : Ioi (0 : ℝ)) := {x : X | ∀ n k b, g n k b x ≠ t.val}
  refine ⟨S, fun t ↦ ?_, fun x ↦ ?_⟩
  · let F (m : ℕ) (b : B m.unpair.1) :=
      {x : S t | t.val < g m.unpair.1 m.unpair.2 b x.val}
    refine UltranormalSpace.of_clopen_basis F (fun m b ↦ ?_) (fun m ↦ ?_) ?_
    · have hcont := (ho m.unpair.1 m.unpair.2 b).comp
        (continuous_subtypeVal (p := (· ∈ S t)))
      refine ⟨isOpen_compl_iff.mp ?_, isOpen_lt continuous_const hcont⟩
      have he : (F m b)ᶜ = {x : S t | g m.unpair.1 m.unpair.2 b x.val < t.val} := by
        ext x
        exact (not_lt.trans (le_iff_lt_or_eq.trans
          (or_iff_left (x.property _ _ _))))
      rw [he]
      exact isOpen_lt hcont continuous_const
    · refine ((hl m.unpair.1).preimage_continuous continuous_subtypeVal).subset fun b x hx ↦ ?_
      exact (hp _ _ _ _).mp (lt_trans t.property hx)
    rintro U hu x hx
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
    obtain ⟨W, hw, hxw, hs⟩ := hb.exists_subset_of_mem_open hx hv
    obtain ⟨n, hn⟩ := mem_iUnion.mp hw
    let b : B n := ⟨W, hn⟩
    obtain ⟨k, hk⟩ := exists_nat_gt (t.val / f n b x.val)
    have hlt : t.val < g n k b x.val :=
      (div_lt_iff₀ ((hf n b x.val).mpr hxw)).mp (hk.trans (lt_add_one _))
    refine ⟨Nat.pair n k, ?_⟩
    dsimp only [F]
    rw [Nat.unpair_pair]
    exact ⟨b, hlt, fun y hy ↦ hs ((hp n k b y.val).mp (lt_trans t.property hy))⟩
  let E (n k : ℕ) := (fun b : B n ↦ g n k b x) '' {b | x ∈ b.val}
  have he : (⋃ n, ⋃ k, E n k).Countable :=
    countable_iUnion fun n ↦ countable_iUnion fun k ↦
      ((hl n).point_finite x).countable.image _
  refine (he.preimage (f := fun t : Ioi (0 : ℝ) ↦ t.val) Subtype.val_injective).mono ?_
  intro t ht
  change ¬ ∀ n k b, g n k b x ≠ t.val at ht
  push Not at ht
  obtain ⟨n, k, b, heq⟩ := ht
  exact mem_iUnion₂.mpr ⟨n, k, b, (hp n k b x).mp (heq.symm ▸ t.property), heq⟩

end TopologyByExample
