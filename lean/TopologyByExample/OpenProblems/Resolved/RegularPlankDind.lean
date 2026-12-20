/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# A regular plank with a dimension gap

The two closed edges are an uncountable discrete space and a sequence of real lines.
The isolated points between them form a copy of the product of the edges. Neighbourhoods
on the discrete edge include all but finitely many lines in the corresponding column.
Neighbourhoods on each line include a real interval in all but finitely many columns.
Every open set containing the discrete edge accumulates on a whole line.

For the disjoint refinement dimension, refine independently on the lines, leaving
countably many endpoints, then include all isolated points. The remainder splits as
the discrete edge and countable subspaces of the lines. One further step suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Resolved.RegularPlankDind

open Set Topology Filter TopologyByExample.OpenProblems.QagtPartQ3

private inductive Pt where
  | arm : ℝ → Pt
  | line : ℕ → ℝ → Pt
  | dot : ℕ → ℝ → ℝ → Pt

open Pt

private def row (n : ℕ) (A D : Set ℝ) : Set Pt := {p | match p with
  | arm _ => False
  | line m t => m = n ∧ t ∈ A
  | dot m t d => m = n ∧ t ∈ A ∧ d ∉ D}

private def col (d : ℝ) (N : ℕ) : Set Pt := {p | match p with
  | arm e => e = d
  | line _ _ => False
  | dot n _ e => e = d ∧ N ≤ n}

private instance topology : TopologicalSpace Pt where
  IsOpen U := (∀ d, arm d ∈ U → ∃ N, col d N ⊆ U) ∧
    ∀ n t, line n t ∈ U → ∃ A D : Set ℝ, IsOpen A ∧ t ∈ A ∧ D.Finite ∧ row n A D ⊆ U
  isOpen_univ := ⟨fun _ _ => ⟨0, subset_univ _⟩, fun _ _ _ =>
    ⟨univ, ∅, isOpen_univ, trivial, finite_empty, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    constructor
    · intro d h
      obtain ⟨N, hn⟩ := hu.1 d h.1
      obtain ⟨M, hm⟩ := hv.1 d h.2
      refine ⟨max N M, subset_inter (Subset.trans ?_ hn) (Subset.trans ?_ hm)⟩ <;>
        rintro (_ | _ | _) <;> simp [col, max_le_iff] <;> grind
    · intro n t h
      obtain ⟨A, D, ha, hta, hd, hx⟩ := hu.2 n t h.1
      obtain ⟨B, E, hb, htb, he, hy⟩ := hv.2 n t h.2
      refine ⟨A ∩ B, D ∪ E, ha.inter hb, ⟨hta, htb⟩, hd.union he,
        subset_inter (Subset.trans ?_ hx) (Subset.trans ?_ hy)⟩ <;>
        rintro (_ | _ | _) <;> simp [row] <;> grind
  isOpen_sUnion S hS := by
    constructor
    · rintro d ⟨U, hu, h⟩
      obtain ⟨N, hn⟩ := (hS U hu).1 d h
      exact ⟨N, hn.trans (subset_sUnion_of_mem hu)⟩
    · rintro n t ⟨U, hu, h⟩
      obtain ⟨A, D, ha, ht, hd, hx⟩ := (hS U hu).2 n t h
      exact ⟨A, D, ha, ht, hd, hx.trans (subset_sUnion_of_mem hu)⟩

private theorem rowOpen (n) {A D : Set ℝ} (ha : IsOpen A) (hd : D.Finite) :
    IsOpen (row n A D) := by
  refine ⟨fun _ h => False.elim h, ?_⟩
  rintro m t ⟨rfl, ht⟩
  exact ⟨A, D, ha, ht, hd, Subset.rfl⟩

