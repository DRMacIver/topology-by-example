/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.SimpleFamily
public import TopologyByExample.Theorems.MaltsevCompact.Lie.CentralTrace
public import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional

/-!
# Vanishing block traces force membership in the coroot span

The orthogonal remainder of a Hermitian parameter vanishes on all
simple roots, so it commutes with the whole group. The remainder has
vanishing block traces if the parameter does. This forces it to be zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

attribute [local instance] tracePair

/-- Underlying real Hilbert space for the trace pairing. -/
@[instance_reducible]
def realPair : InnerProductSpace ℝ (Mat ι) := InnerProductSpace.complexToReal

attribute [local instance] realPair

namespace Cartan

variable {S : Closed ι} {T : Cartan S}

namespace Family

variable {I : Type} (F : Family T I)

theorem inner_h (A : T.space) (i : I) :
    inner ℝ A (F.h i) = F.α i A * F.scale i := by
  change realTrace (A.valᴴ * (F.h i).val) = _
  rw [(T.herm A).eq, F.pair]

theorem trace_span {X : T.space} (hx : X ∈ Submodule.span ℝ (range F.h)) (B : Block S) :
    B.tr X.val = 0 := by
  induction hx using Submodule.span_induction with
  | mem Y hy =>
    obtain ⟨i, rfl⟩ := hy
    exact (F.p i).tr_zero B
  | zero => exact B.tr_zero
  | add A C _ _ ha hc => rw [Submodule.coe_add, B.tr_add, ha, hc, add_zero]
  | smul z A _ ha => rw [Submodule.coe_smul_of_tower, B.tr_smul, ha, smul_zero]

theorem mem_span (hf : F.Full) (hc : IsPreconnected S.carrier)
    (X : T.space) (ht : ∀ B : Block S, B.tr X.val = 0) :
    X ∈ Submodule.span ℝ (range F.h) := by
  let V := Submodule.span ℝ (range F.h)
  obtain ⟨Y, hy, Z, hz, rfl⟩ := V.exists_add_mem_mem_orthogonal X
  have hh (i : I) : F.α i Z = 0 := by
    have e := (V.mem_orthogonal' Z).mp hz (F.h i) (Submodule.subset_span (mem_range_self i))
    rw [F.inner_h] at e
    exact (mul_eq_zero.mp e).resolve_right (F.scale_pos i).ne'
  have he : Z = 0 := by
    refine Subtype.ext (zero_of_central_trace (T.herm Z) (fun _ hg ↦
      S.commute_group hc (fun _ hx ↦ F.commute hf Z hh (S.alg_mem hx)) hg) fun B ↦ ?_)
    simpa only [Submodule.coe_add, B.tr_add, F.trace_span hy, zero_add] using ht B
  rw [he, add_zero]
  exact hy

theorem coordinates [Fintype I] (hf : F.Full) (hc : IsPreconnected S.carrier)
    (X : T.space) (ht : ∀ B : Block S, B.tr X.val = 0) :
    ∃ a : I → ℝ, ∑ i, a i • F.h i = X :=
  (Submodule.mem_span_range_iff_exists_fun ℝ).mp (F.mem_span hf hc X ht)

end Family

end Cartan

end TopologyByExample.MaltsevCompact.Lie
