/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.Real
public import TopologyByExample.Forcing.Laver.AgreementThin
public import TopologyByExample.Forcing.Laver.AgreementSlalomFinite
public import TopologyByExample.Forcing.Laver.AgreementSlalomRequirement
public import TopologyByExample.Forcing.TreeIteration.SouslinPreserve
import TopologyByExample.Forcing.Examples.HigherSouslinGCH

/-!
# Avoidance of slaloms after one Mathias step

Consider a slalom bounded by the Mathias real and of ground-model width, and a family of bounded
functions with separated coordinate classes. After reindexing by the Mathias real, the slalom is
eventually avoided by all members of the family outside a countable set of the ground model.

First the entry of the slalom at each coordinate is decided by the stem up to this coordinate.
Then the infinite part of the condition is thinned so that at each stem only countably many members
of the family meet the lists for infinitely many successors. For each other member a last fusion
removes the remaining successors.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Mathias

open TransitiveModel

section Decide

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s t A B X n k a b p q τ w : ZFSet.{u}}

/-- One of finitely many alternatives, each determined by a dense set of extensions, holds after
shrinking the infinite part. -/
theorem pure_alternative (h : Cond N s A) {ι : Type*} [Finite ι] (Q : ι → ZFSet.{u} → Prop)
    (hQ : ∀ i, Definable1 N (Q i))
    (hm : ∀ i p q, (mathiasPoset N).Le q p → Q i p → Q i q)
    (hc : ∀ i, ∀ p ∈ (mathiasPoset N).P, (∀ q, (mathiasPoset N).Le q p →
      ∃ r, (mathiasPoset N).Le r q ∧ Q i r) → Q i p)
    (hd : ∀ q, (mathiasPoset N).Le q (code s A) → ∃ r, (mathiasPoset N).Le r q ∧ ∃ i, Q i r) :
    ∃ B, Cond N s B ∧ B ⊆ A ∧ ∃ i, Q i (code s B) := by
  let P := mathiasPoset N
  let D (i : ι) := ZFSet.sep (Q i) P.P
  have hD (i) : D i ∈ N := sep_mem_of_definable (hQ i) P.P_mem
  have hpr (i) {p} (hp : p ∈ P.P) (h : IsPredenseBelow P (D i) p) : Q i p :=
    hc i p hp fun q hq ↦ by
      obtain ⟨d, hd, r, -, hrq, hrd⟩ := h q hq
      exact ⟨r, hrq, hm i _ _ hrd (ZFSet.mem_sep.mp hd).2⟩
  have key (U : Set ι) (hU : U.Finite) : ∃ B, Cond N s B ∧ B ⊆ A ∧
      ((∃ i, Q i (code s B)) ∨ ∀ i ∈ U, ∀ q, P.Le q (code s B) → ¬ Q i q) := by
    induction U, hU using Set.Finite.induction_on with
    | empty => exact ⟨A, h, fun _ h ↦ h, .inr fun _ h ↦ h.elim⟩
    | @insert i U _ _ ih =>
      obtain ⟨B, hB, hBA, h'⟩ := ih
      rcases h' with h' | h'
      · exact ⟨B, hB, hBA, .inl h'⟩
      obtain ⟨C, hC, hCB, h''⟩ := decide_predense hB (hD i)
      refine ⟨C, hC, fun _ h ↦ hBA (hCB h), ?_⟩
      rcases h'' with h'' | h''
      · exact .inl ⟨i, hpr i (code_mem_P hC) h''⟩
      refine .inr fun j hj q hq ↦ ?_
      rcases hj with rfl | hj
      · intro hqQ
        exact h'' q hq fun r hr ↦ ⟨r, ZFSet.mem_sep.mpr ⟨hr.mem_left, hm _ _ _ hr hqQ⟩, r,
          hr.mem_left, .refl hr.mem_left, .refl hr.mem_left⟩
      · exact h' j hj q (hq.trans (hB.le_shrink hC hCB))
  obtain ⟨B, hB, hBA, h'⟩ := key Set.univ Set.finite_univ
  rcases h' with h' | h'
  · exact ⟨B, hB, hBA, h'⟩
  obtain ⟨r, hr, i, hi⟩ := hd _ (h.le_shrink hB hBA)
  exact (h' i trivial r hr hi).elim

/-- The condition `V` forces the pair of `n` and `a` into the name `τ`. -/
def Entry (N : Set ZFSet.{u}) [TransitiveModel N] (τ n a V : ZFSet.{u}) : Prop :=
  ForcesMem (mathiasPoset N) V (check (mathiasPoset N).one (ZFSet.pair n a)) τ

/-- The relation `Entry` is definable, also in the coordinate and the condition. -/
theorem definable_entry (hτ : τ ∈ N) (n a V : ℕ) :
    DefinablePred N fun ρ ↦ Entry N τ (ρ n) (ρ a) (ρ V) := by
  let P := mathiasPoset N
  have hd : DefinablePred N (fun ρ ↦ ∃ p ∈ N, p = ZFSet.pair (ρ n) (ρ a) ∧
      ∃ σ ∈ N, σ = check P.one p ∧ ForcesMem P (ρ V) σ τ) :=
    DefinablePred.ex ((Delta0Pred.isPair trans nonempty (n + 1) (a + 1) 0).toDefinable.and
      (DefinablePred.ex (((definable2_check P.one_mem).reindex (fun | 0 => 1 | _ => 0)).and
        (((definable3_forcesMem P).reindex (fun | 0 => V + 3 | 1 => 1 | _ => 0)).spec hτ))))
  refine hd.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨_, _, rfl, _, _, rfl, h⟩
    exact h
  have hp := pair_mem (hρ n) (hρ a)
  exact ⟨_, hp, rfl, _, check_mem P.one_mem hp, rfl, h⟩

/-- A pair belongs to the value of a name exactly when a condition of the filter forces it to. -/
theorem entry_iff {G : Set ZFSet.{u}} (hG : IsGeneric (mathiasPoset N) G)
    (hτ : τ ∈ N) (hname : IsName (mathiasPoset N).P τ) (hn : n ∈ N) (ha : a ∈ N) :
    ZFSet.pair n a ∈ val G τ ↔ ∃ V ∈ G, Entry N τ n a V := by
  have h := truth_mem hG (check_mem (mathiasPoset N).one_mem (pair_mem hn ha)) hτ
    (isName_check (mathiasPoset N).one_mem_P (ZFSet.pair n a)) hname
  rw [val_check hG.one_mem] at h
  exact h

/-- The entry at the successor `k` of `t` is decided as `a` by the part of `B` above it. -/
def Decided (N : Set ZFSet.{u}) [TransitiveModel N] (τ B t k a : ZFSet.{u}) : Prop :=
  Entry N τ (dom t) a (code (snoc t k) (tail (snoc t k) B))

/-- The relation `Decided` is definable. -/
theorem definable_decided (hτ : τ ∈ N) (hB : B ∈ N) (t k a : ℕ) :
    DefinablePred N fun ρ ↦ Decided N τ B (ρ t) (ρ k) (ρ a) := by
  have h4 : DefinablePred N (fun ρ ↦ Entry N τ (dom (ρ (t + 3))) (ρ (a + 3)) (ρ 0)) :=
    (definable_subst (g := fun ρ ↦ dom (ρ (t + 3)))
      ((pureDelta0_dom_eq (t + 4) 0).toDefinablePred.of_iff fun _ _ ↦ eq_comm)
      (fun _ h ↦ dom_mem (h _)) (definable_entry hτ 0 (a + 4) 1)).of_iff fun _ _ ↦ Iff.rfl
  have h3 : DefinablePred N (fun ρ ↦ Entry N τ (dom (ρ (t + 2))) (ρ (a + 2))
      (code (ρ 1) (ρ 0))) :=
    (definable_subst (g := fun ρ ↦ code (ρ 1) (ρ 0)) (definable_eq_code 0 2 1)
      (fun _ h ↦ code_mem (h 1) (h 0)) h4).of_iff fun _ _ ↦ Iff.rfl
  have h2 : DefinablePred N (fun ρ ↦ Entry N τ (dom (ρ (t + 1))) (ρ (a + 1))
      (code (ρ 0) (tail (ρ 0) B))) :=
    (definable_subst (g := fun ρ ↦ tail (ρ 0) B)
      (((definable_eq_tail 1 2 0).spec hB).of_iff fun _ _ ↦ Iff.rfl)
      (fun _ h ↦ tail_mem (h 0) hB) h3).of_iff fun _ _ ↦ Iff.rfl
  exact (definable_subst (g := fun ρ ↦ snoc (ρ t) (ρ k))
    (PureDelta0.isSnoc (t + 1) (k + 1) 0).toDefinablePred
    (fun _ h ↦ extBin_mem (h t) (h k)) h2).of_iff fun _ _ ↦ Iff.rfl

/-- All coordinates in the stem have bounded lists which can be decided by refinement. -/
def Refinable (N : Set ZFSet.{u}) [TransitiveModel N] (τ w U : ZFSet.{u}) : Prop :=
  ∀ s ∈ finSeqs ZFSet.omega, CodeOn U s ZFSet.omega → ∀ n ∈ ZFSet.omega, ∀ b ∈ ZFSet.omega,
    ZFSet.pair n b ∈ w → ∀ k ∈ ZFSet.omega, ZFSet.pair n k ∈ s →
      ∃ V ∈ (mathiasPoset N).P, (mathiasPoset N).Le V U ∧
        ∃ a ∈ powersetIn N ZFSet.omega, a ⊆ insert k k ∧ HasInjectionIn N a b ∧ Entry N τ n a V

/-- Being a subset of the successor of `k` is a bounded formula. -/
theorem delta0_subset_succ (a k : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ a ⊆ insert (ρ k) (ρ k) :=
  (PureDelta0.ball a ((PureDelta0.eq 0 (k + 1)).or (PureDelta0.mem 0 (k + 1)))).of_iff
    fun _ ↦ ⟨fun h _ hi ↦ ZFSet.mem_insert_iff.mpr (h _ hi),
      fun h _ hi ↦ ZFSet.mem_insert_iff.mp (h hi)⟩

/-- The existence of an injection in the model is definable. -/
theorem definable_injection (a b : ℕ) :
    DefinablePred N fun ρ ↦ HasInjectionIn N (ρ a) (ρ b) :=
  DefinablePred.ex (Delta0Pred.isInjection trans nonempty (a + 1) (b + 1) 0).toDefinable

/-- The property `Refinable` is definable. -/
theorem definable_refinable (hτ : τ ∈ N) (hw : w ∈ N) : Definable1 N (Refinable N τ w) := by
  have hT : IsTransitiveClass N := trans
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hc : DefinablePred N (fun ρ ↦ CodeOn (ρ 1) (ρ 0) ZFSet.omega) :=
    ((delta0_codeOn 2 1 0).toDefinablePred.spec omega_mem).of_iff
      fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
  -- The variables are `a, V, k, b, n, s, U`.
  have h1 := (delta0_subset_succ 0 2).toDefinablePred.and
    ((definable_injection (N := N) 0 3).and (definable_entry hτ 4 0 1))
  have h2 := DefinablePred.bex_const hT (mathiasPoset N).P_mem
    (((mathiasPoset N).delta0_le 0 5).toDefinable.and
      (DefinablePred.bex_const hT (powersetIn_mem hω) h1))
  exact (DefinablePred.ball_const hT (finSeqs_mem_of_mem omega_mem) (hc.imp
    (DefinablePred.ball_const hT hω (DefinablePred.ball_const hT hω
      ((Delta0Pred.pair_mem_const hT nonempty hw 1 0).toDefinable.imp
        (DefinablePred.ball_const hT hω ((PureDelta0.pair_mem 2 0 3).toDefinablePred.imp
          h2))))))).of_iff fun _ _ ↦ Iff.rfl

end Decide

/-! ### The slalom at the generic real -/

section Generic

variable (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (mathiasPoset M.carrier) G)
  {τ S w p 𝒳 s t B X C x n : ZFSet.{u}}

include hG in
/-- All conditions of the filter are refinable for a name of a slalom of small width. -/
theorem refinable_of_mem (hτ : τ ∈ M.carrier) (hname : IsName (mathiasPoset M.carrier).P τ)
    (hval : val G τ = S) (ha : IsFunction S) (hdom : dom S = ZFSet.omega)
    (hw : w ∈ omegaFunsIn M.carrier)
    (hsl : ∀ n ∈ ZFSet.omega, apply S n ⊆ insert (apply (real M.carrier G) n)
        (apply (real M.carrier G) n) ∧
      HasInjectionIn (M.extend _ hG).carrier (apply S n) (apply w n)) :
    ∀ U ∈ G, Refinable M.carrier τ w U := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  intro U hU s hs hc n hn b hb hnb k hk hnk
  obtain ⟨A, h, rfl⟩ := (codeOn_iff
    (trans (mathiasPoset M.carrier).P_mem (hG.subset hU)) hs).mp hc
  have hfval : apply (real M.carrier G) n = k :=
    apply_eq_of_mem (isFunction_of_isFunc (isFunc_real hG)) (mem_real.mpr ⟨s, A, h, hU, hnk⟩)
  have hwval := apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp hw).2) hnb
  obtain ⟨hsub, hwidth⟩ := hsl n hn
  rw [hfval] at hsub
  rw [hwval] at hwidth
  have hlist : apply S n ∈ AgreementSlalom.lists M.carrier k b :=
    AgreementSlalom.mem_lists hk hb hsub hwidth
  have hm := trans (powersetIn_mem hω) hlist.1
  have hp : ZFSet.pair n (apply S n) ∈ val G τ := by
    rw [hval]
    exact pair_apply_mem ha (hdom.symm ▸ hn)
  obtain ⟨W, hW, hw⟩ := (entry_iff hG hτ hname (trans hω hn) hm).mp hp
  obtain ⟨V, hV, hvu, hvw⟩ := hG.directed hU hW
  exact ⟨V, hG.subset hV, hvu, _, hlist.1, hlist.2.1, hlist.2.2, ForcesMem.mono hw hvw⟩

