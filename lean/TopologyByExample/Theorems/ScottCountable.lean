/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottRefinements
import TopologyByExample.Theorems.ClosedPointCovering
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.QuotientCoverProperties
import TopologyByExample.Theorems.QuotientPointProperties
import TopologyByExample.Operators.KolmogorovQuotient
import Mathlib.Tactic.TypeStar

/-!
# Countable paracompactness in Scott spaces

Suppose a countably paracompact Scott space is submetacompact or meta-Lindelöf.
The closure of each principal upper set is compact, hence meets only finitely
many closed points. After taking the Kolmogorov quotient one can therefore
find a countable family of closed points whose upper sets cover an open
neighbourhood of any given point. A countable cover separating these closed
points gives a closed compact neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.ScottTopologySpace

variable {X : Type*} [TopologicalSpace X]

private def above (x : X) := {y : X | SpecLE x y}

private theorem countablyCompact_above [CountablyParacompactSpace X] (x : X) :
    IsCountablyCompact (closure (above x)) := by
  refine isCountablyCompact_iff_countable_open_cover.mpr fun U ho hc ↦ ?_
  let F (n : ℕ) := closure (above x) \ ⋃ i ∈ Finset.range n, U i
  have hcl (n : ℕ) : IsClosed (F n) :=
    isClosed_closure.sdiff (isOpen_biUnion fun i _ ↦ ho i)
  have hanti : Antitone F := fun _ _ h ↦
    sdiff_subset_sdiff Subset.rfl (iUnion₂_mono' fun i hi ↦
      ⟨i, Finset.range_mono h hi, Subset.rfl⟩)
  have hem : ⋂ n, F n = ∅ := by
    apply eq_empty_of_forall_notMem
    intro y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_iInter.mp hy 0).1)
    exact (mem_iInter.mp hy (i + 1)).2
      (mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_self _), hi⟩)
  obtain ⟨G, hg, hs, _, h⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hcl hanti hem
  have hex : ∃ n, x ∉ closure (G n) := by
    by_contra! hn
    exact (show x ∈ (∅ : Set X) by rw [← h]; exact mem_iInter.mpr hn)
  obtain ⟨n, hn⟩ := hex
  refine ⟨Finset.range n, fun y hy ↦ ?_⟩
  by_contra hno
  obtain ⟨z, hz, hxz⟩ := mem_closure_iff.mp hy (G n) (hg n) (hs n ⟨hy, hno⟩)
  exact hn (closure_mono (singleton_subset_iff.mpr hz) hxz)

private def neighbours (x : X) : Set X :=
  {d | IsClosed ({d} : Set X)} ∩ closure (above x)

private def stage (x : X) : ℕ → Set X
  | 0 => {x}
  | n + 1 => ⋃ d ∈ stage x n, neighbours d

variable [ScottTopologySpace X]

private theorem finite_neighbours (x : X) (h : IsCompact (closure (above x))) :
    (neighbours x).Finite := by
  have hc : IsClosed {d : X | IsClosed ({d} : Set X)} :=
    isClosed_of_closedPoints fun _ h ↦ h
  apply (h.inter_left hc).finite
  apply isDiscrete_iff_forall_mem_exists_isClosed.mpr
  exact fun s hs ↦ ⟨s, isClosed_of_closedPoints (fun _ h ↦ (hs h).1), inter_eq_left.mpr hs⟩

private theorem reachable (hk : ∀ x : X, IsCompact (closure (above x))) {d : X}
    (hd : IsClosed ({d} : Set X)) :
    ∃ s : Set X, d ∈ s ∧ s.Countable ∧ (∀ e ∈ s, IsClosed ({e} : Set X)) ∧
      ∀ e ∈ s, neighbours e ⊆ s := by
  have hf (n : ℕ) : (stage d n).Finite := by
    induction n with
    | zero => exact finite_singleton _
    | succ n ih => exact ih.biUnion fun x _ ↦ finite_neighbours x (hk x)
  refine ⟨⋃ n, stage d n, mem_iUnion.mpr ⟨0, rfl⟩,
    countable_iUnion (fun n ↦ (hf n).countable), ?_, ?_⟩
  · intro e he
    obtain ⟨n, hn⟩ := mem_iUnion.mp he
    cases n with
    | zero =>
      have eq : e = d := hn
      exact eq.symm ▸ hd
    | succ n =>
      obtain ⟨x, _, hx⟩ := mem_iUnion₂.mp hn
      exact hx.1
  · intro e he y hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp he
    exact mem_iUnion.mpr ⟨n + 1, mem_iUnion₂.mpr ⟨e, hn, hy⟩⟩

