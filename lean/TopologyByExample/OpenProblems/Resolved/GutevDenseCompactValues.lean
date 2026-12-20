/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import Mathlib.Analysis.Convex.Topology

/-!
# Compact values on a dense set in Gutev's selection problems

Attach a net of isolated points to each point of the domain. Its values run through
compact convex hulls of finite subsets of the original value. This preserves lower
semicontinuity everywhere and upper semicontinuity at noncompact values. The resulting
domain is again collectionwise normal, and selections restrict to the original domain.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set
namespace TopologyByExample.OpenProblems.Resolved.GutevDenseCompactValues

open QagtPartQ2

variable {X E : Type}

private inductive Extension (X E : Type)
  | base (x : X)
  | sample (x : X) (s : Finset E) (n : ℕ)

open Extension

variable [TopologicalSpace X]

private instance : TopologicalSpace (Extension X E) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ ∀ x, base x ∈ U →
    ∃ (s : Finset E) (n : ℕ), ∀ t, s ⊆ t → ∀ m ≥ n, sample x t m ∈ U
  isOpen_univ := ⟨by simp, fun _ _ ↦ ⟨∅, 0, fun _ _ _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    classical
    refine ⟨hU.1.inter hV.1, fun x hx ↦ ?_⟩
    obtain ⟨s, n, hs⟩ := hU.2 x hx.1
    obtain ⟨t, m, ht⟩ := hV.2 x hx.2
    refine ⟨s ∪ t, max n m, fun u hu k hk ↦ ?_⟩
    exact ⟨hs u (Finset.subset_union_left.trans hu) k (le_of_max_le_left hk),
      ht u (Finset.subset_union_right.trans hu) k (le_of_max_le_right hk)⟩
  isOpen_sUnion S hS := by
    constructor
    · refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
      obtain ⟨U, hU, hx⟩ := hx
      exact ⟨base ⁻¹' U, preimage_mono (subset_sUnion_of_mem hU), (hS U hU).1, hx⟩
    · rintro x ⟨U, hU, hx⟩
      obtain ⟨s, n, hs⟩ := (hS U hU).2 x hx
      exact ⟨s, n, fun t ht m hm ↦ ⟨U, hU, hs t ht m hm⟩⟩

private def proj : Extension X E → X
  | base x | sample x _ _ => x

private theorem continuous_proj : Continuous (proj : Extension X E → X) :=
  continuous_def.mpr fun _ hU ↦ ⟨hU, fun _ hx ↦ ⟨∅, 0, fun _ _ _ _ ↦ hx⟩⟩

private theorem continuous_base : Continuous (base : X → Extension X E) :=
  continuous_def.mpr fun _ hU ↦ hU.1

private theorem clopen_sample (x : X) (s : Finset E) (n : ℕ) :
    IsClopen ({sample x s n} : Set (Extension X E)) := by
  have hpre : base ⁻¹' ({sample x s n} : Set (Extension X E)) = ∅ := by ext y; simp
  constructor
  · refine isOpen_compl_iff.mp ⟨?_, fun y _ ↦ ⟨∅, n + 1, fun t _ m hm h ↦ ?_⟩⟩
    · simp [hpre]
    · have : m = n := (sample.inj h).2.2
      omega
  · refine ⟨?_, fun y hy ↦ ?_⟩
    · simp [hpre]
    · cases hy

private instance [T2Space X] : T2Space (Extension X E) where
  t2 a b hab := by
    cases a with
    | sample x s n =>
      have h := clopen_sample x s n
      exact ⟨_, _, h.isOpen, h.isClosed.isOpen_compl, rfl, Ne.symm hab, disjoint_compl_right⟩
    | base x =>
      cases b with
      | sample y t m =>
        have h := clopen_sample y t m
        exact ⟨_, _, h.isClosed.isOpen_compl, h.isOpen, hab, rfl, disjoint_compl_left⟩
      | base y =>
        obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation (show x ≠ y from
          fun h ↦ hab (congrArg base h))
        exact ⟨_, _, hU.preimage continuous_proj, hV.preimage continuous_proj,
          hx, hy, hd.preimage proj⟩

