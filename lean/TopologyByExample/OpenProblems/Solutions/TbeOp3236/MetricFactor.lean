/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Metrizable intermediate orbit spaces

A continuous gauge detects the subgroup collapsed in an orbit quotient. Its positive
level sets yield compact sets of distinct pairs. Finitely many real functions separate
the pairs on each level.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

private theorem separate_compact_pairs {Y : Type} [TopologicalSpace Y] [CompactSpace Y]
    [T2Space Y] (s : Set (Y × Y)) (hc : IsCompact s) (hd : ∀ z ∈ s, z.1 ≠ z.2) :
    ∃ F : Finset C(Y, ℝ), ∀ z ∈ s, ∃ f ∈ F, f z.1 ≠ f z.2 := by
  classical
  let U (f : C(Y, ℝ)) := {z : Y × Y | f z.1 ≠ f z.2}
  have hU f : IsOpen (U f) :=
    (isClosed_eq (f.continuous.comp continuous_fst) (f.continuous.comp continuous_snd)).isOpen_compl
  have hsub : s ⊆ ⋃ f, U f := by
    intro z hz
    obtain ⟨f, h₀, h₁, -⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := z.1)) (isClosed_singleton (x := z.2))
      (disjoint_singleton.mpr (hd z hz))
    refine mem_iUnion.mpr ⟨f, ?_⟩
    change f z.1 ≠ f z.2
    rw [h₀ (mem_singleton _), h₁ (mem_singleton _)]
    exact zero_ne_one
  obtain ⟨F, hF⟩ := hc.elim_finite_subcover U hU hsub
  refine ⟨F, fun z hz => ?_⟩
  obtain ⟨g, hg, he⟩ := mem_iUnion₂.mp (hF hz)
  exact ⟨g, hg, he⟩

/-- An orbit quotient of a compact space is metrizable if its orbit base is metrizable
and one continuous real gauge detects precisely the translations moving quotient points. -/
theorem metrizable_orbit_factor {X H Y B : Type} [TopologicalSpace X] [CompactSpace X]
    [TopologicalSpace H] [CompactSpace H] [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    [TopologicalSpace B] [MetrizableSpace B] (p : X → Y) (hp : Continuous p)
    (hs : Surjective p) (b : Y → B) (hb : Continuous b) (act : X × H → X)
    (ha : Continuous act) (d : H → ℝ) (hd : Continuous d)
    (horb : ∀ x y, b (p x) = b (p y) → ∃ h, p (act (x, h)) = p y)
    (hdetect : ∀ x h, 0 < d h ↔ p x ≠ p (act (x, h))) : MetrizableSpace Y := by
  classical
  let s (n : ℕ) : Set (Y × Y) :=
    (fun u : X × H => (p u.1, p (act u))) '' {u | 1 / (n + 1 : ℝ) ≤ d u.2}
  have hc n : IsCompact (s n) :=
    (isClosed_le continuous_const (hd.comp continuous_snd)).isCompact.image
      ((hp.comp continuous_fst).prodMk (hp.comp ha))
  have hsep n : ∀ v ∈ s n, v.1 ≠ v.2 := by
    rintro _ ⟨⟨x, h⟩, hl, rfl⟩
    exact (hdetect x h).mp (lt_of_lt_of_le (by positivity : 0 < 1 / (n + 1 : ℝ)) hl)
  choose F hF using fun n => separate_compact_pairs (s n) (hc n) (hsep n)
  let I := Σ n : ℕ, ↥(F n)
  let f (y : Y) : B × (I → ℝ) := (b y, fun i => i.2.val y)
  have hf : Continuous f := hb.prodMk (continuous_pi fun i => i.2.val.continuous)
  apply (hf.isClosedEmbedding ?_).isEmbedding.metrizableSpace
  rintro u v he
  by_contra huv
  obtain ⟨x, rfl⟩ := hs u
  obtain ⟨y, rfl⟩ := hs v
  obtain ⟨h, heh⟩ := horb x y (congrArg Prod.fst he)
  have hpos := (hdetect x h).mpr (heh ▸ huv)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
  obtain ⟨g, hg, hne⟩ := hF n (p x, p (act (x, h))) ⟨(x, h), hn.le, rfl⟩
  apply hne
  change g (p x) = g (p (act (x, h)))
  rw [heh]
  exact congrFun (congrArg Prod.snd he) (⟨n, g, hg⟩ : I)

end TopologyByExample.OpenProblems.Solutions.TbeOp3236
