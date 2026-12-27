/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SilverModelAvoid

/-!
# A Silver extension without P-points

Use Rasiowa–Sikorski also for the externally specified dense requirements,
one for each ground name, coordinate, slalom and bound. Every P-point in the
extension would violate one of them. This yields the no-P-point conclusion
of Chodounský and Guzmán, *There are no P-points in Silver extensions*.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.TransitiveModel
open ZFSet (pair)

open Forcing.PartitionTight Forcing.PointKept Forcing.MeasuredModel Forcing.PartitionForcing

/-- A generic filter can simultaneously meet countably many externally specified
dense sets. Here only the members of the family which are dense are required. -/
theorem generic_meeting (V : CTM.{u}) (P : ForcingPoset V.carrier)
    {ι : Type*} [Countable ι] (D : ι → ZFSet.{u} → Prop) :
    ∃ G, IsGeneric P G ∧ ∀ i, (∀ p ∈ P.P, ∃ q, P.Le q p ∧ D i q) → ∃ q ∈ G, D i q := by
  classical
  have : Nonempty V.carrier := ⟨⟨∅, empty_mem _⟩⟩
  have : Countable V.carrier := V.countable.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (V.carrier ⊕ ι)
  let R : V.carrier ⊕ ι → ZFSet.{u} → Prop
    | .inl d, q => q ∈ d.val
    | .inr i, q => D i q
  let Dense (j) := ∀ p ∈ P.P, ∃ q, P.Le q p ∧ R j q
  have next (n : ℕ) (p : {p // p ∈ P.P}) :
      ∃ q : {p // p ∈ P.P}, P.Le q.val p.val ∧ (Dense (e n) → R (e n) q.val) := by
    by_cases h : Dense (e n)
    · obtain ⟨q, hq, hr⟩ := h p.val p.property
      exact ⟨⟨q, hq.mem_left⟩, hq, fun _ ↦ hr⟩
    exact ⟨p, .refl p.property, fun h' ↦ (h h').elim⟩
  choose step hstep using next
  let f : ℕ → {p // p ∈ P.P} := Nat.rec ⟨P.one, P.one_mem_P⟩ step
  have mono {n m} (h : n ≤ m) : P.Le (f m).val (f n).val := by
    induction m, h using Nat.le_induction with
    | base => exact .refl (f n).property
    | succ i _ ih => exact (hstep i (f i)).1.trans ih
  let G : Set ZFSet.{u} := {p | ∃ n, P.Le (f n).val p}
  have hG : IsFilter P G := by
    refine ⟨fun _ ⟨_, h⟩ ↦ h.mem_right, ⟨0, .refl P.one_mem_P⟩,
      fun _ _ ⟨n, h⟩ _ h' ↦ ⟨n, h.trans h'⟩, fun p q ⟨n, hp⟩ ⟨m, hq⟩ ↦ ?_⟩
    exact ⟨_, ⟨max n m, .refl (f (max n m)).property⟩, (mono (le_max_left n m)).trans hp,
      (mono (le_max_right n m)).trans hq⟩
  have meets (j) (hd : Dense j) : ∃ q ∈ G, R j q := by
    obtain ⟨n, rfl⟩ := he j
    exact ⟨_, ⟨n+1, .refl (f (n+1)).property⟩, (hstep n (f n)).2 hd⟩
  refine ⟨G, ⟨hG, fun A ha hd ↦ meets (.inl ⟨A, ha⟩) ?_⟩, fun i ↦ meets (.inr i)⟩
  intro p hp
  obtain ⟨q, hq, hle⟩ := hd p hp
  exact ⟨q, hle, hq⟩

/-- A product over CH with more than ℵ₁ coordinates admits a generic extension
with no P-point. -/
theorem exists_no_point (V : CTM.{u}) {κ : ZFSet.{u}} (hk : κ ∈ V.carrier)
    (hbig : ¬ HasInjectionIn V.carrier κ (aleph1In V.carrier)) (hc : CHIn V.carrier) :
    ∃ G, ∃ hg : IsGeneric (product hk) G, ¬ ∃ U, IsPPointIn (V.extend _ hg).carrier U := by
  have : Countable V.carrier := V.countable.to_subtype
  obtain ⟨G, hg, meets⟩ := generic_meeting V (product hk)
    (fun x : V.carrier × V.carrier × V.carrier × V.carrier ↦
      Avoids V hk x.1.val x.2.1.val x.2.2.1.val x.2.2.2.val)
  refine ⟨G, hg, ?_⟩
  rintro ⟨U, hu⟩
  obtain ⟨τ, ht, hn, rfl⟩ := hu.mem
  obtain ⟨i, hi, fresh⟩ := exists_fresh hk hbig hc ht hn
  have hs : Slalom V.carrier (V.extend _ hg).carrier := product_slalom hk hg
  obtain ⟨S, hS, g, hgf, Z, hz, he⟩ := localize hs hu (read_mem (real_mem hg hi))
  obtain ⟨q, hq, h⟩ := meets (⟨τ, ht⟩, ⟨i, trans hk hi⟩, ⟨S, hS.mem⟩,
    ⟨g, (mem_omegaFunsIn.mp hgf).1⟩) (dense_avoid hi fresh hS hgf)
  exact h G hg hq hu Z hz he

/-- In one model the continuum exceeds ℵ₂, the dominating number is ℵ₁ and
there is no P-point. -/
theorem extension (V : CTM.{u}) (hc : CHIn V.carrier) :
    ∃ N : CTM.{u}, ContinuumGtAleph2In N.carrier ∧ DominatingNumberEqAleph1In N.carrier ∧
      ¬ ∃ U, IsPPointIn N.carrier U := by
  have hsub : aleph1In V.carrier ⊆ aleph2In V.carrier :=
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
  have hbig : ¬ HasInjectionIn V.carrier (aleph3In V.carrier) (aleph1In V.carrier) := by
    intro h
    exact not_hasInjectionIn_cardSuccIn aleph2In_mem
      (hasInjectionIn_trans aleph3In_mem aleph1In_mem aleph2In_mem h
        (hasInjectionIn_of_subset aleph1In_mem hsub))
  obtain ⟨G, hg, h⟩ := exists_no_point V aleph3In_mem hbig hc
  exact ⟨_, product_continuum V hc hg, product_dominating V _ hc hg, h⟩

end TopologyByExample.OpenProblems.Resolved.Silver
