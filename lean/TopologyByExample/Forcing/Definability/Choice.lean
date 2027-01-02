/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Model.Functions

/-!
# Choosing witnesses of a definable relation

Choose the first element in a ground enumeration of a set satisfying the given predicate.
The predicate may have any number of free variables. Definability of this choice gives both
internal functions on sets and partial single-valued relations with several parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
The proof for one variable adapts an argument on countable compatibility in Laver forcing written by
Gemini (Google's AI model) under his direction.
The common selector was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}}

/-- One set is well-orderable in the model. No uniform choice principle is
needed to choose entries from this particular set. -/
def WellOrderableIn (M : Set ZFSet.{u}) (B : ZFSet.{u}) : Prop :=
  ∃ α ∈ M, ZFSet.IsOrdinal α ∧ ∃ e ∈ M, ZFSet.IsFunc α B e ∧
    ∀ b ∈ B, ∃ i ∈ α, ZFSet.pair i b ∈ e

/-- Unique witnesses form an internal graph by separation alone. -/
theorem exists_graph_of_definable [TransitiveZF M] {I B : ZFSet.{u}}
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hi : I ∈ M) (hb : B ∈ M)
    (hp : Definable2 M P) (h : ∀ i ∈ I, ∃ b ∈ B, P i b)
    (hu : ∀ i ∈ I, ∀ x ∈ B, ∀ y ∈ B, P i x → P i y → x = y) :
    ∃ F ∈ M, ZFSet.IsFunc I B F ∧ ∀ i ∈ I, P i (apply F i) := by
  let F := ZFSet.pairSep P I B
  have hf : ZFSet.IsFunc I B F := by
    refine ⟨fun p hp ↦ ?_, fun i hi' ↦ ?_⟩
    · obtain ⟨i, hi', b, hb', rfl, -⟩ := ZFSet.mem_pairSep.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hi', hb'⟩
    obtain ⟨b, hb', hs⟩ := h i hi'
    refine ⟨b, pair_mem_pairSep.mpr ⟨hi', hb', hs⟩, fun c hc ↦ ?_⟩
    obtain ⟨_, hc', hp⟩ := pair_mem_pairSep.mp hc
    exact hu _ hi' _ hc' _ hb' hp hs
  refine ⟨F, TransitiveModel.pairSep_mem hp hi hb, hf, fun i hi' ↦ ?_⟩
  exact (pair_mem_pairSep.mp (pair_apply_mem (isFunction_of_isFunc hf)
    ((dom_eq_of_isFunc hf).symm ▸ hi'))).2.2

/-- There is a rule selecting one witness in `B` whenever there is one. Applying the rule
to a definable predicate preserves definability with all its parameters. In the input formula
the proposed witness is variable zero, and in the output it is variable `i`. -/
theorem WellOrderableIn.definable_selector [TransitiveZF M] {B : ZFSet.{u}}
    (hw : WellOrderableIn M B) (hb : B ∈ M) :
    ∃ S : (ZFSet.{u} → Prop) → ZFSet.{u} → Prop,
      (∀ P b, S P b → b ∈ B ∧ P b) ∧
      (∀ P b c, S P b → S P c → b = c) ∧
      (∀ P, (∃ b ∈ B, P b) → ∃ b ∈ B, S P b) ∧
      ∀ (P : (ℕ → ZFSet.{u}) → ZFSet.{u} → Prop) (i : ℕ),
        DefinablePred M (fun ρ ↦ P (fun n ↦ ρ (n + 1)) (ρ 0)) →
        DefinablePred M (fun ρ ↦ S (P ρ) (ρ i)) := by
  obtain ⟨γ, hγ, ho, e, he, hf, hs⟩ := hw
  let S (P : ZFSet.{u} → Prop) (b : ZFSet.{u}) := b ∈ B ∧ P b ∧
    ∃ ξ ∈ γ, ZFSet.pair ξ b ∈ e ∧ ∀ η ∈ ξ, ∀ c ∈ B, ZFSet.pair η c ∈ e → ¬ P c
  refine ⟨S, fun _ _ h ↦ ⟨h.1, h.2.1⟩, ?_, ?_, ?_⟩
  · rintro P b c ⟨hb, hp, α, hα, hαb, hmin⟩ ⟨hc, hq, β, hβ, hβc, hmin'⟩
    rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with hlt | rfl | hgt
    · exact (hmin' α hlt b hb hαb hp).elim
    · exact (isFunction_of_isFunc hf).2 _ _ _ hαb hβc
    exact (hmin β hgt c hc hβc hq).elim
  · rintro P ⟨b, hb', hp⟩
    obtain ⟨ξ, hξ, hξb⟩ := hs b hb'
    let A : Set Ordinal.{u} :=
      {r | ∃ α ∈ γ, r = α.rank ∧ ∃ x ∈ B, ZFSet.pair α x ∈ e ∧ P x}
    obtain ⟨α, hα, hr, x, hx, hαx, hpx⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) A
        ⟨ξ.rank, ξ, hξ, rfl, b, hb', hξb, hp⟩
    exact ⟨x, hx, hx, hpx, α, hα, hαx, fun η hη c hc hec hpc ↦
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) A
        ⟨η, ho.isTransitive _ hα hη, rfl, c, hc, hec, hpc⟩ (hr ▸ ZFSet.rank_lt_of_mem hη)⟩
  intro P i hp
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have h₁ := hp.reindex (fun | 0 => i | n + 1 => n)
  have h₂ := hp.reindex (fun | 0 => 0 | n + 1 => n + 3)
  exact (DefinablePred.mem_const hb i).and (h₁.and (.bex_const ht hγ
    ((Delta0Pred.pair_mem_const ht hn he 0 (i + 1)).toDefinable.and
      (.ball ht 0 (.ball_const ht hb
        ((Delta0Pred.pair_mem_const ht hn he 1 0).toDefinable.imp h₂.not))))))

/-- A definable total relation into a well-orderable set has an internal selector. -/
theorem WellOrderableIn.select [TransitiveZF M] {I B : ZFSet.{u}}
    (hw : WellOrderableIn M B) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hi : I ∈ M) (hb : B ∈ M) (hp : Definable2 M P) (h : ∀ i ∈ I, ∃ b ∈ B, P i b) :
    ∃ F ∈ M, ZFSet.IsFunc I B F ∧ ∀ i ∈ I, P i (apply F i) := by
  obtain ⟨S, hs, hu, he, hd⟩ := hw.definable_selector hb
  obtain ⟨F, hm, hf, hF⟩ := exists_graph_of_definable (P := fun i ↦ S (P i)) hi hb
    (hd (fun ρ ↦ P (ρ 0)) 1 (hp.reindex (fun | 0 => 1 | _ => 0)))
    (fun i hi' ↦ he (P i) (h i hi')) (fun _ _ _ _ _ _ ↦ hu _ _ _)
  exact ⟨F, hm, hf, fun i hi' ↦ (hs _ _ (hF i hi')).2⟩