include hG in
/-- Below some condition of the filter, all entries are decided by the stems. -/
theorem exists_decided (hτ : τ ∈ M.carrier) (hw : w ∈ omegaFunsIn M.carrier) (hp : p ∈ G)
    (hr : ∀ U, (mathiasPoset M.carrier).Le U p → Refinable M.carrier τ w U) :
    ∃ s B, Cond M.carrier s B ∧ code s B ∈ G ∧ ∀ t k, Node s B t → k ∈ B → Above t k →
      ∃ a ∈ powersetIn M.carrier ZFSet.omega, HasInjectionIn M.carrier a (apply w (dom t)) ∧
        Decided M.carrier τ B t k a := by
  have hT : IsTransitiveClass M.carrier := trans
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hF : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  obtain ⟨hwM, hwf⟩ := mem_omegaFunsIn.mp hw
  let R (u X : ZFSet.{u}) := ∀ t ∈ finSeqs ZFSet.omega, ∀ k ∈ ZFSet.omega, u = snoc t k →
    ∃ a ∈ powersetIn M.carrier ZFSet.omega, ∃ b ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      dom t = n ∧ ZFSet.pair n b ∈ w ∧ HasInjectionIn M.carrier a b ∧
        Entry M.carrier τ n a (code u X)
  have hR : Definable2 M.carrier R := by
    -- The variables are `n, b, a, k, t, u, X`.
    have h1 : DefinablePred M.carrier
        (fun ρ ↦ Entry M.carrier τ (ρ 0) (ρ 2) (code (ρ 5) (ρ 6))) :=
      (definable_subst (g := fun ρ ↦ code (ρ 5) (ρ 6)) (definable_eq_code 0 6 7)
        (fun _ h ↦ code_mem (h 5) (h 6)) (definable_entry hτ 1 3 0)).of_iff fun _ _ ↦ Iff.rfl
    exact (DefinablePred.ball_const hT hF (DefinablePred.ball_const hT hω
      ((PureDelta0.isSnoc 1 0 2).toDefinablePred.imp (DefinablePred.bex_const hT
        (powersetIn_mem hω) (DefinablePred.bex_const hT hω (DefinablePred.bex_const hT hω
          ((pureDelta0_dom_eq 4 0).toDefinablePred.and
            ((Delta0Pred.pair_mem_const hT nonempty hwM 0 1).toDefinable.and
              ((definable_injection 2 1).and h1))))))))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨s, B, h, hs, -, hall⟩ := generic_fusion hG hp hR
    (fun u X Y hX hY hYX _ hu t ht k hk he ↦ by
      obtain ⟨a, ha, b, hb, n, hn, h1, h2, h3, h4⟩ := hu t ht k hk he
      exact ⟨a, ha, b, hb, n, hn, h1, h2, h3, ForcesMem.mono h4 (hX.le_shrink hY hYX)⟩)
    fun u X hX hXp ↦ by
      by_cases he : ∃ t ∈ finSeqs ZFSet.omega, ∃ k ∈ ZFSet.omega, u = snoc t k
      swap
      · exact ⟨X, hX, fun _ h ↦ h, fun t ht k hk h ↦ (he ⟨t, ht, k, hk, h⟩).elim⟩
      obtain ⟨t, ht, k, hk, rfl⟩ := he
      have hn := finSeqs_dom_mem_omega ht
      let b := apply w (dom t)
      have hwb : ZFSet.pair (dom t) b ∈ w :=
        pair_apply_mem (isFunction_of_isFunc hwf) ((dom_eq_of_isFunc hwf).symm ▸ hn)
      have hb : b ∈ ZFSet.omega := apply_mem_codomain hwf hn
      let I := ↥(AgreementSlalom.lists M.carrier k b)
      have : Finite I :=
        (AgreementSlalom.finite_lists (M := M.carrier) (b := b) hk).to_subtype
      obtain ⟨Y, hY, hYX, a, haY⟩ := pure_alternative hX
        (fun a : I ↦ Entry M.carrier τ (dom t) a.val)
        (fun a ↦ (((definable_entry hτ 0 1 2).spec (trans hω hn)).spec
          (trans (powersetIn_mem hω) a.property.1)).of_iff fun _ _ ↦ Iff.rfl)
        (fun _ _ _ hqp hf ↦ ForcesMem.mono hf hqp)
        (fun _ _ hp h' ↦ ForcesMem.of_dense hp fun q _ hq ↦ by
          obtain ⟨r, hr, hf⟩ := h' q hq
          exact ⟨r, hr.mem_left, hr, hf⟩) fun q hq ↦ by
          obtain ⟨v, Y, hY, rfl, hv, -⟩ := cond_of_le hX hq
          have hm : ZFSet.pair (dom t) k ∈ v := hv.subset (mem_snoc.mpr (.inl rfl))
          obtain ⟨V, -, hV, a, ha, hak, haw, hf⟩ := hr _ (hq.trans hXp) v hY.seq
            ((codeOn_iff (trans (mathiasPoset M.carrier).P_mem hq.mem_left) hY.seq).mpr
              ⟨Y, hY, rfl⟩) _ hn b hb hwb k hk hm
          exact ⟨V, hV, ⟨a, ha, hak, haw⟩, hf⟩
      refine ⟨Y, hY, hYX, fun t' ht' k' hk' he ↦ ?_⟩
      obtain rfl := snoc_stem_inj ht ht' hk hk' he
      exact ⟨a.val, a.property.1, b, hb, _, hn, rfl, hwb, a.property.2.2, haY⟩
  refine ⟨s, B, h, hs, fun t k ht hk hak ↦ ?_⟩
  obtain ⟨a, ha, b, hb, n, hn, rfl, h2, h3, h4⟩ := hall _ (.step ht hk hak) t
    (ht.seq h.seq h.inf.1) k (h.inf.1 hk) rfl
  exact ⟨a, ha, (apply_eq_of_mem (isFunction_of_isFunc hwf) h2).symm ▸ h3, h4⟩

/-- At the stem `t`, the members of the family outside `C` avoid the lists at all large
successors in `X`. -/
private def Escapes (M : CTM.{u}) (τ B 𝒳 C t X : ZFSet.{u}) : Prop :=
  IsCountableIn M.carrier C ∧ ∀ x ∈ 𝒳, x ∉ C → ∃ m ∈ ZFSet.omega, ∀ k ∈ X, m ⊆ k →
    ∃ a ∈ powersetIn M.carrier ZFSet.omega, Decided M.carrier τ B t k a ∧
      ∀ c ∈ ZFSet.omega, ZFSet.pair k c ∈ x → c ∉ a

private theorem definable_escapes (hτ : τ ∈ M.carrier) (hB : B ∈ M.carrier)
    (hX : 𝒳 ∈ M.carrier) : Definable3 M.carrier (Escapes M τ B 𝒳) := by
  have hT : IsTransitiveClass M.carrier := trans
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  -- The variables are `a, k, m, x, C, t, X`.
  have h1 := DefinablePred.bex_const hT (powersetIn_mem hω)
    ((definable_decided hτ hB 5 1 0).and (DefinablePred.ball_const hT hω
      ((PureDelta0.pair_mem 2 0 4).toDefinablePred.imp (PureDelta0.mem 0 1).not.toDefinablePred)))
  exact ((definable1_isCountableIn.reindex (fun _ ↦ 0)).and (DefinablePred.ball_const hT hX
    ((PureDelta0.mem 0 1).not.toDefinablePred.imp (DefinablePred.bex_const hT hω
      (DefinablePred.ball hT 4 ((PureDelta0.subset 1 0).toDefinablePred.imp h1)))))).of_iff
        fun _ _ ↦ Iff.rfl

/-- Thinning the successors of one stem. -/
private theorem exists_escapes (hτ : τ ∈ M.carrier) (hB : Cond M.carrier s B)
    (hw : w ∈ omegaFunsIn M.carrier)
    (hdec : ∀ t k, Node s B t → k ∈ B → Above t k →
      ∃ a ∈ powersetIn M.carrier ZFSet.omega, HasInjectionIn M.carrier a (apply w (dom t)) ∧
        Decided M.carrier τ B t k a)
    (hX : 𝒳 ∈ M.carrier) (hsub : 𝒳 ⊆ omegaFunsIn M.carrier)
    (hbd : ∀ x ∈ 𝒳, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ 𝒳, ∀ y ∈ 𝒳, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ 𝒳, ∀ u ∈ 𝒳,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (ht : Node s B t) (hc : Cond M.carrier t X) (hXB : X ⊆ B) :
    ∃ Y, Cond M.carrier t Y ∧ Y ⊆ X ∧ ∃ C ∈ powersetIn M.carrier 𝒳, Escapes M τ B 𝒳 C t Y := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP := powersetIn_mem hω
  have hn := finSeqs_dom_mem_omega hc.seq
  have hb : apply w (dom t) ∈ ZFSet.omega :=
    apply_mem_codomain (mem_omegaFunsIn.mp hw).2 hn
  have htM : t ∈ M.carrier := trans (finSeqs_mem_of_mem omega_mem) hc.seq
  have hR : Definable2 M.carrier (fun k a ↦ HasInjectionIn M.carrier a (apply w (dom t)) ∧
      Decided M.carrier τ B t k a) :=
    ((((definable_injection 2 0).spec (trans hω hb)).of_iff fun _ _ ↦ Iff.rfl).and
      (((definable_decided hτ hB.mem 0 1 2).spec htM).of_iff fun _ _ ↦ Iff.rfl)).of_iff
        fun _ _ ↦ Iff.rfl
  obtain ⟨A, hA, hAf, hAs⟩ := Singular.select_rel hc.mem hP hR fun k hk ↦
    hdec t k ht (hXB hk) (hc.above k hk)
  have hAk {k} (hk : k ∈ X) := pair_apply_mem (isFunction_of_isFunc hAf)
    ((dom_eq_of_isFunc hAf).symm ▸ hk)
  obtain ⟨Y, hY, hYX, hYi, C, hC, hCX, hCi, hav⟩ := AgreementThin.thin hX hsub hbd hsep hc.mem
    hc.inf hA hb fun k hk ↦ (hAs _ _ (hAk hk)).1
  have hCc : IsCountableIn M.carrier C := hasInjectionIn_trans hC (trans hω hb) hω hCi
    (hasInjectionIn_of_subset (trans hω hb) (isOrdinal_omega.isTransitive _ hb))
  refine ⟨Y, hc.shrink hY hYi hYX, hYX, C, (mem_powersetIn hX).mpr ⟨hC, hCX⟩, hCc,
    fun x hx hxC ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := hav x hx hxC
  refine ⟨m, hm, fun k hk hmk ↦ ⟨_, (ZFSet.pair_mem_prod.mp (hAf.1 (hAk (hYX hk)))).2,
    (hAs _ _ (hAk (hYX hk))).2, fun c _ hkc hca ↦ h k hk hmk ?_⟩⟩
  rwa [apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp (hsub hx)).2) hkc]

