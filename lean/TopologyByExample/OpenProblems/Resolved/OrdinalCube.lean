/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.OrdinalSequences
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Order.WellFoundedSet
import Mathlib.Tactic

/-!
# Isolated points over a well-order times a separable space, with coloured limit points

Let `I` be a well-ordered set, `d` a sequence in a space `Q` and `c : I → Q`. The space consists
of the isolated points `(i, n)`, for `i` in `I` and `n` a natural number, which we regard as lying
over the point `(i, d n)`, and of the points `(i, c i)`. A neighbourhood of `(i, c i)` contains all
points of the space over `Ioo b i ×ˢ O`, for some `b < i` and some neighbourhood `O` of `c i`.

Order the space by the first coordinate, and each level such that `(i, c i)` comes first and the
isolated points follow in their natural order. This is a well-order in which the sets
`{y | y ≤ x}` are clopen. So the least element of a closed set is a continuous selection, and it can be changed such
that the value at the whole space is any prescribed isolated point. If `Q` is completely regular,
the space is a Tychonoff space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.OrdinalCube

variable {I : Type} [LinearOrder I] {Q : Type} [TopologicalSpace Q]

/-- The points of the space over the well-order `I`. The point `(i, ⊥)` is the limit point at the
level `i`, the points `(i, n)` are isolated. -/
def Plank (I : Type) {Q : Type} (_ : ℕ → Q) (_ : I → Q) : Type := I ×ₗ WithBot ℕ

variable {d : ℕ → Q} {c : I → Q}

instance : LinearOrder (Plank I d c) := inferInstanceAs (LinearOrder (I ×ₗ WithBot ℕ))

instance [WellFoundedLT I] : WellFoundedLT (Plank I d c) :=
  inferInstanceAs (WellFoundedLT (I ×ₗ WithBot ℕ))

namespace Plank

/-- The limit point at the level `i`. -/
def lim (i : I) : Plank I d c := toLex (i, ⊥)

/-- The isolated points at the level `i`. -/
def iso (i : I) (n : ℕ) : Plank I d c := toLex (i, (n : WithBot ℕ))

/-- The level of a point. -/
def ht (x : Plank I d c) : I := (ofLex x).1

/-- The second coordinate of a point. -/
def snd (x : Plank I d c) : Q := WithBot.recBotCoe (c (ofLex x).1) d (ofLex x).2

omit [LinearOrder I] [TopologicalSpace Q] in
@[simp] theorem ht_lim (i : I) : ht (lim i : Plank I d c) = i := rfl

omit [LinearOrder I] [TopologicalSpace Q] in
@[simp] theorem ht_iso (i : I) (n : ℕ) : ht (iso i n : Plank I d c) = i := rfl

omit [LinearOrder I] [TopologicalSpace Q] in
@[simp] theorem snd_lim (i : I) : snd (lim i : Plank I d c) = c i := rfl

omit [LinearOrder I] [TopologicalSpace Q] in
@[simp] theorem snd_iso (i : I) (n : ℕ) : snd (iso i n : Plank I d c) = d n := rfl

omit [LinearOrder I] [TopologicalSpace Q] in
theorem cases (x : Plank I d c) : x = lim (ht x) ∨ ∃ n, x = iso (ht x) n := by
  obtain ⟨i, _ | n⟩ := x
  · exact Or.inl rfl
  · exact Or.inr ⟨n, rfl⟩

omit [TopologicalSpace Q] in
theorem lt_of_ht_lt {x y : Plank I d c} (h : ht x < ht y) : x < y := Prod.Lex.lt_iff.2 (Or.inl h)

omit [TopologicalSpace Q] in
theorem ht_mono {x y : Plank I d c} (h : x ≤ y) : ht x ≤ ht y :=
  not_lt.1 fun h' ↦ (lt_of_ht_lt h').not_ge h

omit [TopologicalSpace Q] in
/-- The limit point is the first point of its level. -/
theorem lt_lim_iff {x : Plank I d c} {i : I} : x < lim i ↔ ht x < i := by
  refine ⟨fun h ↦ ?_, fun h ↦ lt_of_ht_lt (y := lim i) h⟩
  rcases Prod.Lex.lt_iff.1 h with h | ⟨-, h⟩
  · exact h
  · exact (not_lt_bot h).elim

