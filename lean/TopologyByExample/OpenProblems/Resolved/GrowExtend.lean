/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GrowSpace
import Mathlib.Tactic
import TopologyByExample.OpenProblems.Resolved.GrowIrreducible

/-!
# Extensions given by continuous functions

Every continuous function on the space gives an extension of each stage: there is a closed set over
the set of later points which satisfies the requirements, and which has points with prescribed
values, approximately.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter Function Order

namespace TopologyByExample.OpenProblems.Resolved.CpGrow

namespace Run

variable {B : Book} {F : S → Set Q} {p : S → Q}

theorem avoid_closed_one (h : Run B F p) (δ : S) {E : Set Q} (hE : IsClosed E)
    (hN : Nwd (TT F δ) E) : ∃ α, ∀ b, α < b → tr (Lam δ) (p b) ∉ E := by
  have h1 (v : Fin 1 → Q) : NwdJ (TT F δ) ((fun y ↦ y 0) ⁻¹' E) Finset.univ v := fun O hO ↦ by
    obtain ⟨O', h1, h2, h3, h4⟩ := hN (O 0) (hO 0 (Finset.mem_univ _)).1
      (hO 0 (Finset.mem_univ _)).2
    refine ⟨fun _ ↦ O', fun j _ ↦ ?_, fun u hu _ ↦ h4 _ (hu 0 (Finset.mem_univ _))⟩
    obtain rfl : j = 0 := Subsingleton.elim _ _
    exact ⟨h1, h2, h3⟩
  obtain ⟨α, hα⟩ := h.avoid_closed δ (hE.preimage (continuous_apply (0 : Fin 1))) h1
  exact ⟨α, fun b hb ↦ hα (fun _ ↦ b) (injective_of_subsingleton _) fun _ ↦ hb⟩

/-- Near every point of the space after a suitable limit stage, a neighbourhood is somewhere dense
among the points before this stage. -/
theorem exists_dense (h : Run B F p) {s l a : S} (hl : Cl (TT F) p l) (hs : s < l) (ha : l ≤ a)
    {N : Set (Pt p)} (hN : IsOpen N) (haN : a ∈ N) : ∃ n, (TT F s ∩ bas s n).Nonempty ∧
      ∀ G, IsOpen G → (TT F s ∩ (G ∩ bas s n)).Nonempty →
        ∃ b, s ≤ b ∧ b ∈ N ∧ tr (Lam s) (p b) ∈ G ∩ bas s n := by
  obtain ⟨A, hA, h1⟩ := h.req (δ := l) (r := req2 (TT F) p l s) (Or.inr ⟨hl, s, hs, rfl⟩)
    (a := fun _ ↦ a) (fun _ ↦ ha) trivial (N := fun _ ↦ N) fun _ ↦ ⟨hN, haN⟩
  obtain ⟨n, hn, rfl⟩ := hA
  refine ⟨n, hn, fun G hG ⟨u, hu, huG⟩ ↦ ?_⟩
  obtain ⟨m, h2, h3⟩ := exists_basL (countable_Lam s) (y := u) (hG.inter (isOpen_bas s n))
    (by rwa [(h.full s).supp u hu])
  obtain ⟨z, ⟨h4, -, h5⟩, h6⟩ := h1 _ ⟨m, ⟨⟨u, hu, h2⟩, fun y hy ↦
    (tr_mem_bas le_rfl).1 (h3 y hy).2⟩, rfl⟩
  exact ⟨z (0 : Fin 1), h4, h6 (0 : Fin 1), h3 _ h5⟩

/-- Every function is bounded on a somewhere dense set of points, in every open set. -/
theorem exists_bounded (h : Run B F p) (s : S) (f : S → ℝ) {G : Set Q} (hG : IsOpen G)
    (hne : (TT F s ∩ G).Nonempty) : ∃ m : ℕ, ∃ x ∈ TT F s ∩ G, ∃ O, IsOpen O ∧ x ∈ O ∧
      ∀ G' ⊆ O, IsOpen G' → (TT F s ∩ G').Nonempty →
        ∃ b, s ≤ b ∧ tr (Lam s) (p b) ∈ G' ∧ |f b| ≤ m := by
  by_contra! hcon
  let E (m : ℕ) : Set Q :=
    closure ((fun b ↦ tr (Lam s) (p b)) '' {b | s ≤ b ∧ tr (Lam s) (p b) ∈ G ∧ |f b| ≤ m})
  have hE (m : ℕ) : Nwd (TT F s) (E m) := by
    intro O hO hOT
    by_cases hx : (TT F s ∩ (O ∩ G)).Nonempty
    · obtain ⟨x, hx, hxO, hxG⟩ := hx
      obtain ⟨G', h1, h2, h3, h4⟩ := hcon m x ⟨hx, hxG⟩ _ (hO.inter hG) ⟨hxO, hxG⟩
      refine ⟨G', h2, h1.trans inter_subset_left, h3, fun y hy hyE ↦ ?_⟩
      obtain ⟨_, hz, b, hb, rfl⟩ := mem_closure_iff.1 hyE G' h2 hy.2
      exact (h4 b hb.1 hz).not_ge hb.2.2
    · refine ⟨O, hO, Subset.rfl, hOT, fun y hy hyE ↦ hx ?_⟩
      obtain ⟨_, hz, b, hb, rfl⟩ := mem_closure_iff.1 hyE O hO hy.2
      exact ⟨_, h.mem hb.1, hz, hb.2.1⟩
  choose α hα using fun m ↦ h.avoid_closed_one s isClosed_closure (hE m)
  obtain ⟨b₀, hb₀⟩ := exists_bound α
  obtain ⟨b, h1, h2, h3⟩ := h.visit_open hG hne b₀
  obtain ⟨m, hm⟩ := exists_nat_ge |f b|
  exact hα m b ((hb₀ m).trans h1) (subset_closure ⟨b, ⟨h2, h3, hm⟩, rfl⟩)

/-- A set of points on which the function is locally bounded and has the prescribed values. -/
theorem exists_good (h : Run B F p) {s l : S} (hl : Cl (TT F) p l) (hs : s < l) {f : S → ℝ}
    (hf : Continuous (X := Pt p) f) {k : ℕ} {a : Fin k → S} (ha : ∀ j, l ≤ a j)
    {I : Fin k → S × ℕ} (hI : ∀ j, (I j).1 ≤ s ∧ p (a j) ∈ bas (I j).1 (I j).2)
    {u v : Fin k → ℝ} (huv : ∀ j, u j < f (a j) ∧ f (a j) < v j) :
    ∃ Z : Set S, (∀ b ∈ Z, s ≤ b) ∧
      (∀ G, IsOpen G → (TT F s ∩ G).Nonempty → ∃ N ⊆ G, IsOpen N ∧ (TT F s ∩ N).Nonempty ∧
        (∃ b ∈ Z, tr (Lam s) (p b) ∈ N) ∧
        ∃ x y : ℝ, ∀ b ∈ Z, tr (Lam s) (p b) ∈ N → x ≤ f b ∧ f b ≤ y) ∧
      ∀ j, ∃ W ⊆ bas (I j).1 (I j).2, IsOpen W ∧ (TT F s ∩ W).Nonempty ∧
        ∀ b ∈ Z, tr (Lam s) (p b) ∈ W → u j ≤ f b ∧ f b ≤ v j := by
  classical
  let N (j : Fin k) : Set (Pt p) := p ⁻¹' bas (I j).1 (I j).2 ∩ f ⁻¹' Ioo (u j) (v j)
  have hN (j) : IsOpen (N j) := ((isOpen_bas _ _).preimage (continuous_pt p)).inter
    (isOpen_Ioo.preimage hf)
  choose n hn hd using fun j ↦ h.exists_dense hl hs (ha j) (hN j) ⟨(hI j).2, huv j⟩
  obtain ⟨W, hW, hWd⟩ := exists_disjoint (h.full s).perf
    (V := fun j ↦ bas (I j).1 (I j).2 ∩ bas s (n j)) fun j ↦
      ⟨(isOpen_bas _ _).inter (isOpen_bas _ _), by
        obtain ⟨x, hx, hxn⟩ := hn j
        obtain ⟨b, h1, h2, h3⟩ := hd j univ isOpen_univ ⟨x, hx, trivial, hxn⟩
        exact ⟨_, h.mem h1, (tr_mem_bas (hI j).1).2 h2.1, h3.2⟩⟩
  let D (m : ℕ) : Set Q := {x | ∃ O, IsOpen O ∧ x ∈ O ∧ ∀ G' ⊆ O, IsOpen G' →
    (TT F s ∩ G').Nonempty → ∃ b, s ≤ b ∧ tr (Lam s) (p b) ∈ G' ∧ |f b| ≤ m}
  have hD (m) : IsOpen (D m) := isOpen_iff_mem_nhds.2 fun x ⟨O, h1, h2, h3⟩ ↦
    mem_of_superset (h1.mem_nhds h2) fun y hy ↦ ⟨O, h1, hy, h3⟩
  let V : Set Q := TT F s ∩ ⋃ j, W j
  let Z : Set S := {b | s ≤ b ∧ (∀ j, tr (Lam s) (p b) ∈ W j → u j ≤ f b ∧ f b ≤ v j) ∧
    ∀ m : ℕ, tr (Lam s) (p b) ∈ D m → tr (Lam s) (p b) ∉ closure V → |f b| ≤ m}
  refine ⟨Z, fun b hb ↦ hb.1, fun G hG hGT ↦ ?_, fun j ↦ ⟨W j, (hW j).2.1.trans inter_subset_left,
    (hW j).1, (hW j).2.2, fun b hb hbW ↦ hb.2.1 j hbW⟩⟩
  by_cases hj : ∃ j, (TT F s ∩ (G ∩ W j)).Nonempty
  · obtain ⟨j, hj⟩ := hj
    have hWn : W j ⊆ bas s (n j) := (hW j).2.1.trans inter_subset_right
    refine ⟨G ∩ W j, inter_subset_left, hG.inter (hW j).1, hj, ?_, u j, v j,
      fun b hb hbN ↦ hb.2.1 j hbN.2⟩
    obtain ⟨x, hx, hxG⟩ := hj
    obtain ⟨b, h1, h2, h3, -⟩ := hd j _ (hG.inter (hW j).1) ⟨x, hx, hxG, hWn hxG.2⟩
    refine ⟨b, ⟨h1, fun j' hj' ↦ ?_, fun m _ hm ↦ absurd (subset_closure (show _ ∈ V from
      ⟨h.mem h1, mem_iUnion.2 ⟨j, h3.2⟩⟩)) hm⟩, h3⟩
    obtain rfl : j' = j := by
      by_contra hne
      exact disjoint_left.1 (hWd _ _ hne) hj' h3.2
    exact ⟨h2.2.1.le, h2.2.2.le⟩
  · push Not at hj
    have hGV : ∀ x ∈ G, x ∉ closure V := fun x hx hxV ↦ by
      obtain ⟨y, hy, hyT, hyW⟩ := mem_closure_iff.1 hxV G hG hx
      obtain ⟨j, hyj⟩ := mem_iUnion.1 hyW
      exact (hj j).le ⟨hyT, hy, hyj⟩
    have hex : ∃ m, (TT F s ∩ (G ∩ D m)).Nonempty := by
      obtain ⟨m, x, hx, O, h1, h2, h3⟩ := h.exists_bounded s f hG hGT
      exact ⟨m, x, hx.1, hx.2, O, h1, h2, h3⟩
    obtain ⟨x, hxT, hxG, O, h1, h2, h3⟩ := Nat.find_spec hex
    refine ⟨G ∩ D (Nat.find hex), inter_subset_left, hG.inter (hD _), Nat.find_spec hex, ?_,
      -(Nat.find hex : ℝ), Nat.find hex, fun b hb hbN ↦
        abs_le.1 (hb.2.2 _ hbN.2 (hGV _ hbN.1))⟩
    obtain ⟨b, h4, h5, h6⟩ := h3 (O ∩ (G ∩ D (Nat.find hex))) inter_subset_left
      (h1.inter (hG.inter (hD _))) ⟨x, hxT, h2, hxG, O, h1, h2, h3⟩
    refine ⟨b, ⟨h4, fun j hbj ↦ absurd ((hj j).le ⟨h.mem h4, h5.2.1, hbj⟩)
      (notMem_empty _), fun m hm _ ↦ h6.trans ?_⟩, h5.2⟩
    exact_mod_cast Nat.find_min' hex ⟨_, h.mem h4, h5.2.1, hm⟩

/-- A continuous function gives an extension of every stage. -/
theorem exists_ext (h : Run B F p) {s l : S} (hl : Cl (TT F) p l) (hs : s < l) {f : S → ℝ}
    (hf : Continuous (X := Pt p) f) {k : ℕ} {a : Fin k → S} (ha : ∀ j, l ≤ a j)
    {I : Fin k → S × ℕ} (hI : ∀ j, (I j).1 ≤ s ∧ p (a j) ∈ bas (I j).1 (I j).2)
    {u v : Fin k → ℝ} (huv : ∀ j, u j < f (a j) ∧ f (a j) < v j) :
    ∃ K, Ext B.P (TT F) (col p f s) s K ∧ ∀ j, ∃ y ∈ K, y ∈ bas (I j).1 (I j).2 ∧
      (u j : EReal) ≤ y (cg s) ∧ y (cg s) ≤ v j := by
  obtain ⟨Z, hZs, hZ, hZv⟩ := h.exists_good hl hs hf ha hI huv
  let e (b : S) : Q := tr (Mid s) (col p f s b)
  have hes (b) : tr (Lam s) (e b) = tr (Lam s) (p b) := by
    rw [tr_tr (Lam_subset_Mid s), tr_Lam_col]
  have hef (b) : e b (cg s) = f b := (tr_apply_mem (cg_mem s) _).trans (col_cg p f s b)
  have hec : Continuous (X := Pt p) e := by
    refine (continuous_tr _).comp (continuous_pi fun i ↦ ?_)
    by_cases hi : i = cg s
    · subst hi
      exact (continuous_coe_real_ereal.comp hf).congr fun b ↦ (col_cg p f s b).symm
    · exact ((continuous_apply i).comp (continuous_pt p)).congr
        fun b ↦ (col_of_ne p f s b hi).symm
  have hTc := (h.full s).compact
  have hval {y : Q} (hy : y ∈ closure (e '' Z)) {N : Set Q} (hN : IsOpen N)
      (hyN : tr (Lam s) y ∈ N) {c d : ℝ}
      (hcd : ∀ b ∈ Z, tr (Lam s) (p b) ∈ N → c ≤ f b ∧ f b ≤ d) :
      (c : EReal) ≤ y (cg s) ∧ y (cg s) ≤ d := by
    have h1 : IsClosed {w : Q | (c : EReal) ≤ w (cg s) ∧ w (cg s) ≤ d} :=
      isClosed_Icc.preimage (continuous_apply (cg s))
    refine closure_minimal (s := e '' Z ∩ tr (Lam s) ⁻¹' N) ?_ h1 ?_
    · rintro _ ⟨⟨b, hb, rfl⟩, hbN⟩
      rw [mem_preimage, hes] at hbN
      simp only [mem_ofPred_eq, hef, EReal.coe_le_coe_iff]
      exact hcd b hb hbN
    · rw [inter_comm]
      exact (hN.preimage (continuous_tr _)).inter_closure ⟨hyN, hy⟩
  have himg : tr (Lam s) '' closure (e '' Z) = TT F s := by
    have h1 : IsCompact (tr (Lam s) '' closure (e '' Z)) :=
      isClosed_closure.isCompact.image (continuous_tr _)
    refine Subset.antisymm ?_ fun u hu ↦ ?_
    · rintro _ ⟨y, hy, rfl⟩
      refine closure_minimal ?_ (hTc.isClosed.preimage (continuous_tr (Lam s))) hy
      rintro _ ⟨b, hb, rfl⟩
      rw [mem_preimage, hes]
      exact h.mem (hZs b hb)
    · by_contra hcon
      obtain ⟨N, h2, -, -, ⟨b, hb, hbN⟩, -⟩ := hZ _ h1.isClosed.isOpen_compl ⟨u, hu, hcon⟩
      exact h2 hbN ⟨e b, subset_closure ⟨b, hb, rfl⟩, hes b⟩
  obtain ⟨K, hK, hKc, hKs⟩ := exists_semi isClosed_closure.isCompact (continuous_tr (Lam s)) himg
  have hsup : ∀ y ∈ K, tr (Mid s) y = y := fun y hy ↦ by
    refine closure_minimal ?_ (isClosed_eq (continuous_tr (Mid s)) continuous_id) (hK hy)
    rintro _ ⟨b, -, rfl⟩
    exact tr_tr Subset.rfl _
  refine ⟨K, ⟨hKc, hsup, hKs, fun O hO hne ↦ ?_, fun δ hδ r hr y hy hyU ↦ ?_⟩, fun j ↦ ?_⟩
  · obtain ⟨G, hG, hGT, h1⟩ := hKs.semi O hO hne
    obtain ⟨N, h2, h3, ⟨x, hx, hxN⟩, -, c, d, hcd⟩ := hZ G hG hGT
    obtain ⟨y, hy, rfl⟩ := h1 x ⟨hx, h2 hxN⟩
    refine ⟨O ∩ tr (Lam s) ⁻¹' N, hO.inter (h3.preimage (continuous_tr _)), inter_subset_left,
      ⟨y, hy.1, hy.2, hxN⟩, fun w hw hwi ↦ ?_⟩
    have h4 := hval (hK hw.1) h3 hw.2.2 hcd
    rcases hwi with h5 | h5
    · rw [h5] at h4; exact absurd h4.2 (by simp)
    · rw [h5] at h4; exact absurd h4.1 (by simp)
  · have hr' : r ∈ Rq (B.P δ) (TT F) p δ := by
      rwa [← ((agree_col (TT F) p f s).mono hδ).rq] at hr
    have hyc (j) : y j ∈ closure (e '' {b | δ ≤ b}) := by
      rcases hy j with h1 | ⟨b, h1, -, h2⟩
      · exact closure_mono (image_mono fun b hb ↦ hδ.trans (hZs b hb)) (hK h1)
      · exact subset_closure ⟨b, h1, h2.symm⟩
    have hyt (j) : tr (Mid s) (y j) = y j := by
      rcases hy j with h1 | ⟨b, -, -, h2⟩
      · exact hsup _ h1
      · rw [h2, tr_tr Subset.rfl]
    intro H hH hyH
    simp only [hyt] at hyH
    obtain ⟨V, hV, hVs⟩ := isOpen_pi_iff'.1 (hH.inter (Rq.u_open hr)) _ ⟨hyH, hyU⟩
    choose b hb using fun j ↦ (mem_closure_iff.1 (hyc j) (V j) (hV j).1 (hV j).2)
    choose hbV c hc hcb using hb
    have h1 : (fun j ↦ e (c j)) ∈ H ∩ r.U := hVs fun j _ ↦ by rw [hcb]; exact hbV j
    have h2 : (fun j ↦ p (c j)) ∈ r.U := (Rq.u_iff hr fun j ↦ by
      rw [← tr_tr (Lam_mono hδ) (e (c j)), hes, tr_tr (Lam_mono hδ)]).1 h1.2
    obtain ⟨V', hV', hVs'⟩ := isOpen_pi_iff'.1 hH _ h1.1
    obtain ⟨A, hA, h3⟩ := h.req hr' (a := c) hc h2 (N := fun j ↦ e ⁻¹' V' j) fun j ↦
      ⟨(hV' j).1.preimage hec, (hV' j).2⟩
    refine ⟨A, hA, fun a' ha' ↦ ?_⟩
    obtain ⟨z, hz, h4⟩ := h3 a' ha'
    exact ⟨z, hz, hVs' fun j _ ↦ h4 j⟩
  · obtain ⟨W, h1, h2, ⟨x, hx, hxW⟩, h3⟩ := hZv j
    obtain ⟨y, hy, rfl⟩ := hKs.onto x hx
    exact ⟨y, hy, (tr_mem_bas (hI j).1).1 (h1 hxW), hval (hK hy) h2 hxW h3⟩

end Run

end TopologyByExample.OpenProblems.Resolved.CpGrow
