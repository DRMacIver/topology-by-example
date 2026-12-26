/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EulerCorrection
public import TopologyByExample.Theorems.ProjectionNegative
import all TopologyByExample.Theorems.FiniteSumMarker
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Operators.Sum

/-!
# Euler characteristic and the homeomorphism fixed point property on sums

Use a marker with finite total rational homology and simply connected
compact CW complexes of positive and negative Euler characteristic.
Choose the corrections to avoid the Euler characteristic of the marker,
zero and one. This leaves both trivial first homology and the existence
of an H-space structure available as sum coordinates.

Alternatively use repeated copies of two fixed spaces of Euler characteristics
one and minus one, neither containing a clopen copy of the marker. This
allows aspherical corrections. A connected correction of nonzero Euler
characteristic automatically avoids a marker of characteristic zero.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.IndependentProjection.SumCoordinates

open CWComplexes

variable {ι : Type*} (p : SumCoordinates ι) (t : Finset ι)
  {M : Type} [TopologicalSpace M] [ConnectedSpace M]

private theorem correction {m z : ℤ} (em : HasEuler M m) (hm : z ≠ m) (ht : z < 0 ∨ 2 ≤ z)
    (neutral : ∀ (X : Type) [TopologicalSpace X] [Nontrivial X] [CWComplexSpace X]
      [CompactSpace X] [SimplyConnectedSpace X] [TorsionFreeHomologySpace X]
      [FinitelyManyOrbitsSpace X], ¬ RationallyAcyclicSpace X → ¬ EulerCharacteristicZeroSpace X →
      p.admissible X ∧ p.Fits t X) :
    ∃ (X : Type) (_ : TopologicalSpace X), Nonempty X ∧ p.admissible X ∧ p.Fits t X ∧
      MarkerAvoids M X ∧ HasEuler X z := by
  have h : ∃ (X : Type) (_ : TopologicalSpace X), FinitelyManyOrbitsSpace X ∧
      CWComplexSpace X ∧ CompactSpace X ∧
      SimplyConnectedSpace X ∧ TorsionFreeHomologySpace X ∧ HasEuler X z := by
    rcases ht with h | h
    · simpa only [show -(((-z - 1).toNat : ℕ) : ℤ) - 1 = z by omega] using
        negative_cw_orbits (-z - 1).toNat
    · simpa only [show (((z - 2).toNat : ℕ) : ℤ) + 2 = z by omega] using
        positive_cw_orbits (z - 2).toNat
  obtain ⟨X, tx, orb, cw, k, sc, tf, he⟩ := h
  have nr : ¬ RationallyAcyclicSpace X := by
    intro _
    have := he.unique (hasEuler_iff_over_rat.mpr HasEulerOver.of_acyclic)
    omega
  have nz : ¬ EulerCharacteristicZeroSpace X := by
    intro h
    have := he.unique (hasEuler_zero_iff.mpr h)
    omega
  have : Nontrivial X := by
    rcases subsingleton_or_nontrivial X with hs | hn
    · have : ContractibleSpace X := nonempty_subsingleton_contractible
      have := contractible_acyclic (X := X)
      exact (nr (acyclic_rationallyAcyclic (X := X))).elim
    · exact hn
  refine ⟨X, tx, inferInstance, (neutral X nr nz).1, (neutral X nr nz).2, ?_, he⟩
  apply MarkerAvoids.of_connected
  rintro ⟨e⟩
  exact hm (((hasEuler_iff_over_rat.mp he).of_homeomorph e).unique (hasEuler_iff_over_rat.mp em))

private def Corrections (M : Type) [TopologicalSpace M] : Prop :=
  ∀ {m z : ℤ}, HasEuler M m → z ≠ m → (z < 0 ∨ 2 ≤ z) →
    ∃ (X : Type) (_ : TopologicalSpace X), Nonempty X ∧ p.admissible X ∧
      p.Fits t X ∧ MarkerAvoids M X ∧ HasEuler X z

