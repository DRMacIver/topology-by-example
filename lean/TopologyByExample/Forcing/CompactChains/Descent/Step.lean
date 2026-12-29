/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Descent.Presentation
public import TopologyByExample.Forcing.CompactChains.Answers.Ground

/-!
# Descending while responding to tables

At one step a proposed table is offered a request on an earlier
promise, restricted to the points added so far. Accept any answer
whose ordinal set and index still give usable cells. Then meet
the proposed dense set in a cell respecting this and all earlier
commitments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open FarRelationRows FarRelationRows.Joint TransitiveModel TreePoset PPointLimit
open PointProduct.Single (Represents)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {θ K X E N J p A t : ZFSet.{u}}

/-- A request is either for separation or for keeping a promise.
In the second case it includes all newly added points. -/
def Request (V : Set ZFSet.{u}) [TransitiveModel V] (k s s' f g : ZFSet.{u}) : Prop :=
  (f = ∅ → g = ∅) ∧ (g = ∅ → f = ∅) ∧
    ∀ α ∈ aleph1In V, ∀ W ∈ realsIn V, ZFSet.pair α W ∈ g →
      ZFSet.pair α W ∈ f ∧ ∀ η ∈ s', η ∉ s → In k η W

namespace Presentation

variable (U : Presentation Q)

/-- Support of the condition named by `p`. -/
abbrev support (v : ZFSet.{u} → ZFSet.{u}) (p : ZFSet.{u}) := sup (apply U.π (v p))

/-- The ordinal set can be used in the next step. -/
def available (K A : ZFSet.{u}) : Prop :=
  A ⊆ Model.height V K ∧ Usable V U.R U.k U.I K A

/-- A name for a condition, a usable set and an index. -/
def states (K X E N : ZFSet.{u}) :=
  ZFSet.prod (ZFSet.sep (fun p ↦ apply E p ∈ Q.P) X)
    (ZFSet.prod (ZFSet.sep (U.available K) N) (labels V K))

theorem states_mem (h : Represents V K X E) (hK : K ∈ V) (hN : N ∈ V) :
    U.states K X E N ∈ V := by
  have hE := h.eval
  have hp := Q.P_mem
  have hδ := inter_mem hK (aleph1In_mem (M := V))
  refine prod_mem (sep_mem_of_definable (by zfdef) h.names)
    (prod_mem (sep_mem_of_definable ?_ hN) (labels_mem hK))
  unfold available
  have hu := definable_usable U.S hK
  zfdef [hu]

/-- The proposed table offers an answer which can be followed. -/
def Response (K X : ZFSet.{u}) (v : ZFSet.{u} → ZFSet.{u}) (T i a p A B t : ZFSet.{u}) : Prop :=
  B ⊆ A ∧ Usable V U.R U.k U.I K B ∧ ∃ b ∈ X, ∃ c ∈ X,
    v c = t ∧ entry b A c B ∈ T ∧ Request V U.k (U.support v i) (U.support v p) (v a) (v b)

/-- Process one request, then strengthen the condition. -/
def Action (K X E N D T i a p A t q B u : ZFSet.{u}) : Prop :=
  B ⊆ A ∧ IndexLe t u ∧
    ((∃ B ∈ N, ∃ s ∈ labels V K, U.Response K X (apply E) T i a p A B s) →
      ∃ s ∈ labels V K, U.Response K X (apply E) T i a p A B s ∧ IndexLe s u) ∧
    Q.Le (apply E q) (apply E p) ∧ (D ⊆ Q.P → Q.IsDense D → apply E q ∈ D) ∧
    ∀ y ∈ U.support (apply E) q, y ∉ U.support (apply E) p → Cell V U.R U.k U.I K B u y

/-- A prospective dense set, a table and two names. -/
abbrev agenda (K J X : ZFSet.{u}) := ZFSet.prod K (ZFSet.prod J (ZFSet.prod X X))

/-- The task associated with an entry on the agenda. -/
def Task (K X E N J z x y : ZFSet.{u}) : Prop :=
  ∃ D ∈ K, ∃ T ∈ J, ∃ i ∈ X, ∃ a ∈ X, z = ZFSet.pair D (ZFSet.pair T (ZFSet.pair i a)) ∧
    ∃ p ∈ X, ∃ A ∈ N, ∃ t ∈ labels V K, ∃ q ∈ X, ∃ B ∈ N, ∃ u ∈ labels V K,
      x = ZFSet.pair p (ZFSet.pair A t) ∧ y = ZFSet.pair q (ZFSet.pair B u) ∧
        U.Action K X E N D T i a p A t q B u

theorem next (hK : Model V θ K) (hP : Q.P ∈ K) (h : Represents V K X E)
    {z x} (hz : z ∈ agenda K J X) (hx : x ∈ U.states K X E N) :
    ∃ y ∈ U.states K X E N, U.Task K X E N J z x y := by
  obtain ⟨D, hD, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨T, hT, w₂, hw₂, rfl⟩ := ZFSet.mem_prod.mp hw
  obtain ⟨i, hi, a, ha, rfl⟩ := ZFSet.mem_prod.mp hw₂
  obtain ⟨p, hp, w₃, hw₃, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨A, hA, t, ht, rfl⟩ := ZFSet.mem_prod.mp hw₃
  obtain ⟨hp, hpQ⟩ := ZFSet.mem_sep.mp hp
  obtain ⟨hAN, hAs, hA⟩ := ZFSet.mem_sep.mp hA
  obtain ⟨B, hBN, hs, hB, u, hu, ht', hres⟩ :
      ∃ B ∈ N, B ⊆ A ∧ Usable V U.R U.k U.I K B ∧ ∃ u ∈ labels V K, IndexLe t u ∧
        ((∃ B ∈ N, ∃ s ∈ labels V K, U.Response K X (apply E) T i a p A B s) →
          ∃ s ∈ labels V K, U.Response K X (apply E) T i a p A B s ∧ IndexLe s u) := by
    by_cases hR : ∃ B ∈ N, ∃ s ∈ labels V K, U.Response K X (apply E) T i a p A B s
    · obtain ⟨B, hb, s, hs, hr⟩ := hR
      obtain ⟨u, hu, ht', hs'⟩ := (U.params hK hP).above ht hs
      exact ⟨B, hb, hr.1, hr.2.1, u, hu, ht', fun _ ↦ ⟨s, hs, hr, hs'⟩⟩
    · exact ⟨A, hAN, fun _ h ↦ h, hA, t, ht, ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ h ↦ h⟩,
        fun h ↦ (hR h).elim⟩
  obtain ⟨D', hD'K, hD'P, hd', he⟩ :
      ∃ D' ∈ K, D' ⊆ Q.P ∧ Q.IsDense D' ∧ (D ⊆ Q.P → Q.IsDense D → D' = D) := by
    by_cases hd : D ⊆ Q.P ∧ Q.IsDense D
    · exact ⟨D, hD, hd.1, hd.2, fun _ _ ↦ rfl⟩
    · exact ⟨Q.P, hP, fun _ h ↦ h, fun p hp ↦ ⟨p, hp, .refl hp⟩,
        fun h₁ h₂ ↦ (hd ⟨h₁, h₂⟩).elim⟩
  obtain ⟨r, hr, hrK, hl, hc⟩ := U.move hK hP hpQ (h.sub p hp) hD'K hD'P hd' hB hu
  obtain ⟨q, hq, rfl⟩ := h.onto _ hrK
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hq, hD'P hr⟩, ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.mem_sep.mpr ⟨hBN, fun _ h ↦ hAs (hs h), hB⟩, hu⟩⟩,
    D, hD, T, hT, i, hi, a, ha, rfl, p, hp, A, hAN, t, ht, q, hq, B, hBN, u, hu,
    rfl, rfl, hs, ht', hres, hl, fun h₁ h₂ ↦ he h₁ h₂ ▸ hr, hc⟩

end Presentation

end TopologyByExample.Forcing.CompactPoints.Cells
