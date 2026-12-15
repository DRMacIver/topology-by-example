/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.GridProperties

/-!
# The levelled finite-set hull of a space

For a topological space `H`, the *levelled finite-set hull* `LevelledHull H` has the points
`base h y` for `h : H` and a level `y ∈ (0, 1)`, together with the points `hull G t` for a finite
nonempty set `G ⊆ H` and a level `t ∈ (0, 1)`. A set `S` is open when

* every `base h y ∈ S` has an open `N ∋ h` and a bound `a > y` with `base h' y' ∈ S` for all
  `h' ∈ N` and `y' < a`; and
* every `hull G t ∈ S` gives `base h t ∈ S` for `h ∈ G` and `hull G' t' ∈ S` for every nonempty
  `G' ⊆ G` and `t' ≤ t`.

Any two points have a common point in their closures, so the hull is ultraconnected. If `H` is
core-compact, so is the hull; if a point `h₀` of `H` has no compact neighbourhood, then no point
`base h₀ y` of the hull has one. Applied to the coded cylinder space this gives an ultraconnected
core-compact `T₀` space that is not weakly locally compact and not hyperconnected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.SatSQ

universe u

/-- The levels of the hull: the open unit interval. -/
abbrev Level : Type := Set.Ioo (0 : ℝ) 1

/-- The points of the levelled finite-set hull of `H`. -/
inductive LevelledHull (H : Type u) : Type u where
  /-- The point `(h, y)` of `H × (0, 1)`. -/
  | base (h : H) (y : Level)
  /-- The point attached to a finite nonempty set `G` at the level `t`. -/
  | hull (G : Set H) (hf : G.Finite) (hn : G.Nonempty) (t : Level)

namespace LevelledHull

variable {H : Type u} [TopologicalSpace H]

/-- The open sets of the levelled finite-set hull. -/
def IsHullOpen (S : Set (LevelledHull H)) : Prop :=
  (∀ h y, base h y ∈ S → ∃ N : Set H, IsOpen N ∧ h ∈ N ∧ ∃ a : ℝ, (y : ℝ) < a ∧
      ∀ h' ∈ N, ∀ y' : Level, (y' : ℝ) < a → base h' y' ∈ S) ∧
  (∀ G hf hn t, hull G hf hn t ∈ S → (∀ h ∈ G, base h t ∈ S) ∧
      ∀ G' (hf' : G'.Finite) (hn' : G'.Nonempty) (t' : Level), G' ⊆ G → (t' : ℝ) ≤ t →
        hull G' hf' hn' t' ∈ S)

