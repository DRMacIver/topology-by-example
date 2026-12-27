/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Pure
public import TopologyByExample.Forcing.Logic.ZFC

/-!
# First-order formulas with specified parameters in transitive models

A code chart may depend on an arbitrary choice of enumeration. Keep the
chart as a free variable and track which assignments supply it. For
predicates needing no parameters, universal closure gives sentences whose
truth in a transitive model can be used with first-order soundness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u v

open ZFSet

/-- The predicate P has one formula in all transitive models under the specified
assignment condition H. This condition tracks the meaning of any parameters. -/
structure Expresses (P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop)
    (H : (ℕ → ZFSet.{u}) → Prop := fun _ => True) : Prop where
  /-- Uniformity of the formula across all the indicated models and parameters. -/
  exists_formula : ∃ φ : ZFFormula, ∀ (N : Set ZFSet.{u}) [TransitiveModel N],
    ∀ ρ, (∀ i, ρ i ∈ N) → H ρ → (Realize N φ ρ ↔ P N ρ)

/-- A parameter-free assertion expressible by a single closed sentence. -/
structure Sentential (P : Set ZFSet.{u} → Prop) : Prop where
  /-- Simultaneous agreement over all transitive models. -/
  exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N], Satisfies N φ ↔ P N

namespace Expresses

