/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullHomologyCertBasic

/-!
# Specifications of the tuple computations

The specifications of the computations of
`TopologyByExample.Wip.FiniteT0FullHomologyCertBasic` that do not involve chain modules.

* `testBit_tmask`: the mask of a tuple has the bits of its labels.
* `Good`: a tuple whose labels decrease along the order of the code; `good_of_validT`: valid
  tuples are good, with labels below `c.n`.
* `mem_allTuples`: every good tuple with labels below `c.n` is listed by `allTuples`.
* `sum_faces`: the faces of a strictly decreasing tuple, summed against any function of masks,
  are the alternating sum over its labels of the masks with one label removed.
* `sum_eq_zero_of_isZero`: a formal sum that `isZero` accepts vanishes in every additive group.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert

open Code

/-! ### Masks of tuples -/

theorem tmask_nil : tmask [] = 0 := rfl

theorem tmask_cons (a : ℕ) (l : List ℕ) : tmask (a :: l) = 2 ^ a ||| tmask l := rfl

@[simp] theorem testBit_tmask (l : List ℕ) (j : ℕ) : (tmask l).testBit j = decide (j ∈ l) := by
  induction l with
  | nil => simp [tmask_nil]
  | cons a l ih =>
    rw [tmask_cons, Nat.testBit_or, ih, Nat.testBit_two_pow]
    by_cases h : j = a
    · subst h
      simp
    · simp [h, Ne.symm h]

theorem tmask_eq_of_mem_iff {l l' : List ℕ} (h : ∀ j, j ∈ l ↔ j ∈ l') : tmask l = tmask l' :=
  Nat.eq_of_testBit_eq fun j ↦ by simp [h]

theorem faces_nil : faces [] = [] := rfl

theorem faces_cons (a : ℕ) (l : List ℕ) :
    faces (a :: l) = (tmask l, sgn l.length) :: (faces l).map fun p ↦ (p.1 ||| 2 ^ a, p.2) := by
  simp [faces, llen_eq, lmap_eq]

/-! ### Good tuples -/

/-- A tuple is good for `c` when each label is larger than every later one and lies above it in
the order of `c`. -/
def Good (c : Code) (l : List ℕ) : Prop :=
  l.Pairwise fun a b ↦ b < a ∧ (c.row a).testBit b = true

