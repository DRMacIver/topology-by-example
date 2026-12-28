/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Pure
public import TopologyByExample.Forcing.Extension.Model
public import TopologyByExample.Forcing.Forces.Semantic

/-!
# The forcing relation of a formula as a set of the ground model

Let `T` be given by a first-order formula. The pairs of a condition `p` and a ground-model
element `z` such that `T` holds for `z` in every generic extension by a filter containing `p` form
a set of the ground model. When `T` holds in a particular extension, some condition in the filter
forces it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The assignment used to state facts about a generic extension: a ground-model element, the
generic filter, the values of some names, and some ground-model parameters. -/
@[expose] noncomputable def genericEnv (P : ZFSet.{u}) (G : Set ZFSet.{u}) (z : ZFSet.{u})
    (names consts : List ZFSet.{u}) : ℕ → ZFSet.{u} :=
  envCons z (envCons (ZFSet.sep (· ∈ G) P) (envOfList (names.map (val G) ++ consts)))

theorem val_comp_envOfList (G : Set ZFSet.{u}) (l : List ZFSet.{u}) :
    val G ∘ envOfList l = envOfList (l.map (val G)) := by
  induction l with
  | nil => funext i; exact val_empty G
  | cons x l ih =>
    rw [List.map_cons, envOfList_cons, envOfList_cons, ← ih]
    funext i
    cases i <;> rfl

private theorem envOfList_forall {Q : ZFSet.{u} → Prop} (h0 : Q ∅) :
    ∀ {l : List ZFSet.{u}}, (∀ x ∈ l, Q x) → ∀ i, Q (envOfList l i)
  | [], _, i => h0
  | x :: l, h, i => by
    rw [envOfList_cons]
    cases i with
    | zero => exact h x (.head _)
    | succ i => exact envOfList_forall h0 (fun y hy ↦ h y (.tail _ hy)) i

variable (M : CTM.{u}) (P : ForcingPoset M.carrier)

theorem definable_forces_cons (φ : ZFFormula) {ν : ℕ → ZFSet.{u}}
    (hν : ∀ i, ν i ∈ M.carrier) :
    Definable2 M.carrier (fun p c ↦ Forces P φ p (envCons c ν)) := by
  obtain ⟨ψ, σ, hσ, hψ⟩ := definable_forces P φ
  let f (n : ℕ) : ℕ := if n % 2 = 1 then 2 * (2 * (n / 2) + 1) + 1 else
    if n = 0 then 0 else if n = 2 then 2 else 2 * (2 * (n / 2 - 2)) + 1
  refine ⟨ψ.reindex f, interleave ν σ, interleave_mem hν hσ, fun η hη ↦ ?_⟩
  rw [realize_reindex]
  have he : interleave η (interleave ν σ) ∘ f =
      interleave (envCons (η 0) (envCons (η 1) ν)) σ := by
    funext n
    rcases Nat.even_or_odd' n with ⟨k, rfl | rfl⟩
    · rcases k with _ | _ | k
      · exact interleave_even η _ 0
      · have h : f (2 * (0 + 1)) = 2 * 1 := by simp [f]
        rw [Function.comp_apply, h, interleave_even]
        exact (interleave_even _ σ 1).symm
      · have h : f (2 * (k + 1 + 1)) = 2 * (2 * k) + 1 := by
          simp only [f]; split_ifs <;> omega
        rw [Function.comp_apply, h, interleave_odd, interleave_even, interleave_even]
        rfl
    · have h : f (2 * k + 1) = 2 * (2 * k + 1) + 1 := by
        simp only [f]; split_ifs <;> omega
      rw [Function.comp_apply, h, interleave_odd, interleave_odd, interleave_odd]
  rw [he, ← hψ _ fun i ↦ by
    rcases i with _ | _ | i
    exacts [hη 0, hη 1, hν i]]
  exact Iff.rfl

variable {T : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} {names consts : List ZFSet.{u}}
  {Z : ZFSet.{u}}

