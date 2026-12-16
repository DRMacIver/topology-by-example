/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Nat.Nth
import Mathlib.Order.Filter.Cofinite
public import Mathlib.SetTheory.Ordinal.Rank
public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.DomainTheory.Bundle01`

Consolidated from 15 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.AlexandrovCountablyParacompact
section _Consolidated_001

/-!
# Locally Relatively Compact Alexandrov Spaces are Countably Paracompact

This module proves that every locally relatively compact Alexandrov-discrete topological space is
countably paracompact (`countablyParacompactSpace_of_alexandrovDiscrete_locallyRelativelyCompact`).

Given a countable open cover `U = {u₀, u₁, …}`, we define `Vₙ` to be the union of the minimal open
neighbourhoods `minOpen x` over all `x` whose least cover index is `n`. For any point `z`, pick an
open neighbourhood `W ∋ z` whose closure is compact; then `closure W ⊆ ⋃_{k < N} uₖ` for some `N`.
If `y ∈ Vₘ ∩ W` with `y ∈ minOpen x`, then every open neighbourhood of `x` contains `minOpen x`
and hence meets `W` at `y`, so `x ∈ closure W`, forcing `m < N`. Thus `W` meets only finitely many
`Vₘ`.

This file was written by Antigravity (Google DeepMind's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

universe u

/-- Every locally relatively compact Alexandrov-discrete space is countably paracompact. -/
theorem countablyParacompactSpace_of_alexandrovDiscrete_locallyRelativelyCompact
    {X : Type u} [TopologicalSpace X] [AlexandrovDiscrete X] [LocallyRelativelyCompactSpace X] :
    CountablyParacompactSpace X := by
  classical
  refine ⟨fun U hUc hUo hUcov ↦ ?_⟩
  rcases eq_empty_or_nonempty U with rfl | hUne
  · refine ⟨∅, fun _ h ↦ h.elim, ?_, fun x ↦ ⟨univ, univ_mem, toFinite _⟩, fun _ h ↦ h.elim⟩
    simpa using hUcov
  obtain ⟨u, hu_range⟩ := hUc.exists_eq_range hUne
  have hu_mem : ∀ n : ℕ, u n ∈ U := fun n ↦ hu_range ▸ mem_range_self n
  have hu_open : ∀ n : ℕ, IsOpen (u n) := fun n ↦ hUo (u n) (hu_mem n)
  have hu_cov : ∀ x : X, ∃ n : ℕ, x ∈ u n := fun x ↦ by
    have hx : x ∈ ⋃₀ U := by rw [hUcov]; exact mem_univ x
    obtain ⟨s, hsU, hxs⟩ := mem_sUnion.mp hx
    rw [hu_range] at hsU
    obtain ⟨n, rfl⟩ := hsU
    exact ⟨n, hxs⟩
  let minOpen : X → Set X := fun x ↦ ⋂₀ {O : Set X | IsOpen O ∧ x ∈ O}
  have hmin_open : ∀ x : X, IsOpen (minOpen x) := fun x ↦
    isOpen_sInter fun _ hO ↦ hO.1
  have hmin_mem : ∀ x : X, x ∈ minOpen x := fun x ↦
    mem_sInter.mpr fun _ hO ↦ hO.2
  have hmin_sub : ∀ {x : X} {O : Set X}, IsOpen O → x ∈ O → minOpen x ⊆ O :=
    fun hOo hxO ↦ sInter_subset_of_mem ⟨hOo, hxO⟩
  let idx : X → ℕ := fun x ↦ Nat.find (hu_cov x)
  have hidx_mem : ∀ x : X, x ∈ u (idx x) := fun x ↦ Nat.find_spec (hu_cov x)
  have hidx_min : ∀ (x : X) (k : ℕ), k < idx x → x ∉ u k := fun x k hk ↦
    Nat.find_min (hu_cov x) hk
  let V : ℕ → Set X := fun n ↦ ⋃₀ {s : Set X | ∃ x : X, idx x = n ∧ s = minOpen x}
  have hVo : ∀ n, IsOpen (V n) := fun n ↦
    isOpen_sUnion (by rintro _ ⟨x, _, rfl⟩; exact hmin_open x)
  have hVsub : ∀ n, V n ⊆ u n := fun n y hy ↦ by
    obtain ⟨_, ⟨x, rfl, rfl⟩, hyx⟩ := mem_sUnion.mp hy
    exact hmin_sub (hu_open (idx x)) (hidx_mem x) hyx
  have hVcov : ⋃₀ range V = univ := by
    ext x
    simp only [mem_sUnion, mem_range, mem_univ, iff_true]
    exact ⟨V (idx x), ⟨idx x, rfl⟩, mem_sUnion.mpr ⟨minOpen x, ⟨x, rfl, rfl⟩, hmin_mem x⟩⟩
  have hVlf : LocallyFinite (fun v : range V ↦ (v : Set X)) := by
    intro z
    obtain ⟨W, hWo, hzW, hWcomp⟩ :=
      LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure z
    have hcovW : closure W ⊆ ⋃ n : ℕ, u n := fun x _ ↦
      mem_iUnion.mpr (hu_cov x)
    obtain ⟨t, ht⟩ := hWcomp.elim_finite_subcover u hu_open hcovW
    let N : ℕ := t.sup id + 1
    refine ⟨W, hWo.mem_nhds hzW, ?_⟩
    have hsub : {v : range V | ((v : Set X) ∩ W).Nonempty} ⊆
        (fun n ↦ (⟨V n, mem_range_self n⟩ : range V)) '' (Finset.range N : Set ℕ) := by
      rintro ⟨v, ⟨m, rfl⟩⟩ ⟨y, hyV, hyW⟩
      obtain ⟨_, ⟨x, rfl, rfl⟩, hyx⟩ := mem_sUnion.mp hyV
      have hxcl : x ∈ closure W := by
        rw [mem_closure_iff]
        intro O hOo hxO
        exact ⟨y, hmin_sub hOo hxO hyx, hyW⟩
      have hxU := ht hxcl
      simp only [mem_iUnion, exists_prop] at hxU
      obtain ⟨k, hkt, hxk⟩ := hxU
      have hle : idx x ≤ k := Nat.find_min' (hu_cov x) hxk
      have hklt : k < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hkt)
      exact ⟨idx x, Finset.mem_coe.mpr (Finset.mem_range.mpr (lt_of_le_of_lt hle hklt)), rfl⟩
    exact ((Finset.range N).finite_toSet.image _).subset hsub
  refine ⟨range V, ?_, hVcov, hVlf, ?_⟩
  · rintro _ ⟨n, rfl⟩; exact hVo n
  · rintro _ ⟨n, rfl⟩; exact ⟨u n, hu_mem n, hVsub n⟩

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.AlexandrovDSpaceScattered
section _Consolidated_002

/-!
# Alexandrov $d$-spaces are scattered

Let `X` be an Alexandrov-discrete $d$-space. The specialisation preorder of `X` has no strictly
increasing sequence: the range of such a sequence is directed, so it has a least upper bound in
its closure; in an Alexandrov space the closure of a union is the union of the closures, so the
least upper bound lies below some term, hence below the next term too, a contradiction. Therefore
every nonempty subset `s` has a maximal element `m`, and the smallest open set containing `m`
meets `s` only in `m` (by `T₀`). So `m` is isolated in `s`, and no nonempty subset is preperfect.

Main result: `TopologyByExample.AlexandrovDSpace.scatteredSpace_of_alexandrov_dSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.AlexandrovDSpace

variable {X : Type*} [TopologicalSpace X]

/-- Terms of a sequence increasing for the specialisation preorder lie below later terms. -/
theorem specLE_add {x : ℕ → X} (hx : ∀ n, SpecLE (x n) (x (n + 1))) (m k : ℕ) :
    SpecLE (x m) (x (m + k)) := by
  induction k with
  | zero => exact specLE_refl _
  | succ k ih =>
    rw [specLE_iff_specializes] at ih ⊢
    exact (hx (m + k) |> specLE_iff_specializes.mp).trans ih

