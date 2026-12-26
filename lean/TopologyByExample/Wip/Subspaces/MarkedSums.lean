/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedEuler
import all TopologyByExample.Theorems.MarkedEuler
import all TopologyByExample.Theorems.FiniteSumMarker

/-!
# Nested marked sums

Use a connected marker M and the Euler corrections of the single-space construction.
For each finite set of changes and each integer there is a nonempty sum avoiding clopen
copies of M with that change set and that Euler characteristic. Add M once to force
the homeomorphism fixed point property, or double a space to make the property fail.

This permits independent choices of the two extra signs on both sides of a proper
clopen inclusion. The change set of the subspace can be any subset of the ambient
change set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Function Topology

namespace TopologyByExample.IndependentProjection.SumCoordinates

open CWComplexes

variable {ι : Type*} (p : SumCoordinates ι)
  {M : Type} [TopologicalSpace M] [ConnectedSpace M] [Nontrivial M]

private def Blocks (M : Type) [TopologicalSpace M] : Prop :=
  ∀ (s : Finset ι) (z : ℤ), ∃ (B : Type) (_ : TopologicalSpace B),
    Nonempty B ∧ p.admissible B ∧ MarkerAvoids M B ∧ HasEuler B z ∧
      ∀ i, p.changed B i ↔ i ∈ s

