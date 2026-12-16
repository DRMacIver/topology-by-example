/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RealDirectSum
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.ScatteredMetricGDelta

/-!
# The strong Choquet game on scattered and countable spaces

On a scattered space the second player can force a decrease in rank at
each change of marked point. On a countable T₁ space the first player can
use a dense-in-itself subspace to avoid every possible outcome.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

section Countability

variable {X : Type*} [TopologicalSpace X]

/-- The singleton partition of a countable T₁ space has closed fibres. -/
theorem RadialMore.subsingleton_of_countable_sigmaConnected [Countable X] [T1Space X]
    [h : RadialMore.SigmaConnected X] : Subsingleton X := by
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat X
  refine ⟨fun x y ↦ hf (h.out f (fun n ↦ ?_) x y)⟩
  exact (Set.Subsingleton.finite (fun a ha b hb ↦
    hf ((show f a = n from ha).trans (show f b = n from hb).symm))).isClosed

/-- Intersect with a countable neighbourhood of the closure point. -/
theorem LocallyCountableSpace.countablyTight [h : LocallyCountableSpace X] :
    CountablyTightSpace X := by
  constructor
  intro A x hx
  obtain ⟨U, hu, hc⟩ := h.out x
  refine ⟨A ∩ U, inter_subset_left, hc.mono inter_subset_right, mem_closure_iff_nhds.mpr ?_⟩
  intro V hv
  obtain ⟨y, ⟨hy, hy'⟩, ha⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hv hu)
  exact ⟨y, hy, ha, hy'⟩

/-- Interchanging the points reverses the specialization. -/
theorem BihomogeneousSpace.r0 [h : BihomogeneousSpace X] : R0Space X := by
  refine ⟨⟨fun x y hxy ↦ ?_⟩⟩
  obtain ⟨e, hx, hy⟩ := h.out x y
  simpa [hx, hy] using hxy.map e.continuous

end Countability

namespace StronglyChoquetSpace

variable {X : Type*} [TopologicalSpace X]

/-- Respond at each marked point by isolating it among points of at least its rank. -/
theorem of_scattered [ScatteredSpace X] : StronglyChoquetSpace X := by
  choose rank hmem hisol using exists_isolated_derivative_stage (X := X)
  refine tactic (fun _ x _ V ↦ ∀ y ∈ V, y ≠ x → rank y < rank x)
    (fun _ x U hu ↦ ?_) (fun x U hu ha hr ↦ ?_)
  · have hi := hisol x
    rw [accPt_iff_nhds] at hi
    push Not at hi
    obtain ⟨V, hv, he⟩ := hi
    refine ⟨_, inter_mem hu hv, inter_subset_left, fun y hy hn ↦ ?_⟩
    by_contra hlt
    have hym := iteratedDerivedSet_antitone (univ : Set X) (le_of_not_gt hlt) (hmem y)
    exact hn (he y ⟨hy.2, hym⟩)
  obtain ⟨_, ⟨n, rfl⟩, hmin⟩ := wellFounded_lt.has_min (range (rank ∘ x))
    (range_nonempty _)
  refine ⟨x n, fun m ↦ ?_⟩
  rcases le_or_gt m n with h | h
  · exact ha h (mem_of_mem_nhds (hu n))
  obtain ⟨V, _, _, hs, hv⟩ := hr n
  have hm : x m ∈ U m := mem_of_mem_nhds (hu m)
  have he : x m = x n := by
    by_contra hn
    exact hmin _ (mem_range_self m) (hs _ (hv (ha h hm)) hn)
  exact he ▸ hm

