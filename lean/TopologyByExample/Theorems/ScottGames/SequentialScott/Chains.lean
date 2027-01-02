/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.SequentialScott.Construction

/-!
# Countable chains testing Scott openness in the selected space

An increasing chain can force an upper set to meet a prescribed sequence.
We use chains at varying heights and later at a constant height. The former
argument adapts the lower-level construction in TopologyByExample.Spaces.HeCompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SequentialScott

open He HeDcpo

/-- Openness tested on increasing sequences, with the order and suprema
computed in the ambient dcpo. -/
structure ChainOpen (X U : Set HeDcpo) : Prop where
  inside : U ⊆ X
  upper : IsUpperSet U
  hit : ∀ f : ℕ → HeDcpo, range f ⊆ X → Monotone f → ∀ z, IsLUB (range f) z →
    z ∈ U → ∃ n, f n ∈ U

variable {X U : Set HeDcpo} {z : HeDcpo}

/-- Data for a chain tending to z with one point of the prescribed family
above each term. -/
structure Chase (z : HeDcpo) (t : ℕ → ℚ) (y : ℕ → HeDcpo) : Prop where
  mono : Monotone t
  hle : ∀ n, t n ≤ z.ht
  lim : Tendsto t atTop (𝓝 z.ht)
  level : ∀ n, t n ≤ (y n).ht
  avoid : ∀ w, ¬z ≤ w → ∀ᶠ n in atTop, ¬y n ≤ w
  trace : ∀ a : Rank, ∀ n, ∀ c : Coord, ∃ S : Finset (Letter c.2.2),
    S.card ≤ width (u (t n)) (weight c) ∧
    (∀ j ≥ n, t j = c.1 → Γ a c.2.1 c.2.2 ⊆ S) ∧
    (∀ w ≥ z, w.ht = c.1 → Γ w.rk c.2.1 c.2.2 ⊆ S) ∧
    ∀ j ≥ n, ∀ w ≥ y j, w.ht = c.1 → Γ w.rk c.2.1 c.2.2 ⊆ S

namespace Chase

variable {t : ℕ → ℚ} {y : ℕ → HeDcpo}

/-- The chain has z and the whole tail of the family above it. -/
def ext (z : HeDcpo) (y : ℕ → HeDcpo) (n : ℕ) : Set HeDcpo :=
  {w | z ≤ w ∨ ∃ j ≥ n, y j ≤ w}

private theorem tail (h : Chase z t y) (w : HeDcpo) (hw : ∀ n, w ∈ ext z y n) :
    z ≤ w := by
  by_contra hn
  obtain ⟨n, h'⟩ := eventually_atTop.mp (h.avoid w hn)
  obtain ⟨j, hj, he⟩ := (hw n).resolve_left hn
  exact h' j hj he

private theorem anti : Antitone (ext z y) := by
  intro i j hij w hw
  exact Or.imp_right (fun ⟨k, hk, h⟩ ↦ ⟨k, hij.trans hk, h⟩) hw