omit [LinearOrder I] [TopologicalSpace Q] in
theorem lim_ne_iso {i j : I} {n : ℕ} : (lim i : Plank I d c) ≠ iso j n := fun h ↦
  WithBot.bot_ne_coe (congrArg (fun x : Plank I d c ↦ (ofLex x).2) h)

instance : TopologicalSpace (Plank I d c) where
  IsOpen W := ∀ i, lim i ∈ W → ∀ j < i, ∃ b < i, ∃ O : Set Q, IsOpen O ∧ c i ∈ O ∧
    ∀ x : Plank I d c, b < ht x → ht x < i → snd x ∈ O → x ∈ W
  isOpen_univ i _ j hj := ⟨j, hj, univ, isOpen_univ, mem_univ _, fun _ _ _ _ ↦ mem_univ _⟩
  isOpen_inter V W hV hW i hi j hj := by
    obtain ⟨a, ha, O, hO, hcO, hOV⟩ := hV i hi.1 j hj
    obtain ⟨b, hb, P, hP, hcP, hPW⟩ := hW i hi.2 j hj
    refine ⟨max a b, max_lt ha hb, O ∩ P, hO.inter hP, ⟨hcO, hcP⟩, fun x h1 h2 h3 ↦ ⟨?_, ?_⟩⟩
    · exact hOV x ((le_max_left _ _).trans_lt h1) h2 h3.1
    · exact hPW x ((le_max_right _ _).trans_lt h1) h2 h3.2
  isOpen_sUnion S hS i hi j hj := by
    obtain ⟨W, hW, hi⟩ := hi
    obtain ⟨b, hb, O, hO, hcO, hOW⟩ := hS W hW i hi j hj
    exact ⟨b, hb, O, hO, hcO, fun x h1 h2 h3 ↦ ⟨W, hW, hOW x h1 h2 h3⟩⟩

theorem isOpen_iff {W : Set (Plank I d c)} : IsOpen W ↔ ∀ i, lim i ∈ W → ∀ j < i, ∃ b < i,
    ∃ O : Set Q, IsOpen O ∧ c i ∈ O ∧
      ∀ x : Plank I d c, b < ht x → ht x < i → snd x ∈ O → x ∈ W := Iff.rfl

theorem isOpen_iso (i : I) (n : ℕ) : IsOpen ({iso i n} : Set (Plank I d c)) :=
  fun _ hj ↦ (lim_ne_iso hj).elim

/-- The sets `{y | y ≤ x}` are clopen. -/
theorem isClopen_Iic (x : Plank I d c) : IsClopen (Iic x) := by
  refine ⟨⟨fun i hi j hj ↦ ?_⟩, fun i hi j hj ↦ ?_⟩
  · have h : ht x < i := lt_lim_iff.1 (not_le.1 hi)
    exact ⟨ht x, h, univ, isOpen_univ, mem_univ _, fun y hy _ _ ↦ (lt_of_ht_lt hy).not_ge⟩
  · exact ⟨j, hj, univ, isOpen_univ, mem_univ _, fun y _ hy _ ↦
      (lt_lim_iff.2 hy).le.trans hi⟩

theorem isClopen_ht_le (i : I) : IsClopen {x : Plank I d c | ht x ≤ i} := by
  refine ⟨⟨fun k hk j _ ↦ ?_⟩, fun k hk j hj ↦ ?_⟩
  · exact ⟨i, not_le.1 hk, univ, isOpen_univ, mem_univ _, fun y hy _ _ ↦ hy.not_ge⟩
  · exact ⟨j, hj, univ, isOpen_univ, mem_univ _, fun y _ hy _ ↦ hy.le.trans hk⟩

theorem continuous_snd : Continuous (snd : Plank I d c → Q) :=
  ⟨fun O hO _ hi j hj ↦ ⟨j, hj, O, hO, hi, fun _ _ _ h ↦ h⟩⟩

