/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Constructions
public import TopologyByExample.Theorems.GridProperties

/-!
# An extremally disconnected, totally disconnected space with a convergent sequence

Fix a free ultrafilter `𝒰` on `ℕ`. The space is the disjoint union of `ℕ` and the Cantor space
`ℕ → Bool`. A set `U` is open when its trace on the Cantor space is open and, if that trace is
nonempty, its trace on `ℕ` belongs to `𝒰`.

* The points of `ℕ` are isolated, and also closed because `𝒰` is free.
* If the trace of an open set `U` on `ℕ` belongs to `𝒰`, the closure of `U` is `U` together with
  the whole Cantor space, an open set; otherwise `U` misses the Cantor space and is closed. So the
  space is extremally disconnected.
* A connected set containing a point of `ℕ` is that point. Two distinct points of the Cantor space
  are separated, inside any set missing `ℕ`, by the two open sets formed by `ℕ` together with
  complementary coordinate cylinders. So the space is totally disconnected.
* The inclusion of the Cantor space is continuous, so the nonconstant convergent sequence of
  indicator functions of points still converges, to the zero sequence.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UltrafilterCantorSum

/-- The disjoint union of `ℕ` and the Cantor space, to carry the ultrafilter topology. -/
def Space : Type := ℕ ⊕ (ℕ → Bool)

/-- A point of `ℕ`. -/
def left (n : ℕ) : Space := Sum.inl n

/-- A point of the Cantor space. -/
def right (x : ℕ → Bool) : Space := Sum.inr x

/-- The topology: the trace on the Cantor space is open, and if it is nonempty the trace on `ℕ`
lies in `𝒰`. -/
instance : TopologicalSpace Space where
  IsOpen U := IsOpen (right ⁻¹' U) ∧ ((right ⁻¹' U).Nonempty → left ⁻¹' U ∈ hyperfilter ℕ)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ univ_mem⟩
  isOpen_inter U V hU hV := by
    refine ⟨?_, fun h ↦ ?_⟩
    · rw [preimage_inter]
      exact hU.1.inter hV.1
    · rw [preimage_inter] at h ⊢
      exact inter_mem (hU.2 (h.mono inter_subset_left)) (hV.2 (h.mono inter_subset_right))
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rintro ⟨x, U, hUS, hxU⟩
      exact mem_of_superset ((hS U hUS).2 ⟨x, hxU⟩) (preimage_mono (subset_sUnion_of_mem hUS))

/-- The open sets of `Space`. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ IsOpen (right ⁻¹' U) ∧ ((right ⁻¹' U).Nonempty → left ⁻¹' U ∈ hyperfilter ℕ) := by
  rfl

/-- The points of `ℕ` and of the Cantor space are distinct. -/
theorem left_ne_right (n : ℕ) (x : ℕ → Bool) : left n ≠ right x := Sum.inl_ne_inr

/-- The inclusion of `ℕ` is injective. -/
theorem left_injective : Function.Injective left := Sum.inl_injective

/-- The inclusion of the Cantor space is injective. -/
theorem right_injective : Function.Injective right := Sum.inr_injective

/-- Every point is in `ℕ` or in the Cantor space. -/
theorem left_or_right (z : Space) : (∃ n, z = left n) ∨ ∃ x, z = right x := by
  rcases z with n | x
  · exact Or.inl ⟨n, rfl⟩
  · exact Or.inr ⟨x, rfl⟩

/-- The inclusion of the Cantor space is continuous. -/
theorem continuous_right : Continuous right := continuous_def.2 fun _ hU ↦ hU.1

/-- The points of `ℕ` are clopen. -/
theorem isClopen_singleton_left (n : ℕ) : IsClopen ({left n} : Set Space) := by
  refine ⟨⟨isOpen_iff.2 ⟨?_, fun _ ↦ ?_⟩⟩, isOpen_iff.2 ⟨?_, fun h ↦ ?_⟩⟩
  · have : right ⁻¹' ({left n}ᶜ : Set Space) = univ :=
      eq_univ_of_forall fun x h ↦ left_ne_right n x h.symm
    rw [this]
    exact isOpen_univ
  · have : left ⁻¹' ({left n}ᶜ : Set Space) = {n}ᶜ := by
      ext m
      simp [left_injective.eq_iff]
    rw [this]
    exact compl_mem_hyperfilter_of_finite (finite_singleton n)
  · have : right ⁻¹' ({left n} : Set Space) = ∅ :=
      eq_empty_of_forall_notMem fun x h ↦ left_ne_right n x h.symm
    rw [this]
    exact isOpen_empty
  · obtain ⟨x, hx⟩ := h
    exact absurd hx.symm (left_ne_right n x)

