/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Language
public import TopologyByExample.Forcing.Capture.Mixed.Horizontal.Transport
public import TopologyByExample.Forcing.Capture.Mixed.Stages.Record
import TopologyByExample.Forcing.Capture.Frame.Formula.Operations
import TopologyByExample.Forcing.Capture.Iteration.Basic.Terms
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Names for sets which are defined in every extension

Suppose that every generic extension by `P` contains a set whose members are described by one
formula, the same for all extensions, with the values of fixed names as parameters. By the maximum
principle one name denotes this set in every extension (`exists_name_of_members`). In this way we
obtain names for a family of assignments relabelled by a bijection (`exists_relabelSet_name`) or
restricted to a set of the ground model (`exists_restrictFamily_name`), and for a table of forcing
orders (`exists_table_name`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CaptureFormula CaptureHorizontal CaptureStages
open CaptureIteration (internal_ext)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- If in every generic extension the members of the set `x G` are given by one uniform formula,
with the values of fixed names as parameters, then `x G` has a name. -/
theorem exists_name_of_members (ρ : ℕ → P.Name)
    {A : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hA : Uniform fun V _ ρ ↦ A V (ρ 0) (fun i ↦ ρ (i + 1)))
    (x : ∀ G, IsGeneric P G → ZFSet.{u}) (hx : ∀ G hG, x G hG ∈ (M.extend P hG).carrier)
    (h : ∀ G hG, ∀ z ∈ (M.extend P hG).carrier,
      z ∈ x G hG ↔ A (M.extend P hG).carrier z (fun i ↦ (ρ i).eval hG)) :
    ∃ τ : P.Name, ∀ G (hG : IsGeneric P G), τ.eval hG = x G hG := by
  have hR : Uniform.{u} fun V _ e ↦ ∀ z ∈ V, z ∈ e 0 ↔ A V z (fun i ↦ e (i + 1)) :=
    all ((mem (.var 0) (.var 1)).iff (hA.reindex fun | 0 => 0 | i + 1 => i + 2))
  obtain ⟨τ, hτ⟩ := P.witness ρ (fun V _ x e ↦ ∀ z ∈ V, z ∈ x ↔ A V z e) hR
    fun G hG ↦ ⟨_, hx G hG, h G hG⟩
  exact ⟨τ, fun G hG ↦ (internal_ext (V := (M.extend P hG).carrier) (τ.eval_mem hG)
    (hx G hG)).mpr fun z hz ↦ (hτ G hG z hz).trans (h G hG z hz).symm⟩

/-- Relabelling an assignment is uniformly definable. -/
theorem uniform_relabel : Uniform.{u} fun _ _ ρ ↦ ρ 0 = Bij.relabel (ρ 1) (ρ 2) := by
  refine by_members₂ (f := fun _ _ ↦ Bij.relabel) (fun V _ f hf s hs ↦ ?_) ?_
  · have hd := dom_mem hs
    exact pairSep_mem (by zfdef) (ran_mem hf) (ran_mem hs)
  have h : Uniform.{u} fun V _ ρ ↦ ∃ x ∈ V, ∃ y ∈ V, ∃ v ∈ V, ρ 0 = ZFSet.pair y v ∧
      ZFSet.pair x y ∈ ρ 1 ∧ ZFSet.pair x v ∈ ρ 2 := by uform
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  rw [Bij.relabel, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨x, -, y, -, v, -, he, h₁, h₂⟩
    exact ⟨y, mem_ran.mpr ⟨x, h₁⟩, v, mem_ran.mpr ⟨x, h₂⟩, he, x, mem_dom.mpr ⟨v, h₂⟩, h₁, h₂⟩
  · rintro ⟨y, hy, v, hv, he, x, hx, h₁, h₂⟩
    exact ⟨x, trans (dom_mem (hρ 2)) hx, y, trans (ran_mem (hρ 1)) hy,
      v, trans (ran_mem (hρ 2)) hv, he, h₁, h₂⟩

/-- Restricting a relation is uniformly definable. -/
theorem uniform_restrict : Uniform.{u} fun _ _ ρ ↦ ρ 0 = restrict (ρ 1) (ρ 2) := by
  refine by_members₂ (f := fun _ _ ↦ restrict) (fun V _ f hf s hs ↦ restrict_mem hf hs) ?_
  have h : Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ ρ 1 ∧ ∃ x ∈ ρ 2, ∃ y ∈ V, ρ 0 = ZFSet.pair x y := by
    uform
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  rw [mem_restrict]
  refine and_congr_right fun hz ↦ exists_congr fun x ↦ and_congr_right fun _ ↦
    exists_congr fun y ↦ and_iff_right_of_imp fun he ↦ ?_
  exact trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨x, he ▸ hz⟩)

/-- If `f` names a bijection in every extension, then the family named by `B`, relabelled by `f`,
has a name. -/
theorem exists_relabelSet_name (f B : P.Name)
    (h : ∀ G (hG : IsGeneric P G), ∃ D E, Bij (M.extend P hG).carrier D E (f.eval hG)) :
    ∃ τ : P.Name, ∀ G (hG : IsGeneric P G),
      τ.eval hG = Bij.relabelSet (f.eval hG) (B.eval hG) :=
  exists_name_of_members (fun | 0 => f | _ => B)
    (A := fun _ _ z ρ ↦ ∃ s ∈ ρ 1, z = Bij.relabel (ρ 0) s)
    (bex (.var 2) (uniform_relabel.reindex fun | 0 => 1 | 1 => 2 | _ => 0))
    (fun _ hG ↦ Bij.relabelSet (f.eval hG) (B.eval hG))
    (fun G hG ↦ let ⟨_, _, hb⟩ := h G hG; hb.relabelSet_mem (B.eval_mem hG))
    fun _ _ _ _ ↦ Bij.mem_relabelSet.trans (by simp only [eq_comm])

/-- The restriction of a named family of assignments to a set of the ground model has a name. -/
theorem exists_restrictFamily_name (B : P.Name) {E : ZFSet.{u}} (hE : E ∈ M.carrier) :
    ∃ τ : P.Name, ∀ G (hG : IsGeneric P G), τ.eval hG = restrictFamily (B.eval hG) E :=
  exists_name_of_members (fun | 0 => P.checkName hE | _ => B)
    (A := fun _ _ z ρ ↦ ∃ s ∈ ρ 1, z = restrict s (ρ 0))
    (bex (.var 2) (uniform_restrict.reindex fun | 0 => 1 | 1 => 0 | _ => 2))
    (fun _ hG ↦ restrictFamily (B.eval hG) E)
    (fun _ hG ↦ restrictFamily_mem (V := (M.extend P hG).carrier) (B.eval_mem hG)
      (subset_genericExtension P hG.one_mem hE))
    fun _ _ _ _ ↦ by simp only [mem_restrictFamily, ForcingPoset.Name.eval_checkName, eq_comm]

/-- A table assigns to every `i ∈ δ` the code of an order with largest element `∅`. If in every
generic extension the conditions of these orders are given by one uniform formula, and the pairs in
the order relations by another one, then the table has a name. -/
theorem exists_table_name {δ : ZFSet.{u}} (hδ : δ ∈ M.carrier) (ρ : ℕ → P.Name)
    {Φ Ψ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
      ZFSet.{u} → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hΦ : Uniform fun V _ ρ ↦ Φ V (ρ 0) (ρ 1) (fun i ↦ ρ (i + 2)))
    (hΨ : Uniform fun V _ ρ ↦ Ψ V (ρ 0) (ρ 1) (fun i ↦ ρ (i + 2)))
    (T : ∀ G, IsGeneric P G → ZFSet.{u}) (hT : ∀ G hG, T G hG ∈ (M.extend P hG).carrier)
    (h : ∀ G hG, ∃ Q : ∀ i ∈ δ, ForcingPoset (M.extend P hG).carrier,
      (∀ z, z ∈ T G hG ↔ ∃ i, ∃ hi : i ∈ δ, z = ZFSet.pair i (record (Q i hi))) ∧
      ∀ i hi, (Q i hi).one = ∅ ∧
        (∀ p ∈ (M.extend P hG).carrier, p ∈ (Q i hi).P ↔
          Φ (M.extend P hG).carrier i p (fun i ↦ (ρ i).eval hG)) ∧
        ∀ z ∈ (M.extend P hG).carrier, z ∈ (Q i hi).le ↔
          Ψ (M.extend P hG).carrier i z (fun i ↦ (ρ i).eval hG)) :
    ∃ τ : P.Name, ∀ G (hG : IsGeneric P G), τ.eval hG = T G hG := by
  refine exists_name_of_members (fun | 0 => P.checkName hδ | i + 1 => ρ i)
    (A := fun V _ z ρ ↦ ∃ i ∈ ρ 0, ∃ X ∈ V, ∃ L ∈ V, z = ZFSet.pair i (triple X L ∅) ∧
      (∀ p ∈ V, p ∈ X ↔ Φ V i p (fun i ↦ ρ (i + 1))) ∧
      ∀ w ∈ V, w ∈ L ↔ Ψ V i w (fun i ↦ ρ (i + 1))) ?_ T hT fun G hG z _ ↦ ?_
  · unfold triple
    refine bex (.var 1) (ex (ex (.and (by uform) (.and (all (.iff (by uform) ?_))
      (all (.iff (by uform) ?_))))))
    · exact hΦ.reindex fun | 0 => 3 | 1 => 0 | i + 2 => i + 6
    · exact hΨ.reindex fun | 0 => 3 | 1 => 0 | i + 2 => i + 6
  · obtain ⟨Q, hz, hQ⟩ := h G hG
    simp only [ForcingPoset.Name.eval_checkName]
    rw [hz]
    constructor
    · rintro ⟨i, hi, rfl⟩
      obtain ⟨h₁, h₂, h₃⟩ := hQ i hi
      exact ⟨i, hi, _, (Q i hi).P_mem, _, (Q i hi).le_mem, by rw [record, h₁], h₂, h₃⟩
    · rintro ⟨i, hi, X, hX, L, hL, rfl, h₂', h₃'⟩
      obtain ⟨h₁, h₂, h₃⟩ := hQ i hi
      refine ⟨i, hi, ?_⟩
      rw [record, h₁, (internal_ext hX (Q i hi).P_mem).mpr fun p hp ↦
          (h₂' p hp).trans (h₂ p hp).symm,
        (internal_ext hL (Q i hi).le_mem).mpr fun p hp ↦ (h₃' p hp).trans (h₃ p hp).symm]

end TopologyByExample.Forcing.CaptureSymmetry
