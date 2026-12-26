/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reading.Enumeration

/-!
# Internal recognition of a table of names

The two-dimensional table used by a recursion must be recognizable
in the ground model. The predicate below takes the condition set and
the ordering as parameters. Its top element is fixed when proving
definability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel


variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {o D I X : ZFSet.{u}}

theorem rowFormula : TreePoset.Uniform.{u} fun _ _ e ↦
    e 0 = apply (e 1) (e 2) := by uform_auto

/-- The first name evaluates to the row of the second name at a ground index. -/
def RowCode (V : Set ZFSet.{u}) (o A L W d y : ZFSet.{u}) : Prop :=
  rowFormula.Forced V A L o (envCons y (envCons W fun _ ↦ check o d))

theorem rowCode_def (ho : o ∈ V) :
    DefinablePred V fun ρ ↦ RowCode V o (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) :=
  rowFormula.forced_def (.var 0) (.var 1) (.const ho)
    (.cons (.var 4) (.cons (.var 2) (.last (FormulaMeta.defTerm_check ho (.var 3)))))

theorem rowCode_iff (W σ : P.Name) {d} (hd : d ∈ M.carrier) :
    RowCode M.carrier P.one P.P P.le W.code d σ.code ↔
      ∀ G, ∀ hg : IsGeneric P G, ∀ x ∈ (M.extend P hg).carrier,
        x ∈ σ.eval hg ↔ W.row G hg d x := by
  let e := envCons σ.code (envCons W.code fun _ ↦ check P.one d)
  have hm : ∀ n, e n ∈ M.carrier := by
    rintro (_ | _ | _)
    exacts [σ.mem, W.mem, check_mem P.one_mem hd]
  have hn : ∀ n, IsName P.P (e n) := by
    rintro (_ | _ | _)
    exacts [σ.isName, W.isName, isName_check P.one_mem_P d]
  refine (rowFormula.forced_top_iff hm hn).trans (forall₂_congr fun G hg ↦ ?_)
  change σ.eval hg = apply (W.eval hg) (val G (check P.one d)) ↔ _
  rw [val_check hg.one_mem]
  have ha := apply_mem (W.mem_extend hg)
    (show d ∈ (M.extend P hg).carrier from subset_genericExtension _ hg.one_mem hd)
  unfold Name.row
  exact ⟨fun e _ _ ↦ e ▸ Iff.rfl, fun h ↦ ZFSet.ext fun _ ↦
    ⟨fun hx ↦ (h _ (trans (σ.mem_extend hg) hx)).mp hx, fun hx ↦ (h _ (trans ha hx)).mpr hx⟩⟩

/-- Definable relation between a name for a family and an enumerating table. -/
def TableCode (V : Set ZFSet.{u}) (o A L W D I X : ZFSet.{u}) : Prop :=
  ∀ d ∈ D, ∃ y ∈ V, ∃ T ∈ V, IsName A y ∧ RowCode V o A L W d y ∧
    CatalogCode V A L o y I T ∧ ∀ i ∈ I, apply X (ZFSet.pair d i) = apply T i

theorem tableCode_def (ho : o ∈ V) :
    DefinablePred V fun ρ ↦ TableCode V o (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  have hn : Definable2 V IsName := DefinablePred.isName 0 1
  have ha : Definable3 V fun y f i ↦ y = apply f i :=
    DefinablePred.eq' (.var 0) (FormulaMeta.defTerm_apply (.var 1) (.var 2))
  have hm : ∀ f ∈ V, ∀ i ∈ V, apply f i ∈ V := fun _ h _ hi ↦ apply_mem h hi
  unfold TableCode
  zfdef [hn, ha, hm]
  all_goals
    first
    | zfapp (rowCode_def ho)
    | zfapp (catalogCode_def (V := V))
  all_goals zfdef

theorem tableCode_iff (W : P.Name) (hd : D ∈ M.carrier) (hi : I ∈ M.carrier)
    (hx : X ∈ M.carrier) :
    TableCode M.carrier P.one P.P P.le W.code D I X ↔ P.NameTable D I X W.row := by
  constructor
  · intro h
    refine ⟨hd, hi, hx, fun d h' ↦ ?_⟩
    obtain ⟨y, hy, T, ht, hn, hr, hc, e⟩ := h d h'
    let σ : P.Name := ⟨y, hy, hn⟩
    exact ⟨σ, T, ⟨hi, ht, hc⟩, e, (rowCode_iff W σ (trans hd h')).mp hr⟩
  intro h d h'
  obtain ⟨σ, T, hc, e, hr⟩ := h.rows d h'
  exact ⟨σ.code, σ.mem, T, hc.mem, σ.isName, (rowCode_iff W σ (trans hd h')).mpr hr,
    hc.covers, e⟩

end TopologyByExample.Forcing.ForcingPoset