private theorem extension_cwn (h : IsCollectionwiseNormal X) :
    IsCollectionwiseNormal (Extension X E) := by
  intro ι F hc hd
  have hd' : IsDiscreteFamily (fun i ↦ base ⁻¹' F i) := by
    intro x
    obtain ⟨U, hu, hx, he⟩ := hd (base x)
    refine ⟨_, hu.preimage continuous_base, hx, ?_⟩
    rintro i j ⟨a, ha, ha'⟩ ⟨b, hb, hb'⟩
    exact he i j ⟨base a, ha, ha'⟩ ⟨base b, hb, hb'⟩
  obtain ⟨V, hv, hvd⟩ := h ι _ (fun i ↦ (hc i).preimage continuous_base) hd'
  let W (i : ι) : Set (Extension X E) :=
    {p | (proj p ∈ V i ∨ p ∈ F i) ∧ ∀ j, p ∈ F j → i = j}
  refine ⟨W, fun i ↦ ⟨?_, ?_⟩, ?_⟩
  · have trace : base ⁻¹' W i = V i := by
      ext x
      constructor
      · exact fun hx ↦ hx.1.elim id (fun hp ↦ (hv i).2 hp)
      · exact fun hx ↦ ⟨Or.inl hx, fun j hj ↦ by
          by_contra hn
          exact Set.disjoint_left.mp (hvd hn) hx ((hv j).2 hj)⟩
    refine ⟨by rw [trace]; exact (hv i).1, fun x hx ↦ ?_⟩
    have hx' : x ∈ V i := trace ▸ (show x ∈ base ⁻¹' W i from hx)
    obtain ⟨U, hu, hxU, he⟩ := hd (base x)
    obtain ⟨s, n, hs⟩ := hu.2 x hxU
    by_cases hbad : ∃ j, i ≠ j ∧ (U ∩ F j).Nonempty
    · obtain ⟨j, hij, hj⟩ := hbad
      have hnot : base x ∈ (F j)ᶜ := fun hp ↦ hij (hx.2 j hp)
      obtain ⟨t, m, ht⟩ := (hc j).isOpen_compl.2 x hnot
      classical
      refine ⟨s ∪ t, max n m, fun u hu' k hk ↦ ⟨Or.inl hx', fun l hl ↦ ?_⟩⟩
      have hlj := he l j ⟨_, hs u (Finset.subset_union_left.trans hu') k
        (le_of_max_le_left hk), hl⟩ hj
      subst l
      exact (ht u (Finset.subset_union_right.trans hu') k (le_of_max_le_right hk) hl).elim
    · refine ⟨s, n, fun t ht m hm ↦ ⟨Or.inl hx', fun j hj ↦ ?_⟩⟩
      exact Classical.byContradiction fun hij ↦ hbad ⟨j, hij, _, hs t ht m hm, hj⟩
  · intro p hp
    obtain ⟨U, _, hu, he⟩ := hd p
    exact ⟨Or.inr hp, fun j hj ↦ he i j ⟨p, hu, hp⟩ ⟨p, hu, hj⟩⟩
  · intro i j hij
    refine Set.disjoint_left.mpr fun p hi hj ↦ ?_
    exact Set.disjoint_left.mp (hvd hij)
      (hi.1.resolve_right fun h ↦ hij (hj.2 i h).symm)
      (hj.1.resolve_right fun h ↦ hij (hi.2 j h))

public section

/-- Gutev's Questions 8 and 7 are equivalent. The extra density hypothesis in Question 8
can always be arranged by adding isolated points to the domain. -/
theorem dense_iff :
    GutevCwnBanachLscContinuousOffDenseCompactValuesSelection ↔
    GutevCwnBanachLscContinuousOffCompactValuesSelection := by
  classical
  refine ⟨?_, fun h X E _ _ _ h₂ hc he Φ hl hv _ hu ↦ h X E h₂ hc he Φ hl hv hu⟩
  intro h X E _ _ _ h₂ hc he Φ hl hv hu
  choose a ha using fun x ↦ (hv x).1
  let F (x : X) (s : Finset E) : Set E := insert (a x) ((s : Set E) ∩ Φ x)
  let Ψ : Extension X E → Set E
    | base x => Φ x
    | sample x s _ => convexHull ℝ (F x s)
  have hk (x : X) (s : Finset E) (n : ℕ) : IsCompact (Ψ (sample x s n)) :=
    Set.Finite.isCompact_convexHull ℝ (((s.finite_toSet).inter_of_left (Φ x)).insert (a x))
  have hs (p : Extension X E) : Ψ p ⊆ Φ (proj p) := by
    cases p with
    | base x => exact Subset.rfl
    | sample x s n =>
      refine convexHull_min (insert_subset (ha x) inter_subset_right) ?_
      intro y hy z hz b c hb hcz hbc
      have eq : c = 1 - b := by linarith
      rw [eq]
      exact (hv x).2.2 y hy z hz b hb (by linarith)
  have hl' : IsLowerSemicontinuousMulti Ψ := by
    intro U hU
    refine ⟨hl U hU, ?_⟩
    rintro x ⟨y, hy, hyU⟩
    refine ⟨{y}, 0, fun s hsy n _ ↦ ⟨y, ?_, hyU⟩⟩
    exact subset_convexHull ℝ (F x s) (mem_insert_of_mem _ ⟨hsy (by simp), hy⟩)
  have hv' (p : Extension X E) : (Ψ p).Nonempty ∧ IsClosed (Ψ p) ∧ IsRealConvex (Ψ p) := by
    cases p with
    | base x => exact hv x
    | sample x s n =>
      refine ⟨⟨a x, subset_convexHull ℝ (F x s) (mem_insert _ _)⟩, (hk x s n).isClosed, ?_⟩
      intro y hy z hz t ht ht'
      exact convex_convexHull ℝ (F x s) hy hz ht (sub_nonneg.mpr ht') (by ring)
  have hd : Dense {p | IsCompact (Ψ p)} := by
    intro p
    cases p with
    | base x =>
      refine mem_closure_iff.mpr fun U hU hx ↦ ?_
      obtain ⟨s, n, hs⟩ := hU.2 x hx
      exact ⟨_, hs s (by rfl) n le_rfl, hk x s n⟩
    | sample x s n => exact subset_closure (hk x s n)
  obtain ⟨f, hf, hmem⟩ := h _ E inferInstance (extension_cwn hc) he Ψ hl' hv' hd
    (by
      intro p hp U hU hsub
      cases p with
      | sample x s n => exact (hp (hk x s n)).elim
      | base x =>
        obtain ⟨V, hV, hx, hsub'⟩ := hu x hp U hU hsub
        exact ⟨_, hV.preimage continuous_proj, hx, fun q hq ↦ (hs q).trans (hsub' _ hq)⟩)
  exact ⟨f ∘ base, hf.comp continuous_base, fun x ↦ hmem (base x)⟩

end

end TopologyByExample.OpenProblems.Resolved.GutevDenseCompactValues