private theorem rowClosed (n) {A : Set ℝ} (ha : IsClosed A) (D : Set ℝ) :
    IsClosed (row n A D) := by
  constructor
  constructor
  · intro d _
    refine ⟨n+1, ?_⟩
    rintro (_ | _ | _) <;> simp [col, row]; grind
  · intro m t h
    by_cases hm : m = n
    · subst m
      refine ⟨Aᶜ, ∅, ha.isOpen_compl, fun ht => h ⟨rfl, ht⟩, finite_empty, ?_⟩
      rintro (_ | _ | _) <;> simp [row] <;> grind
    · refine ⟨univ, ∅, isOpen_univ, trivial, finite_empty, ?_⟩
      rintro (_ | _ | _) <;> simp [row] <;> grind

private theorem colOpen (d N) : IsOpen (col d N) :=
  ⟨fun _ h => ⟨N, by change _ = d at h; subst_vars; exact Subset.rfl⟩, fun _ _ h => False.elim h⟩

private theorem colClosed (d N) : IsClosed (col d N) := by
  constructor
  constructor
  · intro e h
    change e ≠ d at h
    refine ⟨0, ?_⟩
    rintro (_ | _ | _) <;> simp [col] <;> grind
  · intro n t _
    refine ⟨univ, {d}, isOpen_univ, trivial, finite_singleton d, ?_⟩
    rintro (_ | _ | _) <;> simp [row, col]; grind

private theorem onlyDots {U : Set Pt} (h : ∀ x ∈ U, ∃ n t d, x = dot n t d) : IsOpen U := by
  constructor
  · intro d hd
    obtain ⟨_, _, _, he⟩ := h _ hd
    contradiction
  · intro n t ht
    obtain ⟨_, _, _, he⟩ := h _ ht
    contradiction

private instance : T1Space Pt := by
  constructor
  intro x
  constructor
  constructor
  · intro d h
    cases x with
    | dot n t e =>
      refine ⟨n+1, ?_⟩
      rintro (_ | _ | _) <;> simp [col]; grind
    | _ =>
      refine ⟨0, ?_⟩
      rintro (_ | _ | _) <;> grind [col]
  · intro n t h
    cases x with
    | dot m u d =>
      refine ⟨univ, {d}, isOpen_univ, trivial, finite_singleton d, ?_⟩
      rintro (_ | _ | _) <;> simp [row]; grind
    | arm d =>
      refine ⟨univ, ∅, isOpen_univ, trivial, finite_empty, ?_⟩
      rintro (_ | _ | _) <;> simp [row]
    | line m u =>
      by_cases hnm : n = m
      · subst m
        refine ⟨{u}ᶜ, ∅, isOpen_compl_singleton, fun he => h (congrArg (line n) he),
          finite_empty, ?_⟩
        rintro (_ | _ | _) <;> simp [row]; grind
      · refine ⟨univ, ∅, isOpen_univ, trivial, finite_empty, ?_⟩
        rintro (_ | _ | _) <;> simp [row]; grind

private instance : RegularSpace Pt := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x U hu
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  cases x with
  | arm d =>
    obtain ⟨N, hn⟩ := ho.1 d hx
    exact ⟨_, (colOpen d N).mem_nhds rfl, colClosed d N, hn.trans hv⟩
  | dot n t d =>
    exact ⟨_, (onlyDots (U := {dot n t d}) (by rintro _ rfl; exact ⟨_, _, _, rfl⟩)).mem_nhds
      rfl, isClosed_singleton, singleton_subset_iff.mpr (hv hx)⟩
  | line n t =>
    obtain ⟨A, D, ha, ht, hd, hs⟩ := ho.2 n t hx
    obtain ⟨C, hc, hcl, hca⟩ := exists_mem_nhds_isClosed_subset (ha.mem_nhds ht)
    refine ⟨row n C D, ?_, rowClosed n hcl D, Subset.trans ?_ (hs.trans hv)⟩
    · refine mem_of_superset ((rowOpen n isOpen_interior hd).mem_nhds
        (show line n t ∈ row n (interior C) D from ⟨rfl, mem_interior_iff_mem_nhds.mpr hc⟩)) ?_
      rintro (_ | _ | _) <;> simp [row] <;> grind [interior_subset]
    · rintro (_ | _ | _) <;> simp [row] <;> grind

