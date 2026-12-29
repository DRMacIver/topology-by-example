/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Slalom
import all TopologyByExample.OpenProblems.Resolved.CellularCoarseCH
import all TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart04

/-!
# Small cellular coarse structures from slaloms

Each slalom schedules countably many requests for edges in finite sets. Choosing the
endpoints in suitably large sets leaves enough room to avoid the classes of previous finite
joins. Thus one matching can witness failure of discreteness for all infinite sets whose
associated sequence is captured by the same slalom.

The recursion on countable ordinals adapts Deklan Webster's proof in CellularCoarseCH.

The original proof was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster. This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.CoarseSlaloms

noncomputable section

open QagtPartQ3 ConeSpaces CellularCoarseCH

private def entry (B : Finset ℕ) (k : ℕ) : ℕ :=
  if h : k < B.card then (B.equivFin.symm ⟨k, h⟩).val else 0

private theorem exists_entry {B : Finset ℕ} {y : ℕ} (hy : y ∈ B) :
    ∃ k < B.card, entry B k = y := by
  refine ⟨(B.equivFin ⟨y, hy⟩).val, (B.equivFin ⟨y, hy⟩).isLt, ?_⟩
  simp only [entry, Fin.isLt, ↓reduceDIte, Fin.eta, Equiv.symm_apply_apply]

/-- Each uniformly finite relation is covered by an initial segment of a common sequence
of functions. -/
private theorem enumerate {I : Type} [Countable I] (R : I → RelN) (hr : ∀ i, Good (R i)) :
    ∃ g : ℕ → ℕ → ℕ, ∀ i, ∃ b, ∀ x y, (x, y) ∈ R i → ∃ l < b, g l x = y := by
  obtain ⟨e⟩ := nonempty_embedding_nat (I × ℕ)
  let B (i : I) (x : ℕ) := ((hr i).2.choose_spec x).1.toFinset
  let G (p : I × ℕ) (x : ℕ) := entry (B p.1 x) p.2
  refine ⟨Function.extend e G 0, fun i => ?_⟩
  let c := (hr i).2.choose
  refine ⟨(Finset.range c).sup (fun k => e (i, k)) + 1, fun x y hxy => ?_⟩
  have hy : y ∈ B i x := (Set.Finite.mem_toFinset _).mpr hxy
  obtain ⟨k, hk, he⟩ := exists_entry hy
  have hb : (B i x).card ≤ c :=
    (ncard_eq_toFinset_card _ ((hr i).2.choose_spec x).1).symm.le.trans
      ((hr i).2.choose_spec x).2.1
  refine ⟨e (i, k), Nat.lt_succ_of_le (Finset.le_sup
    (f := fun k => e (i, k)) (Finset.mem_range.mpr (hk.trans_le hb))), ?_⟩
  rw [e.injective.extend_apply]
  exact he

private def bound (m : ℕ) := Fintype.card (Fin m × Option (Fin m))

