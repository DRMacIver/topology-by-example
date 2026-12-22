/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSubsetOrder.CodedProperties
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Spaces.Pseudocircle
import TopologyByExample.Theorems.FiniteCovers

/-!
# Infinitely many independent loops in the coded space

For each top point there is a retraction onto a four-point circle which sends only that point
to one of the two open points. A path meets only finitely many members of a suitable infinite
family of top points. A path missing the distinguished open point is null-homotopic in the
circle. If finitely many loops generated the fundamental group, a sufficiently late retraction
would therefore induce the trivial map while fixing a nontrivial loop.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open CategoryTheory Function Set Topology TopologicalSpace Filter
open scoped symmDiff

namespace TopologyByExample.FiniteSubsetOrder.Coded

variable {I : Type} [LinearOrder I] [Coding I]

open Pseudocircle

private theorem circle_specializes {x y : Pseudocircle} (h : x ≤ y) : y ⤳ x :=
  specializes_iff_forall_open.mpr fun _ ho hx ↦ Pseudocircle.isOpen_iff.mp ho h hx

/-- A path avoiding one of the open points of the four-point circle is null-homotopic. -/
private theorem null_of_avoid {x : Pseudocircle} (p : Path x x) (h : ∀ t, p t ≠ b₀) :
    p.Homotopic (Path.refl x) := by
  let Y := {y : Pseudocircle // y ≠ b₀}
  let c : Y := ⟨b₁, by decide⟩
  have hle (y : Y) : y.val ≤ b₁ := by
    obtain ⟨y, hy⟩ := y
    revert hy
    cases y <;> decide
  have hY : ContractibleSpace Y := by
    rw [contractible_iff_id_nullhomotopic]
    refine ⟨c, ⟨⟨⟨fun q ↦ if q.1 = 0 then q.2 else c, ?_⟩,
      fun y ↦ by simp, fun y ↦ by simp⟩⟩⟩
    refine ⟨fun U hU ↦ ?_⟩
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hU
    rcases W.eq_empty_or_nonempty with rfl | hne
    · simp
    by_cases hc : (b₁ : Pseudocircle) ∈ W
    · have : (fun q : unitInterval × Y ↦ if q.1 = 0 then q.2 else c) ⁻¹' (Subtype.val ⁻¹' W) =
          {q | q.1 ≠ 0} ∪ {q | q.2.val ∈ W} := by
        ext q
        by_cases hq : q.1 = 0 <;> simp [hq, c, hc]
      rw [this]
      exact (isOpen_ne.preimage continuous_fst).union
        (hW.preimage (continuous_subtypeVal.comp continuous_snd))
    · have : (fun q : unitInterval × Y ↦ if q.1 = 0 then q.2 else c) ⁻¹' (Subtype.val ⁻¹' W) =
          ∅ := by
        ext q
        have hq2 : q.2.val ∉ W := fun h ↦ hc (Pseudocircle.isOpen_iff.mp hW (hle q.2) h)
        by_cases hq : q.1 = 0 <;> simp [hq, c, hc, hq2]
      rw [this]
      exact isOpen_empty
  let q : Path (⟨x, by simpa using h 0⟩ : Y) ⟨x, by simpa using h 0⟩ :=
    { toFun := fun t ↦ ⟨p t, h t⟩
      continuous_toFun := p.continuous.subtype_mk _
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
  have hq : q.Homotopic (Path.refl _) := SimplyConnectedSpace.paths_homotopic _ _
  exact hq.map ⟨Subtype.val, continuous_subtypeVal⟩

/-- The retraction determined by a top point and a pair of indices below it. -/
noncomputable def retract (y c : Subsets I) : Coded I → Pseudocircle
  | isolated _ => b₁
  | ordered q => by
    classical
    exact if q = ⟨y, 3⟩ then b₀ else if q = ⟨y ∆ c, 0⟩ then a₀ else if q ≤ ⟨y, 3⟩ then a₁ else b₁

omit [Coding I] in
private theorem retract_mono {y c : Subsets I} (hc : IsPair c) {p q : Point I} (h : p ≤ q) :
    retract y c (ordered p) ≤ retract y c (ordered q) := by
  classical
  rcases h.eq_or_lt with rfl | hlt
  · exact le_rfl
  have hp3 : p ≠ ⟨y, 3⟩ := by
    rintro rfl
    exact absurd (Point.level_lt hlt) (not_lt_of_ge (Fin.le_last _))
  have hq0 : q ≠ ⟨y ∆ c, 0⟩ := by
    rintro rfl
    exact absurd (Point.level_lt hlt) (Fin.not_lt_zero _)
  by_cases hq3 : q = ⟨y, 3⟩
  · have hpq : p ≤ ⟨y, 3⟩ := hq3 ▸ h
    have hc3 : (⟨y ∆ c, 0⟩ : Point I) ≠ ⟨y, 3⟩ := fun h ↦
      absurd (congrArg Point.level h) (show (0 : Fin 4) ≠ 3 by decide)
    by_cases hp0 : p = ⟨y ∆ c, 0⟩
    · simp only [retract, hp0, hq3, hc3, ite_true, ite_false]
      decide
    · simp only [retract, hp3, hp0, hq3, hpq, ite_true, ite_false]
      decide
  by_cases hq : q ≤ ⟨y, 3⟩
  · have hpq : p ≤ ⟨y, 3⟩ := h.trans hq
    have hp0 : p ≠ ⟨y ∆ c, 0⟩ := by
      rintro rfl
      have hqlt := hq.lt_of_ne hq3
      obtain ⟨i, j, -, rfl⟩ := hc
      have h1 := Point.link_of_le h
      have h2 := Point.link_of_le hq
      have hl1 := Point.level_lt hlt
      have hl2 := Point.level_lt hqlt
      have hsum : ((y ∆ {Sum.inl i, Sum.inr j}) ∆ q.set) ∆ (q.set ∆ y) =
          ({Sum.inl i, Sum.inr j} : Subsets I) := by
        rw [symmDiff_assoc, symmDiff_left_cancel', symmDiff_comm y, symmDiff_assoc,
          symmDiff_self, symmDiff_bot]
      have hi : (Sum.inl i : I ⊕ I) ∈ ({Sum.inl i, Sum.inr j} : Subsets I) := by simp
      have hj : (Sum.inr j : I ⊕ I) ∈ ({Sum.inl i, Sum.inr j} : Subsets I) := by simp
      generalize (y ∆ {Sum.inl i, Sum.inr j}) ∆ q.set = s at h1 hsum
      generalize q.set ∆ y = t at h2 hsum
      have h0 : s = ∅ ∨ t = ∅ := by
        by_contra! hne
        simp only [Link, hne.1.ne_empty, hne.2.ne_empty, false_or] at h1 h2
        simp only at hl1 hl2
        omega
      have hpair (d : Subsets I) (hd : d = {Sum.inl i, Sum.inr j}) (a b : Fin 4)
          (hl : Link a b d) : a = 0 ∧ b = 3 := by
        subst hd
        rcases hl with h | ⟨-, -, k, h⟩ | ⟨-, -, k, h⟩ | ⟨h, h', -⟩
        · simp at h
        · rw [h] at hj; simp at hj
        · rw [h] at hi; simp at hi
        · exact ⟨h, h'⟩
      rcases h0 with rfl | rfl
      · have := hpair t (by simpa [← Finset.bot_eq_empty] using hsum) _ _ h2
        simp only at hl1 this
        omega
      · have := hpair s (by simpa [← Finset.bot_eq_empty] using hsum) _ _ h1
        simp only at hl2 this
        omega
    simp only [retract, hp3, hp0, hq3, hq0, hpq, hq, ite_true, ite_false]
    exact le_rfl
  · simp only [retract, hp3, hq3, hq0, hq, ite_false]
    split_ifs <;> decide

omit [Coding I] in
private theorem retract_zero {y c : Subsets I} (x : Subsets I) :
    retract y c (ordered ⟨x, 0⟩) ≠ b₀ := by
  classical
  have : (⟨x, 0⟩ : Point I) ≠ ⟨y, 3⟩ := fun h ↦
    absurd (congrArg Point.level h) (show (0 : Fin 4) ≠ 3 by decide)
  simp only [retract, this, ite_false]
  split_ifs <;> decide

/-- These maps are continuous. -/
theorem continuous_retract {y c : Subsets I} (hc : IsPair c) : Continuous (retract y c) := by
  classical
  refine ⟨fun U hU ↦ ?_⟩
  have hup := Pseudocircle.isOpen_iff.mp hU
  refine ⟨fun p q h hp ↦ hup (retract_mono hc h) hp, fun x hx ↦ ?_, fun g hg ↦ ?_⟩
  · have hx3 (x : Subsets I) : (⟨x, 0⟩ : Point I) ≠ ⟨y, 3⟩ := fun h ↦
      absurd (congrArg Point.level h) (show (0 : Fin 4) ≠ 3 by decide)
    have hval (x : Subsets I) : retract y c (ordered ⟨x, 0⟩) =
        if x = y ∆ c then a₀ else if (⟨x, 0⟩ : Point I) ≤ ⟨y, 3⟩ then a₁ else b₁ := by
      simp [retract, hx3 x, Point.ext_iff]
    refine ⟨{n | Sum.inr n ∈ x ∆ y} ∪ {n | Sum.inr n ∈ c}, small_of_finite
      ((finite_right _).union (finite_right _)), fun z hz hn ↦ hup ?_ hx⟩
    have hsub : x ∆ y ⊆ z ∆ y := symmDiff_subset_of_agree hz fun n h ↦ hn n (Or.inl h)
    rw [hval, hval]
    obtain ⟨i, j, hij, rfl⟩ := hc
    have hmem (w : Subsets I) : Sum.inl i ∈ w ∆ y → Sum.inr j ∈ w ∆ y →
        (⟨w, 0⟩ : Point I) ≤ ⟨y, 3⟩ → w = y ∆ {Sum.inl i, Sum.inr j} := by
      intro h1 h2 h3
      rw [← (zero_le_iff.mp h3).eq_pair h1 h2, symmDiff_comm w, symmDiff_left_cancel']
    have hagi : Sum.inl i ∈ z ∆ y ↔ Sum.inl i ∈ x ∆ y := by
      simp only [Finset.mem_symmDiff, hz i]
    have hagj : Sum.inr j ∈ z ∆ y ↔ Sum.inr j ∈ x ∆ y := by
      simp only [Finset.mem_symmDiff, hn j (Or.inr (by simp))]
    have hcc : (y ∆ {Sum.inl i, Sum.inr j}) ∆ y = ({Sum.inl i, Sum.inr j} : Subsets I) := by
      rw [symmDiff_comm, symmDiff_left_cancel']
    have hple : (⟨y ∆ {Sum.inl i, Sum.inr j}, 0⟩ : Point I) ≤ ⟨y, 3⟩ :=
      zero_le_iff.mpr (Or.inr (Or.inr (Or.inr ⟨rfl, rfl, i, j, hij, hcc⟩)))
    by_cases h1 : x = y ∆ {Sum.inl i, Sum.inr j}
    · have hxi : Sum.inl i ∈ x ∆ y := by rw [h1, hcc]; simp
      have hxj : Sum.inr j ∈ x ∆ y := by rw [h1, hcc]; simp
      by_cases h2 : (⟨z, 0⟩ : Point I) ≤ ⟨y, 3⟩
      · have := hmem z (hagi.mpr hxi) (hagj.mpr hxj) h2
        rw [ite_eq_left h1, ite_eq_left this]
      · have hz1 : z ≠ y ∆ {Sum.inl i, Sum.inr j} := by rintro rfl; exact h2 hple
        rw [ite_eq_left h1, ite_eq_right hz1, ite_eq_right h2]
        decide
    · by_cases h2 : (⟨x, 0⟩ : Point I) ≤ ⟨y, 3⟩
      · have h3 : z ≠ y ∆ {Sum.inl i, Sum.inr j} := fun h ↦ h1 (hmem x
          (hagi.mp (by rw [h, hcc]; simp)) (hagj.mp (by rw [h, hcc]; simp)) h2)
        rw [ite_eq_right h1, ite_eq_left h2, ite_eq_right h3]
        split_ifs <;> decide
      · have h3 : ¬(⟨z, 0⟩ : Point I) ≤ ⟨y, 3⟩ := fun h ↦
          h2 (zero_le_iff.mpr ((zero_le_iff.mp h).mono hsub))
        have hz1 : z ≠ y ∆ {Sum.inl i, Sum.inr j} := by rintro rfl; exact h3 hple
        rw [ite_eq_right h1, ite_eq_right h2, ite_eq_right hz1, ite_eq_right h3]
  · have hb : b₁ ∈ U := by
      refine hup (?_ : retract y c (ordered ⟨g, 2⟩) ≤ b₁) hg
      have h1 : (⟨g, 2⟩ : Point I) ≠ ⟨y, 3⟩ := fun h ↦
        absurd (congrArg Point.level h) (show (2 : Fin 4) ≠ 3 by decide)
      have h2 : (⟨g, 2⟩ : Point I) ≠ ⟨y ∆ c, 0⟩ := fun h ↦
        absurd (congrArg Point.level h) (show (2 : Fin 4) ≠ 0 by decide)
      simp only [retract, h1, h2, ite_false]
      split_ifs <;> decide
    exact finite_empty.subset fun s hs ↦ hs.2 hb

/-- A four-point circle below two top points. -/
def circle (y : Subsets I) (i j : I) : Pseudocircle → Coded I
  | a₀ => ordered ⟨y ∆ {Sum.inl i, Sum.inr j}, 0⟩
  | a₁ => ordered ⟨y, 0⟩
  | b₀ => ordered ⟨y, 3⟩
  | b₁ => ordered ⟨y ∆ {Sum.inl i}, 3⟩

/-- The four-point circle is embedded continuously. -/
theorem continuous_circle (y : Subsets I) {i j : I} (hij : i ≤ j) :
    Continuous (circle y i j) := by
  have hmono {a b : Pseudocircle} (h : a ≤ b) : circle y i j b ⤳ circle y i j a := by
    have hd : (y ∆ {Sum.inl i, Sum.inr j}) ∆ (y ∆ {Sum.inl i}) = ({Sum.inr j} : Subsets I) := by
      rw [symmDiff_translate]
      ext x
      by_cases h1 : x = Sum.inl i <;> by_cases h2 : x = Sum.inr j <;>
        simp_all [Finset.mem_symmDiff]
    have h00 : (⟨y ∆ {Sum.inl i, Sum.inr j}, 0⟩ : Point I) ≤ ⟨y, 3⟩ :=
      zero_le_iff.mpr (Or.inr (Or.inr (Or.inr ⟨rfl, rfl, i, j, hij, by
        rw [symmDiff_comm, symmDiff_left_cancel']⟩)))
    have h01 : (⟨y ∆ {Sum.inl i, Sum.inr j}, 0⟩ : Point I) ≤ ⟨y ∆ {Sum.inl i}, 3⟩ :=
      zero_le_iff.mpr (Or.inr (Or.inr (Or.inl ⟨show (0 : Fin 4) ≤ 1 by decide, rfl, j, hd⟩)))
    have h11 : (⟨y, 0⟩ : Point I) ≤ ⟨y ∆ {Sum.inl i}, 3⟩ :=
      zero_le_iff.mpr (Or.inr (Or.inl ⟨rfl, show (2 : Fin 4) ≤ 3 by decide, i,
        symmDiff_left_cancel' _ _⟩))
    have h10 : (⟨y, 0⟩ : Point I) ≤ ⟨y, 3⟩ := Point.same_le y (by decide)
    rcases Pseudocircle.le_def.mp h with rfl | hlow
    · exact specializes_rfl
    cases a <;> cases b <;> simp only [IsLow, not_true, not_false_eq_true, and_self,
      and_false, false_and] at hlow
    · exact specializes_iff.mpr h00
    · exact specializes_iff.mpr h01
    · exact specializes_iff.mpr h10
    · exact specializes_iff.mpr h11
  exact ⟨fun U hU ↦ Pseudocircle.isOpen_iff.mpr fun a b h ha ↦ (hmono h).mem_open hU ha⟩

omit [Coding I] in
/-- The map to the circle is a retraction. -/
theorem retract_circle (y : Subsets I) (i j : I) (a : Pseudocircle) :
    retract y {Sum.inl i, Sum.inr j} (circle y i j a) = a := by
  classical
  have h03 (x z : Subsets I) : (⟨x, 0⟩ : Point I) ≠ ⟨z, 3⟩ := fun h ↦
    absurd (congrArg Point.level h) (show (0 : Fin 4) ≠ 3 by decide)
  cases a
  · simp only [circle, retract, h03, ite_true, ite_false]
  · have h1 : (⟨y, 0⟩ : Point I) ≠ ⟨y ∆ {Sum.inl i, Sum.inr j}, 0⟩ := by
      intro h
      have := congrArg (fun p ↦ y ∆ p.set) h
      simp only [symmDiff_left_cancel', symmDiff_self] at this
      exact (Finset.insert_nonempty _ _).ne_empty this.symm
    simp only [circle, retract, h03, h1, Point.same_le y (show (0 : Fin 4) ≤ 3 by decide),
      ite_true, ite_false]
  · simp only [circle, retract, ite_true]
  · have h1 : (⟨y ∆ {Sum.inl i}, 3⟩ : Point I) ≠ ⟨y, 3⟩ := by
      intro h
      have := congrArg (fun p ↦ y ∆ p.set) h
      simp only [symmDiff_left_cancel', symmDiff_self] at this
      exact (Finset.singleton_nonempty _).ne_empty this
    have h2 : ¬(⟨y ∆ {Sum.inl i}, 3⟩ : Point I) ≤ ⟨y, 3⟩ := fun h ↦
      h1 (Point.le_of_level_eq h rfl)
    have h3 := (h03 (y ∆ {Sum.inl i, Sum.inr j}) (y ∆ {Sum.inl i})).symm
    simp only [circle, retract, h1, h2, h3, ite_false]

/-- Any two points of the ordered part are joined by a path. -/
theorem joined (p q : Point I) : Joined (ordered p : Coded I) (ordered q) := by
  have := eq_of_comparable (fun p ↦ Quotient.mk (pathSetoid (Coded I)) (ordered p))
    (fun p q h ↦ Quotient.sound 
      ((specializes_iff.mpr h).joinedIn (mem_univ _) (mem_univ _)).joined.symm) p q
  exact Quotient.exact this

private theorem homotopic_cast {X : Type} [TopologicalSpace X] {a b : X} (h : a = b)
    {p : Path b b} (hp : p.Homotopic (Path.refl b)) :
    (p.cast h h).Homotopic (Path.refl a) := by
  subst h
  exact hp

/-- If a retraction kills all loops at one point, it also kills those at the endpoint of a path. -/
private theorem null_of_conjugates {X K : Type} [TopologicalSpace X] [TopologicalSpace K]
    (i : C(K, X)) (r : C(X, K)) (hi : LeftInverse r i) {x : X} {k : K} (γ : Path x (i k))
    (h : ∀ p : Path x x, (p.map r.continuous).Homotopic (Path.refl _)) (q : Path k k) :
    q.Homotopic (Path.refl k) := by
  let u := Path.Homotopic.Quotient.mk (γ.map r.continuous)
  let v := Path.Homotopic.Quotient.mk ((q.map i.continuous).map r.continuous)
  have hp := h ((γ.trans (q.map i.continuous)).trans γ.symm)
  rw [Path.map_trans, Path.map_trans] at hp
  have he : (u.trans v).trans u.symm = Path.Homotopic.Quotient.refl _ := Quotient.sound hp
  have hv : v = Path.Homotopic.Quotient.refl _ := by
    have h1 : (u.trans v) = u := by
      calc
        u.trans v = ((u.trans v).trans u.symm).trans u := by
          rw [Path.Homotopic.Quotient.trans_assoc (u.trans v), Path.Homotopic.Quotient.symm_trans,
            Path.Homotopic.Quotient.trans_refl]
        _ = u := by rw [he, Path.Homotopic.Quotient.refl_trans]
    calc
      v = (u.symm.trans u).trans v := by
        rw [Path.Homotopic.Quotient.symm_trans, Path.Homotopic.Quotient.refl_trans]
      _ = u.symm.trans u := by rw [Path.Homotopic.Quotient.trans_assoc, h1]
      _ = _ := Path.Homotopic.Quotient.symm_trans u
  have hv' : ((q.map i.continuous).map r.continuous).Homotopic (Path.refl _) := Quotient.exact hv
  convert homotopic_cast (hi k).symm hv' using 1
  ext t
  exact (hi (q t)).symm

/-- No finite set of loops generates the fundamental group at a point of the ordered part. -/
theorem not_finitelyGeneratedFundamentalGroup [Uncountable I] :
    ¬FinitelyGeneratedFundamentalGroupSpace (Coded I) := by
  classical
  intro hfg
  have : Infinite I := inferInstance
  let e : ℕ ↪ I := Infinite.natEmbedding I
  let y (n : ℕ) : Subsets I := (Finset.range (3 * n)).image fun k ↦ Sum.inl (e k)
  have hy (n k : ℕ) : Sum.inl (e k) ∈ y n ↔ k < 3 * n := by simp [y]
  let i : I := e 0
  let r (n : ℕ) : C(Coded I, Pseudocircle) :=
    ⟨retract (y n) {Sum.inl i, Sum.inr i}, continuous_retract ⟨i, i, le_rfl, rfl⟩⟩
  let c (n : ℕ) : C(Pseudocircle, Coded I) := ⟨circle (y n) i i, continuous_circle _ le_rfl⟩
  have hrc (n : ℕ) : LeftInverse (r n) (c n) := retract_circle (y n) i i
  let x : Coded I := ordered ⟨∅, 0⟩
  have hnear (z : Coded I) : ∃ U, IsOpen U ∧ z ∈ U ∧ {n | ordered ⟨y n, 3⟩ ∈ U}.Finite := by
    rcases z with ⟨z, k⟩ | d
    · refine ⟨_, isOpen_column z, ordered_mem_column z k, Set.Subsingleton.finite ?_⟩
      have key {n m : ℕ} (hn : ordered ⟨y n, 3⟩ ∈ column z) (hm : ordered ⟨y m, 3⟩ ∈ column z)
          (hnm : n < m) : False := by
        obtain ⟨u, hu, hlu⟩ := hn _ rfl
        obtain ⟨v, hv, hlv⟩ := hm _ rfl
        have hl1 := zero_le_iff.mp hlu
        have hl2 := zero_le_iff.mp hlv
        have huv (k : ℕ) : Sum.inl (e k) ∈ u ↔ Sum.inl (e k) ∈ v := (hu _).trans (hv _).symm
        have hcase (k : ℕ) (h1 : 3 * n ≤ k) (h2 : k < 3 * m) :
            Sum.inl (e k) ∈ u ∆ y n ∨ Sum.inl (e k) ∈ v ∆ y m := by
          have h3 : Sum.inl (e k) ∉ y n := by rw [hy]; omega
          have h4 : Sum.inl (e k) ∈ y m := (hy m k).mpr h2
          simp only [Finset.mem_symmDiff, h3, h4, huv k]
          tauto
        have hinj {a b : ℕ} (h : e a = e b) : a = b := e.injective h
        rcases hcase (3 * n) (by omega) (by omega) with h0 | h0 <;>
        rcases hcase (3 * n + 1) (by omega) (by omega) with h1 | h1 <;>
        rcases hcase (3 * n + 2) (by omega) (by omega) with h2 | h2 <;>
        first
        | exact absurd (hinj (hl1.left_unique h0 h1)) (by omega)
        | exact absurd (hinj (hl1.left_unique h0 h2)) (by omega)
        | exact absurd (hinj (hl1.left_unique h1 h2)) (by omega)
        | exact absurd (hinj (hl2.left_unique h0 h1)) (by omega)
        | exact absurd (hinj (hl2.left_unique h0 h2)) (by omega)
        | exact absurd (hinj (hl2.left_unique h1 h2)) (by omega)
      intro n hn m hm
      rcases lt_trichotomy n m with h | h | h
      · exact (key hn hm h).elim
      · exact h
      · exact (key hm hn h).elim
    · exact ⟨_, isOpen_singleton_isolated d, rfl, by simp⟩
  have havoid (p : Path x x) : ∀ᶠ n in atTop, ∀ t, p t ≠ ordered ⟨y n, 3⟩ := by
    choose U hU hzU hfin using hnear
    obtain ⟨s, -, hs⟩ := (isCompact_range p.continuous).elim_nhds_subcover U
      fun z _ ↦ (hU z).mem_nhds (hzU z)
    have hf : (⋃ z ∈ s, {n | ordered ⟨y n, 3⟩ ∈ U z}).Finite :=
      s.finite_toSet.biUnion fun z _ ↦ hfin z
    rw [← Nat.cofinite_eq_atTop]
    refine hf.subset fun n hn ↦ ?_
    simp only [mem_compl_iff, mem_ofPred_eq, not_forall, not_not] at hn
    obtain ⟨t, ht⟩ := hn
    obtain ⟨z, hz, hz'⟩ := mem_iUnion₂.mp (hs ⟨t, rfl⟩)
    exact mem_iUnion₂.mpr ⟨z, hz, by change ordered _ ∈ U z; rwa [← ht]⟩
  have hnull (p : Path x x) : ∀ᶠ n in atTop, (p.map (r n).continuous).Homotopic (Path.refl _) := by
    filter_upwards [havoid p] with n hn
    refine null_of_avoid _ fun t h ↦ ?_
    change retract _ _ (p t) = b₀ at h
    have hpt := hn t
    generalize p t = z at h hpt
    rcases z with q | d
    · have hq : q ≠ ⟨y n, 3⟩ := fun h ↦ hpt (congrArg ordered h)
      simp only [retract, hq, ite_false] at h
      split_ifs at h
    · simp [retract] at h
  obtain ⟨s, hs, hsf⟩ := Group.fg_iff.mp (hfg.out x)
  have hall : ∀ᶠ n in atTop, ∀ g ∈ s, FundamentalGroup.map (r n) x g = 1 := by
    refine (eventually_all_finite hsf).mpr fun g _ ↦ ?_
    rcases g with ⟨q⟩
    refine Quotient.inductionOn q fun p ↦ ?_
    filter_upwards [hnull p] with n hn
    exact congrArg End.of (Quotient.sound hn)
  obtain ⟨n, hn⟩ := hall.exists
  have hker : Subgroup.closure s ≤ (FundamentalGroup.map (r n) x).ker :=
    (Subgroup.closure_le _).mpr fun {g} hg ↦ hn g hg
  rw [hs] at hker
  have htriv (p : Path x x) : (p.map (r n).continuous).Homotopic (Path.refl _) := by
    have := hker (Subgroup.mem_top (FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk p)))
    exact Path.Homotopic.Quotient.eq.mp (congrArg End.asHom this)
  have hloop (q : Path a₁ a₁) : q.Homotopic (Path.refl a₁) :=
    null_of_conjugates (c n) (r n) (hrc n) (joined ⟨∅, 0⟩ ⟨y n, 0⟩).somePath htriv q
  have hsub : Subsingleton (FundamentalGroup Pseudocircle a₁) := by
    refine ⟨fun a b ↦ ?_⟩
    have hone (a : FundamentalGroup Pseudocircle a₁) : a = 1 := by
      rcases a with ⟨q⟩
      exact Quotient.inductionOn q fun p ↦ congrArg End.of (Quotient.sound (hloop p))
    rw [hone a, hone b]
  obtain ⟨f⟩ := fundamentalGroup a₁
  have := f.symm.injective.subsingleton
  exact not_subsingleton (Multiplicative ℤ) this

end TopologyByExample.FiniteSubsetOrder.Coded
