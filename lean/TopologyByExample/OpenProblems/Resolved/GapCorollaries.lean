/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.Resolved.FrechetGap
import Mathlib.GroupTheory.FreeAbelianGroup
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Group embedding consequences of the coherent gap

The normal Fréchet–Urysohn example is Tychonoff and sequential. Even its
abstract free abelian group cannot carry a Hausdorff sequential group
topology inducing the original topology. The same obstruction applies to
groups in which closed sets are detected by limits along a free ultrafilter.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.FrechetGap

open ArhangelskiiTkachenkoGroups2 RecentProgress2

/-- TBE-OP-2381. Even without pseudocompactness the requested embedding fails. -/
public theorem op2381 : ¬ SequentialTychonoffEmbedsInPseudocompactSequentialGroup := by
  intro h
  obtain ⟨X, _, _, _, _, hn⟩ := op11158
  obtain ⟨G, g, t, e, hg, ht, _, hs, he⟩ := h X inferInstance inferInstance
  exact hn ⟨G, g, t, e, hg, ht, hs, he⟩

/-- TBE-OP-3292. The Fréchet–Urysohn example cannot be a closed subspace either. -/
public theorem op3292 : ¬ ShakhmatovFrechetSpaceClosedInSequentialGroup := by
  intro h
  obtain ⟨X, _, _, _, _, hn⟩ := op11158
  obtain ⟨G, g, t, e, hg, ht, hs, he⟩ := h X inferInstance inferInstance
  exact hn ⟨G, g, t, e, hg, ht, hs, he.isEmbedding⟩

/-- TBE-OP-2857. A Fréchet–Urysohn space is sequential. -/
public theorem op2857 : ¬ ShakhmatovSequentialSpaceClosedInSequentialGroup := by
  intro h
  apply op3292
  intro X _ ht _
  exact h X ht inferInstance

/-- TBE-OP-2803. Apply the proposed topology to the free abelian group on the example. -/
public theorem op2803 : ¬ FreeAbelianGroupSequentialSpaceSequentialTopology := by
  intro h
  obtain ⟨X, _, _, _, _, hn⟩ := op11158
  have hfree : IsAbstractFreeAbelianGroup X (FreeCommGroup X) FreeCommGroup.of := by
    intro H _ f
    exact ⟨FreeCommGroup.lift f, FreeCommGroup.lift_apply_of f,
      fun g hg ↦ MonoidHom.ext fun _ ↦ FreeCommGroup.lift_unique f g hg⟩
  obtain ⟨t, hg, ht, hs, he⟩ := h X _ _ inferInstance inferInstance hfree
  exact hn ⟨FreeCommGroup X, inferInstance, t, FreeCommGroup.of, hg, ht, hs, he⟩

/-- TBE-OP-3242. Requiring the generators to form a closed subspace is stronger. -/
public theorem op3242 : ¬ FreeAbelianGroupSequentialSpaceSequentialTopologyClosed := by
  intro h
  apply op2803
  intro X G _ _ e ht hs he
  obtain ⟨t, hg, ht₂, hs', hc⟩ := h X G e ht hs he
  exact ⟨t, hg, ht₂, hs', hc.isEmbedding⟩

open Opit1GeneralContinuaAlgCp

/-- The union of closures of countable subsets is itself closed under p-limits. -/
private theorem tight_of_p_sequential {p : BetaNatRemainder} {X : Type} [TopologicalSpace X]
    (h : IsPSequential p X) : CountablyTightSpace X := by
  constructor
  intro S x hx
  let C := {y | ∃ T ⊆ S, T.Countable ∧ y ∈ closure T}
  have hS : S ⊆ C := fun y hy ↦
    ⟨{y}, singleton_subset_iff.mpr hy, countable_singleton _, subset_closure rfl⟩
  suffices IsClosed C from closure_minimal hS this hx
  apply h C
  intro f y hf hy
  change ∀ n, ∃ T ⊆ S, T.Countable ∧ f n ∈ closure T at hf
  choose T hsub hcount hcl using hf
  refine ⟨⋃ n, T n, iUnion_subset hsub, countable_iUnion hcount, ?_⟩
  exact isClosed_closure.mem_of_tendsto hy (Eventually.of_forall fun n ↦
    closure_mono (subset_iUnion T n) (hcl n))

/-- TBE-OP-2389. A free ultrafilter preserves ordinary sequential limits,
whereas a p-sequential group necessarily has countable tightness. -/
public theorem op2389 : ¬ ComfortEveryPSequentialSpaceEmbedsClosedInPSequentialGroup := by
  intro h
  obtain ⟨X, _, _, _, _, hn⟩ := no_countably_tight_group
  let p : BetaNatRemainder := ⟨Ultrafilter.of cofinite, Ultrafilter.of_le _⟩
  have hp : (p.val : Filter ℕ) ≤ atTop := by
    rw [← Nat.cofinite_eq_atTop]
    exact p.property
  have hs : IsPSequential p X := by
    intro S hS
    apply IsSeqClosed.isClosed
    exact fun f x hf hx ↦ hS f x hf (hx.mono_left hp)
  obtain ⟨G, g, t, hg, ht, hq, e, he⟩ := h p X inferInstance hs
  exact hn ⟨G, g, t, e, hg, ht, tight_of_p_sequential hq, he.isEmbedding⟩

assert_standard_axioms op2381
assert_standard_axioms op3292
assert_standard_axioms op2857
assert_standard_axioms op2803
assert_standard_axioms op3242
assert_standard_axioms op2389

end TopologyByExample.OpenProblems.Resolved.FrechetGap
