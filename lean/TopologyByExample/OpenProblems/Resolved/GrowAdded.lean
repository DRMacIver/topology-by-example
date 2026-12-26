/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GrowRight
public import TopologyByExample.OpenProblems.Resolved.GrowExtend
import Mathlib.Tactic

/-!
# Approximation by the added functions

Let `M` be a set of continuous functions. The functions added after a right stage approximate every
element of `M` on finite sets which contain no point between the stage and a suitable later
stage.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter Function Order

namespace TopologyByExample.OpenProblems.Resolved.CpGrow

theorem exists_sup (δ : S) :
    ∃ σ, IsLim σ ∧ (∀ n, succ^[n] δ < σ) ∧ ∀ t < σ, ∃ n, t ≤ succ^[n] δ := by
  obtain ⟨b, hb⟩ := exists_bound fun n ↦ succ^[n] δ
  obtain ⟨σ, hσ, hmin⟩ := wellFounded_lt.has_min {b | ∀ n, succ^[n] δ < b} ⟨b, hb⟩
  have h1 (t : S) (ht : t < σ) : ∃ n, t ≤ succ^[n] δ := by
    by_contra! hcon
    exact hmin t hcon ht
  refine ⟨σ, ⟨⟨_, hσ 0⟩, fun t ht ↦ ?_⟩, hσ, h1⟩
  obtain ⟨n, hn⟩ := h1 t ht
  exact ⟨succ^[n + 1] δ, hσ _, by
    rw [iterate_succ_apply']; exact hn.trans_lt (lt_succ _)⟩

namespace Run

variable {B : Book} {F : S → Set Q} {p : S → Q}

/-- The stages with cofinally dense points contain a closed unbounded set. -/
theorem exists_club (h : Run B F p) : ∃ C, IsClub C ∧ ∀ δ ∈ C, Cl (TT F) p δ := by
  have h1 (t : S) : ∃ b, ∀ x : Iic t × ℕ, (TT F x.1 ∩ bas x.1 x.2).Nonempty →
      ∃ c, t < c ∧ c < b ∧ p c ∈ bas x.1 x.2 := by
    have := (countable_Iic t).to_subtype
    have h2 (x : Iic t × ℕ) : ∃ c, (TT F x.1 ∩ bas x.1 x.2).Nonempty →
        t < c ∧ p c ∈ bas x.1 x.2 := by
      by_cases hx : (TT F x.1 ∩ bas x.1 x.2).Nonempty
      · obtain ⟨c, h2, -, h3⟩ := h.visit hx t
        exact ⟨c, fun _ ↦ ⟨h2, h3⟩⟩
      · exact ⟨t, fun h' ↦ absurd h' hx⟩
    choose c hc using h2
    obtain ⟨b, hb⟩ := exists_bound c
    exact ⟨b, fun x hx ↦ ⟨c x, (hc x hx).1, hb x, (hc x hx).2⟩⟩
  choose φ hφ using h1
  refine ⟨_, isClub_closed φ, fun δ hδ ↦ ⟨hδ.1, fun s hs n hn t ht ↦ ?_⟩⟩
  obtain ⟨c, h2, h3, h4⟩ := hφ (max s t) (⟨s, mem_Iic.2 (le_max_left _ _)⟩, n) hn
  exact ⟨c, (le_max_right _ _).trans_lt h2, h3.trans (hδ.2 _ (max_lt hs ht)), h4⟩

/-- The tuples of points at which an added function satisfies the conditions `dd`. -/
def Hit (B : Book) (p : S → Q) (δ : S) {k : ℕ} (c₀ : Cond) (dd : Finset (Fin k × ℚ × ℚ)) :
    Set (Fin k → Q) :=
  {y | ∃ n, Adm (B.P δ) δ (fun b ↦ p b (cg (succ^[n] δ))) ∧
    Sat c₀ (fun b ↦ p b (cg (succ^[n] δ))) ∧ ∀ e ∈ dd, ((e.2.1 : ℝ) : EReal) <
      y e.1 (cg (succ^[n] δ)) ∧ y e.1 (cg (succ^[n] δ)) < ((e.2.2 : ℝ) : EReal)}

theorem isOpen_hit (B : Book) (p : S → Q) (δ : S) {k : ℕ} (c₀ : Cond)
    (dd : Finset (Fin k × ℚ × ℚ)) : IsOpen (Hit B p δ c₀ dd) := by
  have : Hit B p δ c₀ dd = ⋃ n, ⋃ (_ : Adm (B.P δ) δ (fun b ↦ p b (cg (succ^[n] δ))) ∧
      Sat c₀ (fun b ↦ p b (cg (succ^[n] δ)))), ⋂ e ∈ dd, {y : Fin k → Q | ((e.2.1 : ℝ) : EReal) <
      y e.1 (cg (succ^[n] δ)) ∧ y e.1 (cg (succ^[n] δ)) < ((e.2.2 : ℝ) : EReal)} := by
    ext y
    simp only [Hit, mem_ofPred_eq, mem_iUnion, mem_iInter, exists_prop, and_assoc]
  rw [this]
  exact isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ isOpen_biInter_finset fun e _ ↦
    (isOpen_Ioo (a := ((e.2.1 : ℝ) : EReal)) (b := ((e.2.2 : ℝ) : EReal))).preimage
      ((continuous_apply (A := fun _ : Ix ↦ EReal) (cg (succ^[n] δ))).comp
        (continuous_apply (A := fun _ : Fin k ↦ Q) e.1))

/-- The boundary of an open set of tuples contains no tuples of late points. -/
theorem avoid_boundary (h : Run B F p) (σ : S) {k : ℕ} {W : Set (Fin k → Q)} (hW : IsOpen W) :
    ∃ α, ∀ a : Fin k → S, Injective a → (∀ j, α < a j) →
      (fun j ↦ tr (Lam σ) (p (a j))) ∈ closure (W ∩ {y | ∀ j, y j ∈ TT F σ}) →
      (fun j ↦ tr (Lam σ) (p (a j))) ∈ W := by
  have h1 (v : Fin k → Q) : NwdJ (TT F σ) (closure (W ∩ {y | ∀ j, y j ∈ TT F σ}) \ W)
      Finset.univ v := fun O hO ↦ by
    by_cases hex : ∃ y ∈ W, ∀ j, y j ∈ TT F σ ∩ O j
    · obtain ⟨y, hy, hyO⟩ := hex
      obtain ⟨V, hV, hVs⟩ := isOpen_pi_iff'.1 hW _ hy
      exact ⟨fun j ↦ O j ∩ V j, fun j hj ↦ ⟨(hO j hj).1.inter (hV j).1, inter_subset_left,
        y j, (hyO j).1, (hyO j).2, (hV j).2⟩, fun u hu _ huE ↦
        huE.2 (hVs fun j _ ↦ (hu j (Finset.mem_univ j)).2.2)⟩
    · refine ⟨O, fun j hj ↦ ⟨(hO j hj).1, Subset.rfl, (hO j hj).2⟩, fun u hu _ huE ↦ hex ?_⟩
      obtain ⟨y, h1, h2, h3⟩ := mem_closure_iff.1 huE.1 (univ.pi O)
        (isOpen_set_pi finite_univ fun j _ ↦ (hO j (Finset.mem_univ j)).1)
        fun j _ ↦ (hu j (Finset.mem_univ j)).2
      exact ⟨y, h2, fun j ↦ ⟨h3 j, h1 j trivial⟩⟩
  obtain ⟨α, hα⟩ := h.avoid_closed σ (isClosed_closure.sdiff hW) h1
  refine ⟨α, fun a h1 h2 h3 ↦ ?_⟩
  by_contra hcon
  exact hα a h1 h2 ⟨h3, hcon⟩

/-- A rational interval around the value of `f` inside the given intervals. -/
theorem exists_rat_interval {k : ℕ} (dd : Finset (Fin k × ℚ × ℚ)) {f : S → ℝ} {a : Fin k → S}
    (hdd : ∀ e ∈ dd, ((e.2.1 : ℝ) : EReal) < f (a e.1) ∧
      (f (a e.1) : EReal) < ((e.2.2 : ℝ) : EReal))
    (j : Fin k) : ∃ J : ℚ × ℚ, ((J.1 : ℝ) < f (a j) ∧ f (a j) < J.2) ∧ ∀ e ∈ dd, e.1 = j →
      ∀ x : EReal, ((J.1 : ℝ) : EReal) ≤ x → x ≤ ((J.2 : ℝ) : EReal) →
        ((e.2.1 : ℝ) : EReal) < x ∧ x < ((e.2.2 : ℝ) : EReal) := by
  have ho : IsOpen (⋂ e ∈ dd, ⋂ (_ : e.1 = j), Ioo (e.2.1 : ℝ) e.2.2) :=
    isOpen_biInter_finset fun e _ ↦ isOpen_iInter_of_finite fun _ ↦ isOpen_Ioo
  have hm : f (a j) ∈ ⋂ e ∈ dd, ⋂ (_ : e.1 = j), Ioo (e.2.1 : ℝ) e.2.2 :=
    mem_iInter₂.2 fun e he ↦ mem_iInter.2 fun hj ↦ by
      subst hj
      exact ⟨EReal.coe_lt_coe_iff.1 (hdd e he).1, EReal.coe_lt_coe_iff.1 (hdd e he).2⟩
  obtain ⟨l, r, h2, h3⟩ := mem_nhds_iff_exists_Ioo_subset.1 (ho.mem_nhds hm)
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h2.1
  obtain ⟨q', hq3, hq4⟩ := exists_rat_btwn h2.2
  refine ⟨(q, q'), ⟨hq2, hq3⟩, fun e he hj x hx1 hx2 ↦ ?_⟩
  have h4 := mem_iInter.1 (mem_iInter₂.1 (h3 ⟨hq1, hq2.trans h2.2⟩) e he) hj
  have h5 := mem_iInter.1 (mem_iInter₂.1 (h3 ⟨h2.1.trans hq3, hq4⟩) e he) hj
  exact ⟨(EReal.coe_lt_coe_iff.2 h4.1).trans_le hx1, hx2.trans_lt (EReal.coe_lt_coe_iff.2 h5.2)⟩

/-- The added functions meet every open set of tuples that is met by an element of `M`. -/
theorem hit_dense (h : Run B F p) {M : Set (S → ℝ)}
    (hM : ∀ f ∈ M, Continuous (X := Pt p) f) {δ σ l : S} (hδ : Right B p M δ)
    (hσ : IsLim σ ∧ (∀ n, succ^[n] δ < σ) ∧ ∀ t < σ, ∃ n, t ≤ succ^[n] δ) (hl : Cl (TT F) p l)
    (hσl : σ < l) {f : S → ℝ} (hf : f ∈ M) {k : ℕ} {a : Fin k → S} (ha : ∀ j, l ≤ a j) {c₀ : Cond}
    {dd : Finset (Fin k × ℚ × ℚ)} (hc : ∀ e ∈ c₀, e.1 < δ)
    (hs : Sat (addCond c₀ dd a) fun b ↦ (f b : EReal)) :
    (fun j ↦ tr (Lam σ) (p (a j))) ∈
      closure (Hit B p δ c₀ dd ∩ {y | ∀ j, y j ∈ TT F σ}) := by
  refine mem_closure_iff.2 fun O hO haO ↦ ?_
  obtain ⟨h1, h2⟩ := sat_addCond.1 hs
  choose J hJ hJd using exists_rat_interval dd h2
  obtain ⟨t, -, ht, H, hH, h3, h4⟩ := exists_tuple_limit hσ.1 hO haO (hσ.2.1 0)
  obtain ⟨n, h5, h6⟩ := exists_basL_tuple (countable_Lam t) hH h3
  obtain ⟨m, hm⟩ := hσ.2.2 t ht
  obtain ⟨i, him, hi⟩ := h.good.request δ ⟨c₀, k, fun j ↦ (t, n j), J⟩ hc (fun _ ↦ ⟨m, hm⟩) m
  have hts : t ≤ succ^[i] δ := hm.trans (monotone_iterate_of_id_le (fun x ↦ le_succ x) him δ)
  obtain ⟨K, hK, hKj⟩ := h.exists_ext hl ((hσ.2.1 i).trans hσl) (hM f hf) ha
    (I := fun j ↦ (t, n j)) (fun j ↦ ⟨hts, h5 j⟩) (u := fun j ↦ ((J j).1 : ℝ))
    (v := fun j ↦ ((J j).2 : ℝ)) hJ
  obtain ⟨h7, h8⟩ := (h.stage (succ^[i] δ)).greedy δ i hδ.lim rfl
    ⟨f, K, hK, adm_of_mem hδ hf, hi ▸ ⟨hc, h1, hKj⟩⟩
  rw [hi] at h8
  obtain ⟨-, h9, h10⟩ := h8
  choose y hy hyn hyJ using h10
  have hsσ : succ (succ^[i] δ) < σ := by
    have := hσ.2.1 (i + 1)
    rwa [iterate_succ_apply'] at this
  rw [← TT_succ (h.stage _)] at hy
  choose w hw hwy using fun j ↦ ((h.full σ).semi _ hsσ.le).onto (y j) (hy j)
  have hwn (j) : w j ∈ bas t (n j) :=
    (tr_mem_bas (hts.trans (le_succ _))).1 (by rw [hwy]; exact hyn j)
  have hwc (j) : w j (cg (succ^[i] δ)) = y j (cg (succ^[i] δ)) := by
    rw [← hwy, tr_apply_mem (some_mem_Lam.2 (lt_succ _))]
  refine ⟨w, ?_, ⟨i, h7, h9, fun e he ↦ ?_⟩, hw⟩
  · have := h4 w (h6 w hwn)
    rwa [show (fun j ↦ tr (Lam σ) (w j)) = w from funext fun j ↦ (hw j).1] at this
  · exact hJd e.1 e he rfl _ (by rw [hwc]; exact (hyJ e.1).1) (by rw [hwc]; exact (hyJ e.1).2)

/-- The added functions approximate the elements of `M`. -/
theorem exists_added (h : Run B F p) {M : Set (S → ℝ)}
    (hM : ∀ f ∈ M, Continuous (X := Pt p) f) {δ : S} (hδ : Right B p M δ) :
    ∃ α, δ ≤ α ∧ ∀ l, α < l → Cl (TT F) p l → ∀ f ∈ M, ∀ c : Cond,
      Sat c (fun b ↦ (f b : EReal)) → (∀ e ∈ c, e.1 < δ ∨ l ≤ e.1) →
      ∃ n, Adm (B.P δ) δ (fun b ↦ p b (cg (succ^[n] δ))) ∧
        Sat c (fun b ↦ p b (cg (succ^[n] δ))) := by
  obtain ⟨σ, hσ⟩ := exists_sup δ
  have := (countable_condLt δ).to_subtype
  choose α hα using fun x : Σ k : ℕ, {c : Cond | ∀ e ∈ c, e.1 < δ} × Finset (Fin k × ℚ × ℚ) ↦
    h.avoid_boundary σ (isOpen_hit B p δ x.2.1.val x.2.2)
  obtain ⟨b, hb⟩ := exists_bound α
  refine ⟨max b σ, (hσ.2.1 0).le.trans (le_max_right _ _), fun l hl hcl f hf c hc hcδ ↦ ?_⟩
  obtain ⟨k, a, dd, hinj, ha, hadd⟩ := exists_split δ c
  have hal (j) : l ≤ a j := by
    obtain ⟨h1, e, he, hej⟩ := ha j
    rcases hcδ e he with h2 | h2
    · exact absurd (hej ▸ h2) h1.not_gt
    · exact h2.trans hej.le
  have h1 := h.hit_dense hM hδ hσ hcl ((le_max_right _ _).trans_lt hl) hf hal (low_lt δ c)
    (dd := dd) (hadd.symm ▸ hc)
  obtain ⟨n, h2, h3, h4⟩ := hα ⟨k, ⟨_, low_lt δ c⟩, dd⟩ a hinj
    (fun j ↦ (hb _).trans ((le_max_left _ _).trans_lt (hl.trans_le (hal j)))) h1
  refine ⟨n, h2, ?_⟩
  rw [← hadd]
  refine sat_addCond.2 ⟨h3, fun e he ↦ ?_⟩
  have h5 := h4 e he
  simpa only [tr_apply_mem (some_mem_Lam.2 (hσ.2.1 n))] using h5

end Run

end TopologyByExample.OpenProblems.Resolved.CpGrow
