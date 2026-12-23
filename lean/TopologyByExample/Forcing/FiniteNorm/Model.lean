/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Dichotomy
public import TopologyByExample.Forcing.FiniteNorm.Fusion
public import TopologyByExample.Forcing.FiniteNorm.Poset
public import TopologyByExample.Forcing.ProperModels.BigFamilyWindows

/-!
# Fusions in a transitive model

The sequences of a fusion can be chosen inside a transitive model, and then the limits belong to the
model. So for each open set of conditions in the model, every condition has an extension with the
same stem which has all its parts above longer nodes in the set, or has no extension in it.
A name with finitely many possible values is decided by an extension with the same stem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel
open FilterMiller hiding Good par par_mem CondOn OrderOn condOn_iff orderOn_iff condOn_pure
  orderOn_pure IsStep stepGraph mem_stepGraph cond_top realP_top le_top definable_order mem_P_iff
  cd_mem_P realP_of_mem exists_cond le_iff env env_mem

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-! ### Definability -/

section Definable

variable {P Q : (ℕ → ZFSet.{u}) → Pre} {f : (ℕ → ZFSet.{u}) → Finset ℕ}
  {F : (ℕ → ZFSet.{u}) → Finset (Finset ℕ)} {m w w' : (ℕ → ZFSet.{u}) → ℕ}

/-- A definable property of pairs can be evaluated at a definable pair. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.DefP.at {E : Pre → Prop} (h : DefP V E)
    (hP : PTerm V P) : DefinablePred V (fun ρ ↦ E (P ρ)) :=
  (h.app (.cd hP)).of_iff fun _ _ ↦ by rw [dp_cd]

/-- Parts below a number are definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.Term.low (hw : Term V w) (hf : Term V f) :
    Term V (fun ρ ↦ low (w ρ) (f ρ)) :=
  .finset (DefinablePred.of_iff (show DefinablePred V (fun ρ ↦ de ℕ (ρ 0) ∈ f (fun n ↦ ρ (n + 1)) ∧
    de ℕ (ρ 0) < w (fun n ↦ ρ (n + 1))) by rdef [hf, hw]) fun _ _ ↦ mem_low.symm)

/-- The parts of a pair are definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.PTerm.part (hf : Term V f) (hw : Term V w)
    (hP : PTerm V P) : PTerm V (fun ρ ↦ part (f ρ) (w ρ) (P ρ)) := by
  unfold FiniteNorm.part
  rdef [hf, hw, hP, Term.low]

/-- Being a step of a fusion is definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.PTerm.step (hm : Term V m) (hP : PTerm V P)
    (hw : Term V w) (hQ : PTerm V Q) (hw' : Term V w') :
    DefinablePred V (fun ρ ↦ Step (m ρ) (P ρ) (w ρ) (Q ρ) (w' ρ)) := by
  have h : DefinablePred V (fun ρ ↦ w ρ < w' ρ ∧ (∀ z ∈ (Q ρ).Z, ∃ y ∈ (P ρ).Z, y ⊆ z) ∧
      (Q ρ).S ⊆ (P ρ).S ∧ (∀ t ∈ (P ρ).S, (∀ a ∈ t, a < w ρ) → t ∈ (Q ρ).S) ∧
      (∃ b F, w ρ ≤ b ∧ Nor (m ρ) b (fam F) ∧ ∀ n ∈ F, (∀ a ∈ fs n, b ≤ a) ∧
        Used (P ρ) (w ρ) (Q ρ) (w' ρ) (fs n)) ∧ Tidy (w' ρ) (Q ρ)) := by
    unfold Used Tidy
    rdef [hm, hP, hw, hQ, hw', Term.nor, Term.low]
  exact h.of_iff fun _ _ ↦ ⟨fun ⟨h1, h2, h3, h4, h5, h6⟩ ↦ ⟨h1, h2, h3, h4, h5, h6⟩,
    fun ⟨h1, h2, h3, h4, h5, h6⟩ ↦ ⟨h1, h2, h3, h4, h5, h6⟩⟩

/-- Settled nodes are definable. -/
theorem def_settled {E : Pre → Prop} (hE : DefP V E) (hP : PTerm V P) {v : ℕ → ℕ}
    (hv : Term V (fun ρ ↦ v (de ℕ (ρ 0)))) (hf : Term V f) (hm : Term V m) :
    DefinablePred V (fun ρ ↦ Settled E (P ρ) v (f ρ) (m ρ)) := by
  have h (g : (ℕ → ZFSet.{u}) → Pre) (hg : PTerm V g) := DefP.at hE hg
  unfold Settled AllIn
  rdef [hP, Term.at hv, hf, hm, h, PTerm.above, PTerm.part]

/-- Being decided is definable. -/
theorem def_decided {E E' : Pre → Prop} (hE : DefP V E) (hE' : DefP V E') (hP : PTerm V P)
    (hf : Term V f) : DefinablePred V (fun ρ ↦ Decided (RealP V) E E' (f ρ) (P ρ)) := by
  have h (g : (ℕ → ZFSet.{u}) → Pre) (hg : PTerm V g) := DefP.at hE hg
  have h' (g : (ℕ → ZFSet.{u}) → Pre) (hg : PTerm V g) := DefP.at hE' hg
  unfold Decided AllIn
  pdef [hP, hf, h, h', PTerm.fcond, PTerm.fle]

end Definable

/-! ### Fusions -/

variable {K : Pre → Prop} {p q : Pre} {o : Finset ℕ}

/-- **Fusions in a transitive model.** If each state in a definable class has a step with a
definable property `G`, then there is a fusion in the model all of whose steps have the property. -/
theorem exists_fusion (hK : DefP V K) (hreal : ∀ p, K p → RealP V p)
    {G : ℕ → Pre → ℕ → Pre → ℕ → Prop} (hG : DefinablePred V (fun ρ ↦
      G (de ℕ (ρ 4)) (dp (ρ 3)) (de ℕ (ρ 1)) (dp (ρ 2)) (de ℕ (ρ 0))))
    (hstep : ∀ i p w, K p → FCond p o → (∀ a ∈ o, a < w) →
      ∃ p' w', K p' ∧ FCond p' o ∧ Step i p w p' w' ∧ G i p w p' w')
    (hp : K p) (hpo : FCond p o) {w₀ : ℕ} (hw : ∀ a ∈ o, a < w₀) :
    ∃ (P : ℕ → Pre) (w : ℕ → ℕ), P 0 = p ∧ w 0 = w₀ ∧ IsFusion o P w ∧ (∀ i, K (P i)) ∧
      (∀ i, G i (P i) (w i) (P (i + 1)) (w (i + 1))) ∧ PTerm V (fun ρ ↦ P (de ℕ (ρ 0))) ∧
        Term V (fun ρ ↦ w (de ℕ (ρ 0))) := by
  have hK1 : DefinablePred V (fun ρ ↦ K (dp (ρ 1))) := hK.at (.dp (.var 1))
  obtain ⟨P, w, h0, h1, hX, hR, hP, hwt⟩ := exists_seq_nat (V := V)
    (X := fun p w ↦ K p ∧ FCond p o ∧ ∀ a ∈ o, a < w)
    (R := fun i p w p' w' ↦ Step i p w p' w' ∧ G i p w p' w') (by pdef [hK1, PTerm.fcond])
    (.and (by pdef [PTerm.step]) hG) (hreal p hp) ⟨hp, hpo, hw⟩ fun i p w _ ⟨h1, h2, h3⟩ ↦ by
      obtain ⟨p', w', h1', h2', hs, hg⟩ := hstep i p w h1 h2 h3
      exact ⟨p', w', hreal _ h1', ⟨h1', h2', fun a ha ↦ (h3 a ha).trans hs.lt⟩, hs, hg⟩
  exact ⟨P, w, h0, h1, ⟨fun i ↦ (hX i).2.1, (hX 0).2.2, fun i ↦ (hR i).1⟩, fun i ↦ (hX i).1,
    fun i ↦ (hR i).2, hP, hwt⟩

/-- The limits of fusions in the model belong to the model. -/
theorem realP_limit {P : ℕ → Pre} {w : ℕ → ℕ} (hP : PTerm V (fun ρ ↦ P (de ℕ (ρ 0))))
    (hw : Term V (fun ρ ↦ w (de ℕ (ρ 0)))) {I : Set ℕ} (hI : Real V I) :
    RealP V (limit P w o I) := by
  refine PTerm.real (P := fun _ ↦ limit P w o I) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
  unfold limit Used
  rdef [PTerm.at hP, Term.at hw]

/-- Pairs in the model are closed under the operations. -/
theorem opClosed_realP : OpClosed (RealP V) where
  part p t w hp := (PTerm.part (.const t) (.const w) (.const hp)).real (ρ := fun _ ↦ ∅)
    fun _ ↦ empty_mem _
  glue p t w C hp hC := by
    have := PTerm.const hp
    have := PTerm.const hC
    refine PTerm.real (P := fun _ ↦ glue t w p C) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
    unfold glue
    rdef [PTerm.const hp, PTerm.const hC, Term.low]
  restrict p T w hp := by
    obtain ⟨F, rfl⟩ := exists_fam T
    refine PTerm.real (P := fun _ ↦ restrict (fam F) w p) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
    unfold restrict
    simp only [mem_fam]
    rdef [PTerm.const hp, Term.low]
  trim p b hp := by
    refine PTerm.real (P := fun _ ↦ trim b p) (ρ := fun _ ↦ ∅) ?_ fun _ ↦ empty_mem _
    unfold trim
    rdef [PTerm.const hp]

/-- Belonging to the model is definable. -/
theorem def_realP : DefP V (RealP V) := by
  have h : DefinablePred V (fun ρ ↦ ∃ p, RealP V p ∧ p = dp (ρ 0)) := by pdef
  exact h.of_iff fun ρ _ ↦ ⟨fun ⟨p, hp, h⟩ ↦ h ▸ hp, fun h ↦ ⟨_, h, rfl⟩⟩

/-- A set of pairs is open if it contains the conditions in the model below its members. -/
def IsOpenIn (V : Set ZFSet.{u}) (E : Pre → Prop) : Prop :=
  ∀ C C' u, E C → RealP V C' → FCond C' u → FLe C' C → E C'

variable {E E' : Pre → Prop}

/-- Extensions with the same stem inherit the property of having all parts in an open set. -/
theorem AllIn.mono (hE : IsOpenIn V E) {C C' : Pre} {t : Finset ℕ} (h : AllIn E C t)
    (hC' : RealP V C') (hc : FCond C' t) (hle : FLe C' C) : AllIn E C' t := fun u hu hut ↦
  hE _ _ u (h u (hle.sub hu) hut) (hC'.above u) (hc.above hu) (hle.above u)

/-- Extensions with the same stem inherit the property of being decided. -/
theorem Decided.mono (hE : IsOpenIn V E) {C C' : Pre} {t : Finset ℕ}
    (h : Decided (RealP V) E E' t C) (hC' : RealP V C') (hc : FCond C' t) (hle : FLe C' C) :
    Decided (RealP V) E E' t C' :=
  h.imp (·.mono hE hC' hc hle) fun h D hD hDt hDC ↦ h D hD hDt (hDC.trans hle)

/-- **One step decides, relative to a class.** Let `E ⊆ E'` be definable open sets. Suppose that in
some class each condition has a decided extension with the same stem. Then every condition in
the class has an extension with the same stem which has all parts above longer nodes in `E`, or
which has no extension in `E'`. -/
theorem exists_oneStep_of (hK : DefP V K) (hreal : ∀ p, K p → RealP V p) (hcl : OpClosed K)
    (hE : DefP V E) (hE' : DefP V E') (hEo : IsOpenIn V E) (hEo' : IsOpenIn V E')
    (hsub : ∀ C, E C → E' C) (hdense : ∀ t C, K C → FCond C t →
      ∃ C', K C' ∧ FCond C' t ∧ FLe C' C ∧ Decided (RealP V) E E' t C')
    (hp : K p) (hpo : FCond p o) : ∃ q, RealP V q ∧ FCond q o ∧ FLe q p ∧
      (AllIn E q o ∨ ∀ r t, RealP V r → FCond r t → FLe r q → ¬ E' r) := by
  obtain ⟨w₀, hw₀⟩ := exists_bound o
  obtain ⟨P, w, h0, -, hf, hKP, hG, hP, hw⟩ := exists_fusion hK hreal
    (G := fun _ _ _ p' w' ↦ ∀ t ∈ p'.S, (∀ a ∈ t, a < w') → Decided (RealP V) E E' t (part t w' p'))
    (by pdef [def_decided hE hE', PTerm.part]) (fun i p w hp hpo ho ↦ by
      obtain ⟨p', w', h1, h2, h3, -, h4⟩ := exists_step (D := fun _ ↦ Decided (RealP V) E E') hcl
        (fun _ t C C' _ hC' _ hc' hle h ↦ h.mono hEo (hreal _ hC') hc' hle) (fun _ ↦ hdense) hp hpo
        ho i i (fun _ _ ↦ True) fun _ _ _ N _ _ _ _ _ hn _ _ _ _ _ ↦
          ⟨N, subset_rfl, hn, fun _ _ _ _ ↦ trivial⟩
      exact ⟨p', w', h1, h2, h3, h4⟩) hp hpo hw₀
  let q := limit P w o Set.univ
  have hq : RealP V q := realP_limit hP hw (STerm.real (.setOf (P := fun _ _ ↦ True) (.prop' _)))
  have hqo : FCond q o := hf.limit_cond fun n ↦ ⟨n, trivial, le_rfl⟩
  have hv : Term V (fun ρ ↦ w (de ℕ (ρ 0) + 1)) := hw.at (.succ (.ofDef (.var 0)))
  have hv' (f : (ℕ → ZFSet.{u}) → ℕ) (hf : Term V f) : Term V (fun ρ ↦ w (f ρ + 1)) :=
    hw.at (.succ hf)
  have hs : Setting (RealP V) E E' q o (fun i ↦ w (i + 1)) := by
    refine ⟨hqo, fun i j hij ↦ hf.strictMono (Nat.succ_lt_succ hij), hsub, hEo, hEo',
      fun _ u h ↦ h.above u, opClosed_realP.part, hq, fun t i ↦ ?_, ?_, fun i t ht htw ↦ ?_⟩
    · refine PTerm.real (P := fun _ ↦ merged E q (fun i ↦ w (i + 1)) t i) (ρ := fun _ ↦ ∅) ?_
        fun _ ↦ empty_mem _
      unfold merged steps
      rdef [PTerm.const hq, def_settled hE (PTerm.const hq) hv, hv', Term.low]
    · refine PTerm.real (P := fun _ ↦ pruned E q fun i ↦ w (i + 1)) (ρ := fun _ ↦ ∅) ?_
        fun _ ↦ empty_mem _
      unfold pruned pseudo Wide avoid unsettled
      rdef [PTerm.const hq, def_settled hE (PTerm.const hq) hv, hv', Term.nor]
    · have hle := hf.limit_le Set.univ (i + 1)
      exact (hG i t (hle.sub ht) htw).mono hEo (opClosed_realP.part _ _ _ hq) (hqo.part ht htw)
        (hle.part _ _)
  obtain ⟨C, h1, h2, h3, h4⟩ := hs.dichotomy
  exact ⟨C, h1, h2, h3.trans (h0 ▸ hf.limit_le Set.univ 0), h4⟩

/-- **One step decides.** For each definable open set `E`, every condition has an extension with the
same stem which has all parts above longer nodes in `E`, or which has no extension in `E`. -/
theorem exists_oneStep (hE : DefP V E) (hEo : IsOpenIn V E) (hp : RealP V p) (hpo : FCond p o) :
    ∃ q, RealP V q ∧ FCond q o ∧ FLe q p ∧
      (AllIn E q o ∨ ∀ r t, RealP V r → FCond r t → FLe r q → ¬ E r) := by
  refine exists_oneStep_of (K := RealP V) ?_ (fun _ h ↦ h) opClosed_realP hE hE hEo hEo
    (fun _ h ↦ h) (fun t C hC hCt ↦ ?_) hp hpo
  · exact def_realP
  · by_cases h : ∃ C', RealP V C' ∧ FCond C' t ∧ FLe C' C ∧ AllIn E C' t
    · obtain ⟨C', h1, h2, h3, h4⟩ := h
      exact ⟨C', h1, h2, h3, .inl h4⟩
    · exact ⟨C, hC, hCt, .refl C, .inr fun C' h1 h2 h3 ↦ ⟨fun h4 ↦ h ⟨C', h1, h2, h3, h4⟩,
        fun h4 ↦ h ⟨C', h1, h2, h3, fun u hu _ ↦
          hEo _ _ u h4 (h1.above u) (h2.above hu) (above_fle _ _)⟩⟩⟩

/-- If all parts above longer nodes are in an open set, then the set is dense below the
condition. -/
theorem AllIn.meets (hE : IsOpenIn V E) (h : AllIn E q o) {r : Pre} {t : Finset ℕ}
    (hr : RealP V r) (hrt : FCond r t) (hle : FLe r q) :
    ∃ u ∈ r.S, E (above u r) := by
  obtain ⟨w, hw⟩ := exists_bound o
  obtain ⟨u, hu, -, a, ha, hwa⟩ := hrt.exists_longer hrt.stem w
  refine ⟨u, hu, hE _ _ u (h u (hle.sub hu) ?_) (hr.above u) (hrt.above hu) (hle.above u)⟩
  rintro rfl
  exact absurd (hw a ha) (not_lt.mpr hwa)

/-- For a dense open set, every condition has an extension with the same stem which has all parts
above longer nodes in the set. -/
theorem exists_allIn (hE : DefP V E) (hEo : IsOpenIn V E)
    (hdense : ∀ r t, RealP V r → FCond r t → ∃ r' t', RealP V r' ∧ FCond r' t' ∧ FLe r' r ∧ E r')
    (hp : RealP V p) (hpo : FCond p o) :
    ∃ q, RealP V q ∧ FCond q o ∧ FLe q p ∧ AllIn E q o := by
  obtain ⟨q, h1, h2, h3, h4⟩ := exists_oneStep hE hEo hp hpo
  refine ⟨q, h1, h2, h3, h4.resolve_right fun h ↦ ?_⟩
  obtain ⟨r, t, hr, hrt, hle, hEr⟩ := hdense q o h1 h2
  exact h r t hr hrt hle hEr

/-- **Pure decision.** If finitely many definable open sets have a dense union, then every condition
has an extension with the same stem which has all parts above longer nodes in one of the sets. -/
theorem exists_pure_decision {E : ℕ → Pre → Prop} (hE : ∀ v, DefP V (E v))
    (hEo : ∀ v, IsOpenIn V (E v)) {k : ℕ} (hdense : ∀ r t, RealP V r → FCond r t → FLe r p →
      ∃ r' t', RealP V r' ∧ FCond r' t' ∧ FLe r' r ∧ ∃ v < k, E v r')
    (hp : RealP V p) (hpo : FCond p o) :
    ∃ q, RealP V q ∧ FCond q o ∧ FLe q p ∧ ∃ v < k, AllIn (E v) q o := by
  by_contra! hn
  have key (j : ℕ) (hj : j ≤ k) : ∃ q, RealP V q ∧ FCond q o ∧ FLe q p ∧
      ∀ v < j, ∀ r t, RealP V r → FCond r t → FLe r q → ¬ E v r := by
    induction j with
    | zero => exact ⟨p, hp, hpo, .refl p, by simp⟩
    | succ j ih =>
      obtain ⟨q, h1, h2, h3, h4⟩ := ih (by omega)
      obtain ⟨q', h1', h2', h3', h4'⟩ := exists_oneStep (hE j) (hEo j) h1 h2
      refine ⟨q', h1', h2', h3'.trans h3, fun v hv r t hr hrt hle ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hv with hv | rfl
      · exact h4 v hv r t hr hrt (hle.trans h3')
      · exact h4'.resolve_left (hn q' h1' h2' (h3'.trans h3) v (by omega)) r t hr hrt hle
  obtain ⟨q, h1, h2, h3, h4⟩ := key k le_rfl
  obtain ⟨r, t, hr, hrt, hle, v, hv, h⟩ := hdense q o h1 h2 h3
  exact h4 v hv r t hr hrt hle h

/-- **Pure decision for local properties.** Suppose that `F C v` is inherited by stronger
conditions, and holds if it holds densely below `C`. If densely below `p` it holds for some `v < n`,
then it holds with some `v < n` for an extension of `p` with the same stem. -/
theorem exists_decision {F : Pre → ℕ → Prop} (hF : ∀ v, DefP V (fun C ↦ F C v))
    (hmono : ∀ v, IsOpenIn V (fun C ↦ F C v))
    (hlocal : ∀ v C t, RealP V C → FCond C t → (∀ r u, RealP V r → FCond r u → FLe r C →
      ∃ s u', RealP V s ∧ FCond s u' ∧ FLe s r ∧ F s v) → F C v)
    {n : ℕ} (hdense : ∀ C t, RealP V C → FCond C t → FLe C p →
      ∃ C' t', RealP V C' ∧ FCond C' t' ∧ FLe C' C ∧ ∃ v < n, F C' v)
    (hp : RealP V p) (hpo : FCond p o) :
    ∃ q, RealP V q ∧ FCond q o ∧ FLe q p ∧ ∃ v < n, F q v := by
  obtain ⟨q, h1, h2, h3, v, hv, h4⟩ := exists_pure_decision (E := fun v C ↦ F C v) hF hmono hdense
    hp hpo
  refine ⟨q, h1, h2, h3, v, hv, hlocal v q o h1 h2 fun r u hr hru hle ↦ ?_⟩
  obtain ⟨u', hu', h⟩ := h4.meets (hmono v) hr hru hle
  exact ⟨_, u', hr.above u', hru.above hu', above_fle _ _, h⟩

end TopologyByExample.Forcing.FiniteNorm
