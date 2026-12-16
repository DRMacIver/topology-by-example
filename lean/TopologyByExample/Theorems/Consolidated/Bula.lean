/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.Finset.Basic
import Mathlib.Data.Finset.Powerset
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.LocallyFinite
public import Mathlib.Topology.MetricSpace.Thickening
public import Mathlib.Topology.UrysohnsLemma

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.Bula`

Consolidated from 4 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Bula/CompactSection.lean
section _Consolidated_001

/-!
# A compact-valued upper semicontinuous restriction of an open map

Shrink an open section inside itself at successively smaller metric scales. The
locally finite covers in the base ensure that points in later sections close to a
specified fiber lie close to the preceding section on that fiber. Compactness of
each fiber then gives both a nonempty intersection and upper semicontinuity.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology Metric TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.Bula

variable {X Y : Type} [MetricSpace X] [MetricSpace Y] {f : X → Y}

/-- Thin an open section at one metric scale, keeping its closure in the old section. -/
private theorem thin (hf : Continuous f) (ho : IsOpenMap f) {G : Set X}
    (hG : IsOpen G) (hs : f '' G = univ) {ε : ℝ} (he : 0 < ε) :
    ∃ H : Set X, IsOpen H ∧ f '' H = univ ∧ closure H ⊆ G ∧
      ∀ y : Y, ∀ᶠ z in 𝓝 y, ∀ x ∈ H, f x = z →
        ∃ u ∈ G, f u = y ∧ dist x u < ε := by
  classical
  have ha (y : Y) : ∃ x ∈ G, f x = y := by
    change y ∈ f '' G
    rw [hs]
    trivial
  choose a hag haf using ha
  have hr (y : Y) : ∃ r : ℝ, 0 < r ∧ ball (a y) r ⊆ G :=
    (isOpen_iff.mp hG) _ (hag y)
  choose r hr hrg using hr
  let rad (y : Y) := min (r y / 2) (ε / 3)
  let D (y : Y) := ball (a y) (rad y)
  have pos (y : Y) : 0 < rad y := lt_min (half_pos (hr y)) (by positivity)
  have hD (y : Y) : closure (D y) ⊆ G :=
    closure_ball_subset_closedBall.trans <| (closedBall_subset_ball (by
      dsimp [rad]; have := hr y; linarith [min_le_left (r y/2) (ε/3)])).trans (hrg y)
  have hO (y : Y) : f '' D y ∈ 𝓝 y :=
    (ho _ isOpen_ball).mem_nhds ⟨a y,mem_ball_self (pos y),haf y⟩
  choose W hWo hy hcl using fun y ↦ isCompact_singleton.exists_isOpen_closure_subset
    (show f '' D y ∈ 𝓝ˢ ({y} : Set Y) by simpa using hO y)
  obtain ⟨V,hV,hcov,hfin,hsub⟩ := precise_refinement W hWo
    (iUnion_eq_univ_iff.mpr fun y ↦ ⟨y,hy y (mem_singleton _)⟩)
  let P (y : Y) := D y ∩ f ⁻¹' V y
  have hl : LocallyFinite P := (hfin.preimage_continuous hf).subset
    (fun _ ↦ inter_subset_right)
  refine ⟨⋃ i, P i,isOpen_iUnion (fun i ↦ isOpen_ball.inter ((hV i).preimage hf)),?_,?_,?_⟩
  · apply eq_univ_of_forall
    intro y
    obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hcov y
    obtain ⟨x,hx,heq⟩ := hcl i (subset_closure (hsub i hi))
    exact ⟨x,mem_iUnion.mpr ⟨i,hx,show f x ∈ V i by rw [heq]; exact hi⟩,heq⟩
  · rw [hl.closure_iUnion]
    exact iUnion_subset fun i ↦ (closure_mono inter_subset_left).trans (hD i)
  · intro y
    filter_upwards [hfin.closure.iInter_compl_mem_nhds (fun _ ↦ isClosed_closure) y] with z hz
    rintro x hx rfl
    obtain ⟨i,hd,hi⟩ := mem_iUnion.mp hx
    have hyi : y ∈ closure (V i) := by
      by_contra hn
      exact mem_iInter₂.mp hz i hn (subset_closure hi)
    obtain ⟨u,hu,hfu⟩ := hcl i (closure_mono (hsub i) hyi)
    refine ⟨u,hD i (subset_closure hu),hfu,?_⟩
    have hx' : dist x (a i) < rad i := hd
    have hu' : dist u (a i) < rad i := hu
    linarith [dist_triangle_right x u (a i), min_le_right (r i/2) (ε/3)]

/-- An open surjection between metric spaces with compact fibers has an upper
semicontinuous compact-valued section inside any prescribed open section. -/
theorem compact_section (hf : Continuous f) (ho : IsOpenMap f)
    (hk : ∀ y, IsCompact (f ⁻¹' {y})) {G : Set X} (hG : IsOpen G) (hs : f '' G = univ) :
    ∃ K : Y → Set X, (∀ y, IsCompact (K y) ∧ (K y).Nonempty ∧ K y ⊆ G ∩ f ⁻¹' {y}) ∧
      ∀ U : Set X, IsOpen U → IsOpen {y | K y ⊆ U} := by
  classical
  let S := {H : Set X // IsOpen H ∧ f '' H = univ}
  let ε (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)
  choose small hops him hcl hnear using fun (n : ℕ) (v : S) ↦
    thin hf ho v.property.1 v.property.2 (ε := ε n) (by dsimp [ε]; positivity)
  let s : ℕ → S := Nat.rec (⟨G,hG,hs⟩ : S)
    (fun n v ↦ ⟨small n v,hops n v,him n v⟩)
  let D (y : Y) (n : ℕ) := (f ⁻¹' {y}) ∩ closure (s n).val
  have hD (y : Y) : Antitone (D y) := antitone_nat_of_succ_le fun n ↦
    inter_subset_inter_right _ ((hcl n (s n)).trans subset_closure)
  have hK (y : Y) (n : ℕ) : IsCompact (D y n) := (hk y).inter_right isClosed_closure
  have hc (y : Y) (n : ℕ) : IsClosed (D y n) :=
    (isClosed_singleton.preimage hf).inter isClosed_closure
  let K (y : Y) := ⋂ n, D y n
  refine ⟨K,fun y ↦ ?_,?_⟩
  · refine ⟨(hK y 0).of_isClosed_subset (isClosed_iInter (hc y)) (iInter_subset _ 0),
      IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed (D y)
        (fun n ↦ hD y (Nat.le_succ n)) (fun n ↦ ?_) (hK y 0) (hc y),?_⟩
    · obtain ⟨x,hx,hxy⟩ := (eq_univ_iff_forall.mp (s n).property.2 y)
      exact ⟨x,hxy,subset_closure hx⟩
    · intro x hx
      have h := mem_iInter.mp hx 1
      exact ⟨hcl 0 (s 0) h.2,h.1⟩
  · intro U hU
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    obtain ⟨m,hm⟩ := exists_subset_nhds_of_isCompact' (hD y).directed_ge (hK y) (hc y)
      (hU.mem_nhdsSet.mpr hy)
    obtain ⟨δ,hδ,hd⟩ := (hK y m).exists_thickening_subset_open hU hm
    obtain ⟨k,hk'⟩ := exists_nat_one_div_lt hδ
    let n := max k m
    have he : ε n < δ := by
      apply lt_of_le_of_lt _ hk'
      dsimp [ε]
      apply one_div_le_one_div_of_le (by positivity)
      exact add_le_add_left (Nat.cast_le.mpr (le_max_left k m)) 1
    filter_upwards [hnear n (s n) y] with z hz
    intro x hx
    have h2 := mem_iInter.mp hx (n+2)
    obtain ⟨u,hu,hfu,hxu⟩ := hz x (hcl (n+1) (s (n+1)) h2.2) h2.1
    apply hd
    apply mem_thickening_iff.mpr
    exact ⟨u,hD y (le_max_right k m) ⟨hfu,subset_closure hu⟩,hxu.trans he⟩

end TopologyByExample.OpenProblems.Solutions.Bula

end
end _Consolidated_001

-- Source: Bula/Layer.lean
section _Consolidated_002

/-!
# Finite compatibility of split neighborhoods

Within a single layer, each point of the base indexes a member of a locally finite
open cover and two open subsets of the domain whose closures are disjoint.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set
namespace TopologyByExample.OpenProblems.Solutions.Bula

/-- A locally finite cover equipped with separated open sets over each member. -/
structure Layer (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] where
  /-- A member of the open cover indexed by a point of the base. -/
  base : Y → Set Y
  /-- One of the two open sets associated to a cover member. -/
  side : Y → Bool → Set X
  /-- The base sets are open. -/
  base_open : ∀ t, IsOpen (base t)
  /-- The base sets cover the range space. -/
  cover : ⋃ t, base t = univ
  /-- Each point has a neighborhood meeting only finitely many cover members. -/
  loc : LocallyFinite base
  /-- The sets on either side of the split are open. -/
  side_open : ∀ t c, IsOpen (side t c)
  /-- The closures of the two sides are disjoint. -/
  apart : ∀ t, Disjoint (closure (side t false)) (closure (side t true))

/-- In a fiber meeting finitely many closed cover members on distinct levels below
`n`, the corresponding open sets on each side have a common point of that fiber. -/
def Good {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (L : ℕ → Layer X Y) (n : ℕ) : Prop :=
  ∀ T : Finset (ℕ × Y), (∀ p ∈ T, p.1 < n) → Set.InjOn Prod.fst (↑T : Set (ℕ × Y)) →
    ∀ y : Y, (∀ p ∈ T, y ∈ closure ((L p.1).base p.2)) →
      ∀ c : Bool, ∃ x : X, f x = y ∧ ∀ p ∈ T, x ∈ (L p.1).side p.2 c

end TopologyByExample.OpenProblems.Solutions.Bula

end
end _Consolidated_002

-- Source: Bula/Split.lean
section _Consolidated_003

/-!
# Splitting finitely many open sets in a fiber

In a fiber with no isolated points, finitely many nonempty relatively open sets can
be met on both sides of a pair of open sets with disjoint closures. For an open map,
each of these incidences persists on a neighborhood in the base.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Solutions.Bula

variable {X Y : Type} [TopologicalSpace X] {f : X → Y}

/-- No point of any fiber is isolated in its fiber. -/
def CrowdedFibers (f : X → Y) : Prop :=
  ∀ x, ∀ U : Set X, IsOpen U → x ∈ U → ∃ z ∈ U, f z = f x ∧ z ≠ x

/-- A relatively open neighborhood in a crowded fiber avoids any given finite set. -/
theorem avoid_finite [T1Space X] (hc : CrowdedFibers f) {U : Set X} (hU : IsOpen U)
    {x : X} (hx : x ∈ U) {D : Set X} (hD : D.Finite) :
    ∃ z ∈ U, f z = f x ∧ z ∉ D := by
  classical
  let V := U \ (D \ {x})
  have ho : IsOpen V := hU.sdiff (hD.subset sdiff_subset).isClosed
  obtain ⟨z,hz,hf,hn⟩ := hc x V ho ⟨hx,fun h ↦ h.2 rfl⟩
  exact ⟨z,hz.1,hf,fun hd ↦ hz.2 ⟨hd,hn⟩⟩

/-- Simultaneous splitting of finitely many open sets on and near a fiber. -/
theorem split [TopologicalSpace Y] [T4Space X] (hf : IsOpenMap f) (hc : CrowdedFibers f)
    {ι : Type} [Finite ι] (y : Y) (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hh : ∀ i, y ∈ f '' U i) :
    ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ Disjoint (closure A) (closure B) ∧
      ∃ V : Set Y, IsOpen V ∧ y ∈ V ∧
        ∀ i, V ⊆ f '' (U i ∩ A) ∧ V ⊆ f '' (U i ∩ B) := by
  classical
  choose a ha hfa using hh
  have ex (i : ι) : ∃ b ∈ U i, f b = y ∧ b ∉ range a := by
    obtain ⟨z,hz,he,hn⟩ := avoid_finite hc (ho i) (ha i) (finite_range a)
    exact ⟨z,hz,he.trans (hfa i),hn⟩
  choose b hb hfb hd using ex
  have hdis : Disjoint (range a) (range b) := by
    apply disjoint_left.mpr
    rintro _ h ⟨i,rfl⟩
    exact hd i h
  obtain ⟨g,h0,h1,_⟩ := exists_continuous_zero_one_of_isClosed
    (finite_range a).isClosed (finite_range b).isClosed hdis
  let A := g ⁻¹' Iio (1/3 : ℝ)
  let B := g ⁻¹' Ioi (2/3 : ℝ)
  have hA : IsOpen A := isOpen_Iio.preimage g.continuous
  have hB : IsOpen B := isOpen_Ioi.preimage g.continuous
  refine ⟨A,B,hA,hB,?_,⋂ i, (f '' (U i ∩ A)) ∩ (f '' (U i ∩ B)),?_,?_,?_⟩
  · apply disjoint_left.mpr
    intro x hx hy
    have hle : g x ≤ 1/3 := closure_minimal (fun _ h ↦ le_of_lt h)
      (isClosed_Iic.preimage g.continuous) hx
    have hge : 2/3 ≤ g x := closure_minimal (fun _ h ↦ le_of_lt h)
      (isClosed_Ici.preimage g.continuous) hy
    linarith
  · exact isOpen_iInter_of_finite fun i ↦
      (hf _ ((ho i).inter hA)).inter (hf _ ((ho i).inter hB))
  · apply mem_iInter.mpr
    intro i
    refine ⟨⟨a i,⟨ha i,?_⟩,hfa i⟩,⟨b i,⟨hb i,?_⟩,hfb i⟩⟩
    · change g (a i) < 1/3
      rw [h0 (mem_range_self i)]
      norm_num
    · change 2/3 < g (b i)
      rw [h1 (mem_range_self i)]
      norm_num
  · intro i
    exact ⟨(iInter_subset _ i).trans inter_subset_left,
      (iInter_subset _ i).trans inter_subset_right⟩

end TopologyByExample.OpenProblems.Solutions.Bula

end
end _Consolidated_003

-- Source: Bula/Stage.lean
section _Consolidated_004

/-!
# Constructing one layer for disjoint closed sections

Only finitely many earlier base sets meet a given point, even after taking closures.
Each admissible combination of earlier sets therefore gives one of finitely many
requirements on the new pair of open sets. The finite splitting lemma meets them all.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Solutions.Bula

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private def Fits (L : ℕ → Layer X Y) (n : ℕ) (y : Y) (T : Finset (ℕ × Y)) : Prop :=
  (∀ p ∈ T, p.1 < n) ∧ InjOn Prod.fst (↑T : Set (ℕ × Y)) ∧
    ∀ p ∈ T, y ∈ closure ((L p.1).base p.2)

private theorem finite_patterns (L : ℕ → Layer X Y) (n : ℕ) (y : Y) :
    {T | Fits L n y T}.Finite := by
  classical
  let S (k : ℕ) := ((L k).loc.closure.point_finite y).toFinset
  let D := (Finset.range n).biUnion fun k ↦ (S k).image (fun t ↦ (k,t))
  apply (D.powerset.finite_toSet).subset
  intro T h
  apply Finset.mem_powerset.mpr
  rintro ⟨k,t⟩ hp
  refine Finset.mem_biUnion.mpr ⟨k, Finset.mem_range.mpr (h.1 _ hp), ?_⟩
  exact Finset.mem_image.mpr ⟨t, (by simpa [S] using h.2.2 (k,t) hp), rfl⟩

private theorem stable_patterns (L : ℕ → Layer X Y) (n : ℕ) (y : Y) :
    ∀ᶠ z in 𝓝 y, ∀ T, Fits L n z T → Fits L n y T := by
  have h (k : ℕ) : ∀ᶠ z in 𝓝 y, ∀ i, z ∈ closure ((L k).base i) →
      y ∈ closure ((L k).base i) := by
    filter_upwards [(L k).loc.closure.iInter_compl_mem_nhds (fun _ ↦ isClosed_closure) y]
      with z hz
    intro i hi
    by_contra hy
    exact mem_iInter₂.mp hz i hy hi
  have hh := (eventually_all_finset (Finset.range n)).mpr (fun k _ ↦ h k)
  filter_upwards [hh] with z hz
  intro T ht
  exact ⟨ht.1,ht.2.1,fun p hp ↦ hz p.1 (Finset.mem_range.mpr (ht.1 p hp)) p.2 (ht.2.2 p hp)⟩

private def slice (L : ℕ → Layer X Y) (T : Finset (ℕ × Y)) (c : Bool) : Set X :=
  ⋂ p ∈ T, (L p.1).side p.2 c

/-- Given the old layers, choose two open sets that meet every earlier requirement
at all points of a neighborhood of the specified base point. -/
private theorem at_point [T4Space X] [RegularSpace Y] (hf : IsOpenMap f)
    (hc : CrowdedFibers f) (L : ℕ → Layer X Y) (n : ℕ) (hg : Good f L n) (y : Y) :
    ∃ (W : Set Y) (U : Bool → Set X), IsOpen W ∧ y ∈ W ∧
      (∀ c, IsOpen (U c)) ∧ Disjoint (closure (U false)) (closure (U true)) ∧
      ∀ z ∈ closure W, ∀ T, Fits L n z T → ∀ c, z ∈ f '' (slice L T c ∩ U c) := by
  classical
  let P := {T | Fits L n y T}
  have : Finite P := (finite_patterns L n y).to_subtype
  let A (i : P × Bool) := slice L i.1.val i.2
  have ho (i : P × Bool) : IsOpen (A i) :=
    isOpen_biInter_finset fun p _ ↦ (L p.1).side_open p.2 i.2
  have ha (i : P × Bool) : y ∈ f '' A i := by
    obtain ⟨x,hx,hs⟩ := hg i.1.val i.1.property.1 i.1.property.2.1 y i.1.property.2.2 i.2
    exact ⟨x,mem_iInter₂.mpr hs,hx⟩
  obtain ⟨U,V,hU,hV,hd,O,hO,hy,hm⟩ := split hf hc y A ho ha
  let side : Bool → Set X := fun c ↦ if c then V else U
  let E := {z | ∀ T, Fits L n z T → Fits L n y T}
  have hN : O ∩ E ∈ 𝓝 y := inter_mem (hO.mem_nhds hy) (stable_patterns L n y)
  obtain ⟨W,hW,hyW,hcl⟩ := isCompact_singleton.exists_isOpen_closure_subset
    (show O ∩ E ∈ 𝓝ˢ ({y} : Set Y) by simpa using hN)
  refine ⟨W,side,hW,hyW (mem_singleton _),fun c ↦ ?_,hd,?_⟩
  · cases c <;> assumption
  · intro z hz T ht c
    have hmz := hcl hz
    let i : P := ⟨T,hmz.2 T ht⟩
    cases c
    · exact (hm (i,false)).1 hmz.1
    · exact (hm (i,true)).2 hmz.1

/-- Extend a valid sequence by one layer, without changing any of its earlier layers. -/
theorem extend [T4Space X] [RegularSpace Y] [ParacompactSpace Y] (hf : IsOpenMap f)
    (hc : CrowdedFibers f) (L : ℕ → Layer X Y) (n : ℕ) (hg : Good f L n) :
    ∃ M : ℕ → Layer X Y, (∀ k < n, M k = L k) ∧ Good f M (n+1) := by
  classical
  choose W U hW hy ho hd hreq using at_point hf hc L n hg
  obtain ⟨V,hV,hcov,hfin,hsub⟩ := precise_refinement W hW
    (iUnion_eq_univ_iff.mpr fun y ↦ ⟨y,hy y⟩)
  let lev : Layer X Y := ⟨V,U,hV,hcov,hfin,ho,hd⟩
  let M := Function.update L n lev
  have hM (k : ℕ) (hk : k < n) : M k = L k := Function.update_of_ne hk.ne _ _
  have he : M n = lev := Function.update_self ..
  refine ⟨M,hM,?_⟩
  intro T hlt hinj z hz c
  let S := T.filter fun p ↦ p.1 < n
  have sm (p) (hp : p ∈ S) : p ∈ T ∧ p.1 < n := Finset.mem_filter.mp hp
  have fit : Fits L n z S :=
    ⟨fun p hp ↦ (sm p hp).2, hinj.mono (Finset.filter_subset _ _),
      fun p hp ↦ hM p.1 (sm p hp).2 ▸ hz p (sm p hp).1⟩
  by_cases h : ∃ t, (n,t) ∈ T
  · obtain ⟨t,ht⟩ := h
    have hzt : z ∈ closure (V t) := by simpa only [he,lev] using hz (n,t) ht
    obtain ⟨x,⟨hx,hxt⟩,rfl⟩ := hreq t z (closure_mono (hsub t) hzt) S fit c
    refine ⟨x,rfl,?_⟩
    intro p hp
    by_cases hk : p.1 < n
    · rw [hM _ hk]
      exact mem_iInter₂.mp hx p (Finset.mem_filter.mpr ⟨hp,hk⟩)
    · have hn : p.1 = n := by have := hlt p hp; omega
      have eqp : p = (n,t) := hinj hp ht hn
      simpa only [eqp,he,lev] using hxt
  · have hs (p) (hp : p ∈ T) : p.1 < n := by
      have := hlt p hp
      by_contra! hn
      have eqn : p.1 = n := by omega
      exact h ⟨p.2,eqn ▸ hp⟩
    obtain ⟨x,hx,hsx⟩ := hg T hs hinj z (fun p hp ↦ hM p.1 (hs p hp) ▸ hz p hp) c
    exact ⟨x,hx,fun p hp ↦ (hM p.1 (hs p hp)).symm ▸ hsx p hp⟩

end TopologyByExample.OpenProblems.Solutions.Bula

end
end _Consolidated_004
