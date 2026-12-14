/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.WellFoundedSet
public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Order.T5
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Theorems.Paracompactness

/-!
# Linearly ordered spaces in which closed sets are `Gδ` are paracompact

Let `X` be a linear order with its order topology, and suppose every closed set of `X` is a `Gδ`
set. Then `X` is paracompact (`paracompactSpace_of_orderTopology_of_isGδ`). In particular a
perfectly normal linearly ordered space is paracompact
(`paracompactSpace_of_orderTopology_of_perfectlyNormalSpace`).

## Proof

Fix an open cover `𝒰`. Call two points *linked* when the closed interval between them is covered
by finitely many members of `𝒰`. This is an equivalence relation whose classes are convex and
open, hence also closed. It suffices to refine `𝒰` on each class `E` by a locally finite family of
open subsets of `E`, and by symmetry to do this on the part `R` of `E` to the right of a point `e`.

If `R` has a greatest element `m`, finitely many members of `𝒰` cover `[e, m]`. Otherwise `R` has
no supremum, because `E` is closed. The main step (`exists_cofinal_isWF_closed_discrete`) is that
`R` then has a cofinal, well-ordered subset `C` all of whose subsets are closed. Given `C`, write
`c⁺` for the successor of `c` in `C` and let `O c` be the set of the points of `E` that lie
below `c⁺` and strictly above every element of `C` below `c`. These sets are open, every point of
`E` lies in one of them, and `O c` meets `O c'` only when `c` and `c'` are equal or adjacent. The
traces on `O c` of finitely many members of `𝒰` covering `[e, c⁺]` form the refinement.

For the main step, take a cofinal well-ordered subset `W` of `R` and let `S` be the set of the
elements of `W` that are not limits of smaller elements of `W`; it is cofinal and relatively
discrete. Its set of accumulation points is closed, hence an intersection of open sets `Uₙ`, and
every subset of `S \ Uₙ` is closed. If some `S \ Uₙ` is cofinal we are done. Otherwise each
`S \ Uₙ` is bounded in `W`, so `W` has a countable cofinal subset, and the range of a monotone
cofinal sequence has the required properties because `R` has no supremum.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

namespace PerfectOrder

variable {X : Type*} [LinearOrder X]

/-! ### Well-ordered cofinal subsets -/

/-- Every set in a linear order has a well-ordered cofinal subset. -/
theorem exists_isWF_cofinal (R : Set X) :
    ∃ W ⊆ R, W.IsWF ∧ ∀ r ∈ R, ∃ w ∈ W, r ≤ w := by
  have hwf : WellFounded (WellOrderingRel : X → X → Prop) := WellOrderingRel.isWellOrder.wf
  refine ⟨{r | r ∈ R ∧ ∀ s ∈ R, WellOrderingRel s r → s < r}, fun r hr => hr.1, ?_, fun r hr => ?_⟩
  · refine Set.WellFoundedOn.mono' (r := WellOrderingRel) (fun a ha b hb hab => ?_)
      hwf.wellFoundedOn
    by_contra hnab
    by_cases hba : WellOrderingRel b a
    · exact (ha.2 b hb.1 hba).not_gt hab
    · exact hab.ne (Std.Trichotomous.trichotomous (r := WellOrderingRel) a b hnab hba)
  · have hne : {s | s ∈ R ∧ r ≤ s}.Nonempty := ⟨r, hr, le_rfl⟩
    refine ⟨hwf.min _ hne, ⟨(hwf.min_mem _ hne).1, fun t ht htlt => ?_⟩, (hwf.min_mem _ hne).2⟩
    by_contra hlt
    exact hwf.not_lt_min {s | s ∈ R ∧ r ≤ s} (x := t)
      ⟨ht, (hwf.min_mem _ hne).2.trans (not_lt.1 hlt)⟩ htlt

/-- A nonempty subset of a well-ordered set has a least element. -/
theorem exists_least_of_isWF {C A : Set X} (hC : C.IsWF) (hA : A ⊆ C) (hne : A.Nonempty) :
    ∃ a ∈ A, ∀ b ∈ A, a ≤ b :=
  ⟨(hC.mono hA).min hne, (hC.mono hA).min_mem hne, fun _ hb => (hC.mono hA).min_le hne hb⟩

/-- In a well-ordered set without a greatest element every element has a successor. -/
theorem exists_succ_of_isWF {C : Set X} (hC : C.IsWF) (hmax : ∀ c ∈ C, ∃ d ∈ C, c < d) :
    ∀ c ∈ C, ∃ v ∈ C, c < v ∧ ∀ u ∈ C, c < u → v ≤ u := by
  intro c hc
  obtain ⟨d, hd, hcd⟩ := hmax c hc
  obtain ⟨v, ⟨hvC, hcv⟩, hv⟩ :=
    exists_least_of_isWF hC (A := {d | d ∈ C ∧ c < d}) (fun d hd => hd.1) ⟨d, hd, hcd⟩
  exact ⟨v, hvC, hcv, fun u hu hcu => hv u ⟨hu, hcu⟩⟩

