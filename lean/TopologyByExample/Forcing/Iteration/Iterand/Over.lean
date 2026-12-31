/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.StageNames

/-!
# Formulas uniform in extensions of a fixed ground model

An arithmetic relation on a countable set can be passed to each stage of
an iteration by a check name for its table. A formula over the ground
collects these fixed parameters separately from the names of the stage
parameters. It can be used both to choose a name and to describe the order
of an iterand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TreePoset

/-- A single formula with fixed parameters in `M`, interpreted in any
transitive model extending `M`. -/
@[expose]
def Over (M : Set ZFSet.{u}) (P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) : Prop :=
  ∃ (φ : ZFFormula) (σ : ℕ → ZFSet.{u}), (∀ i, σ i ∈ M) ∧
    ∀ (V : Set ZFSet.{u}) [TransitiveModel V], M ⊆ V →
      ∀ ρ, (∀ i, ρ i ∈ V) → (Realize V φ (interleave ρ σ) ↔ P V ρ)

namespace Over

variable {M : Set ZFSet.{u}} {P Q : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}

theorem of_iff (hP : Over M P)
    (h : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], M ⊆ V →
      ∀ ρ, (∀ i, ρ i ∈ V) → (P V ρ ↔ Q V ρ)) : Over M Q := by
  obtain ⟨φ, σ, hσ, hφ⟩ := hP
  exact ⟨φ, σ, hσ, fun V _ hv ρ hρ ↦ (hφ V hv ρ hρ).trans (h V hv ρ hρ)⟩

theorem definable (hP : Over M P) {V : Set ZFSet.{u}} [TransitiveModel V] (hv : M ⊆ V) :
    DefinablePred V (P V) := by
  obtain ⟨φ, σ, hσ, hφ⟩ := hP
  exact ⟨φ, σ, fun i ↦ hv (hσ i), fun ρ hρ ↦ (hφ V hv ρ hρ).symm⟩

theorem bounded [TransitiveModel M] {R : (ℕ → ZFSet.{u}) → Prop} (h : PureDelta0 R) :
    Over M fun _ ρ ↦ R ρ := by
  obtain ⟨φ, hφ⟩ := Uniform.bounded h
  refine ⟨φ.reindex (fun i ↦ 2 * i), fun _ ↦ ∅, fun _ ↦ empty_mem _, fun V _ _ ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  simpa [Function.comp_def] using hφ V ρ hρ

theorem and (hP : Over M P) (hQ : Over M Q) : Over M fun V ρ ↦ P V ρ ∧ Q V ρ := by
  obtain ⟨φ, σ, hσ, hφ⟩ := hP
  obtain ⟨ψ, τ, hτ, hψ⟩ := hQ
  refine ⟨.and (φ.reindex leftParamMap) (ψ.reindex rightParamMap), interleave σ τ,
    interleave_mem hσ hτ, fun V _ hv ρ hρ ↦ ?_⟩
  simp only [realize_and, realize_reindex, interleave_comp_leftParamMap,
    interleave_comp_rightParamMap]
  exact and_congr (hφ V hv ρ hρ) (hψ V hv ρ hρ)

theorem not (hP : Over M P) : Over M fun V ρ ↦ ¬ P V ρ := by
  obtain ⟨φ, σ, hσ, hφ⟩ := hP
  exact ⟨.not φ, σ, hσ, fun V _ hv ρ hρ ↦ not_congr (hφ V hv ρ hρ)⟩

theorem or (hP : Over M P) (hQ : Over M Q) : Over M fun V ρ ↦ P V ρ ∨ Q V ρ :=
  (hP.not.and hQ.not).not.of_iff fun _ _ _ _ _ ↦ by rw [not_and_or, not_not, not_not]

theorem imp (hP : Over M P) (hQ : Over M Q) : Over M fun V ρ ↦ P V ρ → Q V ρ :=
  (hP.and hQ.not).not.of_iff fun _ _ _ _ _ ↦ by simp

theorem iff (hP : Over M P) (hQ : Over M Q) : Over M fun V ρ ↦ P V ρ ↔ Q V ρ :=
  ((hP.imp hQ).and (hQ.imp hP)).of_iff fun _ _ _ _ _ ↦ iff_iff_implies_and_implies.symm