/-- The space is extremally disconnected. -/
instance : ExtremallyDisconnected Space where
  open_closure U hU := by
    by_cases hA : left ⁻¹' U ∈ hyperfilter ℕ
    · let W : Set Space := U ∪ range right
      have hWopen : IsOpen W := by
        refine isOpen_iff.2 ⟨?_, fun _ ↦ mem_of_superset hA fun n hn ↦ Or.inl hn⟩
        have : right ⁻¹' W = univ := eq_univ_of_forall fun x ↦ Or.inr ⟨x, rfl⟩
        rw [this]
        exact isOpen_univ
      have hWclosed : IsClosed W := by
        refine ⟨isOpen_iff.2 ⟨?_, ?_⟩⟩
        · have : right ⁻¹' Wᶜ = ∅ :=
            eq_empty_of_forall_notMem fun x h ↦ h (Or.inr ⟨x, rfl⟩)
          rw [this]
          exact isOpen_empty
        · rintro ⟨x, hx⟩
          exact absurd (Or.inr ⟨x, rfl⟩) hx
      have hcl : closure U = W := by
        refine (closure_minimal subset_union_left hWclosed).antisymm
          (union_subset subset_closure ?_)
        rintro _ ⟨x, rfl⟩
        refine mem_closure_iff.2 fun o ho hxo ↦ ?_
        obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (f := (hyperfilter ℕ : Filter ℕ))
          (inter_mem ((isOpen_iff.1 ho).2 ⟨x, hxo⟩) hA)
        exact ⟨left n, hn⟩
      rw [hcl]
      exact hWopen
    · have hR : right ⁻¹' U = ∅ :=
        not_nonempty_iff_eq_empty.1 fun h ↦ hA ((isOpen_iff.1 hU).2 h)
      have hUc : IsClosed U := by
        refine ⟨isOpen_iff.2 ⟨?_, fun _ ↦ ?_⟩⟩
        · have : right ⁻¹' Uᶜ = univ := by
            rw [preimage_compl, hR, compl_empty]
          rw [this]
          exact isOpen_univ
        · rw [preimage_compl]
          exact (Ultrafilter.compl_mem_iff_notMem).2 hA
      rw [hUc.closure_eq]
      exact hU

/-- The space is totally disconnected. -/
instance : TotallyDisconnectedSpace Space := by
  refine ⟨fun s _ hs p hp q hq ↦ ?_⟩
  by_cases hl : ∃ n, left n ∈ s
  · obtain ⟨n, hn⟩ := hl
    have hsub := hs.subset_isClopen (isClopen_singleton_left n) ⟨left n, hn, rfl⟩
    exact (hsub hp).trans (hsub hq).symm
  · push Not at hl
    by_contra hpq
    rcases left_or_right p with ⟨n, rfl⟩ | ⟨a, rfl⟩
    · exact hl n hp
    rcases left_or_right q with ⟨n, rfl⟩ | ⟨b, rfl⟩
    · exact hl n hq
    obtain ⟨k, hk⟩ : ∃ k, a k ≠ b k := by
      by_contra h
      push Not at h
      exact hpq (congrArg right (funext h))
    let u : Set Space := {z | ∀ c, z = right c → c k = a k}
    let v : Set Space := {z | ∀ c, z = right c → c k ≠ a k}
    have hleft : ∀ (w : Set Space), (∀ n, left n ∈ w) → left ⁻¹' w ∈ hyperfilter ℕ :=
      fun w hw ↦ univ_mem' hw
    have hu : IsOpen u := by
      refine isOpen_iff.2 ⟨?_, fun _ ↦ hleft u fun n c h ↦ absurd h (left_ne_right n c)⟩
      have : right ⁻¹' u = {c | c k = a k} := by
        ext c
        exact ⟨fun h ↦ h c rfl, fun h c' hc' ↦ right_injective hc' ▸ h⟩
      rw [this]
      exact (continuous_apply (A := fun _ : ℕ ↦ Bool) k).isOpen_preimage ({a k} : Set Bool)
        (isOpen_discrete _)
    have hv : IsOpen v := by
      refine isOpen_iff.2 ⟨?_, fun _ ↦ hleft v fun n c h ↦ absurd h (left_ne_right n c)⟩
      have : right ⁻¹' v = {c | c k ≠ a k} := by
        ext c
        exact ⟨fun h ↦ h c rfl, fun h c' hc' ↦ right_injective hc' ▸ h⟩
      rw [this]
      exact (continuous_apply (A := fun _ : ℕ ↦ Bool) k).isOpen_preimage ({a k} : Set Bool)ᶜ
        (isOpen_discrete _)
    have hcover : s ⊆ u ∪ v := by
      intro z _
      by_cases h : ∀ c, z = right c → c k = a k
      · exact Or.inl h
      · push Not at h
        obtain ⟨c, rfl, hc⟩ := h
        exact Or.inr fun c' hc' ↦ right_injective hc' ▸ hc
    obtain ⟨z, hzs, hzu, hzv⟩ := hs u v hu hv hcover
      ⟨right a, hp, fun c hc ↦ right_injective hc ▸ rfl⟩
      ⟨right b, hq, fun c hc ↦ right_injective hc ▸ fun h ↦ hk h.symm⟩
    rcases left_or_right z with ⟨n, rfl⟩ | ⟨c, rfl⟩
    · exact hl n hzs
    · exact hzv c rfl (hzu c rfl)

/-- The indicator function of a point of `ℕ`. -/
def indicator (n : ℕ) : ℕ → Bool := fun k ↦ decide (k = n)

/-- The indicator functions converge to the zero sequence in the Cantor space. -/
theorem tendsto_indicator : Tendsto indicator atTop (𝓝 fun _ ↦ false) := by
  refine tendsto_pi_nhds.2 fun k ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop k] with n hn
  simp [indicator, hn.ne]

/-- The space is not sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace : ¬ TopologyByExample.SequentiallyDiscreteSpace Space := by
  intro h
  have ht : Tendsto (fun n ↦ right (indicator n)) atTop (𝓝 (right fun _ ↦ false)) :=
    (continuous_right.tendsto _).comp tendsto_indicator
  obtain ⟨n, hn⟩ := (h.eventually_eq_of_tendsto _ _ ht).exists
  have := congrFun (right_injective hn) n
  simp [indicator] at this

end TopologyByExample.UltrafilterCantorSum
