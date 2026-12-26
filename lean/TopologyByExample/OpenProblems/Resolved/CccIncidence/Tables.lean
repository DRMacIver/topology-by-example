/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Catalogue

/-!
# Specifying the four tables

The local test at a coordinate is the complement of one basic set
meeting the given row. The inner test uses the basic set chosen by
the precomputed sequence. All equations refer only to records on
the finite support.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
namespace Catalogue

open BasicSpace SpaceData TreePoset StageChoice

variable {I J g i j x y u z t n β α γ D F H U W A B r s c : ZFSet.{u}}

variable {C E R L : ZFSet.{u}}

/-- A forbidden section is the complement of U. -/
def Complement (κ i z U : ZFSet.{u}) : Prop :=
  ∀ x ∈ κ, ZFSet.pair i x ∈ z ↔ x ∉ U

/-- Legal tests on the given support. -/
def Allowed (V : Set ZFSet.{u}) [TransitiveModel V] (g u β z : ZFSet.{u}) : Prop :=
  z ⊆ ZFSet.prod u (aleph1In V) ∧ ∀ i ∈ u, Read V g i fun D F _ ↦
    ∃ U ∈ D, (∃ x ∈ U, ZFSet.pair β x ∈ F) ∧ Complement (aleph1In V) i z U

/-- The nth basic set of the inner sequence at i, β. -/
def TermAt (V : Set ZFSet.{u}) [TransitiveModel V] (g i β n U : ZFSet.{u}) : Prop :=
  Read V g i fun D _ H ↦ U ∈ D ∧
    ∃ c ∈ sequences V, ZFSet.pair β c ∈ H ∧ ZFSet.pair n U ∈ c

/-- A test using the specified terms on its support. -/
def Specified (V : Set ZFSet.{u}) [TransitiveModel V] (g u β n z : ZFSet.{u}) : Prop :=
  z ⊆ ZFSet.prod u (aleph1In V) ∧ ∀ i ∈ u, ∃ U ∈ sections V,
    TermAt V g i β n U ∧ Complement (aleph1In V) i z U

/-- Equations for the tables on the specified labels. -/
def Tables (V : Set ZFSet.{u}) [TransitiveModel V] (J g C E R L : ZFSet.{u}) : Prop :=
  (∀ i ∈ J, ∀ t ∈ ZFSet.prod (aleph1In V) (aleph1In V),
    ZFSet.pair i t ∈ C ↔ Read V g i fun _ F _ ↦ t ∈ F) ∧
  (∀ i ∈ J, ∀ s ∈ sections V,
    ZFSet.pair i s ∈ E ↔ Read V g i fun D F _ ↦ Tiny (aleph1In V) D F s) ∧
  (∀ u ∈ b3FinSubsetsIn V J, ∀ β ∈ aleph1In V,
    ∀ z ∈ powersetIn V (ZFSet.prod J (aleph1In V)),
      ZFSet.pair u (ZFSet.pair β z) ∈ R ↔ Allowed V g u β z) ∧
  ∀ u ∈ b3FinSubsetsIn V J, ∀ β ∈ aleph1In V, ∀ n ∈ ZFSet.omega,
    ∀ z ∈ powersetIn V (ZFSet.prod J (aleph1In V)),
      ZFSet.pair (ZFSet.pair u β) (ZFSet.pair n z) ∈ L ↔ Specified V g u β n z

/-- A single first-order specification of the four tables. -/
theorem uniform_tables (a b d e l k : ℕ) : Uniform.{u} fun V _ ρ ↦
    Tables V (ρ a) (ρ b) (ρ d) (ρ e) (ρ l) (ρ k) := by
  unfold Tables Allowed Specified TermAt Complement Read Tiny BasicSpace.Miss
  unfold bases filters choices sequences sections
  udef

/-- The table equations are unchanged on restricting the labels. -/
theorem Tables.select {T : SpaceData V} (h : Tables V T.I g C E R L)
    (hj : J ∈ V) (hs : J ⊆ T.I) : Tables V J g C E R L := by
  have hz {z} (hm : z ∈ powersetIn V (ZFSet.prod J (aleph1In V))) :=
    T.lift_sets hj hs hm
  exact ⟨fun _ hi ↦ h.1 _ (hs hi), fun _ hi ↦ h.2.1 _ (hs hi),
    fun _ hu _ hb _ hm ↦ h.2.2.1 _ (fin_mono hj T.labels hs hu) _ hb _ (hz hm),
    fun _ hu _ hb _ hn _ hm ↦ h.2.2.2 _ (fin_mono hj T.labels hs hu) _ hb _ hn _ (hz hm)⟩

/-- A fixed entry identifies the indicated term of the inner sequence. -/
theorem Entry.term (e : Entry V g i D F H) (h : Full V I g)
    (hb : β ∈ aleph1In V) (hn : n ∈ ZFSet.omega) :
    TermAt V g i β n U ↔ U = apply (apply H β) n := by
  unfold TermAt
  rw [e.read h]
  constructor
  · rintro ⟨_, c, _, hc, hU⟩
    rw [apply_eq_of_mem (isFunction_of_isFunc e.good.2.2.2.2.1) hc]
    have hcf := (e.good.at_row hb).1
    rw [apply_eq_of_mem (isFunction_of_isFunc e.good.2.2.2.2.1) hc] at hcf
    exact (apply_eq_of_mem (isFunction_of_isFunc hcf) hU).symm
  rintro rfl
  have hf := e.good.2.2.2.2.1
  exact ⟨e.good.open_mem hb hn, _, apply_mem_codomain hf hb, edge hf hb,
    edge (e.good.at_row hb).1 hn⟩

end Catalogue

end TopologyByExample.Forcing.ENS
