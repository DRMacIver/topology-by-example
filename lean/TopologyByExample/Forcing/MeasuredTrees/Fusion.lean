/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Mass
import Mathlib.Data.Set.Finite.List
import Mathlib.Tactic.Linarith

/-!
# Fusion of nearly fair masses

A requirement which is dense in a family of nearly fair masses is met by finitely many members of
the family below a mass which agrees with a given one up to a given level, and whose sums of
differences are larger only by a small number. The requirement may be a relation between the new
member and the part of the old mass which it replaces.

To achieve this, take a level `N` whose nodes have small masses, and treat these nodes one after the
other. The mass above a node is changed only from a level on at which the parts above the nodes
treated before are almost fair. So at each level only one node of length `N` contributes more than a
small amount, and its contribution is at most its mass.

* `cone`, `replace`: the mass above a node, and the replacement of this part.
* `Family`: the closure properties of the family, `family_nearlyFair`: the largest family.
* `Piece`: above a node the new mass is a multiple of a suitable member of the family.
* `Family.exists_step`: the step of the fusion.
* `NearlyFair.of_fusion`: the limit of a fusion.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Topology Set

namespace TopologyByExample.MeasuredTrees

variable {m p q r : List Bool → ℝ} {s t u w : List Bool} {k n : ℕ} {ε : ℝ}

/-- The part of the mass above `w`. -/
@[expose] noncomputable def cone (m : List Bool → ℝ) (w s : List Bool) : ℝ :=
  if w <+: s then m s else if s <+: w then m w else 0

/-- The part of `m` above `w` is replaced by a multiple of `r`. -/
@[expose] noncomputable def replace (m : List Bool → ℝ) (w : List Bool) (r : List Bool → ℝ)
    (s : List Bool) : ℝ := if w <+: s then m w / r w * r s else m s

private theorem prefix_snoc {b : Bool} : w <+: s ++ [b] ↔ w = s ++ [b] ∨ w <+: s :=
  List.prefix_concat_iff

private theorem ne_snoc {b : Bool} (h : w = s ++ [b]) : w ≠ s ++ [!b] := by
  rintro rfl
  simp at h

theorem cone_of_prefix (h : w <+: s) : cone m w s = m s := ite_eq_left h

theorem cone_nil : cone m w [] = m w := by
  by_cases h : w <+: []
  · rw [cone_of_prefix h, List.prefix_nil.mp h]
  · rw [cone, ite_eq_right h, ite_eq_left List.nil_prefix]

theorem cone_le (h : IsMass m) : cone m w s ≤ m s := by
  unfold cone
  split_ifs with h1 h2
  exacts [le_rfl, h.anti h2, h.nonneg s]

theorem comparable_of_cone (h : 0 < cone m w s) : w <+: s ∨ s <+: w := by
  unfold cone at h
  split_ifs at h with h1 h2
  exacts [.inl h1, .inr h2, h.false.elim]

theorem IsMass.cone (h : IsMass m) : IsMass (cone m w) := by
  refine ⟨fun s ↦ ?_, fun s ↦ ?_⟩
  · unfold MeasuredTrees.cone
    split_ifs
    exacts [h.nonneg s, h.nonneg w, le_rfl]
  · by_cases h1 : w <+: s
    · rw [cone_of_prefix h1, cone_of_prefix (h1.trans (List.prefix_append _ _)),
        cone_of_prefix (h1.trans (List.prefix_append _ _)), h.add]
    · by_cases h2 : s <+: w
      · obtain ⟨v, rfl⟩ := h2
        cases v with
        | nil => simp at h1
        | cons b v =>
          have hv : s ++ b :: v = s ++ [b] ++ v := by simp
          have h3 : MeasuredTrees.cone m (s ++ b :: v) (s ++ [b]) = m (s ++ b :: v) := by
            by_cases h4 : s ++ b :: v <+: s ++ [b]
            · rw [cone_of_prefix h4, h4.eq_of_length_le (by simp)]
            · rw [MeasuredTrees.cone, ite_eq_right h4, ite_eq_left (hv ▸ List.prefix_append _ _)]
          have h4 : MeasuredTrees.cone m (s ++ b :: v) (s ++ [!b]) = 0 := by
            rw [MeasuredTrees.cone, ite_eq_right, ite_eq_right] <;> simp
          have h5 : MeasuredTrees.cone m (s ++ b :: v) s = m (s ++ b :: v) := by
            rw [MeasuredTrees.cone, ite_eq_right h1, ite_eq_left (List.prefix_append _ _)]
          rw [h5]
          cases b
          · rw [h3, show true = !false from rfl, h4, add_zero]
          · rw [h3, show false = !true from rfl, h4, zero_add]
      · have h3 (b : Bool) : MeasuredTrees.cone m w (s ++ [b]) = 0 := by
          rw [MeasuredTrees.cone, ite_eq_right, ite_eq_right]
          · exact fun h ↦ h2 ((List.prefix_append _ _).trans h)
          · exact fun h ↦ (prefix_snoc.mp h).elim (fun h ↦ h2 (h ▸ List.prefix_append _ _)) h1
        rw [h3, h3, MeasuredTrees.cone, ite_eq_right h1, ite_eq_right h2, add_zero]

