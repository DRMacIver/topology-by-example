/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallFixed.Fence

/-!
# The three layers of a small fixed-point core

A bridge from a minimum to a maximum uses at least twelve points in a
nontrivial beat-free fixed-point poset. This allows us to reduce to
three layers and prove the nine-point lower bound for such posets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FinitePoset.SmallFixed

/-! ## Both sides of an extremal bridge have at least six points

In a beat-free fixed-point poset the two pieces of an extremal bridge
cannot be small. A five-point side containing a middle point would
give a beat point. A side containing only extrema would allow a
fixed-point-free map onto two minima below two maxima.
-/

section

open Set Function

variable {P : Type*} [PartialOrder P] {x y a b : P} {C : Set P}

/-- The side of a bridge containing the lower endpoint. -/
structure Shore (a b : P) (C : Set P) : Prop where
  gap : Gap a b
  left : a ∈ C
  right : b ∉ C
  apart : ∀ x y, x ≤ y → ¬ (x = a ∧ y = b) → (x ∈ C ↔ y ∈ C)

namespace Shore

variable (s : Shore a b C)
include s

theorem dual : Shore (P := Pᵒᵈ) b a Cᶜ where
  gap := s.gap.dual
  left := s.right
  right := fun e ↦ e s.left
  apart x y e hn := not_congr (s.apart y x e fun h ↦ hn h.symm).symm

theorem downward (hy : y ∈ C) (e : x ≤ y) : x ∈ C :=
  (s.apart x y e fun k ↦ s.right (k.2 ▸ hy)).mpr hy

theorem upward (hx : x ∈ C) (ha : x ≠ a) (e : x ≤ y) : y ∈ C :=
  (s.apart x y e fun k ↦ ha k.1).mp hx

theorem lower_inside (hx : x ∈ C) : lower x ⊆ C ∩ mins P :=
  fun _ h ↦ ⟨s.downward hx h.2, h.1⟩

theorem higher_inside (hx : x ∈ C) (ha : x ≠ a) : higher x ⊆ C ∩ maxes P :=
  fun _ h ↦ ⟨s.upward hx ha h.2, h.1⟩

variable (h : Core P)
include h

theorem no_middle [Finite P] (small : C.ncard ≤ 5) (hx : x ∈ C) (k : x ∈ body P) : False := by
  have ha : x ≠ a := fun e ↦ k.1 (e.symm ▸ s.gap.left)
  have hsub : insert x (lower x ∪ higher x) ⊆ C :=
    insert_subset hx (union_subset (fun _ e ↦ (s.lower_inside hx e).1)
      fun _ e ↦ (s.higher_inside hx ha e).1)
  have he : insert x (lower x ∪ higher x) = C := by
    have hl := one_lt_ncard_iff_nontrivial.mpr (h.two_lower k.1)
    have hu := one_lt_ncard_iff_nontrivial.mpr (h.two_higher k.2)
    apply eq_of_subset_of_ncard_le hsub
    have hn : x ∉ lower x ∪ higher x := fun e ↦ e.elim (fun z ↦ k.1 z.1) (fun z ↦ k.2 z.1)
    rw [ncard_insert_of_notMem hn,
      ncard_union_eq (h.disjoint.mono (lower_sub x) (higher_sub x))]
    omega
  obtain ⟨y, hy⟩ := (h.two_higher k.2).nonempty
  apply h.bare y
  refine .inl ⟨x, hy.2.lt_of_ne (fun e ↦ k.2 (e.symm ▸ hy.1)), ?_⟩
  intro z hz
  have hz' := s.downward (s.upward hx ha hy.2) hz.le
  rw [← he] at hz'
  rcases hz' with rfl | hlow | hhigh
  · exact le_rfl
  · exact hlow.2
  exact (hhigh.1.not_lt hz).elim