/-- Sparse endpoints exist even when only a bounded number of choices is available. -/
private theorem finiteSparse {I : Type} [Countable I] (R : I → RelN) (hr : ∀ i, Good (R i))
    (A : ℕ → Finset ℕ) (ha : ∀ m, bound m < (A m).card) :
    ∃ f : ℕ → ℕ, Function.Injective f ∧ (∀ m, f m ∈ A m) ∧
      ∀ i, ∃ b : ℕ, ∀ m ≥ b, ∀ n ≥ b, m ≠ n → (f m, f n) ∉ R i := by
  obtain ⟨g, hg⟩ := enumerate R hr
  let bad (m : ℕ) (p : ∀ j < m, ℕ) (u : Fin m × Option (Fin m)) :=
    let x := p u.1 u.1.isLt
    match u.2 with
    | none => x
    | some l => g l x
  have free (m : ℕ) (p : ∀ j < m, ℕ) :
      ∃ x ∈ A m, x ∉ Finset.univ.image (bad m p) :=
    Finset.exists_mem_notMem_of_card_lt_card
      ((Finset.card_image_le.trans_eq Finset.card_univ).trans_lt (ha m))
  let f : ℕ → ℕ := WellFoundedLT.fix fun m p => (free m p).choose
  have spec (m : ℕ) :
      f m ∈ A m ∧ ∀ j < m, f j ≠ f m ∧ ∀ l < m, g l (f j) ≠ f m := by
    have he : f m = (free m fun j _ => f j).choose := by
      conv_lhs => unfold f
      rw [WellFoundedLT.fix_eq]
    rw [he]
    obtain ⟨hm, h⟩ := (free m fun j _ => f j).choose_spec
    refine ⟨hm, fun j hj => ⟨fun h' => h ?_, fun l hl h' => h ?_⟩⟩
    · exact Finset.mem_image.mpr ⟨(⟨j, hj⟩, none), Finset.mem_univ _, h'⟩
    · exact Finset.mem_image.mpr ⟨(⟨j, hj⟩, some ⟨l, hl⟩), Finset.mem_univ _, h'⟩
  refine ⟨f, ?_, fun m => (spec m).1, fun i => ?_⟩
  · intro m n e
    exact le_antisymm (le_of_not_gt fun h => ((spec m).2 n h).1 e.symm)
      (le_of_not_gt fun h => ((spec n).2 m h).1 e)
  · obtain ⟨b, hb⟩ := hg i
    refine ⟨b, fun m hm n hn h h' => ?_⟩
    rcases lt_or_gt_of_ne h with hlt | hlt
    · obtain ⟨l, hl, he⟩ := hb _ _ h'
      exact ((spec n).2 m hlt).2 l (hl.trans_le hn) he
    · obtain ⟨l, hl, he⟩ := hb _ _ ((hr i).1.2.1 _ _ h')
      exact ((spec m).2 n hlt).2 l (hl.trans_le hm) he

private def quota (n : ℕ) : ℕ :=
  (Finset.range (n+1)).sup fun k =>
    max (bound (2 * Nat.pair n k)) (bound (2 * Nat.pair n k + 1))

private def Large (A : ℕ → Finset ℕ) : Prop := ∀ m, bound m < (A m).card

private def Captures (A : ℕ → Finset ℕ) (X : Set ℕ) : Prop :=
  ∀ b : ℕ, ∃ j ≥ b, (↑(A (2*j)) : Set ℕ) ⊆ X ∧ (↑(A (2*j+1)) : Set ℕ) ⊆ X

/-- There is a list of ω₁ many prescriptions for the successive endpoints. Every
infinite set contains both prescribed sets for arbitrarily late pairs for some list. -/
private theorem lists (h : SlalomProperty) :
    ∃ A : OmegaOne → ℕ → Finset ℕ, (∀ i, Large (A i)) ∧
      ∀ X : Set ℕ, X.Infinite → ∃ i, Captures (A i) X := by
  obtain ⟨S, hs, hl⟩ := h
  obtain ⟨e⟩ := nonempty_embedding_nat (Finset ℕ)
  let T (i : OmegaOne) (j : ℕ) := Function.invFun e
    (entry (S i (Nat.unpair j).1) (Nat.unpair j).2)
  let A (i : OmegaOne) (m : ℕ) :=
    if bound m < (T i (m / 2)).card then T i (m / 2) else Finset.range (bound m + 1)
  refine ⟨A, fun i m => ?_, fun X hX => ?_⟩
  · unfold A
    split
    · assumption
    simp
  choose B hB hc using fun n => hX.exists_subset_card_eq (quota n + 1)
  obtain ⟨i, hi⟩ := hl (fun n => e (B n))
  refine ⟨i, fun b => ?_⟩
  obtain ⟨n, hn, hn'⟩ := (hi.and (eventually_ge_atTop b)).exists
  obtain ⟨k, hk, he⟩ := exists_entry hn
  have ht : T i (Nat.pair n k) = B n := by
    simp only [T, Nat.unpair_pair, he, Function.leftInverse_invFun e.injective _]
  have hq : max (bound (2 * Nat.pair n k)) (bound (2 * Nat.pair n k + 1)) ≤ quota n :=
    Finset.le_sup (f := fun k => max (bound (2 * Nat.pair n k))
      (bound (2 * Nat.pair n k + 1))) (Finset.mem_range.mpr (hk.trans_le (hs i n)))
  have sub (m : ℕ) (hm : m / 2 = Nat.pair n k) (hle : bound m ≤ quota n) :
      (↑(A i m) : Set ℕ) ⊆ X := by
    have hlt : bound m < (B n).card := by rw [hc]; exact Nat.lt_succ_of_le hle
    unfold A
    rw [hm, ht, ite_eq_left hlt]
    exact hB n
  exact ⟨Nat.pair n k, hn'.trans (Nat.left_le_pair _ _),
    sub _ (by omega) ((le_max_left _ _).trans hq),
    sub _ (by omega) ((le_max_right _ _).trans hq)⟩

private def Responds (A : ℕ → Finset ℕ) (p : ℕ × ℕ) (M : RelN) : Prop :=
  p ∈ M ∧ ∀ X, Captures A X → ¬ IsEDiscreteNat M X

private theorem respond {I : Type} [Countable I] (R : I → RelN) (A : ℕ → Finset ℕ)
    (ha : Large A) (p : ℕ × ℕ) :
    ∃ M : RelN, Responds A p M ∧ ∀ i, Good (R i) →
      ∃ F : RelN, Good F ∧ R i ⊆ F ∧ M ⊆ F := by
  obtain ⟨f, hf, hm, hs⟩ := finiteSparse (fun i : {i // Good (R i)} => R i.val)
    (fun i => i.property) A ha
  refine ⟨insert p (range fun n => (f (2*n), f (2*n+1))), ⟨Or.inl rfl, ?_⟩, ?_⟩
  · intro X hx hd
    obtain ⟨b, hb⟩ := (hd.preimage hf.injOn).bddAbove
    obtain ⟨j, hj, h₁, h₂⟩ := hx (b+1)
    have hle : 2*j ≤ b := hb (show f (2*j) ∈ {x ∈ X | ∃ y ∈ X, y ≠ x ∧
        (x, y) ∈ insert p (range fun n => (f (2*n), f (2*n+1)))} from
      ⟨h₁ (hm _), f (2*j+1), h₂ (hm _), fun e => Nat.succ_ne_self _ (hf e), Or.inr ⟨j, rfl⟩⟩)
    omega
  · intro i hi
    obtain ⟨k, hk⟩ := hs ⟨i, hi⟩
    obtain ⟨F, hF, hR, hM⟩ := matching hi f k hk
    obtain ⟨G, hG, hFG, hp⟩ := addEdge hF p.1 p.2
    refine ⟨G, hG, hR.trans hFG, ?_⟩
    rintro z (rfl | ⟨n, rfl⟩)
    · exact hp
    exact hFG (hM n)

/-- Carry out the responses recursively, retaining uniform bounds on each finite join.
This uses the countable-stage recursion of `CellularCoarseCH.build`. -/
private theorem assemble (A : OmegaOne → ℕ → Finset ℕ) (ha : ∀ i, Large (A i))
    (q : OmegaOne → ℕ × ℕ) :
    ∃ M : OmegaOne → RelN, (∀ i, Responds (A i) (q i) (M i)) ∧ ∀ s, Good (hull M s) := by
  classical
  let (i : OmegaOne) : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
  let prev (i : OmegaOne) (p : ∀ j < i, RelN) (s : Finset (Iio i)) :=
    hull (fun j => if h : j < i then p j h else ∅) (s.image Subtype.val)
  let next (i : OmegaOne) (p : ∀ j < i, RelN) :=
    (respond (prev i p) (A i) (ha i) (q i)).choose
  let M := WellFoundedLT.fix next
  have spec (i : OmegaOne) : Responds (A i) (q i) (M i) ∧
      ∀ s, (∀ j ∈ s, j < i) → Good (hull M s) →
        ∃ E, Good E ∧ hull M s ⊆ E ∧ M i ⊆ E := by
    let p : ∀ j < i, RelN := fun j _ => M j
    have heq : M i = next i p := WellFoundedLT.fix_eq next i
    rw [heq]
    have h := (respond (prev i p) (A i) (ha i) (q i)).choose_spec
    refine ⟨h.1, fun s hs hg => ?_⟩
    let t := s.attach.image fun j => (⟨j.val, hs j.val j.property⟩ : Iio i)
    have he : t.image Subtype.val = s := by
      ext j
      simpa [t] using hs j
    have he' : prev i p t = hull M s := by
      unfold prev
      rw [he]
      have hb (E : RelN) : (∀ j ∈ s, (if h : j < i then p j h else ∅) ⊆ E) ↔
          ∀ j ∈ s, M j ⊆ E := by
        exact ⟨fun h j hj => by simpa [hs j hj, p] using h j hj,
          fun h j hj => by simpa [hs j hj, p] using h j hj⟩
      ext x
      simp only [hull, mem_ofPred, hb]
    have h' := h.2 t
    rw [he'] at h'
    exact h' hg
  refine ⟨M, fun i => (spec i).1, fun s => ?_⟩
  induction s using Finset.induction_on_max with
  | empty => exact hullGood diag (by simp)
  | insert i s h ih =>
    obtain ⟨E, he, hs, hi⟩ := (spec i).2 s h ih
    refine hullGood he (fun j hj => ?_)
    rcases Finset.mem_insert.mp hj with rfl | hj
    · exact hi
    exact (leHull hj).trans hs

/-- The slalom property suffices for the existence of an indiscrete cellular finitary
coarse structure with a base of size at most ℵ₁. -/
public theorem slalom_bound (h : SlalomProperty) : deltaCircCoarseCard ≤ ℵ₁ := by
  classical
  obtain ⟨A, ha, hcap⟩ := lists h
  have card : #(ℕ × ℕ) ≤ #OmegaOne := by
    rw [Solutions.AgySetTheoryWave8B.mk_omegaOne]
    exact mk_le_aleph0.trans aleph0_lt_aleph_one.le
  obtain ⟨q, hq⟩ := Solutions.AgySetTheoryWave8B.exists_surj_of_le card
  obtain ⟨M, hM, hm⟩ := assemble A ha q
  have pairs (x y : ℕ) : ∃ i, (x, y) ∈ M i := by
    obtain ⟨i, hi⟩ := hq (x, y)
    exact ⟨i, hi ▸ (hM i).1⟩
  obtain ⟨hf, hc⟩ := structureOf M hm pairs
  have hd : IsIndiscreteCoarseNat {E | ∃ s, E ⊆ hull M s} := by
    intro X hX
    obtain ⟨i, hi⟩ := hcap X hX
    exact ⟨M i, ⟨{i}, leHull (Finset.mem_singleton_self i)⟩, (hM i).2 X hi⟩
  have hu : deltaCircCoarseCard ≤ coarseWeightNat {E | ∃ s, E ⊆ hull M s} :=
    csInf_le' ⟨_, hf, hc, hd, rfl⟩
  have hw : coarseWeightNat {E | ∃ s, E ⊆ hull M s} ≤ #(range (hull M)) := by
    refine csInf_le' ⟨_, ?_, rfl, ?_⟩
    · rintro _ ⟨s, rfl⟩
      exact ⟨s, Subset.rfl⟩
    · rintro E ⟨s, hE⟩
      exact ⟨hull M s, mem_range_self _, hE⟩
  refine (hu.trans hw).trans (mk_range_le.trans_eq ?_)
  rw [mk_finset_of_infinite, Solutions.AgySetTheoryWave8B.mk_omegaOne]

/-- **TBE-OP-3397**. With the slalom property and continuum ℵ₂ the least weight of
an indiscrete cellular finitary coarse structure is strictly below the continuum. -/
public theorem op3397 (h : SlalomProperty ∧ 𝔠 = (ℵ_ 2 : Cardinal.{0})) :
    BanakhProtasovDeltaCircStrictlyBelowContinuum := by
  unfold BanakhProtasovDeltaCircStrictlyBelowContinuum
  rw [h.2]
  exact (slalom_bound h.1).trans_lt (aleph_lt_aleph.mpr one_lt_two)

end

end TopologyByExample.OpenProblems.Resolved.CoarseSlaloms