private theorem lineContinuous (n : ℕ) : Continuous (line n) := by
  apply continuous_def.mpr
  intro U hu
  apply isOpen_iff_mem_nhds.mpr
  intro t ht
  obtain ⟨A, D, ha, hx, _, hs⟩ := hu.2 n t ht
  exact mem_of_superset (ha.mem_nhds hx) fun _ h => hs ⟨rfl, h⟩

private theorem notLarge : ¬ LargeInductiveDimLe 1 Pt := by
  intro h
  let F := range arm
  let B := {p | ∃ n t, p = line n t}
  have hf : IsClosed F := by
    constructor
    refine ⟨fun d h => (h (mem_range_self d)).elim, ?_⟩
    intro n t _
    refine ⟨univ, ∅, isOpen_univ, trivial, finite_empty, ?_⟩
    rintro (_ | _ | _) <;> simp [row, F]
  have hb : IsOpen Bᶜ := by
    constructor
    · intro d _
      refine ⟨0, ?_⟩
      rintro (_ | _ | _) <;> simp [col, B]
    · exact fun n t h => (h ⟨n, t, rfl⟩).elim
  obtain ⟨V, hv, hfv, hvb, hd⟩ := h F Bᶜ hf hb (by rintro _ ⟨d, rfl⟩; simp [B])
  choose N hn using fun d => hv.1 d (hfv (mem_range_self d))
  obtain ⟨n, hi⟩ : ∃ n, {d | N d = n}.Infinite := by
    by_contra! hh
    have hs : (univ : Set ℝ) ⊆ ⋃ n, {d | N d = n} := fun d _ =>
      mem_iUnion.mpr ⟨N d, rfl⟩
    exact not_countable_univ ((countable_iUnion fun n => (hh n).countable).mono hs)
  have ht (t : ℝ) : line n t ∈ frontier V := by
    rw [frontier, hv.interior_eq]
    refine ⟨mem_closure_iff.mpr ?_, fun h => hvb h ⟨n, t, rfl⟩⟩
    intro W hw hx
    obtain ⟨A, D, _, ha, hD, hs⟩ := hw.2 n t hx
    obtain ⟨d, he, hnd⟩ := hi.exists_notMem_finite hD
    exact ⟨dot n t d, hs ⟨rfl, ha, hnd⟩, hn d ⟨rfl, le_of_eq he⟩⟩
  let f : ℝ → frontier V := fun t => ⟨line n t, ht t⟩
  have hc : Continuous f := (lineContinuous n).subtype_mk ht
  have hne : f 0 ≠ f 1 := fun e => zero_ne_one (line.inj (congrArg Subtype.val e)).2
  obtain ⟨A, _, ha, hs, he⟩ := hd {f 0} {f 1}ᶜ isClosed_singleton isOpen_compl_singleton
    (singleton_subset_iff.mpr hne)
  have hcl := (isClopen_iff_frontier_eq_empty.mpr he).preimage hc
  have hu := hcl.eq_univ (show (f ⁻¹' A).Nonempty from ⟨0, ha rfl⟩)
  exact hs (show (1 : ℝ) ∈ f ⁻¹' A by rw [hu]; trivial) rfl

private theorem realPieces {r : ℕ} (U : Fin r → Set ℝ) (ho : ∀ i, IsOpen (U i))
    (C : Set ℝ) (hc : C.Countable) :
    ∃ V : Fin r → Set ℝ, (∀ i, IsOpen (V i) ∧ V i ⊆ U i) ∧
      Pairwise (fun i j => Disjoint (V i) (V j)) ∧
      ((⋃ i, U i) \ ⋃ i, V i).Countable ∧ C ∩ (⋃ i, U i) ⊆ ⋃ i, V i := by
  classical
  let P := Σ i, ↥(U i)
  have hx (p : P) : ∃ a b : ℝ, a ∉ C ∧ b ∉ C ∧ p.2.val ∈ Ioo a b ∧ Ioo a b ⊆ U p.1 := by
    obtain ⟨l, u, ⟨hl, hu⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp
      ((ho p.1).mem_nhds p.2.property)
    obtain ⟨a, ha, ⟨hla, hat⟩⟩ := (hc.dense_compl ℝ).exists_mem_open isOpen_Ioo
      (nonempty_Ioo.mpr hl)
    obtain ⟨b, hb, ⟨htb, hbu⟩⟩ := (hc.dense_compl ℝ).exists_mem_open isOpen_Ioo
      (nonempty_Ioo.mpr hu)
    exact ⟨a, b, ha, hb, ⟨hat, htb⟩, (Ioo_subset_Ioo hla.le hbu.le).trans hs⟩
  choose a b ha hb hx hs using hx
  let A (p : P) := Ioo (a p) (b p)
  obtain ⟨T, ht, he⟩ := TopologicalSpace.isOpen_iUnion_countable A (fun _ => isOpen_Ioo)
  have cover : (⋃ i, U i) ⊆ ⋃ p ∈ T, A p := by
    rw [he]
    intro x h
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact mem_iUnion.mpr ⟨⟨i, x, hi⟩, hx ⟨i, x, hi⟩⟩
  rcases T.eq_empty_or_nonempty with h | h
  · subst T
    have cover : ∀ i, U i = ∅ := by simpa using cover
    exact ⟨fun _ => ∅, by simp [cover, Pairwise]⟩
  obtain ⟨f, rfl⟩ := ht.exists_eq_range h
  let W (k : ℕ) := A (f k) \ closure (⋃ j < k, A (f j))
  let V (i : Fin r) := ⋃ k, ⋃ (_ : (f k).1 = i), W k
  have sub (i : Fin r) : V i ⊆ U i := by
    intro t ht
    obtain ⟨k, hk⟩ := mem_iUnion.mp ht
    obtain ⟨rfl, hh⟩ := mem_iUnion.mp hk
    exact hs _ hh.1
  have sep (k j : ℕ) (h : k < j) : Disjoint (W k) (W j) := by
    exact disjoint_left.mpr fun _ hk hj => hj.2 (subset_closure
      (mem_iUnion₂.mpr ⟨k, h, hk.1⟩))
  have exceptions : ((⋃ i, U i) \ ⋃ i, V i) ⊆ range (a ∘ f) ∪ range (b ∘ f) := by
    intro t ht
    have hh : ∃ k, t ∈ A (f k) := by
      obtain ⟨p, ⟨k, rfl⟩, hp⟩ := mem_iUnion₂.mp (cover ht.1)
      exact ⟨k, hp⟩
    let k := Nat.find hh
    have hcl : t ∈ closure (⋃ j < k, A (f j)) := by
      by_contra h
      exact ht.2 (mem_iUnion.mpr ⟨(f k).1, mem_iUnion₂.mpr ⟨k, rfl, Nat.find_spec hh, h⟩⟩)
    rw [closure_iUnion₂_lt_nat (fun j => A (f j))] at hcl
    obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp hcl
    have hy := closure_minimal Ioo_subset_Icc_self isClosed_Icc hx
    have hn : t ∉ Ioo (a (f j)) (b (f j)) := Nat.find_min hh hj
    rcases hy.1.eq_or_lt with he | he
    · exact Or.inl ⟨j, he⟩
    · exact Or.inr ⟨j, (hy.2.eq_or_lt.resolve_right (fun h => hn ⟨he, h⟩)).symm⟩
  refine ⟨V, fun i => ⟨isOpen_iUnion fun _ => isOpen_iUnion fun _ =>
    isOpen_Ioo.sdiff isClosed_closure, sub i⟩, ?_,
    ((countable_range _).union (countable_range _)).mono exceptions, ?_⟩
  · intro i j h
    apply disjoint_left.mpr
    intro t hi hj
    obtain ⟨k, hki, hk⟩ := mem_iUnion₂.mp hi
    obtain ⟨l, hlj, hl⟩ := mem_iUnion₂.mp hj
    rcases lt_trichotomy k l with hkl | rfl | hlk
    · exact disjoint_left.mp (sep k l hkl) hk hl
    · exact h (hki.symm.trans hlj)
    · exact disjoint_left.mp (sep l k hlk) hl hk
  · intro t ht
    by_contra h
    rcases exceptions ⟨ht.2, h⟩ with ⟨k, rfl⟩ | ⟨k, rfl⟩
    · exact ha (f k) ht.1
    · exact hb (f k) ht.1

private def slab (A : ℕ → Set ℝ) : Set Pt := {p | match p with
  | arm _ => False
  | line n t => t ∈ A n
  | dot n t _ => t ∈ A n}

private theorem slabOpen {A : ℕ → Set ℝ} (ha : ∀ n, IsOpen (A n)) : IsOpen (slab A) := by
  refine ⟨fun _ h => False.elim h, ?_⟩
  intro n t h
  refine ⟨A n, ∅, ha n, h, finite_empty, ?_⟩
  rintro (_ | _ | _) <;> simp [slab, row] <;> grind

private def rank : ℕ → Set Pt → Prop
  | 0, S => S = ∅
  | 1, S => (∀ n, (line n ⁻¹' S).Countable) ∧ ∀ n t d, dot n t d ∉ S
  | 2, S => S = univ
  | _ + 3, _ => False

private theorem dind : DindLe 1 Pt := by
  classical
  refine ⟨rank, rfl, fun _ h => h, ?_⟩
  intro k S hS r U ho hc
  let A (n : ℕ) (i : Fin r) := line n ⁻¹' U i
  have ha (n i) : IsOpen (A n i) := (ho i).preimage (lineContinuous n)
  have cov (n t) (ht : line n t ∈ S) : t ∈ ⋃ i, A n i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc ht)
    exact mem_iUnion.mpr ⟨i, hi⟩
  match k with
  | 0 =>
    change (∀ n, (line n ⁻¹' S).Countable) ∧ ∀ n t d, dot n t d ∉ S at hS
    choose W hw hp _ hcov using fun n => realPieces (A n) (ha n) _ (hS.1 n)
    let P (i : Fin r) := slab fun n => W n i
    let T (i : Fin r) := {p : Pt | match p with
      | line _ _ => False
      | dot _ _ _ => True
      | arm d => arm d ∈ U i ∧ ∀ j < i, arm d ∉ U j}
    have hto (i) : IsOpen (T i) := by
      refine ⟨?_, fun _ _ h => False.elim h⟩
      intro d hd
      refine ⟨0, ?_⟩
      rintro (_ | _ | _) <;> simp [col, T] at hd ⊢
      grind
    refine ⟨r, fun i => P i ∪ T i, ?_, ?_, ?_⟩
    · intro i
      refine ⟨(slabOpen fun n => (hw n i).1).union (hto i), i, ?_⟩
      rintro (d | ⟨n, t⟩ | ⟨n, t, d⟩) ⟨hs, h⟩
      · exact (h.resolve_left (fun hh => hh)).1
      · exact (hw n i).2 (h.resolve_right (fun hh => hh))
      · exact (hS.2 n t d hs).elim
    · intro i j hij
      apply disjoint_left.mpr
      rintro (d | ⟨n, t⟩ | ⟨n, t, d⟩) ⟨hs, hi⟩ ⟨_, hj⟩
      · simp only [P, T, slab, mem_union, mem_ofPred_eq, false_or] at hi hj
        rcases lt_or_gt_of_ne hij with h | h
        · exact hj.2 i h hi.1
        · exact hi.2 j h hj.1
      · exact disjoint_left.mp (hp n hij)
          (show t ∈ W n i from hi.resolve_right fun h => h)
          (show t ∈ W n j from hj.resolve_right fun h => h)
      · exact hS.2 n t d hs
    · apply sdiff_eq_empty.mpr
      rintro (d | ⟨n, t⟩ | ⟨n, t, d⟩) hs
      · have he := mem_iUnion.mp (hc hs)
        obtain ⟨i, hi, hm⟩ := wellFounded_lt.has_min {i | arm d ∈ U i} he
        exact mem_iUnion.mpr ⟨i, Or.inr ⟨hi, fun j h hj => hm j hj h⟩⟩
      · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov n ⟨hs, cov n t hs⟩)
        exact mem_iUnion.mpr ⟨i, Or.inl hi⟩
      · exact (hS.2 n t d hs).elim
  | 1 =>
    have : S = univ := hS
    subst S
    choose W hw hp hsmall _ using fun n => realPieces (A n) (ha n) ∅ countable_empty
    let P (i : Fin r) := slab (fun n => W n i) ∩ U i
    have hsep : Pairwise (fun i j => Disjoint (P i) (P j)) := by
      intro i j hij
      apply disjoint_left.mpr
      rintro (_ | ⟨n, t⟩ | ⟨n, t, d⟩) ⟨hi, _⟩ ⟨hj, _⟩
      · exact hi
      · exact disjoint_left.mp (hp n hij) (show t ∈ W n i from hi) hj
      · exact disjoint_left.mp (hp n hij) (show t ∈ W n i from hi) hj
    choose g hg using fun x : Pt => mem_iUnion.mp (hc (mem_univ x))
    let T (i : Fin r) := {x | (∃ n t d, x = dot n t d) ∧ x ∉ ⋃ j, P j ∧ g x = i}
    refine ⟨r, fun i => P i ∪ T i, ?_, ?_, ?_⟩
    · intro i
      refine ⟨((slabOpen fun n => (hw n i).1).inter (ho i)).union
        (onlyDots (U := T i) (fun _ h => h.1)), i, ?_⟩
      rintro x ⟨_, h | h⟩
      · exact h.2
      · exact h.2.2 ▸ hg x
    · intro i j hij
      apply disjoint_left.mpr
      rintro x ⟨_, hi | hi⟩ ⟨_, hj | hj⟩
      · exact disjoint_left.mp (hsep hij) hi hj
      · exact hj.2.1 (mem_iUnion.mpr ⟨i, hi⟩)
      · exact hi.2.1 (mem_iUnion.mpr ⟨j, hj⟩)
      · exact hij (hi.2.2.symm.trans hj.2.2)
    · constructor
      · intro n
        apply (hsmall n).mono
        intro t ht
        refine ⟨cov n t trivial, ?_⟩
        intro h
        obtain ⟨i, hi⟩ := mem_iUnion.mp h
        exact ht.2 (mem_iUnion.mpr ⟨i, Or.inl ⟨hi, (hw n i).2 hi⟩⟩)
      · intro n t d h
        apply h.2
        by_cases he : dot n t d ∈ ⋃ i, P i
        · obtain ⟨i, hi⟩ := mem_iUnion.mp he
          exact mem_iUnion.mpr ⟨i, Or.inl hi⟩
        · exact mem_iUnion.mpr ⟨g (dot n t d), Or.inr ⟨⟨n, t, d, rfl⟩, he, rfl⟩⟩
  | _ + 2 => exact hS.elim

/-- TBE-OP-1669 holds for the regular plank with real lines on one edge. -/
public theorem proved : ChatyrkoRegularT1SpaceDindLtLargeInd :=
  ⟨Pt, topology, 1, inferInstance, inferInstance, dind, notLarge⟩

end TopologyByExample.OpenProblems.Resolved.RegularPlankDind
