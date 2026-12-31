/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Strip

/-!
# The union on a single new strip

The initial condition may use low values at finitely many positions
on the ladder of the model. Every subsequent assignment on that
ladder has a high value or a decision of agreement in the prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open Filter PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {D : Edges.{u}}
variable {B a b q r K θ U : ZFSet.{u}} {f : ℕ → ZFSet.{u}}

theorem sequence_family (hK : Model V θ K) (hU : U ∈ V)
    (hu : ∀ p, p ∈ U ↔ ∃ n, p = f n) (hk : ∀ n, f n ∈ K)
    (hp : ∀ n, D.Legal V B b (f n)) (hf : ∀ n, f n ⊆ f (n + 1)) : D.Family V B b U := by
  have hsub : U ⊆ K := by
    intro p h
    obtain ⟨n, rfl⟩ := (hu _).mp h
    exact hk n
  refine ⟨hU, isCountableIn_of_subset hU hK.elem.1 hsub hK.elem.2.1, ?_, ?_⟩
  · intro p h
    obtain ⟨n, rfl⟩ := (hu _).mp h
    exact hp n
  intro x hx y hy
  obtain ⟨i, rfl⟩ := (hu _).mp hx
  obtain ⟨j, rfl⟩ := (hu _).mp hy
  have hmono {n m : ℕ} (h : n ≤ m) : f n ⊆ f m := by
    induction m, h using Nat.le_induction with
    | base => exact fun _ hz ↦ hz
    | succ m _ ih => exact fun _ hz ↦ hf m (ih hz)
  exact ⟨_, (hu _).mpr ⟨max i j, rfl⟩, hmono (le_max_left i j), hmono (le_max_right i j)⟩

namespace Run

variable {h : Run M D B}

theorem Strip.obeys (hh : h.Strip K a b q r U f) (hc : h.Prepared θ K)
    (hb : b ∈ stages M.carrier) (hq : q ⊆ entries M.carrier a) :
    D.Obeys B (ZFSet.sUnion U ∪ q) a (Model.height M.carrier K) := by
  have he := hc.edge
  have hp := ((h.at_stage hb).mp (hh.legal 0)).1
  obtain ⟨β, hβ, hlo⟩ := hc.bounded _ hp (hh.inside 0)
  apply eventually_nat.mpr
  filter_upwards [h.valid.cofinal he hβ] with i hi v hv hx
  rcases ZFSet.mem_union.mp hx with hx | hx
  · obtain ⟨p, hp, hx⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨n, rfl⟩ := (hh.ran _).mp hp
    clear hp
    induction n with
    | zero => exact (ZFSet.mem_asymm hi (hlo _ _ _ hx)).elim
    | succ n ih =>
      exact ((hh.safe n _ (zfNat_mem_omega i) _ hv hx).elim ih fun h ↦
        h.imp_right fun hs ↦ hs.mono (right_union _ _))
  · exact (ZFSet.mem_irrefl _ (mem_entries.mp (hq hx)).1.1).elim


theorem Strip.finish (hh : h.Strip K a b q r U f) (hc : h.Prepared θ K)
    (hb : b ∈ stages M.carrier) (hab : b = insert a a)
    (hq : D.Legal M.carrier B a q) :
    ∃ p, D.Legal M.carrier B b p ∧ h.Good K b p ∧ q ⊆ p ∧ r ⊆ p := by
  have hm := hc.model
  have h0 := height_positive hm (hh.inside 0)
  have hab' : a ⊆ b := fun _ hx ↦ hab ▸ ZFSet.mem_insert_of_mem _ hx
  have lone {c} (hc : c ∈ strips (ZFSet.sUnion U)) (hn : c ∉ a) : c = a := by
    obtain ⟨_, _, hx⟩ := mem_strips.mp hc
    obtain ⟨p, hp, hx⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨n, rfl⟩ := (hh.ran _).mp hp
    exact (ZFSet.mem_insert_iff.mp (show c ∈ insert a a from
      hab ▸ ((hh.legal n).mark hx).1)).resolve_right hn
  have hf := sequence_family hm hh.mem hh.ran hh.inside hh.legal hh.steps
  have hp : D.Legal M.carrier B b (ZFSet.sUnion U ∪ q) := by
    apply hf.splice h.valid hab' hq _ hm.height_mem
    · intro p hp
      obtain ⟨n, rfl⟩ := (hh.ran _).mp hp
      exact below_model hm (hh.inside n) (hh.legal n)
    · intro c hcs hn e he
      obtain rfl := lone hcs hn
      obtain ⟨v, hv, ht, -⟩ := hh.meets _ h.empty_test (ZFSet.mem_inter.mp h0).1 _
        ZFSet.omega_zero e he
      exact ⟨_, hv, ht⟩
    · intro _ c hcs hn
      rw [lone hcs hn]
      exact hh.obeys hc hb hq.sub
    · intro p hp
      obtain ⟨n, rfl⟩ := (hh.ran _).mp hp
      exact hh.sub n
  refine ⟨_, hp, ?_, right_union _ _, ?_⟩
  · intro T ht hk n hn
    obtain ⟨p, hp', _, hs⟩ := hh.meets _ ht hk _ hn _ h0
    exact hs.answer ((h.at_stage hb).mp hp).1 hp.sub (right_union _ _)
      (fun _ hx ↦ left_union _ _ (sub_join hp' hx))
  · have hr := (hh.ran _).mpr ⟨0, hh.first.symm⟩
    exact fun _ hx ↦ left_union _ _ (sub_join hr hx)

end Run

end TopologyByExample.Forcing.VariableLadders
