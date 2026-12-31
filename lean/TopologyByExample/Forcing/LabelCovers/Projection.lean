/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Tails
public import TopologyByExample.Forcing.LabelCovers.Tests

/-!
# Approximations by petals avoiding prescribed vertices

Each term may carry any of several petals of a fixed size. If the terms with arbitrarily high
petals approximate a tuple, a bounded part of the list suffices to approximate it while avoiding
any finite set of rows of the relation. For a fixed cutoff on indices and supports we allow
the cutoff on agreement tests to vary. This makes the set of such tuples closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {R B H n f J k α β ξ b : ZFSet.{u}} {A : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Those indices able to carry a petal of size `k` above the bound. -/
def high (V : Set ZFSet.{u}) [TransitiveModel V] (J k : ZFSet.{u})
    (A : ZFSet.{u} → ZFSet.{u} → Prop) (α : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun i ↦ ∃ s ∈ finSubsetsIn V (aleph1In V),
    (∀ x ∈ s, x ∉ α) ∧ HasBijectionIn V k s ∧ A i s) J

/-- The index and the petal are below `ξ`. Agreement is tested above `θ`, and a matching
petal must avoid the prescribed rows. -/
def ProjectsAt (V : Set ZFSet.{u}) [TransitiveModel V] (R H n J f : ZFSet.{u})
    (A : ZFSet.{u} → ZFSet.{u} → Prop) (ξ b θ : ZFSet.{u}) : Prop :=
  ∀ F ∈ finSubsetsIn V (aleph1In V), ∀ D ∈ finSubsetsIn V (aleph1In V), (∀ d ∈ D, d ∉ θ) →
    ∃ i ∈ J, i ∈ ξ ∧ Agree H n D b (apply f i) ∧
      ∃ s ∈ finSubsetsIn V (aleph1In V), s ⊆ ξ ∧ A i s ∧ Misses R s F

/-- Approximation with no fixed cutoff on agreement tests. -/
def Projects (V : Set ZFSet.{u}) [TransitiveModel V] (R H n J f : ZFSet.{u})
    (A : ZFSet.{u} → ZFSet.{u} → Prop) (ξ b : ZFSet.{u}) : Prop :=
  ∃ θ ∈ aleph1In V, ProjectsAt V R H n J f A ξ b θ

theorem high_mem (hJ : J ∈ V) (hk : k ∈ ZFSet.omega) (ha : Definable2 V A)
    (hα : α ∈ aleph1In V) : high V J k A α ∈ V := by
  have hkV := trans (omega_mem (M := V)) hk
  have hαV := trans aleph1In_mem hα
  have hfin := finSubsetsIn_mem (aleph1In_mem (M := V))
  have hb := definable_hasBijectionIn (V := V)
  exact sep_mem_of_definable (by zfdef [hb, ha]) hJ

theorem def_projectsAt (hR : R ∈ V) (hH : H ∈ V) (hn : n ∈ V) (hJ : J ∈ V)
    (hf : f ∈ V) (ha : Definable2 V A) : Definable3 V (ProjectsAt V R H n J f A) := by
  have hfin := finSubsetsIn_mem (aleph1In_mem (M := V))
  have hm := def_misses hR
  have hd := def_agree hH hn
  unfold ProjectsAt
  zfdef [ha, hm, hd]

theorem def_projects (hR : R ∈ V) (hH : H ∈ V) (hn : n ∈ V) (hJ : J ∈ V)
    (hf : f ∈ V) (ha : Definable2 V A) : Definable2 V (Projects V R H n J f A) := by
  have hd := def_projectsAt hR hH hn hJ hf ha
  unfold Projects
  zfdef [hd]

theorem Projects.mono (h : Projects V R H n J f A α b) (hβ : β ∈ aleph1In V)
    (hlt : α ∈ β) : Projects V R H n J f A β b := by
  obtain ⟨θ, hθ, hw⟩ := h
  refine ⟨θ, hθ, fun F hF D hD he ↦ ?_⟩
  obtain ⟨i, hi, hiα, hm, s, hs, hsα, ha, hf⟩ := hw F hF D hD he
  exact ⟨i, hi, mem_aleph1In_trans hβ hiα hlt, hm, s, hs,
    fun _ hx ↦ mem_aleph1In_trans hβ (hsα hx) hlt, ha, hf⟩

/-- With a fixed bound on indices and supports, the approximation test is closed. -/
theorem closed_projects (hR : R ∈ V) (hH : H ∈ V) (hn : n ∈ V) (hJ : J ∈ V)
    (hf : f ∈ V) (ha : Definable2 V A) (hξ : ξ ∈ aleph1In V) :
    Closed V B H n (Projects V R H n J f A ξ) := by
  intro I hI _ g hg _ b _ hh he
  have hξV := trans aleph1In_mem hξ
  have hd := def_projectsAt hR hH hn hJ hf ha
  obtain ⟨θ, hθ, hw⟩ := he.bound hI
    (R := fun i η ↦ ProjectsAt V R H n J f A ξ (apply g i) η) (by zfdef [hd]) hh
  refine ⟨θ, hθ, fun F hF D hD ht ↦ ?_⟩
  obtain ⟨i, -, η, hη, hu, hb⟩ := hw D hD ht
  obtain ⟨j, hj, hjξ, hc, hs⟩ := hu F hF D hD fun d hd' hx ↦ ht d hd' (mem_aleph1In_trans hθ hx hη)
  exact ⟨j, hj, hjξ, hb.trans hc, hs⟩

/-- The projection argument using filter bases on bounded supports. -/
theorem Blocks.projects (h : Blocks V R) (hH : H ∈ V) (hn : n ∈ V)
    (hJ : J ∈ V) (hs : J ⊆ aleph1In V) (hf : f ∈ V) (hb : b ∈ V)
    (hk : k ∈ ZFSet.omega) (ha : Definable2 V A)
    (hu : ∀ α ∈ aleph1In V, Approx V H n f (high V J k A α) b) :
    ∃ ξ ∈ aleph1In V, Projects V R H n J f A ξ b := by
  let P (β D s : ZFSet.{u}) : Prop := ∃ i ∈ J, i ∈ β ∧ Agree H n D b (apply f i) ∧ A i s
  have hd := def_agree hH hn
  have hp : Definable3 V P := by zfdef [hd, ha]
  have hm : ∀ β ∈ aleph1In V, ∀ D E : ZFSet.{u}, D ⊆ E → ∀ s, P β E s → P β D s := by
    rintro β _ D E hde s ⟨i, hi, hiβ, he, hs⟩
    exact ⟨i, hi, hiβ, fun d h ↦ he d (hde h), hs⟩
  obtain ⟨ξ, hξ, hw⟩ := h.reflect hk (H := fun β d ↦ d ∉ β) (by zfdef) hp hm fun α hα ↦ by
    have hfin := finSubsetsIn_mem (aleph1In_mem (M := V))
    have hαV := trans aleph1In_mem hα
    have hkV := trans (omega_mem (M := V)) hk
    have hbij := definable_hasBijectionIn (V := V)
    let T (i γ : ZFSet.{u}) : Prop := i ∈ γ ∧ ∃ s ∈ finSubsetsIn V (aleph1In V),
      s ⊆ γ ∧ (∀ x ∈ s, x ∉ α) ∧ HasBijectionIn V k s ∧ A i s
    have ht : Definable2 V T := by zfdef [ha, hbij]
    obtain ⟨β, hβ, hl⟩ := (hu α hα).bound (high_mem hJ hk ha hα) ht fun i hi ↦ by
      obtain ⟨hi, s, hs', hαs, hsz, hA⟩ := ZFSet.mem_sep.mp hi
      obtain ⟨γ, hγ, hh⟩ := bound_fin (insert_mem_finSubsetsIn aleph1In_mem (hs hi) hs')
      exact ⟨γ, hγ, hh (ZFSet.mem_insert _ _), s, hs',
        fun _ hx ↦ hh (ZFSet.mem_insert_of_mem _ hx), hαs, hsz, hA⟩
    refine ⟨β, hβ, fun D hD he ↦ ?_⟩
    obtain ⟨i, hi, γ, hγ, ⟨hiγ, s, hs', hsb, hαs, hsz, hA⟩, hm⟩ := hl D hD he
    exact ⟨s, hs', fun _ hx ↦ mem_aleph1In_trans hβ (hsb hx) hγ, hαs, hsz,
      i, (ZFSet.mem_sep.mp hi).1, mem_aleph1In_trans hβ hiγ hγ, hm, hA⟩
  refine ⟨ξ, hξ, ξ, hξ, fun F hF D hD he ↦ ?_⟩
  obtain ⟨β, hβ, hl⟩ := hw F hF
  obtain ⟨s, hs, hsb, ⟨i, hi, hiβ, hm, ha⟩, hx⟩ := hl D hD fun d hd h ↦
    he d hd (mem_aleph1In_trans hξ h hβ)
  exact ⟨i, hi, mem_aleph1In_trans hξ hiβ hβ, hm, s, hs,
    fun _ hx ↦ mem_aleph1In_trans hξ (hsb hx) hβ, ha, hx⟩

end TopologyByExample.Forcing.LabelCovers