/-- The conditions which force a first-order statement about a ground-model element form a set of
the ground model, and every true statement is forced. -/
theorem exists_forcing_relation (hT : PureFormula T) (hZ : Z ∈ M.carrier)
    (hn : ∀ σ ∈ names, σ ∈ M.carrier ∧ IsName P.P σ) (hc : ∀ c ∈ consts, c ∈ M.carrier) :
    ∃ E ∈ M.carrier,
      (∀ p z, ZFSet.pair p z ∈ E ↔ p ∈ P.P ∧ z ∈ Z ∧ ∀ G (hG : IsGeneric P G), p ∈ G →
        T (M.extend P hG).carrier (genericEnv P.P G z names consts)) ∧
      ∀ G (hG : IsGeneric P G), ∀ z ∈ Z,
        T (M.extend P hG).carrier (genericEnv P.P G z names consts) ↔
          ∃ p ∈ G, ZFSet.pair p z ∈ E := by
  obtain ⟨φ, hφ⟩ := hT
  let ν : ℕ → ZFSet.{u} := envCons (gDot P.P P.one)
    (envOfList (names ++ consts.map (check P.one)))
  have hl : ∀ σ ∈ names ++ consts.map (check P.one), σ ∈ M.carrier ∧ IsName P.P σ := by
    intro σ hσ
    rcases List.mem_append.mp hσ with h | h
    · exact hn σ h
    · obtain ⟨c, hcc, rfl⟩ := List.mem_map.mp h
      exact ⟨check_mem P.one_mem (hc c hcc), isName_check P.one_mem_P c⟩
  have hνM : ∀ i, ν i ∈ M.carrier := fun
    | 0 => gDot_mem P
    | i + 1 => (envOfList_forall ⟨empty_mem _, isName_empty P.P⟩ hl i).1
  have hνN : ∀ i, IsName P.P (ν i) := fun
    | 0 => isName_gDot P.one_mem_P
    | i + 1 => (envOfList_forall ⟨empty_mem _, isName_empty P.P⟩ hl i).2
  have hval (G : Set ZFSet.{u}) (hG : IsGeneric P G) (z : ZFSet.{u}) :
      val G ∘ envCons (check P.one z) ν = genericEnv P.P G z names consts := by
    have h1 : val G ∘ envOfList (names ++ consts.map (check P.one)) =
        envOfList (names.map (val G) ++ consts) := by
      rw [val_comp_envOfList, List.map_append, List.map_map]
      congr 2
      conv_rhs => rw [← List.map_id consts]
      exact List.map_congr_left fun c _ ↦ val_check hG.one_mem c
    funext i
    rcases i with _ | _ | i
    · exact val_check hG.one_mem z
    · exact val_gDot hG.toIsFilter
    · exact congrFun h1 i
  have hz (z : ZFSet.{u}) (hzZ : z ∈ Z) (i : ℕ) :
      envCons (check P.one z) ν i ∈ M.carrier ∧ IsName P.P (envCons (check P.one z) ν i) := by
    cases i with
    | zero => exact ⟨check_mem P.one_mem (M.model.trans hZ hzZ), isName_check P.one_mem_P z⟩
    | succ i => exact ⟨hνM i, hνN i⟩
  have hreal (G : Set ZFSet.{u}) (hG : IsGeneric P G) (z : ZFSet.{u}) (hzZ : z ∈ Z) :
      Realize (genericExtension M.carrier P.P G) φ (val G ∘ envCons (check P.one z) ν) ↔
        T (M.extend P hG).carrier (genericEnv P.P G z names consts) := by
    rw [← hval G hG z]
    exact hφ _ (M.extend P hG).model.trans _ fun i ↦ ⟨_, (hz z hzZ i).1, (hz z hzZ i).2, rfl⟩
  let R (p z : ZFSet.{u}) := ∃ c ∈ M.carrier, c = check P.one z ∧ Forces P φ p (envCons c ν)
  have hR : Definable2 M.carrier R :=
    (DefinablePred.ex (((definable2_check P.one_mem).reindex (fun | 0 => 2 | _ => 0)).and
      ((definable_forces_cons M P φ hνM).reindex (fun | 0 => 1 | _ => 0)))).of_iff
        fun _ _ ↦ Iff.rfl
  have hmem (p z : ZFSet.{u}) : ZFSet.pair p z ∈ ZFSet.pairSep R P.P Z ↔
      p ∈ P.P ∧ z ∈ Z ∧ Forces P φ p (envCons (check P.one z) ν) := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, ha, b, hb, he, _, -, rfl, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩
    · exact fun ⟨ha, hb, h⟩ ↦ ⟨p, ha, z, hb, rfl, _, (hz z hb 0).1, rfl, h⟩
  refine ⟨ZFSet.pairSep R P.P Z, pairSep_mem hR P.P_mem hZ, fun p z ↦ ?_, fun G hG z hzZ ↦ ?_⟩
  · rw [hmem]
    refine and_congr_right fun hp ↦ and_congr_right fun hzZ ↦ ?_
    rw [forces_iff_forall_generic M P φ hp (fun i ↦ (hz z hzZ i).1) fun i ↦ (hz z hzZ i).2]
    exact forall_congr' fun G ↦ forall_congr' fun hG ↦ imp_congr_right fun _ ↦ hreal G hG z hzZ
  · rw [← hreal G hG z hzZ,
      truth_lemma hG φ (fun i ↦ (hz z hzZ i).1) fun i ↦ (hz z hzZ i).2]
    exact exists_congr fun p ↦ and_congr_right fun hp ↦
      ⟨fun h ↦ (hmem p z).mpr ⟨hG.subset hp, hzZ, h⟩, fun h ↦ ((hmem p z).mp h).2.2⟩

end TopologyByExample.Forcing
