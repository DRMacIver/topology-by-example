/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Evgenii Pavlov
-/
module

import Mathlib.Order.Interval.Set.IsoIoo
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Spaces.General.Bundle17
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.General.Bundle08
public import TopologyByExample.Spaces.Polish.Bundle07
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.Polish.Bundle02
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.SetTheoretic.Bundle02

/-!
# `TopologyByExample.Theorems.SpaceProperties.Bundle01`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.SpaceProperties.ArclessDispersion
section _Consolidated_001

/-!
# TBE-OP-4923: a countable dispersion set in an arcless continuum

We prove `disproved : ¬ ImplicationPolishTotallyPathDiscCountableDispersionPunctiform`, with the
library's arcless sine-insertion continuum as witness: it is a nondegenerate compact metrizable
connected space with no nonconstant paths, so it is not punctiform. It has a countable dispersion
set. At each stage of the inverse system a countable set of unselected points separates every
connected set, first in the interval by a countable dense set of values and then inside each
inserted interval by a countable dense set of heights; unselected points have unique threads in
the inverse limit, so the union of these sets pulls back to a countable dispersion set.

The dispersion-set argument for the library's continuum, and its Lean proof, were written by
OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SpaceProperties.ArclessDispersion

open SineInsertion SineInsertionConstruction

