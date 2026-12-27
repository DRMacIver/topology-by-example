/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Listed

/-!
# No bounded definition at the first missing stage escapes the earlier codes

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record Expr CantorColouring

variable {L : Type} [LinearOrder L] [WellFoundedLT L] {f : Table L} {m a g d : L}

theorem first_stage (h : ∃ d, m < d ∧ d < a) (he : ∃ c, a ≤ c ∧ Missing f m a c) :
    ∃ g, FirstStage f m a g := by
  let S := {c | a ≤ c ∧ Missing f m a c}
  obtain ⟨hg, hm⟩ := wellFounded_lt.min_mem S he
  exact ⟨_, h, hg, hm, fun d hd hl hu ↦
    wellFounded_lt.not_lt_min S (show d ∈ S from ⟨hd, hu⟩) hl⟩

namespace FirstStage

variable (h : FirstStage f m a g)

include h in
omit [WellFoundedLT L] in
theorem lt : m < a := by
  obtain ⟨_, hi, hj⟩ := h.base
  exact hi.trans hj

/-- The structure on which descent is started. -/
def root (h : FirstStage f m a g) : Ground (Record L) :=
  ⟨prior f g, mark m, mark_lt_mark.mpr (h.lt.trans_le h.stage), IsLowerSet.Iio _⟩

include h in
theorem earlier (hf : Complete f) {d} (hm : m < d) (hd : d < g) (n : ℕ) (q : Query)
    {p} (hp : Inside (Iio (mark d)) p) :
    Listed f m a n (fun v ↦ q.eval (prior f d) (v ++ p)) := by
  rcases lt_or_ge d a with hl | hl
  · exact hf.listed hm hl n q hp
  · exact Classical.byContradiction fun hn ↦ h.minimal d hl hd ⟨n, q, p, hp, hn⟩

theorem issued (hf : Complete f) (hc : ∀ k : Tag, (Iic k).Countable)
    {A : Type} {v : List (A → Record L)} {P : A → Prop}
    (hv : Ranges (Iic (mark m)) v) (hp : Coded h.root v P) :
    ∃ t < mark a, ∀ i, (f t).answer (values v i) ↔ P i := by
  obtain ⟨b, hb, hba⟩ := h.base
  have hbg : mark b ∈ h.root.carrier := mark_lt_mark.mpr (hba.trans_le h.stage)
  obtain ⟨c, hcg, hbc, p, hi, q, hq⟩ := hp.above hbg
  have hc' : c.level ≠ ⊥ := fun he ↦ hbc.not_gt
    (lt_mark_iff.mpr (he.trans_lt (WithBot.bot_lt_coe _)))
  obtain ⟨d, hd'⟩ := WithBot.ne_bot_iff_exists.mp hc'
  have hd := hd'.symm
  have hmd : m < d := hb.trans_le (le_of_not_gt fun ht ↦ hbc.not_gt
    (lt_mark_iff.mpr (hd.trans_lt (WithBot.coe_lt_coe.mpr ht))))
  have hdg := WithBot.coe_lt_coe.mp (hd.symm.trans_lt (lt_mark_iff.mp hcg))
  obtain ⟨r, hr, q', he⟩ := reduce_segment hf hd (hc _) q v.length hi
  obtain ⟨t, ht, ht'⟩ := h.earlier hf hmd hdg v.length q' hr
  refine ⟨t, ht, fun i ↦ ?_⟩
  have hn : (values v i).length = v.length := List.length_map _
  have hw := (hv i).mono (Iic_subset_Iio.mpr (mark_lt_mark.mpr hmd))
  have e := hq i
  rw [values_append, values_constants] at e
  exact (ht' _ hn (hv i)).trans ((he _ hn hw).trans e)

end FirstStage

end TopologyByExample.Approachability
