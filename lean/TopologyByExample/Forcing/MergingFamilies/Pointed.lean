/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MergingFamilies.Points

/-!
# Families of points with a set of thin neighbourhoods

A point is described by a decreasing sequence of nonempty sets of natural numbers which go to
infinity, the traces of its neighbourhoods on a dense sequence. A closed set is described by the
traces of a sequence of its neighbourhoods. A *pointed family* consists of a set `T` of points and
a directed set `A` of descriptions of closed sets. A set of points is large if it has a point in
each of these closed sets. We ask that the points in the closure of some countable set of points
are a large set, and that below each decreasing sequence of large sets which are given by closures
and by adherence to sets of finite sets there is a countable set of points with a large closure.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller

variable {N : Set ZFSet.{u}} {T A : ZFSet.{u}} {Z W : Set ((ℕ × ℕ) × ℕ)} {B C : Set (Finset ℕ)}
  {a b y : Set (ℕ × ℕ)}

/-- The point with number `j` of a sequence of points. -/
def pt (Z : Set ((ℕ × ℕ) × ℕ)) (j : ℕ) : Set (ℕ × ℕ) := {x | ((j, x.1), x.2) ∈ Z}

/-- Each neighbourhood of `y` contains a nonempty member of `C`. -/
def Adh (C : Set (Finset ℕ)) (y : Set (ℕ × ℕ)) : Prop :=
  ∀ i, ∃ u ∈ C, u.Nonempty ∧ ∀ c ∈ u, (i, c) ∈ y

/-- Each neighbourhood of `y` contains a neighbourhood of a point of the sequence `Z`. -/
def Cl (Z : Set ((ℕ × ℕ) × ℕ)) (y : Set (ℕ × ℕ)) : Prop :=
  ∀ i, ∃ j k, ∀ c, ((j, k), c) ∈ Z → (i, c) ∈ y

/-- Each of the sets given by `a` contains a neighbourhood of `y`. -/
def Out (a y : Set (ℕ × ℕ)) : Prop := ∀ n, ∃ m, ∀ k, (m, k) ∈ y → (n, k) ∈ a

/-- All points of the sequence `Z` belong to `T`. -/
def Pts (T : ZFSet.{u}) (Z : Set ((ℕ × ℕ) × ℕ)) : Prop := ∀ j, st (pt Z j) ∈ T

/-- For each member `b` of `A` there is a point of `T` in the closed set given by `b` which has the
property `P`. -/
def Large (T A : ZFSet.{u}) (P : Set (ℕ × ℕ) → Prop) : Prop :=
  ∀ b : Set (ℕ × ℕ), st b ∈ A → ∃ y : Set (ℕ × ℕ), st y ∈ T ∧ P y ∧ Out b y

