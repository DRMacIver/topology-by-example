/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.TinyBundle004

/-!
# The bounded prefix space

A space of branches and isolated points, countably paracompact and para-Lindelöf
but not metacompact. A finite tree of uncountable branching degree, with
finite partial colour assignments chosen by the Δ-system lemma, gives the
obstruction to point-finite refinements.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function
open Cardinal hiding univ

namespace TopologyByExample.BoundedPrefixes

/-- Sequences of countable ordinals. -/
abbrev Branch := ℕ → OmegaOne

/-- A countably valued test on the branches. -/
abbrev Colour := Branch → ℕ

/-- Equality of two prefixes of length n. -/
def Agree (n : ℕ) (x y : Branch) : Prop := ∀ i < n, x i = y i

/-- An isolated point with bounds b can occur over this prefix. -/
def Fits (n : ℕ) (x b : Branch) : Prop :=
  (∀ i < n, x i ≤ b i) ∧ ∀ i, i + 1 < n → b i ≤ x (i + 1)

private abbrev Mark := Finset Colour × (Colour → ℕ)

private def Compatible (s t : Mark) : Prop :=
  ∀ c ∈ s.1, c ∈ t.1 → s.2 c = t.2 c

private theorem Compatible.symm {s t : Mark} (h : Compatible s t) : Compatible t s :=
  fun c hc hc' ↦ (h c hc' hc).symm

/-- A tree of height r above a prefix of length k. Each node has a mark,
which its children can extend without sharing any further specified colours. -/
private def Rich (d : Branch → ℕ) (M : Branch → Mark) : ℕ → ℕ → Branch → Mark → Prop
  | 0, k, u, s => ∃ x, d x = k ∧ Agree k u x ∧ M x = s
  | r + 1, k, u, s => ∀ (D : Set Colour), D.Countable → ∀ b : OmegaOne,
      ∃ a > b, ∃ t, Rich d M r (k + 1) (update u k a) t ∧
        ∀ c ∈ t.1, c ∈ D → c ∈ s.1 ∧ t.2 c = s.2 c

