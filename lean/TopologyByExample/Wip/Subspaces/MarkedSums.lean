/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedEuler
public import TopologyByExample.Wip.Subspaces.Placement
import all TopologyByExample.Theorems.MarkedEuler
import all TopologyByExample.Theorems.FiniteSumMarker

/-!
# Marked sums for pairs of spaces

Use a connected marker M and the Euler corrections of the single-space construction.
For each finite set of changes and each integer there is a nonempty sum avoiding clopen
copies of M with that change set and that Euler characteristic. Add M once to force
the homeomorphism fixed point property, or double a space to make the property fail.

This permits independent choices of the two extra signs on both sides of a
proper inclusion. Shared changes are realised on clopen summands. Each change
needed only in the subspace is supplied by a further embedding. One initial
pair controls the exact openness, closedness and local closedness of the image.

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

variable {Y X : Type} [TopologicalSpace Y] [TopologicalSpace X] {q : Placement}

/-- A summand that can be used without changing any coordinate outside the requested set. -/
@[expose] public def Piece (M : Type) [TopologicalSpace M] (s : Finset ι)
    (A : Type) [TopologicalSpace A] : Prop :=
  p.admissible A ∧ FiniteRationalHomology A ∧ MarkerAvoids M A ∧
    ∀ i, p.changed A i → i ∈ s

omit [Nontrivial M] in
private theorem piece_sum [Nonempty Y] [Nonempty X] {s : Finset ι}
    (hy : p.Piece M s Y) (hx : p.Piece M s X) :
    p.Piece M s (Y ⊕ X) := by
  refine ⟨p.closed _ _ hy.1 hx.1, sum_finiteRationalHomology_iff.mpr ⟨hy.2.1, hx.2.1⟩,
    hy.2.2.1.sum hx.2.2.1, fun i hi ↦ ?_⟩
  exact ((p.sum_iff _ _ hy.1 hx.1 i).mp hi).elim (hy.2.2.2 i) (hx.2.2.2 i)

/-- A pair of summands realising the changes in `u` on the subspace side. When `exactSigns`
is true it supplies the exact image signs, otherwise only the required positive ones. -/
@[expose] public def Pair (M : Type) [TopologicalSpace M] (q : Placement) (exactSigns : Bool)
    (s t u : Finset ι) : Prop :=
  ∃ (A : Type) (_ : TopologicalSpace A) (B : Type) (_ : TopologicalSpace B) (f : A → B),
    Nonempty A ∧ Nonempty B ∧ (if exactSigns then q.Matches f else q.Allows f) ∧
      p.Piece M s A ∧ p.Piece M t B ∧ ∀ i ∈ u, p.changed A i

omit [Nontrivial M] in
private theorem collect [DecidableEq ι] {s t u : Finset ι}
    (seed : p.Pair M q true s t ∅)
    (extra : ∀ i ∈ u, p.Pair M q false s t {i}) : p.Pair M q true s t u := by
  induction u using Finset.induction_on with
  | empty => exact seed
  | @insert i u _ ih =>
    obtain ⟨A, ta, B, tb, f, na, nb, hf, ha, hb, hc⟩ :=
      ih fun j hj ↦ extra j (Finset.mem_insert_of_mem hj)
    obtain ⟨C, tc, D, td, g, nc, nd, hg, hd, he, hi⟩ := extra i (Finset.mem_insert_self _ _)
    change q.Matches f at hf
    change q.Allows g at hg
    refine ⟨A ⊕ C, inferInstance, B ⊕ D, inferInstance, _, inferInstance, inferInstance, hf.sum hg,
      p.piece_sum ha hd, p.piece_sum hb he, fun j hj ↦ ?_⟩
    rw [p.sum_iff _ _ ha.1 hd.1]
    rcases Finset.mem_insert.mp hj with rfl | hj
    · exact Or.inr (hi _ (Finset.mem_singleton_self _))
    exact Or.inl (hc j hj)

private def Inside (q : Placement) (Y X : Type) [TopologicalSpace Y] [TopologicalSpace X] : Prop :=
  ∃ f : Y → X, q.Matches f ∧ ¬ Surjective f

