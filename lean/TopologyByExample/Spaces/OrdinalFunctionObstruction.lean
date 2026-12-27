/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionIntersection
public import TopologyByExample.Spaces.OrdinalFunctionIntervals

/-!
# A neighbourhood obstruction from bounded intervals

The obstruction applies already to a subspace containing the zero
function and the indicators of the bounded half-open intervals,
regardless of the other functions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal

/-- In a subspace of a product, agreement on finitely many coordinates
suffices for membership in any prescribed neighbourhood. -/
theorem finite_agreement {X K Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {e : X → K → Y} (he : IsInducing e) {p : X} {V : Set X} (hv : V ∈ 𝓝 p) :
    ∃ D : Set K, D.Finite ∧ ∀ x, EqOn (e x) (e p) D → x ∈ V := by
  rw [he.nhds_eq_comap, nhds_pi, mem_comap] at hv
  obtain ⟨W, hw, hwv⟩ := hv
  obtain ⟨D, hd, B, hb, hs⟩ := Filter.mem_pi.mp hw
  refine ⟨D, hd, fun x hx ↦ hwv (hs (show e x ∈ D.pi B from ?_))⟩
  intro i hi
  rw [hx hi]
  exact mem_of_mem_nhds (hb i)

/-- In any function space with enough ordinal interval indicators, a
countably supported embedding into first-countable factors is impossible. -/
theorem not_sigma_of_intervals {A K X Y : Type} [LinearOrder A] [WellFoundedLT A]
    [TopologicalSpace X] [TopologicalSpace Y] [T1Space Y] [Zero Y] {y : Y} (hy : y ≠ 0)
    (hA : ℵ₁ < #A) (u : A → K) (hu : Function.Injective u)
    {e : X → K → Y} (he : IsInducing e) (p : X) (hp : ∀ i, e p i = 0)
    (hstep : ∀ a b : A, ∃ x : X, (∀ i ∈ Ioc a b, e x (u i) = y) ∧
      ∀ i ∉ u '' Ioc a b, e x i = 0) : ¬ SigmaEmbedding X := by
  intro h
  let U (a : A) : Set X := {x | e x (u a) ≠ y}
  have hU (a : A) : U a ∈ 𝓝 p :=
    ((continuous_apply (u a)).comp he.continuous).continuousAt.preimage_mem_nhds
      (isClosed_singleton.isOpen_compl.mem_nhds (by
        change e p (u a) ≠ y
        rwa [hp, ne_comm]))
  have hs : aleph 2 ≤ #(univ : Set A) := by
    rw [mk_univ, ← one_add_one_eq_two, ← succ_aleph]
    exact Order.succ_le_of_lt hA
  obtain ⟨T, -, ht, V, hv, hV⟩ := h.local_intersection regular_two
    (aleph0_lt_aleph_one.trans one_lt_two_card) hs p U hU
  obtain ⟨D, hd, hD⟩ := finite_agreement he hv
  obtain ⟨a, b, hab, hc⟩ := avoid_finite ht (hd.preimage hu.injOn)
  obtain ⟨x, hx, hz⟩ := hstep a b
  have hxv : x ∈ V := hD x fun i hi ↦ (hz i (by
    rintro ⟨j, hj, rfl⟩
    exact disjoint_left.mp hab hj hi)).trans (hp i).symm
  apply hc
  refine (hV x hxv).mono ?_
  rintro i ⟨hi, hab⟩
  exact ⟨hi, fun hne ↦ hne (hx i hab)⟩

end TopologyByExample.OrdinalFunction