/-- Enumerate the space and play in a subspace without isolated points,
excluding one more point at each turn. -/
theorem scattered_of_countable [h : StronglyChoquetSpace X] [T1Space X] [Countable X] :
    ScatteredSpace X := by
  classical
  apply scatteredSpace_iff_exists_isolated.mpr
  intro s hs
  by_contra! hn
  let : Nonempty X := hs.to_subtype.map Subtype.val
  obtain ⟨a, ha⟩ := exists_surjective_nat X
  obtain ⟨V, hv, hw⟩ := h.out
  let B (n : ℕ) (t : Fin n → X × Set X) : Set X :=
    match n with
    | 0 => univ
    | n + 1 => if (t (Fin.last n)).2 ∈ 𝓝 (t (Fin.last n)).1 ∧ (t (Fin.last n)).1 ∈ s then
        V n (t ∘ Fin.castSucc) (t (Fin.last n)) else univ
  have hb (n : ℕ) (t : Fin n → X × Set X) : ∃ x ∈ s, B n t ∈ 𝓝 x := by
    obtain ⟨x, hx⟩ := hs
    cases n with
    | zero => exact ⟨x, hx, univ_mem⟩
    | succ n =>
      simp only [B]
      split
      · rename_i hp
        exact ⟨_, hp.2, (hv _ _ _ hp.1).1⟩
      exact ⟨x, hx, univ_mem⟩
  obtain ⟨p, hp⟩ := WSpace.play (fun n t ↦ {p : X × Set X |
      (p.2 ∈ 𝓝 p.1 ∧ p.1 ∈ s) ∧ a n ∉ p.2 ∧ p.2 ⊆ B n t}) (fun n t ↦ by
    obtain ⟨x, hx, hh⟩ := hb n t
    have ho : IsOpen (interior (B n t)) := isOpen_interior
    have hi := mem_interior_iff_mem_nhds.mpr hh
    have he : ∃ y ∈ s, y ∈ interior (B n t) ∧ y ≠ a n := by
      by_cases h : x = a n
      · obtain ⟨y, hy, hy'⟩ := Set.not_subset.mp (hn x hx _ (ho.mem_nhds hi))
        exact ⟨y, hy.2, hy.1, h ▸ hy'⟩
      exact ⟨x, hx, hi, h⟩
    obtain ⟨y, hy, hy', hne⟩ := he
    exact ⟨(y, interior (B n t) ∩ {a n}ᶜ),
      ⟨inter_mem (ho.mem_nhds hy') (isClosed_singleton.isOpen_compl.mem_nhds hne), hy⟩,
      fun h ↦ h.2 rfl, inter_subset_left.trans interior_subset⟩)
  obtain ⟨y, hy⟩ := hw p (fun n ↦ (hp n).1.1) fun n ↦ by
    have hh : (past p (n + 1) (Fin.last n)).2 ∈ 𝓝 (past p (n + 1) (Fin.last n)).1 ∧
        (past p (n + 1) (Fin.last n)).1 ∈ s := (hp n).1
    have h' := (hp (n + 1)).2.2
    simp only [B, ite_eq_left hh] at h'
    exact h'
  obtain ⟨n, rfl⟩ := ha y
  exact (hp n).2.1 (hy n)

end StronglyChoquetSpace

/-- Compact exhaustions of the finite-dimensional stages suffice for all compact sets. -/
theorem RealDirectSum.hemicompact : CompactTests.Hemicompact RealDirectSum := by
  let E (n : ℕ) := CompactExhaustion.choice (Fin n → ℝ)
  let K (p : ℕ × ℕ) := embedN p.1 '' E p.1 p.2
  obtain ⟨a, ha⟩ := exists_surjective_nat (ℕ × ℕ)
  refine ⟨K ∘ a, fun n ↦ ((E _).isCompact _).image (continuous_embedN _), fun A hA ↦ ?_⟩
  obtain ⟨n, hn⟩ := isCompact_subset_range_embedN hA
  let f (x : RealDirectSum) : Fin n → ℝ := fun i ↦ x i.val
  have hf : Continuous f := continuous_pi fun i ↦ continuous_eval i.val
  obtain ⟨k, hk⟩ := (E n).exists_superset_of_isCompact (hA.image hf)
  obtain ⟨m, hm⟩ := ha (n, k)
  refine ⟨m, fun x hx ↦ ?_⟩
  rw [Function.comp_apply, hm]
  refine ⟨f x, hk (mem_image_of_mem _ hx), ?_⟩
  obtain ⟨v, rfl⟩ := hn hx
  have he : f (embedN n v) = v := by
    ext i
    simp [f, embedN_apply]
  exact congrArg (embedN n) he

end TopologyByExample