private theorem local_countable [T0Space X] (hk : ∀ x : X, IsCompact (closure (above x)))
    (x : X) : ∃ s : Set X, s.Countable ∧ (∀ e ∈ s, IsClosed ({e} : Set X)) ∧
    (⋃ e ∈ s, above e) ∈ 𝓝 x := by
  have below (z : X) : ∃ d, IsClosed ({d} : Set X) ∧ SpecLE d z := by
    obtain ⟨d, hd, hc⟩ := closedPoint_of_compact_closure_singleton z
      ((hk z).of_isClosed_subset isClosed_closure
        (closure_mono (singleton_subset_iff.mpr (specLE_refl z))))
    exact ⟨d, hc, hd⟩
  obtain ⟨d, hd, hdx⟩ := below x
  obtain ⟨s, hs, hc, hcl, hneigh⟩ := reachable hk hd
  refine ⟨s, hc, hcl, IsOpen.mem_nhds ?_ (mem_iUnion₂.mpr ⟨d, hs, hdx⟩)⟩
  rw [isOpen_iff_isScottOpenSpec]
  refine ⟨isSaturated_iff_forall_specLE.mpr ?_, ?_⟩
  · intro y hy z hyz
    obtain ⟨e, he, hey⟩ := mem_iUnion₂.mp hy
    exact mem_iUnion₂.mpr ⟨e, he, SpecLE.trans hey hyz⟩
  intro A ha _ y hsup hy
  obtain ⟨z, hz⟩ := ha
  obtain ⟨e, he, hey⟩ := mem_iUnion₂.mp hy
  obtain ⟨p, hp, hpz⟩ := below z
  have hpy := hpz.trans (hsup.1 _ hz)
  have hps : p ∈ s := hneigh e he
    ⟨hp, closure_mono (singleton_subset_iff.mpr hey) hpy⟩
  exact ⟨z, hz, mem_iUnion₂.mpr ⟨p, hps, hpz⟩⟩

variable [CountablyParacompactSpace X]

private theorem local_compact [T0Space X] (hk : ∀ x : X, IsCompact (closure (above x))) :
    LocallyRelativelyCompactSpace X := by
  refine locallyRelativelyCompactSpace_iff_closed.mpr fun x ↦ ?_
  obtain ⟨s, hc, hcl, hx⟩ := local_countable hk x
  let U (d : X) := (s \ {d})ᶜ
  let 𝒰 := insert sᶜ (U '' s)
  have ho : ∀ u ∈ 𝒰, IsOpen u := by
    rintro _ (rfl | ⟨d, _, rfl⟩)
    · exact (isClosed_of_closedPoints hcl).isOpen_compl
    exact (isClosed_of_closedPoints (s := s \ {d}) fun _ h ↦ hcl _ h.1).isOpen_compl
  have hcov : ⋃₀ 𝒰 = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y ∈ s
    · exact mem_sUnion.mpr ⟨_, Or.inr (mem_image_of_mem U hy), fun h ↦ h.2 rfl⟩
    exact mem_sUnion.mpr ⟨_, Or.inl rfl, hy⟩
  obtain ⟨V, hv, hcV, hlf, hr⟩ := CountablyParacompactSpace.locallyFinite_refinement 𝒰
    ((hc.image U).insert _) ho hcov
  have hev (d : s) : ∃ v : V, d.val ∈ v.val := by
    obtain ⟨v, hv, hd⟩ := Refinements.member hcV d.val
    exact ⟨⟨v, hv⟩, hd⟩
  choose f hf using hev
  have hi : Function.Injective f := by
    intro d e he
    obtain ⟨u, (rfl | ⟨z, _, rfl⟩), hsub⟩ := hr _ (f d).property
    · exact (hsub (hf d) d.property).elim
    have hdz : d.val = z := by_contra fun hn ↦ hsub (hf d) ⟨d.property, hn⟩
    have hez : e.val = z := by_contra fun hn ↦
      hsub (show e.val ∈ (f d).val by rw [he]; exact hf e) ⟨e.property, hn⟩
    exact Subtype.ext (hdz.trans hez.symm)
  obtain ⟨W, hw, hfin⟩ := hlf x
  let F := {d : s | ((f d).val ∩ W).Nonempty}
  have hF : F.Finite := hfin.preimage hi.injOn
  refine ⟨⋃ d ∈ F, closure (above d.val), Filter.mem_of_superset
    (Filter.inter_mem hx hw) ?_, hF.isClosed_biUnion fun _ _ ↦ isClosed_closure,
    hF.isCompact_biUnion fun d _ ↦ hk d.val⟩
  rintro y ⟨hy, hyw⟩
  obtain ⟨d, hd, hdy⟩ := mem_iUnion₂.mp hy
  let e : s := ⟨d, hd⟩
  have hyf := specLE_iff_forall_isOpen.mp hdy _ (hv _ (f e).property) (hf e)
  exact mem_iUnion₂.mpr ⟨e, ⟨y, hyf, hyw⟩, subset_closure hdy⟩

private theorem local_of_covering (h : SubmetacompactSpace X ∨ MetaLindelofSpace X) :
    LocallyRelativelyCompactSpace X := by
  have : ScottTopologySpace (SeparationQuotient X) :=
    KolmogorovQuotient.scottTopologySpace_iff.mpr inferInstance
  have : CountablyParacompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.countablyParacompactSpace_iff.mpr inferInstance
  apply KolmogorovQuotient.locallyRelativelyCompactSpace_iff.mp
  apply local_compact
  intro x
  rcases h with h | h
  · have := KolmogorovQuotient.submetacompactSpace_iff.mpr h
    exact compact_of_submeta isClosed_closure (countablyCompact_above x)
  have := KolmogorovQuotient.metaLindelofSpace_iff.mpr h
  exact compact_of_meta isClosed_closure (countablyCompact_above x)

/-- Countably paracompact submetacompact Scott spaces have closed compact neighbourhoods. -/
public theorem locallyRelativelyCompact_of_countablyParacompact_submeta
    [SubmetacompactSpace X] : LocallyRelativelyCompactSpace X :=
  local_of_covering (.inl inferInstance)

/-- Countably paracompact meta-Lindelöf Scott spaces have closed compact neighbourhoods. -/
public theorem locallyRelativelyCompact_of_countablyParacompact_meta
    [MetaLindelofSpace X] : LocallyRelativelyCompactSpace X :=
  local_of_covering (.inr inferInstance)

end TopologyByExample.ScottTopologySpace
