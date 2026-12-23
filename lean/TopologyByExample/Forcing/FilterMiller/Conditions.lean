/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Calculus
public import TopologyByExample.Forcing.Mathias.Basic

/-!
# Conditions in a transitive model

Being a big family is an arithmetical property, and it can be tested on the colourings of any
transitive model which has the family. We code pairs of sets of finite sets by sets of finite
sequences, and choose sequences of such pairs inside a transitive model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-! ### Big families -/

/-- The first `k` of the sets coded by `X` do not split `z`. -/
def Hom (X : Set ℕ) (k : ℕ) (z : Finset ℕ) : Prop :=
  ∀ j < k, ∀ a ∈ z, ∀ b ∈ z, Nat.pair a j ∈ X → Nat.pair b j ∈ X

/-- The finite family coded by `F` contains a member avoiding `m` which is not split, for each
sequence of `k` sets. -/
def Good (k m : ℕ) (F : Finset ℕ) : Prop :=
  ∀ w : Finset ℕ, ∃ c ∈ F, (fs c).Nonempty ∧ (∀ a ∈ fs c, m ≤ a) ∧
    ∀ j < k, ∀ a ∈ fs c, ∀ b ∈ fs c, Nat.pair a j ∈ w → Nat.pair b j ∈ w

private theorem exists_hom {Z : Set (Finset ℕ)} (h : Big Z) (k m : ℕ) (X : Set ℕ) :
    ∃ z ∈ Z, z.Nonempty ∧ (∀ a ∈ z, m ≤ a) ∧ Hom X k z := by
  classical
  let c (a : ℕ) : ℕ := code ((Finset.range k).filter fun j ↦ Nat.pair a j ∈ X)
  have hc (a : ℕ) : c a < 2 ^ k := lt_two_pow fun b hb ↦ by
    simp only [c, fs_code, Finset.mem_filter, Finset.mem_range] at hb
    exact hb.1
  obtain ⟨z, hz, h0, h1, v, hv⟩ := h _ c hc m
  refine ⟨z, hz, h0, h1, fun j hj a ha b hb hX ↦ ?_⟩
  have he := code_inj ((hv a ha).trans (hv b hb).symm)
  have : j ∈ (Finset.range k).filter fun j ↦ Nat.pair a j ∈ X := by simp [hj, hX]
  rw [he] at this
  exact (Finset.mem_filter.mp this).2

private theorem big_of_good {Z : Set (Finset ℕ)} (hf : ∀ k m, ∃ F : Finset ℕ, Good k m F ∧
      ∀ c ∈ F, fs c ∈ Z) : Big Z := by
  classical
  intro k c hc m
  obtain ⟨F, hF, hFZ⟩ := hf k m
  obtain ⟨n, hn⟩ := exists_bound (F.biUnion fs)
  obtain ⟨e, he, h0, h1, h2⟩ := hF ((Finset.range n).image fun a ↦ Nat.pair a (c a))
  refine ⟨_, hFZ e he, h0, h1, ?_⟩
  obtain ⟨a, ha⟩ := h0
  refine ⟨c a, fun b hb ↦ ?_⟩
  have h := h2 _ (hc a) a ha b hb (Finset.mem_image.mpr ⟨a, Finset.mem_range.mpr
    (hn a (Finset.mem_biUnion.mpr ⟨e, he, ha⟩)), rfl⟩)
  obtain ⟨b', -, he⟩ := Finset.mem_image.mp h
  rw [Nat.pair_eq_pair] at he
  rw [← he.1, he.2]

/-- Bigness as an arithmetical property. -/
theorem big_iff {Z : Set (Finset ℕ)} :
    Big Z ↔ ∀ k m, ∃ F : Finset ℕ, Good k m F ∧ ∀ c ∈ F, fs c ∈ Z := by
  classical
  constructor
  · intro h k m
    obtain ⟨n, hn⟩ := h.finite (2 ^ k) m
    refine ⟨(Finset.range (2 ^ n)).filter fun c ↦ fs c ∈ Z, fun w ↦ ?_,
      fun c hc ↦ (Finset.mem_filter.mp hc).2⟩
    let c (a : ℕ) : ℕ := code ((Finset.range k).filter fun j ↦ Nat.pair a j ∈ w)
    obtain ⟨z, hz, h0, h1, v, hv⟩ := hn c fun a _ ↦ lt_two_pow fun b hb ↦ by
      simp only [c, fs_code, Finset.mem_filter, Finset.mem_range] at hb
      exact hb.1
    refine ⟨code z, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (lt_two_pow fun a ha ↦ ?_), ?_⟩,
      ?_, ?_, ?_⟩ <;> simp only [fs_code] at *
    · exact (h1 a ha).2
    · exact hz
    · exact h0
    · exact fun a ha ↦ (h1 a ha).1
    · intro j hj a ha b hb hX
      have he := code_inj ((hv a ha).trans (hv b hb).symm)
      have : j ∈ (Finset.range k).filter fun j ↦ Nat.pair a j ∈ w := by simp [hj, hX]
      rw [he] at this
      exact (Finset.mem_filter.mp this).2
  · exact big_of_good

