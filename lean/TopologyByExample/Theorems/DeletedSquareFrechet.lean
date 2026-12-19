/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.DeletedSquareSpace
import Mathlib.Topology.Instances.EReal.Lemmas

/-!
# A Fréchet–Urysohn criterion for compactifications of almost disjoint families

A finite-to-one map to a compact Hausdorff Fréchet–Urysohn space suffices if it
is continuous except at finitely many points. To apply this to an almost disjoint
family of sets of reals, label each isolated point by itself and each tip by the
limit of its set in the ordinary real line. Distinct limits ensure that fibres
have at most two points. The labels take values in the compact extended real line.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
This file was extracted and adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.DeletedSquare.PsiCompact

/-- Finite fibres and finitely many discontinuities suffice to lift the Fréchet–Urysohn
property between compact Hausdorff spaces. -/
public theorem frechet_of_finite_fibres {X Y : Type*} [TopologicalSpace X] [T2Space X]
    [CompactSpace X] [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] [FrechetUrysohnSpace Y]
    (f : X → Y) (hf : ∀ y, (f ⁻¹' {y}).Finite)
    {E : Set X} (he : E.Finite) (hc : ContinuousOn f Eᶜ) : FrechetUrysohnSpace X where
  closure_subset_seqClosure s x hx := by
    have : (𝓝[s] x).NeBot := mem_closure_iff_nhdsWithin_neBot.mp hx
    obtain ⟨y, hy⟩ := exists_clusterPt_of_compactSpace (map f (𝓝[s] x))
    -- Keep the lifts away from all obstructions except the desired limit itself.
    have hgood : ((E ∪ f ⁻¹' {y}) \ {x})ᶜ ∈ 𝓝 x :=
      ((he.union (hf y)).sdiff.isClosed.isOpen_compl).mem_nhds (by simp)
    obtain ⟨U, hu, hcl, hsub⟩ := exists_mem_nhds_isClosed_subset hgood
    have had : y ∈ closure (f '' (s ∩ U)) := by
      apply hy.mem_closure_of_mem
      exact mem_map.mpr (mem_of_superset
        (inter_mem self_mem_nhdsWithin (mem_nhdsWithin_of_mem_nhds hu))
        (subset_preimage_image f _))
    obtain ⟨v, hv, hvy⟩ := mem_closure_iff_seq_limit.mp had
    choose u hu₁ hu₂ using hv
    refine ⟨u, fun n ↦ (hu₁ n).1, tendsto_nhds.mpr fun V hV hxV ↦ ?_⟩
    -- Compactness forces the sequence into every neighbourhood of x.
    have avoid : U \ V ⊆ (E ∪ f ⁻¹' {y})ᶜ := by
      rintro z ⟨hz, hz'⟩ h
      exact hsub hz ⟨h, fun heq ↦ hz' ((mem_singleton_iff.mp heq).symm ▸ hxV)⟩
    have hclosed : IsClosed (f '' (U \ V)) :=
      ((hcl.sdiff hV).isCompact.image_of_continuousOn
        (hc.mono fun _ h h' ↦ avoid h (.inl h'))).isClosed
    have hny : y ∉ f '' (U \ V) := by
      rintro ⟨z, hz, heq⟩
      exact avoid hz (.inr heq)
    filter_upwards [hvy (hclosed.isOpen_compl.mem_nhds hny)] with n hn
    exact by_contra fun hn' ↦ hn ⟨u n, ⟨(hu₁ n).2, hn'⟩, hu₂ n⟩

open Space

/-- If all members converge cofinitely to different real limits, the compactified
almost disjoint space is Fréchet–Urysohn. -/
public theorem frechet (A : Set (Set ℝ)) [T2Space (Space A)] (l : A → ℝ) (hl : Function.Injective l)
    (ht : ∀ a : A, Tendsto (Subtype.val : a.val → ℝ) cofinite (𝓝 (l a))) :
    FrechetUrysohnSpace (Space A) := by
  let f : Space A → EReal
    | pt x => x
    | tip a => l a
    | Space.star => ⊤
  refine frechet_of_finite_fibres f (fun y ↦ ?_) (finite_singleton Space.star) ?_
  · have hpt : {x : ℝ | (x : EReal) = y}.Finite :=
      (finite_singleton y).preimage EReal.coe_injective.injOn
    have htip : {a : A | (l a : EReal) = y}.Finite := hpt.preimage hl.injOn
    apply (((hpt.image (pt (𝒜 := A))).union (htip.image tip)).insert Space.star).subset
    rintro (x | a | _) h
    · exact .inr (.inl ⟨x, h, rfl⟩)
    · exact .inr (.inr ⟨a, h, rfl⟩)
    · exact .inl rfl
  · intro x hx
    refine ContinuousAt.continuousWithinAt (tendsto_nhds.mpr fun U ho hu ↦ ?_)
    have hpre : IsOpen ((f ⁻¹' U) ∩ ({Space.star} : Set (Space A))ᶜ) := by
      constructor
      · intro a ha
        have ht' := (continuous_coe_real_ereal.tendsto (l a)).comp (ht a)
        apply ((mem_cofinite.mp (ht' (ho.mem_nhds ha.1))).image Subtype.val).subset
        rintro z ⟨hz, hz'⟩
        exact ⟨⟨z, hz⟩, fun e ↦ hz' ⟨e, by simp⟩, rfl⟩
      · simp
    exact mem_of_superset (hpre.mem_nhds ⟨hu, hx⟩) inter_subset_left

/-- Maximality against infinite subsets precludes convergence from the isolated
points to infinity. -/
public theorem not_tendsto_star {D : Type} {A : Set (Set D)}
    (had : ∀ a b : A, a ≠ b → (a.val ∩ b.val).Finite)
    (hm : ∀ s : Set D, s.Infinite → ∃ a : A, (s ∩ a.val).Infinite) (u : ℕ → D) :
    ¬ Tendsto (fun n ↦ pt (𝒜 := A) (u n)) atTop (𝓝 Space.star) := by
  intro hu
  have : T2Space (Space A) := hausdorff had
  have hi : (range u).Infinite := by
    intro hf
    have hmem := (hf.image (pt (𝒜 := A))).isClosed.mem_of_tendsto hu
      (Eventually.of_forall fun n ↦ mem_image_of_mem _ (mem_range_self n))
    obtain ⟨_, _, he⟩ := hmem
    cases he
  obtain ⟨a, ha⟩ := hm _ hi
  obtain ⟨n, hn⟩ := eventually_atTop.1
    (hu ((clopen_block had a).isClosed.isOpen_compl.mem_nhds (star_notMem_block a)))
  apply ha
  apply ((finite_Iio n).image u).subset
  rintro _ ⟨⟨m, rfl⟩, hm⟩
  exact ⟨m, lt_of_not_ge fun h ↦ hn m h (pt_mem_block.mpr hm), rfl⟩

/-- On an uncountable discrete set a maximal almost disjoint family of countably
infinite sets gives a compactification which fails the Fréchet–Urysohn property. -/
public theorem not_frechet {D : Type} [Uncountable D] {A : Set (Set D)}
    (hc : ∀ a : A, a.val.Countable) (hi : ∀ a : A, a.val.Infinite)
    (had : ∀ a b : A, a ≠ b → (a.val ∩ b.val).Finite)
    (hm : ∀ s : Set D, s.Infinite → ∃ a : A, (s ∩ a.val).Infinite) :
    ¬ FrechetUrysohnSpace (Space A) := by
  intro h
  obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp (dense_pt hc hi Space.star)
  choose u hu using hv
  exact not_tendsto_star had hm u ((funext hu).symm ▸ ht)

end TopologyByExample.DeletedSquare.PsiCompact
