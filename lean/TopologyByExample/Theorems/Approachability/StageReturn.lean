/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.FixedCut

/-!
# The collapse alternative at the first missing stage

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record Expr CantorColouring

variable {L : Type} [LinearOrder L] [WellFoundedLT L] {f : Table L} {m a g d : L}

variable {S : Set L} {t : Record L} {π : L → L}

theorem Index.reaches {I : Index f m} (hc : I.ClosedAt a)
    (ha : a ≤ g) (h : Compression π S (Iio g)) (hs : S ⊆ Iio g)
    (he : a < g → a ∈ S ∧ π a = a) :
    Reaches (I.scale a) (prior f g) (support S) := by
  have hh (i) (hi : i < a) : ∃ j ∈ S, j < a ∧ i ≤ j := by
    obtain ⟨j, hj, hj'⟩ := h.surj (hi.trans_le ha)
    have hl : j < a := by
      rcases ha.eq_or_lt with rfl | hl
      · exact hs hj
      obtain ⟨hs, hf⟩ := he hl
      exact (h.strict.lt_iff_lt hj hs).mp (by rw [hj', hf]; exact hi)
    exact ⟨j, hj, hl, hj' ▸ h.le hj⟩
  refine ⟨{ordinal a}, countable_singleton _, ?_, fun i hi ↦ ?_⟩
  · exact fun r hr ↦ (mem_singleton_iff.mp hr).symm ▸ I.recorded ha hc
  obtain ⟨j, hj, hl, he⟩ := hh i hi
  exact ⟨_, mem_singleton _, [mark j], rfl, by simp [hj], j, ⟨hl, rfl⟩, he⟩

theorem FirstStage.returns (h : FirstStage f m a g) (hf : Complete f)
    {I : Index f m} (hc : I.ClosedAt a) :
    ∃ p, Inside (Iio (mark g)) p ∧ Returns h.root (I.scale a) {prior f g} (prior f g) p := by
  have hh : ∃ p, Inside (Iio (mark g)) p ∧ (a < g → mark a ∈ p) := by
    rcases h.stage.eq_or_lt with he | hl
    · exact ⟨[], inside_nil _, fun ht ↦ (ht.ne he).elim⟩
    exact ⟨[mark a], by simp [hl], fun _ ↦ List.mem_cons_self⟩
  obtain ⟨p, hp, hh⟩ := hh
  refine ⟨p, hp, fun H hs hb hi hw ↦ ?_⟩
  change Iic (mark m) ⊆ H at hb
  have he := hw.eq_support hs (fun _ ↦ hb (base_lt_mark _ _).le)
  let S := mark ⁻¹' H
  have hsg : S ⊆ Iio g := fun _ hy ↦ mark_lt_mark.mp (hs hy)
  have hms : Iic m ⊆ S := fun _ hy ↦ hb (mark_strict.monotone hy)
  have ha : EarlierElementary f S := Witnesses.earlier hf
    (show Witnesses (prior f g) (support S) from he ▸ hw) hsg
  obtain ⟨c, hcg, π, hg⟩ := Compression.exists_below hsg
  have ht : Copy (shrink π) ((prior f g).on H) (prior f c) := by
    rw [he]
    exact hg.condensation hf ha
  rcases hcg.lt_or_eq with hlt | heq
  · have hm : mark c ∈ h.root.carrier := mark_lt_mark.mpr hlt
    exact Or.inl (ht.earlier (open_cut_earlier hm))
  subst c
  refine Or.inr ⟨?_, _, mem_singleton _, _, ht⟩
  rw [he]
  apply Index.reaches hc h.stage hg hsg
  intro hl
  have hs' : a ∈ S := hi _ (hh hl)
  exact ⟨hs', hg.fix_cut hf ha hms hs' h.lt h.stage hc⟩

end TopologyByExample.Approachability