/-- The topology of the levelled finite-set hull. -/
instance : TopologicalSpace (LevelledHull H) where
  IsOpen := IsHullOpen
  isOpen_univ := ⟨fun _ y _ ↦ ⟨univ, isOpen_univ, trivial, 1, y.property.2, fun _ _ _ _ ↦ trivial⟩,
    fun _ _ _ _ _ ↦ ⟨fun _ _ ↦ trivial, fun _ _ _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter S T hS hT := by
    refine ⟨fun h y hy ↦ ?_, fun G hf hn t ht ↦ ?_⟩
    · obtain ⟨N₁, hN₁, h₁, a₁, ha₁, hS'⟩ := hS.1 h y hy.1
      obtain ⟨N₂, hN₂, h₂, a₂, ha₂, hT'⟩ := hT.1 h y hy.2
      exact ⟨N₁ ∩ N₂, hN₁.inter hN₂, ⟨h₁, h₂⟩, min a₁ a₂, lt_min ha₁ ha₂,
        fun h' hh' y' hy' ↦ ⟨hS' h' hh'.1 y' (hy'.trans_le (min_le_left _ _)),
          hT' h' hh'.2 y' (hy'.trans_le (min_le_right _ _))⟩⟩
    · obtain ⟨hS₁, hS₂⟩ := hS.2 G hf hn t ht.1
      obtain ⟨hT₁, hT₂⟩ := hT.2 G hf hn t ht.2
      exact ⟨fun h hh ↦ ⟨hS₁ h hh, hT₁ h hh⟩, fun G' hf' hn' t' hG ht' ↦
        ⟨hS₂ G' hf' hn' t' hG ht', hT₂ G' hf' hn' t' hG ht'⟩⟩
  isOpen_sUnion 𝒮 h𝒮 := by
    refine ⟨fun h y hy ↦ ?_, fun G hf hn t ht ↦ ?_⟩
    · obtain ⟨S, hS, hyS⟩ := hy
      obtain ⟨N, hN, hhN, a, ha, hsub⟩ := (h𝒮 S hS).1 h y hyS
      exact ⟨N, hN, hhN, a, ha, fun h' hh' y' hy' ↦ ⟨S, hS, hsub h' hh' y' hy'⟩⟩
    · obtain ⟨S, hS, htS⟩ := ht
      obtain ⟨h₁, h₂⟩ := (h𝒮 S hS).2 G hf hn t htS
      exact ⟨fun h hh ↦ ⟨S, hS, h₁ h hh⟩, fun G' hf' hn' t' hG ht' ↦
        ⟨S, hS, h₂ G' hf' hn' t' hG ht'⟩⟩

/-- Openness in the hull unfolds to `IsHullOpen`. -/
theorem isOpen_iff {S : Set (LevelledHull H)} : IsOpen S ↔ IsHullOpen S := Iff.rfl

/-- The hull of a nonempty space is nonempty. -/
instance [Nonempty H] : Nonempty (LevelledHull H) :=
  ⟨base (Classical.arbitrary H) ⟨1 / 2, by norm_num, by norm_num⟩⟩

/-! ### Some open sets -/

/-- The rectangle of the base points `base h y` with `h ∈ M` and `y < s`. -/
def rect (M : Set H) (s : ℝ) : Set (LevelledHull H) :=
  {x | match x with
    | base h y => h ∈ M ∧ (y : ℝ) < s
    | hull _ _ _ _ => False}

/-- The hull points `hull G t'` with `G ⊆ F` and `t' ≤ t`. -/
def down (F : Set H) (t : Level) : Set (LevelledHull H) :=
  {x | match x with
    | base _ _ => False
    | hull G _ _ t' => G ⊆ F ∧ (t' : ℝ) ≤ t}

/-- The points lying over the set `N`: base points `base h y` with `h ∈ N` and hull points
`hull G t` with `G ⊆ N`. -/
def hat (N : Set H) : Set (LevelledHull H) :=
  {x | match x with
    | base h _ => h ∈ N
    | hull G _ _ _ => G ⊆ N}

section Mem

variable {M F N G : Set H} {s : ℝ} {h : H} {y t : Level} {hf : G.Finite} {hn : G.Nonempty}

omit [TopologicalSpace H] in
/-- Membership of a base point in a rectangle. -/
theorem mem_rect_base : base h y ∈ rect M s ↔ h ∈ M ∧ (y : ℝ) < s := Iff.rfl

omit [TopologicalSpace H] in
/-- Rectangles contain no hull point. -/
theorem notMem_rect_hull : hull G hf hn t ∉ rect M s := fun hx ↦ hx

omit [TopologicalSpace H] in
/-- The set `down F t` contains no base point. -/
theorem notMem_down_base : base h y ∉ down F t := fun hx ↦ hx

omit [TopologicalSpace H] in
/-- Membership of a hull point in `down F t`. -/
theorem mem_down_hull {t' : Level} : hull G hf hn t' ∈ down F t ↔ G ⊆ F ∧ (t' : ℝ) ≤ t :=
  Iff.rfl

omit [TopologicalSpace H] in
/-- Membership of a base point in `hat N`. -/
theorem mem_hat_base : base h y ∈ hat N ↔ h ∈ N := Iff.rfl

omit [TopologicalSpace H] in
/-- Membership of a hull point in `hat N`. -/
theorem mem_hat_hull : hull G hf hn t ∈ hat N ↔ G ⊆ N := Iff.rfl

end Mem

/-- A rectangle over an open set is open. -/
theorem isOpen_rect {M : Set H} (hM : IsOpen M) (s : ℝ) : IsOpen (rect M s) := by
  refine isOpen_iff.2 ⟨fun h y hy ↦ ?_, fun G hf hn t ht ↦ (notMem_rect_hull ht).elim⟩
  obtain ⟨hh, hy⟩ := mem_rect_base.1 hy
  exact ⟨M, hM, hh, s, hy, fun h' hh' y' hy' ↦ mem_rect_base.2 ⟨hh', hy'⟩⟩

/-- Adding the hull points below `(F, t)` to an open set which contains the base points of `F`
up to the level `t` keeps it open. -/
theorem isOpen_union_down {A : Set (LevelledHull H)} (hA : IsOpen A) {F : Set H} {t : Level}
    (hF : ∀ h ∈ F, ∀ y : Level, (y : ℝ) ≤ t → base h y ∈ A) : IsOpen (A ∪ down F t) := by
  refine isOpen_iff.2 ⟨fun h y hy ↦ ?_, fun G hf hn t' hx ↦ ?_⟩
  · rcases hy with hy | hy
    · obtain ⟨N, hN, hhN, a, ha, hsub⟩ := (isOpen_iff.1 hA).1 h y hy
      exact ⟨N, hN, hhN, a, ha, fun h' hh' y' hy' ↦ Or.inl (hsub h' hh' y' hy')⟩
    · exact (notMem_down_base hy).elim
  · rcases hx with hx | hx
    · obtain ⟨h₁, h₂⟩ := (isOpen_iff.1 hA).2 G hf hn t' hx
      exact ⟨fun h hh ↦ Or.inl (h₁ h hh), fun G' hf' hn' t'' hG ht'' ↦
        Or.inl (h₂ G' hf' hn' t'' hG ht'')⟩
    · obtain ⟨hGF, ht⟩ := mem_down_hull.1 hx
      exact ⟨fun h hh ↦ Or.inl (hF h (hGF hh) t' ht), fun G' hf' hn' t'' hG ht'' ↦
        Or.inr (mem_down_hull.2 ⟨hG.trans hGF, ht''.trans ht⟩)⟩

/-- The points over an open set form an open set. -/
theorem isOpen_hat {N : Set H} (hN : IsOpen N) : IsOpen (hat N) := by
  refine isOpen_iff.2 ⟨fun h y hy ↦ ⟨N, hN, mem_hat_base.1 hy, 1, y.property.2,
    fun h' hh' _ _ ↦ mem_hat_base.2 hh'⟩, fun G hf hn t ht ↦ ⟨fun h hh ↦ mem_hat_base.2
      (mem_hat_hull.1 ht hh), fun G' _ _ _ hG _ ↦ mem_hat_hull.2 (hG.trans (mem_hat_hull.1 ht))⟩⟩

omit [TopologicalSpace H] in
/-- `hat` is monotone. -/
theorem hat_mono {N N' : Set H} (h : N ⊆ N') : hat N ⊆ (hat N' : Set (LevelledHull H)) := by
  rintro (⟨x, y⟩ | ⟨G, hf, hn, t⟩) hx
  · exact mem_hat_base.2 (h (mem_hat_base.1 hx))
  · exact mem_hat_hull.2 ((mem_hat_hull.1 hx).trans h)

/-! ### Ultraconnectedness -/

/-- The finite set carried by a point: `{h}` for `base h y`, and `G` for `hull G t`. -/
def support : LevelledHull H → Set H
  | base h _ => {h}
  | hull G _ _ _ => G

/-- The level of a point. -/
def level : LevelledHull H → Level
  | base _ y => y
  | hull _ _ _ t => t

omit [TopologicalSpace H] in
/-- The support of a point is finite. -/
theorem support_finite (x : LevelledHull H) : (support x).Finite := by
  cases x with
  | base h y => exact finite_singleton h
  | hull G hf hn t => exact hf

omit [TopologicalSpace H] in
/-- The support of a point is nonempty. -/
theorem support_nonempty (x : LevelledHull H) : (support x).Nonempty := by
  cases x with
  | base h y => exact singleton_nonempty h
  | hull G hf hn t => exact hn

/-- An open set containing a base point contains the base points below it in the same fibre. -/
theorem base_mem_of_le {S : Set (LevelledHull H)} (hS : IsOpen S) {h : H} {y y' : Level}
    (hy : base h y ∈ S) (hle : (y' : ℝ) ≤ y) : base h y' ∈ S := by
  obtain ⟨N, -, hhN, a, ha, hsub⟩ := (isOpen_iff.1 hS).1 h y hy
  exact hsub h hhN y' (hle.trans_lt ha)

/-- A hull point lies in the closure of every point whose support and level it dominates. -/
theorem hull_mem_closure (x : LevelledHull H) {K : Set H} (hf : K.Finite) (hn : K.Nonempty)
    {s : Level} (hK : support x ⊆ K) (hs : (level x : ℝ) ≤ s) :
    hull K hf hn s ∈ closure ({x} : Set (LevelledHull H)) := by
  rw [mem_closure_iff]
  intro o ho hr
  refine ⟨x, ?_, rfl⟩
  obtain ⟨h₁, h₂⟩ := (isOpen_iff.1 ho).2 K hf hn s hr
  cases x with
  | base h y =>
    exact base_mem_of_le ho (h₁ h (hK (mem_singleton h))) hs
  | hull G hfG hnG t => exact h₂ G hfG hnG t hK hs

/-- The hull is ultraconnected: the closures of two points share a hull point. -/
instance : UltraconnectedSpace (LevelledHull H) where
  closure_inter_closure_nonempty x y :=
    ⟨hull (support x ∪ support y) ((support_finite x).union (support_finite y))
      ((support_nonempty x).mono subset_union_left) (max (level x) (level y)),
      hull_mem_closure x _ _ subset_union_left (le_max_left (level x) (level y)),
      hull_mem_closure y _ _ subset_union_right (le_max_right (level x) (level y))⟩

/-! ### Core-compactness -/

section WayBelow

variable {X : Type*} [TopologicalSpace X]

/-- The union of two sets way below `U` is way below `U`. -/
theorem wayBelowOpen_union {A B U : Set X} (hA : WayBelowOpen A U) (hB : WayBelowOpen B U) :
    WayBelowOpen (A ∪ B) U := by
  refine ⟨union_subset hA.1 hB.1, fun 𝒰 h𝒰 hcov ↦ ?_⟩
  obtain ⟨ℱ₁, h₁, hf₁, hA'⟩ := hA.2 𝒰 h𝒰 hcov
  obtain ⟨ℱ₂, h₂, hf₂, hB'⟩ := hB.2 𝒰 h𝒰 hcov
  exact ⟨ℱ₁ ∪ ℱ₂, union_subset h₁ h₂, hf₁.union hf₂,
    union_subset (hA'.trans (sUnion_mono subset_union_left))
      (hB'.trans (sUnion_mono subset_union_right))⟩

/-- A finite union of sets way below `U` is way below `U`. -/
theorem wayBelowOpen_biUnion_of_finite {ι : Type*} {s : Set ι} (hs : s.Finite) {V : ι → Set X}
    {U : Set X} (h : ∀ i ∈ s, WayBelowOpen (V i) U) : WayBelowOpen (⋃ i ∈ s, V i) U := by
  refine (wayBelowOpen_biUnion (s := hs.toFinset) (V := V) (U := fun _ ↦ U)
    fun i hi ↦ h i (hs.mem_toFinset.1 hi)).mono ?_ (iUnion₂_subset fun _ _ ↦ subset_rfl)
  intro x hx
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.1 hx
  exact mem_iUnion₂.2 ⟨i, hs.mem_toFinset.2 hi, hx⟩

end WayBelow

/-- If `M ≪ N` in `H` and `N × (0, t)` lies in `U`, then the rectangle `M × (0, s)` is way below
`U` for `s < t`. -/
theorem wayBelowOpen_rect {U : Set (LevelledHull H)} {M N : Set H} (hMN : WayBelowOpen M N)
    {s t : ℝ} (hs0 : 0 < s) (hs1 : s < 1) (hst : s < t)
    (hN : ∀ h ∈ N, ∀ y : Level, (y : ℝ) < t → base h y ∈ U) : WayBelowOpen (rect M s) U := by
  refine ⟨?_, fun 𝒰 h𝒰 hcov ↦ ?_⟩
  · rintro (⟨h, y⟩ | ⟨G, hf, hn, t'⟩) hx
    · exact hN h (hMN.1 (mem_rect_base.1 hx).1) y ((mem_rect_base.1 hx).2.trans hst)
    · exact (notMem_rect_hull hx).elim
  let s' : Level := ⟨s, hs0, hs1⟩
  let 𝒱 : Set (Set H) :=
    {P | IsOpen P ∧ ∃ W ∈ 𝒰, ∀ h ∈ P, ∀ y : Level, (y : ℝ) ≤ s → base h y ∈ W}
  have hcovN : N ⊆ ⋃₀ 𝒱 := by
    intro h hh
    obtain ⟨W, hW, hxW⟩ := hcov (hN h hh s' hst)
    obtain ⟨P, hP, hhP, a, ha, hsub⟩ := (isOpen_iff.1 (h𝒰 W hW)).1 h s' hxW
    exact ⟨P, ⟨hP, W, hW, fun h' hh' y hy ↦ hsub h' hh' y (hy.trans_lt ha)⟩, hhP⟩
  obtain ⟨ℱ, hℱ, hfin, hMcov⟩ := hMN.2 𝒱 (fun P hP ↦ hP.1) hcovN
  have hch : ∀ P ∈ ℱ, ∃ W ∈ 𝒰, ∀ h ∈ P, ∀ y : Level, (y : ℝ) ≤ s → base h y ∈ W :=
    fun P hP ↦ (hℱ hP).2
  choose! g hg hgW using hch
  refine ⟨g '' ℱ, ?_, hfin.image g, ?_⟩
  · rintro _ ⟨P, hP, rfl⟩
    exact hg P hP
  · rintro (⟨h, y⟩ | ⟨G, hf, hn, t'⟩) hx
    · obtain ⟨hhM, hy⟩ := mem_rect_base.1 hx
      obtain ⟨P, hP, hhP⟩ := hMcov hhM
      exact ⟨g P, ⟨P, hP, rfl⟩, hgW P hP h hhP y hy.le⟩
    · exact (notMem_rect_hull hx).elim

/-- A base point of an open set lies in an open rectangle way below it, reaching strictly above
the point's level. -/
theorem exists_rect [CoreCompactSpace H] {U : Set (LevelledHull H)} (hU : IsOpen U) {h : H}
    {t : Level} (hx : base h t ∈ U) :
    ∃ M : Set H, IsOpen M ∧ h ∈ M ∧ ∃ s : ℝ, (t : ℝ) < s ∧ WayBelowOpen (rect M s) U := by
  obtain ⟨N, hN, hhN, a, ha, hsub⟩ := (isOpen_iff.1 hU).1 h t hx
  have htb : (t : ℝ) < min a 1 := lt_min ha t.property.2
  obtain ⟨M, hM, hhM, hMN⟩ := CoreCompactSpace.exists_wayBelowOpen N hN h hhN
  refine ⟨M, hM, hhM, (t + min a 1) / 2, by linarith, wayBelowOpen_rect (t := min a 1) hMN ?_ ?_ ?_
    fun h' hh' y hy ↦ hsub h' hh' y (hy.trans_le (min_le_left _ _))⟩
  · linarith [t.property.1]
  · linarith [min_le_right a 1]
  · linarith

/-- The hull points below a hull point of an open set `U` form a set way below `U`. -/
theorem wayBelowOpen_down {U : Set (LevelledHull H)} (hU : IsOpen U) {F : Set H}
    {hf : F.Finite} {hn : F.Nonempty} {t : Level} (hx : hull F hf hn t ∈ U) :
    WayBelowOpen (down F t) U := by
  let 𝒢 : Set (Set H) := {G | G ⊆ F ∧ G.Nonempty}
  have h𝒢 : 𝒢.Finite := hf.finite_subsets.subset fun _ hG ↦ hG.1
  let A : Set H → Set (LevelledHull H) := fun G ↦
    {x | ∀ S, IsOpen S → (∀ (hf' : G.Finite) (hn' : G.Nonempty), hull G hf' hn' t ∈ S) → x ∈ S}
  have hmem : ∀ G ∈ 𝒢, ∀ (hf' : G.Finite) (hn' : G.Nonempty), hull G hf' hn' t ∈ U :=
    fun G hG hf' hn' ↦ ((isOpen_iff.1 hU).2 F hf hn t hx).2 G hf' hn' t hG.1 le_rfl
  have hA : ∀ G ∈ 𝒢, WayBelowOpen (A G) U := by
    intro G hG
    refine ⟨fun x hx ↦ hx U hU (hmem G hG), fun 𝒰 h𝒰 hcov ↦ ?_⟩
    obtain ⟨W, hW, hxW⟩ := hcov (hmem G hG (hf.subset hG.1) hG.2)
    exact ⟨{W}, singleton_subset_iff.2 hW, finite_singleton W,
      fun x hx ↦ ⟨W, mem_singleton W, hx W (h𝒰 W hW) fun _ _ ↦ hxW⟩⟩
  refine (wayBelowOpen_biUnion_of_finite h𝒢 hA).mono ?_ subset_rfl
  rintro (⟨h, y⟩ | ⟨G, hfG, hnG, t'⟩) hx'
  · exact (notMem_down_base hx').elim
  · obtain ⟨hGF, ht'⟩ := mem_down_hull.1 hx'
    refine mem_iUnion₂.2 ⟨G, ⟨hGF, hnG⟩, fun S hS hGS ↦ ?_⟩
    exact ((isOpen_iff.1 hS).2 G hfG hnG t (hGS hfG hnG)).2 G hfG hnG t' subset_rfl ht'

/-- The hull of a core-compact space is core-compact. -/
instance [CoreCompactSpace H] : CoreCompactSpace (LevelledHull H) where
  exists_wayBelowOpen U hU x hx := by
    cases x with
    | base h y =>
      obtain ⟨M, hM, hhM, s, hs, hW⟩ := exists_rect hU hx
      exact ⟨rect M s, isOpen_rect hM s, mem_rect_base.2 ⟨hhM, hs⟩, hW⟩
    | hull F hf hn t =>
      have hF : ∀ h ∈ F, base h t ∈ U := ((isOpen_iff.1 hU).2 F hf hn t hx).1
      choose! M hM hhM s hs hW using fun h (hh : h ∈ F) ↦ exists_rect hU (hF h hh)
      refine ⟨(⋃ h ∈ F, rect (M h) (s h)) ∪ down F t, ?_,
        Or.inr (mem_down_hull.2 ⟨subset_rfl, le_rfl⟩), ?_⟩
      · refine isOpen_union_down (isOpen_biUnion fun h hh ↦ isOpen_rect (hM h hh) _)
          fun h hh y hy ↦ mem_iUnion₂.2 ⟨h, hh, mem_rect_base.2 ⟨hhM h hh, hy.trans_lt (hs h hh)⟩⟩
      · exact wayBelowOpen_union (wayBelowOpen_biUnion_of_finite hf fun h hh ↦ hW h hh)
          (wayBelowOpen_down hU hx)

/-! ### No compact neighbourhood over a point without one -/

/-- If `h₀` has no compact neighbourhood in `H`, then no base point over `h₀` has a compact
neighbourhood in the hull. -/
theorem not_isCompact_of_mem_nhds {h₀ : H} (hH : ∀ K : Set H, K ∈ 𝓝 h₀ → ¬ IsCompact K)
    {y₀ : Level} {K : Set (LevelledHull H)} (hKn : K ∈ 𝓝 (base h₀ y₀)) : ¬ IsCompact K := by
  intro hK
  obtain ⟨U, hUK, hU, hxU⟩ := mem_nhds_iff.1 hKn
  obtain ⟨N, hN, hhN, a, ha, hsub⟩ := (isOpen_iff.1 hU).1 h₀ y₀ hxU
  let C : Set H :=
    {h | ∃ y, base h y ∈ K} ∪ {h | ∃ G hf hn t, h ∈ G ∧ hull G hf hn t ∈ K}
  refine hH C (mem_of_superset (hN.mem_nhds hhN)
    fun h' hh' ↦ Or.inl ⟨y₀, hUK (hsub h' hh' y₀ ha)⟩) ?_
  rw [isCompact_iff_finite_subcover]
  intro ι c hc hcov
  have hcovK : K ⊆ ⋃ T : Finset ι, hat (⋃ i ∈ T, c i) := by
    rintro (⟨h', y⟩ | ⟨G, hf, hn, t⟩) hx
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (Or.inl ⟨y, hx⟩))
      exact mem_iUnion.2 ⟨{i}, mem_hat_base.2 (by simpa using hi)⟩
    · have hGc : G ⊆ ⋃ i, c i := fun g hg ↦ hcov (Or.inr ⟨G, hf, hn, t, hg, hx⟩)
      obtain ⟨T, hT⟩ := hf.isCompact.elim_finite_subcover c hc hGc
      exact mem_iUnion.2 ⟨T, mem_hat_hull.2 hT⟩
  have hdir : Directed (· ⊆ ·) fun T : Finset ι ↦ (hat (⋃ i ∈ T, c i) : Set (LevelledHull H)) := by
    classical
    intro T₁ T₂
    refine ⟨T₁ ∪ T₂, hat_mono ?_, hat_mono ?_⟩
    · exact iUnion₂_subset fun i hi ↦ subset_biUnion_of_mem (Finset.mem_union_left _ hi)
    · exact iUnion₂_subset fun i hi ↦ subset_biUnion_of_mem (Finset.mem_union_right _ hi)
  obtain ⟨T, hT⟩ := hK.elim_directed_cover (fun T : Finset ι ↦ hat (⋃ i ∈ T, c i))
    (fun T ↦ isOpen_hat (isOpen_biUnion fun i _ ↦ hc i)) hcovK hdir
  refine ⟨T, ?_⟩
  rintro h' (⟨y, hy⟩ | ⟨G, hf, hn, t, hhG, hG⟩)
  · exact mem_hat_base.1 (hT hy)
  · exact mem_hat_hull.1 (hT hG) hhG

/-- If some point of `H` has no compact neighbourhood, the hull is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace {h₀ : H} (hH : ∀ K : Set H, K ∈ 𝓝 h₀ → ¬ IsCompact K) :
    ¬ WeaklyLocallyCompactSpace (LevelledHull H) := by
  intro hw
  obtain ⟨K, hK, hKn⟩ :=
    hw.exists_compact_mem_nhds (base h₀ ⟨1 / 2, by norm_num, by norm_num⟩)
  exact not_isCompact_of_mem_nhds hH hKn hK

/-! ### Separation and irreducibility -/

/-- The hull of a `T₀` space is `T₀`. -/
instance [T0Space H] : T0Space (LevelledHull H) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have key : ∀ S, IsOpen S → (x ∈ S ↔ y ∈ S) := fun S hS ↦ hxy.mem_open_iff hS
  have hB := key _ (isOpen_rect (H := H) isOpen_univ 1)
  have hD : ∀ (G : Set H) (t : Level), IsOpen (rect univ 1 ∪ down G t) := fun G t ↦
    isOpen_union_down (isOpen_rect isOpen_univ 1) fun _ _ y _ ↦
      mem_rect_base.2 ⟨trivial, y.property.2⟩
  cases x with
  | base h y₁ =>
    cases y with
    | base h' y₂ =>
      have hlt : ∀ {a b : Level}, Inseparable (base h a) (base h' b) → ¬ (a : ℝ) < b := by
        intro a b hab hlt
        have := (hab.mem_open_iff (isOpen_rect (H := H) isOpen_univ b)).1
          (mem_rect_base.2 ⟨trivial, hlt⟩)
        exact (mem_rect_base.1 this).2.false
      have hlt' : ∀ {a b : Level}, Inseparable (base h a) (base h' b) → ¬ (b : ℝ) < a := by
        intro a b hab hlt
        have := (hab.mem_open_iff (isOpen_rect (H := H) isOpen_univ a)).2
          (mem_rect_base.2 ⟨trivial, hlt⟩)
        exact (mem_rect_base.1 this).2.false
      have hy : y₁ = y₂ := Subtype.ext (le_antisymm (not_lt.1 (hlt' hxy)) (not_lt.1 (hlt hxy)))
      have hh : h = h' := by
        refine Inseparable.eq (inseparable_iff_forall_isOpen.2 fun N hN ↦ ?_)
        have := key _ (isOpen_rect hN 1)
        exact ⟨fun hh ↦ (mem_rect_base.1 (this.1 (mem_rect_base.2 ⟨hh, y₁.property.2⟩))).1,
          fun hh ↦ (mem_rect_base.1 (this.2 (mem_rect_base.2 ⟨hh, y₂.property.2⟩))).1⟩
      rw [hh, hy]
    | hull G hf hn t =>
      exact (notMem_rect_hull (hB.1 (mem_rect_base.2 ⟨trivial, y₁.property.2⟩))).elim
  | hull G hf hn t =>
    cases y with
    | base h' y₂ =>
      exact (notMem_rect_hull (hB.2 (mem_rect_base.2 ⟨trivial, y₂.property.2⟩))).elim
    | hull G' hf' hn' t' =>
      have h₁ := (key _ (hD G t)).1
        (Or.inr (mem_down_hull.2 ⟨subset_rfl, le_rfl⟩))
      have h₂ := (key _ (hD G' t')).2
        (Or.inr (mem_down_hull.2 ⟨subset_rfl, le_rfl⟩))
      rcases h₁ with h₁ | h₁
      · exact (notMem_rect_hull h₁).elim
      rcases h₂ with h₂ | h₂
      · exact (notMem_rect_hull h₂).elim
      obtain ⟨hG₁, ht₁⟩ := mem_down_hull.1 h₁
      obtain ⟨hG₂, ht₂⟩ := mem_down_hull.1 h₂
      obtain rfl : G = G' := subset_antisymm hG₂ hG₁
      obtain rfl : t = t' := Subtype.ext (le_antisymm ht₂ ht₁)
      rfl

/-- Disjoint nonempty open sets of `H` give disjoint nonempty open sets of the hull. -/
theorem not_preirreducibleSpace (hH : ¬ PreirreducibleSpace H) :
    ¬ PreirreducibleSpace (LevelledHull H) := by
  intro hX
  apply hH
  let y₀ : Level := ⟨1 / 2, by norm_num, by norm_num⟩
  refine ⟨fun N₁ N₂ hN₁ hN₂ hne₁ hne₂ ↦ ?_⟩
  obtain ⟨h₁, -, hh₁⟩ := hne₁
  obtain ⟨h₂, -, hh₂⟩ := hne₂
  obtain ⟨x, -, hx₁, hx₂⟩ := hX.isPreirreducible_univ (rect N₁ 1) (rect N₂ 1)
    (isOpen_rect hN₁ 1) (isOpen_rect hN₂ 1)
    ⟨base h₁ y₀, trivial, mem_rect_base.2 ⟨hh₁, y₀.property.2⟩⟩
    ⟨base h₂ y₀, trivial, mem_rect_base.2 ⟨hh₂, y₀.property.2⟩⟩
  cases x with
  | base h y => exact ⟨h, trivial, (mem_rect_base.1 hx₁).1, (mem_rect_base.1 hx₂).1⟩
  | hull G hf hn t => exact (notMem_rect_hull hx₁).elim

end LevelledHull

/-! ### The hull of the coded cylinder space -/

/-- The levelled finite-set hull of the coded cylinder space. -/
abbrev LevelledHullCodedCylinder : Type := LevelledHull CodedCylinderSpace.Point

namespace LevelledHullCodedCylinder

/-- The hull of the coded cylinder space is not weakly locally compact: no point over the empty
word has a compact neighbourhood. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace LevelledHullCodedCylinder :=
  LevelledHull.not_weaklyLocallyCompactSpace fun _ hK ↦ CodedCylinderSpace.not_compact_nhds hK

/-- The hull of the coded cylinder space is not hyperconnected. -/
theorem not_preirreducibleSpace : ¬ PreirreducibleSpace LevelledHullCodedCylinder :=
  LevelledHull.not_preirreducibleSpace CodedCylinderSpace.not_preirreducibleSpace

example : UltraconnectedSpace LevelledHullCodedCylinder := inferInstance
example : CoreCompactSpace LevelledHullCodedCylinder := inferInstance
example : T0Space LevelledHullCodedCylinder := inferInstance
example : Nonempty LevelledHullCodedCylinder := inferInstance

end LevelledHullCodedCylinder

end TopologyByExample.SatSQ
