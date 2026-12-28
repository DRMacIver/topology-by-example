/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Resolvable
public import Mathlib.SetTheory.Cardinal.Cofinality.Club
import Mathlib.Tactic

/-!
# Left separated sequences without large discrete subsequences

Let `K` be a well-order of regular uncountable type and let `e : K → X` be a sequence of points of a
space none of which is in the closure of the earlier ones. Either cofinally many of the points form
a discrete set, or some nonempty set of the points has two disjoint dense subsets.

Call a point `e a` *tame* if there is a club `C` such that `e a` is not in the closure of `e '' N`
for any nonstationary `N ⊆ C`. If the tame points are stationary, a diagonal intersection gives a
cofinal nonstationary set of tame points none of which is in the closure of the later ones.
Otherwise every point which is not tame is in the closure of `e '' N` for a nonstationary set `N`
which can be chosen inside any given club, and, by a diagonal union, one such `N` serves for all
points that are not tame. Choosing twice gives two disjoint dense sets.

## References

* I. Juhász, L. Soukup, Z. Szentmiklóssy, *Resolvability of spaces having small spread or extent*,
  Topology Appl. 154 (2007), 144–154, Lemma 2.1 and Theorem 2.2.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Order Cardinal

universe u

namespace TopologyByExample.OpenProblems.Resolved.ExtentResolvability

variable {K : Type u} [LinearOrder K] [WellFoundedLT K] [IsRegularCardinalOrder K]

/-- A diagonal union of nonstationary sets is nonstationary. -/
theorem not_isStationary_iUnion (hK : cof K ≠ ℵ₀) {N : K → Set K}
    (hN : ∀ a, ¬ IsStationary (N a)) (hlt : ∀ a, N a ⊆ Ioi a) : ¬ IsStationary (⋃ a, N a) := by
  have h : ∀ a, ∃ C, IsClub C ∧ Disjoint (N a) C := fun a ↦ not_isStationary_iff.mp (hN a)
  choose C hC hd using h
  refine not_isStationary_iff.mpr ⟨_, IsClub.diag hK hC, disjoint_left.mpr fun b hb hb' ↦ ?_⟩
  obtain ⟨a, ha⟩ := mem_iUnion.mp hb
  exact disjoint_left.mp (hd a) ha (hb' a (hlt a ha))

/-- A stationary set has a cofinal subset that is not stationary. -/
theorem exists_cofinal_not_isStationary [NoMaxOrder K] (hK : cof K ≠ ℵ₀) {Q : Set K}
    (hQ : IsStationary Q) : ∃ P ⊆ Q, IsCofinal P ∧ ¬ IsStationary P := by
  have h : ∀ a, ∃ b ∈ Q, a < b ∧ ∀ c ∈ Q, a < c → b ≤ c := by
    intro a
    have hne : (Q ∩ Ioi a).Nonempty := hQ (isClub_Ioi a)
    obtain ⟨b, hb, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := K)) _ hne
    exact ⟨b, hb.1, hb.2, fun c hc hac ↦ not_lt.mp fun hcb ↦ hmin c ⟨hc, hac⟩ hcb⟩
  choose b hbQ hb hmin using h
  refine ⟨range b, range_subset_iff.mpr hbQ, fun a ↦ ⟨b a, ⟨a, rfl⟩, (hb a).le⟩,
    not_isStationary_iff.mpr ⟨_, IsClub.diag hK fun a ↦ isClub_Ioi (b a),
      disjoint_left.mpr ?_⟩⟩
  rintro _ ⟨a, rfl⟩ h
  exact lt_irrefl _ (h a (hb a))

variable {X : Type u} [TopologicalSpace X]

