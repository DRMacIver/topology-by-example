/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Monitor
public import TopologyByExample.Forcing.Capture.Signs.Small.Pledge
public import TopologyByExample.Forcing.Capture.Signs.Small.Standard

/-!
# Stability of the earlier decisions

Two provisional families over the same requests agree on earlier
pair comparisons and earlier numerical bounds, provided these
tests have been decided.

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

open Diagram

variable {C D' E' Q' c' q e d n m : ZFSet.{u}} {N : Device.{u}}

/-- A provisional completion claims the comparisons and canonical choices. -/
def Witness (S B Ω π r A C D E Q c : ZFSet.{u}) :=
  Pledge S B Ω π C D ∧ Coherent S A Ω π D E Q ∧ Standard S B r A E c

/-- All bounds on a candidate numerical field hold on the proposed filter. -/
def Valid (N : Device.{u}) (q U e t d : ZFSet.{u}) :=
  Large U (fun l ↦ N.bounded q e t l d) ∧
    ∀ m ∈ ZFSet.omega, Large U fun l ↦ N.faint q e t l m

/-- Agreement on all rows of earlier tests. -/
def Settled (S Ω L δ D D' : ZFSet.{u}) :=
  ∀ α ∈ Ω, α ∈ δ → ∀ t ∈ S, ∀ R, Old L R t →
    (Large (apply D α) R ↔ Large (apply D' α) R)

theorem settled (hr : Locked S B Ω π C (early B r δ) δ)
    (h : Pledge S B Ω π C D) (h' : Pledge S B Ω π C D') :
    Settled S Ω (early B r δ) δ D D' :=
  fun _ hα hδ _ ht _ he ↦ hr.agree early_sub h h' hα hδ ht he

theorem Settled.valid (h : Settled S Ω (early B r δ) δ D D')
    (hm : Monitor S B Ω π r s δ N q) (hα : α ∈ Ω) (ha : α ∈ δ)
    (he : e ∈ early B r δ) (ht : t ∈ S) (hd : d ∈ ZFSet.omega) :
    Valid N q (apply D α) e t d ↔ Valid N q (apply D' α) e t d := by
  obtain ⟨x, hx, ho⟩ := hm.bounds _ he _ ht _ hd
  refine and_congr (h _ hα ha _ hx _ ho) (forall_congr' fun m ↦ forall_congr' fun hm' ↦ ?_)
  obtain ⟨y, hy, ho⟩ := hm.sizes _ he _ ht _ hm'
  exact h _ hα ha _ hy _ ho

theorem Monitor.lift (hm : Monitor S B Ω π r s δ N q)
    (hi : i ∈ early (indices S B Ω) s δ)
    (hγ : γ ∈ Ω) (hδ : γ ∈ δ) (hle : height i ⊆ γ) :
    ∃ g ∈ early B r δ, Array S B g ∧
      ∀ t ∈ S, ∀ l ∈ ZFSet.omega, atLetter g t l = read π γ i t l := by
  have h := early_sub hi
  obtain ⟨h₁, h₂⟩ := (hm.align _ h).mp hi
  exact (hm.raise _ (components h).1 h₁ _ hγ hδ hle).array _ h₂ (components h).2

theorem Settled.equal (h : Settled S Ω (early B r δ) δ D D') (a : Domain S)
    (T : CaptureGuides.Levels V Ω π) (hm : Monitor S B Ω π r s δ N q)
    (h₁ : Coherent S (indices S B Ω) Ω π D E Q)
    (h₂ : Coherent S (indices S B Ω) Ω π D' E' Q')
    (hi : i ∈ early (indices S B Ω) s δ) (hj : j ∈ early (indices S B Ω) s δ)
    (hx : x ∈ S) (hy : y ∈ S) :
    same E i j x y ↔ same E' i j x y := by
  have hi' := early_sub hi
  have hj' := early_sub hj
  obtain ⟨γ, hg, ha, hb, he⟩ := common T (components hi').1 (components hj').1
  have hδ : γ ∈ δ := he.elim (fun e ↦ e ▸ ((hm.align _ hi').mp hi).1)
    (fun e ↦ e ▸ ((hm.align _ hj').mp hj).1)
  obtain ⟨f, hf, hf', he⟩ := hm.lift hi hg hδ ha
  obtain ⟨g, hg', hg'', he'⟩ := hm.lift hj hg hδ hb
  obtain ⟨b, hb', hh⟩ := hm.ops.equal _ hf hf' _ hg' hg''
  rw [h₁.1 _ hi' _ hj' _ hx _ hy _ hg ha hb, h₂.1 _ hi' _ hj' _ hx _ hy _ hg ha hb]
  exact h _ hg hδ _ (a.pair hx hy) _ ⟨_, hb', fun l hl ↦ by
    rw [hh _ hx _ hy _ hl, he _ hx _ hl, he' _ hy _ hl]⟩

theorem Settled.fixed (h : Settled S Ω (early B r δ) δ D D') (a : Domain S)
    (hm : Monitor S B Ω π r s δ N q)
    (h₁ : Coherent S (indices S B Ω) Ω π D E Q)
    (h₂ : Coherent S (indices S B Ω) Ω π D' E' Q')
    (hi : i ∈ early (indices S B Ω) s δ) (hx : x ∈ S) (hy : y ∈ S) :
    Germ.fixed Q i x y ↔ Germ.fixed Q' i x y := by
  have hi' := early_sub hi
  obtain ⟨hδ, he⟩ := (hm.align _ hi').mp hi
  obtain ⟨b, hb, hh⟩ := hm.ops.scalar _ he (components hi').2
  rw [h₁.2 _ hi' _ hx _ hy, h₂.2 _ hi' _ hx _ hy]
  exact h _ (components hi').1 hδ _ (a.pair hx hy)
    (fun l ↦ atLetter (array i) x l = y) ⟨_, hb, hh _ hx _ hy⟩

theorem Witness.agreement (K : Context V S X B Ω π P I) (hr : Ranked V B r)
    (hm : Monitor S B Ω π r s δ N q) (hl : Locked S B Ω π C (early B r δ) δ)
    (h : Witness S B Ω π r (indices S B Ω) C D E Q c)
    (h' : Witness S B Ω π r (indices S B Ω) C D' E' Q' c') :
    Agreement S (indices S B Ω) s δ E Q c E' Q' c' := by
  have he := settled hl h.1 h'.1
  have eq := fun i hi j hj x hx y hy ↦
    he.equal (i := i) (j := j) (x := x) (y := y) K.frame.alg.toDomain K.levels hm
      h.2.1 h'.2.1 hi hj hx hy
  exact ⟨eq, fun _ hi _ hx _ hy ↦ he.fixed K.frame.alg.toDomain hm h.2.1 h'.2.1 hi hx hy,
    fun i hi ↦ Standard.agree K.frame.alg hr h.2.2 h'.2.2 (early_sub hi) (eq _ hi _ hi)⟩

end Levels

end TopologyByExample.Forcing.CaptureSmall
