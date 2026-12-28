/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.TernaryCover

/-!
# Cellularity of a compact inverse semigroup with second-countable idempotents

Let f(x) be the pair of idempotents (x⁻¹x, xx⁻¹). Pull back the
closures of a countable basis in the square of the idempotent space.
Those compact sets control xy⁻¹y and yy⁻¹x simultaneously.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch57To70

namespace TopologyByExample.OpenProblems.Resolved.TernaryCover

/-- Lviv, Question 3.1(b), TBE-OP-4424. The chosen inverse need
only be continuous and satisfy the two inverse equations. -/
public theorem op4424 : LvivCompactInverseSemigroupCccFromSecondCountableIdempotents := by
  intro S _ _ hs he
  obtain ⟨inst, ht, hm, inv, hi, hu⟩ := hs
  have : ContinuousMul S := ⟨hm⟩
  let E := idempotentSet S
  let d : S → E := fun x => ⟨inv x * x, by
    change inv x * x * (inv x * x) = inv x * x
    rw [← mul_assoc, (hu x).2.1]⟩
  let r : S → E := fun x => ⟨x * inv x, by
    change x * inv x * (x * inv x) = x * inv x
    rw [← mul_assoc, (hu x).1]⟩
  let f : S → E × E := fun x => (d x, r x)
  have hf : Continuous f :=
    ((hi.mul continuous_id).subtype_mk _).prodMk ((continuous_id.mul hi).subtype_mk _)
  let C (b : ↥(countableBasis (E × E))) := f ⁻¹' closure b.val
  have : Countable (countableBasis (E × E)) := countable_countableBasis _
  refine countableCellularity (fun x y z => x * inv y * z)
    (fun z => (continuous_fst.mul (hi.comp continuous_snd)).mul continuous_const)
    (fun x => (continuous_const.mul (hi.comp continuous_fst)).mul continuous_snd)
    (range C) (countable_range _) ?_ ?_
  · rintro _ ⟨b, rfl⟩
    exact (isClosed_closure.preimage hf).isCompact
  intro x U ho hx
  let W := {p : E × E | x * p.1.val ∈ U} ∩ {p | p.2.val * x ∈ U}
  have hw : IsOpen W :=
    (ho.preimage (continuous_const.mul (continuous_subtypeVal.comp continuous_fst))).inter
      (ho.preimage ((continuous_subtypeVal.comp continuous_snd).mul continuous_const))
  have hwx : f x ∈ W := by
    change x * (inv x * x) ∈ U ∧ x * inv x * x ∈ U
    rwa [← mul_assoc, (hu x).1, and_self]
  obtain ⟨B, hb, hm, hsub⟩ :=
    (isBasis_countableBasis _).exists_closure_subset (hw.mem_nhds hwx)
  let b : ↥(countableBasis (E × E)) := ⟨B, hb⟩
  refine ⟨C b, mem_range_self b, subset_closure hm, fun y hy => ?_⟩
  rw [mul_assoc]
  exact hsub hy

end TopologyByExample.OpenProblems.Resolved.TernaryCover
