/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Coordinate
public import TopologyByExample.Forcing.ProperIteration.Masters
public import TopologyByExample.Forcing.SequentialModels.PicFormula

/-!
# Paired masters protecting reflection

A single order can work for all reflection requirements, with the protecting
master chosen after the countable submodels and the requirement have been
specified. This admits a uniform first-order formulation for selecting iterands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open ProperIteration PPointLimit NamedOrder CanjarIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {T : ZFSet.{u}}

/-- Paired masters preserving an arbitrary instance of reflection. -/
def Protected (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ ⦃θ K L h⦄, IsoPair V θ K L h → Q.P ∈ K → apply h Q.P = Q.P → Q.le ∈ K →
    apply h Q.le = Q.le → ∀ δ ∈ V, ∀ A ∈ V, A ⊆ K → Reflects K δ A → ∀ p ∈ Q.P, p ∈ K →
      ∃ q, Q.Le q p ∧ (∀ D ∈ K, D ⊆ Q.P → Q.IsDense D →
        ∃ r ∈ D, r ∈ K ∧ Q.Le q r ∧ Q.Le q (apply h r)) ∧ Keeps Q K δ A q

theorem Protected.paired (h : Protected V Q) : HasPairedMasters V Q := by
  intro θ K L g H hp hpf hl hlf p hq hqK
  obtain ⟨q, hqp, hd, -⟩ :=
    h H hp hpf hl hlf _ (trans H.left.1 hp) _ (singleton_mem (trans H.left.1 hp))
    (fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hp)
    (fun _ _ h ↦ ⟨_, ZFSet.mem_singleton.mpr rfl, h⟩) p hq hqK
  exact ⟨q, hqp, hd⟩

theorem Protected.stable (h : Protected V Q) : Stable T Q := by
  intro θ K L g δ H _ hp hl hpf hlf h₁ he hT hr p hq hqK
  have hm : Model V θ K := ⟨H.mem, H.regular, H.large, H.left⟩
  have hd : δ ∈ V := he ▸ inter_mem H.left.1 aleph1In_mem
  obtain ⟨q, hqp, hD, hk⟩ := h H hp hpf hl hlf _ hd _ (ancestors_mem (hm.trans hT) hd)
    (fun _ h ↦ (ZFSet.mem_inter.mp (he.symm ▸ (mem_ancestors.mp h).1)).1) hr p hq hqK
  let F : Set ZFSet.{u} := {r | Q.Le q r ∧ Q.Le q (apply g r)}
  have hF (D) (hDK : D ∈ K) (hs : D ⊆ Q.P) (hd : Q.IsDense D) : ∃ p ∈ F, p ∈ D ∧ p ∈ K :=
    let ⟨r, h1, h2, h3, h4⟩ := hD D hDK hs hd
    ⟨r, ⟨h3, h4⟩, h1, h2⟩
  exact ⟨q, hqp, generic_of_filter hqp.mem_left hF fun _ h ↦ h.1,
    moves_of_filter H hp hl hlf hF (fun _ h ↦ h.1) (fun _ h ↦ h.2), hk⟩

/-- The bounded part of the formula, for a given pair and reflection requirement. -/
def ProtectsF (P le K L h δ A : ZFSet.{u}) : Prop :=
  A ⊆ K → Reflects K δ A → ∀ p ∈ P, p ∈ K → ∃ q ∈ P, ZFSet.pair q p ∈ le ∧
    (∀ D ∈ K, D ⊆ P → (∀ t ∈ P, ∃ d ∈ D, ZFSet.pair d t ∈ le) →
      ∃ r ∈ D, r ∈ K ∧ ZFSet.pair q r ∈ le ∧ ∃ s ∈ L, ZFSet.pair r s ∈ h ∧ ZFSet.pair q s ∈ le) ∧
    KeepsRaw P le K δ A q

/-- The formula for selecting a protecting order. -/
def ProtectedF (V : Set ZFSet.{u}) (P le : ZFSet.{u}) : Prop :=
  ForIsoF V fun _ K L h ↦ P ∈ K → ZFSet.pair P P ∈ h → le ∈ K → ZFSet.pair le le ∈ h →
    ∀ δ ∈ V, ∀ A ∈ V, ProtectsF P le K L h δ A

theorem pure_protectedF (P le : ℕ) :
    PureFormula fun V (ρ : ℕ → ZFSet.{u}) ↦ ProtectedF V (ρ P) (ρ le) := by
  refine pure_forIsoF (R := fun V ρ _ K L h ↦ ρ P ∈ K → ZFSet.pair (ρ P) (ρ P) ∈ h →
    ρ le ∈ K → ZFSet.pair (ρ le) (ρ le) ∈ h → ∀ δ ∈ V, ∀ A ∈ V,
      ProtectsF (ρ P) (ρ le) K L h δ A) ?_
  refine .imp ?_ (.imp ?_ (.imp ?_ (.imp ?_ (pure_all (pure_all ?_))))) <;> try pure_terms
  unfold ProtectsF Reflects KeepsRaw
  pure_terms

theorem protectedF_iff (Q : ForcingPoset V) : ProtectedF V Q.P Q.le ↔ Protected V Q := by
  constructor
  · intro hp θ K L h H hP hhP hl hhl δ hd A ha hs hr p hq hqK
    have hf := isFunction_of_isFunc H.iso.1.1.1
    have hdom := dom_eq_of_isFunc H.iso.1.1.1
    have h₁ := pair_apply_mem hf (hdom.symm ▸ hP)
    have h₂ := pair_apply_mem hf (hdom.symm ▸ hl)
    rw [hhP] at h₁
    rw [hhl] at h₂
    obtain ⟨q, -, hqp, hD, hk⟩ := ForIsoF.apply hp H hP hP h₁ hl h₂ _ hd _ ha hs hr _ hq hqK
    refine ⟨q, hqp, fun D hDk hs hd ↦ ?_, hk⟩
    obtain ⟨r, hrd, hrk, hqr, s, -, e, hqs⟩ := hD D hDk hs hd
    exact ⟨r, hrd, hrk, hqr, by rw [apply_eq_of_mem hf e]; exact hqs⟩
  · intro hp
    refine ForIsoF.of_iso fun θ K L h H hP hhP hl hhl δ hd A ha hs hr p hq hqK ↦ ?_
    have hf := isFunction_of_isFunc H.iso.1.1.1
    obtain ⟨q, hqp, hD, hk⟩ := hp H hP (apply_eq_of_mem hf hhP) hl (apply_eq_of_mem hf hhl)
      _ hd _ ha hs hr _ hq hqK
    refine ⟨q, hqp.mem_left, hqp, fun D hDk hs hd ↦ ?_, hk⟩
    obtain ⟨r, hrd, hrk, hqr, hqs⟩ := hD D hDk hs hd
    exact ⟨r, hrd, hrk, hqr, _, H.image hrk, pair_apply_mem hf
      ((dom_eq_of_isFunc H.iso.1.1.1).symm ▸ hrk), hqs⟩

end TopologyByExample.Forcing.MarkedTree