private theorem real_cuts {X : Type*} [TopologicalSpace X] (F : Set X) (f : C(X, ℝ))
    (hi : InjOn f F) {A : Set X} (hA : A.Countable) :
    ∃ B : Set X, B.Countable ∧ B ⊆ Aᶜ ∧ IsTotallyDisconnected (F \ B) := by
  obtain ⟨T, hT, hTc, hTd⟩ :=
    ((hA.image f).dense_compl ℝ).exists_countable_dense_subset
  refine ⟨F ∩ f ⁻¹' T, ?_, ?_, ?_⟩
  · exact (show MapsTo f (F ∩ f ⁻¹' T) T from fun _ h ↦ h.2).countable_of_injOn
      (hi.mono inter_subset_left) hTc
  · exact fun x hx ha ↦ hT hx.2 (mem_image_of_mem f ha)
  · intro S hS hc x hx y hy
    have hno {a b : X} (ha : a ∈ S) (hb : b ∈ S) (hlt : f a < f b) : False := by
      obtain ⟨r, hr, har, hrb⟩ := hTd.exists_between hlt
      obtain ⟨z, hz, rfl⟩ := (hc.image f f.continuous.continuousOn).Icc_subset
        (mem_image_of_mem f ha) (mem_image_of_mem f hb) ⟨har.le, hrb.le⟩
      exact (hS hz).2 ⟨(hS hz).1, hr⟩
    exact hi (hS hx).1 (hS hy).1 <| le_antisymm
      (le_of_not_gt (hno hy hx)) (le_of_not_gt (hno hx hy))

private theorem unique_off_selected {X : Type*} [MetricSpace X] {D : Set X}
    {x y : Simultaneous D} (hx : simultaneousProjection D x ∉ D)
    (he : simultaneousProjection D x = simultaneousProjection D y) : x = y := by
  have hsub : (simultaneousProjection D ⁻¹' {simultaneousProjection D x}).Subsingleton := by
    rw [simultaneousFiber_eq_singleton D hx]
    exact subsingleton_singleton
  exact hsub (show x ∈ simultaneousProjection D ⁻¹' {simultaneousProjection D x} from rfl)
    (show y ∈ simultaneousProjection D ⁻¹' {simultaneousProjection D x} from he.symm)

private theorem selected_projects (n : ℕ) {x : (stage (n + 1)).carrier}
    (hx : x ∈ (stage (n + 1)).selected) : bonding n x ∈ (stage n).selected := by
  obtain ⟨d, t, _, rfl⟩ := mem_iUnion.mp hx
  exact d.property

private abbrev coord (n : ℕ) : C(Space, (stage n).carrier) :=
  SequentialInverseLimit.projection (X := fun n ↦ (stage n).carrier) bonding n

private theorem unique_thread {x y : Space} {n : ℕ} (hx : x.val n ∉ (stage n).selected)
    (he : x.val n = y.val n) : x = y := by
  have hup (m : ℕ) (hm : n ≤ m) : x.val m ∉ (stage m).selected ∧ x.val m = y.val m := by
    induction m, hm using Nat.le_induction with
    | base => exact ⟨hx, he⟩
    | succ m _ ih =>
      refine ⟨fun h ↦ ih.1 (x.property m ▸ selected_projects m h), ?_⟩
      apply unique_off_selected (D := (stage m).selected)
      · exact fun h ↦ ih.1 (x.property m ▸ h)
      · exact (x.property m).trans (ih.2.trans (y.property m).symm)
  have hdown (i k : ℕ) (h : x.val (i + k) = y.val (i + k)) : x.val i = y.val i := by
    induction k with
    | zero => exact h
    | succ k ih =>
      exact ih <| (x.property (i + k)).symm.trans
        ((congrArg (bonding (i + k)) h).trans (y.property (i + k)))
  apply Subtype.ext
  funext i
  rcases le_total n i with hi | hi
  · exact (hup i hi).2
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hi
    exact hdown i k he

private theorem stage_cuts (n : ℕ) :
    ∃ B : Set (stage n).carrier, B.Countable ∧ B ⊆ (stage n).selectedᶜ ∧
      IsTotallyDisconnected Bᶜ := by
  induction n with
  | zero =>
    obtain ⟨B, hBc, hB, hTd⟩ := real_cuts (X := unitInterval) univ
      ⟨Subtype.val, continuous_subtypeVal⟩ Subtype.val_injective.injOn (stage 0).countable
    refine ⟨B, hBc, hB, ?_⟩
    change IsTotallyDisconnected ((B : Set unitInterval)ᶜ)
    rw [Set.compl_eq_univ_sdiff]
    exact hTd
  | succ n ih =>
    obtain ⟨B, hBc, hB, hTd⟩ := ih
    let D := (stage n).selected
    let : Countable D := (stage n).countable.to_subtype
    let F (d : D) : Set (stage (n + 1)).carrier := bonding n ⁻¹' {d.val}
    let H (d : D) : C((stage (n + 1)).carrier, ℝ) :=
      ⟨fun z ↦ (z.val.2 d).val, continuous_subtypeVal.comp ((continuous_apply d).comp
        (continuous_snd.comp continuous_subtypeVal))⟩
    have hinj (d : D) : InjOn (H d) (F d) :=
      fun _ ha _ hb ↦ eq_of_selected_projection D ha hb
    choose E hEc hE hEt using fun d ↦ real_cuts (F d) (H d) (hinj d) (stage (n + 1)).countable
    let T := bonding n ⁻¹' B ∪ ⋃ d, E d
    refine ⟨T, ?_, ?_, ?_⟩
    · exact (hBc.preimage_of_injOn fun _ ha _ _ he ↦ unique_off_selected (hB ha) he).union
        (countable_iUnion hEc)
    · rintro z (hz | hz) hs
      · exact hB hz (selected_projects n hs)
      · obtain ⟨d, hd⟩ := mem_iUnion.mp hz
        exact hE d hd hs
    · intro S hS hc x hx y hy
      have hsingle := hTd (bonding n '' S)
        (show bonding n '' S ⊆ Bᶜ by
          rintro _ ⟨z, hz, rfl⟩ h
          exact hS hz (Or.inl h))
        (hc.image _ (bonding n).continuous.continuousOn)
      have hsame {z} (hz : z ∈ S) : bonding n z = bonding n x :=
        hsingle (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)
      by_cases hsel : bonding n x ∈ D
      · let d : D := ⟨_, hsel⟩
        exact hEt d S (fun z hz ↦ ⟨hsame hz, fun he ↦
          hS hz (Or.inr (mem_iUnion.mpr ⟨d, he⟩))⟩) hc hx hy
      · exact unique_off_selected hsel (hsame hy).symm

private theorem dispersion : HasCountableDispersionSet Space := by
  choose B hBc hB hTd using stage_cuts
  refine ⟨⋃ n, coord n ⁻¹' B n, countable_iUnion fun n ↦
    (hBc n).preimage_of_injOn (fun _ ha _ _ he ↦ unique_thread (hB n ha) he), ?_⟩
  intro S hS hc x hx y hy
  apply Subtype.ext
  funext n
  apply hTd n (coord n '' S) _ (hc.image _ (coord n).continuous.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  rintro _ ⟨z, hz, rfl⟩ h
  exact hS hz (mem_iUnion.mpr ⟨n, h⟩)

/-- The arcless hereditarily decomposable continuum has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Space :=
  dispersion

end TopologyByExample.SpaceProperties.ArclessDispersion

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.SpaceProperties.CofinitePowerCoherent
section _Consolidated_002

/-!
# A countable power of a coherent space need not be coherent

Problem TBE-OP-4933 asks whether `X^ℕ` is coherent whenever `X` is coherent, coherence meaning
that the intersection of two compact saturated sets is compact. The answer is no.

Let `X` be `ℕ` with the cofinite topology. Every subset of `X` is compact, so `X` is coherent.
In `X^ℕ`, which is `T₁`, every set is saturated. Let `sₙ` be the sequence with `sₙ 0 = n`,
`sₙ (n + 1) = 1` and all other coordinates `0`. It converges both to the constant sequence `p = 0`
and to the sequence `q` that is `1` at `0` and `0` elsewhere: the coordinate `0` tends to every
point of the cofinite topology, and every other coordinate is eventually `0`. Hence the sets
`insert p (range s)` and `insert q (range s)` are compact, while their intersection `range s` is
not: the open sets `{u | u (n + 1) ≠ 0}` cover it and each contains exactly one `sₘ`.

## References and sources

This question comes from the project's own search for operator transfers; no published source is
involved. The counterexample was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for
help on this problem, and checked by the agents and by Lean. Not claimed as new; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SpaceProperties.CofinitePowerCoherent

/-- The natural numbers with the cofinite topology. -/
abbrev X : Type := _root_.CofiniteTopology ℕ

/-- The sequence `sₙ`: `n` at coordinate `0`, `1` at coordinate `n + 1`, `0` elsewhere. -/
def s (n : ℕ) : ℕ → X := fun j =>
  _root_.CofiniteTopology.of (if j = 0 then n else if j = n + 1 then 1 else 0)

/-- The point `a` at coordinate `0` and `0` elsewhere. -/
def pt (a : ℕ) : ℕ → X := fun j => _root_.CofiniteTopology.of (if j = 0 then a else 0)

/-- In a `T₁` space every set is saturated. -/
theorem isSaturated_of_t1 {Y : Type} [TopologicalSpace Y] [T1Space Y] (S : Set Y) :
    TopologyByExample.IsSaturated S :=
  TopologyByExample.isSaturated_iff_forall_specLE.2 fun _ ha _ hab =>
    (specializes_iff_eq.1 (TopologyByExample.specLE_iff_specializes.1 hab)) ▸ ha

/-- The sequence `s` converges to `pt a` for every `a`. -/
theorem tendsto_s (a : ℕ) : Tendsto s atTop (𝓝 (pt a)) := by
  refine tendsto_pi_nhds.2 fun j => ?_
  rcases j with _ | k
  · simp only [s, pt, ite_true]
    rw [_root_.CofiniteTopology.nhds_eq]
    exact (_root_.CofiniteTopology.of.injective.tendsto_cofinite.mono_left
      atTop_le_cofinite).mono_right le_sup_right
  · refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [s, pt, show k ≠ n by omega]

/-- The range of `s` is not compact. -/
theorem not_isCompact_range_s : ¬ IsCompact (range s) := by
  intro hK
  let U : ℕ → Set (ℕ → X) := fun n =>
    (fun u => u (n + 1)) ⁻¹' {_root_.CofiniteTopology.of 0}ᶜ
  have hU : ∀ n, IsOpen (U n) := fun n =>
    isOpen_compl_singleton.preimage (continuous_apply (n + 1))
  have hmem : ∀ m n, s m ∈ U n ↔ m = n := fun m n => by
    by_cases h : m = n
    · subst h; simp [U, s]
    · simp [U, s, h, Ne.symm h]
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hU (by
    rintro _ ⟨m, rfl⟩; exact mem_iUnion.2 ⟨m, (hmem m m).2 rfl⟩)
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset t
  obtain ⟨i, hi, hsi⟩ := mem_iUnion₂.1 (ht ⟨m, rfl⟩)
  exact hm ((hmem m i).1 hsi ▸ hi)

/-- The countable power of `CofiniteTopology ℕ` is not coherent. -/
theorem not_coherentSpace : ¬ CoherentSpace (ℕ → CofiniteTopology ℕ) := by
  intro h
  have hnot : ∀ a, pt a ∉ range s := by
    rintro a ⟨n, hn⟩
    have := congrFun hn (n + 1)
    simp [s, pt] at this
  have hinter : insert (pt 0) (range s) ∩ insert (pt 1) (range s) = range s := by
    ext u
    constructor
    · rintro ⟨h0 | h0, h1 | h1⟩
      · subst h0
        have := congrFun h1 0
        simp [pt] at this
      all_goals assumption
    · exact fun hu ↦ ⟨Or.inr hu, Or.inr hu⟩
  have hcomp := h.isCompact_inter _ _ (tendsto_s 0).isCompact_insert_range
    (isSaturated_of_t1 _) (tendsto_s 1).isCompact_insert_range (isSaturated_of_t1 _)
  rw [hinter] at hcomp
  exact not_isCompact_range_s hcomp

private theorem isPreconnected_of_inter_nonempty {X : Type*} [TopologicalSpace X] {s : Set X}
    (h : ∀ U V : Set X, IsOpen U → IsOpen V → (s ∩ U).Nonempty → (s ∩ V).Nonempty →
      (s ∩ (U ∩ V)).Nonempty) : IsPreconnected s := by
  intro U V hU hV hsub hsU hsV
  exact h U V hU hV hsU hsV

/-- The countable power `(CofiniteTopology ℕ)^ℕ` is not biconnected, because the fibers
`{f | f 0 = 0}` and `{f | f 0 ≠ 0}` form a partition into two nontrivial connected sets. -/
public theorem not_biconnectedSpace : ¬ BiconnectedSpace (ℕ → _root_.CofiniteTopology ℕ) := by
  intro hb
  let z0 : _root_.CofiniteTopology ℕ := _root_.CofiniteTopology.of 0
  let z1 : _root_.CofiniteTopology ℕ := _root_.CofiniteTopology.of 1
  let s : Set (ℕ → _root_.CofiniteTopology ℕ) := {f | f 0 = z0}
  let t : Set (ℕ → _root_.CofiniteTopology ℕ) := {f | f 0 ≠ z0}
  have hne_cof (A B : Set (_root_.CofiniteTopology ℕ)) (hA : IsOpen A) (hB : IsOpen B)
      (hAne : A.Nonempty) (hBne : B.Nonempty) : (A ∩ B ∩ {z0}ᶜ).Nonempty := by
    have hAc : Aᶜ.Finite := (_root_.CofiniteTopology.isOpen_iff.mp hA) hAne
    have hBc : Bᶜ.Finite := (_root_.CofiniteTopology.isOpen_iff.mp hB) hBne
    have hfin : (Aᶜ ∪ Bᶜ ∪ {z0}).Finite := (hAc.union hBc).union (Set.finite_singleton z0)
    have hinf : (univ : Set (_root_.CofiniteTopology ℕ)).Infinite := Set.infinite_univ
    obtain ⟨x, -, hx⟩ := (hinf.sdiff hfin).nonempty
    simp only [mem_union, mem_compl_iff, mem_singleton_iff, not_or, not_not] at hx
    exact ⟨x, ⟨hx.1.1, hx.1.2⟩, hx.2⟩
  have hs_conn : IsPreconnected s := isPreconnected_of_inter_nonempty fun U V hU hV
      ⟨f, hfs, hfU⟩ ⟨g, hgs, hgV⟩ ↦ by
    rw [isOpen_pi_iff] at hU hV
    obtain ⟨I, u, hu, huU⟩ := hU f hfU
    obtain ⟨J, v, hv, hvV⟩ := hV g hgV
    classical
    have hex (i : ℕ) : ∃ x : _root_.CofiniteTopology ℕ,
        (i = 0 → x = z0) ∧ (i ∈ I → x ∈ u i) ∧ (i ∈ J → x ∈ v i) := by
      by_cases hi0 : i = 0
      · subst hi0
        exact ⟨z0, fun _ ↦ rfl, fun hI ↦ hfs ▸ (hu 0 hI).2, fun hJ ↦ hgs ▸ (hv 0 hJ).2⟩
      · by_cases hI : i ∈ I <;> by_cases hJ : i ∈ J
        · obtain ⟨x, ⟨hx1, hx2⟩, -⟩ :=
            hne_cof (u i) (v i) (hu i hI).1 (hv i hJ).1 ⟨f i, (hu i hI).2⟩ ⟨g i, (hv i hJ).2⟩
          exact ⟨x, fun h ↦ absurd h hi0, fun _ ↦ hx1, fun _ ↦ hx2⟩
        · exact ⟨f i, fun h ↦ absurd h hi0, fun _ ↦ (hu i hI).2, fun h ↦ absurd h hJ⟩
        · exact ⟨g i, fun h ↦ absurd h hi0, fun h ↦ absurd h hI, fun _ ↦ (hv i hJ).2⟩
        · exact ⟨z0, fun _ ↦ rfl, fun h ↦ absurd h hI, fun h ↦ absurd h hJ⟩
    choose h hh0 hhI hhJ using hex
    exact ⟨h, hh0 0 rfl, huU fun i hi ↦ hhI i hi, hvV fun i hi ↦ hhJ i hi⟩
  have ht_conn : IsPreconnected t := isPreconnected_of_inter_nonempty fun U V hU hV
      ⟨f, hft, hfU⟩ ⟨g, hgt, hgV⟩ ↦ by
    rw [isOpen_pi_iff] at hU hV
    obtain ⟨I, u, hu, huU⟩ := hU f hfU
    obtain ⟨J, v, hv, hvV⟩ := hV g hgV
    classical
    have hex (i : ℕ) : ∃ x : _root_.CofiniteTopology ℕ,
        (i = 0 → x ≠ z0) ∧ (i ∈ I → x ∈ u i) ∧ (i ∈ J → x ∈ v i) := by
      by_cases hI : i ∈ I <;> by_cases hJ : i ∈ J
      · obtain ⟨x, ⟨hx1, hx2⟩, hxne⟩ :=
          hne_cof (u i) (v i) (hu i hI).1 (hv i hJ).1 ⟨f i, (hu i hI).2⟩ ⟨g i, (hv i hJ).2⟩
        exact ⟨x, fun _ ↦ hxne, fun _ ↦ hx1, fun _ ↦ hx2⟩
      · obtain ⟨x, ⟨hx1, -⟩, hxne⟩ :=
          hne_cof (u i) univ (hu i hI).1 isOpen_univ ⟨f i, (hu i hI).2⟩ ⟨z0, trivial⟩
        exact ⟨x, fun _ ↦ hxne, fun _ ↦ hx1, fun h ↦ absurd h hJ⟩
      · obtain ⟨x, ⟨-, hx2⟩, hxne⟩ :=
          hne_cof univ (v i) isOpen_univ (hv i hJ).1 ⟨z0, trivial⟩ ⟨g i, (hv i hJ).2⟩
        exact ⟨x, fun _ ↦ hxne, fun h ↦ absurd h hI, fun _ ↦ hx2⟩
      · exact ⟨z1, fun _ h ↦ Nat.one_ne_zero (_root_.CofiniteTopology.of.injective h),
          fun h ↦ absurd h hI, fun h ↦ absurd h hJ⟩
    choose h hh0 hhI hhJ using hex
    exact ⟨h, hh0 0 rfl, huU fun i hi ↦ hhI i hi, hvV fun i hi ↦ hhJ i hi⟩
  have hdisj : Disjoint s t := Set.disjoint_left.mpr fun _ hs ht ↦ ht hs
  have hunion : s ∪ t = univ := eq_univ_of_forall fun f ↦ em (f 0 = z0)
  have hpart := hb.partition_subsingleton s t hs_conn ht_conn hdisj hunion
  rcases hpart with hs_sub | ht_sub
  · have heq := hs_sub (show (fun _ ↦ z0) ∈ s from rfl)
      (show (fun n ↦ if n = 0 then z0 else z1) ∈ s from rfl)
    have h1 := congrFun heq 1
    exact Nat.zero_ne_one (_root_.CofiniteTopology.of.injective h1)
  · have hne10 : z1 ≠ z0 := fun h ↦ Nat.one_ne_zero (_root_.CofiniteTopology.of.injective h)
    have heq := ht_sub (show (fun _ ↦ z1) ∈ t from hne10)
      (show (fun n ↦ if n = 0 then z1 else z0) ∈ t from hne10)
    have h1 := congrFun heq 1
    exact hne10 h1

end TopologyByExample.SpaceProperties.CofinitePowerCoherent

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SpaceProperties.LineTwoOriginsPowerArc
section _Consolidated_003

/-!
# Arc connectedness of the countable power of the line with two origins

The line with two origins admits no injective path between the origins. In the product,
a coordinate with distinct real projections can serve as an interval parameter. If all
projections agree, let two auxiliary coordinates trace a simple plane loop. On a third
coordinate where the endpoints differ, keep their values constant near the respective
ends. This separates the two ends even within the image of the path.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.SpaceProperties.LineTwoOriginsPowerArc

open Set Topology Function WithOrigins
open scoped unitInterval

noncomputable section

private abbrev X := LineWithOrigins Bool
private abbrev P := ℕ → X
private abbrev pr : X → ℝ := proj

private theorem sheets (x : X) : ∃ s : Bool, mk (pr x) s = x := by
  obtain ⟨a, s, rfl⟩ := exists_mk x
  exact ⟨s, rfl⟩

private theorem common_sheet {x y : X} (hd : pr x ≠ pr y) :
    ∃ s : Bool, mk (pr x) s = x ∧ mk (pr y) s = y := by
  obtain ⟨s, hs⟩ := sheets x
  obtain ⟨t, ht⟩ := sheets y
  by_cases hx : pr x = 0
  · exact ⟨s, hs, (mk_eq_mk_of_ne (fun h ↦ hd (hx.trans h.symm)) _ _).trans ht⟩
  · exact ⟨t, (mk_eq_mk_of_ne hx _ _).trans hs, ht⟩

private theorem distinct_projections (p q : P) (i : ℕ) (h : pr (p i) ≠ pr (q i)) :
    ∃ γ : Path p q, IsEmbedding γ := by
  classical
  obtain ⟨s, ha, hb⟩ := common_sheet h
  have : Nonempty X := ⟨p i⟩
  let : PathConnectedSpace X := pathPreconnectedSpace_iff_pathConnectedSpace.mp
    LineWithOrigins.pathPreconnectedSpace
  let f (t : I) (j : ℕ) : X := if j = i then
    mk ((1 - (t : ℝ)) * pr (p i) + t * pr (q i)) s else (PathConnectedSpace.somePath (p j) (q j)) t
  have hf : Continuous f := continuous_pi fun j ↦ by
    by_cases hj : j = i
    · simp only [f, hj, ite_true]
      exact (continuous_chart s).comp (by fun_prop)
    · simpa only [f, hj, ite_false] using (PathConnectedSpace.somePath (p j) (q j)).continuous
  have hzero : f 0 = p := by ext j; by_cases e : j = i <;> simp [f, e, ha]
  have hone : f 1 = q := by ext j; by_cases e : j = i <;> simp [f, e, hb]
  refine ⟨⟨⟨f, hf⟩, hzero, hone⟩, ?_⟩
  let read (y : P) : ℝ := pr (y i)
  have hr : Continuous read := continuous_proj.comp (continuous_apply i)
  have hinj : Injective (read ∘ f) := by
    intro t u e
    change pr (f t i) = pr (f u i) at e
    simp only [f, ite_true, proj_mk] at e
    apply Subtype.ext
    exact (mul_eq_zero.mp (show ((t : ℝ) - u) * (pr (q i) - pr (p i)) = 0 by
      linarith)).resolve_right
      (sub_ne_zero.mpr h.symm) |> sub_eq_zero.mp
  exact IsEmbedding.of_comp hf hr ((hr.comp hf).isClosedEmbedding hinj).isEmbedding

private def bump (t : I) : ℝ := t * (1 - (t : ℝ))
private def middle (t : I) : ℝ := max 0 (1 - 4 * |(t : ℝ) - 1 / 2|)
private def height (k i : ℕ) (t : I) : ℝ :=
  if i = k + 1 then bump t else if i = k + 2 then t * bump t else middle t
private def sign (a : ℝ) : ℝ := if a < 0 then -1 else 1

private theorem cont_height (k i : ℕ) : Continuous (height k i) := by
  unfold height
  split_ifs <;> simp only [bump, middle] <;> fun_prop

private theorem height_mid (k i : ℕ) (t : I) (ht : (t : ℝ) = 1 / 2) : 0 < height k i t := by
  unfold height bump middle
  split_ifs <;> norm_num [ht]

private theorem sign_ne (a : ℝ) : sign a ≠ 0 := by unfold sign; split_ifs <;> norm_num

private def liftPath (a : ℝ) (s₀ s₁ : Bool) (k i : ℕ) (t : I) : X :=
  if (t : ℝ) ≤ 1 / 2 then mk (a + sign a * height k i t) s₀
  else mk (a + sign a * height k i t) s₁

private theorem cont_liftPath (a : ℝ) (s₀ s₁ : Bool) (k i : ℕ) :
    Continuous (liftPath a s₀ s₁ k i) := by
  have hr : Continuous fun t : I ↦ a + sign a * height k i t :=
    continuous_const.add (continuous_const.mul (cont_height k i))
  apply ((continuous_chart s₀).comp hr).if_le ((continuous_chart s₁).comp hr)
    continuous_subtypeVal continuous_const
  intro t ht
  apply mk_eq_mk_of_ne
  have hh := height_mid k i t ht
  unfold sign
  split_ifs <;> linarith

private theorem proj_liftPath (a : ℝ) (s₀ s₁ : Bool) (k i : ℕ) (t : I) :
    pr (liftPath a s₀ s₁ k i t) = a + sign a * height k i t := by
  unfold liftPath
  split_ifs <;> rfl

private theorem bump_pair {t u : I} (h : bump t = bump u)
    (h' : (t : ℝ) * bump t = u * bump u) :
    t = u ∨ t = 0 ∧ u = 1 ∨ t = 1 ∧ u = 0 := by
  rw [← h] at h'
  by_cases ht : bump t = 0
  · have hu : bump u = 0 := h.symm.trans ht
    have ends (v : I) (hv : bump v = 0) : v = 0 ∨ v = 1 := by
      rcases mul_eq_zero.mp hv with hv | hv
      · exact Or.inl (Subtype.ext hv)
      · exact Or.inr (Subtype.ext (by change (v : ℝ) = 1; linarith))
    rcases ends t ht with rfl | rfl <;> rcases ends u hu with rfl | rfl <;> simp
  · exact Or.inl (Subtype.ext (mul_right_cancel₀ ht h'))

private theorem middle_zero {t : I} (ht : bump t < 3 / 16) : middle t = 0 := by
  unfold middle
  apply max_eq_left
  by_cases he : (t : ℝ) ≤ 1 / 4
  · rw [abs_of_nonpos (by linarith : (t : ℝ) - 1 / 2 ≤ 0)]
    linarith
  · have hh : 3 / 4 < (t : ℝ) := by
      by_contra! hn
      unfold bump at ht
      nlinarith [mul_nonneg (show 0 ≤ (t : ℝ) - 1 / 4 by linarith)
        (show 0 ≤ 3 / 4 - (t : ℝ) by linarith)]
    rw [abs_of_nonneg (by linarith : 0 ≤ (t : ℝ) - 1 / 2)]
    linarith

private abbrev Sep {Z : Type*} [TopologicalSpace Z] (x y : Z) :=
  ∃ u v : Set Z, IsOpen u ∧ IsOpen v ∧ x ∈ u ∧ y ∈ v ∧ Disjoint u v

private theorem embedded_loop (f : I → P) (hf : Continuous f) (k : ℕ)
    (read : P → ℝ × ℝ) (hr : Continuous read)
    (heval : ∀ t : I, read (f t) = (bump t, t * bump t))
    (hne : f 0 k ≠ f 1 k)
    (htail : ∀ t, bump t < 3 / 16 → f t k = f 0 k ∨ f t k = f 1 k) :
    IsEmbedding f := by
  let g := rangeFactorization f
  have hg : Continuous g := hf.subtype_mk _
  have pair {t u : I} (e : read (f t) = read (f u)) := by
    rw [heval, heval, Prod.mk.injEq] at e
    exact bump_pair e.1 e.2
  have hinj : Injective g := by
    intro t u e
    have e' : f t = f u := congrArg Subtype.val e
    rcases pair (congrArg read e') with h | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact h
    · exact (hne (congrFun e' k)).elim
    · exact (hne (congrFun e'.symm k)).elim
  have hrs : Continuous fun x : range f ↦ read x.val := hr.comp continuous_subtypeVal
  have hks : Continuous fun x : range f ↦ x.val k := (continuous_apply k).comp continuous_subtypeVal
  have ends : Sep (g 0) (g 1) := by
    let W : Set (range f) := {z | (read z.val).1 < 3 / 16}
    let U (a : X) : Set (range f) := W ∩ {z | z.val k ≠ a}
    have ho (a : X) : IsOpen (U a) :=
      (isOpen_lt hrs.fst continuous_const).inter
        ((isClosed_singleton (X := X) (x := a)).isOpen_compl.preimage hks)
    refine ⟨U (f 1 k), U (f 0 k), ho _, ho _, ⟨?_, hne⟩, ⟨?_, hne.symm⟩, ?_⟩
    · change (read (f 0)).1 < 3 / 16
      norm_num [heval, bump]
    · change (read (f 1)).1 < 3 / 16
      norm_num [heval, bump]
    · apply Set.disjoint_left.mpr
      rintro ⟨_, t, rfl⟩ h₁ h₂
      have hlt := h₁.1
      change (read (f t)).1 < 3 / 16 at hlt
      rw [heval] at hlt
      exact (htail t hlt).elim h₂.2 h₁.2
  have : T2Space (range f) := by
    constructor
    rintro ⟨_, t, rfl⟩ ⟨_, u, rfl⟩ h
    change g t ≠ g u at h
    by_cases e : read (f t) = read (f u)
    · rcases pair e with rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact (h rfl).elim
      · exact ends
      · obtain ⟨U,V,hU,hV,hx,hy,hd⟩ := ends
        exact ⟨V,U,hV,hU,hy,hx,hd.symm⟩
    · obtain ⟨U,V,hU,hV,hx,hy,hd⟩ := t2_separation e
      exact ⟨_, _, hU.preimage hrs, hV.preimage hrs, hx, hy, hd.preimage _⟩
  exact IsEmbedding.subtypeVal.comp (hg.isClosedEmbedding hinj).isEmbedding

private theorem same_projections (p q : P) (h : ∀ i, pr (p i) = pr (q i))
    (k : ℕ) (hk : p k ≠ q k) : ∃ γ : Path p q, IsEmbedding γ := by
  classical
  let a (i : ℕ) := pr (p i)
  choose s hs using fun i ↦ sheets (p i)
  choose v hv using fun i ↦ sheets (q i)
  have hv' (i) : mk (a i) (v i) = q i := by
    change mk (pr (p i)) _ = _
    rw [h i]
    exact hv i
  let f (t : I) (i : ℕ) : X := liftPath (a i) (s i) (v i) k i t
  have hf : Continuous f := continuous_pi fun i ↦ cont_liftPath ..
  have h₀ (i) : height k i 0 = 0 := by
    unfold height
    split_ifs <;> norm_num [bump, middle]
  have h₁ (i) : height k i 1 = 0 := by
    unfold height
    split_ifs <;> norm_num [bump, middle]
  have hp : f 0 = p := by funext i; simpa [f, liftPath, h₀] using hs i
  have hq : f 1 = q := by
    funext i
    have he : ¬ ((1 : I) : ℝ) ≤ 1 / 2 := by norm_num
    simp only [f, liftPath, he, ite_false, h₁, mul_zero, add_zero]
    exact hv' i
  let r (i : ℕ) (z : P) := (pr (z i) - a i) / sign (a i)
  have hr (i) : Continuous (r i) :=
    ((continuous_proj.comp (continuous_apply i)).sub continuous_const).div_const _
  have re (i) (t : I) : r i (f t) = height k i t := by
    simp [r, f, proj_liftPath, sign_ne]
  refine ⟨⟨⟨f, hf⟩, hp, hq⟩, embedded_loop f hf k
    (fun z ↦ (r (k+1) z, r (k+2) z)) ((hr _).prodMk (hr _)) ?_ ?_ ?_⟩
  · intro t
    simp [re, height]
  · simpa only [hp, hq] using hk
  · intro t ht
    rw [hp, hq]
    have hz : height k k t = 0 := by simp [height, middle_zero ht]
    by_cases e : (t : ℝ) ≤ 1 / 2
    · left
      simpa only [f, liftPath, e, ite_true, hz, mul_zero, add_zero] using hs k
    · right
      simpa only [f, liftPath, e, ite_false, hz, mul_zero, add_zero] using hv' k

/-- Distinct points in the power are joined by a topological embedding of the interval. -/
theorem exists_embedded_path (p q : ℕ → LineWithOrigins Bool) (hpq : p ≠ q) :
    ∃ γ : Path p q, IsEmbedding γ := by
  by_cases h : ∃ i, pr (p i) ≠ pr (q i)
  · obtain ⟨i, hi⟩ := h
    exact distinct_projections p q i hi
  · push Not at h
    obtain ⟨k, hk⟩ : ∃ k, p k ≠ q k := by simpa only [Function.ne_iff] using hpq
    exact same_projections p q h k hk

/-- The countable power of the line with two origins is arc connected. -/
theorem arcConnectedSpace : ArcConnectedSpace (ℕ → LineWithOrigins Bool) :=
  ⟨exists_embedded_path⟩

/-- The countable power of the line with two origins is injectively path connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace (ℕ → LineWithOrigins Bool)
    := by
  constructor
  intro p q hpq
  obtain ⟨γ, hγ⟩ := exists_embedded_path p q hpq
  exact ⟨γ, hγ.injective⟩

end

end TopologyByExample.SpaceProperties.LineTwoOriginsPowerArc

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.SpaceProperties.MysiorCantorBendixson
section _Consolidated_004

/-!
# A regular space of finite Cantor–Bendixson rank that is not zero-dimensional

We disprove `TopologyByExample.OpenProblems.FrontierMined.SharpnessRegularFiniteCbRankZdDropNormal`:
normality cannot be dropped from the theorem that a regular, normal `T₁` space of finite
Cantor–Bendixson rank is zero-dimensional.

The counterexample is Mysior's space `TopologyByExample.Mysior`, a regular `T₁` space that is not
completely regular, hence not zero-dimensional. Its points `(x, y)` with `y > 0` are isolated; each
point `(x, 0)` of the base line has the clopen wedge at `x` as a neighbourhood, which contains no
other point of the base line and not the extra point `infty`. So the first derived set lies in the
base line together with `infty`, the second derived set lies in `{infty}`, and the third is empty.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Topology

namespace TopologyByExample.SpaceProperties.MysiorCantorBendixson

open TopologyByExample.Mysior

/-- A point of the derived set of `s` has, in each of its open neighbourhoods, a point of `s` other
than itself. -/
theorem exists_mem_of_mem_cbDerivedSet {X : Type*} [TopologicalSpace X] {s U : Set X} {x : X}
    (hx : x ∈ cbDerivedSet s) (hU : IsOpen U) (hxU : x ∈ U) : ∃ y ∈ U, y ∈ s ∧ y ≠ x := by
  obtain ⟨y, hyU, hys, hyx⟩ := mem_closure_iff.1 hx.2 U hU hxU
  exact ⟨y, hyU, hys, hyx⟩

/-- Mysior's space has Cantor–Bendixson rank at most `3`. -/
theorem cbDerivedSetIter_three : cbDerivedSetIter 3 (univ : Set Mysior) = ∅ := by
  -- the first derived set consists of points of the base line and `infty`
  have h1 : ∀ p ∈ cbDerivedSetIter 1 (univ : Set Mysior), ∀ x y, p = mk x y → y = 0 := by
    rintro p hp x y rfl
    by_contra hy
    obtain ⟨q, hq, -, hqp⟩ := exists_mem_of_mem_cbDerivedSet hp (isOpen_singleton_mk hy) rfl
    exact hqp hq
  -- the second derived set is contained in `{infty}`
  have h2 : ∀ p ∈ cbDerivedSetIter 2 (univ : Set Mysior), p = infty := by
    intro p hp
    rcases p with ⟨x, y⟩ | _
    · have hy : y = 0 := h1 _ hp.1 x y rfl
      subst hy
      obtain ⟨q, hq, hq1, hqp⟩ :=
        exists_mem_of_mem_cbDerivedSet hp (isOpen_wedge x) (mk_mem_wedge_self x)
      rcases q with ⟨a, b⟩ | _
      · have hb : b = 0 := h1 _ hq1 a b rfl
        subst hb
        exact (hqp (by rw [mk_zero_mem_wedge.1 hq])).elim
      · exact (infty_notMem_wedge x hq).elim
    · rfl
  ext p
  simp only [mem_empty_iff_false, iff_false]
  intro hp
  obtain ⟨q, -, hq2, hqp⟩ := exists_mem_of_mem_cbDerivedSet hp isOpen_univ (mem_univ p)
  exact hqp ((h2 q hq2).trans (h2 p hp.1).symm)

/-- Mysior's space has finite Cantor–Bendixson rank. -/
theorem finiteCantorBendixsonRankSpace : FiniteCantorBendixsonRankSpace Mysior :=
  ⟨⟨3, cbDerivedSetIter_three⟩⟩

end TopologyByExample.SpaceProperties.MysiorCantorBendixson

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
section _Consolidated_005

/-!
# TBE-OP-4938: a product of spaces with compact-open topological homeomorphism groups

We disprove `TransferProductCompactOpenHomeoGroup`. The discrete space `ℕ` and its one-point
compactification both have compact-open topological homeomorphism groups
(`HomeoGroups.discrete_compactOpenHomeoGroup`, `HomeoGroups.compact_t2_compactOpenHomeoGroup`),
but their product `ℕ × OnePoint ℕ`, a countable disjoint union of convergent sequences, does
not. The homeomorphism `shift n` moves the tail of the zeroth sequence from index `n` one step
forward and fills the gap at index `n` from the sequence numbered `n + 1`. These maps tend to
the identity in the compact-open topology, but their inverses never map the compact open zeroth
sequence into itself, so inversion is not continuous.

The construction and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was checked; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.SpaceProperties.NatProdOpcHomeo

private abbrev X := ℕ × OnePoint ℕ

private def forward (n i k : ℕ) : ℕ × ℕ :=
  if i = 0 then (0, if k < n then k else k + 1)
  else if i = n + 1 then (if k = 0 then (0, n) else (i, k - 1))
  else (i, k)

private def backward (n i k : ℕ) : ℕ × ℕ :=
  if i = 0 then
    if k = n then (n + 1, 0) else (0, if k < n then k else k - 1)
  else if i = n + 1 then (i, k + 1)
  else (i, k)

private def extend (f : ℕ → ℕ → ℕ × ℕ) (x : X) : X :=
  x.2.elim (x.1, ∞) fun k ↦ ((f x.1 k).1, ↑(f x.1 k).2)

private theorem extend_coe (f : ℕ → ℕ → ℕ × ℕ) (i k : ℕ) :
    extend f (i, ↑k) = ((f i k).1, ↑(f i k).2) := rfl

private theorem coe_tendsto (i : ℕ) :
    Tendsto (fun k : ℕ ↦ (i, (k : OnePoint ℕ))) atTop (𝓝 (i, ∞)) :=
  tendsto_const_nhds.prodMk_nhds ((OnePoint.continuous_iff_from_nat id).mp continuous_id)

private theorem continuous_extend {f : ℕ → ℕ → ℕ × ℕ}
    (h : ∀ i, ∃ g : ℕ → ℕ, Tendsto g atTop atTop ∧ ∀ᶠ k in atTop, f i k = (i, g k)) :
    Continuous (extend f) := by
  apply continuous_prod_of_discrete_left.mpr
  intro i
  apply (OnePoint.continuous_iff_from_nat _).mpr
  obtain ⟨g, hg, hf⟩ := h i
  apply ((coe_tendsto i).comp hg).congr'
  filter_upwards [hf] with k hk
  simp only [extend_coe, hk, Function.comp_apply]

private def shift (n : ℕ) : X ≃ₜ X where
  toFun := extend (forward n)
  invFun := extend (backward n)
  left_inv := by
    rintro ⟨i, t⟩
    cases t with
    | infty => rfl
    | coe k =>
      simp only [extend_coe, forward, backward]
      split_ifs <;> simp_all <;> omega
  right_inv := by
    rintro ⟨i, t⟩
    cases t with
    | infty => rfl
    | coe k =>
      simp only [extend_coe, forward, backward]
      split_ifs <;> simp_all <;> omega
  continuous_toFun := by
    apply continuous_extend
    intro i
    rcases eq_or_ne i 0 with rfl | hi
    · refine ⟨_, tendsto_add_atTop_nat 1, ?_⟩
      filter_upwards [eventually_ge_atTop n] with k hk
      simp [forward, hk.not_gt]
    · by_cases he : i = n + 1
      · refine ⟨_, tendsto_sub_atTop_nat 1, ?_⟩
        filter_upwards [eventually_gt_atTop 0] with k hk
        simp [forward, he, hk.ne']
      · exact ⟨id, tendsto_id, .of_forall fun k ↦ by simp [forward, hi, he]⟩
  continuous_invFun := by
    apply continuous_extend
    intro i
    rcases eq_or_ne i 0 with rfl | hi
    · refine ⟨_, tendsto_sub_atTop_nat 1, ?_⟩
      filter_upwards [eventually_gt_atTop n] with k hk
      simp [backward, hk.ne', hk.le.not_gt]
    · by_cases he : i = n + 1
      · exact ⟨_, tendsto_add_atTop_nat 1, .of_forall fun k ↦ by simp [backward, he]⟩
      · exact ⟨id, tendsto_id, .of_forall fun k ↦ by simp [backward, hi, he]⟩

local instance : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X

private theorem shift_tendsto : Tendsto shift atTop (𝓝 (Homeomorph.refl X)) := by
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
  intro K hK U hU hKU
  obtain ⟨M, hM⟩ := (hK.image continuous_fst).finite_of_discrete.bddAbove
  have tail : ∃ N : ℕ, ∀ k ≥ N, (0, (k : OnePoint ℕ)) ∈ K →
      (0, ((k + 1 : ℕ) : OnePoint ℕ)) ∈ U := by
    by_cases hlim : (0, ∞) ∈ K
    · obtain ⟨N, hN⟩ := eventually_atTop.mp ((coe_tendsto 0) (hU.mem_nhds (hKU hlim)))
      exact ⟨N, fun k hk _ ↦ hN _ (hk.trans (Nat.le_succ k))⟩
    · obtain ⟨N, hN⟩ := eventually_atTop.mp
        ((coe_tendsto 0) (hK.isClosed.isOpen_compl.mem_nhds hlim))
      exact ⟨N, fun k hk h ↦ (hN k hk h).elim⟩
  obtain ⟨N, hN⟩ := tail
  filter_upwards [eventually_ge_atTop (max M N)] with n hn
  rintro ⟨i, t⟩ hit
  have hiM : i ≤ M := hM ⟨(i, t), hit, rfl⟩
  have hi : i ≠ n + 1 := by omega
  cases t with
  | infty => exact hKU hit
  | coe k =>
    change extend (forward n) (i, ↑k) ∈ U
    rcases eq_or_ne i 0 with rfl | hiz
    · by_cases hk : k < n
      · simpa [extend_coe, forward, hk] using (show (0, (k : OnePoint ℕ)) ∈ U from hKU hit)
      · simpa [extend_coe, forward, hk] using hN k (by omega) hit
    · simpa [extend_coe, forward, hiz, hi] using (show (i, (k : OnePoint ℕ)) ∈ U from hKU hit)

/-- The homeomorphism group of `ℕ × OnePoint ℕ` is not a topological group in the compact-open
topology. -/
public theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup (ℕ × OnePoint ℕ) := by
  intro hX
  have hinv : Tendsto (fun n ↦ (shift n).symm) atTop (𝓝 (Homeomorph.refl X)) :=
    (hX.continuous_symm.tendsto (Homeomorph.refl X)).comp shift_tendsto
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen] at hinv
  let K : Set X := ({0} : Set ℕ) ×ˢ univ
  have hK : IsCompact K := isCompact_singleton.prod isCompact_univ
  have hO : IsOpen K := (isOpen_discrete _).prod isOpen_univ
  obtain ⟨n, hn⟩ := (hinv K hK K hO (fun _ hx ↦ hx)).exists
  have hx : (0, (n : OnePoint ℕ)) ∈ K := ⟨rfl, trivial⟩
  have him := hn hx
  change extend (backward n) (0, ↑n) ∈ K at him
  simp [extend_coe, backward, K] at him

private theorem not_isOpen_singleton_infty (i : ℕ) :
    ¬ IsOpen ({(i, (∞ : OnePoint ℕ))} : Set X) := by
  intro ho
  have hmem : ({(i, (∞ : OnePoint ℕ))} : Set X) ∈ 𝓝 (i, ∞) := ho.mem_nhds rfl
  obtain ⟨k, hk⟩ := ((coe_tendsto i).eventually hmem).exists
  exact OnePoint.coe_ne_infty k (congrArg Prod.snd hk)

private theorem isOpen_singleton_coe (i k : ℕ) : IsOpen ({(i, (k : OnePoint ℕ))} : Set X) := by
  have h1 : IsOpen ({i} : Set ℕ) := isOpen_discrete _
  have h2 : IsOpen ({(k : OnePoint ℕ)} : Set (OnePoint ℕ)) :=
    (OnePoint.isOpen_iff_of_notMem (by simp)).mpr (isOpen_discrete _)
  simpa [Set.singleton_prod_singleton] using h1.prod h2

private def swapFst (i : ℕ) : X ≃ₜ X :=
  (Homeomorph.mk (Equiv.swap (0 : ℕ) i) continuous_of_discreteTopology
    continuous_of_discreteTopology).prodCongr (Homeomorph.refl (OnePoint ℕ))

private noncomputable def swapSndCoe (k : ℕ) : OnePoint ℕ ≃ₜ OnePoint ℕ := by
  classical
  let e : OnePoint ℕ ≃ OnePoint ℕ := Equiv.swap ((0 : ℕ) : OnePoint ℕ) (k : OnePoint ℕ)
  have hcont : Continuous e := by
    rw [continuous_iff_continuousAt]
    intro x
    cases x with
    | infty =>
      rw [ContinuousAt, Equiv.swap_apply_of_ne_of_ne (OnePoint.coe_ne_infty 0).symm
        (OnePoint.coe_ne_infty k).symm]
      refine tendsto_nhds.mpr fun U hU hinf ↦ ?_
      have hcl : IsClosed ({((0 : ℕ) : OnePoint ℕ), (k : OnePoint ℕ)} : Set (OnePoint ℕ)) :=
        (isClosed_singleton (x := ((0 : ℕ) : OnePoint ℕ))).union
          (isClosed_singleton (x := (k : OnePoint ℕ)))
      have hmem : ({((0 : ℕ) : OnePoint ℕ), (k : OnePoint ℕ)}ᶜ : Set (OnePoint ℕ)) ∈ 𝓝 ∞ :=
        hcl.isOpen_compl.mem_nhds (by simp)
      filter_upwards [hU.mem_nhds hinf, hmem] with y hyU hyne
      simp only [Set.mem_compl_iff, Set.mem_insert_iff, Set.mem_singleton_iff, not_or] at hyne
      simpa [e, Equiv.swap_apply_of_ne_of_ne hyne.1 hyne.2] using hyU
    | coe n =>
      have ho : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) :=
        (OnePoint.isOpen_iff_of_notMem (by simp)).mpr (isOpen_discrete _)
      exact tendsto_nhds.mpr fun U _ hU ↦
        Filter.mem_of_superset (ho.mem_nhds rfl) (by rintro _ rfl; exact hU)
  exact ⟨e, hcont, by simpa [e, Equiv.symm_swap] using hcont⟩

/-- `ℕ × OnePoint ℕ` has only two homeomorphism orbits: the isolated points and the limit points. -/
public theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ) := by
  refine ⟨Finite.of_surjective
    (fun b : Bool ↦ if b then Quotient.mk (homeoOrbitSetoid X) (0, ((0 : ℕ) : OnePoint ℕ))
      else Quotient.mk (homeoOrbitSetoid X) (0, ∞)) ?_⟩
  intro q
  refine Quotient.inductionOn q fun ⟨i, x⟩ ↦ ?_
  cases x with
  | infty =>
    refine ⟨false, Quotient.sound ⟨swapFst i, ?_⟩⟩
    simp [swapFst]
  | coe k =>
    refine ⟨true, Quotient.sound ⟨(swapFst i).trans
      ((Homeomorph.refl ℕ).prodCongr (swapSndCoe k)), ?_⟩⟩
    simp [swapFst, swapSndCoe]

/-- The orbit of `(0, ∞)` in `ℕ × OnePoint ℕ` is not open. -/
public theorem not_openOrbitsSpace : ¬ OpenOrbitsSpace (ℕ × OnePoint ℕ) := by
  intro h
  have ho : IsOpen {y : X | ∃ e : X ≃ₜ X, e (0, ∞) = y} := h.out (0, ∞)
  have hmem : {y : X | ∃ e : X ≃ₜ X, e (0, ∞) = y} ∈ 𝓝 (0, ∞) :=
    ho.mem_nhds ⟨Homeomorph.refl X, rfl⟩
  obtain ⟨k, e, he⟩ := ((coe_tendsto 0).eventually hmem).exists
  apply not_isOpen_singleton_infty 0
  have hpre : e ⁻¹' {(0, (k : OnePoint ℕ))} = {(0, ∞)} := by
    ext z
    simp [← he, e.injective.eq_iff]
  rw [← hpre]
  exact (isOpen_singleton_coe 0 k).preimage e.continuous

/-- `ℕ × OnePoint ℕ` is not strongly locally homogeneous. -/
public theorem not_stronglyLocallyHomogeneousSpace :
    ¬ StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ) := by
  intro h
  obtain ⟨U, hU, hmem, -, htrans⟩ := h.out (0, ∞) univ isOpen_univ trivial
  obtain ⟨k, hk⟩ := ((coe_tendsto 0).eventually (hU.mem_nhds hmem)).exists
  obtain ⟨e, he, -⟩ := htrans (0, ∞) hmem (0, (k : OnePoint ℕ)) hk
  apply not_isOpen_singleton_infty 0
  have hpre : e ⁻¹' {(0, (k : OnePoint ℕ))} = {(0, ∞)} := by
    ext z
    simp [← he, e.injective.eq_iff]
  rw [← hpre]
  exact (isOpen_singleton_coe 0 k).preimage e.continuous

end TopologyByExample.SpaceProperties.NatProdOpcHomeo

end _Consolidated_005

-- Source: TopologyByExample.Theorems.SpaceProperties.OpcSumNatHomeo
section _Consolidated_006

/-!
# TBE-OP-4940: compact-open inversion can fail on a disjoint sum

We prove `disproved : ¬ TransferSumCompactOpenHomeoGroup`. Let `L` be a convergent sequence with
its limit (`OnePoint ℕ`) and `R` a countably infinite discrete space; both homeomorphism groups
are topological groups in the compact-open topology. On `L ⊕ R` the homeomorphisms `shift n`
fix every point of index below `n` and the limit, shift the tail of `L` one step forward, send
the `n`-th point of `R` to the `n`-th point of `L` and shift the tail of `R` one step back. They
converge to the identity in the compact-open topology, but every inverse sends a point of the
compact open set `L` out of `L`, so inversion is not continuous.

The construction and proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.SpaceProperties.OpcSumNatHomeo

open Set Filter Topology
open scoped _root_.OnePoint
open HomeoGroups

private abbrev Space := OnePoint ℕ ⊕ ℕ

private def left (j : ℕ) : Space := Sum.inl (j : OnePoint ℕ)

private def right (j : ℕ) : Space := Sum.inr j

private def limitPoint : Space := Sum.inl ∞

private theorem tendsto_left : Tendsto left atTop (𝓝 limitPoint) := by
  apply (continuous_inl.tendsto (∞ : OnePoint ℕ)).comp
  simpa only [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop] using
    (OnePoint.tendsto_coe_infty (X := ℕ))

private def join (a b : ℕ → Space) : Space → Space :=
  Sum.elim (fun p ↦ p.elim limitPoint a) b

private theorem continuous_join {a b : ℕ → Space} (ha : Tendsto a atTop (𝓝 limitPoint)) :
    Continuous (join a b) :=
  (OnePoint.continuous_iff_from_nat _ |>.2 ha).sumElim continuous_of_discreteTopology

private def grow (a : ℕ → Space) (n j : ℕ) : Space :=
  if j < n then a j else a (j + 1)

private def shrink (a b : ℕ → Space) (n j : ℕ) : Space :=
  if j < n then a j else if j = n then b n else a (j - 1)

private def forward (n : ℕ) := join (grow left n) (shrink right left n)

private def backward (n : ℕ) := join (shrink left right n) (grow right n)

private theorem inverse_left (n : ℕ) : Function.LeftInverse (backward n) (forward n) := by
  rintro (p | j)
  · induction p using OnePoint.rec with
    | infty => rfl
    | coe j =>
      change backward n (grow left n j) = left j
      by_cases hj : j < n
      · simp [grow, hj, backward, join, left, shrink]
      · have hgt : n < j + 1 := by omega
        simp [grow, hj, backward, join, left, shrink, hgt.ne', hgt.not_gt]
  · change backward n (shrink right left n j) = right j
    rcases lt_trichotomy j n with hj | rfl | hj
    · simp [shrink, hj, backward, join, right, grow]
    · simp [shrink, backward, join, left]
    · have he : j - 1 + 1 = j := by omega
      have hge : ¬ j - 1 < n := by omega
      simp [shrink, hj.not_gt, hj.ne', backward, join, right, grow, hge, he]

private theorem inverse_right (n : ℕ) : Function.RightInverse (backward n) (forward n) := by
  rintro (p | j)
  · induction p using OnePoint.rec with
    | infty => rfl
    | coe j =>
      change forward n (shrink left right n j) = left j
      rcases lt_trichotomy j n with hj | rfl | hj
      · simp [shrink, hj, forward, join, left, grow]
      · simp [shrink, forward, join, right]
      · have he : j - 1 + 1 = j := by omega
        have hge : ¬ j - 1 < n := by omega
        simp [shrink, hj.not_gt, hj.ne', forward, join, left, grow, hge, he]
  · change forward n (grow right n j) = right j
    by_cases hj : j < n
    · simp [grow, hj, forward, join, right, shrink]
    · have hgt : n < j + 1 := by omega
      simp [grow, hj, forward, join, right, shrink, hgt.ne', hgt.not_gt]

private def shift (n : ℕ) : Space ≃ₜ Space where
  toFun := forward n
  invFun := backward n
  left_inv := inverse_left n
  right_inv := inverse_right n
  continuous_toFun := by
    apply continuous_join
    apply (tendsto_left.comp (tendsto_add_atTop_nat 1)).congr'
    filter_upwards [eventually_ge_atTop n] with j hj
    simp [grow, hj.not_gt]
  continuous_invFun := by
    apply continuous_join
    apply (tendsto_left.comp (tendsto_sub_atTop_nat 1)).congr'
    filter_upwards [eventually_gt_atTop n] with j hj
    simp [shrink, hj.not_gt, hj.ne']

private theorem tendsToIdentity :
    let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
    Tendsto shift atTop (𝓝 (Homeomorph.refl Space)) := by
  let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
  have hi : IsInducing (Homeomorph.toContinuousMap : (Space ≃ₜ Space) → C(Space, Space)) := ⟨rfl⟩
  apply hi.tendsto_nhds_iff.mpr
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hK U hU hid
  have hKU : K ⊆ U := hid
  have hright : (right ⁻¹' K).Finite :=
    (Topology.IsClosedEmbedding.inr.isCompact_preimage hK).finite_of_discrete
  obtain ⟨b, hb⟩ := hright.bddAbove
  have hleft : ∀ᶠ j in atTop, left j ∈ K → left (j + 1) ∈ U := by
    by_cases hlim : limitPoint ∈ K
    · exact ((tendsto_left.comp (tendsto_add_atTop_nat 1)).eventually
        (hU.mem_nhds (hKU hlim))).mono fun _ hj _ ↦ hj
    · exact (tendsto_left.eventually (hK.isClosed.isOpen_compl.mem_nhds hlim)).mono
        fun _ hj h ↦ (hj h).elim
  obtain ⟨a, ha⟩ := eventually_atTop.1 hleft
  filter_upwards [eventually_ge_atTop a, eventually_gt_atTop b] with n han hbn
  intro z hz
  rcases z with p | j
  · induction p using OnePoint.rec with
    | infty => exact hKU hz
    | coe j =>
      change grow left n j ∈ U
      unfold grow
      split_ifs with hj
      · exact hKU hz
      · exact ha j (han.trans (le_of_not_gt hj)) hz
  · have hj : j < n := (hb (show j ∈ right ⁻¹' K from hz)).trans_lt hbn
    change shrink right left n j ∈ U
    simpa [shrink, hj, right] using hKU hz

private theorem inversion_fails : ¬ CompactOpenHomeoGroup Space := by
  intro h
  let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
  let K := range (Sum.inl : OnePoint ℕ → Space)
  have hK : IsCompact K := isCompact_range continuous_inl
  have hU : IsOpen K := isOpen_range_inl
  have ht := (h.continuous_symm.tendsto (Homeomorph.refl Space)).comp tendsToIdentity
  have hi : IsInducing (Homeomorph.toContinuousMap : (Space ≃ₜ Space) → C(Space, Space)) := ⟨rfl⟩
  have ht' := hi.tendsto_nhds_iff.mp ht
  have hev := ContinuousMap.tendsto_nhds_compactOpen.mp ht' K hK K hU (fun _ hx ↦ hx)
  obtain ⟨n, hn⟩ := hev.exists
  have hy := hn (show left n ∈ K from mem_range_self (n : OnePoint ℕ))
  change shrink left right n n ∈ K at hy
  simp [shrink, right, K] at hy

/-- The homeomorphism group of `OnePoint ℕ ⊕ ℕ` is not a topological group in the compact-open
topology. -/
public theorem not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ) :=
  inversion_fails

private theorem not_isOpen_singleton_limitPoint : ¬ IsOpen ({limitPoint} : Set Space) := by
  intro ho
  obtain ⟨k, hk⟩ := (tendsto_left.eventually (ho.mem_nhds rfl)).exists
  exact OnePoint.coe_ne_infty k (Sum.inl.inj hk)

private theorem isOpen_singleton_of_ne_limitPoint {x : Space} (hx : x ≠ limitPoint) :
    IsOpen ({x} : Set Space) := by
  cases x with
  | inr n =>
    simpa [Set.image_singleton] using isOpenMap_inr _ (isOpen_discrete ({n} : Set ℕ))
  | inl y =>
    cases y with
    | infty => exact (hx rfl).elim
    | coe n =>
      have h1 : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) :=
        (OnePoint.isOpen_iff_of_notMem (by simp)).mpr (isOpen_discrete _)
      simpa [Set.image_singleton] using isOpenMap_inl _ h1

private theorem homeo_fixes_limitPoint (e : Space ≃ₜ Space) : e limitPoint = limitPoint := by
  by_contra hne
  apply not_isOpen_singleton_limitPoint
  have hpre : e ⁻¹' {e limitPoint} = {limitPoint} := by
    ext z; simp [e.injective.eq_iff]
  rw [← hpre]
  exact (isOpen_singleton_of_ne_limitPoint hne).preimage e.continuous

private noncomputable def swapIsolated (p q : Space) (hp : p ≠ limitPoint) (hq : q ≠ limitPoint) :
    Space ≃ₜ Space := by
  classical
  let e : Space ≃ Space := Equiv.swap p q
  have hcont : Continuous e := by
    rw [continuous_iff_continuousAt]
    intro x
    by_cases hx : x = limitPoint
    · subst hx
      rw [ContinuousAt]
      have hfix : e limitPoint = limitPoint := Equiv.swap_apply_of_ne_of_ne hp.symm hq.symm
      rw [hfix]
      refine tendsto_nhds.mpr fun U hU hlim ↦ ?_
      have hcl : IsClosed ({p, q} : Set Space) :=
        (isClosed_singleton (x := p)).union (isClosed_singleton (x := q))
      have hmem : ({p, q}ᶜ : Set Space) ∈ 𝓝 limitPoint :=
        hcl.isOpen_compl.mem_nhds (by simp [hp.symm, hq.symm])
      filter_upwards [hU.mem_nhds hlim, hmem] with y hyU hyne
      simp only [Set.mem_compl_iff, Set.mem_insert_iff, Set.mem_singleton_iff, not_or] at hyne
      simpa [e, Equiv.swap_apply_of_ne_of_ne hyne.1 hyne.2] using hyU
    · exact tendsto_nhds.mpr fun U _ hU ↦
        Filter.mem_of_superset ((isOpen_singleton_of_ne_limitPoint hx).mem_nhds rfl)
          (by rintro _ rfl; exact hU)
  exact ⟨e, hcont, by simpa [e, Equiv.symm_swap] using hcont⟩

/-- `OnePoint ℕ ⊕ ℕ` has only two homeomorphism orbits: `{limitPoint}` and the isolated points. -/
public theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ) := by
  refine ⟨Finite.of_surjective
    (fun b : Bool ↦ if b then Quotient.mk (homeoOrbitSetoid Space) (right 0)
      else Quotient.mk (homeoOrbitSetoid Space) limitPoint) ?_⟩
  intro q
  refine Quotient.inductionOn q fun x ↦ ?_
  by_cases hx : x = limitPoint
  · exact ⟨false, by subst hx; rfl⟩
  · refine ⟨true, Quotient.sound ⟨swapIsolated (right 0) x (by simp [right, limitPoint]) hx, ?_⟩⟩
    simp [swapIsolated]

/-- Every homeomorphism of `OnePoint ℕ ⊕ ℕ` fixes the unique non-isolated point `Sum.inl ∞`. -/
public theorem homeomorphismFixedPointProperty :
    HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ) :=
  ⟨fun e ↦ ⟨limitPoint, homeo_fixes_limitPoint e⟩⟩

/-- The orbit `{Sum.inl ∞}` in `OnePoint ℕ ⊕ ℕ` is not open. -/
public theorem not_openOrbitsSpace : ¬ OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ) := by
  intro h
  have ho : IsOpen {y : Space | ∃ e : Space ≃ₜ Space, e limitPoint = y} := h.out limitPoint
  have heq : {y : Space | ∃ e : Space ≃ₜ Space, e limitPoint = y} = {limitPoint} := by
    ext y
    simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff]
    exact ⟨fun ⟨e, he⟩ ↦ he.symm.trans (homeo_fixes_limitPoint e),
      fun hy ↦ ⟨Homeomorph.refl Space, hy.symm⟩⟩
  exact not_isOpen_singleton_limitPoint (heq ▸ ho)

/-- `OnePoint ℕ ⊕ ℕ` is not strongly locally homogeneous. -/
public theorem not_stronglyLocallyHomogeneousSpace :
    ¬ StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ) := by
  intro h
  obtain ⟨U, hU, hmem, -, htrans⟩ := h.out limitPoint univ isOpen_univ trivial
  obtain ⟨k, hk⟩ := (tendsto_left.eventually (hU.mem_nhds hmem)).exists
  obtain ⟨e, he, -⟩ := htrans limitPoint hmem (left k) hk
  exact OnePoint.coe_ne_infty k (Sum.inl.inj (he.symm.trans (homeo_fixes_limitPoint e)))

end TopologyByExample.SpaceProperties.OpcSumNatHomeo

end _Consolidated_006

-- Source: TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo
section _Consolidated_007

/-!
# TBE-OP-4928: a homogeneous space with the homeomorphism fixed-point property

We prove `disproved : ¬ ImplicationT0HomogeneousHfppBihomogeneous`, with the open long ray as
witness. It is homogeneous: below any point the ray is order-isomorphic to the real line, so a
translation there, extended by the identity above, moves any point to any other. Every
homeomorphism is strictly increasing, because a decreasing one would carry a sequence coinitial at
the deleted endpoint to a cofinal sequence, and countable sets are bounded. Hence no homeomorphism
interchanges two distinct points, and every homeomorphism fixes the supremum of each of its
two-sided orbits.

The construction and proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.SpaceProperties.OpenLongRayHomeo

open Set

private theorem realInterval :
    Nonempty (Icc (-1 : ℝ) 1 ≃o Icc (0 : ℝ) 1) := by
  apply nonempty_orderIso_Icc_of_countable_dense (by norm_num) (countable_range ((↑) : ℚ → ℝ))
  intro x y _ h _
  obtain ⟨q, h₁, h₂⟩ := exists_rat_btwn h
  exact ⟨q, ⟨q, rfl⟩, h₁, h₂⟩

private theorem initialChart (b : OpenLongRay) : Nonempty (Iio b ≃o ℝ) := by
  obtain ⟨D, hD, hd⟩ := LongRay.exists_countable_dense ⊥ b.val
  obtain ⟨u⟩ := nonempty_orderIso_Icc_of_countable_dense b.property hD hd
  obtain ⟨v⟩ := realInterval
  let e := u.trans v.symm
  let : Fact ((⊥ : LongRay) ≤ b.val) := ⟨bot_le⟩
  let : Fact ((-1 : ℝ) ≤ 1) := ⟨by norm_num⟩
  let coord (p : Iio b) : Icc (⊥ : LongRay) b.val := ⟨p.val.val, bot_le, le_of_lt p.property⟩
  have fmem (p : Iio b) : (e (coord p)).val ∈ Ioo (-1 : ℝ) 1 := by
    constructor
    · have h := e.strictMono (show ⊥ < coord p from p.val.property)
      simpa only [e.map_bot, Icc.coe_bot] using
        (show (e ⊥).val < (e (coord p)).val from h)
    · have h := e.strictMono (show coord p < ⊤ from p.property)
      simpa only [e.map_top, Icc.coe_top] using
        (show (e (coord p)).val < (e ⊤).val from h)
  let f (p : Iio b) : Ioo (-1 : ℝ) 1 := ⟨e (coord p), fmem p⟩
  have hmono : StrictMono f := fun _ _ h ↦ e.strictMono h
  have hsurj : Function.Surjective f := by
    intro q
    let t : Icc (-1 : ℝ) 1 := ⟨q.val, q.property.1.le, q.property.2.le⟩
    have hlo : (⊥ : LongRay) < (e.symm t).val := by
      have h := e.symm.strictMono (show ⊥ < t from q.property.1)
      simpa only [e.symm.map_bot, Icc.coe_bot] using
        (show (e.symm ⊥).val < (e.symm t).val from h)
    have hhi : (e.symm t).val < b.val := by
      have h := e.symm.strictMono (show t < ⊤ from q.property.2)
      simpa only [e.symm.map_top, Icc.coe_top] using
        (show (e.symm t).val < (e.symm ⊤).val from h)
    refine ⟨⟨⟨_, hlo⟩, hhi⟩, Subtype.ext ?_⟩
    exact congrArg (fun z : Icc (-1 : ℝ) 1 ↦ z.val) (e.apply_symm_apply t)
  exact ⟨(hmono.orderIsoOfSurjective f hsurj).trans (orderIsoIooNegOneOne ℝ).symm⟩

private theorem homogeneous : HomogeneousSpace OpenLongRay := by
  constructor
  intro x y
  obtain ⟨b, hb⟩ := exists_gt (max x y)
  have hx := (le_max_left x y).trans_lt hb
  have hy := (le_max_right x y).trans_lt hb
  obtain ⟨e⟩ := initialChart b
  let p : Iio b := ⟨x, hx⟩
  let q : Iio b := ⟨y, hy⟩
  let shift := (e.trans (OrderIso.addRight (e q - e p))).trans e.symm
  have hp : shift p = q := by simp [shift, OrderIso.addRight_apply]
  let split := OrderIso.sumLexIioIci b
  let g := (split.symm.trans (shift.sumLexCongr (OrderIso.refl (Ici b)))).trans split
  refine ⟨g.toHomeomorph, ?_⟩
  change split ((shift.sumLexCongr _) (split.symm x)) = y
  rw [OrderIso.sumLexIioIci_symm_apply_of_lt hx]
  change split (toLex (Sum.inl (shift p))) = y
  rw [hp]
  rfl

private theorem increasing (h : OpenLongRay ≃ₜ OpenLongRay) : StrictMono h := by
  refine (h.continuous.strictMono_of_inj h.injective).resolve_right fun ha ↦ ?_
  obtain ⟨b, hb⟩ := OpenLongRay.bddAbove_of_countable (countable_range (h ∘ OpenLongRay.r))
  obtain ⟨n, hn⟩ := OpenLongRay.exists_r_lt (h.symm b)
  have hgt := ha hn
  rw [h.apply_symm_apply] at hgt
  exact hgt.not_ge (hb (mem_range_self n))

private theorem fixedPoints : HomeomorphismFixedPointProperty OpenLongRay := by
  constructor
  intro h
  let e : OpenLongRay ≃o OpenLongRay :=
    { toEquiv := h.toEquiv, map_rel_iff' := (increasing h).le_iff_le }
  let x (n : ℤ) : OpenLongRay := (h ^ n) default
  have step (n : ℤ) : e (x n) = x (1 + n) := by
    simp [x, e, zpow_add, Homeomorph.mul_apply]
  have hinv : e '' range x = range x := by
    ext z
    constructor
    · rintro ⟨_, ⟨n, rfl⟩, rfl⟩
      exact ⟨_, (step n).symm⟩
    · rintro ⟨n, rfl⟩
      exact ⟨_, mem_range_self (n - 1), by simpa using step (n - 1)⟩
  have hb := OpenLongRay.bddAbove_of_countable (countable_range x)
  have hsup := isLUB_csSup (range_nonempty x) hb
  have hsup' := e.isLUB_image'.mpr hsup
  rw [hinv] at hsup'
  exact ⟨_, hsup'.unique hsup⟩

/-- The open long ray is homogeneous. -/
public theorem homogeneous_openLongRay : HomogeneousSpace OpenLongRay :=
  homogeneous

/-- The open long ray has the homeomorphism fixed-point property. -/
public theorem hfpp_openLongRay : HomeomorphismFixedPointProperty OpenLongRay :=
  fixedPoints

/-- The open long ray is not bihomogeneous. -/
public theorem not_bihomogeneous_openLongRay : ¬ BihomogeneousSpace OpenLongRay := by
  intro hbi
  obtain ⟨x, y, hxy⟩ := exists_pair_lt OpenLongRay
  obtain ⟨h, hx, hy⟩ := hbi.out x y
  exact (increasing h hxy).not_ge (by simpa only [hx, hy] using hxy.le)

end TopologyByExample.SpaceProperties.OpenLongRayHomeo

end _Consolidated_007

-- Source: TopologyByExample.Theorems.SpaceProperties.PseudoArcPowerDim
section _Consolidated_008

/-!
# TBE-OP-4924: a strongly infinite-dimensional totally path disconnected compactum

We prove `disproved : ¬ ImplicationPolishCompactTotallyPathDiscWeaklyInfiniteDim`, with the
countable power of the pseudo-arc `P` as witness. For each `ε > 0` there is a map of `P` onto the
unit interval sending two fixed points `a`, `b` to `0` and `1` whose fibres have diameter less
than `ε`.
Taking such maps coordinatewise transfers the essentiality of the opposite faces of the cube `Iⁿ`
to the faces `{x i = a}`, `{x i = b}` of `Pⁿ`; by compactness the sequence of these face pairs in
`ℕ → P` admits no partitions with empty intersection.

The construction and proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.SpaceProperties.PseudoArcPowerDim

open Set Metric PseudoArcConstruction

private noncomputable abbrev P := PseudoArcConstruction.Space

private def a : P := ⟨(0, 0), zero_mem_carrier⟩
private def b : P := ⟨(1, 0), one_mem_carrier⟩

private theorem intervalQuotient {ε : ℝ} (hε : 0 < ε) :
    ∃ f : C(P, unitInterval), Function.Surjective f ∧ f a = 0 ∧ f b = 1 ∧
      ∀ x y, f x = f y → dist x y < ε := by
  obtain ⟨n, hn⟩ := exists_metricCrooked hε
  let s := stage n
  refine ⟨s.intervalMap, s.surjective_intervalMap, s.intervalMap_zero, s.intervalMap_one, ?_⟩
  intro x y hxy
  obtain ⟨i, hx, hy⟩ := s.intervalMap_fiber_link (iInter_subset _ n) hxy
  exact hn.hasMesh i _ hx _ hy

/-- A Lebesgue number which also respects closed subsets assigned to the cover members. -/
private theorem faceRadius {X J : Type*} [MetricSpace X] [CompactSpace X] [Finite J]
    (F U : J → Set X) (hF : ∀ j, IsClosed (F j)) (hU : ∀ j, IsOpen (U j))
    (hsub : ∀ j, F j ⊆ U j) (hcov : ∀ x, ∃ j, x ∈ U j) :
    ∃ ε > 0, ∀ x : X, (∃ j, ball x ε ⊆ U j) ∧
      ∀ j, (∃ z ∈ ball x ε, z ∈ F j) → ball x ε ⊆ U j := by
  classical
  let W (x : X) := ⋂ j, if x ∈ U j then U j else (F j)ᶜ
  have hopen (x : X) : IsOpen (W x) := by
    apply isOpen_iInter_of_finite
    intro j
    split <;> first | exact hU j | exact (hF j).isOpen_compl
  have hself (x : X) : x ∈ W x := by
    refine mem_iInter.mpr fun j ↦ ?_
    split_ifs with h
    · exact h
    · exact fun hx ↦ h (hsub j hx)
  obtain ⟨ε, hε, hball⟩ := lebesgue_number_lemma_of_metric isCompact_univ hopen
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hself x⟩)
  refine ⟨ε, hε, fun x ↦ ?_⟩
  obtain ⟨c, hc⟩ := hball x (mem_univ x)
  have incl (j : J) : ball x ε ⊆ (if c ∈ U j then U j else (F j)ᶜ) :=
    hc.trans (iInter_subset _ j)
  obtain ⟨j, hj⟩ := hcov c
  refine ⟨⟨j, by simpa [hj] using incl j⟩, fun k ⟨z, hz, hzF⟩ ↦ ?_⟩
  by_cases hk : c ∈ U k
  · simpa [hk] using incl k
  · exact False.elim ((show z ∉ F k by simpa [hk] using incl k hz) hzF)

private def wholeFiber {X Y : Type*} (f : X → Y) (U : Set X) : Set Y :=
  {y | ∀ x, f x = y → x ∈ U}

private theorem wholeFiber_open {X Y : Type*} [TopologicalSpace X] [CompactSpace X]
    [TopologicalSpace Y] [T2Space Y] {f : X → Y} (hf : Continuous f)
    {U : Set X} (hU : IsOpen U) : IsOpen (wholeFiber f U) := by
  have he : wholeFiber f U = (f '' Uᶜ)ᶜ := by
    ext y
    change (∀ x, f x = y → x ∈ U) ↔ y ∉ f '' Uᶜ
    constructor
    · rintro h ⟨x, hx, hxy⟩
      exact hx (h x hxy)
    · intro h x hxy
      by_contra hx
      exact h ⟨x, hx, hxy⟩
  rw [he]
  exact (hU.isClosed_compl.isCompact.image hf).isClosed.isOpen_compl

private theorem finiteEssential (n : ℕ) (L : Fin n → Set (Fin n → P))
    (hL : ∀ i, IsPartitionBetween (L i) {x | x i = a} {x | x i = b}) :
    (⋂ i, L i).Nonempty := by
  classical
  by_contra hempty
  choose U V hU hV hUV hA hB hcompl using fun i ↦ (hL i).2
  let side (j : Fin n × Bool) := if j.2 then V j.1 else U j.1
  let pt (k : Bool) := if k then b else a
  let val (k : Bool) : unitInterval := if k then 1 else 0
  let face (j : Fin n × Bool) : Set (Fin n → P) := {x | x j.1 = pt j.2}
  have hopen (j) : IsOpen (side j) := by
    rcases j with ⟨i, _ | _⟩ <;> first | exact hU i | exact hV i
  have hsub (j) : face j ⊆ side j := by
    rcases j with ⟨i, _ | _⟩ <;> first | exact hA i | exact hB i
  have cover (x : Fin n → P) : ∃ j, x ∈ side j := by
    have hx : ¬ ∀ i, x ∈ L i := fun h ↦ hempty ⟨x, mem_iInter.mpr h⟩
    obtain ⟨i, hi⟩ := not_forall.mp hx
    have hm : x ∈ U i ∪ V i := (hcompl i).symm ▸ hi
    exact hm.elim (fun h ↦ ⟨(i, false), h⟩) (fun h ↦ ⟨(i, true), h⟩)
  obtain ⟨ε, hε, hc⟩ := faceRadius face side
    (fun j ↦ isClosed_eq (continuous_apply j.1) continuous_const) hopen hsub cover
  obtain ⟨f, hf, hfa, hfb, hsmall⟩ := intervalQuotient hε
  let q (x : Fin n → P) (i : Fin n) := f (x i)
  have hq : Continuous q := continuous_pi fun i ↦ f.continuous.comp (continuous_apply i)
  have honto : Function.Surjective q := fun y ↦
    ⟨fun i ↦ (hf (y i)).choose, funext fun i ↦ (hf (y i)).choose_spec⟩
  have near {x z : Fin n → P} (h : q z = q x) : z ∈ ball x ε :=
    (dist_pi_lt_iff hε).mpr fun i ↦ hsmall _ _ (congrFun h i)
  let W (j : Fin n × Bool) := wholeFiber q (side j)
  have hWo (j) : IsOpen (W j) := wholeFiber_open hq (hopen j)
  have hWcov (y : Fin n → unitInterval) : ∃ j, y ∈ W j := by
    obtain ⟨x, rfl⟩ := honto y
    obtain ⟨j, hj⟩ := (hc x).1
    exact ⟨j, fun z hz ↦ hj (near hz)⟩
  have hWface (i : Fin n) (k : Bool) : {y | y i = val k} ⊆ W (i, k) := by
    intro y hy
    obtain ⟨x, rfl⟩ := honto y
    let w := Function.update x i (pt k)
    have hpt : f (pt k) = val k := by cases k <;> assumption
    have hw : q w = q x := by
      funext l
      by_cases hl : l = i
      · subst l
        simpa [q, w] using hpt.trans hy.symm
      · simp [q, w, hl]
    have hwF : w ∈ face (i, k) := by simp [w, face]
    exact fun z hz ↦ (hc x).2 (i, k) ⟨w, near hw, hwF⟩ (near hz)
  let T (i : Fin n) := (W (i, false) ∪ W (i, true))ᶜ
  have hpart (i : Fin n) : IsPartitionBetween (T i) {y | y i = 0} {y | y i = 1} := by
    refine ⟨((hWo _).union (hWo _)).isClosed_compl, _, _, hWo _, hWo _, ?_,
      hWface i false, hWface i true, (compl_compl _).symm⟩
    refine Set.disjoint_left.mpr fun y hl hr ↦ ?_
    obtain ⟨x, hx⟩ := honto y
    exact Set.disjoint_left.mp (hUV i) (hl x hx) (hr x hx)
  obtain ⟨y, hy⟩ := PolishSpaces.cube_partition_nonempty_iInter n T hpart
  obtain ⟨⟨i, k⟩, hk⟩ := hWcov y
  have hi := mem_iInter.mp hy i
  cases k
  · exact hi (Or.inl hk)
  · exact hi (Or.inr hk)

private theorem infiniteEssential : ¬ WeaklyInfiniteDimensionalSpace (ℕ → P) := by
  intro h
  let A (n : ℕ) : Set (ℕ → P) := {x | x n = a}
  let B (n : ℕ) : Set (ℕ → P) := {x | x n = b}
  have hab : a ≠ b := by
    intro he
    have := congrArg (fun p : P ↦ p.val.1) he
    norm_num [a, b] at this
  obtain ⟨L, hL, hempty⟩ := h.out A B (fun i ↦
    ⟨isClosed_eq (continuous_apply i) continuous_const,
     isClosed_eq (continuous_apply i) continuous_const,
     Set.disjoint_left.mpr fun _ hx hy ↦ hab (hx.symm.trans hy)⟩)
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subfamily_closed L (fun i ↦ (hL i).1)
    (hempty ▸ disjoint_empty _)
  let n := s.sup id + 1
  let pad (x : Fin n → P) (j : ℕ) := if hj : j < n then x ⟨j, hj⟩ else a
  have hpad : Continuous pad := by
    apply continuous_pi
    intro j
    by_cases hj : j < n <;> simp only [pad, hj, ↓reduceDIte] <;> fun_prop
  have hfin (i : Fin n) : IsPartitionBetween (pad ⁻¹' L i) {x | x i = a} {x | x i = b} := by
    obtain ⟨hclosed, U, V, hU, hV, hd, hl, hr, hc⟩ := hL i
    refine ⟨hclosed.preimage hpad, _, _, hU.preimage hpad, hV.preimage hpad, hd.preimage pad,
      fun x hx ↦ hl ?_, fun x hx ↦ hr ?_, ?_⟩
    · simpa [A, pad, i.isLt] using hx
    · simpa [B, pad, i.isLt] using hx
    · rw [← preimage_union, hc, preimage_compl]
  obtain ⟨x, hx⟩ := finiteEssential n _ hfin
  apply Set.disjoint_left.mp hs (mem_univ (pad x))
  refine mem_iInter₂.mpr fun j hj ↦ ?_
  exact mem_iInter.mp hx ⟨j, Nat.lt_succ_of_le (Finset.le_sup (f := id) hj)⟩

/-- The countable power of the pseudo-arc is not weakly infinite-dimensional. -/
public theorem not_weaklyInfiniteDimensional :
    ¬ WeaklyInfiniteDimensionalSpace (ℕ → PseudoArcConstruction.Space) :=
  infiniteEssential

end TopologyByExample.SpaceProperties.PseudoArcPowerDim

end _Consolidated_008

-- Source: TopologyByExample.Theorems.SpaceProperties.SorgenfreyPowerBaire
section _Consolidated_009

/-!
# Countable power of the Sorgenfrey line is a Baire space

We prove `BaireSpace (ℕ → SorgenfreyLine)` by a nested-box construction: at each step `n`, given
a basic open box `∏_{i ∈ I} [a i, b i)` inside `U ∩ ⋂_{k < n} f k`, we intersect with the dense
open set `f n` and shrink every active right endpoint strictly so that the coordinatewise supremum
of the left endpoints lies strictly below every right endpoint and hence in every box.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SpaceProperties.SorgenfreyPowerBaire

private abbrev S := SorgenfreyLine
private abbrev ofR (r : ℝ) : S := SorgenfreyLine.toReal.symm r

private structure Box where
  supp : Finset ℕ
  lo : ℕ → ℝ
  hi : ℕ → ℝ
  lt : ∀ i, lo i < hi i

private def Box.set (B : Box) : Set (ℕ → S) :=
  {x | ∀ i ∈ B.supp, x i ∈ Ico (ofR (B.lo i)) (ofR (B.hi i))}

private theorem Box.isOpen (B : Box) : IsOpen B.set := by
  have heq :
      B.set = ⋂ i ∈ B.supp, (fun x : ℕ → S ↦ x i) ⁻¹' Ico (ofR (B.lo i)) (ofR (B.hi i)) := by
    ext x
    simp [Box.set]
  rw [heq]
  exact isOpen_biInter_finset fun i _ ↦
    (SorgenfreyLine.isOpen_Ico _ _).preimage (continuous_apply i)

private theorem Box.nonempty (B : Box) : B.set.Nonempty := by
  refine ⟨fun i ↦ ofR (B.lo i), fun i _ ↦ ?_⟩
  exact ⟨le_rfl, SorgenfreyLine.toReal_lt_toReal.mp (by simpa [ofR] using B.lt i)⟩

private theorem exists_box_subset {U : Set (ℕ → S)} (hU : IsOpen U) {x : ℕ → S} (hx : x ∈ U) :
    ∃ B : Box, (∀ i, B.lo i = SorgenfreyLine.toReal (x i)) ∧ B.set ⊆ U := by
  obtain ⟨I, u, hu, huU⟩ := isOpen_pi_iff.mp hU x hx
  have hex (i : ℕ) : ∃ r : ℝ, SorgenfreyLine.toReal (x i) < r ∧
      (i ∈ I → Ico (x i) (ofR r) ⊆ u i) := by
    by_cases hi : i ∈ I
    · obtain ⟨y, hxy, hyu⟩ := SorgenfreyLine.isOpen_iff.mp (hu i hi).1 (x i) (hu i hi).2
      refine ⟨SorgenfreyLine.toReal y, SorgenfreyLine.toReal_lt_toReal.mpr hxy, fun _ ↦ ?_⟩
      simpa [ofR] using hyu
    · exact ⟨SorgenfreyLine.toReal (x i) + 1, lt_add_one _, fun h ↦ absurd h hi⟩
  choose hi hlt hsub using hex
  refine ⟨⟨I, fun i ↦ SorgenfreyLine.toReal (x i), hi, hlt⟩, fun _ ↦ rfl, fun y hy ↦ ?_⟩
  refine huU fun i hiI ↦ hsub i hiI ?_
  simpa [ofR] using hy i hiI

private theorem refine_box (B : Box) {W : Set (ℕ → S)} (hWo : IsOpen W) (hWd : Dense W) :
    ∃ B' : Box, B.supp ⊆ B'.supp ∧ B'.set ⊆ B.set ∩ W ∧
      (∀ i ∈ B.supp, B.lo i ≤ B'.lo i ∧ B'.hi i < B.hi i) := by
  obtain ⟨x, hxB, hxW⟩ := hWd.inter_open_nonempty B.set B.isOpen B.nonempty
  obtain ⟨B₀, hB₀lo, hB₀sub⟩ := exists_box_subset (B.isOpen.inter hWo) ⟨hxB, hxW⟩
  classical
  let supp' : Finset ℕ := B.supp ∪ B₀.supp
  let lo' : ℕ → ℝ := B₀.lo
  let hi' : ℕ → ℝ := fun i ↦
    if i ∈ B.supp then min (B₀.hi i) ((lo' i + B.hi i) / 2) else B₀.hi i
  have hlt' (i : ℕ) : lo' i < hi' i := by
    dsimp only [hi']
    split_ifs with hiB
    · refine lt_min (B₀.lt i) ?_
      have hxlt : lo' i < B.hi i := by
        dsimp only [lo']
        rw [hB₀lo i]
        have := SorgenfreyLine.toReal_lt_toReal.mpr (hxB i hiB).2
        simpa [ofR] using this
      linarith
    · exact B₀.lt i
  refine ⟨⟨supp', lo', hi', hlt'⟩, Finset.subset_union_left, fun y hy ↦ hB₀sub fun i hi0 ↦ ?_,
    fun i hiB ↦ ?_⟩
  · have hyi := hy i (Finset.mem_union_right _ hi0)
    refine ⟨hyi.1, lt_of_lt_of_le hyi.2 ?_⟩
    apply SorgenfreyLine.toReal_le_toReal.mp
    simp only [ofR, RingEquiv.apply_symm_apply, hi']
    split_ifs
    · exact min_le_left _ _
    · exact le_rfl
  · refine ⟨?_, ?_⟩
    · rw [hB₀lo i]
      have := SorgenfreyLine.toReal_le_toReal.mpr (hxB i hiB).1
      simpa [ofR] using this
    · dsimp only [hi']
      split_ifs
      have hxlt : lo' i < B.hi i := by
        dsimp only [lo']
        rw [hB₀lo i]
        have := SorgenfreyLine.toReal_lt_toReal.mpr (hxB i hiB).2
        simpa [ofR] using this
      exact lt_of_le_of_lt (min_le_right _ _) (by linarith)

/-- The countable power `ℕ → SorgenfreyLine` is a Baire space. -/
public theorem baireSpace : BaireSpace (ℕ → SorgenfreyLine) := by
  refine ⟨fun f hfo hfd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x₀, hx₀⟩
  obtain ⟨B₀, -, hB₀U⟩ := exists_box_subset hUo hx₀
  let step : ℕ → Box → Box := fun n B ↦ (refine_box B (hfo n) (hfd n)).choose
  have hstep_spec (n : ℕ) (B : Box) :
      B.supp ⊆ (step n B).supp ∧ (step n B).set ⊆ B.set ∩ f n ∧
        (∀ i ∈ B.supp, B.lo i ≤ (step n B).lo i ∧ (step n B).hi i < B.hi i) :=
    (refine_box B (hfo n) (hfd n)).choose_spec
  let seq : ℕ → Box := Nat.rec B₀ step
  have hseq_supp (n : ℕ) : (seq n).supp ⊆ (seq (n + 1)).supp := (hstep_spec n (seq n)).1
  have hseq_sub (n : ℕ) : (seq (n + 1)).set ⊆ (seq n).set ∩ f n := (hstep_spec n (seq n)).2.1
  have hseq_mono_supp {m n : ℕ} (hmn : m ≤ n) : (seq m).supp ⊆ (seq n).supp := by
    induction hmn with
    | refl => exact Subset.rfl
    | step _ ih => exact Subset.trans ih (hseq_supp _)
  have hseq_lo_le {m n : ℕ} (hmn : m ≤ n) {i : ℕ} (hi : i ∈ (seq m).supp) :
      (seq m).lo i ≤ (seq n).lo i := by
    induction hmn with
    | refl => exact le_rfl
    | step hle ih =>
      exact le_trans ih ((hstep_spec _ (seq _)).2.2 i (hseq_mono_supp hle hi)).1
  have hseq_hi_lt {m n : ℕ} (hmn : m < n) {i : ℕ} (hi : i ∈ (seq m).supp) :
      (seq n).hi i < (seq m).hi i := by
    induction hmn with
    | refl => exact ((hstep_spec m (seq m)).2.2 i hi).2
    | step hle ih =>
      exact lt_trans ((hstep_spec _ (seq _)).2.2 i (hseq_mono_supp (Nat.le_of_lt hle) hi)).2 ih
  have hseq_lo_lt_hi (m n : ℕ) {i : ℕ} (hi_m : i ∈ (seq m).supp) (hi_n : i ∈ (seq n).supp) :
      (seq n).lo i < (seq m).hi i := by
    rcases le_total m n with hmn | hnm
    · rcases eq_or_lt_of_le hmn with rfl | hlt
      · exact (seq m).lt i
      · exact lt_trans ((seq n).lt i) (hseq_hi_lt hlt hi_m)
    · exact lt_of_le_of_lt (hseq_lo_le hnm hi_n) ((seq m).lt i)
  classical
  let x : ℕ → S := fun i ↦
    if h : ∃ m, i ∈ (seq m).supp then
      ofR (sSup {r : ℝ | ∃ n, i ∈ (seq n).supp ∧ r = (seq n).lo i})
    else ofR 0
  have hx_mem (m : ℕ) : x ∈ (seq m).set := by
    intro i hi
    have hex : ∃ k, i ∈ (seq k).supp := ⟨m, hi⟩
    have hx_eq : SorgenfreyLine.toReal (x i) =
        sSup {r : ℝ | ∃ n, i ∈ (seq n).supp ∧ r = (seq n).lo i} := by
      change SorgenfreyLine.toReal (if h : ∃ k, i ∈ (seq k).supp then _ else _) = _
      split_ifs
      simp [ofR]
    have hne : {r : ℝ | ∃ n, i ∈ (seq n).supp ∧ r = (seq n).lo i}.Nonempty :=
      ⟨(seq m).lo i, m, hi, rfl⟩
    have hbdd : BddAbove {r : ℝ | ∃ n, i ∈ (seq n).supp ∧ r = (seq n).lo i} := by
      refine ⟨(seq (m + 1)).hi i, ?_⟩
      rintro _ ⟨n, hn, rfl⟩
      exact le_of_lt (hseq_lo_lt_hi (m + 1) n (hseq_supp m hi) hn)
    refine ⟨SorgenfreyLine.toReal_le_toReal.mp ?_, SorgenfreyLine.toReal_lt_toReal.mp ?_⟩
    · rw [hx_eq]
      simpa [ofR] using le_csSup hbdd ⟨m, hi, rfl⟩
    · rw [hx_eq]
      have hle : sSup {r : ℝ | ∃ n, i ∈ (seq n).supp ∧ r = (seq n).lo i} ≤ (seq (m + 1)).hi i :=
        csSup_le hne fun _ ⟨n, hn, hr⟩ ↦ hr ▸ le_of_lt (hseq_lo_lt_hi (m + 1) n (hseq_supp m hi) hn)
      have hlt : (seq (m + 1)).hi i < (seq m).hi i := hseq_hi_lt (Nat.lt_succ_self m) hi
      simpa [ofR] using lt_of_le_of_lt hle hlt
  exact ⟨x, hB₀U (hx_mem 0), mem_iInter.mpr fun n ↦ (hseq_sub n (hx_mem (n + 1))).2⟩

end TopologyByExample.SpaceProperties.SorgenfreyPowerBaire

end

end _Consolidated_009
