/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Search.Schedule

/-!
# Local targets for a search

For the preliminary test there are only countably many targets. A point target involves
a single neighbourhood, a centre and one closed countable exclusion. A plate target can
require a single entry to work in finitely many neighbourhoods at once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel FarRelationRows

/-- One point target. -/
def PointHit (V : Set ZFSet.{u}) [TransitiveModel V] (H a b t U Q D : ZFSet.{u}) : Prop :=
  Derived V a D t → ∃ d ∈ D, d ≠ t ∧ d ∉ Q ∧ Covers H a b d U

/-- One plate target. -/
def PlateHit (V : Set ZFSet.{u}) [TransitiveModel V] (H a b t C A : ZFSet.{u}) : Prop :=
  Adh V a (combined H a A) t → ∃ j ∈ A, ∀ U ∈ C, Within H a b (lift H a j) t U

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Search V}
  {T H J a b Z W Q : ZFSet.{u}}

theorem closed_empty (ha : a ∈ V) : Closed V a ∅ := by
  refine ⟨ZFSet.empty_subset _, fun x _ h ↦ ?_⟩
  have he := mem_finSubsetsIn_of_finite (F := ∅) ha (by simp) (ZFSet.empty_subset _)
  obtain ⟨y, hy, _⟩ := h _ (hood_mem ha he) hits_self
  exact (ZFSet.notMem_empty _ hy).elim

theorem Exclusions.closed (h : Exclusions V H a Z W) (ha : a ∈ V) (hq : Q ∈ insert ∅ W) :
    Q ∈ V ∧ Closed V a Q ∧ IsCountableIn V Q := by
  rcases ZFSet.mem_insert_iff.mp hq with rfl | hq
  · exact ⟨empty_mem V, closed_empty ha, isCountableIn_of_finite (empty_mem V) (by simp)⟩
  exact ⟨trans h.2.2.2.1 hq, h.2.2.2.2.2 _ hq⟩

namespace Search

/-- Every point task can be secured in one transition. -/
def Points (D : Search V) (H a : ZFSet.{u}) : Prop :=
  ∀ i ∈ a, ∀ t ∈ apply H a, ∀ b ∈ aleph1In V, a ⊆ b →
    ∀ U ∈ basic V b, Touches H a b t U → ∀ Q ∈ V, Closed V a Q → IsCountableIn V Q →
      ∀ n ∈ ZFSet.omega, ∀ x ∈ D.states, ∃ y ∈ D.states, D.next n x y ∧
        D.Secures a y (fun R ↦ PointHit V H a b t U Q (points H a R i))

/-- Every plate task can be secured in one transition. -/
def Plates (D : Search V) (H J a : ZFSet.{u}) : Prop :=
  ∀ i ∈ a, ∀ t ∈ apply H a, ∀ b ∈ aleph1In V, a ⊆ b →
    ∀ C ∈ finSubsetsIn V (basic V b), (∀ U ∈ C, Touches H a b t U) →
      ∀ n ∈ ZFSet.omega, ∀ x ∈ D.states, ∃ y ∈ D.states, D.next n x y ∧
        D.Secures a y (fun R ↦ PlateHit V H a b t C (plates J a R i))

