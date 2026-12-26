/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Simultaneous

/-!
# Uniform presentation of the space step

A first-order definition of a simultaneous order quantifies over
the enumerating function, its four tables and a maximal safe family.
Only the labels of this subfamily can occur as positive entries. The
presentation can be used at every designated successor stage of the
countable support iteration.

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

variable {T : SpaceData V}

variable {C E R L P Q : ZFSet.{u}}

/-- The safety condition on a support, expressed directly in terms of the tables. -/
def Acceptable (V : Set ZFSet.{u}) [TransitiveModel V] (I C R u : ZFSet.{u}) : Prop :=
  ∀ f ∈ powersetIn V (ZFSet.prod (aleph1In V) (powersetIn V (ZFSet.prod I (aleph1In V)))),
    (∀ r ∈ f, ZFSet.pair u r ∈ R) →
    (∀ α ∈ aleph1In V, ∃ β ∈ aleph1In V, α ∈ β ∧
      ∃ z ∈ powersetIn V (ZFSet.prod I (aleph1In V)), ZFSet.pair β z ∈ f) →
    ∃ γ ∈ aleph1In V, ∀ Y ∈ powersetIn V (ZFSet.prod I (aleph1In V)),
      (∀ i ∈ u, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ Y →
        ZFSet.pair i (ZFSet.pair γ x) ∈ C ∧
          ∀ y ∈ aleph1In V, ZFSet.pair i y ∈ Y → x = y) →
      ∀ α ∈ aleph1In V, ∃ β ∈ aleph1In V, α ∈ β ∧
        ∃ z ∈ powersetIn V (ZFSet.prod I (aleph1In V)), ZFSet.pair β z ∈ f ∧ ∀ t ∈ Y, t ∉ z

/-- A maximal safe set of labels for these tables. -/
def Maximal (V : Set ZFSet.{u}) [TransitiveModel V] (I C R J : ZFSet.{u}) : Prop :=
  J ⊆ I ∧ (∀ u ∈ b3FinSubsetsIn V I, u ⊆ J → Acceptable V I C R u) ∧
    ∀ i ∈ I, i ∉ J → ∃ v ∈ b3FinSubsetsIn V I, i ∈ v ∧ v ⊆ insert i J ∧ ¬ Acceptable V I C R v

/-- The maximality predicate is uniform. -/
theorem uniform_maximal (a b d e : ℕ) : Uniform.{u} fun V _ ρ ↦
    Maximal V (ρ a) (ρ b) (ρ d) (ρ e) := by
  have he {v i J : ZFSet.{u}} : v ⊆ insert i J ↔ ∀ t ∈ v, t = i ∨ t ∈ J :=
    ⟨fun h _ ht ↦ ZFSet.mem_insert_iff.mp (h ht), fun h _ ht ↦ ZFSet.mem_insert_iff.mpr (h _ ht)⟩
  unfold Maximal Acceptable
  simp only [he]
  udef

/-- The selected poset, using the retained records with unchanged tables. -/
def Order (V : Set ZFSet.{u}) [TransitiveModel V] (J C E R L P Q : ZFSet.{u}) : Prop :=
  Describes V (ZFSet.prod J (aleph1In V)) (b3FinSubsetsIn V J) R
    (ZFSet.pair (powersetIn V (ZFSet.prod J (aleph1In V))) (ZFSet.pair J (ZFSet.pair R
      (ZFSet.pair L (ZFSet.pair C E)))))
    (fun t p ↦ ∃ i ∈ J, ∃ x ∈ aleph1In V, t = ZFSet.pair i x ∧
      ∃ s ∈ sections V, ZFSet.pair i s ∈ E ∧ ∀ y ∈ aleph1In V,
        ZFSet.pair i y ∈ p → y ∈ s) P Q

/-- Formula for the space order with all parameters bound. -/
def Code (V : Set ZFSet.{u}) [TransitiveModel V] (P Q : ZFSet.{u}) : Prop :=
  ∃ I ∈ V, ∃ g ∈ V, Full V I g ∧ ∃ C ∈ V, ∃ E ∈ V, ∃ R ∈ V, ∃ L ∈ V,
    Tables V I g C E R L ∧ ∃ J ∈ V, Maximal V I C R J ∧ Order V J C E R L P Q

/-- The same formula suffices in all intermediate models. -/
theorem uniform_code : Uniform.{u} fun V _ ρ ↦ Code V (ρ 1) (ρ 0) := by
  have ho : Uniform.{u} fun V _ ρ ↦
      Order V (ρ 0) (ρ 4) (ρ 3) (ρ 2) (ρ 1) (ρ 8) (ρ 7) := by
    unfold Order Describes sections
    udef
  unfold Code
  udef [uniform_full 1 0, uniform_tables 5 4 3 2 1 0, uniform_maximal 6 4 2 0, ho]

/-- Every model contains a pair of sets described by the code. -/
theorem available (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ P ∈ V, ∃ Q ∈ V, Code V P Q := by
  obtain ⟨T, g, h, J, hj, hm⟩ := exists_data V
  let S := T.select hj hm.1
  exact ⟨_, S.poset.P_mem, _, S.poset.le_mem, _, T.labels, g, h.mem, h.full, _, T.core_mem,
    _, T.ideal_mem, _, T.rules_mem, _, T.inner_mem, h.tables, J, hj, hm,
    (describes_iff S.scheme S.poset.P_mem S.poset.le_mem).mpr ⟨rfl, rfl⟩⟩

/-- Every interpretation is an actual space forcing with the label bound. -/
theorem sound (M : CTM.{u}) (P Q : ZFSet.{u}) (hp : P ∈ M.carrier) (hq : Q ∈ M.carrier)
    (hc : Code M.carrier P Q) :
    ∃ S : ForcingPoset M.carrier, S.P = P ∧ S.le = Q ∧ S.one = ∅ ∧ Guard M S ∧ SpaceStep M S := by
  obtain ⟨I, hi, g, hg, hf, C, hc, E, he, R, hr, L, hl, ht, J, hj, hm, ho⟩ := hc
  let T : SpaceData M.carrier := ⟨I, hi, fun _ h ↦ hf.1.mem h, C, hc, E, he, R, hr, L, hl⟩
  have hd : Data T T.I g := ⟨hg, hf, fun _ h ↦ h, ht⟩
  let S := T.select hj hm.1
  obtain ⟨h₁, h₂⟩ := (describes_iff S.scheme hp hq).mp ho
  exact ⟨S.poset, h₁, h₂, rfl, simultaneous hd hj hm⟩

end Catalogue

open StageChoice

/-- Uniform iteration input for the simultaneous space forcing of
Eisworth, Nyikos and Shelah with small-neighbourhood expansions. -/
theorem space_presentation :
    Nonempty (Presentation.{u} fun N Q ↦ Guard N Q ∧ SpaceStep N Q) :=
  present Catalogue.Code Catalogue.uniform_code (fun N ↦ Catalogue.available N.carrier)
    Catalogue.sound

end TopologyByExample.Forcing.ENS
