/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Rates
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
public import TopologyByExample.Forcing.SuppliedRates.Supply
public import TopologyByExample.Wip.TrivialInPowerRows4.Stage
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomGuess.Stage
import TopologyByExample.Forcing.SuppliedRates.TotallyProper
import TopologyByExample.Forcing.TreePoset.Model

/-!
# Fast functions in iterations

The functions which are constructed in the ground model under the continuum hypothesis give a family
of systems of tests. If the iterands of a countable support iteration are proper and have the
one-step property for these systems, then each element of the extension belongs to a countable
elementary submodel which is good for one of the systems. Totally proper posets have the one-step
property.

* `Suits`, `FarSteps`: suitable parameters, and the one-step property for all systems.
* `farSteps_totallyProper`: totally proper posets have the one-step property.
* `supplied_far`: the theorem on iterations.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarPoint

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit ProperIteration
open Encodable
open RandomGuess (grid OneStepR TestSystem ar_mem pair_mem_pairSep)
open SuppliedRates MeasuredModel
open RowHitting (TotallyProper)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {ι r : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}

/-! ### The family of all systems -/

/-- **The systems are given by a set of the ground model.** -/
private theorem exists_systemCodes (h : IsGround V ι r U) : ∃ F ∈ V, ∀ b s k,
    ZFSet.pair b (ZFSet.pair s k) ∈ F ↔
      ∃ T ∈ systems V U, b = T.bad ∧ s = T.hit ∧ k = T.K := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have hR := powersetIn_mem hω
  have hr := h.mem
  have hrf := isFunction_of_isFunc h.func
  have hP {S : Set ℕ} : natSet.{u} S ∈ powersetIn V ZFSet.omega ↔ S ∈ reals V :=
    (mem_powersetIn omega_mem).trans (and_iff_left (natSet_subset S))
  have hu1 : UAr V fun _ U (a : ℕ) ↦ ∃ j k : ℕ, Nat.pair j k ∈ U ∧
      ∃ l : List (ℕ × ℕ), encode l = a ∧ (j, k) ∈ l := by uarith [Primrec₂.natPair]
  have hu2 : UAr V fun _ U (b : ℕ) ↦ ∃ w : List ℕ, encode w = b.unpair.1 ∧ SegU U w ∧ ∀ j : ℕ,
      w.length ≤ j → j ≤ b.unpair.2 → ∃ k : ℕ, Nat.pair j k ∈ U ∧ b.unpair.2 ≤ k := by
    obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → List ℕ → Prop, UAr V Q ∧
      ∀ G U w, SegU U w ↔ Q G U w := ⟨_, uar_segU, fun _ _ _ ↦ Iff.rfl⟩
    have (G U : Set ℕ) (w : List ℕ) : SegU U w ↔ Q G U w := h G U w
    refine UAr.of_iff (R := fun G U (b : ℕ) ↦ ∃ w : List ℕ, encode w = b.unpair.1 ∧ Q G U w ∧
      ∀ j : ℕ, w.length ≤ j → j ≤ b.unpair.2 → ∃ k : ℕ, Nat.pair j k ∈ U ∧ b.unpair.2 ≤ k) ?_
        fun G U b ↦ by simp only [h G U]
    uarith [hQ, Primrec₂.natPair, Primrec.unpair]
  obtain ⟨B, hB, hBb⟩ := hu1
  obtain ⟨H, hH, hHh⟩ := hu2
  have hur {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In V) : ZFSet.pair δ (natSet (U δ)) ∈ r :=
    (h.real δ hδ).2 ▸ pair_apply_mem hrf (by rwa [dom_eq_of_isFunc h.func])
  have key {P : ZFSet.{u} → Prop} {S : Set ℕ} (hPS : ∀ a, P (zfNat a) ↔ a ∈ S) {b : ZFSet.{u}}
      (hb : b ⊆ ZFSet.omega) : (∀ a ∈ ZFSet.omega.{u}, a ∈ b ↔ P a) ↔ b = natSet S := by
    constructor
    · refine fun h ↦ ZFSet.ext fun a ↦ ⟨fun ha ↦ ?_, fun ha ↦ ?_⟩
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hb ha)
        exact zfNat_mem_natSet.mpr ((hPS n).mp ((h _ (zfNat_mem_omega n)).mp ha))
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ ha)
        exact (h _ (zfNat_mem_omega n)).mpr ((hPS n).mpr (zfNat_mem_natSet.mp ha))
    · rintro rfl a ha
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp ha
      exact zfNat_mem_natSet.trans (hPS n).symm
  have hb {δ b : ZFSet.{u}} (hδ : δ ∈ aleph1In V) (hbω : b ⊆ ZFSet.omega) :
      (∀ a ∈ ZFSet.omega.{u}, a ∈ b ↔ B (natSet (U δ)) (natSet (U δ)) a) ↔
        b = (far V (fn (U δ)) δ).bad := by
    obtain ⟨G, -, hG, -⟩ := h.stage δ hδ
    refine key (fun a ↦ ?_) hbω
    rw [hBb _ _ (h.real δ hδ).1 (h.real δ hδ).1]
    simp [hG.mem_iff, pairsOf]
  have hs {δ s : ZFSet.{u}} (hδ : δ ∈ aleph1In V) (hsω : s ⊆ ZFSet.omega) :
      (∀ a ∈ ZFSet.omega.{u}, a ∈ s ↔ H (natSet (U δ)) (natSet (U δ)) a) ↔
        s = (far V (fn (U δ)) δ).hit := by
    obtain ⟨G, -, hG, -⟩ := h.stage δ hδ
    refine key (fun a ↦ ?_) hsω
    rw [hHh _ _ (h.real δ hδ).1 (h.real δ hδ).1]
    simp [hG.mem_iff, hG.segU_iff, Hit]
  refine ⟨ZFSet.pairSep (fun b q ↦ ∃ δ ∈ aleph1In V, ∃ v ∈ powersetIn V ZFSet.omega,
    ZFSet.pair δ v ∈ r ∧ ∃ s ∈ powersetIn V ZFSet.omega, q = ZFSet.pair s δ ∧
      (∀ a ∈ ZFSet.omega.{u}, a ∈ b ↔ B v v a) ∧ ∀ a ∈ ZFSet.omega.{u}, a ∈ s ↔ H v v a)
    (powersetIn V ZFSet.omega) (ZFSet.prod (powersetIn V ZFSet.omega) (aleph1In V)),
    pairSep_mem (by zfdef [hB, hH]) hR (prod_mem hR h1), fun b s k ↦
      pair_mem_pairSep.trans ⟨?_, ?_⟩⟩
  · rintro ⟨hbR, -, δ, hδ, v, -, hv, s', hs', he, h2, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain rfl := hrf.2 _ _ _ hv (hur hδ)
    exact ⟨_, ⟨_, hδ, rfl⟩, (hb hδ ((mem_powersetIn hω).mp hbR).2).mp h2,
      (hs hδ ((mem_powersetIn hω).mp hs').2).mp h3, rfl⟩
  · rintro ⟨T, ⟨δ, hk, rfl⟩, rfl, rfl, rfl⟩
    have hI := h.isIn ⟨k, hk, rfl⟩
    have h2 : (far V (fn (U k)) k).bad ⊆ ZFSet.omega := natSet_subset _
    have h3 : (far V (fn (U k)) k).hit ⊆ ZFSet.omega := natSet_subset _
    have h4 := (mem_powersetIn hω).mpr ⟨hI.hit, h3⟩
    exact ⟨(mem_powersetIn hω).mpr ⟨hI.bad, h2⟩, ZFSet.pair_mem_prod.mpr ⟨h4, hk⟩, k, hk, _,
      hP.mpr (h.real k hk).1, hur hk, _, h4, rfl, (hb hk h2).mpr rfl, (hs hk h3).mpr rfl⟩

private theorem exists_family {M : CTM.{u}} (h : IsGround M.carrier ι r U) : ∃ F z₁,
    Family M (systems M.carrier U) (far M.carrier (fn (U ∅)) ∅) farRates F farUp codedIndices
      (zfNat (encode ([] : List (ℕ × ℕ)))) z₁ := by
  obtain ⟨F, hF, hFc⟩ := exists_systemCodes h
  obtain ⟨z₁, hz₁, hzg⟩ := h.exists_param
  have h0 : ∅ ∈ aleph1In M.carrier := isOrdinal_aleph1In.isTransitive.mem_trans ZFSet.omega_zero
    omega_mem_aleph1In
  exact ⟨F, z₁,
    { set_mem := hF
      coded := hFc
      eq := by rintro _ ⟨δ, hδ, rfl⟩; rfl
      isIn := fun _ hT ↦ h.isIn hT
      isIn' := h.isIn ⟨∅, h0, rfl⟩
      rates_mem := farRates_mem _
      up_mem := farUp_mem _
      index_mem := codedIndices_mem
      merges := by rintro _ ⟨δ, hδ, rfl⟩; exact merges_far
      test_mem := zfNat_mem_omega _
      test_small := ⟨_, mem_farRates.mpr ⟨0, rfl⟩, fun m ↦ MeasuredModel.pair_mem.mpr (by
        rw [pairsOf_encode]
        simpa using thin_empty 0 m)⟩
      param_mem := hz₁
      good := fun θ N hN hzN ↦ ⟨_, ⟨_, hN.height_mem, rfl⟩, (hzg θ N hN hzN).2.2⟩ }⟩

/-! ### The iterands -/

/-- Each submodel with the parameter `z` contains the sets which are used for merging tests, the
universal primitive recursive function, and the sets of all sequences of tests. -/
@[expose] def Suits (N : Set ZFSet.{u}) [TransitiveModel N] (z : ZFSet.{u}) : Prop :=
  ∀ θ K, Model N θ K → z ∈ K → ArithModel N θ K ∧ (farUp ∈ K ∧ codedIndices ∈ K) ∧
    powersetIn N (ZFSet.prod grid ZFSet.omega) ∈ K ∧
      powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega) ∈ K

/-- There are parameters which consist of a set of the ground model and of the set of hereditarily
countable sets. -/
private theorem exists_suits (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ z₀ ∈ V,
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N], aleph1In N = aleph1In V →
      Suits N (ZFSet.pair z₀ (heredCardLtIn N (aleph1In V))) := by
  have hω := omega_mem (M := V)
  let a : ZFSet.{u} := ZFSet.prod grid ZFSet.omega
  let b : ZFSet.{u} := ZFSet.prod ZFSet.omega ZFSet.omega
  have ha : a ∈ V := prod_mem (prod_mem hω hω) hω
  have hb : b ∈ V := prod_mem hω hω
  refine ⟨ZFSet.pair (ZFSet.pair (ZFSet.pair farUp codedIndices) primSet) (ZFSet.pair a b),
    pair_mem (pair_mem (pair_mem (farUp_mem V) codedIndices_mem) primSet_mem) (pair_mem ha hb),
    fun N _ h1 θ K hm hz ↦ ?_⟩
  rw [← h1] at hz
  have hpr {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ K) :=
    elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  obtain ⟨hz, hC⟩ := hpr hz
  obtain ⟨h1, h2⟩ := hpr hz
  obtain ⟨h3, h4⟩ := hpr h1
  obtain ⟨haK, hbK⟩ := hpr h2
  have hne : ∃ x, x ∈ K := ⟨_, hC⟩
  have hl := aleph1In_mem (M := N)
  have hr := isRegularCardinalIn_aleph1In (M := N)
  have hωl := omega_mem_aleph1In (M := N)
  have hωH := omega_mem_heredCardLtIn hl hr.1 hωl
  have hgH := prod_mem_heredCardLtIn hl hr hωl hωH hωH
  have key {x : ZFSet.{u}} (hx : x ∈ K) (hxH : x ∈ heredCardLtIn N (aleph1In N)) :
      powersetIn N x ∈ K := by
    have := sep_mem_model hm hC (R := fun y ↦ ∀ w ∈ y, w ∈ x) (by bdef hne)
    refine (ZFSet.ext fun y ↦ ?_ : powersetIn N x = _) ▸ this
    rw [ZFSet.mem_sep, mem_powersetIn (hm.trans hx)]
    exact ⟨fun ⟨h, hs⟩ ↦ ⟨subset_mem_heredCardLtIn_of_mem hl hr.1 h hxH hs, fun _ hw ↦ hs hw⟩,
      fun ⟨h, hs⟩ ↦ ⟨trans (heredCardLtIn_mem hl) h, fun _ hw ↦ hs _ hw⟩⟩
  exact ⟨⟨hm, h4⟩, hpr h3, key haK (prod_mem_heredCardLtIn hl hr hωl hgH hωH), key hbK hgH⟩

/-- The one-step property for all systems of the ground model and all suitable parameters. -/
@[expose] def FarSteps (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ)
    (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  V ⊆ N.carrier → ∀ T ∈ systems V U, ∀ z, Suits N.carrier z → OneStepR N T farRates Q z

omit [TransitiveModel V] in
/-- Systems of the ground model belong to larger models. -/
theorem isIn_of_subset {T : TestSystem.{u}} {W : Set ZFSet.{u}} (hT : T.IsIn V)
    (hVW : V ⊆ W) : T.IsIn W :=
  ⟨hVW hT.A, hVW hT.W, hVW hT.bad, hVW hT.B, hVW hT.U, hVW hT.hit, hVW hT.X, hVW hT.K⟩

/-- Totally proper posets have the one-step property. -/
theorem farSteps_totallyProper (h : IsGround V ι r U) {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (hQ : TotallyProper N.carrier Q) : FarSteps V U N Q := by
  intro hVN T hT z hz
  refine oneStepR_of_powersets hQ (isIn_of_subset (h.isIn hT) hVN) fun θ K hK hzK _ ↦ ?_
  obtain ⟨δ, hδ, rfl⟩ := hT
  exact (hz θ K hK hzK).2.2

/-! ### The iteration -/

/-- **Good submodels in iterations.** In a countable support iteration whose iterands are proper and
have the one-step property, each element of the extension belongs to a countable elementary submodel
which is good for the system of some function of the ground model. -/
theorem supplied_far {M : CTM.{u}} {κ β : ZFSet.{u}} {S : CSIterSpec M κ}
    (h : IsGround M.carrier ι r U) (hprop : CSIterAllProper M S)
    (hstep : ∀ γ (hγ : γ ∈ κ) K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K),
      FarSteps M.carrier U (M.extend _ hK) ((csIterStageQ M S hγ).eval hK))
    (hβ : β ∈ insert κ κ) {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hβ) G) :
    SuppliedR (M.extend _ hG).carrier (systems M.carrier U) farRates := by
  obtain ⟨z₀, hz₀, hz⟩ := exists_suits M.carrier
  obtain ⟨F, z₁, hF⟩ := exists_family h
  have h1 {γ : ZFSet.{u}} (hγ : γ ∈ κ) {K : Set ZFSet.{u}}
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K) :
      aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    proper_preserves_aleph1 M _ (csIter_isProper_of_shelahIH S _
      (csIter_shelah_extension S hprop _)) hK
  refine suppliedR_iterate hF hprop hz₀ aleph1In_mem (fun γ hγ K hK ↦ ?_)
    (fun γ hγ K hK _ T hT ↦ ?_) hβ hG
  · rw [← h1 hγ hK]
    exact isRegularCardinalIn_aleph1In.1
  · have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    intro θ N W D r g c n
    exact hstep γ hγ K hK hsub T hT _ (hz _ (h1 hγ hK))

end TopologyByExample.Forcing.FarPoint