/-- The running maximum of a sequence. -/
def runMax (f : ℕ → X) : ℕ → X
  | 0 => f 0
  | n + 1 => max (runMax f n) (f (n + 1))

/-- The running maximum is monotone. -/
theorem runMax_monotone (f : ℕ → X) : Monotone (runMax f) :=
  monotone_nat_of_le_succ fun _ => le_max_left _ _

/-- A sequence is below its running maximum. -/
theorem le_runMax (f : ℕ → X) : ∀ n, f n ≤ runMax f n
  | 0 => le_rfl
  | _ + 1 => le_max_right _ _

/-- The running maximum takes values in every set containing the sequence. -/
theorem runMax_mem {f : ℕ → X} {W : Set X} (hf : ∀ n, f n ∈ W) : ∀ n, runMax f n ∈ W
  | 0 => hf 0
  | n + 1 => by
    rcases max_choice (runMax f n) (f (n + 1)) with h | h
    · exact (show runMax f (n + 1) = runMax f n from h) ▸ runMax_mem hf n
    · exact (show runMax f (n + 1) = f (n + 1) from h) ▸ hf (n + 1)

variable [TopologicalSpace X] [OrderTopology X]

/-! ### Cofinal closed discrete sets -/

/-- The strict upper bounds of a closed set form an open set. -/
theorem isOpen_setOf_forall_lt {D : Set X} (hD : IsClosed D) : IsOpen {x | ∀ d ∈ D, d < x} := by
  refine isOpen_iff_mem_nhds.2 fun x hx => ?_
  rcases D.eq_empty_or_nonempty with rfl | ⟨d₀, hd₀⟩
  · exact mem_of_superset univ_mem fun y _ d hd => absurd hd (notMem_empty d)
  · have hxD : x ∉ D := fun h => lt_irrefl x (hx x h)
    obtain ⟨l, hl, hsub⟩ :=
      exists_Ioc_subset_of_mem_nhds (hD.isOpen_compl.mem_nhds hxD) ⟨d₀, hx d₀ hd₀⟩
    refine mem_of_superset (Ioi_mem_nhds hl) fun y hy d hd => ?_
    have hdl : d ≤ l := not_lt.1 fun hld => hsub ⟨hld, (hx d hd).le⟩ hd
    exact hdl.trans_lt hy

