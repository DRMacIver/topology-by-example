/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.Fusion
public import TopologyByExample.Forcing.Proper.CountableWitnesses
public import TopologyByExample.Forcing.Layer026

/-!
# Pure decisions in Mathias forcing

By shrinking only the infinite part of a condition one can choose one of finitely many colours of
a predense antichain, and leave only countably many members of a given antichain compatible with the
condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Mathias

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s t v A B D X Y p q r k m : ZFSet.{u}}

/-! ### Definability -/

omit [TransitiveModel N] in
/-- Substituting a definable value in a definable predicate. -/
theorem definable_subst {Q : (ℕ → ZFSet.{u}) → Prop} {g : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hg : DefinablePred N (fun ρ ↦ ρ 0 = g (fun i ↦ ρ (i + 1))))
    (hm : ∀ ρ, (∀ i, ρ i ∈ N) → g ρ ∈ N) (hQ : DefinablePred N Q) :
    DefinablePred N (fun ρ ↦ Q (envCons (g ρ) ρ)) := by
  refine (DefinablePred.ex (hg.and hQ)).of_iff fun ρ hρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, hm ρ hρ, rfl, h⟩⟩

/-- The function `code` is definable. -/
theorem definable_eq_code (p s A : ℕ) : DefinablePred N (fun ρ ↦ ρ p = code (ρ s) (ρ A)) := by
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  refine ((((PureDelta0.ball (p + 1) ((PureDelta0.mem 0 1).and (PureDelta0.bex (A + 2)
    (PureDelta0.isSnoc (s + 3) 0 1)))).and (PureDelta0.ball 0 ((PureDelta0.bex (A + 2)
      (PureDelta0.isSnoc (s + 3) 0 1)).imp (PureDelta0.mem 0 (p + 2))))).toDefinablePred
        (M := N)).spec hF).of_iff fun ρ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun h ↦ ZFSet.ext fun t ↦ ⟨fun ht ↦ ZFSet.mem_sep.mpr (h.1 t ht), fun ht ↦
    h.2 t (ZFSet.mem_sep.mp ht).1 (ZFSet.mem_sep.mp ht).2⟩, fun h ↦ h ▸
      ⟨fun t ht ↦ ZFSet.mem_sep.mp ht, fun t h1 h2 ↦ ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩⟩

/-- The function `tail` is definable. -/
theorem definable_eq_tail (p s B : ℕ) : DefinablePred N (fun ρ ↦ ρ p = tail (ρ s) (ρ B)) := by
  refine (((PureDelta0.ball p ((PureDelta0.mem 0 (B + 1)).and (delta0_above (s + 1) 0))).and
    (PureDelta0.ball B ((delta0_above (s + 1) 0).imp
      (PureDelta0.mem 0 (p + 1))))).toDefinablePred (M := N)).of_iff fun ρ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun h ↦ ZFSet.ext fun t ↦ ⟨fun ht ↦ mem_tail.mpr (h.1 t ht), fun ht ↦
    h.2 t (mem_tail.mp ht).1 (mem_tail.mp ht).2⟩, fun h ↦ h ▸
      ⟨fun t ht ↦ mem_tail.mp ht, fun t h1 h2 ↦ mem_tail.mpr ⟨h1, h2⟩⟩⟩

/-- One-term extensions belong to the model. -/
theorem snoc_mem' (hs : s ∈ N) (hk : k ∈ N) : snoc s k ∈ N :=
  insert_mem (pair_mem (dom_mem hs) hk) hs

/-- A definable property may be applied to the code of a condition. -/
theorem definable_code {Q : ZFSet.{u} → Prop} (hQ : Definable1 N Q) (s A : ℕ) :
    DefinablePred N (fun ρ ↦ Q (code (ρ s) (ρ A))) :=
  (definable_subst (g := fun ρ ↦ code (ρ s) (ρ A)) (definable_eq_code 0 (s + 1) (A + 1))
    (fun _ h ↦ code_mem (h s) (h A)) (hQ.reindex (fun _ ↦ 0))).of_iff fun _ _ ↦ Iff.rfl

/-- A definable relation may be applied to a tail. -/
theorem definable_tail {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hQ : Definable2 N Q) (t s B : ℕ) :
    DefinablePred N (fun ρ ↦ Q (ρ t) (tail (ρ s) (ρ B))) :=
  (definable_subst (g := fun ρ ↦ tail (ρ s) (ρ B)) (definable_eq_tail 0 (s + 1) (B + 1))
    (fun _ h ↦ tail_mem (h s) (h B)) (hQ.reindex (fun | 0 => t + 1 | _ => 0))).of_iff
      fun _ _ ↦ Iff.rfl

