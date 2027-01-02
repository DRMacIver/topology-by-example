/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsRefinements
public import TopologyByExample.Forcing.Boolean.Elementary.Model
public import TopologyByExample.Forcing.Poset.Generic
import TopologyByExample.Forcing.Model.Elements

/-!
# Evaluating universal Baire decisions on generic filters

The dense refinements of a reading can be followed using a filter generic
over any submodel closed under pairing, projections and function application.
The resulting witness need only exist externally. If the real read by the
filter belongs to the original model, the decision gives its actual membership.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel


variable {V N K : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {L A G f D O U T x n r : ZFSet.{u}}

/-- The closure properties needed for reading the refinement tables. -/
structure ClosedUnderLookup (N : Set ZFSet.{u}) : Prop where
  nat : ∀ ⦃i⦄, i ∈ ZFSet.omega → i ∈ N
  pair : ∀ ⦃x y⦄, x ∈ N → y ∈ N → ZFSet.pair x y ∈ N
  unpair : ∀ ⦃x y⦄, ZFSet.pair x y ∈ N → x ∈ N ∧ y ∈ N
  lookup : ∀ ⦃x y⦄, x ∈ N → y ∈ N → apply x y ∈ N

theorem ClosedUnderLookup.model (V : Set ZFSet.{u}) [TransitiveModel V] :
    ClosedUnderLookup V :=
  ⟨fun _ h ↦ trans omega_mem h, fun _ _ ↦ pair_mem, fun _ _ ↦ of_pair_mem,
    fun _ _ ↦ apply_mem⟩

theorem ClosedUnderLookup.elem {θ H : ZFSet.{u}} (h : Elementary.ElemModel V θ H) :
    ClosedUnderLookup {x | x ∈ H} :=
  ⟨fun _ hi ↦ h.omega_sub hi, fun _ _ ↦ h.pair, fun _ _ ↦ h.unpair, fun _ _ ↦ h.lookup⟩

/-- The two properties used of a filter generic over N. -/
structure MeetsBelow (Q : ForcingPoset V) (N K : Set ZFSet.{u}) : Prop where
  upward : ∀ ⦃p q⦄, p ∈ K → q ∈ N → Q.Le p q → q ∈ K
  meets : ∀ ⦃p E⦄, p ∈ K → p ∈ N → E ∈ N → Q.IsDenseBelow p E →
    ∃ q ∈ K, q ∈ N ∧ q ∈ E

theorem MeetsBelow.of_generic (h : IsGeneric Q K) : MeetsBelow Q V K := by
  refine ⟨fun _ _ hp _ hle ↦ h.upward hp hle.mem_right hle, ?_⟩
  intro p E hp _ he hd
  obtain ⟨q, hq, hqe, -⟩ := h.meets_denseBelow hp he hd
  exact ⟨q, hq, trans he hqe, hqe⟩

/-- The digits recorded in the filter agree with r. -/
def Reads (L : ZFSet.{u}) (K : Set ZFSet.{u}) (r : ZFSet.{u}) : Prop :=
  ∀ p ∈ K, ∀ i ∈ ZFSet.omega, ∀ d ∈ ZFSet.omega,
    ZFSet.pair p (ZFSet.pair i d) ∈ L → d = apply r i

private theorem Reading.reports (h : Reading Q L G f) (hc : ClosedUnderLookup N)
    (hk : MeetsBelow Q N K) (hr : Reads L K r) (hg : G ∈ N) (hx : x ∈ inputs Q)
    (hxn : x ∈ N) (hn : n ∈ ZFSet.omega) (hp : position G x n ∈ K) :
    Reports (inputs Q) f r x n := by
  intro y hy hs i hi
  have hi' := isOrdinal_omega.mem_trans hi hn
  have hsuc := ZFSet.omega_succ hi'
  have hle : insert i i ⊆ n := by
    intro a ha
    rcases ZFSet.mem_insert_iff.mp ha with rfl | ha
    · exact hi
    exact (isOrdinal_omega.mem hn).mem_trans ha hi
  have ht := hc.lookup (hc.lookup hg hxn) (hc.nat hsuc)
  have htk : position G x (insert i i) ∈ K := hk.upward hp ht (h.descend hx hsuc hn hle)
  rw [h.same _ hx _ hy _ hsuc (hs.mono hle)] at htk
  exact hr _ htk i hi' _ (apply_mem_codomain (mem_omegaFunsIn.mp (h.out hy)).2 hi')
    (h.decides _ hy i hi')

/-- Following a filter through the chosen dense sets yields a witness for its real. -/
theorem Refinements.witness (ht : Refinements Q G D U T) (h : Reading Q L G f)
    (hc : ClosedUnderLookup N) (hk : MeetsBelow Q N K) (hr : Reads L K r)
    (hg : G ∈ N) (hu : U ∈ N) (htn : T ∈ N) (hx : x ∈ inputs Q) (hxn : x ∈ N)
    (hn : n ∈ ZFSet.omega) (hp : position G x n ∈ K) : Witness (inputs Q) f D r x n := by
  let C y m := y ∈ inputs Q ∧ m ∈ ZFSet.omega ∧ y ∈ N ∧ position G y m ∈ K
  refine ⟨C, ⟨hx, hn, hxn, hp⟩, fun y m hy ↦ ⟨hy.1, hy.2.1, ?_⟩⟩
  obtain ⟨hy, hm, hyn, hp⟩ := hy
  intro j hj
  have ha := hc.pair hyn (hc.pair (hc.nat hm) (hc.nat hj))
  have hpos := hc.lookup (hc.lookup hg hyn) (hc.nat hm)
  obtain ⟨q, hq, hqn, hqe⟩ := hk.meets hp hpos (hc.lookup hu ha) (ht.dense y hy m hm j hj)
  obtain ⟨z, hz, l, hl, he, hml, hsame, hle, hi⟩ := ht.step y hy m hm j hj q hqe
  have hp' : ZFSet.pair z l ∈ N := he ▸ hc.lookup htn (hc.pair ha hqn)
  have hzn := (hc.unpair hp').1
  have hzlk := hk.upward hq (hc.lookup (hc.lookup hg hzn) (hc.nat hl)) hle
  exact ⟨z, l, ⟨hz, hl, hzn, hzlk⟩, hml, hsame, hi, h.reports hc hk hr hg hz hzn hl hzlk⟩

/-- A decision is correct for any filter generic over a submodel containing
the tables, whenever its output belongs to the full model. -/
theorem Advice.correct_filter {side : Prop} (h : Advice Q L A G f O D)
    (ht : Refinements Q G D U T) (hc : ClosedUnderLookup N) (hk : MeetsBelow Q N K)
    (hr : Reads L K r) (hrv : r ∈ omegaFunsIn V) (hg : G ∈ N) (hu : U ∈ N) (htn : T ∈ N)
    (hx : x ∈ inputs Q) (hxn : x ∈ N) (hn : n ∈ ZFSet.omega) (hp : position G x n ∈ K)
    (hd : Decides (inputs Q) O x n side) : r ∈ A ↔ side :=
  h.correct hrv hd (ht.witness h.toReading hc hk hr hg hu htn hx hxn hn hp)

/-- A dense set of conditions deciding the membership of any old real read by
a filter generic over a submodel containing the parameters of the decision. -/
theorem UniversalIn.filter_decisions (h : UniversalIn V A) (hl : DigitTable Q L) :
    ∃ G U T, G ∈ V ∧ U ∈ V ∧ T ∈ V ∧
      ∀ p ∈ Q.P, ∃ q ∈ Q.P, Q.Le q p ∧ ∃ x ∈ V, ∃ side : Prop,
        ∀ (N K : Set ZFSet.{u}), ClosedUnderLookup N → G ∈ N → U ∈ N → T ∈ N → x ∈ N →
          MeetsBelow Q N K → q ∈ K → ∀ r ∈ omegaFunsIn V, Reads L K r → (r ∈ A ↔ side) := by
  obtain ⟨G, f, O, D, ha⟩ := h.advice hl
  obtain ⟨U, T, ht⟩ := ha.refinements
  refine ⟨G, U, T, ((mem_funsIn (inputs_mem Q) (inputs_mem Q)).mp ha.paths).1,
    ht.sets, ht.choices, fun p hp ↦ ?_⟩
  obtain ⟨x, hx, n, hn, hle, side, hd⟩ := ha.decisions_dense hp
  exact ⟨_, hle.mem_left, hle, x, (mem_inputs.mp hx).1, side, fun _ _ hc hg hu ht' hxn hk hq
    _ hr hread ↦ ha.correct_filter ht hc hk hread hr hg hu ht' hx hxn hn hq hd⟩

end TopologyByExample.Forcing.UniversalBaire