instance : T2Space (Plank I d c) := by
  have key : ∀ x y : Plank I d c, x < y →
      ∃ U V : Set (Plank I d c), IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V :=
    fun x y h ↦ ⟨Iic x, (Iic x)ᶜ, (isClopen_Iic x).2, (isClopen_Iic x).1.isOpen_compl,
      mem_Iic.2 le_rfl, h.not_ge, disjoint_compl_right⟩
  refine ⟨fun x y hne ↦ ?_⟩
  rcases hne.lt_or_gt with h | h
  · exact key x y h
  · obtain ⟨U, V, hU, hV, hy, hx, hd⟩ := key y x h
    exact ⟨V, U, hV, hU, hx, hy, hd.symm⟩

/-- A clopen neighbourhood contained in an open set gives a separating function. -/
theorem exists_function {C K : Set (Plank I d c)} (hC : IsClopen C) {x : Plank I d c} (hx : x ∈ C)
    {g : Plank I d c → unitInterval} (hg : Continuous g) (hgx : g x = 0)
    (hCK : ∀ y ∈ C, y ∉ K → g y = 1) :
    ∃ f : Plank I d c → unitInterval, Continuous f ∧ f x = 0 ∧ EqOn f 1 Kᶜ := by
  classical
  refine ⟨C.piecewise g fun _ ↦ 1, hg.piecewise (by simp [hC.frontier_eq]) continuous_const,
    (piecewise_eq_of_mem _ _ _ hx).trans hgx, fun z hz ↦ ?_⟩
  by_cases h : z ∈ C
  · exact (piecewise_eq_of_mem _ _ _ h).trans (hCK z h hz)
  · exact piecewise_eq_of_notMem _ _ _ h

theorem isClopen_iso (i : I) (n : ℕ) : IsClopen ({iso i n} : Set (Plank I d c)) :=
  ⟨isClosed_singleton, isOpen_iso i n⟩

omit [TopologicalSpace Q] in
/-- A limit point at the least level is isolated. -/
theorem Iic_lim_of_isMin {i : I} (h : ∀ j, ¬ j < i) :
    (Iic (lim i) : Set (Plank I d c)) = {lim i} := by
  ext x
  refine ⟨fun hx ↦ (hx : x ≤ lim i).lt_or_eq.elim (fun h' ↦ (h _ (lt_lim_iff.1 h')).elim) id, ?_⟩
  rintro rfl
  exact mem_Iic.2 le_rfl

instance [CompletelyRegularSpace Q] : CompletelyRegularSpace (Plank I d c) := by
  refine completelyRegularSpace_iff_isOpen.2 fun x K hK hx ↦ ?_
  rcases cases x with h | ⟨n, h⟩
  · rw [h] at hx ⊢
    set i := ht x
    by_cases hi : ∃ j, j < i
    · obtain ⟨j, hj⟩ := hi
      obtain ⟨b, hb, O, hO, hcO, hOK⟩ := hK i hx j hj
      obtain ⟨φ, hφ, hφ0, hφ1⟩ := completelyRegularSpace_iff_isOpen.1 ‹_› (c i) O hO hcO
      refine exists_function (C := Iic (lim i) \ {x | ht x ≤ b})
        (IsClopen.diff (isClopen_Iic _) (isClopen_ht_le b)) ⟨mem_Iic.2 le_rfl, hb.not_ge⟩
        (hφ.comp continuous_snd) hφ0 ?_
      rintro y ⟨hy, hyb⟩ hyK
      refine hφ1 fun hyO ↦ hyK ?_
      rcases lt_or_eq_of_le (mem_Iic.1 hy) with h | h
      · exact hOK y (not_le.1 hyb) (lt_lim_iff.1 h) hyO
      · exact h ▸ hx
    · push Not at hi
      refine exists_function (isClopen_Iic (lim i)) (mem_Iic.2 le_rfl) (g := fun _ ↦ 0)
        continuous_const rfl fun y hy hyK ↦ (hyK ?_).elim
      rw [Iic_lim_of_isMin fun j ↦ (hi j).not_gt] at hy
      exact (mem_singleton_iff.1 hy) ▸ hx
  · rw [h] at hx ⊢
    exact exists_function (isClopen_iso _ n) rfl (g := fun _ ↦ 0) continuous_const rfl
      fun y hy hyK ↦ (hyK (mem_singleton_iff.1 hy ▸ hx)).elim

