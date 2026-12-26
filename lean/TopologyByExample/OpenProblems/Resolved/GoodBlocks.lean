/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Resolved.GoodGraphs

/-!
# Large sets for a sequence of finite graphs

We place on the natural numbers disjoint finite graphs, one for every pair `(m, i)`, such that the
degrees in the graphs with index `(m, i)` are bounded by a number which depends only on `m`, and
all vertices of this graph form an `(m, i)`-good set. A set is large if for every `r` there is `m`
such that for every `c` it meets infinitely many of the graphs `(m, i)` in an `(r, c)`-good set.
Decreasing sequences of large sets have a large pseudointersection which is thin for a given
increasing sequence of equivalence relations with bounded classes.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.GoodBlocks

open GoodGraphs

/-- Disjoint finite graphs on the natural numbers with bounded degrees and good vertex sets. -/
structure Blocks where
  /-- The bound for the degrees. -/
  deg : ℕ → ℕ
  /-- The index of the graph which contains a point. -/
  idx : ℕ → ℕ × ℕ
  /-- The vertices of a graph. -/
  vert : ℕ × ℕ → Finset ℕ
  /-- The adjacency relation. -/
  Adj : ℕ → ℕ → Prop
  mem_vert : ∀ p x, x ∈ vert p ↔ idx x = p
  symm : ∀ x y, Adj x y → Adj y x
  irrefl : ∀ x, ¬ Adj x x
  idx_eq : ∀ x y, Adj x y → idx x = idx y
  ncard_le : ∀ x, {y | Adj x y}.ncard ≤ deg (idx x).1
  good : ∀ m i, Good Adj i m (vert (m, i))

/-- There is such a system of graphs. -/
theorem nonempty_blocks : Nonempty Blocks := by
  classical
  choose d hd using fun m ↦ exists_graph m 1 le_rfl
  choose N A hN hs hi hdeg hgood using hd
  let S : Type := Σ p : ℕ × ℕ, Fin (N p.1 p.2)
  have hinf : Infinite S := Infinite.of_injective
    (fun p : ℕ × ℕ ↦ (⟨p, ⟨0, hN p.1 p.2⟩⟩ : S)) fun p q h ↦ congrArg Sigma.fst h
  obtain ⟨e⟩ : Nonempty (S ≃ ℕ) := nonempty_equiv_of_countable
  let φ (p : ℕ × ℕ) (a : Fin (N p.1 p.2)) : ℕ := e ⟨p, a⟩
  have hφ (p) : Function.Injective (φ p) := e.injective.comp sigma_mk_injective
  have hφp {p q a b} (h : φ p a = φ q b) : p = q := congrArg Sigma.fst (e.injective h)
  let idx (x : ℕ) : ℕ × ℕ := (e.symm x).1
  have hidx (p a) : idx (φ p a) = p := congrArg Sigma.fst (e.symm_apply_apply _)
  let B (x y : ℕ) : Prop := ∃ p a b, A p.1 p.2 a b ∧ φ p a = x ∧ φ p b = y
  refine ⟨⟨d, idx, fun p ↦ Finset.univ.image (φ p), B, fun p x ↦ ?_, ?_, ?_, ?_, fun x ↦ ?_,
    fun m i ↦ ?_⟩⟩
  · refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨a, -, rfl⟩ := Finset.mem_image.1 h
      exact hidx p a
    · subst h
      exact Finset.mem_image.2 ⟨(e.symm x).2, Finset.mem_univ _, e.apply_symm_apply x⟩
  · rintro x y ⟨p, a, b, h, ha, hb⟩
    exact ⟨p, b, a, hs _ _ a b h, hb, ha⟩
  · rintro x ⟨p, a, b, h, ha, hb⟩
    have h1 : a = b := hφ p (ha.trans hb.symm)
    exact hi _ _ b (h1 ▸ h)
  · rintro x y ⟨p, a, b, h, rfl, rfl⟩
    rw [hidx, hidx]
  · obtain ⟨⟨p, a⟩, rfl⟩ := e.surjective x
    have h1 : {y | B (e ⟨p, a⟩) y} ⊆ φ p '' {b | A p.1 p.2 a b} := by
      rintro y ⟨q, a', b, h, ha, rfl⟩
      obtain rfl : q = p := hφp ha
      obtain rfl : a' = a := hφ q ha
      exact ⟨b, h, rfl⟩
    have h2 : idx (e ⟨p, a⟩) = p := hidx p a
    rw [h2]
    exact (ncard_le_ncard h1 (toFinite _)).trans ((ncard_image_le (toFinite _)).trans
      (hdeg p.1 p.2 a))
  · exact (hgood m i Finset.univ (by simp)).image (hφ (m, i)) fun a b h ↦
      ⟨(m, i), a, b, h, rfl, rfl⟩

