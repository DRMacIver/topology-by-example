/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.ClassChoice
public import TopologyByExample.Forcing.Definability.Uniform
public import TopologyByExample.Forcing.Iteration.Iterand.Basic
public import TopologyByExample.Forcing.Iteration.NamedPoset
import TopologyByExample.Forcing.Boolean.Definable

/-!
# Iterating posets specified by a property

To iterate a construction it can be much easier to give a formula for what the
poset achieves than a formula for its order. Over a ground with definable choice
we can choose the names of the carrier and the order simultaneously. The maximum
principle handles the choice across generic extensions of a single prefix.
Definable choice handles the different prefixes in the iteration recursion.

In particular there is no need to bound the posets in advance, to choose a canonical
presentation of their conditions, or to specify how they are selected inside the
extension. The largest condition should be the empty set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}

/-- The canonical pool for a name is definable even when both the order and the name vary. -/
theorem DefTerm.niceNamePool {p a : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hp : DefTerm V p) (ha : DefTerm V a) :
    DefTerm V fun ρ ↦ Forcing.niceNamePool V (p ρ) (a ρ) := by
  have htc := DefTerm.app1 (F := tc) (definable2_tc.reindex fun | 0 => 1 | _ => 0)
    (fun _ hx ↦ tc_mem hx) ha.singleton
  exact .sep (P := fun τ ρ ↦ IsName (p ρ) τ) (htc.prod hp).powersetIn
    (Definable2.app (P := IsName) (.isName 0 1) hp.shift (.var 0))

omit [TransitiveModel V] in
/-- Evaluate a definable term on three arguments. -/
theorem DefTerm.mem₃ {f : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hf : DefTerm V fun ρ ↦ f (ρ 0) (ρ 1) (ρ 2))
    {a b c} (ha : a ∈ V) (hb : b ∈ V) (hc : c ∈ V) : f a b c ∈ V :=
  hf.mem (envCons a (envCons b fun _ ↦ c)) (envCons_mem ha (envCons_mem hb fun _ ↦ hc))

namespace Iterand

variable {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}

/-- In the first two variables we require a forcing poset with top `∅` in addition to `R`. -/
private theorem raw (hR : Uniform R) :
    Uniform fun V _ ρ ↦ IsRawForcingPoset (ρ 0) (ρ 1) ∅ ∧ R V ρ := by
  refine Uniform.and ?_ hR
  refine ((Uniform.bounded (PureDelta0.isEmpty 0)).and
    (.bounded (pureDelta0_isRawForcingPoset 1 2 0))).ex.of_iff fun V _ ρ _ ↦ ?_
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, empty_mem V, rfl, h⟩⟩

/-- A name for each of the two sets defining a poset with property `R`. -/
private theorem exists_names (hR : Uniform R) (P : ForcingPoset M.carrier)
    {c : ℕ → ZFSet.{u}} (hc : ∀ i, c i ∈ M.carrier) (hn : ∀ i, IsName P.P (c i))
    (h : ∀ G (hG : IsGeneric P G), ∃ Q : ForcingPoset (M.extend P hG).carrier, Q.one = ∅ ∧
      R (M.extend P hG).carrier (envCons Q.P (envCons Q.le (val G ∘ c)))) :
    ∃ A ∈ M.carrier, ∃ L ∈ M.carrier, IsName P.P A ∧ IsName P.P L ∧
      (raw hR).Forced M.carrier P.P P.le P.one (envCons A (envCons L c)) := by
  have hp : PureFormula (fun V ρ ↦ Realize V hR.choose ρ) :=
    ⟨_, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨D, -, -, hD⟩ := exists_forcedPoset hp P hc hn fun G hG ↦ by
    obtain ⟨Q, ho, hQ⟩ := h G hG
    exact ⟨Q, ho, (hR.choose_spec _ _ (envCons_mem Q.P_mem (envCons_mem Q.le_mem
      fun i ↦ ⟨_, hc i, hn i, rfl⟩))).mpr hQ⟩
  refine ⟨_, D.Q_P_mem, _, D.Q_le_mem, D.Q_P_name, D.Q_le_name,
    ((raw hR).forced_top_iff (envCons_mem D.Q_P_mem (envCons_mem D.Q_le_mem hc))
      (envCons_mem (M := {x | IsName P.P x}) D.Q_P_name (envCons_mem D.Q_le_name hn))).mpr
      fun G hG ↦ ?_⟩
  have he : val G ∘ envCons D.qP (envCons D.qLe c) =
      envCons (D.eval hG).P (envCons (D.eval hG).le (val G ∘ c)) := by
    rw [D.eval_P hG, D.eval_le hG]
    funext i
    rcases i with _ | _ | i <;> rfl
  rw [he]
  obtain ⟨ho, hQ⟩ := hD G hG
  refine ⟨?_, (hR.choose_spec _ _ (envCons_mem (D.eval hG).P_mem
    (envCons_mem (D.eval hG).le_mem fun i ↦ ⟨_, hc i, hn i, rfl⟩))).mp hQ⟩
  rw [← ho]
  exact ⟨(D.eval hG).one_mem_P, (D.eval hG).le_subset, (D.eval hG).le_refl,
    fun _ _ _ _ _ _ h h' ↦ (D.eval hG).le_trans h h', (D.eval hG).le_one⟩

