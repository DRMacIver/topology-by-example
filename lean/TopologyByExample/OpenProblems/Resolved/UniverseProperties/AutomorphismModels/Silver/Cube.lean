/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Local

/-!
# Cubes which avoid meagre sets

* `exists_chain`: dependent choice in a transitive model for sequences of natural numbers, finite
  sets and similar objects.
* `exists_cube`: for countably many dense open subsets of the Cantor space, given in the model,
  there are an infinite set `Z` and a set `g` in the model, disjoint from it, such that all sets
  `g ∪ d` with `d ⊆ Z` are in all the open sets. The set `Z` is contained in a given infinite set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel TrivialAutomorphisms
open FilterMiller hiding Ext

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- **Dependent choice** for sequences with values in a numbered type. -/
theorem exists_chain {β : Type} [Coded β] {S : Set (ℕ × β × β)} (hS : Real N S)
    (h : ∀ k a, ∃ b, (k, a, b) ∈ S) (b₀ : β) :
    ∃ f : ℕ → β, Real N {p : ℕ × β | p.2 = f p.1} ∧ f 0 = b₀ ∧ ∀ k, (k, f k, f (k + 1)) ∈ S := by
  classical
  have h' (k : ℕ) (a : β) : ∃ n, (k, a, (Coded.dec n : β)) ∈ S :=
    let ⟨b, hb⟩ := h k a; ⟨Coded.enc b, by rwa [Coded.dec_enc]⟩
  let s (k : ℕ) (a : β) : β := Coded.dec (Nat.find (h' k a))
  have hs (k : ℕ) (a b : β) : b = s k a ↔
      (k, a, b) ∈ S ∧ ∀ c : β, (k, a, c) ∈ S → Coded.enc b ≤ Coded.enc c := by
    constructor
    · rintro rfl
      refine ⟨Nat.find_spec (h' k a), fun c hc ↦ ?_⟩
      rw [Coded.enc_dec]
      exact Nat.find_min' _ (by rwa [Coded.dec_enc])
    · rintro ⟨h1, h2⟩
      have h3 := h2 _ (Nat.find_spec (h' k a))
      rw [Coded.enc_dec] at h3
      have h4 : Nat.find (h' k a) ≤ Coded.enc b := Nat.find_min' _ (by rwa [Coded.dec_enc])
      rw [← Coded.dec_enc b, le_antisymm h3 h4]
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de β (ρ k)) := .ofDef (.var k)
  have w (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have h1 : Term N (fun ρ : ℕ → ZFSet.{u} ↦ s (de ℕ (ρ 0)) (de β (ρ 1))) := by
    have h2 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ (de ℕ (ρ 1), de β (ρ 2), de β (ρ 0)) ∈ S ∧
        ∀ c : β, (de ℕ (ρ 1), de β (ρ 2), c) ∈ S → Coded.enc (de β (ρ 0)) ≤ Coded.enc c) :=
      .and (Term.mem (.prodMk (w 1) (.prodMk (v 2) (v 0))) (.const hS))
        (all_coded (.imp (Term.mem (.prodMk (w 2) (.prodMk (v 3) (v 0))) (.const hS))
          (Term.le (v 1).enc (v 0).enc)))
    exact h2.of_iff fun ρ _ ↦ (hs _ _ _).symm
  let f (n : ℕ) : β := Nat.rec (motive := fun _ ↦ β) b₀ (fun k a ↦ s k a) n
  have h2 {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term N t) : Term N (fun ρ ↦ f (t ρ)) :=
    Term.natRec (s := fun k a _ ↦ s k a) (.const b₀) h1 ht
  refine ⟨f, STerm.real (.setOf ?_), rfl, fun k ↦ ((hs k (f k) _).mp rfl).1⟩
  have hp : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × β) (ρ 0)) := .ofDef (.var 0)
  exact hp.snd.eq (h2 hp.fst)

/-- The finite sequence `s`, changed to the value "yes" on `d`, extends a member of `U k`. -/
private def Good (U : Set (ℕ × ℕ × Finset ℕ)) (k : ℕ) (s : ℕ × Finset ℕ) (d : Finset ℕ) : Prop :=
  ∃ t : ℕ × Finset ℕ, (k, t) ∈ U ∧ t.1 ≤ s.1 ∧ ∀ i, i < t.1 → (i ∈ s.2 ∨ i ∈ d ↔ i ∈ t.2)

variable {U : Set (ℕ × ℕ × Finset ℕ)}

private theorem Good.mono {k : ℕ} {s s' : ℕ × Finset ℕ} {d : Finset ℕ} (h : Good U k s d)
    (hs : Ext s' s) : Good U k s' d := by
  obtain ⟨t, h1, h2, h3⟩ := h
  exact ⟨t, h1, h2.trans hs.1, fun i hi ↦ by rw [hs.2 i (hi.trans_le h2), h3 i hi]⟩

private theorem exists_good (hU : ∀ k s, ∃ s', Ext s' s ∧ (k, s') ∈ U) (k m : ℕ)
    (L : Finset (Finset ℕ)) (hL : ∀ d ∈ L, ∀ i ∈ d, i < m) (s : ℕ × Finset ℕ) (hs : m ≤ s.1) :
    ∃ s', Ext s' s ∧ ∀ d ∈ L, Good U k s' d := by
  classical
  induction L using Finset.induction_on with
  | empty => exact ⟨s, .refl s, by simp⟩
  | insert d L _ ih =>
    obtain ⟨s₁, h1, h2⟩ := ih fun d hd ↦ hL d (Finset.mem_insert_of_mem hd)
    have hd := hL d (Finset.mem_insert_self _ _)
    obtain ⟨t, ht, htU⟩ := hU k (s₁.1, s₁.2 ∪ d)
    have ht1 : s₁.1 ≤ t.1 := ht.1
    have h3 : Ext (t.1, s₁.2.filter (· < s₁.1) ∪ t.2.filter (s₁.1 ≤ ·)) s₁ := by
      refine ⟨ht1, fun i hi ↦ ?_⟩
      simp only [Finset.mem_union, Finset.mem_filter]
      exact ⟨fun h ↦ h.elim (·.1) (fun h ↦ by omega), fun h ↦ .inl ⟨h, hi⟩⟩
    refine ⟨_, h3.trans h1, fun d' hd' ↦ ?_⟩
    obtain rfl | hd' := Finset.mem_insert.mp hd'
    · refine ⟨t, htU, le_rfl, fun i hi ↦ ?_⟩
      simp only [Finset.mem_union, Finset.mem_filter]
      by_cases h : i < s₁.1
      · have := ht.2 i h
        rw [Finset.mem_union] at this
        rw [this]
        have : ¬ s₁.1 ≤ i := by omega
        tauto
      · have h4 : i ∉ d' := fun h' ↦ h ((hd i h').trans_le (hs.trans h1.1))
        have : s₁.1 ≤ i := by omega
        tauto
    · exact (h2 d' hd').mono h3

/-- The step of the construction of a cube. -/
private def Step (I : Set ℕ) (U : Set (ℕ × ℕ × Finset ℕ)) (k : ℕ)
    (a b : (ℕ × Finset ℕ) × Finset ℕ) : Prop :=
  Ext b.1 a.1 ∧ ∃ p : ℕ, p ∈ I ∧ a.1.1 ≤ p ∧ p < b.1.1 ∧ p ∉ b.1.2 ∧ b.2 = insert p a.2 ∧
    ((∀ i : ℕ, i ∈ a.2 → i < a.1.1) → ∀ d : Finset ℕ, d ⊆ b.2 → Good U k b.1 d)

private theorem exists_step {I : Set ℕ} (hI : I.Infinite)
    (hU : ∀ k s, ∃ s', Ext s' s ∧ (k, s') ∈ U) (k : ℕ) (a : (ℕ × Finset ℕ) × Finset ℕ) :
    ∃ b, Step I U k a b := by
  classical
  obtain ⟨⟨m, F⟩, z⟩ := a
  obtain ⟨p, hp, hpm⟩ := hI.exists_gt m
  have h1 : Ext (p + 1, F.filter (· < m)) (m, F) :=
    ⟨by dsimp only; omega, fun i hi ↦ by simp [show i < m from hi]⟩
  by_cases hz : ∀ i ∈ z, i < m
  · obtain ⟨s, h2, h3⟩ := exists_good hU k (p + 1) (insert p z).powerset
      (fun d hd i hi ↦ by
        rcases Finset.mem_insert.mp (Finset.mem_powerset.mp hd hi) with rfl | h
        · omega
        · have := hz i h
          omega) (p + 1, F.filter (· < m)) le_rfl
    refine ⟨(s, insert p z), h2.trans h1, p, hp, hpm.le, h2.1, ?_, rfl,
      fun _ d hd ↦ h3 d (Finset.mem_powerset.mpr hd)⟩
    have := h2.2 p (Nat.lt_succ_self p)
    rw [this, Finset.mem_filter]
    dsimp only at *
    omega
  · refine ⟨((p + 1, F.filter (· < m)), insert p z), h1, p, hp, hpm.le, Nat.lt_succ_self p, ?_, rfl,
      fun h ↦ (hz h).elim⟩
    rw [Finset.mem_filter]
    omega

private theorem good_def (hU : Real N U) {k : (ℕ → ZFSet.{u}) → ℕ}
    {s : (ℕ → ZFSet.{u}) → ℕ × Finset ℕ} {d : (ℕ → ZFSet.{u}) → Finset ℕ} (hk : Term N k)
    (hs : Term N s) (hd : Term N d) : DefinablePred N (fun ρ ↦ Good U (k ρ) (s ρ) (d ρ)) := by
  have w : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
  have t (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ k)) := .ofDef (.var k)
  exact ex_coded (.and (Term.mem (.prodMk hk.shift (t 0)) (.const hU))
    (.and (Term.le (t 0).fst hs.shift.fst) (all_coded (.imp (Term.lt w (t 1).fst)
      (.iff (.or (Term.finMem w hs.shift.shift.snd) (Term.finMem w hd.shift.shift))
        (Term.finMem w (t 1).snd))))))

private theorem step_def (hU : Real N U) {I : Set ℕ} (hI : Real N I) {k : (ℕ → ZFSet.{u}) → ℕ}
    {a b : (ℕ → ZFSet.{u}) → (ℕ × Finset ℕ) × Finset ℕ} (hk : Term N k) (ha : Term N a)
    (hb : Term N b) : DefinablePred N (fun ρ ↦ Step I U (k ρ) (a ρ) (b ρ)) := by
  have w : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
  have d : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (Finset ℕ) (ρ 0)) := .ofDef (.var 0)
  exact .and (Ext.definable hb.fst ha.fst) (ex_coded (.and (Term.mem w (.const hI))
    (.and (Term.le ha.shift.fst.fst w) (.and (Term.lt w hb.shift.fst.fst)
      (.and (Term.finMem w hb.shift.fst.snd).not
        (.and (Term.eq hb.shift.snd (.finInsert w ha.shift.snd))
          (.imp (all_coded (.imp (Term.finMem w ha.shift.shift.snd)
            (Term.lt w ha.shift.shift.fst.fst)))
              (all_coded (.imp (Term.finSubset d hb.shift.shift.snd)
                (good_def hU hk.shift.shift hb.shift.shift.fst d))))))))))

/-- **Cubes in comeagre sets.** Let countably many dense open subsets of the Cantor space be given
in the model, and an infinite set `I`. Then there are an infinite set `Z ⊆ I` and a disjoint set `g`
such that `g ∪ d` belongs to all the open sets for all `d ⊆ Z`. -/
theorem exists_cube {I : Set ℕ} (hIN : Real N I) (hI : I.Infinite) (hUN : Real N U)
    (hU : ∀ k s, ∃ s', Ext s' s ∧ (k, s') ∈ U) :
    ∃ Z g, Real N Z ∧ Real N g ∧ Z.Infinite ∧ Z ⊆ I ∧ Disjoint g Z ∧
      ∀ k, ∀ d ⊆ Z, ∃ s, (k, s) ∈ U ∧ Reads (g ∪ d) s := by
  classical
  let β : Type := (ℕ × Finset ℕ) × Finset ℕ
  have hS : Real N {q : ℕ × β × β | Step I U q.1 q.2.1 q.2.2} := by
    have hq : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × β × β) (ρ 0)) := .ofDef (.var 0)
    exact STerm.real (.setOf (step_def hUN hIN hq.fst hq.snd.fst hq.snd.snd))
  obtain ⟨f, hf, h0, hf'⟩ := exists_chain hS (fun k a ↦ exists_step hI hU k a)
    (((0, ∅), ∅) : (ℕ × Finset ℕ) × Finset ℕ)
  have hstep (k : ℕ) : Step I U k (f k) (f (k + 1)) := hf' k
  have hz (k : ℕ) : ∀ i ∈ (f k).2, i < (f k).1.1 := by
    induction k with
    | zero => rw [h0]; simp
    | succ k ih =>
      obtain ⟨h1, p, -, -, h2, -, h3, -⟩ := hstep k
      intro i hi
      rw [h3] at hi
      rcases Finset.mem_insert.mp hi with rfl | hi
      exacts [h2, (ih i hi).trans_le h1.1]
  have hext {k l : ℕ} (hkl : k ≤ l) : Ext (f l).1 (f k).1 := by
    induction l, hkl using Nat.le_induction with
    | base => exact .refl _
    | succ l _ ih => exact (hstep l).1.trans ih
  have hzz {k l : ℕ} (hkl : k ≤ l) : ∀ i, i ∈ (f l).2 → i < (f k).1.1 → i ∈ (f k).2 := by
    induction l, hkl using Nat.le_induction with
    | base => exact fun i h _ ↦ h
    | succ l hkl ih =>
      intro i hi hik
      obtain ⟨-, p, -, h1, -, -, h3, -⟩ := hstep l
      rw [h3] at hi
      rcases Finset.mem_insert.mp hi with rfl | hi
      · have := (hext hkl).1
        omega
      · exact ih i hi hik
  have hzm {k l : ℕ} (hkl : k ≤ l) : (f k).2 ⊆ (f l).2 := by
    induction l, hkl using Nat.le_induction with
    | base => exact Finset.Subset.refl _
    | succ l _ ih =>
      obtain ⟨-, p, -, -, -, -, h3, -⟩ := hstep l
      rw [h3]
      exact ih.trans (Finset.subset_insert _ _)
  have hd (k : ℕ) : ∀ i ∈ (f k).2, i ∈ I ∧ i ∉ (f k).1.2 := by
    induction k with
    | zero => rw [h0]; simp
    | succ k ih =>
      obtain ⟨h1, p, hp, -, -, h2, h3, -⟩ := hstep k
      intro i hi
      rw [h3] at hi
      rcases Finset.mem_insert.mp hi with rfl | hi
      exacts [⟨hp, h2⟩, ⟨(ih i hi).1, fun h ↦ (ih i hi).2 ((h1.2 i (hz k i hi)).mp h)⟩]
  have hg {k i : ℕ} (hi : i < (f k).1.1) : (∃ n, i < (f n).1.1 ∧ i ∈ (f n).1.2) ↔
      i ∈ (f k).1.2 := by
    refine ⟨fun ⟨n, h1, h2⟩ ↦ ?_, fun h ↦ ⟨k, hi, h⟩⟩
    rcases le_total n k with h | h
    exacts [((hext h).2 i h1).mpr h2, ((hext h).2 i hi).mp h2]
  have hfd {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term N t) : Term N (fun ρ ↦ f (t ρ)) := by
    have h1 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ (t (fun n ↦ ρ (n + 1)), de β (ρ 0)) ∈
      {p : ℕ × β | p.2 = f p.1}) := Term.mem (.prodMk ht.shift (.ofDef (.var 0))) (.const hf)
    exact h1
  refine ⟨{i | ∃ n, i ∈ (f n).2}, {i | ∃ n, i < (f n).1.1 ∧ i ∈ (f n).1.2}, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact STerm.real (.setOf (ex_coded (Term.finMem (.ofDef (.var 1)) (hfd (.ofDef (.var 0))).snd)))
  · exact STerm.real (.setOf (ex_coded (.and
      (Term.lt (.ofDef (.var 1)) (hfd (.ofDef (.var 0))).fst.fst)
      (Term.finMem (.ofDef (.var 1)) (hfd (.ofDef (.var 0))).fst.snd))))
  · refine infinite_of_forall_exists_le fun m ↦ ?_
    have h1 : m ≤ (f m).1.1 := by
      induction m with
      | zero => exact Nat.zero_le _
      | succ m ih =>
        obtain ⟨-, p, -, h1, h2, -⟩ := hstep m
        omega
    obtain ⟨-, p, -, h2, -, -, h3, -⟩ := hstep m
    exact ⟨p, ⟨m + 1, h3 ▸ Finset.mem_insert_self _ _⟩, h1.trans h2⟩
  · exact fun i ⟨n, hn⟩ ↦ (hd n i hn).1
  · refine disjoint_left.mpr fun i hi ⟨n, hn⟩ ↦ (hd n i hn).2 ((hg (hz n i hn)).mp hi)
  · intro k d hdZ
    obtain ⟨-, p, -, -, -, -, -, h1⟩ := hstep k
    obtain ⟨t, ht, h2, h3⟩ := h1 (hz k) ((f (k + 1)).2.filter (· ∈ d)) (Finset.filter_subset _ _)
    refine ⟨t, ht, fun i hi ↦ ?_⟩
    have hi' := hi.trans_le h2
    rw [← h3 i hi, mem_union]
    refine or_congr (hg hi') ?_
    rw [Finset.mem_filter]
    refine ⟨fun h ↦ ⟨?_, h⟩, fun h ↦ h.2⟩
    obtain ⟨n, hn⟩ := hdZ h
    rcases le_total n (k + 1) with h' | h'
    exacts [hzm h' hn, hzz h' i hn hi']

end TopologyByExample.Forcing.TrivialInPowerRows
