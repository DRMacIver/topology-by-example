/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Definability.Uniform
public import TopologyByExample.Forcing.ForestSystems.Forest
public import TopologyByExample.Forcing.ForestSystems.SystemPoset
import TopologyByExample.Forcing.ForestSystems.SystemCodes
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Uniform definitions of the forest system forcing

The formula codes natural numbers by their von Neumann ordinals. With this encoding the
system order is given by the same first-order formula in every transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces.ForestIterand

open TransitiveModel TreePoset FormulaMeta CaptureFormula

private theorem uniform_forestNodes : Uniform.{u} fun V _ ρ ↦ ρ 0 = forestNodes V := by
  have h : Uniform.{u} fun V _ ρ ↦ ∃ T ∈ V, IsBinarySouslinTreeIn V T ∧ ∃ x ∈ T,
      ρ 0 = ZFSet.pair T x ∧ ∃ n ∈ ZFSet.omega, ZFSet.pair n (zfNat 1) ∈ x := by
    uform_auto
  refine Uniform.eq_value (fun _ ↦ forestNodes_mem) (h.of_iff fun V _ ρ _ ↦ ?_)
  rw [mem_forestNodes]
  exact ⟨fun ⟨T, hTV, hT, x, hxT, he, hx⟩ ↦
    ⟨T, mem_trees.mpr ⟨hTV, hT⟩, x, ZFSet.mem_sep.mpr ⟨hxT, hx⟩, he⟩,
    fun ⟨T, hT, x, hx, he⟩ ↦ ⟨T, (mem_trees.mp hT).1, (mem_trees.mp hT).2, x,
      (ZFSet.mem_sep.mp hx).1, he, (ZFSet.mem_sep.mp hx).2⟩⟩

private theorem uniform_forestOrder : Uniform.{u} fun V _ ρ ↦ ρ 0 = forestOrder V := by
  refine Uniform.eq_value (fun _ ↦ forestOrder_mem)
    ((Uniform.subst (fun _ ↦ forestNodes_mem) uniform_forestNodes
      (.bounded (.bex 0 (.bex 1 ((PureDelta0.isPair 1 0 3).and (pureDelta0_nodeLe 1 0)))))).of_iff
      fun V _ ρ _ ↦ ?_)
  exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦
      (show ρ 0 = ZFSet.pair a b from he).symm ▸ mem_forestOrder.mpr ⟨ha, hb, h⟩,
    fun h ↦ by
      obtain ⟨a, ha, b, hb, he, h⟩ := ZFSet.mem_pairSep.mp h
      exact ⟨a, ha, b, hb, he, h⟩⟩

private def codedNode (p j E a : ZFSet.{u}) : Prop := ZFSet.pair j (ZFSet.pair E a) ∈ p