/-- An Alexandrov-discrete $d$-space has no sequence strictly increasing for the specialisation
preorder. -/
theorem not_strictMono_spec [AlexandrovDiscrete X] [TopologyByExample.DSpace X] (x : ℕ → X)
    (hx : ∀ n, SpecLE (x n) (x (n + 1))) (hx' : ∀ n, ¬ SpecLE (x (n + 1)) (x n)) : False := by
  have hdir : DirectedOn SpecLE (Set.range x) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    refine ⟨x (max i j), ⟨_, rfl⟩, ?_, ?_⟩
    · have := specLE_add hx i (max i j - i)
      rwa [show i + (max i j - i) = max i j by omega] at this
    · have := specLE_add hx j (max i j - j)
      rwa [show j + (max i j - j) = max i j by omega] at this
  obtain ⟨s, hs, hcl⟩ := TopologyByExample.DSpace.exists_lub_and_mem_closure (Set.range x)
    (Set.range_nonempty x) hdir
  rw [← Set.iUnion_singleton_eq_range, closure_iUnion, Set.mem_iUnion] at hcl
  obtain ⟨n, hn⟩ := hcl
  have h1 : SpecLE (x (n + 1)) s := hs.1 _ ⟨n + 1, rfl⟩
  have h2 : SpecLE s (x n) := hn
  rw [specLE_iff_specializes] at h1 h2
  exact hx' n (specLE_iff_specializes.mpr (h2.trans h1))

/-- In an Alexandrov-discrete $d$-space every nonempty set has a maximal element for the
specialisation preorder. -/
theorem exists_maximal [AlexandrovDiscrete X] [TopologyByExample.DSpace X] {s : Set X}
    (hs : s.Nonempty) : ∃ m ∈ s, ∀ y ∈ s, SpecLE m y → y = m := by
  have : T0Space X := TopologyByExample.DSpace.t0
  by_contra hcon
  push Not at hcon
  have step : ∀ a : s, ∃ b : s, SpecLE (a : X) b ∧ ¬ SpecLE (b : X) a := by
    intro a
    obtain ⟨y, hy, hay, hya⟩ := hcon a a.property
    refine ⟨⟨y, hy⟩, hay, fun h ↦ hya ?_⟩
    rw [specLE_iff_specializes] at hay h
    exact (h.antisymm hay).eq.symm
  choose f hf1 hf2 using step
  let x : ℕ → X := fun n ↦ (f^[n] ⟨hs.some, hs.some_mem⟩ : s)
  have he : ∀ n, x (n + 1) = f (f^[n] ⟨hs.some, hs.some_mem⟩) := fun n ↦ by
    simp only [x, Function.iterate_succ_apply']
  exact not_strictMono_spec x (fun n ↦ by rw [he]; exact hf1 _) (fun n ↦ by rw [he]; exact hf2 _)

/-- An Alexandrov-discrete $d$-space is scattered. -/
theorem scatteredSpace_of_alexandrov_dSpace [AlexandrovDiscrete X] [TopologyByExample.DSpace X] :
    TopologyByExample.ScatteredSpace X where
  eq_empty_of_preperfect s hs := by
    have : T0Space X := TopologyByExample.DSpace.t0
    by_contra hne
    obtain ⟨m, hm, hmax⟩ := exists_maximal (Set.ne_empty_iff_nonempty.mp hne)
    obtain ⟨y, ⟨hyU, hys⟩, hym⟩ := accPt_iff_nhds.mp (hs m hm) (nhdsKer {m})
      (isOpen_nhdsKer.mem_nhds (subset_nhdsKer rfl))
    exact hym (hmax y hys (specLE_iff_specializes.mpr (mem_nhdsKer_singleton.mp hyU)))

end TopologyByExample.AlexandrovDSpace

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.AlexandrovGroup
section _Consolidated_003

/-!
# Alexandrov-discrete topological groups are extremally disconnected

In any Alexandrov-discrete topological group `G`, the intersection `H` of all open neighbourhoods
of `1` is an open subgroup of `G`, hence clopen. Every open set is a union of left cosets of `H`,
so every open set is also closed; in particular, the closure of every open set is open, so `G` is
extremally disconnected.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-- In an Alexandrov-discrete topological group, every open set is closed. -/
theorem isClosed_of_isOpen_of_alexandrovDiscrete_isTopologicalGroup
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [AlexandrovDiscrete G]
    {U : Set G} (hUo : IsOpen U) : IsClosed U := by
  let H : Set G := ⋂₀ {V : Set G | IsOpen V ∧ (1 : G) ∈ V}
  have hHo : IsOpen H := isOpen_sInter fun _ h ↦ h.1
  have h1H : (1 : G) ∈ H := mem_sInter.mpr fun _ h ↦ h.2
  have hHsub : ∀ V : Set G, IsOpen V → (1 : G) ∈ V → H ⊆ V := fun V hVo h1V ↦
    sInter_subset_of_mem ⟨hVo, h1V⟩
  have hHinv : ∀ x ∈ H, x⁻¹ ∈ H := by
    intro x hx
    have hV : IsOpen (Inv.inv ⁻¹' H) := hHo.preimage continuous_inv
    have h1V : (1 : G) ∈ Inv.inv ⁻¹' H := by simpa using h1H
    exact hHsub _ hV h1V hx
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro g hg
  let C : Set G := (fun x ↦ g⁻¹ * x) ⁻¹' H
  have hCo : IsOpen C := hHo.preimage (continuous_const.mul continuous_id)
  have hgC : g ∈ C := by simpa [C] using h1H
  refine mem_of_superset (hCo.mem_nhds hgC) fun y hy hyU ↦ ?_
  have hU'o : IsOpen ((fun x ↦ y * x) ⁻¹' U) := hUo.preimage (continuous_const.mul continuous_id)
  have h1U' : (1 : G) ∈ (fun x ↦ y * x) ⁻¹' U := by simpa using hyU
  have hinv_mem : y⁻¹ * g ∈ H := by
    have h1 : (g⁻¹ * y)⁻¹ ∈ H := hHinv _ hy
    simpa [mul_inv_rev] using h1
  have hgU : y * (y⁻¹ * g) ∈ U := hHsub _ hU'o h1U' hinv_mem
  simp only [mul_inv_cancel_left] at hgU
  exact hg hgU

/-- Every Alexandrov-discrete topological group is extremally disconnected. -/
theorem extremallyDisconnected_of_alexandrovDiscrete_isTopologicalGroup
    {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [AlexandrovDiscrete G] :
    ExtremallyDisconnected G where
  open_closure U hUo := by
    rw [(isClosed_of_isOpen_of_alexandrovDiscrete_isTopologicalGroup hUo).closure_eq]
    exact hUo

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.AlexandrovLocallyArcConnected
section _Consolidated_004

/-!
# Arc connected Alexandrov spaces are locally arc connected

In an Alexandrov space every point `x` has a smallest open neighbourhood `V`, and a map from
`[0, 1]` that takes values in `V` is continuous at any parameter where it takes the value `x`.
Let `y ≠ z` be points of `V` and let `γ` be an arc from `y` to `z`. If `γ` stays in `V` there is
nothing to do. Otherwise, starting from `y`, follow `γ` until just before the first parameter at
which it leaves `V` or reaches `x`, reparametrised over `[0, 1)`, and then jump to `x`; this is an
arc from `y` to `x` inside `V`. Doing the same from `z` along the reversed arc gives an arc from
`z` to `x`, and the two arcs meet only at `x` because they follow `γ` on parameters before and
after a parameter where `γ` is outside `V`. Their concatenation is an arc from `y` to `z` in `V`.

Main result: `TopologyByExample.locallyInjectivelyPathConnectedSpace_of_alexandrovDiscrete`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The concatenation of two arcs meeting only at their common endpoint is an arc. -/
theorem injective_trans {a b c : X} {p : Path a b} {q : Path b c} (hp : Function.Injective p)
    (hq : Function.Injective q) (hpq : ∀ s t, p s = q t → p s = b) :
    Function.Injective (p.trans q) := by
  intro s t h
  rw [Path.trans_apply, Path.trans_apply] at h
  split_ifs at h with hs ht ht
  · have := congrArg Subtype.val (hp h)
    simp only at this
    exact Subtype.ext (by linarith)
  · have hb := hpq _ _ h
    have := congrArg Subtype.val (hq (h.symm.trans (hb.trans q.source.symm)))
    simp only [Icc.coe_zero] at this
    linarith
  · have hb := hpq _ _ h.symm
    have := congrArg Subtype.val (hq (h.trans (hb.trans q.source.symm)))
    simp only [Icc.coe_zero] at this
    linarith
  · have := congrArg Subtype.val (hq h)
    simp only at this
    exact Subtype.ext (by linarith)

section Minimal

variable {x : X} {V : Set X} (hV : IsOpen V) (hxV : x ∈ V)
  (hVmin : ∀ O, IsOpen O → x ∈ O → V ⊆ O)
include hV hxV hVmin

/-- From a point `w ≠ x` of `V`, an arc leaving `V` yields an arc from `w` to `x` inside `V` that
follows the given arc before it first leaves `V`. -/
theorem exists_arc_to {w q : X} (γ : Path w q) (hγ : Function.Injective γ) (hw : w ∈ V)
    (hwx : w ≠ x) (t₀ : I) (ht₀ : γ t₀ ∉ V) :
    ∃ δ : Path w x, Function.Injective δ ∧ (∀ s, δ s ∈ V) ∧
      ∀ s, δ s ≠ x → ∃ t : I, t < t₀ ∧ δ s = γ t := by
  let E : Set I := γ ⁻¹' Vᶜ ∪ γ ⁻¹' {x}
  have hEc : IsClosed E :=
    (hV.isClosed_compl.preimage γ.continuous).union
      (subsingleton_singleton.preimage hγ).isClosed
  obtain ⟨α, hαE, hαmin⟩ := hEc.isCompact.exists_isLeast ⟨t₀, Or.inl ht₀⟩
  have hαt₀ : α ≤ t₀ := hαmin (Or.inl ht₀)
  have h0E : (0 : I) ∉ E := by
    rintro (h | h)
    · exact h (by simpa using hw)
    · exact hwx (by simpa using h)
  have hαpos : (0 : ℝ) < α := by
    rcases (unitInterval.nonneg α).lt_or_eq with h | h
    · exact h
    · exact (h0E (by convert hαE; exact Subtype.ext h)).elim
  have hgood : ∀ t : I, t < α → γ t ∈ V ∧ γ t ≠ x := by
    intro t ht
    have htE : t ∉ E := fun h ↦ (lt_irrefl _ (ht.trans_le (hαmin h)))
    simp only [E, mem_union, mem_preimage, mem_compl_iff, mem_singleton_iff, not_or,
      not_not] at htE
    exact htE
  have hmem : ∀ s : I, (α : ℝ) * s ∈ Icc (0 : ℝ) 1 := fun s ↦
    ⟨mul_nonneg (unitInterval.nonneg α) (unitInterval.nonneg s),
      by nlinarith [unitInterval.le_one α, unitInterval.nonneg s, unitInterval.le_one s,
        unitInterval.nonneg α]⟩
  have hlt : ∀ s : I, (s : ℝ) < 1 → (⟨(α : ℝ) * s, hmem s⟩ : I) < α := by
    intro s hs
    change (α : ℝ) * s < α
    nlinarith
  classical
  let f : I → X := fun s ↦ if (s : ℝ) < 1 then γ ⟨(α : ℝ) * s, hmem s⟩ else x
  have hfV : ∀ s, f s ∈ V := by
    intro s
    by_cases hs : (s : ℝ) < 1
    · simp only [f, hs, ite_true]
      exact (hgood _ (hlt s hs)).1
    · simp only [f, hs, ite_false]
      exact hxV
  have hfcont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro s
    by_cases hs : (s : ℝ) < 1
    · have hev : f =ᶠ[𝓝 s] fun s ↦ γ.extend ((α : ℝ) * s) := by
        filter_upwards [(isOpen_lt continuous_subtypeVal continuous_const).mem_nhds hs]
          with s' hs'
        simp only [f, hs', ite_true]
        exact (γ.extend_extends' ⟨_, hmem s'⟩).symm
      refine ContinuousAt.congr ?_ hev.symm
      exact (γ.continuous_extend.comp (continuous_const.mul continuous_subtypeVal)).continuousAt
    · have hfs : f s = x := by simp only [f, hs, ite_false]
      rw [ContinuousAt, hfs, tendsto_nhds]
      exact fun O hO hxO ↦ Eventually.of_forall fun s' ↦ hVmin O hO hxO (hfV s')
  let δ : Path w x :=
    { toFun := f
      continuous_toFun := hfcont
      source' := by
        have : ((0 : I) : ℝ) < 1 := by simp
        simp only [f, this, ite_true]
        convert γ.source using 2
        exact Subtype.ext (by simp)
      target' := by simp [f] }
  refine ⟨δ, ?_, hfV, ?_⟩
  · intro s t h
    change f s = f t at h
    by_cases hs : (s : ℝ) < 1 <;> by_cases ht : (t : ℝ) < 1
    · simp only [f, hs, ht, ite_true] at h
      have := congrArg Subtype.val (hγ h)
      simp only at this
      exact Subtype.ext (mul_left_cancel₀ hαpos.ne' this)
    · simp only [f, hs, ht, ite_true, ite_false] at h
      exact ((hgood _ (hlt s hs)).2 h).elim
    · simp only [f, hs, ht, ite_true, ite_false] at h
      exact ((hgood _ (hlt t ht)).2 h.symm).elim
    · exact Subtype.ext ((le_antisymm (unitInterval.le_one s) (not_lt.1 hs)).trans
        (le_antisymm (unitInterval.le_one t) (not_lt.1 ht)).symm)
  · intro s hs
    change f s ≠ x at hs
    by_cases hs1 : (s : ℝ) < 1
    · refine ⟨_, (hlt s hs1).trans_le hαt₀, ?_⟩
      change f s = _
      simp only [f, hs1, ite_true]
    · simp only [f, hs1, ite_false] at hs
      exact (hs rfl).elim

/-- The minimal neighbourhood is arc connected. -/
theorem injectivelyPathConnectedSpace_of_minimal
    [InjectivelyPathConnectedSpace X] : InjectivelyPathConnectedSpace V := by
  refine ⟨fun y z hyz ↦ ?_⟩
  have hyz' : (y : X) ≠ z := fun h ↦ hyz (Subtype.ext h)
  obtain ⟨γ, hγ⟩ := InjectivelyPathConnectedSpace.exists_injective_path (y : X) z hyz'
  suffices h : ∃ p : Path (y : X) z, Function.Injective p ∧ ∀ s, p s ∈ V by
    obtain ⟨p, hp, hpV⟩ := h
    refine ⟨⟨⟨fun s ↦ ⟨p s, hpV s⟩, p.continuous.subtype_mk _⟩, Subtype.ext p.source,
      Subtype.ext p.target⟩, fun s t h ↦ hp (congrArg Subtype.val h)⟩
  by_cases hin : ∀ t, γ t ∈ V
  · exact ⟨γ, hγ, hin⟩
  push Not at hin
  obtain ⟨t₀, ht₀⟩ := hin
  have hγs : Function.Injective γ.symm := hγ.comp unitInterval.symm_bijective.injective
  have ht₀' : γ.symm (σ t₀) ∉ V := by simpa using ht₀
  by_cases hyx : (y : X) = x
  · have hzx : (z : X) ≠ x := fun h ↦ hyz' (hyx.trans h.symm)
    obtain ⟨δ, hδ, hδV, -⟩ := exists_arc_to hV hxV hVmin γ.symm hγs z.property hzx (σ t₀) ht₀'
    exact ⟨δ.symm.cast hyx rfl, hδ.comp unitInterval.symm_bijective.injective,
      fun s ↦ hδV _⟩
  by_cases hzx : (z : X) = x
  · obtain ⟨δ, hδ, hδV, -⟩ := exists_arc_to hV hxV hVmin γ hγ y.property hyx t₀ ht₀
    exact ⟨δ.cast rfl hzx, hδ, hδV⟩
  obtain ⟨δ₁, hδ₁, hδ₁V, hδ₁γ⟩ := exists_arc_to hV hxV hVmin γ hγ y.property hyx t₀ ht₀
  obtain ⟨δ₂, hδ₂, hδ₂V, hδ₂γ⟩ :=
    exists_arc_to hV hxV hVmin γ.symm hγs z.property hzx (σ t₀) ht₀'
  refine ⟨δ₁.trans δ₂.symm, injective_trans hδ₁ (hδ₂.comp
    unitInterval.symm_bijective.injective) ?_, fun s ↦ ?_⟩
  · intro s t h
    by_contra hne
    obtain ⟨t₁, ht₁, h₁⟩ := hδ₁γ s hne
    have hne₂ : δ₂ (σ t) ≠ x := fun h' ↦ hne (h.trans (by simpa using h'))
    obtain ⟨t₂, ht₂, h₂⟩ := hδ₂γ (σ t) hne₂
    have heq : γ t₁ = γ (σ t₂) := by
      rw [← h₁, h]
      simpa using h₂
    have := hγ heq
    subst this
    have h3 : (σ t₂ : ℝ) < t₀ := ht₁
    have h4 : (t₂ : ℝ) < σ t₀ := ht₂
    simp only [coe_symm_eq] at h3 h4
    linarith
  · rw [Path.trans_apply]
    split_ifs
    · exact hδ₁V _
    · exact hδ₂V _

end Minimal

/-- An arc connected Alexandrov space is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_of_alexandrovDiscrete [AlexandrovDiscrete X]
    [InjectivelyPathConnectedSpace X] : LocallyInjectivelyPathConnectedSpace X where
  exists_open x U hU hxU := by
    have hmin : ∀ O, IsOpen O → x ∈ O → nhdsKer {x} ⊆ O := fun O hO hxO ↦
      nhdsKer_singleton_subset_iff_mem_nhds.2 (hO.mem_nhds hxO)
    exact ⟨nhdsKer {x}, isOpen_nhdsKer, subset_nhdsKer (mem_singleton x), hmin U hU hxU,
      injectivelyPathConnectedSpace_of_minimal isOpen_nhdsKer (subset_nhdsKer
          (mem_singleton x)) hmin⟩

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.AlexandrovSpaces
section _Consolidated_005

/-!
# Alexandrov spaces and the upper and lower set topologies of partial orders

Lemmas shared by the spaces whose topology is the upper set (or lower set) topology of a partial
order (the divisor topology, the Khalimsky line, the pseudocircle and the poset with two zeros),
and two facts about Alexandrov spaces in general: when a generated topology is Alexandrov, and why
a second countable one is countable.

* `TopologyByExample.scatteredSpace_of_wellFoundedLT_of_isOpen_Iic`: a space carrying a partial
  order in which every nonempty set has a minimal element, and in which every closed initial ray
  `Set.Iic a` is open, is scattered (the linear case is
  `TopologyByExample.scatteredSpace_of_isOpen_Iic`).
* `Topology.IsLowerSet.scatteredSpace`, `Topology.IsUpperSet.scatteredSpace`: its two instances,
  for the lower set topology of a well-founded partial order and for the upper set topology of a
  partial order with no infinite strictly increasing sequence.
* `Topology.IsUpperSet.t0Space`: the upper set topology of a partial order is T₀.
* `TopologyByExample.alexandrovDiscrete_generateFrom`: a topology generated by a family of sets of
  which each point lies in finitely many is Alexandrov.
* `TopologyByExample.countable_of_alexandrovDiscrete_of_secondCountableTopology`: a second
  countable Alexandrov T₀ space is countable, since the smallest neighbourhood of each point
  belongs to every base.
* `Topology.IsUpperSet.finite_of_isCompact`, `Topology.IsLowerSet.finite_of_isCompact`: if every
  point has a finite smallest neighbourhood, every compact set is finite.

## Tags

upper set topology, lower set topology, Alexandrov topology, scattered space, second countable

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A space carrying a partial order in which every nonempty set has a minimal element, and in
which every closed initial ray `Iic a` is open, is scattered: a minimal element `a` of a nonempty
set is isolated in it, since `Iic a` meets the set in `a` alone. -/
theorem scatteredSpace_of_wellFoundedLT_of_isOpen_Iic [PartialOrder X] [WellFoundedLT X]
    (h : ∀ a : X, IsOpen (Iic a)) : ScatteredSpace X := by
  refine scatteredSpace_iff_exists_isolated.2 fun s hs ↦ ?_
  obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min s hs
  exact ⟨a, ha, Iic a, (h a).mem_nhds le_rfl, fun x hx ↦ eq_of_le_of_not_lt hx.1 (hmin x hx.2)⟩

open TopologicalSpace in
/-- A topology generated by a family `g` of sets such that each point lies in only finitely many
members of `g` is Alexandrov: the neighbourhood filter of a point is generated by the intersection
of the finitely many members containing it. -/
theorem alexandrovDiscrete_generateFrom {α : Type*} {g : Set (Set α)}
    (h : ∀ a, {s | a ∈ s ∧ s ∈ g}.Finite) : @AlexandrovDiscrete α (generateFrom g) := by
  let _ : TopologicalSpace α := generateFrom g
  have hn (a : α) : 𝓝 a = 𝓟 (⋂ s ∈ {s | a ∈ s ∧ s ∈ g}, s) := by
    rw [nhds_generateFrom]
    exact iInf_principal_finite (h a) id
  refine ⟨fun S hS ↦ isOpen_iff_mem_nhds.2 fun a ha ↦ ?_⟩
  rw [hn, mem_principal]
  refine subset_sInter fun s hsS ↦ ?_
  have := (hS s hsS).mem_nhds (ha s hsS)
  rwa [hn, mem_principal] at this

/-! ### Alexandrov spaces -/

open TopologicalSpace in
/-- A second countable Alexandrov T₀ space is countable: the smallest neighbourhood of each point
belongs to every base, and distinct points have distinct smallest neighbourhoods. -/
theorem countable_of_alexandrovDiscrete_of_secondCountableTopology [T0Space X]
    [AlexandrovDiscrete X] [SecondCountableTopology X] : Countable X := by
  have hB := isBasis_countableBasis X
  have hmem : ∀ x : X, nhdsKer {x} ∈ countableBasis X := fun x ↦ by
    obtain ⟨b, hb, hxb, hbsub⟩ :=
      hB.exists_subset_of_mem_open (subset_nhdsKer (mem_singleton x)) isOpen_nhdsKer
    have hsub : nhdsKer {x} ⊆ b :=
      nhdsKer_singleton_subset_iff_mem_nhds.2 ((hB.isOpen hb).mem_nhds hxb)
    rwa [← subset_antisymm hbsub hsub]
  have : Countable (countableBasis X) := (countable_countableBasis X).to_subtype
  refine Function.Injective.countable
    (f := fun x ↦ (⟨nhdsKer {x}, hmem x⟩ : countableBasis X)) fun x y hxy ↦ ?_
  have hker : nhdsKer {x} = nhdsKer {y} := congrArg Subtype.val hxy
  refine Inseparable.eq ?_
  change 𝓝 x = 𝓝 y
  rw [← principal_nhdsKer_singleton, ← principal_nhdsKer_singleton, hker]

end TopologyByExample

namespace Topology.IsLowerSet

variable {α : Type*} [TopologicalSpace α] [PartialOrder α] [Topology.IsLowerSet α]

/-- The lower set topology of a well-founded partial order is scattered: a minimal element of a
nonempty set is isolated in it. -/
theorem scatteredSpace [WellFoundedLT α] : TopologyByExample.ScatteredSpace α :=
  TopologyByExample.scatteredSpace_of_wellFoundedLT_of_isOpen_Iic fun a ↦
    isOpen_iff_isLowerSet.2 (_root_.IsLowerSet.Iic a)

/-- In the lower set topology, if every closed initial ray `Iic a` (the smallest neighbourhood of
`a`) is finite, then every compact set is finite: it is covered by finitely many of these rays. -/
theorem finite_of_isCompact (hfin : ∀ a : α, (Iic a).Finite) {s : Set α} (hs : IsCompact s) :
    s.Finite := by
  obtain ⟨t, ht⟩ := hs.elim_finite_subcover (fun a : s ↦ Iic (a : α))
    (fun _ ↦ isOpen_iff_isLowerSet.2 (_root_.IsLowerSet.Iic _))
    (fun a ha ↦ mem_iUnion.2 ⟨⟨a, ha⟩, le_rfl⟩)
  exact (t.finite_toSet.biUnion fun i _ ↦ hfin i).subset fun x hx ↦ by simpa using ht hx

end Topology.IsLowerSet

namespace Topology.IsUpperSet

variable {α : Type*} [TopologicalSpace α] [PartialOrder α] [Topology.IsUpperSet α]

/-- The upper set topology of a partial order with no infinite strictly increasing sequence is
scattered: a maximal element of a nonempty set is isolated in it. This is the lower set case for
the reversed order. -/
theorem scatteredSpace [WellFoundedGT α] : TopologyByExample.ScatteredSpace α :=
  have : TopologyByExample.ScatteredSpace αᵒᵈ := Topology.IsLowerSet.scatteredSpace
  this

/-- The upper set topology of a partial order is T₀: the specialization order is the reversed
order, so inseparable points are equal. -/
instance (priority := 100) t0Space : T0Space α :=
  ⟨fun _ _ h ↦ le_antisymm (specializes_iff_le.1 h.specializes')
    (specializes_iff_le.1 h.specializes)⟩

/-- In the upper set topology, if every closed final ray `Ici a` (the smallest neighbourhood of
`a`) is finite, then every compact set is finite. -/
theorem finite_of_isCompact (hfin : ∀ a : α, (Ici a).Finite) {s : Set α} (hs : IsCompact s) :
    s.Finite :=
  Topology.IsLowerSet.finite_of_isCompact (α := αᵒᵈ) hfin hs

end Topology.IsUpperSet

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.CompactUltrafilterNotSober
section _Consolidated_006

/-!
# A biconnected, not locally connected, non-sober space

The witness is `CompactUltrafilterDoubledCantor`, which the library shows to be biconnected and
not locally connected. Every open set meeting the copy of `ℕ` meets it in a member of the free
ultrafilter, so any two such open sets meet inside the copy of `ℕ`: that copy is preirreducible,
and its closure is an irreducible closed set with more than one point. In a T₁ space the closure
of a point is the point itself, so this closure has no generic point.

The results are in the namespace `TopologyByExample.CompactUltrafilterNotSober`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CompactUltrafilterNotSober

open CompactUltrafilterDoubledCantor

/-- The copy of `ℕ` in `CompactUltrafilterDoubledCantor` is preirreducible. -/
theorem isPreirreducible_range_nat :
    IsPreirreducible (range nat : Set CompactUltrafilterDoubledCantor) := by
  rintro u v hu hv ⟨-, ⟨m, rfl⟩, hmu⟩ ⟨-, ⟨k, rfl⟩, hkv⟩
  obtain ⟨n, hnu, hnv⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hu.1 ⟨m, hmu⟩) (hv.1 ⟨k, hkv⟩))
  exact ⟨nat n, ⟨n, rfl⟩, hnu, hnv⟩

/-- `CompactUltrafilterDoubledCantor` is not quasi-sober. -/
theorem not_quasiSober : ¬ QuasiSober CompactUltrafilterDoubledCantor := by
  intro hqs
  have hirr : IsIrreducible (closure (range nat : Set CompactUltrafilterDoubledCantor)) :=
    (IsIrreducible.closure ⟨⟨nat 0, 0, rfl⟩, isPreirreducible_range_nat⟩)
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr isClosed_closure
  have hclosure : closure ({x} : Set CompactUltrafilterDoubledCantor) = {x} :=
    isClosed_singleton.closure_eq
  have h0 : nat 0 ∈ ({x} : Set CompactUltrafilterDoubledCantor) := by
    rw [← hclosure, hx.def]; exact subset_closure ⟨0, rfl⟩
  have h1 : nat 1 ∈ ({x} : Set CompactUltrafilterDoubledCantor) := by
    rw [← hclosure, hx.def]; exact subset_closure ⟨1, rfl⟩
  have : nat 0 = nat 1 := (mem_singleton_iff.1 h0).trans (mem_singleton_iff.1 h1).symm
  cases this

end TopologyByExample.CompactUltrafilterNotSober

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.CompletelyNormalDSpaceSober
section _Consolidated_007

/-!
# Completely normal $d$-spaces are sober

In a completely normal space two points incomparable in the specialisation order have disjoint
neighbourhoods, since their singletons are separated. So every irreducible closed set is a chain
for the specialisation order, in particular directed. In a $d$-space it then has a least upper
bound lying in its closure, that is, in the set itself, and this point is a generic point of the
set. Hence a completely normal $d$-space is sober, and sober spaces are well-filtered.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompletelyNormalDSpaceSober

variable {X : Type*} [TopologicalSpace X]

/-- In a completely normal space, any two points of a preirreducible set are comparable in the
specialisation order. -/
theorem specLE_total_of_isPreirreducible [CompletelyNormalSpace X] {S : Set X}
    (hS : IsPreirreducible S) {x y : X} (hx : x ∈ S) (hy : y ∈ S) :
    SpecLE x y ∨ SpecLE y x := by
  by_contra! h
  obtain ⟨hxy, hyx⟩ := h
  have h1 : Disjoint (closure ({y} : Set X)) {x} := disjoint_singleton_right.2 hxy
  have h2 : Disjoint ({y} : Set X) (closure {x}) := disjoint_singleton_left.2 hyx
  have hd := completely_normal h1 h2
  rw [nhdsSet_singleton, nhdsSet_singleton] at hd
  obtain ⟨U, hU, V, hV, hUV⟩ := (Filter.disjoint_iff).1 hd
  obtain ⟨U', hU'U, hU'o, hyU'⟩ := mem_nhds_iff.1 hU
  obtain ⟨V', hV'V, hV'o, hxV'⟩ := mem_nhds_iff.1 hV
  obtain ⟨z, hzS, hzU, hzV⟩ := hS U' V' hU'o hV'o ⟨y, hy, hyU'⟩ ⟨x, hx, hxV'⟩
  exact hUV.le_bot ⟨hU'U hzU, hV'V hzV⟩

/-- A completely normal $d$-space is sober. -/
theorem soberSpace_of_completelyNormal_dSpace [CompletelyNormalSpace X] [h : DSpace X] :
    SoberSpace X := by
  have := h.t0
  refine { sober := fun {S} hS hSc => ?_ }
  have hdir : DirectedOn SpecLE S := fun x hx y hy => by
    rcases specLE_total_of_isPreirreducible hS.2 hx hy with hxy | hyx
    · exact ⟨y, hy, hxy, specLE_refl y⟩
    · exact ⟨x, hx, specLE_refl x, hyx⟩
  obtain ⟨s, hs, hsc⟩ := h.exists_lub_and_mem_closure S hS.1 hdir
  rw [hSc.closure_eq] at hsc
  refine ⟨s, ?_⟩
  refine (hSc.closure_subset_iff.2 (singleton_subset_iff.2 hsc)).antisymm fun x hx => ?_
  exact hs.1 x hx

end TopologyByExample.CompletelyNormalDSpaceSober

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.CompletelyNormalNoetherianRadial
section _Consolidated_008

/-!
# Completely normal Noetherian spaces are radial

Let `x` lie in the closure of `A`. Closed sets satisfy the descending chain condition, so among
the closures of the sets `A ∩ U`, for open neighbourhoods `U` of `x`, there is a minimal one,
`closure (A ∩ U₀)`; then `B = A ∩ U₀` lies in the closure of `A ∩ U` for every open neighbourhood
`U` of `x`. If some `b ∈ B` has `x` in the closure of `{b}`, the one-point set `{b}` converges to
`x`. Otherwise complete normality, applied to the separated sets `{b}` and `{x}`, puts every
`b ∈ B` in the closure of `{x}`, and then, applied to two points of `B`, shows that the closures
of the points of `B` form a chain. That chain is well-ordered by inclusion, again by the
descending chain condition; one point of `B` for each closure, ordered by the closures, is a
well-ordered subset of `A` converging to `x`.

The declarations are in the namespace `TopologyByExample.CompletelyNormalNoetherianRadial`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompletelyNormalNoetherianRadial

variable {X : Type*} [TopologicalSpace X]

/-- In a Noetherian space, a nonempty set of points whose closures form a chain, meeting every
open neighbourhood of `x`, contains a well-ordered subset converging to `x`. -/
theorem exists_wellOrdered_tendsto_of_chain [NoetherianSpace X] {B : Set X} {x : X}
    (hne : B.Nonempty) (hchain : ∀ b ∈ B, ∀ b' ∈ B, b ∈ closure {b'} ∨ b' ∈ closure {b})
    (hmeet : ∀ U, IsOpen U → x ∈ U → (U ∩ B).Nonempty) :
    ∃ (S : Set X) (_ : Nonempty S) (_ : LinearOrder S) (_ : WellFoundedLT S),
      S ⊆ B ∧ Tendsto (Subtype.val : S → X) atTop (𝓝 x) := by
  classical
  have hwfc : WellFoundedLT (Closeds X) :=
    ((noetherianSpace_tfae X).out 1 2).mp ‹NoetherianSpace X›
  have hwf : WellFounded ((· < ·) : Closeds X → Closeds X → Prop) := wellFounded_lt
  let c : X → Closeds X := fun b ↦ ⟨closure {b}, isClosed_closure⟩
  let rep : Closeds X → X := fun C ↦ if h : ∃ b ∈ B, c b = C then h.choose else x
  have hrep : ∀ b ∈ B, rep (c b) ∈ B ∧ c (rep (c b)) = c b := by
    intro b hb
    have h : ∃ b' ∈ B, c b' = c b := ⟨b, hb, rfl⟩
    simp only [rep, h, ↓reduceDIte]
    exact h.choose_spec
  let S : Set X := rep '' (c '' B)
  have hSB : S ⊆ B := by
    rintro _ ⟨_, ⟨b, hb, rfl⟩, rfl⟩
    exact (hrep b hb).1
  have hSrep : ∀ s ∈ S, rep (c s) = s := by
    rintro _ ⟨_, ⟨b, hb, rfl⟩, rfl⟩
    rw [(hrep b hb).2]
  have hcinj : ∀ s ∈ S, ∀ s' ∈ S, c s = c s' → s = s' := fun s hs s' hs' h ↦ by
    rw [← hSrep s hs, ← hSrep s' hs', h]
  have hcle : ∀ b ∈ B, ∀ b' ∈ B, c b ≤ c b' ∨ c b' ≤ c b := by
    intro b hb b' hb'
    rcases hchain b hb b' hb' with h | h
    · left
      change closure {b} ⊆ closure {b'}
      exact closure_minimal (singleton_subset_iff.2 h) isClosed_closure
    · right
      change closure {b'} ⊆ closure {b}
      exact closure_minimal (singleton_subset_iff.2 h) isClosed_closure
  let g : S → Ordinal := fun s ↦ WellFounded.rank (· < ·) (c s)
  have hglt : ∀ s s' : S, c s < c s' → g s < g s' := fun s s' h ↦ WellFounded.rank_lt_of_rel h
  have hgle : ∀ s s' : S, g s ≤ g s' → c s ≤ c s' := by
    intro s s' h
    rcases hcle s (hSB s.property) s' (hSB s'.property) with h' | h'
    · exact h'
    · rcases h'.lt_or_eq with h'' | h''
      · exact absurd (hglt s' s h'') (not_lt.2 h)
      · exact h''.ge
  have hginj : Function.Injective g := by
    intro s s' h
    exact Subtype.ext (hcinj s s.property s' s'.property
      (le_antisymm (hgle s s' h.le) (hgle s' s h.ge)))
  let lo : LinearOrder S := LinearOrder.lift' g hginj
  obtain ⟨b₀, hb₀⟩ := hne
  have hS0 : Nonempty S := ⟨⟨rep (c b₀), c b₀, ⟨b₀, hb₀, rfl⟩, rfl⟩⟩
  refine ⟨S, hS0, lo, ?_, hSB, ?_⟩
  · exact (InvImage.wf g Ordinal.lt_wf).mono fun a b h ↦ by
      have h' := lt_iff_le_not_ge.1 h
      exact lt_of_le_not_ge h'.1 h'.2
  rw [(nhds_basis_opens x).tendsto_right_iff]
  rintro U ⟨hxU, hUo⟩
  obtain ⟨b, hbU, hbB⟩ := hmeet U hUo hxU
  let s : S := ⟨rep (c b), c b, ⟨b, hbB, rfl⟩, rfl⟩
  have hbs : b ∈ closure {(s : X)} := by
    have h : closure {(s : X)} = closure {b} :=
      congrArg (fun C : Closeds X ↦ (C : Set X)) (hrep b hbB).2
    rw [h]
    exact subset_closure rfl
  rw [eventually_atTop]
  refine ⟨s, fun s' hs' ↦ ?_⟩
  have hcs : c s ≤ c s' := hgle s s' hs'
  have hbs' : b ∈ closure {(s' : X)} := (hcs : closure {(s : X)} ⊆ closure {(s' : X)}) hbs
  obtain ⟨y, hyU, rfl⟩ := mem_closure_iff.1 hbs' U hUo hbU
  exact hyU

/-- Every completely normal Noetherian space is radial. -/
theorem radialSpace_of_completelyNormal_of_noetherian [CompletelyNormalSpace X]
    [NoetherianSpace X] : RadialSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  have hwfc : WellFoundedLT (Closeds X) :=
    ((noetherianSpace_tfae X).out 1 2).mp ‹NoetherianSpace X›
  let F : Set (Closeds X) :=
    {C | ∃ U, IsOpen U ∧ x ∈ U ∧ (C : Set X) = closure (A ∩ U)}
  have hFne : F.Nonempty := ⟨⟨closure (A ∩ univ), isClosed_closure⟩, univ, isOpen_univ,
    mem_univ x, rfl⟩
  obtain ⟨Z, ⟨U₀, hU₀o, hxU₀, hZ⟩, hZmin⟩ := (wellFounded_lt (α := Closeds X)).has_min F hFne
  set B := A ∩ U₀ with hBdef
  have hkey : ∀ U, IsOpen U → x ∈ U → B ⊆ closure (A ∩ U) := by
    intro U hUo hxU
    let C : Closeds X := ⟨closure (A ∩ (U ∩ U₀)), isClosed_closure⟩
    have hCF : C ∈ F := ⟨U ∩ U₀, hUo.inter hU₀o, ⟨hxU, hxU₀⟩, rfl⟩
    have hCZ : C ≤ Z := by
      change closure (A ∩ (U ∩ U₀)) ⊆ (Z : Set X)
      rw [hZ]
      exact closure_mono (inter_subset_inter_right _ inter_subset_right)
    have hCZ' : C = Z := by
      by_contra hne
      exact hZmin C hCF (lt_of_le_of_ne hCZ hne)
    intro b hb
    have hbZ : b ∈ (Z : Set X) := by rw [hZ]; exact subset_closure hb
    rw [← hCZ'] at hbZ
    exact closure_mono (inter_subset_inter_right _ inter_subset_left) hbZ
  have hmeetB : ∀ U, IsOpen U → x ∈ U → (U ∩ B).Nonempty := by
    intro U hUo hxU
    obtain ⟨y, hyU₀, hyA⟩ := mem_closure_iff.1 hx (U ∩ U₀) (hUo.inter hU₀o) ⟨hxU, hxU₀⟩
    exact ⟨y, hyU₀.1, hyA, hyU₀.2⟩
  -- Two points neither of which is in the closure of the other have disjoint neighbourhoods.
  have hsep : ∀ a b : X, a ∉ closure {b} → b ∉ closure {a} →
      ∃ s ∈ 𝓝 a, ∃ t ∈ 𝓝 b, Disjoint s t := by
    intro a b hab hba
    have h := CompletelyNormalSpace.completely_normal (s := {a}) (t := {b})
      (disjoint_singleton_right.2 hba) (disjoint_singleton_left.2 hab)
    rw [nhdsSet_singleton, nhdsSet_singleton, Filter.disjoint_iff] at h
    exact h
  by_cases hcase : ∃ b ∈ B, x ∈ closure {b}
  · obtain ⟨b, hbB, hxb⟩ := hcase
    obtain ⟨S, h1, h2, h3, hSb, hS⟩ := exists_wellOrdered_tendsto_of_chain (B := {b}) (x := x)
      (singleton_nonempty b) (fun b₁ h₁ b₂ h₂ ↦ by
        rw [mem_singleton_iff] at h₁ h₂
        subst h₁ h₂
        exact Or.inl (subset_closure rfl))
      (fun U hUo hxU ↦ by
        obtain ⟨y, hyU, rfl⟩ := mem_closure_iff.1 hxb U hUo hxU
        exact ⟨y, hyU, rfl⟩)
    exact ⟨S, h1, h2, h3, hSb.trans (singleton_subset_iff.2 hbB.1), hS⟩
  · push Not at hcase
    have hBx : ∀ b ∈ B, b ∈ closure {x} := by
      intro b hb
      by_contra hbx
      obtain ⟨s, hs, t, ht, hst⟩ := hsep b x hbx (hcase b hb)
      obtain ⟨U, hUt, hUo, hxU⟩ := mem_nhds_iff.1 ht
      obtain ⟨y, hys, hyA⟩ := mem_closure_iff_nhds.1 (hkey U hUo hxU hb) s hs
      exact hst.ne_of_mem hys (hUt hyA.2) rfl
    have hchain : ∀ b ∈ B, ∀ b' ∈ B, b ∈ closure {b'} ∨ b' ∈ closure {b} := by
      intro b hb b' hb'
      by_contra! h
      obtain ⟨s, hs, t, ht, hst⟩ := hsep b b' h.1 h.2
      obtain ⟨_, hxs, rfl⟩ := mem_closure_iff_nhds.1 (hBx b hb) s hs
      obtain ⟨_, hxt, rfl⟩ := mem_closure_iff_nhds.1 (hBx b' hb') t ht
      exact hst.ne_of_mem hxs hxt rfl
    obtain ⟨S, h1, h2, h3, hSb, hS⟩ :=
      exists_wellOrdered_tendsto_of_chain
        (by obtain ⟨y, -, hy⟩ := hmeetB univ isOpen_univ (mem_univ x); exact ⟨y, hy⟩)
        hchain hmeetB
    exact ⟨S, h1, h2, h3, hSb.trans inter_subset_left, hS⟩

end TopologyByExample.CompletelyNormalNoetherianRadial

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.CountableScottBasis
section _Consolidated_009

/-!
# Countable bases for core-compact Scott spaces

Finite subsets of a countable space yield a countable family of interiors
of saturations. In a core-compact Scott space this family is a basis.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5139

open TopologyByExample

private theorem exists_upper_bound_finset {X : Type*} {r : X → X → Prop}
    (hr : ∀ {a b c}, r a b → r b c → r a c)
    {D : Set X} (hDne : D.Nonempty) (hDdir : DirectedOn r D)
    {ι : Type*} (s : Finset ι) (f : ι → X) (hf : ∀ i ∈ s, f i ∈ D) :
    ∃ d ∈ D, ∀ i ∈ s, r (f i) d := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    obtain ⟨d₀, hd₀⟩ := hDne
    exact ⟨d₀, hd₀, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
  | @insert a s _ ih =>
    obtain ⟨d₁, hd₁, h1⟩ := ih fun i hi ↦ hf i (Finset.mem_insert_of_mem hi)
    obtain ⟨d₂, hd₂, h12, ha2⟩ := hDdir d₁ hd₁ (f a) (hf a (Finset.mem_insert_self a s))
    refine ⟨d₂, hd₂, fun i hi ↦ ?_⟩
    rcases Finset.mem_insert.1 hi with rfl | his
    · exact ha2
    · exact hr (h1 i his) h12

/-- In a countable Scott space, whenever `V ≪ U` are open sets, there exists a finite subset
`F ⊆ U` whose saturation covers `V`. -/
public theorem exists_finset_saturation_of_wayBelowOpen {X : Type*} [TopologicalSpace X]
    [Countable X] [ScottTopologySpace X] {V U : Set X} (hU : IsOpen U)
    (hVU : WayBelowOpen V U) :
    ∃ F : Finset X, (F : Set X) ⊆ U ∧ V ⊆ saturation (F : Set X) := by
  classical
  by_cases hUne : U.Nonempty
  · by_contra hno
    push Not at hno
    have : Nonempty U := hUne.to_subtype
    obtain ⟨u, hu_surj⟩ := exists_surjective_nat U
    let F : ℕ → Finset X := fun n ↦ (Finset.range (n + 1)).image fun i ↦ (u i).val
    have hFU : ∀ n, (F n : Set X) ⊆ U := by
      intro n x hx
      simp only [F, Finset.coe_image, Finset.coe_range, mem_image, mem_Iio] at hx
      obtain ⟨i, _, rfl⟩ := hx
      exact (u i).property
    have hpick : ∀ n : ℕ, ∃ y ∈ V, y ∉ saturation (F n : Set X) := fun n ↦
      not_subset.mp (hno (F n) (hFU n))
    choose y hyV hyNot using hpick
    have hnot_le : ∀ {i k : ℕ}, i ≤ k → ¬ SpecLE (u i).val (y k) := by
      intro i k hik hle
      refine hyNot k (mem_saturation_iff.2 ⟨(u i).val, ?_, hle⟩)
      simp only [F, Finset.coe_image, Finset.coe_range, mem_image, mem_Iio]
      exact ⟨i, Nat.lt_succ_of_le hik, rfl⟩
    let E : ℕ → Set X := fun n ↦ { z : X | ∃ k : ℕ, n ≤ k ∧ SpecLE z (y k) }
    let W : ℕ → Set X := fun n ↦ U \ E n
    have hWmono : Monotone W := by
      intro m n hmn z hz
      exact ⟨hz.1, fun ⟨k, hnk, hzk⟩ ↦ hz.2 ⟨k, hmn.trans hnk, hzk⟩⟩
    have hWopen : ∀ n : ℕ, IsOpen (W n) := by
      intro n
      rw [ScottTopologySpace.isOpen_iff_isScottOpenSpec]
      refine ⟨isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ ?_, fun D hDne hDdir s hs hsW ↦ ?_⟩
      · exact ⟨isSaturated_iff_forall_specLE.1 hU.isSaturated a ha.1 b hab,
          fun ⟨k, hnk, hbk⟩ ↦ ha.2 ⟨k, hnk, hab.trans hbk⟩⟩
      · by_contra hempty
        rw [Set.not_nonempty_iff_eq_empty] at hempty
        have hUscott : IsScottOpenSpec U :=
          (ScottTopologySpace.isOpen_iff_isScottOpenSpec U).1 hU
        obtain ⟨d₀, hd₀D, hd₀U⟩ := hUscott.2 D hDne hDdir s hs hsW.1
        obtain ⟨j, hj⟩ := hu_surj ⟨d₀, hd₀U⟩
        have hdj : (u j).val = d₀ := congrArg Subtype.val hj
        have hEx : ∃ k : ℕ, n ≤ k ∧ ∀ d ∈ D, SpecLE d (y k) := by
          by_contra hall
          push Not at hall
          let I : Finset ℕ := (Finset.range j).filter fun k ↦ n ≤ k
          have hbad : ∀ k ∈ I, ∃ d ∈ D, ¬ SpecLE d (y k) := fun k hk ↦
            hall k (Finset.mem_filter.1 hk).2
          choose bad hbadD hbadNot using hbad
          let f : ↥I → X := fun k ↦ bad k.val k.property
          obtain ⟨d₁, hd₁D, hd₁bound⟩ :=
            exists_upper_bound_finset (fun h1 h2 ↦ h1.trans h2) hDne hDdir Finset.univ f
              fun k _ ↦ hbadD k.val k.property
          obtain ⟨d, hdD, hd₀d, hd₁d⟩ := hDdir d₀ hd₀D d₁ hd₁D
          have hdU : d ∈ U := isSaturated_iff_forall_specLE.1 hU.isSaturated d₀ hd₀U d hd₀d
          have hdNotW : d ∉ W n := fun hdW ↦ by
            have : d ∈ D ∩ W n := ⟨hdD, hdW⟩
            rw [hempty] at this
            exact this
          have hdE : d ∈ E n := by
            by_contra hdNotE
            exact hdNotW ⟨hdU, hdNotE⟩
          obtain ⟨k, hnk, hdk⟩ := hdE
          have hkj : k < j := by
            by_contra hjk
            have hle : SpecLE (u j).val (y k) := hdj.symm ▸ (hd₀d.trans hdk)
            exact hnot_le (Nat.le_of_not_lt hjk) hle
          have hkI : k ∈ I := Finset.mem_filter.2 ⟨Finset.mem_range.2 hkj, hnk⟩
          have hbad_le_d : SpecLE (bad k hkI) d :=
            (hd₁bound ⟨k, hkI⟩ (Finset.mem_univ _)).trans hd₁d
          exact hbadNot k hkI (hbad_le_d.trans hdk)
        obtain ⟨k₀, hnk₀, hk₀ub⟩ := hEx
        exact hsW.2 ⟨k₀, hnk₀, hs.2 (y k₀) hk₀ub⟩
    have hcov : U ⊆ ⋃₀ (range W) := by
      intro z hzU
      obtain ⟨m, hm⟩ := hu_surj ⟨z, hzU⟩
      refine mem_sUnion.2 ⟨W (m + 1), ⟨m + 1, rfl⟩, hzU, ?_⟩
      rintro ⟨k, hmk, hzk⟩
      have hzm : (u m).val = z := congrArg Subtype.val hm
      exact hnot_le (Nat.le_of_succ_le hmk) (hzm.symm ▸ hzk)
    obtain ⟨ℱ, hℱsub, hℱfin, hVcov⟩ := hVU.2 (range W) (by rintro _ ⟨n, rfl⟩; exact hWopen n) hcov
    have hpickIdx : ∀ A : ℱ, ∃ n : ℕ, W n = A.val := fun A ↦ hℱsub A.property
    choose idx hidx using hpickIdx
    let N : ℕ := (hℱfin.toFinset.attach.image fun A ↦
      idx ⟨A.val, hℱfin.mem_toFinset.1 A.property⟩).sup id
    obtain ⟨A, hAℱ, hyNA⟩ := mem_sUnion.1 (hVcov (hyV N))
    have hidx_le : idx ⟨A, hAℱ⟩ ≤ N := by
      have hmem : idx ⟨A, hAℱ⟩ ∈ hℱfin.toFinset.attach.image fun B ↦
          idx ⟨B.val, hℱfin.mem_toFinset.1 B.property⟩ :=
        Finset.mem_image.2 ⟨⟨A, hℱfin.mem_toFinset.2 hAℱ⟩, Finset.mem_attach _ _, rfl⟩
      exact Finset.le_sup (f := id) hmem
    have hyNW : y N ∈ W N := hWmono hidx_le (by rwa [hidx ⟨A, hAℱ⟩])
    exact hyNW.2 ⟨N, le_rfl, specLE_refl (y N)⟩
  · rw [Set.not_nonempty_iff_eq_empty] at hUne
    refine ⟨∅, by simp, fun x hxV ↦ ?_⟩
    exact (hUne ▸ hVU.1 hxV).elim

/-- Every countable core-compact space carrying the Scott topology of its specialisation preorder
is second countable. -/
public theorem secondCountableTopology_of_countable_of_coreCompact_of_scott {X : Type*}
    [TopologicalSpace X] [Countable X] [CoreCompactSpace X] [ScottTopologySpace X] :
    SecondCountableTopology X := by
  let ℬ : Set (Set X) := range fun F : Finset X ↦ interior (saturation (F : Set X))
  have hbasis : IsTopologicalBasis ℬ := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨F, rfl⟩
      exact isOpen_interior
    · intro x U hxU hU
      obtain ⟨V, hVopen, hxV, hVU⟩ := CoreCompactSpace.exists_wayBelowOpen U hU x hxU
      obtain ⟨F, hFU, hVF⟩ := exists_finset_saturation_of_wayBelowOpen hU hVU
      refine ⟨interior (saturation (F : Set X)), ⟨F, rfl⟩,
        mem_interior.2 ⟨V, hVF, hVopen, hxV⟩, ?_⟩
      refine interior_subset.trans fun z hz ↦ ?_
      obtain ⟨a, haF, haz⟩ := mem_saturation_iff.1 hz
      exact isSaturated_iff_forall_specLE.1 hU.isSaturated a (hFU haF) z haz
  exact ⟨⟨ℬ, countable_range _, hbasis.eq_generateFrom⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5139

end _Consolidated_009

-- Source: TopologyByExample.Theorems.CountableScottSobriety
section _Consolidated_010

/-!
# Sobriety of countable core-compact Scott spaces with directed suprema

The finite approximation argument of He, Dong and Wang (arXiv:2609.24001v2,
Theorem 3.3) gives a countable base and compact neighbourhoods even without
directed completeness. Following He (arXiv:2612.04077, Theorem 5.2), we use
finite approximations to find a dense directed subset in an irreducible closed
set, here by maximising a saturated set with relatively empty interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CountableScott

variable {X : Type*} [TopologicalSpace X] [ScottTopologySpace X]

private def avoid (U : Set X) (a : ℕ → X) (k : ℕ) : Set X :=
  {x ∈ U | ∀ n ≥ k, ¬SpecLE x (a n)}

private theorem isOpen_avoid {U : Set X} (ho : IsOpen U) (a : ℕ → X)
    (h : ∀ d ∈ U, ∃ j : ℕ, ∀ n ≥ j, ¬SpecLE d (a n)) (k : ℕ) :
    IsOpen (avoid U a k) := by
  apply (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr
  constructor
  · exact isSaturated_iff_forall_specLE.mpr fun _ hx _ hxy ↦
      ⟨specLE_iff_forall_isOpen.mp hxy U ho hx.1, fun n hn hy ↦ hx.2 n hn (hxy.trans hy)⟩
  intro D hD hd s hs hsk
  obtain ⟨d, hdD, hdU⟩ :=
    ((ScottTopologySpace.isOpen_iff_isScottOpenSpec U).mp ho).2 D hD hd s hs hsk.1
  obtain ⟨j, hj⟩ := h d hdU
  let W := ⋂ n ∈ Finset.Ico k j, (closure ({a n} : Set X))ᶜ
  have hop : IsOpen W := isOpen_biInter_finset fun _ _ ↦ isClosed_closure.isOpen_compl
  have hsw : s ∈ W := mem_iInter₂.mpr fun n hn ↦ hsk.2 n (Finset.mem_Ico.mp hn).1
  obtain ⟨e, heD, heW⟩ :=
    ((ScottTopologySpace.isOpen_iff_isScottOpenSpec W).mp hop).2 D hD hd s hs hsw
  obtain ⟨p, hpD, hdp, hep⟩ := hd d hdD e heD
  refine ⟨p, hpD, specLE_iff_forall_isOpen.mp hdp U ho hdU, fun n hn hpn ↦ ?_⟩
  rcases le_or_gt j n with hnj | hnj
  · exact hj n hnj (hdp.trans hpn)
  · exact (mem_iInter₂.mp heW n (Finset.mem_Ico.mpr ⟨hn, hnj⟩)) (hep.trans hpn)

/-- For a countable Scott-open set, every set way below it is covered by finitely
many principal upper sets generated inside it. -/
theorem finite_approximation {V U : Set X} (ho : IsOpen U) (hc : U.Countable)
    (hw : WayBelowOpen V U) : ∃ F : Set X, F.Finite ∧ F ⊆ U ∧ V ⊆ saturation F := by
  classical
  rcases U.eq_empty_or_nonempty with rfl | hU
  · exact ⟨∅, finite_empty, subset_rfl, hw.1.trans (subset_saturation _)⟩
  obtain ⟨u, he⟩ := hc.exists_eq_range hU
  by_contra! h
  have fail (n : ℕ) : ∃ a ∈ V, a ∉ saturation (u '' Iic n) := by
    apply Set.not_subset.mp
    exact h _ ((finite_Iic n).image u) (by rw [he]; exact image_subset_range _ _)
  choose a ha hbad using fail
  have ht (d : X) (hd : d ∈ U) : ∃ j : ℕ, ∀ n ≥ j, ¬SpecLE d (a n) := by
    rw [he] at hd
    obtain ⟨j, rfl⟩ := hd
    exact ⟨j, fun n hn hle ↦ hbad n (mem_saturation_iff.mpr ⟨_, ⟨j, hn, rfl⟩, hle⟩)⟩
  have hcover : U ⊆ ⋃₀ (avoid U a '' univ) := by
    intro d hd
    obtain ⟨k, hk⟩ := ht d hd
    exact mem_sUnion.mpr ⟨_, ⟨k, trivial, rfl⟩, hd, hk⟩
  obtain ⟨T, hT, hf, hV⟩ := hw.2 _ (by
    rintro _ ⟨k, _, rfl⟩
    exact isOpen_avoid ho a ht k) hcover
  obtain ⟨I, _, hI, rfl⟩ := hf.exists_subset_finite_image_eq hT
  obtain ⟨n, hn⟩ := hI.bddAbove
  obtain ⟨_, ⟨k, hk, rfl⟩, hm⟩ := mem_sUnion.mp (hV (ha n))
  exact hm.2 n (hn hk) (specLE_refl _)

/-- In a first-countable Scott space a countable open neighbourhood contains a compact
neighbourhood generated by finitely many points. -/
theorem locallyCompactSpace_of_firstCountable [FirstCountableTopology X] [Countable X] :
    LocallyCompactSpace X where
  local_compact_nhds x N hn := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨u, he⟩ := (Set.to_countable U).exists_eq_range ⟨x, hx⟩
    obtain ⟨B, hb⟩ := (𝓝 x).exists_antitone_basis
    let F := fun n : ℕ ↦ insert x (u '' Iic n)
    have sub (n : ℕ) : F n ⊆ U :=
      insert_subset hx (by rw [he]; exact image_subset_range _ _)
    by_cases h : ∃ n, B n ⊆ saturation (F n)
    · obtain ⟨n, h⟩ := h
      exact ⟨saturation (F n), Filter.mem_of_superset (hb.mem n) h,
        fun _ hy ↦ hu (hy U ⟨ho, sub n⟩),
        IsCompact.saturation ((((finite_Iic n).image u).insert x).isCompact)⟩
    push Not at h
    choose a ha hbad using fun n ↦ Set.not_subset.mp (h n)
    have ht (d : X) (hd : d ∈ U) : ∃ j : ℕ, ∀ n ≥ j, ¬SpecLE d (a n) := by
      rw [he] at hd
      obtain ⟨j, rfl⟩ := hd
      exact ⟨j, fun n hn hle ↦ hbad n (mem_saturation_iff.mpr
        ⟨_, Or.inr ⟨j, hn, rfl⟩, hle⟩)⟩
    have hx' : x ∈ avoid U a 0 :=
      ⟨hx, fun n _ hle ↦ hbad n (mem_saturation_iff.mpr ⟨x, Or.inl rfl, hle⟩)⟩
    obtain ⟨n, -, hs⟩ := hb.toHasBasis.mem_iff.mp ((isOpen_avoid ho a ht 0).mem_nhds hx')
    exact False.elim ((hs (ha n)).2 n (Nat.zero_le _) (specLE_refl _))

variable [Countable X] [CoreCompactSpace X]

private theorem approx {U : Set X} (ho : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ F : Set X, F.Finite ∧ F ⊆ U ∧ x ∈ interior (saturation F) := by
  obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen U ho x hx
  obtain ⟨F, hf, hs, h⟩ := finite_approximation ho (Set.to_countable _) hw
  exact ⟨F, hf, hs, interior_maximal h hv hxv⟩

/-- A countable core-compact Scott space is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace X where
  local_compact_nhds x N hn := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨F, hf, hs, h⟩ := approx ho hx
    exact ⟨saturation F, mem_interior_iff_mem_nhds.mp h,
      fun _ hy ↦ hu (hy U ⟨ho, hs⟩), IsCompact.saturation hf.isCompact⟩

/-- A countable core-compact Scott space has a countable base. -/
theorem secondCountableTopology : SecondCountableTopology X := by
  let B := range fun F : Finset X ↦ interior (saturation (F : Set X))
  have hb : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx ho ↦ ?_
    · rintro _ ⟨_, rfl⟩
      exact isOpen_interior
    obtain ⟨F, hf, hs, h⟩ := approx ho hx
    exact ⟨_, ⟨hf.toFinset, by simp only [hf.coe_toFinset]⟩, h,
      fun _ hy ↦ (interior_subset hy : _ ∈ saturation F) U ⟨ho, hs⟩⟩
  exact ⟨⟨B, countable_range _, hb.eq_generateFrom⟩⟩

omit [ScottTopologySpace X] [Countable X] [CoreCompactSpace X] in
/-- If finite upward closures inside an open set give neighbourhoods of all its
points, every irreducible closed set contains a directed set dense in it. -/
theorem dense_directed_of_approx
    (hex : ∀ {U : Set X}, IsOpen U → ∀ {x : X}, x ∈ U →
      ∃ F : Set X, F.Finite ∧ F ⊆ U ∧ x ∈ interior (saturation F))
    {A : Set X} (hi : IsIrreducible A) (hc : IsClosed A) :
    ∃ D ⊆ A, D.Nonempty ∧ DirectedOn SpecLE D ∧ A ⊆ closure D := by
  let P : Set (Set X) := {B | IsSaturated B ∧
    ∀ U : Set X, IsOpen U → (A ∩ U).Nonempty → ¬ A ∩ U ⊆ B}
  have chain (c : Set (Set X)) (hs : c ⊆ P) (hd : IsChain (· ⊆ ·) c)
      (hne : c.Nonempty) : ∃ B ∈ P, ∀ C ∈ c, C ⊆ B := by
    refine ⟨⋃₀ c, ⟨isSaturated_iff_forall_specLE.mpr ?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
    · intro x hx y hxy
      obtain ⟨C, hC, hxc⟩ := mem_sUnion.mp hx
      exact mem_sUnion.mpr ⟨C, hC, isSaturated_iff_forall_specLE.mp (hs hC).1 _ hxc _ hxy⟩
    · rintro U ho ⟨x, hxa, hxu⟩ hsub
      obtain ⟨F, hf, hfu, hx⟩ := hex ho hxu
      have hfa : F ∩ A ⊆ ⋃₀ c := fun _ hy ↦ hsub ⟨hy.2, hfu hy.1⟩
      obtain ⟨C, hC, hfac⟩ := hd.directedOn.exists_mem_subset_of_finite_of_subset_sUnion
        hne (hf.inter_of_left A) hfa
      apply (hs hC).2 (interior (saturation F)) isOpen_interior ⟨x, hxa, hx⟩
      intro y hy
      obtain ⟨z, hz, hzy⟩ := mem_saturation_iff.mp (interior_subset hy.2)
      have hza : z ∈ A := closure_minimal (singleton_subset_iff.mpr hy.1) hc hzy
      exact isSaturated_iff_forall_specLE.mp (hs hC).1 z (hfac ⟨hz, hza⟩) y hzy
  have he : ∅ ∈ P := by
    refine ⟨isSaturated_iff_forall_specLE.mpr (by simp), ?_⟩
    rintro U _ ⟨x, hx⟩ h
    exact h hx
  obtain ⟨B, _, hm⟩ := zorn_subset_nonempty P chain ∅ he
  have hb : B ∈ P := hm.prop
  let D := A \ B
  have meet (U : Set X) (ho : IsOpen U) (hne : (A ∩ U).Nonempty) : (U ∩ D).Nonempty := by
    obtain ⟨x, ⟨hxa, hxu⟩, hx⟩ := Set.not_subset.mp (hb.2 U ho hne)
    exact ⟨x, hxu, hxa, hx⟩
  have above (x : X) (hx : x ∈ D) :
      ∃ U : Set X, IsOpen U ∧ (A ∩ U).Nonempty ∧ ∀ y ∈ U ∩ D, SpecLE x y := by
    let C := B ∪ saturation {x}
    have hnot : C ∉ P := by
      intro hC
      have eq : B = C := hm.eq_of_le hC subset_union_left
      exact hx.2 (eq.symm ▸ (show x ∈ C from Or.inr (mem_saturation_singleton x)))
    have hsat : IsSaturated C := by
      apply isSaturated_iff_forall_specLE.mpr
      rintro z (hz | hz) y hzy
      · exact Or.inl (isSaturated_iff_forall_specLE.mp hb.1 z hz y hzy)
      · exact Or.inr (isSaturated_iff_forall_specLE.mp (isSaturated_saturation _) z hz y hzy)
    have hw : ¬ ∀ U : Set X, IsOpen U → (A ∩ U).Nonempty → ¬ A ∩ U ⊆ C :=
      fun h ↦ hnot ⟨hsat, h⟩
    push Not at hw
    obtain ⟨U, ho, hne, hsub⟩ := hw
    refine ⟨U, ho, hne, fun y hy ↦ ?_⟩
    have hym : y ∈ saturation {x} := (hsub ⟨hy.2.1, hy.1⟩).resolve_left hy.2.2
    simpa only [saturation_singleton_eq, Set.mem_ofPred_eq] using hym
  obtain ⟨z, hz⟩ := hi.nonempty
  obtain ⟨a, _, ha⟩ := meet univ isOpen_univ ⟨z, hz, trivial⟩
  refine ⟨D, sdiff_subset, ⟨a, ha⟩, ?_, ?_⟩
  · intro x hx y hy
    obtain ⟨U, hu, hU, hxu⟩ := above x hx
    obtain ⟨V, hv, hV, hyv⟩ := above y hy
    obtain ⟨p, ⟨hpu, hpv⟩, hp⟩ := meet _ (hu.inter hv)
      (hi.isPreirreducible U V hu hv hU hV)
    exact ⟨p, hp, hxu p ⟨hpu, hp⟩, hyv p ⟨hpv, hp⟩⟩
  · exact fun y hy ↦ mem_closure_iff.mpr fun U ho hu ↦ meet U ho ⟨y, hy, hu⟩

omit [ScottTopologySpace X] [Countable X] [CoreCompactSpace X] in
/-- A d-space admitting local approximation by finite upward closures is sober. -/
theorem soberSpace_of_approx [DSpace X]
    (hex : ∀ {U : Set X}, IsOpen U → ∀ {x : X}, x ∈ U →
      ∃ F : Set X, F.Finite ∧ F ⊆ U ∧ x ∈ interior (saturation F)) : SoberSpace X where
  toT0Space := DSpace.t0
  sober {A} hi hc := by
    obtain ⟨D, hda, hn, hd, had⟩ := dense_directed_of_approx hex hi hc
    obtain ⟨x, hl, hx⟩ := DSpace.exists_lub_and_mem_closure D hn hd
    have hxa := closure_minimal hda hc hx
    exact ⟨x, subset_antisymm (closure_minimal (singleton_subset_iff.mpr hxa) hc)
      (had.trans (closure_minimal (fun d h ↦ hl.1 d h) isClosed_closure))⟩

/-- Every irreducible closed set in a countable core-compact Scott space contains
a directed set dense in it. -/
theorem dense_directed {A : Set X} (hi : IsIrreducible A) (hc : IsClosed A) :
    ∃ D ⊆ A, D.Nonempty ∧ DirectedOn SpecLE D ∧ A ⊆ closure D :=
  dense_directed_of_approx approx hi hc

/-- Countable core-compact dcpos in their Scott topology are sober. -/
theorem soberSpace [DSpace X] : SoberSpace X :=
  soberSpace_of_approx approx

end TopologyByExample.CountableScott

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.CountableWellFiltered
section _Consolidated_011

/-!
# Countable spaces with unique sequential limits are well-filtered

* In a countable space every compact set `K` is sequentially compact. Enumerate `K` as
  `k 0, k 1, …`. If a sequence in `K` had no subsequence converging to a point of `K`, we could
  pass recursively to infinite sets of indices `S 0 ⊇ S 1 ⊇ …` and choose open sets `V i ∋ k i`
  with `x n ∉ V i` for `n ∈ S (i + 1)`; the sets `V i` cover `K`, but no finitely many do.
* Let `𝒦` be a nonempty filtered family of compact sets with `⋂ 𝒦 ⊆ U`, `U` open, and suppose no
  member lies in `U`. Enumerate the space as `z 0, z 1, …` and choose a decreasing sequence
  `K 0 ⊇ K 1 ⊇ …` in `𝒦` with `z n ∉ K (n + 1)` whenever `z n ∉ ⋂ 𝒦`. Pick `p n ∈ K n \ U`. A
  subsequence of `p` converges to some `L`; for each `m`, the tail of this subsequence lies in the
  compact set `K m`, so a further subsequence converges to a point of `K m`, which equals `L` by
  uniqueness of sequential limits. Thus `L ∈ K m` for all `m`, and `L ∉ U` since `U` is open. So
  `L ∉ ⋂ 𝒦`; but `L = z j` and then `L ∉ K (j + 1)`, a contradiction.

Main result: `TopologyByExample.wellFilteredSpace_of_countable`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a countable space, every sequence in a compact set has a subsequence converging to a
point of the set. -/
theorem exists_tendsto_subseq_of_countable [Countable X] {K : Set X} (hK : IsCompact K) {x : ℕ → X}
    (hx : ∀ n, x n ∈ K) :
    ∃ a ∈ K, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (x ∘ φ) atTop (𝓝 a) := by
  by_contra H
  simp only [not_exists, not_and] at H
  have claim : ∀ S : Set ℕ, S.Infinite → ∀ a ∈ K,
      ∃ V : Set X, IsOpen V ∧ a ∈ V ∧ {n | n ∈ S ∧ x n ∉ V}.Infinite := by
    intro S hS a ha
    by_contra hc
    simp only [not_exists, not_and, Set.not_infinite] at hc
    obtain ⟨φ, hφ, hφS⟩ := extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.2 hS)
    refine H a ha φ hφ ((nhds_basis_opens a).tendsto_right_iff.2 ?_)
    rintro V ⟨haV, hVo⟩
    have h2 : {n | n ∈ S ∧ x n ∉ V}ᶜ ∈ (atTop : Filter ℕ) := by
      rw [← Nat.cofinite_eq_atTop]; exact (hc V hVo haV).compl_mem_cofinite
    filter_upwards [hφ.tendsto_atTop h2] with n hn
    by_contra hxV
    exact hn ⟨hφS n, hxV⟩
  choose V hVo haV hinf using claim
  obtain ⟨e, he⟩ := (Set.to_countable K).exists_eq_range ⟨x 0, hx 0⟩
  have heK : ∀ i, e i ∈ K := fun i ↦ he ▸ mem_range_self i
  let seq : ℕ → {S : Set ℕ // S.Infinite} := fun i ↦ Nat.rec ⟨univ, infinite_univ⟩
    (fun i S ↦ ⟨{n | n ∈ S.val ∧ x n ∉ V S.val S.property (e i) (heK i)}, hinf _ _ _ _⟩) i
  let W : ℕ → Set X := fun i ↦ V (seq i).val (seq i).property (e i) (heK i)
  have hsucc : ∀ i, (seq (i + 1)).val = {n | n ∈ (seq i).val ∧ x n ∉ W i} := fun _ ↦ rfl
  have hanti : ∀ i j, i ≤ j → (seq j).val ⊆ (seq i).val := by
    intro i j hij
    induction j, hij using Nat.le_induction with
    | base => exact subset_rfl
    | succ j _ ih => exact fun n hn ↦ ih ((hsucc j ▸ hn).1)
  have hcov : K ⊆ ⋃ i, W i := by
    intro k hk
    rw [he] at hk
    obtain ⟨i, rfl⟩ := hk
    exact mem_iUnion.2 ⟨i, haV _ _ _ _⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover W (fun i ↦ hVo _ _ _ _) hcov
  obtain ⟨n, hn⟩ := (seq (t.sup id + 1)).property.nonempty
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht (hx n))
  have hn' := hanti (i + 1) (t.sup id + 1) (Nat.succ_le_succ (Finset.le_sup (f := id) hi)) hn
  rw [hsucc] at hn'
  exact hn'.2 hxi

/-- A countable space with unique sequential limits is well-filtered. -/
theorem wellFilteredSpace_of_countable [Countable X] [UniqueSequentialLimitsSpace X] :
    WellFilteredSpace X := by
  refine ⟨fun 𝒦 hne hdir hK U hU hsub ↦ ?_⟩
  by_contra hno
  simp only [not_exists, not_and] at hno
  obtain ⟨K₀, hK₀⟩ := hne
  have hXne : Nonempty X := by
    by_contra hX
    rw [not_nonempty_iff] at hX
    exact hno K₀ hK₀ fun z ↦ (IsEmpty.false z).elim
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have hC : ∀ z : X, ∃ C ∈ 𝒦, z ∈ ⋂₀ 𝒦 ∨ z ∉ C := by
    intro z
    by_cases hz : z ∈ ⋂₀ 𝒦
    · exact ⟨K₀, hK₀, Or.inl hz⟩
    · obtain ⟨C, hC, hzC⟩ := (not_forall₂).1 (fun h ↦ hz (mem_sInter.2 h))
      exact ⟨C, hC, Or.inr hzC⟩
  choose C hC𝒦 hCz using hC
  choose D hD𝒦 hD1 hD2 using hdir
  let seq : ℕ → {K // K ∈ 𝒦} := fun i ↦ Nat.rec ⟨K₀, hK₀⟩
    (fun i S ↦ ⟨D S.val S.property (C (e i)) (hC𝒦 _), hD𝒦 _ _ _ _⟩) i
  have hsucc : ∀ i, (seq (i + 1)).val ⊆ (seq i).val ∧ (seq (i + 1)).val ⊆ C (e i) :=
    fun i ↦ ⟨hD1 _ _ _ _, hD2 _ _ _ _⟩
  have hanti : ∀ i j, i ≤ j → (seq j).val ⊆ (seq i).val := by
    intro i j hij
    induction j, hij using Nat.le_induction with
    | base => exact subset_rfl
    | succ j _ ih => exact (hsucc j).1.trans ih
  have hp : ∀ i, ∃ p ∈ (seq i).val, p ∉ U := fun i ↦ not_subset.1 (hno _ (seq i).property)
  choose p hpK hpU using hp
  obtain ⟨L, -, φ, hφ, hlim⟩ := exists_tendsto_subseq_of_countable (hK _ (seq 0).property).1
    (fun n ↦ hanti 0 n (Nat.zero_le n) (hpK n))
  have hLK : ∀ m, L ∈ (seq m).val := by
    intro m
    obtain ⟨L', hL', ψ, hψ, hlim'⟩ :=
    exists_tendsto_subseq_of_countable (x := fun n ↦ p (φ (n + m)))
        (hK _ (seq m).property).1 fun n ↦ hanti m (φ (n + m))
          ((Nat.le_add_left m n).trans (hφ.id_le _)) (hpK _)
    have hlim'' : Tendsto ((p ∘ φ) ∘ fun n ↦ ψ n + m) atTop (𝓝 L) :=
      hlim.comp ((tendsto_add_atTop_nat m).comp hψ.tendsto_atTop)
    have : L = L' := UniqueSequentialLimitsSpace.eq_of_tendsto hlim'' hlim'
    exact this ▸ hL'
  have hLU : L ∉ U := fun hLU ↦ by
    obtain ⟨n, hn⟩ := (hlim.eventually (hU.mem_nhds hLU)).exists
    exact hpU _ hn
  obtain ⟨j, rfl⟩ := he L
  rcases hCz (e j) with h | h
  · exact hLU (hsub h)
  · exact h ((hsucc j).2 (hLK (j + 1)))

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.DispersionSetWellFiltered
section _Consolidated_012

/-!
# Countable dispersion sets and unique sequential limits force well-filteredness

Let `X` have unique sequential limits and a countable set `D` with totally disconnected
complement. Suppose a filtered family `𝒦` of compact saturated sets has intersection inside an
open set `U` but no member inside `U`. By Zorn's lemma there is a minimal closed set `F ⊆ Uᶜ`
meeting every member of `𝒦`; minimality and filteredness make `F` irreducible.

If `F \ D` were dense in `F`, it would be irreducible, hence connected, hence a single point `x`
with `F` the closure of `x`; since the members of `𝒦` are saturated, each would contain `x`, so
`x ∈ ⋂ 𝒦 ⊆ U`, which is impossible. So some open `O` meets `F` only inside `D`, and by minimality
some member `K₁` meets `F` only inside `O`: the set `C = K₁ ∩ F` is countable and compact.
Enumerate `C` as `c n`; filteredness gives a decreasing sequence of members `Kₙ ⊆ K₁` with
`c n ∉ Kₙ₊₁`, and points `y n ∈ Kₙ₊₁ ∩ F ⊆ C`.

A countable compact set is sequentially compact: if a sequence had no convergent subsequence,
one could shrink to infinite index sets avoiding a neighbourhood of each point in turn, and a
diagonal choice would contradict compactness. So a subsequence of `y` converges to some `z ∈ C`;
each tail lies in the compact set `Kₘ₊₁ ∩ F`, whose own convergent subsequence has the same limit,
so `z` lies in every `Kₘ₊₁`. But `z = c n` for some `n` and `c n ∉ Kₙ₊₁`.

The declarations are in the namespace `TopologyByExample.DispersionSetWellFiltered`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.DispersionSetWellFiltered

variable {X : Type*} [TopologicalSpace X]

/-- Along an infinite set of indices, a sequence has a subsequence. -/
theorem tendsto_nth_of_finite {u : ℕ → X} {I : Set ℕ} (hI : I.Infinite) {z : X}
    (h : ∀ W : Set X, IsOpen W → z ∈ W → {i | i ∈ I ∧ u i ∉ W}.Finite) :
    Tendsto (u ∘ Nat.nth (· ∈ I)) atTop (𝓝 z) := by
  have hmono : StrictMono (Nat.nth (· ∈ I)) := Nat.nth_strictMono hI
  refine tendsto_nhds.2 fun W hW hzW ↦ ?_
  have hfin := ((h W hW hzW).preimage hmono.injective.injOn).eventually_cofinite_notMem
  rw [Nat.cofinite_eq_atTop] at hfin
  filter_upwards [hfin] with n hn
  by_contra hnW
  exact hn ⟨Nat.nth_mem_of_infinite hI n, hnW⟩

/-- A countable compact set is sequentially compact. -/
theorem exists_tendsto_subseq {S : Set X} (hS : IsCompact S) (hSc : S.Countable) {u : ℕ → X}
    (hu : ∀ n, u n ∈ S) : ∃ z ∈ S, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 z) := by
  classical
  by_contra hcon
  push Not at hcon
  obtain ⟨s, rfl⟩ := hSc.exists_eq_range ⟨u 0, hu 0⟩
  -- every infinite index set and every point give a neighbourhood missed infinitely often
  have hstep : ∀ (I : Set ℕ), I.Infinite → ∀ k, ∃ W : Set X, IsOpen W ∧ s k ∈ W ∧
      {i | i ∈ I ∧ u i ∉ W}.Infinite := by
    intro I hI k
    by_contra h
    push Not at h
    exact hcon (s k) (mem_range_self k) _ (Nat.nth_strictMono hI)
      (tendsto_nth_of_finite hI fun W hW hkW ↦ h W hW hkW)
  choose W hWo hkW hWinf using hstep
  let seq : ℕ → {I : Set ℕ // I.Infinite} := fun n ↦ Nat.rec ⟨univ, infinite_univ⟩
    (fun k I ↦ ⟨_, hWinf I.val I.property k⟩) n
  have hseq : ∀ k,
      (seq (k + 1)).val = {i | i ∈ (seq k).val ∧ u i ∉ W (seq k).val (seq k).property k} :=
    fun k ↦ rfl
  have hanti : ∀ k j, k ≤ j → (seq j).val ⊆ (seq k).val := by
    intro k j hkj
    induction hkj with
    | refl => exact subset_rfl
    | step _ ih => exact fun i hi ↦ ih (by rw [hseq] at hi; exact hi.1)
  choose t ht using fun k ↦ (seq (k + 1)).property.nonempty
  have hmiss : ∀ k j, k ≤ j → u (t j) ∉ W (seq k).val (seq k).property k := by
    intro k j hkj
    have := hanti (k + 1) (j + 1) (by omega) (ht j)
    rw [hseq] at this
    exact this.2
  obtain ⟨T, hT⟩ := hS.elim_finite_subcover (fun k ↦ W (seq k).val (seq k).property k)
    (fun k ↦ hWo _ _ _) fun x ⟨k, hk⟩ ↦ mem_iUnion.2 ⟨k, hk ▸ hkW _ _ k⟩
  obtain ⟨m, hm⟩ : ∃ m, ∀ k ∈ T, k ≤ m := ⟨T.sup id, fun k hk ↦ Finset.le_sup (f := id) hk⟩
  obtain ⟨k, hk, hkm⟩ := mem_iUnion₂.1 (hT (hu (t m)))
  exact hmiss k m (hm k hk) hkm

/-- A space with unique sequential limits and a countable dispersion set is well-filtered. -/
theorem wellFilteredSpace [UniqueSequentialLimitsSpace X] (hD : HasCountableDispersionSet X) :
    WellFilteredSpace X := by
  classical
  obtain ⟨D, hDc, hDtd⟩ := hD.exists_set
  refine ⟨fun 𝒦 hne hdir hK U hU hsub ↦ ?_⟩
  by_contra hcon
  push Not at hcon
  -- closed subsets of `Uᶜ` meeting every member
  let S : Set (Set X) := {F | IsClosed F ∧ F ⊆ Uᶜ ∧ ∀ K ∈ 𝒦, (K ∩ F).Nonempty}
  have hUS : Uᶜ ∈ S := ⟨hU.isClosed_compl, subset_rfl, fun K hK' ↦ by
    obtain ⟨x, hxK, hxU⟩ := not_subset.1 (hcon K hK')
    exact ⟨x, hxK, hxU⟩⟩
  obtain ⟨F, -, hFmin⟩ := zorn_superset_nonempty S (fun c hcS hc hcne ↦ by
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun F hF ↦ (hcS hF).1, ?_, fun K hK' ↦ ?_⟩,
      fun F hF ↦ sInter_subset_of_mem hF⟩
    · obtain ⟨F, hF⟩ := hcne
      exact (sInter_subset_of_mem hF).trans (hcS hF).2.1
    · have := (hK K hK').1.inter_iInter_nonempty (fun F : c ↦ (F : Set X))
        (fun F ↦ (hcS F.property).1) fun T ↦ ?_
      · simpa [sInter_eq_iInter] using this
      obtain ⟨F₀, hF₀⟩ := hcne
      obtain ⟨G, hGc, hG⟩ : ∃ G ∈ c, ∀ F ∈ T, G ⊆ (F : Set X) := by
        induction T using Finset.induction_on with
        | empty => exact ⟨F₀, hF₀, by simp⟩
        | insert a T _ ih =>
          obtain ⟨G, hGc, hG⟩ := ih
          rcases hc.total hGc a.property with h | h
          · exact ⟨G, hGc, fun F hF ↦ by
              rcases Finset.mem_insert.1 hF with rfl | hF
              · exact h
              · exact hG F hF⟩
          · exact ⟨a, a.property, fun F hF ↦ by
              rcases Finset.mem_insert.1 hF with rfl | hF
              · exact subset_rfl
              · exact h.trans (hG F hF)⟩
      obtain ⟨x, hxK, hxG⟩ := (hcS hGc).2.2 K hK'
      exact ⟨x, hxK, mem_iInter₂.2 fun F hF ↦ hG F hF hxG⟩) Uᶜ hUS
  obtain ⟨hFc, hFsub, hFmeet⟩ := hFmin.prop
  have hmin : ∀ G, IsClosed G → G ⊆ F → (∀ K ∈ 𝒦, (K ∩ G).Nonempty) → G = F :=
    fun G hG hGF hGm ↦ hFmin.eq_of_subset ⟨hG, hGF.trans hFsub, hGm⟩ hGF
  -- a closed proper subset of `F` misses some member
  have hmiss : ∀ G, IsClosed G → G ⊆ F → G ≠ F → ∃ K ∈ 𝒦, K ∩ G = ∅ := by
    intro G hG hGF hne'
    by_contra h
    push Not at h
    exact hne' (hmin G hG hGF h)
  obtain ⟨K₀, hK₀⟩ := hne
  have hFne : F.Nonempty := (hFmeet K₀ hK₀).mono inter_subset_right
  -- points of `F` lie outside `⋂ 𝒦`
  have hout : ∀ x ∈ F, ∃ K ∈ 𝒦, x ∉ K := by
    intro x hx
    by_contra h
    push Not at h
    exact hFsub hx (hsub (mem_sInter.2 h))
  -- some open set meets `F` only inside `D`
  have hO : ∃ O : Set X, IsOpen O ∧ (O ∩ F).Nonempty ∧ O ∩ F ⊆ D := by
    by_contra h
    push Not at h
    have hdense : F ⊆ closure (F \ D) := fun y hy ↦ mem_closure_iff.2 fun O hO hyO ↦ by
      obtain ⟨z, ⟨hzO, hzF⟩, hzD⟩ := not_subset.1 (h O hO ⟨y, hyO, hy⟩)
      exact ⟨z, hzO, hzF, hzD⟩
    have hcl : closure (F \ D) = F :=
      (closure_minimal sdiff_subset hFc).antisymm hdense
    have hirr : IsPreirreducible F := by
      intro u v hu hv ⟨a, haF, hau⟩ ⟨b, hbF, hbv⟩
      by_contra huv
      rw [not_nonempty_iff_eq_empty] at huv
      obtain ⟨K₁, hK₁, h₁⟩ := hmiss (F \ u) (hFc.sdiff hu) sdiff_subset
        fun h' ↦ (h'.symm ▸ haF : a ∈ F \ u).2 hau
      obtain ⟨K₂, hK₂, h₂⟩ := hmiss (F \ v) (hFc.sdiff hv) sdiff_subset
        fun h' ↦ (h'.symm ▸ hbF : b ∈ F \ v).2 hbv
      obtain ⟨K₃, hK₃, h₃₁, h₃₂⟩ := hdir K₁ hK₁ K₂ hK₂
      obtain ⟨z, hzK, hzF⟩ := hFmeet K₃ hK₃
      have hzu : z ∈ u := by
        by_contra hzu
        exact (eq_empty_iff_forall_notMem.1 h₁) z ⟨h₃₁ hzK, hzF, hzu⟩
      have hzv : z ∈ v := by
        by_contra hzv
        exact (eq_empty_iff_forall_notMem.1 h₂) z ⟨h₃₂ hzK, hzF, hzv⟩
      exact (eq_empty_iff_forall_notMem.1 huv) z ⟨hzF, hzu, hzv⟩
    have hirr' : IsPreirreducible (F \ D) := by
      rw [← isPreirreducible_iff_closure, hcl]; exact hirr
    have hsing := hDtd (F \ D) (fun x hx ↦ hx.2) hirr'.isPreconnected
    obtain ⟨y, hyF⟩ := hFne
    have hnd : (F \ D).Nonempty := by
      by_contra hnd
      rw [not_nonempty_iff_eq_empty] at hnd
      rw [hnd, closure_empty] at hcl
      rw [← hcl] at hyF
      exact hyF
    obtain ⟨x, hx⟩ := hnd
    have hFx : F = closure {x} := by
      rw [← hcl]
      congr 1
      exact hsing.eq_singleton_of_mem hx
    obtain ⟨K, hK', hxK⟩ := hout x hx.1
    obtain ⟨w, hwK, hwF⟩ := hFmeet K hK'
    rw [hFx] at hwF
    refine hxK ?_
    rw [← (hK K hK').2]
    intro W ⟨hW, hKW⟩
    obtain ⟨_, hxW, rfl⟩ := mem_closure_iff.1 hwF W hW (hKW hwK)
    exact hxW
  obtain ⟨O, hOo, hOne, hOD⟩ := hO
  obtain ⟨K₁, hK₁, h₁⟩ := hmiss (F \ O) (hFc.sdiff hOo) sdiff_subset fun h' ↦ by
    obtain ⟨a, haO, haF⟩ := hOne
    exact (h'.symm ▸ haF : a ∈ F \ O).2 haO
  set C := K₁ ∩ F
  have hCsub : C ⊆ D := fun x ⟨hxK, hxF⟩ ↦ hOD ⟨by
    by_contra hxO
    exact (eq_empty_iff_forall_notMem.1 h₁) x ⟨hxK, hxF, hxO⟩, hxF⟩
  have hCc : C.Countable := hDc.mono hCsub
  obtain ⟨c, hc⟩ := hCc.exists_eq_range (hFmeet K₁ hK₁)
  -- a decreasing sequence of members excluding the points of `C` one by one
  have hnext : ∀ A ∈ 𝒦, ∀ n, ∃ B ∈ 𝒦, B ⊆ A ∧ c n ∉ B := by
    intro A hA n
    have hcn : c n ∈ C := hc ▸ mem_range_self n
    obtain ⟨K, hK', hcK⟩ := hout (c n) hcn.2
    obtain ⟨B, hB, hBA, hBK⟩ := hdir A hA K hK'
    exact ⟨B, hB, hBA, fun h ↦ hcK (hBK h)⟩
  choose nxt hnxt hnxtA hnxtc using hnext
  let seq : ℕ → {K // K ∈ 𝒦} := fun n ↦ Nat.rec ⟨K₁, hK₁⟩ (fun k A ↦ ⟨_, hnxt A.val A.property k⟩) n
  have hseq : ∀ k, (seq (k + 1)).val = nxt (seq k).val (seq k).property k := fun k ↦ rfl
  have hanti : ∀ k j, k ≤ j → (seq j).val ⊆ (seq k).val := by
    intro k j hkj
    induction hkj with
    | refl => exact subset_rfl
    | step _ ih => exact fun i hi ↦ ih (by rw [hseq] at hi; exact hnxtA _ _ _ hi)
  have hexcl : ∀ n, c n ∉ (seq (n + 1)).val := fun n ↦ by
    rw [hseq]; exact hnxtc _ _ _
  let Q : ℕ → Set X := fun n ↦ (seq (n + 1)).val ∩ F
  have hQC : ∀ n, Q n ⊆ C := fun n x ⟨hx, hxF⟩ ↦ ⟨hanti 0 (n + 1) (by omega) hx, hxF⟩
  have hQcpt : ∀ n, IsCompact (Q n) := fun n ↦ (hK _ (seq (n + 1)).property).1.inter_right hFc
  choose y hy using fun n ↦ hFmeet _ (seq (n + 1)).property
  have hyQ : ∀ n, y n ∈ Q n := hy
  have hCcpt : IsCompact C := (hK K₁ hK₁).1.inter_right hFc
  obtain ⟨z, hzC, φ, hφ, hyz⟩ := exists_tendsto_subseq hCcpt hCc fun n ↦ hQC n (hyQ n)
  have hzQ : ∀ m, z ∈ Q m := by
    intro m
    have hw : ∀ k, (y ∘ φ) (k + m) ∈ Q m := fun k ↦ by
      have h1 : m ≤ φ (k + m) := (Nat.le_add_left m k).trans (hφ.id_le _)
      exact ⟨hanti (m + 1) (φ (k + m) + 1) (by omega) (hyQ _).1, (hyQ _).2⟩
    obtain ⟨z', hz'Q, ψ, hψ, hz'⟩ := exists_tendsto_subseq (hQcpt m)
      ((hCc.mono (hQC m))) hw
    have : Tendsto ((y ∘ φ) ∘ (fun k ↦ k + m) ∘ ψ) atTop (𝓝 z) :=
      (hyz.comp (tendsto_add_atTop_nat m)).comp hψ.tendsto_atTop
    rw [UniqueSequentialLimitsSpace.eq_of_tendsto this hz']
    exact hz'Q
  obtain ⟨n, rfl⟩ : z ∈ range c := hc ▸ hzC
  exact hexcl n (hzQ n).1

end TopologyByExample.DispersionSetWellFiltered

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.DomainTheoryLandmarks
section _Consolidated_013

/-!
# Landmark theorems in non-Hausdorff topology and domain theory

This file formalises seven classical and modern landmark theorems in non-Hausdorff topology
and domain theory on top of `TopologyByExample.Theorems.DomainTheoryCore`:

1. **Hofmann–Mislove theorem** (`hofmannMisloveEquiv`): in a sober space, the compact
   saturated subsets are in order-reversing bijection with the Scott-open filters of open sets.
2. **Hofmann–Lawson & Xi–Lawson / Xu–Shen–Xi–Zhao (2020) theorems**
   (`sober_coreCompact_iff_sober_locallyCompact`,
   `locallyCompactSpace_of_wellFiltered_of_coreCompact`,
   `soberSpace_of_wellFiltered_of_coreCompact`): every well-filtered core-compact space is
   locally compact, and if $T_0$ it is sober.
3. **Continuous and algebraic domain characterisations (Erné / Lawson / Scott)**
   (`cSpace_dSpace_iff_continuousDcpo_scott`, `bSpace_dSpace_iff_algebraicDcpo_scott`):
   $C$-spaces (resp. $B$-spaces) that are $d$-spaces are precisely the continuous (resp.
   algebraic) dcpos equipped with their Scott topology.
4. **Erné's ABC and Alexandrov–Kripke equivalences**
   (`alexandrovDiscrete_iff_tdSpace_and_cSpace`, `alexandrov_dSpace_iff_noStrictAscChain`,
   `alexandrov_noetherian_iff_finite_minimals`, `finite_iff_alexandrov_noetherian_dSpace`).
5. **Day–Kelly / Isbell exponentiability theorem**
   (`continuous_eval_scottOpens_of_coreCompact`, `curryOpensEquiv`,
   `coreCompactSpace_of_exponentiable_sierpinski`,
   `coreCompactSpace_iff_exponentiable_sierpinski`): a space is core-compact iff the
   Sierpiński space is exponentiable by it (with the Scott topology on its open-set lattice).
6. **Patch topology, stably compact spaces, and spectral duality (Nachbin / Hochster)**
   (`patchTopology_compact_t2`, `patchTopology_zeroDimensional`, `spectralSpace_iff_study`,
   `spectral_t1_iff_stone`, `stablyCompact_t1_iff_compact_t2`).
7. **Kleene fixed-point theorem on $d$-spaces** (`kleene_leastFixedPoint`): every continuous
   self-map of a $d$-space with a bottom element has a least pre-fixed (hence least fixed)
   point given by the supremum of the iterates of the bottom element.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u v

/-! ### Shared helper lemmas -/

section Helpers

/-- Every finite subset of a nonempty directed set under a transitive relation has an upper bound
in the set. -/
private theorem exists_upper_bound_of_directedOn {α : Type*} {r : α → α → Prop}
    (hr : ∀ {a b c : α}, r a b → r b c → r a c)
    {𝒟 : Set α} (h𝒟ne : 𝒟.Nonempty) (h𝒟dir : DirectedOn r 𝒟)
    {s : Set α} (hs : s ⊆ 𝒟) (hsfin : s.Finite) :
    ∃ d ∈ 𝒟, ∀ a ∈ s, r a d := by
  classical
  have hfin : ∀ t : Finset α, (t : Set α) ⊆ 𝒟 → ∃ d ∈ 𝒟, ∀ a ∈ t, r a d := by
    intro t
    induction t using Finset.induction_on with
    | empty =>
      intro _
      obtain ⟨d₀, hd₀⟩ := h𝒟ne
      exact ⟨d₀, hd₀, by simp⟩
    | @insert a t _ ih =>
      intro ht
      obtain ⟨d₁, hd₁, ht₁⟩ := ih ((Finset.coe_subset.2 (Finset.subset_insert a t)).trans ht)
      obtain ⟨d₂, hd₂, h1, h2⟩ := h𝒟dir d₁ hd₁ a (ht (Finset.mem_insert_self a t))
      refine ⟨d₂, hd₂, fun b hb ↦ ?_⟩
      rcases Finset.mem_insert.1 hb with rfl | hbt
      · exact h2
      · exact hr (ht₁ b hbt) h1
  obtain ⟨d, hd, hbound⟩ := hfin hsfin.toFinset fun a ha ↦ hs (hsfin.mem_toFinset.1 ha)
  exact ⟨d, hd, fun a ha ↦ hbound a (hsfin.mem_toFinset.2 ha)⟩

/-- In a well-filtered space, the intersection of any nonempty filtered family of compact
saturated sets is compact and saturated. -/
theorem isCompact_and_isSaturated_sInter_of_wellFiltered {X : Type u} [TopologicalSpace X]
    [WellFilteredSpace X] {𝒦 : Set (Set X)} (h𝒦ne : 𝒦.Nonempty) (h𝒦dir : DirectedOn (· ⊇ ·) 𝒦)
    (h𝒦 : ∀ K ∈ 𝒦, IsCompact K ∧ IsSaturated K) :
    IsCompact (⋂₀ 𝒦) ∧ IsSaturated (⋂₀ 𝒦) := by
  refine ⟨isCompact_iff_finite_subcover.2 fun U hU hcov ↦ ?_,
    isSaturated_sInter fun K hK ↦ (h𝒦 K hK).2⟩
  obtain ⟨K, hK, hKU⟩ := WellFilteredSpace.exists_subset_of_sInter_subset 𝒦 h𝒦ne h𝒦dir h𝒦
    (⋃ i, U i) (isOpen_iUnion hU) hcov
  obtain ⟨t, ht⟩ := (h𝒦 K hK).1.elim_finite_subcover U hU hKU
  exact ⟨t, (sInter_subset_of_mem hK).trans ht⟩

end Helpers

/-! ### 1. Hofmann–Mislove theorem -/

section HofmannMislove

variable {X : Type u} [TopologicalSpace X]

/-- Predicate characterising a Scott-open filter of open subsets of `X`. -/
def IsScottOpenOpenFilter (ℱ : Set (Set X)) : Prop :=
  (∀ U ∈ ℱ, IsOpen U) ∧
  ℱ.Nonempty ∧
  (∀ U ∈ ℱ, ∀ V : Set X, IsOpen V → U ⊆ V → V ∈ ℱ) ∧
  (∀ U ∈ ℱ, ∀ V ∈ ℱ, U ∩ V ∈ ℱ) ∧
  (∀ 𝒟 : Set (Set X), 𝒟.Nonempty → DirectedOn (· ⊆ ·) 𝒟 →
    (∀ D ∈ 𝒟, IsOpen D) → ⋃₀ 𝒟 ∈ ℱ → ∃ D ∈ 𝒟, D ∈ ℱ)

/-- The subtype of Scott-open filters of open subsets of `X`. -/
abbrev ScottOpenOpenFilter (X : Type u) [TopologicalSpace X] : Type u :=
  {ℱ : Set (Set X) // IsScottOpenOpenFilter ℱ}

/-- The subtype of compact saturated subsets of `X`. -/
abbrev CompactSaturated (X : Type u) [TopologicalSpace X] : Type u :=
  {K : Set X // IsCompact K ∧ IsSaturated K}

/-- The open-neighbourhood filter `{U | IsOpen U ∧ K ⊆ U}` of a compact saturated set is a
Scott-open filter of open sets. -/
theorem isScottOpenOpenFilter_nhdsOpens (K : CompactSaturated X) :
    IsScottOpenOpenFilter {U : Set X | IsOpen U ∧ K.val ⊆ U} := by
  refine ⟨fun _ hU ↦ hU.1, ⟨univ, isOpen_univ, subset_univ _⟩,
    fun _ hU _ hV hUV ↦ ⟨hV, hU.2.trans hUV⟩,
    fun _ hU _ hV ↦ ⟨hU.1.inter hV.1, subset_inter hU.2 hV.2⟩, ?_⟩
  intro 𝒟 h𝒟ne h𝒟dir h𝒟open hcov
  have hKcov : K.val ⊆ ⋃ D ∈ 𝒟, D := by
    simpa [sUnion_eq_biUnion] using hcov.2
  obtain ⟨𝒢, h𝒢sub, h𝒢fin, hKsub⟩ :=
    K.property.1.elim_finite_subcover_image (fun D hD ↦ h𝒟open D hD) hKcov
  obtain ⟨D, hD𝒟, hDbound⟩ :=
    exists_upper_bound_of_directedOn (fun h1 h2 ↦ h1.trans h2) h𝒟ne h𝒟dir h𝒢sub h𝒢fin
  refine ⟨D, hD𝒟, h𝒟open D hD𝒟, hKsub.trans (iUnion₂_subset hDbound)⟩

/-- **Hofmann–Mislove theorem**: in a sober space, `K ↦ {U | IsOpen U ∧ K.val ⊆ U}` and
`ℱ ↦ ⋂₀ ℱ.val` form a bijection between compact saturated subsets and Scott-open filters of
open sets. -/
def hofmannMisloveEquiv [SoberSpace X] : CompactSaturated X ≃ ScottOpenOpenFilter X where
  toFun K := ⟨{U : Set X | IsOpen U ∧ K.val ⊆ U}, isScottOpenOpenFilter_nhdsOpens K⟩
  invFun ℱ :=
    let h := hofmannMislove_sInter_compact_and_mem ℱ.property.1 ℱ.property.2.1
      ℱ.property.2.2.1 ℱ.property.2.2.2.1 ℱ.property.2.2.2.2
    ⟨⋂₀ ℱ.val, h.1, h.2.1⟩
  left_inv K := Subtype.ext K.property.2
  right_inv ℱ := by
    apply Subtype.ext
    ext U
    have h := hofmannMislove_sInter_compact_and_mem ℱ.property.1 ℱ.property.2.1
      ℱ.property.2.2.1 ℱ.property.2.2.2.1 ℱ.property.2.2.2.2
    exact ⟨fun ⟨hU, hsub⟩ ↦ h.2.2 U hU hsub, fun hU ↦ ⟨ℱ.property.1 U hU, sInter_subset_of_mem hU⟩⟩

/-- The forward Hofmann–Mislove map is order-reversing. -/
theorem hofmannMisloveEquiv_subset_iff [SoberSpace X] (K₁ K₂ : CompactSaturated X) :
    K₁.val ⊆ K₂.val ↔ (hofmannMisloveEquiv K₂).val ⊆ (hofmannMisloveEquiv K₁).val := by
  constructor
  · intro h U ⟨hU, hK₂U⟩
    exact ⟨hU, h.trans hK₂U⟩
  · intro h
    rw [← K₁.property.2, ← K₂.property.2]
    exact sInter_subset_sInter h

/-- The inverse Hofmann–Mislove map is order-reversing. -/
theorem hofmannMisloveEquiv_symm_subset_iff [SoberSpace X] (ℱ₁ ℱ₂ : ScottOpenOpenFilter X) :
    ℱ₁.val ⊆ ℱ₂.val ↔ (hofmannMisloveEquiv.symm ℱ₂).val ⊆ (hofmannMisloveEquiv.symm ℱ₁).val := by
  constructor
  · intro h
    exact sInter_subset_sInter h
  · intro h
    have hiff := hofmannMisloveEquiv_subset_iff (hofmannMisloveEquiv.symm ℱ₂)
      (hofmannMisloveEquiv.symm ℱ₁)
    simpa using hiff.1 h

end HofmannMislove

/-! ### 2. Hofmann–Lawson and Xi–Lawson / Xu–Shen–Xi–Zhao (2020) theorems -/

section HofmannXiLawson

variable {X : Type u} [TopologicalSpace X]

/-- **Hofmann–Lawson equivalence**: for sober spaces, core-compactness and local compactness
coincide. -/
theorem sober_coreCompact_iff_sober_locallyCompact :
    (SoberSpace X ∧ CoreCompactSpace X) ↔ (SoberSpace X ∧ LocallyCompactSpace X) :=
  ⟨fun ⟨hS, _⟩ ↦ ⟨hS, locallyCompactSpace_of_sober_of_coreCompact⟩,
   fun ⟨hS, _⟩ ↦ ⟨hS, coreCompactSpace_of_locallyCompactSpace⟩⟩

/-- Key Xi–Lawson / Xu–Shen–Xi–Zhao lemma: in a well-filtered space, if `U : ℕ → Set X` is a
sequence of open sets with `WayBelowOpen (U (n + 1)) (U n)` for all `n`, then any open set
containing `⋂ n, U n` already contains some `U n`. -/
private theorem exists_subset_of_iInter_wayBelowOpen_subset [WellFilteredSpace X]
    {U : ℕ → Set X} (hUopen : ∀ n, IsOpen (U n)) (hwb : ∀ n, WayBelowOpen (U (n + 1)) (U n))
    {O : Set X} (hO : IsOpen O) (hsub : (⋂ n, U n) ⊆ O) :
    ∃ n : ℕ, U n ⊆ O := by
  have hanti : Antitone U := antitone_nat_of_succ_le fun n ↦ (hwb n).1
  by_contra hnot
  push Not at hnot
  have hmeetO : ∀ n : ℕ, (Oᶜ ∩ U n).Nonempty := fun n ↦ by
    obtain ⟨x, hxU, hxO⟩ := not_subset.1 (hnot n)
    exact ⟨x, hxO, hxU⟩
  let P : Set (Set X) := {F : Set X | F ⊆ Oᶜ ∧ IsClosed F ∧ ∀ n : ℕ, (F ∩ U n).Nonempty}
  have hOP : Oᶜ ∈ P := ⟨subset_rfl, hO.isClosed_compl, hmeetO⟩
  have hchain : ∀ c ⊆ P, IsChain (· ⊇ ·) c → ∃ lb ∈ P, ∀ C ∈ c, lb ⊆ C := by
    intro c hc hch
    by_cases hcne : c.Nonempty
    · refine ⟨⋂₀ c, ⟨?_, isClosed_sInter fun C hC ↦ (hc hC).2.1, fun n ↦ ?_⟩,
        fun C hC ↦ sInter_subset_of_mem hC⟩
      · obtain ⟨C₀, hC₀⟩ := hcne
        exact (sInter_subset_of_mem hC₀).trans (hc hC₀).1
      · by_contra hempty
        rw [Set.not_nonempty_iff_eq_empty] at hempty
        have hcov : U n ⊆ ⋃₀ ((fun C : Set X ↦ Cᶜ) '' c) := by
          intro x hxU
          have hxnot : x ∉ ⋂₀ c := fun hxinter ↦ by
            have : x ∈ ⋂₀ c ∩ U n := ⟨hxinter, hxU⟩
            rw [hempty] at this
            exact this
          rw [mem_sInter] at hxnot
          push Not at hxnot
          obtain ⟨C, hCc, hxC⟩ := hxnot
          exact mem_sUnion.2 ⟨Cᶜ, ⟨C, hCc, rfl⟩, hxC⟩
        have hopen_img : ∀ W ∈ (fun C : Set X ↦ Cᶜ) '' c, IsOpen W := by
          rintro _ ⟨C, hCc, rfl⟩
          exact (hc hCc).2.1.isOpen_compl
        obtain ⟨𝒢, h𝒢sub, h𝒢fin, hUcov⟩ := (hwb n).2 _ hopen_img hcov
        have h𝒢dir : DirectedOn (· ⊆ ·) ((fun C : Set X ↦ Cᶜ) '' c) := by
          rintro _ ⟨C₁, hC₁, rfl⟩ _ ⟨C₂, hC₂, rfl⟩
          rcases hch.total hC₁ hC₂ with h12 | h21
          · exact ⟨C₂ᶜ, ⟨C₂, hC₂, rfl⟩, compl_subset_compl.2 h12, subset_rfl⟩
          · exact ⟨C₁ᶜ, ⟨C₁, hC₁, rfl⟩, subset_rfl, compl_subset_compl.2 h21⟩
        obtain ⟨_, ⟨C_min, hCmin, rfl⟩, hbound⟩ :=
          exists_upper_bound_of_directedOn (fun h1 h2 ↦ h1.trans h2) (hcne.image _) h𝒢dir
            h𝒢sub h𝒢fin
        obtain ⟨x, hxCmin, hxU⟩ := (hc hCmin).2.2 (n + 1)
        obtain ⟨W, hW𝒢, hxW⟩ := mem_sUnion.1 (hUcov hxU)
        exact hbound W hW𝒢 hxW hxCmin
    · rw [Set.not_nonempty_iff_eq_empty] at hcne
      exact ⟨Oᶜ, hOP, by simp [hcne]⟩
  obtain ⟨A, _, hAmin⟩ := zorn_superset_nonempty P (fun c hc hch _ ↦ hchain c hc hch.symm) Oᶜ hOP
  have hAP : A ∈ P := hAmin.prop
  have hmin_open : ∀ W : Set X, IsOpen W → (A ∩ W).Nonempty → ∃ N : ℕ, A ∩ U N ⊆ W := by
    intro W hW ⟨x₀, hx₀A, hx₀W⟩
    by_contra hall
    push Not at hall
    have hmeet : ∀ n : ℕ, ((A ∩ Wᶜ) ∩ U n).Nonempty := fun n ↦ by
      obtain ⟨x, ⟨hxA, hxU⟩, hxW⟩ := not_subset.1 (hall n)
      exact ⟨x, ⟨hxA, hxW⟩, hxU⟩
    have hmem : A ∩ Wᶜ ∈ P :=
      ⟨inter_subset_left.trans hAP.1, hAP.2.1.inter hW.isClosed_compl, hmeet⟩
    have hEq : A ∩ Wᶜ = A := (hAmin.eq_of_ge hmem inter_subset_left).symm
    have : x₀ ∈ A ∩ Wᶜ := hEq.symm ▸ hx₀A
    exact this.2 hx₀W
  choose a haA haU using hAP.2.2
  let T : ℕ → Set X := fun m ↦ {x : X | ∃ k : ℕ, m ≤ k ∧ x = a k}
  have hTcomp : ∀ m : ℕ, IsCompact (T m) := by
    intro m
    classical
    refine isCompact_iff_finite_subcover.2 fun {ι} W hW hcov ↦ ?_
    have ham : a m ∈ T m := ⟨m, le_rfl, rfl⟩
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov ham)
    obtain ⟨N, hN⟩ := hmin_open (W i₀) (hW i₀) ⟨a m, haA m, hi₀⟩
    have hidx : ∀ k : ℕ, m ≤ k → ∃ i : ι, a k ∈ W i := fun k hmk ↦
      mem_iUnion.1 (hcov ⟨k, hmk, rfl⟩)
    let M : ℕ := max m N
    let s : Finset ℕ := Finset.Ico m M
    let chooseIdx : ∀ k ∈ s, ι := fun k hk ↦ (hidx k (Finset.mem_Ico.1 hk).1).choose
    let t : Finset ι := insert i₀ (s.attach.image fun k ↦ chooseIdx k.val k.property)
    refine ⟨t, ?_⟩
    rintro _ ⟨k, hmk, rfl⟩
    by_cases hk : k < M
    · have hks : k ∈ s := Finset.mem_Ico.2 ⟨hmk, hk⟩
      have hmem : chooseIdx k hks ∈ t :=
        Finset.mem_insert_of_mem (Finset.mem_image.2 ⟨⟨k, hks⟩, Finset.mem_attach _ _, rfl⟩)
      exact mem_iUnion₂.2 ⟨chooseIdx k hks, hmem, (hidx k hmk).choose_spec⟩
    · have hNk : N ≤ k := (le_max_right m N).trans (Nat.le_of_not_lt hk)
      have haN : a k ∈ A ∩ U N := ⟨haA k, hanti hNk (haU k)⟩
      exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self i₀ _, hN haN⟩
  let K : ℕ → Set X := fun m ↦ saturation (T m)
  have hKanti : Antitone K := fun m n hmn x hx ↦ by
    obtain ⟨y, ⟨k, hnk, rfl⟩, hyx⟩ := mem_saturation_iff.1 hx
    exact mem_saturation_iff.2 ⟨a k, ⟨k, hmn.trans hnk, rfl⟩, hyx⟩
  have hKsubU : ∀ m : ℕ, K m ⊆ U m := by
    intro m x hx
    obtain ⟨y, ⟨k, hmk, rfl⟩, hyx⟩ := mem_saturation_iff.1 hx
    exact specLE_iff_forall_isOpen.1 hyx (U m) (hUopen m) (hanti hmk (haU k))
  let 𝒦 : Set (Set X) := range K
  have h𝒦dir : DirectedOn (· ⊇ ·) 𝒦 := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨K (max m n), ⟨max m n, rfl⟩, hKanti (le_max_left m n), hKanti (le_max_right m n)⟩
  have h𝒦prop : ∀ C ∈ 𝒦, IsCompact C ∧ IsSaturated C := by
    rintro _ ⟨m, rfl⟩
    exact ⟨IsCompact.saturation (hTcomp m), isSaturated_saturation (T m)⟩
  have h𝒦sub : ⋂₀ 𝒦 ⊆ O := by
    intro x hx
    refine hsub (mem_iInter.2 fun m ↦ hKsubU m (hx (K m) ⟨m, rfl⟩))
  obtain ⟨_, ⟨m, rfl⟩, hmO⟩ :=
    WellFilteredSpace.exists_subset_of_sInter_subset 𝒦 ⟨K 0, 0, rfl⟩ h𝒦dir h𝒦prop O hO h𝒦sub
  have hamK : a m ∈ K m := subset_saturation (T m) ⟨m, le_rfl, rfl⟩
  exact hAP.1 (haA m) (hmO hamK)

/-- **Xi–Lawson / Xu–Shen–Xi–Zhao (2020) local compactness theorem**: every well-filtered
core-compact space is locally compact. -/
theorem locallyCompactSpace_of_wellFiltered_of_coreCompact [WellFilteredSpace X]
    [CoreCompactSpace X] : LocallyCompactSpace X where
  local_compact_nhds x n hn := by
    obtain ⟨U, hUn, hU, hxU⟩ := mem_nhds_iff.1 hn
    obtain ⟨V₀, hV₀, hxV₀, hV₀U⟩ := CoreCompactSpace.exists_wayBelowOpen U hU x hxU
    let step : ∀ W : {W : Set X // IsOpen W ∧ WayBelowOpen V₀ W},
        {W' : Set X // IsOpen W' ∧ WayBelowOpen V₀ W' ∧ WayBelowOpen W' W.val} := fun W ↦
      let h := CoreCompactSpace.interpolate W.property.1 W.property.2
      ⟨h.choose, h.choose_spec⟩
    let Wseq : ℕ → {W : Set X // IsOpen W ∧ WayBelowOpen V₀ W} :=
      Nat.rec ⟨U, hU, hV₀U⟩ fun _ prev ↦
        ⟨(step prev).val, (step prev).property.1, (step prev).property.2.1⟩
    have hstep_wb : ∀ n : ℕ, WayBelowOpen (Wseq (n + 1)).val (Wseq n).val :=
      fun n ↦ (step (Wseq n)).property.2.2
    have hKcomp : IsCompact (⋂ n : ℕ, (Wseq n).val) := by
      refine isCompact_iff_finite_subcover.2 fun {ι} W hW hcov ↦ ?_
      obtain ⟨n, hn⟩ := exists_subset_of_iInter_wayBelowOpen_subset (fun k ↦ (Wseq k).property.1)
        hstep_wb (isOpen_iUnion hW) hcov
      have hcov' : (Wseq n).val ⊆ ⋃₀ (range W) := by
        simpa [sUnion_range] using hn
      obtain ⟨𝒢, h𝒢sub, h𝒢fin, hcov1⟩ :=
        (hstep_wb n).2 (range W) (by rintro _ ⟨i, rfl⟩; exact hW i) hcov'
      classical
      have hpick : ∀ G : 𝒢, ∃ i : ι, W i = G.val := fun G ↦ h𝒢sub G.property
      choose idx hidx using hpick
      let t : Finset ι :=
        (h𝒢fin.toFinset.attach.image fun G ↦ idx ⟨G.val, h𝒢fin.mem_toFinset.1 G.property⟩)
      refine ⟨t, fun y hy ↦ ?_⟩
      obtain ⟨G, hG𝒢, hyG⟩ := mem_sUnion.1 (hcov1 (mem_iInter.1 hy (n + 1)))
      have hi : idx ⟨G, hG𝒢⟩ ∈ t :=
        Finset.mem_image.2 ⟨⟨G, h𝒢fin.mem_toFinset.2 hG𝒢⟩, Finset.mem_attach _ _, rfl⟩
      exact mem_iUnion₂.2 ⟨idx ⟨G, hG𝒢⟩, hi, (hidx ⟨G, hG𝒢⟩).symm ▸ hyG⟩
    refine ⟨⋂ n : ℕ, (Wseq n).val, ?_, ?_, hKcomp⟩
    · refine mem_nhds_iff.2 ⟨V₀, ?_, hV₀, hxV₀⟩
      intro y hyV₀
      exact mem_iInter.2 fun n ↦ (Wseq n).property.2.1 hyV₀
    · exact (iInter_subset (fun n ↦ (Wseq n).val) 0).trans hUn

/-- **Xi–Lawson / Xu–Shen–Xi–Zhao (2020) theorem**: every well-filtered $T_0$ core-compact space
is sober. -/
theorem soberSpace_of_wellFiltered_of_coreCompact [T0Space X] [WellFilteredSpace X]
    [CoreCompactSpace X] : SoberSpace X :=
  have : LocallyCompactSpace X := locallyCompactSpace_of_wellFiltered_of_coreCompact
  soberSpace_of_wellFiltered_of_locallyCompact

end HofmannXiLawson

/-! ### 3. Continuous and algebraic domain characterisations (Erné / Lawson / Scott) -/

section ContinuousAlgebraicDomains

variable {X : Type u} [TopologicalSpace X]

/-- The order-theoretic way-below relation `x ≪ y` in the specialisation preorder of `X`:
for every nonempty directed set `D` with least upper bound `s` above `y`, some element of `D`
lies above `x`. -/
def SpecWayBelow (x y : X) : Prop :=
  ∀ D : Set X, D.Nonempty → DirectedOn SpecLE D → ∀ s : X, IsSpecLUB D s → SpecLE y s →
    ∃ d ∈ D, SpecLE x d

/-- `SpecWayBelow x y` implies `SpecLE x y`. -/
theorem SpecWayBelow.specLE {x y : X} (h : SpecWayBelow x y) : SpecLE x y := by
  have hdir : DirectedOn SpecLE ({y} : Set X) := by
    intro a ha b hb
    rw [mem_singleton_iff.1 ha, mem_singleton_iff.1 hb]
    exact ⟨y, rfl, specLE_refl y, specLE_refl y⟩
  have hlub : IsSpecLUB ({y} : Set X) y :=
    ⟨fun d hd ↦ by rw [mem_singleton_iff.1 hd]; exact specLE_refl y, fun u hu ↦ hu y rfl⟩
  obtain ⟨d, hd, hxd⟩ := h {y} (singleton_nonempty y) hdir y hlub (specLE_refl y)
  rwa [mem_singleton_iff.1 hd] at hxd

/-- Monotonicity of `SpecWayBelow` in both arguments. -/
theorem SpecWayBelow.mono {x' x y y' : X} (hx : SpecLE x' x) (h : SpecWayBelow x y)
    (hy : SpecLE y y') : SpecWayBelow x' y' :=
  fun D hDne hDdir s hs hy's ↦ by
    obtain ⟨d, hd, hxd⟩ := h D hDne hDdir s hs (hy.trans hy's)
    exact ⟨d, hd, hx.trans hxd⟩

/-- `X` is a dcpo under its specialisation order: it is $T_0$ and every nonempty directed subset
has a specialisation least upper bound. -/
def IsSpecDcpo (X : Type u) [TopologicalSpace X] : Prop :=
  T0Space X ∧ ∀ D : Set X, D.Nonempty → DirectedOn SpecLE D → ∃ s : X, IsSpecLUB D s

/-- `X` is a continuous dcpo under its specialisation order: it is a dcpo and for every `x`,
`{y | SpecWayBelow y x}` is nonempty, directed, and has `x` as its least upper bound. -/
def IsContinuousDcpo (X : Type u) [TopologicalSpace X] : Prop :=
  IsSpecDcpo X ∧ ∀ x : X,
    ({y : X | SpecWayBelow y x}).Nonempty ∧
    DirectedOn SpecLE {y : X | SpecWayBelow y x} ∧
    IsSpecLUB {y : X | SpecWayBelow y x} x

/-- `X` is an algebraic dcpo under its specialisation order: it is a dcpo and for every `x`,
the compact elements `{y | SpecWayBelow y y ∧ SpecLE y x}` below `x` form a nonempty directed
set with least upper bound `x`. -/
def IsAlgebraicDcpo (X : Type u) [TopologicalSpace X] : Prop :=
  IsSpecDcpo X ∧ ∀ x : X,
    ({y : X | SpecWayBelow y y ∧ SpecLE y x}).Nonempty ∧
    DirectedOn SpecLE {y : X | SpecWayBelow y y ∧ SpecLE y x} ∧
    IsSpecLUB {y : X | SpecWayBelow y y ∧ SpecLE y x} x

/-- A dcpo equipped with its Scott topology is a $d$-space. -/
private theorem dSpace_of_isSpecDcpo_of_scott (hdcpo : IsSpecDcpo X) [ScottTopologySpace X] :
    DSpace X where
  t0 := hdcpo.1
  exists_lub_and_mem_closure D hDne hDdir := by
    obtain ⟨s, hs⟩ := hdcpo.2 D hDne hDdir
    refine ⟨s, hs, mem_closure_iff.2 fun U hU hsU ↦ ?_⟩
    have hUscott := (ScottTopologySpace.isOpen_iff_isScottOpenSpec U).1 hU
    obtain ⟨d, hdD, hdU⟩ := hUscott.2 D hDne hDdir s hs hsU
    exact ⟨d, hdU, hdD⟩

/-- Interpolation of `SpecWayBelow` in a continuous dcpo. -/
private theorem specWayBelow_interpolate (hcont : IsContinuousDcpo X) {y x : X}
    (hyx : SpecWayBelow y x) : ∃ z : X, SpecWayBelow y z ∧ SpecWayBelow z x := by
  let I : Set X := {w : X | ∃ z : X, SpecWayBelow w z ∧ SpecWayBelow z x}
  have hIne : I.Nonempty := by
    obtain ⟨z, hzx⟩ := (hcont.2 x).1
    obtain ⟨w, hwz⟩ := (hcont.2 z).1
    exact ⟨w, z, hwz, hzx⟩
  have hIdir : DirectedOn SpecLE I := by
    rintro w₁ ⟨z₁, hw₁, hz₁⟩ w₂ ⟨z₂, hw₂, hz₂⟩
    obtain ⟨z₃, hz₃, h1, h2⟩ := (hcont.2 x).2.1 z₁ hz₁ z₂ hz₂
    obtain ⟨w₃, hw₃, h3, h4⟩ :=
      (hcont.2 z₃).2.1 w₁ (hw₁.mono (specLE_refl _) h1) w₂ (hw₂.mono (specLE_refl _) h2)
    exact ⟨w₃, ⟨z₃, hw₃, hz₃⟩, h3, h4⟩
  have hIlub : IsSpecLUB I x := by
    refine ⟨?_, ?_⟩
    · rintro w ⟨z, hwz, hzx⟩
      exact hwz.specLE.trans hzx.specLE
    · intro u hu
      refine (hcont.2 x).2.2.2 u fun z hzx ↦ ?_
      exact (hcont.2 z).2.2.2 u fun w hwz ↦ hu w ⟨z, hwz, hzx⟩
  obtain ⟨w, ⟨z, hwz, hzx⟩, hyw⟩ := hyx I hIne hIdir x hIlub (specLE_refl x)
  exact ⟨z, hwz.mono hyw (specLE_refl z), hzx⟩

/-- In a $C$-space that is a $d$-space, `SpecWayBelow y x` holds iff
`x ∈ interior (saturation {y})`. -/
theorem specWayBelow_iff_mem_interior_saturation [CSpace X] [DSpace X] {y x : X} :
    SpecWayBelow y x ↔ x ∈ interior (saturation ({y} : Set X)) := by
  have : T0Space X := DSpace.t0
  constructor
  · intro hyx
    let Dx : Set X := {z : X | x ∈ interior (saturation ({z} : Set X))}
    have hDxne : Dx.Nonempty := by
      obtain ⟨z, _, hz⟩ := CSpace.exists_mem_interior_saturation univ isOpen_univ x trivial
      exact ⟨z, hz⟩
    have hDxdir : DirectedOn SpecLE Dx := by
      intro z₁ hz₁ z₂ hz₂
      have hopen : IsOpen (interior (saturation ({z₁} : Set X)) ∩
          interior (saturation ({z₂} : Set X))) := isOpen_interior.inter isOpen_interior
      obtain ⟨z₃, ⟨h1, h2⟩, hz₃⟩ :=
        CSpace.exists_mem_interior_saturation _ hopen x ⟨hz₁, hz₂⟩
      refine ⟨z₃, hz₃, ?_, ?_⟩
      · simpa [saturation_singleton_eq] using interior_subset h1
      · simpa [saturation_singleton_eq] using interior_subset h2
    have hDxlub : IsSpecLUB Dx x := by
      refine ⟨fun z hz ↦ by simpa [saturation_singleton_eq] using interior_subset hz, fun u hu ↦ ?_⟩
      by_contra hnot
      obtain ⟨z, hzu, hzint⟩ :=
        CSpace.exists_mem_interior_saturation _ isClosed_closure.isOpen_compl x hnot
      exact hzu (hu z hzint)
    obtain ⟨z, hzDx, hyz⟩ := hyx Dx hDxne hDxdir x hDxlub (specLE_refl x)
    have hsub : saturation ({z} : Set X) ⊆ saturation ({y} : Set X) := by
      intro w hw
      simp only [saturation_singleton_eq, mem_ofPred_eq] at hw ⊢
      exact hyz.trans hw
    exact interior_mono hsub hzDx
  · intro hxint D hDne hDdir s hs hxs
    obtain ⟨s', hs', hs'cl⟩ := DSpace.exists_lub_and_mem_closure D hDne hDdir
    have hEq : s = s' := hs.eq hs'
    have hsint : s' ∈ interior (saturation ({y} : Set X)) :=
      specLE_iff_forall_isOpen.1 (hEq ▸ hxs) _ isOpen_interior hxint
    obtain ⟨d, hdint, hdD⟩ := mem_closure_iff.1 hs'cl _ isOpen_interior hsint
    exact ⟨d, hdD, by simpa [saturation_singleton_eq] using interior_subset hdint⟩

/-- **Continuous domain characterisation (Erné / Lawson / Scott)**: a topological space is a
$C$-space and a $d$-space iff it is a continuous dcpo equipped with its Scott topology. -/
theorem cSpace_dSpace_iff_continuousDcpo_scott :
    (CSpace X ∧ DSpace X) ↔ (IsContinuousDcpo X ∧ ScottTopologySpace X) := by
  constructor
  · rintro ⟨hC, hD⟩
    have : T0Space X := hD.t0
    refine ⟨⟨⟨hD.t0, fun D hDne hDdir ↦ ?_⟩, fun x ↦ ?_⟩, scottTopologySpace_of_cSpace_of_dSpace⟩
    · obtain ⟨s, hs, _⟩ := hD.exists_lub_and_mem_closure D hDne hDdir
      exact ⟨s, hs⟩
    · have hEq : {y : X | SpecWayBelow y x} = {y : X | x ∈ interior (saturation ({y} : Set X))} :=
        Set.ext fun _ ↦ specWayBelow_iff_mem_interior_saturation
      rw [hEq]
      refine ⟨?_, ?_, ?_⟩
      · obtain ⟨y, _, hy⟩ := CSpace.exists_mem_interior_saturation univ isOpen_univ x trivial
        exact ⟨y, hy⟩
      · intro z₁ hz₁ z₂ hz₂
        have hopen : IsOpen (interior (saturation ({z₁} : Set X)) ∩
            interior (saturation ({z₂} : Set X))) := isOpen_interior.inter isOpen_interior
        obtain ⟨z₃, ⟨h1, h2⟩, hz₃⟩ :=
          CSpace.exists_mem_interior_saturation _ hopen x ⟨hz₁, hz₂⟩
        refine ⟨z₃, hz₃, ?_, ?_⟩
        · simpa [saturation_singleton_eq] using interior_subset h1
        · simpa [saturation_singleton_eq] using interior_subset h2
      · refine ⟨fun z hz ↦ by simpa [saturation_singleton_eq] using interior_subset hz,
          fun u hu ↦ ?_⟩
        by_contra hnot
        obtain ⟨z, hzu, hzint⟩ :=
          CSpace.exists_mem_interior_saturation _ isClosed_closure.isOpen_compl x hnot
        exact hzu (hu z hzint)
  · rintro ⟨hcont, hscott⟩
    refine ⟨⟨fun U hU x hxU ↦ ?_⟩, dSpace_of_isSpecDcpo_of_scott hcont.1⟩
    have hUscott := (hscott.isOpen_iff_isScottOpenSpec U).1 hU
    obtain ⟨y, hyx, hyU⟩ :=
      hUscott.2 {y : X | SpecWayBelow y x} (hcont.2 x).1 (hcont.2 x).2.1 x (hcont.2 x).2.2 hxU
    have hWopen : IsOpen {z : X | SpecWayBelow y z} := by
      rw [hscott.isOpen_iff_isScottOpenSpec]
      refine ⟨isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ ha.mono (specLE_refl y) hab,
        fun D hDne hDdir s hs hys ↦ ?_⟩
      obtain ⟨w, hyw, hws⟩ := specWayBelow_interpolate hcont hys
      obtain ⟨d, hdD, hwd⟩ := hws D hDne hDdir s hs (specLE_refl s)
      exact ⟨d, hdD, hyw.mono (specLE_refl y) hwd⟩
    have hWsub : {z : X | SpecWayBelow y z} ⊆ saturation ({y} : Set X) := fun z hz ↦ by
      simpa [saturation_singleton_eq] using hz.specLE
    exact ⟨y, hyU, interior_maximal hWsub hWopen hyx⟩

/-- **Algebraic domain characterisation (Erné / Lawson / Scott)**: a topological space is a
$B$-space and a $d$-space iff it is an algebraic dcpo equipped with its Scott topology. -/
theorem bSpace_dSpace_iff_algebraicDcpo_scott :
    (BSpace X ∧ DSpace X) ↔ (IsAlgebraicDcpo X ∧ ScottTopologySpace X) := by
  constructor
  · rintro ⟨hB, hD⟩
    have : CSpace X := cSpace_of_bSpace
    have : T0Space X := hD.t0
    have hcomp_iff : ∀ y : X, SpecWayBelow y y ↔ IsOpen (saturation ({y} : Set X)) := by
      intro y
      rw [specWayBelow_iff_mem_interior_saturation]
      constructor
      · intro hyint
        have hsub : saturation ({y} : Set X) ⊆ interior (saturation ({y} : Set X)) := fun z hz ↦ by
          have hyz : SpecLE y z := by simpa [saturation_singleton_eq] using hz
          exact specLE_iff_forall_isOpen.1 hyz _ isOpen_interior hyint
        rw [← subset_antisymm interior_subset hsub]
        exact isOpen_interior
      · intro hopen
        rw [hopen.interior_eq]
        exact mem_saturation_singleton y
    refine ⟨⟨⟨hD.t0, fun D hDne hDdir ↦ ?_⟩, fun x ↦ ?_⟩, scottTopologySpace_of_cSpace_of_dSpace⟩
    · obtain ⟨s, hs, _⟩ := hD.exists_lub_and_mem_closure D hDne hDdir
      exact ⟨s, hs⟩
    · have hEq : {y : X | SpecWayBelow y y ∧ SpecLE y x} =
          {y : X | IsOpen (saturation ({y} : Set X)) ∧ x ∈ saturation ({y} : Set X)} := by
        ext y
        simp [hcomp_iff y, saturation_singleton_eq]
      rw [hEq]
      refine ⟨?_, ?_, ?_⟩
      · obtain ⟨y, _, hopen, hmem⟩ := BSpace.exists_open_saturation univ isOpen_univ x trivial
        exact ⟨y, hopen, hmem⟩
      · rintro y₁ ⟨h1open, h1mem⟩ y₂ ⟨h2open, h2mem⟩
        obtain ⟨z, ⟨hz1, hz2⟩, hzopen, hzmem⟩ :=
          BSpace.exists_open_saturation _ (h1open.inter h2open) x ⟨h1mem, h2mem⟩
        refine ⟨z, ⟨hzopen, hzmem⟩, ?_, ?_⟩
        · simpa [saturation_singleton_eq] using hz1
        · simpa [saturation_singleton_eq] using hz2
      · refine ⟨fun y hy ↦ by simpa [saturation_singleton_eq] using hy.2, fun u hu ↦ ?_⟩
        by_contra hnot
        obtain ⟨y, hyu, hyopen, hymem⟩ :=
          BSpace.exists_open_saturation _ isClosed_closure.isOpen_compl x hnot
        exact hyu (hu y ⟨hyopen, hymem⟩)
  · rintro ⟨halg, hscott⟩
    refine ⟨⟨fun U hU x hxU ↦ ?_⟩, dSpace_of_isSpecDcpo_of_scott halg.1⟩
    have hUscott := (hscott.isOpen_iff_isScottOpenSpec U).1 hU
    obtain ⟨y, ⟨hycomp, hyx⟩, hyU⟩ :=
      hUscott.2 {y : X | SpecWayBelow y y ∧ SpecLE y x} (halg.2 x).1 (halg.2 x).2.1 x
        (halg.2 x).2.2 hxU
    have hyopen : IsOpen (saturation ({y} : Set X)) := by
      rw [hscott.isOpen_iff_isScottOpenSpec]
      refine ⟨isSaturated_saturation {y}, fun D hDne hDdir s hs hys ↦ ?_⟩
      have hys' : SpecLE y s := by simpa [saturation_singleton_eq] using hys
      obtain ⟨d, hdD, hyd⟩ := hycomp D hDne hDdir s hs hys'
      exact ⟨d, hdD, by simpa [saturation_singleton_eq] using hyd⟩
    exact ⟨y, hyU, hyopen, by simpa [saturation_singleton_eq] using hyx⟩

end ContinuousAlgebraicDomains

/-! ### 4. Erné's ABC and Alexandrov–Kripke equivalences -/

section AlexandrovKripke

variable {X : Type u} [TopologicalSpace X]

/-- **Erné's ABC equivalence**: a $T_0$ space is Alexandrov-discrete iff it is both $T_D$ and a
$C$-space. -/
theorem alexandrovDiscrete_iff_tdSpace_and_cSpace [T0Space X] :
    AlexandrovDiscrete X ↔ TDSpace X ∧ CSpace X :=
  ⟨fun _ ↦
      have : BSpace X := bSpace_of_alexandrovDiscrete
      ⟨tdSpace_of_alexandrovDiscrete, cSpace_of_bSpace⟩,
   fun ⟨_, _⟩ ↦ alexandrovDiscrete_of_tdSpace_of_cSpace⟩

/-- **Alexandrov $d$-space equivalence**: a $T_0$ Alexandrov-discrete space is a $d$-space iff
its specialisation order admits no strictly ascending $\omega$-chain. -/
theorem alexandrov_dSpace_iff_noStrictAscChain [T0Space X] [AlexandrovDiscrete X] :
    DSpace X ↔ ¬ ∃ f : ℕ → X, ∀ n, SpecLE (f n) (f (n + 1)) ∧ f n ≠ f (n + 1) := by
  have hopen_sat : ∀ x : X, IsOpen (saturation ({x} : Set X)) := fun x ↦
    isOpen_sInter fun _ hW ↦ hW.1
  constructor
  · rintro hD ⟨f, hf⟩
    have hmono : ∀ {m n : ℕ}, m ≤ n → SpecLE (f m) (f n) := by
      intro m n hmn
      induction hmn with
      | refl => exact specLE_refl _
      | step _ ih => exact ih.trans (hf _).1
    let D : Set X := range f
    have hDdir : DirectedOn SpecLE D := by
      rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
      exact ⟨f (max m n), ⟨max m n, rfl⟩, hmono (le_max_left m n), hmono (le_max_right m n)⟩
    obtain ⟨s, hs, hscl⟩ := hD.exists_lub_and_mem_closure D ⟨f 0, 0, rfl⟩ hDdir
    obtain ⟨_, hmem, ⟨k, rfl⟩⟩ :=
      mem_closure_iff.1 hscl (saturation ({s} : Set X)) (hopen_sat s) (mem_saturation_singleton s)
    have hsk : SpecLE s (f k) := by simpa [saturation_singleton_eq] using hmem
    have hk1s : SpecLE (f (k + 1)) s := hs.1 _ ⟨k + 1, rfl⟩
    have hEq : f (k + 1) = f k := SpecLE.antisymm (hk1s.trans hsk) (hf k).1
    exact (hf k).2 hEq.symm
  · intro hno
    refine ⟨inferInstance, fun D hDne hDdir ↦ ?_⟩
    have hex_max : ∃ s ∈ D, ∀ d ∈ D, SpecLE d s := by
      by_contra hnomax
      push Not at hnomax
      have hstep : ∀ x : D, ∃ y : D, SpecLE x.val y.val ∧ x.val ≠ y.val := by
        intro x
        obtain ⟨d, hdD, hnotle⟩ := hnomax x.val x.property
        obtain ⟨z, hzD, hxz, hdz⟩ := hDdir x.val x.property d hdD
        refine ⟨⟨z, hzD⟩, hxz, fun hEq ↦ hnotle (hEq ▸ hdz)⟩
      obtain ⟨x₀, hx₀⟩ := hDne
      let seq : ℕ → D := Nat.rec ⟨x₀, hx₀⟩ fun _ prev ↦ (hstep prev).choose
      exact hno ⟨fun n ↦ (seq n).val, fun n ↦ (hstep (seq n)).choose_spec⟩
    obtain ⟨s, hsD, hsmax⟩ := hex_max
    exact ⟨s, ⟨hsmax, fun u hu ↦ hu s hsD⟩, subset_closure hsD⟩

/-- **Alexandrov Noetherian equivalence**: an Alexandrov-discrete space is Noetherian iff
every saturated set is a finite union of principal upper sets generated by elements inside it. -/
theorem alexandrov_noetherian_iff_finite_minimals [AlexandrovDiscrete X] :
    NoetherianSpace X ↔
      ∀ U : Set X, IsSaturated U →
        ∃ F : Finset X, (F : Set X) ⊆ U ∧ U = ⋃ x ∈ F, saturation {x} := by
  have hopen_sat : ∀ x : X, IsOpen (saturation ({x} : Set X)) := fun x ↦
    isOpen_sInter fun _ hW ↦ hW.1
  constructor
  · intro hNoeth U hUsat
    classical
    have hcov : U ⊆ ⋃ x ∈ U, saturation ({x} : Set X) := fun x hx ↦
      mem_iUnion₂.2 ⟨x, hx, mem_saturation_singleton x⟩
    obtain ⟨Fset, hFsetU, hFsetFin, hFcov⟩ :=
      (NoetherianSpace.isCompact U).elim_finite_subcover_image (fun x _ ↦ hopen_sat x) hcov
    refine ⟨hFsetFin.toFinset, fun x hx ↦ hFsetU (hFsetFin.mem_toFinset.1 hx),
      subset_antisymm ?_ ?_⟩
    · intro z hz
      obtain ⟨x, hxF, hzx⟩ := mem_iUnion₂.1 (hFcov hz)
      exact mem_iUnion₂.2 ⟨x, hFsetFin.mem_toFinset.2 hxF, hzx⟩
    · refine iUnion₂_subset fun x hx z hz ↦ ?_
      have hxU : x ∈ U := hFsetU (hFsetFin.mem_toFinset.1 hx)
      have hxz : SpecLE x z := by simpa [saturation_singleton_eq] using hz
      exact isSaturated_iff_forall_specLE.1 hUsat x hxU z hxz
  · intro hfin
    rw [noetherianSpace_iff_opens]
    intro U
    obtain ⟨F, _, hEq⟩ := hfin U.carrier (IsOpen.isSaturated U.isOpen)
    rw [show (U : Set X) = U.carrier from rfl, hEq]
    exact F.isCompact_biUnion fun x _ ↦ isCompact_saturation_singleton x

/-- **Finite space characterisation**: a $T_0$ space is finite iff it is Alexandrov-discrete,
Noetherian, and a $d$-space. -/
theorem finite_iff_alexandrov_noetherian_dSpace [T0Space X] :
    Finite X ↔ AlexandrovDiscrete X ∧ NoetherianSpace X ∧ DSpace X := by
  constructor
  · intro hFin
    have : SoberSpace X := soberSpace_of_finite_of_t0Space
    have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
    refine ⟨inferInstance, noetherianSpace_iff_isCompact.2 fun s ↦ (Set.toFinite s).isCompact,
      dSpace_of_wellFilteredSpace⟩
  · rintro ⟨_, _, _⟩
    exact finite_of_noetherian_of_alexandrov_of_dSpace

end AlexandrovKripke

/-! ### 5. Day–Kelly / Isbell exponentiability theorem -/

section DayKellyIsbell

variable {X : Type u} [TopologicalSpace X]

/-- In Mathlib's Sierpiński topology on `Prop`, every open set containing `False` also contains
`True`. -/
private theorem sierpinskiSpace_true_of_false {S : Set Prop} (hS : IsOpen S) (hF : False ∈ S) :
    True ∈ S := by
  induction hS with
  | basic _ h =>
    rw [mem_singleton_iff] at h
    subst h
    have : False = True := hF
    exact (this ▸ trivial : False).elim
  | univ => exact trivial
  | inter _ _ _ _ ih1 ih2 => exact ⟨ih1 hF.1, ih2 hF.2⟩
  | sUnion _ _ ih =>
    obtain ⟨A, hA, hFA⟩ := hF
    exact ⟨A, hA, ih A hA hFA⟩

/-- A map `f : Y → Prop` is continuous (for Mathlib's Sierpiński topology on `Prop`) iff
`{y | f y}` is open. -/
theorem continuous_sierpinskiSpace_iff {Y : Type*} [TopologicalSpace Y] {f : Y → Prop} :
    Continuous f ↔ IsOpen {y : Y | f y} := by
  constructor
  · intro hf
    have htrue : IsOpen ({True} : Set Prop) :=
      TopologicalSpace.isOpen_generateFrom_of_mem rfl
    simpa using htrue.preimage hf
  · intro hf
    rw [continuous_generateFrom_iff]
    rintro _ rfl
    simpa using hf

/-- The Scott topology on the open-set lattice `Opens X`: `𝒪 ⊆ Opens X` is open iff it is
upward-closed and meets every nonempty directed family of open sets whose union lies in `𝒪`. -/
@[instance_reducible]
def scottOpensTopology (X : Type u) [TopologicalSpace X] : TopologicalSpace (Opens X) where
  IsOpen 𝒪 :=
    (∀ U ∈ 𝒪, ∀ V : Opens X, U ≤ V → V ∈ 𝒪) ∧
    ∀ 𝒟 : Set (Opens X), 𝒟.Nonempty → DirectedOn (· ≤ ·) 𝒟 → sSup 𝒟 ∈ 𝒪 → (𝒟 ∩ 𝒪).Nonempty
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ ⟨D, hD⟩ _ _ ↦ ⟨D, hD, trivial⟩⟩
  isOpen_inter 𝒪₁ 𝒪₂ h₁ h₂ := by
    refine ⟨fun U hU V hUV ↦ ⟨h₁.1 U hU.1 V hUV, h₂.1 U hU.2 V hUV⟩,
      fun 𝒟 h𝒟ne h𝒟dir hsup ↦ ?_⟩
    obtain ⟨D₁, hD₁𝒟, hD₁⟩ := h₁.2 𝒟 h𝒟ne h𝒟dir hsup.1
    obtain ⟨D₂, hD₂𝒟, hD₂⟩ := h₂.2 𝒟 h𝒟ne h𝒟dir hsup.2
    obtain ⟨D₃, hD₃𝒟, h13, h23⟩ := h𝒟dir D₁ hD₁𝒟 D₂ hD₂𝒟
    exact ⟨D₃, hD₃𝒟, h₁.1 D₁ hD₁ D₃ h13, h₂.1 D₂ hD₂ D₃ h23⟩
  isOpen_sUnion 𝒮 h𝒮 := by
    refine ⟨fun U ⟨𝒪, h𝒪, hU𝒪⟩ V hUV ↦ ⟨𝒪, h𝒪, (h𝒮 𝒪 h𝒪).1 U hU𝒪 V hUV⟩,
      fun 𝒟 h𝒟ne h𝒟dir ⟨𝒪, h𝒪, hsup⟩ ↦ ?_⟩
    obtain ⟨D, hD𝒟, hD𝒪⟩ := (h𝒮 𝒪 h𝒪).2 𝒟 h𝒟ne h𝒟dir hsup
    exact ⟨D, hD𝒟, 𝒪, h𝒪, hD𝒪⟩

/-- The evaluation map `(U, x) ↦ (x ∈ U)` from `Opens X × X` to `Prop`. -/
def evalOpens (X : Type u) [TopologicalSpace X] : Opens X × X → Prop :=
  fun p ↦ p.2 ∈ p.1.carrier

/-- Currying a continuous map `Y × X → Prop` (with the Sierpiński topology on `Prop`) yields a map
`Y → Opens X`. -/
def curryOpens {Y : Type v} [TopologicalSpace Y] (f : Y × X → Prop) (hf : Continuous f) :
    Y → Opens X :=
  fun y ↦ ⟨{x : X | f (y, x)},
    continuous_sierpinskiSpace_iff.1 (hf.comp (continuous_const.prodMk continuous_id))⟩

/-- Currying any continuous map `Y × X → Prop` is continuous into `(Opens X, scottOpensTopology X)`
(for any space `X`). -/
theorem continuous_curryOpens_scottOpens {Y : Type v} [TopologicalSpace Y] (f : Y × X → Prop)
    (hf : Continuous f) :
    @Continuous Y (Opens X) _ (scottOpensTopology X) (curryOpens f hf) := by
  let : TopologicalSpace (Opens X) := scottOpensTopology X
  rw [continuous_def]
  intro 𝒪 h𝒪
  rw [isOpen_iff_forall_mem_open]
  intro y₀ hy₀
  have hSopen : IsOpen {p : Y × X | f p} := continuous_sierpinskiSpace_iff.1 hf
  let slice : Set Y → Opens X := fun W ↦
    ⟨⋃₀ {V : Set X | IsOpen V ∧ W ×ˢ V ⊆ {p : Y × X | f p}},
      isOpen_sUnion fun _ hV ↦ hV.1⟩
  let 𝒟 : Set (Opens X) := {U : Opens X | ∃ W : Set Y, IsOpen W ∧ y₀ ∈ W ∧ U = slice W}
  have h𝒟ne : 𝒟.Nonempty := ⟨slice univ, univ, isOpen_univ, trivial, rfl⟩
  have h𝒟dir : DirectedOn (· ≤ ·) 𝒟 := by
    rintro _ ⟨W₁, hW₁, hy₁, rfl⟩ _ ⟨W₂, hW₂, hy₂, rfl⟩
    refine ⟨slice (W₁ ∩ W₂), ⟨W₁ ∩ W₂, hW₁.inter hW₂, ⟨hy₁, hy₂⟩, rfl⟩, ?_, ?_⟩
    · intro x ⟨V, ⟨hVopen, hWV⟩, hxV⟩
      exact ⟨V, ⟨hVopen, (prod_mono_left inter_subset_left).trans hWV⟩, hxV⟩
    · intro x ⟨V, ⟨hVopen, hWV⟩, hxV⟩
      exact ⟨V, ⟨hVopen, (prod_mono_left inter_subset_right).trans hWV⟩, hxV⟩
  have hle : curryOpens f hf y₀ ≤ sSup 𝒟 := by
    intro x hx
    have hmem : (y₀, x) ∈ {p : Y × X | f p} := hx
    obtain ⟨W, V, hW, hV, hy₀W, hxV, hWV⟩ := isOpen_prod_iff.1 hSopen y₀ x hmem
    have hxslice : x ∈ (slice W).carrier := ⟨V, ⟨hV, hWV⟩, hxV⟩
    exact (le_sSup (show slice W ∈ 𝒟 from ⟨W, hW, hy₀W, rfl⟩)) hxslice
  have hsup𝒪 : sSup 𝒟 ∈ 𝒪 := h𝒪.1 (curryOpens f hf y₀) hy₀ (sSup 𝒟) hle
  obtain ⟨_, ⟨W, hWopen, hy₀W, rfl⟩, hW𝒪⟩ := h𝒪.2 𝒟 h𝒟ne h𝒟dir hsup𝒪
  refine ⟨W, fun y hyW ↦ ?_, hWopen, hy₀W⟩
  refine h𝒪.1 (slice W) hW𝒪 (curryOpens f hf y) ?_
  intro x ⟨V, ⟨_, hWV⟩, hxV⟩
  exact hWV ⟨hyW, hxV⟩

/-- **Day–Kelly / Isbell (forward direction)**: if `X` is core-compact, then evaluation
`(Opens X, scottOpensTopology X) × X → Prop` is continuous. -/
theorem continuous_eval_scottOpens_of_coreCompact [CoreCompactSpace X] :
    @Continuous (Opens X × X) Prop
      (@instTopologicalSpaceProd (Opens X) X (scottOpensTopology X) ‹_›)
      sierpinskiSpace (evalOpens X) := by
  let : TopologicalSpace (Opens X) := scottOpensTopology X
  rw [continuous_sierpinskiSpace_iff, isOpen_prod_iff]
  intro U x hxU
  obtain ⟨V, hVopen, hxV, hVU⟩ := CoreCompactSpace.exists_wayBelowOpen U.carrier U.isOpen x hxU
  let 𝒪 : Set (Opens X) := {W : Opens X | WayBelowOpen V W.carrier}
  have h𝒪open : IsOpen 𝒪 := by
    refine ⟨fun W hW W' hWW' ↦ hW.mono subset_rfl hWW', fun 𝒟 h𝒟ne h𝒟dir hsup ↦ ?_⟩
    obtain ⟨W, _, hVW, hWsup⟩ := CoreCompactSpace.interpolate (sSup 𝒟).isOpen hsup
    have hcov : (sSup 𝒟).carrier ⊆ ⋃₀ ((fun D : Opens X ↦ D.carrier) '' 𝒟) := by
      intro z hz
      obtain ⟨D, hD𝒟, hzD⟩ := Opens.mem_sSup.1 hz
      exact mem_sUnion.2 ⟨D.carrier, ⟨D, hD𝒟, rfl⟩, hzD⟩
    have hopen_img : ∀ A ∈ (fun D : Opens X ↦ D.carrier) '' 𝒟, IsOpen A := by
      rintro _ ⟨D, _, rfl⟩
      exact D.isOpen
    obtain ⟨𝒢, h𝒢sub, h𝒢fin, hWcov⟩ := hWsup.2 _ hopen_img hcov
    have hdir_img : DirectedOn (· ⊆ ·) ((fun D : Opens X ↦ D.carrier) '' 𝒟) := by
      rintro _ ⟨D₁, hD₁, rfl⟩ _ ⟨D₂, hD₂, rfl⟩
      obtain ⟨D₃, hD₃, h13, h23⟩ := h𝒟dir D₁ hD₁ D₂ hD₂
      exact ⟨D₃.carrier, ⟨D₃, hD₃, rfl⟩, h13, h23⟩
    obtain ⟨_, ⟨D, hD𝒟, rfl⟩, hbound⟩ :=
      exists_upper_bound_of_directedOn (fun h1 h2 ↦ h1.trans h2) (h𝒟ne.image _) hdir_img
        h𝒢sub h𝒢fin
    refine ⟨D, hD𝒟, hVW.mono subset_rfl (hWcov.trans (sUnion_subset hbound))⟩
  refine ⟨𝒪, V, h𝒪open, hVopen, hVU, hxV, ?_⟩
  rintro ⟨W, y⟩ ⟨hW, hyV⟩
  exact hW.1 hyV

/-- In a core-compact space, currying gives a bijection between continuous maps
`Y × X → Prop` and continuous maps `Y → (Opens X, scottOpensTopology X)`. -/
def curryOpensEquiv [CoreCompactSpace X] {Y : Type v} [TopologicalSpace Y] :
    letI : TopologicalSpace (Opens X) := scottOpensTopology X
    C(Y × X, Prop) ≃ C(Y, Opens X) := by
  letI : TopologicalSpace (Opens X) := scottOpensTopology X
  refine
    { toFun := fun f ↦ ⟨curryOpens f f.continuous, continuous_curryOpens_scottOpens f f.continuous⟩
      invFun := fun g ↦
        ⟨fun p ↦ evalOpens X (g p.1, p.2),
          continuous_eval_scottOpens_of_coreCompact.comp
            ((g.continuous.comp continuous_fst).prodMk continuous_snd)⟩
      left_inv := fun f ↦ by
        ext ⟨y, x⟩
        rfl
      right_inv := fun g ↦ by
        ext y x
        rfl }

/-- Sierpiński exponentiability of `X`: there exists a topology on `Opens X` making evaluation
continuous and currying continuous for all test spaces `Y` in the same universe. -/
def IsExponentiableSierpinski (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ t : TopologicalSpace (Opens X),
    @Continuous (Opens X × X) Prop (@instTopologicalSpaceProd (Opens X) X t ‹_›)
      sierpinskiSpace (evalOpens X) ∧
    ∀ (Y : Type u) [TopologicalSpace Y] (f : Y × X → Prop) (hf : Continuous f),
      @Continuous Y (Opens X) _ t (curryOpens f hf)

/-- **Day–Kelly / Isbell (converse direction)**: if the Sierpiński space is exponentiable by `X`,
then `X` is core-compact. -/
theorem coreCompactSpace_of_exponentiable_sierpinski (hexp : IsExponentiableSierpinski X) :
    CoreCompactSpace X := by
  obtain ⟨t, heval, hcurry⟩ := hexp
  have ht_scott : ∀ 𝒪 : Set (Opens X), t.IsOpen 𝒪 → (scottOpensTopology X).IsOpen 𝒪 := by
    intro 𝒪 h𝒪
    refine ⟨?_, ?_⟩
    · intro U hU𝒪 V hUV
      let : TopologicalSpace (ULift.{u} Prop) :=
        TopologicalSpace.induced ULift.down sierpinskiSpace
      let f : ULift.{u} Prop × X → Prop := fun p ↦ p.2 ∈ U.carrier ∨ (p.1.down ∧ p.2 ∈ V.carrier)
      have hf : Continuous f := by
        rw [continuous_sierpinskiSpace_iff]
        have hEq : {p : ULift.{u} Prop × X | f p} =
            (univ ×ˢ U.carrier) ∪ (({⟨True⟩} : Set (ULift.{u} Prop)) ×ˢ V.carrier) := by
          ext ⟨⟨p⟩, x⟩
          simp only [f, mem_ofPred_eq, mem_union, mem_prod, mem_univ, true_and, mem_singleton_iff,
            ULift.up_inj, eq_iff_iff, iff_true]
        rw [hEq]
        refine (isOpen_univ.prod U.isOpen).union (IsOpen.prod ?_ V.isOpen)
        refine ⟨{True}, TopologicalSpace.isOpen_generateFrom_of_mem rfl, ?_⟩
        ext ⟨p⟩
        simp
      have hg := hcurry (ULift.{u} Prop) f hf
      have hpre : IsOpen (curryOpens f hf ⁻¹' 𝒪) := hg.isOpen_preimage 𝒪 h𝒪
      obtain ⟨S, hSopen, hSeq⟩ := hpre
      have hF : False ∈ S := by
        have hmem : ULift.up.{u} False ∈ curryOpens f hf ⁻¹' 𝒪 := by
          have hEqU : curryOpens f hf ⟨False⟩ = U := by
            apply Opens.ext
            ext x
            simp [curryOpens, f]
          change curryOpens f hf ⟨False⟩ ∈ 𝒪
          rw [hEqU]
          exact hU𝒪
        rw [← hSeq] at hmem
        exact hmem
      have hT : True ∈ S := sierpinskiSpace_true_of_false hSopen hF
      have hmemT : ULift.up.{u} True ∈ curryOpens f hf ⁻¹' 𝒪 := by
        rw [← hSeq]
        exact hT
      have hEqV : curryOpens f hf ⟨True⟩ = V := by
        apply Opens.ext
        ext x
        simp only [curryOpens, Opens.coe_mk, mem_ofPred_eq, f, true_and]
        exact ⟨fun h ↦ h.elim (fun hx ↦ hUV hx) id, Or.inr⟩
      change curryOpens f hf ⟨True⟩ ∈ 𝒪 at hmemT
      rwa [hEqV] at hmemT
    · intro 𝒟 h𝒟ne h𝒟dir hsup𝒪
      let tY : TopologicalSpace (Option 𝒟) :=
        { IsOpen := fun A ↦ none ∈ A → ∃ D₀ ∈ 𝒟, ∀ D : 𝒟, D₀ ≤ D.val → some D ∈ A
          isOpen_univ := fun _ ↦
            let ⟨D₀, hD₀⟩ := h𝒟ne
            ⟨D₀, hD₀, fun _ _ ↦ trivial⟩
          isOpen_inter := fun A B hA hB hAB ↦ by
            obtain ⟨D₁, hD₁, h1⟩ := hA hAB.1
            obtain ⟨D₂, hD₂, h2⟩ := hB hAB.2
            obtain ⟨D₃, hD₃, h13, h23⟩ := h𝒟dir D₁ hD₁ D₂ hD₂
            exact ⟨D₃, hD₃, fun D h3D ↦ ⟨h1 D (h13.trans h3D), h2 D (h23.trans h3D)⟩⟩
          isOpen_sUnion := fun 𝒮 h𝒮 ⟨A, hA𝒮, hnone⟩ ↦ by
            obtain ⟨D₀, hD₀, hA⟩ := h𝒮 A hA𝒮 hnone
            exact ⟨D₀, hD₀, fun D hD ↦ ⟨A, hA𝒮, hA D hD⟩⟩ }
      let : TopologicalSpace (Option 𝒟) := tY
      let f : Option 𝒟 × X → Prop := fun p ↦
        match p.1 with
        | none => p.2 ∈ (sSup 𝒟).carrier
        | some D => p.2 ∈ D.val.carrier
      have hf : Continuous f := by
        rw [continuous_sierpinskiSpace_iff, isOpen_prod_iff]
        intro y x hx
        cases y with
        | none =>
          obtain ⟨D₀, hD₀𝒟, hxD₀⟩ := Opens.mem_sSup.1 hx
          let A : Set (Option 𝒟) := {z | z = none ∨ ∃ D : 𝒟, z = some D ∧ D₀ ≤ D.val}
          have hAopen : IsOpen A := fun _ ↦ ⟨D₀, hD₀𝒟, fun D hD ↦ Or.inr ⟨D, rfl, hD⟩⟩
          refine ⟨A, D₀.carrier, hAopen, D₀.isOpen, Or.inl rfl, hxD₀, ?_⟩
          rintro ⟨z, w⟩ ⟨hz, hw⟩
          rcases hz with rfl | ⟨D, rfl, hD⟩
          · exact (le_sSup hD₀𝒟) hw
          · exact hD hw
        | some D =>
          have hAopen : IsOpen ({some D} : Set (Option 𝒟)) := fun h ↦ by simp at h
          refine ⟨{some D}, D.val.carrier, hAopen, D.val.isOpen, rfl, hx, ?_⟩
          rintro ⟨z, w⟩ ⟨rfl, hw⟩
          exact hw
      have hg := hcurry (Option 𝒟) f hf
      have hpre : IsOpen (curryOpens f hf ⁻¹' 𝒪) := hg.isOpen_preimage 𝒪 h𝒪
      have hnone : none ∈ curryOpens f hf ⁻¹' 𝒪 := by
        have hEq : curryOpens f hf none = sSup 𝒟 := by
          apply Opens.ext
          ext x
          rfl
        change curryOpens f hf none ∈ 𝒪
        rwa [hEq]
      obtain ⟨D₀, hD₀𝒟, hD₀⟩ := hpre hnone
      have hmem : some ⟨D₀, hD₀𝒟⟩ ∈ curryOpens f hf ⁻¹' 𝒪 := hD₀ ⟨D₀, hD₀𝒟⟩ le_rfl
      have hEq : curryOpens f hf (some ⟨D₀, hD₀𝒟⟩) = D₀ := by
        apply Opens.ext
        ext x
        rfl
      change curryOpens f hf (some ⟨D₀, hD₀𝒟⟩) ∈ 𝒪 at hmem
      rw [hEq] at hmem
      exact ⟨D₀, hD₀𝒟, hmem⟩
  refine ⟨fun U hU x hxU ↦ ?_⟩
  let : TopologicalSpace (Opens X) := t
  have hevalOpen : IsOpen {p : Opens X × X | evalOpens X p} :=
    continuous_sierpinskiSpace_iff.1 heval
  obtain ⟨𝒪, V, h𝒪open, hVopen, hU𝒪, hxV, hprod⟩ :=
    isOpen_prod_iff.1 hevalOpen ⟨U, hU⟩ x hxU
  have h𝒪scott := ht_scott 𝒪 h𝒪open
  refine ⟨V, hVopen, hxV, fun y hyV ↦
      (hprod (show ((⟨U, hU⟩ : Opens X), y) ∈ 𝒪 ×ˢ V from ⟨hU𝒪, hyV⟩)),
    fun 𝒰 h𝒰 hcov ↦ ?_⟩
  let 𝒟 : Set (Opens X) :=
    {W : Opens X | ∃ ℱ ⊆ 𝒰, ℱ.Finite ∧ W.carrier = ⋃₀ ℱ}
  have h𝒟ne : 𝒟.Nonempty := ⟨⟨∅, isOpen_empty⟩, ∅, empty_subset _, finite_empty, sUnion_empty.symm⟩
  have h𝒟dir : DirectedOn (· ≤ ·) 𝒟 := by
    rintro W₁ ⟨ℱ₁, hℱ₁sub, hℱ₁fin, hW₁⟩ W₂ ⟨ℱ₂, hℱ₂sub, hℱ₂fin, hW₂⟩
    refine ⟨⟨⋃₀ (ℱ₁ ∪ ℱ₂), isOpen_sUnion fun A hA ↦
        h𝒰 A (hA.elim (fun h ↦ hℱ₁sub h) (fun h ↦ hℱ₂sub h))⟩,
      ⟨ℱ₁ ∪ ℱ₂, union_subset hℱ₁sub hℱ₂sub, hℱ₁fin.union hℱ₂fin, rfl⟩, ?_, ?_⟩
    · intro z hz
      change z ∈ W₁.carrier at hz
      rw [hW₁] at hz
      exact sUnion_mono subset_union_left hz
    · intro z hz
      change z ∈ W₂.carrier at hz
      rw [hW₂] at hz
      exact sUnion_mono subset_union_right hz
  have hUle : (⟨U, hU⟩ : Opens X) ≤ sSup 𝒟 := by
    intro z hzU
    obtain ⟨A, hA𝒰, hzA⟩ := mem_sUnion.1 (hcov hzU)
    have hAD : (⟨A, h𝒰 A hA𝒰⟩ : Opens X) ∈ 𝒟 :=
      ⟨{A}, singleton_subset_iff.2 hA𝒰, finite_singleton A, (sUnion_singleton A).symm⟩
    exact (le_sSup hAD) hzA
  have hsup𝒪 : sSup 𝒟 ∈ 𝒪 := h𝒪scott.1 ⟨U, hU⟩ hU𝒪 (sSup 𝒟) hUle
  obtain ⟨W, ⟨ℱ, hℱsub, hℱfin, hWℱ⟩, hW𝒪⟩ := h𝒪scott.2 𝒟 h𝒟ne h𝒟dir hsup𝒪
  refine ⟨ℱ, hℱsub, hℱfin, fun y hyV ↦ ?_⟩
  rw [← hWℱ]
  exact hprod (show (W, y) ∈ 𝒪 ×ˢ V from ⟨hW𝒪, hyV⟩)

/-- **Day–Kelly / Isbell exponentiability theorem**: a topological space is core-compact iff the
Sierpiński space is exponentiable by it. -/
theorem coreCompactSpace_iff_exponentiable_sierpinski :
    CoreCompactSpace X ↔ IsExponentiableSierpinski X :=
  ⟨fun _ ↦ ⟨scottOpensTopology X, continuous_eval_scottOpens_of_coreCompact,
      fun _ _ f hf ↦ continuous_curryOpens_scottOpens f hf⟩,
   coreCompactSpace_of_exponentiable_sierpinski⟩

end DayKellyIsbell

/-! ### 6. Patch topology, stably compact spaces, and spectral duality (Nachbin / Hochster) -/

section PatchStablyCompactSpectral

variable {X : Type u} [TopologicalSpace X]

/-- A topological space is *stably compact* if it is compact, locally compact, coherent, and
sober. -/
class StablyCompactSpace (X : Type u) [TopologicalSpace X] : Prop extends
  CompactSpace X, LocallyCompactSpace X, CoherentSpace X, SoberSpace X

/-- The cocompact topology on `X`, generated by the complements of compact saturated subsets. -/
@[instance_reducible]
def cocompactTopology (X : Type u) [TopologicalSpace X] : TopologicalSpace X :=
  TopologicalSpace.generateFrom {S : Set X | ∃ K : Set X, IsCompact K ∧ IsSaturated K ∧ S = Kᶜ}

/-- The patch topology on `X`: the join of the original topology and the cocompact topology
(represented as infimum in Mathlib's `TopologicalSpace` lattice, where finer topologies are
smaller). -/
@[instance_reducible]
def patchTopology (X : Type u) [TopologicalSpace X] : TopologicalSpace X :=
  ‹TopologicalSpace X› ⊓ cocompactTopology X

/-- **Nachbin's patch theorem**: the patch topology of a stably compact space is compact and
Hausdorff. -/
theorem patchTopology_compact_t2 [StablyCompactSpace X] :
    @CompactSpace X (patchTopology X) ∧ @T2Space X (patchTopology X) := by
  have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
  have hpatch_le_orig : patchTopology X ≤ ‹TopologicalSpace X› := inf_le_left
  have hpatch_le_coc : patchTopology X ≤ cocompactTopology X := inf_le_right
  refine ⟨?_, ?_⟩
  · refine @CompactSpace.mk X (patchTopology X) ?_
    rw [@isCompact_iff_ultrafilter_le_nhds X (patchTopology X)]
    intro 𝒰 _
    let 𝒦 : Set (Set X) := {K : Set X | IsCompact K ∧ IsSaturated K ∧ K ∈ (𝒰 : Filter X)}
    have h𝒦ne : 𝒦.Nonempty :=
      ⟨univ, isCompact_univ, IsOpen.isSaturated isOpen_univ, Filter.univ_mem⟩
    have h𝒦dir : DirectedOn (· ⊇ ·) 𝒦 := by
      intro K₁ hK₁ K₂ hK₂
      exact ⟨K₁ ∩ K₂,
        ⟨CoherentSpace.isCompact_inter K₁ K₂ hK₁.1 hK₁.2.1 hK₂.1 hK₂.2.1,
          hK₁.2.1.inter hK₂.2.1, Filter.inter_mem hK₁.2.2 hK₂.2.2⟩,
        inter_subset_left, inter_subset_right⟩
    let F : Set X := ⋂₀ {C : Set X | IsClosed C ∧ C ∈ (𝒰 : Filter X)}
    have hFcl : IsClosed F := isClosed_sInter fun _ hC ↦ hC.1
    have hnot : ¬ (⋂₀ 𝒦 ⊆ Fᶜ) := by
      intro hsub
      obtain ⟨K, hK, hKF⟩ :=
        WellFilteredSpace.exists_subset_of_sInter_subset 𝒦 h𝒦ne h𝒦dir
          (fun K hK ↦ ⟨hK.1, hK.2.1⟩) Fᶜ hFcl.isOpen_compl hsub
      let 𝒰bad : Set (Set X) := {U : Set X | IsOpen U ∧ U ∉ (𝒰 : Filter X)}
      have hcov : K ⊆ ⋃ U ∈ 𝒰bad, U := by
        intro y hyK
        have hyF : y ∉ F := hKF hyK
        rw [mem_sInter] at hyF
        push Not at hyF
        obtain ⟨C, ⟨hCcl, hC𝒰⟩, hyC⟩ := hyF
        refine mem_iUnion₂.2 ⟨Cᶜ, ⟨hCcl.isOpen_compl, fun hmem ↦ ?_⟩, hyC⟩
        have hempty : (∅ : Set X) ∈ (𝒰 : Filter X) := by
          have := Filter.inter_mem hC𝒰 hmem
          simp at this
        exact Filter.empty_notMem (𝒰 : Filter X) hempty
      obtain ⟨ℱ, hℱsub, hℱfin, hKcov⟩ :=
        hK.1.elim_finite_subcover_image (fun U (hU : U ∈ 𝒰bad) ↦ hU.1) hcov
      have hunion_mem : (⋃ U ∈ ℱ, U) ∈ (𝒰 : Filter X) := Filter.mem_of_superset hK.2.2 hKcov
      have hex_mem : ∀ s : Finset (Set X), (⋃ U ∈ s, U) ∈ (𝒰 : Filter X) →
          ∃ U ∈ s, U ∈ (𝒰 : Filter X) := by
        intro s
        induction s using Finset.induction_on with
        | empty =>
          intro h
          simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty] at h
          exact (Filter.empty_notMem (𝒰 : Filter X) h).elim
        | @insert A s _ ih =>
          intro h
          have h' : A ∪ ⋃ U ∈ s, U ∈ (𝒰 : Filter X) := by
            simpa [Finset.mem_insert] using h
          rcases Ultrafilter.union_mem_iff.1 h' with hA | hs
          · exact ⟨A, Finset.mem_insert_self A s, hA⟩
          · obtain ⟨U, hUs, hU⟩ := ih hs
            exact ⟨U, Finset.mem_insert_of_mem hUs, hU⟩
      have hunion_fin : (⋃ U ∈ hℱfin.toFinset, U) ∈ (𝒰 : Filter X) := by
        convert hunion_mem using 1
        ext z
        simp [hℱfin.mem_toFinset]
      obtain ⟨U, hUfin, hU𝒰⟩ := hex_mem hℱfin.toFinset hunion_fin
      exact (hℱsub (hℱfin.mem_toFinset.1 hUfin)).2 hU𝒰
    obtain ⟨x, hxInter, hxF⟩ := not_subset.1 hnot
    rw [mem_compl_iff, not_not] at hxF
    refine ⟨x, trivial, ?_⟩
    rw [patchTopology, nhds_inf, le_inf_iff]
    refine ⟨?_, ?_⟩
    · rw [le_nhds_iff]
      intro U hxU hU
      by_contra hUnot
      have hUcompl : Uᶜ ∈ (𝒰 : Filter X) := 𝒰.compl_mem_iff_notMem.2 hUnot
      exact hxF Uᶜ ⟨hU.isClosed_compl, hUcompl⟩ hxU
    · rw [cocompactTopology, nhds_generateFrom, le_iInf_iff]
      intro S
      rw [le_iInf_iff]
      rintro ⟨hxS, K, hKcomp, hKsat, rfl⟩
      rw [le_principal_iff]
      by_contra hnotmem
      have hKmem : K ∈ (𝒰 : Filter X) := by
        have := 𝒰.compl_mem_iff_notMem.2 hnotmem
        simpa using this
      exact hxS (hxInter K ⟨hKcomp, hKsat, hKmem⟩)
  · refine @T2Space.mk X (patchTopology X) fun x y hxy ↦ ?_
    have hnot : ¬ (SpecLE x y ∧ SpecLE y x) := fun ⟨h1, h2⟩ ↦ hxy (SpecLE.antisymm h1 h2)
    have hsep : ∀ a b : X, ¬ SpecLE a b →
        ∃ U V : Set X, (patchTopology X).IsOpen U ∧ (patchTopology X).IsOpen V ∧
          a ∈ U ∧ b ∈ V ∧ Disjoint U V := by
      intro a b hab
      rw [specLE_iff_forall_isOpen] at hab
      push Not at hab
      obtain ⟨W, hWopen, haW, hbW⟩ := hab
      obtain ⟨K, hKnhds, hKW, hKcomp⟩ :=
        LocallyCompactSpace.local_compact_nhds a W (hWopen.mem_nhds haW)
      let K' : Set X := saturation K
      have hK'comp : IsCompact K' := IsCompact.saturation hKcomp
      have hK'sat : IsSaturated K' := isSaturated_saturation K
      have hK'W : K' ⊆ W := by
        intro z hz
        obtain ⟨w, hwK, hwz⟩ := mem_saturation_iff.1 hz
        exact specLE_iff_forall_isOpen.1 hwz W hWopen (hKW hwK)
      refine ⟨interior K', K'ᶜ,
        hpatch_le_orig _ isOpen_interior,
        hpatch_le_coc _ (TopologicalSpace.isOpen_generateFrom_of_mem ⟨K', hK'comp, hK'sat, rfl⟩),
        interior_mono (subset_saturation K) (mem_interior_iff_mem_nhds.2 hKnhds),
        fun hbK' ↦ hbW (hK'W hbK'),
        Set.disjoint_left.2 fun z hz1 hz2 ↦ hz2 (interior_subset hz1)⟩
    by_cases h1 : SpecLE x y
    · have h2 : ¬ SpecLE y x := fun hyx ↦ hnot ⟨h1, hyx⟩
      obtain ⟨U, V, hU, hV, hyU, hxV, hdisj⟩ := hsep y x h2
      exact ⟨V, U, hV, hU, hxV, hyU, hdisj.symm⟩
    · exact hsep x y h1

/-- The patch topology of a prespectral space (in particular a stably compact prespectral space)
is zero-dimensional. -/
theorem patchTopology_zeroDimensional [PrespectralSpace X] :
    @ZeroDimensionalSpace X (patchTopology X) := by
  have hpatch_le_orig : patchTopology X ≤ ‹TopologicalSpace X› := inf_le_left
  have hpatch_le_coc : patchTopology X ≤ cocompactTopology X := inf_le_right
  have hcomp_open_clopen : ∀ C : Set X, IsOpen C → IsCompact C →
      @IsClopen X (patchTopology X) C := fun C hCopen hCcomp ↦
    ⟨(@isOpen_compl_iff X C (patchTopology X)).1
        (hpatch_le_coc _ (TopologicalSpace.isOpen_generateFrom_of_mem
          ⟨C, hCcomp, IsOpen.isSaturated hCopen, rfl⟩)),
     hpatch_le_orig _ hCopen⟩
  let 𝒞 : Set (Set X) := {S : Set X | @IsClopen X (patchTopology X) S}
  have hbasis : @IsTopologicalBasis X (patchTopology X) 𝒞 := by
    refine @IsTopologicalBasis.mk X (patchTopology X) 𝒞 ?_ ?_ ?_
    · rintro S₁ hS₁ S₂ hS₂ x ⟨hx1, hx2⟩
      exact ⟨S₁ ∩ S₂, @IsClopen.inter X (patchTopology X) S₁ S₂ hS₁ hS₂, ⟨hx1, hx2⟩, subset_rfl⟩
    · exact eq_univ_of_forall fun _ ↦ ⟨univ, @isClopen_univ X (patchTopology X), trivial⟩
    · refine le_antisymm ?_ ?_
      · exact @le_generateFrom X (patchTopology X) 𝒞 fun _ hS ↦ hS.2
      · refine le_inf ?_ ?_
        · intro U hU
          let ℬU : Set (Set X) := {C : Set X | IsOpen C ∧ IsCompact C ∧ C ⊆ U}
          have hEq : U = ⋃ C ∈ ℬU, C := by
            refine subset_antisymm (fun x hxU ↦ ?_) (iUnion₂_subset fun _ hC ↦ hC.2.2)
            obtain ⟨C, ⟨hCopen, hCcomp⟩, hxC, hCU⟩ :=
              PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hxU hU
            exact mem_iUnion₂.2 ⟨C, ⟨hCopen, hCcomp, hCU⟩, hxC⟩
          rw [hEq]
          exact @isOpen_biUnion X _ (TopologicalSpace.generateFrom 𝒞) _ _ fun C hC ↦
            TopologicalSpace.isOpen_generateFrom_of_mem (hcomp_open_clopen C hC.1 hC.2.1)
        · refine le_generateFrom ?_
          rintro _ ⟨K, hKcomp, hKsat, rfl⟩
          have hEq : Kᶜ = ⋃ C ∈ {C : Set X | IsOpen C ∧ IsCompact C ∧ K ⊆ C}, Cᶜ := by
            refine subset_antisymm (fun x hxK ↦ ?_)
              (iUnion₂_subset fun _ hC ↦ compl_subset_compl.2 hC.2.2)
            have hxnot : x ∉ saturation K := by rwa [hKsat]
            rw [saturation, mem_sInter] at hxnot
            push Not at hxnot
            obtain ⟨U, ⟨hUopen, hKU⟩, hxU⟩ := hxnot
            let ℬU : Set (Set X) := {C : Set X | IsOpen C ∧ IsCompact C ∧ C ⊆ U}
            have hcov : K ⊆ ⋃ C ∈ ℬU, C := fun y hyK ↦ by
              obtain ⟨C, ⟨hCopen, hCcomp⟩, hyC, hCU⟩ :=
                PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open (hKU hyK) hUopen
              exact mem_iUnion₂.2 ⟨C, ⟨hCopen, hCcomp, hCU⟩, hyC⟩
            obtain ⟨ℱ, hℱsub, hℱfin, hKcov⟩ :=
              hKcomp.elim_finite_subcover_image (fun C (hC : C ∈ ℬU) ↦ hC.1) hcov
            let C₀ : Set X := ⋃ C ∈ ℱ, C
            have hC₀open : IsOpen C₀ := isOpen_biUnion fun C hC ↦ (hℱsub hC).1
            have hC₀comp : IsCompact C₀ := hℱfin.isCompact_biUnion fun C hC ↦ (hℱsub hC).2.1
            have hC₀U : C₀ ⊆ U := iUnion₂_subset fun C hC ↦ (hℱsub hC).2.2
            exact mem_iUnion₂.2 ⟨C₀, ⟨hC₀open, hC₀comp, hKcov⟩, fun hxC₀ ↦ hxU (hC₀U hxC₀)⟩
          rw [hEq]
          exact @isOpen_biUnion X _ (TopologicalSpace.generateFrom 𝒞) _ _ fun C hC ↦
            TopologicalSpace.isOpen_generateFrom_of_mem
              (@IsClopen.compl X (patchTopology X) C (hcomp_open_clopen C hC.1 hC.2.1))
  exact (@zeroDimensionalSpace_iff_isTopologicalBasis_isClopen X (patchTopology X)).2 hbasis

/-- Every prespectral space (having a basis of compact open sets) is locally compact. -/
theorem locallyCompactSpace_of_prespectralSpace [PrespectralSpace X] : LocallyCompactSpace X where
  local_compact_nhds x n hn := by
    obtain ⟨U, hUn, hU, hxU⟩ := mem_nhds_iff.1 hn
    obtain ⟨K, ⟨hKopen, hKcomp⟩, hxK, hKU⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hxU hU
    exact ⟨K, hKopen.mem_nhds hxK, hKU.trans hUn, hKcomp⟩

/-- **Spectral space equivalence**: Mathlib's `SpectralSpace X` coincides with being compact,
prespectral, coherent, and sober. -/
theorem spectralSpace_iff_study :
    SpectralSpace X ↔ CompactSpace X ∧ PrespectralSpace X ∧ CoherentSpace X ∧ SoberSpace X := by
  constructor
  · intro hSpec
    have hSober : SoberSpace X := {}
    have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
    refine ⟨inferInstance, inferInstance, ⟨fun K₁ K₂ hK₁ hS₁ hK₂ hS₂ ↦ ?_⟩, hSober⟩
    let 𝒦₁ : Set (Set X) := {C : Set X | IsOpen C ∧ IsCompact C ∧ K₁ ⊆ C}
    let 𝒦₂ : Set (Set X) := {C : Set X | IsOpen C ∧ IsCompact C ∧ K₂ ⊆ C}
    have hEq_sat : ∀ K : Set X, IsCompact K → IsSaturated K →
        ⋂₀ {C : Set X | IsOpen C ∧ IsCompact C ∧ K ⊆ C} = K := by
      intro K hKcomp hKsat
      refine subset_antisymm (fun x hx ↦ ?_) (fun x hx C hC ↦ hC.2.2 hx)
      rw [← hKsat]
      intro U ⟨hUopen, hKU⟩
      let ℬU : Set (Set X) := {C : Set X | IsOpen C ∧ IsCompact C ∧ C ⊆ U}
      have hcov : K ⊆ ⋃ C ∈ ℬU, C := fun y hyK ↦ by
        obtain ⟨C, ⟨hCopen, hCcomp⟩, hyC, hCU⟩ :=
          PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open (hKU hyK) hUopen
        exact mem_iUnion₂.2 ⟨C, ⟨hCopen, hCcomp, hCU⟩, hyC⟩
      obtain ⟨ℱ, hℱsub, hℱfin, hKcov⟩ :=
        hKcomp.elim_finite_subcover_image (fun C (hC : C ∈ ℬU) ↦ hC.1) hcov
      let C₀ : Set X := ⋃ C ∈ ℱ, C
      have hC₀open : IsOpen C₀ := isOpen_biUnion fun C hC ↦ (hℱsub hC).1
      have hC₀comp : IsCompact C₀ := hℱfin.isCompact_biUnion fun C hC ↦ (hℱsub hC).2.1
      have hC₀U : C₀ ⊆ U := iUnion₂_subset fun C hC ↦ (hℱsub hC).2.2
      exact hC₀U (hx C₀ ⟨hC₀open, hC₀comp, hKcov⟩)
    let 𝒦 : Set (Set X) := {C : Set X | ∃ C₁ ∈ 𝒦₁, ∃ C₂ ∈ 𝒦₂, C = C₁ ∩ C₂}
    have h𝒦ne : 𝒦.Nonempty :=
      ⟨univ ∩ univ, univ, ⟨isOpen_univ, isCompact_univ, subset_univ _⟩,
        univ, ⟨isOpen_univ, isCompact_univ, subset_univ _⟩, rfl⟩
    have h𝒦dir : DirectedOn (· ⊇ ·) 𝒦 := by
      rintro _ ⟨C₁, hC₁, C₂, hC₂, rfl⟩ _ ⟨D₁, hD₁, D₂, hD₂, rfl⟩
      refine ⟨(C₁ ∩ D₁) ∩ (C₂ ∩ D₂),
        ⟨C₁ ∩ D₁, ⟨hC₁.1.inter hD₁.1,
            QuasiSeparatedSpace.inter_isCompact C₁ D₁ hC₁.1 hC₁.2.1 hD₁.1 hD₁.2.1,
            subset_inter hC₁.2.2 hD₁.2.2⟩,
          C₂ ∩ D₂, ⟨hC₂.1.inter hD₂.1,
            QuasiSeparatedSpace.inter_isCompact C₂ D₂ hC₂.1 hC₂.2.1 hD₂.1 hD₂.2.1,
            subset_inter hC₂.2.2 hD₂.2.2⟩, rfl⟩,
        inter_subset_inter inter_subset_left inter_subset_left,
        inter_subset_inter inter_subset_right inter_subset_right⟩
    have h𝒦prop : ∀ C ∈ 𝒦, IsCompact C ∧ IsSaturated C := by
      rintro _ ⟨C₁, hC₁, C₂, hC₂, rfl⟩
      exact ⟨QuasiSeparatedSpace.inter_isCompact C₁ C₂ hC₁.1 hC₁.2.1 hC₂.1 hC₂.2.1,
        IsOpen.isSaturated (hC₁.1.inter hC₂.1)⟩
    have hInterEq : ⋂₀ 𝒦 = K₁ ∩ K₂ := by
      rw [← hEq_sat K₁ hK₁ hS₁, ← hEq_sat K₂ hK₂ hS₂]
      ext x
      constructor
      · intro hx
        refine ⟨fun C₁ hC₁ ↦ ?_, fun C₂ hC₂ ↦ ?_⟩
        · exact (hx (C₁ ∩ univ)
            ⟨C₁, hC₁, univ, ⟨isOpen_univ, isCompact_univ, subset_univ _⟩, rfl⟩).1
        · exact (hx (univ ∩ C₂)
            ⟨univ, ⟨isOpen_univ, isCompact_univ, subset_univ _⟩, C₂, hC₂, rfl⟩).2
      · rintro ⟨hx1, hx2⟩ _ ⟨C₁, hC₁, C₂, hC₂, rfl⟩
        exact ⟨hx1 C₁ hC₁, hx2 C₂ hC₂⟩
    rw [← hInterEq]
    exact (isCompact_and_isSaturated_sInter_of_wellFiltered h𝒦ne h𝒦dir h𝒦prop).1
  · rintro ⟨_, _, hCoh, hSober⟩
    have : T0Space X := hSober.toT0Space
    have : QuasiSober X := hSober.toQuasiSober
    exact
      { inter_isCompact := fun U V hU hUc hV hVc ↦
          hCoh.isCompact_inter U V hUc (IsOpen.isSaturated hU) hVc (IsOpen.isSaturated hV) }

/-- **Stably compact $T_1$ collapse**: a space is stably compact and $T_1$ iff it is compact
Hausdorff. -/
theorem stablyCompact_t1_iff_compact_t2 :
    (StablyCompactSpace X ∧ T1Space X) ↔ (CompactSpace X ∧ T2Space X) := by
  constructor
  · rintro ⟨_, _⟩
    have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
    exact ⟨inferInstance, t2Space_of_t1_of_wellFiltered_of_coherent_of_locallyCompact⟩
  · rintro ⟨_, _⟩
    have : KCSpace X := ⟨fun _ hK ↦ hK.isClosed⟩
    have : CoherentSpace X := coherentSpace_of_kcSpace
    have : SoberSpace X := soberSpace_of_t2Space
    exact ⟨{}, inferInstance⟩

/-- **Stone duality collapse**: a space is spectral and $T_1$ iff it is a Stone space
(compact, Hausdorff, and zero-dimensional). -/
theorem spectral_t1_iff_stone :
    (SpectralSpace X ∧ T1Space X) ↔ (CompactSpace X ∧ T2Space X ∧ ZeroDimensionalSpace X) := by
  constructor
  · rintro ⟨hSpec, hT1⟩
    obtain ⟨hComp, _, _, _⟩ := spectralSpace_iff_study.1 hSpec
    have : LocallyCompactSpace X := locallyCompactSpace_of_prespectralSpace
    have hSC : StablyCompactSpace X := {}
    obtain ⟨_, hT2⟩ := stablyCompact_t1_iff_compact_t2.1 ⟨hSC, hT1⟩
    have : KCSpace X := ⟨fun _ hK ↦ hK.isClosed⟩
    exact ⟨hComp, hT2, zeroDimensionalSpace_of_kcSpace_of_prespectral⟩
  · rintro ⟨hComp, hT2, _⟩
    obtain ⟨hSC, hT1⟩ := stablyCompact_t1_iff_compact_t2.2 ⟨hComp, hT2⟩
    have : LocallyCompactSpace X := hSC.toLocallyCompactSpace
    have : PrespectralSpace X := prespectralSpace_of_zeroDimensional_of_locallyCompact
    exact ⟨spectralSpace_iff_study.2
      ⟨hComp, inferInstance, hSC.toCoherentSpace, hSC.toSoberSpace⟩, hT1⟩

end PatchStablyCompactSpectral

/-! ### 7. Kleene fixed-point theorem on $d$-spaces -/

section KleeneFixedPoint

variable {X : Type u} [TopologicalSpace X]

/-- **Kleene fixed-point theorem on $d$-spaces**: if `X` is a $d$-space with a bottom element
`bot` and `f : X → X` is continuous, then the ascending chain `n ↦ f^[n] bot` has a least upper
bound `s` which is a fixed point of `f` and is the least pre-fixed point (hence least fixed point)
of `f`. -/
theorem kleene_leastFixedPoint [DSpace X] {bot : X} (hbot : ∀ x : X, SpecLE bot x)
    {f : X → X} (hf : Continuous f) :
    ∃ s : X,
      IsSpecLUB (Set.range fun n ↦ f^[n] bot) s ∧
      f s = s ∧
      (∀ y : X, SpecLE (f y) y → SpecLE s y) ∧
      (∀ y : X, f y = y → SpecLE s y) := by
  have : T0Space X := DSpace.t0
  have hstep : ∀ n : ℕ, SpecLE (f^[n] bot) (f^[n + 1] bot) := by
    intro n
    induction n with
    | zero => exact hbot (f bot)
    | succ k ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
      exact ih.map hf
  have hmono : ∀ {m n : ℕ}, m ≤ n → SpecLE (f^[m] bot) (f^[n] bot) := by
    intro m n hmn
    induction hmn with
    | refl => exact specLE_refl _
    | step _ ih => exact ih.trans (hstep _)
  let D : Set X := range fun n ↦ f^[n] bot
  have hDne : D.Nonempty := ⟨bot, 0, rfl⟩
  have hDdir : DirectedOn SpecLE D := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨f^[max m n] bot, ⟨max m n, rfl⟩,
      hmono (le_max_left m n), hmono (le_max_right m n)⟩
  obtain ⟨s, hs, hscl⟩ := DSpace.exists_lub_and_mem_closure D hDne hDdir
  have hle_fs : SpecLE s (f s) := by
    refine hs.2 (f s) ?_
    rintro _ ⟨n, rfl⟩
    have h1 : SpecLE (f^[n] bot) (f (f^[n] bot)) := by
      simpa [Function.iterate_succ_apply'] using hstep n
    have h2 : SpecLE (f (f^[n] bot)) (f s) := (hs.1 _ ⟨n, rfl⟩).map hf
    exact h1.trans h2
  have hfs_le : SpecLE (f s) s := by
    have hfs_cl : f s ∈ closure (f '' D) :=
      image_closure_subset_closure_image hf ⟨s, hscl, rfl⟩
    have hsub : f '' D ⊆ closure ({s} : Set X) := by
      rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
      have hmem : f (f^[n] bot) ∈ D := ⟨n + 1, Function.iterate_succ_apply' f n bot⟩
      exact hs.1 _ hmem
    exact closure_minimal hsub isClosed_closure hfs_cl
  have hfix : f s = s := SpecLE.antisymm hfs_le hle_fs
  have hleast_pre : ∀ y : X, SpecLE (f y) y → SpecLE s y := by
    intro y hy
    refine hs.2 y ?_
    rintro _ ⟨n, rfl⟩
    induction n with
    | zero => exact hbot y
    | succ k ih =>
      dsimp only
      rw [Function.iterate_succ_apply']
      exact (ih.map hf).trans hy
  exact ⟨s, hs, hfix, hleast_pre, fun y hy ↦ hleast_pre y (by rw [hy]; exact specLE_refl y)⟩

end KleeneFixedPoint

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.DomainTheoryFrontierTheorems
section _Consolidated_014

/-!
# Frontier ZFC Obstruction Theorems for Non-Hausdorff Topology and Domain Theory

This file proves sharp ZFC obstruction theorems that tighten the classification
of the 23-property domain-theory study under ambient `T0Space`:

1. `bSpace_of_cSpace_of_prespectral`: every `T0Space` `CSpace` with a basis of compact open sets
   is a `BSpace`.
2. `bSpace_of_countable_of_cSpace_of_dSpace`: every countable continuous domain (`CSpace ∧ DSpace`)
   is algebraic (`BSpace`).
3. `finite_of_noetherian_of_sober_of_tdSpace`: every Noetherian sober `TDSpace` is finite.
4. `countable_of_noetherian_of_sober_of_firstCountable`: every Noetherian sober first-countable
   space is countable.
5. `countable_of_noetherian_of_tdSpace_of_dSpace_of_firstCountable`: every Noetherian `TDSpace`
   `DSpace` that is first-countable is countable.
6. `secondCountableTopology_of_countable_of_stablyCompact`: every countable stably compact space
   is second-countable.
7. `prespectralSpace_of_countable_of_stablyCompact`: every countable stably compact space has a
   basis of compact open sets (hence is spectral).

This file was written by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

private theorem closed_wf_of_noetherian (X : Type*) [TopologicalSpace X]
    [TopologicalSpace.NoetherianSpace X] :
    WellFounded (fun (A B : TopologicalSpace.Closeds X) ↦ A < B) := by
  have hwf : WellFounded (fun (U V : TopologicalSpace.Opens X) ↦ V < U) :=
    wellFounded_gt
  refine Subrelation.wf (r := InvImage (fun U V : TopologicalSpace.Opens X ↦ V < U)
      (fun F : TopologicalSpace.Closeds X ↦ F.compl)) ?_ (InvImage.wf _ hwf)
  intro A B hAB
  change B.compl < A.compl
  rw [lt_iff_le_and_exists_mem_notMem] at hAB ⊢
  obtain ⟨hle, x, hxB, hxA⟩ := hAB
  exact ⟨compl_subset_compl.mpr hle, x, hxA, not_not.mpr hxB⟩

private theorem not_countable_Ioo_zero_one : ¬ Countable (Set.Ioo (0 : ℝ) 1) := by
  intro hcnt
  have hle : Cardinal.mk (Set.Ioo (0 : ℝ) 1) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  rw [Cardinal.mk_Ioo_real zero_lt_one] at hle
  exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum

/-! ## 1. `c-space ∧ compact-open-basis → b-space` (without `T0Space`) -/

/-- Every `CSpace` with a basis of compact open sets (`PrespectralSpace`) is a `BSpace`, without
requiring `T0Space`. -/
theorem bSpace_of_cSpace_of_prespectral_noT0 {X : Type*} [TopologicalSpace X]
    [CSpace X] [PrespectralSpace X] : BSpace X := by
  refine ⟨fun U hU x hx ↦ ?_⟩
  obtain ⟨K, ⟨hKopen, hKcomp⟩, hxK, hKU⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hx hU
  have hcov : ∀ z ∈ K, ∃ y ∈ K, z ∈ interior (saturation {y}) :=
    fun z hz ↦ CSpace.exists_mem_interior_saturation K hKopen z hz
  choose f hfK hzf using hcov
  have hKsub : K ⊆ ⋃ z : K, interior (saturation {f z.val z.property}) := fun z hz ↦
    mem_iUnion.mpr ⟨⟨z, hz⟩, hzf z hz⟩
  obtain ⟨t, ht⟩ := hKcomp.elim_finite_subcover
    (fun z : K ↦ interior (saturation {f z.val z.property}))
    (fun _ ↦ isOpen_interior) hKsub
  classical
  let Fy : Finset X := t.image (fun z : K ↦ f z.val z.property)
  let Fx : Finset X := Fy.filter (fun y ↦ SpecLE y x)
  have hFx_ne : Fx.Nonempty := by
    obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.mp (ht hxK)
    refine ⟨f z.val z.property, Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨z, hz, rfl⟩, ?_⟩⟩
    have hmem := interior_subset hxz
    rw [saturation_singleton_eq] at hmem
    exact hmem
  have hmin_aux : ∀ (n : ℕ) (S : Finset X), S.card = n → S.Nonempty →
      ∃ y₀ ∈ S, ∀ y ∈ S, SpecLE y y₀ → SpecLE y₀ y := by
    intro n
    induction n with
    | zero => intro S hcard hne; exact absurd (Finset.card_eq_zero.mp hcard) hne.ne_empty
    | succ n ih =>
      intro S hcard hne
      obtain ⟨a, ha⟩ := hne
      by_cases hamin : ∀ y ∈ S, SpecLE y a → SpecLE a y
      · exact ⟨a, ha, hamin⟩
      · push Not at hamin
        obtain ⟨b, hb, hba, hnab⟩ := hamin
        have hne' : b ≠ a := fun h ↦ hnab (h ▸ specLE_refl a)
        let S' := S.erase a
        have hb' : b ∈ S' := Finset.mem_erase.mpr ⟨hne', hb⟩
        have hcard' : S'.card = n := by
          dsimp only [S']
          rw [Finset.card_erase_of_mem ha, hcard]
          omega
        obtain ⟨y₀, hy₀', hy₀min⟩ := ih S' hcard' ⟨b, hb'⟩
        refine ⟨y₀, Finset.mem_of_mem_erase hy₀', fun y hy hyy₀ ↦ ?_⟩
        by_cases hya : y = a
        · subst hya
          have hby₀ : SpecLE b y₀ := hba.trans hyy₀
          have hy₀b : SpecLE y₀ b := hy₀min b hb' hby₀
          exact absurd (hyy₀.trans hy₀b) hnab
        · exact hy₀min y (Finset.mem_erase.mpr ⟨hya, hy⟩) hyy₀
  obtain ⟨y₀, hy₀Fx, hy₀min⟩ := hmin_aux Fx.card Fx rfl hFx_ne
  have hy₀Fy : y₀ ∈ Fy := (Finset.mem_filter.mp hy₀Fx).1
  have hy₀x : SpecLE y₀ x := (Finset.mem_filter.mp hy₀Fx).2
  obtain ⟨z₀, _, rfl⟩ := Finset.mem_image.mp hy₀Fy
  have hy₀K : f z₀.val z₀.property ∈ K := hfK z₀.val z₀.property
  obtain ⟨w, hwK, hy₀w⟩ := CSpace.exists_mem_interior_saturation K hKopen _ hy₀K
  obtain ⟨z₁, hz₁, hwz₁⟩ := mem_iUnion₂.mp (ht hwK)
  have hy₁w : SpecLE (f z₁.val z₁.property) w := by
    have := interior_subset hwz₁; rw [saturation_singleton_eq] at this; exact this
  have hwy₀ : SpecLE w (f z₀.val z₀.property) := by
    have := interior_subset hy₀w; rw [saturation_singleton_eq] at this; exact this
  have hy₁y₀ : SpecLE (f z₁.val z₁.property) (f z₀.val z₀.property) := hy₁w.trans hwy₀
  have hy₁Fx : f z₁.val z₁.property ∈ Fx :=
    Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨z₁, hz₁, rfl⟩, hy₁y₀.trans hy₀x⟩
  have hy₀y₁ : SpecLE (f z₀.val z₀.property) (f z₁.val z₁.property) := hy₀min _ hy₁Fx hy₁y₀
  have hy₀w_le : SpecLE (f z₀.val z₀.property) w := hy₀y₁.trans hy₁w
  have hsat_eq : saturation {w} = saturation {f z₀.val z₀.property} := by
    ext v
    simp only [saturation_singleton_eq]
    exact ⟨fun hwv ↦ hy₀w_le.trans hwv, fun hy₀v ↦ hwy₀.trans hy₀v⟩
  rw [hsat_eq] at hy₀w
  have hopen : IsOpen (saturation {f z₀.val z₀.property}) := by
    have heq : saturation {f z₀.val z₀.property} =
        interior (saturation {f z₀.val z₀.property}) := by
      refine Subset.antisymm (fun v hv ↦ ?_) interior_subset
      rw [saturation_singleton_eq] at hv
      exact specLE_iff_forall_isOpen.mp hv _ isOpen_interior hy₀w
    rw [heq]
    exact isOpen_interior
  refine ⟨f z₀.val z₀.property, hKU hy₀K, hopen, ?_⟩
  rw [saturation_singleton_eq]
  exact hy₀x

/-- In a `T0Space`, every `CSpace` with a basis of compact open sets (`PrespectralSpace`) is a
`BSpace`. Retained for compatibility; `T0Space` is not needed
(see `bSpace_of_cSpace_of_prespectral_noT0`). -/
@[nolint unusedArguments]
theorem bSpace_of_cSpace_of_prespectral {X : Type*} [TopologicalSpace X]
    [T0Space X] [CSpace X] [PrespectralSpace X] : BSpace X :=
  bSpace_of_cSpace_of_prespectral_noT0

/-! ## 2. `countable ∧ c-space ∧ d-space → b-space` -/

private theorem exists_dyadic_chain {X : Type*} {P : X → Prop} {WB : X → X → Prop}
    (hWB_trans : ∀ {a b c}, WB a b → WB b c → WB a c)
    (hinterp : ∀ {a b}, P a → P b → WB a b → ∃ c, P c ∧ WB a c ∧ WB c b)
    {a₀ x₀ : X} (ha₀P : P a₀) (hx₀P : P x₀) (ha₀x₀ : WB a₀ x₀) :
    ∃ val : (n k : ℕ) → k ≤ 2 ^ n → X,
      (∀ n k hk, P (val n k hk)) ∧
      (∀ (n₁ k₁ : ℕ) (hk₁ : k₁ ≤ 2 ^ n₁) (n₂ k₂ : ℕ) (hk₂ : k₂ ≤ 2 ^ n₂),
        (k₁ : ℝ) / (2 : ℝ) ^ n₁ = (k₂ : ℝ) / (2 : ℝ) ^ n₂ → val n₁ k₁ hk₁ = val n₂ k₂ hk₂) ∧
      (∀ (n₁ k₁ : ℕ) (hk₁ : k₁ ≤ 2 ^ n₁) (n₂ k₂ : ℕ) (hk₂ : k₂ ≤ 2 ^ n₂),
        (k₁ : ℝ) / (2 : ℝ) ^ n₁ < (k₂ : ℝ) / (2 : ℝ) ^ n₂ →
          WB (val n₁ k₁ hk₁) (val n₂ k₂ hk₂)) := by
  classical
  let Step : ∀ n, { f : Fin (2 ^ n + 1) → X //
      (∀ i : Fin (2 ^ n + 1), P (f i)) ∧
      (∀ (i : ℕ) (hi : i < 2 ^ n), WB (f ⟨i, by omega⟩) (f ⟨i + 1, by omega⟩)) } →
      { f : Fin (2 ^ (n + 1) + 1) → X //
        (∀ i : Fin (2 ^ (n + 1) + 1), P (f i)) ∧
        (∀ (i : ℕ) (hi : i < 2 ^ (n + 1)), WB (f ⟨i, by omega⟩) (f ⟨i + 1, by omega⟩)) } := by
    intro n cur
    let mid : ∀ (k : ℕ) (hk : k < 2 ^ n),
        { c : X // P c ∧ WB (cur.val ⟨k, by omega⟩) c ∧ WB c (cur.val ⟨k + 1, by omega⟩) } :=
      fun k hk ↦
        let h := hinterp (cur.property.1 ⟨k, by omega⟩) (cur.property.1 ⟨k + 1, by omega⟩)
          (cur.property.2 k hk)
        ⟨h.choose, h.choose_spec⟩
    let next : Fin (2 ^ (n + 1) + 1) → X := fun i ↦
      if h : i.val % 2 = 0 then
        cur.val ⟨i.val / 2, by have hi := i.isLt; have hp := pow_succ 2 n; omega⟩
      else
        (mid (i.val / 2) (by have hi := i.isLt; have hp := pow_succ 2 n; omega)).val
    refine ⟨next, ?_, ?_⟩
    · intro i
      dsimp only [next]
      split_ifs with h
      · exact cur.property.1 _
      · exact (mid (i.val / 2) (by have hi := i.isLt; have hp := pow_succ 2 n; omega)).property.1
    · intro i hi
      dsimp only [next]
      have hp : 2 ^ (n + 1) = 2 ^ n * 2 := pow_succ 2 n
      by_cases he : i % 2 = 0
      · have he1 : (i + 1) % 2 ≠ 0 := by omega
        have hdiv : (i + 1) / 2 = i / 2 := by omega
        simp only [he, he1, ↓reduceDIte]
        have hm : ∀ (a b : ℕ) (ha : a < 2 ^ n) (hb : b < 2 ^ n), a = b →
            (mid a ha).val = (mid b hb).val := by
          intro a b ha hb hab; subst hab; rfl
        rw [hm ((i + 1) / 2) (i / 2) (by omega) (by omega) hdiv]
        exact (mid (i / 2) (by omega)).property.2.1
      · have he1 : (i + 1) % 2 = 0 := by omega
        have hdiv : (i + 1) / 2 = i / 2 + 1 := by omega
        simp only [he, he1, ↓reduceDIte]
        have hfin : (⟨(i + 1) / 2, by omega⟩ : Fin (2 ^ n + 1)) =
            ⟨i / 2 + 1, by omega⟩ := Fin.ext hdiv
        rw [hfin]
        exact (mid (i / 2) (by omega)).property.2.2
  let base : { f : Fin (2 ^ 0 + 1) → X //
      (∀ i : Fin (2 ^ 0 + 1), P (f i)) ∧
      (∀ (i : ℕ) (hi : i < 2 ^ 0), WB (f ⟨i, by omega⟩) (f ⟨i + 1, by omega⟩)) } :=
    ⟨fun i ↦ if i.val = 0 then a₀ else x₀,
      fun i ↦ by dsimp; split_ifs; exacts [ha₀P, hx₀P],
      fun i hi ↦ by
        have hi0 : i = 0 := by simp at hi; omega
        subst hi0
        simpa using ha₀x₀⟩
  let level : ∀ n, { f : Fin (2 ^ n + 1) → X //
      (∀ i : Fin (2 ^ n + 1), P (f i)) ∧
      (∀ (i : ℕ) (hi : i < 2 ^ n), WB (f ⟨i, by omega⟩) (f ⟨i + 1, by omega⟩)) } :=
    Nat.rec base Step
  have hlevel_double : ∀ n k (hk : k ≤ 2 ^ n),
      (level (n + 1)).val ⟨2 * k, by have := pow_succ 2 n; omega⟩ =
        (level n).val ⟨k, by omega⟩ := by
    intro n k hk
    change (if h : (2 * k) % 2 = 0 then _ else _) = _
    have h0 : (2 * k) % 2 = 0 := by omega
    simp only [h0, ↓reduceDIte]
    exact congrArg (level n).val (Fin.ext (by dsimp; omega))
  have hlevel_shift : ∀ n m k (hk : k ≤ 2 ^ n),
      (level (n + m)).val ⟨k * 2 ^ m, by
        have : k * 2 ^ m ≤ 2 ^ n * 2 ^ m := Nat.mul_le_mul_right _ hk
        rw [← pow_add] at this; omega⟩ = (level n).val ⟨k, by omega⟩ := by
    intro n m
    induction m with
    | zero => intro k hk; simp
    | succ m ih =>
      intro k hk
      have h1 : k * 2 ^ (m + 1) = 2 * (k * 2 ^ m) := by ring
      have hle : k * 2 ^ m ≤ 2 ^ (n + m) := by
        rw [pow_add]; exact Nat.mul_le_mul_right _ hk
      have hbd1 : k * 2 ^ (m + 1) < 2 ^ (n + (m + 1)) + 1 := by
        have : k * 2 ^ (m + 1) ≤ 2 ^ n * 2 ^ (m + 1) := Nat.mul_le_mul_right _ hk
        rw [← pow_add] at this; omega
      have heq : (⟨k * 2 ^ (m + 1), hbd1⟩ : Fin (2 ^ (n + (m + 1)) + 1)) =
          ⟨2 * (k * 2 ^ m), by rw [← Nat.add_assoc, pow_succ]; omega⟩ := Fin.ext h1
      rw [heq]
      exact (hlevel_double (n + m) (k * 2 ^ m) hle).trans (ih k hk)
  have hlevel_mono : ∀ n {i j : ℕ} (hi : i < j) (hj : j ≤ 2 ^ n),
      WB ((level n).val ⟨i, by omega⟩) ((level n).val ⟨j, by omega⟩) := by
    intro n i j hi hj
    induction j with
    | zero => omega
    | succ j ih =>
      by_cases hij : i = j
      · subst hij
        exact (level n).property.2 i (by omega)
      · exact hWB_trans (ih (by omega) (by omega)) ((level n).property.2 j (by omega))
  let val : (n : ℕ) → (k : ℕ) → k ≤ 2 ^ n → X := fun n k hk ↦ (level n).val ⟨k, by omega⟩
  have hcomm : ∀ a b (h : a = b) (i : Fin (2 ^ a + 1)) (j : Fin (2 ^ b + 1)),
      i.val = j.val → (level a).val i = (level b).val j := by
    intro a b h; subst h; intro i j hij; exact congrArg (level a).val (Fin.ext hij)
  refine ⟨val, fun n k hk ↦ (level n).property.1 ⟨k, by omega⟩, ?_, ?_⟩
  · intro n₁ k₁ hk₁ n₂ k₂ hk₂ heq
    have hmul : k₁ * 2 ^ n₂ = k₂ * 2 ^ n₁ := by
      have h2₁ : (0 : ℝ) < (2 : ℝ) ^ n₁ := by positivity
      have h2₂ : (0 : ℝ) < (2 : ℝ) ^ n₂ := by positivity
      exact_mod_cast (div_eq_div_iff h2₁.ne' h2₂.ne').mp heq
    dsimp only [val]
    rw [← hlevel_shift n₁ n₂ k₁ hk₁, ← hlevel_shift n₂ n₁ k₂ hk₂]
    exact hcomm (n₁ + n₂) (n₂ + n₁) (Nat.add_comm n₁ n₂) _ _ hmul
  · intro n₁ k₁ hk₁ n₂ k₂ hk₂ hlt
    have hmul : k₁ * 2 ^ n₂ < k₂ * 2 ^ n₁ := by
      have h2₁ : (0 : ℝ) < (2 : ℝ) ^ n₁ := by positivity
      have h2₂ : (0 : ℝ) < (2 : ℝ) ^ n₂ := by positivity
      exact_mod_cast (div_lt_div_iff₀ h2₁ h2₂).mp hlt
    dsimp only [val]
    rw [← hlevel_shift n₁ n₂ k₁ hk₁, ← hlevel_shift n₂ n₁ k₂ hk₂]
    have hle : k₂ * 2 ^ n₁ ≤ 2 ^ (n₁ + n₂) := by
      rw [pow_add, Nat.mul_comm (2 ^ n₁)]; exact Nat.mul_le_mul_right _ hk₂
    rw [hcomm (n₂ + n₁) (n₁ + n₂) (Nat.add_comm n₂ n₁) _ ⟨k₂ * 2 ^ n₁, by omega⟩ rfl]
    exact hlevel_mono (n₁ + n₂) hmul hle

/-- Every countable continuous domain (`Countable ∧ CSpace ∧ DSpace`) is algebraic (`BSpace`). -/
theorem bSpace_of_countable_of_cSpace_of_dSpace {X : Type*} [TopologicalSpace X]
    [Countable X] [CSpace X] [DSpace X] : BSpace X := by
  classical
  have : T0Space X := DSpace.t0
  by_contra hB
  have hB' : ∃ U : Set X, IsOpen U ∧ ∃ x₀ ∈ U,
      ∀ y ∈ U, IsOpen (saturation ({y} : Set X)) → x₀ ∉ saturation ({y} : Set X) := by
    by_contra h
    push Not at h
    exact hB ⟨h⟩
  obtain ⟨U, hU, x₀, hx₀U, hno⟩ := hB'
  let P : X → Prop := fun y ↦ y ∈ U ∧ SpecLE y x₀
  let WB : X → X → Prop := fun a b ↦ b ∈ interior (saturation ({a} : Set X))
  have hWB_le : ∀ {a b}, WB a b → SpecLE a b := fun h ↦ by
    have := interior_subset h; rw [saturation_singleton_eq] at this; exact this
  have hWB_trans_le : ∀ {a b c}, WB a b → SpecLE b c → WB a c :=
    fun hab hbc ↦ specLE_iff_forall_isOpen.mp hbc _ isOpen_interior hab
  have hnot_self : ∀ {y}, P y → ¬ WB y y := by
    intro y hy hyy
    have hopen : IsOpen (saturation ({y} : Set X)) := by
      have heq : saturation ({y} : Set X) = interior (saturation ({y} : Set X)) :=
        Subset.antisymm (fun v hv ↦ by
          rw [saturation_singleton_eq] at hv
          exact specLE_iff_forall_isOpen.mp hv _ isOpen_interior hyy) interior_subset
      rw [heq]
      exact isOpen_interior
    exact hno y hy.1 hopen (by rw [saturation_singleton_eq]; exact hy.2)
  have hinterp : ∀ {a b}, P a → P b → WB a b → ∃ c, P c ∧ WB a c ∧ WB c b := by
    intro a b ha hb hab
    obtain ⟨c, hcV, hcb⟩ := CSpace.exists_mem_interior_saturation (interior (saturation {a}))
      isOpen_interior b hab
    refine ⟨c, ⟨specLE_iff_forall_isOpen.mp (hWB_le hcV) U hU ha.1, (hWB_le hcb).trans hb.2⟩,
      hcV, hcb⟩
  obtain ⟨a₀, ha₀U, ha₀x₀⟩ := CSpace.exists_mem_interior_saturation U hU x₀ hx₀U
  obtain ⟨val, hvalP, hval_eq, hval_lt⟩ := exists_dyadic_chain (P := P) (WB := WB)
    (fun hab hbc ↦ hWB_trans_le hab (hWB_le hbc)) hinterp
    ⟨ha₀U, hWB_le ha₀x₀⟩ ⟨hx₀U, specLE_refl x₀⟩ ha₀x₀
  let D : Set.Ioo (0 : ℝ) 1 → Set X := fun r ↦
    { y : X | ∃ (n k : ℕ) (hk : k ≤ 2 ^ n), (k : ℝ) / (2 : ℝ) ^ n < r.val ∧ y = val n k hk }
  have hD_ne : ∀ r, (D r).Nonempty := fun r ↦
    ⟨val 0 0 (by omega), 0, 0, by omega, by simpa using r.property.1, rfl⟩
  have hD_dir : ∀ r, DirectedOn SpecLE (D r) := by
    intro r y₁ hy₁ y₂ hy₂
    obtain ⟨n₁, k₁, hk₁, hlt₁, rfl⟩ := hy₁
    obtain ⟨n₂, k₂, hk₂, hlt₂, rfl⟩ := hy₂
    rcases lt_trichotomy ((k₁ : ℝ) / (2 : ℝ) ^ n₁) ((k₂ : ℝ) / (2 : ℝ) ^ n₂) with h | h | h
    · exact ⟨val n₂ k₂ hk₂, ⟨n₂, k₂, hk₂, hlt₂, rfl⟩, hWB_le (hval_lt n₁ k₁ hk₁ n₂ k₂ hk₂ h),
        specLE_refl _⟩
    · rw [hval_eq n₁ k₁ hk₁ n₂ k₂ hk₂ h]
      exact ⟨val n₂ k₂ hk₂, ⟨n₂, k₂, hk₂, hlt₂, rfl⟩, specLE_refl _, specLE_refl _⟩
    · exact ⟨val n₁ k₁ hk₁, ⟨n₁, k₁, hk₁, hlt₁, rfl⟩, specLE_refl _,
        hWB_le (hval_lt n₂ k₂ hk₂ n₁ k₁ hk₁ h)⟩
  have hsup : ∀ r : Set.Ioo (0 : ℝ) 1, ∃ s : X, IsSpecLUB (D r) s ∧ s ∈ closure (D r) :=
    fun r ↦ DSpace.exists_lub_and_mem_closure (D r) (hD_ne r) (hD_dir r)
  choose s hsLUB hsCl using hsup
  have hinj : Function.Injective s := by
    intro r₁ r₂ heq
    by_contra hne
    wlog hlt : r₁.val < r₂.val generalizing r₁ r₂
    · exact this (r₁ := r₂) (r₂ := r₁) heq.symm (Ne.symm hne)
        (lt_of_le_of_ne (le_of_not_gt hlt) (fun h ↦ hne (Subtype.ext h.symm)))
    obtain ⟨n, hn⟩ : ∃ n : ℕ, (3 : ℝ) / (2 : ℝ) ^ n < r₂.val - r₁.val := by
      have hpos : (0 : ℝ) < r₂.val - r₁.val := sub_pos.mpr hlt
      obtain ⟨n, hn⟩ := exists_nat_gt (3 / (r₂.val - r₁.val))
      refine ⟨n, ?_⟩
      have h2n : (n : ℝ) < (2 : ℝ) ^ n := by exact_mod_cast Nat.lt_two_pow_self (n := n)
      have h3 : 3 / (r₂.val - r₁.val) < (2 : ℝ) ^ n := hn.trans h2n
      exact (div_lt_iff₀ (by positivity)).mpr
        ((div_lt_iff₀ hpos).mp h3 |>.trans_eq (mul_comm _ _))
    let k₁ : ℕ := Nat.floor (r₁.val * (2 : ℝ) ^ n) + 1
    let k₂ : ℕ := k₁ + 1
    have h2n : (0 : ℝ) < (2 : ℝ) ^ n := by positivity
    have hk₁cast : (k₁ : ℝ) = (Nat.floor (r₁.val * (2 : ℝ) ^ n) : ℝ) + 1 := by simp [k₁]
    have hr₁_lt : r₁.val < (k₁ : ℝ) / (2 : ℝ) ^ n := by
      rw [lt_div_iff₀ h2n]
      linarith [Nat.lt_floor_add_one (r₁.val * (2 : ℝ) ^ n)]
    have hk₁_le : (k₁ : ℝ) / (2 : ℝ) ^ n ≤ r₁.val + 1 / (2 : ℝ) ^ n := by
      rw [div_le_iff₀ h2n]
      have hfl : (Nat.floor (r₁.val * (2 : ℝ) ^ n) : ℝ) ≤ r₁.val * (2 : ℝ) ^ n :=
        Nat.floor_le (by have := r₁.property.1; positivity)
      linarith [mul_add r₁.val (1 / (2 : ℝ) ^ n) ((2 : ℝ) ^ n),
        div_mul_cancel₀ (1 : ℝ) h2n.ne']
    have hq₁_lt_q₂ : (k₁ : ℝ) / (2 : ℝ) ^ n < (k₂ : ℝ) / (2 : ℝ) ^ n := by
      apply div_lt_div_of_pos_right _ h2n; simp [k₂]
    have hq₂_lt_r₂ : (k₂ : ℝ) / (2 : ℝ) ^ n < r₂.val := by
      have : (k₂ : ℝ) / (2 : ℝ) ^ n = (k₁ : ℝ) / (2 : ℝ) ^ n + 1 / (2 : ℝ) ^ n := by
        simp [k₂, add_div]
      linarith [show (3 : ℝ) / (2 : ℝ) ^ n = 3 * (1 / (2 : ℝ) ^ n) by ring]
    have hk₂_le : k₂ ≤ 2 ^ n := by
      have hlt1 : (k₂ : ℝ) / (2 : ℝ) ^ n < 1 := hq₂_lt_r₂.trans r₂.property.2
      have : (k₂ : ℝ) < (2 : ℝ) ^ n := (div_lt_one h2n).mp hlt1
      exact le_of_lt (by exact_mod_cast this)
    have hk₁_le_pow : k₁ ≤ 2 ^ n := by omega
    have hq₂_le_sr₁ : SpecLE (val n k₂ hk₂_le) (s r₁) := by
      rw [heq]; exact (hsLUB r₂).1 _ ⟨n, k₂, hk₂_le, hq₂_lt_r₂, rfl⟩
    have hsr₁_mem : s r₁ ∈ interior (saturation {val n k₁ hk₁_le_pow}) :=
      hWB_trans_le (hval_lt n k₁ hk₁_le_pow n k₂ hk₂_le hq₁_lt_q₂) hq₂_le_sr₁
    obtain ⟨y, hyV, hyD⟩ := mem_closure_iff.mp (hsCl r₁) _ isOpen_interior hsr₁_mem
    obtain ⟨m, j, hj, hj_lt, rfl⟩ := hyD
    have hj_wb_k₁ : WB (val m j hj) (val n k₁ hk₁_le_pow) :=
      hval_lt m j hj n k₁ hk₁_le_pow (hj_lt.trans hr₁_lt)
    have hk₁_le_j : SpecLE (val n k₁ hk₁_le_pow) (val m j hj) := hWB_le hyV
    exact hnot_self (hvalP m j hj) (hWB_trans_le hj_wb_k₁ hk₁_le_j)
  exact not_countable_Ioo_zero_one (Function.Injective.countable hinj)

/-! ## 3. Noetherian sobriety and `T_D` / first-countability obstructions -/

/-- Every Noetherian sober `TDSpace` is finite. -/
theorem finite_of_noetherian_of_sober_of_tdSpace {X : Type*} [TopologicalSpace X]
    [TopologicalSpace.NoetherianSpace X] [SoberSpace X] [TDSpace X] : Finite X := by
  classical
  by_contra hinf
  have hwf := closed_wf_of_noetherian X
  let S : Set (TopologicalSpace.Closeds X) := { F | (F.carrier : Set X).Infinite }
  have hS_ne : S.Nonempty :=
    ⟨⊤, by simpa [S] using Set.infinite_univ_iff.mpr (not_finite_iff_infinite.mp hinf)⟩
  let F := hwf.min S hS_ne
  have hF_inf : (F.carrier : Set X).Infinite := hwf.min_mem S hS_ne
  have hF_min : ∀ G : TopologicalSpace.Closeds X, G < F → (G.carrier : Set X).Finite := by
    intro G hGF; by_contra hG_inf
    exact @WellFounded.not_lt_min _ _ hwf S G hG_inf hGF
  have hF_irred : IsIrreducible (F.carrier : Set X) := by
    refine ⟨hF_inf.nonempty,
      isPreirreducible_iff_isClosed_union_isClosed.mpr fun A B hA hB hFAB ↦ ?_⟩
    by_contra hnot
    push Not at hnot
    obtain ⟨hFA, hFB⟩ := hnot
    let FA : TopologicalSpace.Closeds X := ⟨F.carrier ∩ A, F.isClosed.inter hA⟩
    let FB : TopologicalSpace.Closeds X := ⟨F.carrier ∩ B, F.isClosed.inter hB⟩
    have hFA_lt : FA < F := lt_of_le_of_ne inter_subset_left (fun heq ↦
      hFA (fun x hx ↦ (heq ▸ hx : x ∈ FA.carrier).2))
    have hFB_lt : FB < F := lt_of_le_of_ne inter_subset_left (fun heq ↦
      hFB (fun x hx ↦ (heq ▸ hx : x ∈ FB.carrier).2))
    have hunion : (F.carrier : Set X) ⊆ FA.carrier ∪ FB.carrier := fun x hx ↦
      (hFAB hx).imp (fun h ↦ ⟨hx, h⟩) (fun h ↦ ⟨hx, h⟩)
    exact hF_inf (((hF_min FA hFA_lt).union (hF_min FB hFB_lt)).subset hunion)
  have : QuasiSober X := SoberSpace.toQuasiSober
  obtain ⟨g, hg⟩ := QuasiSober.sober hF_irred F.isClosed
  have hF_eq : (F.carrier : Set X) = closure {g} := hg.symm
  obtain ⟨U, V, hU, hV, hgUV⟩ := TDSpace.isLocallyClosed_singleton g
  have hFsubV : (F.carrier : Set X) ⊆ V := by
    rw [hF_eq]
    exact hV.closure_subset_iff.mpr (singleton_subset_iff.mpr (by
      have : g ∈ ({g} : Set X) := mem_singleton g; rw [hgUV] at this; exact this.2))
  have hgU : g ∈ U := by
    have : g ∈ ({g} : Set X) := mem_singleton g; rw [hgUV] at this; exact this.1
  have hFdiff_eq : (F.carrier : Set X) \ {g} = F.carrier \ U := by
    ext x
    simp only [Set.mem_sdiff, Set.mem_singleton_iff]
    constructor
    · rintro ⟨hxF, hxg⟩
      refine ⟨hxF, fun hxU ↦ hxg ?_⟩
      have : x ∈ U ∩ V := ⟨hxU, hFsubV hxF⟩
      rw [← hgUV] at this
      exact mem_singleton_iff.mp this
    · rintro ⟨hxF, hxU⟩
      exact ⟨hxF, fun h ↦ hxU (h ▸ hgU)⟩
  let G : TopologicalSpace.Closeds X := ⟨F.carrier \ U, F.isClosed.sdiff hU⟩
  have hG_lt : G < F := lt_of_le_of_ne Set.sdiff_subset (fun heq ↦ by
    have hgF : g ∈ F.carrier := by rw [hF_eq]; exact subset_closure (mem_singleton g)
    have : g ∈ G.carrier := by rw [heq]; exact hgF
    exact this.2 hgU)
  have hG_fin : (G.carrier : Set X).Finite := hF_min G hG_lt
  have hF_fin : (F.carrier : Set X).Finite := by
    have : (F.carrier : Set X) ⊆ insert g G.carrier := by
      intro x hx
      by_cases hxg : x = g
      · exact Or.inl hxg
      · right; change x ∈ F.carrier \ U; rw [← hFdiff_eq]; exact ⟨hx, hxg⟩
    exact (hG_fin.insert g).subset this
  exact hF_inf hF_fin

/-- Every Noetherian sober first-countable space is countable. -/
theorem countable_of_noetherian_of_sober_of_firstCountable {X : Type*} [TopologicalSpace X]
    [TopologicalSpace.NoetherianSpace X] [SoberSpace X] [FirstCountableTopology X] :
    Countable X := by
  classical
  have : T0Space X := SoberSpace.toT0Space
  by_contra hunc
  have hwf := closed_wf_of_noetherian X
  let S : Set (TopologicalSpace.Closeds X) := { F | ¬ (F.carrier : Set X).Countable }
  have hS_ne : S.Nonempty := ⟨⊤, fun hc ↦ hunc (Set.countable_univ_iff.mp hc)⟩
  let F := hwf.min S hS_ne
  have hF_unc : ¬ (F.carrier : Set X).Countable := hwf.min_mem S hS_ne
  have hF_min : ∀ G : TopologicalSpace.Closeds X, G < F → (G.carrier : Set X).Countable := by
    intro G hGF; by_contra hG_unc; exact @WellFounded.not_lt_min _ _ hwf S G hG_unc hGF
  have hF_irred : IsIrreducible (F.carrier : Set X) := by
    refine ⟨?_, isPreirreducible_iff_isClosed_union_isClosed.mpr fun A B hA hB hFAB ↦ ?_⟩
    · by_contra he; rw [not_nonempty_iff_eq_empty] at he; exact hF_unc (he ▸ countable_empty)
    · by_contra hnot
      push Not at hnot
      obtain ⟨hFA, hFB⟩ := hnot
      let FA : TopologicalSpace.Closeds X := ⟨F.carrier ∩ A, F.isClosed.inter hA⟩
      let FB : TopologicalSpace.Closeds X := ⟨F.carrier ∩ B, F.isClosed.inter hB⟩
      have hFA_lt : FA < F := lt_of_le_of_ne inter_subset_left (fun heq ↦
        hFA (fun x hx ↦ (heq ▸ hx : x ∈ FA.carrier).2))
      have hFB_lt : FB < F := lt_of_le_of_ne inter_subset_left (fun heq ↦
        hFB (fun x hx ↦ (heq ▸ hx : x ∈ FB.carrier).2))
      have hunion : (F.carrier : Set X) ⊆ FA.carrier ∪ FB.carrier := fun x hx ↦
        (hFAB hx).imp (fun h ↦ ⟨hx, h⟩) (fun h ↦ ⟨hx, h⟩)
      exact hF_unc (((hF_min FA hFA_lt).union (hF_min FB hFB_lt)).mono hunion)
  have : QuasiSober X := SoberSpace.toQuasiSober
  obtain ⟨g, hg⟩ := QuasiSober.sober hF_irred F.isClosed
  have hF_eq : (F.carrier : Set X) = closure {g} := hg.symm
  obtain ⟨U, hU_mem, hU_basis⟩ := (nhds_basis_opens g).exists_antitone_subbasis
  have hdiff_cnt : ∀ n, ((F.carrier : Set X) \ U n).Countable := by
    intro n
    let Gn : TopologicalSpace.Closeds X := ⟨F.carrier \ U n, F.isClosed.sdiff (hU_mem n).2⟩
    have hlt : Gn < F := lt_of_le_of_ne Set.sdiff_subset (fun heq ↦ by
      have hgF : g ∈ F.carrier := by rw [hF_eq]; exact subset_closure (mem_singleton g)
      have : g ∈ Gn.carrier := by rw [heq]; exact hgF
      exact this.2 (hU_mem n).1)
    exact hF_min Gn hlt
  have hFsub : (F.carrier : Set X) ⊆ insert g (⋃ n, (F.carrier : Set X) \ U n) := by
    intro y hyF
    by_cases hall : ∀ n, y ∈ U n
    · left
      have hy_le_g : SpecLE y g := by
        change y ∈ closure {g}; rwa [← hF_eq]
      have hg_le_y : SpecLE g y := by
        rw [specLE_iff_forall_isOpen]
        intro V hV hgV
        obtain ⟨n, hnV⟩ := hU_basis.mem_iff.mp (hV.mem_nhds hgV)
        exact hnV (hall n)
      exact SpecLE.antisymm hy_le_g hg_le_y
    · push Not at hall
      obtain ⟨n, hyn⟩ := hall
      exact Or.inr (mem_iUnion.mpr ⟨n, hyF, hyn⟩)
  exact hF_unc (((countable_iUnion hdiff_cnt).insert g).mono hFsub)

/-- Every Noetherian `TDSpace` `DSpace` that is first-countable is countable. -/
theorem countable_of_noetherian_of_tdSpace_of_dSpace_of_firstCountable
    {X : Type*} [TopologicalSpace X]
    [TopologicalSpace.NoetherianSpace X] [TDSpace X] [DSpace X] [FirstCountableTopology X] :
    Countable X := by
  classical
  have : T0Space X := DSpace.t0
  by_contra hunc
  have hwf := closed_wf_of_noetherian X
  let S : Set (TopologicalSpace.Closeds X) := { F | ¬ (F.carrier : Set X).Countable }
  have hS_ne : S.Nonempty := ⟨⊤, fun hc ↦ hunc (Set.countable_univ_iff.mp hc)⟩
  let F := hwf.min S hS_ne
  have hF_unc : ¬ (F.carrier : Set X).Countable := hwf.min_mem S hS_ne
  have hF_min : ∀ G : TopologicalSpace.Closeds X, G < F → (G.carrier : Set X).Countable := by
    intro G hGF; by_contra hG_unc; exact @WellFounded.not_lt_min _ _ hwf S G hG_unc hGF
  have hnext : ∀ x ∈ F.carrier, ∃ y ∈ F.carrier, SpecLE x y ∧ x ≠ y := by
    intro x hxF
    obtain ⟨U, hU_mem, hU_basis⟩ := (nhds_basis_opens x).exists_antitone_subbasis
    have hdiff_cnt : ∀ n, ((F.carrier : Set X) \ U n).Countable := by
      intro n
      let Gn : TopologicalSpace.Closeds X := ⟨F.carrier \ U n, F.isClosed.sdiff (hU_mem n).2⟩
      have hlt : Gn < F := lt_of_le_of_ne Set.sdiff_subset (fun heq ↦ by
        have : x ∈ Gn.carrier := by rw [heq]; exact hxF
        exact this.2 (hU_mem n).1)
      exact hF_min Gn hlt
    have hnot_sub : ¬ (F.carrier : Set X) ⊆ insert x (⋃ n, (F.carrier : Set X) \ U n) :=
      fun hsub ↦ hF_unc (((countable_iUnion hdiff_cnt).insert x).mono hsub)
    obtain ⟨y, hyF, hyNot⟩ := not_subset.mp hnot_sub
    have hyx : y ≠ x := fun h ↦ hyNot (Or.inl h)
    have hyU : ∀ n, y ∈ U n := by
      intro n; by_contra hyn; exact hyNot (Or.inr (mem_iUnion.mpr ⟨n, hyF, hyn⟩))
    have hxy : SpecLE x y := by
      rw [specLE_iff_forall_isOpen]
      intro V hV hxV
      obtain ⟨n, hnV⟩ := hU_basis.mem_iff.mp (hV.mem_nhds hxV)
      exact hnV (hyU n)
    exact ⟨y, hyF, hxy, hyx.symm⟩
  have hF_ne : (F.carrier : Set X).Nonempty := by
    by_contra he; rw [not_nonempty_iff_eq_empty] at he; exact hF_unc (he ▸ countable_empty)
  let step : { x : X // x ∈ F.carrier } → { x : X // x ∈ F.carrier } :=
    fun x ↦ ⟨(hnext x.val x.property).choose, (hnext x.val x.property).choose_spec.1⟩
  let c : ℕ → { x : X // x ∈ F.carrier } :=
    Nat.rec ⟨hF_ne.some, hF_ne.some_mem⟩ (fun _ x ↦ step x)
  have hc_step : ∀ n, SpecLE (c n).val (c (n + 1)).val ∧ (c n).val ≠ (c (n + 1)).val :=
    fun n ↦ (hnext (c n).val (c n).property).choose_spec.2
  have hc_mono : ∀ {m n}, m ≤ n → SpecLE (c m).val (c n).val := by
    intro m n hmn
    induction hmn with
    | refl => exact specLE_refl _
    | step _ ih => exact ih.trans (hc_step _).1
  let D : Set X := range (fun n ↦ (c n).val)
  have hD_dir : DirectedOn SpecLE D := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨(c (max m n)).val, ⟨max m n, rfl⟩, hc_mono (le_max_left m n), hc_mono (le_max_right m n)⟩
  obtain ⟨s, hsLUB, hsCl⟩ := DSpace.exists_lub_and_mem_closure D ⟨(c 0).val, 0, rfl⟩ hD_dir
  obtain ⟨U, V, hU, hV, hsUV⟩ := TDSpace.isLocallyClosed_singleton s
  have hsU : s ∈ U := by
    have : s ∈ ({s} : Set X) := mem_singleton s; rw [hsUV] at this; exact this.1
  have hclV : closure {s} ⊆ V := hV.closure_subset_iff.mpr (singleton_subset_iff.mpr (by
    have : s ∈ ({s} : Set X) := mem_singleton s; rw [hsUV] at this; exact this.2))
  obtain ⟨_, hcnU, ⟨n, rfl⟩⟩ := mem_closure_iff.mp hsCl U hU hsU
  have hcn_le_s : SpecLE (c n).val s := hsLUB.1 _ ⟨n, rfl⟩
  have hcn_eq_s : (c n).val = s := by
    have : (c n).val ∈ U ∩ V := ⟨hcnU, hclV hcn_le_s⟩
    rw [← hsUV] at this
    exact mem_singleton_iff.mp this
  have hcn1_le_s : SpecLE (c (n + 1)).val s := hsLUB.1 _ ⟨n + 1, rfl⟩
  rw [← hcn_eq_s] at hcn1_le_s
  exact (hc_step n).2 (SpecLE.antisymm (hc_step n).1 hcn1_le_s)

/-! ## 4. Countable stably compact spaces are second-countable and spectral -/

/-- Every countable compact Hausdorff space is second-countable. -/
private theorem secondCountable_of_countable_compact_t2 (X : Type*) [TopologicalSpace X]
    [Countable X] [CompactSpace X] [T2Space X] : SecondCountableTopology X := by
  classical
  have hfirst : FirstCountableTopology X := by
    refine ⟨fun x ↦ ?_⟩
    have hsep : ∀ y : { y : X // y ≠ x }, ∃ U V : Set X,
        IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y.val ∈ V ∧ Disjoint U V := by
      intro y
      obtain ⟨U, V, hU, hV, hxU, hyV, hdisj⟩ := t2_separation y.property.symm
      exact ⟨U, V, hU, hV, hxU, hyV, hdisj⟩
    choose U V hU hV hxU hyV hdisj using hsep
    let B : Finset { y : X // y ≠ x } → Set X := fun F ↦ ⋂ y ∈ F, U y
    have hB_basis : (𝓝 x).HasBasis (fun _ : Finset { y : X // y ≠ x } ↦ True) B := by
      refine ⟨fun W ↦ ⟨fun hW ↦ ?_, fun ⟨F, _, hFW⟩ ↦ ?_⟩⟩
      · obtain ⟨O, hOW, hO, hxO⟩ := mem_nhds_iff.mp hW
        have hcomp : IsCompact Oᶜ := hO.isClosed_compl.isCompact
        have hcov : Oᶜ ⊆ ⋃ y : { y : X // y ≠ x }, V y := by
          intro z hz
          have hzx : z ≠ x := fun h ↦ hz (h ▸ hxO)
          exact mem_iUnion.mpr ⟨⟨z, hzx⟩, hyV ⟨z, hzx⟩⟩
        obtain ⟨F, hF⟩ := hcomp.elim_finite_subcover V hV hcov
        refine ⟨F, trivial, fun z hz ↦ hOW ?_⟩
        by_contra hzO
        obtain ⟨y, hyF, hzVy⟩ := mem_iUnion₂.mp (hF hzO)
        have hzUy : z ∈ U y := mem_iInter₂.mp hz y hyF
        exact Set.disjoint_left.mp (hdisj y) hzUy hzVy
      · refine Filter.mem_of_superset ?_ hFW
        exact (isOpen_biInter_finset (fun y _ ↦ hU y)).mem_nhds
          (mem_iInter₂.mpr (fun y _ ↦ hxU y))
    have hcntF : Countable (Finset { y : X // y ≠ x }) := inferInstance
    exact hB_basis.isCountablyGenerated
  have hbase : ∀ x : X, ∃ f : ℕ → Set X, (∀ n, IsOpen (f n) ∧ x ∈ f n) ∧
      (nhds x).HasBasis (fun _ ↦ True) f := by
    intro x
    have := hfirst.nhds_generated_countable x
    obtain ⟨f, hf, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
    exact ⟨f, fun n ↦ ⟨(hf n).2, (hf n).1⟩, hb.to_hasBasis (fun n _ ↦ ⟨n, trivial, subset_rfl⟩)
      (fun n _ ↦ ⟨n, trivial, subset_rfl⟩)⟩
  choose f hf hb using hbase
  let S : Set (Set X) := range (fun p : X × ℕ ↦ f p.1 p.2)
  have hS_basis : TopologicalSpace.IsTopologicalBasis S :=
    TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
      (by rintro _ ⟨⟨x, n⟩, rfl⟩; exact (hf x n).1)
      (by
        intro x W hxW hW
        obtain ⟨n, -, hnW⟩ := (hb x).mem_iff.mp (hW.mem_nhds hxW)
        exact ⟨f x n, ⟨⟨x, n⟩, rfl⟩, (hf x n).2, hnW⟩)
  exact ⟨⟨S, Set.countable_range _, hS_basis.eq_generateFrom⟩⟩

/-- Every countable stably compact space (`Countable ∧ Sober ∧ Compact ∧ LocallyCompact ∧
Coherent`) is second-countable. -/
theorem secondCountableTopology_of_countable_of_stablyCompact {X : Type*} [t : TopologicalSpace X]
    [Countable X] [SoberSpace X] [CompactSpace X] [LocallyCompactSpace X] [CoherentSpace X] :
    SecondCountableTopology X := by
  classical
  have hsc : StablyCompactSpace X := ⟨⟩
  have hpatch : @CompactSpace X (patchTopology X) ∧ @T2Space X (patchTopology X) :=
    @patchTopology_compact_t2 X t hsc
  have hpatch_le_t : patchTopology X ≤ t := inf_le_left
  have hpatch_le_coc : patchTopology X ≤ cocompactTopology X := inf_le_right
  have hscPatch : @SecondCountableTopology X (patchTopology X) :=
    @secondCountable_of_countable_compact_t2 X (patchTopology X) _ hpatch.1 hpatch.2
  obtain ⟨ℬ, hℬ_cnt, -, hℬ_basis⟩ :=
    @TopologicalSpace.exists_countable_basis X (patchTopology X) hscPatch
  let ℬ' : Set (Set X) := (fun F : Finset ℬ ↦ ⋃ b ∈ F, (b : Set X)) '' Set.univ
  have hℬ'_cnt : ℬ'.Countable := by
    have : Countable ℬ := hℬ_cnt.to_subtype
    exact Set.countable_univ.image _
  let Good := { p : ℬ' × ℬ' // ∃ W : Set X, @IsOpen X t W ∧ p.1.val ⊆ W ∧ W ⊆ p.2.val }
  have : Countable ℬ' := hℬ'_cnt.to_subtype
  have : Countable Good := Subtype.countable
  let pick : Good → Set X := fun p ↦ p.property.choose
  let 𝒰 : Set (Set X) := range pick
  have h𝒰_cnt : 𝒰.Countable := Set.countable_range pick
  have h𝒰_basis : @TopologicalSpace.IsTopologicalBasis X t 𝒰 := by
    refine @TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds X t 𝒰 ?_ ?_
    · rintro _ ⟨p, rfl⟩
      exact p.property.choose_spec.1
    · intro x U hxU hU
      obtain ⟨K, hKnhds, hKU, hKcomp⟩ :=
        LocallyCompactSpace.local_compact_nhds x U (hU.mem_nhds hxU)
      obtain ⟨V, hVK, hVopen, hxV⟩ := mem_nhds_iff.mp hKnhds
      let K' := saturation K
      have hK'comp : IsCompact K' := IsCompact.saturation hKcomp
      have hK'sat : IsSaturated K' := isSaturated_saturation K
      have hVK' : V ⊆ K' := hVK.trans (subset_saturation K)
      have hK'U : K' ⊆ U := fun z hz ↦ by
        obtain ⟨a, ha, haz⟩ := mem_saturation_iff.mp hz
        exact specLE_iff_forall_isOpen.mp haz U hU (hKU ha)
      have hV_patch : @IsOpen X (patchTopology X) V := hpatch_le_t V hVopen
      have hU_patch : @IsOpen X (patchTopology X) U := hpatch_le_t U hU
      have hK'_closed_patch : @IsClosed X (patchTopology X) K' := by
        have hco : @IsOpen X (cocompactTopology X) K'ᶜ :=
          TopologicalSpace.isOpen_generateFrom_of_mem ⟨K', hK'comp, hK'sat, rfl⟩
        exact @IsClosed.mk X (patchTopology X) K' (hpatch_le_coc _ hco)
      have hK'_comp_patch : @IsCompact X (patchTopology X) K' :=
        @IsClosed.isCompact X (patchTopology X) K' hpatch.1 hK'_closed_patch
      obtain ⟨b₁, hb₁ℬ, hxb₁, hb₁V⟩ :=
        @TopologicalSpace.IsTopologicalBasis.exists_subset_of_mem_open X (patchTopology X) ℬ
          hℬ_basis x V hxV hV_patch
      have hb₁_mem : b₁ ∈ ℬ' := ⟨{⟨b₁, hb₁ℬ⟩}, trivial, by simp⟩
      have hcov : ∀ z ∈ K', ∃ b ∈ ℬ, z ∈ b ∧ b ⊆ U := fun z hz ↦
        @TopologicalSpace.IsTopologicalBasis.exists_subset_of_mem_open X (patchTopology X) ℬ
          hℬ_basis z U (hK'U hz) hU_patch
      choose g hgℬ hzg hgU using hcov
      obtain ⟨s, hs⟩ := @IsCompact.elim_finite_subcover X (patchTopology X) K' _ hK'_comp_patch
        (fun z : K' ↦ g z.val z.property)
        (fun z ↦ @TopologicalSpace.IsTopologicalBasis.isOpen X (patchTopology X) _ ℬ hℬ_basis
          (hgℬ z.val z.property))
        (fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hz⟩, hzg z hz⟩)
      let F : Finset ℬ := s.image (fun z : K' ↦ ⟨g z.val z.property, hgℬ z.val z.property⟩)
      let B₂ : Set X := ⋃ b ∈ F, (b : Set X)
      have hB₂_mem : B₂ ∈ ℬ' := ⟨F, trivial, rfl⟩
      have hK'B₂ : K' ⊆ B₂ := fun z hz ↦ by
        obtain ⟨w, hw, hzw⟩ := mem_iUnion₂.mp (hs hz)
        exact mem_biUnion (Finset.mem_image.mpr ⟨w, hw, rfl⟩) hzw
      have hB₂U : B₂ ⊆ U := by
        intro z hz
        obtain ⟨b, hbF, hzb⟩ := mem_iUnion₂.mp hz
        obtain ⟨w, _, rfl⟩ := Finset.mem_image.mp hbF
        exact hgU w.val w.property hzb
      let p : Good := ⟨(⟨b₁, hb₁_mem⟩, ⟨B₂, hB₂_mem⟩), ⟨V, hVopen, hb₁V, hVK'.trans hK'B₂⟩⟩
      refine ⟨pick p, ⟨p, rfl⟩, p.property.choose_spec.2.1 hxb₁,
        p.property.choose_spec.2.2.trans hB₂U⟩
  exact ⟨⟨𝒰, h𝒰_cnt, h𝒰_basis.eq_generateFrom⟩⟩

private theorem exists_dyadic_open_compact_chain {X : Type*} [TopologicalSpace X]
    [LocallyCompactSpace X] {U : Set X} (hU : IsOpen U) {x : X} (hxU : x ∈ U) :
    ∃ (Vd Kd : (n k : ℕ) → k ≤ 2 ^ n → Set X),
      (∀ n k hk, IsOpen (Vd n k hk)) ∧
      (∀ n k (hk : k < 2 ^ n), IsCompact (Kd n k (le_of_lt hk)) ∧
        IsSaturated (Kd n k (le_of_lt hk)) ∧
        Vd n k (le_of_lt hk) ⊆ Kd n k (le_of_lt hk) ∧ Kd n k (le_of_lt hk) ⊆ U) ∧
      x ∈ Vd 0 0 (by omega) ∧ Vd 0 1 (by omega) = U ∧
      (∀ (n₁ k₁ : ℕ) (hk₁ : k₁ ≤ 2 ^ n₁) (n₂ k₂ : ℕ) (hk₂ : k₂ ≤ 2 ^ n₂),
        (k₁ : ℝ) / (2 : ℝ) ^ n₁ < (k₂ : ℝ) / (2 : ℝ) ^ n₂ → Kd n₁ k₁ hk₁ ⊆ Vd n₂ k₂ hk₂) := by
  classical
  have hinterp : ∀ (K W : Set X), IsCompact K → IsOpen W → K ⊆ W →
      ∃ V K' : Set X, IsOpen V ∧ IsCompact K' ∧ IsSaturated K' ∧ K ⊆ V ∧ V ⊆ K' ∧ K' ⊆ W := by
    intro K W hK hW hKW
    have hloc : ∀ z ∈ K, ∃ V C : Set X,
        IsOpen V ∧ IsCompact C ∧ IsSaturated C ∧ z ∈ V ∧ V ⊆ C ∧ C ⊆ W := by
      intro z hz
      obtain ⟨C, hCnhds, hCW, hCcomp⟩ :=
        LocallyCompactSpace.local_compact_nhds z W (hW.mem_nhds (hKW hz))
      obtain ⟨V, hVC, hVopen, hzV⟩ := mem_nhds_iff.mp hCnhds
      refine ⟨V, saturation C, hVopen, IsCompact.saturation hCcomp, isSaturated_saturation C, hzV,
        hVC.trans (subset_saturation C), fun w hw ↦ ?_⟩
      obtain ⟨a, ha, haw⟩ := mem_saturation_iff.mp hw
      exact specLE_iff_forall_isOpen.mp haw W hW (hCW ha)
    choose fV fC hfV hfC hfCsat hzfV hfVC hfCW using hloc
    obtain ⟨s, hs⟩ := hK.elim_finite_subcover
      (fun z : K ↦ fV z.val z.property) (fun z ↦ hfV z.val z.property)
      (fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hz⟩, hzfV z hz⟩)
    refine ⟨⋃ z ∈ s, fV z.val z.property, ⋃ z ∈ s, fC z.val z.property,
      isOpen_biUnion (fun z _ ↦ hfV z.val z.property),
      s.isCompact_biUnion (fun z _ ↦ hfC z.val z.property), ?_, hs, ?_, ?_⟩
    · refine isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ ?_
      obtain ⟨z, hz, haz⟩ := mem_iUnion₂.mp ha
      exact mem_biUnion hz (isSaturated_iff_forall_specLE.mp (hfCsat z.val z.property) a haz b hab)
    · intro a ha
      obtain ⟨z, hz, haz⟩ := mem_iUnion₂.mp ha
      exact mem_biUnion hz (hfVC z.val z.property haz)
    · intro a ha
      obtain ⟨z, hz, haz⟩ := mem_iUnion₂.mp ha
      exact hfCW z.val z.property haz
  obtain ⟨V₀, K₀, hV₀, hK₀, hK₀sat, hxV₀, hV₀K₀, hK₀U⟩ :=
    hinterp {x} U isCompact_singleton hU (singleton_subset_iff.mpr hxU)
  let Valid (n : ℕ) (f : Fin (2 ^ n + 1) → Set X × Set X) : Prop :=
    (∀ i : Fin (2 ^ n + 1), IsOpen (f i).1 ∧ (i.val < 2 ^ n →
      IsCompact (f i).2 ∧ IsSaturated (f i).2 ∧ (f i).1 ⊆ (f i).2 ∧ (f i).2 ⊆ U)) ∧
    (∀ (i : ℕ) (hi : i < 2 ^ n), (f ⟨i, by omega⟩).2 ⊆ (f ⟨i + 1, by omega⟩).1) ∧
    (f ⟨0, by have := Nat.two_pow_pos n; omega⟩).1 = V₀ ∧ (f ⟨2 ^ n, by omega⟩).1 = U
  let base : { f : Fin (2 ^ 0 + 1) → Set X × Set X // Valid 0 f } :=
    ⟨fun i ↦ if i.val = 0 then (V₀, K₀) else (U, univ), by
      refine ⟨fun i ↦ ?_, fun i hi ↦ ?_, by simp, by simp⟩
      · by_cases h0 : i.val = 0
        · simp only [h0, ↓reduceIte]
          exact ⟨hV₀, fun _ ↦ ⟨hK₀, hK₀sat, hV₀K₀, hK₀U⟩⟩
        · simp only [h0, ↓reduceIte]
          exact ⟨hU, fun hlt ↦ absurd hlt (by have := i.isLt; omega)⟩
      · have hi0 : i = 0 := by simp at hi; omega
        subst hi0
        simpa using hK₀U⟩
  let Step : ∀ n, { f : Fin (2 ^ n + 1) → Set X × Set X // Valid n f } →
      { f : Fin (2 ^ (n + 1) + 1) → Set X × Set X // Valid (n + 1) f } := by
    intro n cur
    let mid : ∀ (k : ℕ) (hk : k < 2 ^ n),
        { p : Set X × Set X // IsOpen p.1 ∧ IsCompact p.2 ∧ IsSaturated p.2 ∧
          (cur.val ⟨k, by omega⟩).2 ⊆ p.1 ∧ p.1 ⊆ p.2 ∧ p.2 ⊆ (cur.val ⟨k + 1, by omega⟩).1 } :=
      fun k hk ↦
        let hK := ((cur.property.1 ⟨k, by omega⟩).2 hk).1
        let hVnext := (cur.property.1 ⟨k + 1, by omega⟩).1
        let hsub := cur.property.2.1 k hk
        let h := hinterp _ _ hK hVnext hsub
        ⟨(h.choose, h.choose_spec.choose), h.choose_spec.choose_spec⟩
    let next : Fin (2 ^ (n + 1) + 1) → Set X × Set X := fun i ↦
      if h : i.val % 2 = 0 then
        cur.val ⟨i.val / 2, by have hi := i.isLt; have hp := pow_succ 2 n; omega⟩
      else
        (mid (i.val / 2) (by have hi := i.isLt; have hp := pow_succ 2 n; omega)).val
    refine ⟨next, ?_, ?_, ?_, ?_⟩
    · intro i
      dsimp only [next]
      have hp : 2 ^ (n + 1) = 2 ^ n * 2 := pow_succ 2 n
      split_ifs with h
      · refine ⟨(cur.property.1 _).1, fun hlt ↦ ?_⟩
        exact (cur.property.1 _).2 (by change i.val / 2 < 2 ^ n; omega)
      · have hmid := (mid (i.val / 2) (by have := i.isLt; omega)).property
        refine ⟨hmid.1, fun _ ↦ ⟨hmid.2.1, hmid.2.2.1, hmid.2.2.2.2.1, ?_⟩⟩
        have hk1 : i.val / 2 + 1 ≤ 2 ^ n := by have := i.isLt; omega
        by_cases heq : i.val / 2 + 1 = 2 ^ n
        · have hUeq : (cur.val ⟨i.val / 2 + 1, by omega⟩).1 = U := by
            have hfin : (⟨i.val / 2 + 1, by omega⟩ : Fin (2 ^ n + 1)) = ⟨2 ^ n, by omega⟩ :=
              Fin.ext heq
            rw [hfin]
            exact cur.property.2.2.2
          exact hmid.2.2.2.2.2.trans hUeq.subset
        · have hlt' : i.val / 2 + 1 < 2 ^ n := by omega
          have h1 := ((cur.property.1 ⟨i.val / 2 + 1, by omega⟩).2 hlt').2.2.1
          have h2 := ((cur.property.1 ⟨i.val / 2 + 1, by omega⟩).2 hlt').2.2.2
          exact hmid.2.2.2.2.2.trans (h1.trans h2)
    · intro i hi
      dsimp only [next]
      have hp : 2 ^ (n + 1) = 2 ^ n * 2 := pow_succ 2 n
      by_cases he : i % 2 = 0
      · have he1 : (i + 1) % 2 ≠ 0 := by omega
        have hdiv : (i + 1) / 2 = i / 2 := by omega
        simp only [he, he1, ↓reduceDIte]
        have hm : ∀ (a b : ℕ) (ha : a < 2 ^ n) (hb : b < 2 ^ n), a = b →
            (mid a ha).val = (mid b hb).val := by
          intro a b ha hb hab; subst hab; rfl
        rw [hm ((i + 1) / 2) (i / 2) (by omega) (by omega) hdiv]
        exact (mid (i / 2) (by omega)).property.2.2.2.1
      · have he1 : (i + 1) % 2 = 0 := by omega
        have hdiv : (i + 1) / 2 = i / 2 + 1 := by omega
        simp only [he, he1, ↓reduceDIte]
        have hfin : (⟨(i + 1) / 2, by omega⟩ : Fin (2 ^ n + 1)) =
            ⟨i / 2 + 1, by omega⟩ := Fin.ext hdiv
        rw [hfin]
        exact (mid (i / 2) (by omega)).property.2.2.2.2.2
    · dsimp only [next]
      simp only [Nat.zero_mod, ↓reduceDIte]
      exact cur.property.2.2.1
    · dsimp only [next]
      have hp : 2 ^ (n + 1) = 2 ^ n * 2 := pow_succ 2 n
      have h0 : (2 ^ (n + 1)) % 2 = 0 := by omega
      simp only [h0, ↓reduceDIte]
      have hfin : (⟨2 ^ (n + 1) / 2, by omega⟩ : Fin (2 ^ n + 1)) =
          ⟨2 ^ n, by omega⟩ := Fin.ext (by dsimp; omega)
      rw [hfin]
      exact cur.property.2.2.2
  let level : ∀ n, { f : Fin (2 ^ n + 1) → Set X × Set X // Valid n f } := Nat.rec base Step
  have hlevel_double : ∀ n k (hk : k ≤ 2 ^ n),
      (level (n + 1)).val ⟨2 * k, by have := pow_succ 2 n; omega⟩ =
        (level n).val ⟨k, by omega⟩ := by
    intro n k hk
    change (if h : (2 * k) % 2 = 0 then _ else _) = _
    have h0 : (2 * k) % 2 = 0 := by omega
    simp only [h0, ↓reduceDIte]
    exact congrArg (level n).val (Fin.ext (by dsimp; omega))
  have hlevel_shift : ∀ n m k (hk : k ≤ 2 ^ n),
      (level (n + m)).val ⟨k * 2 ^ m, by
        have : k * 2 ^ m ≤ 2 ^ n * 2 ^ m := Nat.mul_le_mul_right _ hk
        rw [← pow_add] at this; omega⟩ = (level n).val ⟨k, by omega⟩ := by
    intro n m
    induction m with
    | zero => intro k hk; simp
    | succ m ih =>
      intro k hk
      have h1 : k * 2 ^ (m + 1) = 2 * (k * 2 ^ m) := by ring
      have hle : k * 2 ^ m ≤ 2 ^ (n + m) := by
        rw [pow_add]; exact Nat.mul_le_mul_right _ hk
      have hbd1 : k * 2 ^ (m + 1) < 2 ^ (n + (m + 1)) + 1 := by
        have : k * 2 ^ (m + 1) ≤ 2 ^ n * 2 ^ (m + 1) := Nat.mul_le_mul_right _ hk
        rw [← pow_add] at this; omega
      have heq : (⟨k * 2 ^ (m + 1), hbd1⟩ : Fin (2 ^ (n + (m + 1)) + 1)) =
          ⟨2 * (k * 2 ^ m), by rw [← Nat.add_assoc, pow_succ]; omega⟩ := Fin.ext h1
      rw [heq]
      exact (hlevel_double (n + m) (k * 2 ^ m) hle).trans (ih k hk)
  have hlevel_mono : ∀ n {i j : ℕ} (hi : i < j) (hj : j ≤ 2 ^ n),
      ((level n).val ⟨i, by omega⟩).2 ⊆ ((level n).val ⟨j, by omega⟩).1 := by
    intro n i j hi hj
    induction j with
    | zero => omega
    | succ j ih =>
      by_cases hij : i = j
      · subst hij
        exact (level n).property.2.1 i (by omega)
      · have hprev := ih (by omega) (by omega)
        have hjlt : j < 2 ^ n := by omega
        have hstep1 := ((level n).property.1 ⟨j, by omega⟩).2 hjlt
        have hstep2 := (level n).property.2.1 j hjlt
        exact hprev.trans (hstep1.2.2.1.trans hstep2)
  let Vd (n k : ℕ) (hk : k ≤ 2 ^ n) : Set X := ((level n).val ⟨k, by omega⟩).1
  let Kd (n k : ℕ) (hk : k ≤ 2 ^ n) : Set X := ((level n).val ⟨k, by omega⟩).2
  have hcomm : ∀ a b (h : a = b) (i : Fin (2 ^ a + 1)) (j : Fin (2 ^ b + 1)),
      i.val = j.val → (level a).val i = (level b).val j := by
    intro a b h; subst h; intro i j hij; exact congrArg (level a).val (Fin.ext hij)
  refine ⟨Vd, Kd, fun n k hk ↦ ((level n).property.1 ⟨k, by omega⟩).1,
    fun n k hk ↦ ((level n).property.1 ⟨k, by omega⟩).2 hk, ?_, ?_, ?_⟩
  · change x ∈ ((level 0).val ⟨0, by omega⟩).1
    rw [(level 0).property.2.2.1]
    exact hxV₀ (mem_singleton x)
  · change ((level 0).val ⟨2 ^ 0, by omega⟩).1 = U
    exact (level 0).property.2.2.2
  · intro n₁ k₁ hk₁ n₂ k₂ hk₂ hlt
    have hmul : k₁ * 2 ^ n₂ < k₂ * 2 ^ n₁ := by
      have h2₁ : (0 : ℝ) < (2 : ℝ) ^ n₁ := by positivity
      have h2₂ : (0 : ℝ) < (2 : ℝ) ^ n₂ := by positivity
      exact_mod_cast (div_lt_div_iff₀ h2₁ h2₂).mp hlt
    dsimp only [Kd, Vd]
    rw [← hlevel_shift n₁ n₂ k₁ hk₁, ← hlevel_shift n₂ n₁ k₂ hk₂]
    have hle : k₂ * 2 ^ n₁ ≤ 2 ^ (n₁ + n₂) := by
      rw [pow_add, Nat.mul_comm (2 ^ n₁)]; exact Nat.mul_le_mul_right _ hk₂
    rw [hcomm (n₂ + n₁) (n₁ + n₂) (Nat.add_comm n₂ n₁) _ ⟨k₂ * 2 ^ n₁, by omega⟩ rfl]
    exact hlevel_mono (n₁ + n₂) hmul hle

/-- Every countable, well-filtered, locally compact space has a basis of compact open sets
(`PrespectralSpace`), without assuming compactness, coherence, or sobriety. -/
theorem prespectralSpace_of_countable_of_wellFiltered_of_locallyCompact
    {X : Type*} [TopologicalSpace X] [Countable X] [WellFilteredSpace X]
    [LocallyCompactSpace X] : PrespectralSpace X := by
  classical
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_⟩
  intro x U hxU hU
  obtain ⟨Vd, Kd, hVd_open, hKd_prop, hxV₀, hV₁_eq, hKd_sub_Vd⟩ :=
    exists_dyadic_open_compact_chain hU hxU
  let f : X → ℝ := fun y ↦
    sInf { q : ℝ | ∃ (n k : ℕ) (hk : k ≤ 2 ^ n), q = (k : ℝ) / (2 : ℝ) ^ n ∧ y ∈ Vd n k hk }
  have hr_exists : ∃ r : ℝ, r ∈ Set.Ioo (0 : ℝ) 1 ∧ r ∉ range f := by
    by_contra hall
    push Not at hall
    have hcnt : (Set.Ioo (0 : ℝ) 1).Countable := (Set.countable_range f).mono hall
    exact not_countable_Ioo_zero_one hcnt.to_subtype
  obtain ⟨r, ⟨hr0, hr1⟩, hr_not⟩ := hr_exists
  let W : Set X := ⋃ (n : ℕ) (k : ℕ) (hk : k ≤ 2 ^ n) (_ : (k : ℝ) / (2 : ℝ) ^ n < r), Vd n k hk
  let 𝒦 : Set (Set X) :=
    { K | ∃ (n k : ℕ) (hk : k < 2 ^ n), r < (k : ℝ) / (2 : ℝ) ^ n ∧ K = Kd n k (le_of_lt hk) }
  have hexists_dyadic : ∀ b : ℝ, r < b → b ≤ 1 →
      ∃ (n k : ℕ) (hk : k < 2 ^ n), r < (k : ℝ) / (2 : ℝ) ^ n ∧ (k : ℝ) / (2 : ℝ) ^ n < b := by
    intro b hrb hb1
    obtain ⟨n, hn⟩ : ∃ n : ℕ, (2 : ℝ) / (2 : ℝ) ^ n < b - r := by
      have hpos : (0 : ℝ) < b - r := sub_pos.mpr hrb
      obtain ⟨n, hn⟩ := exists_nat_gt (2 / (b - r))
      refine ⟨n, ?_⟩
      have h2n : (n : ℝ) < (2 : ℝ) ^ n := by exact_mod_cast Nat.lt_two_pow_self (n := n)
      exact (div_lt_iff₀ (by positivity)).mpr
        ((div_lt_iff₀ hpos).mp (hn.trans h2n) |>.trans_eq (mul_comm _ _))
    let k : ℕ := Nat.floor (r * (2 : ℝ) ^ n) + 1
    have h2n : (0 : ℝ) < (2 : ℝ) ^ n := by positivity
    have hkcast : (k : ℝ) = (Nat.floor (r * (2 : ℝ) ^ n) : ℝ) + 1 := by simp [k]
    have hr_lt : r < (k : ℝ) / (2 : ℝ) ^ n := by
      rw [lt_div_iff₀ h2n]
      linarith [Nat.lt_floor_add_one (r * (2 : ℝ) ^ n)]
    have hk_ltb : (k : ℝ) / (2 : ℝ) ^ n < b := by
      have hfl : (Nat.floor (r * (2 : ℝ) ^ n) : ℝ) ≤ r * (2 : ℝ) ^ n :=
        Nat.floor_le (by positivity)
      rw [div_lt_iff₀ h2n]
      have : (2 : ℝ) < (b - r) * (2 : ℝ) ^ n := (div_lt_iff₀ h2n).mp hn
      linarith
    have hk_lt : k < 2 ^ n := by
      exact_mod_cast (div_lt_one h2n).mp (hk_ltb.trans_le hb1)
    exact ⟨n, k, hk_lt, hr_lt, hk_ltb⟩
  have h𝒦_ne : 𝒦.Nonempty := by
    obtain ⟨n, k, hk_lt, hr_lt, _⟩ := hexists_dyadic 1 hr1 le_rfl
    exact ⟨Kd n k (le_of_lt hk_lt), n, k, hk_lt, hr_lt, rfl⟩
  have hWC : W = ⋂₀ 𝒦 := by
    ext y
    constructor
    · intro hyW
      simp only [W, mem_iUnion] at hyW
      obtain ⟨n₁, k₁, hk₁, hlt₁, hyV⟩ := hyW
      intro K hK
      obtain ⟨n₂, k₂, hk₂, hlt₂, rfl⟩ := hK
      have h1 : Vd n₁ k₁ hk₁ ⊆ Kd n₁ k₁ hk₁ := by
        have hk₁_lt : k₁ < 2 ^ n₁ := by
          have hlt1 : (k₁ : ℝ) / (2 : ℝ) ^ n₁ < 1 := hlt₁.trans hr1
          have h2n : (0 : ℝ) < (2 : ℝ) ^ n₁ := by positivity
          exact_mod_cast (div_lt_one h2n).mp hlt1
        exact (hKd_prop n₁ k₁ hk₁_lt).2.2.1
      have h2 := hKd_sub_Vd n₁ k₁ hk₁ n₂ k₂ (le_of_lt hk₂) (hlt₁.trans hlt₂)
      exact (hKd_prop n₂ k₂ hk₂).2.2.1 (h2 (h1 hyV))
    · intro hyC
      have hfy_le : f y ≤ r := by
        by_contra hgt
        push Not at hgt
        let b := min 1 (f y)
        have hrb : r < b := lt_min hr1 hgt
        obtain ⟨n, hn⟩ : ∃ n : ℕ, (3 : ℝ) / (2 : ℝ) ^ n < b - r := by
          have hpos : (0 : ℝ) < b - r := sub_pos.mpr hrb
          obtain ⟨n, hn⟩ := exists_nat_gt (3 / (b - r))
          refine ⟨n, ?_⟩
          have h2n : (n : ℝ) < (2 : ℝ) ^ n := by exact_mod_cast Nat.lt_two_pow_self (n := n)
          exact (div_lt_iff₀ (by positivity)).mpr
            ((div_lt_iff₀ hpos).mp (hn.trans h2n) |>.trans_eq (mul_comm _ _))
        let k₂ : ℕ := Nat.floor (r * (2 : ℝ) ^ n) + 1
        let k₃ : ℕ := k₂ + 1
        have h2n : (0 : ℝ) < (2 : ℝ) ^ n := by positivity
        have hk₂cast : (k₂ : ℝ) = (Nat.floor (r * (2 : ℝ) ^ n) : ℝ) + 1 := by simp [k₂]
        have hr_lt_q₂ : r < (k₂ : ℝ) / (2 : ℝ) ^ n := by
          rw [lt_div_iff₀ h2n]
          linarith [Nat.lt_floor_add_one (r * (2 : ℝ) ^ n)]
        have hq₂_lt_q₃ : (k₂ : ℝ) / (2 : ℝ) ^ n < (k₃ : ℝ) / (2 : ℝ) ^ n := by
          apply div_lt_div_of_pos_right _ h2n; simp [k₃]
        have hq₃_lt_b : (k₃ : ℝ) / (2 : ℝ) ^ n < b := by
          have hfl : (Nat.floor (r * (2 : ℝ) ^ n) : ℝ) ≤ r * (2 : ℝ) ^ n :=
            Nat.floor_le (by positivity)
          have hkeq : (k₃ : ℝ) = (Nat.floor (r * (2 : ℝ) ^ n) : ℝ) + 2 := by simp [k₃, k₂]; ring
          have : (3 : ℝ) < (b - r) * (2 : ℝ) ^ n := (div_lt_iff₀ h2n).mp hn
          rw [div_lt_iff₀ h2n]
          linarith
        have hk₂_lt : k₂ < 2 ^ n := by
          have : (k₂ : ℝ) / (2 : ℝ) ^ n < 1 := (hq₂_lt_q₃.trans hq₃_lt_b).trans_le (min_le_left _ _)
          exact_mod_cast (div_lt_one h2n).mp this
        have hk₃_le : k₃ ≤ 2 ^ n := by omega
        have hyK₂ : y ∈ Kd n k₂ (le_of_lt hk₂_lt) := hyC _ ⟨n, k₂, hk₂_lt, hr_lt_q₂, rfl⟩
        have hyV₃ : y ∈ Vd n k₃ hk₃_le :=
          hKd_sub_Vd n k₂ (le_of_lt hk₂_lt) n k₃ hk₃_le hq₂_lt_q₃ hyK₂
        have hbdd : BddBelow { q : ℝ | ∃ (n k : ℕ) (hk : k ≤ 2 ^ n),
            q = (k : ℝ) / (2 : ℝ) ^ n ∧ y ∈ Vd n k hk } :=
          ⟨0, by rintro _ ⟨n', k', _, rfl, _⟩; positivity⟩
        have hle_fy : f y ≤ (k₃ : ℝ) / (2 : ℝ) ^ n :=
          csInf_le hbdd ⟨n, k₃, hk₃_le, rfl, hyV₃⟩
        exact not_lt.mpr hle_fy (hq₃_lt_b.trans_le (min_le_right _ _))
      have hfy_lt : f y < r := lt_of_le_of_ne hfy_le (fun h ↦ hr_not ⟨y, h⟩)
      have hSy_ne : { q : ℝ | ∃ (n k : ℕ) (hk : k ≤ 2 ^ n),
          q = (k : ℝ) / (2 : ℝ) ^ n ∧ y ∈ Vd n k hk }.Nonempty := by
        obtain ⟨K₀', n₀, k₀, hk₀, hr₀, rfl⟩ := h𝒦_ne
        have hyK₀' : y ∈ Kd n₀ k₀ (le_of_lt hk₀) := hyC _ ⟨n₀, k₀, hk₀, hr₀, rfl⟩
        have hyU : y ∈ U := (hKd_prop n₀ k₀ hk₀).2.2.2 hyK₀'
        exact ⟨1, 0, 1, by omega, by simp, hV₁_eq.symm ▸ hyU⟩
      obtain ⟨q, ⟨n, k, hk, rfl, hyV⟩, hq_lt⟩ := exists_lt_of_csInf_lt hSy_ne hfy_lt
      simp only [W, mem_iUnion]
      exact ⟨n, k, hk, hq_lt, hyV⟩
  have hW_open : IsOpen W :=
    isOpen_iUnion fun n ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun hk ↦ isOpen_iUnion fun _ ↦
      hVd_open n k hk
  have h𝒦_dir : DirectedOn (· ⊇ ·) 𝒦 := by
    rintro K₁ ⟨n₁, k₁, hk₁, hr₁, rfl⟩ K₂ ⟨n₂, k₂, hk₂, hr₂, rfl⟩
    let q₁ : ℝ := (k₁ : ℝ) / (2 : ℝ) ^ n₁
    let q₂ : ℝ := (k₂ : ℝ) / (2 : ℝ) ^ n₂
    have hq₁_le1 : q₁ ≤ 1 := by
      have h2n : (0 : ℝ) < (2 : ℝ) ^ n₁ := by positivity
      exact (div_le_one h2n).mpr (by exact_mod_cast le_of_lt hk₁)
    obtain ⟨n₃, k₃, hk₃, hr₃, hq₃⟩ :=
      hexists_dyadic (min q₁ q₂) (lt_min hr₁ hr₂) ((min_le_left _ _).trans hq₁_le1)
    refine ⟨Kd n₃ k₃ (le_of_lt hk₃), ⟨n₃, k₃, hk₃, hr₃, rfl⟩, ?_, ?_⟩
    · exact (hKd_sub_Vd n₃ k₃ (le_of_lt hk₃) n₁ k₁ (le_of_lt hk₁)
        (hq₃.trans_le (min_le_left _ _))).trans (hKd_prop n₁ k₁ hk₁).2.2.1
    · exact (hKd_sub_Vd n₃ k₃ (le_of_lt hk₃) n₂ k₂ (le_of_lt hk₂)
        (hq₃.trans_le (min_le_right _ _))).trans (hKd_prop n₂ k₂ hk₂).2.2.1
  have h𝒦_ks : ∀ K ∈ 𝒦, IsCompact K ∧ IsSaturated K := by
    rintro K ⟨n, k, hk, -, rfl⟩
    exact ⟨(hKd_prop n k hk).1, (hKd_prop n k hk).2.1⟩
  have hW_comp : IsCompact W := by
    rw [hWC, isCompact_iff_finite_subcover]
    intro ι V hVopen hcov
    obtain ⟨K, hKmem, hKsub⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
      𝒦 h𝒦_ne h𝒦_dir h𝒦_ks (⋃ i, V i) (isOpen_iUnion hVopen) hcov
    obtain ⟨t, ht⟩ := (h𝒦_ks K hKmem).1.elim_finite_subcover V hVopen hKsub
    exact ⟨t, (sInter_subset_of_mem hKmem).trans ht⟩
  have hxW : x ∈ W := by
    simp only [W, mem_iUnion]
    exact ⟨0, 0, by omega, by simpa using hr0, hxV₀⟩
  have hWU : W ⊆ U := by
    rw [hWC]
    obtain ⟨K₀', n₀, k₀, hk₀, hr₀, rfl⟩ := h𝒦_ne
    have hmem : Kd n₀ k₀ (le_of_lt hk₀) ∈ 𝒦 := ⟨n₀, k₀, hk₀, hr₀, rfl⟩
    exact (sInter_subset_of_mem hmem).trans (hKd_prop n₀ k₀ hk₀).2.2.2
  exact ⟨W, ⟨hW_open, hW_comp⟩, hxW, hWU⟩

/-- Every countable stably compact space (`Countable ∧ Sober ∧ Compact ∧ LocallyCompact ∧
Coherent`) has a basis of compact open sets (`PrespectralSpace`), hence is spectral. -/
@[nolint unusedArguments]
theorem prespectralSpace_of_countable_of_stablyCompact {X : Type*} [TopologicalSpace X]
    [Countable X] [SoberSpace X] [CompactSpace X] [LocallyCompactSpace X] [CoherentSpace X] :
    PrespectralSpace X := by
  have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
  exact prespectralSpace_of_countable_of_wellFiltered_of_locallyCompact

end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.FirstCountableWellFilteredSober
section _Consolidated_015

/-!
# First-countable well-filtered spaces are quasi-sober

We prove that every first-countable well-filtered topological space is quasi-sober: every
irreducible closed set is the closure of a point. Together with the $T_0$ axiom this says that a
first-countable well-filtered $T_0$ space is sober.

The argument uses well-filteredness twice. Let `F` be irreducible and closed.

* `exists_specLE_upper`: any two points `a, b ∈ F` have a common upper bound in `F` for the
  specialisation preorder. Fixing decreasing open neighbourhood bases `B z n`, choose recursively
  `c n ∈ F ∩ B a n ∩ B b n ∩ ⋂_{j < n} B (c j) n` (possible by irreducibility). Each tail
  `{c n | n ≥ m}` converges to `c m`, hence is compact; the saturations of the tails form a
  decreasing family of compact saturated sets, and well-filteredness applied with the open set
  `Fᶜ` gives a point of `F` in all of them, which lies above `a` and `b`.
* `quasiSober_of_firstCountable_of_wellFiltered`: the principal upper sets of the points of `F`
  form a filtered family of compact saturated sets, and well-filteredness again gives a point of
  `F` above every point of `F`, a generic point of `F`.

## References

The result is Theorem 4.2 ((2) ⇒ (1)) of X. Xu, C. Shen, X. Xi and D. Zhao, *First
countability, ω-well-filtered spaces and reflections*, Topology Appl. 279 (2020) 107255
(arXiv:1911.13201); the directedness of irreducible closed sets is its Theorem 4.1. The arXiv
version (v1, 2019, pp. 7–8) was read, and the theorem and page numbers here are from it; the
published version was not read. The construction in `exists_specLE_upper` follows the proof of
Theorem 4.1. The second step, a second application of well-filteredness in place of the paper's
argument through $d$-spaces, is the agents' own variant. The reference and argument outline
were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and
checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

universe u

namespace TopologyByExample.FirstCountableWellFilteredSober

open Set Filter Topology TopologyByExample

variable {X : Type u} [TopologicalSpace X]

/-- In a nonempty preirreducible set `F`, finitely many open sets (given as a list), each meeting
`F`, have open intersection meeting `F`. -/
theorem preirreducible_inter_list {F : Set X} (hF : IsPreirreducible F) (hne : F.Nonempty)
    (L : List (Set X)) (hL : ∀ u ∈ L, IsOpen u ∧ (F ∩ u).Nonempty) :
    IsOpen {x | ∀ u ∈ L, x ∈ u} ∧ (F ∩ {x | ∀ u ∈ L, x ∈ u}).Nonempty := by
  induction L with
  | nil => simpa using hne
  | cons v L ih =>
    have hv := hL v List.mem_cons_self
    obtain ⟨ho, hn⟩ := ih fun u hu ↦ hL u (List.mem_cons_of_mem _ hu)
    have heq : {x | ∀ u ∈ v :: L, x ∈ u} = v ∩ {x | ∀ u ∈ L, x ∈ u} := by
      ext x
      simp
    rw [heq]
    exact ⟨hv.1.inter ho, hF _ _ hv.1 ho hv.2 hn⟩

/-- In a first-countable space every point has a decreasing sequence of open neighbourhoods
forming a neighbourhood basis. -/
theorem exists_open_antitone_basis [FirstCountableTopology X] :
    ∃ B : X → ℕ → Set X, (∀ x n, IsOpen (B x n)) ∧ (∀ x n, x ∈ B x n) ∧
      (∀ x, Antitone (B x)) ∧ ∀ x W, W ∈ 𝓝 x → ∃ k, B x k ⊆ W := by
  choose u hu using fun x : X ↦ (𝓝 x).exists_antitone_basis
  refine ⟨fun x n ↦ interior (u x n), fun x n ↦ isOpen_interior,
    fun x n ↦ mem_interior_iff_mem_nhds.2 ((hu x).mem n),
    fun x m n hmn ↦ interior_mono ((hu x).antitone hmn), fun x W hW ↦ ?_⟩
  obtain ⟨k, -, hk⟩ := (hu x).toHasBasis.mem_iff.1 hW
  exact ⟨k, interior_subset.trans hk⟩

/-- In a first-countable well-filtered space, any two points of an irreducible closed set `F`
have a common upper bound in `F` for the specialisation preorder. -/
theorem exists_specLE_upper [FirstCountableTopology X] [WellFilteredSpace X] {F : Set X}
    (hF : IsIrreducible F) (hFc : IsClosed F) {a b : X} (ha : a ∈ F) (hb : b ∈ F) :
    ∃ p ∈ F, SpecLE a p ∧ SpecLE b p := by
  obtain ⟨B, hBo, hBm, hBa, hBb⟩ := exists_open_antitone_basis (X := X)
  -- The admissible choices at stage `n`, given the list `l` of earlier choices.
  let S : ℕ → List X → Set X := fun n l ↦ {x | ∀ u ∈ B a n :: B b n :: l.map (B · n), x ∈ u}
  have hS : ∀ n l, (∀ y ∈ l, y ∈ F) → (F ∩ S n l).Nonempty := by
    intro n l hl
    refine (preirreducible_inter_list hF.isPreirreducible hF.nonempty _ ?_).2
    intro u hu
    simp only [List.mem_cons, List.mem_map] at hu
    rcases hu with rfl | rfl | ⟨y, hy, rfl⟩
    · exact ⟨hBo _ _, a, ha, hBm _ _⟩
    · exact ⟨hBo _ _, b, hb, hBm _ _⟩
    · exact ⟨hBo _ _, y, hl y hy, hBm _ _⟩
  have hex : ∀ n l, ∃ x, (∀ y ∈ l, y ∈ F) → x ∈ F ∩ S n l := fun n l ↦ by
    by_cases hl : ∀ y ∈ l, y ∈ F
    · obtain ⟨x, hx⟩ := hS n l hl
      exact ⟨x, fun _ ↦ hx⟩
    · exact ⟨a, fun h ↦ (hl h).elim⟩
  choose next hnext using hex
  obtain ⟨L, hL0, hLs⟩ : ∃ L : ℕ → List X, L 0 = [] ∧ ∀ n, L (n + 1) = next n (L n) :: L n :=
    ⟨fun n ↦ Nat.rec [] (fun n l ↦ next n l :: l) n, rfl, fun _ ↦ rfl⟩
  set c : ℕ → X := fun n ↦ next n (L n)
  have hLF : ∀ n, ∀ y ∈ L n, y ∈ F := by
    intro n
    induction n with
    | zero => simp [hL0]
    | succ n ih =>
      rw [hLs]
      rintro y (_ | ⟨_, hy⟩)
      · exact (hnext n (L n) ih).1
      · exact ih y hy
  have hcS : ∀ n, c n ∈ F ∩ S n (L n) := fun n ↦ hnext n (L n) (hLF n)
  have hLmem : ∀ n, ∀ j < n, c j ∈ L n := by
    intro n
    induction n with
    | zero => intro j hj; omega
    | succ n ih =>
      intro j hj
      rw [hLs]
      rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
      · exact List.mem_cons_of_mem _ (ih j hj)
      · exact List.mem_cons_self
  have hcF : ∀ n, c n ∈ F := fun n ↦ (hcS n).1
  have hca : ∀ n, c n ∈ B a n := fun n ↦ (hcS n).2 _ List.mem_cons_self
  have hcb : ∀ n, c n ∈ B b n := fun n ↦ (hcS n).2 _ (by simp)
  have hcc : ∀ j n, j < n → c n ∈ B (c j) n := fun j n hjn ↦
    (hcS n).2 _ (by simp only [List.mem_cons, List.mem_map]; exact Or.inr (Or.inr
      ⟨c j, hLmem n j hjn, rfl⟩))
  -- Each tail of `c` converges to its first term.
  have hlim : ∀ m, Tendsto (fun n ↦ c (m + n)) atTop (𝓝 (c m)) := by
    intro m W hW
    obtain ⟨k, hk⟩ := hBb _ W hW
    have h : ∀ᶠ n in atTop, c (m + n) ∈ W :=
      eventually_atTop.2 ⟨k + 1, fun n hn ↦ hk (hBa _ (by omega) (hcc m (m + n) (by omega)))⟩
    exact h
  set K : ℕ → Set X := fun m ↦ saturation (range fun n ↦ c (m + n))
  have hKc : ∀ m, IsCompact (K m) := by
    intro m
    have h := (hlim m).isCompact_insert_range
    rw [insert_eq_of_mem (mem_range.2 ⟨0, by simp⟩)] at h
    exact h.saturation
  have hKanti : Antitone K := by
    intro m m' hmm' x hx
    obtain ⟨y, ⟨n, rfl⟩, hy⟩ := mem_saturation_iff.1 hx
    exact mem_saturation_iff.2 ⟨c (m' + n), ⟨m' - m + n, by
      simp only [← add_assoc, Nat.add_sub_cancel' hmm']⟩, hy⟩
  have hdir : DirectedOn (· ⊇ ·) (range K) :=
    directedOn_range.2 fun i j ↦ ⟨max i j, hKanti (le_max_left _ _), hKanti (le_max_right _ _)⟩
  have hp : (F ∩ ⋂₀ range K).Nonempty := by
    by_contra h
    have hsub : ⋂₀ range K ⊆ Fᶜ := fun x hx hxF ↦ h ⟨x, hxF, hx⟩
    obtain ⟨_, ⟨m, rfl⟩, hm⟩ := WellFilteredSpace.exists_subset_of_sInter_subset (range K)
      (range_nonempty K) hdir (by rintro _ ⟨m, rfl⟩; exact ⟨hKc m, isSaturated_saturation _⟩)
      Fᶜ hFc.isOpen_compl hsub
    exact hm (subset_saturation _ ⟨0, by simp⟩) (hcF m)
  obtain ⟨p, hpF, hpK⟩ := hp
  have key : ∀ z, (∀ n, c n ∈ B z n) → SpecLE z p := by
    intro z hz
    refine specLE_iff_forall_isOpen.2 fun W hW hzW ↦ ?_
    obtain ⟨k, hk⟩ := hBb z W (hW.mem_nhds hzW)
    obtain ⟨y, ⟨n, rfl⟩, hy⟩ := mem_saturation_iff.1 (hpK (K k) ⟨k, rfl⟩)
    exact specLE_iff_forall_isOpen.1 hy W hW (hk (hBa z (Nat.le_add_right k n) (hz (k + n))))
  exact ⟨p, hpF, key a hca, key b hcb⟩

/-- **A first-countable well-filtered space is quasi-sober**: every irreducible closed set is the
closure of a point. -/
theorem quasiSober_of_firstCountable_of_wellFiltered [FirstCountableTopology X]
    [WellFilteredSpace X] : QuasiSober X := by
  refine ⟨fun {F} hF hFc ↦ ?_⟩
  let 𝒦 : Set (Set X) := (fun x ↦ saturation ({x} : Set X)) '' F
  have hdir : DirectedOn (· ⊇ ·) 𝒦 := by
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    obtain ⟨p, hp, hxp, hyp⟩ := exists_specLE_upper hF hFc hx hy
    refine ⟨_, ⟨p, hp, rfl⟩, ?_, ?_⟩ <;> intro z hz <;>
      simp only [saturation_singleton_eq, mem_ofPred_eq] at hz ⊢
    · exact hxp.trans hz
    · exact hyp.trans hz
  have hupper : ∃ z ∈ F, ∀ x ∈ F, SpecLE x z := by
    by_contra h
    push Not at h
    have hsub : ⋂₀ 𝒦 ⊆ Fᶜ := fun z hz hzF ↦ by
      obtain ⟨x, hx, hxz⟩ := h z hzF
      exact hxz (by simpa [saturation_singleton_eq] using hz _ ⟨x, hx, rfl⟩)
    obtain ⟨_, ⟨x, hx, rfl⟩, hKx⟩ := WellFilteredSpace.exists_subset_of_sInter_subset 𝒦
      (hF.nonempty.image _) hdir
      (by rintro _ ⟨x, -, rfl⟩; exact ⟨isCompact_saturation_singleton x, isSaturated_saturation _⟩)
      Fᶜ hFc.isOpen_compl hsub
    exact hKx (mem_saturation_singleton x) hx
  obtain ⟨z, hz, hzF⟩ := hupper
  exact ⟨z, subset_antisymm (hFc.closure_subset_iff.2 (singleton_subset_iff.2 hz)) hzF⟩

end TopologyByExample.FirstCountableWellFilteredSober

end

end _Consolidated_015
