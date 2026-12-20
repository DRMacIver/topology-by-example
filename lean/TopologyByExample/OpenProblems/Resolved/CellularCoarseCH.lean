/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import all TopologyByExample.OpenProblems.Resolved.QagtPartQ3
import all TopologyByExample.OpenProblems.Resolved.CoarseMatchingCH
import all TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart04

/-!
# Inseparated cellular coarse structures under CH

At a countable stage add an infinite matching between two prescribed infinite
sets. As in the alternating path argument for TBE-OP-3400, avoid the previously
used endpoints. Also avoid progressively more of their equivalence classes.
For each previous finite join, the tail of the matching merges disjoint pairs
of classes. The remaining finitely many edges preserve uniform finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CellularCoarseCH

open QagtPartQ3

private abbrev RelN := Set (ℕ × ℕ)
private abbrev Good (E : RelN) := IsCellularEntourage E ∧ IsFinitaryEntourage E

private theorem diag : Good {p : ℕ × ℕ | p.1 = p.2} := by
  exact ⟨⟨fun _ => rfl, fun _ _ h => Eq.symm h, fun _ _ _ h k => Eq.trans h k⟩,
    1, by simp [eq_comm]⟩

private theorem subFin {E F : RelN} (h : E ⊆ F) (hf : IsFinitaryEntourage F) :
    IsFinitaryEntourage E := by
  obtain ⟨k, hk⟩ := hf
  refine ⟨k, fun x => ?_⟩
  obtain ⟨a, b, c, d⟩ := hk x
  have h₁ : {y | (x, y) ∈ E} ⊆ {y | (x, y) ∈ F} := fun _ ht => h ht
  have h₂ : {y | (y, x) ∈ E} ⊆ {y | (y, x) ∈ F} := fun _ ht => h ht
  exact ⟨a.subset h₁, (ncard_le_ncard h₁ a).trans b, c.subset h₂, (ncard_le_ncard h₂ c).trans d⟩

