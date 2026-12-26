/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Step
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Selected

/-!
# Countable compactness for the space records

A list of points indexed by a nonempty countable ordinal has a cluster
point of its tails. This includes the case of a cofinal constant list,
where the expansion hypothesis is unnecessary. Consequently closed
sets not covered by finitely many basic sets retain this property at
countable descending intersections.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
namespace BasicSpace

variable {D A B U W K S F H E a c f g x y w α β γ δ κ : ZFSet.{u}}

/-- A point has a basic neighbourhood missing a set. -/
def Miss (D A x : ZFSet.{u}) : Prop := ∃ U ∈ D, x ∈ U ∧ ∀ y ∈ U, y ∉ A

/-- Closedness with respect to a family of basic sets. -/
def Shut (κ D K : ZFSet.{u}) : Prop := ∀ x ∈ κ, x ∉ K → Miss D K x

/-- No finite collection of basic sets covers K. -/
def Big (V : Set ZFSet.{u}) [TransitiveModel V] (D K : ZFSet.{u}) : Prop :=
  ∀ a ∈ b3FinSubsetsIn V D, ∃ y ∈ K, ∀ U ∈ a, y ∉ U

/-- Each point belongs to some member of the base. -/
theorem cover (h : BasicSpace V D) (hx : x ∈ aleph1In V) : ∃ U ∈ D, x ∈ U := by
  obtain ⟨U, hu, hxu, _⟩ := h.shrink x hx
  exact ⟨U, hu, hxu⟩

/-- At a nonempty limit there is a cluster point of the tails of any list. -/
theorem cluster_limit (h : BasicSpace V D) (hd : δ ∈ aleph1In V) (hl : IsLimitOrdinal δ)
    (hf : f ∈ V) (hff : ZFSet.IsFunc δ (aleph1In V) f) :
    ∃ w ∈ aleph1In V, ∀ U ∈ D, w ∈ U → ∀ γ ∈ δ, ∃ β ∈ δ, γ ∈ β ∧ apply f β ∈ U := by
  by_cases he : Escapes V δ δ f
  · have hd' := trans aleph1In_mem hd
    have hc : δ ∈ cofinals V δ := ZFSet.mem_sep.mpr ⟨(mem_powersetIn hd').mpr
      ⟨hd', fun _ h ↦ h⟩, fun _ h ↦ ⟨_, hl.2.2 _ h, ZFSet.mem_insert _ _⟩⟩
    obtain ⟨B, hb, hs, w, hw, c, _, hn⟩ := h.selection δ hd hl δ hc f hf hff he
    refine ⟨w, hw, fun U hu hwu γ hg ↦ ?_⟩
    obtain ⟨ε, hε, ht⟩ := hn.2.2 _ hu hwu
    obtain ⟨α, ha, ha'⟩ := threshold hl.1 hg hε
    obtain ⟨β, hβ, hαβ⟩ := (ZFSet.mem_sep.mp hb).2 _ ha
    obtain ⟨h₁, h₂⟩ := ha' _ (hs hβ) hαβ
    exact ⟨β, hs hβ, h₁, ht _ hβ h₂ _ (edge hn.1 hβ)
      (hn.2.1 _ hβ _ (edge hff (hs hβ)) _ (edge hn.1 hβ))⟩
  unfold Escapes at he
  push Not at he
  obtain ⟨x, hx, h⟩ := he
  refine ⟨x, hx, fun _ _ hx' _ hg ↦ ?_⟩
  obtain ⟨β, hb, he, hβ⟩ := h _ hg
  exact ⟨β, hb, he, (apply_eq_of_mem (isFunction_of_isFunc hff) hβ).symm ▸ hx'⟩

/-- At a successor, take the very last term. -/
theorem cluster (h : BasicSpace V D) (hd : δ ∈ aleph1In V) (hne : δ ≠ ∅) (hf : f ∈ V)
    (hff : ZFSet.IsFunc δ (aleph1In V) f) :
    ∃ w ∈ aleph1In V, ∀ U ∈ D, w ∈ U → ∀ γ ∈ δ,
      ∃ β ∈ δ, (γ ∈ β ∨ γ = β) ∧ apply f β ∈ U := by
  by_cases hl : ∀ γ ∈ δ, insert γ γ ∈ δ
  · obtain ⟨w, hw, h⟩ := h.cluster_limit hd ⟨isOrdinal_aleph1In.mem hd, hne, hl⟩ hf hff
    refine ⟨w, hw, fun _ hu hwu _ hg ↦ ?_⟩
    obtain ⟨β, hb, he, h'⟩ := h _ hu hwu _ hg
    exact ⟨β, hb, .inl he, h'⟩
  push Not at hl
  obtain ⟨β, hb, he⟩ := hl
  refine ⟨_, apply_mem_codomain hff hb, fun _ _ hw γ hg ↦ ⟨β, hb, ?_, hw⟩⟩
  have ho := isOrdinal_aleph1In.mem hd
  have hβ := isOrdinal_aleph1In.isTransitive.mem_trans hb hd
  rcases (ho.mem hg).mem_trichotomous (isOrdinal_aleph1In.mem
      (isLimitOrdinal_aleph1In.2.2 _ hβ)) with ht | rfl | ht
  · exact (ZFSet.mem_insert_iff.mp ht).symm
  · exact (he hg).elim
  exact (he (ho.isTransitive.mem_trans ht hg)).elim

/-- Intersection of the members of a closed decreasing list. -/
def meet (κ δ g : ZFSet.{u}) := ZFSet.sep (fun x ↦ ∀ β ∈ δ, ∀ K,
  ZFSet.pair β K ∈ g → x ∈ K) κ

/-- The intersection is computed by evaluating the graph. -/
theorem mem_meet (hg : ZFSet.IsFunc δ S g) :
    x ∈ meet κ δ g ↔ x ∈ κ ∧ ∀ β ∈ δ, x ∈ apply g β := by
  rw [meet, ZFSet.mem_sep]
  exact and_congr_right fun _ ↦ ⟨fun h _ hb ↦ h _ hb _ (edge hg hb),
    fun h _ hb _ hm ↦ apply_eq_of_mem (isFunction_of_isFunc hg) hm ▸ h _ hb⟩

/-- A function with values in the section space gives an internal intersection. -/
theorem meet_mem (hd : δ ∈ V) (hg : g ∈ V) (hgf : ZFSet.IsFunc δ (SpaceData.sections V) g) :
    meet (aleph1In V) δ g ∈ SpaceData.sections V := by
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hs : SpaceData.sections V ∈ V := SpaceData.sections_mem
  have he : meet (aleph1In V) δ g = ZFSet.sep (fun x ↦ ∀ β ∈ δ, ∀ K ∈ SpaceData.sections V,
      ZFSet.pair β K ∈ g → x ∈ K) (aleph1In V) := by
    ext x
    rw [meet, ZFSet.mem_sep, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ ⟨fun h _ hb _ _ ↦ h _ hb _, fun h _ hb _ hm ↦
      h _ hb _ (ZFSet.pair_mem_prod.mp (hgf.1 hm)).2 hm⟩
  rw [he]
  exact (mem_powersetIn ho).mpr ⟨sep_mem_of_definable (by zfdef) ho, ZFSet.sep_subset⟩

end BasicSpace

end TopologyByExample.Forcing.ENS
