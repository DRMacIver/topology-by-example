/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.bernstein_proof: an iterated-image proof of Cantor–Bernstein

Halbeisen 3.S.bernstein_proof. Given two injections `f : A → B` and `g : B → A`, the item builds two
decreasing chains of sets `A_n` and `B_n` by applying the composite `g ∘ f` repeatedly, starting from
`A_0 = A` and `B_0 = g[B]`, and sets `D` to be the intersection of the chain `A_n`. It states three
properties of these sets (a), (b) and (c), which the book leaves to the reader, and then concludes that
`|A_0| = |B_0|`.

The sets live in the types `α` and `β` of `A` and `B`: the chain is a chain of subsets of `α`, the
functions are total Lean functions, and the injection hypotheses are the book's, rendered as
`Set.MapsTo` together with `Set.InjOn`. The iterates `A_n` and `B_n` are `Nat.iterate` of the
image under `g ∘ f`, the set `D` is the intersection over all `n`, and the infinite unions written
with the ellipses in (a) and (b) are unions over all `n` of the listed pieces. Each of (a), (b) and (c)
is its own theorem, and the conclusion `|A_0| = |B_0|` is a theorem whose proof uses them. Only the
injectivity and mapping hypotheses are used; no further hypothesis is added.

The chain satisfies `A_(n+1) ⊆ B_n ⊆ A_n`, so the pieces `A_n \ B_n` and `B_n \ A_(n+1)` are the layers
between consecutive sets. The map `g ∘ f` carries each layer `A_n \ B_n` bijectively onto the next layer
`A_(n+1) \ B_(n+1)`. The conclusion is reached by a bijection `A_0 → B_0` that moves every point of the
layers `A_n \ B_n` one step along this map and fixes all other points of `A_0`; the fixed points are
exactly the pieces listed in (a) that lie outside the layers, which lie in `B_0`.

The item has no deferred parts. Mathlib's Schröder–Bernstein theorem is a different route to the
equality of cardinalities and is not used here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen 3.S.bernstein_proof (construction). One step of the construction: the image of a set
under the composite `g ∘ f`. -/
def bernsteinStep {α β : Type u} (f : α → β) (g : β → α) (S : Set α) : Set α :=
  (fun x => g (f x)) '' S

-- LOCAL DEF
/-- Halbeisen 3.S.bernstein_proof (construction). The set `A_n`: the `n`-th iterate of the step
applied to `A`, so `A_0 = A` and `A_(n+1) = (g ∘ f)[A_n]`. -/
def bernsteinA {α β : Type u} (f : α → β) (g : β → α) (A : Set α) (n : ℕ) : Set α :=
  (bernsteinStep f g)^[n] A

-- LOCAL DEF
/-- Halbeisen 3.S.bernstein_proof (construction). The set `B_n`: the `n`-th iterate of the step
applied to `g[B]`, so `B_0 = g[B]` and `B_(n+1) = (g ∘ f)[B_n]`. -/
def bernsteinB {α β : Type u} (f : α → β) (g : β → α) (B : Set β) (n : ℕ) : Set α :=
  (bernsteinStep f g)^[n] (g '' B)

-- LOCAL DEF
/-- Halbeisen 3.S.bernstein_proof (construction). The set `D`, the intersection of all the sets
`A_n`. -/
def bernsteinD {α β : Type u} (f : α → β) (g : β → α) (A : Set α) : Set α :=
  ⋂ n : ℕ, bernsteinA f g A n

section Helpers

variable {α β : Type u}

private lemma bernsteinA_succ (f : α → β) (g : β → α) (A : Set α) (n : ℕ) :
    bernsteinA f g A (n + 1) = bernsteinStep f g (bernsteinA f g A n) :=
  Function.iterate_succ_apply' _ _ _

private lemma bernsteinB_succ (f : α → β) (g : β → α) (B : Set β) (n : ℕ) :
    bernsteinB f g B (n + 1) = bernsteinStep f g (bernsteinB f g B n) :=
  Function.iterate_succ_apply' _ _ _

private lemma bernsteinStep_mono (f : α → β) (g : β → α) {S T : Set α} (h : S ⊆ T) :
    bernsteinStep f g S ⊆ bernsteinStep f g T :=
  Set.image_mono h

