/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Data.Finset.SymmDiff
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Order.Interval.Finset.Nat

/-!
# A rigid system of lines on the finite sets of even size

The vertices are the pairs `(c, n)` of a binary sequence and a natural number. The points are the
finite sets of vertices of even size, a Boolean group under symmetric difference. There are two
kinds of lines. A line of the first kind consists of all points that differ from a fixed set of odd
size in exactly one vertex. A line of the second kind is a translate of the set of codes, where a
code is a set `{(c, n), (c, n + 1)}`, or a set `{(c, n), …, (c, n + 5)}` with `c n = true`.

Different lines have finite intersections. A line of the first kind meets every other line in at
most two points, and a line of the second kind meets some other line in at least four points. So a
bijection that respects lines respects the two kinds. If it fixes the empty set, it is induced by a
bijection of the vertices, because of the lines of the first kind, and this bijection is the
identity, because it preserves the codes. Hence the bijections that respect lines are the
translations.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set
open scoped symmDiff

namespace TopologyByExample.OpenProblems.Resolved.RigidLines

/-- A vertex: a binary sequence and a natural number. -/
abbrev Vertex : Type := (ℕ → Bool) × ℕ

/-- Equality of vertices is decided classically. -/
instance : DecidableEq Vertex := Classical.decEq _

/-- The `w` consecutive vertices over `c` that begin with `(c, n)`. -/
@[expose] def seg (c : ℕ → Bool) (n w : ℕ) : Finset Vertex :=
  (Finset.range w).image fun k ↦ (c, n + k)

theorem mem_seg {c : ℕ → Bool} {n w : ℕ} {v : Vertex} :
    v ∈ seg c n w ↔ v.1 = c ∧ n ≤ v.2 ∧ v.2 < n + w := by
  simp only [seg, Finset.mem_image, Finset.mem_range]
  constructor
  · rintro ⟨k, hk, rfl⟩
    exact ⟨rfl, by simp, by simpa using hk⟩
  · rintro ⟨rfl, h1, h2⟩
    exact ⟨v.2 - n, by omega, Prod.ext rfl (by simp; omega)⟩

theorem card_seg (c : ℕ → Bool) (n w : ℕ) : (seg c n w).card = w := by
  rw [seg, Finset.card_image_of_injective _ fun a b h ↦ by simpa using h, Finset.card_range]

/-- The singletons. -/
@[expose] def Sing : Set (Finset Vertex) := range fun v ↦ {v}

/-- The codes. -/
@[expose] def Code : Set (Finset Vertex) :=
  {e | ∃ c n, e = seg c n 2 ∨ (c n = true ∧ e = seg c n 6)}

