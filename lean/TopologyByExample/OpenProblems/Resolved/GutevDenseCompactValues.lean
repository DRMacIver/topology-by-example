/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import Mathlib.Analysis.Convex.Topology
public import TopologyByExample.Theorems.OrderedShrinking
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Compact values on a dense set in Gutev's selection problems

Attach a net of isolated points to each point of the domain. Its values run through
compact convex hulls of finite subsets of the original value. This preserves lower
semicontinuity everywhere and upper semicontinuity at noncompact values. The resulting
domain is again collectionwise normal, and selections restrict to the original domain.
In the absence of the upper semicontinuity assumption the selection statement
is false. On the first uncountable ordinal use functions on its one-point
compactification which vanish at infinity and are one on a given initial segment.
A selection would have compact image meeting a decreasing family of closed sets
with empty intersection.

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

private theorem transfer {X E : Type} [TopologicalSpace X] [NormedAddCommGroup E]
    [NormedSpace ℝ E] [T2Space X] (hc : IsCollectionwiseNormal X) [he : CompleteSpace E]
    (Φ : X → Set E) (hl : IsLowerSemicontinuousMulti Φ)
    (hv : ∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ IsRealConvex (Φ x))
    (h : GutevCwnBanachLscDenselyCompactValuedSelection ∨
      GutevCwnBanachLscContinuousOffDenseCompactValuesSelection ∧
      ∀ p, ¬ IsCompact (Φ p) → ∀ U : Set E, IsOpen U → Φ p ⊆ U →
        ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ ∀ x ∈ V, Φ x ⊆ U) :
    ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ Φ x := by
  classical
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
  have sel : ∃ f : Extension X E → E, Continuous f ∧ ∀ x, f x ∈ Ψ x := by
    rcases h with h | ⟨h, hu⟩
    · exact h _ E inferInstance (extension_cwn hc) he Ψ hl' hv' hd
    apply h _ E inferInstance (extension_cwn hc) he Ψ hl' hv' hd
    intro p hp U hU hsub
    cases p with
    | sample x s n => exact (hp (hk x s n)).elim
    | base x =>
      obtain ⟨V, hV, hx, hsub'⟩ := hu x hp U hU hsub
      exact ⟨_, hV.preimage continuous_proj, hx, fun q hq ↦ (hs q).trans (hsub' _ hq)⟩
  obtain ⟨f, hf, hmem⟩ := sel
  exact ⟨f ∘ base, hf.comp continuous_base, fun x ↦ hmem (base x)⟩

public section

/-- The extra density assumption can be arranged by attaching isolated points. -/
theorem dense_iff :
    GutevCwnBanachLscContinuousOffDenseCompactValuesSelection ↔
    GutevCwnBanachLscContinuousOffCompactValuesSelection := by
  refine ⟨?_, fun h X E _ _ _ h₂ hc he Φ hl hv _ hu ↦ h X E h₂ hc he Φ hl hv hu⟩
  intro h X E _ _ _ h₂ hc he Φ hl hv hu
  exact transfer hc Φ hl hv (.inr ⟨h, hu⟩)

open scoped _root_.OnePoint
local notation "W" => OmegaOne
local notation "K" => _root_.OnePoint W
local notation "B" => C(K, ℝ)

private theorem obstruction (h : GutevCwnBanachLscDenselyCompactValuedSelection ∨
    GutevNedevValovCwnBanachDecreasingIntersectionFamilySelection) : False := by
  have hc : IsCollectionwiseNormal W := by
    have : GeneralizedOrderedSpace W := generalizedOrdered_of_orderable
      OmegaOne.exists_linearOrder_orderTopology
    have : MonotonicallyNormalSpace W := SatV2.monotonicallyNormal_of_generalizedOrdered
    have : CollectionwiseNormalSpace W := collectionwise_of_monotoneNormal
    intro ι F hcl hd
    obtain ⟨U, ho, hs, hp⟩ := CollectionwiseNormalSpace.disjoint_open_expansion F hcl hd
    exact ⟨U, fun i ↦ ⟨ho i, hs i⟩, hp⟩
  let Φ (x : W) : Set B := {f | f ∞ = 0 ∧ ∀ y : W, y ≤ x → f ↑y = 1}
  have hm : Antitone Φ :=
    fun _ _ h _ hf ↦ ⟨hf.1, fun y hy ↦ hf.2 y (hy.trans h)⟩
  have hl : IsLowerSemicontinuousMulti Φ := by
    intro U _
    apply isOpen_iff_forall_mem_open.mpr
    rintro x ⟨f, hf, hu⟩
    exact ⟨Iic x, fun y hy ↦ ⟨f, hm hy hf, hu⟩, OmegaOne.isOpen_Iic x, mem_Iic.mpr le_rfl⟩
  have hv (x : W) : (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ IsRealConvex (Φ x) := by
    refine ⟨?_, ?_, ?_⟩
    · obtain ⟨f, h₀, h₁, _⟩ := exists_continuous_zero_one_of_isClosed
        (isClosed_singleton (x := (∞ : K)))
        ((OmegaOne.isCompact_Iic x).image _root_.OnePoint.continuous_coe).isClosed
        (by simp)
      exact ⟨f, h₀ rfl, fun y hy ↦ h₁ ⟨y, hy, rfl⟩⟩
    · change IsClosed ({f : B | f ∞ = 0} ∩ {f : B | ∀ y : W, y ≤ x → f ↑y = 1})
      simp only [ofPred_forall]
      exact (isClosed_eq (continuous_eval_const _) continuous_const).inter
        (isClosed_iInter fun y ↦ isClosed_iInter fun _ ↦
          isClosed_eq (continuous_eval_const _) continuous_const)
    · intro f hf g hg t _ _
      constructor
      · simp [hf.1, hg.1]
      · intro y hy
        simp [hf.2 y hy, hg.2 y hy]
  have hsel : ∃ f : W → B, Continuous f ∧ ∀ x, f x ∈ Φ x := by
    rcases h with h | h
    · exact transfer hc Φ hl hv (.inl h)
    let L : Set (Set B) := {S | (S.Nonempty ∧ IsClosed S ∧ IsRealConvex S) ∧
      ((IsCompact S ∨ S = univ) ∨ S ∈ range Φ)}
    refine h W B inferInstance hc inferInstance L (fun _ h ↦ h.1)
      (fun _ ha hb hc hd ↦ ⟨⟨ha, hb, hc⟩, .inl hd⟩) ?_ Φ hl
      (fun x ↦ ⟨hv x, .inr (mem_range_self x)⟩)
    intro F hF ha
    by_cases he : ∃ n, IsCompact (F n)
    · obtain ⟨n, hn⟩ := he
      obtain ⟨g, hg⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        (fun i ↦ F (max n i))
        (fun i j ↦ ⟨max i j, ha (by omega), ha (by omega)⟩)
        (fun i ↦ (hF _).1.1) (fun i ↦ hn.of_isClosed_subset (hF _).1.2.1
          (ha (le_max_left _ _))) (fun i ↦ (hF _).1.2.1)
      exact ⟨g, mem_iInter.mpr fun i ↦ ha (le_max_right n i) (mem_iInter.mp hg i)⟩
    have hex (i : ℕ) : ∃ x, Φ x ⊆ F i := by
      rcases (hF i).2 with (hi | hi) | ⟨x, hx⟩
      · exact (he ⟨i, hi⟩).elim
      · exact ⟨Classical.arbitrary W, hi.symm ▸ subset_univ _⟩
      · exact ⟨x, hx.le⟩
    choose x hx using hex
    obtain ⟨y, hy⟩ := OmegaOne.bddAbove_of_countable (countable_range x)
    obtain ⟨g, hg⟩ := (hv y).1
    exact ⟨g, mem_iInter.mpr fun i ↦ hx i (hm (hy (mem_range_self i)) hg)⟩
  obtain ⟨f, hf, hs⟩ := hsel
  have hk : IsCompact (range f) := by
    have : CountablyCompactSpace (range f) := isCountablyCompact_iff_countablyCompactSpace.mp
      (by rw [← image_univ]; exact CountablyCompactSpace.isCountablyCompact_univ.image hf)
    exact isCompact_iff_compactSpace.mpr compactSpace_of_paracompactSpace_of_countablyCompactSpace
  obtain ⟨g, hg⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun x ↦ range f ∩ Φ x)
    (fun i j ↦ ⟨max i j, inter_subset_inter_right _ (hm (le_max_left _ _)),
      inter_subset_inter_right _ (hm (le_max_right _ _))⟩)
    (fun i ↦ ⟨f i, mem_range_self i, hs i⟩)
    (fun i ↦ hk.inter_right (hv i).2.1) (fun i ↦ hk.isClosed.inter (hv i).2.1)
  have hh (i : W) : g ∈ Φ i := (mem_iInter.mp hg i).2
  have : NoncompactSpace W := ⟨fun h ↦ OmegaOne.not_compactSpace ⟨h⟩⟩
  have he : (g : K → ℝ) = fun _ ↦ 1 :=
    _root_.OnePoint.denseRange_coe.equalizer g.continuous continuous_const
      (funext fun i ↦ (hh i).2 i le_rfl)
  exact zero_ne_one ((hh (Classical.arbitrary W)).1.symm.trans (congrFun he ∞))

/-- Attaching isolated points refutes the dense compact values assertion. -/
theorem no_dense : ¬ GutevCwnBanachLscDenselyCompactValuedSelection :=
  fun h ↦ obstruction (.inl h)

/-- Countable intersections do not suffice on the first uncountable ordinal. -/
theorem no_cip : ¬ GutevNedevValovCwnBanachDecreasingIntersectionFamilySelection :=
  fun h ↦ obstruction (.inr h)

end

end TopologyByExample.OpenProblems.Resolved.GutevDenseCompactValues
