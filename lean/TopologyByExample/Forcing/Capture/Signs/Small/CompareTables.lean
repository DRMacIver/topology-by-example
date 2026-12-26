/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Compare

/-!
# Tables of comparisons on the levels

Lift the variables to a common level to see that equality of germs
is transitive. The tests of equality and of constant germs are
collected in two internal tables.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Levels

open Germ Program CaptureGuides CaptureVertices CaptureFrame Filter

variable {Ω π D I α β γ δ ε i j k f g h x y z E Q r w c s t a L : ZFSet.{u}} {P : Size.{u}}
  {R : ZFSet.{u} → Prop}

/-- Assertions made by the two tables. -/
def Correct (S A Ω π D E Q : ZFSet.{u}) :=
  (∀ i ∈ A, ∀ j ∈ A, ∀ x ∈ S, ∀ y ∈ S, same E i j x y ↔ Match Ω π D i j x y) ∧
    ∀ i ∈ A, ∀ x ∈ S, ∀ y ∈ S, fixed Q i x y ↔ Fixed D i x y

/-- Each table is a graph of tests. -/
structure Codes (V : Set ZFSet.{u}) (S B Ω π D E Q : ZFSet.{u}) : Prop where
  /-- The equality table is in the model. -/
  eq_mem : E ∈ V
  /-- The table of constants is in the model. -/
  fix_mem : Q ∈ V
  /-- Each equality test is a trace test. -/
  comparisons : ZFSet.IsFunc (ZFSet.prod (indices S B Ω) (indices S B Ω)) B E
  /-- Each test of a constant is a trace test. -/
  constants : ZFSet.IsFunc (indices S B Ω) B Q
  /-- The tables correctly identify the relations. -/
  fact : Correct S (indices S B Ω) Ω π D E Q

variable (K : Context V S X B Ω π P I) (H : Family V S B Ω π P D)

include K H

theorem codes : ∃ E Q, Codes V S B Ω π D E Q := by
  let A := indices S B Ω
  have ha : A ∈ V := indices_mem K.stored K.levels.indices
  have hS := K.stored.domain
  have hΩ := K.levels.indices
  have hπ := K.levels.mem
  have hD := H.mem
  let R (a e) := ∀ i ∈ A, ∀ j ∈ A, a = ZFSet.pair i j → ∀ x ∈ S, ∀ y ∈ S,
    row e x y ↔ Match Ω π D i j x y
  have hd : Definable2 V R := by
    unfold R Match read atLetter down height array Large row
    zfdef [def_app, app_mem,
      internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]
  have hr (a) (ha : a ∈ ZFSet.prod A A) : ∃ e ∈ B, R a e := by
    obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp ha
    have h := match_test K H hi hj
    refine ⟨_, h.test, fun i' _ j' _ he x hx y hy ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact row_code K.frame.alg.toDomain hx hy
  obtain ⟨E, he, hE, he'⟩ := exists_selector_of_definable (prod_mem ha ha) K.stored.tests hd hr
  let T (i e) := ∀ x ∈ S, ∀ y ∈ S, row e x y ↔ Fixed D i x y
  have ht : Definable2 V T := by
    unfold T Fixed Principal height array atLetter Large row
    zfdef [def_app, app_mem,
      internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]
  have hf (i) (hi : i ∈ A) : ∃ e ∈ B, T i e := by
    have h := fixed_test K H hi
    exact ⟨_, h.test, fun _ hx _ hy ↦ row_code K.frame.alg.toDomain hx hy⟩
  obtain ⟨Q, hq, hQ, hq'⟩ := exists_selector_of_definable ha K.stored.tests ht hf
  exact ⟨_, _, he, hq, hE, hQ, fun _ hi _ hj ↦ he' _
    (ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩) _ hi _ hj rfl, hq'⟩

theorem Codes.classes (h : Codes V S B Ω π D E Q) :
    Classes V S B (indices S B Ω) E Q where
  arrays := indices_mem K.stored K.levels.indices
  comparisons := h.eq_mem
  constants := h.fix_mem
  test _ _ hi hj := apply_mem_codomain h.comparisons (ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩)
  test_const _ hi := apply_mem_codomain h.constants hi
  refl i x hi hx := (h.fact.1 _ hi _ hi _ hx _ hx).mpr fun _ hg _ _ ↦
    ⟨_, (H.ultra _ hg).top, fun _ _ ↦ rfl⟩
  symm i j x y hi hj hx hy p := (h.fact.1 _ hj _ hi _ hy _ hx).mpr fun _ hg h₁ h₂ ↦
    (H.ultra _ hg).mono ((h.fact.1 _ hi _ hj _ hx _ hy).mp p _ hg h₂ h₁) fun _ _ he ↦ he.symm
  trans i j k x y z hi hj hk hx hy hz p q := by
    obtain ⟨γ, hγ, ha, hb, -⟩ := common K.levels (components hi).1 (components hk).1
    obtain ⟨δ, hδ, hc, hd, -⟩ := common K.levels hγ (components hj).1
    have h₁ : height i ⊆ δ := fun _ h ↦ hc (ha h)
    have h₂ : height k ⊆ δ := fun _ h ↦ hc (hb h)
    have he := (h.fact.1 _ hi _ hj _ hx _ hy).mp p _ hδ h₁ hd
    have he' := (h.fact.1 _ hj _ hk _ hy _ hz).mp q _ hδ hd h₂
    exact (h.fact.1 _ hi _ hk _ hx _ hz).mpr
      ((match_iff K H hi hk hx hz hδ h₁ h₂).mpr
        ((Eventually.and (f := letters (H.ultra _ hδ)) he he').mono fun _ h ↦ h.1.trans h.2))
  unique i x y z hi hx hy hz p q := by
    obtain ⟨_, _, h₁, h₂⟩ := (H.ultra _ (components hi).1).both
      ((h.fact.2 _ hi _ hx _ hy).mp p) ((h.fact.2 _ hi _ hx _ hz).mp q)
    exact h₁.symm.trans h₂
  stable i j x y z hi hj hx hy hz p q := by
    obtain ⟨γ, hγ, ha, hb, -⟩ := common K.levels (components hi).1 (components hj).1
    have he := (h.fact.1 _ hi _ hj _ hx _ hy).mp p _ hγ ha hb
    have he' := (fixed_iff K H hi hx hz hγ ha).mp ((h.fact.2 _ hi _ hx _ hz).mp q)
    exact (h.fact.2 _ hj _ hy _ hz).mpr ((fixed_iff K H hj hy hz hγ hb).mpr
      ((Eventually.and (f := letters (H.ultra _ hγ)) he he').mono fun _ h ↦ h.1.symm.trans h.2))
  agrees i j x y z hi hj hx hy hz p q := by
    refine (h.fact.1 _ hi _ hj _ hx _ hy).mpr fun γ hγ ha hb ↦ ?_
    have he := (fixed_iff K H hi hx hz hγ ha).mp ((h.fact.2 _ hi _ hx _ hz).mp p)
    have he' := (fixed_iff K H hj hy hz hγ hb).mp ((h.fact.2 _ hj _ hy _ hz).mp q)
    exact (Eventually.and (f := letters (H.ultra _ hγ)) he he').mono fun _ h ↦ h.1.trans h.2.symm

end Levels

end TopologyByExample.Forcing.CaptureSmall
