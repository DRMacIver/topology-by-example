/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Iterates
public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Sum

/-!
# Finite kernels and cokernels from prime torsion

Two maps inverse up to finite images on each prime torsion subgroup
give a homomorphism with finite kernel and finite cokernel. The
iterate lemma is applied separately to both defects.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {N : ℕ}

/-- The composition agrees with the identity up to a finite image. -/
def Almost (f : D →+ E) (g : E →+ D) := (Set.range fun x ↦ x - g (f x)).Finite

theorem defect (hn : N ≠ 0) (hD : ∀ x : D, N • x = 0)
    {f : ∀ p : N.primeFactors, killed D p.val →+ killed E p.val}
    {g : ∀ p : N.primeFactors, killed E p.val →+ killed D p.val}
    (h : ∀ p, Almost (f p) (g p)) {F : D →+ E} {G : E →+ D}
    (hf : ∀ (p : N.primeFactors) (x : killed D p.val), F x.val = (f p x).val)
    (hg : ∀ (p : N.primeFactors) (x : killed E p.val), G x.val = (g p x).val) :
    ∃ n, (Set.range ((AddMonoidHom.id D - G.comp F)^[n])).Finite := by
  simp_rw [← Set.image_univ]
  refine finite_iterate _ hn (fun x _ ↦ hD x) (fun p hp ↦ ?_)
  let q : N.primeFactors := ⟨p, hp⟩
  refine ((h q).image Subtype.val).subset ?_
  rintro _ ⟨x, hx, rfl⟩
  let y : killed D q.val := ⟨x, hx⟩
  refine ⟨_, mem_range_self y, ?_⟩
  change x - (g q (f q y)).val = x - G (F y.val)
  rw [hf, hg]

theorem kernel_finite {F : D →+ E} {G : E →+ D} {n : ℕ}
    (h : (Set.range ((AddMonoidHom.id D - G.comp F)^[n])).Finite) :
    Finite F.ker := by
  refine Set.finite_coe_iff.mpr (h.subset ?_)
  intro x hx
  have he : (AddMonoidHom.id D - G.comp F) x = x := by
    change x - G (F x) = x
    rw [show F x = 0 from hx, map_zero, sub_zero]
  exact ⟨x, Function.iterate_fixed he _⟩

theorem range_finite {F : D →+ E} {G : E →+ D} {n : ℕ}
    (h : (Set.range ((AddMonoidHom.id E - F.comp G)^[n])).Finite) :
    F.range.FiniteIndex := by
  let π := QuotientAddGroup.mk' F.range
  let T := AddMonoidHom.id E - F.comp G
  have he (x : E) : π (T x) = π x := by
    change π (x - F (G x)) = π x
    rw [map_sub, show π (F (G x)) = 0 from (QuotientAddGroup.eq_zero_iff _).mpr ⟨_, rfl⟩,
      sub_zero]
  have he' (x : E) (k : ℕ) : π (T^[k] x) = π x := by
    induction k with
    | zero => rfl
    | succ k ih => rw [Function.iterate_succ_apply', he, ih]
  apply AddSubgroup.finiteIndex_iff_finite_quotient.mpr
  apply finite_univ_iff.mp
  refine (h.image π).subset (fun y _ ↦ ?_)
  obtain ⟨x, rfl⟩ := (show Surjective π from QuotientAddGroup.mk'_surjective _) y
  exact ⟨_, mem_range_self x, he' x n⟩

end TopologyByExample.OpenProblems.Resolved.BohrLayers