/-- The isolated points are dense if the sequence `d` is dense. -/
theorem dense_isolated (hd : DenseRange d) : Dense {x : Plank I d c | IsOpen {x}} := by
  refine dense_iff_inter_open.2 fun W hW ⟨x, hx⟩ ↦ ?_
  rcases cases x with h | ⟨n, h⟩
  · rw [h] at hx
    set i := ht x
    by_cases hi : ∃ j, j < i
    · obtain ⟨j, hj⟩ := hi
      obtain ⟨b, hb, O, hO, hcO, hOW⟩ := hW i hx j hj
      by_cases hk : ∃ k, b < k ∧ k < i
      · obtain ⟨k, hbk, hki⟩ := hk
        obtain ⟨n, hn⟩ := hd.exists_mem_open hO ⟨_, hcO⟩
        exact ⟨iso k n, hOW _ hbk hki hn, isOpen_iso k n⟩
      · refine ⟨lim i, hx, fun k hk' j' _ ↦ ?_⟩
        have hki : k = i := congrArg ht (mem_singleton_iff.1 hk')
        exact ⟨b, hki ▸ hb, univ, isOpen_univ, mem_univ _,
          fun x h1 h2 _ ↦ (hk ⟨_, h1, hki ▸ h2⟩).elim⟩
    · push Not at hi
      have h1 : IsOpen ({lim i} : Set (Plank I d c)) := by
        rw [← Iic_lim_of_isMin fun j ↦ (hi j).not_gt]
        exact (isClopen_Iic _).2
      exact ⟨lim i, hx, h1⟩
  · exact ⟨x, hx, h ▸ isOpen_iso _ n⟩

section Selections

variable [WellFoundedLT I]

/-- The least element of a nonempty closed set. -/
noncomputable def least (F : VietorisHyperspace (Plank I d c)) : Plank I d c :=
  wellFounded_lt.min F.val F.property.2

theorem least_mem (F : VietorisHyperspace (Plank I d c)) : least F ∈ F.val :=
  wellFounded_lt.min_mem _ _

theorem least_le {F : VietorisHyperspace (Plank I d c)} {x : Plank I d c} (hx : x ∈ F.val) :
    least F ≤ x := WellFoundedLT.min_le hx

omit [WellFoundedLT I] in
theorem isOpen_subset {U : Set (Plank I d c)} (hU : IsOpen U) :
    IsOpen {F : VietorisHyperspace (Plank I d c) | F.val ⊆ U} :=
  TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨U, hU, rfl⟩)

omit [WellFoundedLT I] in
theorem isOpen_meets {U : Set (Plank I d c)} (hU : IsOpen U) :
    IsOpen {F : VietorisHyperspace (Plank I d c) | (F.val ∩ U).Nonempty} :=
  TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨U, hU, rfl⟩)

