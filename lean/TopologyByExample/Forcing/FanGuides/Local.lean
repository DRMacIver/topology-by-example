/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Iteration
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperTreeAxiom.Names
import all TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# The local guide problem at the trivial projection

A name and its interpretation give two tables related by the projection to the one-point
forcing. This lets us use the same refinement argument for a single forcing as in the limit step.
Conversely, a generic filter satisfying the table requirements meets the one-step requirements
on names. For the latter we must find conditions inside the submodel deciding the values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit PartitionTight
open RandomGuess (Table Has Proj)
open PartitionPromise (Widths Guide NameOver Interprets KeepsAt)

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {A B D K N W j p θ Ψ : ZFSet.{u}} {b v : ℕ → ZFSet.{u}}

/-- A projection onto the one-point forcing in the submodel. -/
theorem exists_zero_projection (hm : Model M.carrier θ N) (hQ : Has N Q)
    (hpow : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ) :
    ∃ P : ForcingPoset M.carrier, (∀ r ∈ P.P, r = ∅) ∧ Has N P ∧
      powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ ∧ Proj P Q ∅ ∧
      IsProperIn M.carrier P := by
  obtain ⟨P, hP, hL, -, hpr⟩ := exists_trivial_poset M
  have h0 : (∅ : ZFSet.{u}) ∈ N := nat_in hm hQ.carrier 0
  have single {x} (hx : x ∈ N) : ({x} : ZFSet.{u}) ∈ N := by
    simpa using elemSubmodel_upair_mem hm.mem hm.regular hm.omega hm.elem.2.2 hx hx
  have hpN : P.P ∈ N := hP.symm ▸ single h0
  have hlN : P.le ∈ N := hL.symm ▸
    single (elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 h0 h0)
  have hi : HasInjectionIn M.carrier P.P Q.P := hP.symm ▸
    hasInjectionIn_singleton (hm.trans h0) Q.P_mem Q.one_mem_P
  have ht (r) (hr : r ∈ P.P) : r = ∅ := ZFSet.mem_singleton.mp (hP ▸ hr)
  have hz : (∅ : ZFSet.{u}) ∈ P.P := ht _ P.one_mem_P ▸ P.one_mem_P
  refine ⟨P, ht, ⟨hpN, hlN⟩, hm.hered (ProperIteration.powerset_mem hm Q.P_mem hpow hpN hi),
    ⟨fun _ ↦ ?_, fun _ ↦ ?_, fun hr hs ↦ ?_, fun hs ↦ ?_⟩, hpr⟩
  · rw [restrict_empty_right]
    exact hz
  · rw [restrict_empty_right, restrict_empty_right]
    exact P.le_refl _ hz
  · exact ⟨_, Q.le_refl _ hr, (restrict_empty_right _).trans (ht _ hs.mem_left).symm,
      fun _ hu _ ↦ hu⟩
  · rw [ht _ hs, restrict_empty_right]
    exact P.le_refl _ hz

/-- A name of fixed width is a table in the iteration sense. -/
theorem tab_of_name (hW : Widths M.carrier A B K W) (h : NameOver Q A W j D) :
    Tab A B W Q j D := by
  refine ⟨fun z hz ↦ ?_, fun hle hX ↦ ?_, h.unique,
    fun hX ↦ (mem_slice hW).mpr (h.width hX), fun r hr t ht ↦ ?_⟩
  · obtain ⟨r, hr, t, -, X, rfl⟩ := h.sub z hz
    exact ZFSet.pair_mem_prod.mpr ⟨hr, (ZFSet.mem_sep.mp ((mem_slice hW).mpr (h.width hz))).1⟩
  · obtain ⟨_, -, _, -, _, he⟩ := h.sub _ hX
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
    exact h.down hX hle.mem_left hle
  · obtain ⟨r', -, hle, X, hX⟩ := h.dense r hr t ht
    exact ⟨r', X, hle, hX⟩