/-- A mass on the nodes comparable with `w` is concentrated above `w`. -/
theorem IsMass.pos_of_supp (hr : IsMass r) (h : supp r ⊆ supp (MeasuredTrees.cone m w))
    (h0 : 0 < r []) : 0 < r w := by
  obtain ⟨t, -, h1, h2⟩ := hr.exists_extension h0 w.length
  rw [List.length_nil, Nat.zero_add] at h1
  rcases comparable_of_cone (h h2) with h3 | h3
  · exact h3.eq_of_length h1.symm ▸ h2
  · exact h3.eq_of_length h1 ▸ h2

theorem replace_of_not (h : ¬ w <+: s) : replace m w r s = m s := ite_eq_right h

theorem replace_self (h : 0 < r w) : replace m w r w = m w := by
  rw [replace, ite_eq_left List.prefix_rfl, div_mul_cancel₀ _ h.ne']

theorem IsMass.replace (h : IsMass m) (hr : IsMass r) (h0 : 0 < r w) :
    IsMass (replace m w r) := by
  refine ⟨fun s ↦ ?_, fun s ↦ ?_⟩
  · unfold MeasuredTrees.replace
    split_ifs
    exacts [mul_nonneg (div_nonneg (h.nonneg w) h0.le) (hr.nonneg s), h.nonneg s]
  · by_cases h1 : w <+: s
    · simp only [MeasuredTrees.replace, ite_eq_left h1,
        ite_eq_left (h1.trans (List.prefix_append s _)), ← mul_add, hr.add]
    · have h2 (b : Bool) : MeasuredTrees.replace m w r (s ++ [b]) = m (s ++ [b]) := by
        by_cases h3 : w <+: s ++ [b]
        · obtain rfl := (prefix_snoc.mp h3).resolve_right h1
          exact replace_self h0
        · exact replace_of_not h3
      rw [h2, h2, replace_of_not h1, h.add]

theorem NearlyFair.cone (h : NearlyFair m) : NearlyFair (cone m w) :=
  h.of_le h.toIsMass.cone zero_le_one fun _ ↦ (one_mul (m _)).symm ▸ cone_le h.toIsMass

theorem NearlyFair.replace (h : NearlyFair m) (hr : NearlyFair r) (h0 : 0 < r w) :
    NearlyFair (replace m w r) := by
  have hc : 0 ≤ m w / r w := div_nonneg (h.nonneg w) h0.le
  -- the mass is bounded by the sum of two nearly fair masses
  have hs : NearlyFair fun s ↦ m s + m w / r w * r s := by
    refine ⟨⟨fun s ↦ add_nonneg (h.nonneg s) (mul_nonneg hc (hr.nonneg s)), fun s ↦ ?_⟩, ?_⟩
    · have h1 := h.add s
      have h2 := congrArg (m w / r w * ·) (hr.add s)
      simp only [mul_add] at h2
      linarith
    · refine squeeze_zero (fun k ↦ sumAt_nonneg fun _ ↦ gap_nonneg) (fun k ↦ ?_)
        (by simpa using h.tendsto.add (hr.tendsto.const_mul (m w / r w)))
      rw [← sumAt_mul, ← sumAt_add]
      refine sumAt_le fun t _ _ ↦ ?_
      unfold gap
      rw [← abs_of_nonneg hc, ← abs_mul, abs_of_nonneg hc]
      refine le_trans (le_of_eq (congrArg _ ?_)) (abs_add_le _ _)
      ring
  refine hs.of_le (h.toIsMass.replace hr.toIsMass h0) zero_le_one fun s ↦ ?_
  rw [one_mul, MeasuredTrees.replace]
  split_ifs
  · exact le_add_of_nonneg_left (h.nonneg s)
  · exact le_add_of_nonneg_right (mul_nonneg hc (hr.nonneg s))

theorem supp_replace (h : supp r ⊆ supp (cone m w)) (h0 : 0 < r w) (hw : 0 < m w) :
    supp (replace m w r) ⊆ supp m := by
  intro s hs
  change 0 < replace m w r s at hs
  by_cases h1 : w <+: s
  · have h2 : 0 < m w / r w * r s := by rwa [replace, ite_eq_left h1] at hs
    have h3 : 0 < cone m w s := h (pos_of_mul_pos_right h2 (div_pos hw h0).le)
    rwa [cone_of_prefix h1] at h3
  · rwa [replace_of_not h1] at hs

/-! ### The step -/

/-- A family of nearly fair masses closed under the operations used in a fusion. -/
structure Family (E : Set (List Bool → ℝ)) : Prop where
  fair : ∀ m ∈ E, NearlyFair m
  cone_mem : ∀ m ∈ E, ∀ w, 0 < m w → cone m w ∈ E
  replace_mem : ∀ m ∈ E, ∀ w, 0 < m w → ∀ r ∈ E, supp r ⊆ supp (cone m w) → 0 < r w →
    replace m w r ∈ E

theorem family_nearlyFair : Family {m | NearlyFair m} :=
  ⟨fun _ h ↦ h, fun _ h _ _ ↦ h.cone, fun _ h _ _ _ hr _ h0 ↦ h.replace hr h0⟩

theorem cone_congr (h : ∀ t, w <+: t → p t = q t) : cone p w = cone q w := by
  funext t
  unfold cone
  split_ifs with h1
  exacts [h t h1, h w List.prefix_rfl, rfl]

variable {E : Set (List Bool → ℝ)} {R : (List Bool → ℝ) → (List Bool → ℝ) → Prop}

/-- Above `w` the mass `q` is a multiple of a member of the family which has the relation `R` to the
part of `p` above `w`. -/
@[expose] def Piece (E : Set (List Bool → ℝ)) (R : (List Bool → ℝ) → (List Bool → ℝ) → Prop)
    (p q : List Bool → ℝ) (w : List Bool) : Prop :=
  0 < p w ∧ ∃ a ∈ E, R (cone p w) a ∧ supp a ⊆ supp (cone p w) ∧ 0 < a w ∧
    ∀ t, w <+: t → q t = p w / a w * a t

theorem Piece.congr {p' q' : List Bool → ℝ} (h : Piece E R p q w) (hp : ∀ t, w <+: t → p t = p' t)
    (hq : ∀ t, w <+: t → q' t = q t) : Piece E R p' q' w := by
  obtain ⟨h1, a, ha, h2, h3, h4, h5⟩ := h
  rw [cone_congr hp] at h2 h3
  rw [hp w List.prefix_rfl] at h1 h5
  exact ⟨h1, a, ha, h2, h3, h4, fun t ht ↦ (hq t ht).trans (h5 t ht)⟩

/-- The parts above finitely many nodes of one level are replaced, such that the requirement is met
there. -/
private theorem Family.exists_above (hE : Family E)
    (hR : ∀ m ∈ E, 0 < m [] → ∃ r ∈ E, R m r ∧ 0 < r [] ∧ supp r ⊆ supp m) (hp : p ∈ E) {L : ℕ}
    {Z : Set (List Bool)} (hZ : Z.Finite) (h : ∀ w ∈ Z, 0 < p w ∧ w.length = L) :
    ∃ q ∈ E, supp q ⊆ supp p ∧ (∀ t, (∀ w ∈ Z, w <+: t → t = w) → q t = p t) ∧
      ∀ w ∈ Z, Piece E R p q w := by
  induction Z, hZ using Set.Finite.induction_on with
  | empty => exact ⟨p, hp, subset_rfl, fun _ _ ↦ rfl, fun _ h ↦ h.elim⟩
  | @insert w Z hw _ ih =>
    obtain ⟨q, hq, hqp, h1, h2⟩ := ih fun w hw ↦ h w (.inr hw)
    obtain ⟨hwp, hwL⟩ := h w (.inl rfl)
    have hinc {w' t : List Bool} (hw' : w' ∈ Z) (h3 : w' <+: t) (h4 : w <+: t) : False := by
      have h5 : w'.length = w.length := (h w' (.inr hw')).2.trans hwL.symm
      exact hw ((List.prefix_of_prefix_length_le h3 h4 h5.le).eq_of_length h5 ▸ hw')
    -- nothing has changed above `w`
    have hqt (t : List Bool) (ht : w <+: t) : q t = p t := h1 t fun w' hw' h3 ↦
      (hinc hw' h3 ht).elim
    have hw0 : 0 < q w := hqt w List.prefix_rfl ▸ hwp
    obtain ⟨r, hr, hrR, hr0, hrq⟩ := hR _ (hE.cone_mem q hq w hw0) (cone_nil (m := q) ▸ hw0)
    have hrw : 0 < r w := (hE.fair r hr).toIsMass.pos_of_supp hrq hr0
    refine ⟨_, hE.replace_mem q hq w hw0 r hr hrq hrw, (supp_replace hrq hrw hw0).trans hqp,
      fun t ht ↦ ?_, ?_⟩
    · rw [← h1 t fun w' hw' ↦ ht w' (.inr hw')]
      by_cases h4 : w <+: t
      · rw [ht w (.inl rfl) h4, replace_self hrw]
      · exact replace_of_not h4
    · rintro w' (rfl | hw')
      · exact Piece.congr (p := q) ⟨hw0, r, hr, hrR, hrq, hrw, fun t ht ↦ ite_eq_left ht⟩ hqt
          fun _ _ ↦ rfl
      · exact (h2 w' hw').congr (fun _ _ ↦ rfl) fun t ht ↦ replace_of_not (hinc hw' ht)

/-- **The step of a fusion.** For each positive mass `m` of the family let some member of the family
with smaller support have the relation `R` to `m`. For each `n` and `ε > 0`, for a member `p` of the
family there is a member `q` with smaller support and the same values up to the level `n`, whose
sums of differences exceed those of `p` by at most `ε`. Moreover there are finitely many
incomparable nodes such that each long sequence of positive mass lies above one of them, and above
each of them `q` is a multiple of a member which has the relation `R` to the part of `p`. -/
theorem Family.exists_step (hE : Family E)
    (hR : ∀ m ∈ E, 0 < m [] → ∃ r ∈ E, R m r ∧ 0 < r [] ∧ supp r ⊆ supp m) (hp : p ∈ E)
    (n : ℕ) (hε : 0 < ε) : ∃ q ∈ E, supp q ⊆ supp p ∧ (∀ t, t.length ≤ n → q t = p t) ∧
      (∀ k, sumAt (gap q) [] k ≤ sumAt (gap p) [] k + ε) ∧
      ∃ Y : Set (List Bool), Y.Finite ∧ (∀ w ∈ Y, Piece E R p q w) ∧
        (∀ w ∈ Y, ∀ w' ∈ Y, w <+: w' → w = w') ∧
        ∃ L, ∀ t, L ≤ t.length → 0 < q t → ∃ w ∈ Y, w <+: t := by
  classical
  obtain ⟨K, hK⟩ := (hE.fair p hp).exists_small (half_pos hε)
  obtain ⟨N, hnN, hN⟩ : ∃ N ≥ n, ∀ w : List Bool, w.length = N → p w ≤ ε / 2 :=
    ⟨max n K, le_max_left _ _, fun w hw ↦ hK w (hw ▸ le_max_right _ _)⟩
  let W : Set (List Bool) := {w | w.length = N}
  have hWf : W.Finite := (List.finite_length_le Bool N).subset fun w hw ↦ le_of_eq hw
  have hdis {w w' t : List Bool} (hw : w.length = N) (hw' : w'.length = N) (h1 : w <+: t)
      (h2 : w' <+: t) : w = w' :=
    (List.prefix_of_prefix_length_le h1 h2 (hw.trans hw'.symm).le).eq_of_length (hw.trans hw'.symm)
  have key (Z : Set (List Bool)) (hZ : Z.Finite) : Z ⊆ W → ∃ q ∈ E, supp q ⊆ supp p ∧
      (∀ t, t.length ≤ N → q t = p t) ∧
      (∀ w, w.length = N → w ∉ Z → ∀ t, w <+: t → q t = p t) ∧
      (∀ k, sumAt (gap q) [] k ≤ sumAt (gap p) [] k + ε) ∧
      ∃ Y : Set (List Bool), Y.Finite ∧ (∀ w ∈ Y, ∃ u ∈ Z, u <+: w) ∧
        (∀ w ∈ Y, Piece E R p q w) ∧ (∀ w ∈ Y, ∀ w' ∈ Y, w <+: w' → w = w') ∧
        ∃ L, ∀ u ∈ Z, ∀ t, u <+: t → L ≤ t.length → 0 < q t → ∃ w ∈ Y, w <+: t := by
    induction Z, hZ using Set.Finite.induction_on with
    | empty =>
      exact fun _ ↦ ⟨p, hp, subset_rfl, fun _ _ ↦ rfl, fun _ _ _ _ _ ↦ rfl,
        fun k ↦ le_add_of_nonneg_right hε.le, ∅, finite_empty, fun _ h ↦ h.elim,
        fun _ h ↦ h.elim, fun _ h ↦ h.elim, 0, fun _ h ↦ h.elim⟩
    | @insert u Z hu _ ih =>
      intro hZW
      obtain ⟨q, hq, hqp, h1, h2, h3, Y, hYf, hYZ, hYp, hYi, L₁, h4⟩ :=
        ih fun w hw ↦ hZW (.inr hw)
      have huN : u.length = N := hZW (.inl rfl)
      have hqf := hE.fair q hq
      -- the parts above the nodes treated before are almost fair from some level on
      obtain ⟨J, hJ⟩ : ∃ J, ∀ j ≥ J,
          sumAt (fun w ↦ if w ∈ Z then sumAt (gap q) w j else 0) [] N < ε / 2 := by
        refine eventually_atTop.mp ((tendsto_sumAt fun w ↦ ?_).eventually_lt_const (half_pos hε))
        by_cases hw : w ∈ Z
        · simp only [ite_eq_left hw]
          exact squeeze_zero (fun _ ↦ sumAt_nonneg fun _ ↦ gap_nonneg)
            (fun _ ↦ sumAt_le_sumAt_nil fun _ ↦ gap_nonneg)
            (hqf.tendsto.comp (tendsto_atTop_mono (fun j ↦ Nat.le_add_left j _) tendsto_id))
        · simp only [ite_eq_right hw]
          exact tendsto_const_nhds
      let L := N + J
      have hNL : N + J ≤ L := le_rfl
      obtain ⟨q', hq', hqq, h6, h7⟩ := hE.exists_above hR hq (L := L)
        (Z := {w | u <+: w ∧ w.length = L ∧ 0 < q w})
        ((List.finite_length_le Bool L).subset fun w hw ↦ hw.2.1.le) fun w hw ↦ ⟨hw.2.2, hw.2.1⟩
      have h8 (t : List Bool) (ht : t.length ≤ L) : q' t = q t := h6 t fun w hw h ↦
        (h.eq_of_length (le_antisymm h.length_le (ht.trans hw.2.1.ge))).symm
      have h9 (t : List Bool) (ht : ¬ u <+: t) : q' t = q t := h6 t fun w hw h ↦
        (ht (hw.1.trans h)).elim
      -- a node above `u` is not comparable with a node of the front above an earlier node
      have hsep {w t : List Bool} (hw : w ∈ Y) (hwt : w <+: t) (hut : u <+: t) : False := by
        obtain ⟨z, hz, hzw⟩ := hYZ w hw
        exact hu (hdis huN (hZW (.inr hz)) hut (hzw.trans hwt) ▸ hz)
      refine ⟨q', hq', hqq.trans hqp, fun t ht ↦ (h8 t (by omega)).trans (h1 t ht),
        fun w hw hwZ t hwt ↦ ?_, fun k ↦ ?_, Y ∪ {w | u <+: w ∧ w.length = L ∧ 0 < q w},
        hYf.union ((List.finite_length_le Bool L).subset fun w hw ↦ hw.2.1.le), ?_, ?_, ?_,
        max L₁ L, ?_⟩
      · rw [h9 t fun hut ↦ hwZ (.inl (hdis hw huN hwt hut)),
          h2 w hw (fun h ↦ hwZ (.inr h)) t hwt]
      · rcases Nat.lt_or_ge k L with hk | hk
        · refine le_trans (le_of_eq (sumAt_congr fun t _ ht ↦ ?_)) (h3 k)
          have h (b : Bool) : q' (t ++ [b]) = q (t ++ [b]) := h8 _ (by
            simp only [List.length_append, List.length_singleton, ht, List.length_nil]
            omega)
          rw [gap, gap, h, h]
        · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le (show N ≤ k by omega)
          have h10 : sumAt (gap q') [] (N + j) ≤
              sumAt (fun w ↦ (if w ∈ Z then sumAt (gap q) w j else 0) +
                (if w = u then ε / 2 else 0) + sumAt (gap p) w j) [] N := by
            rw [sumAt_sumAt]
            refine sumAt_le fun w _ hw ↦ ?_
            rw [List.length_nil, Nat.zero_add] at hw
            have h0 {f : List Bool → ℝ} : 0 ≤ sumAt (gap f) w j := sumAt_nonneg fun _ ↦ gap_nonneg
            by_cases hwu : w = u
            · subst hwu
              rw [ite_eq_right hu, ite_eq_left rfl, zero_add]
              refine le_add_of_le_of_nonneg ?_ h0
              calc sumAt (gap q') w j ≤ sumAt q' w j :=
                    sumAt_le fun _ _ _ ↦ (hE.fair q' hq').gap_le
                _ = q' w := (hE.fair q' hq').sumAt_eq
                _ = p w := (h8 w (by omega)).trans (h1 w hw.le)
                _ ≤ ε / 2 := hN w hw
            · have h11 : sumAt (gap q') w j = sumAt (gap q) w j := sumAt_congr fun t hwt _ ↦ by
                have h (b : Bool) : q' (t ++ [b]) = q (t ++ [b]) := h9 _ fun h ↦
                  hwu (hdis hw huN (hwt.trans (List.prefix_append _ _)) h)
                rw [gap, gap, h, h]
              rw [h11, ite_eq_right hwu, add_zero]
              by_cases hwZ : w ∈ Z
              · rw [ite_eq_left hwZ]
                exact le_add_of_nonneg_right h0
              · rw [ite_eq_right hwZ, zero_add]
                refine le_of_eq (sumAt_congr fun t hwt _ ↦ ?_)
                have h (b : Bool) : q (t ++ [b]) = p (t ++ [b]) :=
                  h2 w hw hwZ _ (hwt.trans (List.prefix_append _ _))
                rw [gap, gap, h, h]
          rw [sumAt_add, sumAt_add, ← sumAt_sumAt] at h10
          have h11 := hJ j (by omega)
          have h12 := sumAt_ite_le (u := u) (s := []) (k := N) (half_pos hε).le
          linarith
      · rintro w (hw | hw)
        · obtain ⟨z, hz, h⟩ := hYZ w hw
          exact ⟨z, .inr hz, h⟩
        · exact ⟨u, .inl rfl, hw.1⟩
      · rintro w (hw | hw)
        · exact (hYp w hw).congr (fun _ _ ↦ rfl) fun t ht ↦ h9 t (hsep hw ht)
        · exact (h7 w hw).congr (fun t ht ↦ h2 u huN hu t (hw.1.trans ht)) fun _ _ ↦ rfl
      · rintro w (hw | hw) w' (hw' | hw') h
        · exact hYi w hw w' hw' h
        · exact (hsep hw h hw'.1).elim
        · exact (hsep hw' List.prefix_rfl (hw.1.trans h)).elim
        · exact h.eq_of_length (hw.2.1.trans hw'.2.1.symm)
      · rintro z (rfl | hz) t hzt ht h0
        · have h10 : t.take L <+: t := List.take_prefix _ _
          have h11 : (t.take L).length = L :=
            List.length_take_of_le ((le_max_right _ _).trans ht)
          exact ⟨t.take L, .inr ⟨List.prefix_take_iff.mpr ⟨hzt, huN.trans_le (by omega)⟩, h11,
            (hqq h0 : 0 < q t).trans_le (hqf.anti h10)⟩, h10⟩
        · obtain ⟨w, hw, hwt⟩ := h4 z hz t hzt ((le_max_left _ _).trans ht) (hqq h0)
          exact ⟨w, .inl hw, hwt⟩
  obtain ⟨q, hq, hqp, h1, -, h3, Y, hYf, -, hYp, hYi, L, h4⟩ := key W hWf subset_rfl
  exact ⟨q, hq, hqp, fun t ht ↦ h1 t (ht.trans hnN), h3, Y, hYf, hYp, hYi, max L N,
    fun t ht ↦ h4 (t.take N) (List.length_take_of_le ((le_max_right _ _).trans ht)) t
      (List.take_prefix _ _) ((le_max_left _ _).trans ht)⟩

/-- **The limit of a fusion.** -/
theorem NearlyFair.of_fusion {q : ℕ → List Bool → ℝ} (hq : ∀ n, NearlyFair (q n))
    (hagree : ∀ n t, t.length ≤ n → q (n + 1) t = q n t) {e : ℕ → ℝ} (he : Summable e)
    (hgap : ∀ n k, sumAt (gap (q (n + 1))) [] k ≤ sumAt (gap (q n)) [] k + e n) :
    ∃ m, NearlyFair m ∧ ∀ n t, t.length ≤ n → m t = q n t := by
  have h1 (n : ℕ) (t : List Bool) (ht : t.length ≤ n) : q t.length t = q n t := by
    induction n, ht using Nat.le_induction with
    | base => rfl
    | succ n hn ih => exact ih.trans (hagree n t hn).symm
  have h2 (n j k : ℕ) : sumAt (gap (q (n + j))) [] k ≤ sumAt (gap (q n)) [] k +
      (∑ i ∈ Finset.range (n + j), e i - ∑ i ∈ Finset.range n, e i) := by
    induction j with
    | zero => simp
    | succ j ih =>
      have := hgap (n + j) k
      rw [← Nat.add_assoc, Finset.sum_range_succ]
      linarith
  refine ⟨fun t ↦ q t.length t, ⟨⟨fun s ↦ (hq _).nonneg s, fun s ↦ ?_⟩, ?_⟩, h1⟩
  · have h (b : Bool) : (s ++ [b]).length ≤ s.length + 1 := by simp
    rw [h1 _ _ (h false), h1 _ _ (h true), h1 (s.length + 1) s (Nat.le_succ _), (hq _).add]
  · refine Metric.tendsto_atTop'.mpr fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := Metric.cauchySeq_iff'.mp he.hasSum.tendsto_sum_nat.cauchySeq _ (half_pos hε)
    obtain ⟨K, hK⟩ := eventually_atTop.mp ((hq n).tendsto.eventually_lt_const (half_pos hε))
    refine ⟨max K n, fun k hk ↦ ?_⟩
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le ((le_max_right _ _).trans hk.le)
    rw [Real.dist_0_eq_abs, abs_of_nonneg (sumAt_nonneg fun _ ↦ gap_nonneg)]
    have h3 : sumAt (gap fun t ↦ q t.length t) [] (n + j) =
        sumAt (gap (q (n + (j + 1)))) [] (n + j) := sumAt_congr fun t _ ht ↦ by
      have h (b : Bool) : (t ++ [b]).length ≤ n + (j + 1) := by
        simp only [List.length_append, List.length_singleton, ht, List.length_nil]
        omega
      rw [gap, gap, h1 _ _ (h false), h1 _ _ (h true)]
    have h4 := h2 n (j + 1) (n + j)
    have h5 := (abs_lt.mp (hn (n + (j + 1)) (Nat.le_add_right _ _))).2
    have h6 := hK (n + j) ((le_max_left _ _).trans hk.le)
    rw [h3]
    linarith

end TopologyByExample.MeasuredTrees