/-- Thin a list of prescribed infinite sets simultaneously against countably
many locally finite relations. -/
private theorem sparse {I : Type} [Countable I] (R : I → RelN)
    (hr : ∀ i, IsLocallyFiniteEntourage (R i))
    (A : ℕ → Set ℕ) (ha : ∀ n, (A n).Infinite) :
    ∃ f : ℕ → ℕ, Function.Injective f ∧ (∀ n, f n ∈ A n) ∧
      ∀ i, ∃ k : ℕ, ∀ m ≥ k, ∀ n ≥ k, m ≠ n → (f m, f n) ∉ R i := by
  obtain ⟨e⟩ := nonempty_embedding_nat I
  let bad (i : I) (x : ℕ) := {y | (x, y) ∈ R i} ∪ {y | (y, x) ∈ R i}
  have hf (i : I) (x : ℕ) : (bad i x).Finite := (hr i x).1.union (hr i x).2
  let avoid (k x : ℕ) := insert x (⋃ i ∈ {i | e i ≤ k}, bad i x)
  have hfin (k x : ℕ) : (avoid k x).Finite := by
    have hb : {i | e i ≤ k}.Finite := (finite_Iic k).preimage e.injective.injOn
    exact (hb.biUnion (fun i _ => hf i x)).insert x
  have step (k : ℕ) (p : ∀ j < k, ℕ) :
      ∃ x ∈ A k, x ∉ ⋃ j : Fin k, avoid k (p j j.isLt) :=
    (ha k).exists_notMem_finite (finite_iUnion fun _ => hfin _ _)
  let f : ℕ → ℕ := WellFoundedLT.fix fun k p => (step k p).choose
  have spec (k : ℕ) : f k ∈ A k ∧ ∀ j < k, f k ∉ avoid k (f j) := by
    have he : f k = (step k fun j _ => f j).choose := by
      conv_lhs => unfold f
      rw [WellFoundedLT.fix_eq]
    rw [he]
    have h := (step k fun j _ => f j).choose_spec
    exact ⟨h.1, fun j hj h' => h.2 (mem_iUnion.mpr ⟨⟨j, hj⟩, h'⟩)⟩
  refine ⟨f, ?_, fun n => (spec n).1, fun i => ⟨e i, ?_⟩⟩
  · intro m n h
    exact le_antisymm (le_of_not_gt fun h' => (spec m).2 n h' (Or.inl h))
      (le_of_not_gt fun h' => (spec n).2 m h' (Or.inl h.symm))
  · intro m hm n hn h h'
    rcases lt_or_gt_of_ne h with l | l
    · exact (spec n).2 m l (Or.inr (mem_iUnion₂.mpr ⟨i, hn, Or.inl h'⟩))
    · exact (spec m).2 n l (Or.inr (mem_iUnion₂.mpr ⟨i, hm, Or.inr h'⟩))

private def block (E : RelN) (a b : ℕ) : Set ℕ :=
  {x | (a, x) ∈ E} ∪ {x | (b, x) ∈ E}

private theorem merge {E : RelN} (he : Good E) (a b : ℕ → ℕ) (k : ℕ)
    (hd : ∀ i ≥ k, ∀ j ≥ k, ∀ x ∈ block E (a i) (b i), x ∈ block E (a j) (b j) →
      block E (a i) (b i) = block E (a j) (b j)) :
    ∃ F : RelN, Good F ∧ E ⊆ F ∧ ∀ n ≥ k, (a n, b n) ∈ F := by
  obtain ⟨⟨hr, hs, ht⟩, c, hc⟩ := he
  let D (n : ℕ) := block E (a n) (b n)
  have sat (i x y : ℕ) (hx : x ∈ D i) (h : (x, y) ∈ E) : y ∈ D i :=
    hx.imp (fun h' => ht _ _ _ h' h) (fun h' => ht _ _ _ h' h)
  let F := {p : ℕ × ℕ | p ∈ E ∨ ∃ i ≥ k, p.1 ∈ D i ∧ p.2 ∈ D i}
  have symm (x y : ℕ) : (x, y) ∈ F → (y, x) ∈ F := by
    rintro (h | ⟨i, hi, hx, hy⟩)
    · exact Or.inl (hs _ _ h)
    · exact Or.inr ⟨i, hi, hy, hx⟩
  refine ⟨F, ⟨⟨fun _ => Or.inl (hr _), symm, ?_⟩, c+c, fun x => ?_⟩,
    fun _ h => Or.inl h, fun i hi => Or.inr ⟨i, hi, Or.inl (hr _), Or.inr (hr _)⟩⟩
  · rintro x y z (h | ⟨i, hi, hx, hy⟩) (h' | ⟨j, hj, hy', hz⟩)
    · exact Or.inl (ht _ _ _ h h')
    · exact Or.inr ⟨j, hj, sat j y x hy' (hs _ _ h), hz⟩
    · exact Or.inr ⟨i, hi, hx, sat i y z hy h'⟩
    · have heq : D i = D j := hd i hi j hj y hy hy'
      exact Or.inr ⟨i, hi, hx, heq.symm ▸ hz⟩
  · have rev : {y | (y, x) ∈ F} = {y | (x, y) ∈ F} := by
      ext y
      exact ⟨symm y x, symm x y⟩
    rw [rev]
    suffices h : {y | (x, y) ∈ F}.Finite ∧ {y | (x, y) ∈ F}.ncard ≤ c + c from
      ⟨h.1, h.2, h⟩
    by_cases h : ∃ i ≥ k, x ∈ D i
    · obtain ⟨i, hi, hx⟩ := h
      have hsub : {y | (x, y) ∈ F} ⊆ D i := by
        rintro y (h | ⟨j, hj, hx', hy⟩)
        · exact sat i _ _ hx h
        · exact (show D i = D j from hd i hi j hj x hx hx').symm ▸ hy
      have hf : (D i).Finite := (hc (a i)).1.union (hc (b i)).1
      exact ⟨hf.subset hsub, (ncard_le_ncard hsub hf).trans
        ((ncard_union_le _ _).trans (Nat.add_le_add (hc _).2.1 (hc _).2.1))⟩
    · have hsub : {y | (x, y) ∈ F} ⊆ {y | (x, y) ∈ E} := by
        rintro y (h' | ⟨i, hi, hx, _⟩)
        · exact h'
        · exact (h ⟨i, hi, hx⟩).elim
      exact ⟨(hc x).1.subset hsub, (ncard_le_ncard hsub (hc x).1).trans
        ((hc x).2.1.trans (Nat.le_add_right _ _))⟩

private theorem addEdge {E : RelN} (he : Good E) (x y : ℕ) :
    ∃ F : RelN, Good F ∧ E ⊆ F ∧ (x, y) ∈ F := by
  obtain ⟨F, hf, h, h'⟩ := merge he (fun _ => x) (fun _ => y) 0
    (fun _ _ _ _ _ _ _ => rfl)
  exact ⟨F, hf, h, h' 0 le_rfl⟩

private theorem matching {E : RelN} (he : Good E) (f : ℕ → ℕ) (k : ℕ)
    (hs : ∀ m ≥ k, ∀ n ≥ k, m ≠ n → (f m, f n) ∉ E) :
    ∃ F : RelN, Good F ∧ E ⊆ F ∧ ∀ n, (f (2*n), f (2*n+1)) ∈ F := by
  let a n := f (2*n)
  let b n := f (2*n+1)
  suffices h : ∀ t : ℕ, ∃ F : RelN, Good F ∧ E ⊆ F ∧ ∀ n ≥ k-t, (a n, b n) ∈ F by
    simpa [a, b] using h k
  intro t
  induction t with
  | zero =>
    rw [Nat.sub_zero]
    apply merge he
    intro i hi j hj x hx hy
    have h : i = j := by
      by_contra hn
      have sep (m n : ℕ) (hm : m ≥ k) (hn' : n ≥ k) (h : m ≠ n)
          (h₁ : (f m, x) ∈ E) (h₂ : (f n, x) ∈ E) : False :=
        hs m hm n hn' h (he.1.2.2 _ _ _ h₁ (he.1.2.1 _ _ h₂))
      rcases hx with hx | hx <;> rcases hy with hy | hy
      · exact sep (2*i) (2*j) (by omega) (by omega) (by omega) hx hy
      · exact sep (2*i) (2*j+1) (by omega) (by omega) (by omega) hx hy
      · exact sep (2*i+1) (2*j) (by omega) (by omega) (by omega) hx hy
      · exact sep (2*i+1) (2*j+1) (by omega) (by omega) (by omega) hx hy
    rw [h]
  | succ t ih =>
    obtain ⟨F, hf, h, h'⟩ := ih
    obtain ⟨G, hg, hfg, he'⟩ := addEdge hf (a (k-(t+1))) (b (k-(t+1)))
    refine ⟨G, hg, h.trans hfg, fun n hn => ?_⟩
    rcases hn.eq_or_lt with rfl | hlt
    · exact he'
    exact hfg (h' _ (by omega))

private abbrev Request := {A : Set ℕ // A.Infinite} × {A : Set ℕ // A.Infinite} × ℕ × ℕ

private def Hits (q : Request) (M : RelN) : Prop :=
  q.2.2 ∈ M ∧ ¬ IsESeparatedNat M q.1.val q.2.1.val

private theorem step {I : Type} [Countable I] (R : I → RelN) (q : Request) :
    ∃ M : RelN, Hits q M ∧ ∀ i, Good (R i) →
      ∃ F : RelN, Good F ∧ R i ⊆ F ∧ M ⊆ F := by
  let A (n : ℕ) := if n % 2 = 0 then q.1.val else q.2.1.val
  have ha (n) : (A n).Infinite := by
    unfold A
    split
    · exact q.1.property
    · exact q.2.1.property
  have hr (i : {i // Good (R i)}) : IsLocallyFiniteEntourage (R i.val) :=
    fun x => ⟨(i.property.2.choose_spec x).1, (i.property.2.choose_spec x).2.2.1⟩
  obtain ⟨f, hf, hm, hs⟩ := sparse _ hr A ha
  let M := insert q.2.2 (range fun n => (f (2*n), f (2*n+1)))
  refine ⟨M, ⟨Or.inl rfl, ?_⟩, ?_⟩
  · intro h
    apply infinite_range_of_injective (show Function.Injective (fun n => f (2*n)) from
      fun i j h => Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2) (hf h))
    apply h.1.subset
    rintro _ ⟨n, rfl⟩
    exact ⟨by simpa [A] using hm (2*n), f (2*n+1),
      by simpa [A, Nat.add_mod] using hm (2*n+1), Or.inr ⟨n, rfl⟩⟩
  · intro i hi
    obtain ⟨k, hk⟩ := hs ⟨i, hi⟩
    obtain ⟨F, hf', h, h'⟩ := matching hi f k hk
    obtain ⟨G, hg, hfg, he⟩ := addEdge hf' q.2.2.1 q.2.2.2
    refine ⟨G, hg, h.trans hfg, ?_⟩
    rintro z (rfl | ⟨n, rfl⟩)
    · exact he
    exact hfg (h' n)

private def hull (M : OmegaOne → RelN) (s : Finset OmegaOne) : RelN :=
  {p | ∀ E : RelN, IsCellularEntourage E → (∀ i ∈ s, M i ⊆ E) → p ∈ E}

private theorem cell (M : OmegaOne → RelN) (s : Finset OmegaOne) :
    IsCellularEntourage (hull M s) :=
  ⟨fun x _ h _ => h.1 x, fun x y e E h b => h.2.1 x y (e E h b),
    fun x y z e e' E h b => h.2.2 x y z (e E h b) (e' E h b)⟩

private theorem leHull {M : OmegaOne → RelN} {s : Finset OmegaOne} {i : OmegaOne}
    (hi : i ∈ s) : M i ⊆ hull M s := fun _ h _ _ b => b i hi h

private theorem hullGood {M : OmegaOne → RelN} {s : Finset OmegaOne}
    {E : RelN} (he : Good E) (h : ∀ i ∈ s, M i ⊆ E) : Good (hull M s) :=
  ⟨cell _ _, subFin (fun _ hp => hp E he.1 h) he.2⟩

private theorem build (q : OmegaOne → Request) :
    ∃ M : OmegaOne → RelN, (∀ i, Hits (q i) (M i)) ∧ ∀ s, Good (hull M s) := by
  classical
  let (i : OmegaOne) : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
  let prev (i : OmegaOne) (p : ∀ j < i, RelN) (s : Finset (Iio i)) :=
    hull (fun j => if h : j < i then p j h else ∅) (s.image Subtype.val)
  let next (i : OmegaOne) (p : ∀ j < i, RelN) := (step (prev i p) (q i)).choose
  let M := WellFoundedLT.fix next
  have spec (i : OmegaOne) : Hits (q i) (M i) ∧
      ∀ s, (∀ j ∈ s, j < i) → Good (hull M s) →
        ∃ E, Good E ∧ hull M s ⊆ E ∧ M i ⊆ E := by
    let p : ∀ j < i, RelN := fun j _ => M j
    have heq : M i = next i p := WellFoundedLT.fix_eq next i
    rw [heq]
    have h := (step (prev i p) (q i)).choose_spec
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

private theorem structureOf (M : OmegaOne → RelN) (hm : ∀ s, Good (hull M s))
    (hp : ∀ x y : ℕ, ∃ i, (x, y) ∈ M i) :
    IsFinitaryCoarseNat {E | ∃ s, E ⊆ hull M s} ∧
    IsCellularCoarseNat {E | ∃ s, E ⊆ hull M s} := by
  classical
  have mono : Monotone (hull M) :=
    fun _ _ h _ e E hc hb => e E hc (fun i hi => hb i (h hi))
  refine ⟨⟨⟨⟨∅, ?_⟩, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩, ?_⟩
  · rintro ⟨x, y⟩ (h : x = y)
    subst y
    exact (cell _ _).1 _
  · rintro _ ⟨s, h⟩ _ h'
    exact ⟨s, h'.trans h⟩
  · rintro _ ⟨s, h⟩ _ ⟨t, h'⟩
    exact ⟨s ∪ t, union_subset (h.trans (mono Finset.subset_union_left))
      (h'.trans (mono Finset.subset_union_right))⟩
  · rintro _ ⟨s, h⟩
    exact ⟨s, fun _ hp => (cell _ _).2.1 _ _ (h hp)⟩
  · rintro _ ⟨s, h⟩ _ ⟨t, h'⟩
    refine ⟨s ∪ t, ?_⟩
    rintro ⟨x, y⟩ ⟨z, hx, hy⟩
    exact (cell _ _).2.2 x z y (mono Finset.subset_union_left (h hx))
      (mono Finset.subset_union_right (h' hy))
  · intro x y
    obtain ⟨i, h⟩ := hp x y
    exact ⟨{i}, singleton_subset_iff.mpr (leHull (Finset.mem_singleton_self i) h)⟩
  · rintro _ ⟨s, h⟩
    exact subFin h (hm s).2
  · rintro _ ⟨s, h⟩
    exact ⟨hull M s, ⟨s, Subset.rfl⟩, h, cell _ _⟩

/-- The matching construction gives TBE-OP-1684 under CH. -/
public theorem op1684 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BanakhProtasovInseparatedCellularFinitaryCoarseZfc := by
  classical
  let all : {A : Set ℕ // A.Infinite} := ⟨Set.univ, infinite_univ⟩
  have : Nonempty Request := ⟨all, all, 0, 0⟩
  have hc : #{A : Set ℕ // A.Infinite} ≤ 𝔠 :=
    (mk_subtype_le _).trans_eq mk_set_nat
  have card : #Request ≤ #OmegaOne := by
    simp only [Request, mk_prod, lift_id, mk_nat, mul_eq_self le_rfl,
      Solutions.AgySetTheoryWave8B.mk_omegaOne, ← ch]
    exact (mul_le_mul' hc ((mul_le_mul' hc aleph0_le_continuum).trans_eq
      (mul_eq_self aleph0_le_continuum))).trans_eq (mul_eq_self aleph0_le_continuum)
  obtain ⟨q, hq⟩ := Solutions.AgySetTheoryWave8B.exists_surj_of_le card
  obtain ⟨M, hM, hm⟩ := build q
  have pairs (x y : ℕ) : ∃ i, (x, y) ∈ M i := by
    obtain ⟨i, hi⟩ := hq (all, all, x, y)
    have h := (hM i).1
    rw [hi] at h
    exact ⟨i, h⟩
  refine ⟨_, (structureOf M hm pairs).1, (structureOf M hm pairs).2, ?_⟩
  intro A B ha hb
  obtain ⟨i, hi⟩ := hq (⟨A, ha⟩, ⟨B, hb⟩, 0, 0)
  have h := (hM i).2
  rw [hi] at h
  exact ⟨M i, ⟨{i}, leHull (Finset.mem_singleton_self i)⟩, h⟩

private theorem indiscrete {ℰ : Set RelN} (hc : IsCellularCoarseNat ℰ)
    (hi : IsInseparatedCoarseNat ℰ) : IsIndiscreteCoarseNat ℰ := by
  intro A ha
  obtain ⟨f, hf, hm, _⟩ := CoarseMatchingCH.select (fun _ => A) (fun _ => ha) ∅ ⟨0, by simp⟩
  let a (n : ℕ) := f (2*n)
  let b (n : ℕ) := f (2*n+1)
  have hinj : Function.Injective a := fun _ _ e => Nat.eq_of_mul_eq_mul_left
    (by decide : 0 < 2) (hf e)
  have hinj' : Function.Injective b := fun _ _ e => Nat.eq_of_mul_eq_mul_left
    (by decide : 0 < 2) (Nat.add_right_cancel (hf e))
  have hd (i j : ℕ) : a i ≠ b j := fun h => by
    have : 2*i = 2*j+1 := hf h
    omega
  obtain ⟨E, he, h⟩ := hi _ _ (infinite_range_of_injective hinj)
    (infinite_range_of_injective hinj')
  obtain ⟨F, hf', hs, hc'⟩ := hc E he
  refine ⟨F, hf', fun ht => h ⟨ht.subset ?_, ht.subset ?_⟩⟩
  · rintro _ ⟨⟨i, rfl⟩, _, ⟨j, rfl⟩, hij⟩
    exact ⟨hm _, b j, hm _, (hd i j).symm, hs hij⟩
  · rintro _ ⟨⟨j, rfl⟩, _, ⟨i, rfl⟩, hij⟩
    exact ⟨hm _, a i, hm _, hd i j, hc'.2.1 _ _ (hs hij)⟩

private theorem lower {ℰ : Set RelN} (hl : ∀ E ∈ ℰ, IsLocallyFiniteEntourage E)
    (hi : IsIndiscreteCoarseNat ℰ) : ℵ₁ ≤ coarseWeightNat ℰ := by
  refine le_csInf ⟨#ℰ, ℰ, Subset.rfl, rfl, fun E h => ⟨E, h, Subset.rfl⟩⟩ ?_
  rintro _ ⟨B, hB, rfl, hbase⟩
  by_contra! h
  have : Countable B := mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp h)
  obtain ⟨f, hf, _, hs⟩ := sparse (fun E : B => E.val)
    (fun E => hl _ (hB E.property)) (fun _ => Set.univ) (fun _ => infinite_univ)
  obtain ⟨E, he, h'⟩ := hi _ (infinite_range_of_injective hf)
  obtain ⟨F, hf', hsub⟩ := hbase E he
  obtain ⟨k, hk⟩ := hs ⟨F, hf'⟩
  apply h'
  apply ((finite_Iio k).biUnion fun n _ => ((hl _ (hB hf') (f n)).2.insert (f n))).subset
  rintro _ ⟨⟨m, rfl⟩, _, ⟨n, rfl⟩, hne, hm⟩
  rcases lt_or_ge m k with hm' | hm'
  · exact mem_iUnion₂.mpr ⟨m, hm', Or.inl rfl⟩
  rcases lt_or_ge n k with hn' | hn'
  · exact mem_iUnion₂.mpr ⟨n, hn', Or.inr (hsub hm)⟩
  exact (hk m hm' n hn' (fun h => hne (congrArg f h.symm)) (hsub hm)).elim

private theorem localFin {ℰ : Set RelN} (hf : IsFinitaryCoarseNat ℰ) :
    ∀ E ∈ ℰ, IsLocallyFiniteEntourage E := fun E h x =>
  ⟨((hf.2 E h).choose_spec x).1, ((hf.2 E h).choose_spec x).2.2.1⟩

/-- Under CH the locally finite cellular invariant is the bounding number
(TBE-OP-3401). -/
public theorem op3401 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BanakhProtasovIndiscreteCellularLocFinWeightEqB := by
  obtain ⟨ℰ, hf, hc, hi⟩ := op1684 ch
  have hd := indiscrete hc hi
  have hu : coarseWeightNat ℰ ≤ ℵ₁ := by
    have h : coarseWeightNat ℰ ≤ #ℰ :=
      csInf_le' ⟨ℰ, Subset.rfl, rfl, fun E h => ⟨E, h, Subset.rfl⟩⟩
    refine h.trans ((mk_set_le ℰ).trans ?_)
    rw [mk_set, mk_prod, lift_id, mk_nat, mul_eq_self le_rfl, two_power_aleph0, ch]
  have he := le_antisymm hu (lower (localFin hf) hd)
  unfold BanakhProtasovIndiscreteCellularLocFinWeightEqB
  rw [Solutions.AgySetTheoryWave5CBella.openProblems_boundingNumber_eq_aleph_one_of_ch ch]
  refine le_antisymm (csInf_le' ⟨ℰ, hf.1, localFin hf, hc, hd, he⟩)
    (le_csInf ⟨ℵ₁, ℰ, hf.1, localFin hf, hc, hd, he⟩ ?_)
  rintro _ ⟨_, _, hl, _, h, rfl⟩
  exact lower hl h

/-- Under CH the finitary cellular invariant cannot be strictly below the
continuum. This proves the opposite consistency side of TBE-OP-3397. -/
public theorem not_op3397 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ BanakhProtasovDeltaCircStrictlyBelowContinuum := by
  obtain ⟨ℰ, hf, hc, hi⟩ := op1684 ch
  apply not_lt_of_ge
  rw [ch]
  refine le_csInf ⟨_, ℰ, hf, hc, indiscrete hc hi, rfl⟩ ?_
  rintro _ ⟨_, hf', _, hd, rfl⟩
  exact lower (localFin hf') hd

end TopologyByExample.OpenProblems.Resolved.CellularCoarseCH