private theorem blocks_of_basis {m : ℤ} (em : HasEuler M m) (nm : ∀ i, ¬ p.changed M i)
    (neutral : ∀ (X : Type) [TopologicalSpace X] [Nontrivial X] [CWComplexSpace X]
      [CompactSpace X] [SimplyConnectedSpace X] [TorsionFreeHomologySpace X]
      [FinitelyManyOrbitsSpace X], ¬ RationallyAcyclicSpace X → ¬ EulerCharacteristicZeroSpace X →
      p.admissible X ∧ ∀ i, ¬ p.changed X i)
    (supply : ∀ i, ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ p.admissible X ∧ FiniteRationalHomology X ∧
        (ConnectedSpace X ∨ TotallyDisconnectedSpace X ∨ MarkerAvoids M X) ∧
        ∀ j, p.changed X j ↔ j = i) :
    p.Blocks M := by
  intro s z
  have correct (b : ℤ) (h : b ≠ m) (h' : b < 0 ∨ 2 ≤ b) :=
    p.correction s em h h' fun X _ _ _ _ _ _ _ u v ↦
      ⟨(neutral X u v).1, fun i hi ↦ ((neutral X u v).2 i hi).elim⟩
  let C := fun (X : Type) [TopologicalSpace X] ↦
    p.admissible X ∧ FiniteRationalHomology X ∧ MarkerAvoids M X
  have supplies : ∀ i ∈ s, ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ C X ∧ p.Fits s X ∧ p.changed X i := by
    intro i hi
    obtain ⟨X, tx, nx, ax, rx, h, c⟩ := supply i
    refine ⟨X, tx, nx, ⟨ax, rx, ?_⟩, fun j hj ↦ (c j).mp hj ▸ hi, (c i).mpr rfl⟩
    rcases h with hc | hd | ha
    · apply MarkerAvoids.of_connected
      rintro ⟨e⟩
      exact nm i ((p.invariant e i).mpr ((c i).mpr rfl))
    · exact MarkerAvoids.of_totallyDisconnected
    · exact ha
  -- Start with a neutral, nonempty block even when no change is requested.
  obtain ⟨B, tb, nb, ab, fb, mb, eb⟩ := correct (min m 0 - 1) (by omega) (by omega)
  have hb : C B := ⟨ab, exists_hasEuler_iff.mp ⟨_, eb⟩, mb⟩
  obtain ⟨X, tx, nx, ⟨ax, rx, mx⟩, fx, cx⟩ :=
    p.cover s C (fun _ _ h ↦ h.1) (fun X Y _ _ a b ↦ ⟨p.closed X Y a.1 b.1,
      sum_finiteRationalHomology_iff.mpr ⟨a.2.1, b.2.1⟩, a.2.2.sum b.2.2⟩) hb fb s supplies
  obtain ⟨a, ea⟩ := exists_hasEuler_iff.mpr rx
  let b := max m 0 + max (z - a - min m 0) 0 + 2
  obtain ⟨P, tp, np, ap, fp, mp, ep⟩ := correct b (by unfold b; omega) (by unfold b; omega)
  obtain ⟨N, tn, nn, an, fn', mn, en⟩ :=
    correct (z - a - b) (by unfold b; omega) (by unfold b; omega)
  refine ⟨X ⊕ (P ⊕ N), inferInstance, inferInstance, p.closed _ _ ax (p.closed _ _ ap an),
    mx.sum (mp.sum mn), ?_, fun i ↦ ?_⟩
  · convert ea.sum (ep.sum en) using 1
    omega
  rw [p.sum_iff _ _ ax (p.closed _ _ ap an), p.sum_iff _ _ ap an]
  exact ⟨fun h ↦ h.elim (fx i) (Or.rec (fp i) (fn' i)), fun h ↦ Or.inl (cx i h)⟩

variable {Y X : Type} [TopologicalSpace Y] [TopologicalSpace X]

private def Inside (Y X : Type) [TopologicalSpace Y] [TopologicalSpace X] : Prop :=
  ∃ f : Y → X, IsOpenEmbedding f ∧ IsClosedEmbedding f ∧ ¬ Surjective f

private theorem Inside.comp {Z : Type} [TopologicalSpace Z] (h : Inside Y X)
    {g : X → Z} (ho : IsOpenEmbedding g) (hc : IsClosedEmbedding g) : Inside Y Z := by
  obtain ⟨f, hfo, hfc, hn⟩ := h
  exact ⟨g ∘ f, ho.comp hfo, hc.comp hfc, fun hs ↦ hn (hs.of_comp_left ho.injective)⟩

private theorem left (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z] [Nonempty Z] :
    Inside Y (Y ⊕ Z) := by
  refine ⟨Sum.inl, .inl, .inl, fun hs ↦ ?_⟩
  obtain ⟨z⟩ := ‹Nonempty Z›
  obtain ⟨_, h⟩ := hs (.inr z)
  cases h

private theorem zero_iff (E : Prop) [Decidable E] (h : HasEuler X (if E then 0 else 1)) :
    EulerCharacteristicZeroSpace X ↔ E := by
  rw [← hasEuler_zero_iff]
  constructor
  · intro he
    by_contra hn
    exact one_ne_zero ((ite_eq_right hn).symm.trans (h.unique he))
  · intro he
    rwa [ite_eq_left he] at h

variable [HomeomorphismFixedPointProperty M]

private theorem extend {s t : Finset ι} (hst : s ⊆ t) (blocks : p.Blocks M)
    {m : ℤ} (em : HasEuler M m) (am : p.admissible M) (nm : ∀ i, ¬ p.changed M i)
    {C : Type} [TopologicalSpace C] [Nonempty C] (ac : p.admissible C) (mc : MarkerAvoids M C)
    {c : ℤ} (ec : HasEuler C c) (cc : ∀ i, p.changed C i ↔ i ∈ s)
    (inside : ∀ (B : Type) [TopologicalSpace B] [Nonempty B], Inside Y (M ⊕ (C ⊕ B)))
    (F E : Prop) :
    ∃ (X : Type) (_ : TopologicalSpace X), Inside Y X ∧
      (HomeomorphismFixedPointProperty X ↔ F) ∧ (EulerCharacteristicZeroSpace X ↔ E) ∧
      ∀ i, p.changed X i ↔ i ∈ t := by
  classical
  obtain ⟨B, tb, nb, ab, mb, eb, cb⟩ := blocks t ((if E then 0 else 1) - m - c)
  have e : HasEuler (M ⊕ (C ⊕ B)) (if E then 0 else 1) := by
    convert em.sum (ec.sum eb) using 1
    omega
  have a := p.closed _ _ am (p.closed _ _ ac ab)
  have changed (i : ι) : p.changed (M ⊕ (C ⊕ B)) i ↔ i ∈ t := by
    rw [p.sum_iff _ _ am (p.closed _ _ ac ab), p.sum_iff _ _ ac ab, cc, cb]
    exact ⟨fun h ↦ h.elim (fun h ↦ (nm i h).elim) (Or.rec (fun h ↦ hst h) id),
      fun h ↦ Or.inr (Or.inr h)⟩
  by_cases hf : F
  · exact ⟨_, _, inside B, iff_of_true
      (HomeoGroups.sum_hfpp_of_left_of_inv (mc.sum mb).invariant) hf, zero_iff E e, changed⟩
  · let Z := M ⊕ (C ⊕ B)
    refine ⟨Z ⊕ Z, inferInstance, (inside B).comp .inl .inl,
      iff_of_false (not_hfpp_double Z) hf, (euler_double_iff _).trans (zero_iff E e), fun i ↦ ?_⟩
    rw [p.sum_iff _ _ a a, or_self, changed]

/-- In a marked Euler cube any two nested change sets occur on a proper clopen
inclusion, with all four extra signs independently prescribed. -/
public theorem realise_inclusion {s t : Finset ι} (hst : s ⊆ t)
    (rm : FiniteRationalHomology M) (am : p.admissible M) (nm : ∀ i, ¬ p.changed M i)
    (neutral : ∀ (X : Type) [TopologicalSpace X] [Nontrivial X] [CWComplexSpace X]
      [CompactSpace X] [SimplyConnectedSpace X] [TorsionFreeHomologySpace X]
      [FinitelyManyOrbitsSpace X], ¬ RationallyAcyclicSpace X → ¬ EulerCharacteristicZeroSpace X →
      p.admissible X ∧ ∀ i, ¬ p.changed X i)
    (supply : ∀ i, ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ p.admissible X ∧ FiniteRationalHomology X ∧
        (ConnectedSpace X ∨ TotallyDisconnectedSpace X ∨ MarkerAvoids M X) ∧
        ∀ j, p.changed X j ↔ j = i)
    (Fy Ey Fx Ex : Prop) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (X : Type) (_ : TopologicalSpace X) (f : Y → X),
      Nonempty Y ∧ IsOpenEmbedding f ∧ IsClosedEmbedding f ∧ ¬ Surjective f ∧
      (HomeomorphismFixedPointProperty Y ↔ Fy) ∧ (EulerCharacteristicZeroSpace Y ↔ Ey) ∧
      (HomeomorphismFixedPointProperty X ↔ Fx) ∧ (EulerCharacteristicZeroSpace X ↔ Ex) ∧
      (∀ i, p.changed Y i ↔ i ∈ s) ∧ ∀ i, p.changed X i ↔ i ∈ t := by
  classical
  obtain ⟨m, em⟩ := exists_hasEuler_iff.mpr rm
  have blocks := p.blocks_of_basis em nm neutral supply
  by_cases hf : Fy
  · obtain ⟨D, td, nd, ad, md, ed, cd⟩ := blocks s ((if Ey then 0 else 1) - m)
    have e : HasEuler (M ⊕ D) (if Ey then 0 else 1) := by
      convert em.sum ed using 1
      omega
    have inside (B : Type) [TopologicalSpace B] [Nonempty B] : Inside (M ⊕ D) (M ⊕ (D ⊕ B)) :=
      (left _ B).comp (Homeomorph.sumAssoc M D B).isOpenEmbedding
        (Homeomorph.sumAssoc M D B).isClosedEmbedding
    obtain ⟨X, tx, ⟨f, ho, hc, hn⟩, fx, ex, cx⟩ :=
      p.extend hst blocks em am nm ad md ed cd inside Fx Ex
    refine ⟨M ⊕ D, inferInstance, X, tx, f, inferInstance, ho, hc, hn,
      iff_of_true (HomeoGroups.sum_hfpp_of_left_of_inv md.invariant) hf,
      zero_iff Ey e, fx, ex, fun i ↦ ?_, cx⟩
    rw [p.sum_iff _ _ am ad, or_iff_right (nm i), cd]
  · obtain ⟨D, td, nd, ad, md, ed, cd⟩ := blocks s (if Ey then 0 else 1)
    have inside (B : Type) [TopologicalSpace B] [Nonempty B] :
        Inside (D ⊕ D) (M ⊕ ((D ⊕ D) ⊕ B)) := (left _ B).comp .inr .inr
    have c (i : ι) : p.changed (D ⊕ D) i ↔ i ∈ s := by
      rw [p.sum_iff _ _ ad ad, or_self, cd]
    obtain ⟨X, tx, ⟨f, ho, hc, hn⟩, fx, ex, cx⟩ :=
      p.extend hst blocks em am nm (p.closed _ _ ad ad) (md.sum md) (ed.sum ed) c inside Fx Ex
    exact ⟨D ⊕ D, inferInstance, X, tx, f, inferInstance, ho, hc, hn,
      iff_of_false (not_hfpp_double D) hf, (euler_double_iff D).trans (zero_iff Ey ed),
      fx, ex, c, cx⟩

end TopologyByExample.IndependentProjection.SumCoordinates
