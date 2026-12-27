/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Functions

/-!
# Choosing witnesses of a definable relation

Let `A` and `B` be sets of a transitive model, and let `P` be a definable relation such that each
member of `A` is related to some member of `B`. Then a function in the model chooses such a member
for each element of `A`: take the first one in an enumeration of `B` in the model.

* `exists_selector_of_definable`, `Singular.select_rel`: the choice of a witness;
* `exists_definable_pair_selector`: a definable relation in three variables contains a definable
  partial function of the first two with the same domain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
The proof for one variable adapts an argument on countable compatibility in Laver forcing written by
Gemini (Google's AI model) under his direction.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A definable total relation between two sets of the model has an internal selector. -/
theorem exists_selector_of_definable {I B : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hi : I ∈ M) (hb : B ∈ M) (hp : Definable2 M P) (h : ∀ i ∈ I, ∃ b ∈ B, P i b) :
    ∃ F ∈ M, ZFSet.IsFunc I B F ∧ ∀ i ∈ I, P i (apply F i) := by
  obtain ⟨γ, hγ, ho, e, he, hf, hs⟩ := TransitiveModel.choice hb
  have ht := TransitiveModel.trans (M := M)
  let Q (i b : ZFSet.{u}) := P i b ∧ ∃ ξ ∈ γ, ZFSet.pair ξ b ∈ e ∧
    ∀ η ∈ ξ, ∀ c ∈ B, ZFSet.pair η c ∈ e → ¬ P i c
  have hQ : Definable2 M Q := by
    refine (hp.and (DefinablePred.bex_const ht hγ
      ((Delta0Pred.pair_mem_const ht TransitiveModel.nonempty he 0 2).toDefinable.and
        (DefinablePred.ball ht 0 (DefinablePred.ball_const ht hb
          ((Delta0Pred.pair_mem_const ht TransitiveModel.nonempty he 1 0).toDefinable.imp
            (hp.reindex (fun | 0 => 3 | _ => 0)).not)))))).of_iff fun _ _ ↦ ?_
    simp only [Q, Function.comp_apply, envCons_zero, envCons_succ]
  let F := ZFSet.pairSep Q I B
  have hF (i b : ZFSet.{u}) : ZFSet.pair i b ∈ F ↔ i ∈ I ∧ b ∈ B ∧ Q i b := by
    constructor
    · intro hx
      obtain ⟨i', hi', b', hb', heq, hq⟩ := ZFSet.mem_pairSep.mp hx
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hi', hb', hq⟩
    exact fun ⟨hi', hb', hq⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hi', _, hb', rfl, hq⟩
  have hfn : ZFSet.IsFunc I B F := by
    refine ⟨fun p hP ↦ ?_, fun i hi' ↦ ?_⟩
    · obtain ⟨i, hi', b, hb', rfl, -⟩ := ZFSet.mem_pairSep.mp hP
      exact ZFSet.pair_mem_prod.mpr ⟨hi', hb'⟩
    obtain ⟨b, hb', hpb⟩ := h i hi'
    obtain ⟨ξ, hξ, hξb⟩ := hs b hb'
    let A : Set Ordinal.{u} :=
      {r | ∃ α ∈ γ, r = α.rank ∧ ∃ x ∈ B, ZFSet.pair α x ∈ e ∧ P i x}
    obtain ⟨α, hα, hr, x, hx, hαx, hpx⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) A
        ⟨ξ.rank, ξ, hξ, rfl, b, hb', hξb, hpb⟩
    have hmin (η) (hη : η ∈ α) (c) (hc : c ∈ B) (hec : ZFSet.pair η c ∈ e) : ¬ P i c :=
      fun hpc ↦ WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) A
        ⟨η, ho.isTransitive _ hα hη, rfl, c, hc, hec, hpc⟩ (hr ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨x, (hF _ _).mpr ⟨hi', hx, hpx, α, hα, hαx, hmin⟩, fun y hy ↦ ?_⟩
    obtain ⟨-, hy', hpy, β, hβ, hβy, hmin'⟩ := (hF _ _).mp hy
    rcases (ho.mem hβ).mem_trichotomous (ho.mem hα) with hlt | rfl | hgt
    · exact (hmin β hlt y hy' hβy hpy).elim
    · exact (isFunction_of_isFunc hf).2 _ _ _ hβy hαx
    exact (hmin' α hgt x hx hαx hpx).elim
  refine ⟨F, TransitiveModel.pairSep_mem hQ hi hb, hfn, fun i hi' ↦ ?_⟩
  exact ((hF _ _).mp (pair_apply_mem (isFunction_of_isFunc hfn)
    ((dom_eq_of_isFunc hfn).symm ▸ hi'))).2.2.1

/-- A definable total relation between two sets of the model contains the graph of a function in the
model. -/
theorem Singular.select_rel {X Y : ZFSet.{u}} (hx : X ∈ M) (hy : Y ∈ M)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 M R) (hex : ∀ x ∈ X, ∃ y ∈ Y, R x y) :
    ∃ g ∈ M, ZFSet.IsFunc X Y g ∧ ∀ x y, ZFSet.pair x y ∈ g → R x y := by
  obtain ⟨g, hg, hf, hs⟩ := exists_selector_of_definable hx hy hr hex
  refine ⟨g, hg, hf, fun x y h ↦ ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hf) h]
  exact hs x (ZFSet.pair_mem_prod.mp (hf.1 h)).1

/-- Restrict a definable ternary relation to a definable partial function of
its first two arguments, preserving its domain inside the prescribed sets. -/
theorem exists_definable_pair_selector {A B C : ZFSet.{u}} (ha : A ∈ M) (hb : B ∈ M)
    (hc : C ∈ M) {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (he : Definable3 M E) :
    ∃ D, Definable3 M D ∧ (∀ x y z, D x y z → E x y z) ∧
      (∀ x y z w, D x y z → D x y w → z = w) ∧
      ∀ x ∈ A, ∀ y ∈ B, (∃ z ∈ C, E x y z) → ∃ z ∈ C, D x y z := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  let I := ZFSet.pairSep (fun x y ↦ ∃ z ∈ C, E x y z) A B
  have hI : I ∈ M := TransitiveModel.pairSep_mem
    ((DefinablePred.bex_const ht hc (he.reindex (fun | 0 => 1 | 1 => 2 | _ => 0))).of_iff
      fun _ _ ↦ Iff.rfl) ha hb
  let P (p z : ZFSet.{u}) := ∃ x ∈ A, ∃ y ∈ B, p = ZFSet.pair x y ∧ E x y z
  have hp : Definable2 M P := by
    refine (DefinablePred.bex_const ht ha (DefinablePred.bex_const ht hb
      ((Delta0Pred.isPair ht hn 1 0 2).toDefinable.and
        (he.reindex (fun | 0 => 1 | 1 => 0 | _ => 3))))).of_iff fun _ _ ↦ Iff.rfl
  have hh : ∀ p ∈ I, ∃ z ∈ C, P p z := by
    intro p h
    obtain ⟨x, hx, y, hy, rfl, z, hz, hxyz⟩ := ZFSet.mem_pairSep.mp h
    exact ⟨z, hz, x, hx, y, hy, rfl, hxyz⟩
  obtain ⟨F, hF, hf, hs⟩ := exists_selector_of_definable hI hc hp hh
  let D (x y z : ZFSet.{u}) := ∃ p ∈ I, p = ZFSet.pair x y ∧ ZFSet.pair p z ∈ F
  refine ⟨D, ?_, ?_, ?_, ?_⟩
  · exact (DefinablePred.bex_const ht hI ((Delta0Pred.isPair ht hn 1 2 0).toDefinable.and
      (Delta0Pred.pair_mem_const ht hn hF 0 3).toDefinable)).of_iff fun _ _ ↦ Iff.rfl
  · rintro x y z ⟨p, h, rfl, hz⟩
    obtain ⟨x', -, y', -, hxy, he'⟩ := hs _ h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxy
    rwa [← apply_eq_of_mem (isFunction_of_isFunc hf) hz]
  · rintro x y z w ⟨p, -, rfl, hz⟩ ⟨q, -, rfl, hw⟩
    exact (isFunction_of_isFunc hf).2 _ _ _ hz hw
  intro x hx y hy he'
  have h : ZFSet.pair x y ∈ I := ZFSet.mem_pairSep.mpr ⟨x, hx, y, hy, rfl, he'⟩
  obtain ⟨z, hz, -⟩ := hf.2 _ h
  exact ⟨z, (ZFSet.pair_mem_prod.mp (hf.1 hz)).2, _, h, rfl, hz⟩

end TopologyByExample.Forcing