/-- A pointed family in the model `N`. -/
structure IsPointed (N : Set ZFSet.{u}) (T A : ZFSet.{u}) : Prop where
  /-- The set of points belongs to the model. -/
  points_mem : T ∈ N
  /-- The set of closed sets belongs to the model. -/
  sets_mem : A ∈ N
  /-- There is a closed set. -/
  nonempty : ∃ a : Set (ℕ × ℕ), st a ∈ A
  /-- The neighbourhoods of a point decrease. -/
  anti : ∀ y : Set (ℕ × ℕ), st y ∈ T → ∀ i i' c, i ≤ i' → (i', c) ∈ y → (i, c) ∈ y
  /-- The neighbourhoods of a point are not empty. -/
  row : ∀ y : Set (ℕ × ℕ), st y ∈ T → ∀ i, ∃ c, (i, c) ∈ y
  /-- The neighbourhoods of a point lie beyond each number. -/
  far : ∀ y : Set (ℕ × ℕ), st y ∈ T → ∀ m, ∃ i, ∀ c, (i, c) ∈ y → m ≤ c
  /-- The closed sets are directed. -/
  directed : ∀ a b : Set (ℕ × ℕ), st a ∈ A → st b ∈ A → ∃ c : Set (ℕ × ℕ), st c ∈ A ∧
    ∀ y : Set (ℕ × ℕ), st y ∈ T → Out c y → Out a y ∧ Out b y
  /-- The closed sets are closed. -/
  closed : ∀ a : Set (ℕ × ℕ), st a ∈ A → ∀ Z, Real N Z → Pts T Z → (∀ j, Out a (pt Z j)) →
    ∀ y : Set (ℕ × ℕ), st y ∈ T → Cl Z y → Out a y
  /-- Some sequence of points has a large closure. -/
  start : ∃ Z, Real N Z ∧ Pts T Z ∧ Large T A (Cl Z)
  /-- Below a decreasing sequence of large sets there is a sequence of points with a large
  closure. -/
  choose : ∀ (Z : Set (ℕ × ((ℕ × ℕ) × ℕ))) (C : Set (ℕ × Finset ℕ)) (a : Set (ℕ × ℕ)),
    Real N Z → Real N C → st a ∈ A → (∀ k, Pts T {z | (k, z) ∈ Z}) →
    (∀ n, Large T A fun y ↦ ∀ k < n, Cl {z | (k, z) ∈ Z} y ∧ Adh {u | (k, u) ∈ C} y) →
    ∃ W, Real N W ∧ Pts T W ∧ Large T A (Cl W) ∧
      ∀ j, Out a (pt W j) ∧ ∀ k, Cl {z | (k, z) ∈ Z} (pt W j) ∧ Adh {u | (k, u) ∈ C} (pt W j)

theorem Large.mono {P Q : Set (ℕ × ℕ) → Prop} (h : Large T A P) (hPQ : ∀ y, P y → Q y) :
    Large T A Q := fun b hb ↦
  let ⟨y, h1, h2, h3⟩ := h b hb
  ⟨y, h1, hPQ y h2, h3⟩

/-- Closures are closed. -/
theorem Cl.trans (hy : Cl W y) (hW : ∀ j, Cl Z (pt W j)) : Cl Z y := fun i ↦ by
  obtain ⟨j, k, h⟩ := hy i
  obtain ⟨j', k', h'⟩ := hW j k
  exact ⟨j', k', fun c hc ↦ h c (h' c hc)⟩

theorem cl_pt (j : ℕ) : Cl Z (pt Z j) := fun i ↦ ⟨j, i, fun _ h ↦ h⟩

theorem Adh.mono (h : Adh B y) (hBC : B ⊆ C) : Adh C y := fun i ↦
  let ⟨u, hu, h⟩ := h i
  ⟨u, hBC hu, h⟩

/-- A point adherent to a union is adherent to one of the two sets. -/
theorem Adh.or (hy : ∀ i i' c, i ≤ i' → (i', c) ∈ y → (i, c) ∈ y) (h : Adh (B ∪ C) y) :
    Adh B y ∨ Adh C y := by
  by_contra! hn
  simp only [Adh, not_forall] at hn
  obtain ⟨⟨i, hi⟩, i', hi'⟩ := hn
  obtain ⟨u, hu, h0, h⟩ := h (max i i')
  rcases hu with hu | hu
  · exact hi ⟨u, hu, h0, fun c hc ↦ hy _ _ _ (le_max_left _ _) (h c hc)⟩
  · exact hi' ⟨u, hu, h0, fun c hc ↦ hy _ _ _ (le_max_right _ _) (h c hc)⟩

/-- A set is near a sequence of points if all of them are adherent to it. -/
theorem nearAll_iff : NearAll Z C ↔ ∀ j, Adh C (pt Z j) := Iff.rfl

/-- If a set is near a sequence of points, then it is near all sequences in the closure. -/
theorem NearAll.of_cl (h : NearAll Z C) (hW : ∀ j, Cl Z (pt W j)) : NearAll W C := fun j i ↦ by
  obtain ⟨j', k, h'⟩ := hW j i
  obtain ⟨u, hu, h0, h⟩ := h j' k
  exact ⟨u, hu, h0, fun c hc ↦ h' c (h c hc)⟩

/-- If the points lie in the closed set given by `a`, then a set near them can be restricted to
each neighbourhood of this closed set. -/
theorem NearAll.restrict (h : NearAll Z C) (hZ : IsPointSeq Z) (ha : ∀ j, Out a (pt Z j)) (n : ℕ) :
    NearAll Z {u ∈ C | ∀ c ∈ u, (n, c) ∈ a} := fun j i ↦ by
  obtain ⟨m, hm⟩ := ha j n
  obtain ⟨u, hu, h0, h⟩ := h j (max i m)
  exact ⟨u, ⟨hu, fun c hc ↦ hm c (hZ.anti _ _ _ _ (le_max_right _ _) (h c hc))⟩, h0,
    fun c hc ↦ hZ.anti _ _ _ _ (le_max_left _ _) (h c hc)⟩

theorem IsPointed.isPointSeq (h : IsPointed N T A) (hZ : Pts T Z) : IsPointSeq Z where
  anti j i i' c hi hc := h.anti _ (hZ j) i i' c hi hc
  far j m := h.far _ (hZ j) m

section Definable

variable [TransitiveModel N]

theorem _root_.TopologyByExample.Forcing.FilterMiller.STerm.pt
    {Z : (ℕ → ZFSet.{u}) → Set ((ℕ × ℕ) × ℕ)} {f : (ℕ → ZFSet.{u}) → ℕ} (hZ : STerm N Z)
    (hf : Term N f) : STerm N (fun ρ ↦ pt (Z ρ) (f ρ)) := by
  unfold MergeTree.pt
  rdef [hZ, hf]

theorem _root_.TopologyByExample.Forcing.FilterMiller.STerm.adh
    {C : (ℕ → ZFSet.{u}) → Set (Finset ℕ)} {y : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)} (hC : STerm N C)
    (hy : STerm N y) : DefinablePred N (fun ρ ↦ Adh (C ρ) (y ρ)) := by
  unfold MergeTree.Adh
  rdef [hC, hy]

theorem _root_.TopologyByExample.Forcing.FilterMiller.STerm.cl
    {Z : (ℕ → ZFSet.{u}) → Set ((ℕ × ℕ) × ℕ)} {y : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)}
    (hZ : STerm N Z) (hy : STerm N y) : DefinablePred N (fun ρ ↦ Cl (Z ρ) (y ρ)) := by
  unfold MergeTree.Cl
  rdef [hZ, hy]

theorem _root_.TopologyByExample.Forcing.FilterMiller.STerm.out
    {a y : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)} (ha : STerm N a) (hy : STerm N y) :
    DefinablePred N (fun ρ ↦ Out (a ρ) (y ρ)) := by
  unfold MergeTree.Out
  rdef [ha, hy]

theorem _root_.TopologyByExample.Forcing.FilterMiller.STerm.pts
    {Z : (ℕ → ZFSet.{u}) → Set ((ℕ × ℕ) × ℕ)} (hT : T ∈ N) (hZ : STerm N Z) :
    DefinablePred N (fun ρ ↦ Pts T (Z ρ)) :=
  all_coded ((STerm.pt hZ.shift (.ofDef (.var 0))).memFam hT)

/-- Being large is definable. -/
theorem definable_large (hT : T ∈ N) (hA : A ∈ N) {P : Set (ℕ × ℕ) → (ℕ → ZFSet.{u}) → Prop}
    (hP : DefinablePred N (fun ρ ↦ P (rd (ℕ × ℕ) (ρ 0)) (fun n ↦ ρ (n + 1)))) :
    DefinablePred N (fun ρ ↦ Large T A (P · ρ)) := by
  have h1 : STerm N (fun ρ ↦ rd (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
  have h2 : STerm N (fun ρ ↦ rd (ℕ × ℕ) (ρ 1)) := .ofDef (.var 1)
  have hP' : DefinablePred N (fun ρ ↦ P (rd (ℕ × ℕ) (ρ 0)) (fun n ↦ ρ (n + 2))) :=
    (hP.reindex (fun | 0 => 0 | n + 1 => n + 2)).of_iff fun _ _ ↦ Iff.rfl
  have h : DefinablePred N (fun ρ ↦ ∀ b : Set (ℕ × ℕ), Real N b → st b ∈ A →
      ∃ y : Set (ℕ × ℕ), Real N y ∧ (st y ∈ T ∧ P y ρ ∧ Out b y)) :=
    all_real ((h1.memFam hA).imp (ex_real ((h1.memFam hT).and (hP'.and (h2.out h1)))))
  exact h.of_iff fun ρ _ ↦ ⟨fun h b hb ↦ let ⟨y, _, h⟩ := h b (trans hA hb) hb; ⟨y, h⟩,
    fun h b _ hb ↦ let ⟨y, h⟩ := h b hb; ⟨y, trans hT h.1, h⟩⟩

end Definable

variable [TransitiveModel N]

/-- The sequence with the constant value `S` belongs to the model. -/
theorem real_all {α : Type} [Coded α] {S : Set α} (hS : Real N S) :
    Real N {x : ℕ × α | x.2 ∈ S} := by
  have h : DefinablePred N (fun ρ ↦ (de (ℕ × α) (ρ 0)).2 ∈ S) :=
    Term.mem (.snd (.ofDef (.var 0))) (.const hS)
  exact STerm.real (T := {x : ℕ × α | x.2 ∈ S}) h

/-- **One step.** Below a sequence of sequences of points, any finitely many of which have a common
lower bound with a large closure, there is a sequence of points with a large closure which lies in
a given closed set and decides a given set of finite sets. -/
theorem IsPointed.exists_below (h : IsPointed N T A) {Z : Set (ℕ × ((ℕ × ℕ) × ℕ))} (hZ : Real N Z)
    (hZT : ∀ k, Pts T {z | (k, z) ∈ Z})
    (hZl : ∀ n, Large T A fun y ↦ ∀ k < n, Cl {z | (k, z) ∈ Z} y) (hC : Real N C)
    (a : Set (ℕ × ℕ)) : ∃ W, Real N W ∧ Pts T W ∧ Large T A (Cl W) ∧
      (∀ j k, Cl {z | (k, z) ∈ Z} (pt W j)) ∧ (st a ∈ A → ∀ j, Out a (pt W j)) ∧
        (NearAll W C ∨ ¬ Large T A fun y ↦ Cl W y ∧ Adh C y) := by
  obtain ⟨a', ha', haa⟩ : ∃ a', st a' ∈ A ∧ (st a ∈ A → a' = a) := by
    by_cases ha : st a ∈ A
    · exact ⟨a, ha, fun _ ↦ rfl⟩
    · obtain ⟨b, hb⟩ := h.nonempty
      exact ⟨b, hb, fun h ↦ (ha h).elim⟩
  have hU : Real N {x : ℕ × Finset ℕ | x.2.Nonempty} := STerm.real
    (T := {x : ℕ × Finset ℕ | x.2.Nonempty}) (Term.finNonempty (.snd (.ofDef (.var 0))))
  have hadh {y : Set (ℕ × ℕ)} (hy : st y ∈ T) : Adh {u : Finset ℕ | u.Nonempty} y := fun i ↦
    let ⟨c, hc⟩ := h.row y hy i
    ⟨{c}, ⟨c, by simp⟩, ⟨c, by simp⟩, by simpa using hc⟩
  obtain ⟨W, hW, hWT, hWl, hWZ⟩ := h.choose Z _ a' hZ hU ha' hZT fun n b hb ↦
    let ⟨y, h1, h2, h3⟩ := hZl n b hb
    ⟨y, h1, fun k hk ↦ ⟨h2 k hk, hadh h1⟩, h3⟩
  by_cases hl : Large T A fun y ↦ Cl W y ∧ Adh C y
  · have h1 := real_all hW
    have h2 := real_all hC
    obtain ⟨W', hW', hWT', hWl', hWZ'⟩ := h.choose _ _ a' h1 h2 ha' (fun _ ↦ hWT)
      fun n ↦ hl.mono fun y hy _ _ ↦ hy
    refine ⟨W', hW', hWT', hWl', fun j k ↦ ((hWZ' j).2 0).1.trans fun i ↦ ((hWZ i).2 k).1,
      fun ha j ↦ haa ha ▸ (hWZ' j).1, .inl fun j ↦ ((hWZ' j).2 0).2⟩
  · exact ⟨W, hW, hWT, hWl, fun j k ↦ ((hWZ j).2 k).1, fun ha j ↦ haa ha ▸ (hWZ j).1, .inr hl⟩

end TopologyByExample.Forcing.MergeTree
