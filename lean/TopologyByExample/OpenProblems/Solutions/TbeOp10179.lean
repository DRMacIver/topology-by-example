/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Theorems.GridProperties

/-!
# A perfectly normal sequentially discrete space that is not metacompact (TBE-OP-10179)

In Bing's Example H keep the distinguished points together with the nondistinguished points whose
set of odd coordinates is countable. The subspace is perfectly normal, since perfect normality is
hereditary.

A sequence of nondistinguished points of the subspace converging to a distinguished point `p`
would have a countable union `S` of odd supports; a coordinate containing `p` outside `S` gives a
clopen neighbourhood of `p` that the sequence never enters. As the other points are isolated and
the distinguished points form a discrete set, every convergent sequence is eventually constant.

Bing's argument against metacompactness goes through: given finite parity conditions at
uncountably many distinguished points, infinitely many of them are met by one lifted binary
pattern, and the pattern can be cut down to the countably many coordinates involved.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10179

namespace BingSub

open BingExampleH

/-- The coordinates at which a point of Example H takes an odd value. -/
def oddSupp (x : Space) : Set Coord := {q | x.value q % 2 = 1}

/-- The distinguished points and the points with countably many odd coordinates. -/
def sub : Set Space := {x | x ∈ range point ∨ (oddSupp x).Countable}

/-- The subspace of Example H. -/
abbrev Y : Type := sub

/-- A distinguished point of the subspace. -/
noncomputable def pt (p : ℝ) : Y := ⟨point p, Or.inl ⟨p, rfl⟩⟩