variable [TransitiveModel M]

/-- Choice makes each set of the model well-orderable. -/
theorem wellOrderableIn {B : ZFSet.{u}} (hb : B ∈ M) : WellOrderableIn M B :=
  TransitiveModel.choice hb

/-- Choose the first witness using Choice in the model. -/
theorem exists_definable_selector {B : ZFSet.{u}} (hb : B ∈ M) :
    ∃ S : (ZFSet.{u} → Prop) → ZFSet.{u} → Prop,
      (∀ P b, S P b → b ∈ B ∧ P b) ∧
      (∀ P b c, S P b → S P c → b = c) ∧
      (∀ P, (∃ b ∈ B, P b) → ∃ b ∈ B, S P b) ∧
      ∀ (P : (ℕ → ZFSet.{u}) → ZFSet.{u} → Prop) (i : ℕ),
        DefinablePred M (fun ρ ↦ P (fun n ↦ ρ (n + 1)) (ρ 0)) →
        DefinablePred M (fun ρ ↦ S (P ρ) (ρ i)) :=
  (wellOrderableIn hb).definable_selector hb

/-- A definable total relation between two sets of the model has an internal selector. -/
theorem exists_selector_of_definable {I B : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hi : I ∈ M) (hb : B ∈ M) (hp : Definable2 M P) (h : ∀ i ∈ I, ∃ b ∈ B, P i b) :
    ∃ F ∈ M, ZFSet.IsFunc I B F ∧ ∀ i ∈ I, P i (apply F i) :=
  (wellOrderableIn hb).select hi hb hp h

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
  obtain ⟨S, hs, hu, hex, hd⟩ := exists_definable_selector hc
  refine ⟨fun x y z ↦ x ∈ A ∧ y ∈ B ∧ S (E x y) z, ?_,
    fun _ _ _ h ↦ (hs _ _ h.2.2).2, fun _ _ _ _ h k ↦ hu _ _ _ h.2.2 k.2.2, ?_⟩
  · exact (DefinablePred.mem_const ha 0).and ((DefinablePred.mem_const hb 1).and
      (hd (fun ρ ↦ E (ρ 0) (ρ 1)) 2 (he.reindex (fun | 0 => 1 | 1 => 2 | _ => 0))))
  intro x hx y hy h
  obtain ⟨z, hz, hh⟩ := hex _ h
  exact ⟨z, hz, hx, hy, hh⟩

/-- Select a witness in a prescribed set, with three free parameters. -/
theorem exists_definable_triple_selector {B : ZFSet.{u}} (hb : B ∈ M)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : DefinablePred M fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :
    ∃ D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      (DefinablePred M fun ρ ↦ D (ρ 0) (ρ 1) (ρ 2) (ρ 3)) ∧
      (∀ a b c x, D a b c x → x ∈ B ∧ R a b c x) ∧
      (∀ a b c x y, D a b c x → D a b c y → x = y) ∧
      ∀ a b c, (∃ x ∈ B, R a b c x) → ∃ x ∈ B, D a b c x := by
  obtain ⟨S, hs, hu, hex, hd⟩ := exists_definable_selector hb
  exact ⟨fun a b c ↦ S (R a b c), hd (fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2)) 3
    (hr.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)),
    fun _ _ _ ↦ hs _, fun _ _ _ ↦ hu _, fun _ _ _ ↦ hex _⟩

end TopologyByExample.Forcing
