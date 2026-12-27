/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.FirstDrop

/-!
# Collapsing a hull that contains an uncoded restriction

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Sketch

variable {T L : Type} [LinearOrder T] [LinearOrder L] {R : Ground T}
    {s : Scale T L} {F : Set (Frame T)} {M N : Frame T} {D : ℕ → Query}
    {b d e : T} {p : List T}

/-- Enlarge the parameters by the seed tuple and the cut itself. Every
closed hull containing these parameters and the cut must return. -/
theorem Family.uncoded [WellFoundedLT T] (h : Family R s d F) (hm : M ∈ F)
    (he : e ∈ M.carrier) (hd : Tests D) {q} (hq : Query.parts q ⊆ range D)
    (hu : ¬Adequate R M D q e) :
    ∃ p, Inside M.carrier p ∧ e ∈ p ∧ ∀ H ⊆ M.carrier, Iic R.bound ⊆ H →
      Iic e ⊆ H → Inside H p → ClosedFor M D H →
        Reaches s M H ∧ ∃ N ∈ F, ∃ π, Copy π (M.on H) N := by
  obtain ⟨v, hv, hh⟩ := h.returns M hm
  obtain ⟨w, hw, ho⟩ := finite_obstruction hd hq hu
  refine ⟨e :: (v ++ w), inside_cons.mpr ⟨he, inside_append.mpr ⟨hv, hw⟩⟩,
    List.mem_cons_self, fun H hs hb ht hp hc ↦ ?_⟩
  obtain ⟨hi, hg⟩ := inside_append.mp (inside_cons.mp hp).2
  exact (hh H hs hb hi (hc.witnesses hd.contains)).resolve_left (ho H hs ht hg hc)

/-- In the nonterminal case, the collapse makes the family on the smaller
domains nonempty. The cut stays fixed since its entire initial interval
was used as a set of generators. -/
theorem lower_nonempty [WellFoundedLT T] (hd : Tests D)
    (h : System R M) (hb : R.bound < e) (he : e ∈ M.carrier)
    (hp : Inside M.carrier p) (hi : e ∈ p)
    (hc : ∀ H ⊆ M.carrier, Iic R.bound ⊆ H → Iic e ⊆ H → Inside H p →
      ClosedFor M D H → Reaches s M H ∧ ∃ N ∈ F, ∃ π, Copy π (M.on H) N) :
    (lowerFamily R F D e).Nonempty := by
  let H := span M D p (Iio e)
  have hs : Iio e ⊆ M.carrier := fun _ ht ↦ h.lower (le_of_lt ht) he
  have hk : Iio e ⊆ H := subset_span
  have ha : Inside H p := param_span
  have ha' : Iic e ⊆ H := fun x hx ↦ (le_iff_lt_or_eq.mp (mem_Iic.mp hx)).elim
    (fun ht ↦ hk ht) fun ht ↦ ht.symm ▸ ha _ hi
  have ht : H ⊆ M.carrier := span_sub hp hs
  obtain ⟨_, N, hn, π, hg⟩ := hc H ht ((Iic_subset_Iic.mpr hb.le).trans ha') ha' ha
    (span_closed hp hs)
  have hg' := hg.covers hd ht hp hi hs rfl (inter_eq_self_of_subset_right hk)
  have hf := hg.order.fixed (ha _ hi) hk
  rw [hf] at hg'
  exact ⟨_, N, hn, e, p.map π, hb, le_rfl, hg', rfl⟩

end TopologyByExample.Approachability
