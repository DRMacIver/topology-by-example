/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.MapCompact
import TopologyByExample.OpenProblems.Resolved.JoinAssoc
import TopologyByExample.OpenProblems.Resolved.KCut
import Mathlib.Tactic

/-!
# The dimension-lowering inequality for the dimension modulo a compact neighbourhood retract

Let `L` be a compact metrizable absolute neighbourhood retract and let `f` be a map between compact
Hausdorff spaces `X` and `Y`. If `Y` has dimension at most `m` modulo `L` and each fibre has
dimension at most `k` modulo `L`, then `X` has dimension at most `m + k + 1` modulo `L`.

The mapping theorem for joins applies to the join powers of `L`, and the join of two join powers
has the next join power as a retract. For compact metrizable spaces the mapping theorem is due to
M. Levin and W. Lewis, *Some mapping theorems for extensional dimension*, arXiv:math/0103199.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.MapFactor

open QagtPartQ1 NbhdExtensor JoinAssoc

/-- The join of two join powers has a join power as a retract. -/
theorem isRetractOf_iterated {L : Type} [tL : TopologicalSpace L] [Nonempty L] [CompactSpace L]
    [TopologicalSpace.MetrizableSpace L] (hL : NbhdExt L) (m k : ℕ) :
    @IsRetractOf (IteratedJoin (m + k + 1) L) (TopJoin (IteratedJoin k L) (IteratedJoin m L))
      (iteratedJoinTop L tL (m + k + 1))
      (topJoinTop (iteratedJoinTop L tL k) (iteratedJoinTop L tL m)) := by
  induction k with
  | zero =>
    let _ := iteratedJoinTop L tL m
    exact ⟨id, id, continuous_id, continuous_id, fun _ ↦ rfl⟩
  | succ k ih =>
    let _ := iteratedJoinTop L tL m
    let _ := iteratedJoinTop L tL k
    let _ := iteratedJoinTop L tL (m + k + 1)
    obtain ⟨_, _, _, -⟩ := ComplexInd.iterated_nice hL m
    obtain ⟨_, _, _, -⟩ := ComplexInd.iterated_nice hL k
    obtain ⟨r, s, hr, hs, hrs⟩ := IsRetractOf.join (N := L) ih
    obtain ⟨r', s', hr', hs', hrs'⟩ := isRetractOf_assoc (N := L) (M := IteratedJoin k L)
      (P := IteratedJoin m L)
    exact ⟨r ∘ r', s' ∘ s, hr.comp hr', hs'.comp hs, fun b ↦
      (congrArg r (hrs' (s b))).trans (hrs b)⟩

/-- The dimension modulo a compact absolute neighbourhood retract satisfies the inequality for maps
of compact Hausdorff spaces. -/
public theorem op3650 : FedorchukLDimMapInequalityCompacta := by
  intro L X Y tL _ _ f m k hL _ _ _ _ hf hY hfib
  obtain ⟨_, _, _, -⟩ := id hL
  have hL' := nbhdExt_of_isANRCompact hL
  let _ := iteratedJoinTop L tL m
  let _ := iteratedJoinTop L tL k
  let _ := iteratedJoinTop L tL (m + k + 1)
  obtain ⟨_, _, _, hm⟩ := ComplexInd.iterated_nice hL' m
  obtain ⟨_, _, _, hk⟩ := ComplexInd.iterated_nice hL' k
  exact (isRetractOf_iterated hL' m k).isAbsExtensor (isAbsExtensor_join hk hm hf hfib hY)

end TopologyByExample.OpenProblems.Resolved.MapFactor
