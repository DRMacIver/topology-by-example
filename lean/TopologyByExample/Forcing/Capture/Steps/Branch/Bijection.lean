/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.High
public import TopologyByExample.Forcing.TreePoset.Nodes
public import TopologyByExample.Forcing.RandomSouslin.Tree

/-!
# Internal Cantor–Schröder–Bernstein for labelling countable levels

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides
open CaptureVertices (def_app app_mem graph)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {A B f g : ZFSet.{u}}

/-- Least fixed point for the mutually defined parts. -/
private theorem fix (ha : A ∈ V) (hb : B ∈ V) (hf : f ∈ V) (hg : g ∈ V)
    (gi : IsInjection B A g) : ∃ R ∈ V, R ⊆ A ∧
    (∀ x ∈ A, x ∉ R → ∃ y ∈ B, apply g y = x) ∧
    ∀ y ∈ B, apply g y ∈ R ↔ ∃ x ∈ R, apply f x = y := by
  let Q (X : ZFSet.{u}) x := ∀ y ∈ B, apply g y = x → ∃ z ∈ X, apply f z = y
  have hQ : Definable2 V Q := by
    unfold Q
    zfdef [def_app, app_mem]
  have mono {X Y : ZFSet.{u}} (hxy : X ⊆ Y) {x} (h : Q X x) : Q Y x := by
    intro y hy he
    obtain ⟨z, hz, hf⟩ := h y hy he
    exact ⟨z, hxy hz, hf⟩
  let D := powersetIn V A
  have hd : D ∈ V := powersetIn_mem ha
  let R := ZFSet.sep (fun x ↦ ∀ X ∈ D, (∀ z ∈ A, Q X z → z ∈ X) → x ∈ X) A
  have hr : R ∈ V := sep_mem_of_definable (by zfdef [hQ]) ha
  have close : ∀ x ∈ A, Q R x → x ∈ R := by
    intro x hx h
    refine ZFSet.mem_sep.mpr ⟨hx, fun X hX hcl ↦ hcl _ hx (mono ?_ h)⟩
    exact fun _ hz ↦ (ZFSet.mem_sep.mp hz).2 X hX hcl
  have forward : ∀ x ∈ R, Q R x := by
    let L := ZFSet.sep (fun x ↦ Q R x) A
    have hl : L ∈ D := (mem_powersetIn ha).mpr
      ⟨sep_mem_of_definable (by zfdef [hQ]) ha, ZFSet.sep_subset⟩
    have hsub : L ⊆ R := fun _ hz ↦ close _ (ZFSet.mem_sep.mp hz).1 (ZFSet.mem_sep.mp hz).2
    intro x hx
    have hx' : x ∈ L := (ZFSet.mem_sep.mp hx).2 L hl fun _ hz h ↦
      ZFSet.mem_sep.mpr ⟨hz, mono hsub h⟩
    exact (ZFSet.mem_sep.mp hx').2
  have key (y) (hy : y ∈ B) : apply g y ∈ R ↔ ∃ x ∈ R, apply f x = y := by
    refine ⟨fun h ↦ forward _ h _ hy rfl, fun h ↦ close _ (apply_mem_codomain gi.1 hy) ?_⟩
    intro z hz he
    rw [gi.apply_inj hz hy he]
    exact h
  refine ⟨R, hr, ZFSet.sep_subset, ?_, key⟩
  intro x hx h
  by_contra hn
  exact h (close _ hx fun _ hy he ↦ (hn ⟨_, hy, he⟩).elim)

/-- Two injections suffice to obtain a bijection in the model. -/
theorem bijection_of_injections (ha : A ∈ V) (hb : B ∈ V) (h : HasInjectionIn V A B)
    (h' : HasInjectionIn V B A) : HasBijectionIn V A B := by
  obtain ⟨f, hf, fi⟩ := h
  obtain ⟨g, hg, gi⟩ := h'
  obtain ⟨R, hr, hRA, hmiss, key⟩ := fix ha hb hf hg gi
  let P x y := (x ∈ R ∧ apply f x = y) ∨ (x ∉ R ∧ apply g y = x)
  have hp : Definable2 V P := by
    unfold P
    zfdef [def_app, app_mem]
  obtain ⟨e, he, ht, hall⟩ := exists_selector_of_definable ha hb hp (by
    intro x hx
    by_cases h : x ∈ R
    · exact ⟨_, apply_mem_codomain fi.1 hx, .inl ⟨h, rfl⟩⟩
    obtain ⟨y, hy, he⟩ := hmiss _ hx h
    exact ⟨y, hy, .inr ⟨h, he⟩⟩)
  have rr x (hx : x ∈ A) (hrx : x ∈ R) : apply f x = apply e x :=
    ((hall _ hx).resolve_right fun h ↦ h.1 hrx).2
  have back x (hx : x ∈ A) (hrx : x ∉ R) : apply g (apply e x) = x :=
    ((hall _ hx).resolve_left fun h ↦ hrx h.1).2
  refine ⟨_, he, isInjection_of_apply_inj ht ?_, ht, ?_⟩
  · intro x hx z hz heq
    have hy := apply_mem_codomain ht hx
    by_cases h : apply g (apply e x) ∈ R
    · have hx' : x ∈ R := by
        by_contra hn
        exact hn ((back x hx hn) ▸ h)
      have hz' : z ∈ R := by
        by_contra hn
        rw [heq, back z hz hn] at h
        exact hn h
      exact fi.apply_inj hx hz ((rr _ hx hx').trans (heq.trans (rr _ hz hz').symm))
    have neg := mt (key _ hy).mpr h
    have hx' : x ∉ R := fun hv ↦ neg ⟨x, hv, rr _ hx hv⟩
    have hz' : z ∉ R := fun hv ↦ neg ⟨z, hv, (rr _ hz hv).trans heq.symm⟩
    exact (back _ hx hx').symm.trans ((congrArg (apply g) heq).trans (back _ hz hz'))
  intro y hy
  by_cases h : apply g y ∈ R
  · obtain ⟨x, hx, rfl⟩ := (key _ hy).mp h
    have hxa := hRA hx
    exact ⟨x, hxa, by rw [rr x hxa hx]; exact graph ht hxa⟩
  have hv := apply_mem_codomain gi.1 hy
  have heq := gi.apply_inj (apply_mem_codomain ht hv) hy (back _ hv h)
  have hmem := graph ht hv
  rw [heq] at hmem
  exact ⟨_, hv, hmem⟩


end TopologyByExample.Forcing.CaptureBranch