/-- Let closed sets be `Gδ`. A nonempty set `R` with no greatest element and no supremum has a
cofinal well-ordered subset all of whose subsets are closed. -/
theorem exists_cofinal_isWF_closed_discrete (hG : ∀ s : Set X, IsClosed s → IsGδ s) {R : Set X}
    (hne : R.Nonempty) (hmax : ∀ r ∈ R, ∃ r' ∈ R, r < r')
    (hsup : ∀ b ∈ upperBounds R, ∃ b' ∈ upperBounds R, b' < b) :
    ∃ C ⊆ R, C.IsWF ∧ (∀ r ∈ R, ∃ c ∈ C, r ≤ c) ∧ ∀ D ⊆ C, IsClosed D := by
  obtain ⟨W, hWR, hWF, hWcof⟩ := exists_isWF_cofinal R
  have hWmax : ∀ w ∈ W, ∃ v ∈ W, w < v := fun w hw => by
    obtain ⟨r', hr', hlt⟩ := hmax w (hWR hw)
    obtain ⟨v, hv, hle⟩ := hWcof r' hr'
    exact ⟨v, hv, hlt.trans_le hle⟩
  choose! sc hscW hsclt hscmin using exists_succ_of_isWF hWF hWmax
  -- the elements of `W` that are not limits of smaller elements of `W`
  let S : Set X := {s | s ∈ W ∧ s ∉ closure (W ∩ Iio s)}
  have hscS : ∀ w ∈ W, sc w ∈ S := fun w hw => by
    refine ⟨hscW w hw, fun hcl => ?_⟩
    have hsub : W ∩ Iio (sc w) ⊆ Iic w := fun u hu =>
      not_lt.1 fun hwu => (hscmin w hw u hu.1 hwu).not_gt hu.2
    exact (closure_minimal hsub isClosed_Iic hcl).not_gt (hsclt w hw)
  -- a neighbourhood of `s ∈ S` meeting `W` only in `s`
  let N : X → Set X := fun s => (closure (W ∩ Iio s))ᶜ ∩ Iio (sc s)
  have hNo : ∀ s, IsOpen (N s) := fun s => isClosed_closure.isOpen_compl.inter isOpen_Iio
  have hNs : ∀ s ∈ S, s ∈ N s := fun s hs => ⟨hs.2, hsclt s hs.1⟩
  have hNW : ∀ s ∈ S, N s ∩ W ⊆ {s} := fun s hs u hu => by
    have h1 : ¬ u < s := fun h => hu.1.1 (subset_closure ⟨hu.2, h⟩)
    have h2 : ¬ s < u := fun h => (hscmin s hs.1 u hu.2 h).not_gt hu.1.2
    exact le_antisymm (not_lt.1 h2) (not_lt.1 h1)
  let V : Set X := ⋃ s ∈ S, N s
  have hVo : IsOpen V := isOpen_biUnion fun s _ => hNo s
  obtain ⟨𝒯, hTo, hTc, hH⟩ := hG (closure S ∩ Vᶜ) (isClosed_closure.inter hVo.isClosed_compl)
  -- every subset of `S \ t` is closed
  have hcd : ∀ t ∈ 𝒯, ∀ D ⊆ S \ t, IsClosed D := by
    intro t ht D hD
    refine isClosed_of_closure_subset fun x hx => ?_
    have hxS : x ∈ closure S := closure_mono (fun d hd => (hD hd).1) hx
    have hxt : x ∈ tᶜ :=
      closure_minimal (fun d hd => (hD hd).2) (hTo t ht).isClosed_compl hx
    have hxV : x ∈ V := by
      by_contra hxV
      have hmem : x ∈ ⋂₀ 𝒯 := hH ▸ (⟨hxS, hxV⟩ : x ∈ closure S ∩ Vᶜ)
      exact hxt (hmem t ht)
    obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hxV
    have hx' : x ∈ closure (N s ∩ D) := (hNo s).inter_closure ⟨hxs, hx⟩
    have hsub : N s ∩ D ⊆ {s} := fun u hu => hNW s hs ⟨hu.1, (hD hu.2).1.1⟩
    have hxs' : x = s := closure_minimal hsub isClosed_singleton hx'
    obtain ⟨u, hu⟩ : (N s ∩ D).Nonempty := closure_nonempty_iff.1 ⟨x, hx'⟩
    have hus : u = s := hsub hu
    rw [hxs', ← hus]
    exact hu.2
  by_cases hA : ∃ t ∈ 𝒯, ∀ w ∈ W, ∃ s ∈ S \ t, w ≤ s
  · obtain ⟨t, ht, hcof⟩ := hA
    refine ⟨S \ t, fun s hs => hWR hs.1.1, hWF.mono fun s hs => hs.1.1, fun r hr => ?_, hcd t ht⟩
    obtain ⟨w, hw, hrw⟩ := hWcof r hr
    obtain ⟨s, hs, hws⟩ := hcof w hw
    exact ⟨s, hs, hrw.trans hws⟩
  · have hB : ∀ t ∈ 𝒯, ∃ w ∈ W, ∀ s ∈ S \ t, s < w := fun t ht => by
      by_contra hcon
      refine hA ⟨t, ht, fun w hw => ?_⟩
      by_contra hw'
      exact hcon ⟨w, hw, fun s hs => not_le.1 fun hws => hw' ⟨s, hs, hws⟩⟩
    obtain ⟨w₀, hw₀⟩ : W.Nonempty := by
      obtain ⟨r, hr⟩ := hne
      obtain ⟨w, hw, -⟩ := hWcof r hr
      exact ⟨w, hw⟩
    have : Nonempty X := ⟨w₀⟩
    choose! b hbW hb using hB
    have hBcof : ∀ w ∈ W, ∃ t ∈ 𝒯, w < b t := fun w hw => by
      have hs := hscS w hw
      have hnH : sc w ∉ ⋂₀ 𝒯 := by
        rw [← hH]
        exact fun h => h.2 (mem_biUnion hs (hNs _ hs))
      obtain ⟨t, ht, hst⟩ : ∃ t ∈ 𝒯, sc w ∉ t := by
        by_contra hcon
        exact hnH fun t ht => by_contra fun hst => hcon ⟨t, ht, hst⟩
      exact ⟨t, ht, (hsclt w hw).trans (hb t ht (sc w) ⟨hs, hst⟩)⟩
    have hBne : (b '' 𝒯).Nonempty := by
      obtain ⟨t, ht, -⟩ := hBcof w₀ hw₀
      exact ⟨b t, mem_image_of_mem b ht⟩
    obtain ⟨f, hf⟩ := (hTc.image b).exists_eq_range hBne
    have hfW : ∀ n, f n ∈ W := fun n => by
      obtain ⟨t, ht, htn⟩ : f n ∈ b '' 𝒯 := hf ▸ mem_range_self n
      exact htn ▸ hbW t ht
    have hcW : ∀ n, runMax f n ∈ W := runMax_mem hfW
    have hccof : ∀ r ∈ R, ∃ n, r ≤ runMax f n := fun r hr => by
      obtain ⟨w, hw, hrw⟩ := hWcof r hr
      obtain ⟨t, ht, hwt⟩ := hBcof w hw
      obtain ⟨n, hn⟩ : b t ∈ range f := hf ▸ mem_image_of_mem b ht
      exact ⟨n, hrw.trans (hwt.le.trans (hn ▸ le_runMax f n))⟩
    refine ⟨range (runMax f), ?_, hWF.mono ?_, fun r hr => ?_, fun D hD => ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact hWR (hcW n)
    · rintro _ ⟨n, rfl⟩
      exact hcW n
    · obtain ⟨n, hn⟩ := hccof r hr
      exact ⟨runMax f n, mem_range_self n, hn⟩
    · refine isClosed_of_closure_subset fun x hx => ?_
      by_cases hxn : ∃ n, x < runMax f n
      · obtain ⟨n, hn⟩ := hxn
        have hx' : x ∈ closure (Iio (runMax f n) ∩ D) := isOpen_Iio.inter_closure ⟨hn, hx⟩
        have hfin : (Iio (runMax f n) ∩ D).Finite := by
          refine ((finite_Iio n).image (runMax f)).subset fun d hd => ?_
          obtain ⟨k, rfl⟩ := hD hd.2
          exact ⟨k, lt_of_not_ge fun hnk => (runMax_monotone f hnk).not_gt hd.1, rfl⟩
        rw [hfin.isClosed.closure_eq] at hx'
        exact hx'.2
      · have hub : x ∈ upperBounds R := fun r hr => by
          obtain ⟨n, hn⟩ := hccof r hr
          exact hn.trans (not_lt.1 fun h => hxn ⟨n, h⟩)
        obtain ⟨b', hb', hlt⟩ := hsup x hub
        have hx' : x ∈ closure (Ioi b' ∩ D) := isOpen_Ioi.inter_closure ⟨hlt, hx⟩
        have hempty : Ioi b' ∩ D = ∅ := eq_empty_of_forall_notMem fun d hd => by
          obtain ⟨k, rfl⟩ := hD hd.2
          exact (hb' (hWR (hcW k))).not_gt hd.1
        rw [hempty, closure_empty] at hx'
        exact absurd hx' (notMem_empty x)

/-! ### Linked points -/

/-- Two points are linked by `𝒰` when the closed interval between them is covered by finitely
many members of `𝒰`. -/
def FinLinked (𝒰 : Set (Set X)) (x y : X) : Prop :=
  ∃ F ⊆ 𝒰, F.Finite ∧ uIcc x y ⊆ ⋃₀ F

variable {𝒰 : Set (Set X)}

omit [TopologicalSpace X] [OrderTopology X] in
/-- Every point is linked to itself by a cover. -/
theorem FinLinked.refl (h𝒰 : ⋃₀ 𝒰 = univ) (x : X) : FinLinked 𝒰 x x := by
  obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (h𝒰 ▸ mem_univ x : x ∈ ⋃₀ 𝒰)
  refine ⟨{u}, singleton_subset_iff.2 hu, finite_singleton u, ?_⟩
  rw [uIcc_self, sUnion_singleton]
  exact singleton_subset_iff.2 hxu

omit [TopologicalSpace X] [OrderTopology X] in
/-- Being linked is symmetric. -/
theorem FinLinked.symm {x y : X} (h : FinLinked 𝒰 x y) : FinLinked 𝒰 y x := by
  obtain ⟨F, hF, hfin, hcov⟩ := h
  exact ⟨F, hF, hfin, uIcc_comm x y ▸ hcov⟩

omit [TopologicalSpace X] [OrderTopology X] in
/-- Being linked is transitive. -/
theorem FinLinked.trans {x y z : X} (h₁ : FinLinked 𝒰 x y) (h₂ : FinLinked 𝒰 y z) :
    FinLinked 𝒰 x z := by
  obtain ⟨F₁, hF₁, hfin₁, h₁⟩ := h₁
  obtain ⟨F₂, hF₂, hfin₂, h₂⟩ := h₂
  refine ⟨F₁ ∪ F₂, union_subset hF₁ hF₂, hfin₁.union hfin₂,
    (uIcc_subset_uIcc_union_uIcc (b := y)).trans ?_⟩
  rw [sUnion_union]
  exact union_subset_union h₁ h₂

/-- The points linked to a given point form an open set. -/
theorem isOpen_setOf_finLinked (h𝒰o : ∀ u ∈ 𝒰, IsOpen u) (h𝒰 : ⋃₀ 𝒰 = univ) (e : X) :
    IsOpen {x | FinLinked 𝒰 e x} := by
  refine isOpen_iff_mem_nhds.2 fun x hx => ?_
  obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (h𝒰 ▸ mem_univ x : x ∈ ⋃₀ 𝒰)
  refine mem_of_superset (ordConnectedComponent_mem_nhds.2 ((h𝒰o u hu).mem_nhds hxu))
    fun z hz => FinLinked.trans hx ⟨{u}, singleton_subset_iff.2 hu, finite_singleton u, ?_⟩
  rw [sUnion_singleton]
  exact mem_ordConnectedComponent.1 hz

/-- The points linked to a given point form a closed set. -/
theorem isClosed_setOf_finLinked (h𝒰o : ∀ u ∈ 𝒰, IsOpen u) (h𝒰 : ⋃₀ 𝒰 = univ) (e : X) :
    IsClosed {x | FinLinked 𝒰 e x} := by
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun x hx => ?_)
  exact mem_of_superset ((isOpen_setOf_finLinked h𝒰o h𝒰 x).mem_nhds (FinLinked.refl h𝒰 x))
    fun z hz hez => hx (FinLinked.trans hez (FinLinked.symm hz))

