/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Pieces.Pullback
public import TopologyByExample.Theorems.BorelGaps.Model

/-!
# Localising the accumulation test

A closed region traps accumulation points. In an open region membership
in the accumulation set can be tested using only that region. Together
these facts allow a single residual fiber plus countably many open fibers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X Y : Type} {p : X → (ℕ → Bool)} {A B : Set X} {z : ℕ → Bool}
  {V F C : Set (ℕ → Bool)} {J : Set (Set X)} {f : Y → X}

/-- If all codes are in a closed set, their accumulation points are there too. -/
theorem Acc.mem_closed_region (h : Acc p A z) (hv : IsClosed V)
    (ha : ∀ x ∈ A, p x ∈ V) : z ∈ V := by
  by_contra hn
  obtain ⟨x, hx, hm⟩ := (h _ (hv.isOpen_compl.mem_nhds hn)).nonempty
  exact hm (ha x hx)

/-- Restriction to an open neighbourhood preserves accumulation at its centre. -/
theorem Acc.localise (h : Acc p A z) (hv : IsOpen V) (hz : z ∈ V)
    (ha : ∀ x ∈ A, p x ∈ V → x ∈ B) : Acc p B z := by
  intro W hw
  refine (h (W ∩ V) (inter_mem hw (hv.mem_nhds hz))).mono ?_
  exact fun x hx ↦ ⟨ha x hx.1 hx.2.2, hx.2.1⟩

/-- A closed region of the prescribed colour gives a free summand. -/
theorem traceAlong_eq_univ_of_closed (he : ∀ A, A ∈ J ↔ ∀ z, Acc p A z → z ∈ C)
    (hv : IsClosed V) (hm : V ⊆ C) (hf : ∀ y, p (f y) ∈ V) :
    traceAlong f J = univ := by
  refine eq_univ_of_forall fun A ↦ (he _).mpr fun z hz ↦ hm (hz.mem_closed_region hv ?_)
  rintro _ ⟨y, _, rfl⟩
  exact hf y

/-- Test membership on open fibers when the remaining accumulation
points are already in the prescribed colour. -/
theorem traceAlong_mem_iff_fibers (hb : Bipolar J)
    (he : ∀ A, A ∈ J ↔ ∀ z, Acc p A z → z ∈ C)
    (hv : IsClosed V) (hf : ∀ y, p (f y) ∈ V) (hm : F ∩ V ⊆ C)
    {k : (ℕ → Bool) → Option ℕ} (hk : ∀ z, k z = none ↔ z ∈ F)
    (hu : ∀ n, IsOpen {z | k z = some n}) (S : Set Y) :
    S ∈ traceAlong f J ↔ ∀ j, S ∩ (k ∘ p ∘ f) ⁻¹' {j} ∈ traceAlong f J := by
  refine ⟨fun h _ ↦ hb.lower h (image_mono inter_subset_left), ?_⟩
  intro h
  apply (he _).mpr
  intro z hz
  cases e : k z with
  | none =>
    refine hm ⟨(hk z).mp e, hz.mem_closed_region hv ?_⟩
    rintro _ ⟨y, _, rfl⟩
    exact hf y
  | some n =>
    apply (he _).mp (h (some n)) z
    apply hz.localise (hu n) e
    rintro _ ⟨y, hy, rfl⟩ hzy
    exact ⟨y, ⟨hy, hzy⟩, rfl⟩

end TopologyByExample.Alpha.Transversal.Separation
