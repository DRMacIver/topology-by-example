/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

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
  simpa [eventually_cofinite] using hs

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
    · simp [t, ne, ne', ha] at hx'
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
  · simp [P, a.one, Ne.symm hm.1, hm.1]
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
      · simp [s, hp₂, hp, Ne.symm hqp₂] at h
      · simp [s, h₁, hp, hq] at h
    · rintro rfl
      simp [s, pairs]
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
  have hbp : b = p := by simpa using congrArg (· * p) (mem_singleton_iff.mp hu)
  subst b
  exact disjoint_left.mp hB (h q (hs (by simp [a, s]))) rfl

end TopologyByExample.Spaces.Incidence
