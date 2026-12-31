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

/-- A directed set in a model which meets all its dense sets cofinally. -/
structure DirectedMeeting {V : Set ZFSet.{u}} [TransitiveModel V]
    (P : ForcingPoset V) (K U : ZFSet.{u}) : Prop where
  mem : U ∈ V
  sub : U ⊆ P.P ∩ K
  directed : ∀ a ∈ U, ∀ b ∈ U, ∃ c ∈ U, P.Le c a ∧ P.Le c b
  meets : ∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∀ a ∈ U, ∃ b ∈ U, b ∈ D ∧ P.Le b a

/-- Construct a descending sequence inside any part of the model where the
necessary extensions into dense sets still exist. -/
theorem exists_directed_within {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
    (hK : Model V θ K) {A : ZFSet.{u}} (hA : A ∈ V) (hsA : A ⊆ P.P ∩ K) (hp : p ∈ A)
    (ht : ∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∀ x ∈ A, ∃ y ∈ A, y ∈ D ∧ P.Le y x) :
    ∃ U, DirectedMeeting P K U ∧ p ∈ U ∧ U ⊆ A := by
  let R (D x y : ZFSet.{u}) := P.Le y x ∧
    (D ⊆ P.P → (∀ a ∈ P.P, ∃ b ∈ D, P.Le b a) → y ∈ D)
  have hPV := P.P_mem
  have hR : Definable3 V R := by unfold R; zfdef [definable_le P]
  have hs D (hD : D ∈ K) x (hx : x ∈ A) : ∃ y ∈ A, R D x y := by
    by_cases h : D ⊆ P.P ∧ P.IsDense D
    · obtain ⟨y, hy, hyD, hyx⟩ := ht D hD h.1 h.2 x hx
      exact ⟨y, hy, hyx, fun _ _ ↦ hyD⟩
    · exact ⟨x, hx, .refl (ZFSet.mem_inter.mp (hsA hx)).1, fun hs hd ↦ (h ⟨hs, hd⟩).elim⟩
  obtain ⟨f, hf, -, r, v, hr, hm, h0, hstep, hv⟩ := TreePoset.exists_run
    hA hp hK.elem.1 hK.elem.2.1 (ZFSet.mem_inter.mp (hsA hp)).2 hR hs
  have hmono {m n : ℕ} (h : m ≤ n) : P.Le (r n) (r m) := by
    induction n, h using Nat.le_induction with
    | base => exact .refl (ZFSet.mem_inter.mp (hsA (hm m))).1
    | succ i _ ih => exact (hstep i).1.trans ih
  have hmem n := (hr _).mpr ⟨n, rfl⟩
  have hsub : ran f ⊆ A := fun a ha ↦ by
    obtain ⟨n, rfl⟩ := (hr a).mp ha
    exact hm n
  refine ⟨_, ⟨ran_mem hf, fun _ ha ↦ hsA (hsub ha), fun a ha b hb ↦ ?_,
    fun D hD hds hdd a ha ↦ ?_⟩, h0 ▸ hmem 0, hsub⟩
  · obtain ⟨m, rfl⟩ := (hr a).mp ha
    obtain ⟨n, rfl⟩ := (hr b).mp hb
    exact ⟨_, hmem (max m n), hmono (le_max_left _ _), hmono (le_max_right _ _)⟩
  · obtain ⟨m, rfl⟩ := (hr a).mp ha
    obtain ⟨n, hn, rfl⟩ := hv D hD m
    exact ⟨_, hmem _, (hstep n).2 hds hdd, hmono (by omega)⟩

/-- Meet all dense sets of the submodel with no restriction on the conditions. -/
theorem exists_directed_meeting {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
    (hK : Model V θ K) (hP : P.P ∈ K) (hL : P.le ∈ K) (hpK : p ∈ K) (hp : p ∈ P.P) :
    ∃ U, DirectedMeeting P K U ∧ p ∈ U := by
  obtain ⟨U, hU, h, -⟩ := exists_directed_within (P := P) hK (inter_mem P.P_mem hK.elem.1)
    (fun _ h ↦ h) (ZFSet.mem_inter.mpr ⟨hp, hpK⟩) fun D hD _ hd x hx ↦ by
      obtain ⟨hxP, hxK⟩ := ZFSet.mem_inter.mp hx
      obtain ⟨y, hyD, hy, hyx⟩ := elemSubmodel_dense_witness hK.mem hK.regular hK.elem.2.2
        P hP hL hD hd hxP hxK
      exact ⟨y, ZFSet.mem_inter.mpr ⟨hyx.mem_left, hy⟩, hyD, hyx⟩
  exact ⟨U, hU, h⟩

/-- Pick a model with prescribed parameters and height in a given stationary set. -/
theorem exists_model_height_list {V : Set ZFSet.{u}} [TransitiveModel V]
    (hT : IsStationaryIn V T) (xs : List ZFSet.{u}) (hxs : ∀ x ∈ xs, x ∈ V) :
    ∃ θ K, Model V θ K ∧ Model.height V K ∈ T ∧ ∀ x ∈ xs, x ∈ K := by
  obtain ⟨a, ha, hf, hea⟩ := exists_isFiniteIn_of_finite (M := V) (K := {x | x ∈ xs})
    (List.finite_toSet xs) hxs
  obtain ⟨θ, hθ, hr, hθ1, hH⟩ := exists_regular_uncountable_cardinal_with ha
  obtain ⟨K, hK, haK, hKT⟩ := exists_model_height hθ hr hθ1 ha
    (heredCardLtIn_isTransitive hθ hr.1 _ hH) (isCountableIn_of_isFiniteIn ha hf) hT
  have hx : ∀ x ∈ xs, x ∈ K := fun x h ↦ haK ((hea x).mpr h)
  exact ⟨θ, K, hK, hKT, hx⟩

variable {S : CSIterSpec M κ} {R : Requirement.{u}} {U ξ : ZFSet.{u}}

/-- The model can read the relation between conditions and decided bounds. -/
@[expose] def ReadsBounds (S : CSIterSpec M κ) (R : Requirement.{u}) (K : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ K, ∀ hξ : ξ ∈ κ, ∀ β ∈ K, β ∈ aleph1In M.carrier → ∃ Y ∈ K, ∀ p γ,
    ZFSet.pair p γ ∈ Y ↔ p ∈ (full S).P ∧ γ ∈ aleph1In M.carrier ∧ DecidesAt S R hξ p β γ

/-- The directed family meets a requirement cofinally at one coordinate,
with witnesses bounded by the height of the model. -/
@[expose] def DecidesBelow (S : CSIterSpec M κ) (R : Requirement.{u}) (K U : ZFSet.{u})
    (hξ : ξ ∈ κ) : Prop :=
  ∀ β ∈ Model.height M.carrier K, ∀ p ∈ U, ∃ q ∈ U, (full S).Le q p ∧
    ∃ γ ∈ Model.height M.carrier K, DecidesAt S R hξ q β γ

/-- Meet an iterand requirement by deciding a witness in the submodel. -/
theorem DirectedMeeting.decidesBelow (hU : DirectedMeeting (full S) K U)
    (ho : TopName S o) (hK : Model M.carrier θ K) (he : ReadsBounds S R K)
    (hξK : ξ ∈ K) (hξ : ξ ∈ κ)
    (hd : ∀ β ∈ aleph1In M.carrier, ∀ G (hG : IsGeneric (before S hξ) G),
      ∀ y ∈ ((csIterStageQ M S hξ).eval hG).P,
        ∃ z, ((csIterStageQ M S hξ).eval hG).Le z y ∧ ∃ γ ∈ aleph1In M.carrier,
          R.test (M.extend _ hG).carrier z β γ ZFSet.omega) :
    DecidesBelow S R K U hξ := by
  intro β hβ p hp
  obtain ⟨hβK, hβ1⟩ := ZFSet.mem_inter.mp hβ
  obtain ⟨Y, hY, hy⟩ := he ξ hξK hξ β hβK hβ1
  have hds : dom Y ⊆ (full S).P := fun x hx ↦ by
    obtain ⟨_, ht⟩ := mem_dom.mp hx
    exact ((hy _ _).mp ht).1
  have hdd : (full S).IsDense (dom Y) := fun x hx ↦ by
    obtain ⟨y, hyx, γ, hγ, h⟩ := exists_decidesAt ho R hξ hβ1 (hd β hβ1) hx
    exact ⟨_, mem_dom.mpr ⟨_, (hy _ _).mpr ⟨hyx.mem_left, hγ, h⟩⟩, hyx⟩
  obtain ⟨r, hr, hry, hrp⟩ := hU.meets _ (TreePoset.model_dom_mem hK hY) hds hdd p hp
  obtain ⟨γ, hγ⟩ := mem_dom.mp hry
  have hrK := (ZFSet.mem_inter.mp (hU.sub hr)).2
  obtain ⟨δ, hδK, hδ, ht⟩ := hK.witness (hK.aleph1 hrK)
    (P := fun δ ↦ ZFSet.pair r δ ∈ Y) (PureDelta0.pair_mem 1 0 2) [r, Y]
    (by simp [hrK, hY]) (fun _ _ ↦ Iff.rfl) ⟨γ, ((hy _ _).mp hγ).2.1, hγ⟩
  exact ⟨_, hr, hrp, δ, ZFSet.mem_inter.mpr ⟨hδK, hδ⟩, ((hy _ _).mp ht).2.2⟩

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
      ∀ U, DirectedMeeting (full S) K U →
        (∀ ξ ∈ K, ∀ hξ : ξ ∈ κ, DecidesBelow S R K U hξ) →
        ∃ q, ∀ p ∈ U, (full S).Le q p) :
    HasMasters (full S) := by
  intro p hp l hl
  obtain ⟨C, hC, he⟩ := exists_decisions_code S R
  let xs := C :: p :: (full S).P :: (full S).le :: l
  have hxs : ∀ x ∈ xs, x ∈ M.carrier := by
    simpa [xs, hC, (spec_of hp).1, (full S).P_mem, (full S).le_mem] using hl
  obtain ⟨θ, K, hK, hKT, hx⟩ := exists_model_height_list hT xs hxs
  simp only [xs, List.mem_cons, forall_eq_or_imp] at hx
  obtain ⟨hCK, hpK, hP, hL, hlK⟩ := hx
  obtain ⟨U, hU, hpU⟩ := exists_directed_meeting hK hP hL hpK hp
  obtain ⟨q, hq⟩ := lower θ K hK hKT U hU
    fun ξ hξK hξ ↦ hU.decidesBelow ho hK (he θ K hK hCK) hξK hξ (hd ξ hξ)
  refine ⟨θ, K, hK, hlK, q, hq _ hpU, fun D hD hds hdd ↦ ?_⟩
  obtain ⟨r, hr, hrD, -⟩ := hU.meets D hD hds hdd p hpU
  exact ⟨r, hrD, hq r hr⟩

end TopologyByExample.Forcing.NoNewReals