/-- Predensity below a condition is definable. -/
theorem definable_predenseBelow (P : ForcingPoset N) (hD : D ∈ N) :
    Definable1 N (IsPredenseBelow P D) := by
  have hT : IsTransitiveClass N := trans
  refine (DefinablePred.ball_const hT P.P_mem ((P.delta0_le 0 1).toDefinable.imp
    (DefinablePred.bex_const hT hD (P.delta0_compat 1 0).toDefinable))).of_iff fun ρ _ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun h r hr ↦ h r (hr.mem_left) hr, fun h r _ hr ↦ h r hr⟩

/-! ### Conditions below a condition -/

/-- Each extension of a condition has a node as its stem and a smaller infinite set. -/
theorem cond_of_le (h : Cond N s A) (hq : (mathiasPoset N).Le q (code s A)) :
    ∃ t X, Cond N t X ∧ q = code t X ∧ Node s A t ∧ X ⊆ A := (le_code_iff h).mp hq

/-- Shrinking the infinite set gives a stronger condition. -/
theorem Cond.le_shrink (h : Cond N s A) (hB : Cond N s B) (hs : B ⊆ A) :
    (mathiasPoset N).Le (code s B) (code s A) := code_le_code h hB .base hs

omit [TransitiveModel N] in
/-- A condition below `s, A` with stem `t` lies below the part of `A` above `t`. -/
theorem Cond.subset_tail (h : Cond N t X) (hXA : X ⊆ A) : X ⊆ tail t A :=
  fun k hk ↦ mem_tail.mpr ⟨hXA hk, h.above k hk⟩

/-- Predensity below a condition passes to stronger conditions. -/
theorem predense_mono (P : ForcingPoset N) (h : IsPredenseBelow P D p) (hq : P.Le q p) :
    IsPredenseBelow P D q := fun r hr ↦ h r (P.le_trans hr hq)

/-- A set is predense below a condition if it is predense below all one-step extensions. -/
theorem predense_join (h : Cond N s A)
    (hk : ∀ k ∈ A, IsPredenseBelow (mathiasPoset N) D (code (snoc s k) (tail (snoc s k) A))) :
    IsPredenseBelow (mathiasPoset N) D (code s A) := by
  intro r hr
  obtain ⟨t, X, hX, rfl, ht, hXA⟩ := cond_of_le h hr
  have key : ∀ {t X}, Cond N t X → Node s A t → X ⊆ A → t ≠ s →
      ∃ a ∈ D, (mathiasPoset N).Compat (code t X) a := by
    intro t X hX ht hXA hne
    obtain rfl | ⟨k, hkA, hka, ht⟩ := ht.eq_or_first
    · exact (hne rfl).elim
    have hc := h.node (.step .base hkA hka)
    refine hk k hkA _ (code_le_code hc hX ?_ fun l hl ↦
      mem_tail.mpr ⟨hXA hl, ht.above (hX.above l hl)⟩)
    exact ht.of_subset hc.seq h.inf.1 .base (ht.subset)
  by_cases hne : t = s
  · subst hne
    obtain ⟨k, hkX⟩ := nonempty_of_inf hX.inf
    have hn : Node t X (snoc t k) := .step .base hkX (hX.above k hkX)
    have hc := hX.node hn
    obtain ⟨a, ha, r, hr, h1, h2⟩ := key hc (hn.mono hXA)
      (fun _ h ↦ hXA (tail_subset _ _ h)) (snoc_ne t k)
    exact ⟨a, ha, r, hr, (mathiasPoset N).le_trans h1
      (code_le_code hX hc hn (tail_subset _ _)), h2⟩
  · exact key hX ht hXA hne

/-- Being predense is decided by shrinking the infinite part. -/
theorem decide_predense (h : Cond N s A) (hD : D ∈ N) :
    ∃ B, Cond N s B ∧ B ⊆ A ∧ (IsPredenseBelow (mathiasPoset N) D (code s B) ∨
      ∀ q, (mathiasPoset N).Le q (code s B) → ¬ IsPredenseBelow (mathiasPoset N) D q) := by
  obtain ⟨B, hB, hBA, h'⟩ := pure_decision h
    (R := fun t X ↦ IsPredenseBelow (mathiasPoset N) D (code t X))
    (definable_code (definable_predenseBelow _ hD) 0 1)
    (fun t X Y _ hX hY _ hYX h ↦ predense_mono _ h (hX.le_shrink hY hYX))
    (fun t X _ hX _ hk ↦ predense_join hX hk)
  refine ⟨B, hB, hBA, h'.imp_right fun h' q hq ↦ ?_⟩
  obtain ⟨t, X, hX, rfl, ht, hXB⟩ := cond_of_le hB hq
  exact h' t X ht hX hXB