theorem reindex (hP : Over M P) (f : ℕ → ℕ) : Over M fun V ρ ↦ P V (ρ ∘ f) := by
  obtain ⟨φ, σ, hσ, hφ⟩ := hP
  refine ⟨φ.reindex (reindexInterleaveMap f), σ, hσ, fun V _ hv ρ hρ ↦ ?_⟩
  rw [realize_reindex, interleave_comp_reindexInterleaveMap]
  exact hφ V hv _ fun i ↦ hρ (f i)

theorem spec (hP : Over M P) {c : ZFSet.{u}} (hc : c ∈ M) :
    Over M fun V ρ ↦ P V (envCons c ρ) := by
  obtain ⟨φ, σ, hσ, hφ⟩ := hP
  refine ⟨φ.reindex specParamMap, envCons c σ, envCons_mem hc hσ, fun V _ hv ρ hρ ↦ ?_⟩
  rw [realize_reindex, interleave_comp_specParamMap]
  exact hφ V hv _ (envCons_mem (hv hc) hρ)

theorem ex (hP : Over M P) : Over M fun V ρ ↦ ∃ x ∈ V, P V (envCons x ρ) := by
  obtain ⟨φ, σ, hσ, hφ⟩ := hP
  refine ⟨.ex (φ.reindex consInterleaveMap), σ, hσ, fun V _ hv ρ hρ ↦ ?_⟩
  simp only [realize_ex, realize_reindex, envCons_interleave_comp]
  exact exists_congr fun x ↦ and_congr_right fun hx ↦ hφ V hv _ (envCons_mem hx hρ)

theorem all (hP : Over M P) : Over M fun V ρ ↦ ∀ x ∈ V, P V (envCons x ρ) :=
  hP.not.ex.not.of_iff fun _ _ _ _ _ ↦ by simp

end Over

namespace Iterand.StageNames

variable {M : CTM.{u}} (D : StageNames M) {β : ZFSet.{u}} {P : ForcingPoset M.carrier}
  {G : Set ZFSet.{u}} {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}

theorem value_mem (hβ : β ∈ M.carrier) (ho : P.one = ∅) (hG : IsGeneric P G) (i : ℕ) :
    D.value β P G i ∈ (M.extend P hG).carrier :=
  ⟨_, D.mem hβ P i, D.names β hβ P ho i, rfl⟩

/-- Add the check names of fixed parameters at odd indices. -/
@[expose]
noncomputable def withConstants (σ : ℕ → ZFSet.{u}) (hσ : ∀ i, σ i ∈ M.carrier) :
    StageNames M where
  code β p l := interleave (D.code β p l) (fun i ↦ check ∅ (σ i))
  terms i := by
    unfold interleave
    by_cases h : i % 2 = 0
    · simp only [h, ↓reduceIte]
      exact D.terms _
    · simp only [h, ↓reduceIte]
      exact .const (check_mem (empty_mem _) (hσ _))
  names β hβ P ho := interleave_mem (M := {x | IsName P.P x}) (D.names β hβ P ho)
    fun _ ↦ isName_check (ho ▸ P.one_mem_P) _

theorem value_withConstants {σ : ℕ → ZFSet.{u}} (hσ : ∀ i, σ i ∈ M.carrier)
    (ho : P.one = ∅) (hG : IsGeneric P G) :
    (D.withConstants σ hσ).value β P G = interleave (D.value β P G) σ := by
  funext i
  simp only [value, withConstants, Function.comp_apply, interleave]
  split
  · rfl
  · exact val_check (ho ▸ hG.one_mem) _