/-- The points: finite sets of vertices of even size. -/
@[expose] def Pt : Type := {s : Finset Vertex // Even s.card}

/-- The points that differ from `a` by a member of `A`. -/
@[expose] def line (A : Set (Finset Vertex)) (a : Finset Vertex) : Set Pt := {x | x.val ∆ a ∈ A}

/-- The lines of both kinds. -/
@[expose] def IsLine (L : Set Pt) : Prop :=
  ∃ a : Finset Vertex, (Odd a.card ∧ L = line Sing a) ∨ (Even a.card ∧ L = line Code a)

/-! ### Parity -/

theorem even_symmDiff {s t : Finset Vertex} (hs : Even s.card) (ht : Even t.card) :
    Even (s ∆ t).card := by
  have h : (s ∆ t).card + 2 * (s ∩ t).card = s.card + t.card := by
    have h1 := Finset.card_union_add_card_inter s t
    have h2 : (s ∆ t).card + (s ∩ t).card = (s ∪ t).card := by
      rw [← Finset.card_union_of_disjoint]
      · congr 1
        ext v
        simp only [Finset.mem_union, Finset.mem_symmDiff, Finset.mem_inter]
        tauto
      · rw [Finset.disjoint_left]
        intro v
        simp only [Finset.mem_symmDiff, Finset.mem_inter]
        tauto
    omega
  have h1 : Even ((s ∆ t).card + 2 * (s ∩ t).card) := h ▸ hs.add ht
  exact (Nat.even_add.mp h1).mpr (even_two_mul _)

theorem even_symmDiff_singleton {s : Finset Vertex} (hs : Odd s.card) (v : Vertex) :
    Even (s ∆ {v}).card := by
  by_cases hv : v ∈ s
  · have h : s ∆ {v} = s.erase v := by
      ext u
      simp only [Finset.mem_symmDiff, Finset.mem_singleton, Finset.mem_erase]
      by_cases huv : u = v
      · simp [huv, hv]
      · simp [huv]
    rw [h, Finset.card_erase_of_mem hv]
    exact hs.tsub_odd odd_one
  · have h : s ∆ {v} = insert v s := by
      ext u
      simp only [Finset.mem_symmDiff, Finset.mem_singleton, Finset.mem_insert]
      by_cases huv : u = v
      · simp [huv, hv]
      · simp [huv]
    rw [h, Finset.card_insert_of_notMem hv]
    exact hs.add_one

theorem even_card_of_mem_code {e : Finset Vertex} (he : e ∈ Code) : Even e.card := by
  obtain ⟨c, n, rfl | ⟨-, rfl⟩⟩ := he <;> rw [card_seg] <;> decide

/-- Translation by an element of even size. -/
@[expose] def translate (a : Pt) : Pt ≃ Pt where
  toFun x := ⟨x.val ∆ a.val, even_symmDiff x.property a.property⟩
  invFun x := ⟨x.val ∆ a.val, even_symmDiff x.property a.property⟩
  left_inv _ := Subtype.ext (symmDiff_symmDiff_cancel_right _ _)
  right_inv _ := Subtype.ext (symmDiff_symmDiff_cancel_right _ _)

/-- The empty set. -/
@[expose] def zero : Pt := ⟨∅, by simp⟩

theorem translate_image_line (a : Pt) (A : Set (Finset Vertex)) (b : Finset Vertex) :
    translate a '' line A b = line A (b ∆ a.val) := by
  rw [Equiv.image_eq_preimage_symm]
  ext x
  change (x.val ∆ a.val) ∆ b ∈ A ↔ x.val ∆ (b ∆ a.val) ∈ A
  rw [symmDiff_assoc, symmDiff_comm a.val b]

theorem odd_symmDiff {s t : Finset Vertex} (hs : Odd s.card) (ht : Even t.card) :
    Odd (s ∆ t).card := by
  by_contra h
  rw [Nat.not_odd_iff_even] at h
  have := even_symmDiff h ht
  rw [symmDiff_symmDiff_cancel_right] at this
  exact Nat.not_even_iff_odd.mpr hs this

theorem isLine_translate (a : Pt) {L : Set Pt} (hL : IsLine L) : IsLine (translate a '' L) := by
  obtain ⟨b, ⟨hb, rfl⟩ | ⟨hb, rfl⟩⟩ := hL
  · exact ⟨b ∆ a.val, Or.inl ⟨odd_symmDiff hb a.property, translate_image_line _ _ _⟩⟩
  · exact ⟨b ∆ a.val, Or.inr ⟨even_symmDiff hb a.property, translate_image_line _ _ _⟩⟩

/-! ### Lines are large and have finite intersections -/

/-- Every line contains continuum many points. -/
theorem IsLine.exists_injective {L : Set Pt} (hL : IsLine L) :
    ∃ f : (ℕ → Bool) → Pt, Function.Injective f ∧ ∀ c, f c ∈ L := by
  obtain ⟨b, ⟨hb, rfl⟩ | ⟨hb, rfl⟩⟩ := hL
  · refine ⟨fun c ↦ ⟨b ∆ {(c, 0)}, even_symmDiff_singleton hb _⟩, fun c d h ↦ ?_, fun c ↦ ?_⟩
    · have h := symmDiff_right_injective b (congrArg Subtype.val h)
      exact congrArg Prod.fst (Finset.singleton_injective h)
    · refine ⟨(c, 0), ?_⟩
      change {(c, 0)} = (b ∆ {(c, 0)}) ∆ b
      rw [symmDiff_comm b, symmDiff_symmDiff_cancel_right]
  · have hs (c : ℕ → Bool) : Even (seg c 0 2).card := by rw [card_seg]; decide
    refine ⟨fun c ↦ ⟨b ∆ seg c 0 2, even_symmDiff hb (hs c)⟩, fun c d h ↦ ?_, fun c ↦ ?_⟩
    · have h := symmDiff_right_injective b (congrArg Subtype.val h)
      have h1 : ((c, 0) : Vertex) ∈ seg d 0 2 := by
        rw [← show seg c 0 2 = seg d 0 2 from h]
        exact mem_seg.mpr ⟨rfl, by simp⟩
      exact (mem_seg.mp h1).1
    · refine ⟨c, 0, Or.inl ?_⟩
      change (b ∆ seg c 0 2) ∆ b = _
      rw [symmDiff_comm b, symmDiff_symmDiff_cancel_right]

theorem IsLine.infinite {L : Set Pt} (hL : IsLine L) : L.Infinite := by
  obtain ⟨f, hf, h⟩ := hL.exists_injective
  exact (infinite_range_of_injective hf).mono (range_subset_iff.mpr h)

/-- Every vertex lies in finitely many members, and all members are nonempty. -/
private def Fine (A : Set (Finset Vertex)) : Prop :=
  ∅ ∉ A ∧ ∀ v : Vertex, {e ∈ A | v ∈ e}.Finite

private theorem fine_sing : Fine Sing := by
  refine ⟨?_, fun v ↦ (finite_singleton {v}).subset ?_⟩
  · rintro ⟨v, hv⟩
    simp at hv
  · rintro _ ⟨⟨u, rfl⟩, hu⟩
    rw [Finset.mem_singleton.mp hu]
    rfl

private theorem fine_code : Fine Code := by
  refine ⟨?_, fun v ↦ ?_⟩
  · rintro ⟨c, n, h | ⟨-, h⟩⟩ <;> have := congrArg Finset.card h <;> simp [card_seg] at this
  · refine (((finite_Iic v.2).image fun n ↦ seg v.1 n 2).union
      ((finite_Iic v.2).image fun n ↦ seg v.1 n 6)).subset ?_
    rintro _ ⟨⟨c, n, rfl | ⟨-, rfl⟩⟩, hv⟩
    · obtain ⟨rfl, h, -⟩ := mem_seg.mp hv
      exact Or.inl ⟨n, h, rfl⟩
    · obtain ⟨rfl, h, -⟩ := mem_seg.mp hv
      exact Or.inr ⟨n, h, rfl⟩

private theorem Fine.finite_meets {A : Set (Finset Vertex)} (hA : Fine A) (d : Finset Vertex) :
    {e ∈ A | ∃ v ∈ d, v ∈ e}.Finite := by
  refine (d.finite_toSet.biUnion fun v _ ↦ hA.2 v).subset ?_
  rintro e ⟨he, v, hv, hve⟩
  exact mem_iUnion₂.mpr ⟨v, hv, he, hve⟩

private theorem finite_pairs {A B : Set (Finset Vertex)} (hA : Fine A) (hB : Fine B)
    {d : Finset Vertex} (hd : d.Nonempty) : {e ∈ A | e ∆ d ∈ B}.Finite := by
  refine ((hA.finite_meets d).union ((hB.finite_meets d).image (· ∆ d))).subset ?_
  rintro e ⟨he, hed⟩
  by_cases h : ∃ v ∈ d, v ∈ e
  · exact Or.inl ⟨he, h⟩
  · push Not at h
    obtain ⟨v, hv⟩ := hd
    exact Or.inr ⟨e ∆ d, ⟨hed, v, hv, Finset.mem_symmDiff.mpr (Or.inr ⟨hv, h v hv⟩)⟩,
      symmDiff_symmDiff_cancel_right _ _⟩

private theorem finite_inter {A B : Set (Finset Vertex)} (hA : Fine A) (hB : Fine B)
    {a b : Finset Vertex} (h : a ≠ b) : (line A a ∩ line B b).Finite := by
  have hd : (a ∆ b).Nonempty :=
    Finset.nonempty_of_ne_empty fun h' ↦ h (symmDiff_eq_bot.mp h')
  refine ((finite_pairs hA hB hd).preimage (f := fun x : Pt ↦ x.val ∆ a) ?_).subset ?_
  · exact fun x _ y _ h ↦ Subtype.ext (symmDiff_left_injective a h)
  · rintro x ⟨hx, hx'⟩
    refine ⟨hx, ?_⟩
    rw [symmDiff_assoc, symmDiff_symmDiff_cancel_left]
    exact hx'