private theorem rich_succ {d : Branch → ℕ} {M : Branch → Mark} {r k : ℕ} {u : Branch}
    (h : ¬{a | ∃ t, Rich d M r (k + 1) (update u k a) t}.Countable) :
    ∃ s, Rich d M (r + 1) k u s := by
  classical
  let S := {a | ∃ t, Rich d M r (k + 1) (update u k a) t}
  have hS : ℵ₁ ≤ #S := aleph_one_le_iff.mpr (lt_of_not_ge fun hc ↦ h (mk_le_aleph0_iff.mp hc))
  choose! t ht using (fun a (ha : a ∈ S) ↦
    (show ∃ t, Rich d M r (k + 1) (update u k a) t from ha))
  obtain ⟨T, hT, hu, R, _, hR⟩ := Morita.exists_deltaSystem isRegular_aleph_one
    aleph0_lt_aleph_one hS (fun a ↦ (t a).1)
  let colour : OmegaOne → (↥R → ℕ) := fun a c ↦ (t a).2 c
  obtain ⟨v, hv⟩ := Morita.exists_fiber_card_le isRegular_aleph_one hu colour
    (mk_le_aleph0.trans_lt aleph0_lt_aleph_one)
  refine ⟨(R, fun c ↦ if hc : c ∈ R then v ⟨c, hc⟩ else 0), ?_⟩
  rw [Rich]
  intro D hD b
  let bad (c : Colour) := {a ∈ T | c ∈ (t a).1 ∧ c ∉ R}
  have small (c : Colour) : (bad c).Countable := by
    apply Set.Subsingleton.countable
    rintro a ⟨ha, ha'⟩ a' ⟨hb, hb'⟩
    by_contra hne
    exact Finset.disjoint_left.mp (hR ha hb hne)
      (Finset.mem_sdiff.mpr ha') (Finset.mem_sdiff.mpr hb')
  have hcnt := (OmegaOne.countable_Iic b).union (hD.biUnion fun c _ ↦ small c)
  obtain ⟨a, ⟨ha, hav⟩, hgood⟩ := not_subset.mp (show ¬T ∩ colour ⁻¹' {v} ⊆
    Iic b ∪ ⋃ c ∈ D, bad c from fun hz ↦
      aleph0_lt_aleph_one.not_ge (hv.trans (mk_le_aleph0_iff.mpr (hcnt.mono hz))))
  refine ⟨a, lt_of_not_ge fun hab ↦ hgood (Or.inl hab), t a, ht a (hT ha), ?_⟩
  intro c hc hd
  have hc' : c ∈ R := by
    by_contra hn
    exact hgood (Or.inr (mem_iUnion₂.mpr ⟨c, hd, ha, hc, hn⟩))
  refine ⟨hc', ?_⟩
  change (t a).2 c = if h : c ∈ R then v ⟨c, h⟩ else 0
  rw [dite_eq_left hc']
  exact congrFun (show colour a = v from hav) ⟨c, hc'⟩

private theorem rich_root (d : Branch → ℕ) (M : Branch → Mark) :
    ∃ n s, Rich d M n 0 ⊥ s := by
  classical
  by_contra hn
  let Bad (k : ℕ) (u : Branch) := ∀ r, ¬∃ s, Rich d M r k u s
  have root : Bad 0 ⊥ := fun r hr ↦ hn ⟨r, hr⟩
  have child (k : ℕ) (u : Branch) (hu : Bad k u) : ∃ a, Bad (k + 1) (update u k a) := by
    by_contra! h
    apply (not_countable_univ (α := OmegaOne))
    apply (countable_iUnion (fun r : ℕ ↦ (show
      {a | ∃ t, Rich d M r (k + 1) (update u k a) t}.Countable from
      Classical.byContradiction fun hh ↦ hu (r + 1) (rich_succ hh)))).mono
    intro a _
    exact mem_iUnion.mpr (not_forall_not.mp (h a))
  choose! a ha using child
  let tape : ℕ → Branch := Nat.rec ⊥ (fun k u ↦ update u k (a k u))
  have bad (k : ℕ) : Bad k (tape k) := by
    induction k with
    | zero => exact root
    | succ k ih => exact ha k _ ih
  let x : Branch := fun i ↦ tape (i + 1) i
  have match' (k : ℕ) : Agree k (tape k) x := by
    intro i hi
    induction k, hi using Nat.le_induction with
    | base => rfl
    | succ k hk ih =>
      change update (tape k) k (a k _) i = x i
      rw [update_of_ne (by omega : i ≠ k)]
      exact ih
  apply bad (d x) 0
  refine ⟨M x, ?_⟩
  rw [Rich]
  exact ⟨x, rfl, match' _, rfl⟩


private theorem extend_marks {d : Branch → ℕ} {M : Branch → Mark} {r k : ℕ}
    (u : ℕ → Branch) (s : ℕ → Mark)
    (h : ∀ i, Rich d M (r + 1) k (u i) (s i))
    (hc : ∀ i j, Compatible (s i) (s j)) (b : OmegaOne) :
    ∃ (p : ℕ → ℕ) (a : ℕ → OmegaOne) (t : ℕ → Mark),
      Injective p ∧ Injective a ∧ (∀ i, b < a i) ∧
      (∀ i, Rich d M r (k + 1) (update (u (p i)) k (a i)) (t i)) ∧
      (∀ i j, Compatible (t i) (t j)) := by
  classical
  let D := ⋃ i, ((s i).1 : Set Colour)
  have hD : D.Countable := countable_iUnion fun i ↦ (s i).1.finite_toSet.countable
  let P (q : ℕ × OmegaOne × Mark) := b < q.2.1 ∧
    Rich d M r (k + 1) (update (u q.1) k q.2.1) q.2.2 ∧
    ∀ c ∈ q.2.2.1, c ∈ D → c ∈ (s q.1).1 ∧ q.2.2.2 c = (s q.1).2 c
  let R (q q' : ℕ × OmegaOne × Mark) :=
    q.1 < q'.1 ∧ q.2.1 < q'.2.1 ∧ Compatible q.2.2 q'.2.2
  have extend (T : Finset (ℕ × OmegaOne × Mark)) (hT : ∀ q ∈ T, P q) :
      ∃ q, P q ∧ ∀ p ∈ T, R p q := by
    let i := T.sup Prod.fst + 1
    have hE := hD.union (T.finite_toSet.countable.biUnion fun q _ ↦
      q.2.2.1.finite_toSet.countable)
    have hr := h i
    rw [Rich] at hr
    obtain ⟨a, ha, t, ht, ht'⟩ := hr _ hE (max b (T.sup fun q ↦ q.2.1))
    refine ⟨(i, a, t), ⟨(le_max_left _ _).trans_lt ha, ht, fun c hc hd ↦
      ht' c hc (Or.inl hd)⟩, ?_⟩
    intro q hq
    refine ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hq),
      (Finset.le_sup (f := fun q ↦ q.2.1) hq).trans_lt ((le_max_right _ _).trans_lt ha), ?_⟩
    intro c hcq hct
    obtain ⟨hi, he⟩ := ht' c hct (Or.inr (mem_iUnion₂.mpr ⟨q, hq, hcq⟩))
    obtain ⟨hj, hf⟩ := (hT q hq).2.2 c hcq (mem_iUnion.mpr ⟨i, hi⟩)
    exact hf.trans ((hc q.1 i c hj hi).trans he.symm)
  obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists P R extend
  exact ⟨fun i ↦ (f i).1, fun i ↦ (f i).2.1, fun i ↦ (f i).2.2,
    StrictMono.injective (fun i j hij ↦ (hr i j hij).1),
    StrictMono.injective (fun i j hij ↦ (hr i j hij).2.1),
    fun i ↦ (hf i).1, fun i ↦ (hf i).2.1, fun i j ↦ by
      rcases lt_trichotomy i j with hlt|rfl|hgt
      · exact (hr i j hlt).2.2
      · exact fun _ _ _ ↦ rfl
      · exact (hr j i hgt).2.2.symm⟩

private theorem leaves {d : Branch → ℕ} {M : Branch → Mark} {r k : ℕ}
    (u : ℕ → Branch) (s : ℕ → Mark)
    (h : ∀ i, Rich d M r k (u i) (s i))
    (hc : ∀ i j, Compatible (s i) (s j))
    (hi : ∀ l < k, Injective (fun i ↦ u i l))
    (hs : ∀ l, l + 1 < k → ∀ i j, u i l ≤ u j (l + 1)) :
    ∃ (x : ℕ → Branch) (b : Branch) (t : Colour → ℕ),
      (∀ i, Fits (d (x i)) (x i) b) ∧
      (∀ i c, c ∈ (M (x i)).1 → t c = (M (x i)).2 c) ∧
      ((∀ i, 0 < d (x i)) → Injective (fun i ↦ x i 0)) := by
  classical
  induction r generalizing k u s with
  | zero =>
    simp only [Rich] at h
    choose x hd hx hm using h
    let b (l : ℕ) := sSup (range fun i ↦ u i l)
    let t (c : Colour) := if he : ∃ i, c ∈ (s i).1 then (s he.choose).2 c else 0
    refine ⟨x, b, t, ?_, ?_, ?_⟩
    · intro i
      rw [hd]
      constructor
      · intro l hl
        rw [← hx i l hl]
        exact le_csSup (OmegaOne.bddAbove_of_countable (countable_range _)) (mem_range_self i)
      intro l hl
      rw [← hx i (l + 1) hl]
      apply csSup_le (range_nonempty _)
      rintro _ ⟨j, rfl⟩
      exact hs l hl j i
    · intro i c
      rw [hm]
      intro hi
      have he : ∃ j, c ∈ (s j).1 := ⟨i, hi⟩
      unfold t
      rw [dite_eq_left he]
      exact hc _ i c he.choose_spec hi
    intro hp i j he
    have hk : 0 < k := hd 0 ▸ hp 0
    exact hi 0 hk ((hx i 0 hk).trans (he.trans (hx j 0 hk).symm))
  | succ r ih =>
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
      (countable_range fun p : ℕ × ℕ ↦ u p.1 p.2)
    obtain ⟨p, a, t, hp, ha, hab, h', hc'⟩ := extend_marks u s h hc b
    apply ih (fun i ↦ update (u (p i)) k (a i)) t h' hc'
    · intro l hl
      rcases Nat.lt_succ_iff_lt_or_eq.mp hl with hlt|rfl
      · simp only [update_of_ne hlt.ne]
        exact (hi l hlt).comp hp
      simp only [update_self]
      exact ha
    intro l hl i j
    rw [update_of_ne (by omega : l ≠ k)]
    by_cases he : l + 1 = k
    · rw [he, update_self]
      exact (hb (mem_range_self (p i, l))).trans (hab j).le
    rw [update_of_ne he]
    exact hs l (by omega) _ _


/-- The branch points and the isolated points. -/
inductive Space
  /-- A branch of the tree of countable ordinals. -/
  | branch (x : Branch)
  /-- The ordinal bounds and the values of the tests. -/
  | dot (b : Branch) (t : Colour → ℕ)

open Space

instance : Nontrivial Space := ⟨branch ⊥, dot ⊥ 0, by simp⟩

/-- Every test is constant on the specified cylinder. -/
def Valid (x : Branch) (n : ℕ) (F : Finset Colour) : Prop :=
  ∀ y, Agree n x y → ∀ c ∈ F, c y = c x

/-- A basic neighborhood at a branch, provided the tests are valid. -/
def basic (x : Branch) (n : ℕ) (F : Finset Colour) : Set Space :=
  {p | match p with
     | branch y => Agree n x y
     | dot b t => Fits n x b ∧ ∀ c ∈ F, t c = c x}

private theorem Agree.mono {x y : Branch} {m n : ℕ} (h : Agree n x y) (hm : m ≤ n) :
    Agree m x y := fun i hi ↦ h i (hi.trans_le hm)

private theorem Agree.symm {x y : Branch} {n : ℕ} (h : Agree n x y) :
    Agree n y x := fun i hi ↦ (h i hi).symm

private theorem Agree.trans {x y z : Branch} {n : ℕ} (h : Agree n x y) (h' : Agree n y z) :
    Agree n x z := fun i hi ↦ (h i hi).trans (h' i hi)

private theorem self_mem (x : Branch) (n : ℕ) (F : Finset Colour) :
    branch x ∈ basic x n F := fun _ _ ↦ rfl

private theorem basic_mono {x : Branch} {m n : ℕ} {F G : Finset Colour}
    (hm : m ≤ n) (hF : F ⊆ G) : basic x n G ⊆ basic x m F := by
  rintro (y|⟨b,t⟩) h
  · exact Agree.mono h hm
  exact ⟨⟨fun i hi ↦ h.1.1 i (hi.trans_le hm), fun i hi ↦ h.1.2 i (hi.trans_le hm)⟩,
    fun c hc ↦ h.2 c (hF hc)⟩

private theorem Valid.move {x y : Branch} {n : ℕ} {F : Finset Colour}
    (h : Valid x n F) (hy : Agree n x y) : Valid y n F :=
  fun z hz c hc ↦ (h z (hy.trans hz) c hc).trans (h y hy c hc).symm

private theorem Valid.subset {x y : Branch} {n : ℕ} {F : Finset Colour}
    (h : Valid x n F) (hy : Agree n x y) : basic y n F ⊆ basic x n F := by
  rintro (z|⟨b,t⟩) hz
  · exact hy.trans hz
  exact ⟨⟨fun i hi ↦ (hy i hi).trans_le (hz.1.1 i hi), fun i hi ↦
    (hz.1.2 i hi).trans_eq (hy (i + 1) hi).symm⟩,
    fun c hc ↦ (hz.2 c hc).trans (h y hy c hc)⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ x, branch x ∈ U → ∃ n F, Valid x n F ∧ basic x n F ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, ∅, by simp [Valid], subset_univ _⟩
  isOpen_inter U V hU hV := by
    classical
    rintro x ⟨h, h'⟩
    obtain ⟨n, F, hv, hs⟩ := hU x h
    obtain ⟨m, G, hw, ht⟩ := hV x h'
    refine ⟨max n m, F ∪ G, ?_, subset_inter
      ((basic_mono (le_max_left _ _) Finset.subset_union_left).trans hs)
      ((basic_mono (le_max_right _ _) Finset.subset_union_right).trans ht)⟩
    intro y hy c hc
    rcases Finset.mem_union.mp hc with hf|hg
    · exact hv y (hy.mono (le_max_left _ _)) c hf
    exact hw y (hy.mono (le_max_right _ _)) c hg
  isOpen_sUnion U hU := by
    intro x hx
    obtain ⟨V, hv, hy⟩ := mem_sUnion.mp hx
    obtain ⟨n, F, hw, hs⟩ := hU V hv x hy
    exact ⟨n, F, hw, hs.trans (subset_sUnion_of_mem hv)⟩

private theorem isOpen_basic {x : Branch} {n : ℕ} {F : Finset Colour}
    (h : Valid x n F) : IsOpen (basic x n F) :=
  fun _ hy ↦ ⟨n, F, h.move hy, h.subset hy⟩

private theorem isOpen_dot (b : Branch) (t : Colour → ℕ) :
    IsOpen ({dot b t} : Set Space) := fun _ h ↦ by simp at h

/-- Infinitely many assigned neighborhoods with different first coordinates
must contain a common isolated point. -/
theorem common_dot (d : Branch → ℕ) (hd : ∀ x, 0 < d x) (F : Branch → Finset Colour) :
    ∃ (x : ℕ → Branch) (b : Branch) (t : Colour → ℕ), Injective (fun i ↦ x i 0) ∧
      ∀ i, dot b t ∈ basic (x i) (d (x i)) (F (x i)) := by
  let M (x : Branch) : Mark := (F x, fun c ↦ c x)
  obtain ⟨n, s, hs⟩ := rich_root d M
  obtain ⟨x, b, t, hfit, ht, hi⟩ := leaves (fun _ ↦ ⊥) (fun _ ↦ s) (fun _ ↦ hs)
    (fun _ _ _ _ _ ↦ rfl) (by simp) (by simp)
  exact ⟨x, b, t, hi (fun _ ↦ hd _), fun i ↦ ⟨hfit i, ht i⟩⟩

/-- The cover separating distinct first values has no point-finite open refinement. -/
theorem not_metacompact : ¬MetacompactSpace Space := by
  intro h
  let U := {v : Set Space | IsOpen v ∧
    ∀ x y, branch x ∈ v → branch y ∈ v → x 0 = y 0}
  have hc : ⋃₀ U = univ := by
    apply eq_univ_of_forall
    rintro (x|⟨b,t⟩)
    · refine mem_sUnion.mpr ⟨basic x 1 ∅, ⟨isOpen_basic (by simp [Valid]), ?_⟩, self_mem _ _ _⟩
      intro y z hy hz
      exact (hy 0 (by decide)).symm.trans (hz 0 (by decide))
    exact mem_sUnion.mpr ⟨{dot b t}, ⟨isOpen_dot b t, by simp⟩, rfl⟩
  obtain ⟨V, hv, hc', hf, hr⟩ := h.pointFinite_refinement U (fun _ hu ↦ hu.1) hc
  choose W hw hw' using fun x ↦ Refinements.member hc' (branch x)
  choose m F _ hs using fun x ↦ (show ∃ n G, Valid x n G ∧ basic x n G ⊆ W x from
    (hv _ (hw x)) x (hw' x))
  obtain ⟨x, b, t, hi, ht⟩ := common_dot (fun y ↦ m y + 1) (fun _ ↦ Nat.succ_pos _) F
  let f : ℕ → V := fun i ↦ ⟨W (x i), hw _⟩
  have inj : Injective f := by
    intro i j hij
    obtain ⟨_, hu, hsub⟩ := hr _ (hw (x i))
    have he : W (x i) = W (x j) := congrArg Subtype.val hij
    exact hi (hu.2 _ _ (hsub (hw' _)) (hsub (he.symm ▸ hw' (x j))))
  apply (infinite_range_of_injective inj)
  apply (hf (dot b t)).subset
  rintro _ ⟨i, rfl⟩
  exact hs _ (basic_mono (Nat.le_succ _) (Finset.Subset.refl _) (ht i))


/-- A partition of the branches into cylinders, with a target cover member
and a set of tests chosen once per cylinder. -/
private structure Selection (U : Set (Set Space)) where
  n : Branch → ℕ
  j : Branch → U
  F : Branch → Finset Colour
  stable : ∀ x y, Agree (n x) x y → n y = n x ∧ j y = j x ∧ F y = F x
  valid : ∀ x, Valid x (n x) (F x)
  sub : ∀ x, basic x (n x) (F x) ⊆ (j x).val

private theorem select {U : Set (Set Space)} (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    Nonempty (Selection U) := by
  classical
  let Good (x : Branch) (n : ℕ) := ∃ (u : U) (F : Finset Colour),
    Valid x n F ∧ basic x n F ⊆ u.val
  have good (x : Branch) : ∃ n, Good x n := by
    obtain ⟨u, hu, hx⟩ := Refinements.member hc (branch x)
    obtain ⟨n, F, hv, hs⟩ := ho u hu x hx
    exact ⟨n, ⟨u, hu⟩, F, hv, hs⟩
  let n (x : Branch) := Nat.find (good x)
  choose j F hv hs using fun x ↦ (show Good x (n x) from Nat.find_spec (good x))
  have small (x y : Branch) (h : Agree (n x) x y) : n y ≤ n x :=
    Nat.find_min' (good y) ⟨j x, F x, (hv x).move h, ((hv x).subset h).trans (hs x)⟩
  have same (x y : Branch) (h : Agree (n x) x y) : n y = n x :=
    le_antisymm (small x y h) (small y x (h.symm.mono (small x y h)))
  let p (x : Branch) : Branch := fun i ↦ if i < n x then x i else ⊥
  have hp (x : Branch) : Agree (n x) x (p x) := fun i hi ↦ (ite_eq_left hi).symm
  refine ⟨⟨n, j ∘ p, F ∘ p, ?_, ?_, ?_⟩⟩
  · intro x y h
    have he : p y = p x := by
      funext i
      simp only [p, same x y h]
      split
      · exact (h i ‹_›).symm
      · rfl
    exact ⟨same x y h, congrArg j he, congrArg F he⟩
  · intro x
    have ht := hv (p x)
    rw [same _ _ (hp x)] at ht
    exact ht.move (hp x).symm
  intro x
  have ht := hv (p x)
  have hr := hs (p x)
  rw [same _ _ (hp x)] at ht hr
  exact (ht.subset (hp x).symm).trans hr

private def fill {ι : Type} (W : ι → Set Space) :=
  range W ∪ (fun p : Space ↦ {p}) '' (⋃ i, W i)ᶜ

private theorem fill_refines {ι : Type} {U : Set (Set Space)} (hc : ⋃₀ U = univ)
    {W : ι → Set Space} (ho : ∀ i, IsOpen (W i)) (hb : ∀ x, ∃ i, branch x ∈ W i)
    (hr : ∀ i, ∃ u ∈ U, W i ⊆ u) : OpenRefinement U (fill W) := by
  constructor
  · rintro _ (⟨i,rfl⟩|⟨p,hp,rfl⟩)
    · exact ho i
    cases p with
    | branch x => exact (hp (mem_iUnion.mpr (hb x))).elim
    | dot b t => exact isOpen_dot b t
  · apply eq_univ_of_forall
    intro p
    by_cases h : p ∈ ⋃ i, W i
    · obtain ⟨i, hi⟩ := mem_iUnion.mp h
      exact mem_sUnion.mpr ⟨W i, Or.inl (mem_range_self i), hi⟩
    exact mem_sUnion.mpr ⟨{p}, Or.inr ⟨p, h, rfl⟩, rfl⟩
  rintro _ (⟨i,rfl⟩|⟨p,_,rfl⟩)
  · exact hr i
  obtain ⟨u, hu, hp⟩ := Refinements.member hc p
  exact ⟨u, hu, singleton_subset_iff.mpr hp⟩

open scoped Classical in
private theorem Selection.valid_insert {U : Set (Set Space)} (s : Selection U)
    (c : Colour) (h : ∀ x y, Agree (s.n x) x y → c y = c x) (x : Branch) :
    Valid x (s.n x) (insert c (s.F x)) := by
  intro y hy f hf
  rcases Finset.mem_insert.mp hf with rfl|hf
  · exact h x y hy
  exact s.valid x y hy f hf

/-- Grouping by the colour of the target yields a disjoint open refinement
of each countable open cover. -/
theorem countablyParacompact : CountablyParacompactSpace Space := by
  classical
  refine ⟨fun U hu ho hc ↦ ?_⟩
  obtain ⟨s⟩ := select ho hc
  have := hu.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat U
  let c : Colour := e ∘ s.j
  let W (x : Branch) := basic x (s.n x) (insert c (s.F x))
  have hw (x : Branch) : IsOpen (W x) :=
    isOpen_basic (s.valid_insert c (fun a b h ↦ congrArg e (s.stable a b h).2.1) x)
  have sep (x y : Branch) (p : Space) (hx : p ∈ W x) (hy : p ∈ W y) : s.j x = s.j y := by
    cases p with
    | branch z => exact (s.stable x z hx).2.1.symm.trans (s.stable y z hy).2.1
    | dot b t => exact he ((hx.2 c (Finset.mem_insert_self ..)).symm.trans
        (hy.2 c (Finset.mem_insert_self ..)))
  let V (i : U) := ⋃ x, ⋃ (_ : s.j x = i), W x
  have ref : OpenRefinement U (fill V) := by
    refine fill_refines hc (fun i ↦ isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦ hw x)
      (fun x ↦ ⟨s.j x, mem_iUnion₂.mpr ⟨x, rfl, self_mem _ _ _⟩⟩) ?_
    intro i
    refine ⟨i.val, i.property, iUnion₂_subset fun x h ↦ ?_⟩
    subst i
    exact (basic_mono le_rfl (Finset.subset_insert _ _)).trans (s.sub x)
  have unique (p : Space) (v : Set Space) (hv : v ∈ fill V) (hp : p ∈ v)
      (w : Set Space) (hw : w ∈ fill V) (hq : p ∈ w) : v = w := by
    rcases hv with ⟨i,rfl⟩|⟨q,hq',rfl⟩ <;> rcases hw with ⟨j,rfl⟩|⟨r,hr,rfl⟩
    · obtain ⟨x, hx, h⟩ := mem_iUnion₂.mp hp
      obtain ⟨y, hy, h'⟩ := mem_iUnion₂.mp hq
      exact congrArg V (hx.symm.trans ((sep x y p h h').trans hy))
    · exact (hr (mem_iUnion.mpr ⟨i, (show p = r from hq) ▸ hp⟩)).elim
    · exact (hq' (mem_iUnion.mpr ⟨j, (show p = q from hp) ▸ hq⟩)).elim
    · exact congrArg singleton ((show p = q from hp).symm.trans hq)
  refine ⟨fill V, ref.isOpen, ref.cover, ?_, ref.refines⟩
  intro p
  obtain ⟨v, hv, hp⟩ := Refinements.member ref.cover p
  refine ⟨v, (ref.isOpen _ hv).mem_nhds hp, (finite_singleton (⟨v, hv⟩ : fill V)).subset ?_⟩
  rintro w ⟨q, hq, hq'⟩
  exact Subtype.ext (unique q _ w.property hq _ hv hq')


/-- With the prefix length as a colour, the lifts form a locally countable
family. The coordinate immediately after a prefix supplies the last bound. -/
theorem paraLindelof : ParaLindelofSpace Space := by
  classical
  constructor
  intro U ho hc
  obtain ⟨s⟩ := select ho hc
  let W (x : Branch) := basic x (s.n x) (insert s.n (s.F x))
  have hv := s.valid_insert s.n (fun a b h ↦ (s.stable a b h).1)
  have hw (x : Branch) : IsOpen (W x) := isOpen_basic (hv x)
  have stable (x y : Branch) (h : Agree (s.n x) x y) : W y = W x := by
    obtain ⟨hn, _, hf⟩ := s.stable x y h
    have hy := hv y
    unfold W
    rw [hn, hf] at hy ⊢
    exact Subset.antisymm ((hv x).subset h) (hy.subset h.symm)
  have ref : OpenRefinement U (fill W) := by
    refine fill_refines hc hw (fun x ↦ ⟨x, self_mem _ _ _⟩) ?_
    intro x
    exact ⟨_, (s.j x).property,
      (basic_mono le_rfl (Finset.subset_insert _ _)).trans (s.sub x)⟩
  have small (n : ℕ) (b : Branch) :
      (W '' {x | s.n x = n ∧ ∀ i < n, x i ≤ b i}).Countable := by
    let extend (q : Fin n → OmegaOne) : Branch := fun i ↦ if h : i < n then q ⟨i,h⟩ else ⊥
    apply ((countable_pi (fun i : Fin n ↦ OmegaOne.countable_Iic (b i))).image (W ∘ extend)).mono
    rintro _ ⟨x, ⟨hx,hb⟩, rfl⟩
    refine ⟨fun i ↦ x i, fun i ↦ hb i i.isLt, stable x _ ?_⟩
    rw [hx]
    intro i hi
    simp [extend, hi]
  refine ⟨fun _ ↦ fill W, fun _ ↦ ref, ?_⟩
  rintro (x|⟨b,t⟩)
  · let T := W x ∩ basic x (s.n x + 1) ∅
    have ht : T ∈ 𝓝 (branch x) := ((hw x).inter (isOpen_basic (by simp [Valid]))).mem_nhds
      ⟨self_mem _ _ _, self_mem _ _ _⟩
    refine ⟨T, ht, ((small (s.n x) (fun i ↦ x (i + 1))).insert (W x)).mono ?_⟩
    rintro _ ⟨(⟨y,rfl⟩|⟨p,hp,rfl⟩), q, hq, hq', ht'⟩
    · cases q with
      | branch z => exact Or.inl ((stable y z hq).symm.trans (stable x z hq'))
      | dot b t =>
        have he : s.n y = s.n x := (hq.2 _ (Finset.mem_insert_self ..)).symm.trans
          (hq'.2 _ (Finset.mem_insert_self ..))
        refine Or.inr ⟨y, ⟨he, fun i hi ↦ ?_⟩, rfl⟩
        exact (hq.1.1 i (he.symm ▸ hi)).trans (ht'.1.2 i (Nat.succ_lt_succ hi))
    · exact (hp (mem_iUnion.mpr ⟨x, (show q = p from hq) ▸ hq'⟩)).elim
  refine ⟨{dot b t}, (isOpen_dot b t).mem_nhds rfl,
    ((small (t s.n) b).insert {dot b t}).mono ?_⟩
  rintro _ ⟨(⟨y,rfl⟩|⟨p,hp,rfl⟩), q, hq, hq'⟩
  · obtain rfl : q = dot b t := hq'
    have he : s.n y = t s.n := (hq.2 _ (Finset.mem_insert_self ..)).symm
    exact Or.inr ⟨y, ⟨he, he ▸ hq.1.1⟩, rfl⟩
  exact Or.inl (congrArg singleton ((show q = p from hq).symm.trans hq'))

end TopologyByExample.BoundedPrefixes
