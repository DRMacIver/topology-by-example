/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Iterand
public import TopologyByExample.Forcing.TrivialMiller.Systems
import TopologyByExample.Forcing.MeasuredTrees.PointMaster
import TopologyByExample.Forcing.MeasuredTrees.Start
import TopologyByExample.Forcing.TrivialMiller.RandomStep

/-!
# Measured trees preserve systems of random tests

Below the interpreting conditions choose a reader with a large section at
the random point. The master condition refines that reader, preserving the
decisions made by the interpretation and excluding bad values thereafter.
The same master condition handles all remaining rows and forces a hit
above each threshold for every table of relations in the submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.PPointLimit Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open Forcing.ProperIteration Forcing.TrivialMiller

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W M : CTM.{u}}
  {d z ι r O J : ZFSet.{u}} {S : Set Str} {y : ℕ → Bool} {U : ZFSet.{u} → Set ℕ}

/-- The one-step property for an arbitrary choice of the set of strings to catch. -/
theorem oneStep_measured (hw : M.carrier ⊆ W.carrier)
    (hI : (tests V y S d).IsIn W.carrier) (hy : Ar (reals W.carrier) fun i ↦ y i = true)
    (hJ : (tests V y S d).Merges O J)
    (hz : ∀ {θ N : ZFSet.{u}}, Model W.carrier θ N → z ∈ N → O ∈ N ∧ J ∈ N ∧ primSet ∈ N) :
    OneStep W (tests V y S d) (measured hw) z := by
  intro θ N W₀ D r g c n hθ hθr hθ1 hpow hNe hP hl hzN hTN hRN hG hDN _ hD₀ hW₀ hrN _ hint hfree
  have hD := hD₀.widen hW₀
  have hm : Model W.carrier θ N := ⟨hθ, hθr, hθ1, hNe⟩
  obtain ⟨hO, hJN, hprim⟩ := hz hm hzN
  have h : ArithModel W.carrier θ N := ⟨hm, hprim⟩
  have hQ : RandomGuess.Has N (measured hw) := ⟨hP, hl⟩
  have hne := h.nonempty
  have ho := h.omega
  have ha := hTN.A
  have hg := grid_in hm hQ
  have he := h.nat 0
  have hj := hm.prod_mem ho ha
  have hrow : TrivialMiller.row (measured hw).P (tests V y S d).A D (zfNat 0) ∈ N :=
    sep_mem_model hm (hm.prod_mem hP hj) (by bdef hne)
  have hy' (S : Set Str) (hs : Ar (reals N) fun s ↦ s ∈ S) (hw : weight S ≠ ⊤) :=
    passes_of_good h hTN hG hs hw
  let K := Rows.multiple h hDN hD
  obtain ⟨i, p, hp, hp', hr, hu, hk⟩ := K.start h hP hl hrN hint.func hy' c
  obtain ⟨q, hqp, hgen, hclear, hhits, hrows⟩ := K.master h hQ hI hy hTN hG
    ⟨_, hrow, table_row hD 0⟩ hp'.mem_left hp hr hu hk
  have hgood : GoodAt (tests V y S d) {(tests V y S d).W} (measured hw) N q := by
    refine goodAt_of_rows hm hQ hTN hRN hO hJN hJ ?_ hhits
    intro ρ hρ A ha ht w hw
    obtain rfl := ZFSet.mem_singleton.mp hρ
    obtain ⟨k, hk⟩ := hrows _ ha ht
    exact ⟨w, (measured _).le_refl _ hw.mem_left, k, fun m hm u hu ↦ hk m hm u (hu.trans hw)⟩
  have hq := hqp.trans hp'
  refine ⟨q, hq.trans (hint.below i), hgen, fun G hGg hqG ↦ ⟨goodR_of_goodAt hm hpow hQ hTN
    hI hRN hG.trace hgen hgood hGg hqG, fun e he m hmn u hu a ha hab ↦ ?_⟩⟩
  obtain ⟨w, -, hwu, hwq⟩ := hGg.directed hu hqG
  have hwa := hD.down hwu ha
  rcases Nat.lt_or_ge m i with hmi | hmi
  · have h1 := hD.down (hwq.trans hq) (hint.decides i e he m hmi)
    exact hfree e he m hmn (hD.unique hwa h1 ▸ hab)
  exact hclear e he m hmi w hwq a ⟨_, (hD.mem hwa).2.1, rfl, hwa⟩ hab

private theorem oneStep_at {δ p₀ : ZFSet.{u}} (h : IsGround M.carrier ι r U)
    (hδ : δ ∈ aleph1In M.carrier)
    (hi : (tests M.carrier (ptY (U δ)) S δ).IsIn M.carrier)
    (hj : (tests M.carrier (ptY (U δ)) S δ).Merges O J)
    (hw : M.carrier ⊆ W.carrier) (hz : Suits M.carrier U O J p₀ W.carrier z) :
    OneStep W (tests M.carrier (ptY (U δ)) S δ) (measured hw) z := by
  have hy : {i | ptY (U δ) i = true} ∈ reals W.carrier := hw (h.ptY_mem hδ)
  intro θ K D r g c n
  exact oneStep_measured hw (TestSystem.IsIn.mono hi hw) (ar_mem hy) hj fun {θ K} hK hzK ↦
    let ⟨⟨h1, h2, h3, _⟩, _⟩ := hz θ K hK hzK
    ⟨h1, h2, h3⟩

/-- Measured trees preserve the point systems of the ground model. -/
theorem supplies_measured_pointSteps (h : IsGround M.carrier ι r U)
    (hm : ∀ T ∈ pointSystems M.carrier U, T.Merges O J) :
    Supplies (measuredSpec M) (PointSteps M.carrier U O J) := by
  refine supplies_measured.mono ?_
  rintro W _ ⟨hw, rfl⟩ _ T hT z hz
  have hi := isIn_points h hT
  have hj := hm T hT
  obtain ⟨δ, hδ, rfl⟩ := hT
  intro θ K D r g c n
  exact oneStep_at h hδ hi hj hw hz

/-- Measured trees preserve the full systems of the ground model. -/
theorem supplies_measured_systemSteps {p₀ : ZFSet.{u}} (h : IsGround M.carrier ι r U)
    (hm : ∀ T ∈ IsGround.systems M.carrier U, T.Merges O J) :
    Supplies (measuredSpec M) (SystemSteps M.carrier U O J p₀) := by
  refine supplies_measured.mono ?_
  rintro W _ ⟨hw, rfl⟩ _ T hT z hz
  have hi := h.isIn hT
  have hj := hm T hT
  obtain ⟨δ, hδ, rfl⟩ := hT
  intro θ K D r g c n
  exact oneStep_at h hδ hi hj hw hz

end TopologyByExample.MeasuredTrees
