/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# Basic facts about convergence in `C_p(X)`

Convergence of a sequence in `C_p(X)` is pointwise convergence, `C_p(X)` is Hausdorff, and
two elementary filter facts about the pairing function on `ℕ` and about eventually holding,
finitely many conditions are recorded for use in the proof that `X` is a `QN`-space exactly
when `C_p(X)` is an `α₁`-space.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1000

open TopologyByExample.OpenProblems

variable {X : Type} [TopologicalSpace X]

/-- Convergence in `C_p(X)` is pointwise convergence. -/
theorem tendsto_cp_iff {α : Type*} {l : Filter α} {u : α → CpSpace X} {f : CpSpace X} :
    Tendsto u l (𝓝 f) ↔ ∀ x, Tendsto (fun a => (u a).val x) l (𝓝 (f.val x)) := by
  have hi : IsInducing (Subtype.val : {g : X → ℝ // Continuous g} → X → ℝ) :=
    IsEmbedding.subtypeVal.isInducing
  exact (hi.tendsto_nhds_iff (f := u) (y := f)).trans tendsto_pi_nhds

/-- `C_p(X)` is Hausdorff. Not a global instance: it is enabled locally where it is used. -/
theorem t2Space_cp : T2Space (CpSpace X) :=
  inferInstanceAs (T2Space {f : X → ℝ // Continuous f})

/-- If `i < I` and `m < M` then `Nat.pair i m < Nat.pair I M`. -/
theorem pair_lt_pair_of_lt {i m I M : ℕ} (hi : i < I) (hm : m < M) :
    Nat.pair i m < Nat.pair I M :=
  (Nat.pair_lt_pair_left m hi).trans (Nat.pair_lt_pair_right I hm)

/-- For large `k`, the pair `Nat.unpair k` has first coordinate at least `I` or second
coordinate at least `M`. -/
theorem eventually_unpair_ge (I M : ℕ) :
    ∀ᶠ k in atTop, I ≤ (Nat.unpair k).1 ∨ M ≤ (Nat.unpair k).2 := by
  refine eventually_atTop.2 ⟨Nat.pair I M, fun k hk => ?_⟩
  by_contra h
  push Not at h
  have := pair_lt_pair_of_lt h.1 h.2
  rw [Nat.pair_unpair] at this
  omega

/-- If for each `i ≤ I` a property holds eventually, then all of them hold eventually
together. -/
theorem eventually_forall_le {p : ℕ → ℕ → Prop} (I : ℕ) (h : ∀ i, ∀ᶠ n in atTop, p i n) :
    ∀ᶠ n in atTop, ∀ i ≤ I, p i n := by
  have := (Set.finite_Iic I).eventually_all (l := atTop) (p := p)
  simpa only [Set.mem_Iic] using this.2 fun i _ => h i

end TopologyByExample.OpenProblems.Solutions.TbeOp1000