private theorem adjust [Nontrivial M] [HomeomorphismFixedPointProperty M]
    (rm : FiniteRationalHomology M) (hm : p.admissible M) (fit : p.Fits t M)
    (corrections : p.Corrections t M)
    (supply : ∀ i ∈ t, ¬ p.changed M i → ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ p.admissible X ∧ FiniteRationalHomology X ∧
        (ConnectedSpace X ∨ TotallyDisconnectedSpace X ∨ MarkerAvoids M X) ∧
        p.Fits t X ∧ p.changed X i) (z : ℤ) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Nonempty Y ∧ p.admissible Y ∧
      ¬ PreconnectedSpace Y ∧ HomeomorphismFixedPointProperty Y ∧
      HasEuler Y z ∧ ∀ i, p.changed Y i ↔ i ∈ t := by
  classical
  let C := fun (X : Type) [TopologicalSpace X] ↦
    p.admissible X ∧ FiniteRationalHomology X ∧ MarkerAvoids M X
  obtain ⟨m, em⟩ := exists_hasEuler_iff.mpr rm
  obtain ⟨B, tb, nb, ab, fb, mb, eb⟩ :=
    corrections (z := min m 0 - 1) em (by omega) (by omega)
  have hb : C B := ⟨ab, exists_hasEuler_iff.mp ⟨_, eb⟩, mb⟩
  let s := t.filter fun i ↦ ¬ p.changed M i
  have hs : ∀ i ∈ s, ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ C X ∧ p.Fits t X ∧ p.changed X i := by
    intro i hi
    obtain ⟨hit, neg⟩ := Finset.mem_filter.mp hi
    obtain ⟨X, tx, nx, ax, rx, h, fx, cx⟩ := supply i hit neg
    refine ⟨X, tx, nx, ⟨ax, rx, ?_⟩, fx, cx⟩
    rcases h with hc | hd | ha
    · apply MarkerAvoids.of_connected
      rintro ⟨e⟩
      exact neg ((p.invariant e i).mpr cx)
    · exact MarkerAvoids.of_totallyDisconnected
    · exact ha
  obtain ⟨X, tx, nx, ⟨ax, rx, mx⟩, fx, cx⟩ :=
    p.cover t C (fun _ _ h ↦ h.1) (fun X Y _ _ a b ↦ ⟨p.closed X Y a.1 b.1,
      sum_finiteRationalHomology_iff.mpr ⟨a.2.1, b.2.1⟩, a.2.2.sum b.2.2⟩) hb fb s hs
  obtain ⟨a, ea⟩ := exists_hasEuler_iff.mpr rx
  -- Put the positive correction above m and the negative one below m.
  let b := max m 0 + max (z - m - a - min m 0) 0 + 2
  obtain ⟨P, tp, np, ap, fp, mp, ep⟩ :=
    corrections (z := b) em (by unfold b; omega) (by unfold b; omega)
  obtain ⟨N, tn, nn, an, fn', mn, en⟩ :=
    corrections (z := z - m - a - b) em (by unfold b; omega) (by unfold b; omega)
  have ac := p.closed _ _ ap an
  have ay := p.closed _ _ ax ac
  refine ⟨M ⊕ (X ⊕ (P ⊕ N)), inferInstance, inferInstance, p.closed _ _ hm ay,
    not_preconnectedSpace_sum,
    HomeoGroups.sum_hfpp_of_left_of_inv (mx.sum (mp.sum mn)).invariant, ?_, fun i ↦ ?_⟩
  · convert em.sum (ea.sum (ep.sum en)) using 1
    omega
  · rw [p.sum_iff _ _ hm ay, p.sum_iff _ _ ax ac, p.sum_iff _ _ ap an]
    exact ⟨fun h ↦ h.elim (fit i) (fun g ↦ g.elim (fx i) (Or.rec (fp i) (fn' i))),
      fun h ↦ or_iff_not_imp_left.mpr fun hn ↦ Or.inl (cx i (Finset.mem_filter.mpr ⟨h, hn⟩))⟩

private theorem realise [Nontrivial M] [HomeomorphismFixedPointProperty M]
    (rm : FiniteRationalHomology M) (hm : p.admissible M) (fit : p.Fits t M)
    (corrections : p.Corrections t M)
    (supply : ∀ i ∈ t, ¬ p.changed M i → ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ p.admissible X ∧ FiniteRationalHomology X ∧
        (ConnectedSpace X ∨ TotallyDisconnectedSpace X ∨ MarkerAvoids M X) ∧
        p.Fits t X ∧ p.changed X i) (F E : Prop) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), ¬ PreconnectedSpace Y ∧
      (HomeomorphismFixedPointProperty Y ↔ F) ∧
      (EulerCharacteristicZeroSpace Y ↔ E) ∧ ∀ i, p.changed Y i ↔ i ∈ t := by
  classical
  obtain ⟨X, tx, nx, ax, dx, hx, ex, cx⟩ :=
    p.adjust t rm hm fit corrections supply (if E then 0 else 1)
  have e : EulerCharacteristicZeroSpace X ↔ E := by
    rw [← hasEuler_zero_iff]
    constructor
    · intro he
      by_contra hn
      exact one_ne_zero ((ite_eq_right hn).symm.trans (ex.unique he))
    · intro h
      rwa [ite_eq_left h] at ex
  by_cases h : F
  · exact ⟨X, tx, dx, iff_of_true hx h, e, cx⟩
  · refine ⟨X ⊕ X, inferInstance, not_preconnectedSpace_sum, iff_of_false (not_hfpp_double X) h,
      (euler_double_iff _).trans e, fun i ↦ ?_⟩
    rw [p.sum_iff _ _ ax ax, or_self, cx]

/-- Choose both the homeomorphism fixed point property and vanishing Euler
characteristic independently of all the sum coordinates. -/
theorem realise_marked_euler [Nontrivial M] [HomeomorphismFixedPointProperty M]
    (rm : FiniteRationalHomology M) (hm : p.admissible M) (fit : p.Fits t M)
    (neutral : ∀ (X : Type) [TopologicalSpace X] [Nontrivial X] [CWComplexSpace X]
      [CompactSpace X] [SimplyConnectedSpace X] [TorsionFreeHomologySpace X]
      [FinitelyManyOrbitsSpace X], ¬ RationallyAcyclicSpace X → ¬ EulerCharacteristicZeroSpace X →
      p.admissible X ∧ p.Fits t X)
    (supply : ∀ i ∈ t, ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ p.admissible X ∧ FiniteRationalHomology X ∧
        (ConnectedSpace X ∨ TotallyDisconnectedSpace X ∨ MarkerAvoids M X) ∧
        ¬ p.changed M i ∧ p.Fits t X ∧ p.changed X i) (F E : Prop) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), (HomeomorphismFixedPointProperty Y ↔ F) ∧
      (EulerCharacteristicZeroSpace Y ↔ E) ∧ ∀ i, p.changed Y i ↔ i ∈ t := by
  refine (p.realise t rm hm fit ?_ ?_ F E).imp fun _ h ↦ h.imp fun _ a ↦ a.2
  · intro m z em hm ht
    exact p.correction t em hm ht neutral
  · intro i hi _
    obtain ⟨X, tx, nx, ax, rx, h, -, fx, cx⟩ := supply i hi
    exact ⟨X, tx, nx, ax, rx, h, fx, cx⟩

/-- One neutral marker and one connected supplier for each sum coordinate realise every
assignment to the sum coordinates, the homeomorphism fixed point property and vanishing Euler
characteristic. So `n` sum coordinates give a full cube on `n + 2` properties. -/
theorem realise_marked_euler_of_basis [Finite ι] [Nontrivial M]
    [HomeomorphismFixedPointProperty M] (rm : FiniteRationalHomology M) (hm : p.admissible M)
    (nm : ∀ i, ¬ p.changed M i)
    (neutral : ∀ (X : Type) [TopologicalSpace X] [Nontrivial X] [CWComplexSpace X]
      [CompactSpace X] [SimplyConnectedSpace X] [TorsionFreeHomologySpace X]
      [FinitelyManyOrbitsSpace X], ¬ RationallyAcyclicSpace X → ¬ EulerCharacteristicZeroSpace X →
      p.admissible X ∧ ∀ i, ¬ p.changed X i)
    (supply : ∀ i, ∃ (X : Type) (_ : TopologicalSpace X), ConnectedSpace X ∧ p.admissible X ∧
      FiniteRationalHomology X ∧ ∀ j, p.changed X j ↔ j = i)
    (s : ι → Prop) (F E : Prop) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), (HomeomorphismFixedPointProperty Y ↔ F) ∧
      (EulerCharacteristicZeroSpace Y ↔ E) ∧ ∀ i, p.changed Y i ↔ s i := by
  classical
  let := Fintype.ofFinite ι
  obtain ⟨Y, tY, hF, hE, h⟩ := p.realise_marked_euler (Finset.univ.filter s) rm hm
    (fun i hi ↦ (nm i hi).elim)
    (fun X _ _ _ _ _ _ _ a b ↦ ⟨(neutral X a b).1, fun i hi ↦ ((neutral X a b).2 i hi).elim⟩)
    (fun i hi ↦ by
      obtain ⟨X, tX, c, a, r, h⟩ := supply i
      exact ⟨X, tX, inferInstance, a, r, Or.inl c, nm i, fun j hj ↦ (h j).mp hj ▸ hi,
        (h i).mpr rfl⟩)
    F E
  exact ⟨Y, tY, hF, hE, fun i ↦ by simpa using h i⟩