private theorem sing_code {e : Finset Vertex} (h : e ∈ Sing) (h' : e ∈ Code) : False := by
  obtain ⟨v, rfl⟩ := h
  have := even_card_of_mem_code h'
  simp at this

/-- Different lines meet in finite sets. -/
theorem IsLine.finite_inter {L M : Set Pt} (hL : IsLine L) (hM : IsLine M) (h : L ≠ M) :
    (L ∩ M).Finite := by
  obtain ⟨a, ⟨ha, rfl⟩ | ⟨ha, rfl⟩⟩ := hL <;> obtain ⟨b, ⟨hb, rfl⟩ | ⟨hb, rfl⟩⟩ := hM
  · exact RigidLines.finite_inter fine_sing fine_sing fun h' ↦ h (h' ▸ rfl)
  · exact RigidLines.finite_inter fine_sing fine_code fun h' ↦
      Nat.not_even_iff_odd.mpr ha (h' ▸ hb)
  · exact RigidLines.finite_inter fine_code fine_sing fun h' ↦
      Nat.not_even_iff_odd.mpr hb (h' ▸ ha)
  · exact RigidLines.finite_inter fine_code fine_code fun h' ↦ h (h' ▸ rfl)

/-- Two different points lie on finitely many common lines. -/
theorem finite_lines {x y : Pt} (h : x ≠ y) : {L | IsLine L ∧ x ∈ L ∧ y ∈ L}.Finite := by
  have hd : (x.val ∆ y.val).Nonempty :=
    Finset.nonempty_of_ne_empty fun h' ↦ h (Subtype.ext (symmDiff_eq_bot.mp h'))
  refine (((finite_pairs fine_sing fine_sing hd).image fun e ↦ line Sing (x.val ∆ e)).union
    ((finite_pairs fine_code fine_code hd).image fun e ↦ line Code (x.val ∆ e))).subset ?_
  rintro L ⟨⟨a, ⟨-, rfl⟩ | ⟨-, rfl⟩⟩, hx, hy⟩
  · refine Or.inl ⟨x.val ∆ a, ⟨hx, ?_⟩, by dsimp only; rw [symmDiff_symmDiff_cancel_left]⟩
    rw [symmDiff_comm x.val a, symmDiff_assoc, symmDiff_symmDiff_cancel_left, symmDiff_comm]
    exact hy
  · refine Or.inr ⟨x.val ∆ a, ⟨hx, ?_⟩, by dsimp only; rw [symmDiff_symmDiff_cancel_left]⟩
    rw [symmDiff_comm x.val a, symmDiff_assoc, symmDiff_symmDiff_cancel_left, symmDiff_comm]
    exact hy

