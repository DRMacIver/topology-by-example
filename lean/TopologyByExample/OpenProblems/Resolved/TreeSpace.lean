/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# A tree-like space of self-referential sequences

Let `D` be a set whose elements `d` are sequences of finite sequences `d(0), d(1), …` of elements of
`D`, subject to the condition that the members `dᵢ` of `d(n)` agree with `d` below `n` and satisfy
`dᵢ(n) = (d₀, …, dᵢ₋₁)`. A *chain* of level `n` is a sequence `a₀, a₁, …` of elements of `D` with a
common restriction to `n` and `aᵢ(n) = (a₀, …, aᵢ₋₁)` for all `i`. Let `X` be the union of `D` and
the set `A` of all infinite chains. The points of `D` are isolated and a chain `a` has the basic
neighbourhoods `{a} ∪ {aᵢ : i ≥ k}`.

We construct `D` as a subset of an inductive type and prove two combinatorial facts:

* `D` is not a countable union of sets each of which meets every chain in a finite set
  (a diagonal argument);
* for every function `k` on chains there are infinitely many chains `a` with a common member `aₜ`
  such that `k(a) ≤ t` (a Baire category argument).

The first implies that `X` is not subparacompact and the second that `X` is not metacompact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.TreeSpace

/-- Sequences of finite sequences of objects of the same kind. -/
inductive P : Type
  /-- The object with given rows. -/
  | mk (len : ℕ → ℕ) (e : ∀ n, Fin (len n) → P) : P

namespace P

/-- The finite sequence `d(n)`. -/
@[expose] def row : P → ℕ → List P
  | mk _ e, n => List.ofFn (e n)

/-- The object with prescribed rows. -/
@[expose] def ofRows (f : ℕ → List P) : P := mk (fun n ↦ (f n).length) fun n i ↦ (f n)[i]

@[simp] theorem row_ofRows (f : ℕ → List P) (n : ℕ) : (ofRows f).row n = f n := by
  simp [ofRows, row]

theorem ext {d e : P} (h : ∀ n, d.row n = e.row n) : d = e := by
  obtain ⟨l, x⟩ := d
  obtain ⟨m, y⟩ := e
  have hl : l = m := funext fun n ↦ by simpa [row] using congrArg List.length (h n)
  subst hl
  congr
  funext n
  exact List.ofFn_injective (h n)

/-- The object belongs to `D`: hereditarily, the members of each row satisfy the coherence
condition. -/
inductive Good : P → Prop
  | mk {d : P} (h : ∀ n, ∀ x ∈ d.row n, Good x)
      (hc : ∀ n i (hi : i < (d.row n).length), (∀ m < n, (d.row n)[i].row m = d.row m) ∧
        (d.row n)[i].row n = (d.row n).take i) : Good d

end P

open P

/-- A finite chain of level `n` over the rows `s` (only the rows below `n` matter). -/
@[expose] def Chain (n : ℕ) (s : ℕ → List P) (c : List P) : Prop :=
  (∀ x ∈ c, Good x) ∧ ∀ i (hi : i < c.length), (∀ m < n, c[i].row m = s m) ∧ c[i].row n = c.take i

theorem good_iff {d : P} : Good d ↔ ∀ n, Chain n d.row (d.row n) :=
  ⟨fun ⟨h, hc⟩ n ↦ ⟨h n, hc n⟩, fun h ↦ ⟨fun n ↦ (h n).1, fun n ↦ (h n).2⟩⟩

theorem Chain.congr {n : ℕ} {s t : ℕ → List P} {c : List P} (h : Chain n s c)
    (e : ∀ m < n, s m = t m) : Chain n t c :=
  ⟨h.1, fun i hi ↦ ⟨fun m hm ↦ ((h.2 i hi).1 m hm).trans (e m hm), (h.2 i hi).2⟩⟩

theorem Chain.nil {n : ℕ} {s : ℕ → List P} : Chain n s [] := ⟨by simp, by simp⟩

