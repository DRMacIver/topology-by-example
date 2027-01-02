/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Pool
public import TopologyByExample.Forcing.Boolean.Language
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Block
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
import TopologyByExample.Forcing.FormulaMeta.Combinators
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Model.Elements
public meta import TopologyByExample.Forcing.FormulaMeta.Attr

/-!
# Naming the array of promise forcings

Both the conditions and the order of the finite-support product are
first-order in the label set and the table of allowed promises.
Consequently a name for the table suffices to name the iterand.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Factor

open Forcing Forcing.TransitiveModel Forcing.FormulaMeta
open Forcing.TreePoset (Uniform)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I T Y p q z : ZFSet.{u}}

/-- Membership in one factor. -/
def Allowed (V : Set ZFSet.{u}) [TransitiveModel V] (X x : ZFSet.{u}) : Prop :=
  x ∈ conditions V X

private theorem uniform_allowed : Uniform.{u} fun V _ ρ ↦ Allowed V (ρ 0) (ρ 1) :=
  uniform_cond

/-- Intrinsic description of conditions, without a common bound for all factors. -/
def Legal (V : Set ZFSet.{u}) [TransitiveModel V] (I T p : ZFSet.{u}) : Prop :=
  IsFiniteIn V p ∧ IsFunction p ∧
    ∀ i ∈ dom p, i ∈ I ∧ Allowed V (apply T i) (apply p i)

/-- Membership of an ordered pair in the order relation. -/
def OrderEntry (V : Set ZFSet.{u}) [TransitiveModel V] (I T z : ZFSet.{u}) : Prop :=
  ∃ p ∈ V, ∃ q ∈ V, z = ZFSet.pair p q ∧ Legal V I T p ∧ Legal V I T q ∧
    ∀ i ∈ dom q, i ∈ dom p ∧ Stronger V (apply T i) (apply p i) (apply q i)

private theorem uniform_legal : Uniform.{u} fun V _ ρ ↦ Legal V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Legal
  uform_auto [uniform_allowed]

private theorem uniform_entry : Uniform.{u} fun V _ ρ ↦ OrderEntry V (ρ 0) (ρ 1) (ρ 2) := by
  unfold OrderEntry
  uform_auto [uniform_legal, uniform_le]

theorem legal_iff (hI : I ∈ V) (hT : T ∈ V) (hf : ZFSet.IsFunc I Y T) :
    Legal V I T p ↔ p ∈ (array hI hT hf).product.P := by
  let F := array hI hT hf
  rw [F.mem_iff]
  have hB := prod_mem F.memI F.memB
  constructor
  · rintro ⟨hfin, hp, ha⟩
    refine ⟨(mem_finPartialFunsIn_iff F.memI F.memB).2
      ⟨mem_finSubsetsIn_of_finite hB hfin.finite ?_, hp⟩, ha⟩
    intro z hz
    obtain ⟨i, x, rfl⟩ := hp.1 _ hz
    obtain ⟨hi, hx⟩ := ha i (mem_dom.2 ⟨_, hz⟩)
    rw [← apply_eq_of_mem hp hz]
    exact ZFSet.pair_mem_prod.2 ⟨hi, F.bounded i hi hx⟩
  rintro ⟨hp, ha⟩
  obtain ⟨ht, hf⟩ := (mem_finPartialFunsIn_iff F.memI F.memB).1 hp
  exact ⟨((mem_finSubsetsIn hB).1 ht).2.2, hf, ha⟩