/-- A line of the first kind determines its centre. -/
theorem line_sing_inj {a b : Finset Vertex} (ha : Odd a.card) (h : line Sing a = line Sing b) :
    a = b := by
  by_contra hab
  have h1 := RigidLines.finite_inter fine_sing fine_sing hab
  rw [← h, inter_self] at h1
  exact IsLine.infinite ⟨a, Or.inl ⟨ha, rfl⟩⟩ h1

/-! ### The two kinds of lines -/

theorem singleton_symmDiff {p q : Vertex} (hpq : p ≠ q) :
    ({p} ∆ {q} : Finset Vertex) = {p, q} := by
  ext v
  simp only [Finset.mem_symmDiff, Finset.mem_singleton, Finset.mem_insert]
  constructor
  · tauto
  · rintro (rfl | rfl)
    · exact Or.inl ⟨rfl, hpq⟩
    · exact Or.inr ⟨rfl, hpq.symm⟩

private theorem shift {e e' : Finset Vertex} (he : e ∈ Code) (he' : e' ∈ Code) {i j : Vertex}
    (hij : i ≠ j) (h : e ∆ e' = {i, j}) :
    ∃ c n n' w, 0 < w ∧ e = seg c n w ∧ e' = seg c n' w ∧ (n' = n + 1 ∨ n = n' + 1) := by
  obtain ⟨c, n, w, hw, rfl⟩ : ∃ c n w, (w = 2 ∨ w = 6) ∧ e = seg c n w := by
    obtain ⟨c, n, rfl | ⟨-, rfl⟩⟩ := he
    · exact ⟨c, n, 2, Or.inl rfl, rfl⟩
    · exact ⟨c, n, 6, Or.inr rfl, rfl⟩
  obtain ⟨c', n', w', hw', rfl⟩ : ∃ c n w, (w = 2 ∨ w = 6) ∧ e' = seg c n w := by
    obtain ⟨c, n, rfl | ⟨-, rfl⟩⟩ := he'
    · exact ⟨c, n, 2, Or.inl rfl, rfl⟩
    · exact ⟨c, n, 6, Or.inr rfl, rfl⟩
  have key (v : Vertex) : ((v.1 = c ∧ n ≤ v.2 ∧ v.2 < n + w) ∧
      ¬(v.1 = c' ∧ n' ≤ v.2 ∧ v.2 < n' + w') ∨ (v.1 = c' ∧ n' ≤ v.2 ∧ v.2 < n' + w') ∧
      ¬(v.1 = c ∧ n ≤ v.2 ∧ v.2 < n + w)) ↔ v = i ∨ v = j := by
    have := Finset.ext_iff.mp h v
    simpa only [Finset.mem_symmDiff, mem_seg, Finset.mem_insert, Finset.mem_singleton] using this
  by_cases hc : c = c'
  · subst hc
    obtain ⟨i1, i2⟩ := i
    obtain ⟨j1, j2⟩ := j
    have hi := (key (i1, i2)).mpr (Or.inl rfl)
    have hj := (key (j1, j2)).mpr (Or.inr rfl)
    obtain rfl : i1 = c := by rcases hi with h | h <;> exact h.1.1
    obtain rfl : j1 = i1 := by rcases hj with h | h <;> exact h.1.1
    let Δ (m : ℕ) : Prop := (n ≤ m ∧ m < n + w) ∧ ¬(n' ≤ m ∧ m < n' + w') ∨
        (n' ≤ m ∧ m < n' + w') ∧ ¬(n ≤ m ∧ m < n + w)
    have key' (m : ℕ) (hm : Δ m) : m = i2 ∨ m = j2 := by
      have := (key (j1, m)).mp (by simpa [Δ] using hm)
      simpa using this
    have three (x y z : ℕ) (hx : Δ x) (hy : Δ y) (hz : Δ z) (hxy : x < y) (hyz : y < z) :
        False := by
      have h1 := key' x hx
      have h2 := key' y hy
      have h3 := key' z hz
      omega
    have hi : Δ i2 := by simpa [Δ] using hi
    clear key key' hj h
    have h9 : w = w' ∧ (n' = n + 1 ∨ n = n' + 1) := by
      by_contra hcon
      rcases hw with rfl | rfl <;> rcases hw' with rfl | rfl
      · rcases lt_trichotomy n n' with h | rfl | h
        · exact three n (n + 1) (n' + 1) (by omega) (by omega) (by omega) (by omega) (by omega)
        · exact hi.elim (fun h ↦ h.2 h.1) fun h ↦ h.2 h.1
        · exact three n' (n' + 1) (n + 1) (by omega) (by omega) (by omega) (by omega) (by omega)
      · rcases lt_trichotomy n (n' + 2) with h | rfl | h
        · exact three (n' + 3) (n' + 4) (n' + 5) (by omega) (by omega) (by omega) (by omega)
            (by omega)
        · exact three n' (n' + 1) (n' + 4) (by omega) (by omega) (by omega) (by omega) (by omega)
        · exact three n' (n' + 1) (n' + 2) (by omega) (by omega) (by omega) (by omega) (by omega)
      · rcases lt_trichotomy n' (n + 2) with h | rfl | h
        · exact three (n + 3) (n + 4) (n + 5) (by omega) (by omega) (by omega) (by omega)
            (by omega)
        · exact three n (n + 1) (n + 4) (by omega) (by omega) (by omega) (by omega) (by omega)
        · exact three n (n + 1) (n + 2) (by omega) (by omega) (by omega) (by omega) (by omega)
      · rcases lt_trichotomy n n' with h | rfl | h
        · exact three n (n + 1) (n' + 5) (by omega) (by omega) (by omega) (by omega) (by omega)
        · exact hi.elim (fun h ↦ h.2 h.1) fun h ↦ h.2 h.1
        · exact three n' (n' + 1) (n + 5) (by omega) (by omega) (by omega) (by omega) (by omega)
    obtain ⟨rfl, h9⟩ := h9
    exact ⟨j1, n, n', w, by omega, rfl, rfl, h9⟩
  · exfalso
    have h1 := (key (c, n)).mp (Or.inl ⟨⟨rfl, le_rfl, by omega⟩, fun h ↦ hc h.1⟩)
    have h2 := (key (c, n + 1)).mp (Or.inl ⟨⟨rfl, by simp, by simp; omega⟩, fun h ↦ hc h.1⟩)
    have h3 := (key (c', n')).mp (Or.inr ⟨⟨rfl, le_rfl, by omega⟩, fun h ↦ hc h.1.symm⟩)
    have h4 : ((c, n) : Vertex) ≠ (c, n + 1) := by simp
    have h5 : ((c, n) : Vertex) ≠ (c', n') := fun h ↦ hc (congrArg Prod.fst h)
    have h6 : ((c, n + 1) : Vertex) ≠ (c', n') := fun h ↦ hc (congrArg Prod.fst h)
    rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> rcases h3 with h3 | h3 <;>
      simp_all

private theorem seg_inj {c c' : ℕ → Bool} {n n' w w' : ℕ} (hw : 0 < w)
    (h : seg c n w = seg c' n' w') : c = c' ∧ n = n' := by
  have hw' : w = w' := by rw [← card_seg c n w, h, card_seg]
  subst hw'
  have h1 := mem_seg.mp (h ▸ mem_seg.mpr ⟨rfl, le_rfl, by simpa⟩ : ((c, n) : Vertex) ∈ seg c' n' w)
  have h2 := mem_seg.mp
    (h.symm ▸ mem_seg.mpr ⟨rfl, le_rfl, by simpa⟩ : ((c', n') : Vertex) ∈ seg c n w)
  exact ⟨h1.1, le_antisymm h2.2.1 h1.2.1⟩

/-- A line of the first kind has no three common points with another line. -/
theorem sing_meets {a : Finset Vertex} {M : Set Pt} (hM : IsLine M)
    (h : line Sing a ≠ M) {x y z : Pt} (hx : x ∈ line Sing a ∩ M) (hy : y ∈ line Sing a ∩ M)
    (hz : z ∈ line Sing a ∩ M) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z) : False := by
  obtain ⟨⟨i, hi⟩, hx⟩ := hx
  obtain ⟨⟨j, hj⟩, hy⟩ := hy
  obtain ⟨⟨k, hk⟩, hz⟩ := hz
  dsimp only at hi hj hk
  have hx' : x.val = {i} ∆ a := by rw [hi, symmDiff_symmDiff_cancel_right]
  have hy' : y.val = {j} ∆ a := by rw [hj, symmDiff_symmDiff_cancel_right]
  have hz' : z.val = {k} ∆ a := by rw [hk, symmDiff_symmDiff_cancel_right]
  have hij : i ≠ j := fun h ↦ hxy (Subtype.ext (by rw [hx', hy', h]))
  have hik : i ≠ k := fun h ↦ hxz (Subtype.ext (by rw [hx', hz', h]))
  have hjk : j ≠ k := fun h ↦ hyz (Subtype.ext (by rw [hy', hz', h]))
  have pair {p q : Vertex} (b : Finset Vertex) (hpq : p ≠ q) :
      (({p} ∆ a) ∆ b) ∆ (({q} ∆ a) ∆ b) = {p, q} := by
    rw [← singleton_symmDiff hpq, symmDiff_assoc {p} a b, symmDiff_assoc {q} a b,
      symmDiff_symmDiff_symmDiff_comm, symmDiff_self, symmDiff_bot]
  obtain ⟨b, ⟨hb, rfl⟩ | ⟨hb, rfl⟩⟩ := hM
  · have hab : a ≠ b := fun h' ↦ h (h' ▸ rfl)
    have mem {x : Pt} {p : Vertex} (hx' : x.val = {p} ∆ a) (hx : x ∈ line Sing b) :
        p ∈ a ∆ b ∧ (a ∆ b).card = 2 := by
      obtain ⟨q, hq⟩ := hx
      dsimp only at hq
      have h1 : a ∆ b = {p} ∆ {q} := by
        rw [hq, hx', symmDiff_assoc, symmDiff_symmDiff_cancel_left]
      have hpq : p ≠ q := by
        rintro rfl
        rw [symmDiff_self] at h1
        exact hab (symmDiff_eq_bot.mp h1)
      rw [h1, singleton_symmDiff hpq]
      exact ⟨by simp, Finset.card_pair hpq⟩
    have h1 := mem hx' hx
    have h2 := (mem hy' hy).1
    have h3 := (mem hz' hz).1
    have h4 : ({i, j, k} : Finset Vertex) ⊆ a ∆ b := by
      intro v hv
      simp only [Finset.mem_insert, Finset.mem_singleton] at hv
      rcases hv with rfl | rfl | rfl
      exacts [h1.1, h2, h3]
    have h5 := Finset.card_le_card h4
    rw [h1.2, Finset.card_eq_three.mpr ⟨i, j, k, hij, hik, hjk, rfl⟩] at h5
    omega
  · have hx : ({i} ∆ a) ∆ b ∈ Code := hx' ▸ hx
    have hy : ({j} ∆ a) ∆ b ∈ Code := hy' ▸ hy
    have hz : ({k} ∆ a) ∆ b ∈ Code := hz' ▸ hz
    obtain ⟨c1, n1, m1, w1, h0, h1, h1', h1''⟩ := shift hx hy hij (pair b hij)
    obtain ⟨c2, n2, m2, w2, -, h2, h2', h2''⟩ := shift hx hz hik (pair b hik)
    obtain ⟨c3, n3, m3, w3, h00, h3, h3', h3''⟩ := shift hy hz hjk (pair b hjk)
    obtain ⟨-, rfl⟩ := seg_inj h0 (h1.symm.trans h2)
    obtain ⟨-, rfl⟩ := seg_inj h0 (h1'.symm.trans h3)
    obtain ⟨-, rfl⟩ := seg_inj h00 (h3'.symm.trans h2')
    omega

/-- A line of the second kind has three common points with another line. -/
theorem code_meets {b : Finset Vertex} (hb : Even b.card) :
    ∃ M : Set Pt, IsLine M ∧ line Code b ≠ M ∧ ∃ x ∈ line Code b ∩ M, ∃ y ∈ line Code b ∩ M,
      ∃ z ∈ line Code b ∩ M, x ≠ y ∧ x ≠ z ∧ y ≠ z := by
  let c : ℕ → Bool := fun _ ↦ true
  have hd : Even (seg c 2 4).card := by rw [card_seg]; decide
  have h1 : seg c 6 2 ∆ seg c 2 4 = seg c 2 6 := by
    ext v
    simp only [Finset.mem_symmDiff, mem_seg]
    constructor
    · rintro (⟨⟨h, h'⟩, -⟩ | ⟨⟨h, h'⟩, -⟩) <;> exact ⟨h, by omega⟩
    · rintro ⟨h, h'⟩
      simp only [h, true_and]
      omega
  have h2 : seg c 0 2 ∆ seg c 2 4 = seg c 0 6 := by
    ext v
    simp only [Finset.mem_symmDiff, mem_seg]
    constructor
    · rintro (⟨⟨h, h'⟩, -⟩ | ⟨⟨h, h'⟩, -⟩) <;> exact ⟨h, by omega⟩
    · rintro ⟨h, h'⟩
      simp only [h, true_and]
      omega
  have h3 : seg c 2 6 ∆ seg c 2 4 = seg c 6 2 := by rw [← h1, symmDiff_symmDiff_cancel_right]
  have c1 : seg c 6 2 ∈ Code := ⟨c, 6, Or.inl rfl⟩
  have c2 : seg c 2 6 ∈ Code := ⟨c, 2, Or.inr ⟨rfl, rfl⟩⟩
  have c3 : seg c 0 2 ∈ Code := ⟨c, 0, Or.inl rfl⟩
  have c4 : seg c 0 6 ∈ Code := ⟨c, 0, Or.inr ⟨rfl, rfl⟩⟩
  let p (e : Finset Vertex) (he : e ∈ Code) : Pt :=
    ⟨e ∆ b, even_symmDiff (even_card_of_mem_code he) hb⟩
  have hp (e : Finset Vertex) (he : e ∈ Code) (he' : e ∆ seg c 2 4 ∈ Code) :
      p e he ∈ line Code b ∩ line Code (seg c 2 4 ∆ b) := by
    constructor
    · change (e ∆ b) ∆ b ∈ Code
      rwa [symmDiff_symmDiff_cancel_right]
    · change (e ∆ b) ∆ (seg c 2 4 ∆ b) ∈ Code
      rwa [symmDiff_symmDiff_symmDiff_comm, symmDiff_self, symmDiff_bot]
  have hne {e e' : Finset Vertex} (he : e ∈ Code) (he' : e' ∈ Code) (h : e ≠ e') :
      p e he ≠ p e' he' := fun h' ↦ h (symmDiff_left_injective b (congrArg Subtype.val h'))
  refine ⟨_, ⟨seg c 2 4 ∆ b, Or.inr ⟨even_symmDiff hd hb, rfl⟩⟩, fun h ↦ ?_,
    p _ c1, hp _ c1 (h1 ▸ c2), p _ c2, hp _ c2 (h3 ▸ c1), p _ c3, hp _ c3 (h2 ▸ c4),
    hne c1 c2 fun h ↦ ?_, hne c1 c3 fun h ↦ ?_, hne c2 c3 fun h ↦ ?_⟩
  · refine (finite_inter fine_code fine_code (a := b) (b := seg c 2 4 ∆ b) fun h' ↦ ?_).not_infinite
      ?_
    · have h4 := symmDiff_eq_right.mp h'.symm
      have := congrArg Finset.card h4
      rw [card_seg] at this
      simp at this
    · rw [← h, inter_self]
      exact IsLine.infinite ⟨b, Or.inr ⟨hb, rfl⟩⟩
  · have := congrArg Finset.card h
    simp [card_seg] at this
  · have := (seg_inj (by omega) h).2
    omega
  · have := congrArg Finset.card h
    simp [card_seg] at this

end TopologyByExample.OpenProblems.Resolved.RigidLines
