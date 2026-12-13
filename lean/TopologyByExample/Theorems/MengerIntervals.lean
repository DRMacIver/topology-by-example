/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerTree
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.DeletedRadius
public import TopologyByExample.Spaces.KnasterKuratowskiFan

/-!
# Nested rational cuts obstructing finite selections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.MengerMore

open CoverGames

private structure Band where
  lo : ℝ
  hi : ℚ
  lt : lo < (hi : ℝ)
  index : ℕ

private def threshold (s : Band) (k : ℕ) : ℝ := s.hi - 1 / ((k : ℝ) + 1)

private def Step (s : Band) (k : ℕ) (q : ℚ) (t : Band) : Prop :=
  s.lo < t.lo ∧ threshold s k < t.lo ∧ (t.hi : ℝ) < s.hi ∧
  (q : ℝ) ∉ Icc t.lo t.hi ∧ t.index = s.index + 1

private theorem step (s : Band) (k : ℕ) (q : ℚ) : ∃ t, Step s k q t := by
  have ht : threshold s k < s.hi := sub_lt_self _ (by positivity)
  have h := max_lt s.lt ht
  by_cases hq : (q : ℝ) < s.hi
  · obtain ⟨r, hr, hr'⟩ := exists_rat_btwn (max_lt h hq)
    obtain ⟨a, ha, ha'⟩ := exists_between hr
    obtain ⟨⟨hl, hk⟩, hq'⟩ := (max_lt_iff.mp ha).imp_left max_lt_iff.mp
    exact ⟨⟨a, r, ha', s.index+1⟩, hl, hk, hr', fun he ↦ hq'.not_ge he.1, rfl⟩
  obtain ⟨r, hr, hr'⟩ := exists_rat_btwn h
  obtain ⟨a, ha, ha'⟩ := exists_between hr
  exact ⟨⟨a, r, ha', s.index+1⟩, (max_lt_iff.mp ha).1, (max_lt_iff.mp ha).2, hr',
    fun he ↦ hq (lt_of_le_of_lt he.2 hr'), rfl⟩

variable {X : Type} [TopologicalSpace X]

/-- A closed part carrying an interval of irrational values and admitting
relatively open final rays at rational cuts gives a tree of bad covers. -/
theorem cuts (D : Set X) (g : X → ℝ) (hg : Continuous g)
    (ho : ∀ q : ℚ, IsOpen {x | x ∉ D ∨ (q : ℝ) ≤ g x})
    (hr : ∀ r : ℝ, r ∈ Ioo (0 : ℝ) (1/4) → Irrational r → ∃ x ∈ D, g x = r) :
    ¬Wins .point .fin .sequence X := by
  let U (s : Band) : Sweep X :=
    { sets := fun k ↦ {x | x ∉ D ∨ (s.hi : ℝ) ≤ g x} ∪ g ⁻¹' Iio (threshold s k)
      opened := fun k ↦ (ho _).union (isOpen_Iio.preimage hg)
      mono := by
        intro k l h
        apply union_subset_union_right
        apply preimage_mono
        apply Iio_subset_Iio
        apply sub_le_sub_left
        exact one_div_le_one_div_of_le (by positivity) (by gcongr)
      full := by
        intro x
        by_cases hx : (s.hi : ℝ) ≤ g x
        · exact ⟨0, Or.inl (.inr hx)⟩
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.mpr (lt_of_not_ge hx))
        exact ⟨n, Or.inr (show g x < threshold s n by unfold threshold; linarith)⟩ }
  obtain ⟨e, he⟩ := exists_surjective_nat ℚ
  choose next hn using fun (s : Band) (k : ℕ) ↦ step s k (e s.index)
  let root : Band := ⟨0, 1/4, by norm_num, 0⟩
  apply tree U next root
  intro b
  let s : ℕ → Band := Nat.rec root (fun i u ↦ next u (b i))
  have hs (i : ℕ) : Step (s i) (b i) (e (s i).index) (s (i+1)) := hn _ _
  have hl : StrictMono (fun i ↦ (s i).lo) := strictMono_nat_of_lt_succ fun i ↦ (hs i).1
  have hu : StrictAnti (fun i ↦ ((s i).hi : ℝ)) :=
    strictAnti_nat_of_succ_lt fun i ↦ (hs i).2.2.1
  have cross (i j : ℕ) : (s i).lo ≤ (s j).hi := by
    rcases le_total i j with h | h
    · exact (hl.monotone h).trans (s j).lt.le
    exact (s i).lt.le.trans (hu.antitone h)
  let r := sSup (range fun i ↦ (s i).lo)
  have hr' (i : ℕ) : r ≤ (s i).hi :=
    csSup_le (range_nonempty _) (forall_mem_range.mpr fun j ↦ cross j i)
  have hl' (i : ℕ) : (s i).lo < r :=
    (hs i).1.trans_le (le_csSup ⟨_, forall_mem_range.mpr fun j ↦ cross j 0⟩ ⟨i+1, rfl⟩)
  have hu' (i : ℕ) : r < (s i).hi := (hr' (i+1)).trans_lt (hs i).2.2.1
  have hi (i : ℕ) : (s i).index = i := by
    induction i with
    | zero => rfl
    | succ i ih => rw [(hs i).2.2.2.2, ih]
  have hirr : Irrational r := by
    rintro ⟨q, hq⟩
    obtain ⟨i, rfl⟩ := he q
    have hm := (hs i).2.2.2.1
    rw [hi, hq] at hm
    exact hm ⟨(hl' (i+1)).le, hr' (i+1)⟩
  have h0 : r < 1/4 := by
    have hh : r < ((1/4 : ℚ) : ℝ) := hu' 0
    simpa using hh
  obtain ⟨x, hx, hgx⟩ := hr r ⟨hl' 0, h0⟩ hirr
  refine ⟨s, x, rfl, fun _ ↦ rfl, fun i h ↦ ?_⟩
  rcases h with (h | h) | h
  · exact h hx
  · exact (hu' i).not_ge (hgx ▸ h)
  exact ((hs i).2.1.trans (hl' (i+1))).not_gt (show r < threshold (s i) (b i) by rwa [← hgx])


private theorem irr {D : Set X} {g : X → ℝ} (hg : Continuous g) (hd : IsClosed D)
    (hi : ∀ x ∈ D, Irrational (g x))
    (hr : ∀ r : ℝ, r ∈ Ioo (0 : ℝ) (1/4) → Irrational r → ∃ x ∈ D, g x = r) :
    ¬Wins .point .fin .sequence X := by
  apply cuts D g hg _ hr
  intro q
  convert hd.isOpen_compl.union ((isOpen_Ioi (a := (q : ℝ))).preimage hg) using 1
  ext x
  change (x ∉ D ∨ (q : ℝ) ≤ g x) ↔ x ∉ D ∨ (q : ℝ) < g x
  by_cases h : x ∈ D
  · have hn : (q : ℝ) ≠ g x := fun he ↦ hi x h ⟨q, he⟩
    simp [h, le_iff_lt_or_eq, hn]
  simp [h]

open IndiscreteExtension in
theorem indiscrete_rational : ¬Wins .point .fin .sequence IndiscreteRationalExtension := by
  exact irr (g := toReal) continuous_toReal isOpen_preimage.isClosed_compl
    (fun _ hx ↦ hx) (fun r _ hr ↦ ⟨toReal.symm r, hr, rfl⟩)

open DiscreteExtension in
theorem discrete_rational : ¬Wins .point .fin .sequence DiscreteRationalExtension := by
  have ho : IsOpen (toReal ⁻¹' range ((↑) : ℚ → ℝ) : Set DiscreteRationalExtension) :=
    isOpen_iff_mem_nhds.mpr fun x hx ↦ mem_of_superset
      ((DiscreteExtension.isOpen_singleton (x := x) hx).mem_nhds (mem_singleton x))
      (singleton_subset_iff.mpr hx)
  exact irr (g := toReal) continuous_toReal ho.isClosed_compl
    (fun _ hx ↦ hx) (fun r _ hr ↦ ⟨toReal.symm r, hr, rfl⟩)

open SorgenfreyLine in
theorem sorgenfrey : ¬Wins .point .fin .sequence SorgenfreyLine := by
  apply cuts univ toReal continuous_toReal
  · intro q
    convert SorgenfreyLine.isOpen_Ici (toReal.symm q) using 1
    ext x
    simp only [mem_ofPred_eq, mem_univ, not_true_eq_false, false_or]
    rfl
  exact fun r _ _ ↦ ⟨toReal.symm r, mem_univ _, rfl⟩

open DeletedRadius DeletedDiscPlane in
theorem deleted : ¬Wins .point .fin .sequence DeletedRadius := by
  let D := {x : DeletedRadius | (DeletedRadius.toPlane x).2 = 0}
  have hd : IsClosed D := isClosed_eq (continuous_snd.comp DeletedRadius.continuous_toPlane)
    continuous_const
  apply cuts D (fun x ↦ -(DeletedRadius.toPlane x).1)
    (continuous_fst.comp DeletedRadius.continuous_toPlane).neg
  · intro q
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    by_cases h : x ∈ D
    · have hb := hx.resolve_left (not_not.mpr h)
      let p := DeletedRadius.toPlane x
      have ho : IsOpen (DeletedDiscPlane.ofPlane '' nbhd (Ioi (0 : ℝ)) p 1 : Set DeletedRadius) :=
        isOpen_nbhd add_notMem p 1
      refine mem_of_superset (ho.mem_nhds ⟨p, mem_nbhd_self zero_notMem _ one_pos, rfl⟩) ?_
      rintro _ ⟨w, hw, rfl⟩
      refine or_iff_not_imp_left.mpr fun hn ↦ ?_
      have he : w.2 = 0 := not_not.mp hn
      have hl : w.1 ≤ p.1 := le_of_not_gt fun hh ↦ hw.2
        ⟨he.trans (show p.2 = 0 from h).symm, sub_pos.mpr hh⟩
      exact hb.trans (neg_le_neg hl)
    exact mem_of_superset (hd.isOpen_compl.mem_nhds h) fun _ hz ↦ .inl hz
  exact fun r _ _ ↦ ⟨DeletedRadius.ofPlane (-r, 0), rfl, neg_neg r⟩


open KnasterKuratowski in
theorem fan : ¬Wins .point .fin .sequence KnasterKuratowskiFan := by
  obtain ⟨c, hc, hne, -⟩ := exists_not_mem_endpoints zero_mem_cantorSet one_pos
  let g (x : KnasterKuratowskiFan) := x.val.2
  let D := {x : KnasterKuratowskiFan | g x ≤ 1/4 ∧ x.val.1 = c * (1 - 2 * g x) + g x}
  have hg : Continuous g := continuous_snd.comp continuous_subtypeVal
  have hd : IsClosed D := (isClosed_le hg continuous_const).inter
    (isClosed_eq (continuous_fst.comp continuous_subtypeVal)
      ((continuous_const.mul (continuous_const.sub (continuous_const.mul hg))).add hg))
  apply irr hg hd
  · intro x hx
    have he : legPoint (c, g x) = x.val := Prod.ext hx.2.symm rfl
    have hp : x.val ∈ puncturedFan := by
      rcases x.property with h | h
      · have hh : g x = 1/2 := congrArg Prod.snd (show x.val = apex from h)
        linarith [hx.1]
      exact h
    obtain ⟨h₁, h₂⟩ := mem_puncturedFan_iff.mp hp
    rw [← he, legParam_legPoint (show (c, g x).2 ≠ 1/2 from h₁)] at h₂
    exact fun h ↦ hne (h₂.2.2.mpr h)
  intro r hr hi
  have hp : (c, r) ∈ params :=
    ⟨hc, ⟨hr.1.le, show r < 1/2 by linarith [hr.2]⟩, iff_of_false hne hi⟩
  exact ⟨⟨legPoint (c, r), .inr ⟨_, hp, rfl⟩⟩, ⟨hr.2.le, rfl⟩, rfl⟩

end TopologyByExample.MengerMore