/-- Appending the next member to a chain. -/
theorem Chain.append {n : ℕ} {s : ℕ → List P} {c : List P} (h : Chain n s c) {d : P}
    (hd : Good d) (h1 : ∀ m < n, d.row m = s m) (h2 : d.row n = c) : Chain n s (c ++ [d]) := by
  refine ⟨fun x hx ↦ ?_, fun i hi ↦ ?_⟩
  · rcases List.mem_append.1 hx with hx | hx
    · exact h.1 x hx
    · rwa [List.mem_singleton.1 hx]
  · rw [List.length_append, List.length_singleton] at hi
    rcases (Nat.lt_succ_iff_lt_or_eq.1 hi) with hlt | rfl
    · rw [List.getElem_append_left hlt, List.take_append_of_le_length hlt.le]
      exact h.2 i hlt
    · rw [List.getElem_concat_length rfl, List.take_append_of_le_length le_rfl, List.take_length]
      exact ⟨h1, h2⟩

/-- A finite chain over coherent rows is the row of an element of `D`. -/
theorem exists_good {n : ℕ} {s : ℕ → List P} (hs : ∀ m < n, Chain m s (s m)) {c : List P}
    (hc : Chain n s c) : ∃ d, Good d ∧ (∀ m < n, d.row m = s m) ∧ d.row n = c := by
  let f : ℕ → List P := fun m ↦ if m < n then s m else if m = n then c else []
  have f1 : ∀ m < n, f m = s m := fun m hm ↦ by simp [f, hm]
  have f2 : f n = c := by simp [f]
  refine ⟨ofRows f, good_iff.2 fun m ↦ ?_, fun m hm ↦ by simp [f1 m hm], by simp [f2]⟩
  rw [row_ofRows]
  rcases lt_trichotomy m n with h | rfl | h
  · rw [f1 m h]
    exact (hs m h).congr fun k hk ↦ by simp [f1 k (hk.trans h)]
  · rw [f2]
    exact hc.congr fun k hk ↦ by simp [f1 k hk]
  · have : f m = [] := by simp [f, h.not_gt, h.ne']
    rw [this]
    exact Chain.nil

/-- The infinite chains, with their level. -/
@[expose] def A : Type :=
  {a : ℕ × (ℕ → P) // (∀ i, Good (a.2 i)) ∧ ∀ i, (∀ m < a.1, (a.2 i).row m = (a.2 0).row m) ∧
    (a.2 i).row a.1 = (List.range i).map a.2}

/-- The elements of `D`. -/
@[expose] def D : Type := {d : P // Good d}

/-- The level of a chain. -/
@[expose] def lv (a : A) : ℕ := a.val.1

/-- The members of a chain. -/
@[expose] def mem (a : A) (i : ℕ) : D := ⟨a.val.2 i, a.property.1 i⟩

theorem row_lt (a : A) (i : ℕ) {m : ℕ} (hm : m < lv a) :
    (mem a i).val.row m = (mem a 0).val.row m := (a.property.2 i).1 m hm

theorem row_lv (a : A) (i : ℕ) :
    (mem a i).val.row (lv a) = (List.range i).map fun j ↦ (mem a j).val := (a.property.2 i).2

theorem length_row (a : A) (i : ℕ) : ((mem a i).val.row (lv a)).length = i := by
  rw [row_lv]; simp

theorem mem_injective (a : A) : Injective (mem a) := fun i j h ↦ by
  rw [← length_row a i, ← length_row a j, h]

theorem A_ext {a b : A} (h1 : lv a = lv b) (h2 : ∀ i, mem a i = mem b i) : a = b :=
  Subtype.ext (Prod.ext h1 (funext fun i ↦ congrArg Subtype.val (h2 i)))

/-- An increasing sequence of finite chains has a union. -/
theorem exists_union {n : ℕ} {s : ℕ → List P} (c : ℕ → List P) (hc : ∀ i, Chain n s (c i))
    (hp : ∀ i, c i <+: c (i + 1)) (hl : ∀ i, i ≤ (c i).length) :
    ∃ a : A, lv a = n ∧ (∀ i, ∀ m < n, (mem a i).val.row m = s m) ∧
      ∀ i j (h : j < (c i).length), (mem a j).val = (c i)[j] := by
  have hmono : ∀ i j, i ≤ j → c i <+: c j := fun i j h ↦ by
    induction h with
    | refl => exact List.prefix_refl _
    | step _ ih => exact ih.trans (hp _)
  have hlen (j : ℕ) : j < (c (j + 1)).length := hl (j + 1)
  let a : ℕ → P := fun j ↦ (c (j + 1))[j]'(hlen j)
  have ha (i j : ℕ) (h : j < (c i).length) : a j = (c i)[j] := by
    rcases le_total i (j + 1) with hij | hij
    · exact ((hmono _ _ hij).getElem h).symm
    · exact (hmono _ _ hij).getElem (hlen j)
  have hrow (j : ℕ) : (∀ m < n, (a j).row m = s m) ∧ (a j).row n = (List.range j).map a := by
    have h := (hc (j + 1)).2 j (hlen j)
    refine ⟨h.1, h.2.trans ?_⟩
    refine List.ext_getElem (by simp [(hlen j).le]) fun k h1 h2 ↦ ?_
    simp only [List.length_map, List.length_range] at h2
    rw [List.getElem_take, List.getElem_map, List.getElem_range]
    exact (ha (j + 1) k (h2.trans (hlen j))).symm
  exact ⟨⟨(n, a), fun i ↦ (hc (i + 1)).1 _ (List.getElem_mem _), fun i ↦
    ⟨fun m hm ↦ ((hrow i).1 m hm).trans ((hrow 0).1 m hm).symm, (hrow i).2⟩⟩, rfl,
    fun i ↦ (hrow i).1, fun i j h ↦ ha i j h⟩

/-- **Diagonal argument.** The set `D` is not a countable union of sets meeting each chain in a
finite set. -/
theorem not_sigma (E : ℕ → Set D) (hE : ∀ d, ∃ m, d ∈ E m)
    (hf : ∀ a m, ∃ k, ∀ i ≥ k, mem a i ∉ E m) : False := by
  classical
  have step (n : ℕ) (s : ℕ → List P) : ∃ c, Chain n s c ∧
      ∀ d : D, d ∈ E n → (∀ m < n, d.val.row m = s m) → ¬ c <+: d.val.row n := by
    by_contra! hcon
    have hcon' (c : List P) : ∃ d : D, Chain n s c →
        d ∈ E n ∧ (∀ m < n, d.val.row m = s m) ∧ c <+: d.val.row n := by
      by_cases hc : Chain n s c
      · obtain ⟨d, h⟩ := hcon c hc
        exact ⟨d, fun _ ↦ h⟩
      · obtain ⟨d, -⟩ := hcon [] Chain.nil
        exact ⟨d, fun h ↦ absurd h hc⟩
    choose g hg using hcon'
    have hgE (c : List P) (h : Chain n s c) := (hg c h).1
    have hgs (c : List P) (h : Chain n s c) := (hg c h).2.1
    have hgp (c : List P) (h : Chain n s c) := (hg c h).2.2
    let c : ℕ → List P := fun i ↦ Nat.rec [] (fun _ c ↦ (g c).val.row n ++ [(g c).val]) i
    have hcs (i : ℕ) : c (i + 1) = (g (c i)).val.row n ++ [(g (c i)).val] := rfl
    have hc (i : ℕ) : Chain n s (c i) := by
      induction i with
      | zero => exact Chain.nil
      | succ i ih =>
        rw [hcs]
        exact ((good_iff.1 (g (c i)).property n).congr (hgs _ ih)).append (g (c i)).property
          (hgs _ ih) rfl
    have hp (i : ℕ) : c i <+: c (i + 1) := by
      rw [hcs]
      exact (hgp _ (hc i)).trans (List.prefix_append _ _)
    have hl (i : ℕ) : i ≤ (c i).length := by
      induction i with
      | zero => exact Nat.zero_le _
      | succ i ih =>
        rw [hcs, List.length_append, List.length_singleton]
        exact Nat.succ_le_succ (ih.trans (hgp _ (hc i)).length_le)
    obtain ⟨a, -, -, ha⟩ := exists_union c hc hp hl
    obtain ⟨k, hk⟩ := hf a n
    have h1 : ((g (c k)).val.row n).length < (c (k + 1)).length := by
      rw [hcs, List.length_append, List.length_singleton]
      exact Nat.lt_succ_self _
    refine hk _ ((hl k).trans (hgp _ (hc k)).length_le) ?_
    have h2 : mem a ((g (c k)).val.row n).length = g (c k) := by
      refine Subtype.ext ((ha (k + 1) _ h1).trans ?_)
      simp [hcs]
    rw [h2]
    exact hgE _ (hc k)
  choose pick hpick hno using step
  let s : ℕ → List P := Nat.lt_wfRel.wf.fix (C := fun _ ↦ List P)
    fun n ih ↦ pick n fun m ↦ if h : m < n then ih m h else []
  have hs (n : ℕ) : s n = pick n fun m ↦ if m < n then s m else [] := by
    refine (WellFounded.fix_eq _ _ n).trans ?_
    congr 1
  have hag (n : ℕ) : ∀ m < n, (if m < n then s m else []) = s m := fun m hm ↦ by simp [hm]
  have hg : Good (ofRows s) := good_iff.2 fun n ↦ by
    rw [row_ofRows, hs n]
    exact (hpick n _).congr fun m hm ↦ by rw [row_ofRows, hag n m hm]
  obtain ⟨n, hn⟩ := hE ⟨ofRows s, hg⟩
  refine hno n (fun m ↦ if m < n then s m else []) _ hn (fun m hm ↦ ?_) ?_
  · change (ofRows s).row m = _
    rw [row_ofRows, hag n m hm]
  · change _ <+: (ofRows s).row n
    rw [row_ofRows, ← hs n]

/-- **Category argument.** For every function on chains there are `t` and infinitely many chains
`a` with the same member of index `t` and value at most `t`. -/
theorem exists_common (k : A → ℕ) : ∃ (t : ℕ) (d : D) (a : ℕ → A), Injective a ∧
    ∀ i, k (a i) ≤ t ∧ mem (a i) t = d := by
  classical
  have h0 {s : ℕ → List P} : ∀ m < 0, Chain m s (s m) := fun m hm ↦ absurd hm (Nat.not_lt_zero m)
  let s : ℕ → List P := fun _ ↦ []
  have hz {c : List P} {t : ℕ → List P} (h : Chain 0 s c) : Chain 0 t c :=
    h.congr fun m hm ↦ absurd hm (Nat.not_lt_zero m)
  have hext {n : ℕ} {s : ℕ → List P} (hs : ∀ m < n, Chain m s (s m)) (l : ℕ) {c : List P}
      (hc : Chain n s c) : ∃ c', c <+: c' ∧ Chain n s c' ∧ c'.length = c.length + l := by
    induction l with
    | zero => exact ⟨c, List.prefix_refl _, hc, rfl⟩
    | succ l ih =>
      obtain ⟨c', h1, h2, h3⟩ := ih
      obtain ⟨d, hd, h4, h5⟩ := exists_good hs h2
      exact ⟨c' ++ [d], h1.trans (List.prefix_append _ _), h2.append hd h4 h5, by
        rw [List.length_append, List.length_singleton, h3, Nat.add_assoc]⟩
  -- the category argument
  obtain ⟨c, K, hc, hcK⟩ : ∃ c K, Chain 0 s c ∧ ∀ c', c <+: c' → Chain 0 s c' →
      ∃ a : A, k a ≤ K ∧ ∀ j (h : j < c'.length), (mem a j).val = c'[j] := by
    by_contra! hcon
    choose! g hg1 hg2 hg3 using hcon
    have hnext (K : ℕ) (c : List P) : ∃ c', Chain 0 s c → c <+: c' ∧ Chain 0 s c' ∧
        c'.length = (g c K).length + 1 ∧ g c K <+: c' := by
      by_cases hc : Chain 0 s c
      · obtain ⟨c', h1, h2, h3⟩ := hext h0 1 (hg2 c K hc)
        exact ⟨c', fun _ ↦ ⟨(hg1 c K hc).trans h1, h2, h3, h1⟩⟩
      · exact ⟨[], fun h ↦ absurd h hc⟩
    choose nx hnx using hnext
    let c : ℕ → List P := fun i ↦ Nat.rec [] (fun K c ↦ nx K c) i
    have hcs (i : ℕ) : c (i + 1) = nx i (c i) := rfl
    have hc (i : ℕ) : Chain 0 s (c i) := by
      induction i with
      | zero => exact Chain.nil
      | succ i ih => exact (hnx i _ ih).2.1
    have hl (i : ℕ) : i ≤ (c i).length := by
      induction i with
      | zero => exact Nat.zero_le _
      | succ i ih =>
        rw [hcs, (hnx i _ (hc i)).2.2.1]
        exact Nat.succ_le_succ (ih.trans (hg1 _ i (hc i)).length_le)
    obtain ⟨a, -, -, ha⟩ := exists_union c hc (fun i ↦ (hnx i _ (hc i)).1) hl
    obtain ⟨j, hj, hne⟩ := hg3 (c (k a)) (k a) (hc _) a le_rfl
    have hpre := (hnx (k a) _ (hc (k a))).2.2.2
    refine hne ((ha (k a + 1) j (hj.trans_le hpre.length_le)).trans ?_)
    exact (hpre.getElem hj).symm
  obtain ⟨c₁, h1, h2, h3⟩ := hext h0 (K + 1) hc
  have hpos : 0 < c₁.length := by omega
  set t := c₁.length - 1 with ht
  have ht1 : t < c₁.length := by omega
  -- infinitely many continuations
  let s₁ : ℕ → List P := fun _ ↦ c₁
  have hs1 : ∀ m < 1, Chain m s₁ (s₁ m) := fun m hm ↦ by
    obtain rfl : m = 0 := by omega
    exact hz h2
  have he (i : ℕ) : ∃ e, Good e ∧ e.row 0 = c₁ ∧ (e.row 1).length = i := by
    obtain ⟨c', -, h4, h5⟩ := hext hs1 i Chain.nil
    obtain ⟨e, he, h6, h7⟩ := exists_good hs1 h4
    exact ⟨e, he, h6 0 one_pos, by rw [h7, h5]; simp⟩
  choose e he1 he2 he3 using he
  have ha (i : ℕ) : ∃ a : A, k a ≤ K ∧ ∀ j (h : j < (c₁ ++ [e i]).length),
      (mem a j).val = (c₁ ++ [e i])[j] :=
    hcK _ (h1.trans (List.prefix_append _ _))
      (h2.append (he1 i) (fun m hm ↦ absurd hm (Nat.not_lt_zero m)) (he2 i))
  choose a ha1 ha2 using ha
  refine ⟨t, ⟨c₁[t], h2.1 _ (List.getElem_mem _)⟩, a, fun i j hij ↦ ?_, fun i ↦
    ⟨(ha1 i).trans (by omega), Subtype.ext ?_⟩⟩
  · have e1 := ha2 i c₁.length (by simp)
    have e2 := ha2 j c₁.length (by simp)
    rw [hij] at e1
    have e3 := e1.symm.trans e2
    simp only [List.getElem_concat_length] at e3
    rw [← he3 i, ← he3 j, e3]
  · rw [ha2 i t (by simp; omega)]
    exact List.getElem_append_left ht1

end TopologyByExample.OpenProblems.Resolved.TreeSpace
