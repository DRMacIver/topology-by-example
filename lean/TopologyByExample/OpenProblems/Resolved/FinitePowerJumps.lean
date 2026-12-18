/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PatternGroups
public import TopologyByExample.Theorems.PowerPadding
public import TopologyByExample.OpenProblems.JournalFollowUps

/-!
# Prescribing the first tightness jump in finite powers

Use the pattern matrix of TBE-J-00027 with an alphabet of n-bit words. Fewer than n
additive bit observations can be matched simultaneously, generalising TBE-J-00046.
The n projections detect every nonzero word. A compact Boolean cube makes all the
lower tightness values equal. In particular the third power answers TBE-OP-11254.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.FinitePowerJumps

open TbeOp0838 PatternGroups PowerPadding

/-- For each positive threshold there is an ω-bounded Hausdorff Boolean group
whose finite nonempty powers have tightness 𝔠⁺⁺ below the threshold and 𝔠⁺⁺⁺
from the threshold onwards. -/
theorem exists_group (n : ℕ) (hn : 0 < n) :
    ∃ (Y : Type) (_ : AddCommGroup Y) (_ : TopologicalSpace Y),
      IsTopologicalAddGroup Y ∧ T2Space Y ∧ (∀ y : Y, y + y = 0) ∧
      (∀ A : Set Y, A.Countable → IsCompact (closure A)) ∧
      ∀ k : ℕ, 0 < k → topTightness (Fin k → Y) = if k < n then M else L := by
  have : NeZero n := ⟨hn.ne'⟩
  obtain ⟨q, hq⟩ := exists_decode (Fin n → ZMod 2)
  obtain ⟨c, hc⟩ := exists_patterns
  refine ⟨G q c × Cube M, inferInstance, inferInstance, inferInstance, inferInstance, ?_,
    padded_omegaBounded (omegaBounded q c), threshold hn large_M
      (fun _ h ↦ tightness_le q c hq hc (bits_lt h))
      (power_large q c (AddMonoidHom.id _) Function.injective_id) (powerBound q c)⟩
  have bit : ∀ b : ZMod 2, b + b = 0 := by decide
  intro y
  exact Prod.ext (Subtype.ext (funext fun i ↦ bit (y.1.val i))) (funext fun i ↦ bit (y.2 i))

/-- TBE-OP-11254. A countably compact Hausdorff group with equal tightness
in its first two powers and strictly greater tightness in its third. -/
theorem cube_jump : JournalFollowUps.CountablyCompactGroupTightnessCubeJump := by
  obtain ⟨Y, _, _, _, _, _, hb, ht⟩ := exists_group 3 (by decide)
  exact ⟨Multiplicative Y, inferInstance, inferInstance, inferInstance, inferInstanceAs (T2Space Y),
    countablyCompactSpace_of_omegaBounded hb, cubeJump large_M ht⟩

end TopologyByExample.OpenProblems.Solutions.FinitePowerJumps