/-- The chain decreases: `A_(n+1) ⊆ A_n`. -/
private lemma bernsteinA_succ_subset {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hf : Set.MapsTo f A B) (hg : Set.MapsTo g B A) (n : ℕ) :
    bernsteinA f g A (n + 1) ⊆ bernsteinA f g A n := by
  induction n with
  | zero =>
    intro x hx
    have hx' : x ∈ bernsteinStep f g A := hx
    obtain ⟨a, ha, rfl⟩ := hx'
    exact hg (hf ha)
  | succ k ih =>
    rw [bernsteinA_succ f g A (k + 1)]
    calc bernsteinStep f g (bernsteinA f g A (k + 1))
        ⊆ bernsteinStep f g (bernsteinA f g A k) := bernsteinStep_mono f g ih
      _ = bernsteinA f g A (k + 1) := (bernsteinA_succ f g A k).symm

/-- Every `B_n` lies in the matching `A_n`. -/
private lemma bernsteinB_le_bernsteinA {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hg : Set.MapsTo g B A) (n : ℕ) : bernsteinB f g B n ⊆ bernsteinA f g A n := by
  induction n with
  | zero =>
    intro x hx
    have hx' : x ∈ g '' B := hx
    obtain ⟨b, hb, rfl⟩ := hx'
    exact hg hb
  | succ k ih =>
    rw [bernsteinB_succ f g B k, bernsteinA_succ f g A k]
    exact bernsteinStep_mono f g ih

/-- Every `A_(n+1)` lies in the set `B_n` between `A_(n+1)` and `A_n`. -/
private lemma bernsteinA_succ_subset_bernsteinB {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hf : Set.MapsTo f A B) (n : ℕ) : bernsteinA f g A (n + 1) ⊆ bernsteinB f g B n := by
  induction n with
  | zero =>
    intro x hx
    have hx' : x ∈ bernsteinStep f g A := hx
    obtain ⟨a, ha, rfl⟩ := hx'
    have hmem : g (f a) ∈ g '' B := ⟨f a, hf ha, rfl⟩
    exact hmem
  | succ k ih =>
    rw [bernsteinA_succ f g A (k + 1), bernsteinB_succ f g B k]
    exact bernsteinStep_mono f g ih

/-- The chain decreases through the `B`'s: `B_(n+1) ⊆ B_n`. -/
private lemma bernsteinB_succ_subset {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hf : Set.MapsTo f A B) (hg : Set.MapsTo g B A) (n : ℕ) :
    bernsteinB f g B (n + 1) ⊆ bernsteinB f g B n :=
  (bernsteinB_le_bernsteinA hg (n + 1)).trans (bernsteinA_succ_subset_bernsteinB hf n)

private lemma bernsteinA_anti {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hf : Set.MapsTo f A B) (hg : Set.MapsTo g B A) {n m : ℕ} (h : n ≤ m) :
    bernsteinA f g A m ⊆ bernsteinA f g A n :=
  (antitone_nat_of_succ_le (f := bernsteinA f g A) (bernsteinA_succ_subset hf hg)) h

private lemma bernsteinB_anti {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hf : Set.MapsTo f A B) (hg : Set.MapsTo g B A) {n m : ℕ} (h : n ≤ m) :
    bernsteinB f g B m ⊆ bernsteinB f g B n :=
  (antitone_nat_of_succ_le (f := bernsteinB f g B) (bernsteinB_succ_subset hf hg)) h

private lemma bernsteinA_subset {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hf : Set.MapsTo f A B) (hg : Set.MapsTo g B A) (n : ℕ) : bernsteinA f g A n ⊆ A :=
  bernsteinA_anti hf hg (Nat.zero_le n)

private lemma bernsteinD_subset_A (f : α → β) (g : β → α) (A : Set α) (n : ℕ) :
    bernsteinD f g A ⊆ bernsteinA f g A n :=
  fun _ hx => Set.mem_iInter.mp hx n

/-- The composite `g ∘ f` is injective on `A`. -/
private lemma injOn_comp {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A) (hg' : Set.InjOn g B) :
    Set.InjOn (fun x => g (f x)) A := by
  intro x hx y hy hxy
  exact hf' hx hy (hg' (hf hx) (hf hy) hxy)

