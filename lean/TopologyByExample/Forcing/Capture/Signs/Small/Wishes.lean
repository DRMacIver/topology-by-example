/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Demand
public import TopologyByExample.Forcing.Capture.Signs.Small.ReduceNames

/-!
# Combining sign demands from different levels

At a common upper level the prescription of a sign depends only
on the germ. For a moving variable it is therefore among the
feasible demands on that level.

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

variable {W Y Z U A v l : ZFSet.{u}}

variable (K : Context V S X B Ω π P I) (H : Family V S B Ω π P D)
  (hc : Codes V S B Ω π D E Q)
  (J : Catalogue V S X B (indices S B Ω) E Q s w c)

/-- The signs prescribed on variable lists at one common level. -/
def Wish (S B Ω π D E Q s w c k Z γ : ZFSet.{u}) (F : Name.{u}) :=
  ∃ i ∈ indices S B Ω, height i ⊆ γ ∧ ∃ t ∈ S,
    Large (apply D γ) (fun l ↦ F l = read π γ i t l) ∧
    Wanted S (indices S B Ω) E Q s w c k Z i t

include H in
theorem compatible (hγ : γ ∈ Ω) :
    Compatible (apply D γ) (Wish S B Ω π D E Q s w c k Z γ) := by
  have hu := H.ultra _ hγ
  have h {F G : Name.{u}} (he : Large (apply D γ) (fun l ↦ F l = G l))
      (h : Wish S B Ω π D E Q s w c k Z γ F) : Wish S B Ω π D E Q s w c k Z γ G := by
    obtain ⟨i, hi, hi', t, ht, hf, hw⟩ := h
    exact ⟨_, hi, hi', _, ht, (Eventually.and (f := letters hu) he hf).mono fun _ hh ↦
      hh.1.symm.trans hh.2, hw⟩
  exact fun F G he ↦ ⟨h he, h (hu.mono he fun _ _ e ↦ e.symm)⟩

include K H hc J in
theorem wish_iff (hz : Z ∈ B) (hi : i ∈ indices S B Ω) (ht : t ∈ S)
    (hγ : γ ∈ Ω) (ha : height i ⊆ γ) :
    Wish S B Ω π D E Q s w c k Z γ (read π γ i t) ↔
      Wanted S (indices S B Ω) E Q s w c k Z i t := by
  constructor
  · rintro ⟨j, hj, hb, u, hu, he, z, hz', hh⟩
    have eq := (hc.fact.1 _ hi _ hj _ ht _ hu).mpr
      ((match_iff K H hi hj ht hu hγ ha hb).mpr he)
    exact ⟨_, hz', J.same_tagged K.frame.alg hj hi hu ht (K.frame.alg.sub hz hz')
      (J.symm hi hj ht hu eq) hh⟩
  exact fun hh ↦ ⟨_, hi, ha, _, ht, ⟨_, (H.ultra _ hγ).top, fun _ _ ↦ rfl⟩, hh⟩

include K H hc in
theorem moving (hi : i ∈ indices S B Ω) (ht : t ∈ S)
    (hγ : γ ∈ Ω) (ha : height i ⊆ γ) (hm : Moving S Q i t) :
    ∀ z ∈ S, Large (apply D γ) fun l ↦ read π γ i t l ≠ z := by
  intro z hz
  have hi' := trans (indices_mem K.stored K.levels.indices) hi
  have ht' := trans K.stored.domain ht
  have hz' := trans K.stored.domain hz
  have hγ' := trans K.levels.indices hγ
  have hπ := K.levels.mem
  have hd : Definable1 V fun l ↦ read π γ i t l = z := by
    unfold read atLetter down height array
    zfdef [def_app, app_mem,
      internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]
  exact (decide (H.ultra _ hγ) hd).resolve_left fun h ↦
    hm ⟨_, hz, (hc.fact.2 _ hi _ ht _ hz).mpr ((fixed_iff K H hi ht hz hγ ha).mpr h)⟩

theorem trivial_case (a : Domain S) (hops : Ops S B L) (hu : Ultra V U)
    (hy : ZFSet.omega ⊆ Y) (σ : Name.{u} → Prop) (h : ∀ l ∈ ZFSet.omega, R l) :
    Feasible S B L Y U Z σ R :=
  (Feasible.old hops hy (Old.top a hops) ⟨_, hu.top, fun _ _ ↦ trivial⟩).mono
    fun _ hl _ ↦ h _ hl