variable {P Q : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} {H H' : (ℕ → ZFSet.{u}) → Prop}

theorem of_pure (h : PureFormula P) : Expresses P H := by
  obtain ⟨φ, hp⟩ := h
  exact ⟨φ, fun N _ ρ hρ _ => hp N TransitiveModel.trans ρ hρ⟩

theorem of_delta {p : (ℕ → ZFSet.{u}) → Prop} (h : PureDelta0 p) :
    Expresses (fun _ ρ => p ρ) H :=
  of_pure h.toPureFormula

theorem weaken (h : Expresses P H) (k : ∀ ρ, H' ρ → H ρ) : Expresses P H' := by
  obtain ⟨φ, hp⟩ := h
  exact ⟨φ, fun N _ ρ hρ hh => hp N ρ hρ (k ρ hh)⟩

theorem of_iff (h : Expresses P H)
    (he : ∀ (N : Set ZFSet.{u}) [TransitiveModel N],
      ∀ ρ, (∀ i, ρ i ∈ N) → H ρ → (P N ρ ↔ Q N ρ)) : Expresses Q H := by
  obtain ⟨φ, hp⟩ := h
  exact ⟨φ, fun N _ ρ hρ hh => (hp N ρ hρ hh).trans (he N ρ hρ hh)⟩

theorem reindex (h : Expresses P H) (f : ℕ → ℕ) :
    Expresses (fun N ρ => P N (ρ ∘ f)) (fun ρ => H (ρ ∘ f)) := by
  obtain ⟨φ, hp⟩ := h
  refine ⟨φ.reindex f, fun N _ ρ hρ hh => ?_⟩
  rw [realize_reindex]
  exact hp N (ρ ∘ f) (fun i => hρ (f i)) hh

theorem not (h : Expresses P H) : Expresses (fun N ρ => ¬ P N ρ) H := by
  obtain ⟨φ, hp⟩ := h
  exact ⟨.not φ, fun N _ ρ hρ hh => not_congr (hp N ρ hρ hh)⟩

theorem and (h : Expresses P H) (k : Expresses Q H) :
    Expresses (fun N ρ => P N ρ ∧ Q N ρ) H := by
  obtain ⟨φ, hp⟩ := h
  obtain ⟨ψ, hq⟩ := k
  exact ⟨.and φ ψ, fun N _ ρ hρ hh => and_congr (hp N ρ hρ hh) (hq N ρ hρ hh)⟩

theorem imp (h : Expresses P H) (k : Expresses Q H) :
    Expresses (fun N ρ => P N ρ → Q N ρ) H := by
  obtain ⟨φ, hp⟩ := h
  obtain ⟨ψ, hq⟩ := k
  exact ⟨.imp φ ψ, fun N _ ρ hρ hh => by rw [realize_imp, hp N ρ hρ hh, hq N ρ hρ hh]⟩

theorem ex (h : Expresses P (fun ρ => H (ρ ∘ Nat.succ))) :
    Expresses (fun N ρ => ∃ x ∈ N, P N (envCons x ρ)) H := by
  obtain ⟨φ, hp⟩ := h
  refine ⟨.ex φ, fun N _ ρ hρ hh => ?_⟩
  rw [realize_ex]
  refine exists_congr fun x => and_congr_right fun hx => hp N (envCons x ρ) ?_ hh
  rintro (_ | i)
  · exact hx
  · exact hρ i

theorem all (h : Expresses P (fun ρ => H (ρ ∘ Nat.succ))) :
    Expresses (fun N ρ => ∀ x ∈ N, P N (envCons x ρ)) H := by
  obtain ⟨φ, hp⟩ := h
  refine ⟨.all φ, fun N _ ρ hρ hh => ?_⟩
  rw [realize_all]
  refine forall_congr' fun x => imp_congr_right fun hx => hp N (envCons x ρ) ?_ hh
  rintro (_ | i)
  · exact hx
  · exact hρ i

theorem bex (i : ℕ) (h : Expresses P (fun ρ => H (ρ ∘ Nat.succ))) :
    Expresses (fun N ρ => ∃ x ∈ ρ i, P N (envCons x ρ)) H := by
  obtain ⟨φ, hp⟩ := h
  refine ⟨.bex i φ, fun N _ ρ hρ hh => ?_⟩
  rw [realize_bex_of_transitive TransitiveModel.trans (hρ i)]
  refine exists_congr fun x => and_congr_right fun hx => hp N (envCons x ρ) ?_ hh
  rintro (_ | j)
  · exact TransitiveModel.trans (hρ i) hx
  · exact hρ j

theorem ball (i : ℕ) (h : Expresses P (fun ρ => H (ρ ∘ Nat.succ))) :
    Expresses (fun N ρ => ∀ x ∈ ρ i, P N (envCons x ρ)) H := by
  obtain ⟨φ, hp⟩ := h
  refine ⟨.ball i φ, fun N _ ρ hρ hh => ?_⟩
  rw [realize_ball_of_transitive TransitiveModel.trans (hρ i)]
  refine forall_congr' fun x => imp_congr_right fun hx => hp N (envCons x ρ) ?_ hh
  rintro (_ | j)
  · exact TransitiveModel.trans (hρ i) hx
  · exact hρ j

theorem sentence {p : Set ZFSet.{u} → Prop} (h : Expresses (fun N _ => p N)) :
    Sentential p := by
  obtain ⟨φ, hp⟩ := h
  refine ⟨_, isSentence_closeAll φ, fun N _ => ?_⟩
  exact realize_closeAll TransitiveModel.nonempty _ φ (p N)
    (fun ρ hρ => hp N ρ hρ trivial) _ (fun _ => TransitiveModel.empty_mem N)

/-- A uniform formula specializes to a definition in any one transitive model. -/
theorem definable (h : Expresses P) (N : Set ZFSet.{u}) [TransitiveModel N] :
    DefinablePred N (P N) := by
  obtain ⟨φ, hp⟩ := h
  refine ⟨φ.reindex (2 * ·), fun _ => ∅, fun _ => TransitiveModel.empty_mem N,
    fun ρ hρ => ?_⟩
  rw [realize_reindex,
    show interleave ρ (fun _ => ∅) ∘ (2 * ·) = ρ from funext (interleave_even _ _)]
  exact (hp N ρ hρ trivial).symm

theorem exists_set (h : Expresses P) :
    Expresses (fun N ρ => ∃ x ∈ N, P N (envCons x ρ)) :=
  ex (H := fun _ => True) h

theorem forall_set (h : Expresses P) :
    Expresses (fun N ρ => ∀ x ∈ N, P N (envCons x ρ)) :=
  all (H := fun _ => True) h

theorem exists_mem (i : ℕ) (h : Expresses P) :
    Expresses (fun N ρ => ∃ x ∈ ρ i, P N (envCons x ρ)) :=
  bex (H := fun _ => True) i h

theorem forall_mem (i : ℕ) (h : Expresses P) :
    Expresses (fun N ρ => ∀ x ∈ ρ i, P N (envCons x ρ)) :=
  ball (H := fun _ => True) i h

theorem iff (h : Expresses P) (k : Expresses Q) :
    Expresses (fun N ρ => P N ρ ↔ Q N ρ) :=
  ((h.imp k).and (k.imp h)).of_iff fun _ _ _ _ _ => iff_iff_implies_and_implies.symm

theorem nat (i : ℕ) :
    Expresses.{u} (fun _ ρ => ρ i ∈ omega) := by
  have hp : Expresses.{u} (fun N ρ => ∃ w ∈ N, w = omega ∧ ρ i ∈ w) :=
    (of_delta ((PureDelta0.isOmega 0).and (PureDelta0.mem (i + 1) 0))).exists_set
  refine hp.of_iff fun _ _ _ _ _ => ⟨?_, ?_⟩
  · rintro ⟨_, _, rfl, h⟩
    exact h
  · exact fun h => ⟨_, TransitiveModel.omega_mem, rfl, h⟩

theorem exists_nat (h : Expresses P) :
    Expresses (fun N ρ => ∃ x ∈ omega, P N (envCons x ρ)) := by
  refine ((nat 0).and h).exists_set.of_iff fun N _ ρ _ _ => exists_congr fun x => ?_
  exact ⟨fun k => k.2, fun k => ⟨TransitiveModel.trans TransitiveModel.omega_mem k.1, k⟩⟩

theorem forall_nat (h : Expresses P) :
    Expresses (fun N ρ => ∀ x ∈ omega, P N (envCons x ρ)) := by
  refine ((nat 0).imp h).forall_set.of_iff fun N _ ρ _ _ => forall_congr' fun x => ?_
  exact ⟨fun k hx => k (TransitiveModel.trans TransitiveModel.omega_mem hx) hx,
    fun k _ => k⟩

end Expresses

theorem Sentential.not_refutable {P : Set ZFSet.{u} → Prop} (h : Sentential P)
    {N : Set ZFSet.{u}} [TransitiveModel N] (hp : P N) :
    ∃ φ : ZFFormula, φ.IsSentence ∧
      (∀ (M : Set ZFSet.{u}) [TransitiveModel M], Satisfies M φ ↔ P M) ∧
      ¬ Provable zfcTheory (.not φ) := by
  obtain ⟨φ, hφ, he⟩ := h
  refine ⟨φ, hφ, he, fun hpr => ?_⟩
  have hn : Satisfies N (.not φ) :=
    hpr.satisfies_of_sentences isSentence_zfcTheory satisfies_zfcTheory
  exact hn ((he N).mpr hp)

end TopologyByExample.Forcing.Reflection
