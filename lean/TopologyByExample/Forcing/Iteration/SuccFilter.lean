/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.SuccSplit

/-!
# Determining the successor filter from its projections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace CSIterSucc

namespace Stage

variable (s : Stage.{u}) {p q r : ZFSet.{u}}

open TransitiveModel

/-- Recover the last coordinate value from a condition in the generic. -/
theorem coord_mem (hp : p ∈ s.J) (ha : s.α ∈ dom p) : val s.K (apply p s.α) ∈ s.H :=
  ⟨p, hp, ha, rfl⟩

private theorem coord_compare (hq : q ∈ s.J) (haq : s.α ∈ dom q)
    (hp : p ∈ s.post.P) (hap : s.α ∈ dom p)
    (he : val s.K (apply q s.α) = val s.K (apply p s.α)) :
    ∃ v ∈ s.K, ForcesMem s.pre v (opairName ∅ (apply q s.α) (apply p s.α)) s.Q.qLe := by
  have hb := (s.coord (s.hJ.subset hq) haq).1
  have hc := (s.coord hp hap).1
  apply (truth_mem s.hK (opairName_mem s.pre.one_mem (trans s.Q.B_mem hb)
    (trans s.Q.B_mem hc)) s.Q.Q_le_mem (isName_opairName s.pre.one_mem_P
      (s.Q.B_names _ hb) (s.Q.B_names _ hc)) s.Q.Q_le_name).mp
  rw [val_opairName s.hK.one_mem, ← s.Q.eval_le s.hK, ← he]
  exact (s.Q.eval s.hK).le_refl _ (s.hH.subset (s.coord_mem hq haq))

/-- The two filters together determine membership in the original generic. -/
theorem mem_J_iff (hp : p ∈ s.post.P) :
    p ∈ s.J ↔ restrict p s.α ∈ s.K ∧ (s.α ∈ dom p → val s.K (apply p s.α) ∈ s.H) := by
  refine ⟨fun h ↦ ⟨s.restrict_mem h, s.coord_mem h⟩, ?_⟩
  rintro ⟨hr, ht⟩
  by_cases ha : s.α ∈ dom p
  · obtain ⟨q, hq, haq, he⟩ := ht ha
    obtain ⟨v, hv, hf⟩ := s.coord_compare hq haq hp ha he
    obtain ⟨z, hz, hzp, hzq⟩ := s.hJ.directed hr.2 hq
    obtain ⟨r, hr₁, hrz, hrv⟩ := s.hJ.directed hz hv.2
    exact s.hJ.upward hr₁ hp (s.le_of_forced hp ha hr.1 (hrz.trans hzp)
      (hrz.trans hzq) haq (hf.mono (s.le_old hv.1 hrv)))
  exact s.hJ.upward hr.2 hp
    (s.le_of_restrict hp (.refl (s.hJ.subset hr.2)) fun h ↦ (ha h).elim)

end Stage

end CSIterSucc

end TopologyByExample.Forcing
