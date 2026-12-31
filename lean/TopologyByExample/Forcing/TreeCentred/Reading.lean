/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.SeparateName
public import TopologyByExample.Forcing.Boolean.Trace
public import TopologyByExample.Forcing.TreeCentred.Limit
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Deciding ground labels on an unbounded set

Given a generic filter containing unboundedly many members of a family, suppose
each of these comes with a label in some ground set. Choose an unbounded set
and a family of conditions deciding the labels, all in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel TreePoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {X Y : ZFSet.{u}}

/-- Read membership in a named binary relation by a table of conditions. -/
theorem exists_reads (hX : X ∈ M.carrier) (hY : Y ∈ M.carrier) (R : P.Name) :
    ∃ A ∈ M.carrier, ∀ G, ∀ hG : IsGeneric P G, ∀ x ∈ X, ∀ y ∈ Y,
      Reads A G x y ↔ ZFSet.pair x y ∈ R.eval hG := by
  obtain ⟨A, hA, he⟩ := P.exists_readRelation_of_name (prod_mem hX hY) R.mem R.isName
  refine ⟨A, hA, fun G hG x hx y hy ↦ ?_⟩
  have hv := ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  have hh : ZFSet.pair x y ∈ P.readRelation G (ZFSet.prod X Y) A ↔ Reads A G x y :=
    (ForcingPoset.mem_readRelation hG.subset).trans (and_iff_right hv)
  rw [← hh, he G hG, ZFSet.mem_inter, and_iff_right hv]
  rfl

/-- Read a definable binary relation with a named parameter. -/
theorem exists_reads_of_uniform (hX : X ∈ M.carrier) (hY : Y ∈ M.carrier) (Z : P.Name)
    {Φ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hΦ : Uniform fun V _ ρ ↦ Φ V (ρ 0) (ρ 1) (ρ 2)) :
    ∃ A ∈ M.carrier, ∀ G, ∀ hG : IsGeneric P G, ∀ x ∈ X, ∀ y ∈ Y,
      Reads A G x y ↔ Φ (M.extend P hG).carrier (Z.eval hG) x y := by
  have hd : Uniform.{u} fun V _ ρ ↦ ∃ x ∈ V, ∃ y ∈ V,
      ρ 0 = ZFSet.pair x y ∧ Φ V (ρ 1) x y := by uform_auto [hΦ]
  let R := (P.checkName (prod_mem hX hY)).separate (fun _ ↦ Z) hd
  obtain ⟨A, hA, he⟩ := exists_reads hX hY R
  refine ⟨A, hA, fun G hG x hx y hy ↦ ?_⟩
  rw [he G hG x hx y hy]
  have hm : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension P hG.one_mem
  simp only [R, forcing_simps, envCons_zero, envCons_succ, ZFSet.mem_sep,
    and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩), ZFSet.pair_inj]
  constructor
  · rintro ⟨a, _, b, _, ⟨rfl, rfl⟩, h⟩
    exact h
  exact fun h ↦ ⟨x, hm (trans hX hx), y, hm (trans hY hy), ⟨rfl, rfl⟩, h⟩

local notation "O" => aleph1In M.carrier

/-- Decide one label per index of an unbounded subfamily. The stronger conditions
can all be taken below any specified member of the filter. -/
theorem exists_decided_family {I q s A p : ZFSet.{u}} (hI : I ∈ M.carrier) (hio : I ⊆ O)
    (hq : q ∈ M.carrier) (hs : s ∈ M.carrier) (hX : X ∈ M.carrier) (hA : A ∈ M.carrier)
    {G} (hG : IsGeneric P G) (hp : p ∈ G)
    (live : ∀ γ ∈ O, ∃ i ∈ I, γ ∈ i ∧ apply q i ∈ G ∧ ∃ x ∈ X, Reads A G (apply s i) x) :
    ∃ J ∈ M.carrier, J ⊆ I ∧ IsCofinalAleph1In M.carrier J ∧
      ∃ r ∈ M.carrier, ZFSet.IsFunc O P.P r ∧ ∃ f ∈ M.carrier, ZFSet.IsFunc O X f ∧
        ∀ i ∈ J, ∀ K, IsGeneric P K → apply r i ∈ K →
          p ∈ K ∧ apply q i ∈ K ∧ Reads A K (apply s i) (apply f i) := by
  have hP := P.P_mem
  have hl := P.le_mem
  have hpm := trans hP (hG.subset hp)
  let L (i r x : ZFSet.{u}) := ZFSet.pair r p ∈ P.le ∧ ZFSet.pair r (apply q i) ∈ P.le ∧
    ∃ t ∈ P.P, ZFSet.pair r t ∈ P.le ∧ ZFSet.pair t (ZFSet.pair (apply s i) x) ∈ A
  have hL : Definable3 M.carrier L := by unfold L; zfdef
  let J := ZFSet.sep (fun i ↦ ∃ r ∈ P.P, ∃ x ∈ X, L i r x) I
  have hj : J ∈ M.carrier := sep_mem_of_definable (by zfdef [hL]) hI
  have hji : J ⊆ I := ZFSet.sep_subset
  have hju : IsCofinalAleph1In M.carrier J := by
    intro γ hγ
    obtain ⟨i, hi, hγi, hq, x, hx, t, ht, ha⟩ := live γ hγ
    obtain ⟨b, hb, hbp, hbq⟩ := hG.directed hp hq
    obtain ⟨r, hr, hrb, hrt⟩ := hG.directed hb ht
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hi, r, hG.subset hr, x, hx, hrb.trans hbp, hrb.trans hbq,
      t, hG.subset ht, hrt, ha⟩, hγi⟩
  obtain ⟨r, hr, hrf, hre⟩ := exists_selector_of_definable aleph1In_mem hP
    (P := fun i r ↦ i ∈ J → ∃ x ∈ X, L i r x) (by zfdef [hL]) fun i _ ↦ by
      by_cases hi : i ∈ J
      · obtain ⟨r, hr, hx⟩ := (ZFSet.mem_sep.mp hi).2
        exact ⟨r, hr, fun _ ↦ hx⟩
      exact ⟨_, P.one_mem_P, fun h ↦ (hi h).elim⟩
  obtain ⟨-, -, -, -, x, hx, -⟩ := live _ (omega_subset_aleph1In ZFSet.omega_zero)
  obtain ⟨f, hf, hff, hfe⟩ := exists_selector_of_definable aleph1In_mem hX
    (P := fun i x ↦ i ∈ J → L i (apply r i) x) (by zfdef [hL]) fun i h ↦ by
      by_cases hi : i ∈ J
      · obtain ⟨x, hx, h⟩ := hre _ h hi
        exact ⟨x, hx, fun _ ↦ h⟩
      exact ⟨x, hx, fun h ↦ (hi h).elim⟩
  refine ⟨J, hj, hji, hju, r, hr, hrf, f, hf, hff, fun i hi K hK hrK ↦ ?_⟩
  obtain ⟨h1, h2, t, ht, h3, h4⟩ := hfe _ (hio (hji hi)) hi
  exact ⟨hK.upward hrK (hG.subset hp) h1,
    hK.upward hrK (ForcingPoset.Le.mem_right (poset := P) h2) h2, t, hK.upward hrK ht h3, h4⟩

assert_standard_axioms exists_reads_of_uniform
assert_standard_axioms exists_decided_family

end TopologyByExample.Forcing.PnRows
