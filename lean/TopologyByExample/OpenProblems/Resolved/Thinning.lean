/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LetterSupport
public import TopologyByExample.OpenProblems.Resolved.LargeSets
import Mathlib.SetTheory.Cardinal.Free

/-!
# Thinning families of finite sets of generators

Let `S` assign to every element of `K` a finite subset of `K`, and let two elements be related if
one is in the set of the other. If the finite sets `D β` consist of elements `η` with `β ∈ S η`,
then there is a set of indices of full cardinality for which the sets `D β` are disjoint and
unrelated. For a strong colouring of pairs we then find two indices `α` and `β` such that all
pairs in `D α × D β` have the colour that codes prescribed data of `α` and `β`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CrossedHom

variable {K : Type}

/-- Two elements are related if one is in the finite set of the other. -/
def Rel (S : K → Finset K) (ξ η : K) : Prop := ξ ∈ S η ∨ η ∈ S ξ

open LargeSets

theorem exists_far (hK : (#K).IsRegular) (hK₀ : ℵ₀ < #K) (S D : K → Finset K)
    (hD : ∀ β, ∀ η ∈ D β, β ∈ S η) :
    ∃ I : Set K, Large I ∧ ∀ ν ∈ I, ∀ μ ∈ I, ν ≠ μ → Far (Rel S) (D ν : Set K) (D μ) := by
  classical
  let g (β : K) : Set K := {β' | ∃ η ∈ D β, ∃ ξ ∈ D β', ξ = η ∨ ξ ∈ S η}
  have hg (β : K) : (g β).Finite := by
    refine ((D β).biUnion fun η ↦ S η ∪ (S η).biUnion S).finite_toSet.subset ?_
    rintro β' ⟨η, hη, ξ, hξ, h⟩
    refine Finset.mem_coe.2 (Finset.mem_biUnion.2 ⟨η, hη, Finset.mem_union.2 ?_⟩)
    rcases h with rfl | h
    · exact Or.inl (hD _ _ hξ)
    · exact Or.inr (Finset.mem_biUnion.2 ⟨ξ, h, hD _ _ hξ⟩)
  obtain ⟨I, hI, h⟩ := exists_free hK hK₀ g hg
  refine ⟨I, hI, fun ν hν μ hμ hne ↦ ⟨Set.disjoint_left.2 fun ξ h1 h2 ↦ ?_, fun ξ hξ η hη ↦ ?_⟩⟩
  · exact h ν hν μ hμ hne ⟨ξ, h1, ξ, h2, Or.inl rfl⟩
  · have h1 : ¬ ξ ∈ S η := fun h1 ↦ h μ hμ ν hν hne.symm ⟨η, hη, ξ, hξ, Or.inr h1⟩
    have h2 : ¬ η ∈ S ξ := fun h1 ↦ h ν hν μ hμ hne ⟨ξ, hξ, η, hη, Or.inr h1⟩
    exact ⟨fun h ↦ h.elim h1 h2, fun h ↦ h.elim h2 h1⟩

/-- The initial segments of the values of an injective function. -/
def seg (f : K → ℕ → ℕ) (n : ℕ) (ξ : K) : List ℕ := (List.range n).map (f ξ)

theorem exists_injOn_seg {f : K → ℕ → ℕ} (hf : Injective f) (D : Finset K) :
    ∃ n, InjOn (seg f n) (D : Set K) := by
  classical
  have h (p : K × K) : ∃ n, p.1 ≠ p.2 → f p.1 n ≠ f p.2 n := by
    by_cases h1 : p.1 = p.2
    · exact ⟨0, fun h ↦ (h h1).elim⟩
    · obtain ⟨n, hn⟩ := Function.ne_iff.1 (hf.ne h1)
      exact ⟨n, fun _ ↦ hn⟩
  choose m hm using h
  refine ⟨(D ×ˢ D).sup m + 1, fun ξ hξ η hη he ↦ of_not_not fun hne ↦ hm (ξ, η) hne ?_⟩
  have h1 : m (ξ, η) ∈ List.range ((D ×ˢ D).sup m + 1) :=
    List.mem_range.2 (Nat.lt_succ_of_le (Finset.le_sup (f := m) (Finset.mk_mem_product hξ hη)))
  exact List.map_inj_left.1 he _ h1

theorem exists_pair (hK : (#K).IsRegular) (hK₀ : ℵ₀ < #K) {f : K → ℕ → ℕ} (hf : Injective f)
    {c : K → K → Option ℕ} (hc : ∀ a : K → Finset K, (∀ ν μ, ν ≠ μ → Disjoint (a ν) (a μ)) →
      ∀ l, ∃ ν μ, ∀ ξ ∈ a ν, ∀ η ∈ a μ, c ξ η = some l ∧ c η ξ = none)
    (code : ℕ × List ℕ × FreeGroup (List ℕ) × List ℕ → ℕ) (S D : K → Finset K)
    (hD : ∀ β, ∀ η ∈ D β, β ∈ S η) (ξ : K → K) (hξ : ∀ β, ξ β ∈ D β) (v : K → FreeGroup K) :
    ∃ α β, Far (Rel S) (D α : Set K) (D β) ∧ ∃ n, InjOn (seg f n) (D α ∪ D β : Set K) ∧
      ∀ x ∈ D α, ∀ y ∈ D β, c x y = some (code (n, seg f n (ξ α),
        FreeGroup.map (seg f n) ((v α)⁻¹ * v β), seg f n (ξ β))) ∧ c y x = none := by
  classical
  obtain ⟨I, hI, hfar⟩ := exists_far hK hK₀ S D hD
  let q (n : ℕ) (α : K) : Prop × Finset (List ℕ) × List ℕ × FreeGroup (List ℕ) :=
    (InjOn (seg f n) (D α : Set K), (D α).image (seg f n), seg f n (ξ α),
      FreeGroup.map (seg f n) (v α))
  obtain ⟨J, hJI, hJ, hfib⟩ := hI.exists_hereditary hK hK₀ q
  obtain ⟨α₀, hα₀⟩ := hJ.nonempty hK₀
  obtain ⟨β₀, hβ₀, hne⟩ := (hJ.diff hK (not_large_countable hK₀ (countable_singleton α₀))).nonempty
    hK₀
  obtain ⟨n, hn⟩ := exists_injOn_seg hf (D α₀ ∪ D β₀)
  rw [Finset.coe_union] at hn
  have hdis₀ : Disjoint (D α₀ : Set K) (D β₀) := (hfar _ (hJI hα₀) _ (hJI hβ₀) fun h ↦ hne h.symm).1
  have himg {x y : K} (hx : x ∈ D α₀) (hy : y ∈ D β₀) : seg f n x ≠ seg f n y := fun h ↦
    Set.disjoint_left.1 hdis₀ hx (hn (Or.inl hx) (Or.inr hy) h ▸ hy)
  obtain ⟨F⟩ := (Cardinal.le_def _ _).1 (hfib n α₀ hα₀)
  obtain ⟨G⟩ := (Cardinal.le_def _ _).1 (hfib n β₀ hβ₀)
  have hsep {α β : K} (hα : q n α = q n α₀) (hβ : q n β = q n β₀) {x y : K} (hx : x ∈ D α)
      (hy : y ∈ D β) : seg f n x ≠ seg f n y := by
    have hα' : (D α).image (seg f n) = (D α₀).image (seg f n) := congrArg (fun p ↦ p.2.1) hα
    have hβ' : (D β).image (seg f n) = (D β₀).image (seg f n) := congrArg (fun p ↦ p.2.1) hβ
    have h1 : seg f n x ∈ (D α₀).image (seg f n) :=
      hα' ▸ Finset.mem_image_of_mem _ hx
    have h2 : seg f n y ∈ (D β₀).image (seg f n) :=
      hβ' ▸ Finset.mem_image_of_mem _ hy
    obtain ⟨x', hx', h3⟩ := Finset.mem_image.1 h1
    obtain ⟨y', hy', h4⟩ := Finset.mem_image.1 h2
    rw [← h3, ← h4]
    exact himg hx' hy'
  have hFG (ν μ : K) : (F ν : K) ≠ G μ := fun h ↦
    hsep (F ν).property.2 (G μ).property.2 (hξ (F ν)) (h ▸ hξ (F ν)) rfl
  have hdis {α β : K} (hα : α ∈ J) (hβ : β ∈ J) (h : α ≠ β) : Disjoint (D α) (D β) :=
    Finset.disjoint_coe.1 (hfar _ (hJI hα) _ (hJI hβ) h).1
  obtain ⟨ν, μ, h⟩ := hc (fun ν ↦ D (F ν) ∪ D (G ν)) (fun ν μ hne ↦ by
    rw [Finset.disjoint_union_left, Finset.disjoint_union_right, Finset.disjoint_union_right]
    exact ⟨⟨hdis (F ν).property.1 (F μ).property.1 fun h ↦ hne (F.injective (Subtype.ext h)),
      hdis (F ν).property.1 (G μ).property.1 (hFG ν μ)⟩, hdis
        (G ν).property.1
        (F μ).property.1
        (hFG μ ν).symm,
      hdis (G ν).property.1 (G μ).property.1 fun h ↦ hne (G.injective (Subtype.ext h))⟩)
    (code (n, seg f n (ξ α₀), FreeGroup.map (seg f n) ((v α₀)⁻¹ * v β₀), seg f n (ξ β₀)))
  have h1 := (F ν).property.2
  have h2 := (G μ).property.2
  refine ⟨F ν, G μ, hfar _ (hJI (F ν).property.1) _ (hJI (G μ).property.1) (hFG ν μ), n, ?_,
    fun x hx y hy ↦ ?_⟩
  · have h3 : InjOn (seg f n) (D (F ν) : Set K) :=
      (congrArg Prod.fst h1).mpr (hn.mono subset_union_left)
    have h4 : InjOn (seg f n) (D (G μ) : Set K) :=
      (congrArg Prod.fst h2).mpr (hn.mono subset_union_right)
    rintro x (hx | hx) y (hy | hy) hxy
    · exact h3 hx hy hxy
    · exact (hsep h1 h2 hx hy hxy).elim
    · exact (hsep h1 h2 hy hx hxy.symm).elim
    · exact h4 hx hy hxy
  · have h3 : seg f n (ξ (F ν)) = seg f n (ξ α₀) := congrArg (fun p ↦ p.2.2.1) h1
    have h4 : seg f n (ξ (G μ)) = seg f n (ξ β₀) := congrArg (fun p ↦ p.2.2.1) h2
    have h5 : FreeGroup.map (seg f n) (v (F ν)) = FreeGroup.map (seg f n) (v α₀) :=
      congrArg (fun p ↦ p.2.2.2) h1
    have h6 : FreeGroup.map (seg f n) (v (G μ)) = FreeGroup.map (seg f n) (v β₀) :=
      congrArg (fun p ↦ p.2.2.2) h2
    rw [h3, h4, map_mul, map_inv, h5, h6, ← map_inv, ← map_mul]
    exact h x (Finset.mem_union_left _ hx) y (Finset.mem_union_right _ hy)

end TopologyByExample.OpenProblems.Resolved.CrossedHom
