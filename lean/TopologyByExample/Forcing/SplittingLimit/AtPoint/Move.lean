/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Tasks
public import TopologyByExample.Forcing.SplittingLimit.AtPoint.Prevent
public import TopologyByExample.Forcing.SplittingLimit.Frame.Trace

/-!
# Simultaneously meeting a task and deciding a test

First register the new commitment. Decide the test by moving to a condition
passing it or preventing it, then meet the required dense set. The list of
commitments stays fixed throughout these two moves.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel TreePoset PPointLimit PointProduct PointProduct.Single
open FarRelationRows (fst fst_pair)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {A : Diagram Q} {H J θ K N T σ b C E D L p q z x : ZFSet.{u}}

/-- The parameters for a descent in the first generic extension. -/
structure AtPoint (A : Diagram Q) (H J θ K N T σ b C E : ZFSet.{u}) : Prop where
  system : System V H J
  data : HasData V H J K
  model : Model V θ K
  conditions : Q.P ∈ K
  order : Q.le ∈ K
  names : Represents V K C E
  count : IsCountableIn V C
  aux : N ∈ V
  countAux : IsCountableIn V N
  sample : Sample V A.points A.J K σ
  infinite : IsInfiniteSubOmega b
  candidates : T ∈ V
  sub : T ⊆ N
  limit : ∀ t ∈ T, Converges σ b t

namespace AtPoint

variable (h : AtPoint A H J θ K N T σ b C E)
include h

theorem frame (R) (hr : R ∈ K) : Frame H J Q R θ K :=
  ⟨h.data, h.system, h.model, h.conditions, h.order, hr⟩

theorem move (hp : p ∈ Q.P) (hpK : p ∈ K) (hd : Frame.Test Q K D)
    (hL : L ∈ finSubsetsIn V (ZFSet.prod T ZFSet.omega)) :
    ∃ q ∈ Q.P, q ∈ K ∧ Q.Le q p ∧ Respects V T L (apply A.π p) (apply A.π q) ∧
      ∀ g, Frame.Trace Q K g → q ∈ g → (window A p).Decided D g := by
  by_cases ha : (window A p).Available (· ∈ D)
  · obtain ⟨q, hq, hqK, hl, hr⟩ := A.move_of_missed h.model h.conditions h.sample h.infinite
      h.candidates h.limit hL hp hpK hd.mem hd.sub
      ((available_iff A hp (h.model.trans hd.mem) hd.sub).mp ha)
    exact ⟨q, hd.sub hq, hqK, hl, hr, fun _ _ hg ↦ ⟨fun _ ↦ ⟨q, hg, hq⟩, fun _ ↦ ha⟩⟩
  obtain ⟨q, hq, hqK, hl, he, hn⟩ := prevent A h.model h.conditions hp hpK hd.mem hd.sub ha
  refine ⟨q, hq, hqK, hl, fun _ _ _ _ _ _ _ hx hx' ↦ (hx' (he ▸ hx)).elim,
    fun g hg hqg ↦ ⟨fun h ↦ (ha h).elim, ?_⟩⟩
  rintro ⟨r, hr, hrD⟩
  obtain ⟨s, -, hsq, hsr⟩ := hg.dir q hqg r hr
  exact (hn s (hd.down r hrD s hsr) hsq).elim

private theorem dense (hp : p ∈ Q.P) (hpK : p ∈ K) (hd : D ∈ K)
    (hL : L ∈ finSubsetsIn V (ZFSet.prod T ZFSet.omega)) :
    ∃ q ∈ Q.P, q ∈ K ∧ Q.Le q p ∧ Respects V T L (apply A.π p) (apply A.π q) ∧
      (D ⊆ Q.P → Q.IsDense D → q ∈ D) := by
  by_cases hx : D ⊆ Q.P ∧ Q.IsDense D
  · obtain ⟨q, hq, hqK, hl, hr⟩ := A.move h.model h.conditions h.sample h.infinite
      h.candidates h.limit hL hp hpK hd hx.1 hx.2
    exact ⟨q, hx.1 hq, hqK, hl, hr, fun _ _ ↦ hq⟩
  exact ⟨p, hp, hpK, .refl hp, fun _ _ _ _ _ _ _ h h' ↦ (h' h).elim,
    fun hs hd ↦ (hx ⟨hs, hd⟩).elim⟩

theorem task_deciding (hz : z ∈ ZFSet.prod K (ZFSet.prod N N))
    (hx : x ∈ Diagram.states Q C E T) (hd : Frame.Test Q K D) :
    ∃ y ∈ Diagram.states Q C E T, A.Task K C E N T z x y ∧
      ∀ g, Frame.Trace Q K g → apply E (fst y) ∈ g →
        (window A (apply E (fst x))).Decided D g := by
  obtain ⟨U, hU, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨t, ht, f, hf, rfl⟩ := ZFSet.mem_prod.mp hw
  obtain ⟨p, hp, L, hL, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨hp, hp'⟩ := ZFSet.mem_sep.mp hp
  obtain ⟨L', hL', hLL', hr⟩ := exists_record h.candidates hL t f p
  obtain ⟨q, hq, hqK, hl, hrq, hq'⟩ := h.move hp' (h.names.sub _ hp) hd hL'
  obtain ⟨r, hrP, hrK, hrq', hrr, hr'⟩ := h.dense hq hqK hU hL'
  obtain ⟨a, ha, rfl⟩ := h.names.onto r hrK
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨ha, hrP⟩, hL'⟩,
    ⟨U, hU, t, ht, f, hf, rfl, p, hp, L, hL, a, ha, L', hL', rfl, rfl, hLL', hr,
      hrq'.trans hl, hr', fun u hu i hi hx ↦ (hrq u hu i hi hx).trans (hrr u hu i hi hx)⟩, ?_⟩
  simp only [fst_pair]
  exact fun g hg hr ↦ hq' g hg (hg.up _ hr _ hqK hrq')

end AtPoint

end TopologyByExample.Forcing.SplittingLimit