theorem continuous_least : Continuous (least : VietorisHyperspace (Plank I d c) → _) := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff_mem_nhds.2 fun F hF ↦ ?_
  have hm := isClopen_Iic (least F)
  have hU' := hU.inter hm.2
  have h1 := isOpen_subset (hU'.union hm.1.isOpen_compl)
  have h2 := isOpen_meets hU'
  refine Filter.mem_of_superset ((h1.inter h2).mem_nhds ⟨fun x hx ↦ ?_, ?_⟩) ?_
  · by_cases h : x ≤ least F
    · rw [h.antisymm (least_le hx)]
      exact Or.inl ⟨hF, mem_Iic.2 le_rfl⟩
    · exact Or.inr h
  · exact ⟨_, least_mem F, hF, mem_Iic.2 le_rfl⟩
  · rintro G ⟨hG, y, hyG, -, hy⟩
    exact ((hG (least_mem G)).resolve_right fun h ↦ h ((least_le hyG).trans hy)).1

/-- The selection which prefers the point `e` and otherwise takes the least element. -/
noncomputable def prefer (e : Plank I d c) (F : VietorisHyperspace (Plank I d c)) : Plank I d c :=
  open Classical in if e ∈ F.val then e else least F

theorem prefer_mem (e : Plank I d c) (F : VietorisHyperspace (Plank I d c)) :
    prefer e F ∈ F.val := by
  unfold prefer
  split_ifs with h
  · exact h
  · exact least_mem F

theorem continuous_prefer {e : Plank I d c} (he : IsOpen {e}) : Continuous (prefer e) := by
  classical
  have h1 : {F : VietorisHyperspace (Plank I d c) | e ∈ F.val} =
      {F | (F.val ∩ {e}).Nonempty} := by
    ext F
    simp [inter_singleton_nonempty]
  have h2 : {F : VietorisHyperspace (Plank I d c) | e ∈ F.val}ᶜ = {F | F.val ⊆ {e}ᶜ} := by
    ext F
    simp [subset_compl_singleton_iff]
  have hc : IsClopen {F : VietorisHyperspace (Plank I d c) | e ∈ F.val} := by
    refine ⟨⟨?_⟩, h1 ▸ isOpen_meets he⟩
    rw [h2]
    exact isOpen_subset isClosed_singleton.isOpen_compl
  exact Continuous.if (by simp [hc.frontier_eq]) continuous_const continuous_least

/-- The values at the whole space of the continuous selections are dense. -/
theorem dense_values (hd : DenseRange d) : Dense {x : Plank I d c |
    ∃ s : VietorisHyperspace (Plank I d c) → Plank I d c, Continuous s ∧ (∀ F, s F ∈ F.val) ∧
      ∃ h : (univ : Set (Plank I d c)).Nonempty, s ⟨univ, isClosed_univ, h⟩ = x} := by
  refine (dense_isolated hd).mono fun e he ↦ ⟨prefer e, continuous_prefer he, prefer_mem e,
    ⟨e, mem_univ e⟩, ?_⟩
  exact ite_eq_left (mem_univ e)

omit [WellFoundedLT I] in
/-- The smaller of two points is a continuous weak selection. -/
theorem hasWeakSelection : HasWeakSelection (Plank I d c) := by
  have key : ∀ (U : Set (Plank I d c)), IsOpen U → ∀ x y : Plank I d c, x ≤ y → x ∈ U →
      ∃ V W : Set (Plank I d c), IsOpen V ∧ IsOpen W ∧ x ∈ V ∧ y ∈ W ∧
        ∀ a ∈ V, ∀ b ∈ W, min a b ∈ U := by
    intro U hU x y hxy hx
    rcases hxy.lt_or_eq with h | rfl
    · refine ⟨U ∩ Iic x, (Iic x)ᶜ, hU.inter (isClopen_Iic x).2, (isClopen_Iic x).1.isOpen_compl,
        ⟨hx, mem_Iic.2 le_rfl⟩, h.not_ge, fun a ha b hb ↦ ?_⟩
      rw [min_eq_left ((show a ≤ x from ha.2).trans (not_le.1 hb).le)]
      exact ha.1
    · refine ⟨U, U, hU, hU, hx, hx, fun a ha b hb ↦ ?_⟩
      rcases min_choice a b with h | h <;> rwa [h]
  refine ⟨fun p ↦ min p.1 p.2, continuous_def.2 fun U hU ↦ isOpen_prod_iff.2 fun x y hxy ↦ ?_,
    fun x y ↦ min_comm x y, fun x y ↦ min_choice x y⟩
  have hxy' : min x y ∈ U := hxy
  rcases le_total x y with h | h
  · rw [min_eq_left h] at hxy'
    obtain ⟨V, W, hV, hW, hxV, hyW, hVW⟩ := key U hU x y h hxy'
    exact ⟨V, W, hV, hW, hxV, hyW, fun p hp ↦ hVW _ hp.1 _ hp.2⟩
  · rw [min_eq_right h] at hxy'
    obtain ⟨V, W, hV, hW, hyV, hxW, hVW⟩ := key U hU y x h hxy'
    refine ⟨W, V, hW, hV, hxW, hyV, fun p hp ↦ ?_⟩
    change min p.1 p.2 ∈ U
    rw [min_comm]
    exact hVW _ hp.2 _ hp.1

end Selections

end Plank

end TopologyByExample.OpenProblems.Resolved.OrdinalCube