/-- Bigness is definable. -/
theorem STerm.big {Z : (ℕ → ZFSet.{u}) → Set (Finset ℕ)} (h : STerm N Z) :
    DefinablePred N (fun ρ ↦ Big (Z ρ)) := by
  simp only [big_iff, Good]
  rdef [h, Term.natPair]

section Compactness

variable (Z : Set (Finset ℕ)) (k m : ℕ)

/-- The set `w` splits all members of `Z` in the interval from `m` to `n`. -/
private def Bad (n : ℕ) (w : Finset ℕ) : Prop :=
  ∀ z ∈ Z, z.Nonempty → (∀ a ∈ z, m ≤ a ∧ a < n) →
    ¬ ∀ j < k, ∀ a ∈ z, ∀ b ∈ z, Nat.pair a j ∈ w → Nat.pair b j ∈ w

/-- The set `v` is the part below `i` of sets splitting members of `Z` in all intervals. -/
private def Extends (v : Finset ℕ) (i : ℕ) : Prop :=
  ∀ n, ∃ w, Bad Z k m n w ∧ ∀ x < i, x ∈ w ↔ x ∈ v

open Classical in
/-- Initial parts of one set which splits all members of `Z`. -/
private noncomputable def branch (i : ℕ) : Finset ℕ :=
  Nat.rec (motive := fun _ ↦ Finset ℕ) ∅
    (fun i v ↦ if Extends Z k m (insert i v) (i + 1) then insert i v else v) i

variable {Z k m}

private theorem branch_spec (h : ∀ n, ∃ w, Bad Z k m n w) (i : ℕ) :
    Extends Z k m (branch Z k m i) i ∧ ∀ x ∈ branch Z k m i, x < i := by
  classical
  induction i with
  | zero => exact ⟨fun n ↦ (h n).imp fun w hw ↦ ⟨hw, fun x hx ↦ absurd hx x.not_lt_zero⟩,
      fun x hx ↦ absurd hx (Finset.notMem_empty x)⟩
  | succ i ih =>
    have he : branch Z k m (i + 1) = if Extends Z k m (insert i (branch Z k m i)) (i + 1) then
      insert i (branch Z k m i) else branch Z k m i := rfl
    rw [he]
    split_ifs with hi
    · refine ⟨hi, fun x hx ↦ ?_⟩
      rcases Finset.mem_insert.mp hx with rfl | hx
      · exact Nat.lt_succ_self _
      · exact (ih.2 x hx).trans (Nat.lt_succ_self _)
    · refine ⟨fun n ↦ ?_, fun x hx ↦ (ih.2 x hx).trans (Nat.lt_succ_self _)⟩
      unfold Extends at hi
      push Not at hi
      obtain ⟨n', hn'⟩ := hi
      obtain ⟨w, hw, hwv⟩ := ih.1 (max n n')
      have hw' : ∀ l ≤ max n n', Bad Z k m l w := fun l hl z hz h0 h1 ↦
        hw z hz h0 fun a ha ↦ ⟨(h1 a ha).1, (h1 a ha).2.trans_le hl⟩
      have hiw : i ∉ w := fun hiw ↦ by
        obtain ⟨x, hx, hne⟩ := hn' w (hw' _ (le_max_right _ _))
        rcases Nat.lt_succ_iff_lt_or_eq.mp hx with hx | rfl
        · have := hwv x hx
          simp only [Finset.mem_insert, hx.ne, false_or] at hne
          tauto
        · simp [hiw] at hne
      refine ⟨w, hw' _ (le_max_left _ _), fun x hx ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hx with hx | rfl
      · exact hwv x hx
      · exact ⟨fun h ↦ (hiw h).elim, fun h ↦ absurd (ih.2 x h) (lt_irrefl x)⟩

private theorem branch_mono {i j : ℕ} (hij : i ≤ j) {x : ℕ}
    (hx : x < i) : x ∈ branch Z k m j ↔ x ∈ branch Z k m i := by
  classical
  induction j, hij using Nat.le_induction with
  | base => rfl
  | succ j hj ih =>
    rw [← ih]
    change x ∈ (if Extends Z k m (insert j (branch Z k m j)) (j + 1) then
      insert j (branch Z k m j) else branch Z k m j) ↔ _
    split_ifs
    · simp [show x ≠ j by omega]
    · rfl

end Compactness