/-- Local targets suffice for a run meeting all the tests. -/
theorem answer (hi : Instructions V T H J) (hH : H ∈ V) (hJ : J ∈ V)
    (ha : a ∈ aleph1In V) (ho : ZFSet.omega ⊆ a)
    (ht : D.Total) (hp : D.Points H a) (hq : D.Plates H J a) :
    ∃ f, D.Run f ∧ Answer V H J a (D.table a f) := by
  refine D.select hi ha ho ?_
  intro b hb hab Z W hzw
  have hav := trans aleph1In_mem ha
  have hbv := trans aleph1In_mem hb
  have hu := basic_mem hbv
  have huc := basic_countable hbv (isCountableIn_of_mem_aleph1In hb)
  have hz := prod_mem hav hzw.1
  have hzc := isCountableIn_prod hav hzw.1 (isCountableIn_of_mem_aleph1In ha) hzw.2.2.1
  have hw := insert_mem (empty_mem V) hzw.2.2.2.1
  have hwc := isCountableIn_insert (empty_mem V) hzw.2.2.2.1 hzw.2.2.2.2.1
  let A := ZFSet.prod (ZFSet.prod a Z) (ZFSet.prod (basic V b) (insert ∅ W))
  let B := ZFSet.prod (ZFSet.prod a Z) (finSubsetsIn V (basic V b))
  let P q R := Touches H a b (snd (fst q)) (fst (snd q)) →
    PointHit V H a b (snd (fst q)) (fst (snd q)) (snd (snd q)) (points H a R (fst (fst q)))
  let L q R := (∀ U ∈ snd q, Touches H a b (snd (fst q)) U) →
    PlateHit V H a b (snd (fst q)) (snd q) (plates J a R (fst (fst q)))
  have hP : Definable2 V P := by unfold P PointHit; zfdef
  have hL : Definable2 V L := by unfold L PlateHit; zfdef
  have h₁ : D.CanMeet a A P := by
    intro q h n hn x hx
    obtain ⟨z, hz, w, hw, rfl⟩ := ZFSet.mem_prod.mp h
    obtain ⟨i, hi, t, ht', rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨U, hU, Q, hQ, rfl⟩ := ZFSet.mem_prod.mp hw
    simp only [P, fst_pair, snd_pair]
    by_cases hu : Touches H a b t U
    · obtain ⟨hQv, hQc, hQn⟩ := hzw.closed hav hQ
      obtain ⟨y, hy, hy', hs⟩ := hp i hi t (hzw.2.1 ht') b hb hab U hU hu Q hQv hQc hQn n hn x hx
      exact ⟨y, hy, hy', fun f hf k hk he _ ↦ hs f hf k hk he⟩
    obtain ⟨y, hy, hy'⟩ := ht n hn x hx
    exact ⟨y, hy, hy', fun _ _ _ _ _ h ↦ (hu h).elim⟩
  have h₂ : D.CanMeet a B L := by
    intro q h n hn x hx
    obtain ⟨z, hz, C, hC, rfl⟩ := ZFSet.mem_prod.mp h
    obtain ⟨i, hi, t, ht', rfl⟩ := ZFSet.mem_prod.mp hz
    simp only [L, fst_pair, snd_pair]
    by_cases hu : ∀ U ∈ C, Touches H a b t U
    · obtain ⟨y, hy, hy', hs⟩ := hq i hi t (hzw.2.1 ht') b hb hab C hC hu n hn x hx
      exact ⟨y, hy, hy', fun f hf k hk he _ ↦ hs f hf k hk he⟩
    obtain ⟨y, hy, hy'⟩ := ht n hn x hx
    exact ⟨y, hy, hy', fun _ _ _ _ _ h ↦ (hu h).elim⟩
  obtain ⟨f, hf, h₃, h₄⟩ := h₁.both h₂ ht hav (prod_mem hz (prod_mem hu hw))
    (isCountableIn_prod hz (prod_mem hu hw) hzc (isCountableIn_prod hu hw huc hwc))
    (prod_mem hz (finSubsetsIn_mem hu))
    (isCountableIn_prod hz (finSubsetsIn_mem hu) hzc (isCountableIn_finSubsetsIn hu huc)) hP hL
  refine ⟨f, hf, fun i hi ↦ ⟨?_, ?_⟩⟩
  · intro t ht hd U hU hh Q hQ
    have h := h₃ _ (ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩, ZFSet.pair_mem_prod.mpr ⟨hU, hQ⟩⟩)
    simp only [P, fst_pair, snd_pair] at h
    exact h hh hd
  · intro t ht hd C hC hh
    have h := h₄ _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, ht⟩, hC⟩)
    simp only [L, fst_pair, snd_pair] at h
    exact h hh hd

end Search
end TopologyByExample.Forcing.SplittingLimit
