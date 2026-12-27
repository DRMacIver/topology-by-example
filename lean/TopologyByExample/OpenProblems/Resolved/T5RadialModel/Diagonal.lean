/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Columns
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Below
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Examples.NSVGammaNDefs

/-!
# Diagonal bounds for the orthogonal ideal of a table

A function dominating the bounds for each column lets us delete a finite
part of each row so that their union still meets all columns finitely.
This is the diagonal argument used with the P-ideal forcing of Eisworth,
Nyikos and Shelah, *Gently killing S-spaces*.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Columns

open TransitiveModel StageReflection CohenSymmetry

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {κ T γ R c i g : ZFSet.{u}}

/-- The rows of a countable relation on a fixed countable ordinal are
individually orthogonal to the columns. -/
def Rows (κ T γ R : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ i ∈ κ, Set.Finite {x | x ∈ γ ∧ ZFSet.pair n x ∈ R ∧ ZFSet.pair i x ∈ T}

/-- Each list of orthogonal rows on a bounded domain has a common
modulo-finite upper bound on that same domain. -/
def Diagonal (V : Set ZFSet.{u}) (κ T : ZFSet.{u}) : Prop :=
  ∀ γ ∈ κ, ∀ R ∈ V, R ⊆ ZFSet.prod ZFSet.omega γ → Rows κ T γ R →
    ∃ B ∈ V, B ⊆ γ ∧ Avoid κ T B ∧ ∀ n ∈ ZFSet.omega,
      Set.Finite {x | x ∈ γ ∧ ZFSet.pair n x ∈ R ∧ x ∉ B}

private theorem bound_finite {s : Set ZFSet.{u}} (hs : s.Finite)
    (hw : ∀ x ∈ s, x ∈ ZFSet.omega) :
    ∃ n ∈ ZFSet.omega, ∀ x ∈ s, x ∈ n := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨_, ZFSet.omega_zero, fun _ h ↦ h.elim⟩
  | @insert x s _ _ ih =>
    have hx := hw x (Set.mem_insert x s)
    obtain ⟨m, hm, hh⟩ := ih (fun y hy ↦ hw y (Set.mem_insert_of_mem _ hy))
    rcases (isOrdinal_omega.mem hx).subset_total (isOrdinal_omega.mem hm) with h | h
    · refine ⟨_, ZFSet.omega_succ hm, fun y hy ↦ ?_⟩
      rcases Set.mem_insert_iff.mp hy with rfl | hy
      · exact ZFSet.mem_insert_iff.mpr
          (((isOrdinal_omega.mem hx).subset_iff_eq_or_mem (isOrdinal_omega.mem hm)).mp h)
      exact ZFSet.mem_insert_of_mem _ (hh _ hy)
    refine ⟨_, ZFSet.omega_succ hx, fun y hy ↦ ?_⟩
    rcases Set.mem_insert_iff.mp hy with rfl | hy
    · exact ZFSet.mem_insert _ _
    exact ZFSet.mem_insert_of_mem _ (h (hh _ hy))

private theorem finite_nat {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
    Set.Finite {i | i ∈ n} := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  exact finite_out (isFiniteIn_zfNat (M := Set.univ) k)

private theorem column_bound (ht : T ∈ V) (hr : R ∈ V) (hγ : γ ∈ V)
    (hc : c ∈ V) (hf : ZFSet.IsFunc γ ZFSet.omega c)
    (hk : κ ∈ V) (hs : Rows κ T γ R) (hi : i ∈ κ) :
    ∃ f ∈ omegaFunsIn V, ∀ n ∈ ZFSet.omega, ∀ x ∈ γ,
      ZFSet.pair n x ∈ R → ZFSet.pair i x ∈ T → apply c x ∈ apply f n := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hiv := trans hk hi
  let D (n m : ZFSet.{u}) := ∀ x ∈ γ, ZFSet.pair n x ∈ R → ZFSet.pair i x ∈ T →
    ∃ k ∈ m, ZFSet.pair x k ∈ c
  obtain ⟨f, hfm, hff, hfs⟩ := exists_selector_of_definable hw hw (P := D)
    (by unfold D; zfdef) fun n hn ↦ by
      obtain ⟨m, hm, hb⟩ := bound_finite ((hs n hn i hi).image (apply c)) (by
        rintro _ ⟨x, hx, rfl⟩
        exact apply_mem_codomain hf hx.1)
      exact ⟨_, hm, fun x hx hx' hx'' ↦
        ⟨_, hb _ ⟨x, ⟨hx, hx', hx''⟩, rfl⟩, edge hf hx⟩⟩
  refine ⟨f, mem_omegaFunsIn.mpr ⟨hfm, hff⟩, fun n hn x hx hxr hxt ↦ ?_⟩
  obtain ⟨k, hk, he⟩ := hfs n hn x hx hxr hxt
  rwa [apply_eq_of_mem (isFunction_of_isFunc hf) he]

/-- The diagonal bound, with the input relation and its coding injection in the
earlier model and the dominating function in the later one. -/
theorem diagonal_bound (hvw : V ⊆ W) (ht : T ∈ V) (hr : R ∈ V) (hγ : γ ∈ V)
    (hc : c ∈ V) (hi : IsInjection γ ZFSet.omega c) (hk : κ ∈ V) (hs : Rows κ T γ R)
    (hg : g ∈ omegaFunsIn W) (hd : ∀ f ∈ omegaFunsIn V, EventuallyLe f g) :
    ∃ B ∈ W, B ⊆ γ ∧ Avoid κ T B ∧ ∀ n ∈ ZFSet.omega,
      Set.Finite {x | x ∈ γ ∧ ZFSet.pair n x ∈ R ∧ x ∉ B} := by
  obtain ⟨hgm, hgf⟩ := mem_omegaFunsIn.mp hg
  have hw : ZFSet.omega.{u} ∈ W := omega_mem
  have hr' := hvw hr
  have hc' := hvw hc
  let B := ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair n x ∈ R ∧
    ∃ j ∈ ZFSet.omega, ZFSet.pair x j ∈ c ∧ ∃ k ∈ ZFSet.omega, ZFSet.pair n k ∈ g ∧ j ∉ k) γ
  have hB : B ∈ W := sep_mem_of_definable (by zfdef) (hvw hγ)
  have hm {x : ZFSet.{u}} : x ∈ B ↔ x ∈ γ ∧
      ∃ n ∈ ZFSet.omega, ZFSet.pair n x ∈ R ∧ apply c x ∉ apply g n := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨hx, n, hn, hnx, j, -, hj, k, -, hk', hjk⟩
      refine ⟨hx, n, hn, hnx, ?_⟩
      rwa [apply_eq_of_mem (isFunction_of_isFunc hi.1) hj,
        apply_eq_of_mem (isFunction_of_isFunc hgf) hk']
    rintro ⟨hx, n, hn, hnx, hng⟩
    exact ⟨hx, n, hn, hnx, _, apply_mem_codomain hi.1 hx, edge hi.1 hx, _,
      apply_mem_codomain hgf hn, edge hgf hn, hng⟩
  refine ⟨B, hB, ZFSet.sep_subset, fun i hi' ↦ ?_, fun n hn ↦ ?_⟩
  · obtain ⟨f, hf, hb⟩ := column_bound ht hr hγ hc hi.1 hk hs hi'
    obtain ⟨m, hm', hle⟩ := hd _ hf
    have hmfin := finite_nat hm'
    have hfin := hmfin.biUnion (t := fun n ↦
      {x | x ∈ γ ∧ ZFSet.pair n x ∈ R ∧ ZFSet.pair i x ∈ T})
      (fun n h ↦ hs n (isOrdinal_omega.isTransitive _ hm' h) i hi')
    refine hfin.subset fun x hx ↦ ?_
    obtain ⟨hxγ, n, hn, hnx, hng⟩ := hm.mp hx.1
    have hnm : n ∈ m := by
      rcases mem_omega_iff.mp hn with ⟨j, rfl⟩
      rcases mem_omega_iff.mp hm' with ⟨k, rfl⟩
      exact zfNat_mem_iff.mpr (lt_of_not_ge fun h ↦
        hng (hle _ hn (zfNat_subset_iff.mpr h) (hb _ hn x hxγ hnx hx.2)))
    exact Set.mem_iUnion₂.mpr ⟨n, hnm, hxγ, hnx, hx.2⟩
  refine (finite_nat (apply_mem_codomain hgf hn)).of_injOn (f := apply c) ?_ ?_
  · intro x hx
    by_contra h
    exact hx.2.2 (hm.mpr ⟨hx.1, n, hn, hx.2.1, h⟩)
  intro x hx y hy h
  exact hi.2 x hx.1 y hy.1 _ (apply_mem_codomain hi.1 hx.1) (edge hi.1 hx.1)
    (h.symm ▸ edge hi.1 hy.1)

end TopologyByExample.Forcing.Columns