include K H hc J in
theorem literal_feasible (hm : Monitor S B Ω π r s δ N q)
    (hi : i ∈ early (indices S B Ω) s δ) (ht : t ∈ S)
    (hγ : γ ∈ Ω) (hδ : γ ∈ δ) (ha : height i ⊆ γ)
    (hz : Z ∈ B) (hw : W ∈ early B r δ) (hω : ZFSet.omega ⊆ W) (hy : W ⊆ Y) :
    Feasible S B (early B r δ) Y (apply D γ) Z (Wish S B Ω π D E Q s w c k Z γ)
      (fun l ↦ Literal S (indices S B Ω) E Q s w c k Z W i t (down π γ (height i) l)) := by
  have a := K.frame.alg.toDomain
  have hu := H.ultra _ hγ
  have hω' : ZFSet.omega ⊆ Y := fun _ h ↦ hy (hω h)
  by_cases hex : Inside W i t ∧ Moving S Q i t
  · have hi' := early_sub hi
    have h₁ {l} (hl : l ∈ ZFSet.omega) := K.levels.letter hγ (components hi').1 ha hl
    have h₂ : Moves S B (early B r δ) W (apply D γ) (read π γ i t) := by
      obtain ⟨g, hg, hg', he⟩ := hm.lift hi hγ hδ ha
      have hh : Names S B (early B r δ) (read π γ i t) t := ⟨_, hg, hg', he _ ht⟩
      exact ⟨hh.track a hm.ops ht, fun _ hl ↦ hex.1 _ (h₁ hl),
        moving K H hc hi' ht hγ ha hex.2⟩
    refine ⟨_, hw, hω, hy, (Admissible.name a hm.ops hu h₂).mono ?_⟩
    intro l _ hh _ _
    exact hh.trans (wish_iff K H hc J hz hi' ht hγ ha)
  exact trivial_case a hm.ops hu hω' _ (fun _ _ h₁ h₂ ↦ (hex ⟨h₁, h₂⟩).elim)

include K H in
theorem numeric_feasible (hm : Monitor S B Ω π r s δ N q) (hn : N.Correct q)
    (hα : α ∈ Ω) (ha : α ∈ δ) (ht : t ∈ S) (hγ : γ ∈ Ω) (hδ : γ ∈ δ)
    (hle : α ⊆ γ) (hw : W ∈ early B r δ) (hω : ZFSet.omega ⊆ W) (hy : W ⊆ Y)
    (hv : v ∈ early B r δ) (hv' : Basis S B W v) (he : e ∈ early B r δ)
    (hd : d ∈ ZFSet.omega) (hn' : n ∈ ZFSet.omega) (σ : Name.{u} → Prop) :
    Feasible S B (early B r δ) Y (apply D γ) Z σ
      (fun l ↦ Numeric N q (apply D α) Z v e d n t (down π γ α l)) := by
  have a := K.frame.alg.toDomain
  have hu := H.ultra _ hγ
  by_cases hh : Valid N q (apply D α) e t d
  · obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn'
    let G : Field.{u} :=
      (seq v t, fun l ↦ series e (ZFSet.pair t (down π γ α l)))
    have hG : Light S B (early B r δ) W (apply D γ) d G := by
      obtain ⟨g, hg, he'⟩ := (hm.raise _ hα ha _ hγ hδ hle).field e he
      have h₁ : Reads S B (early B r δ) W G t := ⟨_, hv, hv', rfl, _, hg, he' _ ht⟩
      exact ⟨h₁.track K.frame hm.ops ht, hu.mono (H.lift hγ hα hle hh.1) fun _ _ h ↦
        (hn.bounded ..).mp h, fun m ↦ hu.mono
        (H.lift hγ hα hle (hh.2 _ (zfNat_mem_omega m))) fun _ _ h ↦ (hn.faint ..).mp h⟩
    refine ⟨_, hw, hω, hy, (Admissible.field (n := n) a hm.ops hu hG).mono ?_⟩
    exact fun _ _ h _ ↦ (hn.pass ..).mpr h
  exact trivial_case a hm.ops hu (fun _ h ↦ hy (hω h)) _ (fun _ _ h ↦ (hh h).elim)

include K H in
theorem earlier_feasible (hm : Monitor S B Ω π r s δ N q)
    (hα : α ∈ Ω) (ha : α ∈ δ) (ht : t ∈ S) (hγ : γ ∈ Ω) (hδ : γ ∈ δ)
    (hle : α ⊆ γ) (hy : ZFSet.omega ⊆ Y) (hg : g ∈ early B r δ)
    (he : Large (apply D α) (row g t)) (σ : Name.{u} → Prop) :
    Feasible S B (early B r δ) Y (apply D γ) Z σ (fun l ↦ row g t (down π γ α l)) := by
  obtain ⟨b, hb, hh⟩ := (hm.raise _ hα ha _ hγ hδ hle).prior _ hg
  have h : Old (early B r δ) (fun l ↦ row g t (down π γ α l)) t := ⟨_, hb, hh _ ht⟩
  exact Feasible.old hm.ops hy (h.track K.frame.alg.toDomain hm.ops ht) (H.lift hγ hα hle he)

end Levels

end TopologyByExample.Forcing.CaptureSmall
