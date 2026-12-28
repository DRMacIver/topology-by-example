/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Countable hitting sets for analytic families of tuples

Let an analytic set of tuples be given, and suppose that some set of cardinality less than the
continuum contains a coordinate of each tuple. Then some countable set does. Otherwise a tree of
finite sequences of natural numbers gives continuum many tuples no two of which have a common
coordinate.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal MeasureTheory

namespace TopologyByExample.OpenProblems.Resolved.SplitPowers

/-- Two points agree below `n`. -/
def Agree (n : ℕ) (z w : ℕ → ℕ) : Prop := ∀ i < n, w i = z i

/-- If a relation between sequences of natural numbers holds on a neighbourhood of a pair of points
in each set of a family, arbitrarily close to any point of the family, then there are continuum many
sequences any two of which are related. -/
theorem exists_perfect {W : Set (ℕ → ℕ)} (hW : W.Nonempty) {E : (ℕ → ℕ) → (ℕ → ℕ) → Prop}
    (hs : ∀ z w, E z w → E w z)
    (hE : ∀ z ∈ W, ∀ n, ∃ w ∈ W, Agree n z w ∧
      ∃ m, ∀ z' w', Agree m z z' → Agree m w w' → E z' w') :
    ∃ g : (ℕ → Bool) → ℕ → ℕ, ∀ a b, a ≠ b → E (g a) (g b) := by
  have step (q : W × ℕ) : ∃ r : Bool → W, ∃ m > q.2, (∀ c, Agree q.2 q.1 (r c)) ∧
      ∀ z' w', Agree m (r false) z' → Agree m (r true) w' → E z' w' := by
    obtain ⟨w, hw, hzw, m, hm⟩ := hE q.1 q.1.property q.2
    refine ⟨fun c ↦ if c then ⟨w, hw⟩ else q.1, max m (q.2 + 1), by lia, fun c ↦ ?_,
      fun z' w' h h' ↦ hm z' w' (fun i hi ↦ h i (lt_max_of_lt_left hi))
        fun i hi ↦ h' i (lt_max_of_lt_left hi)⟩
    cases c
    · exact fun _ _ ↦ rfl
    · exact hzw
  choose r m hm hr hrE using step
  obtain ⟨z₀, hz₀⟩ := hW
  let S (b : ℕ → Bool) : ℕ → W × ℕ := Nat.rec (⟨z₀, hz₀⟩, 0) fun j q ↦ (r q (b j), m q)
  have hS (b j) : S b (j + 1) = (r (S b j) (b j), m (S b j)) := rfl
  have hlt (b j) : (S b j).2 < (S b (j + 1)).2 := hm _
  have hle (b j) : j ≤ (S b j).2 := by
    induction j with
    | zero => exact Nat.zero_le _
    | succ j ih => exact Nat.succ_le_of_lt (ih.trans_lt (hlt b j))
  have hmono (b) : Monotone fun j ↦ (S b j).2 := monotone_nat_of_le_succ fun j ↦ (hlt b j).le
  have hag (b j k) (hjk : j ≤ k) : Agree (S b j).2 (S b j).1 (S b k).1 := by
    induction k, hjk using Nat.le_induction with
    | base => exact fun _ _ ↦ rfl
    | succ k hjk ih =>
      exact fun i hi ↦ (hr (S b k) (b k) i (hi.trans_le (hmono b hjk))).trans (ih i hi)
  let g (b : ℕ → Bool) (i : ℕ) : ℕ := (S b (i + 1)).1.val i
  have hg (b j) : Agree (S b j).2 (S b j).1 (g b) := by
    intro i hi
    rcases le_total j (i + 1) with h | h
    · exact hag b j (i + 1) h i hi
    · exact (hag b (i + 1) j h i (hle b (i + 1))).symm
  have hcong {a b : ℕ → Bool} (j) (h : ∀ i < j, a i = b i) : S a j = S b j := by
    induction j with
    | zero => rfl
    | succ j ih => rw [hS, hS, ih fun i hi ↦ h i (hi.trans (Nat.lt_succ_self j)),
        h j (Nat.lt_succ_self j)]
  have key {a b : ℕ → Bool} {j} (h : S a j = S b j) (ha : a j = false) (hb : b j = true) :
      E (g a) (g b) := by
    refine hrE (S a j) _ _ ?_ ?_
    · have h1 := hg a (j + 1)
      rwa [hS, ha] at h1
    · have h1 := hg b (j + 1)
      rwa [hS, hb, ← h] at h1
  refine ⟨g, fun a b hab ↦ ?_⟩
  have hex : ∃ j, a j ≠ b j := Function.ne_iff.mp hab
  classical
  have h1 := hcong (a := a) (b := b) (Nat.find hex) fun i hi ↦ not_not.mp (Nat.find_min hex hi)
  have h2 := Nat.find_spec hex
  cases h3 : a (Nat.find hex) <;> cases h4 : b (Nat.find hex)
  · exact (h2 (h3.trans h4.symm)).elim
  · exact key h1 h3 h4
  · exact hs _ _ (key h1.symm h4 h3)
  · exact (h2 (h3.trans h4.symm)).elim

