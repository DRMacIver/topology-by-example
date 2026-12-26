/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.LongTrees
public import TopologyByExample.OpenProblems.Resolved.PointGame
public import Mathlib.Order.Sum.Order
import TopologyByExample.Spaces.RudinPart03

/-!
# Many innings are needed on the tree of coherent ladders

Suppose that a space contains `k + 1` disjoint open copies of the tree of height `ν`. We show that
the first player of the point-open game cannot cover them in `ω · ν + k` innings. Given a strategy
for this player, there is a closed unbounded set `C` such that the second player can answer along a
guessing ladder with values in `C` in such a way that its set of values is not covered in any of the
copies during the first `ω · ν` innings.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Order

namespace TopologyByExample.OpenProblems.Resolved.LongTreeLower

open LongLadders LongTrees PointGame

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- The countable ordinals have a least element. -/
noncomputable local instance : OrderBot Ω₁ := WellFoundedLT.toOrderBot Ω₁

variable {S : Ladders} {ν : Ω₁}

/-- The answer to the pick `y` along the branch `w`: the common part of `w` and `y` is extended, but
not by the next element of `w`. -/
private def ans (S : Ladders) (ν : Ω₁) (w : Set Ω₁) (y : Set Ω₁) : Set (Pt S ν) :=
  {x | ∃ a ∈ w, ¬ Init (w ∩ Iic a) y ∧ (∀ a' ∈ w, a' < a → Init (w ∩ Iic a') y) ∧
    Init (w ∩ Iio a) x.val ∧ ¬ Init (w ∩ Iic a) x.val}

private theorem isOpen_ans (w y : Set Ω₁) : IsOpen (ans S ν w y) := by
  have h : ans S ν w y = ⋃ a ∈ {a | a ∈ w ∧ ¬ Init (w ∩ Iic a) y ∧
      ∀ a' ∈ w, a' < a → Init (w ∩ Iic a') y}, cone S ν (w ∩ Iio a) ∩ (cone S ν (w ∩ Iic a))ᶜ := by
    ext x
    simp only [mem_iUnion]
    constructor
    · rintro ⟨a, h1, h2, h3, h4⟩
      exact ⟨a, ⟨h1, h2, h3⟩, h4⟩
    · rintro ⟨a, ⟨h1, h2, h3⟩, h4⟩
      exact ⟨a, h1, h2, h3, h4⟩
  rw [h]
  exact isOpen_biUnion fun a _ ↦ (isOpen_cone ν _).inter (isOpen_compl_cone ν _)

private theorem mem_ans {w : Set Ω₁} {y : Pt S ν} {a : Ω₁} (ha : a ∈ w) (hay : a ∉ y.val) :
    y ∈ ans S ν w y.val := by
  obtain ⟨b, ⟨hb, hby⟩, hmin⟩ := WellFounded.has_min
    (wellFounded_lt : WellFounded ((· < ·) : Ω₁ → Ω₁ → Prop))
    {b | b ∈ w ∧ ¬ Init (w ∩ Iic b) y.val} ⟨a, ha, fun h ↦ hay (h.1 ⟨ha, mem_Iic.2 le_rfl⟩)⟩
  have h1 (b') (hb' : b' ∈ w) (hlt : b' < b) : Init (w ∩ Iic b') y.val :=
    not_not.1 fun h ↦ hmin b' ⟨hb', h⟩ hlt
  refine ⟨b, hb, hby, h1, ⟨fun ξ hξ ↦ (h1 ξ hξ.1 hξ.2).1 ⟨hξ.1, mem_Iic.2 le_rfl⟩,
    fun α hα β hβ hlt ↦ ?_⟩,
    hby⟩
  exact ⟨((h1 α hα.1 hα.2).2 α ⟨hα.1, mem_Iic.2 le_rfl⟩ β hβ hlt).1, hlt.trans hα.2⟩

private theorem notMem_ans {w : Set Ω₁} {x : Pt S ν} (hx : x.val = w) (y : Set Ω₁) :
    x ∉ ans S ν w y := by
  rintro ⟨a, -, -, -, -, h⟩
  refine h (hx ▸ ⟨inter_subset_left, fun α hα β hβ hlt ↦ ⟨hβ, hlt.le.trans hα.2⟩⟩)

private theorem ans_congr {w : Set Ω₁} {y : Pt S ν} {a c : Ω₁} (ha : a ∈ w) (hay : a ∉ y.val)
    (hac : a < c) : ans S ν w y.val = ans S ν (w ∩ Iio c) y.val := by
  have h1 {b} (hb : b < c) : (w ∩ Iio c) ∩ Iic b = w ∩ Iic b := by
    ext ξ
    exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, (mem_Iic.1 h.2).trans_lt hb⟩, h.2⟩⟩
  have h2 {b} (hb : b < c) : (w ∩ Iio c) ∩ Iio b = w ∩ Iio b := by
    ext ξ
    exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, (mem_Iio.1 h.2).trans hb⟩, h.2⟩⟩
  ext x
  constructor
  · rintro ⟨b, hb, h3, h4, h5, h6⟩
    have hbc : b < c := by
      refine lt_of_le_of_lt (not_lt.1 fun h ↦ ?_) hac
      exact hay ((h4 a ha h).1 ⟨ha, mem_Iic.2 le_rfl⟩)
    refine ⟨b, ⟨hb, hbc⟩, ?_, fun a' ha' hlt ↦ ?_, ?_, ?_⟩
    · rwa [h1 hbc]
    · rw [h1 (hlt.trans hbc)]
      exact h4 a' ha'.1 hlt
    · rwa [h2 hbc]
    · rwa [h1 hbc]
  · rintro ⟨b, ⟨hb, hbc⟩, h3, h4, h5, h6⟩
    rw [h1 hbc] at h3 h6
    rw [h2 hbc] at h5
    refine ⟨b, hb, h3, fun a' ha' hlt ↦ ?_, h5, h6⟩
    have h7 := h4 a' ⟨ha', hlt.trans hbc⟩ hlt
    rwa [h1 (hlt.trans hbc)] at h7

/-- The first player cannot cover `k + 1` copies of the tree in `ω · ν + k` innings. -/
theorem not_points (S : Ladders) (ν : Ω₁) (k : ℕ) {X : Type} [TopologicalSpace X]
    (φ : Fin (k + 1) → Pt S ν → X) (hφo : ∀ i, IsOpenMap (φ i))
    (hφ : ∀ i j x y, φ i x = φ j y → i = j ∧ x = y) :
    ¬ Points ((Iio ν ×ₗ ℕ) ⊕ₗ Fin k) (⋃ i, range (φ i)) := by
  classical
  rintro ⟨p, hp, hpA, hcov⟩
  let R (w : Set Ω₁) (t : (Iio ν ×ₗ ℕ) ⊕ₗ Fin k) (o : Option X) : Set X :=
    {x | ∃ i y, φ i y ∈ o ∧ ∃ x', φ i x' = x ∧
      ((ofLex t).isLeft → x' ∈ ans S ν w y.val)}
  have hR (w t i y) : R w t (some (φ i y)) =
      φ i '' {x' | (ofLex t).isLeft → x' ∈ ans S ν w y.val} := by
    ext x
    constructor
    · rintro ⟨i', y', h, x', hx', h1⟩
      obtain ⟨rfl, rfl⟩ := hφ i i' y y' (Option.some.inj h)
      exact ⟨x', h1, hx'⟩
    · rintro ⟨x', h1, hx'⟩
      exact ⟨i, y, rfl, x', hx', h1⟩
  let incl (t : Iio ν ×ₗ ℕ) : Ω₁ ×ₗ ℕ := toLex ((ofLex t).1.val, (ofLex t).2)
  have hincl (t) : incl t < bl ν := lt_bl.2 (ofLex t).1.property
  have hinclm : StrictMono incl := fun s t h ↦ by
    rcases Prod.Lex.lt_iff.1 h with h | h
    · exact Prod.Lex.lt_iff.2 (Or.inl h)
    · exact Prod.Lex.lt_iff.2 (Or.inr ⟨congrArg Subtype.val h.1, h.2⟩)
  have : Countable (Iio ν ×ₗ ℕ) := inferInstanceAs (Countable (Iio ν × ℕ))
  -- a bound for the picks in the plays along bounded branches
  have hH (t : Ω₁) : ∃ c, ∀ w, Low S ν w → w ⊆ Iic t → ∀ (s : Iio ν ×ₗ ℕ) (i : Fin (k + 1))
      (y : Pt S ν), φ i y ∈ p (toLex (Sum.inl s)) (play p (R w)) → y.val ⊆ Iio c := by
    let B (w : Set Ω₁) (s : Iio ν ×ₗ ℕ) : Set Ω₁ :=
      {ξ | ∃ i y, φ i y ∈ p (toLex (Sum.inl s)) (play p (R w)) ∧ ξ ∈ y.val}
    have hB (w s) : (B w s).Countable := by
      by_cases h : ∃ i y, φ i y ∈ p (toLex (Sum.inl s)) (play p (R w))
      · obtain ⟨i, y, hy⟩ := h
        refine y.countable.mono ?_
        rintro ξ ⟨i', y', hy', hξ⟩
        obtain ⟨-, rfl⟩ := hφ i i' y y' (Option.mem_unique hy hy')
        exact hξ
      · refine countable_empty.mono ?_
        rintro ξ ⟨i', y', hy', -⟩
        exact (h ⟨i', y', hy'⟩).elim
    obtain ⟨c, hc⟩ := OrdinalCombinatorics.exists_bound_of_countable
      ((countable_low (S := S) ν t).biUnion fun w _ ↦ countable_iUnion fun s ↦ hB w s)
    exact ⟨c, fun w hw hwt s i y hy ξ hξ ↦
      hc (mem_biUnion (x := w) ⟨hw, hwt⟩ (mem_iUnion.2 ⟨s, i, y, hy, hξ⟩))⟩
  choose c hc using hH
  have hclub : IsClub {δ : Ω₁ | ∀ t < δ, c t < δ} := by
    refine IsClub.diag ?_ fun t ↦ isClub_Ioi (c t)
    rw [RudinDowker.cof_index 0]
    simp
  obtain ⟨δ, hz, hzC⟩ := S.guess _ hclub ν
  let f := S.z ν δ
  let w : Set Ω₁ := f '' Iio (bl ν)
  let z : Pt S ν := ⟨w, Or.inr ⟨δ, hz, rfl⟩⟩
  have hfm := S.strictMonoOn hz
  have hfw (t) : f (incl t) ∈ w := mem_image_of_mem f (hincl t)
  have hwcut (t) : w ∩ Iio (f (incl t)) = f '' Iio (incl t) := by
    ext ξ
    constructor
    · rintro ⟨⟨x, hx, rfl⟩, h⟩
      exact ⟨x, (hfm.lt_iff_lt hx (hincl t)).1 h, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      have hx' : x < bl ν := (mem_Iio.1 hx).trans (hincl t)
      exact ⟨⟨x, hx', rfl⟩, hfm hx' (hincl t) hx⟩
  -- the points picked along the ladder are not initial segments of the branch
  have key (t : Iio ν ×ₗ ℕ) : ∀ i y, φ i y ∈ p (toLex (Sum.inl t)) (play p (R w)) →
      f (incl t) ∉ y.val := by
    induction t using WellFoundedLT.induction with
    | ind t ih =>
      let w' := w ∩ Iio (f (incl t))
      have h1 (s : Iio ν ×ₗ ℕ) (hs : s < t) :
          play p (R w) (toLex (Sum.inl s)) = play p (R w') (toLex (Sum.inl s)) := by
        induction s using WellFoundedLT.induction with
        | ind s ihs =>
          have h2 : p (toLex (Sum.inl s)) (play p (R w)) =
              p (toLex (Sum.inl s)) (play p (R w')) := hp _ _ _ fun γ hγ ↦ by
            obtain ⟨s' | m, rfl⟩ := toLex.surjective γ
            · have h3 := Sum.Lex.inl_lt_inl_iff.1 hγ
              exact ihs s' h3 (h3.trans hs)
            · exact (Sum.Lex.not_inr_lt_inl hγ).elim
          rw [play_eq hp, play_eq hp, ← h2]
          rcases ho : p (toLex (Sum.inl s)) (play p (R w)) with - | x
          · ext x
            constructor <;> · rintro ⟨i, y, h, -⟩; cases h
          · obtain ⟨i, y, rfl⟩ := mem_iUnion.1 (hpA _ _ x (Option.mem_def.2 ho))
            rw [hR, hR, ans_congr (hfw s) (ih s hs i y (Option.mem_def.2 ho))
              (hfm (hincl s) (hincl t) (hinclm hs))]
      have h2 : p (toLex (Sum.inl t)) (play p (R w)) =
          p (toLex (Sum.inl t)) (play p (R w')) := hp _ _ _ fun γ hγ ↦ by
        obtain ⟨s' | m, rfl⟩ := toLex.surjective γ
        · exact h1 s' (Sum.Lex.inl_lt_inl_iff.1 hγ)
        · exact (Sum.Lex.not_inr_lt_inl hγ).elim
      intro i y hy hmem
      rw [h2] at hy
      have hlow : Low S ν w' ∧ ∃ t' < f (incl t), w' ⊆ Iic t' := by
        dsimp only [w']
        rw [hwcut]
        obtain ⟨γ', hγ', b, hb, F, hF, hFγ, h3⟩ := image_eq hz (hincl t)
        rw [h3]
        refine ⟨⟨_, (ofLex t).1.property, γ', b, hb, F, hF, hFγ, rfl⟩, ?_⟩
        rcases F.eq_empty_or_nonempty with rfl | hne
        · exact ⟨γ', hγ', by rw [union_empty]; exact hb.subset.trans Iio_subset_Iic_self⟩
        · obtain ⟨a, ha, hmax⟩ := hF.exists_maximalFor id F hne
          have h4 : a ∈ f '' Iio (incl t) := h3.ge (Or.inr ha)
          rw [← hwcut] at h4
          refine ⟨a, h4.2, union_subset (fun ξ hξ ↦ ?_) fun ξ hξ ↦ ?_⟩
          · exact mem_Iic.2 ((mem_Iio.1 (hb.subset hξ)).trans (hFγ a ha)).le
          · exact mem_Iic.2 ((le_total ξ a).elim id fun h ↦ hmax hξ h)
      obtain ⟨t', ht', hwt'⟩ := hlow.2
      exact ((mem_Iio.1 (hc t' w' hlow.1 hwt' t i y hy hmem)).trans
        (hzC _ (hincl t) t' ht')).false
  have hlegal (t) : IsOpen (play p (R w) t) ∧ ∀ x ∈ p t (play p (R w)), x ∈ play p (R w) t := by
    rw [play_eq hp]
    rcases ho : p t (play p (R w)) with - | x
    · refine ⟨?_, fun x hx ↦ by cases hx⟩
      have h1 : R w t none = ∅ := by
        ext x
        refine ⟨?_, fun h ↦ h.elim⟩
        rintro ⟨i, y, h, -⟩
        cases h
      rw [h1]
      exact isOpen_empty
    · obtain ⟨i, y, rfl⟩ := mem_iUnion.1 (hpA _ _ x (Option.mem_def.2 ho))
      rw [hR]
      obtain ⟨s | m, rfl⟩ := toLex.surjective t
      · have h1 : {x' | (ofLex (toLex (Sum.inl s : (Iio ν ×ₗ ℕ) ⊕ Fin k))).isLeft →
            x' ∈ ans S ν w y.val} = ans S ν w y.val := ext fun x' ↦ ⟨fun h ↦ h rfl, fun h _ ↦ h⟩
        rw [h1]
        refine ⟨hφo i _ (isOpen_ans w y.val), fun x hx ↦ ?_⟩
        obtain rfl := Option.some.inj hx
        exact mem_image_of_mem _ (mem_ans (hfw s) (key s i y (Option.mem_def.2 ho)))
      · have h1 : {x' : Pt S ν | (ofLex (toLex (Sum.inr m : (Iio ν ×ₗ ℕ) ⊕ Fin k))).isLeft →
            x' ∈ ans S ν w y.val} = univ := eq_univ_of_forall fun x' h ↦ by cases h
        rw [h1]
        refine ⟨hφo i _ isOpen_univ, fun x hx ↦ ?_⟩
        obtain rfl := Option.some.inj hx
        exact mem_image_of_mem _ (mem_univ _)
  -- some copy is not picked in the last innings
  have hcopy : ∃ i₀ : Fin (k + 1), ∀ (m : Fin k) (y : Pt S ν),
      φ i₀ y ∉ p (toLex (Sum.inr m)) (play p (R w)) := by
    by_contra hcon
    push Not at hcon
    choose m y hy using hcon
    obtain ⟨i, j, hij, hm⟩ := Fintype.exists_ne_map_eq_of_card_lt m (by simp)
    refine hij (hφ i j (y i) (y j) ?_).1
    have h1 := hy j
    rw [← hm] at h1
    exact Option.mem_unique (hy i) h1
  obtain ⟨i₀, hi₀⟩ := hcopy
  obtain ⟨t, ht⟩ := mem_iUnion.1 (hcov _ hlegal (mem_iUnion.2 ⟨i₀, z, rfl⟩))
  rw [play_eq hp] at ht
  obtain ⟨i, y, hy, x', hx', h1⟩ := ht
  obtain ⟨rfl, rfl⟩ := hφ i i₀ x' z hx'
  obtain ⟨s | m, rfl⟩ := toLex.surjective t
  · exact notMem_ans (x := z) (w := w) rfl y.val (h1 rfl)
  · exact hi₀ m y hy

end TopologyByExample.OpenProblems.Resolved.LongTreeLower