theorem extremal_map {L H : Set P} (hL : L ⊆ C)
    (hl : L.Nontrivial) (hu : H.Nontrivial)
    (hall : ∀ x ∈ L, ∀ y ∈ H, x ≤ y) (ext : ∀ x ∈ C, x ∉ body P) : False := by
  classical
  obtain ⟨f, hf, hfn⟩ := exists_move hl
  obtain ⟨g, hg, hgn⟩ := exists_move hu
  let F (x : P) := if x ∈ C then if IsMax x then g x else f x else f a
  apply impossible h.fp F
  · intro x y e
    by_cases hy : y ∈ C
    · have hx := s.downward hy e.le
      have hym : IsMax y := by_contra fun hn ↦ ext _ hy ⟨not_isMin_of_lt e, hn⟩
      simp only [F, ite_eq_left hx, ite_eq_left hy, ite_eq_right (not_isMax_of_lt e),
        ite_eq_left hym]
      exact hall _ (hf x) _ (hg y)
    by_cases hx : x ∈ C
    · have ex : x = a ∧ y = b := by_contra fun hn ↦ hy ((s.apart _ _ e.le hn).mp hx)
      simp only [F, ite_eq_left hx, ite_eq_right hy, ite_eq_right (not_isMax_of_lt e)]
      exact (congrArg f ex.1).le
    simp only [F, ite_eq_right hx, ite_eq_right hy, le_refl]
  intro x
  by_cases hx : x ∈ C
  · rw [show F x = _ from ite_eq_left hx]
    split
    · exact hgn _
    exact hfn _
  intro he
  exact hx (he ▸ show F x ∈ C from by simpa [F, hx] using hL (hf a))