/-! ### Locally finite sets of sets -/

/-- A set of sets is locally finite when every point has a neighbourhood meeting only finitely
many of its members. -/
def LocFinSets (𝒱 : Set (Set X)) : Prop :=
  ∀ x, ∃ N ∈ 𝓝 x, {v | v ∈ 𝒱 ∧ (v ∩ N).Nonempty}.Finite

omit [LinearOrder X] [OrderTopology X] in
/-- A locally finite set of sets is a locally finite family. -/
theorem LocFinSets.locallyFinite {𝒱 : Set (Set X)} (h : LocFinSets 𝒱) :
    LocallyFinite fun v : 𝒱 => (v : Set X) := fun x =>
  let ⟨N, hN, hfin⟩ := h x
  ⟨N, hN, (hfin.preimage Subtype.val_injective.injOn).subset fun v hv => ⟨v.property, hv⟩⟩

omit [LinearOrder X] [OrderTopology X] in
/-- The union of two locally finite sets of sets is locally finite. -/
theorem LocFinSets.union {𝒱₁ 𝒱₂ : Set (Set X)} (h₁ : LocFinSets 𝒱₁) (h₂ : LocFinSets 𝒱₂) :
    LocFinSets (𝒱₁ ∪ 𝒱₂) := fun x => by
  obtain ⟨N₁, hN₁, hfin₁⟩ := h₁ x
  obtain ⟨N₂, hN₂, hfin₂⟩ := h₂ x
  refine ⟨N₁ ∩ N₂, inter_mem hN₁ hN₂, (hfin₁.union hfin₂).subset ?_⟩
  rintro v ⟨hv | hv, y, hyv, hy₁, hy₂⟩
  · exact Or.inl ⟨hv, y, hyv, hy₁⟩
  · exact Or.inr ⟨hv, y, hyv, hy₂⟩

