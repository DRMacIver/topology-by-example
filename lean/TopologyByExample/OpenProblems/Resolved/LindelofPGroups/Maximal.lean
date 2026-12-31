/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofPGroups.Tree
public import TopologyByExample.OpenProblems.Resolved.LindelofPGroups.Sequence

/-!
# Nonmaximality of nondiscrete Lindelöf P-groups under PFA

Take a normal subgroup of index `ℵ₁`. If it is uncountable, declare it open.
Otherwise the whole group has size `ℵ₁` and one may open a nonopen subgroup
whose conjugates have uncountable finite intersections.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.LindelofPGroups

open DowkerAlephTwo (Omega1 mk_omega1)
open SetTheory ArhangelskiiTkachenkoGroups1

variable {G : Type} [Group G] [t : TopologicalSpace G] [IsTopologicalGroup G]
  [T1Space G] [LindelofSpace G]

/-- A normal subgroup of index `ℵ₁` suffices for the refinement. -/
theorem large_of_index (hP : IsPSpace G) (hd : ¬ DiscreteTopology G) (H : Subgroup G)
    (hn : H.Normal) {Q : Type} (q : G → Q) (hs : Surjective q)
    (he : ∀ x y, q x = q y ↔ x⁻¹ * y ∈ H) (hc : #Q = ℵ₁) :
    ∃ K : Subgroup G, Large K ∧ ¬ IsOpen (K : Set G) := by
  classical
  by_cases h : (H : Set G).Countable
  · choose f hf using hs
    have surj : Surjective (fun p : Q × H ↦ f p.1 * p.2.val) := by
      intro x
      have hx := (he (f (q x)) x).mp (hf (q x))
      exact ⟨(q x, ⟨_, hx⟩), mul_inv_cancel_left _ _⟩
    have le : #G ≤ #Omega1 := by
      refine (mk_le_of_surjective surj).trans ?_
      rw [mk_prod, lift_id, lift_id, hc, mk_omega1]
      exact (mul_le_mul' le_rfl
        ((le_aleph0_iff_set_countable.mpr h).trans aleph0_lt_aleph_one.le)).trans_eq
          (mul_eq_self aleph0_lt_aleph_one.le)
    obtain ⟨e⟩ := le
    let g := Function.extend e id fun _ ↦ (1 : G)
    exact small hP hd g fun x ↦ ⟨e x, e.injective.extend_apply _ _ _⟩
  refine ⟨H, fun _ _ ↦ ⟨H, h, fun x hx g _ ↦ hn.conj_mem _ hx g⟩, fun ho ↦ ?_⟩
  obtain ⟨R, hr, hR⟩ := transversal H ho
  have eq : q '' R = Set.univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨r, hR', hx⟩ := hR x
    exact ⟨r, hR', (he _ _).mpr hx⟩
  have le := le_aleph0_iff_set_countable.mpr (hr.image q)
  rw [eq, mk_univ, hc] at le
  exact aleph0_lt_aleph_one.not_ge le

/-- TBE-OP-1924. Under PFA a nondiscrete Hausdorff Lindelöf P-group always admits
a strictly finer nondiscrete group topology. -/
theorem op1924 (h : PFA) :
    ¬ At445NonDiscreteLindelofPGroupMaximalNoIsolatedStrongerGroupTopology := by
  rintro ⟨G, g, t, ht, h₂, hd, hl, hP, hmax⟩
  obtain ⟨H, Q, q, hn, -, hs, he, hc⟩ := index h hP hd
  obtain ⟨K, hk, hko⟩ := large_of_index hP hd H hn q hs he hc
  obtain ⟨t', hlt, ht', hn'⟩ := refine_by hP K hk hko
  obtain ⟨x, hx⟩ := hmax t' hlt ht'
  exact hn' x hx

end TopologyByExample.OpenProblems.Resolved.LindelofPGroups
