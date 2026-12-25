/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.Separation.Regular
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Partitions of the square

* Disjoint closed subsets of the unit square are separated by a finite union of boxes, whose
  sides avoid finitely many prescribed lines. Near every point `d`, such a set contains all or none
  of the points of each open quadrant with vertex `d`.
* There is a cover of the square by three open sets with the following property: if three pairwise
  disjoint open sets are contained in the respective members of the cover, and their union is
  dense, then their closures have a common point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter unitInterval

namespace TopologyByExample.OpenProblems.Resolved.SquareCuts

/-- The unit square. -/
abbrev Sq : Type := I × I

/-- The points strictly to one side of a number. -/
def side (d : I) (b : Bool) : Set I := {t | if b then d < t else t < d}

/-- The open quadrants with vertex `d`. -/
def quad (d : Sq) (q : Bool × Bool) : Set Sq := side d.1 q.1 ×ˢ side d.2 q.2

/-- Near every point, the set contains all or none of the points of each open quadrant. -/
def Tame (J : Set Sq) : Prop := ∀ d q, ∃ l : Prop, ∀ᶠ x in 𝓝 d, x ∈ quad d q → (x ∈ J ↔ l)

theorem Tame.union {J J' : Set Sq} (h : Tame J) (h' : Tame J') : Tame (J ∪ J') := by
  intro d q
  obtain ⟨l, hl⟩ := h d q
  obtain ⟨l', hl'⟩ := h' d q
  refine ⟨l ∨ l', ?_⟩
  filter_upwards [hl, hl'] with x hx hx' hq
  exact or_congr (hx hq) (hx' hq)

theorem Tame.inter {J J' : Set Sq} (h : Tame J) (h' : Tame J') : Tame (J ∩ J') := by
  intro d q
  obtain ⟨l, hl⟩ := h d q
  obtain ⟨l', hl'⟩ := h' d q
  refine ⟨l ∧ l', ?_⟩
  filter_upwards [hl, hl'] with x hx hx' hq
  exact and_congr (hx hq) (hx' hq)

/-- On each side of `d`, a closed ray is near `d` everything or nothing. -/
theorem tame_line (d : I) (b : Bool) (a : ℝ) :
    (∃ l : Prop, ∀ᶠ t in 𝓝 d, t ∈ side d b → (a ≤ (t : ℝ) ↔ l)) ∧
      ∃ l : Prop, ∀ᶠ t in 𝓝 d, t ∈ side d b → ((t : ℝ) ≤ a ↔ l) := by
  have hc : Continuous ((↑) : I → ℝ) := continuous_subtypeVal
  rcases lt_trichotomy a d with h | h | h
  · have h1 := (isOpen_lt continuous_const hc).mem_nhds (show a < (d : ℝ) from h)
    exact ⟨⟨True, by filter_upwards [h1] with t ht _ using iff_true_intro (le_of_lt ht)⟩,
      False, by filter_upwards [h1] with t ht _ using iff_false_intro (not_le.2 ht)⟩
  · subst h
    cases b
    · refine ⟨⟨False, .of_forall fun t ht ↦ iff_false_intro (not_le.2 ht)⟩,
        True, .of_forall fun t ht ↦ iff_true_intro (le_of_lt ht)⟩
    · refine ⟨⟨True, .of_forall fun t ht ↦ iff_true_intro (le_of_lt ht)⟩,
        False, .of_forall fun t ht ↦ iff_false_intro (not_le.2 ht)⟩
  · have h1 := (isOpen_lt hc continuous_const).mem_nhds (show (d : ℝ) < a from h)
    exact ⟨⟨False, by filter_upwards [h1] with t ht _ using iff_false_intro (not_le.2 ht)⟩,
      True, by filter_upwards [h1] with t ht _ using iff_true_intro (le_of_lt ht)⟩

/-- A closed box. -/
def box (a b c e : ℝ) : Set Sq := {x | (x.1 : ℝ) ∈ Icc a b ∧ (x.2 : ℝ) ∈ Icc c e}

theorem tame_box (a b c e : ℝ) : Tame (box a b c e) := by
  have h1 : ∀ s : Set I, (∀ d b, ∃ l : Prop, ∀ᶠ t in 𝓝 d, t ∈ side d b → (t ∈ s ↔ l)) →
      Tame {x | x.1 ∈ s} ∧ Tame {x | x.2 ∈ s} := by
    refine fun s hs ↦ ⟨fun d q ↦ ?_, fun d q ↦ ?_⟩
    · obtain ⟨l, hl⟩ := hs d.1 q.1
      exact ⟨l, (continuous_fst.tendsto d).eventually hl |>.mono fun x hx hq ↦ hx hq.1⟩
    · obtain ⟨l, hl⟩ := hs d.2 q.2
      exact ⟨l, (continuous_snd.tendsto d).eventually hl |>.mono fun x hx hq ↦ hx hq.2⟩
  have h2 := fun a ↦ h1 {t | a ≤ (t : ℝ)} fun d b ↦ (tame_line d b a).1
  have h3 := fun a ↦ h1 {t | (t : ℝ) ≤ a} fun d b ↦ (tame_line d b a).2
  exact ((h2 a).1.inter (h3 b).1).inter ((h2 c).2.inter (h3 e).2)

theorem isClosed_box (a b c e : ℝ) : IsClosed (box a b c e) :=
  (isClosed_Icc.preimage (by fun_prop : Continuous fun x : Sq ↦ (x.1 : ℝ))).inter
    (isClosed_Icc.preimage (by fun_prop : Continuous fun x : Sq ↦ (x.2 : ℝ)))

/-- The union of finitely many horizontal and vertical lines. -/
def grid (F G : Set ℝ) : Set Sq := {x | (x.1 : ℝ) ∈ F ∨ (x.2 : ℝ) ∈ G}

/-- Disjoint closed sets are separated by a finite union of boxes with sides off given lines. -/
theorem exists_tame {A C : Set Sq} (hA : IsClosed A) (hC : IsClosed C) (hAC : Disjoint A C)
    {F G : Set ℝ} (hF : F.Finite) (hG : G.Finite) :
    ∃ (J : Set Sq) (F' G' : Set ℝ), IsClosed J ∧ A ⊆ interior J ∧ Disjoint J C ∧ Tame J ∧
      F'.Finite ∧ G'.Finite ∧ Disjoint F F' ∧ Disjoint G G' ∧ frontier J ⊆ grid F' G' := by
  refine hA.isCompact.induction_on (p := fun K ↦ ∃ (J : Set Sq) (F' G' : Set ℝ), IsClosed J ∧
    K ⊆ interior J ∧ Disjoint J C ∧ Tame J ∧ F'.Finite ∧ G'.Finite ∧ Disjoint F F' ∧
      Disjoint G G' ∧ frontier J ⊆ grid F' G') ?_ ?_ ?_ ?_
  · exact ⟨∅, ∅, ∅, isClosed_empty, empty_subset _, empty_disjoint _,
      fun d q ↦ ⟨False, .of_forall fun _ _ ↦ Iff.rfl⟩, finite_empty, finite_empty,
      disjoint_empty _, disjoint_empty _, by simp⟩
  · rintro s t hst ⟨J, F', G', hJ, h, h'⟩
    exact ⟨J, F', G', hJ, hst.trans h, h'⟩
  · rintro s t ⟨J, F₁, G₁, hJ, hs, hJC, ht₁, hF₁, hG₁, hFF₁, hGG₁, hf₁⟩
      ⟨J', F₂, G₂, hJ', ht, hJC', ht₂, hF₂, hG₂, hFF₂, hGG₂, hf₂⟩
    refine ⟨J ∪ J', F₁ ∪ F₂, G₁ ∪ G₂, hJ.union hJ', union_subset
      (hs.trans (interior_mono subset_union_left)) (ht.trans (interior_mono subset_union_right)),
      hJC.union_left hJC', ht₁.union ht₂, hF₁.union hF₂, hG₁.union hG₂,
      hFF₁.union_right hFF₂, hGG₁.union_right hGG₂, fun x hx ↦ ?_⟩
    rcases frontier_union_subset _ _ hx with h | h
    · exact (hf₁ h.1).imp Or.inl Or.inl
    · exact (hf₂ h.2).imp Or.inr Or.inr
  · intro x hx
    obtain ⟨O, V, hO, hxO, hV, hxV, hOV⟩ := mem_nhds_prod_iff'.1
      (hC.isOpen_compl.mem_nhds (disjoint_left.1 hAC hx))
    have key : ∀ (F : Set ℝ) (O : Set I) (x : I), F.Finite → IsOpen O → x ∈ O →
        ∃ a b : ℝ, a < x ∧ (x : ℝ) < b ∧ a ∉ F ∧ b ∉ F ∧ ∀ t : I, (t : ℝ) ∈ Icc a b → t ∈ O := by
      intro F O x hF hO hx
      obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hO
      obtain ⟨a, b, hab, hs⟩ := mem_nhds_iff_exists_Ioo_subset.1 (hW.mem_nhds hx)
      obtain ⟨a', ha', haF⟩ := (Ioo_infinite hab.1).exists_notMem_finite hF
      obtain ⟨b', hb', hbF⟩ := (Ioo_infinite hab.2).exists_notMem_finite hF
      exact ⟨a', b', ha'.2, hb'.1, haF, hbF, fun t ht ↦
        hs ⟨ha'.1.trans_le ht.1, ht.2.trans_lt hb'.2⟩⟩
    obtain ⟨a, b, hax, hxb, haF, hbF, hab⟩ := key F O x.1 hF hO hxO
    obtain ⟨c, e, hcx, hxe, hcG, heG, hce⟩ := key G V x.2 hG hV hxV
    let W : Set Sq := {y | (y.1 : ℝ) ∈ Ioo a b ∧ (y.2 : ℝ) ∈ Ioo c e}
    have hW : IsOpen W :=
      (isOpen_Ioo.preimage (by fun_prop : Continuous fun x : Sq ↦ (x.1 : ℝ))).inter
        (isOpen_Ioo.preimage (by fun_prop : Continuous fun x : Sq ↦ (x.2 : ℝ)))
    have hWb : W ⊆ interior (box a b c e) := interior_maximal
      (fun y hy ↦ ⟨Ioo_subset_Icc_self hy.1, Ioo_subset_Icc_self hy.2⟩) hW
    refine ⟨W, mem_nhdsWithin_of_mem_nhds (hW.mem_nhds ⟨⟨hax, hxb⟩, hcx, hxe⟩), box a b c e, {a, b},
      {c, e}, isClosed_box _ _ _ _, hWb, ?_, tame_box _ _ _ _, toFinite _, toFinite _, ?_, ?_, ?_⟩
    · exact disjoint_left.2 fun y hy ↦ hOV ⟨hab _ hy.1, hce _ hy.2⟩
    · rw [disjoint_right]
      rintro _ (rfl | rfl) <;> assumption
    · rw [disjoint_right]
      rintro _ (rfl | rfl) <;> assumption
    · rintro y ⟨hy, hy'⟩
      rw [(isClosed_box a b c e).closure_eq] at hy
      by_contra h
      have h : ¬ (((y.1 : ℝ) = a ∨ (y.1 : ℝ) = b) ∨ ((y.2 : ℝ) = c ∨ (y.2 : ℝ) = e)) := h
      push Not at h
      exact hy' (hWb ⟨⟨hy.1.1.lt_of_ne' h.1.1, hy.1.2.lt_of_ne h.1.2⟩,
        hy.2.1.lt_of_ne' h.2.1, hy.2.2.lt_of_ne h.2.2⟩)

theorem finite_grid_inter {F G F' G' : Set ℝ} (hF : F.Finite) (hG : G.Finite) (hF' : F'.Finite)
    (hG' : G'.Finite) (h : Disjoint F F') (h' : Disjoint G G') :
    (grid F G ∩ grid F' G').Finite := by
  have hi : Function.Injective fun x : Sq ↦ ((x.1 : ℝ), (x.2 : ℝ)) := fun x y h ↦
    Prod.ext (Subtype.ext (congrArg Prod.fst h)) (Subtype.ext (congrArg Prod.snd h))
  refine (((hF.prod hG').union (hF'.prod hG)).preimage hi.injOn).subset ?_
  rintro x ⟨h1 | h1, h2 | h2⟩
  · exact (disjoint_left.1 h h1 h2).elim
  · exact Or.inl ⟨h1, h2⟩
  · exact Or.inr ⟨h2, h1⟩
  · exact (disjoint_left.1 h' h1 h2).elim

/-! ### Triple points -/

/-- The cover of the square by three open sets. -/
def cover : Fin 3 → Set Sq
  | 0 => {x | (x.1 : ℝ) < 2 / 3}
  | 1 => {x | 1 / 3 < (x.1 : ℝ) ∧ (x.2 : ℝ) < 2 / 3}
  | 2 => {x | 1 / 3 < (x.1 : ℝ) ∧ 1 / 3 < (x.2 : ℝ)}

theorem isOpen_cover (i : Fin 3) : IsOpen (cover i) := by
  have h1 : Continuous fun x : Sq ↦ (x.1 : ℝ) := by fun_prop
  have h2 : Continuous fun x : Sq ↦ (x.2 : ℝ) := by fun_prop
  fin_cases i
  · exact isOpen_lt h1 continuous_const
  · exact (isOpen_lt continuous_const h1).inter (isOpen_lt h2 continuous_const)
  · exact (isOpen_lt continuous_const h1).inter (isOpen_lt continuous_const h2)

theorem iUnion_cover (x : Sq) : ∃ i, x ∈ cover i := by
  by_cases h : (x.1 : ℝ) < 2 / 3
  · exact ⟨0, h⟩
  · by_cases h' : (x.2 : ℝ) < 2 / 3
    · exact ⟨1, by linarith, h'⟩
    · exact ⟨2, by linarith, by linarith⟩

/-- Closed sets covering the square whose members are slightly larger than those of the cover have
a common point. -/
theorem exists_triple {C : Fin 3 → Set Sq} (hC : ∀ i, IsClosed (C i)) (hu : ∀ x, ∃ i, x ∈ C i)
    (hs : ∀ i, C i ⊆ closure (cover i)) : ∃ d, ∀ i, d ∈ C i := by
  have h1 : Continuous fun x : Sq ↦ (x.1 : ℝ) := by fun_prop
  have h2 : Continuous fun x : Sq ↦ (x.2 : ℝ) := by fun_prop
  have h₀ : ∀ x ∈ C 0, (x.1 : ℝ) ≤ 2 / 3 := fun x hx ↦
    closure_minimal (fun y hy ↦ le_of_lt hy) (isClosed_le h1 continuous_const) (hs 0 hx)
  have h₁ : ∀ x ∈ C 1, 1 / 3 ≤ (x.1 : ℝ) ∧ (x.2 : ℝ) ≤ 2 / 3 := fun x hx ↦
    closure_minimal (s := cover 1)
      (t := {x | 1 / 3 ≤ (x.1 : ℝ)} ∩ {x | (x.2 : ℝ) ≤ 2 / 3})
      (fun y hy ↦ ⟨le_of_lt hy.1, le_of_lt hy.2⟩)
      ((isClosed_le continuous_const h1).inter (isClosed_le h2 continuous_const)) (hs 1 hx)
  have h₂ : ∀ x ∈ C 2, 1 / 3 ≤ (x.1 : ℝ) ∧ 1 / 3 ≤ (x.2 : ℝ) := fun x hx ↦
    closure_minimal (s := cover 2)
      (t := {x | 1 / 3 ≤ (x.1 : ℝ)} ∩ {x | 1 / 3 ≤ (x.2 : ℝ)})
      (fun y hy ↦ ⟨le_of_lt hy.1, le_of_lt hy.2⟩)
      ((isClosed_le continuous_const h1).inter (isClosed_le continuous_const h2)) (hs 2 hx)
  by_contra hd
  push Not at hd
  have hd : ∀ x, x ∈ C 0 → x ∈ C 1 → x ∉ C 2 := fun x h h' h'' ↦ by
    obtain ⟨i, hi⟩ := hd x
    fin_cases i
    exacts [hi h, hi h', hi h'']
  have hdisj : Disjoint (C 0 ∩ C 1 ∪ {x | (x.2 : ℝ) = 0}) (C 0 ∩ C 2 ∪ {x | (x.2 : ℝ) = 1}) := by
    rw [disjoint_left]
    rintro x (hx | hx) (hx' | hx')
    · exact hd x hx.1 hx.2 hx'.2
    · have := (h₁ x hx.2).2
      rw [show (x.2 : ℝ) = 1 from hx'] at this
      norm_num at this
    · have := (h₂ x hx'.2).2
      rw [show (x.2 : ℝ) = 0 from hx] at this
      norm_num at this
    · exact zero_ne_one ((show (x.2 : ℝ) = 0 from hx).symm.trans hx')
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed
    (((hC 0).inter (hC 1)).union (isClosed_eq h2 continuous_const))
    (((hC 0).inter (hC 2)).union (isClosed_eq h2 continuous_const)) hdisj
  let e : (Fin 2 → I) → Sq := fun x ↦ (x 0, x 1)
  have he : Continuous e := by fun_prop
  let M : Set Sq := C 0 ∩ (C 1 ∪ C 2)
  have hM : IsClosed M := (hC 0).inter ((hC 1).union (hC 2))
  let L : Fin 2 → Set (Fin 2 → I) := ![e ⁻¹' M, {x | f (e x) = 1 / 2}]
  obtain ⟨x, hx⟩ := PolishSpaces.cube_partition_nonempty_iInter 2 L fun i ↦ by
    fin_cases i
    · refine ⟨hM.preimage he, e ⁻¹' (C 1 ∪ C 2)ᶜ, e ⁻¹' (C 0)ᶜ,
        ((hC 1).union (hC 2)).isOpen_compl.preimage he, (hC 0).isOpen_compl.preimage he, ?_, ?_,
        ?_, ?_⟩
      · rw [disjoint_left]
        intro x hx hx'
        obtain ⟨i, hi⟩ := hu (e x)
        fin_cases i
        exacts [hx' hi, hx (Or.inl hi), hx (Or.inr hi)]
      · intro x hx hx'
        have hx : x 0 = 0 := hx
        have h3 : (1 / 3 : ℝ) ≤ (x 0 : ℝ) := hx'.elim (fun h ↦ (h₁ _ h).1) fun h ↦ (h₂ _ h).1
        rw [hx] at h3
        norm_num at h3
      · intro x hx hx'
        have hx : x 0 = 1 := hx
        have h3 : (x 0 : ℝ) ≤ 2 / 3 := h₀ _ hx'
        rw [hx] at h3
        norm_num at h3
      · ext x
        change (¬ _ ∨ ¬ _) ↔ ¬ (_ ∧ _)
        rw [or_comm, not_and_or]
    · have hfe : Continuous fun x ↦ f (e x) := f.continuous.comp he
      refine ⟨isClosed_eq hfe continuous_const, {x | f (e x) < 1 / 2}, {x | 1 / 2 < f (e x)},
        isOpen_lt hfe continuous_const, isOpen_lt continuous_const hfe, ?_, ?_, ?_, ?_⟩
      · exact disjoint_left.2 fun x hx hx' ↦
          lt_asymm (show f (e x) < 1 / 2 from hx) hx'
      · intro x hx
        have hx : x 1 = 0 := hx
        have h3 : f (e x) = 0 := hf0 (Or.inr (show ((x 1 : I) : ℝ) = 0 by rw [hx]; rfl))
        change f (e x) < 1 / 2
        rw [h3]
        norm_num
      · intro x hx
        have hx : x 1 = 1 := hx
        have h3 : f (e x) = 1 := hf1 (Or.inr (show ((x 1 : I) : ℝ) = 1 by rw [hx]; rfl))
        change 1 / 2 < f (e x)
        rw [h3]
        norm_num
      · ext x
        exact lt_or_lt_iff_ne (a := f (e x)) (b := 1 / 2)
  have hx0 : e x ∈ M := mem_iInter.1 hx 0
  have hx1 : f (e x) = 1 / 2 := mem_iInter.1 hx 1
  rcases hx0.2 with h | h
  · have : f (e x) = 0 := hf0 (Or.inl ⟨hx0.1, h⟩)
    norm_num [this] at hx1
  · have : f (e x) = 1 := hf1 (Or.inl ⟨hx0.1, h⟩)
    norm_num [this] at hx1

end TopologyByExample.OpenProblems.Resolved.SquareCuts