variable (G : Blocks)

open Classical in
/-- The part of a set in one of the graphs. -/
noncomputable def Blocks.trace (p : ℕ × ℕ) (X : Set ℕ) : Finset ℕ := {x ∈ G.vert p | x ∈ X}

variable {G} {X Y : Set ℕ} {r m : ℕ}

theorem Blocks.mem_trace {p : ℕ × ℕ} {x : ℕ} : x ∈ G.trace p X ↔ x ∈ G.vert p ∧ x ∈ X := by
  classical exact Finset.mem_filter

theorem Blocks.trace_mono {p : ℕ × ℕ} (h : X ⊆ Y) : G.trace p X ⊆ G.trace p Y := fun _ hx ↦
  Blocks.mem_trace.2 ⟨(Blocks.mem_trace.1 hx).1, h (Blocks.mem_trace.1 hx).2⟩

variable (G) in
/-- The set `X` meets infinitely many graphs with first index `m` in an `(r, c)`-good set, for
every `c`. -/
def Blocks.GoodAt (r m : ℕ) (X : Set ℕ) : Prop :=
  ∀ c, {i | Good G.Adj c r (G.trace (m, i) X)}.Infinite

variable (G) in
/-- Large sets. -/
def Blocks.Large (X : Set ℕ) : Prop := ∀ r, ∃ m, G.GoodAt r m X

theorem Blocks.GoodAt.mono {s : ℕ} (h : G.GoodAt s m X) (hr : r ≤ s) (hX : X ⊆ Y) :
    G.GoodAt r m Y := fun c ↦ (h (max c 1)).mono fun _ hi ↦
  (((hi : Good _ _ _ _).of_le (le_max_right _ _) hr).anti (le_max_left _ _)).mono (trace_mono hX)

theorem Blocks.Large.mono (h : G.Large X) (hX : X ⊆ Y) : G.Large Y := fun r ↦
  (h r).imp fun _ h ↦ h.mono le_rfl hX

theorem Blocks.large_univ : G.Large univ := fun r ↦ ⟨r, fun c ↦
  (Set.Ici_infinite c).mono fun i hi ↦ ((G.good r i).anti hi).mono fun _ hx ↦
    mem_trace.2 ⟨hx, mem_univ _⟩⟩

theorem Blocks.GoodAt.or_of_union (h : G.GoodAt (r + 1) m (X ∪ Y)) :
    G.GoodAt r m X ∨ G.GoodAt r m Y := by
  classical
  unfold Blocks.GoodAt
  by_contra hcon
  push Not at hcon
  obtain ⟨⟨a, ha⟩, b, hb⟩ := hcon
  refine h (max (max a b) 1) ((ha.union hb).subset fun i hi ↦ ?_)
  have h1 : G.trace (m, i) (X ∪ Y) = G.trace (m, i) X ∪ G.trace (m, i) Y := by
    ext x
    simp only [mem_trace, Finset.mem_union, mem_union]
    tauto
  have h2 : Good G.Adj (max (max a b) 1) (r + 1) (G.trace (m, i) X ∪ G.trace (m, i) Y) :=
    h1 ▸ hi
  exact (h2.of_union (le_max_right _ _)).imp
    (fun h ↦ h.anti ((le_max_left _ _).trans (le_max_left _ _)))
    fun h ↦ h.anti ((le_max_right _ _).trans (le_max_left _ _))