include hG in
/-- A member of the family which escapes at each stem avoids the slalom along the generic real. -/
private theorem avoid_of_escapes (hτ : τ ∈ M.carrier)
    (hname : IsName (mathiasPoset M.carrier).P τ) (hval : val G τ = S) (ha : IsFunction S)
    (hB : Cond M.carrier s B) {s' B' : ZFSet.{u}} (hB' : Cond M.carrier s' B')
    (hG' : code s' B' ∈ G) (hle : (mathiasPoset M.carrier).Le (code s' B') (code s B))
    (hx : x ∈ omegaFunsIn M.carrier)
    (hesc : ∀ t, Node s' B' t → ∃ m ∈ ZFSet.omega, ∀ k ∈ tail t B', m ⊆ k →
      ∃ a ∈ powersetIn M.carrier ZFSet.omega, Decided M.carrier τ B t k a ∧
        ∀ c ∈ ZFSet.omega, ZFSet.pair k c ∈ x → c ∉ a) :
    ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n →
      apply x (apply (real M.carrier G) n) ∉ apply S n := by
  have hT : IsTransitiveClass M.carrier := trans
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨hxM, hxf⟩ := mem_omegaFunsIn.mp hx
  have hR : Definable2 M.carrier (fun t X ↦ ∀ k ∈ X, ∃ a ∈ powersetIn M.carrier ZFSet.omega,
      Decided M.carrier τ B t k a ∧ ∀ c ∈ ZFSet.omega, ZFSet.pair k c ∈ x → c ∉ a) :=
    (DefinablePred.ball hT 1 (DefinablePred.bex_const hT (powersetIn_mem hω)
      ((definable_decided hτ hB.mem 2 1 0).and (DefinablePred.ball_const hT hω
        ((Delta0Pred.pair_mem_const hT nonempty hxM 2 0).toDefinable.imp
          (PureDelta0.mem 0 1).not.toDefinablePred))))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨u, D, hD, hDG, hDB, hall⟩ := generic_fusion hG hG' hR
    (fun t X Y _ _ hYX _ h k hk ↦ h k (hYX hk)) fun t X hX hXl ↦ by
      obtain ⟨ht, hXB⟩ := (code_le_code_iff hB' hX).mp hXl
      obtain ⟨m, hm, h⟩ := hesc t ht
      obtain ⟨Y, hY, hYi, hYX, hYm⟩ := exists_beyond hX.mem hX.inf hm
      exact ⟨Y, hX.shrink hY hYi hYX, hYX, fun k hk ↦ h k (hX.subset_tail hXB (hYX hk))
        ((isOrdinal_omega.mem (hYi.1 hk)).isTransitive _ (hYm k hk))⟩
  obtain ⟨hsu, hDs⟩ := (code_le_code_iff hB hD).mp (hDB.trans hle)
  refine ⟨dom u, finSeqs_dom_mem_omega hD.seq, fun n hn hun ↦ ?_⟩
  obtain ⟨t, k, ht, hk, hak, hd, he, hcG⟩ := exists_branch hG hD hDG hn
    fun h ↦ ZFSet.mem_irrefl _ (hun h)
  obtain ⟨a, haP, hdec, hav⟩ := hall t ht k (mem_tail.mpr ⟨hk, hak⟩)
  have hn1 := hB.node (hsu.trans (.step ht hk hak) hDs)
  have hV : code (snoc t k) (tail (snoc t k) B) ∈ G := hG.upward hcG (code_mem_P hn1)
    (hn1.le_shrink (hD.node (.step ht hk hak)) (tail_mono hDs))
  have hdec : Entry M.carrier τ (dom t) a (code (snoc t k) (tail (snoc t k) B)) := hdec
  have hm : ZFSet.pair n a ∈ val G τ := (entry_iff hG hτ hname (trans hω hn)
    (trans (powersetIn_mem hω) haP)).mpr ⟨_, hV, hd ▸ hdec⟩
  have hkω := hD.inf.1 hk
  rw [he, apply_eq_of_mem ha (hval ▸ hm)]
  exact hav _ (apply_mem_codomain hxf hkω) (pair_apply_mem (isFunction_of_isFunc hxf)
    ((dom_eq_of_isFunc hxf).symm ▸ hkω))

/-- In one Mathias extension, a slalom whose finite widths are bounded by a ground-model function
is eventually avoided by each reindexed family member outside a countable ground-model set. -/
theorem avoid (hX : 𝒳 ∈ M.carrier) (hsub : 𝒳 ⊆ omegaFunsIn M.carrier)
    (hbd : ∀ x ∈ 𝒳, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ 𝒳, ∀ y ∈ 𝒳, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ 𝒳, ∀ u ∈ 𝒳,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hS : S ∈ (M.extend _ hG).carrier) (ha : IsFunction S) (hdom : dom S = ZFSet.omega)
    (hw : w ∈ omegaFunsIn M.carrier)
    (hsl : ∀ n ∈ ZFSet.omega, apply S n ⊆ insert (apply (real M.carrier G) n)
        (apply (real M.carrier G) n) ∧
      HasInjectionIn (M.extend _ hG).carrier (apply S n) (apply w n)) :
    ∃ C ∈ M.carrier, C ⊆ 𝒳 ∧ HasInjectionIn M.carrier C ZFSet.omega ∧
      ∀ x ∈ 𝒳, x ∉ C → ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n →
        apply x (apply (real M.carrier G) n) ∉ apply S n := by
  have hT : IsTransitiveClass M.carrier := trans
  have hPX := powersetIn_mem hX
  obtain ⟨τ, hτ, hname, hval⟩ := hS
  obtain ⟨p, hp, hr⟩ := AgreementSlalom.eventually_below hG
    (definable_refinable hτ (mem_omegaFunsIn.mp hw).1)
    (refinable_of_mem M hG hτ hname hval ha hdom hw hsl)
  obtain ⟨s, B, hB, hBG, hdec⟩ := exists_decided M hG hτ hw hp hr
  have hE := definable_escapes M hτ hB.mem hX
  obtain ⟨s', B', hB', hBG', hle, hall⟩ := generic_fusion hG hBG
    (R := fun t X ↦ ∃ C ∈ powersetIn M.carrier 𝒳, Escapes M τ B 𝒳 C t X)
    ((DefinablePred.bex_const hT hPX (hE.reindex id)).of_iff fun _ _ ↦ Iff.rfl)
    (fun t X Y _ _ hYX _ ⟨C, hC, h1, h2⟩ ↦ ⟨C, hC, h1, fun x hx hxC ↦
      let ⟨m, hm, h⟩ := h2 x hx hxC
      ⟨m, hm, fun k hk ↦ h k (hYX hk)⟩⟩) fun t X hc hl ↦ by
      obtain ⟨ht, hXB⟩ := (code_le_code_iff hB hc).mp hl
      exact exists_escapes M hτ hB hw hdec hX hsub hbd hsep ht hc hXB
  have hI := nodes_mem hB'
  have hRd : Definable2 M.carrier (fun t C ↦ Escapes M τ B 𝒳 C t (tail t B')) :=
    ((definable_subst (g := fun ρ ↦ tail (ρ 0) B')
      (((definable_eq_tail 1 2 0).spec hB'.mem).of_iff fun _ _ ↦ Iff.rfl)
      (fun _ h ↦ tail_mem (h 0) hB'.mem)
      (hE.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨f, hf, hff, hfs⟩ := Singular.select_rel hI hPX hRd fun t ht ↦
    hall t ((mem_nodes hB'.seq hB'.inf.1).mp ht)
  have hfi := isFunction_of_isFunc hff
  have hr {K} (h : K ∈ ran f) : K ⊆ 𝒳 ∧ IsCountableIn M.carrier K := by
    obtain ⟨t, ht⟩ := mem_ran.mp h
    exact ⟨((mem_powersetIn hX).mp (ZFSet.pair_mem_prod.mp (hff.1 ht)).2).2, (hfs _ _ ht).1⟩
  have hIc : IsCountableIn M.carrier (dom f) := by
    rw [dom_eq_of_isFunc hff]
    exact isCountableIn_of_subset hI (finSeqs_mem_of_mem omega_mem)
      ZFSet.sep_subset isCountableIn_finSeqs_omega
  refine ⟨ZFSet.sUnion (ran f), sUnion_mem (ran_mem hf), fun x hx ↦ ?_,
    isCountableIn_sUnion_of_isCountableIn (ran_mem hf)
      (countable_ran_of_isFunction hf hfi hIc) fun _ h ↦ (hr h).2, fun x hx hxC ↦ ?_⟩
  · obtain ⟨K, h1, h2⟩ := ZFSet.mem_sUnion.mp hx
    exact (hr h1).1 h2
  refine avoid_of_escapes M hG hτ hname hval ha hB hB' hBG' hle (hsub hx) fun t ht ↦ ?_
  have hp := pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸
    (mem_nodes hB'.seq hB'.inf.1).mpr ht)
  exact (hfs _ _ hp).2 x hx fun h ↦ hxC (ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨t, hp⟩, h⟩)

end Generic

end TopologyByExample.Forcing.Mathias
