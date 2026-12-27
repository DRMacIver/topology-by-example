/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Agreement
public import TopologyByExample.Forcing.Capture.Frame.Events.Connectives
public import TopologyByExample.Forcing.Capture.Frame.Rank.Fan
public import TopologyByExample.Forcing.Capture.Steps.Fan.Pure

/-!
# The Boolean operations on pure values

At each stem, pure truth respects finite operations. The two possible
decisions are exclusive because trees with the same stem are compatible.
Downward closure lets us use dense columns without first replacing the
whole relation by a regular one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRank

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {I X m n l f g t A B C D σ α β γ : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}
open CaptureFan CaptureEvents

variable {G : System V} {T E D F s p q : ZFSet.{u}}

/-- Every finite sequence occurs as a stem. -/
theorem stem (G : System V) (hs : s ∈ finSeqs ZFSet.omega) :
    ∃ p ∈ G.poset.P, G.Stem p s := by
  obtain ⟨hle, ht⟩ := G.stem_full.cone G.poset.one_mem_P hs (ZFSet.empty_subset _)
  exact ⟨_, hle.mem_left, ht⟩

/-- Pure truth of a coded column is witnessed by forcing membership. -/
theorem value_iff : Value G (At E) s t ↔
    ∃ p ∈ G.poset.P, G.Stem p s ∧ CaptureEvents.Forces G.poset E p t :=
  ⟨fun ⟨p, hp, _, h, he⟩ ↦ ⟨p, hp, h, he⟩,
    fun ⟨p, hp, h, he⟩ ↦ ⟨p, hp, G.poset.le_one p hp, h, he⟩⟩

/-- Pure truth respects equivalence of the original codes. -/
theorem value_same (he : Same G.poset T E F G.poset.one) (ht : t ∈ T) :
    Value G (At E) s t ↔ Value G (At F) s t := by
  rw [value_iff, value_iff]
  exact exists_congr fun _ ↦ and_congr_right fun hp ↦
    and_congr Iff.rfl ((he.mono (G.poset.le_one _ hp)).forces ht)

/-- Decide a single column at a fixed stem. -/
theorem value_decide (he : Code G.poset T E) (ht : t ∈ V) (hs : s ∈ finSeqs ZFSet.omega) :
    ∃ p ∈ G.poset.P, G.Stem p s ∧
      (CaptureEvents.Forces G.poset E p t ∨ Refutes G.poset E p t) := by
  let R (p x : ZFSet.{u}) := (x = ∅ → At E p t) ∧ (x ≠ ∅ → Refutes G.poset E p t)
  have hv := he.mem
  have hd : Definable2 V R := by unfold R; zfdef [def_at, def_refutes G.poset]
  obtain ⟨p, hp, hps⟩ := stem G hs
  have hx := upair_mem (empty_mem V) (singleton_mem (empty_mem V))
  have hf : ({∅, {∅}} : ZFSet.{u}).toSet.Finite :=
    ((Set.finite_singleton ({∅} : ZFSet.{u})).insert ∅).subset fun _ h ↦ ZFSet.mem_pair.mp h
  have hdown : ∀ p q x, R p x → G.poset.Le q p → R q x :=
    fun p q x h hle ↦ ⟨fun ha ↦ he.down hle (h.1 ha), fun ha ↦ (h.2 ha).mono hle⟩
  obtain ⟨x, _, q, hq, _, hqs, hh⟩ := System.pure_finite_of_down hp hps hd hx hf hdown
    fun u h ↦ by
      by_cases hr : Refutes G.poset E u t
      · refine ⟨u, .refl h.mem_left, {∅}, ZFSet.mem_pair.mpr (.inr rfl), ?_, fun _ ↦ hr⟩
        intro he
        have hz : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
        rw [he] at hz
        exact (ZFSet.mem_irrefl _ hz).elim
      unfold Refutes at hr
      push Not at hr
      obtain ⟨r, _, hr, ha⟩ := hr
      exact ⟨_, hr, ∅, ZFSet.mem_pair.mpr (.inl rfl), fun _ ↦ ha, fun hn ↦ (hn rfl).elim⟩
  refine ⟨q, hq, hqs, ?_⟩
  by_cases hx : x = ∅
  · left
    intro r hr hrq
    obtain ⟨u, hu, hur, hh⟩ := hh r hr hrq
    exact ⟨_, hu, hur, hh.1 hx⟩
  right
  intro r hr hrq ha
  obtain ⟨u, hu, hur, hh⟩ := hh r hr hrq
  exact hh.2 hx u hu (.refl hu) (he.down hur ha)

