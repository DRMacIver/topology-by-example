/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.CommonCoordinates
import all TopologyByExample.Forcing.RandomAutomorphisms.CoinMaps

/-!
# Moving all the unknown coordinates onto a fixed spare block

When comparing a sequence of events with fixed data, retain the coordinates used by
the data. Replace every other coordinate, at position i of the sequence, by the even
coordinate 2i of a spare block. The joint distribution with the data is unchanged.
The odd coordinates let us extend the substitution to an injection of all coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Forcing.FSFrame Set

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ d e z : ZFSet.{u}} {b : ℕ → ZFSet.{u}}

open scoped Classical in
/-- Look up a known coordinate in the even part of the interleaving, and use position
twice the input index in the spare block for an unknown coordinate. -/
def spareIndex (d e : ZFSet.{u}) (i : ℕ) : ℕ :=
  if place e i ∈ ran d then 2 * whereAt d e i else 2 * (2 * i) + 1

open scoped Classical in
private theorem term_spareIndex (hd : d ∈ V) {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    {i : (ℕ → ZFSet.{u}) → ℕ} (ht : DefTerm V t) (hi : Term V i) :
    Term V fun ρ ↦ spareIndex d (t ρ) (i ρ) :=
  Term.ite (.mem' (defTerm_place ht hi) (.const (ran_mem hd)))
    (.mul (.const 2) (term_whereAt hd ht hi)) (.succ (.mul (.const 2) (.mul (.const 2) hi)))

/-- The sequence of events after moving coordinates to the spare block. -/
def spare (d : ZFSet.{u}) (b : ℕ → ZFSet.{u}) (z : ZFSet.{u}) :=
  events (interleave (place d) b ∘ spareIndex d (pairFst z)) (pairSnd z)

theorem evTerm_spare (hd : d ∈ V) {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    {i : (ℕ → ZFSet.{u}) → ℕ} (ht : DefTerm V t) (hi : Term V i) :
    EvTerm V (cyl (interleave (place d) b)) fun ρ ↦ spare d b (t ρ) (i ρ) :=
  evTerm_indexed _ (idx := spareIndex d) (term_spareIndex hd)
    (defTerm_fst ht) (defTerm_snd ht) hi

/-- Use prescribed even labels on the sequence and odd labels elsewhere. -/
private theorem exists_labels (hc : {ξ | ξ ∈ κ}.Countable) (hi : IsInjection ZFSet.omega κ e) :
    ∃ f : ZFSet.{u} → ℕ, (Set.InjOn f {ξ | ξ ∈ κ}) ∧ ∀ i, f (place e i) = 2 * i := by
  classical
  obtain ⟨g, hg⟩ := Set.countable_iff_exists_injOn.mp hc
  let f (ξ : ZFSet.{u}) := if h : ξ ∈ range (place e) then 2 * h.choose else 2 * g ξ + 1
  refine ⟨f, fun ξ hξ η hη heq ↦ ?_, fun i ↦ ?_⟩
  · unfold f at heq
    split_ifs at heq with hx hy hy
    · have hh : hx.choose = hy.choose := by omega
      exact hx.choose_spec.symm.trans ((congrArg (place e) hh).trans hy.choose_spec)
    · omega
    · omega
    · exact hg hξ hη (by omega)
  · have h : place e i ∈ range (place e) := mem_range_self _
    unfold f
    rw [dite_eq_left h, place_injective hi h.choose_spec]

omit [TransitiveModel V] in
/-- An ambient coordinate injection implementing the substitution. -/
theorem exists_spare (hc : {ξ | ξ ∈ κ}.Countable) (hi : IsInjection ZFSet.omega κ e)
    (hd : IsInjection ZFSet.omega κ d) (hb : Coord V κ b) (hdb : ∀ i j, place d i ≠ b j) :
    ∃ π : ZFSet.{u} → ZFSet.{u}, π.Injective ∧ (∀ i, π (place d i) = place d i) ∧
      ∀ i, π (place e i) = interleave (place d) b (spareIndex d e i) := by
  classical
  obtain ⟨f, hf, he⟩ := exists_labels hc hi
  let S := {ξ | ξ ∈ κ ∧ ξ ∉ ran d}
  have hS (j) : b j ∈ S := by
    refine ⟨hb.mem j, fun h ↦ ?_⟩
    obtain ⟨n, hn⟩ := (mem_range_place hd).mpr h
    exact hdb n j hn
  let π (ξ : ZFSet.{u}) := if ξ ∈ S then b (f ξ) else ξ
  have hfix (i) : π (place d i) = place d i := by
    have h : place d i ∉ S := fun h ↦ h.2 (mem_ran.mpr ⟨_, pair_place hd i⟩)
    exact ite_eq_right h
  refine ⟨π, fun ξ η h ↦ ?_, hfix, fun i ↦ ?_⟩
  · unfold π at h
    split_ifs at h with hx hy hy
    · exact hf hx.1 hy.1 (hb.injective h)
    · exact (hy (h ▸ hS (f ξ))).elim
    · exact (hx (h ▸ hS (f η))).elim
    · exact h
  · by_cases h : place e i ∈ ran d
    · have h' : place d (whereAt d e i) = place e i :=
        least_mem (S := {j | place d j = place e i}) ((mem_range_place hd).mpr h)
      rw [spareIndex, ite_eq_left h, interleave_even, ← h', hfix]
    · have h' : place e i ∈ S := ⟨apply_mem_codomain hi.1 (zfNat_mem_omega _), h⟩
      unfold π
      rw [spareIndex, ite_eq_right h, interleave_odd, ite_eq_left h', he]

theorem events_preimage {a a' : ℕ → ZFSet.{u}} {π : ZFSet.{u} → ZFSet.{u}}
    (h : ∀ i, π (a i) = a' i) (r : ZFSet.{u}) (k : ℕ) :
    (fun x : ZFSet.{u} → Bool ↦ x ∘ π) ⁻¹' events a r k = events a' r k := by
  ext x
  have he (n) : trace (cyl a) n (x ∘ π) = trace (cyl a') n x := by
    ext i
    simp only [mem_trace, cyl, Set.mem_ofPred_eq, Function.comp_apply, h]
  simp only [Set.mem_preimage, events, combo, Set.mem_ofPred_eq, he]

theorem gen_preimage {π : ZFSet.{u} → ZFSet.{u}} {a : ℕ → ZFSet.{u}}
    (h : ∀ i, π (a i) = a i) {A : ℕ → Set (ZFSet.{u} → Bool)}
    (ha : A ∈ gen V (cyl a)) (k : ℕ) :
    (fun x : ZFSet.{u} → Bool ↦ x ∘ π) ⁻¹' A k = A k := by
  obtain ⟨r, -, rfl⟩ := exists_events ha
  exact events_preimage h r k

open MeasureTheory

theorem measurableSet_differ {Ω : Type*} [MeasurableSpace Ω] {A B : ℕ → Set Ω}
    (hA : ∀ k, MeasurableSet (A k)) (hB : ∀ k, MeasurableSet (B k)) (J : Finset ℕ) :
    MeasurableSet (differ J A B) := by
  rw [show differ J A B = ⋃ k ∈ J, {ω | ¬ (ω ∈ A k ↔ ω ∈ B k)} by ext; simp [differ]]
  exact .iUnion fun k ↦ .iUnion fun _ ↦ ((hA k).iff (hB k)).compl

/-- The probability of error on a block is unchanged by moving all the spare
coordinates. Both the conditioning set and the comparison sequence are read off `d`. -/
theorem measure_differ_spare (hc : {ξ | ξ ∈ κ}.Countable) (hκ : κ ∈ V)
    (hd : IsInjection ZFSet.omega κ d) (hb : Coord V κ b) (hdb : ∀ i j, place d i ≠ b j)
    {A B : ℕ → Set (ZFSet.{u} → Bool)} (ha : A ∈ gen V (cyl (place d)))
    (hk : B ∈ gen V (cyl (place d))) {K : Set (ZFSet.{u} → Bool)} (hK : K = ⋂ i, B i)
    (hz : z ∈ outputs V κ) (J : Finset ℕ) :
    (ProbabilityTheory.cond coinMeasure K).real (differ J A (seqOf z)) =
      (ProbabilityTheory.cond coinMeasure K).real (differ J A (spare d b z)) := by
  have hkm : MeasurableSet K := hK ▸ .iInter (measurableSet_of_mem_gen hk)
  obtain ⟨π, hi, hfix, hπ⟩ := exists_spare hc (inj_of_output hκ hz) hd hb hdb
  let f := fun x : ZFSet.{u} → Bool ↦ x ∘ π
  have hfk : f ⁻¹' K = K := by
    rw [hK, preimage_iInter]
    exact congrArg iInter (funext (gen_preimage hfix hk))
  have hdif : f ⁻¹' differ J A (seqOf z) = differ J A (spare d b z) := by
    ext x
    refine exists_congr fun k ↦ and_congr_right fun _ ↦ not_congr ?_
    exact iff_congr (Set.ext_iff.mp (gen_preimage hfix ha k) x)
      (Set.ext_iff.mp (events_preimage hπ (pairSnd z) k) x)
  obtain ⟨_, -, hs⟩ := seqOf_mem hκ hz
  have hm := hkm.inter (measurableSet_differ (measurableSet_of_mem_gen ha)
    (measurableSet_of_mem_gen hs) J)
  rw [measureReal_def, measureReal_def, ProbabilityTheory.cond_apply hkm,
    ProbabilityTheory.cond_apply hkm]
  have he : coinMeasure (f ⁻¹' (K ∩ differ J A (seqOf z))) = _ :=
    (measurePreserving_comp hi).measure_preimage hm.nullMeasurableSet
  rw [preimage_inter, hfk, hdif] at he
  rw [he]

end TopologyByExample.RandomAutomorphisms
