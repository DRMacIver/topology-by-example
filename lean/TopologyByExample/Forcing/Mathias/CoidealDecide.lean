/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.Mathias.Coideal
import TopologyByExample.Forcing.HigherSouslin.Cardinals
import TopologyByExample.Forcing.HigherSouslin.Chains
import TopologyByExample.Forcing.HigherSouslin.Distributive
import TopologyByExample.Forcing.HigherSouslin.GenericTree
import TopologyByExample.Forcing.HigherSouslin.LowerBounds
import TopologyByExample.Forcing.HigherSouslin.Model
import TopologyByExample.Forcing.HigherSouslin.Poset
import TopologyByExample.Forcing.HigherSouslin.PosetSize
import TopologyByExample.Forcing.HigherSouslin.Sealing
import TopologyByExample.Forcing.HigherSouslin.Sentence
import TopologyByExample.Forcing.HigherSouslin.Sequences
import TopologyByExample.Forcing.HigherSouslin.SmallForcing
import TopologyByExample.Forcing.HigherSouslin.Souslin

/-!
# Pure decisions relative to a selective coideal

A hereditary property which passes from all one-term extensions to a condition can be decided by
shrinking the infinite part inside the coideal. Below a condition with a smaller infinite part a
given dense set has a countable predense subset.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Mathias

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {H s t v A B D X Y f p q r k m : ZFSet.{u}}

/-! ### Definable terms -/

/-- The code of a condition is a definable function of the stem and the infinite part. -/
theorem definable_code3 : Definable3 N (fun y s A ↦ y = code s A) := definable_eq_code 0 1 2

/-- The tail is a definable function. -/
theorem definable_tail3 : Definable3 N (fun y s A ↦ y = tail s A) := definable_eq_tail 0 1 2

/-- The set of larger members is a definable function. -/
theorem definable_beyond3 : Definable3 N (fun y m X ↦ y = beyond m X) := by
  have h : Definable3 N (fun y m X ↦ (∀ k ∈ y, k ∈ X ∧ m ∈ k) ∧ ∀ k ∈ X, m ∈ k → k ∈ y) := by
    zfdef
  exact h.of_iff fun ρ _ ↦ ⟨fun h ↦ ZFSet.ext fun k ↦ ⟨fun hk ↦ mem_beyond.mpr (h.1 k hk),
    fun hk ↦ h.2 k (mem_beyond.mp hk).1 (mem_beyond.mp hk).2⟩, fun (h : ρ 0 = _) ↦ h ▸
      ⟨fun _ hk ↦ mem_beyond.mp hk, fun _ h1 h2 ↦ mem_beyond.mpr ⟨h1, h2⟩⟩⟩

section Terms