/-- A sequence of regular uncountable length, none of whose members is in the closure of the earlier
ones, has a cofinal discrete subsequence or a nonempty subset with two disjoint dense subsets. -/
theorem exists_discrete_or_res (hK : ℵ₀ < cof K) {e : K → X}
    (hl : ∀ a, e a ∉ closure (e '' Iio a)) :
    (∃ P : Set K, IsCofinal P ∧ ∀ a ∈ P, e a ∉ closure (e '' (P \ {a}))) ∨
      ∃ B ⊆ range e, B.Nonempty ∧ Res (Fin 2) B := by
  classical
  have hcof := hK.ne'
  have : Nonempty K := by
    by_contra h
    rw [not_nonempty_iff] at h
    exact absurd hK (by simp)
  have : NoMaxOrder K := (noTopOrder_iff_noMaxOrder K).1 <|
    one_lt_cof_iff.1 (one_lt_aleph0.trans hK)
  have he : Injective e := by
    intro a b hab
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact hl b (subset_closure ⟨a, h, hab⟩)
    · exact hl a (subset_closure ⟨b, h, hab.symm⟩)
  let T : Set K := {a | ∃ C, IsClub C ∧ ∀ N ⊆ C, ¬ IsStationary N → e a ∉ closure (e '' N)}
  by_cases hT : IsStationary T
  · left
    have hC : ∀ a, ∃ C : Set K, IsClub C ∧
        (a ∈ T → ∀ N ⊆ C, ¬ IsStationary N → e a ∉ closure (e '' N)) := by
      intro a
      by_cases ha : a ∈ T
      · obtain ⟨C, hC, h⟩ := ha
        exact ⟨C, hC, fun _ ↦ h⟩
      · exact ⟨univ, .univ, fun h ↦ absurd h ha⟩
    choose C hC hCT using hC
    have hQ : IsStationary (T ∩ {a | ∀ b < a, a ∈ C b}) := fun D hD ↦ by
      rw [inter_assoc]
      exact hT ((IsClub.diag hcof hC).inter hcof hD)
    obtain ⟨P, hPQ, hP, hPn⟩ := exists_cofinal_not_isStationary hcof hQ
    refine ⟨P, hP, fun a ha h ↦ ?_⟩
    have hsub : e '' (P \ {a}) ⊆ e '' Iio a ∪ e '' (P ∩ Ioi a) := by
      rintro _ ⟨b, ⟨hb, hba⟩, rfl⟩
      rcases lt_or_gt_of_ne hba with h | h
      exacts [Or.inl ⟨b, h, rfl⟩, Or.inr ⟨b, ⟨hb, h⟩, rfl⟩]
    have h' := closure_mono hsub h
    rw [closure_union] at h'
    rcases h' with h' | h'
    · exact hl a h'
    · exact hCT a (hPQ ha).1 (P ∩ Ioi a) (fun b hb ↦ (hPQ hb.1).2 a hb.2)
        (fun hs ↦ hPn (hs.mono inter_subset_left)) h'
  · right
    obtain ⟨C₀, hC₀, hTC₀⟩ := not_isStationary_iff.mp hT
    have key : ∀ C, IsClub C → ∃ N ⊆ C ∩ C₀, ¬ IsStationary N ∧
        ∀ a ∉ T, e a ∈ closure (e '' N) := by
      intro C hC
      have h : ∀ a, ∃ N ⊆ C ∩ C₀ ∩ Ioi a, ¬ IsStationary N ∧ (a ∉ T → e a ∈ closure (e '' N)) := by
        intro a
        by_cases ha : a ∈ T
        · exact ⟨∅, empty_subset _, fun h ↦ h.nonempty.ne_empty rfl, fun h ↦ absurd ha h⟩
        · by_contra! h
          exact ha ⟨_, (hC.inter hcof hC₀).inter_Ioi a, fun N hN hNs ↦ (h N hN hNs).2⟩
      choose N hN hNs hNc using h
      exact ⟨⋃ a, N a, iUnion_subset fun a ↦ (hN a).trans inter_subset_left,
        not_isStationary_iUnion hcof hNs fun a ↦ (hN a).trans inter_subset_right,
        fun a ha ↦ closure_mono (image_mono (subset_iUnion N a)) (hNc a ha)⟩
    obtain ⟨N₁, hN₁, hN₁s, h₁⟩ := key univ .univ
    obtain ⟨D, hD, hND⟩ := not_isStationary_iff.mp hN₁s
    obtain ⟨N₂, hN₂, -, h₂⟩ := key D hD
    have hsub : ∀ N ⊆ C₀, e '' N ⊆ e '' Tᶜ := fun N hN ↦
      image_mono fun a ha haT ↦ disjoint_left.mp hTC₀ haT (hN ha)
    refine ⟨e '' Tᶜ, image_subset_range _ _, ?_, (Res.one (e '' N₁)).succ (B := e '' N₂) ?_
      (hsub _ (hN₁.trans inter_subset_right)) (hsub _ (hN₂.trans inter_subset_right)) ?_ ?_⟩
    · obtain ⟨a, ha⟩ := hC₀.nonempty
      exact ⟨e a, a, fun haT ↦ disjoint_left.mp hTC₀ haT ha, rfl⟩
    · exact (disjoint_image_iff he).mpr (hND.mono_right (hN₂.trans inter_subset_left))
    · rintro _ ⟨a, ha, rfl⟩
      exact h₁ a ha
    · rintro _ ⟨a, ha, rfl⟩
      exact h₂ a ha

end TopologyByExample.OpenProblems.Resolved.ExtentResolvability