/-- One of finitely many colours of a predense set can be chosen by shrinking the infinite part. -/
theorem exists_colour (h : Cond N s A) {W : ZFSet.{u}}
    (ha : (mathiasPoset N).IsAntichain W) (hd : IsPredenseBelow (mathiasPoset N) W (code s A))
    {ι : Type*} [Finite ι] (E : ι → ZFSet.{u}) (hE : ∀ i, E i ∈ N) (hEW : ∀ i, E i ⊆ W)
    (hcov : ∀ a ∈ W, ∃ i, a ∈ E i) :
    ∃ B, Cond N s B ∧ B ⊆ A ∧ ∃ i, ∀ a ∈ W, (mathiasPoset N).Compat (code s B) a → a ∈ E i := by
  let P := mathiasPoset N
  have key (U : Set ι) (hU : U.Finite) : ∃ B, Cond N s B ∧ B ⊆ A ∧
      ((∃ i, IsPredenseBelow P (E i) (code s B)) ∨
        ∀ i ∈ U, ∀ q, P.Le q (code s B) → ¬ IsPredenseBelow P (E i) q) := by
    induction U, hU using Set.Finite.induction_on with
    | empty => exact ⟨A, h, fun _ h ↦ h, .inr fun _ h ↦ h.elim⟩
    | @insert i U _ _ ih =>
      obtain ⟨B, hB, hBA, h'⟩ := ih
      rcases h' with h' | h'
      · exact ⟨B, hB, hBA, .inl h'⟩
      obtain ⟨C, hC, hCB, h''⟩ := decide_predense hB (hE i)
      refine ⟨C, hC, fun _ h ↦ hBA (hCB h), ?_⟩
      rcases h'' with h'' | h''
      · exact .inl ⟨i, h''⟩
      refine .inr fun j hj q hq ↦ ?_
      rcases hj with rfl | hj
      · exact h'' q hq
      · exact h' j hj q (P.le_trans hq (hB.le_shrink hC hCB))
  obtain ⟨B, hB, hBA, h'⟩ := key Set.univ Set.finite_univ
  rcases h' with ⟨i, hi⟩ | h'
  · refine ⟨B, hB, hBA, i, fun a haW ⟨r, hr, hrB, hra⟩ ↦ ?_⟩
    obtain ⟨b, hb, w, hw, hwr, hwb⟩ := hi r hrB
    by_contra hai
    exact ha.2 a haW b (hEW i hb) (fun he ↦ hai (he ▸ hb)) ⟨w, hw, P.le_trans hwr hra, hwb⟩
  · obtain ⟨a, haW, r, hr, hrB, hra⟩ := hd (code s B) (h.le_shrink hB hBA)
    obtain ⟨i, hi⟩ := hcov a haW
    exact (h' i trivial r hrB fun w hw ↦ ⟨a, hi, w, hw.mem_left, P.le_refl _ (hw.mem_left),
      P.le_trans hw hra⟩).elim

