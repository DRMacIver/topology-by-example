/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Uniform
public import TopologyByExample.Forcing.IndependentSplitting.GenericBook
import TopologyByExample.Forcing.FreeHechler.Presentation
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A rule for interleaving free sets and separation

List names for relations on the first uncountable ordinal. A zero tag requests
the free set order, with Hechler forcing as the default. Other tags use the diagonal
to specify the rows omitted from the reals available for positive promises.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel FreePoset TreePoset CaptureFormula IndependentSplitting

/-- All Cantor reals of this stage except the designated rows. -/
@[expose] def target (V : Set ZFSet.{u}) [TransitiveModel V] (T G S : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ¬∃ ξ ∈ aleph1In V, ZFSet.pair ξ ξ ∈ S ∧ Reads T G ξ x) (cantorRealsIn V)

theorem target_mem {V : Set ZFSet.{u}} [TransitiveModel V] {T G S : ZFSet.{u}}
    (ht : T ∈ V) (hg : G ∈ V) (hs : S ∈ V) : target V T G S ∈ V := by
  have hw := aleph1In_mem (M := V)
  have ho : ZFSet.omega.{u} ∈ V := omega_mem
  have h2 := trans ho (zfNat_mem_omega 2)
  unfold target Reads
  exact sep_mem_of_definable (by zfdef) cantorRealsIn_mem

/-- The default applies in particular to the empty relation. -/
@[expose] def Free (V : Set ZFSet.{u}) [TransitiveModel V] (R S : ZFSet.{u}) : Prop :=
  ((S ≠ ∅ ∧ Thin V S) ∧
    ∃ e ∈ V, IsCopy (freeParts V S) (promises V S) R (aleph1In V) e) ∨
  (¬(S ≠ ∅ ∧ Thin V S) ∧ ∃ e ∈ V, Hechler.IsCopy V R (aleph1In V) e)

/-- The first order is fixed. Later orders depend on the tag and the listed relation. -/
@[expose] def Rule (V : Set ZFSet.{u}) [TransitiveModel V]
    (R G α R₀ T D J : ZFSet.{u}) : Prop :=
  (α = ∅ ∧ R = R₀) ∨ (α ≠ ∅ ∧
    ((apply J α = ∅ ∧ Free V R (fsEvalRel V (apply D α) G)) ∨
      (apply J α ≠ ∅ ∧ ∃ e ∈ V, Copy V (target V T G (fsEvalRel V (apply D α) G)) R e)))

private theorem term_target : Term.{u} fun V _ ρ ↦ target V (ρ 0) (ρ 1) (ρ 2) := by
  refine Term.of_mem (fun _ _ _ h ↦ target_mem (h 0) (h 1) (h 2)) ?_
  simp only [target, ZFSet.mem_sep]
  uform_auto [term_cantor, uniform_reads]

private theorem term_eval : Term.{u} fun V _ ρ ↦ fsEvalRel V (ρ 0) (ρ 1) := by
  refine Term.of_mem ?_ ?_
  · intro V _ ρ h
    have hf := h 0
    have hg := h 1
    exact sep_mem_of_definable (by zfdef) (prod_mem aleph1In_mem aleph1In_mem)
  simp only [fsEvalRel, ZFSet.mem_sep]
  uform_auto

private theorem uniform_free : Uniform.{u} fun V _ ρ ↦ Free V (ρ 0) (ρ 1) := by
  unfold Free promises
  uform_auto [uniform_thin, uniform_isCopy, term_free, term_bounded, Hechler.uniform_isCopy]

private def AtStage (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ α ∈ V, ∃ R₀ ∈ V, ∃ T ∈ V, ∃ D ∈ V, ∃ J ∈ V,
    ρ 3 = ZFSet.pair α (ZFSet.pair (ZFSet.pair R₀ T) (ZFSet.pair D J)) ∧
      Rule V (ρ 0) (ρ 1) α R₀ T D J

private theorem uniform_stage : Uniform.{u} fun V _ ρ ↦ AtStage V ρ := by
  unfold AtStage Rule
  uform_auto [uniform_free, uniform_copy, term_eval, term_target]

/-- One formula defines the rule in every intermediate extension. -/
theorem exists_rule :
    ∃ Ψ, PureFormula.{u} Ψ ∧ ∀ (V : Set ZFSet.{u}) [TransitiveModel V]
      (R G α R₀ T D J : ZFSet.{u}), R ∈ V → G ∈ V → α ∈ V → R₀ ∈ V → T ∈ V → D ∈ V → J ∈ V →
      (Ψ V (stageEnv R G (aleph1In V)
        (ZFSet.pair α (ZFSet.pair (ZFSet.pair R₀ T) (ZFSet.pair D J)))) ↔
          Rule V R G α R₀ T D J) := by
  obtain ⟨φ, hφ⟩ := uniform_stage.{u}
  refine ⟨fun V ρ ↦ Realize V φ ρ, ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩, ?_⟩
  intro V _ R G α R₀ T D J hr hg ha h₀ ht hd hj
  have hρ : ∀ i, stageEnv R G (aleph1In V)
      (ZFSet.pair α (ZFSet.pair (ZFSet.pair R₀ T) (ZFSet.pair D J))) i ∈ V
    | 0 => hr
    | 1 => hg
    | 2 => aleph1In_mem
    | _ + 3 => pair_mem ha (pair_mem (pair_mem h₀ ht) (pair_mem hd hj))
  refine (hφ V _ hρ).trans ?_
  constructor
  · rintro ⟨α', -, R₀', -, T', -, D', -, J', -, he, h⟩
    obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp
      (show ZFSet.pair α (ZFSet.pair (ZFSet.pair R₀ T) (ZFSet.pair D J)) =
        ZFSet.pair α' (ZFSet.pair (ZFSet.pair R₀' T') (ZFSet.pair D' J')) from he)
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
    exact h
  exact fun h ↦ ⟨α, ha, R₀, h₀, T, ht, D, hd, J, hj, rfl, h⟩

end TopologyByExample.Forcing.FreeQSet