variable {a b : (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- Codes of definable terms are definable terms. -/
theorem dt_code (ha : DefTerm N a) (hb : DefTerm N b) : DefTerm N (fun ρ ↦ code (a ρ) (b ρ)) :=
  .app2 definable_code3 (fun _ h _ h' ↦ code_mem h h') ha hb

/-- Tails of definable terms are definable terms. -/
theorem dt_tail (ha : DefTerm N a) (hb : DefTerm N b) : DefTerm N (fun ρ ↦ tail (a ρ) (b ρ)) :=
  .app2 definable_tail3 (fun _ h _ h' ↦ Mathias.tail_mem h h') ha hb

end Terms

/-! ### Pure decisions -/

variable (hH : Coideal N H)

/-- A property of conditions is joinable if it passes from the one-term extensions to a
condition. -/
def HJoinable (N : Set ZFSet.{u}) (H s A : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ t X, Node s A t → HCond N H t X → X ⊆ A →
    (∀ k ∈ X, R (snoc t k) (tail (snoc t k) X)) → R t X

section

include hH

/-- A hereditary joinable property is decided by shrinking the infinite part. -/
theorem hPure_decision (h : HCond N H s A) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 N R) (hs : HHereditary N H s A R) (hj : HJoinable N H s A R) :
    ∃ B, HCond N H s B ∧ B ⊆ A ∧
      (R s B ∨ ∀ t X, Node s B t → HCond N H t X → X ⊆ B → ¬ R t X) := by
  have hHN := hH.mem
  obtain ⟨B, hB, hBA, hB'⟩ := hFusion hH h (R := fun t X ↦ R t X ∨ ∀ Y ∈ H, Y ⊆ X → ¬ R t Y)
    (by zfdef [hR]) (fun t X Y ht hX hY hXA hYX h' ↦ h'.imp (hs t X Y ht hX hY hXA hYX)
      fun h' Z hZ hZY ↦ h' Z hZ fun _ h ↦ hYX (hZY h)) fun t X ht hX hXA ↦ by
      by_cases he : ∃ Y ∈ H, Y ⊆ X ∧ R t Y
      · obtain ⟨Y, hY, hYX, hYR⟩ := he
        exact ⟨Y, hX.shrink hH hY hYX, hYX, .inl hYR⟩
      · push Not at he
        exact ⟨X, hX, fun _ h ↦ h, .inr he⟩
  have hsB : HHereditary N H s B R := fun t X Y ht hX hY hXB ↦
    hs t X Y (ht.mono hBA) hX hY fun _ h ↦ hBA (hXB h)
  let Q (t : ZFSet.{u}) := R t (tail t B)
  have hBN := hB.mem
  have hQ : Definable1 N Q := hR.app (.var 0) (dt_tail (.var 0) (.const hBN))
  have hQs : Definable2 N (fun t X ↦ Q t ∨ ∀ k ∈ X, ¬ Q (snoc t k)) := by
    zfdef [hQ, DefTerm.snoc (.var 1) (.var 0)]
  obtain ⟨C, hC, hCB, hC'⟩ := hFusion hH hB hQs
    (fun t X Y _ _ _ _ hYX h' ↦ h'.imp_right fun h' k hk ↦ h' k (hYX hk)) fun t X ht hX hXB ↦ by
      by_cases hq : Q t
      · exact ⟨X, hX, fun _ h ↦ h, .inl hq⟩
      have htN : t ∈ N := trans (finSeqs_mem_of_mem omega_mem) hX.seq
      let Y := ZFSet.sep (fun k ↦ Q (snoc t k)) B
      have hd : Definable1 N (fun k ↦ Q (snoc t k)) :=
        hQ.app (DefTerm.snoc (.const htN) (.var 0))
      have hYN : Y ∈ N := sep_mem_of_definable hd hBN
      rcases hH.split X hX.part Y hYN with hY | hY
      · have hYX : X ∩ Y ⊆ X := fun _ h ↦ (ZFSet.mem_inter.mp h).1
        have hYc := hX.shrink hH hY hYX
        have hYB : X ∩ Y ⊆ B := fun _ h ↦ hXB (hYX h)
        have hRY : R t (X ∩ Y) := by
          refine hj t _ (ht.mono hBA) hYc (fun _ h ↦ hBA (hYB h)) fun k hk ↦ ?_
          have hkn : Node s B (snoc t k) := .step ht (hYB hk) (hYc.above k hk)
          exact hsB _ _ _ hkn (hB.node hH hkn) (hYc.node hH (.step .base hk (hYc.above k hk)))
            (tail_subset _ _) (tail_mono hYB) (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hk).2).2
        exact ((hB' t ht).elim hq fun h' ↦ h' _ hY
          (fun k hk ↦ mem_tail.mpr ⟨hYB hk, hYc.above k hk⟩) hRY).elim
      · have hYX : X \ Y ⊆ X := fun _ h ↦ (ZFSet.mem_sdiff.mp h).1
        exact ⟨_, hX.shrink hH hY hYX, hYX, .inr fun k hk hq ↦ (ZFSet.mem_sdiff.mp hk).2
          (ZFSet.mem_sep.mpr ⟨hXB (hYX hk), hq⟩)⟩
  refine ⟨C, hC, fun _ h ↦ hBA (hCB h), ?_⟩
  by_cases hq : Q s
  · have hq' : R s (tail s B) := hq
    rw [hB.tail_eq] at hq'
    exact .inl (hs s B C .base hB hC hBA hCB hq')
  refine .inr fun t X ht hX hXC hRX ↦ ?_
  have hall : ∀ t, Node s C t → ¬ Q t := by
    intro t ht
    induction ht with
    | base => exact hq
    | @step t k ht hk ha ih =>
      exact (hC' t ht).resolve_left ih k (mem_tail.mpr ⟨hk, ha⟩)
  have hXB : X ⊆ B := fun _ h ↦ hCB (hXC h)
  exact (hB' t (ht.mono hCB)).elim (hall t ht) fun h' ↦ h' X hX.part
    (fun k hk ↦ mem_tail.mpr ⟨hXB hk, hX.above k hk⟩) hRX

/-- A condition below `s, A` with stem `t` lies below the part of `A` above `t`. -/
theorem HCond.le_node (h : HCond N H s A) (ht : Node s A t) (hX : HCond N H t X) (hXA : X ⊆ A) :
    (coidealPoset hH).Le (code t X) (code t (tail t A)) :=
  (h.node hH ht).le_shrink hH hX (hX.toCond.subset_tail hXA)

/-- A set is predense below a condition if it is predense below all one-term extensions. -/
theorem hPredense_join (h : HCond N H s A)
    (hk : ∀ k ∈ A, IsPredenseBelow (coidealPoset hH) D (code (snoc s k) (tail (snoc s k) A))) :
    IsPredenseBelow (coidealPoset hH) D (code s A) := by
  intro r hr
  obtain ⟨t, X, hX, rfl, ht, hXA⟩ := h.of_le hH hr
  have key : ∀ {t X}, HCond N H t X → Node s A t → X ⊆ A → t ≠ s →
      ∃ a ∈ D, (coidealPoset hH).Compat (code t X) a := by
    intro t X hX ht hXA hne
    obtain rfl | ⟨k, hkA, hka, ht⟩ := ht.eq_or_first
    · exact (hne rfl).elim
    have hc := h.node hH (.step .base hkA hka)
    refine hk k hkA _ (hc.le hH hX ?_ fun l hl ↦
      mem_tail.mpr ⟨hXA hl, ht.above (hX.above l hl)⟩)
    exact ht.of_subset hc.seq h.inf.1 .base (ht.subset)
  by_cases hne : t = s
  · subst hne
    obtain ⟨k, hkX⟩ := nonempty_of_inf hX.inf
    have hn : Node t X (snoc t k) := .step .base hkX (hX.above k hkX)
    have hc := hX.node hH hn
    obtain ⟨a, ha, r, hr, h1, h2⟩ := key hc (hn.mono hXA)
      (fun _ h ↦ hXA (tail_subset _ _ h)) (snoc_ne t k)
    exact ⟨a, ha, r, hr, h1.trans (hX.le hH hc hn (tail_subset _ _)), h2⟩
  · exact key hX ht hXA hne

/-- Being predense is decided by shrinking the infinite part. -/
theorem hDecide_predense (h : HCond N H s A) (hD : D ∈ N) :
    ∃ B, HCond N H s B ∧ B ⊆ A ∧ (IsPredenseBelow (coidealPoset hH) D (code s B) ∨
      ∀ q, (coidealPoset hH).Le q (code s B) → ¬ IsPredenseBelow (coidealPoset hH) D q) := by
  have hd := definable1_isPredenseBelow (coidealPoset hH) hD
  obtain ⟨B, hB, hBA, h'⟩ := hPure_decision hH h
    (R := fun t X ↦ IsPredenseBelow (coidealPoset hH) D (code t X))
    (hd.app (dt_code (.var 0) (.var 1)))
    (fun t X Y _ hX hY _ hYX h ↦ predense_mono _ h (hX.le_shrink hH hY hYX))
    (fun t X _ hX _ hk ↦ hPredense_join hH hX hk)
  refine ⟨B, hB, hBA, h'.imp_right fun h' q hq ↦ ?_⟩
  obtain ⟨t, X, hX, rfl, ht, hXB⟩ := hB.of_le hH hq
  exact h' t X ht hX hXB

/-- If finitely many sets together are predense below a condition, one of them is predense below
a condition with a smaller infinite part. -/
theorem hExists_colour (h : HCond N H s A) {ι : Type*} [Finite ι] (E : ι → ZFSet.{u})
    (hE : ∀ i, E i ∈ N) (hcov : ∀ r, (coidealPoset hH).Le r (code s A) →
      ∃ i, ∃ a ∈ E i, (coidealPoset hH).Le a r) :
    ∃ B, HCond N H s B ∧ B ⊆ A ∧ ∃ i, IsPredenseBelow (coidealPoset hH) (E i) (code s B) := by
  let P := coidealPoset hH
  have key (U : Set ι) (hU : U.Finite) : ∃ B, HCond N H s B ∧ B ⊆ A ∧
      ((∃ i, IsPredenseBelow P (E i) (code s B)) ∨
        ∀ i ∈ U, ∀ q, P.Le q (code s B) → ¬ IsPredenseBelow P (E i) q) := by
    induction U, hU using Set.Finite.induction_on with
    | empty => exact ⟨A, h, fun _ h ↦ h, .inr fun _ h ↦ h.elim⟩
    | @insert i U _ _ ih =>
      obtain ⟨B, hB, hBA, h'⟩ := ih
      rcases h' with h' | h'
      · exact ⟨B, hB, hBA, .inl h'⟩
      obtain ⟨C, hC, hCB, h''⟩ := hDecide_predense hH hB (hE i)
      refine ⟨C, hC, fun _ h ↦ hBA (hCB h), ?_⟩
      rcases h'' with h'' | h''
      · exact .inl ⟨i, h''⟩
      refine .inr fun j hj q hq ↦ ?_
      rcases hj with rfl | hj
      · exact h'' q hq
      · exact h' j hj q (hq.trans (hB.le_shrink hH hC hCB))
  obtain ⟨B, hB, hBA, h'⟩ := key Set.univ Set.finite_univ
  rcases h' with h' | h'
  · exact ⟨B, hB, hBA, h'⟩
  · obtain ⟨i, a, ha, har⟩ := hcov (code s B) (h.le_shrink hH hB hBA)
    exact (h' i trivial a har fun w hw ↦ ⟨a, ha, w, hw.mem_left, .refl hw.mem_left, hw⟩).elim

/-- Shrinking the infinite part, a dense set has a countable subset which is predense below the
condition. -/
theorem hExists_countable (h : HCond N H s A) (hD : D ∈ N)
    (hd : ∀ r, (coidealPoset hH).Le r (code s A) → ∃ a ∈ D, (coidealPoset hH).Le a r) :
    ∃ B, HCond N H s B ∧ B ⊆ A ∧ ∃ C ∈ N, C ⊆ D ∧ IsCountableIn N C ∧
      IsPredenseBelow (coidealPoset hH) C (code s B) := by
  let P := coidealPoset hH
  have hHN := hH.mem
  have hle := definable_le P
  have hR0 : Definable2 N (fun t X ↦ ∃ a ∈ D, P.Le (code t X) a) :=
    DefinablePred.bex' (.const hD) (hle.app (dt_code (.var 1) (.var 2)) (.var 0))
  obtain ⟨B, hB, hBA, h'⟩ := hFusion hH h (R := fun t X ↦ (∃ a ∈ D, P.Le (code t X) a) ∨
      ∀ Y ∈ H, Y ⊆ X → ¬ ∃ a ∈ D, P.Le (code t Y) a)
    (hR0.or (DefinablePred.ball' (.const hHN) ((DefinablePred.subset' (.var 0) (.var 2)).imp
      (hR0.app (.var 1) (.var 0)).not)))
    (fun t X Y ht hX hY hXA hYX h' ↦ h'.imp
      (fun ⟨a, ha, hl⟩ ↦ ⟨a, ha, (hX.le_shrink hH hY hYX).trans hl⟩)
      fun h' Z hZ hZY ↦ h' Z hZ fun _ h ↦ hYX (hZY h)) fun t X ht hX hXA ↦ by
      by_cases he : ∃ Y ∈ H, Y ⊆ X ∧ ∃ a ∈ D, P.Le (code t Y) a
      · obtain ⟨Y, hY, hYX, hYR⟩ := he
        exact ⟨Y, hX.shrink hH hY hYX, hYX, .inl hYR⟩
      · exact ⟨X, hX, fun _ h ↦ h, .inr fun Y hY hYX hl ↦ he ⟨Y, hY, hYX, hl⟩⟩
  refine ⟨B, hB, hBA, ?_⟩
  have hBN := hB.mem
  let R (t a : ZFSet.{u}) := P.Le (code t (tail t B)) a
  have hR : Definable2 N R := hle.app (dt_code (.var 0) (dt_tail (.var 0) (.const hBN))) (.var 1)
  let I := ZFSet.sep (fun t ↦ ∃ a ∈ D, R t a) (nodes s B)
  have hI : I ∈ N := sep_mem_of_definable (by zfdef [hR]) (nodes_mem hB.toCond)
  obtain ⟨f, hf, hff, hfR⟩ := Singular.select_rel hI hD hR fun t ht ↦ (ZFSet.mem_sep.mp ht).2
  have hfi := isFunction_of_isFunc hff
  have hIc : IsCountableIn N (dom f) := by
    rw [dom_eq_of_isFunc hff]
    exact isCountableIn_of_subset hI (finSeqs_mem_of_mem omega_mem)
      (fun _ h ↦ ZFSet.sep_subset (ZFSet.sep_subset h)) isCountableIn_finSeqs_omega
  refine ⟨ran f, ran_mem hf, fun a ha ↦ ?_, countable_ran_of_isFunction hf hfi hIc,
    fun r hr ↦ ?_⟩
  · obtain ⟨t, ht⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hff.1 ht)).2
  obtain ⟨a, haD, har⟩ := hd r (hr.trans (h.le_shrink hH hB hBA))
  obtain ⟨t, X, hX, rfl, ht, hXB⟩ := hB.of_le hH (har.trans hr)
  obtain ⟨b, hbD, hb⟩ := (h' t ht).resolve_right fun h' ↦ h' X hX.part
    (hX.toCond.subset_tail hXB) ⟨_, haD, .refl har.mem_left⟩
  have htI : t ∈ I := ZFSet.mem_sep.mpr ⟨(mem_nodes hB.seq hB.inf.1).mpr ht, b, hbD, hb⟩
  have hp := pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ htI)
  exact ⟨_, mem_ran.mpr ⟨t, hp⟩, _, har.mem_left, har,
    (hB.le_node hH ht hX hXB).trans (hfR _ _ hp)⟩

end

/-- The code of a stem and a set is a set of finite sequences. -/
theorem code_mem_powersetIn (ht : t ∈ N) (hX : X ∈ N) :
    code t X ∈ powersetIn N (finSeqs ZFSet.omega.{u}) :=
  (mem_powersetIn (finSeqs_mem_of_mem omega_mem)).mpr ⟨code_mem ht hX, ZFSet.sep_subset⟩

/-- The infinite part of a condition is an infinite set of natural numbers of the model. -/
theorem Cond.mem_parts (h : Cond N s X) : X ∈ parts N ZFSet.omega :=
  mem_nat_parts.mpr ⟨h.mem, h.inf⟩

/-- The infinite part of a condition can be replaced by an infinite subset. -/
theorem Cond.of_mem_parts (h : Cond N s X) (hY : Y ∈ parts N ZFSet.omega) (hYX : Y ⊆ X) :
    Cond N s Y :=
  h.shrink (mem_nat_parts.mp hY).1 (mem_nat_parts.mp hY).2 hYX

end TopologyByExample.Forcing.Mathias
