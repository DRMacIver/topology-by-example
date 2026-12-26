/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.JointChart

/-!
# Separation and coverage in a joint chart

Distinct labels have eventually distinct positions. If the input
variables avoid the fresh tag, the converse holds as well. Thus the
selected positions are covered, which is enough for tightness of the
coefficient projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointStation.Chart

open Filter Capture.Trace Language Walsh Germ

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B U k f t v b u : ZFSet.{u}}
  {F : ZFSet.{u} → ZFSet.{u} → ℕ → Series ℕ} {p : JointStation V S X B U k}
  (h : p.Chart v f b u F)

include h

/-- Distinct labels cannot be equal on a filter member. -/
theorem separated (ht : t ∈ S) :
    Distinct p.letters.filter (substitute F b u t) := by
  intro i j hne
  have hc := h.joint.positions
  have he := p.decisions.at_arg (P := fun t z (q : ℕ × ℕ) ↦
    substitute F b u t z q.1 = substitute F b u t z q.2)
    (Arith.eq (hc.pull Simple.id.fst) (hc.pull Simple.id.snd)) ht (i,j)
  refine he.resolve_left fun hh ↦ hne (h.output.inj ht ?_)
  have hi := arg_mem p.frame.alg ht (source b u t i)
  have hj := arg_mem p.frame.alg ht (source b u t j)
  have hs := (p.tables.same_iff p.letters h.array h.array hi hj).mpr (by
    filter_upwards [hh, p.letters.support] with z hz hz'
    rw [h.at_substitute ht hz', h.at_substitute ht hz', hz])
  have hl := p.book.same_tagged p.frame.alg h.array h.array hi hj
    (h.output.seq_mem ht i) hs (h.at_output ht i)
  exact (p.unique h.array hj).unique ⟨h.output.seq_mem ht i, hl⟩
    ⟨h.output.seq_mem ht j, h.at_output ht j⟩

/-- Every selected variable is represented in the output list. -/
theorem covers (ht : t ∈ S) (hc : ∀ i, ¬ HasTag k (seq v t i)) :
    Covers p.letters.filter (substitute F b u t) (chosen F t) := by
  intro j
  have he : seq b t j ∈ Set.range (seq u t) := by rw [h.output.eq ht]; exact ⟨_, rfl⟩
  obtain ⟨i, hi⟩ := he
  have hl := h.at_output ht i
  rw [hi] at hl
  have htag (l : ℕ) (he : fixed p.Q f (joinArg t l) (seq b t j)) :
      ¬ HasTag k (seq b t j) := by
    have hh := (p.tables.fixed_iff p.letters h.array (arg_mem p.frame.alg ht l)
      (h.output.original.seq_mem ht j)).mp he
    obtain ⟨z, hz, hz'⟩ := (hh.and p.letters.support).exists
    rw [← hz, h.selected t ht z hz']
    exact hc _
  have hi' := arg_mem p.frame.alg ht (source b u t i)
  have hj := arg_mem p.frame.alg ht j
  have hs := p.book.same_of_tagged h.array h.array hi' hj (h.output.original.seq_mem ht j)
    (htag _) (htag _) hl (h.labels t ht j)
  refine ⟨i, ?_⟩
  filter_upwards [(p.tables.same_iff p.letters h.array h.array hi' hj).mp hs,
    p.letters.support] with z hz hz'
  rw [h.at_substitute ht hz', h.selected t ht z hz'] at hz
  exact h.input.inj ht hz

theorem tight (ht : t ∈ S) (hc : ∀ i, ¬ HasTag k (seq v t i)) {n d : ℕ} {C : ℝ}
    (hw : ∀ᶠ z in p.letters.filter, Weight (F t z n) d C) :
    Tight p.letters.filter (imageVar (substitute F b u t)) fun z ↦ F t z n :=
  Covers.tight (u := fun _ ↦ id) (F := F t) (h.covers ht hc) hw

/-- One table suffices for the output probes at all parameters. -/
theorem projected_table : ∃ e ∈ B, ∀ t ∈ S, ∀ n,
    Program.series e (joinArg t n) = fieldLimit p.letters.filter F (substitute F b u) t n := by
  let := numerical p.frame p.stored
  exact Program.store_series (h.joint.limit p.decisions)

/-- A second table stores the residue of every series. -/
theorem residual_table : ∃ e ∈ B, ∀ t ∈ S, ∀ z ∈ S, ∀ n,
    Program.series e (joinArg (ZFSet.pair t z) n) =
      fieldResidue p.letters.filter F (substitute F b u) t z n := by
  let := numerical p.frame p.stored
  exact h.joint.store p.decisions

end TopologyByExample.Forcing.CaptureSmall.JointStation.Chart
