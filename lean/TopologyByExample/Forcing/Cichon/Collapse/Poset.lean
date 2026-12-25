/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Collapse.Cardinal
public import TopologyByExample.Forcing.Cichon.Reflection.Frame

/-!
# Collapse a ccc forcing order

All conditions, the order relation and the weakest condition collapse
together. Whether a given set is an antichain is a bounded predicate of
the three sets involved. Applying elementarity to both that predicate and
countability proves the chain condition inside the collapsed model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Filter

variable {s : Hull.{u}} {P : ForcingPoset (Set.univ : Set ZFSet.{u})}
    {Q : ForcingPoset s.model.carrier}

private def orderData (X R t : ZFSet.{u}) : Prop :=
  t ∈ X ∧ (∀ z ∈ R, ∃ x ∈ X, ∃ y ∈ X, z = ZFSet.pair x y) ∧
    (∀ x ∈ X, ZFSet.pair x x ∈ R) ∧ (∀ x ∈ X, ZFSet.pair x t ∈ R) ∧
    ∀ x ∈ X, ∀ y ∈ X, ∀ z ∈ X,
      ZFSet.pair x y ∈ R → ZFSet.pair y z ∈ R → ZFSet.pair x z ∈ R

open PureDelta0 in
private theorem orderData_definable :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => orderData (ρ 0) (ρ 1) (ρ 2)) :=
  (mem 2 0).and <| (ball 1 (bex 1 (bex 2 (isPair 1 0 2)))).and <|
    (ball 0 (pair_mem 0 0 2)).and <| (ball 0 (pair_mem 0 3 2)).and <|
    ball 0 (ball 1 (ball 2 ((pair_mem 2 1 4).imp ((pair_mem 1 0 4).imp (pair_mem 2 0 4)))))

/-- Three visible parameters suffice to transport the forcing order. -/
theorem Hull.restrict (s : Hull.{u}) (P : ForcingPoset (Set.univ : Set ZFSet.{u}))
    (hP : P.P ∈ s.carrier) (hle : P.le ∈ s.carrier) (ht : P.one ∈ s.carrier) :
    ∃ Q, Restriction s P Q := by
  have h : orderData P.P P.le P.one :=
    ⟨P.one_mem_P, fun z hz => ZFSet.mem_prod.mp (P.le_subset hz), P.le_refl, P.le_one,
      fun _ _ _ _ _ _ h k => P.le_trans h k⟩
  have hu : orderData (s.π P.P) (s.π P.le) (s.π P.one) :=
    (s.delta orderData_definable (envCons P.P (envCons P.le fun _ => P.one))
      (by rintro (_ | _ | n) <;> [exact hP; exact hle; exact ht])).mpr h
  obtain ⟨ho, hsub, hrefl, hone, htrans⟩ := hu
  have hs : s.π P.le ⊆ ZFSet.prod (s.π P.P) (s.π P.P) :=
    fun z hz => ZFSet.mem_prod.mpr (hsub z hz)
  refine ⟨⟨_, _, _, s.mem_model hP, s.mem_model hle, s.mem_model ht,
    ho, hs, hrefl, ?_, hone⟩, rfl, rfl, rfl⟩
  intro x y z hxy hyz
  obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.mp (hs hxy)
  exact htrans x hx y hy z (ZFSet.pair_mem_prod.mp (hs hyz)).2 hxy hyz

open PureDelta0 in
private theorem antichain_definable :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 2 ⊆ ρ 0 ∧
      ∀ x ∈ ρ 2, ∀ y ∈ ρ 2, x ≠ y →
        ¬∃ z ∈ ρ 0, ZFSet.pair z x ∈ ρ 1 ∧ ZFSet.pair z y ∈ ρ 1) :=
  (subset 2 0).and (ball 2 (ball 3 ((eq 1 0).not.imp
    (bex 2 ((pair_mem 0 2 4).and (pair_mem 0 1 4))).not)))

theorem Restriction.antichain_iff (h : Restriction s P Q)
    (hp : P.P ∈ s.carrier) (hr : P.le ∈ s.carrier) {A : ZFSet.{u}} (ha : A ∈ s.carrier) :
    Q.IsAntichain (s.π A) ↔ P.IsAntichain A := by
  unfold ForcingPoset.IsAntichain ForcingPoset.Incompat ForcingPoset.Compat ForcingPoset.Le
  rw [h.1, h.2.1]
  exact s.delta antichain_definable (envCons P.P (envCons P.le fun _ => A))
    (by rintro (_ | _ | n) <;> [exact hp; exact hr; exact ha])

theorem Restriction.hasCCC (h : Restriction s P Q)
    (hp : P.P ∈ s.carrier) (hr : P.le ∈ s.carrier) (hc : HasCCC Set.univ P) :
    HasCCC s.model.carrier Q := by
  rintro _ ⟨A, ha, rfl⟩ hA
  exact (s.countable_iff ha).mpr (hc A (Set.mem_univ _) ((h.antichain_iff hp hr ha).mp hA))

/-- Countable elementary hulls containing the order data give ccc posets
in their transitive collapses. -/
theorem eventually_restrict (P : ForcingPoset (Set.univ : Set ZFSet.{u}))
    (hc : HasCCC Set.univ P) :
    ∀ᶠ s in hulls, ∃ Q, Restriction s P Q ∧ HasCCC s.model.carrier Q := by
  filter_upwards [eventually_mem P.P, eventually_mem P.le, eventually_mem P.one]
    with s hp hr ht
  obtain ⟨Q, h⟩ := s.restrict P hp hr ht
  exact ⟨Q, h, h.hasCCC hp hr hc⟩

end TopologyByExample.Forcing.Reflection
