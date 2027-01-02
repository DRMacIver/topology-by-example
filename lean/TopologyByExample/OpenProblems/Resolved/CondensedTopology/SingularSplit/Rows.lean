/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Colors
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Block
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
import TopologyByExample.Forcing.FormulaMeta.Combinators
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.Elements
public meta import TopologyByExample.Forcing.FormulaMeta.Attr

/-!
# Names for the tables of old supports and later compacta

One name supplies the earlier support families at every label. In the
larger extension, another name computes the families of countable closed
sets with one of those bounds on the old points.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.TraceFamily

open Forcing Forcing.TransitiveModel Forcing.FormulaMeta
open Forcing.TreePoset (Uniform)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I E C T S : ZFSet.{u}}
  {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- An operation on an earlier set, a parameter and a single label. -/
abbrev Op := ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
  ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}

/-- Evaluation at all labels. -/
def Rows (F : Op.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] (T I E C : ZFSet.{u}) : Prop :=
  IsFunction T ∧ dom T = I ∧ ∀ a ∈ I, apply T a = F V E C a

theorem Rows.func {F : Op.{u}} (h : Rows F V T I E C) : ZFSet.IsFunc I (ran T) T :=
  h.2.1 ▸ h.1.isFunc_dom_ran

theorem Rows.unique {F : Op.{u}} (h : Rows F V T I E C) (g : Rows F V S I E C) :
    T = S :=
  isFunc_ext h.func g.func fun a ha ↦ (h.2.2 a ha).trans (g.2.2 a ha).symm

theorem row_name (F : Op.{u})
    (hm : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ∀ E ∈ V, ∀ C ∈ V, ∀ a ∈ V, F V E C a ∈ V)
    (hd : Uniform.{u} fun V _ ρ ↦ ρ 3 = F V (ρ 0) (ρ 1) (ρ 2))
    (hu : Uniform.{u} fun V _ ρ ↦ Rows F V (ρ 0) (ρ 1) (ρ 2) (ρ 3))
    (hi : I ∈ M.carrier) (E C : P.Name) :
    ∃ T : P.Name, ∀ G, ∀ hg : IsGeneric P G,
      Rows F (M.extend P hg).carrier (T.eval hg) I (E.eval hg) (C.eval hg) := by
  have hex (V : Set ZFSet.{u}) [TransitiveModel V] {E C : ZFSet.{u}}
      (hI : I ∈ V) (he : E ∈ V) (hc : C ∈ V) : ∃ T ∈ V, Rows F V T I E C := by
    have h : DefinablePred V fun ρ ↦ ρ 3 = F V (ρ 0) (ρ 1) (ρ 2) :=
      uniform_toDefinablePred hd V
    have h' : Definable2 V fun a z ↦ z = F V E C a :=
      ((h.spec he).spec hc).of_iff fun _ _ ↦ Iff.rfl
    exact mkFuncIn_mem hI (fun a ha ↦ hm V _ he _ hc _ (trans hI ha)) h'
  let ρ : ℕ → P.Name := fun | 0 => P.checkName hi | 1 => E | _ => C
  have h0 {G} (hg : IsGeneric P G) : (ρ 0).eval hg = I := ForcingPoset.Name.eval_checkName hi hg
  obtain ⟨T, ht⟩ := P.witness ρ (fun V _ z e ↦ Rows F V z (e 0) (e 1) (e 2)) hu (by
    intro G hg
    change ∃ z ∈ _, Rows F _ z ((ρ 0).eval hg) (E.eval hg) (C.eval hg)
    rw [h0 hg]
    exact hex _ (subset_genericExtension P hg.one_mem hi) (E.mem_extend hg) (C.mem_extend hg))
  refine ⟨T, fun G hg ↦ ?_⟩
  have h := ht G hg
  change Rows F _ _ ((ρ 0).eval hg) (E.eval hg) (C.eval hg) at h
  rwa [h0 hg] at h

private def InAllowed (V : Set ZFSet.{u}) [TransitiveModel V] (E C a z : ZFSet.{u}) : Prop :=
  z ∈ allowed V E C a

private def InFamily (V : Set ZFSet.{u}) [TransitiveModel V] (E Y z : ZFSet.{u}) : Prop :=
  z ∈ family V E Y