theorem Blocks.Large.or_of_union (h : G.Large (X ∪ Y)) : G.Large X ∨ G.Large Y := by
  unfold Blocks.Large
  by_contra hcon
  push Not at hcon
  obtain ⟨⟨a, ha⟩, b, hb⟩ := hcon
  obtain ⟨m, hm⟩ := h (max a b + 1)
  exact hm.or_of_union.elim (fun h ↦ ha m (h.mono (le_max_left _ _) Subset.rfl))
    fun h ↦ hb m (h.mono (le_max_right _ _) Subset.rfl)

variable (G) in
/-- Two points are `n`-related if they are equal or adjacent in a graph with first index at most
`n`. -/
@[expose] def Blocks.rel (n : ℕ) : Set (ℕ × ℕ) :=
  {p | p.1 = p.2 ∨ G.Adj p.1 p.2 ∧ (G.idx p.1).1 ≤ n}

theorem Blocks.rel_mono : Monotone G.rel := fun _ _ h _ hp ↦
  hp.imp id fun hp ↦ ⟨hp.1, hp.2.trans h⟩

theorem Blocks.finitary_rel (n : ℕ) : QagtPartQ3.IsFinitaryEntourage (G.rel n) := by
  classical
  let D := (Finset.range (n + 1)).sup G.deg
  have h1 (x : ℕ) : {y | (x, y) ∈ G.rel n}.Finite ∧ {y | (x, y) ∈ G.rel n}.ncard ≤ D + 1 := by
    have h3 : {y | G.Adj x y}.Finite := (G.vert (G.idx x)).finite_toSet.subset fun y hy ↦
      (G.mem_vert _ y).2 (G.idx_eq x y hy).symm
    by_cases hx : (G.idx x).1 ≤ n
    · have h2 : {y | (x, y) ∈ G.rel n} ⊆ insert x {y | G.Adj x y} := fun y hy ↦
        hy.imp (fun h ↦ Eq.symm h) fun h ↦ h.1
      refine ⟨(h3.insert x).subset h2, (ncard_le_ncard h2 (h3.insert x)).trans
        ((ncard_insert_le _ _).trans (Nat.succ_le_succ ((G.ncard_le x).trans ?_)))⟩
      exact Finset.le_sup (f := G.deg) (Finset.mem_range.2 (by omega))
    · have h2 : {y | (x, y) ∈ G.rel n} ⊆ {x} := fun y hy ↦
        hy.elim (fun h ↦ Eq.symm h) fun h ↦ absurd h.2 hx
      exact ⟨(finite_singleton x).subset h2, (ncard_le_ncard h2).trans (by simp)⟩
  have h4 (x y) (h : (x, y) ∈ G.rel n) : (y, x) ∈ G.rel n := by
    rcases h with h | h
    · exact Or.inl (Eq.symm h)
    · have h5 := G.idx_eq x y h.1
      exact Or.inr ⟨G.symm x y h.1, h5 ▸ h.2⟩
  refine ⟨D + 1, fun x ↦ ?_⟩
  have h2 : {y | (y, x) ∈ G.rel n} = {y | (x, y) ∈ G.rel n} := ext fun y ↦ ⟨h4 y x, h4 x y⟩
  rw [h2]
  exact ⟨(h1 x).1, (h1 x).2, (h1 x).1, (h1 x).2⟩

/-- Large sets are not thin for the graphs. -/
theorem Blocks.Large.exists_not_discrete (h : G.Large X) :
    ∃ n, ¬ QagtPartQ3.IsEDiscreteNat (G.rel n) X := by
  obtain ⟨m, hm⟩ := h 0
  refine ⟨m, fun hfin ↦ hm 0 ((hfin.image fun x ↦ (G.idx x).2).subset ?_)⟩
  rintro i ⟨x, hx, y, hy, hxy⟩
  obtain ⟨hxv, hxX⟩ := mem_trace.1 hx
  have h1 : G.idx x = (m, i) := (G.mem_vert _ x).1 hxv
  exact ⟨x, ⟨hxX, y, (mem_trace.1 hy).2, fun h ↦ G.irrefl x (by rwa [h] at hxy),
    Or.inr ⟨hxy, by rw [h1]⟩⟩, congrArg Prod.snd h1⟩