/-! ### Refining a cover on one side of a point -/

/-- Let closed sets be `Gδ`, let `E` be an open and closed set and `e ∈ E`, and suppose that for
every `x ∈ E` above `e` the interval `[e, x]` is covered by finitely many members of `𝒰`. Then
the part of `E` above `e` is covered by a locally finite set of open subsets of `E`, each
contained in a member of `𝒰`. -/
theorem exists_locFinSets_half (hG : ∀ s : Set X, IsClosed s → IsGδ s)
    (h𝒰o : ∀ u ∈ 𝒰, IsOpen u) {E : Set X} (hEo : IsOpen E) (hEc : IsClosed E) {e : X}
    (he : e ∈ E) (hfin : ∀ x ∈ E, e ≤ x → ∃ F ⊆ 𝒰, F.Finite ∧ Icc e x ⊆ ⋃₀ F) :
    ∃ 𝒱 : Set (Set X), (∀ v ∈ 𝒱, IsOpen v ∧ v ⊆ E ∧ ∃ u ∈ 𝒰, v ⊆ u) ∧
      E ∩ Ici e ⊆ ⋃₀ 𝒱 ∧ LocFinSets 𝒱 := by
  have heR : e ∈ E ∩ Ici e := ⟨he, self_mem_Ici⟩
  by_cases hmax : ∃ m ∈ E ∩ Ici e, ∀ r ∈ E ∩ Ici e, r ≤ m
  · -- a greatest element: finitely many members of `𝒰` suffice
    obtain ⟨m, hm, hmle⟩ := hmax
    obtain ⟨F, hF, hFfin, hcov⟩ := hfin m hm.1 hm.2
    refine ⟨(fun u => u ∩ E) '' F, ?_, fun r hr => ?_, fun x => ?_⟩
    · rintro _ ⟨u, hu, rfl⟩
      exact ⟨(h𝒰o u (hF hu)).inter hEo, inter_subset_right, u, hF hu, inter_subset_left⟩
    · obtain ⟨u, hu, hru⟩ := mem_sUnion.1 (hcov ⟨hr.2, hmle r hr⟩)
      exact mem_sUnion.2 ⟨u ∩ E, mem_image_of_mem _ hu, hru, hr.1⟩
    · exact ⟨univ, univ_mem, (hFfin.image _).subset fun v hv => hv.1⟩
  · have hmax' : ∀ r ∈ E ∩ Ici e, ∃ r' ∈ E ∩ Ici e, r < r' := fun r hr => by
      by_contra hcon
      exact hmax ⟨r, hr, fun r' hr' => not_lt.1 fun h => hcon ⟨r', hr', h⟩⟩
    -- no supremum, because `E ∩ Ici e` is closed
    have hsup : ∀ b ∈ upperBounds (E ∩ Ici e), ∃ b' ∈ upperBounds (E ∩ Ici e), b' < b := by
      intro b hb
      by_contra hcon
      have hlub : IsLUB (E ∩ Ici e) b :=
        ⟨hb, fun b' hb' => not_lt.1 fun h => hcon ⟨b', hb', h⟩⟩
      have hbR : b ∈ E ∩ Ici e :=
        (hEc.inter isClosed_Ici).closure_subset (hlub.mem_closure ⟨e, heR⟩)
      obtain ⟨r, hr, hlt⟩ := hmax' b hbR
      exact (hb hr).not_gt hlt
    obtain ⟨C, hCR, hCwf, hCcof, hCcd⟩ :=
      exists_cofinal_isWF_closed_discrete hG ⟨e, heR⟩ hmax' hsup
    have hCmax : ∀ c ∈ C, ∃ d ∈ C, c < d := fun c hc => by
      obtain ⟨r, hr, hlt⟩ := hmax' c (hCR hc)
      obtain ⟨d, hd, hle⟩ := hCcof r hr
      exact ⟨d, hd, hlt.trans_le hle⟩
    choose! sc hscC hsclt hscmin using exists_succ_of_isWF hCwf hCmax
    have hFex : ∀ c ∈ C, ∃ F ⊆ 𝒰, F.Finite ∧ Icc e (sc c) ⊆ ⋃₀ F := fun c hc =>
      hfin (sc c) (hCR (hscC c hc)).1 (hCR (hscC c hc)).2
    choose! F hF𝒰 hFfin hFcov using hFex
    -- the strip of `c`: the points of `E` below `sc c` and above the elements of `C` below `c`
    let O : X → Set X := fun c => E ∩ Iio (sc c) ∩ {x | ∀ d ∈ C ∩ Iio c, d < x}
    have hOo : ∀ c, IsOpen (O c) := fun c =>
      (hEo.inter isOpen_Iio).inter (isOpen_setOf_forall_lt (hCcd _ inter_subset_left))
    have hOE : ∀ c, O c ⊆ E := fun c y hy => hy.1.1
    -- every point of `E` lies in the strip of the least element of `C` above it
    have hpt : ∀ x ∈ E, ∃ c ∈ C, x ≤ c ∧ x ∈ O c := by
      intro x hx
      have hne : {c | c ∈ C ∧ x ≤ c}.Nonempty := by
        by_cases hxe : e ≤ x
        · obtain ⟨c, hc, hle⟩ := hCcof x ⟨hx, hxe⟩
          exact ⟨c, hc, hle⟩
        · obtain ⟨c, hc, hle⟩ := hCcof e heR
          exact ⟨c, hc, (not_le.1 hxe).le.trans hle⟩
      obtain ⟨c, ⟨hc, hxc⟩, hmin⟩ :=
        exists_least_of_isWF hCwf (A := {c | c ∈ C ∧ x ≤ c}) (fun c hc => hc.1) hne
      exact ⟨c, hc, hxc, ⟨hx, hxc.trans_lt (hsclt c hc)⟩,
        fun d hd => not_le.1 fun hxd => (hmin d ⟨hd.1, hxd⟩).not_gt hd.2⟩
    -- strips of non-adjacent elements are disjoint
    have hadj : ∀ c ∈ C, ∀ c' ∈ C, c < c' → (O c ∩ O c').Nonempty → c' = sc c := by
      rintro c hc c' hc' hlt ⟨y, hy, hy'⟩
      refine le_antisymm (not_lt.1 fun h => ?_) (hscmin c hc c' hc' hlt)
      exact (hy'.2 (sc c) ⟨hscC c hc, h⟩).not_gt hy.1.2
    refine ⟨{v | ∃ c ∈ C, ∃ u ∈ F c, v = u ∩ O c}, ?_, fun r hr => ?_, fun x => ?_⟩
    · rintro _ ⟨c, hc, u, hu, rfl⟩
      exact ⟨(h𝒰o u (hF𝒰 c hc hu)).inter (hOo c), fun y hy => hOE c hy.2, u, hF𝒰 c hc hu,
        inter_subset_left⟩
    · obtain ⟨c, hc, hrc, hrO⟩ := hpt r hr.1
      obtain ⟨u, hu, hru⟩ := mem_sUnion.1 (hFcov c hc ⟨hr.2, hrc.trans (hsclt c hc).le⟩)
      exact mem_sUnion.2 ⟨u ∩ O c, ⟨c, hc, u, hu, rfl⟩, hru, hrO⟩
    · by_cases hx : x ∈ E
      · obtain ⟨c₀, hc₀, -, hxO⟩ := hpt x hx
        refine ⟨O c₀, (hOo c₀).mem_nhds hxO, ?_⟩
        have hsub : {c | c ∈ C ∧ sc c = c₀}.Subsingleton := by
          intro a ha b hb
          by_contra hab
          rcases lt_or_gt_of_ne hab with h | h
          · exact ((hscmin a ha.1 b hb.1 h).trans_lt (hsclt b hb.1)).ne (ha.2.trans hb.2.symm)
          · exact ((hscmin b hb.1 a ha.1 h).trans_lt (hsclt a ha.1)).ne (hb.2.trans ha.2.symm)
        have hQfin : ({c₀, sc c₀} ∪ {c | c ∈ C ∧ sc c = c₀}).Finite :=
          (toFinite {c₀, sc c₀}).union hsub.finite
        have hQC : {c₀, sc c₀} ∪ {c | c ∈ C ∧ sc c = c₀} ⊆ C := by
          rintro c ((rfl | rfl) | hc)
          · exact hc₀
          · exact hscC _ hc₀
          · exact hc.1
        refine (hQfin.biUnion fun c hc => (hFfin c (hQC hc)).image fun u => u ∩ O c).subset ?_
        rintro _ ⟨⟨c, hc, u, hu, rfl⟩, y, hy, hy₀⟩
        refine mem_biUnion ?_ (mem_image_of_mem _ hu)
        rcases lt_trichotomy c c₀ with h | h | h
        · exact Or.inr ⟨hc, (hadj c hc c₀ hc₀ h ⟨y, hy.2, hy₀⟩).symm⟩
        · exact Or.inl (Or.inl h)
        · exact Or.inl (Or.inr (hadj c₀ hc₀ c hc h ⟨y, hy₀, hy.2⟩))
      · refine ⟨Eᶜ, hEc.isOpen_compl.mem_nhds hx, finite_empty.subset ?_⟩
        rintro _ ⟨⟨c, hc, u, hu, rfl⟩, y, hy, hyE⟩
        exact absurd (hOE c hy.2) hyE

/-! ### Refining a cover on a class of linked points -/

/-- Let closed sets be `Gδ` and let `𝒰` be an open cover. The set of the points linked to `e` is
covered by a locally finite set of open subsets of it, each contained in a member of `𝒰`. -/
theorem exists_locFinSets_class (hG : ∀ s : Set X, IsClosed s → IsGδ s)
    (h𝒰o : ∀ u ∈ 𝒰, IsOpen u) (h𝒰 : ⋃₀ 𝒰 = univ) (e : X) :
    ∃ 𝒱 : Set (Set X), (∀ v ∈ 𝒱, IsOpen v ∧ v ⊆ {x | FinLinked 𝒰 e x} ∧ ∃ u ∈ 𝒰, v ⊆ u) ∧
      {x | FinLinked 𝒰 e x} ⊆ ⋃₀ 𝒱 ∧ LocFinSets 𝒱 := by
  have hEo := isOpen_setOf_finLinked h𝒰o h𝒰 e
  have hEc := isClosed_setOf_finLinked h𝒰o h𝒰 e
  have he : e ∈ {x | FinLinked 𝒰 e x} := FinLinked.refl h𝒰 e
  obtain ⟨𝒱₁, h₁, hcov₁, hlf₁⟩ := exists_locFinSets_half hG h𝒰o hEo hEc he fun x hx hex => by
    obtain ⟨F, hF, hfin, hcov⟩ := hx
    exact ⟨F, hF, hfin, uIcc_of_le hex ▸ hcov⟩
  obtain ⟨𝒱₂, h₂, hcov₂, hlf₂⟩ :=
    exists_locFinSets_half (X := Xᵒᵈ) (𝒰 := 𝒰) (E := {x | FinLinked 𝒰 e x}) (e := e)
      hG h𝒰o hEo hEc he fun x hx hex => by
        have hx' : FinLinked 𝒰 e (OrderDual.ofDual x) := hx
        obtain ⟨F, hF, hfin, hcov⟩ := hx'
        have hxe : OrderDual.ofDual x ≤ e := hex
        refine ⟨F, hF, hfin, fun y hy => ?_⟩
        rw [uIcc_of_ge hxe] at hcov
        exact hcov ⟨hy.2, hy.1⟩
  refine ⟨𝒱₁ ∪ 𝒱₂, ?_, fun x hx => ?_, hlf₁.union hlf₂⟩
  · rintro v (hv | hv)
    · exact h₁ v hv
    · exact h₂ v hv
  · rcases le_total e x with h | h
    · exact sUnion_mono subset_union_left (hcov₁ ⟨hx, h⟩)
    · exact sUnion_mono subset_union_right (hcov₂ ⟨hx, h⟩)

end PerfectOrder

open PerfectOrder

variable {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

/-- A linear order with the order topology in which every closed set is a `Gδ` set is
paracompact. -/
theorem paracompactSpace_of_orderTopology_of_isGδ (hG : ∀ s : Set X, IsClosed s → IsGδ s) :
    ParacompactSpace X := by
  refine paracompactSpace_iff_sets.2 fun 𝒰 h𝒰o h𝒰 => ?_
  have key : ∀ E : Set X, (∃ e, E = {x | FinLinked 𝒰 e x}) → ∃ 𝒱 : Set (Set X),
      (∀ v ∈ 𝒱, IsOpen v ∧ v ⊆ E ∧ ∃ u ∈ 𝒰, v ⊆ u) ∧ E ⊆ ⋃₀ 𝒱 ∧ LocFinSets 𝒱 := by
    rintro _ ⟨e, rfl⟩
    exact exists_locFinSets_class hG h𝒰o h𝒰 e
  choose! fam hfam using key
  have hcls : ∀ e, (∀ v ∈ fam {x | FinLinked 𝒰 e x},
      IsOpen v ∧ v ⊆ {x | FinLinked 𝒰 e x} ∧ ∃ u ∈ 𝒰, v ⊆ u) ∧
      {x | FinLinked 𝒰 e x} ⊆ ⋃₀ fam {x | FinLinked 𝒰 e x} ∧
      LocFinSets (fam {x | FinLinked 𝒰 e x}) := fun e => hfam _ ⟨e, rfl⟩
  refine ⟨⋃ e, fam {x | FinLinked 𝒰 e x}, fun v hv => ?_, eq_univ_of_forall fun x => ?_,
    LocFinSets.locallyFinite fun x => ?_, fun v hv => ?_⟩
  · obtain ⟨e, hve⟩ := mem_iUnion.1 hv
    exact ((hcls e).1 v hve).1
  · obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 ((hcls x).2.1 (FinLinked.refl h𝒰 x))
    exact mem_sUnion.2 ⟨v, mem_iUnion.2 ⟨x, hv⟩, hxv⟩
  · obtain ⟨N, hN, hfin⟩ := (hcls x).2.2 x
    refine ⟨N ∩ {y | FinLinked 𝒰 x y}, inter_mem hN
      ((isOpen_setOf_finLinked h𝒰o h𝒰 x).mem_nhds (FinLinked.refl h𝒰 x)), hfin.subset ?_⟩
    rintro v ⟨hv, y, hyv, hyN, hyx⟩
    obtain ⟨e, hve⟩ := mem_iUnion.1 hv
    have hey : FinLinked 𝒰 e y := ((hcls e).1 v hve).2.1 hyv
    have hcl : {z | FinLinked 𝒰 e z} = {z | FinLinked 𝒰 x z} := by
      ext z
      exact ⟨fun h => FinLinked.trans hyx (FinLinked.trans (FinLinked.symm hey) h),
        fun h => FinLinked.trans hey (FinLinked.trans (FinLinked.symm hyx) h)⟩
    exact ⟨hcl ▸ hve, y, hyv, hyN⟩
  · obtain ⟨e, hve⟩ := mem_iUnion.1 hv
    exact ((hcls e).1 v hve).2.2

/-- A perfectly normal linearly ordered space is paracompact. -/
theorem paracompactSpace_of_orderTopology_of_perfectlyNormalSpace [PerfectlyNormalSpace X] :
    ParacompactSpace X :=
  paracompactSpace_of_orderTopology_of_isGδ fun _ hs => PerfectlyNormalSpace.closed_gdelta hs

end TopologyByExample