/-- Choose an extra name satisfying a formula with parameters in the ground model. -/
theorem chooseOver (hC : HasDefinableChoice M.carrier) (hR : Over M.carrier R)
    (h : ∀ β ∈ M.carrier, ∀ P : ForcingPoset M.carrier, P.one = ∅ →
      ∀ G (hG : IsGeneric P G), ∃ x ∈ (M.extend P hG).carrier,
        R (M.extend P hG).carrier (envCons x (D.value β P G))) :
    ∃ E : StageNames M, ∀ β ∈ M.carrier, ∀ P : ForcingPoset M.carrier, P.one = ∅ →
      ∀ G (hG : IsGeneric P G), R (M.extend P hG).carrier (E.value β P G) ∧
        ∀ i, E.value β P G (i + 1) = D.value β P G i := by
  obtain ⟨φ, σ, hσ, hφ⟩ := hR
  have hu : Uniform.{u} fun V _ ρ ↦ Realize V (φ.reindex consInterleaveMap) ρ :=
    ⟨_, fun _ _ _ _ ↦ Iff.rfl⟩
  obtain ⟨E, hE⟩ := (D.withConstants σ hσ).choose hC hu fun β hβ P ho G hG ↦ by
    obtain ⟨x, hx, h⟩ := h β hβ P ho G hG
    refine ⟨x, hx, ?_⟩
    rw [realize_reindex, value_withConstants _ hσ ho hG, envCons_interleave_comp]
    exact (hφ (M.extend P hG).carrier (subset_genericExtension P hG.one_mem) _
      (envCons_mem hx (D.value_mem hβ ho hG))).mpr h
  let F : StageNames M := {
    code := fun b p l ↦ envCons (E.code b p l 0) (D.code b p l)
    terms := .cons (E.terms 0) D.terms
    names := fun b hb P ho ↦ envCons_mem (M := {x | IsName P.P x})
      (E.names b hb P ho 0) (D.names b hb P ho) }
  refine ⟨F, fun β hβ P ho G hG ↦ ⟨?_, fun _ ↦ rfl⟩⟩
  obtain ⟨h, he⟩ := hE β hβ P ho G hG
  have hv : E.value β P G = envCons (E.value β P G 0) (interleave (D.value β P G) σ) := by
    rw [← value_withConstants _ hσ ho hG]
    funext i
    cases i
    · rfl
    · exact he _
  rw [hv, realize_reindex, envCons_interleave_comp] at h
  have hf : F.value β P G = envCons (E.value β P G 0) (D.value β P G) := by
    funext i
    cases i <;> rfl
  apply (hφ (M.extend P hG).carrier (subset_genericExtension P hG.one_mem) _
    (F.value_mem hβ ho hG)).mp
  rwa [hf]

/-- Realize an order given by a ground formula as an iterand on nice names. -/
theorem exists_iterand {X one : ZFSet.{u}} (hX : X ∈ M.carrier) (ht : one ∈ M.carrier)
    (hs : one ⊆ X)
    (Q : ∀ {β}, β ∈ M.carrier → ∀ P : ForcingPoset M.carrier, P.one = ∅ →
      ∀ {G} (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier)
    (hQ : ∀ {β} (hβ : β ∈ M.carrier) P ho {G} (hG : IsGeneric P G),
      (Q hβ P ho hG).one = one ∧ ∀ x ∈ (Q hβ P ho hG).P, x ⊆ X)
    (hR : Over M.carrier R)
    (h : ∀ {β} (hβ : β ∈ M.carrier) P ho {G} (hG : IsGeneric P G),
      ∀ x ∈ (M.extend P hG).carrier, ∀ y ∈ (M.extend P hG).carrier,
        R (M.extend P hG).carrier (envCons x (envCons y (D.value β P G))) ↔
          (Q hβ P ho hG).Le x y) :
    ∃ I : Iterand M, @I.poset = @Q ∧ I.names = niceN M.carrier (checkN X) := by
  obtain ⟨φ, σ, hσ, hφ⟩ := hR
  let f : ℕ → ℕ := fun | 0 => 0 | i + 1 => consInterleaveMap i + 1
  have hu : Uniform.{u} fun V _ ρ ↦
      Realize V ((φ.reindex consInterleaveMap).reindex f) ρ :=
    ⟨_, fun _ _ _ _ ↦ Iff.rfl⟩
  refine ⟨(D.withConstants σ hσ).iterand hX ht hs Q hQ hu ?_, rfl, rfl⟩
  intro β hβ P ho G hG x hx y hy
  rw [realize_reindex, value_withConstants _ hσ ho hG]
  have hf : envCons x (envCons y (interleave (D.value β P G) σ)) ∘ f =
      envCons x (envCons y (interleave (D.value β P G) σ) ∘ consInterleaveMap) := by
    funext i
    cases i <;> rfl
  rw [hf, envCons_interleave_comp, realize_reindex, envCons_interleave_comp]
  exact (hφ (M.extend P hG).carrier (subset_genericExtension P hG.one_mem) _
    (envCons_mem hx (envCons_mem hy (D.value_mem hβ ho hG)))).trans (h hβ P ho hG x hx y hy)

end Iterand.StageNames

end TopologyByExample.Forcing