/-- A point of `A_n` is carried by `g ∘ f` into `A_(n+1)`. -/
private lemma step_mem_succ {A : Set α} {f : α → β} {g : β → α} {n : ℕ} {x : α}
    (hx : x ∈ bernsteinA f g A n) : g (f x) ∈ bernsteinA f g A (n + 1) := by
  rw [bernsteinA_succ f g A n]
  exact Set.mem_image_of_mem (fun y => g (f y)) hx

/-- The map `g ∘ f` carries each layer `A_n \ B_n` bijectively onto the next layer. -/
private lemma image_diff_eq {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A) (hg : Set.MapsTo g B A)
    (hg' : Set.InjOn g B) (n : ℕ) :
    (fun x => g (f x)) '' (bernsteinA f g A n \ bernsteinB f g B n) =
      bernsteinA f g A (n + 1) \ bernsteinB f g B (n + 1) := by
  have hI : Set.InjOn (fun x => g (f x)) (bernsteinA f g A n) :=
    (injOn_comp hf hf' hg').mono (bernsteinA_subset hf hg n)
  have e1 : (fun x => g (f x)) '' bernsteinA f g A n = bernsteinA f g A (n + 1) :=
    (bernsteinA_succ f g A n).symm
  have e2 : (fun x => g (f x)) '' (bernsteinA f g A n ∩ bernsteinB f g B n) =
      bernsteinB f g B (n + 1) := by
    rw [Set.inter_eq_right.mpr (bernsteinB_le_bernsteinA hg n)]
    exact (bernsteinB_succ f g B n).symm
  rw [hI.image_sdiff, e1, e2]

/-- A point of a layer is carried into the next layer. -/
private lemma step_mem_diff {A : Set α} {B : Set β} {f : α → β} {g : β → α}
    (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A) (hg : Set.MapsTo g B A)
    (hg' : Set.InjOn g B) {n : ℕ} {x : α}
    (hx : x ∈ bernsteinA f g A n \ bernsteinB f g B n) :
    g (f x) ∈ bernsteinA f g A (n + 1) \ bernsteinB f g B (n + 1) := by
  have h : g (f x) ∈ (fun y => g (f y)) '' (bernsteinA f g A n \ bernsteinB f g B n) :=
    Set.mem_image_of_mem (fun y => g (f y)) hx
  rw [image_diff_eq hf hf' hg hg' n] at h
  exact h

/-- If a point of `A_0` lies in no `A_n` ... (first exit from the decreasing chain). -/
private lemma exists_first_exit {γ : Type*} (S : ℕ → Set γ) (x : γ) (h0 : x ∈ S 0)
    (hall : ¬ ∀ n, x ∈ S n) : ∃ m, x ∉ S (m + 1) ∧ x ∈ S m := by
  classical
  have hex : ∃ n, x ∉ S n := not_forall.mp hall
  have hk := Nat.find_spec hex
  have hpos : Nat.find hex ≠ 0 := by
    intro h0'
    rw [h0'] at hk
    exact hk h0
  obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero hpos
  refine ⟨m, ?_, ?_⟩
  · have hm' : m + 1 = Nat.find hex := hm.symm
    rw [hm']
    exact hk
  · by_contra hcon
    exact Nat.find_min hex (show m < Nat.find hex by omega) hcon

end Helpers

/-- Halbeisen 3.S.bernstein_proof (a). The set `A_0` is the union of `D`, of the pieces `A_n \ B_n`
and of the pieces `B_n \ A_(n+1)`, over all `n`. -/
theorem bernsteinA_zero_eq_bernsteinD_union {α β : Type u} (A : Set α) (B : Set β) (f : α → β)
    (g : β → α) (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A) (hg : Set.MapsTo g B A)
    (hg' : Set.InjOn g B) :
    bernsteinA f g A 0 =
      bernsteinD f g A ∪ (⋃ n : ℕ, (bernsteinA f g A n \ bernsteinB f g B n)) ∪
        (⋃ n : ℕ, (bernsteinB f g B n \ bernsteinA f g A (n + 1))) := by
  have _ := hf'
  have _ := hg'
  ext x
  constructor
  · intro hx
    by_cases hall : ∀ n, x ∈ bernsteinA f g A n
    · exact Or.inl (Or.inl (Set.mem_iInter.mpr hall))
    · obtain ⟨m, hm1, hm2⟩ := exists_first_exit (bernsteinA f g A) x hx hall
      by_cases hB : x ∈ bernsteinB f g B m
      · exact Or.inr (Set.mem_iUnion.mpr ⟨m, Set.mem_sdiff_of_mem hB hm1⟩)
      · exact Or.inl (Or.inr (Set.mem_iUnion.mpr ⟨m, Set.mem_sdiff_of_mem hm2 hB⟩))
  · rintro ((hD | hX) | hY)
    · exact bernsteinD_subset_A f g A 0 hD
    · obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hX
      exact bernsteinA_anti hf hg (Nat.zero_le n) hn.1
    · obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hY
      exact bernsteinA_anti hf hg (Nat.zero_le n) (bernsteinB_le_bernsteinA hg n hn.1)

/-- Halbeisen 3.S.bernstein_proof (b). The set `B_0` is the union of `D`, of the pieces
`B_n \ A_(n+1)` and of the pieces `A_(n+1) \ B_(n+1)`, over all `n`. -/
theorem bernsteinB_zero_eq_bernsteinD_union {α β : Type u} (A : Set α) (B : Set β) (f : α → β)
    (g : β → α) (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A) (hg : Set.MapsTo g B A)
    (hg' : Set.InjOn g B) :
    bernsteinB f g B 0 =
      bernsteinD f g A ∪ (⋃ n : ℕ, (bernsteinB f g B n \ bernsteinA f g A (n + 1))) ∪
        (⋃ n : ℕ, (bernsteinA f g A (n + 1) \ bernsteinB f g B (n + 1))) := by
  have _ := hf'
  have _ := hg'
  ext x
  constructor
  · intro hx
    have hA0 : x ∈ bernsteinA f g A 0 := bernsteinB_le_bernsteinA hg 0 hx
    by_cases hall : ∀ n, x ∈ bernsteinA f g A n
    · exact Or.inl (Or.inl (Set.mem_iInter.mpr hall))
    · obtain ⟨m, hm1, hm2⟩ := exists_first_exit (bernsteinA f g A) x hA0 hall
      by_cases hB : x ∈ bernsteinB f g B m
      · exact Or.inl (Or.inr (Set.mem_iUnion.mpr ⟨m, Set.mem_sdiff_of_mem hB hm1⟩))
      · cases m with
        | zero => exact absurd hx hB
        | succ j => exact Or.inr (Set.mem_iUnion.mpr ⟨j, Set.mem_sdiff_of_mem hm2 hB⟩)
  · rintro ((hD | hY) | hZ)
    · exact bernsteinA_succ_subset_bernsteinB hf 0 (bernsteinD_subset_A f g A 1 hD)
    · obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hY
      exact bernsteinB_anti hf hg (Nat.zero_le n) hn.1
    · obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hZ
      exact bernsteinB_anti hf hg (Nat.zero_le n) (bernsteinA_succ_subset_bernsteinB hf n hn.1)

/-- Halbeisen 3.S.bernstein_proof (c). For every `n`, the set `A_n \ B_n` has the same cardinality as
`A_(n+1) \ B_(n+1)`. -/
theorem card_bernsteinA_diff_eq_succ {α β : Type u} (A : Set α) (B : Set β) (f : α → β)
    (g : β → α) (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A) (hg : Set.MapsTo g B A)
    (hg' : Set.InjOn g B) (n : ℕ) :
    Cardinal.mk (bernsteinA f g A n \ bernsteinB f g B n : Set α) =
      Cardinal.mk (bernsteinA f g A (n + 1) \ bernsteinB f g B (n + 1) : Set α) := by
  have hI : Set.InjOn (fun x => g (f x)) (bernsteinA f g A n \ bernsteinB f g B n) :=
    (injOn_comp hf hf' hg').mono (fun x hx => bernsteinA_subset hf hg n hx.1)
  rw [← Cardinal.mk_image_eq_of_injOn _ _ hI, image_diff_eq hf hf' hg hg' n]

/-- Halbeisen 3.S.bernstein_proof (proof step). The pieces used in the regrouping of the proof are
pairwise disjoint: the layers `A_n \ B_n` and `B_n \ A_(n+1)` are disjoint from one another for
distinct indices and across the two families, and the set `D` is disjoint from every layer. -/
theorem bernstein_pieces_pairwise_disjoint {α β : Type u} (A : Set α) (B : Set β) (f : α → β)
    (g : β → α) (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A) (hg : Set.MapsTo g B A)
    (hg' : Set.InjOn g B) :
    (∀ m n : ℕ, m ≠ n →
      Disjoint (bernsteinA f g A m \ bernsteinB f g B m) (bernsteinA f g A n \ bernsteinB f g B n)) ∧
    (∀ m n : ℕ, m ≠ n →
      Disjoint (bernsteinB f g B m \ bernsteinA f g A (m + 1))
        (bernsteinB f g B n \ bernsteinA f g A (n + 1))) ∧
    (∀ m n : ℕ,
      Disjoint (bernsteinA f g A m \ bernsteinB f g B m)
        (bernsteinB f g B n \ bernsteinA f g A (n + 1))) ∧
    (∀ n : ℕ, Disjoint (bernsteinD f g A) (bernsteinA f g A n \ bernsteinB f g B n)) ∧
    (∀ n : ℕ, Disjoint (bernsteinD f g A) (bernsteinB f g B n \ bernsteinA f g A (n + 1))) := by
  have _ := hf'
  have _ := hg'
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro m n hmn
    rcases Nat.lt_or_gt_of_ne hmn with h | h
    · exact Set.disjoint_left.mpr fun x hxm hxn =>
        hxm.2 (bernsteinA_succ_subset_bernsteinB hf m
          (bernsteinA_anti hf hg (Nat.succ_le_of_lt h) hxn.1))
    · refine Disjoint.symm ?_
      exact Set.disjoint_left.mpr fun x hxn hxm =>
        hxn.2 (bernsteinA_succ_subset_bernsteinB hf n
          (bernsteinA_anti hf hg (Nat.succ_le_of_lt h) hxm.1))
  · intro m n hmn
    rcases Nat.lt_or_gt_of_ne hmn with h | h
    · exact Set.disjoint_left.mpr fun x hxm hxn =>
        hxm.2 (bernsteinA_anti hf hg (Nat.succ_le_of_lt h)
          (bernsteinB_le_bernsteinA hg n hxn.1))
    · refine Disjoint.symm ?_
      exact Set.disjoint_left.mpr fun x hxn hxm =>
        hxn.2 (bernsteinA_anti hf hg (Nat.succ_le_of_lt h)
          (bernsteinB_le_bernsteinA hg m hxm.1))
  · intro m n
    rcases le_or_gt m n with h | h
    · exact Set.disjoint_left.mpr fun x hxm hyn => hxm.2 (bernsteinB_anti hf hg h hyn.1)
    · exact Set.disjoint_left.mpr fun x hxm hyn =>
        hyn.2 (bernsteinA_anti hf hg (Nat.succ_le_of_lt h) hxm.1)
  · intro n
    exact Set.disjoint_left.mpr fun x hD hX =>
      hX.2 (bernsteinA_succ_subset_bernsteinB hf n (bernsteinD_subset_A f g A (n + 1) hD))
  · intro n
    exact Set.disjoint_left.mpr fun x hD hY =>
      hY.2 (bernsteinD_subset_A f g A (n + 1) hD)

/-- Halbeisen 3.S.bernstein_proof (conclusion). The cardinality of `A_0` equals that of `B_0`, that
is, `|A| = |g[B]|`. The proof builds a bijection `A_0 → B_0`: it moves each point of a layer
`A_n \ B_n` to its image under `g ∘ f`, which is a point of the next layer by (c) and the layer
identity, and fixes every other point of `A_0`; by (a) those fixed points lie in `B_0`. -/
theorem card_bernsteinA_zero_eq_card_bernsteinB_zero {α β : Type u} (A : Set α) (B : Set β)
    (f : α → β) (g : β → α) (hf : Set.MapsTo f A B) (hf' : Set.InjOn f A)
    (hg : Set.MapsTo g B A) (hg' : Set.InjOn g B) :
    Cardinal.mk (bernsteinA f g A 0 : Set α) = Cardinal.mk (bernsteinB f g B 0 : Set α) := by
  classical
  obtain ⟨P, hP⟩ : ∃ P : Set α, P = ⋃ n : ℕ, (bernsteinA f g A n \ bernsteinB f g B n) :=
    ⟨_, rfl⟩
  have memP : ∀ x, x ∈ P ↔ ∃ n, x ∈ bernsteinA f g A n \ bernsteinB f g B n := by
    intro x
    rw [hP]
    exact Set.mem_iUnion
  obtain ⟨φ, hφ⟩ : ∃ φ : α → α, ∀ x, φ x = if x ∈ P then g (f x) else x :=
    ⟨fun x => if x ∈ P then g (f x) else x, fun x => rfl⟩
  have hφP : ∀ x, x ∈ P → φ x = g (f x) := fun x hx => by rw [hφ x]; simp [hx]
  have hφN : ∀ x, x ∉ P → φ x = x := fun x hx => by rw [hφ x]; simp [hx]
  have hbij : Set.BijOn φ (bernsteinA f g A 0) (bernsteinB f g B 0) := by
    refine ⟨?_, ?_, ?_⟩
    · intro x hx
      by_cases hxP : x ∈ P
      · obtain ⟨n, hn⟩ := (memP x).mp hxP
        rw [hφP x hxP]
        exact bernsteinB_anti hf hg (Nat.zero_le n)
          (bernsteinA_succ_subset_bernsteinB hf n (step_mem_succ hn.1))
      · rw [hφN x hxP]
        rw [bernsteinA_zero_eq_bernsteinD_union A B f g hf hf' hg hg'] at hx
        rcases hx with (hD | hX) | hY
        · exact bernsteinA_succ_subset_bernsteinB hf 0 (bernsteinD_subset_A f g A 1 hD)
        · exact absurd ((memP x).mpr (Set.mem_iUnion.mp hX)) hxP
        · obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hY
          exact bernsteinB_anti hf hg (Nat.zero_le n) hn.1
    · intro x hx y hy hxy
      have hxA : x ∈ A := hx
      have hyA : y ∈ A := hy
      by_cases hxP : x ∈ P
      · by_cases hyP : y ∈ P
        · rw [hφP x hxP, hφP y hyP] at hxy
          exact injOn_comp hf hf' hg' hxA hyA hxy
        · rw [hφP x hxP, hφN y hyP] at hxy
          obtain ⟨n, hn⟩ := (memP x).mp hxP
          have h2 := step_mem_diff hf hf' hg hg' hn
          rw [hxy] at h2
          exact absurd ((memP y).mpr ⟨n + 1, h2⟩) hyP
      · by_cases hyP : y ∈ P
        · rw [hφN x hxP, hφP y hyP] at hxy
          obtain ⟨n, hn⟩ := (memP y).mp hyP
          have h2 := step_mem_diff hf hf' hg hg' hn
          rw [← hxy] at h2
          exact absurd ((memP x).mpr ⟨n + 1, h2⟩) hxP
        · rw [hφN x hxP, hφN y hyP] at hxy
          exact hxy
    · intro z hz
      by_cases hzP : z ∈ P
      · obtain ⟨k, hk⟩ := (memP z).mp hzP
        cases k with
        | zero => exact absurd hz hk.2
        | succ j =>
          have hImg : z ∈ (fun y => g (f y)) '' (bernsteinA f g A j \ bernsteinB f g B j) := by
            rw [image_diff_eq hf hf' hg hg' j]
            exact hk
          obtain ⟨x, hx, hxz⟩ := hImg
          have hxP : x ∈ P := (memP x).mpr ⟨j, hx⟩
          exact ⟨x, bernsteinA_anti hf hg (Nat.zero_le j) hx.1, by rw [hφP x hxP]; exact hxz⟩
      · exact ⟨z, bernsteinB_le_bernsteinA hg 0 hz, hφN z hzP⟩
  exact Cardinal.mk_congr (Set.BijOn.equiv φ hbij)

end Halbeisen
