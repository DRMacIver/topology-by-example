/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Dense
public import TopologyByExample.Forcing.Boolean.Trace

/-!
# The reduction relation of a complete embedding

For an embedding of `P` into `Q`, a reduction of `q` is a condition in
`P` all of whose refinements have image compatible with `q`. The relation
is a set in the ground. Reductions of `q` occur below every condition
whose image extends compatibly with `q`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q : ForcingPoset M}
  {p q r s : ZFSet.{u}} (i : CompleteEmbedding P Q)

/-- A condition in the small poset which ensures that `q` survives. -/
def Reduces (p q : ZFSet.{u}) : Prop :=
  p ∈ P.P ∧ ∀ r ∈ P.P, P.Le r p → Q.Compat (apply i.fn r) q

theorem delta0_reduces (j k : ℕ) : Delta0Pred M (fun ρ ↦ i.Reduces (ρ j) (ρ k)) := by
  refine ((Delta0Pred.mem_const P.P_mem j).and (Delta0Pred.ball_const trans P.P_mem
    ((P.delta0_le 0 (j + 1)).imp (Delta0Pred.bex_const trans Q.P_mem
      ((Delta0Pred.pair_mem_const trans nonempty i.fn_mem 1 0).and
        (Q.delta0_compat 0 (k + 2))))))).of_iff fun ρ _ ↦ ?_
  change (ρ j ∈ P.P ∧ ∀ r ∈ P.P, P.Le r (ρ j) →
    ∃ x ∈ Q.P, ZFSet.pair r x ∈ i.fn ∧ Q.Compat x (ρ k)) ↔ _
  refine and_congr Iff.rfl (forall_congr' fun r ↦ forall_congr' fun hr ↦
    imp_congr Iff.rfl ⟨fun h ↦ ?_, fun hc ↦ ⟨_, i.apply_mem_P hr, i.graph_pair hr, hc⟩⟩)
  obtain ⟨x, -, hx, hc⟩ := h
  rwa [apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hx]

/-- The relation coded as an actual set in the ground. -/
def reductions : ZFSet.{u} := ZFSet.pairSep i.Reduces P.P Q.P

theorem reductions_mem : i.reductions ∈ M :=
  pairSep_mem (i.delta0_reduces 0 1).toDefinable P.P_mem Q.P_mem

variable {i}

theorem Reduces.compat (h : i.Reduces p q) : Q.Compat (apply i.fn p) q :=
  h.2 _ h.1 (.refl h.1)

theorem Reduces.mem (h : i.Reduces p q) : q ∈ Q.P := by
  obtain ⟨_, -, -, hr⟩ := h.compat
  exact hr.mem_right

theorem Reduces.mono (h : i.Reduces p q) (hle : P.Le r p) : i.Reduces r q :=
  ⟨hle.mem_left, fun _ hs hsr ↦ h.2 _ hs (hsr.trans hle)⟩

theorem Reduces.weaken (h : i.Reduces p q) (hle : Q.Le q s) : i.Reduces p s := by
  refine ⟨h.1, fun r hr hrp ↦ ?_⟩
  obtain ⟨t, ht, htr, htq⟩ := h.2 r hr hrp
  exact ⟨t, ht, htr, htq.trans hle⟩

variable (i)

theorem mem_reductions : ZFSet.pair p q ∈ i.reductions ↔ i.Reduces p q := by
  refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_pairSep.mpr ⟨p, h.1, q, h.mem, rfl, h⟩⟩
  obtain ⟨_, -, _, -, he, hr⟩ := ZFSet.mem_pairSep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact hr

theorem exists_reduction_of_le (hp : p ∈ P.P) (h : Q.Le q (apply i.fn p)) :
    ∃ r ∈ P.P, P.Le r p ∧ i.Reduces r q := by
  obtain ⟨s, hs, hred⟩ := i.reduction q h.mem_left
  have hr : i.Reduces s q := ⟨hs, hred⟩
  obtain ⟨r, hrP, hrs, hrp⟩ := i.compat_of_apply hs hp (hr.weaken h).compat
  exact ⟨r, hrP, hrp, hr.mono hrs⟩

theorem exists_reduction_of_compat (hp : p ∈ P.P) (h : Q.Compat (apply i.fn p) q) :
    ∃ r ∈ P.P, P.Le r p ∧ i.Reduces r q := by
  obtain ⟨s, -, hsp, hsq⟩ := h
  obtain ⟨r, hr, hrp, hred⟩ := i.exists_reduction_of_le hp hsp
  exact ⟨r, hr, hrp, hred.weaken hsq⟩

theorem exists_reduction_iff {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hq : q ∈ Q.P) :
    (∃ p ∈ G, i.Reduces p q) ↔ ∀ p ∈ G, Q.Compat (apply i.fn p) q := by
  constructor
  · rintro ⟨p, hp, hred⟩ s hs
    obtain ⟨r, hr, hrp, hrs⟩ := hG.directed hp hs
    obtain ⟨t, ht, htr, htq⟩ := hred.2 r (hG.subset hr) hrp
    exact ⟨t, ht, htr.trans (i.mono r (hG.subset hr) s (hG.subset hs) hrs), htq⟩
  · intro h
    have hd : Definable1 M (fun p ↦ i.Reduces p q) :=
      ((i.delta0_reduces 1 0).spec (trans Q.P_mem hq)).toDefinable
    exact hG.meets_of_refinements hd fun p hp ↦ i.exists_reduction_of_compat (hG.subset hp)
      (h p hp)

end TopologyByExample.Forcing.CompleteEmbedding