theorem many [Finite P] : 6 ≤ C.ncard := by
  by_contra! hl
  have small : C.ncard ≤ 5 := by omega
  have ext : ∀ x ∈ C, x ∉ body P := fun _ hx ↦ s.no_middle h small hx
  let L := C ∩ mins P
  let H := C ∩ maxes P
  have sum : L.ncard + H.ncard ≤ C.ncard := by
    have hd : Disjoint L H := h.disjoint.mono inter_subset_right inter_subset_right
    rw [← ncard_union_eq hd]
    exact ncard_le_ncard (union_subset inter_subset_left inter_subset_left)
  obtain ⟨y, hy, hn⟩ := (h.two_higher (not_isMax_of_lt s.gap.lt)).exists_ne b
  have hyC : y ∈ C := (s.apart a y hy.2 (fun k ↦ hn k.2)).mp s.left
  have hL : L.Nontrivial :=
    (h.two_lower (not_isMin_of_lt (hy.2.lt_of_ne
      fun e ↦ disjoint_left.mp h.disjoint s.gap.left (e.symm ▸ hy.1)))).mono
        (s.lower_inside hyC)
  obtain ⟨x, hx, hxa⟩ := hL.exists_ne a
  have hH : H.Nontrivial :=
    (h.two_higher (fun e ↦ disjoint_left.mp h.disjoint hx.2 e)).mono (s.higher_inside hx.1 hxa)
  have lo := one_lt_ncard_iff_nontrivial.mpr hL
  have hi := one_lt_ncard_iff_nontrivial.mpr hH
  by_cases two : L.ncard ≤ 2
  · apply s.extremal_map h inter_subset_left hL hH _ ext
    intro i h₁ j h₂
    have hj : ¬ IsMin j := fun e ↦ disjoint_left.mp h.disjoint e h₂.2
    have he : lower j = L :=
      eq_of_subset_of_ncard_le (s.lower_inside h₂.1)
        (two.trans (one_lt_ncard_iff_nontrivial.mpr (h.two_lower hj)))
    exact (show i ∈ lower j from he.symm ▸ h₁).2
  have hL' : (L \ {a}).Nontrivial := by
    rw [← one_lt_ncard_iff_nontrivial, ncard_sdiff_singleton_of_mem
      (show a ∈ L from ⟨s.left, s.gap.left⟩)]
    omega
  apply s.extremal_map h (sdiff_subset.trans inter_subset_left) hL' hH _ ext
  intro i h₁ j h₂
  have hi' : ¬ IsMax i := fun e ↦ disjoint_left.mp h.disjoint h₁.1.2 e
  have he : higher i = H :=
    eq_of_subset_of_ncard_le (s.higher_inside h₁.1.1 h₁.2)
      (le_trans (by omega : H.ncard ≤ 2) (one_lt_ncard_iff_nontrivial.mpr (h.two_higher hi')))
  exact (show j ∈ higher i from he.symm ▸ h₂).2

end Shore

/-- A beat-free fixed-point poset with an extremal cover has at least twelve elements. -/
theorem Gap.twelve [Finite P] (g : Gap a b) (h : Core P) : 12 ≤ Nat.card P := by
  obtain ⟨C, ha, hb, hs⟩ := g.separates h.fp
  have s : Shore a b C := ⟨g, ha, hb, hs⟩
  have u := s.many h
  have v := s.dual.many h.dual
  rw [← ncard_add_ncard_compl C]
  exact Nat.add_le_add u v

end

/-! ## Three layers of a small fixed-point core

With at most eleven points, every comparison from a minimum to a maximum
passes through the middle layer. That layer has at least three points.
When it has exactly three it is an antichain.
-/

section

open Set Function

variable {P : Type*} [PartialOrder P] {x y z a b : P}

/-- All minimal-to-maximal comparisons pass through intermediate points. -/
structure Layered (P : Type*) [PartialOrder P] : Prop extends Core P where
  factor : ∀ a b, IsMin a → IsMax b → a ≤ b →
    ∃ x ∈ body P, a ≤ x ∧ x ≤ b

theorem Core.layered [Finite P] (c : Core P) (h : Nat.card P ≤ 11) : Layered P := by
  refine ⟨c, fun a b ha hb he ↦ ?_⟩
  by_contra hn
  have hab : a < b := he.lt_of_ne fun e ↦ disjoint_left.mp c.disjoint ha (e.symm ▸ hb)
  have g : Gap a b :=
    ⟨ha, hb, hab, fun x hx hy ↦ hn ⟨x, body_of_between hx hy, hx.le, hy.le⟩⟩
  have := g.twelve c
  omega

namespace Layered

variable (s : Layered P)
include s

theorem dual : Layered Pᵒᵈ := by
  refine ⟨s.toCore.dual, fun a b ha hb e ↦ ?_⟩
  obtain ⟨x, hx, h₁, h₂⟩ := s.factor _ _ hb ha e
  exact ⟨x, ⟨hx.2, hx.1⟩, h₂, h₁⟩

theorem body_above [Finite P] (ha : IsMin a) : ∃ x ∈ body P, a ≤ x := by
  have hn : ¬ IsMax a := fun e ↦ disjoint_left.mp s.disjoint ha e
  obtain ⟨b, hb⟩ := (s.two_higher hn).nonempty
  obtain ⟨x, hx, hax, -⟩ := s.factor _ _ ha hb.1 hb.2
  exact ⟨x, hx, hax⟩

theorem body_below [Finite P] (ha : IsMax a) : ∃ x ∈ body P, x ≤ a := by
  obtain ⟨x, hx, he⟩ := s.dual.body_above ha
  exact ⟨x, ⟨hx.2, hx.1⟩, he⟩

theorem escape (ha : IsMin a) (hx : x ∈ body P) (hax : a ≤ x) :
    ∃ y ∈ body P, a ≤ y ∧ ¬ x ≤ y := by
  by_contra! hn
  refine s.bare a (.inr ⟨x, hax.lt_of_ne (fun e ↦ hx.1 (e ▸ ha)), ?_⟩)
  intro y hy
  by_cases hmax : IsMax y
  · obtain ⟨z, hz, h₁, h₂⟩ := s.factor _ _ ha hmax hy.le
    exact (hn _ hz h₁).trans h₂
  exact hn y ⟨not_isMin_of_lt hy, hmax⟩ hy.le

theorem two_branches [Finite P] (ha : IsMin a) : (body P ∩ Ici a).Nontrivial := by
  obtain ⟨x, hx, h₁⟩ := s.body_above ha
  obtain ⟨y, hy, h₂, hn⟩ := s.escape ha hx h₁
  exact ⟨x, ⟨hx, h₁⟩, y, ⟨hy, h₂⟩, fun e ↦ hn e.le⟩

theorem two_stems [Finite P] (ha : IsMax a) : (body P ∩ Iic a).Nontrivial := by
  have h := s.dual.two_branches ha
  rw [dual_body_eq] at h
  exact h

/-- To construct a monotone map, compare within the middle layer and between adjacent layers. -/
theorem obstruction (f g j : P → P) (hf : ∀ x, IsMin x → f x ≠ x)
    (hg : ∀ x ∈ body P, g x ≠ x) (hj : ∀ x, IsMax x → j x ≠ x)
    (hfg : ∀ a x, IsMin a → x ∈ body P → a ≤ x → f a ≤ g x)
    (hgg : ∀ x y, x ∈ body P → y ∈ body P → x ≤ y → g x ≤ g y)
    (hgj : ∀ x b, x ∈ body P → IsMax b → x ≤ b → g x ≤ j b) : False := by
  classical
  let F (x : P) := if IsMin x then f x else if IsMax x then j x else g x
  have l {x : P} (h : IsMin x) : F x = f x := ite_eq_left h
  have m {x : P} (h : x ∈ body P) : F x = g x := by
    simp only [F, ite_eq_right h.1, ite_eq_right h.2]
  have u {x : P} (h : IsMax x) : F x = j x := by
    have hn : ¬ IsMin x := fun e ↦ disjoint_left.mp s.disjoint e h
    simp only [F, ite_eq_right hn, ite_eq_left h]
  apply impossible s.fp F
  · intro x y h
    by_cases hx : IsMin x
    · rw [l hx]
      by_cases hy : IsMax y
      · obtain ⟨z, hz, h₁, h₂⟩ := s.factor _ _ hx hy h.le
        rw [u hy]
        exact (hfg _ _ hx hz h₁).trans (hgj _ _ hz hy h₂)
      have hm : y ∈ body P := ⟨not_isMin_of_lt h, hy⟩
      rw [m hm]
      exact hfg _ _ hx hm h.le
    have hm : x ∈ body P := ⟨hx, not_isMax_of_lt h⟩
    rw [m hm]
    by_cases hy : IsMax y
    · rw [u hy]
      exact hgj _ _ hm hy h.le
    have hn : y ∈ body P := ⟨not_isMin_of_lt h, hy⟩
    rw [m hn]
    exact hgg _ _ hm hn h.le
  intro x
  rcases cases_points x with e|e|e
  · rw [l e]
    exact hf _ e
  · rw [u e]
    exact hj _ e
  rw [m e]
  exact hg _ e

theorem two_targets (hl : (lower x ∩ lower y).Nontrivial)
    (hu : (higher x ∩ higher y).Nontrivial)
    (g : P → P) (hg : ∀ z ∈ body P, (g z = x ∨ g z = y) ∧ g z ≠ z)
    (hm : ∀ a b, a ∈ body P → b ∈ body P → a ≤ b → g a ≤ g b) : False := by
  obtain ⟨f, hf, hn⟩ := exists_move hl
  obtain ⟨j, hj, he⟩ := exists_move hu
  apply s.obstruction f g j (fun a _ ↦ hn a) (fun z h ↦ (hg _ h).2) (fun b _ ↦ he b) _ hm
  · intro z b hz _ _
    rcases (hg _ hz).1 with e|e
    · exact e.le.trans (hj b).1.2
    exact e.le.trans (hj b).2.2
  intro a z _ hz _
  rcases (hg _ hz).1 with e|e
  · exact (hf a).1.2.trans e.ge
  exact (hf a).2.2.trans e.ge

theorem antichain [Finite P] (hc : (body P).ncard ≤ 3)
    (hx : x ∈ body P) (hy : y ∈ body P) (h : x ≤ y) : x = y := by
  classical
  by_contra hxy
  obtain ⟨a, ha⟩ := (s.two_lower hx.1).nonempty
  obtain ⟨z, hz, -, hxz⟩ := s.escape ha.1 hx ha.2
  have neq : z ≠ y := fun e ↦ hxz (h.trans e.ge)
  have neq' : z ≠ x := fun e ↦ hxz e.ge
  have cover : ({z, x, y} : Set P) = body P := by
    apply eq_of_subset_of_ncard_le
      (insert_subset hz (insert_subset hx (singleton_subset_iff.mpr hy)))
    rw [ncard_insert_of_notMem (show z ∉ ({x, y} : Set P) from by simp [neq', neq]),
      ncard_pair hxy]
    exact hc
  have cases (w : P) (hw : w ∈ body P) : w = z ∨ w = x ∨ w = y := by
    rwa [← cover, mem_insert_iff, mem_insert_iff, mem_singleton_iff] at hw
  have left : lower x ⊆ lower z := by
    intro i hi
    obtain ⟨w, hw, he, hn⟩ := s.escape hi.1 hx hi.2
    rcases cases w hw with rfl|rfl|rfl
    · exact ⟨hi.1, he⟩
    · exact (hn le_rfl).elim
    exact (hn h).elim
  have right (i : P) (hi : i ∈ higher y) : z ≤ i ∧ ¬ z ≤ y := by
    obtain ⟨w, hw, he, hn⟩ := s.dual.escape (x := OrderDual.toDual y)
      (a := OrderDual.toDual i) hi.1 ⟨hy.2, hy.1⟩ hi.2
    have hw' : w ∈ body P := ⟨hw.2, hw.1⟩
    rcases cases w hw' with rfl|rfl|rfl
    · exact ⟨he, hn⟩
    · exact (hn h).elim
    exact (hn le_rfl).elim
  obtain ⟨b, hb⟩ := (s.two_higher hy.2).nonempty
  have hzy := (right b hb).2
  have hl := (s.two_lower hx.1).mono (subset_inter (Subset.rfl) left)
  have hh : higher y ⊆ higher x ∩ higher z :=
    fun i hi ↦ ⟨⟨hi.1, h.trans hi.2⟩, hi.1, (right i hi).1⟩
  apply s.two_targets hl ((s.two_higher hy.2).mono hh) (fun w ↦ if w = z then x else z)
  · intro w _
    split
    · exact ⟨Or.inl rfl, by subst w; exact neq'.symm⟩
    exact ⟨Or.inr rfl, Ne.symm (by assumption)⟩
  intro u v hu hv huv
  by_cases h₁ : u = z
  · have h₂ : v = z := (cases v hv).resolve_right fun k ↦ hzy (h₁.ge.trans
      (huv.trans (k.elim (fun e ↦ e.le.trans h) Eq.le)))
    rw [h₁, h₂]
  have h₂ : v ≠ z := fun k ↦ hxz (((cases u hu).resolve_left h₁).elim
    (fun e ↦ e.ge.trans (huv.trans k.le)) (fun e ↦ h.trans (e.ge.trans (huv.trans k.le))))
  rw [ite_eq_right h₁, ite_eq_right h₂]

theorem no_square [Finite P] (hc : (body P).ncard ≤ 3) (hn : x ≠ y)
    (hl : (lower x ∩ lower y).Nontrivial) (hu : (higher x ∩ higher y).Nontrivial) : False := by
  classical
  apply s.two_targets hl hu (fun w ↦ if w = x then y else x)
  · intro w _
    split
    · exact ⟨Or.inr rfl, by subst w; exact hn.symm⟩
    exact ⟨Or.inl rfl, Ne.symm (by assumption)⟩
  intro u v hu hv e
  rw [s.antichain hc hu hv e]

theorem three [Finite P] : 3 ≤ (body P).ncard := by
  by_contra! hc
  obtain ⟨a, ha⟩ := s.two_mins.nonempty
  obtain ⟨x, hx, y, hy, hn⟩ := s.two_branches ha
  have sub (l : P) (hl : IsMin l) : body P ∩ Ici l = body P :=
    eq_of_subset_of_ncard_le inter_subset_left
      ((show (body P).ncard ≤ 2 by omega).trans
        (one_lt_ncard_iff_nontrivial.mpr (s.two_branches hl)))
  have sub' (b : P) (hb : IsMax b) : body P ∩ Iic b = body P :=
    eq_of_subset_of_ncard_le inter_subset_left
      ((show (body P).ncard ≤ 2 by omega).trans
        (one_lt_ncard_iff_nontrivial.mpr (s.two_stems hb)))
  apply s.no_square hc.le hn
  · refine s.two_mins.mono fun l hl ↦ ?_
    have he := sub l hl
    exact ⟨⟨hl, ((he.symm ▸ hx.1) : x ∈ body P ∩ Ici l).2⟩,
      hl, ((he.symm ▸ hy.1) : y ∈ body P ∩ Ici l).2⟩
  refine s.two_maxes.mono fun b hb ↦ ?_
  have he := sub' b hb
  exact ⟨⟨hb, ((he.symm ▸ hx.1) : x ∈ body P ∩ Iic b).2⟩,
    hb, ((he.symm ▸ hy.1) : y ∈ body P ∩ Iic b).2⟩

end Layered

end

/-! ## The nine-point threshold for nontrivial cores

Iteratively removing a bottom or top two-point antichain reduces to a
core having at least three points in each of its three layers.
-/

section

open Set Function

variable {P : Type*} [PartialOrder P] [Finite P]

namespace Core

theorem drop_count (hc : (mins P).ncard = 2) :
    2 + Nat.card ↥((mins P)ᶜ : Set P) = Nat.card P := by
  rw [Nat.card_coe_set_eq, ← hc]
  exact ncard_add_ncard_compl _

/-- No nontrivial beat-free fixed-point poset has fewer than nine elements. -/
theorem nine {P : Type*} [PartialOrder P] [Finite P] (s : Core P) : 9 ≤ Nat.card P := by
  by_contra! hn
  have h₁ := one_lt_ncard_iff_nontrivial.mpr s.two_mins
  have h₂ := one_lt_ncard_iff_nontrivial.mpr s.two_maxes
  have h₃ := (s.layered (by omega)).three
  have h := s.layers
  by_cases hl : (mins P).ncard = 2
  · have hd := drop_count hl
    have ih := nine (s.drop_mins hl)
    omega
  have hu : (mins Pᵒᵈ).ncard = 2 := show (maxes P).ncard = 2 by omega
  have hd := drop_count hu
  have ih := nine (s.dual.drop_mins hu)
  change 2 + _ = Nat.card P at hd
  omega
termination_by Nat.card P
decreasing_by
  · omega
  · change 2 + _ = Nat.card P at hd
    omega

theorem three_mins (s : Core P) (hc : Nat.card P ≤ 10) : 3 ≤ (mins P).ncard := by
  have lo := one_lt_ncard_iff_nontrivial.mpr s.two_mins
  by_contra! hn
  have h : (mins P).ncard = 2 := by omega
  have hd := drop_count h
  have ig := (s.drop_mins h).nine
  omega

theorem three_maxes (s : Core P) (hc : Nat.card P ≤ 10) : 3 ≤ (maxes P).ncard :=
  s.dual.three_mins hc

theorem equal_sizes (s : Core P) (hc : Nat.card P ≤ 9) :
    (mins P).ncard = 3 ∧ (maxes P).ncard = 3 ∧ (body P).ncard = 3 := by
  have := s.three_mins (by omega)
  have := s.three_maxes (by omega)
  have := (s.layered (by omega)).three
  have := s.layers
  omega

end Core

end

end TopologyByExample.FinitePoset.SmallFixed
