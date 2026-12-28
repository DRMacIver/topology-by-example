/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Chord
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Blocks
public import Mathlib.Analysis.Complex.CoveringMap
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# A common neighborhood for the chord argument

Choose a compact identity neighborhood on which logarithms vary
continuously and the first variation of every minimizing adjacent
pair forces equality. We also record simultaneous uniqueness for an
arbitrary family of logarithms on a common connected neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

theorem logs_agree {T B : Type*} [TopologicalSpace T] [LocallyConnectedSpace T] {t : T}
    (f g : B → T → ℂ)
    (h : ∀ᶠ s in 𝓝 t, ∀ b, ContinuousAt (f b) s ∧ ContinuousAt (g b) s ∧
      Complex.exp (f b s) = Complex.exp (g b s))
    (he : ∀ b, f b t = g b t) : ∀ᶠ s in 𝓝 t, ∀ b, f b s = g b s := by
  obtain ⟨V,hV,hc,hs⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    (inferInstance : LocallyConnectedSpace T) t _ h
  filter_upwards [hV] with s hs' b
  exact Complex.isCoveringMap_exp.eqOn_of_comp_eqOn hc
    (fun x hx ↦ ((hs hx b).1).continuousWithinAt)
    (fun x hx ↦ ((hs hx b).2.1).continuousWithinAt)
    (fun x hx ↦ Subtype.ext (hs hx b).2.2) (mem_of_mem_nhds hV) (he b) hs'

/-- A radius for small matrix increments, measured in squared chord length. -/
structure IncrementChart (S : Closed ι) where
  /-- Squared radius. -/
  δ : ℝ
  pos : 0 < δ
  cont : ∀ g : Mat ι, cost g ≤ δ → ContinuousAt localLog g
  inv : ∀ g : Mat ι, cost g ≤ δ → exp (localLog g) = g
  mem : ∀ g ∈ S, cost g ≤ δ → localLog g ∈ S.alg
  rigid : ∀ g ∈ S, ∀ h ∈ S, cost g ≤ δ → cost h ≤ δ →
    (∀ᶠ t : ℝ in 𝓝 0, cost g + cost h ≤
      cost (g * exp (t • (localLog g - localLog h))) +
        cost (exp (t • -(localLog g - localLog h)) * h)) → g = h

theorem small_exists (S : Closed ι) : Nonempty (IncrementChart S) := by
  obtain ⟨s,hs,he⟩ := S.close_rigid
  have h : ∀ᶠ g in 𝓝 (1 : Mat ι), ContinuousAt localLog g ∧ exp (localLog g) = g ∧
      (g ∈ S → localLog g ∈ S.alg) ∧ localLog g ∈ s :=
    log_continuous.and (exp_log.and (S.local_mem.and (log_tendsto.eventually
      (eventually_mem_set.mpr hs))))
  obtain ⟨r, hr, hsub⟩ := Metric.nhds_basis_closedBall.mem_iff.mp h
  have hm (g : Mat ι) (hg : cost g ≤ r ^ 2) : g ∈ Metric.closedBall 1 r := by
    rw [Metric.mem_closedBall, dist_eq_norm]
    exact le_of_sq_le_sq hg hr.le
  refine ⟨⟨r ^ 2,sq_pos_of_pos hr,fun g hg ↦ (hsub (hm g hg)).1,
    fun g hg ↦ (hsub (hm g hg)).2.1,fun g hg he ↦ (hsub (hm g he)).2.2.1 hg,?_⟩⟩
  intro g hg k hk e f a
  obtain ⟨_,ig,mg,sg⟩ := hsub (hm g e)
  obtain ⟨_,ik,mk,sk⟩ := hsub (hm k f)
  have hlog := he _ sg _ sk (mg hg) (mk hk) (by rwa [ig,ik])
  exact ig.symm.trans ((congrArg exp hlog).trans ik)

namespace IncrementChart

variable {S : Closed ι} (D : IncrementChart S)

/-- Closed set of allowed increments. -/
def U := {g : Mat ι | g ∈ S ∧ cost g ≤ D.δ}

theorem compact : IsCompact D.U := by
  have hc : IsClosed D.U := S.isClosed.inter (isClosed_le continuous_cost continuous_const)
  apply (isCompact_closedBall (1 : Mat ι) (Real.sqrt D.δ)).of_isClosed_subset hc
  intro g h
  rw [Metric.mem_closedBall,dist_eq_norm]
  exact le_of_sq_le_sq (h.2.trans_eq (Real.sq_sqrt D.pos.le).symm) (Real.sqrt_nonneg _)

theorem char {g : Mat ι} (hg : g ∈ D.U) (B : Block S) :
    Complex.exp (B.tr (localLog g)) = B.χ g := by
  rw [← B.char_exp (D.mem _ hg.1 hg.2),D.inv _ hg.2]

end IncrementChart

end TopologyByExample.MaltsevCompact.Lie
