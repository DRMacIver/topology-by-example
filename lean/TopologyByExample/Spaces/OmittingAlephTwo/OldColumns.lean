/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmittingAlephTwo.Rules
public import TopologyByExample.Spaces.OmittingAlephTwo.Extension
public import Mathlib.Data.Finset.Max

/-!
# Resolving old columns in order of rank

At a row coding a family of shorter rank, first check every finite collection of
inherited values at its latest required stage. A complete accumulation pattern of
the already constructed rows of the family then extends all these values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.OmittingAlephTwo

namespace Coding

variable {C : Coding} {d : Stage} {A : Stage → Table}

/-- Previously constructed tables satisfy the induction requirements. -/
def Past (C : Coding) (d : Stage) (A : Stage → Table) : Prop :=
  ∀ a, a < d → C.Rules a A (A a)

theorem Past.compatible (h : C.Past d A) (t : Branch) :
    ∃ v, C.Inherits d A t v := by
  classical
  let P (p : Column) := ∃ a < d, C.Active a t ∧ p.1 ≤ a
  let v (p) := if hp : P p then A hp.choose (cut hp.choose t) p else false
  have he {a b : Stage} (hab : a < b) (hb : b < d) (ha : C.Active a t)
      (p : Column) (hp : p.1 ≤ a) : A b (cut b t) p = A a (cut a t) p := by
    have he := cut_cut hab.le t
    exact ((h b hb).inherits _ a hab (ha.congr he.symm) p hp).trans
      (congrArg (fun u ↦ A a u p) he)
  refine ⟨v, fun a ha ht p hp ↦ ?_⟩
  have hx : P p := ⟨a, ha, ht, hp⟩
  obtain ⟨hb, hu, hq⟩ := hx.choose_spec
  unfold v
  rw [dite_eq_left hx]
  rcases lt_trichotomy a hx.choose with hl | hl | hl
  · exact he hl hb ht p hp
  · rw [hl]
  · exact (he hl ha hu p hq).symm

private theorem Past.row (h : C.Past d A) (t : Branch) (O : Table)
    (ih : ∀ u : Branch, u.1 < t.1 → C.Inherits d A u (O u)) :
    ∃ v, C.Inherits d A t v ∧ ∀ F, C.Source d t F → Frequent d O F v := by
  classical
  obtain ⟨v, hv⟩ := h.compatible t
  by_cases hs : ∃ F, C.Source d t F
  · obtain ⟨F, hF⟩ := hs
    let R := {p : Column | ∃ a < d, C.Active a t ∧ p.1 ≤ a}
    let r (i : Idx) := O (cut d (F i))
    have hi (s : Finset Column) (hs : ∀ p ∈ s, p ∈ R) :
        ¬{i | ∀ p ∈ s, r i p = v p}.Countable := by
      rcases s.eq_empty_or_nonempty with rfl | hn
      · simpa using idx_uncountable
      obtain ⟨p, hp, hmax⟩ := s.exists_max_image Prod.fst hn
      obtain ⟨a, ha, ht, hpa⟩ := hs p hp
      obtain ⟨hg, hl⟩ := hF.earlier ha ht
      intro hc
      apply (h a ha).frequent _ _ hg s
      apply hc.mono
      intro i hi q hq
      have hqa := (hmax q hq).trans hpa
      have he := ih _ (hF.lower i) a ha (hl i) q hqa
      rw [cut_cut ha.le] at he
      exact he.trans ((hi q hq).trans (hv a ha ht q hqa).symm)
    obtain ⟨w, hw, hu⟩ := extend_pattern r R v hi
    refine ⟨w, fun a ha ht p hp ↦ ?_, fun G hG ↦ ?_⟩
    · exact (hw (show p ∈ R from ⟨a, ha, ht, hp⟩)).trans (hv a ha ht p hp)
    · exact (show Frequent d O F w from hu).transfer fun i ↦ congrArg O (hF.same hG i)
  · exact ⟨v, hv, fun F hF ↦ (hs ⟨F, hF⟩).elim⟩

/-- Fill in old values while retaining all inherited values and the finite
approximation property for every possible source. -/
theorem Past.old (h : C.Past d A) :
    ∃ O : Table, ∀ t, C.Inherits d A t (O t) ∧ ∀ F, C.Source d t F → Frequent d O F (O t) := by
  let P (t : Branch) (O : Table) (v : Column → Bool) :=
    C.Inherits d A t v ∧ ∀ F, C.Source d t F → Frequent d O F v
  apply exists_assignment (InvImage.wf (Prod.fst : Branch → Stage) wellFounded_lt) P
  · intro t O Q v he ho
    exact ⟨ho.1, fun F hf ↦ (ho.2 F hf).transfer fun i ↦ he _ (hf.lower i)⟩
  · exact fun t O ih ↦ h.row t O (fun u hu ↦ (ih u hu).1)

end Coding

end TopologyByExample.OmittingAlephTwo