private theorem avoidCopies {X : Type} [TopologicalSpace X] (h : MarkerAvoids M X) (n : ℕ) :
    MarkerAvoids M (positiveCopies X n) := by
  induction n with
  | zero => exact h
  | succ n ih => exact ih.sum h

/-- Repeating two corrections that avoid the marker gives disconnected witnesses
for both Euler signs.
Only changes missing from the marker need a separate supplier. -/
theorem realise_marked_avoiding [Nontrivial M] [HomeomorphismFixedPointProperty M]
    {P N : Type} [TopologicalSpace P] [TopologicalSpace N] [Nonempty P] [Nonempty N]
    (rm : FiniteRationalHomology M) (hm : p.admissible M) (fit : p.Fits t M)
    (mp : MarkerAvoids M P) (mn : MarkerAvoids M N)
    (ep : HasEuler P 1) (en : HasEuler N (-1))
    (ap : p.admissible P) (fp : p.Fits t P) (an : p.admissible N) (fn' : p.Fits t N)
    (supply : ∀ i ∈ t, ¬ p.changed M i → ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ p.admissible X ∧ FiniteRationalHomology X ∧
        (ConnectedSpace X ∨ TotallyDisconnectedSpace X ∨ MarkerAvoids M X) ∧
        p.Fits t X ∧ p.changed X i) (F E : Prop) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), ¬ PreconnectedSpace Y ∧
      (HomeomorphismFixedPointProperty Y ↔ F) ∧
      (EulerCharacteristicZeroSpace Y ↔ E) ∧ ∀ i, p.changed Y i ↔ i ∈ t := by
  apply p.realise t rm hm fit _ supply F E
  intro _ z _ _ _
  obtain ⟨np, hp, cp⟩ := p.copies ap z.toNat
  obtain ⟨nn, hn, cn⟩ := p.copies an (-z).toNat
  refine ⟨positiveCopies P z.toNat ⊕ positiveCopies N (-z).toNat, inferInstance, inferInstance,
    p.closed _ _ hp hn, ?_, (avoidCopies mp _).sum (avoidCopies mn _), ?_⟩
  · intro i hi
    rw [p.sum_iff _ _ hp hn, cp i, cn i] at hi
    exact hi.elim (fp i) (fn' i)
  · have e := (ep.copies z.toNat).sum (en.copies (-z).toNat)
    rw [mul_one, mul_neg_one] at e
    convert e using 1
    omega

private theorem avoids_of_euler {X : Type} [TopologicalSpace X] [ConnectedSpace X]
    (em : HasEuler M 0) {z : ℤ} (ex : HasEuler X z) (hz : z ≠ 0) : MarkerAvoids M X := by
  apply MarkerAvoids.of_connected
  rintro ⟨e⟩
  exact hz (((hasEuler_iff_over_rat.mp ex).of_homeomorph e).unique (hasEuler_iff_over_rat.mp em))

/-- With a marker of Euler characteristic zero, two connected corrections of
characteristics one and minus one suffice. Both need only fit the requested signs. -/
theorem realise_marked_signed [Nontrivial M] [HomeomorphismFixedPointProperty M]
    {P N : Type} [TopologicalSpace P] [TopologicalSpace N] [ConnectedSpace P] [ConnectedSpace N]
    (em : HasEuler M 0) (hm : p.admissible M) (fit : p.Fits t M)
    (ep : HasEuler P 1) (en : HasEuler N (-1))
    (ap : p.admissible P) (fp : p.Fits t P) (an : p.admissible N) (fn' : p.Fits t N)
    (supply : ∀ i ∈ t, ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ p.admissible X ∧ FiniteRationalHomology X ∧
        (ConnectedSpace X ∨ TotallyDisconnectedSpace X ∨ MarkerAvoids M X) ∧
        ¬ p.changed M i ∧ p.Fits t X ∧ p.changed X i) (F E : Prop) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), (HomeomorphismFixedPointProperty Y ↔ F) ∧
      (EulerCharacteristicZeroSpace Y ↔ E) ∧ ∀ i, p.changed Y i ↔ i ∈ t := by
  refine (p.realise_marked_avoiding t (exists_hasEuler_iff.mp ⟨_, em⟩) hm fit
    (avoids_of_euler em ep (by decide)) (avoids_of_euler em en (by decide))
    ep en ap fp an fn' ?_ F E).imp fun _ h ↦ h.imp fun _ a ↦ a.2
  intro i hi _
  obtain ⟨X, tx, nx, ax, rx, h, -, fx, cx⟩ := supply i hi
  exact ⟨X, tx, nx, ax, rx, h, fx, cx⟩

end TopologyByExample.IndependentProjection.SumCoordinates
