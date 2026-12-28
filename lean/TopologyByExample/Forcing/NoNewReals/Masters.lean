/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LadderRows.HeightModel
public import TopologyByExample.Forcing.NoNewReals.Induct
public import TopologyByExample.Forcing.NoNewReals.Decide
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# Master conditions by decisions with countable bounds

A countable elementary submodel sees its own countable ordinals as bounds on the witnesses
to dense requirements. It suffices to prove closure under directed families where all such
decisions can be made cofinally, at heights in a stationary set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel PPointLimit CaptureIteration

variable {M : CTM.{u}} {θ K p κ o T : ZFSet.{u}}

/-- A descending sequence meeting every dense set of a submodel arbitrarily late. -/
theorem exists_directed_meeting {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
    (hK : Model V θ K) (hP : P.P ∈ K) (hL : P.le ∈ K) (hpK : p ∈ K) (hp : p ∈ P.P) :
    ∃ U ∈ V, U ⊆ P.P ∩ K ∧ p ∈ U ∧ (∀ a ∈ U, ∀ b ∈ U, ∃ c ∈ U, P.Le c a ∧ P.Le c b) ∧
      ∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∀ a ∈ U, ∃ b ∈ U, b ∈ D ∧ P.Le b a := by
  let R (D x y : ZFSet.{u}) := P.Le y x ∧
    (D ⊆ P.P → (∀ a ∈ P.P, ∃ b ∈ D, P.Le b a) → y ∈ D)
  have hPV := P.P_mem
  have hR : Definable3 V R := by unfold R; zfdef [definable_le P]
  have hs D (hD : D ∈ K) x (hx : x ∈ P.P ∩ K) : ∃ y ∈ P.P ∩ K, R D x y := by
    obtain ⟨hxP, hxK⟩ := ZFSet.mem_inter.mp hx
    by_cases h : D ⊆ P.P ∧ P.IsDense D
    · obtain ⟨y, hyD, hy, hyx⟩ := elemSubmodel_dense_witness hK.mem hK.regular hK.elem.2.2
        P hP hL hD h.2 hxP hxK
      exact ⟨y, ZFSet.mem_inter.mpr ⟨hyx.mem_left, hy⟩, hyx, fun _ _ ↦ hyD⟩
    · exact ⟨x, hx, .refl hxP, fun hs hd ↦ (h ⟨hs, hd⟩).elim⟩
  obtain ⟨f, hf, -, r, v, hr, hm, h0, hstep, hv⟩ := TreePoset.exists_run
    (inter_mem hPV hK.elem.1) (ZFSet.mem_inter.mpr ⟨hp, hpK⟩) hK.elem.1 hK.elem.2.1 hpK hR hs
  have hmono {m n : ℕ} (h : m ≤ n) : P.Le (r n) (r m) := by
    induction n, h using Nat.le_induction with
    | base => exact .refl (ZFSet.mem_inter.mp (hm m)).1
    | succ i _ ih => exact (hstep i).1.trans ih
  have hmem n := (hr _).mpr ⟨n, rfl⟩
  refine ⟨_, ran_mem hf, fun a ha ↦ ?_, h0 ▸ hmem 0, fun a ha b hb ↦ ?_,
    fun D hD hds hdd a ha ↦ ?_⟩
  · obtain ⟨n, rfl⟩ := (hr a).mp ha
    exact hm n
  · obtain ⟨m, rfl⟩ := (hr a).mp ha
    obtain ⟨n, rfl⟩ := (hr b).mp hb
    exact ⟨_, hmem (max m n), hmono (le_max_left _ _), hmono (le_max_right _ _)⟩
  · obtain ⟨m, rfl⟩ := (hr a).mp ha
    obtain ⟨n, hn, rfl⟩ := hv D hD m
    exact ⟨_, hmem _, (hstep n).2 hds hdd, hmono (by omega)⟩

/-- A criterion for not adding countable sequences. In each iterand we may densely
decide the requirement for a specified countable ordinal, with some countable ordinal as
witness. For a directed family making these decisions cofinally with bounds below a
submodel's height, the last hypothesis supplies the desired lower bound. -/
theorem hasMasters_of_decisions {S : CSIterSpec M κ} (ho : TopName S o)
    (hT : IsStationaryIn M.carrier T) (R : Requirement.{u})
    (hd : ∀ ξ (hξ : ξ ∈ κ) β, β ∈ aleph1In M.carrier →
      ∀ G (hG : IsGeneric (before S hξ) G), ∀ y ∈ ((csIterStageQ M S hξ).eval hG).P,
        ∃ z, ((csIterStageQ M S hξ).eval hG).Le z y ∧ ∃ γ ∈ aleph1In M.carrier,
          R.test (M.extend _ hG).carrier z β γ ZFSet.omega)
    (lower : ∀ θ K, Model M.carrier θ K → Model.height M.carrier K ∈ T →
      ∀ U ∈ M.carrier, U ⊆ (full S).P ∩ K →
        (∀ a ∈ U, ∀ b ∈ U, ∃ c ∈ U, (full S).Le c a ∧ (full S).Le c b) →
        (∀ ξ ∈ K, ∀ hξ : ξ ∈ κ, ∀ β ∈ Model.height M.carrier K, ∀ p ∈ U,
          ∃ q ∈ U, (full S).Le q p ∧ ∃ γ ∈ Model.height M.carrier K, DecidesAt S R hξ q β γ) →
        ∃ q, ∀ p ∈ U, (full S).Le q p) :
    HasMasters (full S) := by
  intro p hp l hl
  obtain ⟨C, hC, he⟩ := exists_decisions_code S R
  let xs := C :: p :: (full S).P :: (full S).le :: l
  have hxs : ∀ x ∈ xs, x ∈ M.carrier := by
    simpa [xs, hC, (spec_of hp).1, (full S).P_mem, (full S).le_mem] using hl
  obtain ⟨a, ha, hf, hea⟩ := exists_isFiniteIn_of_finite (M := M.carrier) (K := {x | x ∈ xs})
    (List.finite_toSet xs) hxs
  obtain ⟨θ, hθ, hr, hθ1, hH⟩ := exists_regular_uncountable_cardinal_with ha
  obtain ⟨K, hK, haK, hKT⟩ := exists_model_height hθ hr hθ1 ha
    (heredCardLtIn_isTransitive hθ hr.1 _ hH) (isCountableIn_of_isFiniteIn ha hf) hT
  have hx : ∀ x ∈ xs, x ∈ K := fun x h ↦ haK ((hea x).mpr h)
  simp only [xs, List.mem_cons, forall_eq_or_imp] at hx
  obtain ⟨hCK, hpK, hP, hL, hlK⟩ := hx
  obtain ⟨U, hU, hs, hpU, hdir, hm⟩ := exists_directed_meeting hK hP hL hpK hp
  obtain ⟨q, hq⟩ := lower θ K hK hKT U hU hs hdir fun ξ hξK hξ β hβ p hp ↦ by
    obtain ⟨hβK, hβ1⟩ := ZFSet.mem_inter.mp hβ
    obtain ⟨Y, hY, hy⟩ := he θ K hK hCK ξ hξK hξ β hβK hβ1
    have hds : dom Y ⊆ (full S).P := fun x hx ↦ by
      obtain ⟨_, ht⟩ := mem_dom.mp hx
      exact ((hy _ _).mp ht).1
    have hdd : (full S).IsDense (dom Y) := fun x hx ↦ by
      obtain ⟨y, hyx, γ, hγ, h⟩ := exists_decidesAt ho R hξ hβ1 (hd ξ hξ β hβ1) hx
      exact ⟨_, mem_dom.mpr ⟨_, (hy _ _).mpr ⟨hyx.mem_left, hγ, h⟩⟩, hyx⟩
    obtain ⟨r, hr, hry, hrp⟩ := hm _ (TreePoset.model_dom_mem hK hY) hds hdd p hp
    obtain ⟨γ, hγ⟩ := mem_dom.mp hry
    have hrK := (ZFSet.mem_inter.mp (hs hr)).2
    obtain ⟨δ, hδK, hδ, ht⟩ := hK.witness (hK.aleph1 hrK)
      (P := fun δ ↦ ZFSet.pair r δ ∈ Y) (PureDelta0.pair_mem 1 0 2) [r, Y]
      (by simp [hrK, hY]) (fun _ _ ↦ Iff.rfl) ⟨γ, ((hy _ _).mp hγ).2.1, hγ⟩
    exact ⟨_, hr, hrp, δ, ZFSet.mem_inter.mpr ⟨hδK, hδ⟩, ((hy _ _).mp ht).2.2⟩
  refine ⟨θ, K, hK, hlK, q, hq _ hpU, fun D hD hds hdd ↦ ?_⟩
  obtain ⟨r, hr, hrD, -⟩ := hm D hD hds hdd p hpU
  exact ⟨r, hrD, hq r hr⟩

end TopologyByExample.Forcing.NoNewReals