theorem entry_iff (hI : I ∈ V) (hT : T ∈ V) (hf : ZFSet.IsFunc I Y T) :
    OrderEntry V I T z ↔ z ∈ (array hI hT hf).product.le := by
  let F := array hI hT hf
  constructor
  · rintro ⟨p, _, q, _, rfl, hp, hq, he⟩
    have hp' := (legal_iff hI hT hf).1 hp
    have hq' := (legal_iff hI hT hf).1 hq
    refine F.le_iff.2 ⟨hp', hq', fun i hi ↦ ?_⟩
    obtain ⟨hd, hs⟩ := he i hi
    exact ⟨hd, (F.at_label hq' hi).1, ForcingPoset.mem_relation.2
      ⟨(F.at_label hp' hd).2, (F.at_label hq' hi).2, hs⟩⟩
  intro hz
  obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.1 (F.product.le_subset hz)
  refine ⟨p, trans F.product.P_mem hp, q, trans F.product.P_mem hq, rfl,
    (legal_iff hI hT hf).2 hp, (legal_iff hI hT hf).2 hq, fun i hi ↦ ?_⟩
  obtain ⟨hd, _, hs⟩ := (F.le_iff.1 hz).2.2 i hi
  exact ⟨hd, (ForcingPoset.mem_relation.1 hs).2.2⟩

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- A fixed table domain suffices for a uniform name for the array. -/
theorem exists_names (hI : I ∈ M.carrier) (T : P.Name)
    (hf : ∀ G, ∀ hg : IsGeneric P G, ∃ Y, ZFSet.IsFunc I Y (T.eval hg)) :
    ∃ C L : P.Name, ∀ G, ∀ hg : IsGeneric P G, ∀ {Y}, ∀ he : ZFSet.IsFunc I Y (T.eval hg),
      let F := array (show I ∈ (M.extend P hg).carrier from subset_genericExtension P hg.one_mem hI)
        (T.eval_mem hg) he
      C.eval hg = F.product.P ∧ L.eval hg = F.product.le := by
  let ρ : ℕ → P.Name := fun | 0 => P.checkName hI | _ + 1 => T
  let H (V : Set ZFSet.{u}) [TransitiveModel V] (c : ZFSet.{u}) (e : ℕ → ZFSet.{u}) :=
    ∀ z ∈ V, z ∈ c ↔ Legal V (e 0) (e 1) z
  let K (V : Set ZFSet.{u}) [TransitiveModel V] (l : ZFSet.{u}) (e : ℕ → ZFSet.{u}) :=
    ∀ z ∈ V, z ∈ l ↔ OrderEntry V (e 0) (e 1) z
  have hu : Uniform fun V _ e ↦ H V (e 0) (fun i ↦ e (i + 1)) := by
    unfold H
    uform_auto [uniform_legal]
  have hv : Uniform fun V _ e ↦ K V (e 0) (fun i ↦ e (i + 1)) := by
    unfold K
    uform_auto [uniform_entry]
  have hi {G} (hg : IsGeneric P G) : I ∈ (M.extend P hg).carrier :=
    subset_genericExtension P hg.one_mem hI
  obtain ⟨C, hc⟩ := P.witness ρ H hu (by
    intro G hg
    obtain ⟨Y, he⟩ := hf G hg
    refine ⟨_, (array (hi hg) (T.eval_mem hg) he).product.P_mem, fun z _ ↦ ?_⟩
    change _ ↔ Legal _ ((P.checkName hI).eval hg) (T.eval hg) z
    rw [ForcingPoset.Name.eval_checkName]
    exact (legal_iff (hi hg) (T.eval_mem hg) he).symm)
  obtain ⟨L, hl⟩ := P.witness ρ K hv (by
    intro G hg
    obtain ⟨Y, he⟩ := hf G hg
    refine ⟨_, (array (hi hg) (T.eval_mem hg) he).product.le_mem, fun z _ ↦ ?_⟩
    change _ ↔ OrderEntry _ ((P.checkName hI).eval hg) (T.eval hg) z
    rw [ForcingPoset.Name.eval_checkName]
    exact (entry_iff (hi hg) (T.eval_mem hg) he).symm)
  refine ⟨C, L, fun G hg Y he ↦ ?_⟩
  let F := array (hi hg) (T.eval_mem hg) he
  constructor
  · refine (eq_iff_forall_mem (C.mem_extend hg) F.product.P_mem).2 fun z hz ↦ ?_
    have h := hc G hg z hz
    change _ ↔ Legal _ ((P.checkName hI).eval hg) (T.eval hg) z at h
    rw [ForcingPoset.Name.eval_checkName] at h
    exact h.trans (legal_iff (hi hg) (T.eval_mem hg) he)
  refine (eq_iff_forall_mem (L.mem_extend hg) F.product.le_mem).2 fun z hz ↦ ?_
  have h := hl G hg z hz
  change _ ↔ OrderEntry _ ((P.checkName hI).eval hg) (T.eval hg) z at h
  rw [ForcingPoset.Name.eval_checkName] at h
  exact h.trans (entry_iff (hi hg) (T.eval_mem hg) he)

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Factor