private theorem Inside.comp {Z : Type} [TopologicalSpace Z] (h : Inside q Y X)
    {g : X → Z} (ho : IsOpenEmbedding g) (hc : IsClosedEmbedding g) : Inside q Y Z := by
  obtain ⟨f, hf, hn⟩ := h
  exact ⟨g ∘ f, hf.comp ho hc, fun hs ↦ hn (hs.of_comp_left ho.injective)⟩

private theorem left {f : Y → X} (hf : q.Matches f) (Z : Type) [TopologicalSpace Z] [Nonempty Z] :
    Inside q Y (X ⊕ Z) := by
  refine ⟨Sum.inl ∘ f, hf.comp .inl .inl, fun hs ↦ ?_⟩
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

private theorem extend {t : Finset ι} (blocks : p.Blocks M)
    {m : ℤ} (em : HasEuler M m) (am : p.admissible M) (nm : ∀ i, ¬ p.changed M i)
    {C : Type} [TopologicalSpace C] [Nonempty C] (ac : p.admissible C) (mc : MarkerAvoids M C)
    {c : ℤ} (ec : HasEuler C c) (cc : ∀ i, p.changed C i → i ∈ t)
    (inside : ∀ (B : Type) [TopologicalSpace B] [Nonempty B], Inside q Y (M ⊕ (C ⊕ B)))
    (F E : Prop) :
    ∃ (X : Type) (_ : TopologicalSpace X), Inside q Y X ∧
      (HomeomorphismFixedPointProperty X ↔ F) ∧ (EulerCharacteristicZeroSpace X ↔ E) ∧
      ∀ i, p.changed X i ↔ i ∈ t := by
  classical
  obtain ⟨B, tb, nb, ab, mb, eb, cb⟩ := blocks t ((if E then 0 else 1) - m - c)
  have e : HasEuler (M ⊕ (C ⊕ B)) (if E then 0 else 1) := by
    convert em.sum (ec.sum eb) using 1
    omega
  have a := p.closed _ _ am (p.closed _ _ ac ab)
  have changed (i : ι) : p.changed (M ⊕ (C ⊕ B)) i ↔ i ∈ t := by
    rw [p.sum_iff _ _ am (p.closed _ _ ac ab), p.sum_iff _ _ ac ab, cb]
    exact ⟨fun h ↦ h.elim (fun h ↦ (nm i h).elim) (Or.rec (cc i) id),
      fun h ↦ Or.inr (Or.inr h)⟩
  by_cases hf : F
  · exact ⟨_, _, inside B, iff_of_true
      (HomeoGroups.sum_hfpp_of_left_of_inv (mc.sum mb).invariant) hf, zero_iff E e, changed⟩
  · let Z := M ⊕ (C ⊕ B)
    refine ⟨Z ⊕ Z, inferInstance, (inside B).comp .inl .inl,
      iff_of_false (not_hfpp_double Z) hf, (euler_double_iff _).trans (zero_iff E e), fun i ↦ ?_⟩
    rw [p.sum_iff _ _ a a, or_self, changed]

