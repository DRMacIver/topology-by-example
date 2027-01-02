/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferAgree
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferCoded
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferNamed
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.UniversalDecisions
import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsGeneric
import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferFrame
import TopologyByExample.Forcing.Combinatorics.DiamondStar
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Decisions of an intermediate model about external reals

Let `A₀` be universally Baire in a transitive model `W`. A decision of `W` for a real `r`, possibly
outside `W`, is a decision of an approximation to `A₀` for some forcing of `W` that is witnessed by
`r`. Two decisions for one real have the same value. In a ccc extension of `W` every real has a
decision, and if a set `A` of the extension reflects all decisions coded in `W`, then every
decision gives the correct answer to the question whether the real belongs to `A`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel Elementary

/-- The model `W` decides that the external real `r` has the given side for the set `A`. -/
@[expose] def Decided (W : Set ZFSet.{u}) [TransitiveModel W] (A r : ZFSet.{u})
    (side : Prop) : Prop :=
  ∃ (Q : ForcingPoset W) (L G f O D x n : ZFSet.{u}), Advice Q L A G f O D ∧
    Decides (inputs Q) O x n side ∧ Witness (inputs Q) f D r x n

/-- Two decisions about one real agree. -/
theorem Decided.agree {W : Set ZFSet.{u}} [TransitiveModel W] {A r : ZFSet.{u}} {s₁ s₂ : Prop}
    (h₁ : Decided W A r s₁) (h₂ : Decided W A r s₂) : s₁ ↔ s₂ := by
  obtain ⟨_, _, _, _, _, _, _, _, ha₁, hd₁, hw₁⟩ := h₁
  obtain ⟨_, _, _, _, _, _, _, _, ha₂, hd₂, hw₂⟩ := h₂
  exact ha₁.agree ha₂ hd₁ hd₂ hw₁ hw₂

/-- The cylinders that make a decision form a set of the model. -/
theorem Advice.decisionSet {W : Set ZFSet.{u}} [TransitiveModel W] {Q : ForcingPoset W}
    {L A G f O D : ZFSet.{u}} (h : Advice Q L A G f O D) :
    ∃ E ∈ W, ∀ x n, ZFSet.pair x n ∈ E ↔ x ∈ inputs Q ∧ n ∈ ZFSet.omega.{u} ∧
      ∃ side, Decides (inputs Q) O x n side := by
  have hx := inputs_mem Q
  have hw : ZFSet.omega.{u} ∈ W := omega_mem
  have hO := ((mem_powersetIn hx).mp h.opens).1
  let R (a : ZFSet.{u}) : Prop := ∃ x ∈ inputs Q, ∃ n ∈ ZFSet.omega.{u}, a = ZFSet.pair x n ∧
    (Inside (inputs Q) O x n ∨ ∀ y ∈ inputs Q, Same n x y → y ∉ O)
  have hR : Definable1 W R := by unfold R Inside Same; zfdef
  refine ⟨ZFSet.sep R (ZFSet.prod (inputs Q) ZFSet.omega),
    sep_mem_of_definable hR (prod_mem hx hw), fun x n ↦ ZFSet.mem_sep.trans ⟨?_, ?_⟩⟩
  · rintro ⟨-, x', hx, n', hn, he, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    subst h1 h2
    rcases h with h | h
    · exact ⟨hx, hn, True, fun y hy hs ↦ iff_of_true (h y hy hs) trivial⟩
    exact ⟨hx, hn, False, fun y hy hs ↦ iff_of_false (h y hy hs) id⟩
  · rintro ⟨hx, hn, side, hd⟩
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩, x, hx, n, hn, rfl, ?_⟩
    by_cases hs : side
    · exact .inl fun y hy hsy ↦ (hd y hy hsy).mpr hs
    exact .inr fun y hy hsy hyO ↦ hs ((hd y hy hsy).mp hyO)