private theorem uniform_codedNode : Uniform.{u} fun _ _ ρ ↦
    codedNode (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold codedNode
  uform_auto

private theorem uniform_above : Uniform.{u} fun _ _ ρ ↦ Above (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Above
  uform_auto

private def codedNorm (V : Set ZFSet.{u}) [TransitiveModel V] (T R p n j E a : ZFSet.{u}) : Prop :=
  ∀ Y ∈ fin V T, ¬ HasInjectionIn V (insert n n) Y → ∃ E' ∈ V, ∃ a' ∈ V,
    codedNode p (insert j j) E' a' ∧ Above E a E' a' ∧
      ∀ x ∈ a', x ∉ E → ∀ y ∈ Y, ZFSet.pair x y ∉ R

private theorem uniform_memFin : Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ fin V (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦ ρ 0 ⊆ ρ 1 ∧ IsFiniteIn V (ρ 0) := by uform_auto
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  rw [fin, mem_finSubsetsIn (hρ 1)]
  exact ⟨fun h ↦ ⟨hρ 0, h⟩, And.right⟩

private theorem term_fin
    {t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : Term t) :
    Term fun V _ ρ ↦ fin V (t V ρ) := by
  have h : Term.{u} fun V _ ρ ↦ fin V (ρ 0) := by
    refine ⟨fun V _ ρ hρ ↦ fin_mem (hρ 0), ?_⟩
    have he : Uniform.{u} fun V _ ρ ↦ ∀ x ∈ V, x ∈ ρ 0 ↔ x ∈ fin V (ρ 1) := by
      have hm : Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ fin V (ρ 2) :=
        uniform_memFin.reindex (fun | 0 => 0 | _ => 2)
      exact CaptureFormula.all ((Uniform.bounded (PureDelta0.mem 0 1)).iff hm)
    refine he.of_iff fun V _ ρ hρ ↦ ?_
    exact ⟨fun h ↦ ZFSet.ext fun x ↦
      ⟨fun hx ↦ (h x (TransitiveModel.trans (hρ 0) hx)).mp hx,
        fun hx ↦ (h x (TransitiveModel.trans (fin_mem (hρ 1)) hx)).mpr hx⟩,
      fun h x _ ↦ by rw [h]⟩
  refine ⟨fun V _ ρ hρ ↦ fin_mem (ht.mem V ρ hρ), ?_⟩
  exact app₂ (R := fun V _ a b ↦ a = fin V b) h.graph (Term.var 0) ht.shift

private theorem uniform_codedNorm : Uniform.{u} fun V _ ρ ↦
    codedNorm V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  unfold codedNorm
  uform_auto [term_fin, uniform_codedNode, uniform_above]

private theorem codedNorm_nat {V : Set ZFSet.{u}} [TransitiveModel V] {T R p E a : ZFSet.{u}}
    (hT : T ∈ V) (hp : p ∈ V) (n j : ℕ) :
    codedNorm V T R p (zfNat n) (zfNat j) E a ↔ Norm T R p n j E a := by
  exact (norm_iff hT hp).symm

private theorem uniform_inDom : Uniform.{u} fun _ _ ρ ↦ InDom (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦ ∃ j ∈ ZFSet.omega, ∃ E ∈ V, ∃ a ∈ V,
      codedNode (ρ 0) j E a ∧ ρ 1 ∈ E := by
    uform_auto [uniform_codedNode]
  exact h.of_iff fun V _ ρ hρ ↦ exists_mem_omega.trans ⟨
    fun ⟨j, E, _, a, _, hn, hx⟩ ↦ ⟨j, E, a, hn, hx⟩,
    fun ⟨j, E, a, hn, hx⟩ ↦ ⟨j, E, (Nd.mem_model (hρ 0) hn).1, a,
      (Nd.mem_model (hρ 0) hn).2, hn, hx⟩⟩

private theorem uniform_memAmb : Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ amb V (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦ ∃ j ∈ ZFSet.omega, ∃ E ∈ V, ∃ a ∈ V,
      E ∈ fin V (ρ 1) ∧ a ∈ fin V (ρ 1) ∧ ρ 0 = ZFSet.pair j (ZFSet.pair E a) := by
    uform_auto [term_fin]
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  constructor
  · rintro ⟨j, hj, E, _, a, _, hE, ha, he⟩
    exact he.symm ▸ ZFSet.pair_mem_prod.mpr ⟨hj, ZFSet.pair_mem_prod.mpr ⟨hE, ha⟩⟩
  · intro hm
    obtain ⟨j, hj, z, hz, he⟩ := ZFSet.mem_prod.mp hm
    obtain ⟨E, hE, a, ha, rfl⟩ := ZFSet.mem_prod.mp hz
    have hF := fin_mem (hρ 1)
    exact ⟨j, hj, E, TransitiveModel.trans hF hE, a, TransitiveModel.trans hF ha, hE, ha, he⟩

private def codedSystem (V : Set ZFSet.{u}) [TransitiveModel V] (T R p : ZFSet.{u}) : Prop :=
  (∀ z ∈ p, z ∈ amb V T) ∧
    (∀ j ∈ ZFSet.omega, ∀ E ∈ V, ∀ a ∈ V, codedNode p j E a → a ⊆ E ∧
      (∀ x ∈ a, ∀ y ∈ a, ZFSet.pair x y ∈ R → x = y) ∧ codedNorm V T R p ∅ j E a) ∧
    (∃ E ∈ V, ∃ a ∈ V, codedNode p ∅ E a ∧
      ∀ E' ∈ V, ∀ a' ∈ V, codedNode p ∅ E' a' → E' = E ∧ a' = a) ∧
    (∀ j ∈ ZFSet.omega, ∃ L ∈ fin V (ZFSet.prod (fin V T) (fin V T)), ∀ E ∈ V, ∀ a ∈ V,
      codedNode p j E a → ZFSet.pair E a ∈ L) ∧
    (∀ j ∈ ZFSet.omega, ∀ E' ∈ V, ∀ a' ∈ V, codedNode p (insert j j) E' a' →
      ∃ E ∈ V, ∃ a ∈ V, codedNode p j E a ∧ Above E a E' a') ∧
    (∀ j ∈ ZFSet.omega, ∀ E ∈ V, ∀ a ∈ V, ∀ E' ∈ V, ∀ a' ∈ V,
      codedNode p j E a → codedNode p j E' a' →
      (∀ x ∈ E, x ∈ E' → (x ∈ a ↔ x ∈ a')) → E = E' ∧ a = a') ∧
    (∀ n ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ⊆ j →
      ∀ E ∈ V, ∀ a ∈ V, codedNode p j E a → codedNorm V T R p n j E a) ∧
    (∀ x ∈ T, InDom p x →
      ∃ i ∈ ZFSet.omega, ∀ E ∈ V, ∀ a ∈ V, codedNode p i E a → x ∈ E) ∧
    ∀ x ∈ T, ∀ y ∈ T, InDom p x → ZFSet.pair y x ∈ R → InDom p y

private theorem uniform_isSys : Uniform.{u} fun _ _ ρ ↦ IsSys (ρ 0) (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun V _ ρ ↦ codedSystem V (ρ 0) (ρ 1) (ρ 2) := by
    unfold codedSystem
    uform_auto [uniform_memAmb, term_fin, uniform_codedNorm, uniform_codedNode,
      uniform_above, uniform_inDom]
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  have hzero (j : ℕ) (E a : ZFSet.{u}) :
      codedNorm V (ρ 0) (ρ 1) (ρ 2) ∅ (zfNat j) E a ↔ Norm (ρ 0) (ρ 1) (ρ 2) 0 j E a :=
    codedNorm_nat (hρ 0) (hρ 2) 0 j
  have hsub : (∀ z ∈ ρ 2, z ∈ amb V (ρ 0)) ↔ ρ 2 ⊆ amb V (ρ 0) :=
    ⟨fun h _ hz ↦ h _ hz, fun h _ hz ↦ h hz⟩
  simpa only [codedSystem, hsub, forall_mem_omega, exists_mem_omega, zfNat_subset_iff,
    codedNorm_nat (hρ 0) (hρ 2), hzero, codedNode, Nd, zfNat] using
    (isSys_iff (R := ρ 1) (hρ 0) (hρ 2)).symm

private theorem uniform_below : Uniform.{u} fun _ _ ρ ↦ Below (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦ (∀ x ∈ V, InDom (ρ 1) x → InDom (ρ 0) x) ∧
      ∀ j ∈ ZFSet.omega, ∀ E ∈ V, ∀ a ∈ V, codedNode (ρ 0) j E a →
        ∃ i ∈ ZFSet.omega, ∃ F ∈ V, ∃ b ∈ V, codedNode (ρ 1) i F b ∧ F ⊆ E ∧
          (∀ x ∈ E, InDom (ρ 1) x → x ∈ F) ∧
          ∀ x ∈ V, InDom (ρ 1) x → (x ∈ a ↔ x ∈ b) := by
    uform_auto [uniform_inDom, uniform_codedNode]
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  simp only [forall_mem_omega, exists_mem_omega, codedNode]
  have hd {p x} (hp : p ∈ V) (hx : InDom p x) : x ∈ V := by
    obtain ⟨j, E, a, hn, hx⟩ := hx
    exact TransitiveModel.trans (hn.mem_model hp).1 hx
  refine ⟨fun h ↦ ⟨fun x hx ↦ h.1 x (hd (hρ 1) hx) hx, fun j E a hn ↦ ?_⟩,
    fun h ↦ ⟨fun x _ ↦ h.1 x, fun j E _ a _ hn ↦ ?_⟩⟩
  · obtain ⟨i, F, -, b, -, hF, h₁, h₂, h₃⟩ :=
      h.2 j E (Nd.mem_model (hρ 0) hn).1 a (Nd.mem_model (hρ 0) hn).2 hn
    exact ⟨i, F, b, hF, h₁, h₂, fun x hx ↦ h₃ x (hd (hρ 1) hx) hx⟩
  · obtain ⟨i, F, b, hf, h₁, h₂, h₃⟩ := h.2 j E a hn
    obtain ⟨hF, hb⟩ := Nd.mem_model (hρ 1) hf
    exact ⟨i, F, hF, b, hb, hf, h₁, h₂, fun x _ ↦ h₃ x⟩

/-- The order on forest systems is given by one formula in every transitive model. -/
theorem uniform_forest_le : Uniform.{u} fun V _ ρ ↦
    (sysPoset (forestNodes_mem (V := V)) forestOrder_mem).Le (ρ 0) (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ∃ T ∈ V, T = forestNodes V ∧ ∃ R ∈ V, R = forestOrder V ∧
        IsSys T R (ρ 0) ∧ IsSys T R (ρ 1) ∧ Below (ρ 0) (ρ 1) := by
    uform_auto [uniform_forestNodes, uniform_forestOrder, uniform_isSys, uniform_below]
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  rw [sysPoset_le]
  simp only [mem_conds forestNodes_mem, hρ 0, hρ 1, true_and]
  exact ⟨fun ⟨_, _, rfl, _, _, rfl, h⟩ ↦ h,
    fun h ↦ ⟨_, forestNodes_mem, rfl, _, forestOrder_mem, rfl, h⟩⟩

/-- The largest system is given by one formula in every transitive model. -/
theorem uniform_oneSys : Uniform.{u} fun _ _ ρ ↦ ρ 0 = oneSys := by
  unfold oneSys
  uform_auto

end TopologyByExample.Forcing.CompactLSpaces.ForestIterand
