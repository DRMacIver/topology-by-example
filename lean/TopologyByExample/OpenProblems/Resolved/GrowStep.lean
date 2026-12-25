/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GrowCohen
import Mathlib.Tactic

/-!
# One stage of the construction

If all earlier stages satisfy the conditions of the construction, then the next stage can be chosen
such that it satisfies them.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter Function Order

namespace TopologyByExample.OpenProblems.Resolved.CpGrow

theorem countable_Iic (s : S) : (Iic s).Countable :=
  (to_countable (Iio (succ s))).mono fun _ h ↦ mem_Iio.2 (lt_succ_of_le (mem_Iic.1 h))

/-- The truncated point of an ordinal before `s`, or zero. -/
def optPt (p : S → Q) (δ s : S) : Option (Iio s) → Q
  | none => 0
  | some b => tr (Lam δ) (p b)

/-- The choice of the new point. -/
theorem exists_point {B : Book} {T : S → Set Q} {p p₀ : S → Q} {s : S}
    (hf : ∀ t ≤ s, Full B.P T p₀ t) {F : Set Q} (hF : Ext B.P T p s F) :
    ∃ x ∈ F, (∀ i ∈ Mid s, ∃ r : ℝ, x i = r) ∧
      ((B.q s).1 ≤ s → (T (B.q s).1 ∩ bas (B.q s).1 (B.q s).2).Nonempty →
        x ∈ bas (B.q s).1 (B.q s).2) ∧
      ∀ δ ≤ s, ∀ E ∈ Fam B T p δ s, ∀ J : Finset (Fin E.1), ∀ j₀ ∈ J, ∀ a : Fin E.1 → S,
        (∀ j ∉ J, a j < s) → NwdJ (T δ) E.2 J (fun j ↦ tr (Lam δ) (p (a j))) →
        NwdJ (T δ) E.2 (J.erase j₀)
          (update (fun j ↦ tr (Lam δ) (p (a j))) j₀ (tr (Lam δ) x)) := by
  classical
  have hs := hf s le_rfl
  let W (δ : S) (E : Σ k : ℕ, Set (Fin k → Q)) (i : Finset (Fin E.1) × Fin E.1 ×
      (Fin E.1 → Option (Iio s)) × (Fin E.1 → ℕ)) : Set Q :=
    tr (Lam δ) ⁻¹' Bad (T δ) E.2 i.1 i.2.1 (fun j ↦ optPt p δ s (i.2.2.1 j))
      fun j ↦ basL (Lam δ) (i.2.2.2 j)
  let I : Set (Set Q) := (inft '' Mid s) ∪ ⋃ δ ∈ Iic s, ⋃ E ∈ Fam B T p δ s, range (W δ E)
  have hI : I.Countable := ((countable_Mid s).image _).union
    ((countable_Iic s).biUnion fun δ _ ↦ (countable_fam B T p δ s).biUnion
      fun E _ ↦ countable_range _)
  let I' : Set (Set Q) := {C | C ∈ I ∧ IsClosed C ∧ Nwd F C}
  have : Countable I' := (hI.mono fun C (h : C ∈ I') ↦ h.1).to_subtype
  have hse (δ : S) (hδ : δ ≤ s) : Semi F (T δ) (tr (Lam δ)) :=
    ((hs.semi δ hδ).comp hF.semi).congr fun y _ ↦ tr_tr (Lam_mono hδ) y
  let O : Set Q := if (B.q s).1 ≤ s ∧ (T (B.q s).1 ∩ bas (B.q s).1 (B.q s).2).Nonempty then
    bas (B.q s).1 (B.q s).2 else univ
  have hO : IsOpen O := by
    by_cases h : (B.q s).1 ≤ s ∧ (T (B.q s).1 ∩ bas (B.q s).1 (B.q s).2).Nonempty
    · simp only [O, h, and_self, ite_true]; exact isOpen_bas _ _
    · simp only [O, h, ite_false]; exact isOpen_univ
  have hFO : (F ∩ O).Nonempty := by
    by_cases h : (B.q s).1 ≤ s ∧ (T (B.q s).1 ∩ bas (B.q s).1 (B.q s).2).Nonempty
    · obtain ⟨u, hu, hu'⟩ := h.2
      obtain ⟨y, hy, rfl⟩ := (hse _ h.1).onto u hu
      refine ⟨y, hy, ?_⟩
      simp only [O, h, and_self, ite_true]
      exact (tr_mem_bas le_rfl).1 hu'
    · obtain ⟨u, hu⟩ := hs.nonempty
      obtain ⟨y, hy, -⟩ := hF.semi.onto u hu
      exact ⟨y, hy, by simp only [O, h, ite_false, mem_univ]⟩
  obtain ⟨x, ⟨hxF, hxO⟩, hx⟩ := exists_generic hF.compact (E := fun C : I' ↦ C.val)
    (fun C ↦ C.property.2.1) (fun C ↦ C.property.2.2) hO hFO
  refine ⟨x, hxF, fun i hi ↦ ?_, fun h1 h2 ↦ ?_, fun δ hδ E hE J j₀ hj a ha hN ↦ ?_⟩
  · have hcl : IsClosed (inft i) := (isClosed_singleton.preimage (continuous_apply i)).union
      (isClosed_singleton.preimage (continuous_apply i))
    have hn : Nwd F (inft i) := by
      rcases hi with rfl | hi
      · exact hF.fin
      · refine ((hs.fin i hi).preimage hF.semi (continuous_tr _)).mono fun y hy ↦ ?_
        simpa only [inft, mem_preimage, mem_ofPred_eq, tr_apply_mem hi] using hy
    have := hx ⟨inft i, Or.inl ⟨i, hi, rfl⟩, hcl, hn⟩
    simp only [inft, mem_ofPred_eq, not_or] at this
    exact ⟨(x i).toReal, (EReal.coe_toReal this.1 this.2).symm⟩
  · simpa only [O, h1, h2, and_self, ite_true] using hxO
  · let a' : Fin E.1 → Option (Iio s) := fun j ↦ if h : a j < s then some ⟨a j, h⟩ else none
    have ha' (j) (h : j ∉ J) : optPt p δ s (a' j) = tr (Lam δ) (p (a j)) := by
      simp only [a', ha j h, dite_true, optPt]
    have hN' : NwdJ (T δ) E.2 J (fun j ↦ optPt p δ s (a' j)) :=
      hN.congr fun j h ↦ (ha' j h).symm
    refine (nwdJ_erase (countable_Lam δ) (hf δ hδ).supp (Fam.isClosed hE) (J := J) (j₀ := j₀)
      (v := fun j ↦ optPt p δ s (a' j)) (w := tr (Lam δ) x) fun n hn hb ↦ ?_).congr fun j h ↦ ?_
    · refine hx ⟨W δ E (J, j₀, a', n), Or.inr (mem_iUnion₂.2 ⟨δ, hδ, mem_iUnion₂.2
        ⟨E, hE, _, rfl⟩⟩), (isClosed_bad (Fam.isClosed hE) _ _ _ _).preimage (continuous_tr _),
        (nwd_bad hN' hj fun j hj hne ↦ ⟨isOpen_basL (countable_Lam δ) _, hn j hj hne⟩).preimage
          (hse δ hδ) (continuous_tr _)⟩ hb
    · rcases eq_or_ne j j₀ with rfl | hne
      · rw [update_self, update_self]
      · rw [update_of_ne hne, update_of_ne hne]
        exact ha' j fun h' ↦ h (Finset.mem_erase.2 ⟨hne, h'⟩)

/-- The values of the second function. -/
def bit (b : Bool) : ℝ := if b then 1 else 0

/-- The requirements after the choice of a generic function. -/
theorem inv_cohen {P : S → Set Cond} {T : S → Set Q} {p p' : S → Q} {s : S} {F : Set Q}
    (hF : Ext P T p s F) (hT : ∀ t < s, Perf (T t) ∧ ∀ y ∈ T t, tr (Lam t) y = y)
    {C : S → Bool}
    (hC : ∀ δ ≤ s, ∀ A ∈ Sets (P δ) T p δ, ∀ n : Fin A.1 → ℕ,
      (∀ e : Finset S, ∃ z ∈ A.2, (∀ j, p (z j) ∈ basL (Mid s) (n j)) ∧ Injective z ∧
        ∀ j, z j ∉ e) →
      ∀ ε : Fin A.1 → Bool, ∃ z ∈ A.2, (∀ j, p (z j) ∈ basL (Mid s) (n j)) ∧ ∀ j, C (z j) = ε j)
    (hp : ∀ b < s, tr (Mid s) (p' b) = tr (Mid s) (p b)) (hpC : ∀ b < s, p' b (cc s) = bit (C b))
    (hps : tr (Mid s) (p' s) ∈ F) (hp1 : p' s (cc s) = 1) :
    Inv P T p' (Lam (succ s)) s (Iic s) F := by
  classical
  intro δ hδ r hr y hy hyU
  have hAg : Agree s T T p' p :=
    ⟨fun _ _ ↦ rfl, fun b hb ↦ tr_eq_of_subset (Lam_subset_Mid s) (hp b hb)⟩
  rw [(hAg.mono hδ).rq] at hr
  have hccm : cc s ∈ Lam (succ s) := Lam_succ s ▸ mem_insert _ _
  have h1 : ∀ j, ∃ ε : Bool, y j (cc s) = bit ε := by
    intro j
    rcases hy j with h | ⟨b, h1, h2, h3⟩
    · refine ⟨false, ?_⟩
      rw [← hF.supp _ h, tr_apply_not_mem (cc_not_mem s)]
      simp [bit]
    · rw [h3, tr_apply_mem hccm]
      rcases (mem_Iic.1 h2).lt_or_eq with h | rfl
      · exact ⟨_, hpC b h⟩
      · exact ⟨true, by simp [hp1, bit]⟩
  choose ε hε using h1
  have hup (w : Q) (e : EReal) (he : w (cc s) = e) :
      tr (Lam (succ s)) w = update (tr (Mid s) w) (cc s) e := by
    funext i
    by_cases hi : i = cc s
    · rw [hi, update_self, tr_apply_mem hccm, he]
    · rw [update_of_ne hi]
      by_cases hi' : i ∈ Mid s
      · rw [tr_apply_mem hi', tr_apply_mem (Mid_subset s hi')]
      · rw [tr_apply_not_mem hi', tr_apply_not_mem fun h ↦ ?_]
        rw [Lam_succ] at h
        exact h.elim hi hi'
  have hU' : (fun j ↦ tr (Mid s) (y j)) ∈ r.U :=
    (Rq.u_iff hr fun j ↦ tr_tr ((Lam_mono hδ).trans (Lam_subset_Mid s)) (y j)).2 hyU
  have hpr := hF.inv δ hδ r hr (fun j ↦ tr (Mid s) (y j)) (fun j ↦ ?_) hU'
  · intro H hH hyH
    let H' : Set (Fin r.k → Q) := {u | (fun j ↦ update (u j) (cc s) (bit (ε j) : EReal)) ∈ H}
    have hH' : IsOpen H' := hH.preimage (continuous_pi fun j ↦
      (continuous_apply j).update (cc s) continuous_const)
    have hyH' : (fun j ↦ tr (Mid s) (y j)) ∈ H' := by
      simpa only [H', mem_ofPred_eq, ← hup (y _) _ (hε _)] using hyH
    obtain ⟨n, hn, hn'⟩ := exists_basL_tuple (countable_Mid s) hH' hyH'
    have hbo : IsOpen {u : Fin r.k → Q | ∀ j, u j ∈ basL (Mid s) (n j)} := by
      simp only [ofPred_forall]
      exact isOpen_iInter_of_finite fun j ↦
        (isOpen_basL (countable_Mid s) _).preimage (continuous_apply j)
    obtain ⟨A, hA, h2⟩ := hpr _ hbo fun j ↦ by
      rw [tr_mem_basL (countable_Mid s), tr_mem_basL (countable_Mid s)]; exact hn j
    refine ⟨A, hA, fun a ha ↦ ?_⟩
    have hav (e : Finset S) : ∃ z ∈ a, (∀ j, p (z j) ∈ basL (Mid s) (n j)) ∧ Injective z ∧
        ∀ j, z j ∉ e := by
      obtain ⟨a', ha', h5⟩ := Rq.avoid (fun t ht ↦ hT t (ht.trans_le hδ)) hr hA ha e
      obtain ⟨z, hz, h6⟩ := h2 a' ha'
      exact ⟨z, (h5 z hz).1, fun j ↦ (tr_mem_basL (countable_Mid s)).1 (h6 j), (h5 z hz).2⟩
    obtain ⟨z, hz, h3, h4⟩ := hC δ hδ _ (mem_sets hr hA ha) n hav ε
    refine ⟨z, hz, ?_⟩
    have hzs (j) : z j < s := (Rq.lt hr hA ha hz j).trans_le hδ
    have h5 : (fun j ↦ update (tr (Mid s) (p (z j))) (cc s) (bit (ε j) : EReal)) ∈ H :=
      hn' (fun j ↦ p (z j)) h3
    have h6 (j) : tr (Lam (succ s)) (p' (z j)) =
        update (tr (Mid s) (p (z j))) (cc s) (bit (ε j) : EReal) := by
      rw [hup _ _ ((hpC _ (hzs j)).trans (by rw [h4 j])), hp _ (hzs j)]
    simpa only [h6] using h5
  · rcases hy j with h | ⟨b, h1, h2, h3⟩
    · exact Or.inl (by rwa [hF.supp _ h])
    · rw [h3, tr_tr (Mid_subset s)]
      rcases (mem_Iic.1 h2).lt_or_eq with h | rfl
      · exact Or.inr ⟨b, h1, h, hp b h⟩
      · exact Or.inl hps

/-- The next stage can be chosen. -/
theorem exists_stage (B : Book) {T : S → Set Q} {p : S → Q} {s : S}
    (hf : ∀ t ≤ s, Full B.P T p t) :
    ∃ (g c : S → ℝ) (w : Ix → ℝ) (F : Set Q), ∀ p' : S → Q,
      (∀ b < s, (∀ i ∈ Lam s, p' b i = p b i) ∧ p' b (cg s) = g b ∧ p' b (cc s) = c b) →
      (∀ i ∈ Lam (succ s), p' s i = w i) → Stage B T p' s F := by
  classical
  obtain ⟨g, F, hF, hgr⟩ := exists_col B (hf s le_rfl)
  obtain ⟨x, hxF, hxr, hxq, hxg⟩ := exists_point hf hF
  have hZ : (⋃ δ ∈ Iic s, ⋃ A ∈ Sets (B.P δ) T (col p g s) δ, range fun n : Fin A.1 → ℕ ↦
      (⟨A.1, {z | z ∈ A.2 ∧ ∀ j, col p g s (z j) ∈ basL (Mid s) (n j)}⟩ :
        Σ k : ℕ, Set (Fin k → S))).Countable :=
    (countable_Iic s).biUnion fun δ _ ↦ (countable_sets _ _ _ _).biUnion
      fun A _ ↦ countable_range _
  obtain ⟨C, hC⟩ := exists_cohen (hZ.mono (inter_subset_left
    (t := {A | ∀ e : Finset S, ∃ z ∈ A.2, Injective z ∧ ∀ j, z j ∉ e}))) fun A hA ↦ hA.2
  refine ⟨g, fun b ↦ bit (C b), fun i ↦ if i = cc s then 1 else (x i).toReal, F,
    fun p' hp' hw ↦ ?_⟩
  have hx1 (i) (hi : i ∈ Mid s) : p' s i = x i := by
    obtain ⟨r, hr⟩ := hxr i hi
    have : i ≠ cc s := by rintro rfl; exact cc_not_mem s hi
    simp [hw i (Mid_subset s hi), this, hr]
  have hxt : tr (Mid s) (p' s) = x := by rw [tr_congr hx1, hF.supp x hxF]
  have hpm (b) (hb : b < s) : tr (Mid s) (p' b) = tr (Mid s) (col p g s b) := tr_congr
    fun i hi ↦ by
      rcases mem_Mid.1 hi with rfl | hi
      · rw [col_cg, (hp' b hb).2.1]
      · rw [col_of_ne _ _ _ _ fun h ↦ cg_not_mem s (h ▸ hi), (hp' b hb).1 i hi]
  have hpl (b) (hb : b < s) {δ : S} (hδ : δ ≤ s) :
      tr (Lam δ) (p' b) = tr (Lam δ) (col p g s b) :=
    tr_eq_of_subset ((Lam_mono hδ).trans (Lam_subset_Mid s)) (hpm b hb)
  have hAg : Agree s T T (col p g s) p' := ⟨fun _ _ ↦ rfl, fun b hb ↦ (hpl b hb le_rfl).symm⟩
  have hp1 : p' s (cc s) = 1 := by
    simp [hw (cc s) (Lam_succ s ▸ mem_insert _ _)]
  have hxl {δ : S} (hδ : δ ≤ s) : tr (Lam δ) (p' s) = tr (Lam δ) x := by
    rw [← hxt, tr_tr ((Lam_mono hδ).trans (Lam_subset_Mid s))]
  refine ⟨hF.congr (fun _ _ ↦ rfl) fun b hb ↦ (hpm b hb).symm, ?_, fun δ n hδ hs hex ↦ ?_,
    hxt ▸ hxF, hp1, fun h1 h2 ↦ ?_, fun δ hδ E hE J j₀ hj a ha hN ↦ ?_⟩
  · refine inv_cohen hF (fun t ht ↦ ⟨(hf t ht.le).perf, (hf t ht.le).supp⟩) (C := C)
      (fun δ hδ A hA n hn ε ↦ ?_) hpm (fun b hb ↦ (hp' b hb).2.2) (hxt ▸ hxF) hp1
    obtain ⟨z, hz, hzε⟩ := hC ⟨A.1, {z | z ∈ A.2 ∧ ∀ j, col p g s (z j) ∈ basL (Mid s) (n j)}⟩
      ⟨mem_iUnion₂.2 ⟨δ, hδ, mem_iUnion₂.2 ⟨A, hA, n, rfl⟩⟩, fun e ↦
        let ⟨z, h1, h2, h3⟩ := hn e; ⟨z, ⟨h1, h2⟩, h3⟩⟩ ε
    exact ⟨z, hz.1, hz.2, hzε⟩
  · obtain ⟨g', F', h1, h2, h3⟩ := hex
    have hδs : δ ≤ s := hs ▸ le_succ_iterate n δ
    have h1' : Ext B.P T (col p g' s) s F' := h1.congr (fun _ _ ↦ rfl) fun b hb ↦
      tr_congr fun i hi ↦ by
        rcases mem_Mid.1 hi with rfl | hi
        · rw [col_cg, col_cg]
        · have : i ≠ cg s := fun h ↦ cg_not_mem s (h ▸ hi)
          rw [col_of_ne _ _ _ _ this, col_of_ne _ _ _ _ this, (hp' b hb).1 i hi]
    have hsat (c : Cond) (hc : ∀ e ∈ c, e.1 < δ) :
        Sat c (fun b ↦ p' b (cg s)) ↔ Sat c (fun b ↦ (g b : EReal)) :=
      forall₂_congr fun e he ↦ by simp only [(hp' _ ((hc e he).trans_le hδs)).2.1]
    obtain ⟨h4, h5, h6, h7⟩ := hgr δ n hδ hs ⟨g', F', h1', h2, h3⟩
    exact ⟨fun c hc hsc ↦ h4 c hc ((hsat c hc).1 hsc), h5, (hsat _ h5).2 h6, h7⟩
  · have := hxq h1 h2
    rw [← hxt] at this
    exact (tr_mem_bas h1).1 (by
      rwa [← tr_mem_bas h1, tr_tr (Lam_subset_Mid s)] at this)
  · rw [← (hAg.mono hδ).fam] at hE
    refine (hxg δ hδ E hE J j₀ hj a ha (hN.congr fun j hj ↦ hpl _ (ha j hj) hδ)).congr
      fun j hj' ↦ ?_
    rcases eq_or_ne j j₀ with rfl | hne
    · rw [update_self, update_self, hxl hδ]
    · rw [update_of_ne hne, update_of_ne hne]
      exact (hpl _ (ha j fun h ↦ hj' (Finset.mem_erase.2 ⟨hne, h⟩)) hδ).symm

end TopologyByExample.OpenProblems.Resolved.CpGrow
