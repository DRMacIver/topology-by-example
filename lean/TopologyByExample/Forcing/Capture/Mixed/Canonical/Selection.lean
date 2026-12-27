/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Iteration.Basic.Terms
public import TopologyByExample.Forcing.Capture.Mixed.Canonical.Recursion

/-!
# A canonical name for a uniquely specified object

Take the union of all witnessing names of least rank. When every
witness has the same interpretation this gives a name of that
interpretation. The construction is uniform even without a
distinguished well-order of the universe.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureCanonical

open TransitiveModel TreePoset CaptureFormula CaptureIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset V} {R : Requirement.{u}} {G : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}

variable {Φ : ZFSet.{u} → Prop}

/-- Strict rank comparison. -/
theorem lower : Uniform.{u} fun _ _ ρ ↦ (ρ 0).rank < (ρ 1).rank := by
  have hd : Uniform.{u} fun V _ ρ ↦ ∃ a ∈ V, ∃ b ∈ V,
      a = (ρ 0).rank.toZFSet ∧ b = (ρ 1).rank.toZFSet ∧ a ∈ b := by
    refine ex (ex ((rank.reindex (fun | 0 => 1 | _ => 2)).and
      ((rank.reindex (fun | 0 => 0 | _ => 3)).and (.bounded (PureDelta0.mem 1 0)))))
  refine hd.of_iff fun _ _ _ hρ ↦ ⟨?_, fun h ↦ ⟨_, rank_toZFSet_mem (hρ 0),
    _, rank_toZFSet_mem (hρ 1), rfl, rfl, Ordinal.toZFSet_mem_toZFSet_iff.mpr h⟩⟩
  rintro ⟨_, -, _, -, rfl, rfl, hv⟩
  exact Ordinal.toZFSet_mem_toZFSet_iff.mp hv

/-- The collection of members of the minimal rank witnesses. -/
def Select (V : Set ZFSet.{u}) (Φ : ZFSet.{u} → Prop) (Y : ZFSet.{u}) : Prop :=
  ∀ z ∈ V, z ∈ Y ↔ ∃ x ∈ V, Φ x ∧ z ∈ x ∧ ∀ y ∈ V, Φ y → ¬ y.rank < x.rank

omit [TransitiveModel V] in
/-- Every inhabited class of sets has a member of minimum rank. -/
theorem least (h : ∃ x ∈ V, Φ x) :
    ∃ x ∈ V, Φ x ∧ ∀ y ∈ V, Φ y → ¬ y.rank < x.rank := by
  let U : Set Ordinal.{u} := {o | ∃ x ∈ V, Φ x ∧ o = x.rank}
  obtain ⟨x, hx, hφ⟩ := h
  have hu : U.Nonempty := ⟨_, x, hx, hφ, rfl⟩
  obtain ⟨y, hy, hψ, he⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) U hu
  refine ⟨y, hy, hψ, fun z hz hv ↦ ?_⟩
  rw [← he]
  exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) U ⟨z, hz, hv, rfl⟩

/-- The selected object is unique. -/
theorem Select.unique (hy : Y ∈ V) (hz : Z ∈ V) (h : Select V Φ Y) (g : Select V Φ Z) :
    Y = Z :=
  (internal_ext hy hz).mpr fun _ hm ↦ (h _ hm).trans (g _ hm).symm

/-- The selection exists for any definable class, with the empty set
as the default if there are no witnesses. -/
theorem select (hd : Definable1 V Φ) : ∃ Y ∈ V, Select V Φ Y := by
  by_cases h : ∃ x ∈ V, Φ x
  · obtain ⟨x, hx, hv⟩ := h
    let A := vStageIn V x.rank.toZFSet
    have hr := rank_toZFSet_mem hx
    have ha : A ∈ V := vStageIn_mem hr
    have hl : Definable2 V fun x y ↦ x.rank < y.rank := definable lower
    let B z := ∃ x ∈ V, Φ x ∧ z ∈ x ∧ ∀ y ∈ V, Φ y → ¬ y.rank < x.rank
    have hb : Definable1 V B := by unfold B; zfdef [hd, hl]
    refine ⟨_, sep_mem_of_definable hb ha, fun z _ ↦ ZFSet.mem_sep.trans
      (and_iff_right_of_imp ?_)⟩
    rintro ⟨u, huv, hu, hz, hm⟩
    refine (mem_vStageIn_iff hr (ZFSet.isOrdinal_toZFSet _)).mpr
      ⟨trans huv hz, ?_⟩
    rw [Ordinal.rank_toZFSet]
    exact (ZFSet.rank_lt_of_mem hz).trans_le (le_of_not_gt (hm _ hx hv))
  refine ⟨_, empty_mem V, fun z _ ↦ ⟨fun hz ↦ (ZFSet.notMem_empty z hz).elim, ?_⟩⟩
  rintro ⟨x, hx, hv, -⟩
  exact (h ⟨_, hx, hv⟩).elim

/-- A uniform formula for the selection with any finite tuple of parameters. -/
theorem selection {S : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
      (ℕ → ZFSet.{u}) → ZFSet.{u} → Prop}
    (hs : Uniform fun V _ ρ ↦ S V (fun i ↦ ρ (i + 1)) (ρ 0)) :
    Uniform fun V _ ρ ↦ Select V (S V ρ) (ρ 0) := by
  unfold Select
  refine all ((Uniform.bounded (PureDelta0.mem 0 1)).iff (ex ?_))
  have h₁ := hs.reindex (fun | 0 => 0 | n + 1 => n + 2)
  have h₂ := hs.reindex (fun | 0 => 0 | n + 1 => n + 3)
  exact h₁.and ((Uniform.bounded (PureDelta0.mem 1 0)).and (all (imp h₂ lower.not)))

/-- A selection among names is a name, with the common interpretation
when that interpretation exists. -/
theorem Select.name (hy : Y ∈ V) (h : Select V Φ Y) (hn : ∀ x ∈ V, Φ x → IsName A x) :
    IsName A Y := by
  refine isName_iff.mpr fun z hz ↦ ?_
  obtain ⟨x, hx, hv, hz', -⟩ := (h _ (trans hy hz)).mp hz
  exact (isName_iff.mp (hn _ hx hv)) _ hz'

/-- Agreement of all possible interpretations is inherited by their union. -/
theorem Select.value (hy : Y ∈ V) (h : Select V Φ Y) (he : ∃ x ∈ V, Φ x)
    (hv : ∀ x ∈ V, Φ x → val G x = y) : val G Y = y := by
  ext z
  constructor
  · intro hz
    obtain ⟨a, p, ha, hp, rfl⟩ := mem_val.mp hz
    obtain ⟨x, hx, hφ, hx', -⟩ := (h _ (trans hy ha)).mp ha
    rw [← hv x hx hφ]
    exact mem_val.mpr ⟨_, _, hx', hp, rfl⟩
  intro hz
  obtain ⟨x, hx, hφ, hm⟩ := least he
  rw [← hv x hx hφ] at hz
  obtain ⟨a, p, ha, hp, rfl⟩ := mem_val.mp hz
  exact mem_val.mpr ⟨_, _, (h _ (trans hx ha)).mpr ⟨_, hx, hφ, ha, hm⟩, hp, rfl⟩

end TopologyByExample.Forcing.CaptureCanonical