/-- The traces of the spikes form a neighbourhood basis at a distinguished point. -/
theorem nhdsPt (p : ℝ) : (𝓝 (pt p)).HasBasis (fun _ ↦ True)
    (fun a : Finset Coord × ℕ ↦ Subtype.val ⁻¹' spike (point p) a.1 a.2) := by
  rw [nhds_subtype]
  exact (nhds_point p).comap _

/-- Nondistinguished points of the subspace are isolated. -/
theorem isOpenSingleton {y : Y} (hy : y.val ∉ range point) : IsOpen ({y} : Set Y) := by
  have : IsOpen ((Subtype.val : Y → Space) ⁻¹' {y.val}) :=
    (isOpen_singleton_of_not_principal hy).preimage continuous_subtypeVal
  rwa [show Subtype.val ⁻¹' {y.val} = ({y} : Set Y) from
    Set.ext fun z ↦ by simp [Subtype.ext_iff]] at this

/-- Uncountably many coordinates contain a given label. -/
theorem existsCoord (p : ℝ) {S : Set Coord} (hS : S.Countable) : ∃ q : Coord, p ∈ q ∧ q ∉ S := by
  by_contra! h
  have hinj : Injective (fun t : ℝ ↦ ({t}ᶜ : Set ℝ)) :=
    compl_injective.comp singleton_injective
  have hc : ({p}ᶜ : Set ℝ).Countable :=
    (hS.preimage hinj).mono fun t ht ↦ h _ (mem_compl_singleton_iff.2 (Ne.symm ht))
  apply not_countable_univ (α := ℝ)
  rw [← compl_union_self {p}]
  exact hc.union (countable_singleton p)

/-- Every convergent sequence in the subspace is eventually constant. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace Y := by
  classical
  refine ⟨fun u y hu ↦ ?_⟩
  by_cases hy : y.val ∈ range point
  · obtain ⟨p, hp⟩ := hy
    obtain rfl : y = pt p := Subtype.ext hp.symm
    let S : Set Coord := ⋃ n, if (u n).val ∈ range point then ∅ else oddSupp (u n).val
    have hS : S.Countable := countable_iUnion fun n ↦ by
      by_cases h : (u n).val ∈ range point
      · simp only [h, ↓reduceIte]
        exact countable_empty
      · simp only [h, ↓reduceIte]
        exact (u n).property.resolve_left h
    obtain ⟨q, hpq, hqS⟩ := existsCoord p hS
    have hyes : Subtype.val ⁻¹' yes q ∈ 𝓝 (pt p) :=
      continuous_subtypeVal.continuousAt.preimage_mem_nhds
        ((isClopen_yes q).isOpen.mem_nhds ((point_mem_yes p q).2 hpq))
    have hsp : Subtype.val ⁻¹' spike (point p) ∅ 0 ∈ 𝓝 (pt p) :=
      (nhdsPt p).mem_of_mem (i := (∅, 0)) trivial
    filter_upwards [hu hyes, hu hsp] with n h1 h2
    rcases h2 with h2 | h2
    · exact Subtype.ext h2
    · exfalso
      have hnd : (u n).val ∉ range point := fun ⟨r, hr⟩ ↦
        not_point_mem_tail _ _ _ r (hr ▸ h2)
      exact hqS (mem_iUnion.2 ⟨n, by simp only [hnd, ↓reduceIte]; exact h1⟩)
  · exact hu ((isOpenSingleton hy).mem_nhds rfl)

/-- One lifted pattern with countably many odd coordinates lies in infinitely many of any given
spikes. -/
theorem infiniteSpikes (f : ℝ → Finset Coord) (height : ℝ → ℕ) :
    ∃ x ∈ sub, {p | x ∈ spike (point p) (f p) (height p)}.Infinite := by
  classical
  obtain ⟨a, ha⟩ : ∃ a : ℕ × ℕ, ({p | ((f p).card, height p) = a}).Infinite := by
    by_contra! h
    have hc := countable_iUnion fun a ↦ (h a).countable
    apply not_countable_univ (α := ℝ)
    exact hc.mono fun p _ ↦ mem_iUnion.2 ⟨((f p).card, height p), rfl⟩
  obtain ⟨s, hs⟩ := BingExampleG.compatible_of_bounded
    (fun p ↦ (BingExampleG.point p).support) a.1 ha f
    (fun p hp ↦ (congrArg Prod.fst hp).le)
  let g := hs.natEmbedding
  let U : Set Coord := ⋃ n, ((f (g n).val : Finset Coord) : Set Coord)
  have hU : U.Countable := countable_iUnion fun n ↦ (f (g n).val).finite_toSet.countable
  refine ⟨liftBinary (s ∩ U) a.2, Or.inr (hU.mono fun q hq ↦ ?_), ?_⟩
  · have := liftBinary_parity (s ∩ U) a.2 q
    change (liftBinary (s ∩ U) a.2).value q % 2 = 1 at hq
    rw [hq] at this
    by_contra hn
    simp only [show q ∉ s ∩ U from fun h ↦ hn h.2, ↓reduceIte] at this
    exact one_ne_zero this
  · refine (infinite_range_of_injective (fun m n h ↦ g.injective (Subtype.ext h))).mono ?_
    rintro _ ⟨n, rfl⟩
    have hp := (g n).property
    apply Or.inr
    constructor
    · intro q
      rw [show height (g n).val = a.2 from congrArg Prod.snd hp.1]
      exact liftBinary_high _ a.2 q
    · intro q hq
      rw [liftBinary_parity]
      have hqU : q ∈ U := mem_iUnion.2 ⟨n, hq⟩
      have hq' : q ∈ s ↔ (g n).val ∈ q := hp.2 q hq
      by_cases h : (g n).val ∈ q <;> simp [point, h, hq', hqU]

/-- The subspace is not metacompact. -/
theorem notMetacompactSpace : ¬MetacompactSpace Y := by
  classical
  intro h
  let S : Set (Set Y) := {U | IsOpen U ∧ (pt ⁻¹' U).Subsingleton}
  have hcov : ⋃₀ S = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y.val ∈ range point
    · obtain ⟨p, hp⟩ := hy
      refine mem_sUnion.2 ⟨Subtype.val ⁻¹' basic (point p) (∅, 0),
        ⟨(isOpen_basic _ _).preimage continuous_subtypeVal, fun r hr s hs ↦ ?_⟩, ?_⟩
      · change point r ∈ basic (point p) (∅, 0) at hr
        change point s ∈ basic (point p) (∅, 0) at hs
        rw [basic_point] at hr hs
        exact point_injective (((point_mem_spike_iff _ _ _ r).1 hr).trans
          ((point_mem_spike_iff _ _ _ s).1 hs).symm)
      · change y.val ∈ basic (point p) (∅, 0)
        rw [← hp]
        exact mem_basic_self _ _
    · refine mem_sUnion.2 ⟨{y}, ⟨isOpenSingleton hy, fun r hr ↦ ?_⟩, rfl⟩
      exact (hy ⟨r, congrArg Subtype.val (mem_singleton_iff.1 hr)⟩).elim
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := h.pointFinite_refinement S (fun _ h ↦ h.1) hcov
  have hchoose (p : ℝ) : ∃ v : V, pt p ∈ v.val := by
    obtain ⟨v, hv, hpv⟩ := mem_sUnion.1 (hV ▸ mem_univ (pt p))
    exact ⟨⟨v, hv⟩, hpv⟩
  choose k hk using hchoose
  have hki : Injective k := by
    intro p q he
    obtain ⟨U, hU, hsub⟩ := hVU _ (k p).property
    exact hU.2 (hsub (hk p)) (hsub (he.symm ▸ hk q))
  have hb (p : ℝ) := (nhdsPt p).mem_iff.1 ((hVo _ (k p).property).mem_nhds (hk p))
  choose a _ ha using hb
  obtain ⟨x, hxY, hx⟩ := infiniteSpikes (fun p ↦ (a p).1) (fun p ↦ (a p).2)
  exact hx (((hVf ⟨x, hxY⟩).preimage hki.injOn).subset fun p hp ↦ ha p hp)

end BingSub

/-- TBE-OP-10179: a subspace of Bing's Example H is perfectly normal and sequentially discrete
but not metacompact. -/
theorem curated100Frontier10179 : Curated100Frontier10179 :=
  ⟨BingSub.Y, inferInstance, inferInstance, BingSub.sequentiallyDiscreteSpace,
    BingSub.notMetacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10179