/-- Choose an iteration satisfying a prescribed formula at every stage. The remaining
variables of the formula are names computed from the stage and the preceding poset.
They can, for instance, be supplied by a bookkeeping function. -/
theorem exists_spec_of_property {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hoκ : ZFSet.IsOrdinal κ)
    (hC : HasDefinableChoice M.carrier) (hR : Uniform R)
    (c : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ℕ → ZFSet.{u})
    (hc : DefTerms M.carrier fun ρ ↦ c (ρ 0) (ρ 1) (ρ 2))
    (hn : ∀ β ∈ κ, ∀ P : ForcingPoset M.carrier, P.one = ∅ → ∀ i, IsName P.P (c β P.P P.le i))
    (h : ∀ β ∈ κ, ∀ P : ForcingPoset M.carrier, P.one = ∅ → ∀ G (hG : IsGeneric P G),
      ∃ Q : ForcingPoset (M.extend P hG).carrier, Q.one = ∅ ∧
        R (M.extend P hG).carrier (envCons Q.P (envCons Q.le (val G ∘ c β P.P P.le)))) :
    ∃ S : CSIterSpec M κ, ∀ β ∈ κ, ∀ P : ForcingPoset M.carrier, P.one = ∅ →
      ∀ Q : ForcedPosetData M P, Q.qP = S.stageQP β P.P P.le → Q.qLe = S.stageQle β P.P P.le →
      Q.qOne = S.stageQone β P.P P.le → ∀ G (hG : IsGeneric P G), (Q.eval hG).one = ∅ ∧
        R (M.extend P hG).carrier
          (envCons (Q.eval hG).P (envCons (Q.eval hG).le (val G ∘ c β P.P P.le))) := by
  let Good (β p l a b : ZFSet.{u}) := IsName p a ∧ IsName p b ∧
    (raw hR).Forced M.carrier p l ∅ (envCons a (envCons b (c β p l)))
  have hd : DefinablePred M.carrier fun ρ ↦ Good (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) :=
    .and (.isName 1 3) (.and (.isName 1 4) ((raw hR).forced_def (.var 1) (.var 2)
      (.const (empty_mem _)) (.cons (.var 3) (.cons (.var 4) hc))))
  obtain ⟨A, L, hA, hL, hsel⟩ := hC.selectPair Good hd
  have hB : DefTerm M.carrier fun ρ ↦
      insert ∅ (niceNamePool M.carrier (ρ 1) (A (ρ 0) (ρ 1) (ρ 2))) :=
    .insert (.const (empty_mem _)) (.niceNamePool (.var 1) hA)
  have works (β) (hβ : β ∈ κ) (P : ForcingPoset M.carrier) (ho : P.one = ∅) :
      IsName P.P (A β P.P P.le) ∧ IsName P.P (L β P.P P.le) ∧ ∀ G (hG : IsGeneric P G),
        IsRawForcingPoset (val G (A β P.P P.le)) (val G (L β P.P P.le)) ∅ ∧
        R (M.extend P hG).carrier (envCons (val G (A β P.P P.le))
          (envCons (val G (L β P.P P.le)) (val G ∘ c β P.P P.le))) := by
    have hb := trans hκ hβ
    have hm (i) : c β P.P P.le i ∈ M.carrier :=
      (hc i).mem₃ (f := fun a p l ↦ c a p l i) hb P.P_mem P.le_mem
    have hex := exists_names hR P hm (hn β hβ P ho) (h β hβ P ho)
    rw [ho] at hex
    obtain ⟨ha, hl, hf⟩ := hsel β hb P.P P.P_mem P.le P.le_mem hex
    have hiff := (raw hR).forced_top_iff
      (envCons_mem (hA.mem₃ hb P.P_mem P.le_mem)
        (envCons_mem (hL.mem₃ hb P.P_mem P.le_mem) hm))
      (envCons_mem (M := {x | IsName P.P x}) ha (envCons_mem hl (hn β hβ P ho)))
    rw [ho] at hiff
    have hev := hiff.mp hf
    refine ⟨ha, hl, fun G hG ↦ ⟨(hev G hG).1, ?_⟩⟩
    refine (congrArg (R (M.extend P hG).carrier) ?_).mp (hev G hG).2
    funext i
    rcases i with _ | _ | i <;> rfl
  let S : CSIterSpec M κ := {
    κ_mem := hκ
    κ_ord := hoκ
    stageB := fun β p l ↦ insert ∅ (niceNamePool M.carrier p (A β p l))
    stageQP := A
    stageQle := L
    stageQone := fun _ _ _ ↦ ∅
    stageB_mem := fun _ _ _ hb hp hl ↦
      insert_mem (empty_mem _) (niceNamePool_mem hp (hA.mem₃ hb hp hl))
    stageQP_mem := fun _ _ _ ↦ hA.mem₃
    stageQle_mem := fun _ _ _ ↦ hL.mem₃
    stageQone_mem := fun _ _ _ _ _ _ ↦ empty_mem _
    stageB_def := .eq' (.var 3) hB
    stageQP_def := .eq' (.var 3) hA
    stageQle_def := .eq' (.var 3) hL
    stage_forced := by
      intro β hβ P ho
      obtain ⟨ha, hl, hw⟩ := works β hβ P ho
      obtain ⟨Q, h₁, h₂, h₃, h₄⟩ := ForcedPosetData.exists_of_names
        (hA.mem₃ (trans hκ hβ) P.P_mem P.le_mem) (hL.mem₃ (trans hκ hβ) P.P_mem P.le_mem)
        (empty_mem _) ha hl (isName_empty _) fun G hG ↦ by
          rw [val_empty]
          exact (hw G hG).1
      exact ⟨Q, h₄, h₁, h₂, h₃⟩ }
  refine ⟨S, fun β hβ P ho Q h₁ h₂ h₃ G hG ↦ ?_⟩
  rw [Q.eval_one hG, Q.eval_P hG, Q.eval_le hG, h₁, h₂, h₃]
  exact ⟨val_empty G, ((works β hβ P ho).2.2 G hG).2⟩

/-- To iterate a parameter-free construction, it suffices to prove existence in each
model, and uniform definability of the desired property of the carrier and order. -/
theorem exists_supplies {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hoκ : ZFSet.IsOrdinal κ)
    (hC : HasDefinableChoice M.carrier)
    {Φ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop}
    (hΦ : Uniform fun V _ ρ ↦ Φ V (ρ 0) (ρ 1))
    (h : ∀ N : CTM.{u}, ∃ Q : ForcingPoset N.carrier, Q.one = ∅ ∧ Φ N.carrier Q.P Q.le) :
    ∃ S : CSIterSpec M κ, ProperIteration.Supplies S fun N Q ↦ Q.one = ∅ ∧ Φ N.carrier Q.P Q.le :=
  exists_spec_of_property hκ hoκ hC hΦ (fun _ _ _ _ ↦ ∅) (fun _ ↦ .const (empty_mem _))
    (fun _ _ _ _ _ ↦ isName_empty _) (fun _ _ _ _ _ _ ↦ h _)

end Iterand

end TopologyByExample.Forcing