/-- Each change needed in the subspace alone can be supplied by its own pair.
The two fixed point signs and the two Euler signs are independent of those choices. -/
public theorem realise_pairs [DecidableEq ι] {s t : Finset ι}
    (seed : p.Pair M q true s t ∅)
    (extra : ∀ i ∈ s \ t, p.Pair M q false s t {i})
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
      Nonempty Y ∧ q.Matches f ∧ ¬ Surjective f ∧
      (HomeomorphismFixedPointProperty Y ↔ Fy) ∧ (EulerCharacteristicZeroSpace Y ↔ Ey) ∧
      (HomeomorphismFixedPointProperty X ↔ Fx) ∧ (EulerCharacteristicZeroSpace X ↔ Ex) ∧
      (∀ i, p.changed Y i ↔ i ∈ s) ∧ ∀ i, p.changed X i ↔ i ∈ t := by
  classical
  obtain ⟨m, em⟩ := exists_hasEuler_iff.mpr rm
  have blocks := p.blocks_of_basis em nm neutral supply
  obtain ⟨A, ta, B, tb, f, na, nb, hm, ha, hb, hu⟩ := p.collect seed extra
  change q.Matches f at hm
  obtain ⟨a, ea⟩ := exists_hasEuler_iff.mpr ha.2.1
  obtain ⟨b, eb⟩ := exists_hasEuler_iff.mpr hb.2.1
  obtain ⟨D, td, nd, ad, md, ed, cd⟩ :=
    blocks (s ∩ t) ((if Ey then 0 else 1) - (if Fy then m else 0) - a)
  let C := A ⊕ D
  let J := B ⊕ D
  let g : C → J := Sum.map f id
  have mg : q.Matches g := hm.sum (.of_clopen .id .id)
  have ac : p.admissible C := p.closed _ _ ha.1 ad
  have mc : MarkerAvoids M C := ha.2.2.1.sum md
  have aj : p.admissible J := p.closed _ _ hb.1 ad
  have mj : MarkerAvoids M J := hb.2.2.1.sum md
  have cj (i : ι) (hi : p.changed J i) : i ∈ t := by
    rcases (p.sum_iff _ _ hb.1 ad i).mp hi with h | h
    · exact hb.2.2.2 i h
    exact (Finset.mem_inter.mp ((cd i).mp h)).2
  have cc (i : ι) : p.changed C i ↔ i ∈ s := by
    unfold C
    rw [p.sum_iff _ _ ha.1 ad, cd, Finset.mem_inter]
    refine ⟨fun h ↦ h.elim (ha.2.2.2 i) And.left, fun hs ↦ ?_⟩
    by_cases ht : i ∈ t
    · exact Or.inr ⟨hs, ht⟩
    exact Or.inl (hu i (Finset.mem_sdiff.mpr ⟨hs, ht⟩))
  by_cases hf : Fy
  · have e : HasEuler (M ⊕ C) (if Ey then 0 else 1) := by
      rw [ite_eq_left hf] at ed
      convert em.sum (ea.sum ed) using 1
      omega
    have inside (Z : Type) [TopologicalSpace Z] [Nonempty Z] :
        Inside q (M ⊕ C) (M ⊕ (J ⊕ Z)) :=
      (left ((Placement.Allows.of_clopen (.id (X := M)) .id).sum mg) Z).comp
        (Homeomorph.sumAssoc M J Z).isOpenEmbedding (Homeomorph.sumAssoc M J Z).isClosedEmbedding
    obtain ⟨X, tx, ⟨k, hk, hn⟩, fx, ex, cx⟩ :=
      p.extend blocks em am nm aj mj (eb.sum ed) cj inside Fx Ex
    refine ⟨M ⊕ C, inferInstance, X, tx, k, inferInstance, hk, hn,
      iff_of_true (HomeoGroups.sum_hfpp_of_left_of_inv mc.invariant) hf,
      zero_iff Ey e, fx, ex, fun i ↦ ?_, cx⟩
    rw [p.sum_iff _ _ am ac, or_iff_right (nm i), cc]
  · have e : HasEuler C (if Ey then 0 else 1) := by
      rw [ite_eq_right hf] at ed
      convert ea.sum ed using 1
      omega
    have inside (Z : Type) [TopologicalSpace Z] [Nonempty Z] :
        Inside q (C ⊕ C) (M ⊕ ((J ⊕ J) ⊕ Z)) := (left (mg.sum mg.allows) Z).comp .inr .inr
    have c (i : ι) : p.changed (C ⊕ C) i ↔ i ∈ s := by
      rw [p.sum_iff _ _ ac ac, or_self, cc]
    have j (i : ι) (h : p.changed (J ⊕ J) i) : i ∈ t := by
      rw [p.sum_iff _ _ aj aj, or_self] at h
      exact cj i h
    obtain ⟨X, tx, ⟨k, hk, hn⟩, fx, ex, cx⟩ :=
      p.extend blocks em am nm (p.closed _ _ aj aj) (mj.sum mj)
        ((eb.sum ed).sum (eb.sum ed)) j inside Fx Ex
    exact ⟨C ⊕ C, inferInstance, X, tx, k, inferInstance, hk, hn,
      iff_of_false (not_hfpp_double C) hf, (euler_double_iff C).trans (zero_iff Ey e),
      fx, ex, c, cx⟩

end TopologyByExample.IndependentProjection.SumCoordinates