private def EqAllowed (V : Set ZFSet.{u}) [TransitiveModel V] (E C a z : ZFSet.{u}) : Prop :=
  z = allowed V E C a

private def EqFamily (V : Set ZFSet.{u}) [TransitiveModel V] (E Y z : ZFSet.{u}) : Prop :=
  z = family V E Y

private theorem uniform_allowed_mem :
    Uniform.{u} fun V _ ρ ↦ InAllowed V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ρ 3 ∈ powersetIn V (ρ 0) ∧ Bounded V (ρ 1) (ρ 2) (ρ 3) := by
    uform_auto [uniform_bounded]
  exact h.of_iff fun _ _ _ _ ↦ by rw [InAllowed, allowed, ZFSet.mem_sep]

private theorem uniform_allowed : Uniform.{u} fun V _ ρ ↦ EqAllowed V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have h : Uniform.{u} fun V _ ρ ↦ ∀ z ∈ V, z ∈ ρ 3 ↔ InAllowed V (ρ 0) (ρ 1) (ρ 2) z := by
    uform_auto [uniform_allowed_mem]
  exact h.of_iff fun _ _ _ hρ ↦ (eq_iff_forall_mem (hρ 3)
    (allowed_mem (hρ 0) (hρ 1) (hρ 2))).symm

private theorem uniform_family : Uniform.{u} fun V _ ρ ↦ EqFamily V (ρ 0) (ρ 1) (ρ 2) := by
  have hm : Uniform.{u} fun V _ ρ ↦ InFamily V (ρ 0) (ρ 1) (ρ 2) := uniform_member
  have h : Uniform.{u} fun V _ ρ ↦ ∀ z ∈ V, z ∈ ρ 2 ↔ InFamily V (ρ 0) (ρ 1) z := by
    uform_auto [hm]
  exact h.of_iff fun _ _ _ hρ ↦ (eq_iff_forall_mem (hρ 2) (family_mem (hρ 0) (hρ 1))).symm

theorem allowed_name (hi : I ∈ M.carrier) (E C : P.Name) :
    ∃ T : P.Name, ∀ G, ∀ hg : IsGeneric P G,
      Rows allowed (M.extend P hg).carrier (T.eval hg) I (E.eval hg) (C.eval hg) := by
  refine row_name allowed (fun _ _ _ he _ hc _ ha ↦ allowed_mem he hc ha) uniform_allowed ?_ hi E C
  change Uniform fun V _ ρ ↦ IsFunction (ρ 0) ∧ dom (ρ 0) = ρ 1 ∧
    ∀ a ∈ ρ 1, EqAllowed V (ρ 2) (ρ 3) a (apply (ρ 0) a)
  uform_auto [uniform_allowed]

/-- A family using the old support table given by the second parameter. -/
def later (V : Set ZFSet.{u}) [TransitiveModel V] (E H a : ZFSet.{u}) : ZFSet.{u} :=
  family V E (apply H a)

theorem later_name (hi : I ∈ M.carrier) (E H : P.Name) :
    ∃ T : P.Name, ∀ G, ∀ hg : IsGeneric P G,
      Rows later (M.extend P hg).carrier (T.eval hg) I (E.eval hg) (H.eval hg) := by
  refine row_name later (fun _ _ _ he _ hh a _ ↦ family_mem he (Factor.entry_mem hh a))
    ?_ ?_ hi E H
  · change Uniform fun V _ ρ ↦ EqFamily V (ρ 0) (apply (ρ 1) (ρ 2)) (ρ 3)
    uform_auto [uniform_family]
  change Uniform fun V _ ρ ↦ IsFunction (ρ 0) ∧ dom (ρ 0) = ρ 1 ∧
    ∀ a ∈ ρ 1, EqFamily V (ρ 2) (apply (ρ 3) a) (apply (ρ 0) a)
  uform_auto [uniform_family]

theorem cantor_name (P : ForcingPoset M.carrier) :
    ∃ E : P.Name, ∀ G, ∀ hg : IsGeneric P G, E.eval hg = cantorRealsIn (M.extend P hg).carrier :=
  P.exists_nameOfTerm (fun _ ↦ P.genericName) (fun V _ _ ↦ cantorRealsIn V) Factor.term_reals

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.TraceFamily