/-- Shrinking the infinite part leaves only countably many members of an antichain compatible with
the condition. -/
theorem exists_countable (h : Cond N s A) {W : ZFSet.{u}} (hW : W ∈ N)
    (ha : (mathiasPoset N).IsAntichain W) :
    ∃ B, Cond N s B ∧ B ⊆ A ∧
      IsCountableIn N (ZFSet.sep (fun a ↦ (mathiasPoset N).Compat (code s B) a) W) := by
  let P := mathiasPoset N
  have hT : IsTransitiveClass N := trans
  have hQ : Definable1 N (fun q ↦ ∃ a ∈ W, P.Le q a) :=
    (DefinablePred.bex_const hT hW (P.delta0_le 1 0).toDefinable).of_iff fun _ _ ↦ Iff.rfl
  have hno : Definable2 N (fun t X ↦ ∀ Y ∈ parts N A, Y ⊆ X → ¬ ∃ a ∈ W, P.Le (code t Y) a) :=
    (DefinablePred.ball_const hT (parts_mem h.mem) ((PureDelta0.subset 0 2).toDefinablePred.imp
      (definable_code hQ 1 0).not)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨B, hB, hBA, h'⟩ := fusion h (R := fun t X ↦ (∃ a ∈ W, P.Le (code t X) a) ∨
      ∀ Y ∈ parts N A, Y ⊆ X → ¬ ∃ a ∈ W, P.Le (code t Y) a)
    (((definable_code hQ 0 1).or hno).of_iff fun _ _ ↦ Iff.rfl)
    (fun t X Y ht hX hY hXA hYX h' ↦ h'.imp
      (fun ⟨a, ha, hl⟩ ↦ ⟨a, ha, P.le_trans (hX.le_shrink hY hYX) hl⟩)
      fun h' Z hZ hZY ↦ h' Z hZ fun _ h ↦ hYX (hZY h)) fun t X ht hX hXA ↦ by
      by_cases he : ∃ Y ∈ parts N A, Y ⊆ X ∧ ∃ a ∈ W, P.Le (code t Y) a
      · obtain ⟨Y, hY, hYX, hYR⟩ := he
        obtain ⟨hYN, -, hYi⟩ := (mem_parts h.mem).mp hY
        exact ⟨Y, hX.shrink hYN hYi hYX, hYX, .inl hYR⟩
      · exact ⟨X, hX, fun _ h ↦ h, .inr fun Y hY hYX hl ↦ he ⟨Y, hY, hYX, hl⟩⟩
  refine ⟨B, hB, hBA, ?_⟩
  let R (t a : ZFSet.{u}) := P.Le (code t (tail t B)) a
  have hR : Definable2 N R := by
    have h1 : DefinablePred N (fun ρ ↦ P.Le (code (ρ 1) (ρ 0)) (ρ 2)) :=
      (definable_subst (g := fun ρ ↦ code (ρ 1) (ρ 0)) (definable_eq_code 0 2 1)
        (fun _ h ↦ code_mem (h 1) (h 0)) (P.delta0_le 0 3).toDefinable).of_iff fun _ _ ↦ Iff.rfl
    refine ((definable_subst (g := fun ρ ↦ tail (ρ 0) (ρ 2)) (definable_eq_tail 0 1 3)
      (fun _ h ↦ tail_mem (h 0) (h 2)) h1).reindex
        (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hB.mem |>.of_iff fun _ _ ↦ Iff.rfl
  let I := ZFSet.sep (fun t ↦ ∃ a ∈ W, R t a) (nodes s B)
  have hI : I ∈ N := sep_mem_of_definable
    ((DefinablePred.bex_const hT hW (hR.reindex (fun | 0 => 1 | _ => 0))).of_iff
      fun _ _ ↦ Iff.rfl) (nodes_mem hB)
  obtain ⟨f, hf, hff, hfR⟩ := Singular.select_rel hI hW hR fun t ht ↦ (ZFSet.mem_sep.mp ht).2
  have hfi := isFunction_of_isFunc hff
  have hIc : IsCountableIn N (dom f) := by
    rw [dom_eq_of_isFunc hff]
    exact isCountableIn_of_subset hI (finSeqs_mem_of_mem omega_mem)
      (fun _ h ↦ ZFSet.sep_subset (ZFSet.sep_subset h)) isCountableIn_finSeqs_omega
  refine isCountableIn_of_subset ?_ (ran_mem hf) (fun a haC ↦ ?_)
    (countable_ran_of_isFunction hf hfi hIc)
  · exact sep_mem_of_definable (((P.delta0_compat 0 1).toDefinable.spec
      (code_mem (trans (finSeqs_mem_of_mem omega_mem) hB.seq) hB.mem)).of_iff
        fun _ _ ↦ by simp only [envCons_zero, envCons_succ]; rfl) hW
  obtain ⟨haW, r, hr, hrB, hra⟩ := ZFSet.mem_sep.mp haC
  obtain ⟨t, X, hX, rfl, ht, hXB⟩ := cond_of_le hB hrB
  have hn := hB.node ht
  obtain ⟨b, hbW, hb⟩ := (h' t ht).resolve_right fun h' ↦ h' X
    ((mem_parts h.mem).mpr ⟨hX.mem, fun _ h ↦ hBA (hXB h), hX.inf⟩) (hX.subset_tail hXB)
      ⟨a, haW, hra⟩
  have htI : t ∈ I := ZFSet.mem_sep.mpr ⟨(mem_nodes hB.seq hB.inf.1).mpr ht, b, hbW, hb⟩
  have hp := pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ htI)
  have hl := hfR _ _ hp
  have hc : apply f t ∈ W := (ZFSet.pair_mem_prod.mp (hff.1 hp)).2
  refine mem_ran.mpr ⟨t, ?_⟩
  by_cases he : a = apply f t
  · exact he ▸ hp
  · exact (ha.2 a haW _ hc he ⟨_, hr, hra,
      P.le_trans (hn.le_shrink hX (hX.subset_tail hXB)) hl⟩).elim

end TopologyByExample.Forcing.Mathias