/-- If a set of cardinality less than the continuum contains a coordinate of every tuple in an
analytic set, then so does some countable set. -/
theorem exists_countable_hitting {C : Type} [TopologicalSpace C] [T2Space C] {k : ℕ}
    {A : Set (Fin k → C)} (hA : AnalyticSet A) {D : Set C} (hD : #D < continuum)
    (h : ∀ a ∈ A, ∃ i, a i ∈ D) : ∃ H : Set C, H.Countable ∧ ∀ a ∈ A, ∃ i, a i ∈ H := by
  rcases A.eq_empty_or_nonempty with rfl | hAne
  · exact ⟨∅, countable_empty, fun _ h ↦ h.elim⟩
  obtain ⟨Y, _, _, f', hf', rfl⟩ := analyticSet_iff_exists_polishSpace_range.mp hA
  have : Nonempty Y := range_nonempty_iff_nonempty.mp hAne
  obtain ⟨p, hp, hps⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
  obtain ⟨f, hf, hfr⟩ : ∃ f : (ℕ → ℕ) → Fin k → C, Continuous f ∧ range f = range f' :=
    ⟨f' ∘ p, hf'.comp hp, hps.range_comp f'⟩
  rw [← hfr] at h ⊢
  by_contra! hno
  -- the finite sequences all extensions of which are met by one countable set
  let Small (s : List ℕ) : Prop := ∃ H : Set C, H.Countable ∧
    ∀ z : ℕ → ℕ, (∀ i (hi : i < s.length), z i = s[i]) → ∃ j, f z j ∈ H
  choose! H hH hHs using fun s (hs : Small s) ↦ hs
  let Hs : Set C := ⋃ s : {s // Small s}, H s
  have hHsc : Hs.Countable := countable_iUnion fun s ↦ hH s s.property
  let W : Set (ℕ → ℕ) := {z | ∀ n, ¬Small ((List.range n).map z)}
  have hW1 {z : ℕ → ℕ} (hz : z ∉ W) : ∃ j, f z j ∈ Hs := by
    simp only [W, mem_ofPred_eq, not_forall, not_not] at hz
    obtain ⟨n, hn⟩ := hz
    obtain ⟨j, hj⟩ := hHs _ hn z fun i hi ↦ by simp
    exact ⟨j, mem_iUnion.mpr ⟨⟨_, hn⟩, hj⟩⟩
  have hWn : W.Nonempty := by
    by_contra hW
    obtain ⟨_, ⟨z, rfl⟩, ha⟩ := hno Hs hHsc
    obtain ⟨j, hj⟩ := hW1 (z := z) (not_nonempty_iff_eq_empty.mp hW ▸ notMem_empty z)
    exact ha j hj
  obtain ⟨g, hg⟩ := exists_perfect hWn (E := fun z w ↦ ∀ i j, f z i ≠ f w j)
    (fun z w hzw i j h ↦ hzw j i h.symm) fun z hz n ↦ by
      have h1 : ∃ w ∈ W, Agree n z w ∧ ∀ i j, f z i ≠ f w j := by
        by_contra! hc
        refine hz n ⟨Hs ∪ range (f z), hHsc.union (countable_range _), fun w hw ↦ ?_⟩
        have hw' : Agree n z w := fun i hi ↦
          (hw i (by simpa using hi)).trans (by simp)
        by_cases hwW : w ∈ W
        · obtain ⟨i, j, hij⟩ := hc w hwW hw'
          exact ⟨j, .inr ⟨i, hij⟩⟩
        · obtain ⟨j, hj⟩ := hW1 hwW
          exact ⟨j, .inl hj⟩
      obtain ⟨w, hw, hzw, hd⟩ := h1
      refine ⟨w, hw, hzw, ?_⟩
      have ho : IsOpen {p : (ℕ → ℕ) × (ℕ → ℕ) | ∀ i j, f p.1 i ≠ f p.2 j} := by
        simp only [ofPred_forall]
        refine isOpen_iInter_of_finite fun i ↦ isOpen_iInter_of_finite fun j ↦ ?_
        exact isOpen_ne_fun ((continuous_apply i).comp (hf.comp continuous_fst))
          ((continuous_apply j).comp (hf.comp continuous_snd))
      obtain ⟨O, O', hO, hO', hzO, hwO, hsub⟩ := isOpen_prod_iff.mp ho z w hd
      have hcyl {O : Set (ℕ → ℕ)} (hO : IsOpen O) {z : ℕ → ℕ} (hz : z ∈ O) :
          ∃ m, ∀ z', Agree m z z' → z' ∈ O := by
        obtain ⟨_, ⟨y, m, rfl⟩, hzy, hyO⟩ :=
          (PiNat.isTopologicalBasis_cylinders fun _ ↦ ℕ).exists_subset_of_mem_open hz hO
        refine ⟨m, fun z' hz' ↦ hyO (PiNat.mem_cylinder_iff.mpr fun i hi ↦ ?_)⟩
        exact (hz' i hi).trans (PiNat.mem_cylinder_iff.mp hzy i hi)
      obtain ⟨m, hm⟩ := hcyl hO hzO
      obtain ⟨m', hm'⟩ := hcyl hO' hwO
      exact ⟨max m m', fun z' w' h1 h2 ↦ hsub (mk_mem_prod
        (hm z' fun i hi ↦ h1 i (lt_max_of_lt_left hi))
        (hm' w' fun i hi ↦ h2 i (lt_max_of_lt_right hi)))⟩
  choose i hi using fun b ↦ h _ (mem_range_self (g b))
  refine hD.not_ge ?_
  have : #(ℕ → Bool) = continuum := by simp
  rw [← this]
  refine mk_le_of_injective (f := fun b ↦ ⟨f (g b) (i b), hi b⟩) fun a b hab ↦ ?_
  by_contra hne
  exact hg a b hne _ _ (congrArg Subtype.val hab)

end TopologyByExample.OpenProblems.Resolved.SplitPowers