/-- Bigness of a family in the model can be tested on the colourings in the model. -/
theorem big_of_real {Z : Set (Finset ℕ)} (hZ : Real N Z)
    (h : ∀ k m, ∀ X : Set ℕ, Real N X → ∃ z ∈ Z, z.Nonempty ∧ (∀ a ∈ z, m ≤ a) ∧ Hom X k z) :
    Big Z := by
  classical
  by_contra hb
  rw [big_iff] at hb
  push Not at hb
  obtain ⟨k, m, hkm⟩ := hb
  have hbad (n : ℕ) : ∃ w, Bad Z k m n w := by
    by_contra! hn
    obtain ⟨c, hc, hcZ⟩ := hkm ((Finset.range (2 ^ n)).filter fun c ↦ fs c ∈ Z) fun w ↦ by
      have hw := hn w
      unfold Bad at hw
      push Not at hw
      obtain ⟨z, hz, h0, h1, h2⟩ := hw
      refine ⟨code z, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (lt_two_pow fun a ha ↦ ?_), ?_⟩,
        ?_⟩ <;> simp only [fs_code] at *
      · exact (h1 a ha).2
      · exact hz
      · exact ⟨h0, fun a ha ↦ (h1 a ha).1, h2⟩
    exact hcZ (Finset.mem_filter.mp hc).2
  have hX : Real N {i | i ∈ branch Z k m (i + 1)} := by
    refine STerm.real ?_
    have hE : DefinablePred N (fun ρ ↦ Extends Z k m
        (insert (de ℕ (ρ 0)) (de (Finset ℕ) (ρ 1))) (de ℕ (ρ 0) + 1)) := by
      unfold Extends Bad
      rdef [Term.natPair]
    have h1 : Term N (fun ρ ↦ branch Z k m (de ℕ (ρ 0) + 1)) :=
      Term.natRec (b := fun _ ↦ ∅) (s := fun i v _ ↦
        if Extends Z k m (insert i v) (i + 1) then insert i v else v) (.const ∅)
        (.ite hE (.finInsert (.ofDef (.var 0)) (.ofDef (.var 1))) (.ofDef (.var 1)))
        (.succ (.ofDef (.var 0)))
    have h2 : DefinablePred N (fun ρ ↦ de ℕ (ρ 0) ∈ branch Z k m (de ℕ (ρ 0) + 1)) :=
      Term.finMem (.ofDef (.var 0)) h1
    exact h2
  obtain ⟨z, hz, h0, h1, h2⟩ := h k m _ hX
  obtain ⟨n, hn⟩ := exists_bound z
  let i := (z ×ˢ Finset.range k).sup (fun p ↦ Nat.pair p.1 p.2) + 1
  have hi {a j : ℕ} (ha : a ∈ z) (hj : j < k) : Nat.pair a j < i :=
    Nat.lt_succ_of_le (Finset.le_sup (f := fun p : ℕ × ℕ ↦ Nat.pair p.1 p.2)
      (b := (a, j)) (by simp [ha, hj]))
  obtain ⟨w, hw, hwi⟩ := (branch_spec hbad i).1 n
  have key {a j : ℕ} (ha : a ∈ z) (hj : j < k) :
      Nat.pair a j ∈ w ↔ Nat.pair a j ∈ {i | i ∈ branch Z k m (i + 1)} := by
    rw [hwi _ (hi ha hj)]
    exact branch_mono (hi ha hj) (Nat.lt_succ_self _)
  exact hw z hz h0 (fun a ha ↦ ⟨h1 a ha, hn a ha⟩) fun j hj a ha b hb hX ↦
    (key hb hj).mpr (h2 j hj a ha b hb ((key ha hj).mp hX))

/-- Bigness can be tested on the colourings with classes in the model. -/
theorem big_of_classes {Z : Set (Finset ℕ)} (hZ : Real N Z)
    (h : ∀ (k : ℕ) (c : ℕ → ℕ), (∀ n, c n < k) → (∀ v, Real N {a | c a = v}) → ∀ m : ℕ,
      ∃ z ∈ Z, z.Nonempty ∧ (∀ a ∈ z, m ≤ a) ∧ ∃ v, ∀ a ∈ z, c a = v) : Big Z := by
  classical
  refine big_of_real hZ fun k m X hX ↦ ?_
  let c (a : ℕ) : ℕ := code ((Finset.range k).filter fun j ↦ Nat.pair a j ∈ X)
  have hc (a : ℕ) : c a < 2 ^ k := lt_two_pow fun b hb ↦ by
    simp only [c, fs_code, Finset.mem_filter, Finset.mem_range] at hb
    exact hb.1
  obtain ⟨z, hz, h0, h1, v, hv⟩ := h _ c hc (fun v ↦ by
    have he : {a | c a = v} = {a | ∀ j, (j < k ∧ Nat.pair a j ∈ X) ↔ j ∈ fs v} := by
      ext a
      simp only [Set.mem_ofPred_eq, c]
      constructor
      · rintro rfl j
        simp
      · intro h
        rw [← code_fs v]
        congr 1
        ext j
        rw [← h j]
        simp
    rw [he]
    refine STerm.real ?_
    rdef [Term.natPair]) m
  refine ⟨z, hz, h0, h1, fun j hj a ha b hb hX ↦ ?_⟩
  have he := code_inj ((hv a ha).trans (hv b hb).symm)
  have : j ∈ (Finset.range k).filter fun j ↦ Nat.pair a j ∈ X := by simp [hj, hX]
  rw [he] at this
  exact (Finset.mem_filter.mp this).2

end TopologyByExample.Forcing.FilterMiller
