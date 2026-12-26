/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Code

/-!
# Forcing a column of a relation

These are ordinary forcing values for membership of a ground object in
a name. A dense column gives truth in any generic filter, and conversely
every name of a subset of the domain can be read by such a relation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {I X T A B C D E F H K x y z p q r t m α β : ZFSet.{u}}
variable {P : ForcingPoset V} {G : Set ZFSet.{u}}

/-- Some stronger condition in the column can be found below every extension. -/
def Forces (P : ForcingPoset V) (E p t : ZFSet.{u}) : Prop :=
  ∀ q ∈ P.P, P.Le q p → ∃ r ∈ P.P, P.Le r q ∧ At E r t

/-- No stronger condition is in the column. -/
def Refutes (P : ForcingPoset V) (E p t : ZFSet.{u}) : Prop :=
  ∀ q ∈ P.P, P.Le q p → ¬ At E q t

/-- Forcing is definable. -/
theorem def_forces (P : ForcingPoset V) : Definable3 V (Forces P) := by
  have hp := P.P_mem
  unfold Forces
  zfdef [definable_le P, def_at]

/-- Refutation is definable. -/
theorem def_refutes (P : ForcingPoset V) : Definable3 V (Refutes P) := by
  have hp := P.P_mem
  unfold Refutes
  zfdef [definable_le P, def_at]

/-- Generic truth follows from density. -/
theorem Forces.truth (h : Forces P E p t) (he : E ∈ V) (ht : t ∈ V)
    (hg : IsGeneric P G) (hp : p ∈ G) : Happens E G t := by
  have hd : Definable1 V fun q ↦ At E q t := by unfold At; zfdef
  obtain ⟨q, hq, ha, -⟩ := hg.meets_definable_denseBelow hp hd h
  exact ⟨q, hq, ha⟩

/-- Density is preserved by strengthening. -/
theorem Forces.mono (h : Forces P E p t) (hle : P.Le q p) : Forces P E q t :=
  fun _ hr hrq ↦ h _ hr (hrq.trans hle)

/-- Refutation is preserved by strengthening. -/
theorem Refutes.mono (h : Refutes P E p t) (hle : P.Le q p) : Refutes P E q t :=
  fun _ hr hrq ↦ h _ hr (hrq.trans hle)

/-- A refutation excludes generic truth. -/
theorem Refutes.false (h : Refutes P E p t) (he : Code P T E)
    (hg : IsFilter P G) (hp : p ∈ G) : ¬ Happens E G t := by
  intro hh
  obtain ⟨q, hq, hqp, ha⟩ := he.meet hg hp hh
  exact h _ (hg.subset hq) hqp ha

/-- If a column is not dense, a refutation is possible. -/
theorem refute_of_not (hn : ¬ Forces P E p t) : ∃ q ∈ P.P, P.Le q p ∧ Refutes P E q t := by
  unfold Forces at hn
  push Not at hn
  exact hn

/-- Generic filters choose between a direct witness and a refutation. -/
theorem decide (he : E ∈ V) (ht : t ∈ V) (hg : IsGeneric P G) :
    ∃ p ∈ G, At E p t ∨ Refutes P E p t := by
  have hd : Definable1 V fun p ↦ At E p t ∨ Refutes P E p t := by
    zfdef [def_at, def_refutes P]
  obtain ⟨p, hp, h, -⟩ := hg.meets_definable_denseBelow hg.one_mem hd fun q hq _ ↦ by
    by_cases h : Refutes P E q t
    · exact ⟨q, hq, .refl hq, .inr h⟩
    unfold Refutes at h
    push Not at h
    obtain ⟨r, hr, hle, hr'⟩ := h
    exact ⟨r, hr, hle, .inl hr'⟩
  exact ⟨_, hp, h⟩

/-- A witness for an open event forces it. -/
theorem Code.forces (he : Code P T E) (ha : At E p t) : Forces P E p t :=
  fun q hq h ↦ ⟨q, hq, .refl hq, he.down h ha⟩

/-- Semantic forcing and the density definition agree. -/
theorem forces_iff {P : ForcingPoset M.carrier} (he : Code P T E) (ht : t ∈ M.carrier) :
    Forces P E p t ↔ ∀ G, IsGeneric P G → p ∈ G → Happens E G t := by
  refine ⟨fun h _ hg hp ↦ h.truth he.mem ht hg hp, fun h ↦ ?_⟩
  by_contra hn
  obtain ⟨q, hq, hle, hh⟩ := refute_of_not hn
  obtain ⟨G, hg, hq'⟩ := exists_generic M P hq
  exact hh.false he hg.toIsFilter hq' (h _ hg (hg.upward hq' hle.mem_right hle))

/-- Obtain an open code for an arbitrary name restricted to the domain. -/
theorem read_name (P : ForcingPoset V) (ht : T ∈ V) (ha : A ∈ V) (hn : IsName P.P A) :
    ∃ E, Code P T E ∧ ∀ G, IsGeneric P G → ∀ t ∈ T, Happens E G t ↔ t ∈ val G A := by
  let R p t := ForcesMem P p (check P.one t) A
  have hd : Definable2 V R := by
    have h : Definable2 V fun p t ↦ ∃ a ∈ V, a = check P.one t ∧ ForcesMem P p a A := by
      zfdef [definable2_check P.one_mem, definable3_forcesMem P]
    exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, he, hh⟩ ↦ by rw [he] at hh; exact hh,
      fun h ↦ ⟨_, check_mem P.one_mem (hρ 1), rfl, h⟩⟩
  refine ⟨_, Code.of_pred ht hd (fun _ _ _ _ h _ _ he ↦ ForcesMem.mono he h), ?_⟩
  intro G hg t h
  have he := truth_mem hg (check_mem P.one_mem (trans ht h)) ha (isName_check P.one_mem_P t) hn
  rw [val_check hg.one_mem] at he
  rw [he]
  exact exists_congr fun p ↦ and_congr_right fun hp ↦ Filling.pair_mem_pairSep.trans
    ((and_iff_right (hg.subset hp)).trans (and_iff_right h))

/-- Every subset of the ground domain in an extension is read by an open code. -/
theorem read {P : ForcingPoset M.carrier} (hg : IsGeneric P G) (ht : T ∈ M.carrier)
    (ha : A ∈ (M.extend P hg).carrier) (hs : A ⊆ T) :
    ∃ E, Code P T E ∧ eval T E G = A := by
  obtain ⟨τ, hτ, hn, rfl⟩ := ha
  obtain ⟨E, he, hv⟩ := read_name P ht hτ hn
  refine ⟨_, he, ?_⟩
  ext t
  rw [eval, ZFSet.mem_sep]
  exact ⟨fun h ↦ (hv _ hg _ h.1).mp h.2, fun h ↦ ⟨hs h, (hv _ hg _ (hs h)).mpr h⟩⟩

end TopologyByExample.Forcing.CaptureEvents