theorem testBit_row_trans {c : Code} {a b b' : ℕ} (ha : a < c.n) (hab : (c.row a).testBit b)
    (hbb' : (c.row b).testBit b') : (c.row a).testBit b' := by
  have hb := c.lt_of_testBit_row hab
  have hb' := c.lt_of_testBit_row hbb'
  have h₁ : (⟨b, hb⟩ : c.Space) ≤ ⟨a, ha⟩ := Code.le_iff_testBit.mpr hab
  have h₂ : (⟨b', hb'⟩ : c.Space) ≤ ⟨b, hb⟩ := Code.le_iff_testBit.mpr hbb'
  exact Code.le_iff_testBit.mp (h₂.trans h₁)

theorem validFrom_cons (c : Code) (a : ℕ) (l : List ℕ) (ok : ℕ → Bool) :
    validFrom c (a :: l) ok = (ok a && validFrom c l fun b ↦ Nat.blt b a && bit (c.row a) b) :=
  rfl

theorem good_of_validFrom (c : Code) (l : List ℕ) (ok : ℕ → Bool)
    (hn : ∀ b, ok b = true → b < c.n)
    (hcl : ∀ b b', ok b = true → b' < b → (c.row b).testBit b' = true → ok b' = true)
    (h : validFrom c l ok = true) : Good c l ∧ ∀ x ∈ l, ok x = true := by
  induction l generalizing ok with
  | nil => exact ⟨List.Pairwise.nil, by simp⟩
  | cons a t ih =>
    rw [validFrom_cons, Bool.and_eq_true] at h
    have ha := hn a h.1
    obtain ⟨hgood, hall⟩ := ih _ (fun b hb ↦ by
        simp only [Bool.and_eq_true, Nat.blt_eq] at hb
        omega)
      (fun b b' hb hb' hbb' ↦ by
        simp only [Bool.and_eq_true, Nat.blt_eq, bit_eq_testBit] at hb ⊢
        exact ⟨by omega, testBit_row_trans ha hb.2 hbb'⟩) h.2
    refine ⟨List.Pairwise.cons (fun x hx ↦ ?_) hgood, ?_⟩
    · have := hall x hx
      simp only [Bool.and_eq_true, Nat.blt_eq, bit_eq_testBit] at this
      exact this
    · intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact h.1
      · have := hall x hx
        simp only [Bool.and_eq_true, Nat.blt_eq, bit_eq_testBit] at this
        exact hcl a x h.1 this.1 this.2

/-- Valid tuples are good, with labels below `c.n`. -/
theorem good_of_validT {c : Code} {l : List ℕ} (h : validT c l = true) :
    Good c l ∧ ∀ x ∈ l, x < c.n := by
  have := good_of_validFrom c l (fun a ↦ Nat.blt a c.n) (fun b hb ↦ by simpa using hb)
    (fun b b' hb hb' _ ↦ by simp only [Nat.blt_eq] at hb ⊢; omega) h
  exact ⟨this.1, fun x hx ↦ by simpa using this.2 x hx⟩

theorem Good.nodup {c : Code} {l : List ℕ} (h : Good c l) : l.Nodup :=
  h.imp fun h ↦ h.1.ne'

theorem Good.erase {c : Code} {l : List ℕ} (h : Good c l) (x : ℕ) : Good c (l.erase x) :=
  h.sublist (List.erase_sublist ..)

/-! ### Completeness of `allTuples` -/

theorem mem_tuplesAux (c : Code) (rs : List ℕ) (i : ℕ) (acc : List (List ℕ))
    (hrs : rs = c.rows.drop i)
    (hacc : ∀ l, Good c l → (∀ x ∈ l, x < i) → l ∈ acc) (l : List ℕ) (hl : Good c l)
    (hlt : ∀ x ∈ l, x < i + rs.length) : l ∈ tuplesAux rs i acc := by
  induction rs generalizing i acc with
  | nil => exact hacc l hl (by simpa using hlt)
  | cons r rs ih =>
    have hi : i < c.rows.length := by
      by_contra h
      rw [List.drop_eq_nil_of_le (by omega)] at hrs
      exact List.cons_ne_nil _ _ hrs
    rw [List.drop_eq_getElem_cons hi] at hrs
    obtain ⟨hr, hrs'⟩ := List.cons_eq_cons.mp hrs
    rw [← List.getD_eq_getElem _ 0 hi, ← Code.row] at hr
    refine ih (i + 1) _ hrs' (fun l hl hlt ↦ ?_) (fun x hx ↦ by
      have := hlt x hx
      simp only [List.length_cons] at this
      omega)
    simp only [extendAll, lapp_eq, lmap_eq, lfilter_eq, List.mem_append, List.mem_map,
      List.mem_filter]
    cases l with
    | nil => exact Or.inl (hacc [] hl (by simp))
    | cons a t =>
      have ht : Good c t := (List.pairwise_cons.mp hl).2
      have hta : ∀ x ∈ t, x < a := fun x hx ↦ ((List.pairwise_cons.mp hl).1 x hx).1
      by_cases hai : a < i
      · refine Or.inl (hacc _ hl fun x hx ↦ ?_)
        rcases List.mem_cons.mp hx with rfl | hx
        · exact hai
        · exact (hta x hx).trans hai
      · have hai : a = i := by have := hlt a (by simp); omega
        subst hai
        refine Or.inr ⟨t, ⟨hacc t ht fun x hx ↦ hta x hx, ?_⟩, rfl⟩
        cases t with
        | nil => rfl
        | cons b t' =>
          simp only [extendable, bit_eq_testBit, hr]
          exact ((List.pairwise_cons.mp hl).1 b (by simp)).2

private theorem collectChains_append (bs : List ChainBlock) (xs : List (List ℕ)) :
    collectChains (fun _ ↦ true) bs xs = collectChains (fun _ ↦ true) bs [] ++ xs := by
  induction bs generalizing xs with
  | nil => rfl
  | cons b bs ih =>
    let ts := lmap (b.1 :: ·) b.2
    change collectChains (fun _ ↦ true) bs (lapp ts xs) =
      collectChains (fun _ ↦ true) bs (lapp ts []) ++ xs
    rw [ih, ih (lapp ts []), lapp_eq, lapp_eq, List.append_nil, List.append_assoc]

private theorem filter_collectChains (row : ℕ) (bs : List ChainBlock) (xs : List (List ℕ)) :
    (collectChains (fun _ ↦ true) bs xs).filter (extendable row) =
      collectChains (bit row) bs (xs.filter (extendable row)) := by
  induction bs generalizing xs with
  | nil => rfl
  | cons b bs ih =>
    change (collectChains (fun _ ↦ true) bs (lapp (lmap (b.1 :: ·) b.2) xs)).filter
        (extendable row) =
      collectChains (bit row) bs (bif bit row b.1 then lapp (lmap (b.1 :: ·) b.2)
        (xs.filter (extendable row)) else xs.filter (extendable row))
    rw [ih, lapp_eq, List.filter_append]
    cases h : bit row b.1 <;> rw [bit_eq_testBit] at h <;>
      simp [List.filter_map, Function.comp_def, extendable, h]

theorem chainBlocks_eq (rows : List ℕ) (i : ℕ) (bs : List ChainBlock) :
    chainBlocks rows i bs = tuplesAux rows i ([] :: collectChains (fun _ ↦ true) bs []) := by
  induction rows generalizing i bs with
  | nil => rfl
  | cons r rs ih =>
    change chainBlocks rs (i + 1) ((i, [] :: collectChains (bit r) bs []) :: bs) =
      tuplesAux rs (i + 1) (extendAll i r ([] :: collectChains (fun _ ↦ true) bs []))
    rw [ih]
    congr 1
    change [] :: collectChains (fun _ ↦ true) bs
      (lapp (lmap (i :: ·) ([] :: collectChains (bit r) bs [])) []) = _
    rw [collectChains_append]
    simp only [extendAll, lapp_eq, lmap_eq, lfilter_eq, List.filter_cons, filter_collectChains,
      List.append_nil]
    rfl

/-- Every good tuple with labels below `c.n` is listed by `allTuples`. -/
theorem mem_allTuples {c : Code} {l : List ℕ} (hl : Good c l) (hlt : ∀ x ∈ l, x < c.n) :
    l ∈ allTuples c := by
  rw [allTuples, chainBlocks_eq]
  refine mem_tuplesAux c c.rows 0 [[]] (by simp) (fun l _ h ↦ ?_) l hl (by simpa [Code.n] using hlt)
  cases l with
  | nil => simp
  | cons a t => exact absurd (h a (by simp)) (Nat.not_lt_zero _)

theorem mem_levelTuples {c : Code} {l : List ℕ} {L : ℕ} :
    l ∈ levelTuples c L ↔ l ∈ allTuples c ∧ l.length = L := by
  simp [levelTuples, lfilter_eq, llen_eq]

/-! ### Faces -/

theorem sgn_cast {M : Type*} [AddCommGroup M] (n : ℕ) (v : M) :
    sgn n • v = ((-1 : ℤ) ^ n) • v := by rw [sgn_eq]

/-- The faces of a strictly decreasing tuple: the alternating sum, over its labels `x`, of the
tuple with `x` removed, with the sign `(-1) ^ #{y < x}`. -/
theorem sum_faces {M : Type*} [AddCommGroup M] (G : ℕ → M) (l : List ℕ)
    (hl : l.Pairwise (· > ·)) :
    ((faces l).map fun p ↦ p.2 • G p.1).sum =
      ∑ x ∈ l.toFinset, ((-1 : ℤ) ^ (l.filter (· < x)).length) • G (tmask (l.erase x)) := by
  induction l generalizing G with
  | nil => simp [faces_nil]
  | cons a t ih =>
    obtain ⟨hat, ht⟩ := List.pairwise_cons.mp hl
    have hnot : a ∉ t := fun h ↦ lt_irrefl a (hat a h)
    rw [faces_cons, List.map_cons, List.sum_cons, List.map_map, sgn_eq]
    have := ih (fun m ↦ G (m ||| 2 ^ a)) ht
    simp only [Function.comp_def] at this ⊢
    rw [this, List.toFinset_cons, Finset.sum_insert (by simpa using hnot)]
    congr 1
    · have hf : (a :: t).filter (· < a) = t := by
        rw [List.filter_cons_of_neg (by simp), List.filter_eq_self.mpr]
        intro x hx
        simpa using hat x hx
      rw [hf, List.erase_cons_head]
    · refine Finset.sum_congr rfl fun x hx ↦ ?_
      have hx : x ∈ t := by simpa using hx
      have hxa : x < a := hat x hx
      rw [List.filter_cons_of_neg (by simp; omega),
        List.erase_cons_tail (by simp; omega), tmask_cons, Nat.lor_comm]

/-- Each face of a tuple is its mask with one label removed. -/
theorem exists_of_mem_faces {l : List ℕ} (hl : l.Nodup) {q : ℕ × ℤ} (hq : q ∈ faces l) :
    ∃ x ∈ l, q.1 = tmask (l.erase x) := by
  induction l generalizing q with
  | nil => simp [faces_nil] at hq
  | cons a t ih =>
    obtain ⟨hnot, ht⟩ := List.nodup_cons.mp hl
    rw [faces_cons] at hq
    rcases List.mem_cons.mp hq with rfl | hq
    · exact ⟨a, by simp, by simp⟩
    · obtain ⟨p, hp, rfl⟩ := List.mem_map.mp hq
      obtain ⟨x, hx, hpx⟩ := ih ht hp
      have hxa : x ≠ a := fun h ↦ hnot (h ▸ hx)
      refine ⟨x, by simp [hx], ?_⟩
      rw [List.erase_cons_tail (by simpa using hxa.symm), tmask_cons, hpx, Nat.lor_comm]

/-! ### Formal sums that vanish -/

section Trees

variable {M : Type*} [AddCommGroup M] (G : ℕ → M)

/-- The value of a tree of coefficients. -/
def treeVal (t : Tree ℤ) : M := t.sum fun k v ↦ v • G k

theorem treeVal_insertWith (m : ℕ) (a : ℤ) (t : Tree ℤ) :
    treeVal G (t.insertWith (· + ·) m (scr m) a) = treeVal G t + a • G m := by
  induction t with
  | leaf => simp [treeVal, Tree.insertWith, Tree.sum]
  | node l k sk v r ihl ihr =>
    simp only [treeVal] at ihl ihr ⊢
    by_cases hmk : m = k
    · subst hmk
      simp only [Tree.insertWith, Nat.beq_refl, Bool.cond_true, Tree.sum, add_smul]
      abel
    · have hb : Nat.beq m k = false := Bool.eq_false_iff.mpr fun h ↦ hmk (Nat.eq_of_beq_eq_true h)
      cases hs : Nat.blt (scr m) sk
      · simp only [Tree.insertWith, hb, hs, Bool.cond_false, Tree.sum] at ihr ⊢
        rw [ihr]
        abel
      · simp only [Tree.insertWith, hb, hs, Bool.cond_false, Bool.cond_true, Tree.sum] at ihl ⊢
        rw [ihl]
        abel

theorem treeVal_addInto (s : List (ℕ × ℤ)) (t : Tree ℤ) :
    treeVal G (addInto s t) = treeVal G t + (s.map fun p ↦ p.2 • G p.1).sum := by
  induction s generalizing t with
  | nil => simp [addInto]
  | cons p s ih =>
    change treeVal G (addInto s (t.insertWith (· + ·) p.1 (scr p.1) p.2)) = _
    rw [ih, treeVal_insertWith, List.map_cons, List.sum_cons, add_assoc]

theorem treeVal_eq_zero_of_all (t : Tree ℤ) (h : t.all isz = true) : treeVal G t = 0 := by
  induction t with
  | leaf => rfl
  | node l k sk v r ihl ihr =>
    simp only [Tree.all, Bool.and_eq_true, isz_iff] at h
    simp only [treeVal] at ihl ihr ⊢
    rw [Tree.sum, ihl h.1.1, ihr h.2, h.1.2]
    simp

/-- A formal sum accepted by `isZero` vanishes, wherever its masks are sent. -/
theorem sum_eq_zero_of_isZero {s : List (ℕ × ℤ)} (h : isZero s = true) :
    (s.map fun p ↦ p.2 • G p.1).sum = 0 := by
  have := treeVal_addInto G s .leaf
  rw [treeVal_eq_zero_of_all G _ h] at this
  simpa [treeVal, Tree.sum] using this.symm

end Trees

end TopologyByExample.FinitePoset.HomologyCert