/-- A ground interpretation is a reading over the one-point forcing. -/
theorem reads_zero (h0 : ∀ r ∈ P.P, r = ∅) (hD : Tab A B W Q j D)
    (hΨ : Interprets Q A D p Ψ) (hc : ∀ n X, ZFSet.pair (b n) X ∈ Ψ → X ⊆ v n) :
    Tab A B W P j (ZFSet.prod P.P Ψ) ∧
      Reads A B P Q ∅ (ZFSet.prod P.P Ψ) D (restrict p ∅) p ∧
      Free P b v (ZFSet.prod P.P Ψ) ∅ := by
  have hval {t X} (ht : t ∈ finSeqs A) (hX : ZFSet.pair t X ∈ Ψ) :
      ∃ r, ZFSet.pair r (ZFSet.pair t X) ∈ D := by
    obtain ⟨r, -, h⟩ := hΨ.decides t ht
    obtain ⟨X', h1, h2⟩ := h t ht (fun _ h ↦ h)
    exact ⟨r, hΨ.func h1 hX ▸ h2⟩
  refine ⟨⟨fun z hz ↦ ?_, fun hle h ↦ ZFSet.pair_mem_prod.mpr
    ⟨hle.mem_left, (ZFSet.pair_mem_prod.mp h).2⟩, fun h h' ↦ hΨ.func
      (ZFSet.pair_mem_prod.mp h).2 (ZFSet.pair_mem_prod.mp h').2, ?_, fun r hr t ht ↦ ?_⟩,
    fun u hu s hs _ ↦ ?_, fun w _ n X h ↦ hc n X (ZFSet.pair_mem_prod.mp h).2⟩
  · obtain ⟨r, hr, z, hzΨ, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨t, ht, X, rfl⟩ := hΨ.sub z hzΨ
    obtain ⟨_, h⟩ := hval ht hzΨ
    exact ZFSet.pair_mem_prod.mpr ⟨hr, (ZFSet.pair_mem_prod.mp (hD.sub h)).2⟩
  · intro r t X h
    have hx := (ZFSet.pair_mem_prod.mp h).2
    obtain ⟨t', ht, _, he⟩ := hΨ.sub _ hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨_, h⟩ := hval ht hx
    exact hD.small h
  · obtain ⟨_, -, h⟩ := hΨ.decides t ht
    obtain ⟨X, hX, -⟩ := h t ht fun _ h ↦ h
    exact ⟨r, X, P.le_refl _ hr, ZFSet.pair_mem_prod.mpr ⟨hr, hX⟩⟩
  obtain ⟨r, hr, h⟩ := hΨ.decides u hu
  have he : restrict r ∅ = s := (restrict_empty_right _).trans (h0 _ hs).symm
  refine ⟨r, hr.mem_left, hr, he.symm ▸ P.le_refl _ hs, fun t ht htu ↦ ?_⟩
  obtain ⟨X, hX, hX'⟩ := h t ht htu
  exact ⟨X, (hD.mem hX').2.2, ZFSet.pair_mem_prod.mpr ⟨he.symm ▸ hs, hX⟩, hX'⟩

/-- From table coverage to name coverage with witnesses in the submodel. -/
theorem Works.keepsAt (hw : Works Q A B W N b v G) (hm : Model M.carrier θ N)
    (hQ : Has N Q) (hIn : InN N A B K W) (hW : Widths M.carrier A B K W)
    (g : Guide M.carrier N A W b v) (hDN : D ∈ N) (hD : Tab A B W Q j D)
    (hfree : ∀ n, ∀ w ∈ G, ∀ X, ZFSet.pair w (ZFSet.pair (b n) X) ∈ D → X ⊆ v n) :
    KeepsAt Q A W N b v D G := by
  have decides {Z i} (hZ : Z ∈ N) (hZt : Tab A B W Q i Z) (n : ℕ)
      (hcov : ∀ w ∈ G, ∀ X, ZFSet.pair w (ZFSet.pair (b n) X) ∈ Z → X ⊆ v n) :
      ∃ r ∈ G, r ∈ N ∧ ∃ X, X ⊆ v n ∧ ZFSet.pair r (ZFSet.pair (b n) X) ∈ Z := by
    have hb := g.inN n
    have hB := hIn.values
    have hne : ∃ a, a ∈ N := ⟨_, hb⟩
    obtain ⟨r, hrN, hrG, s, hs, hle⟩ := hw.meets_dense hm hQ hIn.seqs
      (X := ZFSet.sep (fun s ↦ ∃ X ∈ B, ZFSet.pair s (ZFSet.pair (b n) X) ∈ Z) Q.P)
      (sep_mem_model hm hQ.carrier (by bdef hne)) fun r hr ↦ by
        obtain ⟨s, X, hle, hx⟩ := hZt.dense r hr _ (g.seq n)
        exact ⟨s, ZFSet.mem_sep.mpr ⟨hle.mem_left, _, (hZt.mem hx).2.2, hx⟩, hle⟩
    obtain ⟨X, -, hx⟩ := (ZFSet.mem_sep.mp hs).2
    exact ⟨r, hrG, hrN, X, hcov r hrG X (hZt.down hle hx), hZt.down hle hx⟩
  refine ⟨fun X hx _ ↦ hw.meets X hx, fun Z hZ i hi h ↦ ?_, fun n ↦ decides hDN hD n (hfree n)⟩
  have ht := tab_of_name hW h
  obtain ⟨m, hc⟩ := hw.covers Z hZ i hi ht
  exact ⟨m, fun n hn ↦ decides hZ ht n (hc n hn)⟩

end TopologyByExample.Forcing.FanIteration