theorem Blocks.not_large_of_finite (h : X.Finite) : ¬ G.Large X := fun hX ↦ by
  obtain ⟨n, hn⟩ := hX.exists_not_discrete
  exact hn (h.subset (sep_subset _ _))

theorem Blocks.Large.nonempty (h : G.Large X) : X.Nonempty :=
  ne_empty_iff_nonempty.1 fun h1 ↦ not_large_of_finite (h1 ▸ finite_empty) h

/-- The classes of a cellular entourage are the fibres of a function. -/
private theorem exists_label {F : Set (ℕ × ℕ)} (hF : QagtPartQ3.IsFinitaryEntourage F)
    (hF' : QagtPartQ3.IsCellularEntourage F) : ∃ (f : ℕ → ℕ) (c : ℕ),
      (∀ x y, (x, y) ∈ F → f x = f y) ∧ ∀ v, {x | f x = v}.Finite ∧ {x | f x = v}.ncard ≤ c := by
  obtain ⟨c, hc⟩ := hF
  obtain ⟨hrefl, hsymm, htrans⟩ := hF'
  let f (x : ℕ) : ℕ := sInf {y | (x, y) ∈ F}
  have hf (x) : (x, f x) ∈ F := Nat.sInf_mem (s := {y | (x, y) ∈ F}) ⟨x, hrefl x⟩
  refine ⟨f, c, fun x y h ↦ congrArg sInf (ext fun z ↦ ⟨fun hz ↦ htrans y x z (hsymm x y h) hz,
    fun hz ↦ htrans x y z h hz⟩), fun v ↦ ?_⟩
  have h1 : {x | f x = v} ⊆ {x | (x, v) ∈ F} := fun x hx ↦ by
    have h2 := hf x
    rwa [show f x = v from hx] at h2
  exact ⟨(hc v).2.2.1.subset h1, (ncard_le_ncard h1 (hc v).2.2.1).trans (hc v).2.2.2⟩

/-- One step of the construction of a thin set. -/
private theorem exists_piece {F : Set (ℕ × ℕ)} (hF : QagtPartQ3.IsFinitaryEntourage F)
    (hF' : QagtPartQ3.IsCellularEntourage F) (h : G.GoodAt (r + 1) m X) (s b : ℕ)
    (U : Finset ℕ) : ∃ T : Finset ℕ, (↑T ⊆ X) ∧ (∃ i, s ≤ i ∧ T ⊆ G.vert (m, i)) ∧
      (∀ x ∈ T, ∀ y ∈ T, (x, y) ∈ F → x = y) ∧ (∀ u ∈ U, ∀ x ∈ T, (u, x) ∉ F) ∧
        Good G.Adj b r T := by
  obtain ⟨f, c, hfF, hf⟩ := exists_label hF hF'
  have hfin : (⋃ u ∈ U, {x | (u, x) ∈ F}).Finite :=
    U.finite_toSet.biUnion fun u _ ↦ (hF.choose_spec u).1
  obtain ⟨i, hi, hi'⟩ := ((h (max b c)).sdiff
    ((hfin.image fun x ↦ (G.idx x).2).union (finite_Iio s))).nonempty
  obtain ⟨T, hT, -, h1, h2⟩ := (hi : Good _ _ _ _) univ f fun v ↦ by
    refine le_trans ?_ ((hf v).2.trans (le_max_right b c))
    rw [← ncard_coe_finset]
    exact ncard_le_ncard (fun x hx ↦ (Finset.mem_filter.1 (Finset.mem_coe.1 hx)).2) (hf v).1
  refine ⟨T, fun x hx ↦ (G.mem_trace.1 (hT hx)).2, ⟨i, not_lt.1 fun h ↦ hi' (Or.inr h), fun x hx ↦
    (G.mem_trace.1 (hT hx)).1⟩, fun x hx y hy hxy ↦ h1 hx hy (hfF x y hxy), fun u hu x hx hux ↦ ?_,
    h2.anti (le_max_left b c)⟩
  refine hi' (Or.inl ⟨x, mem_biUnion hu hux, ?_⟩)
  exact congrArg Prod.snd ((G.mem_vert _ x).1 (G.mem_trace.1 (hT hx)).1)

/-- A decreasing sequence of large sets has a thin set which meets all of them in large sets. -/
theorem exists_thin {F : ℕ → Set (ℕ × ℕ)}
    (hF : ∀ n, QagtPartQ3.IsFinitaryEntourage (F n) ∧ QagtPartQ3.IsCellularEntourage (F n))
    (hFm : Monotone F) {A : ℕ → Set ℕ} (hA : Antitone A) (hL : ∀ k, G.Large (A k)) :
    ∃ B, (∀ n, QagtPartQ3.IsEDiscreteNat (F n) B) ∧ ∀ k, G.Large (B ∩ A k) := by
  classical
  choose m hm using fun j ↦ hL j (j + 1)
  choose T hTA hTi hTF hTU hTg using fun (s : ℕ) (U : Finset ℕ) ↦
    exists_piece (hF s).1 (hF s).2 (hm s.unpair.1) s s.unpair.2 U
  let U : ℕ → Finset ℕ := fun s ↦ Nat.rec ∅ (fun s U ↦ U ∪ T s U) s
  have hU (s) : U (s + 1) = U s ∪ T s (U s) := rfl
  have hUm : Monotone U := monotone_nat_of_le_succ fun s ↦ hU s ▸ Finset.subset_union_left
  let S (s : ℕ) : Finset ℕ := T s (U s)
  have hSU {s t} (h : s < t) : S s ⊆ U t := (Finset.subset_union_right (s₁ := U s)).trans
    (hUm (Nat.succ_le_of_lt h))
  refine ⟨⋃ s, (S s : Set ℕ), fun n ↦ (U n).finite_toSet.subset ?_, fun k r ↦ ?_⟩
  · rintro x ⟨hx, y, hy, hyx, hxy⟩
    obtain ⟨s, hs⟩ := mem_iUnion.1 hx
    obtain ⟨t, ht⟩ := mem_iUnion.1 hy
    by_contra hxU
    have hns : n ≤ s := not_lt.1 fun h ↦ hxU (hSU h hs)
    rcases lt_trichotomy s t with h | rfl | h
    · exact hTU t (U t) x (hSU h hs) y ht (hFm (hns.trans h.le) hxy)
    · exact hyx (hTF s (U s) x hs y ht (hFm hns hxy)).symm
    · exact hTU s (U s) y (hSU h ht) x hs ((hF s).2.2.1 x y (hFm hns hxy))
  · let j := max r k
    refine ⟨m j, fun c ↦ infinite_of_not_bddAbove ?_⟩
    rintro ⟨K', hK'⟩
    let K := K' + 1
    let b := max (max c K) 1
    let s := Nat.pair j b
    have hs1 : s.unpair.1 = j := by simp [s]
    have hs2 : s.unpair.2 = b := by simp [s]
    obtain ⟨i, hi, hiv⟩ := hTi s (U s)
    have h1 := hTg s (U s)
    have h2 := hTA s (U s)
    rw [hs1] at hiv h1 h2
    rw [hs2] at h1
    have h3 : K ≤ i :=
      ((le_max_right c K).trans (le_max_left _ 1)).trans ((Nat.right_le_pair j b).trans hi)
    refine absurd (hK' (a := i) ?_) (not_le.2 h3)
    · refine ((h1.of_le (le_max_right _ _) (le_max_left r k)).anti
        ((le_max_left c K).trans (le_max_left _ 1))).mono fun x hx ↦ ?_
      exact Blocks.mem_trace.2 ⟨hiv hx, mem_iUnion.2 ⟨s, hx⟩, hA (le_max_right r k) (h2 hx)⟩

end TopologyByExample.OpenProblems.Resolved.GoodBlocks