/-- **Correct decisions.** Suppose that `A₀` is universally Baire in `W`, and that a set `A` of a
ccc extension agrees with `A₀` on the reals of `W` and reflects all decisions coded by reals
of `W`. Then every real of the extension has a decision, and it is the correct one for `A`. -/
theorem exists_decided {W : CTM.{u}} {P : ForcingPoset W.carrier} {G V : Set ZFSet.{u}}
    [TransitiveModel V] {A A₀ c r : ZFSet.{u}} (hccc : HasCCC W.carrier P) (hG : IsGeneric P G)
    (hV : (W.extend P hG).carrier = V) (hc : c ∈ W.carrier)
    (hci : IsInjection entries ZFSet.omega c) (hU : UniversalIn W.carrier A₀)
    (hA : ∀ r ∈ omegaFunsIn W.carrier, r ∈ A₀ ↔ r ∈ A)
    (hR : ReflectsDecisions W.carrier V A (CodedReads V c)) (hr : r ∈ omegaFunsIn V) :
    ∃ side, Decided W.carrier A₀ r side ∧ (r ∈ A ↔ side) := by
  subst hV
  have hWV : W.carrier ⊆ (W.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨T, hT, hread⟩ := exists_real_table hG hr
  obtain ⟨g, f, O, D, ha⟩ := hU.advice hT
  obtain ⟨U, S, ht⟩ := ha.refinements
  have hg := ((mem_funsIn (inputs_mem P) (inputs_mem P)).mp ha.paths).1
  obtain ⟨E, hE, hEm⟩ := ha.decisionSet
  have hP := P.P_mem
  have hE' : ZFSet.sep (fun q ↦ ∃ x ∈ inputs P, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair x n ∈ E ∧
      q = position g x n) P.P ∈ W.carrier :=
    sep_mem_of_definable (have := inputs_mem P; have := omega_mem (M := W.carrier); by
      unfold position; zfdef) hP
  obtain ⟨q, hq, hqE⟩ := hG.meets_dense _ hE' fun p hp ↦ by
    obtain ⟨x, hx, n, hn, hle, side, hd⟩ := ha.decisions_dense hp
    exact ⟨_, ZFSet.mem_sep.mpr ⟨ha.pos hx hn, x, hx, n, hn, (hEm x n).mpr ⟨hx, hn, side, hd⟩,
      rfl⟩, hle⟩
  obtain ⟨-, x, hx, n, hn, hxE, rfl⟩ := ZFSet.mem_sep.mp hqE
  obtain ⟨-, -, side, hd⟩ := (hEm x n).mp hxE
  have hxW := (mem_inputs.mp hx).1
  refine ⟨side, ⟨P, T, g, f, O, D, x, n, ha, hd, ht.witness ha.toReading (.model _)
    (.of_generic hG) hread hg ht.sets ht.choices hx hxW hn hq⟩, ?_⟩
  -- a countable submodel with the parameters of the decision
  obtain ⟨θ, N, hN, hl⟩ := Hechler.exists_countable_model
    [P.P, P.le, P.one, g, U, S, x] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨P.P_mem, P.le_mem, P.one_mem, hg, ht.sets, ht.choices, hxW⟩)
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
  obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := hl
  have hNW := hN.internal
  have hcl := ClosedUnderLookup.elem hN.toElemModel
  obtain ⟨e, he, hes⟩ := exists_surjection_omega_of_isCountableIn hNW hNW (fun _ h ↦ h)
    hN.countable ⟨_, h1⟩
  obtain ⟨heW, hef⟩ := (mem_funsIn omega_mem hNW).mp he
  have hqN : position g x n ∈ N := hcl.lookup (hcl.lookup h4 h7) (hcl.nat hn)
  obtain ⟨z, hz, hzV⟩ := exists_reading_code hc hci P hNW heW hef (fun y hy ↦ by
    obtain ⟨a, ha, hp⟩ := hes y hy
    exact ⟨a, ha, ((pair_mem_iff_eq_apply hef ha).mp hp).symm⟩) hT.mem hqN
  have htr := isElemGeneric_inter_of_ccc hccc hN.toElemModel h1 h2 h3 hG
  let K := genericSet P G ∩ N
  have hKV : K ∈ (W.extend P hG).carrier :=
    inter_mem (genericSet_mem_genericExtension P hG.toIsFilter) (hWV hNW)
  have hKm : {y | y ∈ K} = {p | p ∈ G ∧ p ∈ N} := Set.ext fun p ↦
    ZFSet.mem_inter.trans (and_congr_left' (mem_genericSet hG.subset))
  have hzr : CodedReads (W.extend P hG).carrier c z r := by
    refine (hzV _ hWV r).mpr ⟨K, hKV, fun _ h ↦ (ZFSet.mem_inter.mp h).2, ?_, ?_,
      fun p hp ↦ hread p ((mem_genericSet hG.subset).mp (ZFSet.mem_inter.mp hp).1)⟩
    · rw [hKm]
      exact .of_elem_generic hN.toElemModel h1 h2 htr
    exact ZFSet.mem_inter.mpr ⟨(mem_genericSet hG.subset).mpr hq, hqN⟩
  obtain ⟨y, hy, hzy, hyr⟩ := hR r hr z hz hzr
  obtain ⟨K', -, -, hK', hqK', hread'⟩ := (hzV _ hWV y).mp hzy
  rw [← hyr, ← hA y hy]
  exact ha.correct_filter ht hcl hK' hread' hy h4 h5 h6 hx h7 hn hqK' hd

/-- All decisions about reals of the extension are correct. -/
theorem Decided.correct {W : CTM.{u}} {P : ForcingPoset W.carrier} {G V : Set ZFSet.{u}}
    [TransitiveModel V] {A A₀ c r : ZFSet.{u}} (hccc : HasCCC W.carrier P) (hG : IsGeneric P G)
    (hV : (W.extend P hG).carrier = V) (hc : c ∈ W.carrier)
    (hci : IsInjection entries ZFSet.omega c) (hU : UniversalIn W.carrier A₀)
    (hA : ∀ r ∈ omegaFunsIn W.carrier, r ∈ A₀ ↔ r ∈ A)
    (hR : ReflectsDecisions W.carrier V A (CodedReads V c)) (hr : r ∈ omegaFunsIn V)
    {side : Prop} (hs : Decided W.carrier A₀ r side) : r ∈ A ↔ side := by
  obtain ⟨side', h, h'⟩ := exists_decided hccc hG hV hc hci hU hA hR hr
  exact h'.trans (h.agree hs)

assert_standard_axioms Decided.correct

end TopologyByExample.Forcing.UniversalBaire