private theorem plan (h : Chase z t y) : ∃ b, ∀ a ≥ b, Plan a t (ext z y) := by
  obtain ⟨b, hb⟩ := later (fun n ↦ max z.rk (y n).rk)
  refine ⟨b, fun a ha ↦ ⟨⟨fun n ↦ (∅, n), fun _ _ he ↦ (Prod.mk.inj he).2,
    fun _ _ he ↦ he.elim⟩, h.mono, anti, ?_, ?_, ?_, ?_, ?_⟩⟩
  · rintro i w w' hw (h' | ⟨j, hj, h'⟩)
    · exact Or.inl (h'.trans hw)
    exact Or.inr ⟨j, hj, h'.trans hw⟩
  · rintro i w (hw | ⟨j, _, hw⟩)
    · exact (rk_anti hw).trans_lt ((le_max_left _ _).trans_lt ((hb 0).trans_le ha))
    exact (rk_anti hw).trans_lt ((le_max_right _ _).trans_lt ((hb j).trans_le ha))
  · rintro i w (hw | ⟨j, hj, hw⟩)
    · exact (h.hle i).trans (ht_mono hw)
    exact (h.mono hj).trans ((h.level j).trans (ht_mono hw))
  · intro n c
    obtain ⟨S, hS, hi, hz, hy⟩ := h.trace a n c
    refine ⟨S, hS, hi, ?_⟩
    rintro w (hw | ⟨j, hj, hw⟩)
    · exact hz w hw
    exact hy j hj w hw
  · intro D hn _
    by_cases hd : BddAbove D
    · have hm : IsGreatest D (sSup D) := ⟨Nat.sSup_mem hn hd, fun _ h ↦ le_csSup hd h⟩
      exact Or.inl ⟨_, hm.isLUB, fun _ h ↦ h _ hm.1, fun _ h ↦ ⟨_, hm.1, h⟩⟩
    refine Or.inr ⟨z, fun j hj ↦ hd ⟨j, fun _ h ↦ hj _ h⟩, fun _ _ ↦ Or.inl le_rfl,
      fun w hw ↦ h.tail w ?_, ?_⟩
    · intro n
      obtain ⟨j, hj, hnj⟩ := not_bddAbove_iff.mp hd n
      exact anti hnj.le (hw j hj)
    · intro r hr
      obtain ⟨n, hn⟩ := eventually_atTop.mp ((tendsto_order.mp h.lim).1 r hr)
      obtain ⟨j, hj, hnj⟩ := not_bddAbove_iff.mp hd n
      exact ⟨j, hj, hn _ hnj.le⟩

/-- Countable upper cones let us insert the entire tail as external successors. -/
theorem hits (h : Chase z t y) (sel : Selected X) (ho : ChainOpen X U) (hz : z ∈ U)
    (hy : ∀ i, y i ∈ X) : ∃ n, y n ∈ U := by
  have hs (n : ℕ) : ext z y n ⊆ X := by
    rintro w (hw | ⟨j, _, hw⟩)
    · exact sel.upper hw (ho.inside hz)
    exact sel.upper hw (hy j)
  have hc (n : ℕ) : (ext z y n).Countable := by
    have hb : ext z y n ⊆ Ici z ∪ ⋃ j, Ici (y j) := by
      rintro w (hw | ⟨j, _, hw⟩)
      · exact Or.inl hw
      exact Or.inr (mem_iUnion.mpr ⟨j, hw⟩)
    exact ((sel.cone_countable (ho.inside hz)).union
      (countable_iUnion fun j ↦ sel.cone_countable (hy j))).mono hb
  obtain ⟨f, hf, _, hcopy⟩ := sel.chain t _ hs hc h.plan
  have hm : Monotone f := fun _ j hij ↦ (hcopy.up _ _).mpr (Or.inl ⟨j, hij, rfl⟩)
  have hl : IsLUB (range f) z := by
    constructor
    · rintro _ ⟨i, rfl⟩
      exact (hcopy.up _ _).mpr (Or.inr (Or.inl le_rfl))
    intro w hw
    apply h.tail
    intro n
    rcases (hcopy.up n w).mp (hw (mem_range_self n)) with ⟨j, _, rfl⟩ | he
    · have hj : f (j + 1) ≤ f j := hw (mem_range_self _)
      have heq := hcopy.injective (le_antisymm hj (hm (Nat.le_succ j)))
      exact (Nat.succ_ne_self _ heq).elim
    exact he
  obtain ⟨i, hi⟩ := ho.hit f hf hm z hl hz
  exact ⟨i, ho.upper ((hcopy.up _ _).mpr (Or.inr (Or.inr ⟨i, le_rfl, le_rfl⟩))) hi⟩

end Chase


/-- A whole level of labels with strict successors above z lies in U. -/
theorem ChainOpen.lower (ho : ChainOpen X U) (sel : Selected X) (hz : z ∈ U) :
    ∃ s < z.ht, ∀ x ∈ X, x.ht = s → (∀ w ≥ x, w = x ∨ z ≤ w) → x ∈ U := by
  by_contra! hbad
  obtain ⟨t, ht, hl, hu⟩ := exists_seq_strictMono_tendsto z.ht
  choose y hy he hrest hout using fun n ↦ hbad (t n) (hl n)
  have chase : Chase z t y := by
    refine ⟨ht.monotone, fun n ↦ (hl n).le, hu, fun n ↦ (he n).symm.le, ?_, ?_⟩
    · intro w hw
      by_cases h : w ∈ range y
      · obtain ⟨i, rfl⟩ := h
        filter_upwards [eventually_gt_atTop i] with j hj hj'
        have heq := (hrest j _ hj').resolve_right hw
        exact (ht hj).ne ((he i).symm.trans ((congrArg HeDcpo.ht heq).trans (he j)))
      exact Eventually.of_forall fun n hn ↦ h ⟨n, ((hrest n _ hn).resolve_right hw).symm⟩
    intro a n c
    by_cases hc : ∃ j, t j = c.1
    · obtain ⟨j, hj⟩ := hc
      have hsize := (Finset.card_union_le (Γ a c.2.1 c.2.2) (Γ (y j).rk c.2.1 c.2.2)).trans
        (Nat.add_le_add (marker_le a c) (marker_le (y j).rk c))
      have hb (w : HeDcpo) (hw : z ≤ w) (hh : w.ht = c.1) : False :=
        (hl j).not_ge (by rw [hj, ← hh]; exact ht_mono hw)
      refine ⟨_, hsize.trans (le_trans ?_ (width_mono (p_lt (t n)).le _)),
        fun _ _ _ ↦ Finset.subset_union_left, fun w hw hh ↦ (hb w hw hh).elim, ?_⟩
      · have := margin (t n) c
        omega
      intro k _ w hw hh
      obtain rfl := (hrest k w hw).resolve_right (fun h ↦ hb w h hh)
      obtain rfl := ht.injective ((he k).symm.trans (hh.trans hj.symm))
      exact Finset.subset_union_right
    obtain ⟨S, hs, hb⟩ := z.cone c
    refine ⟨S, hs.trans (width_mono ((gap (hl n)).trans (p_lt _)).le _),
      fun j _ he ↦ (hc ⟨j, he⟩).elim, hb, ?_⟩
    intro k _ w hw hh
    rcases hrest k w hw with rfl | hz'
    · exact (hc ⟨k, (he k).symm.trans hh⟩).elim
    exact hb w hz' hh
  obtain ⟨i, hi⟩ := chase.hits sel ho hz hy
  exact hout i hi

/-- Number of exceptional masks affordable in a coordinate. -/
def budget (s : ℚ) (i : Coord) := width (u s - p s) (weight i) - 1

theorem budget_small (s : ℚ) (n : ℕ) : {i | budget s i ≤ n}.Finite := by
  have hp := sub_pos.mpr (p_lt s)
  obtain ⟨m, hm⟩ := exists_nat_gt (((n : ℝ) + 2) / (u s - p s))
  apply (finite_weight m).subset
  intro i hi
  change weight i ≤ m
  by_contra! h
  have he : n + 2 ≤ ⌊(u s - p s) * weight i⌋₊ := by
    apply Nat.le_floor
    push_cast
    rw [mul_comm]
    exact ((div_lt_iff₀ hp).mp hm).le.trans
      (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr h.le) hp.le)
  change 2 ^ ⌊(u s - p s) * weight i⌋₊ - 1 ≤ n at hi
  have := @Nat.lt_two_pow_self ⌊(u s - p s) * weight i⌋₊
  omega

private theorem budget_large (s : ℚ) (i : Coord) :
    (budget s i + 1) * width (p s) (weight i) ≤ width (u s) (weight i) := by
  have hp : 0 ≤ p s := by linarith [p_low s, ε_pos]
  have h := width_mul (sub_nonneg.mpr (p_lt s).le) hp (weight i)
  rw [sub_add_cancel] at h
  apply le_trans _ h
  apply Nat.mul_le_mul_right
  exact (Nat.sub_add_cancel (show 1 ≤ width (u s - p s) (weight i) by
    exact Nat.one_le_two_pow)).le

/-- The fixed-height chain. The chosen points have strictly greater
heights than the inserted chain, leaving just two markers at height s. -/
theorem Chase.constant {s : ℚ} {v : Param s} {a : Rank} (hz : Label s a v.E z)
    {y : ℕ → HeDcpo} (hy : ∀ n, s < (y n).ht) (w : ℕ → Param s)
    (hw : ∀ n, (w n).E = Ici (y n))
    (hg : ∀ n i, budget s i ≤ n → (w n).g i = v.g i)
    (he : ∀ x, ¬z ≤ x → ∀ᶠ n in atTop, ¬y n ≤ x) :
    Chase z (fun _ ↦ s) y := by
  refine ⟨monotone_const, fun _ ↦ hz.height.ge, hz.height.symm ▸ tendsto_const_nhds,
    fun i ↦ (hy i).le, he, ?_⟩
  intro b n c
  by_cases hc : s = c.1
  · have hsize := (Finset.card_union_le (Γ b c.2.1 c.2.2) (Γ a c.2.1 c.2.2)).trans
      (Nat.add_le_add (marker_le b c) (marker_le a c))
    refine ⟨_, hsize.trans (le_trans ?_ (width_mono (p_lt s).le _)),
      fun _ _ _ ↦ Finset.subset_union_left, ?_, ?_⟩
    · have := margin s c
      omega
    · intro x hx hh
      rcases (hz.cone x).mp hx with rfl | hx
      · rw [hz.rank]
        exact Finset.subset_union_right
      exact ((v.good.height _ hx).ne (hc.trans hh.symm)).elim
    intro j _ x hx hh
    exact ((hy j).not_ge ((ht_mono hx).trans_eq (hh.trans hc.symm))).elim
  let k := budget s c
  let B := (Finset.range k).biUnion fun j ↦ (w j).g c
  refine ⟨B ∪ v.g c, ?_, fun _ _ h ↦ (hc h).elim, ?_, ?_⟩
  · have hb : B.card ≤ k * width (p s) (weight c) := by
      apply Finset.card_biUnion_le.trans
      apply le_trans (Finset.sum_le_sum (fun j _ ↦ (w j).ok c))
      simp
    apply (Finset.card_union_le _ _).trans
    apply (add_le_add hb (v.ok c)).trans
    rw [← Nat.succ_mul]
    exact budget_large s c
  · intro x hx hh
    rcases (hz.cone x).mp hx with rfl | hx
    · exact (hc (hz.height.symm.trans hh)).elim
    exact (v.good.fits _ hx c hh).trans Finset.subset_union_right
  intro j _ x hx hh
  have hx' : x ∈ (w j).E := by rw [hw]; exact hx
  apply ((w j).good.fits _ hx' c hh).trans
  rcases lt_or_ge j k with h | h
  · exact Finset.Subset.trans (fun _ hx ↦
      Finset.mem_biUnion.mpr ⟨j, Finset.mem_range.mpr h, hx⟩) Finset.subset_union_left
  rw [hg j c h]
  exact Finset.subset_union_right

end TopologyByExample.SequentialScott