/-- Pure truth commutes with complementation. -/
theorem value_opposite (hT : T ∈ V) (he : Code G.poset T E)
    (ht : t ∈ T) (hs : s ∈ finSeqs ZFSet.omega) :
    Value G (At (opposite G.poset T E)) s t ↔ ¬ Value G (At E) s t := by
  rw [value_iff, value_iff]
  constructor
  · rintro ⟨p, hp, hps, hf⟩ ⟨q, hq, hqs, he'⟩
    obtain ⟨r, hr, hrp, hrq⟩ := hps.compat hp hqs hq
    obtain ⟨u, hu, hur, hu'⟩ := hf _ hr hrp
    obtain ⟨v, hv, hvu, hv'⟩ := he' _ hu (hur.trans hrq)
    exact (at_opposite.mp hu').2.2 _ hv hvu hv'
  · intro hn
    obtain ⟨p, hp, hps, hf | hr⟩ := value_decide he (trans hT ht) hs
    · exact (hn ⟨_, hp, hps, hf⟩).elim
    exact ⟨_, hp, hps, (opposite_code G.poset hT he.mem).forces
      (at_opposite.mpr ⟨hp, ht, hr⟩)⟩


/-- A ground event has the same truth value at every stem. -/
theorem value_const (G : System V) (hs : s ∈ finSeqs ZFSet.omega) :
    Value G (At (ZFSet.prod G.poset.P A)) s t ↔ t ∈ A := by
  rw [value_iff]
  constructor
  · rintro ⟨p, hp, _, h⟩
    obtain ⟨_, _, _, ha⟩ := h p hp (.refl hp)
    exact (ZFSet.pair_mem_prod.mp ha).2
  · intro ha
    obtain ⟨p, hp, hps⟩ := stem G hs
    exact ⟨_, hp, hps, fun q hq _ ↦ ⟨_, hq, .refl hq, ZFSet.pair_mem_prod.mpr ⟨hq, ha⟩⟩⟩

/-- Pure truth of a region, independently of any tuple. -/
def Chosen (G : System V) (D s : ZFSet.{u}) : Prop :=
  ∃ p ∈ G.poset.P, G.Stem p s ∧ ∀ q ∈ G.poset.P, G.poset.Le q p →
    ∃ r ∈ G.poset.P, G.poset.Le r q ∧ r ∈ D

/-- Restriction by a generic bit acts by its pure value. -/
theorem value_mask (he : Code G.poset T E) (hd : Region G.poset D) :
    Value G (At (mask D T E)) s t ↔ Chosen G D s ∧ Value G (At E) s t := by
  rw [value_iff, value_iff]
  constructor
  · rintro ⟨p, hp, hps, hh⟩
    refine ⟨⟨_, hp, hps, fun q hq hqp ↦ ?_⟩, _, hp, hps, fun q hq hqp ↦ ?_⟩
    · obtain ⟨r, hr, h, ha⟩ := hh q hq hqp
      exact ⟨r, hr, h, ((at_mask he).mp ha).1⟩
    · obtain ⟨r, hr, h, ha⟩ := hh q hq hqp
      exact ⟨r, hr, h, ((at_mask he).mp ha).2⟩
  · rintro ⟨⟨p, hp, hps, hh⟩, q, hq, hqs, ha⟩
    obtain ⟨hr, hrs⟩ := hps.inter hp hqs hq
    have hrp := G.le_iff.mpr ⟨hr, hp, fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩
    have hrq := G.le_iff.mpr ⟨hr, hq, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
    refine ⟨_, hr, hrs, fun u hu hur ↦ ?_⟩
    obtain ⟨v, hv, hvu, hvd⟩ := hh _ hu (hur.trans hrp)
    obtain ⟨w, hw, hwv, he'⟩ := ha _ hv (hvu.trans (hur.trans hrq))
    exact ⟨w, hw, hwv.trans hvu, (at_mask he).mpr ⟨hd.down hwv hvd, he'⟩⟩

end TopologyByExample.Forcing.CaptureRank
