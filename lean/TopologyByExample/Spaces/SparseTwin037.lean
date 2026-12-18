/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.SparseTwin037`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.IncidenceLabels
section _Consolidated_001

/-!
# Distinct multiplicities for differences

In a countably infinite group, choose an infinite set in which each nonidentity
difference occurs finitely often. The number of occurrences identifies the difference
up to inversion. At each finite stage add fresh pairs far from all previous points
with respect to the differences already processed. By choosing between two
multiplicities at each step, we can encode any binary sequence in their range.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.Spaces.Incidence

variable {G : Type*} [Group G]

/-- Starting points of pairs with prescribed right difference. -/
def pairs (S : Set G) (d : G) := {x ∈ S | x * d ∈ S}

/-- Finite multiplicities identify nontrivial differences up to inversion. -/
structure Labels (S : Set G) : Prop where
  /-- There are infinitely many points. -/
  infinite : S.Infinite
  /-- Each nonidentity difference occurs only finitely often. -/
  finite : ∀ d : G, d ≠ 1 → (pairs S d).Finite
  /-- Equal counts identify the same inverse class. -/
  distinguish : ∀ d : G, d ≠ 1 → ∀ e : G, e ≠ 1 → (pairs S d).ncard = (pairs S e).ncard →
    d = e ∨ d = e⁻¹

private theorem inv_count (s : Set G) (d : G) :
    (pairs s d⁻¹).ncard = (pairs s d).ncard := by
  have h : pairs s d⁻¹ = (fun x ↦ x * d) '' pairs s d := by
    ext x
    constructor
    · intro hx
      exact ⟨x * d⁻¹, ⟨hx.2, by simpa using hx.1⟩, by simp⟩
    · rintro ⟨y, hy, rfl⟩
      exact ⟨hy.2, by simpa using hy.1⟩
  rw [h, ncard_image_of_injective _ (fun _ _ ↦ mul_right_cancel)]

variable [Infinite G]

omit [Infinite G] in
private theorem outside {s : Set G} (hs : s.Finite) (g : G) :
    ∀ᶠ x in cofinite, x * g ∉ s := by
  have hi : Function.Injective (fun x ↦ x * g) := fun _ _ ↦ mul_right_cancel
  apply hi.tendsto_cofinite.eventually (p := fun x ↦ x ∉ s)
  simpa only [eventually_cofinite, not_not, ofPred_mem_eq] using hs

private theorem grow {s P F : Set G} (hs : s.Finite) (hp : P.Finite) (hf : F.Finite)
    (h₁ : 1 ∉ P) (hd : Disjoint s F) (d : G) (h : d ∉ P) (hi : d⁻¹ ∉ P) :
    ∃ t : Set G, t.Finite ∧ s ⊆ t ∧ Disjoint t F ∧ (∀ e ∈ P, pairs t e = pairs s e) ∧
      (pairs s d).ncard < (pairs t d).ncard := by
  have hev : ∀ᶠ u in cofinite, ∀ e ∈ P, u * e ∉ s ∧ u * d * e ∉ s ∧
      u * e⁻¹ ∉ s ∧ u * d * e⁻¹ ∉ s := by
    refine (eventually_all_finite hp).mpr fun e _ ↦ ?_
    simpa only [mul_assoc] using (outside hs e).and ((outside hs (d * e)).and
      ((outside hs e⁻¹).and (outside hs (d * e⁻¹))))
  obtain ⟨u, hu, hu₁, hu₂, hu₃⟩ := (hev.and ((outside hs 1).and
    ((outside hf 1).and (outside hf d)))).exists
  rw [mul_one] at hu₁ hu₂
  let t := insert u (insert (u * d) s)
  have hst : s ⊆ t := fun _ hx ↦ Or.inr (Or.inr hx)
  have ht : t.Finite := (hs.insert _).insert _
  refine ⟨t, ht, hst, disjoint_left.mpr ?_, ?_, ?_⟩
  · rintro x (rfl | rfl | hx) hx'
    · exact hu₂ hx'
    · exact hu₃ hx'
    · exact disjoint_left.mp hd hx hx'
  · intro e he
    obtain ⟨ha, hb, hc, hd'⟩ := hu e he
    have ne : e ≠ 1 := by rintro rfl; contradiction
    have ne' : e ≠ d := by rintro rfl; contradiction
    have ne'' : e ≠ d⁻¹ := by rintro rfl; contradiction
    ext x
    refine ⟨?_, fun hx ↦ ⟨hst hx.1, hst hx.2⟩⟩
    rintro ⟨hx, hx'⟩
    rcases hx with rfl | rfl | hx
    · simp only [mem_insert_iff, mul_eq_left, ne, mul_right_inj, ne', ha, or_self, t] at hx'
    · rcases hx' with hh | hh | hh
      · exact (ne'' (mul_left_cancel (a := u * d) (by simpa using hh))).elim
      · exact (ne (mul_left_cancel (a := u * d) (by simpa using hh))).elim
      · exact (hb hh).elim
    · rcases hx' with hh | hh | hh
      · exact (hc (by rwa [← hh, mul_inv_cancel_right])).elim
      · exact (hd' (by rwa [← hh, mul_inv_cancel_right])).elim
      · exact ⟨hx, hh⟩
  · refine ncard_lt_ncard ?_ (ht.subset fun _ hx ↦ hx.1)
    exact ⟨fun _ hx ↦ ⟨hst hx.1, hst hx.2⟩, fun hsub ↦ hu₁
      (hsub (show u ∈ pairs t d from ⟨Or.inl rfl, Or.inr (Or.inl rfl)⟩)).1⟩

private theorem grow_many {P F : Set G} (hp : P.Finite) (hf : F.Finite)
    (h₁ : 1 ∉ P) (d : G) (h : d ∉ P) (hi : d⁻¹ ∉ P) (s : Set G) (hs : s.Finite)
    (hd : Disjoint s F) (n : ℕ) :
    ∃ t : Set G, t.Finite ∧ s ⊆ t ∧ Disjoint t F ∧ (∀ e ∈ P, pairs t e = pairs s e) ∧
      n ≤ (pairs t d).ncard := by
  induction n with
  | zero => exact ⟨s, hs, Subset.rfl, hd, fun _ _ ↦ rfl, Nat.zero_le _⟩
  | succ n ih =>
    obtain ⟨u, hu, hsu, hd', he, hn⟩ := ih
    obtain ⟨t, ht, hut, hd'', he', hn'⟩ := grow hu hp hf h₁ hd' d h hi
    exact ⟨t, ht, hsu.trans hut, hd'', fun e hee ↦ (he' e hee).trans (he e hee), by omega⟩

private structure Stage (F : Set G) where
  s : Set G
  P : Set G
  hs : s.Finite
  hp : P.Finite
  hd : Disjoint s F
  one : 1 ∉ P
  inv : ∀ d ∈ P, d⁻¹ ∈ P
  pos : ∀ d ∈ P, (pairs s d).Nonempty
  diff : ∀ d ∈ P, ∀ e ∈ P, (pairs s d).ncard = (pairs s e).ncard → d = e ∨ d = e⁻¹

variable {F : Set G}

private def Extends (a b : Stage F) : Prop :=
  a.s ⊆ b.s ∧ a.P ⊆ b.P ∧ ∀ e ∈ a.P, pairs b.s e = pairs a.s e

private theorem fresh_successor (hf : F.Finite) (a : Stage F) (d : G)
    (hm : d ≠ 1 ∧ d ∉ a.P) (k : ℕ) :
    ∃ b : Stage F, Extends a b ∧ d ∈ b.P ∧ a.s.ncard + k < (pairs b.s d).ncard ∧
      ∀ e ∈ b.P, e ∉ a.P → (pairs b.s e).ncard = (pairs b.s d).ncard := by
  have hi : d⁻¹ ∉ a.P := fun h ↦ hm.2 (by simpa using a.inv _ h)
  obtain ⟨s, hs, hsub, hd, he, hn⟩ := grow_many a.hp hf a.one d hm.2 hi a.s a.hs a.hd
    (a.s.ncard + k + 1)
  let P := insert d (insert d⁻¹ a.P)
  have large (e : G) (he' : e ∈ a.P) : (pairs s e).ncard < (pairs s d).ncard := by
    rw [he _ he']
    exact lt_of_le_of_lt (ncard_le_ncard (fun _ hx ↦ hx.1) a.hs) (by omega)
  have positive (e : G) (he' : e ∈ P) : (pairs s e).Nonempty := by
    rcases he' with rfl | rfl | h
    · exact (ncard_pos (hs.subset fun _ (hx : _ ∈ pairs s e) ↦ hx.1)).mp (by omega)
    · rw [← ncard_pos (hs.subset fun _ (hx : _ ∈ pairs s d⁻¹) ↦ hx.1), inv_count]; omega
    · rw [he e h]; exact a.pos e h
  refine ⟨⟨s, P, hs, (a.hp.insert _).insert _, hd, ?_, ?_, positive, ?_⟩,
    ⟨hsub, fun _ h ↦ Or.inr (Or.inr h), he⟩, Or.inl rfl, hn, ?_⟩
  · simp only [mem_insert_iff, Ne.symm hm.1, one_eq_inv, hm.1, a.one, or_self, not_false_eq_true, P]
  · rintro e (rfl | rfl | h)
    · exact Or.inr (Or.inl rfl)
    · exact Or.inl (inv_inv _)
    · exact Or.inr (Or.inr (a.inv e h))
  · rintro e (rfl | rfl | h) f (rfl | rfl | k) heq
    · exact Or.inl rfl
    · exact Or.inr (inv_inv _).symm
    · exact ((large f k).ne heq.symm).elim
    · exact Or.inr rfl
    · exact Or.inl rfl
    · rw [inv_count] at heq; exact ((large f k).ne heq.symm).elim
    · exact ((large e h).ne heq).elim
    · rw [inv_count] at heq; exact ((large e h).ne heq).elim
    · rw [he e h, he f k] at heq
      exact a.diff e h f k heq
  · rintro e (rfl | rfl | h) h'
    · rfl
    · exact inv_count _ _
    · contradiction

omit [Infinite G] in
private theorem count_le (a : Stage F) (d : G) : (pairs a.s d).ncard ≤ a.s.ncard :=
  ncard_le_ncard (fun _ hx ↦ hx.1) a.hs

/-- At either child, process the requested difference or a fresh one if unnecessary.
The lower child's new count lies in a gap in the upper child's counts. -/
private theorem fork (hf : F.Finite) (a : Stage F) (e : G) :
    ∃ t : Bool → Stage F,
      (∀ i, Extends a (t i) ∧ (e ≠ 1 → e ∈ (t i).P) ∧
        ∀ f ∈ (t i).P, f ∉ a.P → a.s.ncard < (pairs (t i).s f).ncard) ∧
      ∃ d ∈ (t false).P, a.s.ncard < (pairs (t false).s d).ncard ∧
        (pairs (t false).s d).ncard < (t true).s.ncard ∧
        ∀ f ∈ (t true).P, f ∉ a.P → (pairs (t false).s d).ncard < (pairs (t true).s f).ncard := by
  obtain ⟨d, hd, he⟩ : ∃ d : G, (d ≠ 1 ∧ d ∉ a.P) ∧ (e ≠ 1 → e ∉ a.P → e = d) := by
    by_cases h : e ≠ 1 ∧ e ∉ a.P
    · exact ⟨e, h, fun _ _ ↦ rfl⟩
    obtain ⟨d, hd⟩ := (a.hp.insert 1).exists_notMem
    exact ⟨d, by simpa using hd, fun hn hp ↦ (h ⟨hn, hp⟩).elim⟩
  obtain ⟨b, hb, hbd, hbl, hbe⟩ := fresh_successor hf a d hd 0
  obtain ⟨c, hc, hcd, hcl, hce⟩ := fresh_successor hf a d hd b.s.ncard
  have hlt : (pairs b.s d).ncard < (pairs c.s d).ncard :=
    lt_of_le_of_lt (count_le b d) (by omega)
  have mem (z : Stage F) (hz : Extends a z) (hzd : d ∈ z.P) (hne : e ≠ 1) : e ∈ z.P := by
    by_cases h : e ∈ a.P
    · exact hz.2.1 h
    · rwa [he hne h]
  refine ⟨fun i ↦ if i then c else b, ?_, d, hbd, hbl,
    hlt.trans_le (count_le c d), fun f hf' hfa ↦ ?_⟩
  · rintro (_ | _)
    · exact ⟨hb, mem b hb hbd, fun f hf' ha ↦ (hbe f hf' ha).symm ▸
        (show a.s.ncard < (pairs b.s d).ncard from hbl)⟩
    · exact ⟨hc, mem c hc hcd, fun f hf' ha ↦ (hce f hf' ha).symm ▸
        (show a.s.ncard < (pairs c.s d).ncard by omega)⟩
  · exact hlt.trans_eq (hce f hf' hfa).symm

private theorem limit_labels (b : ℕ → Stage F)
    (hmono : ∀ i j : ℕ, i ≤ j → Extends (b i) (b j))
    (hall : ∀ d : G, d ≠ 1 → ∃ i, d ∈ (b i).P) :
    ∃ S : Set G, Labels S ∧ (b 0).s ⊆ S ∧ Disjoint S F ∧
      ∀ i, ∀ e ∈ (b i).P, pairs S e = pairs (b i).s e := by
  let S := ⋃ n, (b n).s
  have hsub (n) : (b n).s ⊆ S := subset_iUnion (fun n ↦ (b n).s) n
  have he (n) (d : G) (hd : d ∈ (b n).P) : pairs S d = pairs (b n).s d := by
    ext x
    refine ⟨fun hx ↦ ?_, fun hx ↦ ⟨hsub n hx.1, hsub n hx.2⟩⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx.1
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx.2
    let k := max n (max i j)
    rw [← (hmono n k (le_max_left _ _)).2.2 d hd]
    exact ⟨(hmono i k (by dsimp [k]; omega)).1 hi, (hmono j k (by dsimp [k]; omega)).1 hj⟩
  refine ⟨S, ⟨?_, ?_, ?_⟩, hsub 0, ?_, he⟩
  · intro hs
    apply (infinite_univ (α := G))
    apply (((hs.prod hs).image (fun p ↦ p.1⁻¹ * p.2)).insert 1).subset
    intro d _
    by_cases hd : d = 1
    · exact Or.inl hd
    obtain ⟨n, hn⟩ := hall d hd
    obtain ⟨x, hx⟩ := (b n).pos d hn
    exact Or.inr ⟨(x, x*d), ⟨hsub n hx.1, hsub n hx.2⟩, by simp⟩
  · intro d hd
    obtain ⟨n, hn⟩ := hall d hd
    rw [he n d hn]
    exact (b n).hs.subset (fun _ h ↦ h.1)
  · intro d hd e he' h
    obtain ⟨i, hi⟩ := hall d hd
    obtain ⟨j, hj⟩ := hall e he'
    have hi' := (hmono i (max i j) (le_max_left _ _)).2.1 hi
    have hj' := (hmono j (max i j) (le_max_right _ _)).2.1 hj
    rw [he _ _ hi', he _ _ hj'] at h
    exact (b _).diff _ hi' _ hj' h
  · apply disjoint_left.mpr
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact disjoint_left.mp (b i).hd hi

private theorem family (hf : F.Finite) (a : Stage F) [Countable G] :
    ∃ S : (ℕ → Bool) → Set G,
      (∀ x, Labels (S x) ∧ a.s ⊆ S x ∧ Disjoint (S x) F ∧
        ∀ e ∈ a.P, pairs (S x) e = pairs a.s e) ∧
      Function.Injective (fun x ↦ {k : ℕ | ∃ d : G, d ≠ 1 ∧ (pairs (S x) d).ncard = k}) := by
  obtain ⟨f, hsurj⟩ := exists_surjective_nat G
  choose g hg hgap using fork hf
  let b (x : ℕ → Bool) : ℕ → Stage F := Nat.rec a (fun i s ↦ g s (f i) (x i))
  have step (x : ℕ → Bool) (i : ℕ) : Extends (b x i) (b x (i + 1)) ∧
      (f i ≠ 1 → f i ∈ (b x (i + 1)).P) ∧
      ∀ e ∈ (b x (i + 1)).P, e ∉ (b x i).P →
        (b x i).s.ncard < (pairs (b x (i + 1)).s e).ncard :=
    hg (b x i) (f i) (x i)
  have hmono (x : ℕ → Bool) (i j : ℕ) (hij : i ≤ j) : Extends (b x i) (b x j) := by
    induction j, hij using Nat.le_induction with
    | base => exact ⟨Subset.rfl, Subset.rfl, fun _ _ ↦ rfl⟩
    | succ j hj ih =>
      have he := (step x j).1
      exact ⟨ih.1.trans he.1, ih.2.1.trans he.2.1, fun e h ↦
        (he.2.2 e (ih.2.1 h)).trans (ih.2.2 e h)⟩
  have hall (x : ℕ → Bool) (d : G) (hd : d ≠ 1) : ∃ i, d ∈ (b x i).P := by
    obtain ⟨i, rfl⟩ := hsurj d
    exact ⟨i+1, (step x i).2.1 hd⟩
  choose S hS hs hd he using fun x ↦ limit_labels (b x) (hmono x) (hall x)
  refine ⟨S, fun x ↦ ⟨hS x, hs x, hd x, he x 0⟩, ?_⟩
  -- A multiplicity bounded by the size of the current stage is already fixed there.
  have early (x : ℕ → Bool) (i : ℕ) (e : G) (hne : e ≠ 1)
      (hle : (pairs (S x) e).ncard ≤ (b x i).s.ncard) : e ∈ (b x i).P := by
    obtain ⟨j, hj⟩ := hall x e hne
    rcases le_total j i with h | h
    · exact (hmono x j i h).2.1 hj
    induction j, h using Nat.le_induction with
    | base => exact hj
    | succ j hj' ih =>
      apply ih
      by_contra hn
      have hl := (step x j).2.2 e hj hn
      rw [← he x (j+1) e hj] at hl
      exact hl.not_ge (hle.trans (ncard_le_ncard (hmono x i j hj').1 (b x j).hs))
  let R (x : ℕ → Bool) := {k : ℕ | ∃ d : G, d ≠ 1 ∧ (pairs (S x) d).ncard = k}
  have split (x y : ℕ → Bool) (i : ℕ) (h : b x i = b y i) (hx : x i = false)
      (hy : y i = true) (hr : R x = R y) : False := by
    have ex : b x (i+1) = g (b y i) (f i) false := by
      change g (b x i) (f i) (x i) = _
      rw [h, hx]
    have ey : b y (i+1) = g (b y i) (f i) true := by
      change g (b y i) (f i) (y i) = _
      rw [hy]
    have gap := hgap (b y i) (f i)
    rw [← ex, ← ey] at gap
    obtain ⟨d, hd', hl, hu, hmiss⟩ := gap
    have hm : (pairs (b x (i+1)).s d).ncard ∈ R x :=
      ⟨d, fun heq ↦ (b x (i+1)).one (heq ▸ hd'), by rw [he x (i+1) d hd']⟩
    rw [hr] at hm
    obtain ⟨e, hne, hc⟩ := hm
    have hem := early y (i+1) e hne (hc.le.trans hu.le)
    by_cases hp : e ∈ (b y i).P
    · rw [he y i e hp] at hc
      exact hl.not_ge (hc.ge.trans (count_le (b y i) e))
    · rw [he y (i+1) e hem] at hc
      exact (hmiss e hem hp).ne hc.symm
  intro x y hr
  have bit (i : ℕ) (h : b x i = b y i) : x i = y i := by
    cases hx : x i <;> cases hy : y i
    · rfl
    · exact (split x y i h hx hy hr).elim
    · exact (split y x i h.symm hy hx hr.symm).elim
    · rfl
  funext i
  apply bit
  induction i with
  | zero => rfl
  | succ i ih =>
    change g (b x i) (f i) (x i) = g (b y i) (f i) (y i)
    rw [bit i ih, ih]

private theorem realize (hf : F.Finite) (a : Stage F) [Countable G] :
    ∃ S : Set G, Labels S ∧ a.s ⊆ S ∧ Disjoint S F ∧ ∀ e ∈ a.P, pairs S e = pairs a.s e := by
  obtain ⟨S, hS, -⟩ := family hf a
  exact ⟨_, hS (fun _ ↦ false)⟩

/-- Continuum many sets of labels with distinct ranges of multiplicities. -/
theorem exists_many_labels (G : Type*) [Group G] [Infinite G] [Countable G] :
    ∃ S : (ℕ → Bool) → Set G, (∀ x, Labels (S x)) ∧
      Function.Injective (fun x ↦ {k : ℕ | ∃ d : G, d ≠ 1 ∧ (pairs (S x) d).ncard = k}) := by
  let a : Stage (∅ : Set G) := ⟨∅, ∅, finite_empty, finite_empty, by simp, by simp,
    by simp, by simp, by simp⟩
  obtain ⟨S, hS, hi⟩ := family finite_empty a
  exact ⟨S, fun x ↦ (hS x).1, hi⟩

/-- Every countably infinite group admits a set with distinguishing multiplicities. -/
theorem exists_labels (G : Type*) [Group G] [Infinite G] [Countable G] :
    ∃ S : Set G, Labels S := by
  let a : Stage (∅ : Set G) := ⟨∅, ∅, finite_empty, finite_empty, by simp, by simp,
    by simp, by simp, by simp⟩
  obtain ⟨S, hS, -⟩ := realize finite_empty a
  exact ⟨S, hS⟩

/-- Starting with one isolated difference and omitting one point prevents
inversion from taking the set to a left translate. -/
theorem exists_asymmetric [Countable G] (p q : G) (hp : p ≠ 1) (hp₂ : p * p ≠ 1)
    (hq : q ≠ 1) (hqp : q ≠ p) (hqp₂ : q ≠ p * p) (h₁ : q * p ≠ 1) (h₂ : q * q ≠ p) :
    ∃ S : Set G, Labels S ∧ ∀ a : G, ∃ x ∈ S, a * x⁻¹ ∉ S := by
  let s := ({1, p, q} : Set G)
  let P := ({p, p⁻¹} : Set G)
  let B := ({p * q⁻¹} : Set G)
  have he : pairs s p = {1} := by
    ext x
    constructor
    · rintro ⟨(rfl | rfl | rfl), h⟩
      · rfl
      · simp only [mem_insert_iff, hp₂, mul_eq_left, hp, mem_singleton_iff, Ne.symm hqp₂, or_self,
          s] at h
      · simp only [mem_insert_iff, h₁, mul_eq_right, hq, mem_singleton_iff, mul_eq_left, hp,
          or_self, s] at h
    · rintro rfl
      simp only [pairs, mem_insert_iff, mem_singleton_iff, mul_eq_right, mem_ofPred_eq, true_or,
          one_mul, or_true, and_self, s]
  have hd : Disjoint s B := by
    rw [disjoint_iff_inter_eq_empty]
    have hn : p * q⁻¹ ∉ s := by
      rintro (h | h | h)
      · exact hqp (by simpa using (congrArg (· * q) h).symm)
      · exact hq (by simpa using (mul_left_cancel (a := p)
          (show p * q⁻¹ = p * 1 by simpa using h)))
      · exact h₂ (by simpa using (congrArg (· * q) h).symm)
    simpa [B] using hn
  have hpos : ∀ e ∈ P, (pairs s e).Nonempty := by
    rintro e (rfl | rfl)
    · rw [he]; exact singleton_nonempty _
    · exact ⟨p, by simp [pairs, s]⟩
  let a : Stage B := ⟨s, P, by simp [s], by simp [P], hd, by simp [P, hp, Ne.symm hp],
    by rintro e (rfl | rfl) <;> simp [P], hpos, by
      rintro d (rfl | rfl) e (rfl | rfl) _ <;> simp⟩
  obtain ⟨S, hS, hs, hB, hfix⟩ := realize (F := B) (finite_singleton _) a
  refine ⟨S, hS, fun b ↦ ?_⟩
  by_contra! h
  have hb : b ∈ S := by simpa using h 1 (hs (by simp [a, s]))
  have hu : b * p⁻¹ ∈ pairs S p :=
    ⟨h p (hs (by simp [a, s])), by simpa using hb⟩
  rw [hfix p (show p ∈ P by simp [P]), show pairs a.s p = {1} from he] at hu
  have hbp : b = p := by simpa only [inv_mul_cancel_right,
      one_mul] using congrArg (· * p) (mem_singleton_iff.mp hu)
  subst b
  exact disjoint_left.mp hB (h q (hs (by simp [a, s]))) rfl

end TopologyByExample.Spaces.Incidence

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.IncidenceTopology
section _Consolidated_002

/-!
# A Noetherian topology from a family of translates

The blocks are left translates of a set in a group. A nonempty open set contains
everything outside finitely many blocks and finitely many points. On each block
the open set is either empty or cofinite. Every subset is compact. When distinct
blocks meet finitely and each is infinite, a homeomorphism carries each block
onto a block. Thus the number of blocks through a pair of distinct points,
and the spectrum of all such numbers, are topological invariants.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence

variable {G : Type*} [Group G] {S : Set G}

/-- A group point in the incidence topology of a set of labels. -/
@[ext] structure Point (S : Set G) where
  /-- Underlying group element. -/
  val : G

instance [Countable G] : Countable (Point S) :=
  Function.Injective.countable (f := Point.val) fun _ _ ↦ Point.ext

instance [Infinite G] : Infinite (Point S) :=
  Infinite.of_injective (fun g : G ↦ (⟨g⟩ : Point S)) fun _ _ ↦ congrArg Point.val

/-- A block is a left translate of the label set. -/
def block (S : Set G) (g : G) := {x : Point S | g⁻¹ * x.val ∈ S}

/-- Covered by finitely many blocks and finitely many points. -/
def Small (A : Set (Point S)) : Prop :=
  ∃ I : Set G, I.Finite ∧ (A \ ⋃ i ∈ I, block S i).Finite

private theorem small_finite {A : Set (Point S)} (ha : A.Finite) : Small A :=
  ⟨∅, finite_empty, ha.subset sdiff_subset⟩

private theorem Small.subset {A B : Set (Point S)} (ha : Small A) (h : B ⊆ A) : Small B := by
  obtain ⟨I, hI, hf⟩ := ha
  exact ⟨I, hI, hf.subset fun _ hx ↦ ⟨h hx.1, hx.2⟩⟩

private theorem Small.union {A B : Set (Point S)} (ha : Small A) (hb : Small B) :
    Small (A ∪ B) := by
  obtain ⟨I, hI, hf⟩ := ha
  obtain ⟨J, hJ, hg⟩ := hb
  refine ⟨I ∪ J, hI.union hJ, (hf.union hg).subset ?_⟩
  intro x hx
  rcases hx.1 with h | h
  · exact Or.inl ⟨h, fun he ↦ hx.2 (biUnion_mono subset_union_left (fun _ _ ↦ Subset.rfl) he)⟩
  · exact Or.inr ⟨h, fun he ↦ hx.2 (biUnion_mono subset_union_right (fun _ _ ↦ Subset.rfl) he)⟩

instance : TopologicalSpace (Point S) where
  IsOpen U := (U.Nonempty → Small Uᶜ) ∧
    ∀ i : G, ∀ x ∈ U, x ∈ block S i → (block S i \ U).Finite
  isOpen_univ := by simp [small_finite]
  isOpen_inter A B ha hb := by
    constructor
    · rintro ⟨x, hx, hy⟩
      rw [compl_inter]
      exact (ha.1 ⟨x, hx⟩).union (hb.1 ⟨x, hy⟩)
    · rintro i x ⟨hx, hy⟩ h
      rw [sdiff_inter]
      exact (ha.2 i x hx h).union (hb.2 i x hy h)
  isOpen_sUnion s hs := by
    constructor
    · rintro ⟨x, U, hu, hx⟩
      exact ((hs U hu).1 ⟨x, hx⟩).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hu))
    · rintro i x ⟨U, hu, hx⟩ h
      exact ((hs U hu).2 i x hx h).subset
        (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

/-- Opens have small complement unless empty, and leave finite remainders in blocks they meet. -/
theorem isOpen_iff {U : Set (Point S)} :
    IsOpen U ↔ (U.Nonempty → Small Uᶜ) ∧
      ∀ i : G, ∀ x ∈ U, x ∈ block S i → (block S i \ U).Finite := Iff.rfl

instance : T1Space (Point S) where
  t1 x := by
    apply isOpen_compl_iff.mp
    rw [isOpen_iff, compl_compl]
    exact ⟨fun _ ↦ small_finite (finite_singleton _), fun _ _ _ _ ↦ by
      rw [sdiff_compl]; exact (finite_singleton _).subset inter_subset_right⟩

private theorem compact_of_punctures (A : Set (Point S))
    (h : ∀ x ∈ A, ∀ U : Set (Point S), IsOpen U → x ∈ U → IsCompact (A \ U)) :
    IsCompact A := by
  classical
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨s, hs⟩ := (h x hx _ (ho i) hi).elim_finite_subcover U ho (sdiff_subset.trans hcov)
  refine ⟨insert i s, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp (hs ⟨hy, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, h'⟩

private theorem compact_small {A : Set (Point S)} (h : Small A) : IsCompact A := by
  obtain ⟨I, hI, hf⟩ := h
  have hu : IsCompact (⋃ i ∈ I, A ∩ block S i) := by
    refine hI.isCompact_biUnion fun i _ ↦ compact_of_punctures _ ?_
    rintro x ⟨-, hx⟩ U ho hu
    apply Set.Finite.isCompact
    exact ((isOpen_iff.mp ho).2 i x hu hx).subset (fun _ h ↦ ⟨h.1.2, h.2⟩)
  convert hf.isCompact.union hu using 1
  rw [← inter_iUnion₂]
  exact (sdiff_union_inter _ _).symm

/-- Every subset of an incidence space is compact. -/
theorem noetherian : NoetherianSpace (Point S) := by
  refine noetherianSpace_iff_isCompact.mpr fun A ↦ compact_of_punctures A ?_
  intro x hx U ho hu
  exact compact_small (((isOpen_iff.mp ho).1 ⟨x, hu⟩).subset (fun _ h ↦ h.2))

private theorem Small.finite_of_inter {A B : Set (Point S)} (ha : Small A)
    (h : ∀ i, (B ∩ block S i).Finite) : (B ∩ A).Finite := by
  obtain ⟨I, hI, hf⟩ := ha
  refine (hf.union (hI.biUnion (fun i _ ↦ h i))).subset ?_
  rintro x ⟨hx, hx'⟩
  by_cases h : x ∈ ⋃ i ∈ I, block S i
  · obtain ⟨i, hi, hh⟩ := mem_iUnion₂.mp h
    exact Or.inr (mem_iUnion₂.mpr ⟨i, hi, hx, hh⟩)
  exact Or.inl ⟨hx', h⟩

/-- Every conjugacy class in the group is finite. -/
def FC (G : Type*) [Group G] : Prop := ∀ g : G, (range fun x : G ↦ x⁻¹ * g * x).Finite

/-- In a commutative group all conjugacy classes are singletons. -/
theorem fc_comm (G : Type*) [CommGroup G] : FC G := by
  intro g
  refine (finite_singleton g).subset ?_
  rintro _ ⟨x, rfl⟩
  simp only [mul_comm _ g, mul_assoc, inv_mul_cancel, mul_one, mem_singleton_iff]

private theorem block_inf (h : Labels S) (i : G) : (block S i).Infinite := by
  intro hf
  apply h.infinite
  exact (hf.image (fun x ↦ i⁻¹ * x.val)).subset fun x hx ↦
    ⟨⟨i * x⟩, by simpa [block] using hx, by simp⟩

private theorem block_inter (h : Labels S) (hc : FC G) {i j : G} (hne : i ≠ j) :
    (block S i ∩ block S j).Finite := by
  let d := j⁻¹ * i
  have hd : d ≠ 1 := by simp only [ne_eq, inv_mul_eq_one, Ne.symm hne, not_false_eq_true, d]
  have hf : (⋃ e ∈ range (fun x : G ↦ x⁻¹ * d * x), pairs S e).Finite := by
    apply (hc d).biUnion
    rintro _ ⟨x, rfl⟩
    apply h.finite
    intro he
    apply hd
    have := congrArg (fun t ↦ x * t * x⁻¹) he
    simpa only [mul_assoc, mul_inv_cancel_left, mul_inv_cancel, mul_one] using this
  apply (hf.image (fun x ↦ (⟨i * x⟩ : Point S))).subset
  rintro x ⟨hi, hj⟩
  let u := i⁻¹ * x.val
  refine ⟨u, mem_iUnion₂.mpr ⟨u⁻¹ * d * u, mem_range_self u, hi, ?_⟩, ?_⟩
  · change j⁻¹ * x.val ∈ S at hj
    rw [← mul_assoc, mul_inv_cancel_left]
    simpa [u, d, mul_assoc] using hj
  · simp [u]

variable [Infinite G]

private theorem not_small (h : Labels S) (hc : FC G) : ¬ Small (univ : Set (Point S)) := by
  rintro ⟨I, hI, hf⟩
  obtain ⟨g, hg⟩ := hI.exists_notMem
  apply block_inf h g
  have hi : (⋃ i ∈ I, block S g ∩ block S i).Finite :=
    hI.biUnion fun i hi ↦ block_inter h hc (fun he ↦ hg (he.symm ▸ hi))
  apply (hf.union hi).subset
  intro x hx
  by_cases hm : x ∈ ⋃ i ∈ I, block S i
  · obtain ⟨i, hi, hh⟩ := mem_iUnion₂.mp hm
    exact Or.inr (mem_iUnion₂.mpr ⟨i, hi, hx, hh⟩)
  exact Or.inl ⟨trivial, hm⟩

/-- Nonempty opens intersect because the whole group cannot be covered by
finitely many blocks and points. -/
theorem hyperconnected (h : Labels S) (hc : FC G) : PreirreducibleSpace (Point S) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    by_contra hn
    apply not_small h hc
    refine (((isOpen_iff.mp hu).1 ⟨x, hx⟩).union ((isOpen_iff.mp hv).1 ⟨y, hy⟩)).subset ?_
    intro z _
    by_cases hz : z ∈ U
    · exact Or.inr (fun hv ↦ hn ⟨z, trivial, hz, hv⟩)
    exact Or.inl hz

omit [Infinite G] in
private theorem block_small (i : G) : Small (block S i) := by
  refine ⟨{i}, finite_singleton _, ?_⟩
  simp only [mem_singleton_iff, iUnion_iUnion_eq_left, _root_.sdiff_self, bot_eq_empty,
      finite_empty]

omit [Infinite G] in
private theorem block_closed (h : Labels S) (hc : FC G) (i : G) :
    IsClosed (block S i) := by
  rw [← isOpen_compl_iff, isOpen_iff, compl_compl]
  refine ⟨fun _ ↦ block_small _, fun j x hx hx' ↦ ?_⟩
  rw [sdiff_compl]
  exact block_inter h hc (by rintro rfl; exact hx hx')

omit [Infinite G] in
private theorem whole {A : Set (Point S)} (ha : IsClosed A) {i : G}
    (hi : (A ∩ block S i).Infinite) : block S i ⊆ A := by
  intro x hx
  by_contra he
  apply hi
  have ht := (isOpen_iff.mp ha.isOpen_compl).2 i x he hx
  rwa [sdiff_compl, inter_comm] at ht

variable {T : Set G}

/-- A homeomorphism between incidence spaces carries each block onto a block. -/
theorem map_block_between (h : Labels S) (ht : Labels T) (hc : FC G)
    (f : Point S ≃ₜ Point T) (i : G) : ∃ j : G, f '' block S i = block T j := by
  let A := f '' block S i
  have ha : IsClosed A := f.isClosedMap _ (block_closed h hc i)
  have hi : A.Infinite := (block_inf h i).image f.injective.injOn
  have hn : Aᶜ.Nonempty := by
    rw [nonempty_compl]
    intro he
    have hs : block S i = univ := by
      apply eq_univ_of_forall
      intro x
      obtain ⟨y, hy, hy'⟩ := (show f x ∈ A from he.symm ▸ trivial)
      exact f.injective hy' ▸ hy
    exact not_small h hc (hs ▸ block_small i)
  have hs : Small A := by simpa only [compl_compl] using (isOpen_iff.mp ha.isOpen_compl).1 hn
  have hex : ∃ j, (A ∩ block T j).Infinite := by
    by_contra! hh
    exact hi (by simpa using hs.finite_of_inter (B := A) hh)
  obtain ⟨j, hj⟩ := hex
  have hsub := whole ha hj
  refine ⟨j, Subset.antisymm ?_ hsub⟩
  apply image_subset_iff.mpr
  apply whole ((block_closed ht hc j).preimage f.continuous)
  intro hfin
  apply hj
  refine (hfin.image f).subset ?_
  rintro y ⟨⟨z, hz, rfl⟩, hy⟩
  exact ⟨z, ⟨hy, hz⟩, rfl⟩

/-- Homeomorphisms permute the blocks. -/
theorem map_block (h : Labels S) (hc : FC G) (f : Point S ≃ₜ Point S) (i : G) :
    ∃ j : G, f '' block S i = block S j :=
  map_block_between h h hc f i

omit [Infinite G] in
/-- Different blocks are indexed by different elements. -/
theorem block_injective (h : Labels S) (hc : FC G) : Function.Injective (block S) := by
  intro i j he
  by_contra hn
  apply block_inf h i
  simpa only [← he, Std.le_refl, inf_of_le_left] using block_inter h hc hn

omit [Infinite G] in
/-- Left multiplication preserves incidence opens. -/
theorem continuous_left (a : G) :
    Continuous (fun x : Point S ↦ (⟨a * x.val⟩ : Point S)) := by
  let f := fun x : Point S ↦ (⟨a * x.val⟩ : Point S)
  have hf : Function.Injective f := fun _ _ he ↦ Point.ext (mul_left_cancel (congrArg Point.val he))
  have he (x : Point S) (i : G) : f x ∈ block S (a * i) ↔ x ∈ block S i := by
    simp only [block, mul_inv_rev, mul_assoc, mem_ofPred_eq, inv_mul_cancel_left, f]
  refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr ⟨?_, ?_⟩
  · rintro ⟨x, hx⟩
    obtain ⟨I, hI, hfin⟩ := (isOpen_iff.mp hu).1 ⟨f x, hx⟩
    refine ⟨(fun i ↦ a⁻¹ * i) '' I, hI.image _, (hfin.preimage hf.injOn).subset ?_⟩
    rintro y ⟨hy, hy'⟩
    refine ⟨hy, fun h ↦ hy' ?_⟩
    obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hi, (he _ _).mp (by simpa using h)⟩
  · intro i x hx hi
    have hfin := (isOpen_iff.mp hu).2 (a * i) (f x) hx ((he x i).mpr hi)
    exact (hfin.preimage hf.injOn).subset fun y hy ↦ ⟨(he y i).mpr hy.1, hy.2⟩

/-- Left multiplication by any group element is a homeomorphism. -/
def left (S : Set G) (a : G) : Point S ≃ₜ Point S where
  toFun x := ⟨a * x.val⟩
  invFun x := ⟨a⁻¹ * x.val⟩
  left_inv x := by simp only [inv_mul_cancel_left]
  right_inv x := by simp only [mul_inv_cancel_left]
  continuous_toFun := continuous_left _
  continuous_invFun := continuous_left _

omit [Infinite G] in
/-- Left translations act transitively. -/
theorem homogeneous : HomogeneousSpace (Point S) where
  out x y := ⟨left S (y.val * x.val⁻¹), Point.ext (by simp [left, mul_assoc])⟩

private def shared (x y : Point S) := {i | x ∈ block S i ∧ y ∈ block S i}

omit [Infinite G] in
private theorem shared_count (x y : Point S) :
    (shared x y).ncard = (pairs S (x.val⁻¹ * y.val)).ncard := by
  refine ncard_congr (fun i _ ↦ i⁻¹ * x.val) (fun i hi ↦ ⟨hi.1, ?_⟩) ?_ ?_
  · simpa only [mul_assoc, mul_inv_cancel_left] using (show i⁻¹ * y.val ∈ S from hi.2)
  · intro i j _ _ h
    exact inv_injective (mul_right_cancel h)
  · intro u hu
    refine ⟨x.val * u⁻¹, ⟨?_, ?_⟩, ?_⟩
    · simpa only [block, mul_inv_rev, inv_inv, mul_assoc, mem_ofPred_eq, inv_mul_cancel,
        mul_one] using hu.1
    · simpa only [block, mul_inv_rev, inv_inv, mul_assoc, mem_ofPred_eq] using hu.2
    · simp only [mul_inv_rev, inv_inv, mul_assoc, inv_mul_cancel, mul_one]

/-- The multiplicity of a difference counts the blocks through the corresponding pair
of points. It is preserved even when the two label sets differ. -/
theorem pair_count_eq (h : Labels S) (ht : Labels T) (hc : FC G)
    (f : Point S ≃ₜ Point T) (x y : Point S) :
    (pairs S (x.val⁻¹ * y.val)).ncard = (pairs T ((f x).val⁻¹ * (f y).val)).ncard := by
  rw [← shared_count, ← shared_count]
  choose p hp using map_block_between h ht hc f
  have mem (i) (x) : f x ∈ block T (p i) ↔ x ∈ block S i := by
    rw [← hp]; simp only [mem_image, EmbeddingLike.apply_eq_iff_eq, exists_eq_right]
  refine ncard_congr (fun i _ ↦ p i) (fun i hi ↦
    ⟨(mem i x).mpr hi.1, (mem i y).mpr hi.2⟩) ?_ ?_
  · intro i j _ _ he
    apply block_injective h hc
    exact f.injective.image_injective (by rw [hp, hp, he])
  · intro j hj
    obtain ⟨i, hi⟩ := map_block_between ht h hc f.symm j
    have he : p i = j := by
      apply block_injective ht hc
      rw [← hp, ← hi, image_image]
      simp only [Homeomorph.apply_symm_apply, image_id']
    subst j
    exact ⟨i, ⟨(mem i x).mp hj.1, (mem i y).mp hj.2⟩, rfl⟩

private theorem spectrum_subset (hs : Labels S) (ht : Labels T) (hc : FC G)
    (e : Point S ≃ₜ Point T) :
    {k : ℕ | ∃ d : G, d ≠ 1 ∧ (pairs S d).ncard = k} ⊆
      {k : ℕ | ∃ d : G, d ≠ 1 ∧ (pairs T d).ncard = k} := by
  rintro k ⟨d, hd, rfl⟩
  refine ⟨(e ⟨1⟩).val⁻¹ * (e ⟨d⟩).val, ?_, ?_⟩
  · intro he
    exact hd (congrArg Point.val (e.injective (Point.ext (inv_mul_eq_one.mp he))).symm)
  · simpa using (pair_count_eq hs ht hc e ⟨1⟩ ⟨d⟩).symm

/-- The spectrum of label multiplicities of nonidentity differences is a topological
invariant of the incidence space. -/
theorem spectrum_eq (hs : Labels S) (ht : Labels T) (hc : FC G)
    (e : Point S ≃ₜ Point T) :
    {k : ℕ | ∃ d : G, d ≠ 1 ∧ (pairs S d).ncard = k} =
      {k : ℕ | ∃ d : G, d ≠ 1 ∧ (pairs T d).ncard = k} :=
  Subset.antisymm (spectrum_subset hs ht hc e) (spectrum_subset ht hs hc e.symm)

/-- A homeomorphism preserves right differences up to inversion. -/
theorem preserves (h : Labels S) (hc : FC G) (f : Point S ≃ₜ Point S) (x y : Point S) :
    (f x).val⁻¹ * (f y).val = x.val⁻¹ * y.val ∨
      (f x).val⁻¹ * (f y).val = (x.val⁻¹ * y.val)⁻¹ := by
  by_cases he : x = y
  · simp only [he, inv_mul_cancel, inv_one, or_self]
  have hn : (f x).val ≠ (f y).val := fun h ↦ he (f.injective (Point.ext h))
  have hn' : x.val ≠ y.val := fun h ↦ he (Point.ext h)
  apply h.distinguish _ (by simp [inv_mul_eq_one, hn]) _ (by simp [inv_mul_eq_one, hn'])
  exact (pair_count_eq h h hc f x y).symm

end TopologyByExample.Spaces.Incidence

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.RationalIntervalsUpperSetSpace
section _Consolidated_003

/-!
# A homogeneous non-T₁ space with a compact-open topological homeomorphism group

Take the nonempty bounded open intervals with rational endpoints, ordered by inclusion
and given the upper-set topology. Positive affine transformations act transitively.
If an automorphism enlarges an interval and both intervals immediately adjacent to it
in a chosen three-interval partition, it fixes the middle interval. Indeed, no image of
a neighboring interval can overlap the image of the middle interval. Thus point stabilizers
are open in the compact-open topology. Each compact family of intervals has a finite
coinitial subset, so pointwise agreement on finite sets also controls every compact-open
neighborhood. Composition and inversion are consequently continuous.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/
@[expose] public section

open Topology TopologicalSpace Set Filter Function

namespace TopologyByExample.Spaces.RationalIntervalsUpperSetSpace

/-- Nonempty bounded open rational intervals with the upper-set topology under inclusion. -/
public structure Interval where
  /-- Left endpoint of the open rational interval. -/
  l : ℚ
  /-- Right endpoint of the open rational interval. -/
  r : ℚ
  /-- Proof that the interval is nonempty. -/
  lt : l < r

/-- Extensionality for open rational intervals by endpoints. -/
public theorem endpoints {x y : Interval} (hl : x.l = y.l) (hr : x.r = y.r) : x = y := by
  cases x
  cases y
  simp_all only

public instance : PartialOrder Interval where
  le x y := y.l ≤ x.l ∧ x.r ≤ y.r
  le_refl _ := ⟨le_rfl, le_rfl⟩
  le_trans _ _ _ h k := ⟨k.1.trans h.1, h.2.trans k.2⟩
  le_antisymm _ _ h k := endpoints (le_antisymm k.1 h.1) (le_antisymm h.2 k.2)

public instance : TopologicalSpace Interval := Topology.upperSet Interval
public instance : Topology.IsUpperSet Interval := ⟨rfl⟩

private theorem isOpen_up (x : Interval) : IsOpen (Ici x) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (_root_.IsUpperSet.Ici x)

private theorem mono_of_homeo (f : Interval ≃ₜ Interval) : Monotone f := fun _ _ h =>
  Topology.IsUpperSet.specializes_iff_le.mp
    ((Topology.IsUpperSet.specializes_iff_le.mpr h).map f.continuous)

private theorem cont_of_mono {f : Interval → Interval} (hf : Monotone f) : Continuous f :=
  continuous_def.mpr fun _ hu => Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
    ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu).preimage hf)

/-- The rational open intervals upper-set space is homogeneous. -/
public theorem homogeneous : TopologyByExample.HomogeneousSpace Interval := by
  refine ⟨fun x y => ?_⟩
  let s := (y.r - y.l) / (x.r - x.l)
  have hs : 0 < s := div_pos (sub_pos.mpr y.lt) (sub_pos.mpr x.lt)
  let f (z : Interval) : Interval :=
    ⟨s * (z.l - x.l) + y.l, s * (z.r - x.l) + y.l, by linarith [mul_pos hs (sub_pos.mpr z.lt)]⟩
  let g (z : Interval) : Interval :=
    ⟨(z.l - y.l) / s + x.l, (z.r - y.l) / s + x.l, by gcongr; exact z.lt⟩
  have hf : Monotone f := fun a b h =>
    ⟨by dsimp [f]; gcongr; exact h.1, by dsimp [f]; gcongr; exact h.2⟩
  have hg : Monotone g := fun a b h =>
    ⟨by dsimp [g]; gcongr; exact h.1, by dsimp [g]; gcongr; exact h.2⟩
  let e : Interval ≃ₜ Interval := {
    toFun := f
    invFun := g
    left_inv := fun z => by apply endpoints <;> dsimp [g, f] <;> field_simp <;> ring
    right_inv := fun z => by apply endpoints <;> dsimp [g, f] <;> field_simp <;> ring
    continuous_toFun := cont_of_mono hf
    continuous_invFun := cont_of_mono hg }
  refine ⟨e, endpoints (by simp [e, f]) ?_⟩
  change s * (x.r - x.l) + y.l = y.r
  rw [show s * (x.r - x.l) = y.r - y.l from div_mul_cancel₀ _ (sub_ne_zero.mpr x.lt.ne')]
  ring

/-- The rational open intervals upper-set space is not `T₁`. -/
public theorem nonT1 : ¬ T1Space Interval := by
  intro h
  let x : Interval := ⟨0, 1, by norm_num⟩
  let y : Interval := ⟨0, 2, by norm_num⟩
  have hxy : x ≤ y := ⟨le_rfl, by norm_num [x, y]⟩
  have he := specializes_iff_eq.mp (Topology.IsUpperSet.specializes_iff_le.mpr hxy)
  have hr := congrArg Interval.r he
  norm_num [x, y] at hr

private def leftOf (x : Interval) : Interval := ⟨x.l - 1, x.l, by linarith⟩
private def rightOf (x : Interval) : Interval := ⟨x.r, x.r + 1, by linarith⟩

private theorem no_overlap (f : Interval ≃ₜ Interval) {a b : Interval} (hab : a.r ≤ b.l)
    (h₁ : (f a).l < (f b).r) (h₂ : (f b).l < (f a).r) : False := by
  let z : Interval := ⟨max (f a).l (f b).l, min (f a).r (f b).r,
    max_lt (lt_min (f a).lt h₁) (lt_min h₂ (f b).lt)⟩
  have hz₁ : z ≤ f a := ⟨le_max_left .., min_le_left ..⟩
  have hz₂ : z ≤ f b := ⟨le_max_right .., min_le_right ..⟩
  have ha : f.symm z ≤ a := by simpa only [
      Homeomorph.symm_apply_apply] using mono_of_homeo f.symm hz₁
  have hb : f.symm z ≤ b := by simpa only [
      Homeomorph.symm_apply_apply] using mono_of_homeo f.symm hz₂
  exact (f.symm z).lt.not_ge (ha.2.trans (hab.trans hb.1))

private theorem pinned (f : Interval ≃ₜ Interval) (x : Interval)
    (h : x ≤ f x) (hl : leftOf x ≤ f (leftOf x)) (hr : rightOf x ≤ f (rightOf x)) : f x = x := by
  apply endpoints
  · apply le_antisymm h.1
    by_contra! hn
    apply no_overlap f (a := leftOf x) (b := x) le_rfl
    · exact hl.1.trans_lt ((leftOf x).lt.trans (x.lt.trans_le h.2))
    · exact hn.trans_le hl.2
  · apply le_antisymm _ h.2
    by_contra! hn
    apply no_overlap f (a := x) (b := rightOf x) le_rfl
    · exact h.1.trans_lt (x.lt.trans ((rightOf x).lt.trans_le hr.2))
    · exact hr.1.trans_lt hn

private abbrev H := Interval ≃ₜ Interval

section
private instance : TopologicalSpace H := compactOpenHomeoTopology Interval

private theorem enlarges (h : H) (x : Interval) : ∀ᶠ k : H in 𝓝 h, h x ≤ k x := by
  have hev : Continuous (fun k : H => k x) :=
    (continuous_eval_const (F := C(Interval, Interval)) x).comp
      (show Continuous (Homeomorph.toContinuousMap : H → C(Interval, Interval)) from
        continuous_induced_dom)
  exact (hev.continuousAt.tendsto ((isOpen_up _).mem_nhds (Set.mem_Ici.mpr (le_refl (h x)))))

private theorem agrees (h : H) (x : Interval) : ∀ᶠ k : H in 𝓝 h, k x = h x := by
  filter_upwards [enlarges h x, enlarges h (leftOf x), enlarges h (rightOf x)] with k hx hl hr
  have pull (z : Interval) (hz : h z ≤ k z) : z ≤ (k.trans h.symm) z := by
    simpa only [Homeomorph.trans_apply, Homeomorph.symm_apply_apply] using mono_of_homeo h.symm hz
  exact h.symm_apply_eq.mp (pinned (k.trans h.symm) x (pull _ hx) (pull _ hl) (pull _ hr))

private theorem cont_of_agrees {Y : Type} [TopologicalSpace Y] {f : Y → H}
    (hf : ∀ y x, ∀ᶠ z in 𝓝 y, f z x = f y x) : Continuous f := by
  rw [continuous_induced_rng, continuous_iff_continuousAt]
  intro y
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hU hKU
  obtain ⟨t, htK, hfin, hcover⟩ := hK.elim_finite_subcover_image (b := K) (c := Ici)
    (fun a _ => isOpen_up a) (fun a ha => mem_iUnion₂.mpr ⟨a, ha, Set.mem_Ici.mpr (le_refl a)⟩)
  filter_upwards [(eventually_all_finite hfin).mpr (fun x _ => hf y x)] with z hz
  intro k hk
  obtain ⟨i, hi, hik⟩ := mem_iUnion₂.mp (hcover hk)
  have hm : f z i ∈ U := hz i hi ▸ hKU (htK hi)
  exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU) (mono_of_homeo (f z) hik) hm

/-- The homeomorphism group of `Interval` is topological in the compact-open topology. -/
public theorem compact_open : CompactOpenHomeoGroup Interval := by
  constructor
  · apply cont_of_agrees
    rintro ⟨h, k⟩ x
    filter_upwards [(continuous_fst.continuousAt (x := (h, k))).tendsto (agrees h x),
      (continuous_snd.continuousAt (x := (h, k))).tendsto (agrees k (h x))]
      with p hp hq
    change p.2 (p.1 x) = k (h x)
    rw [show p.1 x = h x from hp, show p.2 (h x) = k (h x) from hq]
  · apply cont_of_agrees
    intro h x
    filter_upwards [agrees h (h.symm x)] with k hk
    exact k.symm_apply_eq.mpr (by simpa using hk.symm)

end

/-- The rational open intervals upper-set space is `T₀`. -/
public theorem t0Space : T0Space Interval :=
  (t0Space_iff_inseparable _).2 fun _ _ hab ↦
    le_antisymm (Topology.IsUpperSet.specializes_iff_le.mp hab.symm.specializes)
      (Topology.IsUpperSet.specializes_iff_le.mp hab.specializes)

end TopologyByExample.Spaces.RationalIntervalsUpperSetSpace

end
end _Consolidated_003
