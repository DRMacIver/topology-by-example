/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster, David R. MacIver
-/
module

public import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
import Mathlib.Topology.Algebra.MulAction
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Instances.AddCircle.Real
public import Mathlib.Topology.Instances.CantorSet
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Topology.Ultrafilter
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.Spaces.SigmaProduct.Extent
public import TopologyByExample.Theorems.Consolidated.FreeGroups
public import TopologyByExample.Theorems.Consolidated.GeneralLayer014
public import TopologyByExample.Theorems.Consolidated.GeneralLayer029
public import TopologyByExample.Theorems.Consolidated.GeneralLayer035
public import TopologyByExample.Theorems.Consolidated.GeneralLayer037
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer006
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups2`

Consolidated from 31 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: BoundedFactor.lean
section _Consolidated_001

/-!
# TBE-OP-0863. Every subgroup of Cₚ(K) is ℝ-factorizable for compact K

This is a case of Tkachenko's theorem on subgroups of σ-compact groups,
*Topological groups: Between compactness and ℵ₀-boundedness*, Recent Progress
in General Topology II, Theorem 4.2(c), page 529. The bounded real functions
form a countable union of compact boxes in the pointwise topology.

We give a direct proof, inspired by the saturation argument in M. Sanchis
and M. Tkachenko, *ℝ-factorizable paratopological groups*, Topology Appl.
157 (2010), 800–808, Proposition 3.16. A finite coloring gives countable
cellularity. Closures of open sets are then determined by countably many
coordinates. Compact boxes let us strengthen this to continuity through
a countable projection.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

noncomputable section

open Set Topology Filter Function
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Solutions.BoundedFactor

private theorem color {I : Type} [Finite I] (p : Ultrafilter ℕ) (a : ℕ → I) :
    ∃ b, ∀ᶠ n in p, a n = b := by
  simp_rw [← Ultrafilter.frequently_iff_eventually]
  apply frequently_exists.mp
  exact (Eventually.of_forall fun n ↦ ⟨a n, rfl⟩).frequently

private theorem triangle {I : Type} [Finite I] (c : ℕ → ℕ → I) :
    ∃ i k j, i < j ∧ c j i = c k i ∧ c i j = c k j := by
  obtain ⟨p, hp⟩ := Ultrafilter.exists_le (atTop : Filter ℕ)
  choose l hl using fun i ↦ color p (c i)
  obtain ⟨b, hb⟩ := color p l
  obtain ⟨i, hi⟩ := hb.exists
  obtain ⟨r, hr⟩ := color p (fun k ↦ c k i)
  obtain ⟨k, hk, hkr⟩ := (hb.and hr).exists
  have hgt : ∀ᶠ j in p, i < j := hp (eventually_gt_atTop i)
  obtain ⟨j, hj, hjr, hji, hjk⟩ := (hgt.and (hr.and ((hl i).and (hl k)))).exists
  exact ⟨i, k, j, hj, hjr.trans hkr.symm, by rw [hji, hjk, hi, hk]⟩

/-- Color an ordered pair by the small ball containing its cross-evaluation vector. -/
private theorem triangle_dist {d : ℕ} (v : ℕ → ℕ → Fin d → ℝ) (M : ℝ)
    (hv : ∀ i j t, |v i j t| ≤ M) (ε : ℝ) (hε : 0 < ε) :
    ∃ i k j, i < j ∧ dist (v j i) (v k i) < ε ∧ dist (v i j) (v k j) < ε := by
  let K := {f : Fin d → ℝ | ∀ t, f t ∈ Icc (-M) M}
  have hc : IsCompact K := isCompact_pi_infinite fun _ ↦ isCompact_Icc
  obtain ⟨s, _, hs, hcover⟩ := hc.finite_cover_balls (show 0 < ε / 2 by positivity)
  have : Finite s := hs.to_subtype
  have ex (i j) : ∃ t : s, dist (v i j) t.val < ε / 2 := by
    have hm : v i j ∈ K := fun t ↦ abs_le.mp (hv i j t)
    obtain ⟨t, ht, he⟩ := mem_iUnion₂.mp (hcover hm)
    exact ⟨⟨t, ht⟩, he⟩
  choose c he using ex
  have hd {i j k l} (h : c i j = c k l) : dist (v i j) (v k l) < ε := by
    have h₁ := he i j
    rw [h] at h₁
    exact (dist_triangle_right _ _ (c k l).val).trans_lt (by linarith [he k l])
  obtain ⟨i, k, j, hij, hk, hi⟩ := triangle c
  exact ⟨i, k, j, hij, hd hk, hd hi⟩

variable {X : Type}

private def box (x : X → ℝ) (s : Finset X) (n : ℕ) : Set (X → ℝ) :=
  {y | ∀ t ∈ s, |y t - x t| < 1 / (n + 1 : ℝ)}

private theorem box_mem (x : X → ℝ) (s : Finset X) (n : ℕ) : x ∈ box x s n :=
  fun _ _ ↦ by simp only [sub_self, abs_zero]; positivity

private theorem box_open (x : X → ℝ) (s : Finset X) (n : ℕ) : IsOpen (box x s n) := by
  have he : box x s n =
      ⋂ t ∈ s, {y : X → ℝ | |y t - x t| < 1 / (n + 1 : ℝ)} := by
    ext; simp only [box, one_div, mem_ofPred_eq, mem_iInter]
  rw [he]
  exact isOpen_biInter_finset fun t _ ↦
    isOpen_lt ((continuous_apply t).sub continuous_const).abs continuous_const

private theorem box_basis (x : X → ℝ) {U : Set (X → ℝ)} (hu : U ∈ 𝓝 x) :
    ∃ s n, box x s n ⊆ U := by
  rw [nhds_pi, Filter.mem_pi'] at hu
  obtain ⟨s, t, ht, he⟩ := hu
  have h (i : X) : ∀ᶠ n : ℕ in atTop, 1 / (n + 1 : ℝ) < 1 ∧
      ∀ y, |y - x i| < 1 / (n + 1 : ℝ) → y ∈ t i := by
    obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp (ht i)
    filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually
      (gt_mem_nhds (lt_min zero_lt_one hε))] with n hn
    exact ⟨(lt_min_iff.mp hn).1, fun y hy ↦ hsub (Metric.mem_ball.mpr
      (by rw [Real.dist_eq]; exact hy.trans (lt_min_iff.mp hn).2))⟩
  obtain ⟨n, hn⟩ := (eventually_all_finset s |>.mpr fun i _ ↦ h i).exists
  exact ⟨s, n, fun y hy ↦ he (fun i hi ↦ (hn i hi).2 (y i) (hy i hi))⟩

private def Bounded (A : Set (X → ℝ)) := ∀ x ∈ A, ∃ M : ℕ, ∀ t, |x t| ≤ M

/-- Three centers give a point in two boxes. The middle center cancels the errors on
both lists of coordinates at once. -/
private theorem overlapping {A : AddSubgroup (X → ℝ)} {d n M : ℕ}
    (x : ℕ → X → ℝ) (hx : ∀ i, x i ∈ A) (s : ℕ → Finset X)
    (hd : ∀ i, (s i).card = d) (hb : ∀ i t, |x i t| ≤ M) :
    ∃ i j, i < j ∧ ∃ y ∈ A, y ∈ box (x i) (s i) n ∧ y ∈ box (x j) (s j) n := by
  let e (j : ℕ) : Fin d ≃ ↥(s j) := (Fin.castOrderIso (hd j).symm).toEquiv.trans
    (s j).equivFin.symm
  let v : ℕ → ℕ → Fin d → ℝ := fun i j t ↦ x i (e j t).val
  obtain ⟨i, k, j, hij, h₁, h₂⟩ := triangle_dist v M (fun i _ _ ↦ hb i _)
    (1 / (n + 1 : ℝ)) (by positivity)
  refine ⟨i, j, hij, x i - x k + x j, A.add_mem (A.sub_mem (hx i) (hx k)) (hx j), ?_, ?_⟩
  · intro t ht
    have h := (dist_le_pi_dist _ _ ((e i).symm ⟨t, ht⟩)).trans_lt h₁
    simp only [v, Equiv.apply_symm_apply, Real.dist_eq] at h
    simp only [Pi.add_apply, Pi.sub_apply]
    convert h using 2
    ring
  · intro t ht
    have h := (dist_le_pi_dist _ _ ((e j).symm ⟨t, ht⟩)).trans_lt h₂
    simpa [v, Real.dist_eq] using h

private abbrev Code (X : Type) := (X → ℝ) × Finset X × ℕ

private def cyl (u : Code X) := box u.1 u.2.1 u.2.2

variable {A : AddSubgroup (X → ℝ)}

private def Packing (A : AddSubgroup (X → ℝ)) (U : Set (X → ℝ)) (C : Set (Code X)) :=
  (∀ u ∈ C, u.1 ∈ A ∧ cyl u ⊆ U) ∧
    ∀ u ∈ C, ∀ v ∈ C, ∀ y ∈ A, y ∈ cyl u → y ∈ cyl v → u = v

private theorem Packing.countable {U : Set (X → ℝ)} {C : Set (Code X)}
    (h : Packing A U C) (hb : Bounded (A : Set (X → ℝ))) : C.Countable := by
  let part (M d n : ℕ) :=
    {u ∈ C | (∀ t, |u.1 t| ≤ M) ∧ u.2.1.card = d ∧ u.2.2 = n}
  have hf (M d n : ℕ) : (part M d n).Finite := by
    by_contra hnf
    let e := Set.Infinite.natEmbedding (part M d n) hnf
    let u (i : ℕ) := (e i).val
    have he (i) : u i ∈ part M d n := (e i).property
    obtain ⟨i, j, hij, y, hy, hi, hj⟩ := overlapping (n := n) (d := d) (M := M)
      (fun i ↦ (u i).1) (fun i ↦ (h.1 _ (he i).1).1)
      (fun i ↦ (u i).2.1) (fun i ↦ (he i).2.2.1) (fun i ↦ (he i).2.1)
    have heq : u i = u j := h.2 _ (he i).1 _ (he j).1 y hy
      (by unfold cyl; rw [(he i).2.2.2]; exact hi)
      (by unfold cyl; rw [(he j).2.2.2]; exact hj)
    exact hij.ne (e.injective (Subtype.ext heq))
  apply (countable_iUnion fun M ↦ countable_iUnion fun d ↦
    countable_iUnion fun n ↦ (hf M d n).countable).mono
  intro u hu
  obtain ⟨M, hM⟩ := hb _ (h.1 _ hu).1
  exact mem_iUnion.mpr ⟨M, mem_iUnion.mpr ⟨u.2.1.card, mem_iUnion.mpr
    ⟨u.2.2, hu, hM, rfl, rfl⟩⟩⟩

private theorem packing_exists (A : AddSubgroup (X → ℝ)) (U : Set (X → ℝ)) :
    ∃ C, Maximal (Packing A U) C := by
  apply zorn_subset {C | Packing A U C}
  intro S hS hchain
  refine ⟨⋃₀ S, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
  · intro u hu
    obtain ⟨C, hC, he⟩ := mem_sUnion.mp hu
    exact (hS hC).1 u he
  · intro u hu v hv
    obtain ⟨C, hC, he⟩ := mem_sUnion.mp hu
    obtain ⟨B, hB, hf⟩ := mem_sUnion.mp hv
    obtain ⟨T, hT, hCT, hBT⟩ := hchain.directedOn C hC B hB
    exact (hS hT).2 u (hCT he) v (hBT hf)

/-- In a maximal disjoint family of relative boxes, the union is dense in the given
relatively open set. -/
private theorem covered {U : Set (X → ℝ)} (ho : IsOpen U) {C : Set (Code X)}
    (hc : Maximal (Packing A U) C) :
    (A : Set (X → ℝ)) ∩ U ⊆ closure {y | y ∈ A ∧ ∃ u ∈ C, y ∈ cyl u} := by
  rintro x ⟨ha, hx⟩
  rw [mem_closure_iff]
  intro V hv hm
  obtain ⟨s, n, hs⟩ := box_basis x ((ho.inter hv).mem_nhds ⟨hx, hm⟩)
  let w : Code X := (x, s, n)
  have hw : cyl w ⊆ U ∩ V := hs
  by_contra hn
  have hn' : ∀ v ∈ C, ∀ y ∈ A, y ∈ cyl w → y ∈ cyl v → False := by
    intro v hvc y hy hyw hyv
    exact hn ⟨y, (hw hyw).2, hy, v, hvc, hyv⟩
  have hi : Packing A U (insert w C) := by
    constructor
    · rintro u (rfl | h)
      · exact ⟨ha, hw.trans inter_subset_left⟩
      · exact hc.1.1 u h
    · rintro u (hu | hu) v (ht | ht) y hy he hf
      · exact hu.trans ht.symm
      · exact (hn' v ht y hy (hu ▸ he) hf).elim
      · exact (hn' u hu y hy (ht ▸ hf) he).elim
      · exact hc.1.2 u hu v ht y hy he hf
  have hwc : w ∈ C := hc.2 hi (subset_insert _ _) (mem_insert w _)
  exact hn ⟨x, hm, ha, w, hwc, box_mem x s n⟩

private def proj (D : Set X) (v : X → ℝ) (i : D) := v i

private theorem proj_cont (D : Set X) : Continuous (proj D) :=
  continuous_pi fun _ ↦ continuous_apply _

/-- In the closure of the subgroup, membership in the closure of an open trace
depends on just countably many coordinates. Use translations by elements that
vanish on every coordinate in the maximal family. -/
private theorem saturate (hb : Bounded (A : Set (X → ℝ))) {U : Set (X → ℝ)} (ho : IsOpen U) :
    ∃ D : Set X, D.Countable ∧
      ∀ x ∈ closure ((A : Set (X → ℝ)) ∩ U), ∀ y ∈ closure (A : Set (X → ℝ)),
        proj D x = proj D y → y ∈ closure ((A : Set (X → ℝ)) ∩ U) := by
  obtain ⟨C, hC⟩ := packing_exists A U
  let D := ⋃ u ∈ C, (u.2.1 : Set X)
  have hd : D.Countable := (hC.1.countable hb).biUnion fun u _ ↦ u.2.1.countable_toSet
  refine ⟨D, hd, ?_⟩
  let F := closure ((A : Set (X → ℝ)) ∩ U)
  intro x hx y hy he
  have hs : y - x ∈ A.topologicalClosure :=
    A.topologicalClosure.sub_mem hy (closure_mono inter_subset_left hx)
  let T := fun z : X → ℝ ↦ z + (y - x)
  have ht : {z | z ∈ A ∧ ∃ u ∈ C, z ∈ cyl u} ⊆ T ⁻¹' F := by
    rintro z ⟨hz, u, hu, he'⟩
    have hmem : T z ∈ A.topologicalClosure := A.topologicalClosure.add_mem (subset_closure hz) hs
    have hbox : T z ∈ cyl u := by
      intro t ht
      have hd' : t ∈ D := mem_iUnion₂_of_mem hu ht
      have eq : x t = y t := congrFun he ⟨t, hd'⟩
      simpa only [T, Pi.add_apply, Pi.sub_apply, eq, sub_self, add_zero] using he' t ht
    exact ho.closure_inter ⟨hmem, (hC.1.1 u hu).2 hbox⟩
  have hc : IsClosed (T ⁻¹' F) :=
    isClosed_closure.preimage (continuous_id.add continuous_const)
  have hr := (covered ho hC).trans (closure_minimal ht hc)
  have ht' : T x ∈ F := closure_minimal hr hc hx
  simpa [T] using ht'

/-- On each compact box, the points outside the given closed set project away
from its compact trace. Pull back countably many closed neighborhoods covering
their projections to obtain a countable union of compact sets. -/
private theorem avoiding {F K : Set (X → ℝ)} (hf : IsClosed F) (hk : IsCompact K)
    {D : Set X} (hd : D.Countable)
    (hs : ∀ x ∈ F, ∀ y ∈ K, proj D x = proj D y → y ∈ F) :
    IsLindelof (K \ F) := by
  have : Countable D := hd.to_subtype
  let V := (proj D '' (K ∩ F))ᶜ
  have ho : IsOpen V := ((hk.inter_right hf).image (proj_cont D)).isClosed.isOpen_compl
  choose U hn hc hu using fun z (hz : z ∈ V) ↦
    exists_mem_nhds_isClosed_subset (ho.mem_nhds hz)
  obtain ⟨T, hT, ht⟩ := (HereditarilyLindelofSpace.isLindelof V).elim_nhds_subcover' U hn
  have he : K \ F = ⋃ t ∈ T, K ∩ (proj D ⁻¹' (U t.val t.property)) := by
    ext x
    constructor
    · rintro ⟨hx, hf'⟩
      have hv : proj D x ∈ V := by
        rintro ⟨y, ⟨_, hy⟩, he⟩
        exact hf' (hs y hy x hx he)
      obtain ⟨t, ht', hm⟩ := mem_iUnion₂.mp (ht hv)
      exact mem_iUnion₂.mpr ⟨t, ht', hx, hm⟩
    · intro h
      obtain ⟨t, _, hx, hv⟩ := mem_iUnion₂.mp h
      exact ⟨hx, fun hf' ↦ hu _ _ hv ⟨x, ⟨hx, hf'⟩, rfl⟩⟩
  rw [he]
  exact hT.isLindelof_biUnion fun t _ ↦
    (hk.inter_right ((hc _ _).preimage (proj_cont D))).isLindelof

private theorem countable_tests (hb : Bounded (A : Set (X → ℝ)))
    {U : Set (X → ℝ)} (ho : IsOpen U) :
    ∃ D : Set X, D.Countable ∧ ∀ x ∈ A, x ∉ closure ((A : Set (X → ℝ)) ∩ U) →
      ∃ u : Code X, (u.2.1 : Set X) ⊆ D ∧ x ∈ cyl u ∧
        cyl u ⊆ (closure ((A : Set (X → ℝ)) ∩ U))ᶜ := by
  let F := closure ((A : Set (X → ℝ)) ∩ U)
  let K (m : ℕ) := {x : X → ℝ | ∀ t, x t ∈ Icc (-(m : ℝ)) m} ∩ closure (A : Set (X → ℝ))
  have hk (m) : IsCompact (K m) :=
    (isCompact_pi_infinite fun _ ↦ isCompact_Icc).inter_right isClosed_closure
  obtain ⟨P, hp, hs⟩ := saturate hb ho
  let T := ⋃ m, K m \ F
  have hl : IsLindelof T :=
    isLindelof_iUnion fun m ↦ avoiding isClosed_closure (hk m) hp
      fun x hx y hy ↦ hs x hx y hy.2
  have hsub (x : X → ℝ) (hx : x ∈ T) : x ∈ Fᶜ := by
    obtain ⟨_, _, he⟩ := mem_iUnion.mp hx
    exact he
  choose s n he using fun x hx ↦ box_basis x
    (isClosed_closure.isOpen_compl.mem_nhds (hsub x hx))
  obtain ⟨B, hB, hc⟩ := hl.elim_nhds_subcover'
    (fun x hx ↦ box x (s x hx) (n x hx)) (fun x _ ↦ (box_open ..).mem_nhds (box_mem _ _ _))
  refine ⟨⋃ b ∈ B, (s b.val b.property : Set X),
    hB.biUnion (fun _ _ ↦ Finset.countable_toSet _), fun x hx hxf ↦ ?_⟩
  obtain ⟨m, hm⟩ := hb x hx
  have ht : x ∈ T := mem_iUnion.mpr
    ⟨m, ⟨fun t ↦ abs_le.mp (hm t), subset_closure hx⟩, hxf⟩
  obtain ⟨b, hb', h⟩ := mem_iUnion₂.mp (hc ht)
  exact ⟨(b.val, s _ b.property, n _ b.property), subset_iUnion₂_of_subset b hb' Subset.rfl, h,
    he b.val b.property⟩

private theorem on_interval {Y : Type} [TopologicalSpace Y] {b : Y → X → ℝ}
    (he : IsEmbedding b) (hA : range b = (A : Set (X → ℝ))) (hb : Bounded (A : Set (X → ℝ)))
    {f : Y → ℝ} (hf : Continuous f) (p q : ℝ) :
    ∃ D : Set X, D.Countable ∧ ∀ x : Y, f x ∈ Ioo p q → ∀ l : Filter Y,
      (∀ i ∈ D, Tendsto (fun y ↦ b y i) l (𝓝 (b x i))) →
      ∀ᶠ y in l, f y ∈ Icc p q := by
  obtain ⟨U, hu, hU⟩ := he.isInducing.isOpen_iff.mp (isClosed_Icc.isOpen_compl.preimage hf :
    IsOpen (f ⁻¹' (Icc p q)ᶜ))
  obtain ⟨D, hd, ht⟩ := countable_tests hb hu
  refine ⟨D, hd, fun x hx l hl ↦ ?_⟩
  have hm : b x ∉ closure ((A : Set (X → ℝ)) ∩ U) := by
    obtain ⟨V, hv, hV⟩ := he.isInducing.isOpen_iff.mp (isOpen_Ioo.preimage hf :
      IsOpen (f ⁻¹' Ioo p q))
    intro h
    have hw : b x ∈ V := show x ∈ b ⁻¹' V by rw [hV]; exact hx
    obtain ⟨z, hz, ha, hz'⟩ := mem_closure_iff.mp h V hv hw
    rw [← hA] at ha
    obtain ⟨y, rfl⟩ := ha
    have hy : y ∈ b ⁻¹' U := hz'
    have hy' : y ∈ b ⁻¹' V := hz
    rw [hU] at hy
    rw [hV] at hy'
    exact hy (Ioo_subset_Icc_self hy')
  have hax (y) : b y ∈ A := by
    change b y ∈ (A : Set (X → ℝ))
    rw [← hA]
    exact mem_range_self y
  obtain ⟨⟨a, s, n⟩, hs, hx', hsu⟩ := ht _ (hax x) hm
  have he' : ∀ᶠ y in l, b y ∈ box a s n := by
    apply (eventually_all_finset s).mpr
    intro t hts
    exact (((hl t (hs hts)).sub_const (a t)).abs).eventually (gt_mem_nhds (hx' t hts))
  filter_upwards [he'] with y hy
  by_contra h
  have hw : y ∈ b ⁻¹' U := by rw [hU]; exact h
  exact hsu hy (subset_closure ⟨hax y, hw⟩)

/-- Convergence on one countable coordinate set suffices to control the function.
Apply the preceding countable tests to the complements of closed rational intervals. -/
private theorem controls {Y : Type} [TopologicalSpace Y] {b : Y → X → ℝ}
    (he : IsEmbedding b) (hA : range b = (A : Set (X → ℝ))) (hb : Bounded (A : Set (X → ℝ)))
    {f : Y → ℝ} (hf : Continuous f) :
    ∃ D : Set X, D.Countable ∧ ∀ (x : Y) (l : Filter Y),
      (∀ i ∈ D, Tendsto (fun y ↦ b y i) l (𝓝 (b x i))) → Tendsto f l (𝓝 (f x)) := by
  choose s hs he' using fun p q : ℚ ↦ on_interval he hA hb hf p q
  refine ⟨⋃ p, ⋃ q, s p q, countable_iUnion fun p ↦ countable_iUnion (hs p),
    fun x l hl ↦ Metric.tendsto_nhds.mpr ?_⟩
  intro ε hε
  obtain ⟨p, hp, hpx⟩ := exists_rat_btwn (show f x - ε < f x by linarith)
  obtain ⟨q, hqx, hq⟩ := exists_rat_btwn (show f x < f x + ε by linarith)
  have hr := he' p q x ⟨hpx, hqx⟩ l
    (fun i hi ↦ hl i (mem_iUnion.mpr ⟨p, mem_iUnion.mpr ⟨q, hi⟩⟩))
  filter_upwards [hr] with y hy
  rw [Real.dist_eq, abs_lt]
  constructor <;> linarith [hy.1, hy.2]

private theorem descends {Y T : Type} [TopologicalSpace T] (π : Y → T) (hs : Surjective π)
    (f : Y → ℝ) (h : ∀ x, Tendsto f (comap π (𝓝 (π x))) (𝓝 (f x))) :
    ∃ g : T → ℝ, Continuous g ∧ ∀ x, f x = g (π x) := by
  obtain ⟨r, hr⟩ := hs.hasRightInverse
  have he (x y : Y) (heq : π x = π y) : f x = f y := by
    have ht : Tendsto f (pure x) (𝓝 (f y)) :=
      (h y).mono_left (map_le_iff_le_comap.mp (by rw [map_pure, heq]; exact pure_le_nhds _))
    exact tendsto_nhds_unique (tendsto_pure_nhds f x) ht
  refine ⟨f ∘ r, continuous_iff_continuousAt.mpr ?_, fun x ↦ he _ _ (hr _).symm⟩
  intro t
  have ht : Tendsto r (𝓝 t) (comap π (𝓝 (π (r t)))) := by
    rw [hr t, tendsto_comap_iff, show π ∘ r = id from funext hr]
    exact tendsto_id
  exact (h (r t)).comp ht

open Multiplicative

private theorem factor {G : Type} [Group G] [TopologicalSpace G] (b : G → X → ℝ)
    (he : IsEmbedding b) (hb : Bounded (range b)) (h : ∀ x y, b (x * y) = b x + b y) :
    IsRFactorizableGroup G := by
  have h1 : b 1 = 0 := by
    apply add_left_cancel (a := b 1)
    rw [← h, one_mul, add_zero]
  let A : AddSubgroup (X → ℝ) :=
    { carrier := range b
      zero_mem' := ⟨1, h1⟩
      add_mem' := by
        rintro _ _ ⟨x, rfl⟩ ⟨y, rfl⟩
        exact ⟨_, h x y⟩
      neg_mem' := by
        rintro _ ⟨x, rfl⟩
        exact ⟨x⁻¹, eq_neg_of_add_eq_zero_left (by rw [← h, inv_mul_cancel, h1])⟩ }
  intro f hf
  obtain ⟨D, hd, ht⟩ := controls (A := A) he rfl hb hf
  have : Countable D := hd.to_subtype
  have emb : IsEmbedding (toAdd : Multiplicative (D → ℝ) → D → ℝ) :=
    Homeomorph.ofAdd.symm.isEmbedding
  let p : G →* Multiplicative (D → ℝ) :=
    { toFun := fun x ↦ ofAdd (proj D (b x))
      map_one' := by rw [h1]; rfl
      map_mul' := by intro x y; rw [h]; rfl }
  let π := p.rangeRestrict
  have hπ : Continuous π :=
    (continuous_ofAdd.comp ((proj_cont D).comp he.continuous)).subtype_mk _
  have hs : Surjective π := p.rangeRestrict_surjective
  have hh (x : G) : Tendsto f (comap π (𝓝 (π x))) (𝓝 (f x)) := by
    apply ht
    intro i hi
    have hc : Continuous (fun u : p.range ↦ u.val.toAdd (⟨i, hi⟩ : D)) :=
      (continuous_apply _).comp (continuous_toAdd.comp continuous_subtypeVal)
    exact (hc.tendsto (π x)).comp (tendsto_comap (f := π))
  obtain ⟨g, hg, eq⟩ := descends π hs f hh
  exact ⟨p.range, _, _, π, g, inferInstance, (emb.comp IsEmbedding.subtypeVal).t2Space,
    (emb.comp IsEmbedding.subtypeVal).secondCountableTopology, hπ, hs, hg, eq⟩

/-- Every subgroup of the additive pointwise function space over a compact Hausdorff
space is ℝ-factorizable. -/
public theorem every_subgroup : CompactSpaceCpEverySubgroupRFactorizable := by
  rintro X G _ _ _ _ _ _ _ ⟨e, he⟩ H
  let b := fun x : H ↦ (e x.val).val
  apply factor b
  · exact IsEmbedding.subtypeVal.comp (e.isEmbedding.comp IsEmbedding.subtypeVal)
  · rintro _ ⟨x, rfl⟩
    obtain ⟨M, hM⟩ := (isCompact_range (e x.val).property.abs).bddAbove
    obtain ⟨m, hm⟩ := exists_nat_gt M
    exact ⟨m, fun t ↦ (hM (mem_range_self t)).trans hm.le⟩
  · exact fun x y ↦ funext (he x.val y.val)

end TopologyByExample.OpenProblems.Solutions.BoundedFactor

end
end _Consolidated_001

-- Source: CountablyCompactGenerators.lean
section _Consolidated_002

/-!
# A countably compact group generated by two metrizable subspaces

Let `S` be the group of countably supported elements of the product of ℵ₁ circles.
The countably compact group `S × S` is generated by two metrizable subspaces.
In the first subspace the first factor carries a single marked ordinal α, and the
second factor varies over the compact metrizable subproduct on the interval up to α.
Use the opposite assignment in the second subspace. Each marked piece is open in its
subspace, and the two subspaces generate both coordinate factors.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Solutions.CountablyCompactGenerators

private def bounded : Subgroup (OmegaOne → Circle) where
  carrier := {x | ∃ a, ∀ i > a, x i = 1}
  one_mem' := ⟨Classical.ofNonempty, fun _ _ => rfl⟩
  mul_mem' := by
    rintro x y ⟨a, ha⟩ ⟨b, hb⟩
    refine ⟨max a b, fun i hi => ?_⟩
    simp only [Pi.mul_apply, ha i ((le_max_left a b).trans_lt hi),
        hb i ((le_max_right a b).trans_lt hi), mul_one]
  inv_mem' := by
    rintro x ⟨a, ha⟩
    exact ⟨a, fun i hi => by simp only [Pi.inv_apply, ha i hi, inv_one]⟩

private abbrev S := ↥bounded
private abbrev G := S × S
private abbrev E (a : OmegaOne) := Iic a → Circle

private def extend (a : OmegaOne) (y : E a) : S :=
  ⟨fun i => if h : i ≤ a then y ⟨i, h⟩ else 1, a, fun _ hi => dite_eq_right hi.not_ge⟩

private theorem continuous_extend (a : OmegaOne) : Continuous (extend a) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  by_cases h : i ≤ a
  · simpa only [h, ↓reduceDIte] using (continuous_apply (⟨i,h⟩ : Iic a) :
      Continuous (fun y : E a => y ⟨i,h⟩))
  · simpa only [h, ↓reduceDIte] using (continuous_const : Continuous (fun _ : E a => (1 : Circle)))

private theorem extend_eq (a : OmegaOne) (x : S) (hx : ∀ i > a, x.val i = 1) :
    extend a (fun i => x.val i.val) = x := by
  apply Subtype.ext
  funext i
  change (if i ≤ a then x.val i else 1) = x.val i
  split_ifs with h
  · rfl
  · exact (hx i (lt_of_not_ge h)).symm

private theorem seqCompact : SeqCompactSpace G := by
  refine ⟨fun {s} _ => ?_⟩
  choose l hl using fun n => (s n).1.property
  choose r hr using fun n => (s n).2.property
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable ((countable_range l).union (countable_range r))
  have h₁ (n : ℕ) := extend_eq a (s n).1 (fun i hi =>
    hl n i ((ha (Or.inl (mem_range_self n))).trans_lt hi))
  have h₂ (n : ℕ) := extend_eq a (s n).2 (fun i hi =>
    hr n i ((ha (Or.inr (mem_range_self n))).trans_lt hi))
  have : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
  let t (n : ℕ) : E a × E a := (fun i => (s n).1.val i.val, fun i => (s n).2.val i.val)
  obtain ⟨u, φ, hφ, hu⟩ := CompactSpace.tendsto_subseq t
  let f : E a × E a → G := Prod.map (extend a) (extend a)
  have hf : Continuous f := (continuous_extend a).prodMap (continuous_extend a)
  have hft (n : ℕ) : f (t n) = s n := Prod.ext (h₁ n) (h₂ n)
  exact ⟨f u, trivial, φ, hφ, by simpa only [comp_def, hft] using hf.continuousAt.tendsto.comp hu⟩

private def mark : Circle := -1

private theorem mark_ne : mark ≠ 1 := by
  intro h
  have v := congrArg (fun z : Circle => (z : ℂ)) h
  norm_num [mark] at v

private theorem not_metric : ¬ MetrizableSpace G := by
  intro hm
  have : CompactSpace G := compactSpace_iff_seqCompactSpace.mpr seqCompact
  let f : G → (OmegaOne → Circle) := fun z => z.1.val
  have hclosed := (isCompact_range (continuous_subtypeVal.comp continuous_fst :
    Continuous f)).isClosed
  let u (a : OmegaOne) : G := (extend a (fun _ => mark), 1)
  have ht : Tendsto (f ∘ u) atTop (𝓝 fun _ => mark) := by
    rw [tendsto_pi_nhds]
    intro i
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [eventually_ge_atTop i] with a ha
    exact dite_eq_left ha
  obtain ⟨⟨x, _⟩, he⟩ := hclosed.mem_of_tendsto ht
    (Eventually.of_forall fun a => mem_range_self (u a))
  obtain ⟨a, ha⟩ := x.property
  obtain ⟨i, hi⟩ := exists_gt a
  exact mark_ne ((congrFun he i).symm.trans (ha i hi))

private def pulse (a : OmegaOne) : S :=
  ⟨fun i => if i = a then mark else 1, a, fun _ hi => ite_eq_right hi.ne'⟩

private abbrev D := (a : OmegaOne) × E a

private def label (p : D) : G := (pulse p.1, extend p.1 p.2)

private theorem cont_label : Continuous label :=
  continuous_sigma fun a => (continuous_const (y := pulse a)).prodMk (continuous_extend a)

private theorem label_injective : Injective label := by
  rintro ⟨a,p⟩ ⟨b,q⟩ h
  have hab := congrArg (fun z : G => z.1.val a) h
  change (if a = a then mark else 1) = (if a = b then mark else 1) at hab
  by_cases e : a = b
  · subst b
    apply congrArg (Sigma.mk a)
    funext i
    have he := congrArg (fun z : G => z.2.val i.val) h
    simpa only [label, extend, show i.val ≤ a from i.property, ↓reduceDIte,
        Subtype.coe_eta] using he
  · simp only [↓reduceIte, e, mark_ne] at hab

private def model : D ≃ₜ range label where
  toEquiv := Equiv.ofInjective label label_injective
  continuous_toFun := cont_label.subtype_mk _
  continuous_invFun := by
    let e := Equiv.ofInjective label label_injective
    rw [continuous_iff_continuousAt]
    rintro ⟨_, ⟨⟨a,p⟩, rfl⟩⟩
    let decode (x : range label) : D := ⟨a, fun i => x.val.2.val i.val⟩
    have hd : Continuous decode := continuous_sigmaMk.comp (continuous_pi fun i =>
      (continuous_apply i.val).comp
        (continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal)))
    have hf : Continuous (fun x : range label => x.val.1.val a) :=
      (continuous_apply a).comp
        (continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal))
    have hU := (isOpen_compl_singleton.preimage hf).mem_nhds
      (x := (⟨label ⟨a,p⟩, mem_range_self _⟩ : range label)) (by simpa [label, pulse] using mark_ne)
    apply hd.continuousAt.congr_of_eventuallyEq
    filter_upwards [hU] with z hz
    obtain ⟨_, ⟨⟨b,q⟩, rfl⟩⟩ := z
    have hne : (pulse b).val a ≠ 1 := hz
    by_cases he : a = b
    · subst b
      change e.symm (e ⟨a,q⟩) = ⟨a, fun i => (extend a q).val i.val⟩
      rw [Equiv.symm_apply_apply]
      congr 1
      funext i
      simp only [extend, show i.val ≤ a from i.property, ↓reduceDIte, Subtype.coe_eta]
    · simp only [pulse, he, ↓reduceIte, ne_eq, not_true_eq_false] at hne

private theorem metric_range : MetrizableSpace (range label) := by
  have (a : OmegaOne) : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
  have (a : OmegaOne) : MetrizableSpace (E a) := inferInstance
  exact model.symm.isEmbedding.metrizableSpace

/-- A countably compact group generated by two metrizable subspaces need not be metrizable. -/
theorem disproved : ¬ CountablyCompactGroupGeneratedByTwoMetrizableIsMetrizable := by
  intro hypoth
  let A := range label
  let B := (Homeomorph.prodComm S S) '' A
  have hmA : MetrizableSpace A := metric_range
  have hmB : MetrizableSpace B :=
    ((Homeomorph.prodComm S S).image A).symm.isEmbedding.metrizableSpace
  have : SeqCompactSpace G := seqCompact
  apply not_metric (hypoth G A B inferInstance inferInstance inferInstance hmA hmB ?_)
  apply top_unique
  intro z _
  let H := Subgroup.closure (A ∪ B)
  have ha (a : OmegaOne) (p : E a) : label ⟨a,p⟩ ∈ H :=
    Subgroup.subset_closure (Or.inl (mem_range_self _))
  have hb (a : OmegaOne) (p : E a) : (label ⟨a,p⟩).swap ∈ H :=
    Subgroup.subset_closure (Or.inr ⟨_, mem_range_self _, rfl⟩)
  have hone (a : OmegaOne) : extend a (fun _ => 1) = 1 := by
    ext i
    simp only [extend, dite_eq_ite, ite_self, Circle.coe_one, OneMemClass.coe_one, Pi.one_apply]
  have second (x : S) : (1, x) ∈ H := by
    obtain ⟨a, h⟩ := x.property
    have h₁ := ha a (fun _ => 1)
    have h₂ := ha a (fun i => x.val i.val)
    change (pulse a, extend a _) ∈ H at h₁ h₂
    rw [hone] at h₁
    rw [extend_eq a x h] at h₂
    simpa only [Prod.inv_mk, inv_one, Prod.mk_mul_mk, inv_mul_cancel,
        one_mul] using H.mul_mem (H.inv_mem h₁) h₂
  have first (x : S) : (x, 1) ∈ H := by
    obtain ⟨a, h⟩ := x.property
    have h₁ := hb a (fun _ => 1)
    have h₂ := hb a (fun i => x.val i.val)
    change (extend a _, pulse a) ∈ H at h₁ h₂
    rw [hone] at h₁
    rw [extend_eq a x h] at h₂
    simpa only [Prod.inv_mk, inv_one, Prod.mk_mul_mk, one_mul,
        inv_mul_cancel] using H.mul_mem (H.inv_mem h₁) h₂
  simpa only [Prod.mk_mul_mk, mul_one, one_mul,
      Prod.mk.eta] using H.mul_mem (first z.1) (second z.2)

end TopologyByExample.OpenProblems.Solutions.CountablyCompactGenerators

end
end _Consolidated_002

-- Source: FreeBoolean/Obstruction.lean
section _Consolidated_003

/-!
# An obstruction to `ℝ`-factorizability of products of groups

A real function `f` on a product `X × Y` is *separately factorizable through spaces with a
countable network* if `f (x, y) = h (g₁ x) (g₂ y)` for continuous maps `g₁ : X → X'`,
`g₂ : Y → Y'` into spaces with a countable network and a separately continuous
`h : X' → Y' → ℝ` (`IsSepCnwFactorizable`). This file proves Reznichenko's obstruction:

* If `f` is separately factorizable in this sense, the set of sections `x ↦ f (x, ·)`, as a
  subspace of `Y → ℝ` with the topology of pointwise convergence, has a countable network
  (`hasCountableNetwork_range_curry`).
* A *half graph* has no such image: if `f (a i, b j)` is `1` when `j < i` and `0` otherwise, for
  an uncountable linearly ordered index set, then the sections have no countable network
  (`not_hasCountableNetwork_range_curry_of_halfGraph`), so `f` is not separately factorizable
  (`not_isSepCnwFactorizable_of_halfGraph`).
* If a product `G × H` of groups is `ℝ`-factorizable (or `ℝ₃`-factorizable as a paratopological
  group), every continuous real function on the product of spaces `G × H` is separately
  factorizable (`isSepCnwFactorizable_of_isRFactorizableGroup`,
  `isSepCnwFactorizable_of_isRThreeFactorizableParatop`): factor through `π : G × H → K` and put
  `g₁ x = π (x, 1)`, `g₂ y = π (1, y)`, `h u v = k (u * v)`.
* Separate factorizability passes to retracts (`IsSepCnwFactorizable.of_retract`).

Consequently a product of groups that carries a continuous half graph of uncountable length is
not `ℝ`-factorizable (`not_isRFactorizableGroup_prod_of_halfGraph`,
`not_isRThreeFactorizableParatop_prod_of_halfGraph`), and the same holds when the half graph
lives on continuous surjective images of the factors, for instance on retracts
(`not_isRFactorizableGroup_prod_of_surjective`,
`not_isRThreeFactorizableParatop_prod_of_surjective`).

The source proves the half-graph step by embedding the sections into the Sorgenfrey line; here
it is proved directly: a network element witnessing that the section at `a i` is small at
`b i` recovers `i`, so the network is at least as large as the index set.

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369
  (Lemma 1, Propositions 2–4, Corollaries 1–3).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.FreeBoolean

universe u v w

/-! ### Countable networks -/

section Network

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- A subspace of a space with a countable network has a countable network. -/
theorem hasCountableNetwork_subtype (h : HasCountableNetwork X) (s : Set X) :
    HasCountableNetwork s := by
  obtain ⟨N, hN, hnet⟩ := h
  refine ⟨(fun A => Subtype.val ⁻¹' A) '' N, hN.image _, ?_⟩
  intro U hU x hx
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨A, hA, hxA, hAV⟩ := hnet V hV x hx
  exact ⟨_, mem_image_of_mem _ hA, hxA, fun y hy => hAV hy⟩

/-- A continuous surjective image of a space with a countable network has a countable network. -/
theorem hasCountableNetwork_of_surjective (h : HasCountableNetwork X) {f : X → Y}
    (hf : Continuous f) (hs : Surjective f) : HasCountableNetwork Y := by
  obtain ⟨N, hN, hnet⟩ := h
  refine ⟨image f '' N, hN.image _, ?_⟩
  intro U hU y hy
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨A, hA, hxA, hAU⟩ := hnet (f ⁻¹' U) (hU.preimage hf) x hy
  exact ⟨f '' A, mem_image_of_mem _ hA, mem_image_of_mem _ hxA, image_subset_iff.mpr hAU⟩

/-- The image of a subset of a space with a countable network under a continuous map has a
countable network. -/
theorem hasCountableNetwork_image (h : HasCountableNetwork X) {f : X → Y} (hf : Continuous f)
    (s : Set X) : HasCountableNetwork (f '' s) :=
  hasCountableNetwork_of_surjective (hasCountableNetwork_subtype h s)
    (f := fun x => (⟨f x, mem_image_of_mem f x.property⟩ : f '' s))
    ((hf.comp continuous_subtypeVal).subtype_mk _)
    (by rintro ⟨_, x, hx, rfl⟩; exact ⟨⟨x, hx⟩, rfl⟩)

/-- A second-countable space has a countable network. -/
theorem hasCountableNetwork_of_secondCountable [SecondCountableTopology X] :
    HasCountableNetwork X := by
  refine ⟨countableBasis X, countable_countableBasis X, ?_⟩
  intro U hU x hx
  obtain ⟨A, hA, hxA, hAU⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open hx hU
  exact ⟨A, hA, hxA, hAU⟩

end Network

/-! ### Separate factorization through spaces with a countable network -/

section Separate

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- A function `f : X × Y → ℝ` is *separately factorizable through spaces with a countable
network* (in universe `w`) if `f (x, y) = h (g₁ x) (g₂ y)` for continuous maps `g₁ : X → X'`,
`g₂ : Y → Y'` into spaces with a countable network and a separately continuous
`h : X' → Y' → ℝ`. -/
def IsSepCnwFactorizable (f : X × Y → ℝ) : Prop :=
  ∃ (X' : Type w) (Y' : Type w) (_ : TopologicalSpace X') (_ : TopologicalSpace Y')
    (g₁ : X → X') (g₂ : Y → Y') (h : X' → Y' → ℝ),
    HasCountableNetwork X' ∧ HasCountableNetwork Y' ∧ Continuous g₁ ∧ Continuous g₂ ∧
    (∀ y', Continuous fun x' => h x' y') ∧ (∀ x', Continuous (h x')) ∧
    ∀ x y, f (x, y) = h (g₁ x) (g₂ y)

/-- **Reznichenko's Lemma 1.** If `f : X × Y → ℝ` is separately factorizable through spaces with
a countable network, then the set of its sections `x ↦ f (x, ·)`, a subspace of `Y → ℝ` with the
topology of pointwise convergence, has a countable network. -/
theorem hasCountableNetwork_range_curry {f : X × Y → ℝ} (hf : IsSepCnwFactorizable.{u, v, w} f) :
    HasCountableNetwork (range fun x y => f (x, y)) := by
  obtain ⟨X', Y', _, _, g₁, g₂, h, hX', -, -, -, hcont, -, hfac⟩ := hf
  let ψ : X' → (Y → ℝ) := fun x' y => h x' (g₂ y)
  have hψ : Continuous ψ := continuous_pi fun y => hcont (g₂ y)
  have hrange : (range fun x y => f (x, y)) = ψ '' range g₁ := by
    rw [← range_comp]
    congr 1
    funext x y
    simp only [hfac, comp_apply, ψ]
  rw [hrange]
  exact hasCountableNetwork_image hX' hψ _

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- **The half graph has too many sections.** Let `I` be an uncountable linearly ordered type and
`a : I → X`, `b : I → Y` be such that `f (a i, b j)` is `1` if `j < i` and `0` otherwise. Then
the set of sections `x ↦ f (x, ·)` has no countable network. -/
theorem not_hasCountableNetwork_range_curry_of_halfGraph {I : Type*} [LinearOrder I]
    [Uncountable I] (a : I → X) (b : I → Y) (f : X × Y → ℝ)
    (hf : ∀ i j, f (a i, b j) = if j < i then 1 else 0) :
    ¬ HasCountableNetwork (range fun x y => f (x, y)) := by
  rintro ⟨N, hN, hnet⟩
  have key : ∀ i, ∃ A ∈ N,
      (⟨fun y => f (a i, y), mem_range_self (f := fun x y => f (x, y)) (a i)⟩ :
        range fun x y => f (x, y)) ∈ A ∧ A ⊆ {φ | φ.val (b i) < 1 / 2} := by
    intro i
    refine hnet _ ?_ _ ?_
    · exact isOpen_lt ((continuous_apply (b i)).comp continuous_subtypeVal) continuous_const
    · change f (a i, b i) < 1 / 2
      rw [hf]
      norm_num
  choose A hAN hiA hAU using key
  have hinj : Injective fun i => (⟨A i, hAN i⟩ : N) := by
    intro i j hij
    simp only [Subtype.mk.injEq] at hij
    have h1 : f (a i, b j) < 1 / 2 := hAU j (hij ▸ hiA i)
    have h2 : f (a j, b i) < 1 / 2 := hAU i (hij.symm ▸ hiA j)
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · rw [hf, ite_eq_left h] at h2
      norm_num at h2
    · rw [hf, ite_eq_left h] at h1
      norm_num at h1
  have : Countable N := hN.to_subtype
  exact not_uncountable_iff.mpr hinj.countable ‹_›

/-- **Reznichenko's Proposition 2 (core).** A half graph of uncountable length is not separately
factorizable through spaces with a countable network. -/
theorem not_isSepCnwFactorizable_of_halfGraph {I : Type*} [LinearOrder I] [Uncountable I]
    (a : I → X) (b : I → Y) (f : X × Y → ℝ)
    (hf : ∀ i j, f (a i, b j) = if j < i then 1 else 0) :
    ¬ IsSepCnwFactorizable.{u, v, w} f := fun h =>
  not_hasCountableNetwork_range_curry_of_halfGraph a b f hf (hasCountableNetwork_range_curry h)

/-- **Reznichenko's Proposition 4** (separate case). Separate factorizability passes to retracts:
if `r₁ : X → X₀` and `r₂ : Y → Y₀` are continuous with continuous right inverses `i₁`, `i₂`, and
`f ∘ (r₁ × r₂)` is separately factorizable, then so is `f`. -/
theorem IsSepCnwFactorizable.of_retract {X₀ Y₀ : Type*} [TopologicalSpace X₀]
    [TopologicalSpace Y₀] {r₁ : X → X₀} {r₂ : Y → Y₀} {i₁ : X₀ → X} {i₂ : Y₀ → Y}
    (hi₁ : Continuous i₁) (hi₂ : Continuous i₂) (h₁ : ∀ x, r₁ (i₁ x) = x)
    (h₂ : ∀ y, r₂ (i₂ y) = y) {f : X₀ × Y₀ → ℝ}
    (hf : IsSepCnwFactorizable.{u, v, w} fun p : X × Y => f (r₁ p.1, r₂ p.2)) :
    IsSepCnwFactorizable.{_, _, w} f := by
  obtain ⟨X', Y', t₁, t₂, g₁, g₂, h, hX', hY', hg₁, hg₂, hc₁, hc₂, hfac⟩ := hf
  refine ⟨X', Y', t₁, t₂, g₁ ∘ i₁, g₂ ∘ i₂, h, hX', hY', hg₁.comp hi₁, hg₂.comp hi₂, hc₁, hc₂,
    fun x y => ?_⟩
  have := hfac (i₁ x) (i₂ y)
  simp only [h₁, h₂] at this
  exact this

end Separate

/-! ### Products of groups -/

section Groups

variable {G : Type u} {H : Type u} [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]

/-- If a continuous `F : G × H → ℝ` factors as `k ∘ π` through a homomorphism `π` into a group
`K` with a countable network in which translations on the right and on the left are continuous,
and `π` is continuous, then `F` is separately factorizable through spaces with a countable
network. -/
theorem isSepCnwFactorizable_of_factor {K : Type w} [Group K] [TopologicalSpace K]
    (hK : HasCountableNetwork K) (hr : ∀ v : K, Continuous fun u : K => u * v)
    (hl : ∀ u : K, Continuous fun v : K => u * v) (π : G × H →* K) (hπ : Continuous π)
    (k : K → ℝ) (hk : Continuous k) (F : G × H → ℝ) (hF : ∀ p, F p = k (π p)) :
    IsSepCnwFactorizable.{u, u, w} F := by
  refine ⟨K, K, inferInstance, inferInstance, fun x => π (x, 1), fun y => π (1, y),
    fun u v => k (u * v), hK, hK, hπ.comp (continuous_id.prodMk continuous_const),
    hπ.comp (continuous_const.prodMk continuous_id), fun v => hk.comp (hr v),
    fun u => hk.comp (hl u), fun x y => ?_⟩
  rw [hF]
  change k (π (x, y)) = k (π (x, 1) * π (1, y))
  rw [← map_mul, Prod.mk_mul_mk, mul_one, one_mul]

/-- **Reznichenko's Proposition 3 / Corollary 1** for topological groups. If the group `G × H`
is `ℝ`-factorizable, every continuous real function on the product of spaces `G × H` is
separately factorizable through spaces with a countable network. -/
theorem isSepCnwFactorizable_of_isRFactorizableGroup (hGH : IsRFactorizableGroup (G × H))
    {F : G × H → ℝ} (hF : Continuous F) : IsSepCnwFactorizable.{u, u, u} F := by
  obtain ⟨K, _, _, π, k, hK, -, _, hπ, -, hk, hfac⟩ := hGH F hF
  exact isSepCnwFactorizable_of_factor hasCountableNetwork_of_secondCountable
    (fun v => continuous_id.mul continuous_const) (fun u => continuous_const.mul continuous_id)
    π hπ k hk F hfac

end Groups

section Paratop

variable {G H : Type} [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]

/-- **Reznichenko's Proposition 3 / Corollary 1** for paratopological groups. If the
paratopological group `G × H` is `ℝ₃`-factorizable, every continuous real function on the product
of spaces `G × H` is separately factorizable through spaces with a countable network. -/
theorem isSepCnwFactorizable_of_isRThreeFactorizableParatop
    (hGH : IsRThreeFactorizableParatop (G × H)) {F : G × H → ℝ} (hF : Continuous F) :
    IsSepCnwFactorizable.{0, 0, 0} F := by
  obtain ⟨K, _, _, π, k, hK, -, -, _, hπ, -, hk, hfac⟩ := hGH F hF
  have hmul : Continuous fun p : K × K => p.1 * p.2 := hK
  exact isSepCnwFactorizable_of_factor hasCountableNetwork_of_secondCountable
    (fun v => hmul.comp (continuous_id.prodMk continuous_const))
    (fun u => hmul.comp (continuous_const.prodMk continuous_id)) π hπ k hk F hfac

end Paratop

/-! ### The obstruction -/

section Obstruction

/-- **Reznichenko's obstruction** for topological groups. If a continuous `F : G × H → ℝ`
restricts to a half graph `F (a i, b j) = [j < i]` along an uncountable linearly ordered index
set, then the group `G × H` is not `ℝ`-factorizable. -/
theorem not_isRFactorizableGroup_prod_of_halfGraph {G H : Type u} [Group G] [Group H]
    [TopologicalSpace G] [TopologicalSpace H] {I : Type*} [LinearOrder I] [Uncountable I]
    {F : G × H → ℝ} (hF : Continuous F) (a : I → G) (b : I → H)
    (hab : ∀ i j, F (a i, b j) = if j < i then 1 else 0) : ¬ IsRFactorizableGroup (G × H) :=
  fun hGH => not_isSepCnwFactorizable_of_halfGraph a b F hab
    (isSepCnwFactorizable_of_isRFactorizableGroup hGH hF)

/-- **Reznichenko's obstruction** for paratopological groups. If a continuous `F : G × H → ℝ`
restricts to a half graph `F (a i, b j) = [j < i]` along an uncountable linearly ordered index
set, then the paratopological group `G × H` is not `ℝ₃`-factorizable. -/
theorem not_isRThreeFactorizableParatop_prod_of_halfGraph {G H : Type} [Group G] [Group H]
    [TopologicalSpace G] [TopologicalSpace H] {I : Type*} [LinearOrder I] [Uncountable I]
    {F : G × H → ℝ} (hF : Continuous F) (a : I → G) (b : I → H)
    (hab : ∀ i j, F (a i, b j) = if j < i then 1 else 0) :
    ¬ IsRThreeFactorizableParatop (G × H) :=
  fun hGH => not_isSepCnwFactorizable_of_halfGraph a b F hab
    (isSepCnwFactorizable_of_isRThreeFactorizableParatop hGH hF)

/-- **Reznichenko's obstruction, retract form** (topological groups). Let `r₁ : G → X` and
`r₂ : H → Y` be continuous surjections (for instance retractions), and let `f : X × Y → ℝ` be
continuous and restrict to a half graph `f (a i, b j) = [j < i]` along an uncountable linearly
ordered index set. Then the group `G × H` is not `ℝ`-factorizable. -/
theorem not_isRFactorizableGroup_prod_of_surjective {G H : Type u} [Group G] [Group H]
    [TopologicalSpace G] [TopologicalSpace H] {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {r₁ : G → X} {r₂ : H → Y} (hr₁ : Continuous r₁) (hr₂ : Continuous r₂)
    (hs₁ : Surjective r₁) (hs₂ : Surjective r₂) {I : Type*} [LinearOrder I] [Uncountable I]
    {f : X × Y → ℝ} (hf : Continuous f) (a : I → X) (b : I → Y)
    (hab : ∀ i j, f (a i, b j) = if j < i then 1 else 0) : ¬ IsRFactorizableGroup (G × H) := by
  refine not_isRFactorizableGroup_prod_of_halfGraph
    (F := fun p => f (r₁ p.1, r₂ p.2)) (hf.comp (hr₁.prodMap hr₂))
    (fun i => surjInv hs₁ (a i)) (fun i => surjInv hs₂ (b i)) fun i j => ?_
  simp only [surjInv_eq hs₁, surjInv_eq hs₂, hab]

/-- **Reznichenko's obstruction, retract form** (paratopological groups). Let `r₁ : G → X` and
`r₂ : H → Y` be continuous surjections (for instance retractions), and let `f : X × Y → ℝ` be
continuous and restrict to a half graph `f (a i, b j) = [j < i]` along an uncountable linearly
ordered index set. Then the paratopological group `G × H` is not `ℝ₃`-factorizable. -/
theorem not_isRThreeFactorizableParatop_prod_of_surjective {G H : Type} [Group G] [Group H]
    [TopologicalSpace G] [TopologicalSpace H] {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {r₁ : G → X} {r₂ : H → Y} (hr₁ : Continuous r₁) (hr₂ : Continuous r₂)
    (hs₁ : Surjective r₁) (hs₂ : Surjective r₂) {I : Type*} [LinearOrder I] [Uncountable I]
    {f : X × Y → ℝ} (hf : Continuous f) (a : I → X) (b : I → Y)
    (hab : ∀ i j, f (a i, b j) = if j < i then 1 else 0) :
    ¬ IsRThreeFactorizableParatop (G × H) := by
  refine not_isRThreeFactorizableParatop_prod_of_halfGraph
    (F := fun p => f (r₁ p.1, r₂ p.2)) (hf.comp (hr₁.prodMap hr₂))
    (fun i => surjInv hs₁ (a i)) (fun i => surjInv hs₂ (b i)) fun i j => ?_
  simp only [surjInv_eq hs₁, surjInv_eq hs₂, hab]

end Obstruction

end TopologyByExample.FreeBoolean

end
end _Consolidated_003

-- Source: TbeOp1141.lean
section _Consolidated_004

/-!
# TBE-OP-1141: a non-Lindelöf `ℝ`-factorizable group of countable extent in ZFC

Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008), Open Problem
8.1.5, p. 526, asks whether there exists in ZFC a (normal) `ℝ`-factorizable topological group of
countable extent which fails to be Lindelöf. This file answers the version without normality;
TBE-OP-1522 is the normal version. The formalized statement follows the printed wording, which was
checked against the book.

For the question as printed the answer is yes, and it is elementary: any countably compact
non-compact Hausdorff group qualifies, since such a group has countable extent, is not Lindelöf,
and is `ℝ`-factorizable (countably compact groups are precompact, and precompact groups are
`ℝ`-factorizable by Corollary 8.1.17 of the book). The witness here is the Σ-product of
uncountably many copies of the two-element group, the countably supported elements of `{0, 1}^ℝ`;
its `ℝ`-factorizability follows from the countable factorization of continuous real functions
(`SigmaProduct.rFactorizableGroup`). The Remark
printed after the problem cites a normal, countably compact, hereditarily separable, non-compact
group constructed by Hajnal and Juhász under CH; the printed question does not ask for hereditary
separability.

The example and the argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.SigmaProduct
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1141

/-- The two-element discrete group. -/
abbrev Two := Multiplicative (ZMod 2)

instance : Nontrivial Two := inferInstanceAs (Nontrivial (ZMod 2))

/-- The real line is uncountable. -/
theorem not_countable_real : ¬ Countable ℝ := fun h =>
  Cardinal.not_countable_real (Set.countable_univ_iff.2 h)

/-- **TBE-OP-1141.** There is, in ZFC, an `ℝ`-factorizable Hausdorff topological group of
countable extent that is not Lindelöf: the countably supported elements of `{0, 1}^ℝ`. -/
theorem proved : RFactorizableCountableExtentNonLindelofZFC :=
  ⟨sigmaProduct ℝ Two, inferInstance, inferInstance, inferInstance, inferInstance,
    rFactorizableGroup, topExtent_le, not_lindelofSpace not_countable_real⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1141

end
end _Consolidated_004

-- Source: TbeOp1515/Tree.lean
section _Consolidated_005

/-!
# Branches and two copies of the finite nodes

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1515

open Set Filter Topology TopologicalSpace Function

noncomputable section

/-- Branches of the tree of finite sequences of natural numbers. -/
abbrev Branch := ℕ → ℕ

/-- The two copies of the finite nodes have a common set of infinite branches. -/
inductive Place
  /-- An isolated node specified by its side and finite address. -/
  | node (side : Bool) (s : List ℕ)
  /-- A branch joining the two copies of a ray. -/
  | endPt (r : Branch)

/-- The finite address through level n. -/
@[expose] def initialSegment (r : Branch) (n : ℕ) : List ℕ := List.ofFn (fun i : Fin n ↦ r i)

/-- Distinct branches eventually have different initial segments of every length. -/
theorem eventually_initialSegment_ne {r s : Branch} (h : r ≠ s) :
    ∀ᶠ n in atTop, initialSegment r n ≠ initialSegment s n := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  filter_upwards [eventually_gt_atTop i] with n hn
  intro he
  have hget := congrArg (fun l : List ℕ ↦ l[i]?) he
  exact hi (by simpa [initialSegment, List.getElem?_ofFn, hn] using hget)

/-- The first sequence stores the address. The second adds a single marker at the length of
a finite node, recording both its side and its address. -/
@[expose] def baseCode : Place → Branch × Branch
  | .endPt r => (r, fun _ ↦ 0)
  | .node side s => (fun k ↦ s[k]?.getD 0, fun k ↦
      if k = s.length then Encodable.encode (side, s) + 1 else 0)

/-- The two sequences separate base points. -/
theorem baseCode_injective : Injective baseCode := by
  rintro (⟨side, s⟩ | r) (⟨side', s'⟩ | r') h
  · have he := congrArg (fun p : Branch × Branch ↦ p.2 s.length) h
    by_cases hn : s.length = s'.length
    · have hpair : (side, s) = (side', s') :=
        Encodable.encode_injective (by simpa [baseCode, hn] using he)
      cases hpair
      rfl
    · simp only [baseCode, Encodable.encode_prod_val, ↓reduceIte, hn, Nat.add_eq_zero_iff,
        one_ne_zero, and_false] at he
  · have he := congrArg (fun p : Branch × Branch ↦ p.2 s.length) h
    simp only [baseCode, Encodable.encode_prod_val, ↓reduceIte, Nat.add_eq_zero_iff, one_ne_zero,
        and_false] at he
  · have he := congrArg (fun p : Branch × Branch ↦ p.2 s'.length) h
    simp only [baseCode, Encodable.encode_prod_val, ↓reduceIte, Nat.right_eq_add,
        Nat.add_eq_zero_iff, one_ne_zero, and_false] at he
  · exact congrArg Place.endPt (congrArg Prod.fst h)

/-- Both rays above one branch converge to its code in the ordinary metrizable product. -/
theorem baseCode_converges (r : Branch) (side : Bool) :
    Tendsto (fun n ↦ baseCode (.node side (initialSegment r n))) atTop
      (𝓝 (baseCode (.endPt r))) := by
  apply Filter.Tendsto.prodMk_nhds <;> apply tendsto_pi_nhds.mpr <;> intro k
  · apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop k] with n hn
    simp only [initialSegment, List.length_ofFn, hn, getElem?_pos, List.getElem_ofFn,
        Option.getD_some]
  · apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop k] with n hn
    simp only [initialSegment, List.length_ofFn, hn.ne, ↓reduceIte]

end

end TopologyByExample.OpenProblems.Solutions.TbeOp1515

end
end _Consolidated_005

-- Source: TbeOp1957/Orbit.lean
section _Consolidated_006

/-!
# Small translates in compact orbits

Closures of small translates are neighborhoods within a transitive compact orbit.
Pairs obtained by two small translates of a common point form relations whose
closures separate all distinct pairs in a Hausdorff action.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1957

variable {G X : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
variable [TopologicalSpace X] [MulAction G X] [ContinuousSMul G X]

/-- The image of a set of group elements acting on a point. -/
def moves (V : Set G) (x : X) : Set X := (fun g => g • x) '' V

/-- The closed relation generated by pairs obtained by two translates from the same set. -/
def moveRelation (V : Set G) (X : Type) [TopologicalSpace X] [MulAction G X] : Set (X × X) :=
  closure {p | ∃ z : X, p.1 ∈ moves V z ∧ p.2 ∈ moves V z}

omit [TopologicalSpace G] [IsTopologicalGroup G] [ContinuousSMul G X] in
/-- Two points in the closure of the same set of small translates belong to its relation. -/
theorem pair_in_relation (V : Set G) (x : X) {a b : X}
    (ha : a ∈ closure (moves V x)) (hb : b ∈ closure (moves V x)) :
    (a, b) ∈ moveRelation V X := by
  have hm : (a, b) ∈ closure (moves V x ×ˢ moves V x) := by
    rw [closure_prod_eq]
    exact ⟨ha, hb⟩
  apply closure_mono (s := moves V x ×ˢ moves V x) _ hm
  exact fun _ h => ⟨x, h.1, h.2⟩

/-- Every distinct pair is outside the closed relation of some identity neighborhood. -/
theorem separate_pair [T2Space X] {x y : X} (hne : x ≠ y) :
    ∃ N ∈ 𝓝 (1 : G), ∀ V ⊆ N, (x, y) ∉ moveRelation V X := by
  obtain ⟨A, B, hA, hB, hx, hy, hd⟩ := t2_separation hne
  have ht : Continuous (fun z : G × X => z.1⁻¹ • z.2) := continuous_fst.inv.smul continuous_snd
  obtain ⟨P, U, hP, h1P, hU, hxU, hPU⟩ := mem_nhds_prod_iff'.mp
    (ht.continuousAt (x := (1, x)) (by simpa only [inv_one, one_smul] using hA.mem_nhds hx))
  obtain ⟨Q, W, hQ, h1Q, hW, hyW, hQW⟩ := mem_nhds_prod_iff'.mp
    (ht.continuousAt (x := (1, y)) (by simpa only [inv_one, one_smul] using hB.mem_nhds hy))
  refine ⟨P ∩ Q, (hP.inter hQ).mem_nhds ⟨h1P, h1Q⟩, fun V hV hc => ?_⟩
  obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, z, ⟨g, hg, rfl⟩, h, hh, rfl⟩ :=
    mem_closure_iff.mp hc (U ×ˢ W) (hU.prod hW) ⟨hxU, hyW⟩
  have hzA : z ∈ A := by simpa using hPU (a := (g, g • z)) ⟨(hV hg).1, ha⟩
  have hzB : z ∈ B := by simpa using hQW (a := (h, h • z)) ⟨(hV hh).2, hb⟩
  exact Set.disjoint_left.mp hd hzA hzB

/-- The closure of every move-neighborhood is a neighborhood in a compact transitive space. -/
theorem orbit_nhds [SecondCountableTopology G] [CompactSpace X] [T2Space X]
    [MulAction.IsPretransitive G X] (x : X) {V : Set G} (hv : V ∈ 𝓝 (1 : G)) :
    closure (moves V x) ∈ 𝓝 x := by
  classical
  have ht : Continuous (fun p : G × G => p.1⁻¹ * p.2) := continuous_fst.inv.mul continuous_snd
  obtain ⟨A, B, hA, h1A, hB, h1B, hAB⟩ := mem_nhds_prod_iff'.mp
    (ht.continuousAt (x := (1, 1)) (by simpa only [inv_one, mul_one] using hv))
  let W := A ∩ B
  have hW : IsOpen W := hA.inter hB
  have h1W : (1 : G) ∈ W := ⟨h1A, h1B⟩
  obtain ⟨D, hD, hdense⟩ := exists_countable_dense G
  have := hD.to_subtype
  let C := closure (moves W x)
  let E (d : D) := (fun z : X => d.val⁻¹ • z) ⁻¹' C
  have he (d : D) : IsClosed (E d) :=
    isClosed_closure.preimage (continuous_const_smul _)
  have hcov : ⋃ d, E d = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨g, rfl⟩ := MulAction.exists_smul_eq G x y
    let U := (fun a : G => a⁻¹ * g) ⁻¹' W
    have ho : IsOpen U := hW.preimage (continuous_inv.mul continuous_const)
    have hgu : g ∈ U := by simpa [U] using h1W
    obtain ⟨d, hd, hdu⟩ := hdense.exists_mem_open ho ⟨g, hgu⟩
    refine mem_iUnion.mpr ⟨⟨d, hd⟩, subset_closure ⟨d⁻¹ * g, hdu, ?_⟩⟩
    exact mul_smul _ _ _
  have : Nonempty X := ⟨x⟩
  obtain ⟨d, z, hz⟩ := nonempty_interior_of_iUnion_of_closed he hcov
  have hz' : d.val⁻¹ • z ∈ interior C := by
    apply mem_interior_iff_mem_nhds.mpr
    change C ∈ 𝓝 ((Homeomorph.smul d.val⁻¹ : X ≃ₜ X) z)
    rw [← (Homeomorph.smul d.val⁻¹ : X ≃ₜ X).map_nhds_eq z]
    exact mem_interior_iff_mem_nhds.mp hz
  obtain ⟨_, hi, a, ha, rfl⟩ := mem_closure_iff.mp (interior_subset hz') (interior C)
    isOpen_interior hz'
  have hopen : IsOpen ((fun w : X => a • w) ⁻¹' interior C) :=
    isOpen_interior.preimage (continuous_const_smul _)
  apply mem_of_superset (hopen.mem_nhds hi)
  intro y hy
  have hcl : C ⊆ (fun w : X => a⁻¹ • w) ⁻¹' closure (moves V x) := by
    apply closure_minimal _ (isClosed_closure.preimage (continuous_const_smul _))
    rintro _ ⟨b, hb, rfl⟩
    exact subset_closure ⟨a⁻¹ * b, hAB (a := (a, b)) ⟨ha.1, hb.2⟩, mul_smul _ _ _⟩
  simpa only [mem_preimage, inv_smul_smul] using hcl (interior_subset hy)

/-- In an equivariant Hausdorff factor, the image of a small move-closure contains
a neighborhood relative to the compact orbit. -/
theorem factor_window [SecondCountableTopology G] [CompactSpace X] [T2Space X]
    {Y : Type} [TopologicalSpace Y] [T2Space Y] {f : X → Y} (hf : Continuous f)
    (hinv : ∀ g : G, ∀ a b, f a = f b → f (g • a) = f (g • b))
    (x : X) (hc : IsClosed (MulAction.orbit G x)) {V : Set G} (hv : V ∈ 𝓝 (1 : G)) :
    ∃ W ∈ 𝓝 (f x), ∀ a ∈ MulAction.orbit G x, f a ∈ W → f a ∈ f '' closure (moves V x) := by
  let K := MulAction.orbit G x
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc.isCompact
  have : ContinuousSMul G K := by
    constructor
    apply Continuous.subtype_mk
    exact continuous_fst.smul (continuous_subtypeVal.comp continuous_snd)
  let F (z : K) := f z.val
  have hF : Continuous F := hf.comp continuous_subtypeVal
  let S := f '' closure (moves V x)
  have hS : IsClosed S := (isClosed_closure.isCompact.image hf).isClosed
  have hloc (z : K) (hz : F z = f x) : ∀ᶠ w in 𝓝 z, F w ∈ S := by
    apply mem_of_superset (orbit_nhds z hv)
    apply closure_minimal _ (hS.preimage hF)
    rintro _ ⟨g, hg, rfl⟩
    exact ⟨g • x, subset_closure ⟨g, hg, rfl⟩, (hinv g z.val x hz).symm⟩
  have hh := hF.isClosedMap.eventually_nhds_fiber (p := fun z => F z ∈ S) (f x) hloc
  exact ⟨_, hh, fun a ha h => h ⟨a, ha⟩ rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1957

end
end _Consolidated_006

-- Source: TbeOp2810/LeftSeparated.lean
section _Consolidated_007

/-!
# Left-separation from finitely supported coordinates

Let `X` be a topological space and `h : X → (X → Circle)` an injective map such that each
coordinate `x ↦ h x i` is continuous, each `h x` differs from `1` at only finitely many
coordinates, and all values of `h` lie in a fixed countable subset `D` of the circle. Then `X` is
left-separated: it carries a well-order whose initial segments `{y | y < x}` are closed.

Write `S(x)` for the finite support of `h x`. For a fixed finite set `S`, the points with
`S(x) = S` are determined by the restriction of `h x` to `S`, so there are countably many of them;
number them injectively by natural numbers `e(x)`. Order `X` lexicographically by the size of
`S(x)`, then by `S(x)` in a fixed well-order of the finite subsets, then by `e(x)`. Given `z`, the
set of `y` with `h y i ≠ 1` for every `i ∈ S(z)` and differing from the finitely many `w` with
`S(w) = S(z)` and `e(w) < e(z)` is an open neighbourhood of `z` contained in `{y | z ≤ y}`. Hence
every final segment `{y | x ≤ y}` is open.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) for Open
Problem 9.9.4 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008),
whose text was not consulted, and checked by the agents and by Lean. Not claimed as new; not
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Function Set
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2810.LeftSeparated

/-- A space admitting an injective map into `X → Circle` with continuous coordinates, finite
supports and values in a countable set is left-separated. -/
theorem isLeftSeparated_of_finite_support {X : Type*} [TopologicalSpace X] (h : X → X → Circle)
    (hinj : Injective h) (D : Set Circle) (hD : D.Countable) (hfin : ∀ x, {i | h x i ≠ 1}.Finite)
    (hval : ∀ x i, h x i ∈ D) (hcont : ∀ i, Continuous fun x => h x i) : IsLeftSeparated X := by
  classical
  set S : X → Finset X := fun x => (hfin x).toFinset with hS_def
  have hS : ∀ x i, i ∈ S x ↔ h x i ≠ 1 := fun x i => (hfin x).mem_toFinset
  -- Each fibre of `S` is countable.
  have hfib : ∀ T : Finset X, {x | S x = T}.Countable := by
    intro T
    refine MapsTo.countable_of_injOn (f := fun x (i : T) => h x i)
      (t := {g : T → Circle | ∀ i, g i ∈ D}) (fun x _ i => hval x i) ?_
      (countable_pi fun _ => hD)
    intro x hx y hy hxy
    apply hinj
    funext i
    by_cases hi : i ∈ T
    · exact congrFun hxy ⟨i, hi⟩
    · have hx' : h x i = 1 := by
        by_contra hne
        exact hi (hx ▸ (hS x i).2 hne)
      have hy' : h y i = 1 := by
        by_contra hne
        exact hi (hy ▸ (hS y i).2 hne)
      rw [hx', hy']
  choose E hE using fun T => countable_iff_exists_injOn.1 (hfib T)
  set e : X → ℕ := fun x => E (S x) x with he_def
  have he : ∀ x y, S x = S y → e x = e y → x = y := by
    intro x y hxy hexy
    refine hE (S x) rfl hxy.symm ?_
    simp only [he_def] at hexy
    rw [hxy] at hexy ⊢
    exact hexy
  set key : X → ℕ ×ₗ (Cardinal ×ₗ ℕ) :=
    fun x => toLex ((S x).card, toLex (embeddingToCardinal (S x), e x)) with hkey_def
  have hkey : Injective key := by
    intro x y hxy
    simp only [hkey_def, toLex_inj, Prod.mk.injEq] at hxy
    have hSxy := embeddingToCardinal.injective hxy.2.1
    exact he x y hSxy hxy.2.2
  let ord : LinearOrder X := LinearOrder.lift' key hkey
  have hle : ∀ a b : X, a ≤ b ↔ key a ≤ key b := fun _ _ => Iff.rfl
  have hwf : WellFoundedLT X := InvImage.wf key wellFounded_lt
  have hne : ∀ w : X, IsOpen {y | y ≠ w} := by
    intro w
    have : {y | y ≠ w} = ⋃ i, {y | h y i ≠ h w i} := by
      ext y
      simp only [mem_ofPred_eq, mem_iUnion, ← hinj.ne_iff, Function.ne_iff]
    rw [this]
    exact isOpen_iUnion fun i => isOpen_ne_fun (hcont i) continuous_const
  refine ⟨ord, hwf, fun x => ?_⟩
  rw [← isOpen_compl_iff]
  refine isOpen_iff_forall_mem_open.2 fun z hz => ?_
  simp only [mem_compl_iff, mem_ofPred_eq, not_lt] at hz
  set P : Set X := {w | S w = S z ∧ e w < e z} with hP_def
  have hPfin : P.Finite := by
    refine Set.Finite.of_finite_image (f := e) ((Set.finite_Iio (e z)).subset ?_) ?_
    · rintro _ ⟨w, hw, rfl⟩
      exact hw.2
    · intro a ha b hb hab
      exact he a b (ha.1.trans hb.1.symm) hab
  refine ⟨{y | ∀ i ∈ S z, h y i ≠ 1} ∩ {y | ∀ w ∈ P, y ≠ w}, ?_, ?_, ?_⟩
  · rintro y ⟨hy1, hy2⟩
    simp only [mem_compl_iff, mem_ofPred_eq, not_lt]
    refine hz.trans ?_
    have hsub : S z ⊆ S y := fun i hi => (hS y i).2 (hy1 i hi)
    rw [hle]
    rcases lt_or_eq_of_le (Finset.card_le_card hsub) with hcard | hcard
    · exact le_of_lt (Prod.Lex.toLex_lt_toLex.2 (Or.inl hcard))
    · have hSeq : S z = S y := Finset.eq_of_subset_of_card_le hsub hcard.ge
      have hezy : e z ≤ e y := by
        by_contra hlt'
        exact hy2 y ⟨hSeq.symm, lt_of_not_ge hlt'⟩ rfl
      simp only [hkey_def, hSeq]
      exact Prod.Lex.toLex_le_toLex.2 (Or.inr ⟨rfl, Prod.Lex.toLex_le_toLex.2 (Or.inr ⟨rfl, hezy⟩)⟩)
  · refine IsOpen.inter ?_ ?_
    · have : {y | ∀ i ∈ S z, h y i ≠ 1} = ⋂ i ∈ S z, {y | h y i ≠ 1} := by
        ext y
        simp only [ne_eq, mem_ofPred_eq, mem_iInter]
      rw [this]
      exact isOpen_biInter_finset fun i _ => isOpen_ne_fun (hcont i) continuous_const
    · have : {y | ∀ w ∈ P, y ≠ w} = ⋂ w ∈ P, {y | y ≠ w} := by
        ext y
        simp only [ne_eq, mem_ofPred_eq, mem_iInter]
      rw [this]
      exact hPfin.isOpen_biInter fun w _ => hne w
  · refine ⟨fun i hi => (hS z i).1 hi, fun w hw hzw => ?_⟩
    rw [← hzw] at hw
    exact lt_irrefl _ hw.2

end TopologyByExample.OpenProblems.Solutions.TbeOp2810.LeftSeparated

end
end _Consolidated_007

-- Source: TbeOp2816/Quotient.lean
section _Consolidated_008

/-!
# Factorizations descend along open quotient homomorphisms

Let `q : G →* H` be a continuous open surjective homomorphism of topological groups, and let
`f : H → ℝ` be continuous. Suppose `f ∘ q = v ∘ π` for a continuous surjective homomorphism
`π : G →* K` onto a metrizable Hausdorff group `K` and a continuous `v : K → ℝ`. With
`C` the closure of `π (ker q)` (a closed normal subgroup of `K`), `v` is constant on the cosets
of `C`, so it descends to `K ⧸ C`; `π` descends to a continuous surjective homomorphism
`H →* K ⧸ C` through which `f` factors; and `K ⧸ C` is a first-countable Hausdorff group, hence
metrizable (Birkhoff–Kakutani).

## Main results

* `metrizableSpace_of_firstCountable`: Birkhoff–Kakutani (the same short argument through the
  right uniformity is used elsewhere in this library, e.g. `metrizableSpace_of_group_ops` in
  `TopologyByExample.OpenProblems.Solutions.TbeOp1491`, stated there for bare group operations).
* `closedImageKer`: the closed normal subgroup `C` above.
* `exists_factor_quotient`: the factorization of `f` through `K ⧸ C`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2816

open Function Topology TopologicalSpace

/-- Birkhoff–Kakutani: a first-countable Hausdorff topological group is metrizable. -/
theorem metrizableSpace_of_firstCountable (K : Type*) [Group K] [TopologicalSpace K]
    [IsTopologicalGroup K] [FirstCountableTopology K] [T2Space K] : MetrizableSpace K := by
  let := IsTopologicalGroup.rightUniformSpace K
  have : (uniformity K).IsCountablyGenerated := Filter.comap.isCountablyGenerated _ _
  exact UniformSpace.metrizableSpace

variable {G H K : Type*} [Group G] [Group H] [Group K] [TopologicalSpace K] [IsTopologicalGroup K]

/-- The closure of the image of `ker q` under `π`. -/
def closedImageKer (q : G →* H) (π : G →* K) : Subgroup K :=
  (q.ker.map π).topologicalClosure

/-- `closedImageKer q π` is closed. -/
theorem isClosed_closedImageKer (q : G →* H) (π : G →* K) :
    IsClosed (closedImageKer q π : Set K) :=
  Subgroup.isClosed_topologicalClosure _

/-- `closedImageKer q π` is normal when `π` is surjective. -/
theorem normal_closedImageKer (q : G →* H) {π : G →* K}
    (hπ : Surjective π) : (closedImageKer q π).Normal :=
  haveI := q.normal_ker.map π hπ
  Subgroup.is_normal_topologicalClosure _

/-- `π` maps the kernel of `q` into `closedImageKer q π`. -/
theorem map_mem_closedImageKer (q : G →* H) (π : G →* K) {n : G} (hn : q n = 1) :
    π n ∈ closedImageKer q π :=
  Subgroup.le_topologicalClosure _ (Subgroup.mem_map_of_mem π (q.mem_ker.2 hn))

/-- If `f ∘ q = v ∘ π`, then `v` is invariant under right translation by `closedImageKer q π`. -/
theorem apply_mul_closedImageKer (q : G →* H) {π : G →* K}
    (hπ : Surjective π) {v : K → ℝ} (hv : Continuous v) {f : H → ℝ}
    (hf : ∀ g, f (q g) = v (π g)) (k : K) {c : K} (hc : c ∈ closedImageKer q π) :
    v (k * c) = v k := by
  obtain ⟨g, rfl⟩ := hπ k
  have hS : IsClosed {c : K | v (π g * c) = v (π g)} :=
    isClosed_eq (hv.comp (continuous_const.mul continuous_id)) continuous_const
  have hsub : (q.ker.map π : Set K) ⊆ {c : K | v (π g * c) = v (π g)} := by
    rintro _ ⟨n, hn, rfl⟩
    change v (π g * π n) = v (π g)
    rw [← map_mul, ← hf, ← hf, map_mul, q.mem_ker.1 hn, mul_one]
  have hC : (closedImageKer q π : Set K) ⊆ {c : K | v (π g * c) = v (π g)} := by
    rw [closedImageKer, Subgroup.topologicalClosure_coe]
    exact closure_minimal hsub hS
  exact hC hc

/-- A factorization `f ∘ q = v ∘ π` through a metrizable group `K` yields a factorization of `f`
through the metrizable Hausdorff group `K ⧸ closedImageKer q π`. -/
theorem exists_factor_quotient {G H K : Type} [Group G] [Group H] [Group K]
    [TopologicalSpace G] [TopologicalSpace H] [TopologicalSpace K] [IsTopologicalGroup K]
    [MetrizableSpace K] (q : G →* H) (hq : Continuous q) (hqo : IsOpenMap q)
    (hqs : Surjective q) (π : G →* K) (hπ : Continuous π) (hπs : Surjective π) (v : K → ℝ)
    (hv : Continuous v) (f : H → ℝ) (hf : ∀ g, f (q g) = v (π g)) :
    ∃ (L : Type) (_ : Group L) (_ : TopologicalSpace L) (φ : H →* L) (w : L → ℝ),
      IsTopologicalGroup L ∧ T2Space L ∧ MetrizableSpace L ∧
      Continuous φ ∧ Surjective φ ∧ Continuous w ∧ ∀ x : H, f x = w (φ x) := by
  set C := closedImageKer q π
  have : C.Normal := normal_closedImageKer q hπs
  have : IsClosed (C : Set K) := isClosed_closedImageKer q π
  have : MetrizableSpace (K ⧸ C) := metrizableSpace_of_firstCountable _
  -- `v` descends to `K ⧸ C`
  let w : K ⧸ C → ℝ := Quotient.lift v fun a b hab => by
    have h : a⁻¹ * b ∈ C := QuotientGroup.leftRel_apply.1 hab
    calc v a = v (a * (a⁻¹ * b)) := (apply_mul_closedImageKer q hπs hv hf a h).symm
      _ = v b := by rw [mul_inv_cancel_left]
  have hw : Continuous w := continuous_quot_lift _ hv
  -- `π` descends to `H`
  let φ₀ : G →* K ⧸ C := (QuotientGroup.mk' C).comp π
  have hker : q.ker ≤ φ₀.ker := fun n hn => by
    rw [MonoidHom.mem_ker]
    exact (QuotientGroup.eq_one_iff _).2 (map_mem_closedImageKer q π (q.mem_ker.1 hn))
  let φ : H →* K ⧸ C := q.liftOfRightInverse (surjInv hqs) (rightInverse_surjInv hqs) ⟨φ₀, hker⟩
  have hφq : ∀ g, φ (q g) = (π g : K ⧸ C) := fun g =>
    q.liftOfRightInverse_comp_apply (surjInv hqs) (rightInverse_surjInv hqs) ⟨φ₀, hker⟩ g
  have hφ : Continuous φ := by
    refine (hqo.isQuotientMap hq hqs).continuous_iff.2 ?_
    have : (φ ∘ q) = (QuotientGroup.mk : K → K ⧸ C) ∘ π := funext hφq
    rw [this]
    exact QuotientGroup.continuous_mk.comp hπ
  refine ⟨K ⧸ C, inferInstance, inferInstance, φ, w, inferInstance, inferInstance,
    inferInstance, hφ, ?_, hw, ?_⟩
  · intro y
    obtain ⟨k, rfl⟩ := QuotientGroup.mk_surjective y
    obtain ⟨g, rfl⟩ := hπs k
    exact ⟨q g, hφq g⟩
  · intro x
    obtain ⟨g, rfl⟩ := hqs x
    rw [hφq, hf]
    rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp2816

end
end _Consolidated_008

-- Source: TbeOp2820.lean
section _Consolidated_009

/-!
# TBE-OP-2820: a subgroup of a compact group maps continuously onto `ℤ^𝔠`

Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008), Open Problem
8.4.2, p. 538, asks whether there is a continuous mapping of a subgroup of a Lindelöf `Σ`-group
onto the space `ℤ^𝔠` (with `ℤ` discrete). The problem refers to Exercise 8.4.c, which states that
`ℤ^𝔠` is not a continuous *homomorphic* image of any subgroup of a Lindelöf `Σ`-group; the
problem as printed asks for a continuous mapping only, and the formalized statement follows the
printed wording, which was checked against the book.

For the question as printed the answer is yes, by an elementary construction. Let `C = ℕ → ℤˣ`
be the compact Cantor group and `G = ℝ → C`; `G` is a compact Hausdorff group, hence a Lindelöf
`Σ`-space. Let `D ≤ C` be the subgroup of sequences that are eventually `1`, and `H ≤ G` the
subgroup of points all of whose coordinates lie in `D`. On `D` the position of the first `1` is a
locally constant function onto `ℕ`; applying it in every coordinate and composing with a bijection
`ℕ ≃ ℤ` gives a continuous surjection `H → ℤ^ℝ`. The construction was proposed by an AI model
(OpenAI's Codex, GPT-6.2 Astra) and checked by the agents and by Lean. Not claimed as new; not
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/
@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2820

/-- Sequences of signs that are eventually `1`. -/
def eventuallyOne : Subgroup (ℕ → ℤˣ) where
  carrier := {d | ∀ᶠ n in atTop, d n = 1}
  mul_mem' ha hb := (ha.and hb).mono fun n h => by simp only [Pi.mul_apply, h.1, h.2, mul_one]
  one_mem' := Eventually.of_forall fun _ => rfl
  inv_mem' ha := ha.mono fun n h => by simp only [Pi.inv_apply, h, inv_one]

/-- The subgroup of `ℝ → ℕ → ℤˣ` of points whose coordinates are all eventually `1`. -/
def coordEventuallyOne : Subgroup (ℝ → ℕ → ℤˣ) where
  carrier := {h | ∀ i, h i ∈ eventuallyOne}
  mul_mem' ha hb i := eventuallyOne.mul_mem (ha i) (hb i)
  one_mem' _ := eventuallyOne.one_mem
  inv_mem' ha i := eventuallyOne.inv_mem (ha i)

/-- An eventually-`1` sequence takes the value `1` somewhere. -/
theorem exists_eq_one {d : ℕ → ℤˣ} (hd : d ∈ eventuallyOne) : ∃ n, d n = 1 :=
  (show ∀ᶠ n in atTop, d n = 1 from hd).exists

/-- The position of the first `1` in an eventually-`1` sequence. -/
noncomputable def firstOne (d : eventuallyOne) : ℕ := Nat.find (exists_eq_one d.property)

/-- The first-`1` position depends only on the first `firstOne d + 1` coordinates. -/
theorem firstOne_eq_of_eqOn {d d' : ℕ → ℤˣ} (hd : d ∈ eventuallyOne) (hd' : d' ∈ eventuallyOne)
    (h : ∀ m ≤ firstOne ⟨d, hd⟩, d' m = d m) : firstOne ⟨d', hd'⟩ = firstOne ⟨d, hd⟩ := by
  unfold firstOne at *
  rw [Nat.find_eq_iff]
  refine ⟨(h _ le_rfl).trans (Nat.find_spec (exists_eq_one hd)), fun m hm => ?_⟩
  change ¬ d' m = 1
  rw [h m hm.le]
  exact Nat.find_min (exists_eq_one hd) hm

/-- The sign sequence with `k` initial `-1`s followed by `1`s. -/
def stair (k : ℕ) : ℕ → ℤˣ := fun m => if m < k then -1 else 1

/-- The stair sequences are eventually `1`. -/
theorem stair_mem (k : ℕ) : stair k ∈ eventuallyOne :=
  (eventually_ge_atTop k).mono fun m hm => by simp only [stair, not_lt.2 hm, ↓reduceIte]

/-- The first `1` of `stair k` is at position `k`. -/
theorem firstOne_stair (k : ℕ) : firstOne ⟨stair k, stair_mem k⟩ = k := by
  unfold firstOne
  rw [Nat.find_eq_iff]
  refine ⟨by simp only [stair, lt_self_iff_false, ↓reduceIte], fun m hm => ?_⟩
  simp only [stair, hm, ite_true]
  decide

/-- The coordinatewise first-`1` map, composed with a bijection `ℕ ≃ ℤ`. -/
noncomputable def toIntPow (h : coordEventuallyOne) : ℝ → ℤ := fun i =>
  Equiv.intEquivNat.symm (firstOne ⟨h.val i, h.property i⟩)

/-- The coordinatewise first-`1` map is continuous into `ℤ^ℝ` with `ℤ` discrete. -/
theorem continuous_toIntPow :
    letI : TopologicalSpace ℤ := ⊥
    Continuous toIntPow := by
  let _ : TopologicalSpace ℤ := ⊥
  have : DiscreteTopology ℤ := ⟨rfl⟩
  refine continuous_pi fun i => ?_
  refine (IsLocallyConstant.iff_eventually_eq _).2 (fun h => ?_) |>.continuous
  set N := firstOne ⟨h.val i, h.property i⟩
  have hopen : IsOpen {h' : coordEventuallyOne |
      ∀ m ∈ Finset.range (N + 1), h'.val i m = h.val i m} := by
    simp only [ofPred_forall]
    refine isOpen_biInter_finset fun m _ => ?_
    exact (isOpen_discrete {h.val i m}).preimage (f := fun h' : coordEventuallyOne => h'.val i m)
      ((continuous_apply m).comp ((continuous_apply i).comp continuous_subtypeVal))
  filter_upwards [hopen.mem_nhds fun m _ => rfl] with h' hh'
  exact congrArg _ (firstOne_eq_of_eqOn _ _ fun m hm => hh' m (Finset.mem_range_succ_iff.2 hm))

/-- The coordinatewise first-`1` map is onto `ℤ^ℝ`. -/
theorem surjective_toIntPow : Function.Surjective toIntPow := fun t => by
  refine ⟨⟨fun i => stair (Equiv.intEquivNat (t i)), fun i => stair_mem _⟩, funext fun i => ?_⟩
  simp only [toIntPow, firstOne_stair, Equiv.symm_apply_apply]

open TopologyByExample.OpenProblems

/-- TBE-OP-2820 (Arhangel'skii–Tkachenko 2008, Open Problem 8.4.2, as printed): the subgroup of
`ℝ → ℕ → ℤˣ` of coordinatewise eventually-`1` points maps continuously onto `ℤ^ℝ`,
and `ℝ → ℕ → ℤˣ` is a compact Hausdorff group, hence a Lindelöf `Σ`-group. -/
theorem proved :
    ArhangelskiiTkachenkoGroups2.SubgroupLindelofSigmaGroupMapsOntoIntPowContinuum := by
  refine ⟨ℝ, ℝ → ℕ → ℤˣ, inferInstance, inferInstance, coordEventuallyOne, toIntPow,
    mk_real, inferInstance, inferInstance, ⟨inferInstance, ?_⟩, continuous_toIntPow,
    surjective_toIntPow⟩
  refine ⟨ℝ → ℕ → ℤˣ, Unit, inferInstance, inferInstance, univ, fun p => p.val.1, inferInstance,
    inferInstance, inferInstance, inferInstance, isClosed_univ, by fun_prop, fun g =>
    ⟨⟨(g, ()), trivial⟩, rfl⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2820

end
end _Consolidated_009

-- Source: TbeOp3250.lean
section _Consolidated_010

/-!
# TBE-OP-3250: a paratopological group with a compact set of countable character and no perfect
map onto a metrizable space

Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008), Open Problem
6.4.8 (first part), p. 365, ask whether a paratopological group containing a nonempty compact set
of countable character must admit a perfect map onto a metrizable space. The book itself was not
consulted (apart from short search snippets, which show the same wording); the wording used is
the one quoted in M. Tkachenko, *Report on solutions to open problems from the book "Topological
groups and related structures"*, Questions Answers Gen. Topology 37 (2019), 47–64, item 37, p. 55
(read), which lists this part of the problem as open.

The Sorgenfrey line, as an additive group, answers the question as worded in the negative; for
the question as printed the answer is elementary. It is
a Tychonoff paratopological group, and the singleton `{0}` is a compact set with the countable
neighbourhood base `[0, 1/(n+1))`. A perfect map `f` from the Sorgenfrey line onto a metrizable
space `M` cannot exist: together with the continuous identity map to the real line it gives an
injective proper map into `M × ℝ`, hence a closed embedding, and the Sorgenfrey line is not
metrizable. That the Sorgenfrey line admits no perfect map onto a metrizable space is stated in
M. Patrakeev, *Metrizable images of the Sorgenfrey line*, Topology Proc. 45 (2015), 253–269,
Remark 24 (arXiv:1401.2289v2, p. 13; read), with a different proof. The use of the Sorgenfrey line
for this problem was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.SorgenfreyLine

/-- The Sorgenfrey line admits no perfect map onto a metrizable space. -/
theorem not_exists_isPerfectMap_metrizable {M : Type*} [TopologicalSpace M] [MetrizableSpace M]
    {f : ℝₗ → M} (hf : OpenProblems.IsPerfectMap f) : False := by
  obtain ⟨hc, hcl, -, hfib⟩ := hf
  have hp : IsProperMap f := isProperMap_iff_isClosedMap_and_compact_fibers.2 ⟨hc, hcl, hfib⟩
  let γ : ℝₗ → ℝₗ × ℝ := fun x => (x, toReal x)
  have hγc : Continuous γ := continuous_id.prodMk continuous_toReal
  have hγ : IsProperMap γ := isProperMap_of_comp_of_t2 hγc continuous_fst isProperMap_id
  have hg : IsProperMap (Prod.map f id ∘ γ) := (hp.prodMap isProperMap_id).comp hγ
  have hinj : Function.Injective (Prod.map f id ∘ γ) := fun x y h =>
    toReal.injective (congrArg Prod.snd h)
  have he : IsClosedEmbedding (Prod.map f id ∘ γ) :=
    .of_continuous_injective_isClosedMap hg.continuous hinj hg.isClosedMap
  exact not_metrizableSpace he.isEmbedding.metrizableSpace

end TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3250

open TopologyByExample.OpenProblems TopologyByExample.SorgenfreyLine

/-- TBE-OP-3250 (Arhangel'skii–Tkachenko 2008, Open Problem 6.4.8, first part): the multiplicative
copy of the Sorgenfrey line is a Tychonoff paratopological group in which `{1}` has a countable
neighbourhood base, but it admits no perfect map onto a metrizable space. -/
theorem disproved :
    ¬ ArhangelskiiTkachenkoGroups2.ParatopologicalGroupCompactCountableCharPerfectToMetric := by
  intro h
  have hpg : IsParatopologicalGroup (Multiplicative ℝₗ) :=
    (continuous_add : Continuous fun p : ℝₗ × ℝₗ => p.1 + p.2)
  have ht : T35Space (Multiplicative ℝₗ) := inferInstanceAs (T35Space ℝₗ)
  have hK : ∃ (K : Set ℝₗ) (U : ℕ → Set ℝₗ), IsCompact K ∧ K.Nonempty ∧
      (∀ n, IsOpen (U n) ∧ K ⊆ U n) ∧ ∀ W : Set ℝₗ, IsOpen W → K ⊆ W → ∃ n, U n ⊆ W := by
    refine ⟨{0}, fun n => Ico 0 (0 + ((n + 1 : ℕ) : ℝₗ)⁻¹), isCompact_singleton,
      singleton_nonempty _, fun n => ⟨isOpen_Ico _ _, ?_⟩, fun W hW h0 => ?_⟩
    · simp only [singleton_subset_iff, mem_Ico, le_refl, true_and, zero_add]
      positivity
    · obtain ⟨n, -, hn⟩ := (nhds_basis_Ico_inv_pnat (0 : ℝₗ)).mem_iff.1
        (hW.mem_nhds (h0 rfl))
      refine ⟨(n : ℕ).pred, ?_⟩
      have : (n : ℕ).pred + 1 = n := Nat.succ_pred_eq_of_pos n.pos
      simpa only [this] using hn
  obtain ⟨M, _, f, hM, hf⟩ := h (Multiplicative ℝₗ) hpg ht hK
  exact not_exists_isPerfectMap_metrizable (M := M) (f := f) hf

end TopologyByExample.OpenProblems.Solutions.TbeOp3250

end
end _Consolidated_010

-- Source: TbeOp3567/Uniform.lean
section _Consolidated_011

/-!
# Extending maps via continuous pseudometrics

A single entourage of a uniform space can be tested by a continuous map into a metric
space. Applying this separately to each entourage converts the pseudometric extension
property to extension of maps to arbitrary complete separated uniform spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open scoped Uniformity

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3567

open ArhangelskiiTkachenkoGroups2

/-- Shrink an entourage repeatedly, leaving room for one further step at each stage. -/
theorem exists_shrinking_entourages {Y : Type} [UniformSpace Y] {V : SetRel Y Y} (hV : V ∈ 𝓤 Y) :
    ∃ U : ℕ → SetRel Y Y, U 0 = V ∧ (∀ n, U n ∈ 𝓤 Y) ∧
      ∀ n, (U (n+1)).comp (U (n+1)) ⊆ U n := by
  choose g hg using fun s : {s : SetRel Y Y // s ∈ 𝓤 Y} =>
    comp_mem_uniformity_sets s.property
  let step := fun s => (⟨g s, (hg s).1⟩ : {s : SetRel Y Y // s ∈ 𝓤 Y})
  let U (n : ℕ) := step^[n] ⟨V, hV⟩
  refine ⟨fun n => (U n).val, rfl, fun n => (U n).property, fun n => ?_⟩
  have hs : U (n+1) = step (U n) := Function.iterate_succ_apply' _ _ _
  simp only [hs]
  exact (hg (U n)).2

/-- Every entourage remains an entourage for some coarser countably based uniformity. -/
theorem exists_countably_generated_uniformity {Y : Type} [u : UniformSpace Y] {V : SetRel Y Y}
    (hv : V ∈ 𝓤 Y) :
    ∃ v : UniformSpace Y, u ≤ v ∧ V ∈ 𝓤[v] ∧ (𝓤[v]).IsCountablyGenerated := by
  obtain ⟨U, h₀, hu, hstep⟩ := exists_shrinking_entourages hv
  let T (n : ℕ) := (U n).symmetrize
  have ht : Antitone T := antitone_nat_of_succ_le fun n => SetRel.symmetrize_mono
    ((subset_comp_self_of_mem_uniformity (hu (n+1))).trans (hstep n))
  let l := ⨅ n, 𝓟 (T n)
  have hb : l.HasBasis (fun _ : ℕ => True) T := hasBasis_iInf_principal ht.directed_ge
  have hl : 𝓤 Y ≤ l := le_iInf fun n => le_principal_iff.mpr (symmetrize_mem_uniformity (hu n))
  let c := UniformSpace.Core.mk' l
    (fun _ hr _ => refl_mem_uniformity (hl hr))
    (fun _ hr => by
      obtain ⟨n, _, hn⟩ := hb.mem_iff.mp hr
      exact hb.mem_iff.mpr ⟨n, trivial, fun p hp => hn ⟨hp.2, hp.1⟩⟩)
    (fun _ hr => by
      obtain ⟨n, _, hn⟩ := hb.mem_iff.mp hr
      refine ⟨T (n+1), hb.mem_iff.mpr ⟨n+1, trivial, Subset.rfl⟩, ?_⟩
      rintro ⟨a, b⟩ ⟨c, hc, hc'⟩
      exact hn ⟨hstep n ⟨c, hc.1, hc'.1⟩, hstep n ⟨c, hc'.2, hc.2⟩⟩)
  refine ⟨UniformSpace.ofCore c, hl, hb.mem_iff.mpr ⟨0, trivial, ?_⟩, hb.isCountablyGenerated⟩
  exact SetRel.symmetrize_subset_self.trans h₀.subset

/-- A continuous map into a metric space testing one entourage. -/
theorem exists_metric_test {Y : Type} [u : UniformSpace Y] {V : SetRel Y Y} (hv : V ∈ 𝓤 Y) :
    ∃ (Z : Type) (_ : MetricSpace Z) (j : Y → Z), Continuous j ∧
      ∃ ε > 0, ∀ a b, dist (j a) (j b) < ε → (a, b) ∈ V := by
  obtain ⟨v, hle, hV, hc⟩ := exists_countably_generated_uniformity hv
  obtain ⟨d, hd⟩ := @UniformSpace.metrizable_uniformity Y v hc
  subst v
  have aux {A : Type} [PseudoMetricSpace A] {W : SetRel A A} (hw : W ∈ 𝓤 A) :
      ∃ (Z : Type) (_ : MetricSpace Z) (j : A → Z), Continuous j ∧
        ∃ ε > 0, ∀ a b, dist (j a) (j b) < ε → (a, b) ∈ W := by
    obtain ⟨ε, he, hε⟩ := Metric.mem_uniformity_dist.mp hw
    refine ⟨UniformSpace.Completion A, inferInstance, fun x => x,
      UniformSpace.Completion.continuous_coe A, ε, he, ?_⟩
    exact fun a b hab => hε (by rwa [← UniformSpace.Completion.dist_eq])
  obtain ⟨Z, z, j, hj, hε⟩ := @aux Y d V hV
  exact ⟨Z, z, j, continuous_iff_le_induced.mpr ((UniformSpace.toTopologicalSpace_mono hle).trans
    (continuous_iff_le_induced.mp hj)), hε⟩

/-- It suffices to test Cauchyness after every continuous map to a metric space. -/
theorem cauchy_by_metric {Y : Type} [UniformSpace Y] {l : Filter Y} [l.NeBot]
    (h : ∀ (Z : Type) [MetricSpace Z] (j : Y → Z), Continuous j → Cauchy (l.map j)) :
    Cauchy l := by
  refine ⟨inferInstance, fun V hv => ?_⟩
  obtain ⟨Z, _, j, hj, ε, he, hε⟩ := exists_metric_test hv
  have ht := (cauchy_map_iff.mp (h Z j hj)).2
  exact mem_of_superset (mem_map.mp (ht (Metric.dist_mem_uniformity he)))
    (fun _ hab => hε _ _ hab)

/-- Extension via the pseudometric characterization of the Dieudonné completion. -/
theorem extend_complete {G M Y : Type} [TopologicalSpace G] [TopologicalSpace M]
    [UniformSpace Y] [T2Space Y] [CompleteSpace Y]
    {e : G → M} (he : IsDieudonneCompletion G M e)
    {f : G → Y} (hf : Continuous f) :
    ∃ g : M → Y, Continuous g ∧ ∀ a, g (e a) = f a := by
  obtain ⟨_, _, he, hd, hext⟩ := he
  have di : IsDenseInducing e := ⟨he.isInducing, hd⟩
  refine ⟨di.extend f, di.continuous_extend_of_cauchy ?_, di.extend_eq hf⟩
  intro p
  let l := comap e (𝓝 p)
  have hn : l.NeBot := di.comap_nhds_neBot p
  apply cauchy_by_metric
  intro Z _ j hj
  let v := j ∘ f
  have hv : Continuous v := hj.comp hf
  obtain ⟨d, hc, hz, _, _, hd⟩ := hext (fun a b => dist (v a) (v b))
    ((hv.comp continuous_fst).dist (hv.comp continuous_snd)) (fun _ => dist_self _)
    (fun _ _ => dist_comm _ _) (fun _ _ _ => dist_triangle _ _ _)
  rw [map_map, cauchy_map_iff]
  refine ⟨inferInstance, ?_⟩
  have hp : Tendsto e l (𝓝 p) := tendsto_comap
  have ht := (hc.tendsto (p, p)).comp
    ((hp.comp (tendsto_fst (g := l))).prodMk_nhds (hp.comp (tendsto_snd (f := l))))
  intro V hV
  obtain ⟨ε, hε, hs⟩ := Metric.mem_uniformity_dist.mp hV
  change Tendsto (fun q : G × G => d (e q.1) (e q.2)) (l ×ˢ l) (𝓝 (d p p)) at ht
  simp only [hz, hd] at ht
  rw [mem_map]
  exact mem_of_superset (mem_map.mp (ht (gt_mem_nhds hε))) (fun _ h => hs h)

end TopologyByExample.OpenProblems.Solutions.TbeOp3567

end
end _Consolidated_011

-- Source: TbeOp3572/Words.lean
section _Consolidated_012

/-!
# Auxiliary lemmas for the `σ`-discreteness of free topological groups

Algebraic and topological lemmas used to show that the Markov free topological group of a
Tychonoff `σ`-discrete space is `σ`-discrete:

* `factorWord`, `eq_map_of_mk_factorWord`: if a list of factors, each trivial or a single letter
  with a sign, multiplies to a reduced word with as many letters as there are factors, then every
  factor is the corresponding letter of that word, with the corresponding sign;
* `list_prod_map_eq_of_unique`: a product in which at most one factor is nontrivial;
* `lift_surjective`: the canonical image of `X` generates the Markov free topological group;
* `exists_isolating`: disjoint open neighbourhoods of the points of a finite set, each meeting a
  given discrete set only in its point, with bump functions;
* `isSigmaDiscreteSpace_of_cover`: a cover by countably many discrete sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set FreeGroup

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3572

section Words

variable {α : Type*}

/-- The word formed by the nontrivial factors of a list of optional letters with signs. -/
def factorWord (ys : List (Option α × Bool)) : List (α × Bool) :=
  ys.filterMap fun p => p.1.map fun a => (a, p.2)

/-- The free group element of one factor: trivial for `none`, a signed letter for `some a`. -/
def factor (p : Option α × Bool) : FreeGroup α :=
  mk (p.1.toList.map fun a => (a, p.2))

/-- A factor `some a` with sign `b` is the letter `a` or its inverse. -/
theorem factor_some (a : α) (b : Bool) : factor (some a, b) = cond b (of a) (of a)⁻¹ := by
  cases b <;> simp [factor, of, inv_mk, invRev]

/-- A factor `none` is trivial. -/
theorem factor_none (b : Bool) : factor ((none : Option α), b) = 1 := by
  simp only [factor, Option.toList_none, List.map_nil, one_eq_mk]

/-- The product of the factors is the class of the word of nontrivial factors. -/
theorem prod_map_factor (ys : List (Option α × Bool)) :
    (ys.map factor).prod = mk (factorWord ys) := by
  induction ys with
  | nil => simp only [List.map_nil, List.prod_nil, one_eq_mk, factorWord, List.filterMap_nil]
  | cons p ys ih =>
    rcases p with ⟨_ | a, b⟩
    · simp only [List.map_cons, factor, Option.toList_none, List.map_nil, List.prod_cons, ih,
        factorWord, mul_mk, List.nil_append, Option.map_none, List.filterMap_cons_none]
    · simp only [List.map_cons, factor, Option.toList_some, List.map_nil, List.prod_cons, ih,
        factorWord, mul_mk, List.cons_append, List.nil_append, Option.map_some, Option.some.injEq,
        List.filterMap_cons_some]

/-- The word of nontrivial factors is no longer than the list of factors. -/
theorem length_factorWord_le (ys : List (Option α × Bool)) :
    (factorWord ys).length ≤ ys.length :=
  List.length_filterMap_le _ _

/-- If no factor is dropped, every factor is a letter of the word of nontrivial factors. -/
theorem eq_map_of_length_factorWord (ys : List (Option α × Bool))
    (h : (factorWord ys).length = ys.length) :
    ys = (factorWord ys).map fun p => (some p.1, p.2) := by
  induction ys with
  | nil => rfl
  | cons p ys ih =>
    rcases p with ⟨_ | a, b⟩
    · have := length_factorWord_le ys
      simp only [factorWord, List.filterMap_cons, Option.map_none, List.length_cons] at h this
      omega
    · simp only [factorWord, List.filterMap_cons, Option.map_some, List.length_cons,
        Nat.add_right_cancel_iff] at h ⊢
      simp only [List.map_cons, List.cons.injEq, true_and]
      exact ih h

/-- **Word lemma.** If factors, each trivial or a signed letter, multiply to a reduced word `W`
whose length is the number of factors, then each factor is the matching signed letter of `W`. -/
theorem eq_map_of_mk_factorWord [DecidableEq α] {ys : List (Option α × Bool)} {W : List (α × Bool)}
    (hW : reduce W = W) (h : mk (factorWord ys) = mk W) (hlen : ys.length = W.length) :
    ys = W.map fun p => (some p.1, p.2) := by
  have hred : Red (factorWord ys) W := by
    have := reduce.red (L := factorWord ys)
    rwa [reduce.sound h, hW] at this
  have hsub := hred.sublist
  have hle := length_factorWord_le ys
  have heq : W = factorWord ys := hsub.eq_of_length (by have := hsub.length_le; omega)
  have h2 := eq_map_of_length_factorWord ys (by rw [← heq]; omega)
  rw [h2, ← heq]

end Words

section Prod

/-- A list product in which every factor other than the one at `a` is trivial. -/
theorem list_prod_map_eq_of_forall_ne {M β : Type*} [Monoid M] (g : β → M) (a : β) :
    ∀ l : List β, l.Nodup → a ∈ l → (∀ b ∈ l, b ≠ a → g b = 1) → (l.map g).prod = g a
  | [], _, ha, _ => absurd ha List.not_mem_nil
  | b :: l, hl, ha, h => by
    rw [List.nodup_cons] at hl
    by_cases hba : b = a
    · subst hba
      have : (l.map g).prod = 1 :=
        List.prod_eq_one fun x hx => by
          obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hx
          exact h y (List.mem_cons_of_mem _ hy) fun e => hl.1 (e ▸ hy)
      simp only [List.map_cons, List.prod_cons, this, mul_one]
    · rw [List.map_cons, List.prod_cons, h b List.mem_cons_self hba, one_mul]
      exact list_prod_map_eq_of_forall_ne g a l hl.2 ((List.mem_cons.1 ha).resolve_left
        (Ne.symm hba)) fun c hc => h c (List.mem_cons_of_mem _ hc)

/-- A list product in which at most one factor is nontrivial is trivial or equals that factor. -/
theorem list_prod_map_eq_of_unique {M β : Type*} [Monoid M] (g : β → M) (l : List β)
    (hl : l.Nodup) (h : ∀ a ∈ l, ∀ b ∈ l, g a ≠ 1 → g b ≠ 1 → a = b) :
    (l.map g).prod = 1 ∨ ∃ a ∈ l, g a ≠ 1 ∧ (l.map g).prod = g a := by
  by_cases hex : ∃ a ∈ l, g a ≠ 1
  · obtain ⟨a, ha, hga⟩ := hex
    refine Or.inr ⟨a, ha, hga, list_prod_map_eq_of_forall_ne g a l hl ha fun b hb hba => ?_⟩
    by_contra hgb
    exact hba (h b hb a ha hgb hga)
  · simp only [not_exists, not_and, not_not] at hex
    exact Or.inl (List.prod_eq_one fun x hx => by
      obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hx
      exact hex y hy)

end Prod

section Generation

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-- The canonical image of `X` generates the Markov free topological group `G`: the lift of the
inclusion to the discrete free group is surjective. -/
theorem lift_surjective {X G : Type} [TopologicalSpace X] [Group G] [TopologicalSpace G]
    {ι : X → G} (h : IsMarkovFreeTopGroup X G ι) : Function.Surjective (FreeGroup.lift ι) := by
  obtain ⟨hG, hT2, hemb, hU⟩ := h
  set S : Subgroup G := Subgroup.closure (Set.range ι)
  have hS : ∀ x, ι x ∈ S := fun x => Subgroup.subset_closure ⟨x, rfl⟩
  obtain ⟨φ, ⟨hφc, hφ⟩, -⟩ := hU S inferInstance inferInstance (fun x => ⟨ι x, hS x⟩)
    (hemb.continuous.subtype_mk _)
  obtain ⟨ψ, -, huniq⟩ := hU G hG hT2 ι hemb.continuous
  have h1 : S.subtype.comp φ = ψ :=
    huniq _ ⟨continuous_subtypeVal.comp hφc, fun x => by simp [hφ]⟩
  have h2 : MonoidHom.id G = ψ := huniq _ ⟨continuous_id, fun _ => rfl⟩
  intro g
  have hg : g ∈ S := by
    have : S.subtype (φ g) = g := by
      rw [← MonoidHom.comp_apply, h1, ← h2, MonoidHom.id_apply]
    rw [← this]
    exact (φ g).property
  have hg' : g ∈ (FreeGroup.lift ι).range := by
    rw [FreeGroup.range_lift_eq_closure]
    exact hg
  exact hg'

end Generation

section Topology

variable {X : Type*} [TopologicalSpace X]

/-- A point of a discrete set has an open neighbourhood meeting the set only in that point. -/
theorem exists_isOpen_inter_subset {s : Set X} (hs : IsDiscrete s) {a : X} (ha : a ∈ s) :
    ∃ V : Set X, IsOpen V ∧ a ∈ V ∧ V ∩ s ⊆ {a} := by
  obtain ⟨V, hV, hVs⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hs a ha
  refine ⟨V, hV, ?_, hVs.subset⟩
  have : a ∈ V ∩ s := hVs ▸ rfl
  exact this.1

/-- Disjoint open neighbourhoods `O a` of the points of a finite set `A`, each meeting the
discrete set `D (c a)` only in `a`, with continuous bump functions `u a` into `[0, 1]` equal to
`1` at `a` and positive only on `O a`. -/
theorem exists_isolating [T2Space X] [CompletelyRegularSpace X] (D : ℕ → Set X)
    (hD : ∀ n, IsDiscrete (D n)) (c : X → ℕ) (hc : ∀ x, x ∈ D (c x)) (A : Finset X) :
    ∃ (O : X → Set X) (u : X → X → ℝ), (∀ a, IsOpen (O a)) ∧
      (A : Set X).PairwiseDisjoint O ∧ (∀ a ∈ A, a ∈ O a) ∧ (∀ a ∈ A, O a ∩ D (c a) ⊆ {a}) ∧
      (∀ a, Continuous (u a)) ∧ (∀ a x, 0 ≤ u a x ∧ u a x ≤ 1) ∧ (∀ a ∈ A, u a a = 1) ∧
      (∀ a x, 0 < u a x → x ∈ O a) := by
  classical
  obtain ⟨U, hU, hdisj⟩ := (A : Set X).toFinite.t2_separation
  choose V hV haV hVD using fun a => exists_isOpen_inter_subset (hD (c a)) (hc a)
  set O : X → Set X := fun a => U a ∩ V a
  have hO : ∀ a, IsOpen (O a) := fun a => (hU a).2.inter (hV a)
  have haO : ∀ a, a ∈ O a := fun a => ⟨(hU a).1, haV a⟩
  choose f hf hfa hfO using fun a =>
    CompletelyRegularSpace.completely_regular_isOpen a (O a) (hO a) (haO a)
  refine ⟨O, fun a x => if a ∈ A then 1 - (f a x : ℝ) else 0, hO,
    hdisj.mono fun a => inter_subset_left, fun a _ => haO a,
    fun a _ => (inter_subset_inter_left _ inter_subset_right).trans (hVD a), fun a => ?_,
    fun a x => ?_, fun a ha => ?_, fun a x hx => ?_⟩
  · dsimp only
    split_ifs
    · exact continuous_const.sub (continuous_subtypeVal.comp (hf a))
    · exact continuous_const
  · dsimp only
    split_ifs
    · have h0 := (f a x).property.1
      have h1 := (f a x).property.2
      constructor <;> linarith
    · simp only [Std.le_refl, zero_le_one, and_self]
  · simp only [ha, ↓reduceIte, hfa a, Icc.coe_zero, sub_zero]
  · by_contra hxO
    have : f a x = 1 := hfO a hxO
    dsimp only at hx
    split_ifs at hx
    · simp only [this, Icc.coe_one, sub_self, lt_self_iff_false] at hx
    · exact lt_irrefl _ hx

end Topology

section Cover

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-- A space covered by a family of discrete sets indexed by an encodable type is `σ`-discrete. -/
theorem isSigmaDiscreteSpace_of_cover {G : Type} [TopologicalSpace G] {β : Type*} [Encodable β]
    (E : β → Set G) (hcov : ∀ g, ∃ s, g ∈ E s) (hE : ∀ s, IsDiscrete (E s)) :
    IsSigmaDiscreteSpace G := by
  refine ⟨fun n => (Encodable.decode (α := β) n).elim ∅ E, ?_, fun n => ?_⟩
  · refine eq_univ_of_forall fun g => ?_
    obtain ⟨s, hs⟩ := hcov g
    exact mem_iUnion.2 ⟨Encodable.encode s, by simpa [Encodable.encodek] using hs⟩
  · change IsDiscrete ((Encodable.decode (α := β) n).elim ∅ E)
    generalize Encodable.decode (α := β) n = o
    rcases o with _ | s
    · exact isDiscrete_iff_forall_mem_exists_isOpen.2 (by simp)
    · exact hE s

end Cover

end TopologyByExample.OpenProblems.Solutions.TbeOp3572

end
end _Consolidated_012

-- Source: TbeOp4412.lean
section _Consolidated_013

/-!
# TBE-OP-4412: `G_δ`-dense subgroups of `ℝ`-factorizable paratopological groups

We prove
`ArhangelskiiTkachenkoGroups2.GDeltaDenseSubgroupRFactorizableParatopologicalGroupCEmbedded`
(Arhangel'skii–Tkachenko, *Topological Groups and Related Structures*, Open Problem 8.3.1): if `H`
is a `G_δ`-dense subgroup of a Tychonoff paratopological group `G` in which every continuous
real-valued function factors through a continuous homomorphism onto a Tychonoff second-countable
paratopological group, then `H` has the same factorization property if and only if `H` is
`C`-embedded in `G`.

M. Tkachenko answered the problem affirmatively in *Report on solutions to open problems from the
book "Topological groups and related structures"*, Questions Answers Gen. Topology 37 (2019)
47–64, Theorem 3.3 (with Lemmas 3.1 and 3.2), which we read in full.

## The proof

* `C`-embedded implies factorizable (Tkachenko: "standard", as in the book's Proposition 8.2.3).
  Extend `f` to `G`, factor the extension as `k ∘ π`, and corestrict `π` restricted to `H` onto the
  subgroup `π(H)` with the subspace topology. `G_δ`-density is not used.
* Factorizable implies `C`-embedded (Tkachenko, Theorem 3.3). Factor `f = h ∘ φ` with
  `φ : H → K` onto a second-countable group, and extend `φ` continuously to `G`.

For the second direction Tkachenko embeds `G` into a product of second-countable groups (via
Sánchez's embedding theorem for regular totally `ω`-narrow groups, after proving in his
Lemma 3.2 that `G` is totally `ω`-narrow) and shows that `φ` depends on countably many
coordinates (the book's Lemma 8.5.4). We follow the same idea in a reduced form, which is our own
rearrangement of his argument. The proof of his Lemma 3.2 already supplies, for each open
neighbourhood `U` of the identity of `G`, a continuous homomorphism `p : G → K_U` onto a
second-countable group and an open neighbourhood `V` of the identity of `K_U` with
`p⁻¹(V) ⊆ U` (`exists_hom_preimage_subset`). Taking a countable neighbourhood base `(Wₙ)` at the
identity of `K` and such homomorphisms `pₙ` for neighbourhoods `Uₙ` with `Uₙ ∩ H ⊆ φ⁻¹(Wₙ)`:

* the fibre `{x | ∀ n, pₙ x = pₙ g}` of each `g ∈ G` is a `G_δ`-set, so it meets `H`
  (here `G_δ`-density is used), at a point `s g`;
* `F g = φ (s g)` does not depend on the choice and extends `φ`;
* `F` is continuous at `g`, because `pₙ(g⁻¹x) ∈ Vₙ` forces `F(g)⁻¹F(x) ∈ Wₙ`.

So neither the product of the `K_U`, nor total `ω`-narrowness, nor Sánchez's theorem is needed.
The Lean statement asks for Tychonoff targets, so the Banakh–Ravsky theorem (regular
paratopological groups are Tychonoff), which Tkachenko uses to pass between `ℝ₃` and Tychonoff
targets, is not needed either.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4412

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

variable {G : Type} [Group G] [TopologicalSpace G]

/-- In a Tychonoff `ℝ`-factorizable group, every open neighbourhood `U` of the identity contains
the preimage of an open neighbourhood of the identity under a continuous homomorphism to a
second-countable `T₁` group (from the proof of Tkachenko's Lemma 3.2). -/
theorem exists_hom_preimage_subset [T35Space G] (hR : IsTychRFactorizableParatop G)
    {U : Set G} (hU : IsOpen U) (h1 : (1 : G) ∈ U) :
    ∃ (K : Type) (_ : Group K) (_ : TopologicalSpace K) (p : G →* K) (V : Set K),
      T1Space K ∧ SecondCountableTopology K ∧ Continuous p ∧ IsOpen V ∧ (1 : K) ∈ V ∧
        p ⁻¹' V ⊆ U := by
  obtain ⟨f, hf, hf1, hfU⟩ :=
    CompletelyRegularSpace.completely_regular (1 : G) Uᶜ hU.isClosed_compl (by simpa using h1)
  obtain ⟨K, _, _, π, g, _, _, _, hπ, -, hg, hfac⟩ :=
    hR (fun x => (f x : ℝ)) (continuous_subtypeVal.comp hf)
  refine ⟨K, inferInstance, inferInstance, π, g ⁻¹' Iio (1 / 2), inferInstance, inferInstance,
    hπ, isOpen_Iio.preimage hg, ?_, ?_⟩
  · have := hfac 1
    simp only [map_one, hf1, Set.Icc.coe_zero] at this
    simp only [one_div, mem_preimage, ← this, mem_Iio, inv_pos, Nat.ofNat_pos]
  · intro x hx
    by_contra hxU
    have h := hfac x
    simp only [mem_preimage, mem_Iio] at hx
    rw [← h, hfU hxU] at hx
    norm_num at hx

/-- **Tkachenko, Theorem 3.3, (1) ⇒ (2).** A `G_δ`-dense `ℝ`-factorizable subgroup of a Tychonoff
`ℝ`-factorizable paratopological group is `C`-embedded. -/
theorem isCEmbedded_of_isTychRFactorizableParatop (hG : IsParatopologicalGroup G) [T35Space G]
    (hR : IsTychRFactorizableParatop G) (H : Subgroup G) (hdense : IsGDeltaDense (H : Set G))
    (hH : IsTychRFactorizableParatop H) : IsCEmbedded (H : Set G) := by
  intro f
  obtain ⟨K, _, _, φ, h, hK, _, _, hφ, -, hh, hfac⟩ := hH f f.continuous
  -- a countable neighbourhood base at the identity of `K`
  obtain ⟨W, hW⟩ := (𝓝 (1 : K)).exists_antitone_basis
  -- neighbourhoods `Uₙ` of the identity of `G` pulling back into `φ⁻¹ Wₙ`
  have hU : ∀ n, ∃ U : Set G, IsOpen U ∧ (1 : G) ∈ U ∧
      ∀ a : H, (a : G) ∈ U → φ a ∈ W n := by
    intro n
    have hmem : φ ⁻¹' W n ∈ 𝓝 (1 : H) :=
      hφ.continuousAt.preimage_mem_nhds (by simpa only [map_one] using hW.mem n)
    rw [Topology.IsInducing.subtypeVal.nhds_eq_comap, Filter.mem_comap] at hmem
    obtain ⟨u, hu, hus⟩ := hmem
    obtain ⟨U, hUu, hUo, hU1⟩ := mem_nhds_iff.mp hu
    exact ⟨U, hUo, hU1, fun a ha => hus (hUu ha)⟩
  choose U hUo hU1 hUW using hU
  have hp : ∀ n, ∃ (L : Type) (_ : Group L) (_ : TopologicalSpace L) (p : G →* L) (V : Set L),
      T1Space L ∧ SecondCountableTopology L ∧ Continuous p ∧ IsOpen V ∧ (1 : L) ∈ V ∧
        p ⁻¹' V ⊆ U n := fun n => exists_hom_preimage_subset hR (hUo n) (hU1 n)
  choose L instG instT p V hT1 hSC hpc hVo hV1 hVU using hp
  -- key estimate
  have key : ∀ (n : ℕ) (a b : H), p n ((a : G)⁻¹ * b) ∈ V n → (φ a)⁻¹ * φ b ∈ W n := by
    intro n a b hab
    have := hUW n (a⁻¹ * b) (hVU n hab)
    simpa only [map_mul, map_inv] using this
  -- `φ` is trivial on the common kernel of the `pₙ`
  have triv : ∀ a b : H, (∀ n, p n a = p n b) → φ a = φ b := by
    intro a b hab
    have hall : ∀ n, (φ a)⁻¹ * φ b ∈ W n := fun n =>
      key n a b (by rw [map_mul, map_inv, hab n, inv_mul_cancel]; exact hV1 n)
    by_contra hne
    have hne' : (φ a)⁻¹ * φ b ≠ 1 := by
      intro h; apply hne; rw [inv_mul_eq_one] at h; exact h
    have hc : ({(φ a)⁻¹ * φ b}ᶜ : Set K) ∈ 𝓝 (1 : K) :=
      isOpen_compl_singleton.mem_nhds (by simpa [eq_comm] using hne')
    obtain ⟨n, -, hn⟩ := hW.toHasBasis.mem_iff.mp hc
    exact hn (hall n) rfl
  -- every fibre meets `H`
  have fibre : ∀ g : G, ∃ a : H, ∀ n, p n a = p n g := by
    intro g
    have hδ : IsGδ (⋂ n, p n ⁻¹' {p n g}) :=
      IsGδ.iInter fun n => (IsGδ.singleton _).preimage (hpc n)
    obtain ⟨x, hx, hxH⟩ := hdense _ hδ ⟨g, by simp⟩
    exact ⟨⟨x, hxH⟩, fun n => by simpa using mem_iInter.mp hx n⟩
  choose s hs using fibre
  set F : G → K := fun g => φ (s g) with hFdef
  have hFH : ∀ a : H, F a = φ a := fun a => triv _ _ (hs a)
  -- continuity of `F`
  have hFc : Continuous F := by
    rw [continuous_iff_continuousAt]
    intro g O hO
    have hmul : Continuous fun y : K => F g * y := hK.comp (continuous_const.prodMk continuous_id)
    have hO' : (fun y => F g * y) ⁻¹' O ∈ 𝓝 (1 : K) :=
      hmul.continuousAt.preimage_mem_nhds (by simpa only [mul_one] using hO)
    obtain ⟨n, -, hn⟩ := hW.toHasBasis.mem_iff.mp hO'
    have hcont : Continuous fun x : G => p n (g⁻¹ * x) :=
      (hpc n).comp (hG.comp (continuous_const.prodMk continuous_id))
    have hnb : (fun x : G => p n (g⁻¹ * x)) ⁻¹' V n ∈ 𝓝 g :=
      hcont.continuousAt.preimage_mem_nhds
        ((hVo n).mem_nhds (by simpa only [inv_mul_cancel, map_one] using hV1 n))
    refine Filter.mem_map.mpr (Filter.mem_of_superset hnb fun x hx => ?_)
    have hx' : p n ((s g : G)⁻¹ * s x) ∈ V n := by
      simpa only [map_mul, map_inv, hs g n, hs x n, mem_preimage] using hx
    have := hn (key n (s g) (s x) hx')
    simpa only [hFdef, mem_preimage, mul_inv_cancel_left] using this
  refine ⟨⟨fun x => h (F x), hh.comp hFc⟩, fun a => ?_⟩
  change h (F a) = f a
  rw [hFH a, hfac a]

/-- **Book, Proposition 8.2.3 pattern, (2) ⇒ (1).** A `C`-embedded subgroup of a Tychonoff
`ℝ`-factorizable paratopological group is Tychonoff `ℝ`-factorizable. -/
theorem isTychRFactorizableParatop_of_isCEmbedded (hR : IsTychRFactorizableParatop G)
    (H : Subgroup G) (hC : IsCEmbedded (H : Set G)) : IsTychRFactorizableParatop H := by
  intro f hf
  obtain ⟨g, hg⟩ := hC ⟨f, hf⟩
  obtain ⟨K, _, _, π, k, hK, _, _, hπ, -, hk, hfac⟩ := hR g g.continuous
  refine ⟨H.map π, inferInstance, inferInstance, π.subgroupMap H, fun y => k y, ?_,
    inferInstance, TopologicalSpace.Subtype.secondCountableTopology _, ?_,
    π.subgroupMap_surjective H, hk.comp continuous_subtypeVal, ?_⟩
  · exact Continuous.subtype_mk (hK.comp (continuous_subtypeVal.prodMap
      continuous_subtypeVal)) _
  · exact Continuous.subtype_mk (hπ.comp continuous_subtypeVal) _
  · intro x
    change f x = k (π x)
    rw [← hfac]
    exact (hg x).symm

/-- **TBE-OP-4412** holds: for a `G_δ`-dense subgroup `H` of a Tychonoff `ℝ`-factorizable
paratopological group, `H` is `ℝ`-factorizable if and only if it is `C`-embedded (Tkachenko,
2019, Theorem 3.3). -/
theorem proved : GDeltaDenseSubgroupRFactorizableParatopologicalGroupCEmbedded := by
  intro G _ _ H hG _ hR hdense
  exact ⟨isCEmbedded_of_isTychRFactorizableParatop hG hR H hdense,
    isTychRFactorizableParatop_of_isCEmbedded hR H⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4412

end
end _Consolidated_013

-- Source: TbeOp4413.lean
section _Consolidated_014

/-!
# TBE-OP-4413: The inverse of a bounded subset in a paratopological group need not be bounded

We disprove `ArhangelskiiTkachenkoGroups2.InverseOfBoundedSetParatopologicalGroupBounded`
(Arhangel'skii–Tkachenko, *Topological Groups and Related Structures*, 2008, Open Problem 6.10.2,
p. 406): if `B` is a functionally bounded subset of a Tychonoff paratopological group `G`, its
set of inverses `B⁻¹` need not be bounded in `G`.

## Counterexample

Take `G` to be the Sorgenfrey line `ℝₗ` under addition (which is a Tychonoff paratopological
group) and `B = {0} ∪ {1 / (n + 1) | n : ℕ}`. Because `1 / (n + 1) → 0` from the right in `ℝₗ`,
`B` is compact and hence functionally bounded. However, `-B = {0} ∪ {-1 / (n + 1) | n : ℕ}` is
unbounded: the partition of `ℝₗ` into the open sets `(-∞, -1)`, `[0, ∞)`, and
`[-1 / (n + 1), -1 / (n + 2))` (`n : ℕ`) supports a locally constant (hence continuous) function
`f : ℝₗ → ℝ` taking value `n` on `[-1 / (n + 1), -1 / (n + 2))`, so `f (-1 / (n + 1)) = n` is
unbounded on `-B`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4413

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.SorgenfreyLine
open Set Filter Topology

/-- The additive group of `ℝₗ` presented as a multiplicative `Group`. -/
@[instance_reducible]
def sorgAddGroup : Group ℝₗ :=
  (inferInstance : Group (Multiplicative ℝₗ))

lemma isParatopologicalGroup_sorg : @IsParatopologicalGroup ℝₗ sorgAddGroup _ := by
  change Continuous (fun p : ℝₗ × ℝₗ ↦ p.1 + p.2)
  exact continuous_add

/-- The convergent sequence `{0} ∪ {1 / (n + 1) | n : ℕ}` in `ℝₗ`. -/
def seqSet : Set ℝₗ :=
  {0} ∪ range (fun n : ℕ ↦ (1 : ℝₗ) / (n + 1))

lemma isCompact_seqSet : IsCompact seqSet := by
  refine isCompact_iff_finite_subcover.mpr fun {ι} U hUo hcov ↦ ?_
  have h0cov : (0 : ℝₗ) ∈ ⋃ i, U i := hcov (Or.inl rfl)
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp h0cov
  obtain ⟨y, hy0, hyU⟩ := (nhds_basis_Ico (0 : ℝₗ)).mem_iff.mp ((hUo i₀).mem_nhds hi₀)
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hy0
  have hcover_idx : ∀ k : Fin N, ∃ i : ι, (1 : ℝₗ) / (k.val + 1) ∈ U i := fun k ↦
    mem_iUnion.mp (hcov (Or.inr ⟨k.val, rfl⟩))
  choose idx hidx using hcover_idx
  classical
  refine ⟨insert i₀ (Finset.univ.image idx), fun x hx ↦ ?_⟩
  rcases hx with rfl | ⟨n, rfl⟩
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
  · by_cases hlt : n < N
    · refine mem_iUnion₂.mpr ⟨idx ⟨n, hlt⟩,
        Finset.mem_insert_of_mem (Finset.mem_image_of_mem idx (Finset.mem_univ _)), hidx ⟨n, hlt⟩⟩
    · refine mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hyU ⟨by positivity, ?_⟩⟩
      have hle : (N : ℝₗ) + 1 ≤ (n : ℝₗ) + 1 := by
        have : N + 1 ≤ n + 1 := by omega
        exact_mod_cast this
      exact lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity) hle) hN

lemma isBounded_seqSet : IsBoundedSubset seqSet := by
  intro f
  have hc : IsCompact (f '' seqSet) := isCompact_seqSet.image f.continuous
  obtain ⟨M, hM⟩ := hc.isBounded.subset_closedBall (0 : ℝ)
  refine ⟨M, fun x hx ↦ ?_⟩
  have hmem : f x ∈ Metric.closedBall (0 : ℝ) M := hM ⟨x, hx, rfl⟩
  simpa only [ge_iff_le, Metric.mem_closedBall, dist_zero_right, Real.norm_eq_abs] using hmem

/-- The `n`-th half-open interval `[-1 / (n + 1), -1 / (n + 2))` in `ℝₗ`. -/
def stepInterval (n : ℕ) : Set ℝₗ :=
  Ico (-(1 : ℝₗ) / (n + 1)) (-(1 : ℝₗ) / (n + 2))

lemma stepInterval_disjoint {m n : ℕ} (hmn : m ≠ n) :
    Disjoint (stepInterval m) (stepInterval n) := by
  wlog hlt : m < n generalizing m n
  · exact (this hmn.symm (lt_of_le_of_ne (Nat.le_of_not_lt hlt) hmn.symm)).symm
  rw [Set.disjoint_left]
  intro x hxm hxn
  have hnat : m + 2 ≤ n + 1 := by omega
  have hle : (m : ℝₗ) + 2 ≤ (n : ℝₗ) + 1 := by exact_mod_cast hnat
  have hinv : (1 : ℝₗ) / ((n : ℝₗ) + 1) ≤ (1 : ℝₗ) / ((m : ℝₗ) + 2) :=
    one_div_le_one_div_of_le (by positivity) hle
  have hneg : -(1 : ℝₗ) / ((m : ℝₗ) + 2) ≤ -(1 : ℝₗ) / ((n : ℝₗ) + 1) := by
    simpa only [neg_div, one_div, neg_le_neg_iff] using neg_le_neg hinv
  exact not_lt_of_ge (hneg.trans hxn.1) hxm.2

/-- A locally constant function on `ℝₗ` taking value `n` on `[-1 / (n + 1), -1 / (n + 2))`. -/
def witnessFun (x : ℝₗ) : ℝ := by
  classical
  exact if h : ∃ n : ℕ, x ∈ stepInterval n then (Nat.find h : ℝ) else 0

lemma witnessFun_eq_of_mem {n : ℕ} {x : ℝₗ} (hx : x ∈ stepInterval n) :
    witnessFun x = (n : ℝ) := by
  classical
  have hex : ∃ k : ℕ, x ∈ stepInterval k := ⟨n, hx⟩
  simp only [witnessFun, dite_eq_left hex]
  congr 1
  by_contra hne
  exact Set.disjoint_left.mp (stepInterval_disjoint hne) (Nat.find_spec hex) hx

lemma witnessFun_eq_zero_of_lt_neg_one {x : ℝₗ} (hx : x < (-1 : ℝₗ)) : witnessFun x = 0 := by
  classical
  have hnot : ¬ ∃ n : ℕ, x ∈ stepInterval n := by
    rintro ⟨n, hn⟩
    have h1 : (1 : ℝₗ) / ((n : ℝₗ) + 1) ≤ 1 := by
      rw [div_le_one (by positivity)]
      have : (1 : ℝₗ) ≤ (n : ℝₗ) + 1 := by
        have : 1 ≤ n + 1 := Nat.le_add_left 1 n
        exact_mod_cast this
      exact this
    have hle : (-1 : ℝₗ) ≤ -(1 : ℝₗ) / ((n : ℝₗ) + 1) := by
      simpa only [neg_div, one_div, neg_le_neg_iff] using neg_le_neg h1
    exact not_lt_of_ge (hle.trans hn.1) hx
  simp only [witnessFun, dite_eq_right hnot]

lemma witnessFun_eq_zero_of_nonneg {x : ℝₗ} (hx : (0 : ℝₗ) ≤ x) : witnessFun x = 0 := by
  classical
  have hnot : ¬ ∃ n : ℕ, x ∈ stepInterval n := by
    rintro ⟨n, hn⟩
    have hneg : -(1 : ℝₗ) / ((n : ℝₗ) + 2) < 0 := by
      have hpos : (0 : ℝₗ) < (1 : ℝₗ) / ((n : ℝₗ) + 2) := by positivity
      simpa only [neg_div, one_div, Left.neg_neg_iff, inv_pos, gt_iff_lt] using neg_lt_zero.mpr hpos
    exact not_lt_of_ge hx (lt_trans hn.2 hneg)
  simp only [witnessFun, dite_eq_right hnot]

lemma continuous_witnessFun : Continuous witnessFun := by
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hlt : x < (-1 : ℝₗ)
  · have hopen : IsOpen (Iio (-1 : ℝₗ)) :=
      SorgenfreyLine.isOpen_iff.mpr fun y hy ↦ ⟨-1, hy, fun _ hz ↦ hz.2⟩
    have heq : witnessFun =ᶠ[𝓝 x] fun _ ↦ (0 : ℝ) :=
      Filter.eventually_of_mem (hopen.mem_nhds hlt) fun y hy ↦ witnessFun_eq_zero_of_lt_neg_one hy
    exact continuousAt_const.congr heq.symm
  · by_cases hnn : (0 : ℝₗ) ≤ x
    · have heq : witnessFun =ᶠ[𝓝 x] fun _ ↦ (0 : ℝ) :=
        Filter.eventually_of_mem ((isOpen_Ici (0 : ℝₗ)).mem_nhds hnn) fun y hy ↦
          witnessFun_eq_zero_of_nonneg hy
      exact continuousAt_const.congr heq.symm
    · have hge : (-1 : ℝₗ) ≤ x := le_of_not_gt hlt
      have hneg : x < (0 : ℝₗ) := lt_of_not_ge hnn
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt (neg_pos.mpr hneg)
      have hex : ∃ n : ℕ, x < -(1 : ℝₗ) / ((n : ℝₗ) + 2) := by
        refine ⟨k, ?_⟩
        have hstep : (1 : ℝₗ) / ((k : ℝₗ) + 2) ≤ (1 : ℝₗ) / ((k : ℝₗ) + 1) := by
          refine one_div_le_one_div_of_le (by positivity) ?_
          have : k + 1 ≤ k + 2 := by omega
          exact_mod_cast this
        have hlt' : (1 : ℝₗ) / ((k : ℝₗ) + 2) < -x := lt_of_le_of_lt hstep hk
        have hlt'' : x < -((1 : ℝₗ) / ((k : ℝₗ) + 2)) := lt_neg.mp hlt'
        rwa [← neg_div] at hlt''
      classical
      let n : ℕ := Nat.find hex
      have hupper : x < -(1 : ℝₗ) / ((n : ℝₗ) + 2) := Nat.find_spec hex
      have hlower : -(1 : ℝₗ) / ((n : ℝₗ) + 1) ≤ x := by
        cases hn : n with
        | zero => simpa only [CharP.cast_eq_zero, zero_add, div_one] using hge
        | succ m =>
          have hmin := Nat.find_min hex (show m < n by omega)
          push Not at hmin
          have hcast : (m : ℝₗ) + 2 = ((m + 1 : ℕ) : ℝₗ) + 1 := by
            push_cast
            ring
          rwa [← hcast]
      have hxI : x ∈ stepInterval n := ⟨hlower, hupper⟩
      have heq : witnessFun =ᶠ[𝓝 x] fun _ ↦ (n : ℝ) :=
        Filter.eventually_of_mem ((isOpen_Ico _ _).mem_nhds hxI) fun y hy ↦
          witnessFun_eq_of_mem hy
      exact continuousAt_const.congr heq.symm

lemma not_isBounded_inv_seqSet :
    ¬ IsBoundedSubset {g : ℝₗ | @Inv.inv ℝₗ sorgAddGroup.toInv g ∈ seqSet} := by
  intro hbnd
  let f : C(ℝₗ, ℝ) := ⟨witnessFun, continuous_witnessFun⟩
  obtain ⟨M, hM⟩ := hbnd f
  obtain ⟨n, hn⟩ := exists_nat_gt M
  let x : ℝₗ := -(1 : ℝₗ) / (n + 1)
  have hxinv : @Inv.inv ℝₗ sorgAddGroup.toInv x ∈ seqSet := by
    right
    refine ⟨n, ?_⟩
    change (1 : ℝₗ) / (n + 1) = -(-(1 : ℝₗ) / (n + 1))
    simp only [one_div, neg_div, neg_neg]
  have hxI : x ∈ stepInterval n := by
    refine ⟨le_rfl, ?_⟩
    have hlt : (1 : ℝₗ) / ((n : ℝₗ) + 2) < (1 : ℝₗ) / ((n : ℝₗ) + 1) := by
      refine one_div_lt_one_div_of_lt (by positivity) ?_
      have : n + 1 < n + 2 := by omega
      exact_mod_cast this
    simpa [x, neg_div] using neg_lt_neg hlt
  have hval : f x = (n : ℝ) := witnessFun_eq_of_mem hxI
  have hle : |(n : ℝ)| ≤ M := by
    have h := hM x hxinv
    rwa [hval] at h
  rw [abs_of_nonneg (Nat.cast_nonneg n)] at hle
  linarith

/-- **TBE-OP-4413** fails: the inverse of a compact (hence bounded) subset of a Tychonoff
paratopological group need not be bounded. -/
theorem disproved :
    ¬ ArhangelskiiTkachenkoGroups2.InverseOfBoundedSetParatopologicalGroupBounded := by
  intro h
  exact not_isBounded_inv_seqSet
    (@h ℝₗ sorgAddGroup _ seqSet isParatopologicalGroup_sorg inferInstance isBounded_seqSet)

end TopologyByExample.OpenProblems.Solutions.TbeOp4413

end
end _Consolidated_014

-- Source: FreeBoolean/ObstructionRays.lean
section _Consolidated_015

/-!
# Subsets of the line with rays made open

For a subset `S` of a linearly ordered space `α` and a set `T` of points, `RaySpace S T` is `S`
with the topology generated by the subspace topology and the rays `{y ∈ S | y ≤ t}` for `t ∈ T`
(`rayTopology_eq_inf_generateFrom`). The rays are clopen. Over the reals this gives
Reznichenko's spaces `X(A]` (`LeftRays S T`, the left rays `(-∞, t]` made open, with
`T = S \ A`); over the order dual it gives `X[A)` (`RightRays S T`, the right rays `[t, ∞)` made
open).

## Main results

* `RaySpace.nhds_eq_of_mem`, `RaySpace.nhds_eq_of_notMem`: the neighbourhoods of a point.
* `RaySpace` is Hausdorff, completely regular (so Tychonoff), first countable, and separable for
  every `S` (`RaySpace.separableSpace`: the argument is that of the hereditary separability of
  the Sorgenfrey line); it is zero-dimensional when `S` has dense complement
  (`RaySpace.zeroDimensionalSpace`).
* `continuous_halfGraph`: if every common point of `S₁` and `S₂` lies in `T₁` and in `T₂`, the
  function `(x, y) ↦ [y < x]` is continuous on `LeftRays S₁ T₁ × RightRays S₂ T₂`.
* `not_isSepCnwFactorizable_halfGraph`: if moreover `S₁ ∩ S₂` is uncountable, this function is
  not separately factorizable through spaces with a countable network (Reznichenko's
  Proposition 2).
* `not_isRFactorizableGroup_prod_of_rays`, `not_isRThreeFactorizableParatop_prod_of_rays`: if
  `LeftRays S₁ T₁` and `RightRays S₂ T₂` are continuous images (for instance retracts) of groups
  `G` and `H`, then `G × H` is not `ℝ`-factorizable (as a topological group) and not
  `ℝ₃`-factorizable (as a paratopological group).

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (§3).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.FreeBoolean

universe u w

/-! ### The ray topology -/

section RayTopology

variable {α : Type*} [LinearOrder α] [TopologicalSpace α] [OrderTopology α]

/-- The topology on a subset `S` generated by the subspace topology and the rays
`{y ∈ S | y ≤ t}` for `t ∈ T`, written as the infimum of the subspace topology and the
topologies induced by the indicator functions of the rays. -/
@[instance_reducible]
def rayTopology (S T : Set α) : TopologicalSpace S :=
  instTopologicalSpaceSubtype ⊓ ⨅ t ∈ T, induced (fun x : S => decide ((x : α) ≤ t)) inferInstance

omit [OrderTopology α] in
/-- The neighbourhoods of a point in the ray topology. -/
theorem nhds_rayTopology (S T : Set α) (x : S) :
    @nhds S (rayTopology S T) x = comap Subtype.val (𝓝 x.val) ⊓
      ⨅ t ∈ T, 𝓟 {y : S | (y.val ≤ t ↔ x.val ≤ t)} := by
  rw [rayTopology, nhds_inf]
  simp_rw [nhds_iInf, nhds_induced, nhds_discrete, comap_pure]
  congr 1
  refine iInf_congr fun t => iInf_congr fun _ => ?_
  congr 1
  ext y
  simp only [mem_preimage, mem_singleton_iff, decide_eq_decide, mem_ofPred_eq]

/-- The ray topology is the topology generated by the subspace topology and the rays
`{y ∈ S | y ≤ t}`, `t ∈ T`. -/
theorem rayTopology_eq_inf_generateFrom (S T : Set α) :
    rayTopology S T = instTopologicalSpaceSubtype ⊓
      generateFrom {U | ∃ t ∈ T, U = {y : S | y.val ≤ t}} := by
  refine le_antisymm (le_inf inf_le_left (le_generateFrom ?_)) (le_inf inf_le_left ?_)
  · rintro _ ⟨t, ht, rfl⟩
    have hle : rayTopology S T ≤ induced (fun x : S => decide ((x : α) ≤ t)) inferInstance :=
      inf_le_right.trans (iInf₂_le t ht)
    refine IsOpen.mono ?_ hle
    exact isOpen_induced_iff.2 ⟨{true}, isOpen_discrete _, by ext; simp⟩
  · refine le_iInf₂ fun t ht => ?_
    let : TopologicalSpace S :=
      instTopologicalSpaceSubtype ⊓ generateFrom {U | ∃ t ∈ T, U = {y : S | y.val ≤ t}}
    refine continuous_iff_le_induced.1 (continuous_discrete_rng.2 fun b => ?_)
    cases b
    · have : (fun x : S => decide ((x : α) ≤ t)) ⁻¹' {false} = {y : S | t < y.val} := by
        ext; simp only [mem_preimage, mem_singleton_iff, decide_eq_false_iff_not, not_le,
            mem_ofPred_eq]
      rw [this]
      exact IsOpen.mono (isOpen_induced_iff.2 ⟨Ioi t, isOpen_Ioi, rfl⟩) inf_le_left
    · have : (fun x : S => decide ((x : α) ≤ t)) ⁻¹' {true} = {y : S | y.val ≤ t} := by
        ext; simp only [mem_preimage, mem_singleton_iff, decide_eq_true_eq, mem_ofPred_eq]
      rw [this]
      exact IsOpen.mono (isOpen_generateFrom_of_mem
        (g := {U | ∃ t ∈ T, U = {y : S | y.val ≤ t}}) ⟨t, ht, rfl⟩) inf_le_right

end RayTopology

/-! ### The ray space -/

section RaySpace

/-- The subset `S` of `α` with the topology generated by the subspace topology and the rays
`{y ∈ S | y ≤ t}` for `t ∈ T` (`rayTopology`). -/
@[nolint unusedArguments]
def RaySpace {α : Type*} (S _T : Set α) : Type _ := S

instance {α : Type*} [LinearOrder α] [TopologicalSpace α] (S T : Set α) :
    TopologicalSpace (RaySpace S T) :=
  rayTopology S T

namespace RaySpace

section Basic

variable {α : Type*} {S T : Set α}

/-- The point of `α` underlying a point of the ray space. -/
def val (x : RaySpace S T) : α := Subtype.val (p := (· ∈ S)) x

/-- The point of the ray space given by a point of `S`. -/
def mk (x : α) (hx : x ∈ S) : RaySpace S T := (⟨x, hx⟩ : S)

@[simp] theorem val_mk (x : α) (hx : x ∈ S) : (mk (T := T) x hx).val = x := rfl

theorem val_mem (x : RaySpace S T) : x.val ∈ S := Subtype.prop (p := (· ∈ S)) x

theorem val_injective : Injective (val : RaySpace S T → α) :=
  Subtype.val_injective (p := (· ∈ S))

@[simp] theorem mk_val (x : RaySpace S T) : mk (T := T) x.val x.val_mem = x := rfl

end Basic

variable {α : Type*} [LinearOrder α] [TopologicalSpace α] [OrderTopology α] {S T : Set α}

omit [OrderTopology α] in
theorem continuous_val : Continuous (val : RaySpace S T → α) := by
  change @Continuous S α (rayTopology S T) _ Subtype.val
  exact continuous_inf_dom_left continuous_subtypeVal

omit [OrderTopology α] in
/-- The neighbourhoods of a point of the ray space. -/
theorem nhds_eq (x : RaySpace S T) :
    𝓝 x = comap val (𝓝 x.val) ⊓ ⨅ t ∈ T, 𝓟 {y : RaySpace S T | (y.val ≤ t ↔ x.val ≤ t)} :=
  nhds_rayTopology S T x

/-- At a point of `T`, the neighbourhoods are those of the subspace topology intersected with
the ray. -/
theorem nhds_eq_of_mem {x : RaySpace S T} (hx : x.val ∈ T) :
    𝓝 x = comap val (𝓝 x.val) ⊓ 𝓟 {y : RaySpace S T | y.val ≤ x.val} := by
  rw [nhds_eq]
  refine le_antisymm (inf_le_inf_left _ ((iInf₂_le x.val hx).trans_eq (by simp))) ?_
  refine le_inf inf_le_left (le_iInf₂ fun t _ => le_principal_iff.2 ?_)
  rcases le_or_gt x.val t with hxt | htx
  · refine mem_inf_of_right fun y (hy : y.val ≤ x.val) => ?_
    simp only [mem_ofPred_eq, hxt, iff_true]
    exact hy.trans hxt
  · refine mem_inf_of_left (mem_comap.2 ⟨Ioi t, Ioi_mem_nhds htx, fun y (hy : t < y.val) => ?_⟩)
    simp only [mem_ofPred_eq, htx.not_ge, iff_false, not_le]
    exact hy

/-- Away from `T`, the neighbourhoods are those of the subspace topology. -/
theorem nhds_eq_of_notMem {x : RaySpace S T} (hx : x.val ∉ T) :
    𝓝 x = comap val (𝓝 x.val) := by
  rw [nhds_eq, inf_eq_left]
  refine le_iInf₂ fun t ht => le_principal_iff.2 ?_
  rcases lt_or_gt_of_ne (fun h : x.val = t => hx (h ▸ ht)) with hxt | htx
  · refine mem_comap.2 ⟨Iio t, Iio_mem_nhds hxt, fun y (hy : y.val < t) => ?_⟩
    simp only [mem_ofPred_eq, hxt.le, iff_true]
    exact hy.le
  · refine mem_comap.2 ⟨Ioi t, Ioi_mem_nhds htx, fun y (hy : t < y.val) => ?_⟩
    simp only [mem_ofPred_eq, htx.not_ge, iff_false, not_le]
    exact hy

/-- Every neighbourhood of `x` contains the points `y` with `y` near `x` in `α` and, when
`x ∈ T`, `y ≤ x`. -/
theorem exists_mem_nhds_subset {x : RaySpace S T} {U : Set (RaySpace S T)} (hU : U ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x.val, ∀ y : RaySpace S T, y.val ∈ V → (x.val ∈ T → y.val ≤ x.val) → y ∈ U := by
  by_cases hx : x.val ∈ T
  · rw [nhds_eq_of_mem hx, mem_inf_principal, mem_comap] at hU
    obtain ⟨V, hV, hVU⟩ := hU
    exact ⟨V, hV, fun y hy hle => hVU hy (hle hx)⟩
  · rw [nhds_eq_of_notMem hx, mem_comap] at hU
    obtain ⟨V, hV, hVU⟩ := hU
    exact ⟨V, hV, fun y hy _ => hVU hy⟩

/-- The neighbourhoods of `x` in the ray space are at least as fine as the left neighbourhoods
of `x` in `α`. -/
theorem comap_nhdsLE_le (x : RaySpace S T) : comap val (𝓝[≤] x.val) ≤ 𝓝 x := by
  intro U hU
  obtain ⟨V, hV, hVU⟩ := exists_mem_nhds_subset hU
  exact mem_comap.2 ⟨Iic x.val ∩ V, inter_mem_nhdsWithin _ hV,
    fun y hy => hVU y hy.2 fun _ => hy.1⟩

/-- The rays at points of `T` are open. -/
theorem isOpen_setOf_val_le {t : α} (ht : t ∈ T) :
    IsOpen {y : RaySpace S T | y.val ≤ t} := by
  have : IsOpen[rayTopology S T] {y : S | y.val ≤ t} := by
    rw [rayTopology_eq_inf_generateFrom]
    exact IsOpen.mono (isOpen_generateFrom_of_mem
      (g := {U | ∃ t ∈ T, U = {y : S | y.val ≤ t}}) ⟨t, ht, rfl⟩) inf_le_right
  exact this

/-- The rays are closed. -/
theorem isClosed_setOf_val_le (t : α) : IsClosed {y : RaySpace S T | y.val ≤ t} :=
  isClosed_le continuous_val continuous_const

/-- The rays at points of `T` are clopen. -/
theorem isClopen_setOf_val_le {t : α} (ht : t ∈ T) :
    IsClopen {y : RaySpace S T | y.val ≤ t} :=
  ⟨isClosed_setOf_val_le t, isOpen_setOf_val_le ht⟩

instance : T2Space (RaySpace S T) :=
  T2Space.of_injective_continuous val_injective continuous_val

instance [CompletelyRegularSpace α] : CompletelyRegularSpace (RaySpace S T) := by
  change @CompletelyRegularSpace S (instTopologicalSpaceSubtype ⊓
    ⨅ t ∈ T, induced (fun x : S => decide ((x : α) ≤ t)) inferInstance)
  rw [iInf_subtype']
  exact completelyRegularSpace_inf (completelyRegularSpace_induced inferInstance _)
    (completelyRegularSpace_iInf fun t => completelyRegularSpace_induced inferInstance _)

instance [CompletelyRegularSpace α] : T35Space (RaySpace S T) where

instance [FirstCountableTopology α] : FirstCountableTopology (RaySpace S T) := by
  refine ⟨fun x => ?_⟩
  by_cases hx : x.val ∈ T
  · rw [nhds_eq_of_mem hx]
    infer_instance
  · rw [nhds_eq_of_notMem hx]
    infer_instance

/-- **The ray space is separable**, whatever `S` and `T`: the proof is that of the hereditary
separability of the Sorgenfrey line. -/
instance separableSpace [SecondCountableTopology α] : SeparableSpace (RaySpace S T) := by
  obtain ⟨d, hdS, hdc, hd⟩ := exists_countable_subset_mem_closure_inter_Iic S
  refine ⟨⟨{y : RaySpace S T | y.val ∈ d}, hdc.preimage val_injective, fun x => ?_⟩⟩
  refine mem_closure_iff_nhds.2 fun U hU => ?_
  obtain ⟨V, hV, hVU⟩ := exists_mem_nhds_subset hU
  obtain ⟨z, hzV, hzd, hzx⟩ := mem_closure_iff_nhds.1 (hd x.val x.val_mem) V hV
  exact ⟨mk z (hdS hzd), hVU _ hzV fun _ => hzx, hzd⟩

/-- **The ray space is zero-dimensional** when `S` has dense complement. -/
theorem zeroDimensionalSpace [DenselyOrdered α] [NoMinOrder α] [NoMaxOrder α]
    (hS : Dense Sᶜ) : ZeroDimensionalSpace (RaySpace S T) := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  refine fun x => ⟨fun U => ⟨fun hU => ?_, fun ⟨W, ⟨hW, hxW⟩, hWU⟩ =>
    mem_of_superset (hW.isOpen.mem_nhds hxW) hWU⟩⟩
  obtain ⟨V, hV, hVU⟩ := exists_mem_nhds_subset hU
  obtain ⟨a, b, ⟨hax, hxb⟩, hab⟩ := mem_nhds_iff_exists_Ioo_subset.1 hV
  obtain ⟨a', ha'S, haa', ha'x⟩ := hS.exists_between hax
  obtain ⟨b', hb'S, hxb', hb'b⟩ := hS.exists_between hxb
  -- the interval `(a', b')` meets `S` in a clopen set
  have hI : IsClopen {y : RaySpace S T | a' < y.val ∧ y.val < b'} := by
    refine ⟨?_, (isOpen_lt continuous_const continuous_val).inter
      (isOpen_lt continuous_val continuous_const)⟩
    have : {y : RaySpace S T | a' < y.val ∧ y.val < b'} =
        {y : RaySpace S T | a' ≤ y.val ∧ y.val ≤ b'} := by
      ext y
      refine ⟨fun h => ⟨h.1.le, h.2.le⟩, fun h => ⟨h.1.lt_of_ne ?_, h.2.lt_of_ne ?_⟩⟩
      · rintro rfl; exact ha'S y.val_mem
      · rintro rfl; exact hb'S y.val_mem
    rw [this]
    exact (isClosed_le continuous_const continuous_val).inter
      (isClosed_le continuous_val continuous_const)
  have hsub : ∀ y : RaySpace S T, a' < y.val ∧ y.val < b' → y.val ∈ V := fun y hy =>
    hab ⟨haa'.trans hy.1, hy.2.trans hb'b⟩
  by_cases hx : x.val ∈ T
  · refine ⟨{y | a' < y.val ∧ y.val < b'} ∩ {y | y.val ≤ x.val},
      ⟨hI.inter (isClopen_setOf_val_le hx), ⟨ha'x, hxb'⟩, le_rfl⟩, fun y hy => ?_⟩
    exact hVU y (hsub y hy.1) fun _ => hy.2
  · exact ⟨{y | a' < y.val ∧ y.val < b'}, ⟨hI, ha'x, hxb'⟩,
      fun y hy => hVU y (hsub y hy) fun h => absurd h hx⟩

end RaySpace

end RaySpace

/-! ### Left and right rays over the reals -/

section Reals

/-- A subset `S` of `ℝ` with the Euclidean topology and the left rays `(-∞, t] ∩ S`, `t ∈ T`,
made open. Reznichenko's space `X(A]` is `LeftRays X (X \ A)`. -/
abbrev LeftRays (S T : Set ℝ) : Type := RaySpace S T

/-- A subset `S` of `ℝ` with the Euclidean topology and the right rays `[t, ∞) ∩ S`, `t ∈ T`,
made open: the ray space of `S` in the order dual of `ℝ`. Reznichenko's space `X[A)` is
`RightRays X (X \ A)`. -/
abbrev RightRays (S T : Set ℝ) : Type :=
  RaySpace (α := ℝᵒᵈ) (OrderDual.ofDual ⁻¹' S) (OrderDual.ofDual ⁻¹' T)

variable {S T S₁ T₁ S₂ T₂ : Set ℝ}

/-- The real number underlying a point of `RightRays S T`. -/
def RightRays.toReal (y : RightRays S T) : ℝ := OrderDual.ofDual y.val

/-- The point of `RightRays S T` given by a point of `S`. -/
def RightRays.mk (x : ℝ) (hx : x ∈ S) : RightRays S T := RaySpace.mk (OrderDual.toDual x) hx

@[simp] theorem RightRays.toReal_mk (x : ℝ) (hx : x ∈ S) :
    (RightRays.mk (T := T) x hx).toReal = x := rfl

theorem RightRays.toReal_mem (y : RightRays S T) : y.toReal ∈ S := y.val_mem

theorem RightRays.continuous_toReal : Continuous (RightRays.toReal : RightRays S T → ℝ) :=
  continuous_ofDual.comp RaySpace.continuous_val

/-- The right rays at points of `T` are open in `RightRays S T`. -/
theorem RightRays.isOpen_setOf_le_toReal {t : ℝ} (ht : t ∈ T) :
    IsOpen {y : RightRays S T | t ≤ y.toReal} :=
  RaySpace.isOpen_setOf_val_le (t := OrderDual.toDual t) ht

/-- Reznichenko's function on `LeftRays S₁ T₁ × RightRays S₂ T₂`: `(x, y) ↦ 1` if `y < x` and
`0` otherwise. -/
noncomputable def halfGraph (S₁ T₁ S₂ T₂ : Set ℝ) (p : LeftRays S₁ T₁ × RightRays S₂ T₂) : ℝ :=
  if p.2.toReal < p.1.val then 1 else 0

theorem halfGraph_mk (x y : ℝ) (hx : x ∈ S₁) (hy : y ∈ S₂) :
    halfGraph S₁ T₁ S₂ T₂ (RaySpace.mk x hx, RightRays.mk y hy) = if y < x then 1 else 0 :=
  rfl

/-- **Reznichenko's function is continuous** when every common point of `S₁` and `S₂` is a point
of `T₁` and of `T₂`: at a diagonal point `(c, c)`, the neighbourhood `(-∞, c] × [c, ∞)` lies in
the zero set. -/
theorem continuous_halfGraph (h : ∀ c ∈ S₁ ∩ S₂, c ∈ T₁ ∧ c ∈ T₂) :
    Continuous (halfGraph S₁ T₁ S₂ T₂) := by
  have hc₁ : Continuous fun p : LeftRays S₁ T₁ × RightRays S₂ T₂ => p.1.val :=
    RaySpace.continuous_val.comp continuous_fst
  have hc₂ : Continuous fun p : LeftRays S₁ T₁ × RightRays S₂ T₂ => p.2.toReal :=
    RightRays.continuous_toReal.comp continuous_snd
  have hP : IsClopen {p : LeftRays S₁ T₁ × RightRays S₂ T₂ | p.2.toReal < p.1.val} := by
    refine ⟨isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun p hp => ?_), isOpen_lt hc₂ hc₁⟩
    simp only [mem_compl_iff, mem_ofPred_eq, not_lt] at hp
    rcases hp.lt_or_eq with hlt | heq
    · exact mem_of_superset ((isOpen_lt hc₁ hc₂).mem_nhds hlt) fun q hq =>
        not_lt.2 (le_of_lt hq)
    · have hc : p.1.val ∈ S₁ ∩ S₂ := ⟨p.1.val_mem, by rw [heq]; exact p.2.toReal_mem⟩
      obtain ⟨h₁, h₂⟩ := h _ hc
      refine mem_of_superset (prod_mem_nhds ((RaySpace.isOpen_setOf_val_le h₁).mem_nhds le_rfl)
        ((RightRays.isOpen_setOf_le_toReal h₂).mem_nhds heq.le)) ?_
      rintro q ⟨hq₁, hq₂⟩
      exact not_lt.2 ((show q.1.val ≤ p.1.val from hq₁).trans hq₂)
  unfold halfGraph
  exact continuous_if (by simp [hP.frontier_eq]) continuousOn_const continuousOn_const

/-- Along the common points of `S₁` and `S₂`, Reznichenko's function is a half graph. -/
theorem halfGraph_mk_mk (i j : ↥(S₁ ∩ S₂)) :
    halfGraph S₁ T₁ S₂ T₂ (RaySpace.mk i.val i.property.1, RightRays.mk j.val j.property.2) =
      if j < i then 1 else 0 :=
  if_congr Iff.rfl rfl rfl

/-- **Reznichenko's Proposition 2.** If `S₁ ∩ S₂` is uncountable, Reznichenko's function is not
separately factorizable through spaces with a countable network. -/
theorem not_isSepCnwFactorizable_halfGraph (hS : ¬ (S₁ ∩ S₂).Countable) :
    ¬ IsSepCnwFactorizable.{0, 0, w} (halfGraph S₁ T₁ S₂ T₂) := by
  have : Uncountable ↥(S₁ ∩ S₂) := ⟨fun h => hS (countable_coe_iff.1 h)⟩
  exact not_isSepCnwFactorizable_of_halfGraph (fun i : ↥(S₁ ∩ S₂) => RaySpace.mk i.val i.property.1)
    (fun i => RightRays.mk i.val i.property.2) _ halfGraph_mk_mk

/-- **Reznichenko's obstruction for ray spaces** (topological groups). If `LeftRays S₁ T₁` and
`RightRays S₂ T₂` are continuous images (for instance retracts) of groups `G` and `H`, the set
`S₁ ∩ S₂` is uncountable, and each of its points lies in `T₁` and in `T₂`, then the group `G × H`
is not `ℝ`-factorizable. -/
theorem not_isRFactorizableGroup_prod_of_rays {G H : Type u} [Group G] [Group H]
    [TopologicalSpace G] [TopologicalSpace H] {r₁ : G → LeftRays S₁ T₁} {r₂ : H → RightRays S₂ T₂}
    (hr₁ : Continuous r₁) (hr₂ : Continuous r₂) (hs₁ : Surjective r₁) (hs₂ : Surjective r₂)
    (hS : ¬ (S₁ ∩ S₂).Countable) (hT : ∀ c ∈ S₁ ∩ S₂, c ∈ T₁ ∧ c ∈ T₂) :
    ¬ IsRFactorizableGroup (G × H) := by
  have : Uncountable ↥(S₁ ∩ S₂) := ⟨fun h => hS (countable_coe_iff.1 h)⟩
  exact not_isRFactorizableGroup_prod_of_surjective hr₁ hr₂ hs₁ hs₂ (continuous_halfGraph hT)
    (fun i : ↥(S₁ ∩ S₂) => RaySpace.mk i.val i.property.1)
    (fun i => RightRays.mk i.val i.property.2) halfGraph_mk_mk

/-- **Reznichenko's obstruction for ray spaces** (paratopological groups). If `LeftRays S₁ T₁`
and `RightRays S₂ T₂` are continuous images (for instance retracts) of groups `G` and `H`, the
set `S₁ ∩ S₂` is uncountable, and each of its points lies in `T₁` and in `T₂`, then the
paratopological group `G × H` is not `ℝ₃`-factorizable. -/
theorem not_isRThreeFactorizableParatop_prod_of_rays {G H : Type} [Group G] [Group H]
    [TopologicalSpace G] [TopologicalSpace H] {r₁ : G → LeftRays S₁ T₁} {r₂ : H → RightRays S₂ T₂}
    (hr₁ : Continuous r₁) (hr₂ : Continuous r₂) (hs₁ : Surjective r₁) (hs₂ : Surjective r₂)
    (hS : ¬ (S₁ ∩ S₂).Countable) (hT : ∀ c ∈ S₁ ∩ S₂, c ∈ T₁ ∧ c ∈ T₂) :
    ¬ IsRThreeFactorizableParatop (G × H) := by
  have : Uncountable ↥(S₁ ∩ S₂) := ⟨fun h => hS (countable_coe_iff.1 h)⟩
  exact not_isRThreeFactorizableParatop_prod_of_surjective hr₁ hr₂ hs₁ hs₂
    (continuous_halfGraph hT) (fun i : ↥(S₁ ∩ S₂) => RaySpace.mk i.val i.property.1)
    (fun i => RightRays.mk i.val i.property.2) halfGraph_mk_mk

end Reals

end TopologyByExample.FreeBoolean

end
end _Consolidated_015

-- Source: FreeGroups/FreeParatopCompact.lean
section _Consolidated_016

/-!
# Free Tychonoff paratopological groups over `αD` are not `σ`-bounded

Let `D` be an uncountable discrete space and `αD = D ∪ {∞}` its one-point compactification, a
compact Hausdorff zero-dimensional space. Let `G` be any group satisfying the universal property
of the free Tychonoff paratopological group over `αD` (`IsFreeTychParatopGroup`), with generator
map `ι`. We show:

* `FreeParatopCompact.not_isBoundedSubset_range_inv`: the set `ι(αD)⁻¹` of inverses of the
  generators is not bounded in `G` (some continuous real function is unbounded on it);
* `FreeParatopCompact.not_isSigmaBoundedSpace`: `G` is not a countable union of bounded sets; in
  particular `G` is neither `σ`-compact nor a `k_ω`-space.

Proof: map `d ↦ e d`, `∞ ↦ 0` into the cone group `ℤ^(D)` of `ConeGroup`, a Tychonoff
paratopological group. By the universal property this extends to a continuous homomorphism `φ`
on `G`, and `φ` sends `(ι d)⁻¹` to `-e d`. Continuous homomorphic images of bounded sets are
bounded, and a bounded subset of the cone group contains only finitely many points `-e d`
(`ConeGroup.finite_of_bounded`); as `D` is uncountable, the conclusions follow.

That the free Tychonoff paratopological group of a compact space need not be `σ`-compact or
`σ`-bounded is due to F. Lin, C. Liu, S. Lin and Ş. Cobzaş (Topology Appl. 183 (2015), Example
6.12, with an uncountable compact metrizable space), as recorded in M. Tkachenko's report
(Questions Answers Gen. Topology 37 (2019), items 44–46). The choice of `αD` and the cone-group
argument are our own and are not taken from that paper.

We also show that `αD` is zero-dimensional (`FreeParatopCompact.zeroDimensionalSpace_onePoint`),
so that the free Tychonoff paratopological group over it exists with `ι` an embedding.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Filter
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.FreeParatopCompact

variable {D : Type} [TopologicalSpace D] [DiscreteTopology D]

/-- The one-point compactification of a discrete space is zero-dimensional. -/
theorem zeroDimensionalSpace_onePoint : ZeroDimensionalSpace (OnePoint D) := by
  have hclopen (K : Set D) (hK : K.Finite) : IsClopen (((↑) : D → OnePoint D) '' K) :=
    ⟨OnePoint.isClosed_image_coe.2 ⟨isClosed_discrete K, hK.isCompact⟩,
      OnePoint.isOpen_image_coe.2 (isOpen_discrete K)⟩
  refine ZeroDimensionalSpace.of_isTopologicalBasis (u := {s | IsClopen s}) (fun _ h => h)
    (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h => h.isOpen) ?_)
  intro x O hx hO
  induction x using OnePoint.rec with
  | infty =>
    have hK := (OnePoint.isOpen_iff_of_mem hx).1 hO
    have hfin : ((((↑) : D → OnePoint D) ⁻¹' O)ᶜ).Finite := hK.2.finite_of_discrete
    refine ⟨(((↑) : D → OnePoint D) '' (((↑) : D → OnePoint D) ⁻¹' O)ᶜ)ᶜ,
      (hclopen _ hfin).compl, ?_, ?_⟩
    · simp only [mem_compl_iff, mem_image, mem_preimage, OnePoint.coe_ne_infty, and_false,
        exists_false, not_false_eq_true]
    · intro y hy
      induction y using OnePoint.rec with
      | infty => exact hx
      | coe y =>
        by_contra hyO
        exact hy ⟨y, hyO, rfl⟩
  | coe d =>
    refine ⟨((↑) : D → OnePoint D) '' {d}, hclopen _ (finite_singleton d), ⟨d, rfl, rfl⟩, ?_⟩
    rintro _ ⟨_, rfl, rfl⟩
    exact hx

/-- The cone group, multiplicatively. -/
abbrev H (D : Type) := Multiplicative (ConeGroup D)

/-- The test map `αD → H`. -/
def testMap (D : Type) : OnePoint D → H D := fun x =>
  Multiplicative.ofAdd (ConeGroup.onePointMap D x)

theorem continuous_testMap : Continuous (testMap D) :=
  continuous_ofAdd.comp ConeGroup.continuous_onePointMap

omit [TopologicalSpace D] [DiscreteTopology D] in
theorem testMap_coe (d : D) : testMap D d = Multiplicative.ofAdd (ConeGroup.e d) := rfl

variable {G : Type} [Group G] [TopologicalSpace G] {ι : OnePoint D → G}

/-- The extension of the test map to a free Tychonoff paratopological group. -/
theorem exists_hom (hG : IsFreeTychParatopGroup (OnePoint D) G ι) :
    ∃ φ : G →* H D, Continuous φ ∧ ∀ x, φ (ι x) = testMap D x := by
  obtain ⟨φ, ⟨hφ, hφι⟩, -⟩ := hG.2.2.2 (H D) continuous_mul inferInstance (testMap D)
    continuous_testMap
  exact ⟨φ, hφ, hφι⟩

/-- In a free Tychonoff paratopological group over `αD`, a bounded set contains only finitely
many inverses of generators `ι d`. -/
theorem finite_of_isBoundedSubset (hG : IsFreeTychParatopGroup (OnePoint D) G ι) {B : Set G}
    (hB : IsBoundedSubset B) : {d : D | (ι d)⁻¹ ∈ B}.Finite := by
  obtain ⟨φ, hφ, hφι⟩ := exists_hom hG
  let S : Set (ConeGroup D) := {y | Multiplicative.ofAdd y ∈ φ '' B}
  have hS : ∀ k : C(ConeGroup D, ℝ), ∃ M : ℝ, ∀ y ∈ S, |k y| ≤ M := by
    intro k
    obtain ⟨M, hM⟩ := hB ⟨fun g => k (Multiplicative.toAdd (φ g)),
      k.continuous.comp (continuous_toAdd.comp hφ)⟩
    refine ⟨M, fun y ⟨g, hg, hgy⟩ => ?_⟩
    have := hM g hg
    simp only [ContinuousMap.coe_mk] at this
    rwa [hgy, toAdd_ofAdd] at this
  refine (ConeGroup.finite_of_bounded hS).subset fun d hd => ⟨_, hd, ?_⟩
  rw [map_inv, hφι, testMap_coe, ← ofAdd_neg]

/-- The inverses of the generators do not form a bounded set. -/
theorem not_isBoundedSubset_range_inv [Uncountable D]
    (hG : IsFreeTychParatopGroup (OnePoint D) G ι) :
    ¬ IsBoundedSubset (range fun x => (ι x)⁻¹) := fun hB => by
  have := finite_of_isBoundedSubset hG hB
  have huniv : {d : D | (ι d)⁻¹ ∈ range fun x => (ι x)⁻¹} = univ :=
    eq_univ_of_forall fun d => ⟨d, rfl⟩
  rw [huniv] at this
  exact not_countable_univ this.countable

/-- A free Tychonoff paratopological group over `αD`, `D` uncountable, is not `σ`-bounded. -/
theorem not_isSigmaBoundedSpace [Uncountable D]
    (hG : IsFreeTychParatopGroup (OnePoint D) G ι) : ¬ IsSigmaBoundedSpace G := by
  rintro ⟨B, hB, hcover⟩
  have : (univ : Set D) ⊆ ⋃ n, {d : D | (ι d)⁻¹ ∈ B n} := fun d _ => by
    have : (ι d)⁻¹ ∈ ⋃ n, B n := hcover ▸ mem_univ _
    simpa only [mem_iUnion, mem_ofPred_eq] using this
  exact not_countable_univ <| (countable_iUnion fun n =>
    (finite_of_isBoundedSubset hG (hB n)).countable).mono this

/-- A compact space is bounded in itself. -/
theorem isBoundedSubset_univ {Y : Type} [TopologicalSpace Y] [CompactSpace Y] :
    IsBoundedSubset (univ : Set Y) := fun f => by
  obtain ⟨M, hM⟩ := isCompact_univ.exists_bound_of_continuousOn f.continuous.continuousOn
  exact ⟨M, fun y hy => by simpa only [Real.norm_eq_abs] using hM y hy⟩

/-- A compact subset is bounded. -/
theorem isBoundedSubset_of_isCompact {Y : Type} [TopologicalSpace Y] {K : Set Y}
    (hK : IsCompact K) : IsBoundedSubset K := fun f => by
  obtain ⟨M, hM⟩ := hK.exists_bound_of_continuousOn f.continuous.continuousOn
  exact ⟨M, fun y hy => by simpa only [Real.norm_eq_abs] using hM y hy⟩

/-- A `σ`-compact space is `σ`-bounded. -/
theorem isSigmaBoundedSpace_of_sigmaCompactSpace {Y : Type} [TopologicalSpace Y]
    [SigmaCompactSpace Y] : IsSigmaBoundedSpace Y :=
  ⟨compactCovering Y, fun n => isBoundedSubset_of_isCompact (isCompact_compactCovering Y n),
    iUnion_compactCovering Y⟩

/-- A `k_ω`-space is `σ`-compact. -/
theorem sigmaCompactSpace_of_isKOmegaSpace {Y : Type} [TopologicalSpace Y]
    (h : IsKOmegaSpace Y) : SigmaCompactSpace Y := by
  obtain ⟨K, hK, hcover, -⟩ := h
  exact ⟨⟨K, hK, hcover⟩⟩

/-- An uncountable discrete space: the reals with the discrete topology. -/
def DiscreteReal : Type := ℝ

instance : TopologicalSpace DiscreteReal := ⊥

instance : DiscreteTopology DiscreteReal := ⟨rfl⟩

instance : Uncountable DiscreteReal := inferInstanceAs (Uncountable ℝ)

end TopologyByExample.FreeParatopCompact

end
end _Consolidated_016

-- Source: TbeOp3570.lean
section _Consolidated_017

/-!
# TBE-OP-3570: feathered Tychonoff paratopological groups are Moscow

We prove `ArhangelskiiTkachenkoGroups2.ParatopologicalGroupCompactCountableCharMoscow`, the
second part of Open Problem 6.4.8 of Arhangel'skii and Tkachenko, *Topological Groups and
Related Structures* (2008): a Tychonoff paratopological group containing a nonempty compact set
with a countable neighbourhood base is a Moscow space.

The answer was known. M. Tkachenko, *Report on solutions to open problems from the book
"Topological groups and related structures"*, Questions Answers Gen. Topology 37 (2019), item 37,
records an affirmative answer, credited to L.-H. Xie and H.-C. Zhang, *o-Tightness in
paratopological groups*, Topology Appl. 231 (2017), Corollary 4.9. That paper was not obtained
(its abstract was seen only through a summary written by OpenAI Codex). The proof here is the
agents' own: it simplifies an unverified outline written by Codex (no semiregularization, no
quotient groups) and was not compared with the published proof. It is not claimed as new.

## Proof

* `exists_compact_subgroup_nhds_basis`: the compact set yields a compact subgroup `H` with a
  countable neighbourhood base, which is a topological group as a subspace (Ellis–Numakura
  idempotents and a closed-graph argument).
* `exists_countable_subset_closure_iUnion`: in a compact topological group, a family of sets
  each stable under right multiplication by a `Gδ` set containing `1` has a countable subfamily
  with the same closure of the union (closely related to the compact case of a theorem of
  V. V. Uspenskii on families of `G_δ` sets).
* `isMoscowSpace_of_compactSubgroup`: these give countable `o`-tightness at `1`, and hence the
  Moscow property, along the lines of A. V. Arhangel'skii's argument that countable
  `o`-tightness implies the Moscow property for paratopological groups.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3570

open TopologyByExample.OpenProblems.Solutions.Moscow

/-- **TBE-OP-3570** holds: a Tychonoff paratopological group with a nonempty compact subset of
countable character is Moscow. -/
theorem proved :
    ArhangelskiiTkachenkoGroups2.ParatopologicalGroupCompactCountableCharMoscow := by
  intro G _ _ hG _ ⟨C, O, hC, hne, hO, hbase⟩
  obtain ⟨H, B, hHc, hHtop, hB, hHbase⟩ := exists_compact_subgroup_nhds_basis hG hC hne hO hbase
  have : CompactSpace H := isCompact_iff_compactSpace.mp hHc
  exact isMoscowSpace_of_compactSubgroup hG H B hB hHbase
    (fun _ X hX => exists_countable_subset_closure_iUnion X hX)

end TopologyByExample.OpenProblems.Solutions.TbeOp3570

end
end _Consolidated_017

-- Source: TbeOp2801.lean
section _Consolidated_018

/-!
# TBE-OP-2801: first-countable Hausdorff paratopological groups have nonconstant real functions

We disprove `ArhangelskiiTkachenkoGroups2.FirstCountableHausdorffParatopologicalGroupConstantReals`
(Arhangel'skiĭ–Tkachenko, Open Problem 8.2.4), the existence of a nontrivial first-countable
Hausdorff paratopological group on which every continuous real function is constant. Such a group
is submetrizable (see `TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable`),
hence functionally Hausdorff, so two distinct points are separated by a continuous real function.
This is a result of T. Banakh and A. Ravsky (Proc. Amer. Math. Soc. 145 (2017), Corollary 6),
who show that every Hausdorff paratopological group is functionally Hausdorff; the
first-countable case suffices here.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2801

open TopologyByExample.OpenProblems

open TopologyByExample.OpenProblems

/-- **TBE-OP-2801** fails: on a nontrivial first-countable Hausdorff paratopological group some
continuous real function is not constant. -/
theorem disproved :
    ¬ ArhangelskiiTkachenkoGroups2.FirstCountableHausdorffParatopologicalGroupConstantReals := by
  rintro ⟨G, _, _, _, hG, _, _, hconst⟩
  have := ParatopologicalSubmetrizable.submetrizableSpace hG
  obtain ⟨x, y, hxy⟩ := exists_pair_ne G
  obtain ⟨f, hf⟩ := (functionallyHausdorffSpace_iff_real (X := G)).1 inferInstance x y hxy
  exact hf (hconst f x y)

end TopologyByExample.OpenProblems.Solutions.TbeOp2801

end
end _Consolidated_018

-- Source: CountableSupportExtension.lean
section _Consolidated_019

/-!
# Extending a Σ-product by a countable dense subgroup

The Σ-product of a finite discrete group has countable extent. Adjoining a countable
dense subgroup preserves this bound and makes the larger subgroup separable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
open scoped Cardinal
open TopologyByExample.SigmaProduct

namespace TopologyByExample.OpenProblems.Solutions.CountableSupportExtension

variable {I M : Type} [CommGroup M] [TopologicalSpace M] [DiscreteTopology M]
  [Finite M] [IsTopologicalGroup M]

omit [DiscreteTopology M] [Finite M] [IsTopologicalGroup M] in
private theorem dense_inclusion {G D : Subgroup (I → M)} (h : D ≤ G)
    (hd : Dense (D : Set (I → M))) : DenseRange (Subgroup.inclusion h) := by
  intro x
  apply closure_subtype.mpr
  apply (closure_mono _ (hd x.val))
  exact fun d hd' => ⟨⟨d, h hd'⟩, ⟨⟨d, hd'⟩, rfl⟩, rfl⟩

/-- Every intermediate subgroup between the Σ-product and its cube is ℝ-factorizable. -/
theorem factorizes_of_contains_sigma {G : Subgroup (I → M)} (h : sigmaProduct I M ≤ G) :
    IsRFactorizableGroup G := by
  classical
  intro f hf
  let inc := Subgroup.inclusion h
  have hinc : Continuous inc := continuous_subtypeVal.subtype_mk _
  obtain ⟨H, _, _, π, g, _, _, _, hπ, _, hg, he⟩ :=
    rFactorizableGroup (f ∘ inc) (hf.comp hinc)
  obtain ⟨U, hU, hker⟩ := (((IsGδ.singleton (1 : H)).preimage hπ).eq_iInter_nat)
  have h1 : (1 : sigmaProduct I M) ∈ ⋂ n, U n := by rw [← hker]; simp only [mem_preimage, map_one,
      mem_singleton_iff]
  have hfin (n : ℕ) : ∃ F : Finset I, ∀ x : sigmaProduct I M,
      (∀ i ∈ F, x.val i = 1) → x ∈ U n := by
    obtain ⟨V, hV, heq⟩ := isOpen_induced_iff.mp (hU n)
    have h1V : (1 : I → M) ∈ V := by
      have := mem_iInter.mp h1 n
      rwa [← heq] at this
    obtain ⟨F, W, hW, hFV⟩ := isOpen_pi_iff.mp hV 1 h1V
    refine ⟨F, fun x hx => ?_⟩
    rw [← heq]
    exact hFV fun i hi => (hx i hi).symm ▸ (hW i hi).2
  choose F hF using hfin
  let J : Set I := ⋃ n, (F n : Set I)
  have hJ : J.Countable := countable_iUnion fun n => (F n).countable_toSet
  have : Countable J := hJ.to_subtype
  let ρ : G →* (J → M) := MonoidHom.mk' (fun x i => x.val i) fun _ _ => rfl
  have hρ : Continuous ρ :=
    continuous_pi fun i => (continuous_apply i.val).comp continuous_subtypeVal
  let s : (J → M) → G := inc ∘ pad J hJ
  have hs : Continuous s := hinc.comp (continuous_pad J hJ)
  refine ⟨J → M, inferInstance, inferInstance, ρ, f ∘ s, inferInstance, inferInstance,
    inferInstance, hρ, fun y => ⟨s y, restrictHom_pad hJ y⟩, hf.comp hs, ?_⟩
  have hcl : IsClosed {x : G | f x = f (s (ρ x))} := isClosed_eq hf (hf.comp (hs.comp hρ))
  intro x
  apply closure_minimal _ hcl (dense_inclusion h dense_sigmaProduct x)
  rintro _ ⟨a, rfl⟩
  let b := pad J hJ (ρ (inc a))
  have hab : π (a / b) = 1 := by
    change a / b ∈ π ⁻¹' {1}
    rw [hker]
    apply mem_iInter.mpr
    intro n
    apply hF n
    intro i hi
    have hiJ : i ∈ J := mem_iUnion.mpr ⟨n, hi⟩
    change a.val i / padFun J (ρ (inc a)) i = 1
    rw [padFun_of_mem _ hiJ]
    exact div_self' _
  have eqπ : π a = π b := div_eq_one.mp ((map_div π a b).symm.trans hab)
  exact (he a).trans ((congrArg g eqπ).trans (he b).symm)

open Cardinal

omit [DiscreteTopology M] in
/-- A countable family of translates of the Σ-product still has countable extent. -/
theorem extent_sup_countable (D : Subgroup (I → M)) [Countable D] :
    topExtent (sigmaProduct I M ⊔ D : Subgroup (I → M)) ≤ ℵ₀ := by
  let S := sigmaProduct I M
  let G := S ⊔ D
  let t (d : D) (s : S) : G := ⟨s.val * d.val, Subgroup.mul_mem_sup s.property d.property⟩
  have ht (d : D) : Continuous (t d) :=
    (continuous_subtypeVal.mul continuous_const).subtype_mk _
  have hinj (d : D) : Injective (t d) := fun _ _ e =>
    Subtype.ext (mul_right_cancel (congrArg Subtype.val e))
  refine csSup_le' ?_
  rintro _ ⟨A, hc, hd, rfl⟩
  apply Cardinal.le_aleph0_iff_set_countable.mpr
  have hcnt (d : D) : (t d ⁻¹' A).Countable := by
    apply Cardinal.le_aleph0_iff_set_countable.mp
    apply le_trans _ (topExtent_le (I := I) (M := M))
    change #(t d ⁻¹' A) ≤ sSup {κ : Cardinal | ∃ B : Set S, IsClosed B ∧ IsDiscrete B ∧ #B = κ}
    apply le_csSup
    · refine ⟨#S, ?_⟩
      rintro κ ⟨B, _, _, e⟩
      rw [← e]
      exact Cardinal.mk_subtype_le _
    · exact ⟨_, hc.preimage (ht d), hd.preimage (ht d).continuousOn (hinj d), rfl⟩
  apply (countable_iUnion fun d : D => (hcnt d).image (t d)).mono
  intro x hx
  obtain ⟨a, b, hab⟩ := Subgroup.mem_sup'.mp x.property
  have he : t b a = x := Subtype.ext hab
  exact mem_iUnion.mpr ⟨b, a, (show t b a ∈ A by rwa [he]), he⟩

private abbrev Index := ℕ × ℝ

private theorem proper_sup (D : Subgroup (Index → TbeOp1141.Two)) [Countable D] :
    ∃ p : Index → TbeOp1141.Two, p ∉ sigmaProduct Index TbeOp1141.Two ⊔ D := by
  obtain ⟨d, hd⟩ := exists_surjective_nat D
  obtain ⟨b, hb⟩ := exists_ne (1 : TbeOp1141.Two)
  let p (i : Index) := b * (d i.1).val i
  refine ⟨p, fun hp => ?_⟩
  obtain ⟨s, t, hst⟩ := Subgroup.mem_sup'.mp hp
  obtain ⟨n, rfl⟩ := hd t
  have inc (x : ℝ) : (n, x) ∈ mulSupport s.val := by
    have hi := congrFun hst (n, x)
    change s.val (n, x) * (d n).val (n, x) = b * (d n).val (n, x) at hi
    change s.val (n, x) ≠ 1
    rwa [mul_right_cancel hi]
  have : Countable (mulSupport s.val) := (countable_support s).to_subtype
  apply TbeOp1141.not_countable_real
  exact Injective.countable (f := fun x : ℝ => (⟨(n, x), inc x⟩ : mulSupport s.val))
    (fun _ _ eq => congrArg Prod.snd (congrArg Subtype.val eq))

/-- Adjoining a countable dense subgroup to the Σ-product gives a separable
ℝ-factorizable group of countable extent which fails to be Lindelöf. -/
theorem op4956 :
    ArhangelskiiTkachenkoGroups2.SeparableRFactorizableCountableExtentNonLindelofZFC := by
  classical
  have hcard : #Index ≤ #(ℕ → Bool) := by
    rw [Cardinal.mk_prod, Cardinal.mk_nat, Cardinal.mk_real, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.aleph0_mul_continuum,
      ← Cardinal.power_def, Cardinal.mk_nat, Cardinal.mk_bool, Cardinal.two_power_aleph0]
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hcard
  let : SeparableSpace (Index → TbeOp1141.Two) :=
    CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨D, hc, hd⟩ := CompactAbelian.exists_countable_dense_subgroup (K := Index → TbeOp1141.Two)
  have : Countable D := hc.to_subtype
  let G := sigmaProduct Index TbeOp1141.Two ⊔ D
  let incl := Subgroup.inclusion (show D ≤ G from le_sup_right)
  have hincl : Continuous incl := continuous_subtypeVal.subtype_mk _
  have hsep : SeparableSpace G := (dense_inclusion (G := G) le_sup_right hd).separableSpace hincl
  obtain ⟨p, hp⟩ := proper_sup D
  exact ⟨G, inferInstance, inferInstance, inferInstance, inferInstance, hsep,
    factorizes_of_contains_sigma le_sup_left, extent_sup_countable D,
    not_lindelofSpace_of_le le_sup_left hp⟩

end TopologyByExample.OpenProblems.Solutions.CountableSupportExtension

end
end _Consolidated_019

-- Source: TbeOp1522.lean
section _Consolidated_020

/-!
# TBE-OP-1522: a normal non-Lindelöf `ℝ`-factorizable group of countable extent in ZFC

Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008), Open Problem
8.1.5, p. 526, asks whether there exists in ZFC a (normal) `ℝ`-factorizable topological group of
countable extent which fails to be Lindelöf; this is the normal version (TBE-OP-1141 is the other).
The formalized statement follows the printed wording, which was checked against the book.

For the question as printed the answer is yes, and it is elementary. The witness of TBE-OP-1141,
the countably supported elements of `{0, 1}^ℝ`, is also normal: two disjoint closed subsets have
disjoint closures in the compact group `{0, 1}^ℝ`
(`SigmaProduct.disjoint_closure_of_isClosed`). The Remark printed after the problem cites a
normal, countably compact, hereditarily separable, non-compact group constructed by Hajnal and
Juhász under CH; the printed question does not ask for hereditary separability.

The example and the argument were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.SigmaProduct
open TopologyByExample.OpenProblems.Solutions.TbeOp1141
  (Two not_countable_real)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1522

/-- **TBE-OP-1522.** There is, in ZFC, a normal `ℝ`-factorizable Hausdorff topological group of
countable extent that is not Lindelöf: the countably supported elements of `{0, 1}^ℝ`. -/
theorem proved : NormalRFactorizableCountableExtentNonLindelofZFC :=
  ⟨sigmaProduct ℝ Two, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    rFactorizableGroup, topExtent_le, not_lindelofSpace not_countable_real⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1522

end
end _Consolidated_020

-- Source: TbeOp1515/Cover.lean
section _Consolidated_021

/-!
# A two-sheeted space with a prescribed gluing over each branch

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1515

open Set Filter Topology TopologicalSpace Function

noncomputable section

/-- The two-element permutation group, acting on the sheets by left multiplication. -/
abbrev Sheet := Equiv.Perm Bool

/-- A local sheet label, with an extra isolated value outside the corresponding neighborhood. -/
inductive Label
  /-- The point lies outside the neighborhood. -/
  | off
  /-- The point lies on the indicated sheet. -/
  | on (s : Sheet)

instance : TopologicalSpace Label := ⊥
instance : DiscreteTopology Label := discreteTopology_bot _

/-- Points above the two copies of the tree and above their common branches. -/
@[ext] structure Total (tw : Branch → Sheet) where
  /-- The orbit of the point. -/
  place : Place
  /-- The label in the fiber. -/
  sheet : Sheet

/-- The sheet label visible from a given base point. -/
@[expose] def label {tw : Branch → Sheet} (c : Place) (z : Total tw) : Label := by
  classical
  exact match c, z.place with
    | .node s u, .node t v => if s = t ∧ u = v then .on z.sheet else .off
    | .node _ _, .endPt _ => .off
    | .endPt r, .endPt v => if r = v then .on z.sheet else .off
    | .endPt r, .node side v =>
      if v = initialSegment r v.length then .on (z.sheet * (if side then tw r else 1))
      else .off

private theorem label_self {tw : Branch → Sheet} (z : Total tw) :
    label z.place z = .on z.sheet := by
  cases z with | mk x g => cases x <;> simp [label]

/-- The base code and local labels together define the topology of the covering space. -/
@[expose] def model {tw : Branch → Sheet} (z : Total tw) : (Branch × Branch) × (Place → Label) :=
  (baseCode z.place, fun c ↦ label c z)

instance {tw : Branch → Sheet} : TopologicalSpace (Total tw) := induced model inferInstance

private theorem model_embedding (tw : Branch → Sheet) : IsEmbedding (model (tw := tw)) := by
  refine ⟨⟨rfl⟩, fun x y h ↦ ?_⟩
  have hp := baseCode_injective (congrArg Prod.fst h)
  apply Total.ext hp
  have hh := congrFun (congrArg Prod.snd h) x.place
  change label x.place x = label x.place y at hh
  rw [label_self, hp, label_self] at hh
  exact Label.on.inj hh

instance (tw : Branch → Sheet) : T35Space (Total tw) := (model_embedding tw).t35Space

/-- The base code, which separates different orbits, is continuous on the total space. -/
theorem continuous_baseCode (tw : Branch → Sheet) :
    Continuous (fun z : Total tw ↦ baseCode z.place) :=
  continuous_fst.comp (model_embedding tw).continuous

/-- The group permutes all the sheets by left multiplication. -/
@[expose] def translate {tw : Branch → Sheet} (g : Sheet) (z : Total tw) : Total tw :=
  ⟨z.place, g * z.sheet⟩

private def actLabel (g : Sheet) : Label → Label
  | .off => .off
  | .on s => .on (g * s)

private theorem label_translate {tw : Branch → Sheet} (c : Place) (g : Sheet) (z : Total tw) :
    label c (translate g z) = actLabel g (label c z) := by
  classical
  cases z with | mk x s =>
    cases c <;> cases x <;> dsimp [label, translate] <;>
      (try split_ifs) <;> simp [actLabel, mul_assoc]

/-- Every permutation of the two sheets acts continuously. -/
theorem continuous_translate {tw : Branch → Sheet} (g : Sheet) :
    Continuous (translate (tw := tw) g) := by
  apply (model_embedding tw).continuous_iff.mpr
  apply Continuous.prodMk (continuous_baseCode tw)
  apply continuous_pi
  intro c
  change Continuous (fun z ↦ label c (translate g z))
  simp_rw [label_translate]
  exact (continuous_of_discreteTopology (f := actLabel g)).comp
    ((continuous_apply c).comp (continuous_snd.comp (model_embedding tw).continuous))

/-- Along the true side one sees the prescribed permutation at the end of the branch. The
false side converges to the point having its original sheet label. -/
theorem node_tendsto (tw : Branch → Sheet) (r : Branch) (side : Bool) (g : Sheet) :
    Tendsto (fun n ↦ (⟨.node side (initialSegment r n), g⟩ : Total tw)) atTop
      (𝓝 ⟨.endPt r, g * (if side then tw r else 1)⟩) := by
  classical
  apply (model_embedding tw).tendsto_nhds_iff.mpr
  apply (baseCode_converges r side).prodMk_nhds
  apply tendsto_pi_nhds.mpr
  intro c
  apply tendsto_const_nhds.congr'
  cases c with
  | node s u =>
    filter_upwards [eventually_gt_atTop u.length] with n hn
    have hne : u ≠ initialSegment r n := by
      intro he
      have hl := congrArg List.length he
      simp only [initialSegment, List.length_ofFn] at hl
      omega
    simp only [label, hne, and_false, ↓reduceIte]
  | endPt v =>
    by_cases h : r = v
    · subst v
      exact Eventually.of_forall fun n ↦ by simp only [label, ↓reduceIte, mul_ite, mul_one,
          initialSegment, List.length_ofFn, Fin.val_cast]
    · filter_upwards [eventually_initialSegment_ne h] with n hn
      have hl : (initialSegment r n).length = n := by simp only [initialSegment, List.length_ofFn]
      simp only [label, Ne.symm h, ↓reduceIte, hl, hn]

end

end TopologyByExample.OpenProblems.Solutions.TbeOp1515

end
end _Consolidated_021

-- Source: TbeOp1944.lean
section _Consolidated_022

/-!
# TBE-OP-1944: every abelian group has a precompact sequential Hausdorff group topology

We prove `ArhangelskiiTkachenkoGroups2.InfiniteAbelianGroupAdmitsPrecompactSequentialTopology`
(Arhangel'skii–Tkachenko, *Topological groups and related structures*, Open Problem 9.12.13):
every infinite abelian group admits a precompact, sequential, Hausdorff topological group
topology. The answer is affirmative, and the hypothesis that the group is infinite is not needed.

The result is Theorem 3.6 of M. Tkachenko, *Report on solutions to open problems from the book
"Topological groups and related structures"*, Questions Answers Gen. Topology 37 (2019): every
abelian group admits a precompact Fréchet–Urysohn Hausdorff group topology. Tkachenko embeds the
group in its divisible hull, which by the structure theorem for divisible groups is a direct sum
of copies of `ℚ` and of Prüfer groups; each summand is a subgroup of the circle, so the hull is
identified with the σ-product (the finitely supported elements) of a product of circles. The
σ-product is precompact and, by Arhangel'skii–Tkachenko, Corollary 1.6.33, Fréchet–Urysohn, and
the group inherits both properties.

Our proof follows the same plan with two departures.

* Instead of the structure theorem we use only that every abelian group embeds in a direct sum
  of countable abelian groups (proved in `TbeOp1944.CountableDecomposition` from a maximal
  independent family of countable divisible subgroups of a divisible group). Each countable abelian
  group `C` embeds in the compact metrizable group `C → AddCircle (1 : ℝ)`, through countably many
  characters that separate its points. The group thus embeds in the σ-product of a product of
  compact metrizable groups.
* Instead of quoting Corollary 1.6.33 we prove directly that a topology induced by a map into a
  σ-product of first-countable spaces is Fréchet–Urysohn (`TbeOp1944.SigmaProduct`).

The topology on the group is the one induced by this embedding; precompactness comes from the
compactness of the product.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1944

open TopologyByExample.OpenProblems

/-- The inclusion `ℚ ⧸ ℤ → ℝ ⧸ ℤ`. -/
noncomputable def ratCircleToRealCircle : AddCircle (1 : ℚ) →+ AddCircle (1 : ℝ) :=
  QuotientAddGroup.lift _ ((QuotientAddGroup.mk' _).comp (Rat.castHom ℝ).toAddMonoidHom)
    (by
      rintro _ ⟨n, rfl⟩
      exact (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).2 ⟨n, by simp⟩)

/-- The inclusion `ℚ ⧸ ℤ → ℝ ⧸ ℤ` is injective. -/
theorem ratCircleToRealCircle_injective : Function.Injective ratCircleToRealCircle := by
  rw [injective_iff_map_eq_zero]
  intro q hq
  induction q using QuotientAddGroup.induction_on with
  | H r =>
    have h : ((r : ℝ) : AddCircle (1 : ℝ)) = 0 := hq
    obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff (p := (1 : ℝ))).1 h
    refine (AddCircle.coe_eq_zero_iff (p := (1 : ℚ))).2 ⟨n, ?_⟩
    have hn' : ((n : ℚ) : ℝ) = (r : ℝ) := by simpa only [Rat.cast_intCast, zsmul_eq_mul,
        mul_one] using hn
    simpa only [zsmul_eq_mul, mul_one] using (Rat.cast_injective hn' : (n : ℚ) = r)

/-- A character of `C` nonzero at `c` when `c ≠ 0`. -/
noncomputable def separatingCharacter {C : Type*} [AddCommGroup C] (c : C) :
    CharacterModule C :=
  open scoped Classical in
  if h : c = 0 then 0 else (CharacterModule.exists_character_apply_ne_zero_of_ne_zero h).choose

/-- The separating character of a nonzero element does not vanish at it. -/
theorem separatingCharacter_apply_self {C : Type*} [AddCommGroup C] {c : C} (h : c ≠ 0) :
    separatingCharacter c c ≠ 0 := by
  classical
  simp only [separatingCharacter, h, ↓reduceDIte]
  exact (CharacterModule.exists_character_apply_ne_zero_of_ne_zero h).choose_spec

/-- An abelian group `C` maps to `C → ℝ ⧸ ℤ` by evaluating the separating characters. -/
noncomputable def toCirclePower (C : Type*) [AddCommGroup C] : C →+ (C → AddCircle (1 : ℝ)) where
  toFun x c := ratCircleToRealCircle (separatingCharacter c x)
  map_zero' := funext fun c => by simp only [map_zero, Pi.zero_apply]
  map_add' x y := funext fun c => by simp only [map_add, Pi.add_apply]

/-- The map `toCirclePower` is injective. -/
theorem toCirclePower_injective (C : Type*) [AddCommGroup C] :
    Function.Injective (toCirclePower C) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  by_contra h
  have h1 : ratCircleToRealCircle (separatingCharacter x x) = 0 := congr_fun hx x
  rw [map_eq_zero_iff _ ratCircleToRealCircle_injective] at h1
  exact separatingCharacter_apply_self h h1

/-- **Tkachenko's Theorem 3.6.** Every abelian group admits a precompact Hausdorff
Fréchet–Urysohn group topology. -/
theorem exists_precompact_t2_frechetUrysohn (G : Type*) [CommGroup G] :
    ∃ t : TopologicalSpace G,
      @IsPrecompactGroup G _ t ∧ @T2Space G t ∧ @FrechetUrysohnSpace G t := by
  have : Fact ((0 : ℝ) < 1) := ⟨one_pos⟩
  obtain ⟨I, C, _, _, f, hf⟩ :=
    CountableDecomposition.exists_injective_directSum (Additive G)
  let E : Additive G →+ ∀ i, (C i → AddCircle (1 : ℝ)) :=
    { toFun := fun a i => toCirclePower (C i) (f a i)
      map_zero' := funext fun i => by simp only [map_zero, DirectSum.zero_apply, Pi.zero_apply]
      map_add' := fun a b => funext fun i => by simp }
  have hE : Function.Injective E := by
    rw [injective_iff_map_eq_zero]
    intro a ha
    apply hf
    rw [map_zero]
    ext i
    have h1 : toCirclePower (C i) (f a i) = 0 := congr_fun ha i
    rw [map_eq_zero_iff _ (toCirclePower_injective (C i))] at h1
    simp only [h1, DirectSum.zero_apply]
  have hsupp : ∀ g : G, {i | E (Additive.ofMul g) i ≠ 0}.Finite := by
    intro g
    refine (DFinsupp.finite_support (show Π₀ i, C i from f (Additive.ofMul g))).subset ?_
    intro i hi h0
    apply hi
    change toCirclePower (C i) (f (Additive.ofMul g) i) = 0
    rw [show f (Additive.ofMul g) i = 0 from h0, map_zero]
  let t : TopologicalSpace G :=
    TopologicalSpace.induced (fun g => E (Additive.ofMul g)) inferInstance
  refine ⟨t, SigmaProduct.isPrecompactGroup_induced E, ?_,
    SigmaProduct.frechetUrysohnSpace_induced _ hsupp⟩
  exact @T2Space.of_injective_continuous G _ t _ _ _ (hE.comp Additive.ofMul.injective)
    continuous_induced_dom

/-- **TBE-OP-1944** holds: every infinite abelian group admits a precompact sequential Hausdorff
topological group topology. -/
theorem proved :
    ArhangelskiiTkachenkoGroups2.InfiniteAbelianGroupAdmitsPrecompactSequentialTopology := by
  intro G _ _
  obtain ⟨t, h1, h2, h3⟩ := exists_precompact_t2_frechetUrysohn G
  exact ⟨t, h1, h2, @FrechetUrysohnSpace.to_sequentialSpace G t h3⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1944

end
end _Consolidated_022

-- Source: TbeOp1957/Tests.lean
section _Consolidated_023

/-!
# Countably many tests for pairs in common fibers

An open projection onto a second-countable space lets one retain countably many
witnesses to the presence of separated pairs in its fibers. Each witness consists of
two continuous functions defining open rectangles outside a closed relation.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1957

variable {X Q : Type} [TopologicalSpace X] [TopologicalSpace Q]

/-- The interval-valued continuous tests on a space. -/
abbrev Test (X : Type) [TopologicalSpace X] := C(X, unitInterval)

/-- The vector of values of a family of tests at a point. -/
def evaluate (S : Set (Test X)) (x : X) (f : S) := f.val x

/-- Evaluation of a family of continuous tests is continuous. -/
theorem continuous_evaluate (S : Set (Test X)) : Continuous (evaluate S) :=
  continuous_pi fun f => f.val.continuous

/-- Equality of the evaluation vectors for a larger family implies equality for a subfamily. -/
theorem evaluate_mono {S T : Set (Test X)} (hST : S ⊆ T) {a b : X}
    (h : evaluate T a = evaluate T b) : evaluate S a = evaluate S b :=
  funext fun f => congrFun h ⟨f.val, hST f.property⟩

private def window (f : Test X) : Set X := f ⁻¹' ({1} : Set unitInterval)ᶜ

private theorem window_open (f : Test X) : IsOpen (window f) :=
  isClosed_singleton.isOpen_compl.preimage f.continuous

private theorem inside_window [CompletelyRegularSpace X] {O : Set X} (ho : IsOpen O)
    {x : X} (hx : x ∈ O) : ∃ f : Test X, x ∈ window f ∧ window f ⊆ O := by
  obtain ⟨f, hf, hx0, h1⟩ := CompletelyRegularSpace.completely_regular_isOpen x O ho hx
  refine ⟨⟨f, hf⟩, by simp [window, hx0], fun a ha => ?_⟩
  by_contra haO
  exact ha (h1 haO)

/-- A family detects two points if its evaluation vectors exclude every pair in the relation. -/
def Detects (T : Set (Test X)) (R : Set (X × X)) (a b : X) : Prop :=
  ∀ u v, evaluate T u = evaluate T a → evaluate T v = evaluate T b → (u, v) ∉ R

/-- Enlarging a detecting family preserves detection. -/
theorem Detects.mono {T S : Set (Test X)} {R : Set (X × X)} {a b : X} (h : Detects T R a b)
    (ht : T ⊆ S) : Detects S R a b :=
  fun u v hu hv => h u v (evaluate_mono ht hu) (evaluate_mono ht hv)

/-- Every fiber meeting a test neighborhood in a pair outside the closed relation has
such a pair detected by a single countable family of functions. -/
theorem select_tests [SecondCountableTopology Q] [CompletelyRegularSpace X] (q : X → Q)
    (hq : IsOpenMap q) {W : Set X} (hW : IsOpen W) {R : Set (X × X)} (hR : IsClosed R) :
    ∃ T : Set (Test X), T.Countable ∧ ∀ x ∈ W, ∀ y ∈ W, q x = q y → (x, y) ∉ R →
      ∃ a ∈ W, ∃ b ∈ W, q a = q x ∧ q b = q x ∧ Detects T R a b := by
  classical
  let P := {p : Test X × Test X // window p.1 ×ˢ window p.2 ⊆ Rᶜ}
  let E (p : P) := q '' (W ∩ window p.val.1) ∩ q '' (W ∩ window p.val.2)
  have hE (p : P) : IsOpen (E p) :=
    (hq _ (hW.inter (window_open _))).inter (hq _ (hW.inter (window_open _)))
  obtain ⟨L, hc, he⟩ := eq_open_union_countable E hE
  let T := (fun p : P => p.val.1) '' L ∪ (fun p : P => p.val.2) '' L
  refine ⟨T, (hc.image _).union (hc.image _), ?_⟩
  intro x hx y hy hxy hsep
  obtain ⟨U, V, hU, hxU, hV, hyV, hUV⟩ := mem_nhds_prod_iff'.mp (hR.isOpen_compl.mem_nhds hsep)
  obtain ⟨f, hxf, hf⟩ := inside_window hU hxU
  obtain ⟨g, hyg, hg⟩ := inside_window hV hyV
  let p : P := ⟨(f, g), (Set.prod_mono hf hg).trans hUV⟩
  have hm : q x ∈ ⋃ p ∈ L, E p := he ▸ mem_iUnion.mpr ⟨p, ⟨x, ⟨hx, hxf⟩, rfl⟩,
    ⟨y, ⟨hy, hyg⟩, hxy.symm⟩⟩
  obtain ⟨s, hs, ⟨a, ⟨ha, haf⟩, hax⟩, b, ⟨hb, hbg⟩, hbx⟩ := mem_iUnion₂.mp hm
  refine ⟨a, ha, b, hb, hax, hbx, fun u v hu hv => s.property ?_⟩
  have h₁ := congrFun hu ⟨s.val.1, Or.inl (mem_image_of_mem _ hs)⟩
  have h₂ := congrFun hv ⟨s.val.2, Or.inr (mem_image_of_mem _ hs)⟩
  exact ⟨fun heq => haf (h₁.symm.trans heq), fun heq => hbg (h₂.symm.trans heq)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1957

end
end _Consolidated_023

-- Source: TbeOp2366.lean
section _Consolidated_024

/-!
# TBE-OP-2366: first-countable Tychonoff paratopological groups are Dieudonné complete

Open Problem 6.9.1 of Arhangel'skiĭ and Tkachenko, *Topological Groups and Related Structures*
(2008), asks whether every first-countable Tychonoff paratopological group is Dieudonné
complete. M. Tkachenko's report on solutions to the book's open problems (Questions Answers
Gen. Topology 37 (2019), items 40 and 41, read) records the answer yes, crediting T. Banakh
and A. Ravsky (*Each regular paratopological group is completely regular*, Proc. Amer. Math.
Soc. 145 (2017); arXiv:1410.1504, read). Their Corollary 8 says that every Hausdorff
first-countable paratopological group is submetrizable, and a Tychonoff submetrizable space is
Dieudonné complete. The latter is a standard fact, stated without proof by F. Lin and C. Liu
(*On paratopological groups*, arXiv:1302.4190, after Corollary 3.9, read), who note that it
bears on this question; the proof of it formalized here is our own write-up of a standard
argument.

Both ingredients are formalized: the first in
`TopologyByExample.OpenProblems.Solutions.ParatopologicalSubmetrizable` (already in the library),
the second in `TopologyByExample.OpenProblems.Solutions.SubmetrizableDieudonne`.

Here Dieudonné completeness (`ArhangelskiiTkachenkoGroups2.IsDieudonneCompleteSpace`) means
having a complete uniformity inducing the topology, without restating the Tychonoff property.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2366

open TopologyByExample.OpenProblems

/-- **TBE-OP-2366** holds: every first-countable Tychonoff paratopological group is Dieudonné
complete. -/
theorem proved :
    ArhangelskiiTkachenkoGroups2.FirstCountableTychonoffParatopologicalGroupDieudonneComplete := by
  intro G _ _ hG _ _
  have := ParatopologicalSubmetrizable.submetrizableSpace hG
  exact SubmetrizableDieudonne.exists_completeSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp2366

end
end _Consolidated_024

-- Source: TbeOp2364.lean
section _Consolidated_025

/-!
# TBE-OP-2364: every abelian group is a subgroup of a countably compact group of countable
tightness

Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008), Open Problem
9.12.14, p. 691, asks whether every abelian group can be represented as a subgroup of a countably
compact topological group of countable tightness. The formalized statement follows the printed
wording, which was checked against the book: an injective homomorphism into a countably compact
Hausdorff topological group of countable tightness (all spaces in the book are `T₁`).

For the question as printed the answer is yes, and it is elementary. Every abelian group `G`
embeds algebraically in a power `G → Circle` of the circle so that each element has finite support
(`TbeOp2810.Embedding.exists_embedding`). The countably supported elements of `G → Circle` form a
Hausdorff topological group which is countably compact and has countable tightness
(`SigmaProduct.Basic`), and the embedding takes values in it. The neighbouring Problem 9.12.12
of the book asks instead whether there is in ZFC a countably compact Hausdorff group topology of
countable tightness on the free abelian group of cardinality `𝔠` itself; Problem 9.12.14 as
printed asks only for an algebraic embedding as a subgroup.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the agents
and by Lean. It parallels the σ-product device in M. Tkachenko, Report on solutions to open
problems from the book "Topological Groups and Related Structures", Questions Answers Gen.
Topology 37 (2019), proof of Thm 3.6 (read). Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.SigmaProduct

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2364

/-- **TBE-OP-2364.** Every abelian group is algebraically a subgroup of a countably compact
Hausdorff topological group of countable tightness: the countably supported elements of a power of
the circle. -/
theorem proved : EveryAbelianGroupSubgroupCountablyCompactCountablyTight := by
  intro G _
  obtain ⟨h, -, -, hinj, hfin, -⟩ :=
    TopologyByExample.OpenProblems.Solutions.TbeOp2810.Embedding.exists_embedding G
  refine ⟨sigmaProduct G Circle, inferInstance, inferInstance,
    h.codRestrict _ fun x => (hfin x).countable, fun x y hxy => hinj (congrArg Subtype.val hxy),
    inferInstance, inferInstance, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2364

end
end _Consolidated_025

-- Source: TbeOp2810.lean
section _Consolidated_026

/-!
# TBE-OP-2810: the Bohr topology of an abelian group is left-separated

We prove `ArhangelskiiTkachenkoGroups2.InfiniteAbelianBohrLeftSeparated`, the project's
formalization of Open Problem 9.9.4 of Arhangel'skii and Tkachenko, *Topological Groups and
Related Structures* (2008), as worded in the project's catalogue: for every infinite abelian
group `G`, the Bohr space `G#` (the initial topology of all homomorphisms `G → Circle`) is
left-separated, that is, carries a well-order whose initial segments are closed. Left-separated
is meant in this standard sense, with no requirement on the order type of the well-order. The
hypothesis that `G` is infinite is not used.

Take an injective homomorphism `h : G →* (G → Circle)` whose values have finite support and lie
in a fixed countable subset of the circle (`TbeOp2810.Embedding.exists_embedding`). Each
coordinate `x ↦ h x i` is a homomorphism to the circle, hence continuous for the Bohr topology,
so the left-separation criterion `TbeOp2810.LeftSeparated.isLeftSeparated_of_finite_support`
applies.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. The 2008 book was not consulted, so the answer is for the question as worded
in the catalogue; no published source recording this answer was found. The argument is short and
may well be known. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.OpenProblems.Solutions.TbeOp2810.Embedding
open TopologyByExample.OpenProblems.Solutions.TbeOp2810.LeftSeparated

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2810

/-- For every infinite abelian group `G`, the Bohr space `G#` is left-separated (the formalized
statement of Arhangel'skii–Tkachenko, Open Problem 9.9.4). -/
theorem proved : InfiniteAbelianBohrLeftSeparated := by
  intro G _ _
  let _ : TopologicalSpace G := bohrTopology G
  obtain ⟨h, D, hD, hinj, hfin, hval⟩ := exists_embedding G
  refine isLeftSeparated_of_finite_support (fun x i => h x i) hinj D hD hfin hval fun i => ?_
  exact continuous_iInf_dom (continuous_induced_dom (t := inferInstance)
    (f := ((Pi.evalMonoidHom (fun _ : G => Circle) i).comp h : G → Circle)))

end TopologyByExample.OpenProblems.Solutions.TbeOp2810

end
end _Consolidated_026

-- Source: TbeOp2816.lean
section _Consolidated_027

/-!
# TBE-OP-2816: Hausdorff quotients of M-factorizable groups are M-factorizable

Arhangel'skii–Tkachenko (*Topological Groups and Related Structures*, 2008, Open Problem 8.4.4,
p. 538) ask whether every Hausdorff quotient group of an M-factorizable topological group is
M-factorizable; that book was not read. The answer is yes. The result is attributed to H. Zhang,
D. Peng and W. He, *On M-factorizable topological groups*, Topology Appl. 274 (2020) 107126,
Corollary 3.8; that paper was not read. The result and its attribution are recorded in L.-X. Peng
and Y. Wang, *On some properties of PR (Pm)-factorizable semitopological groups*, Filomat 39
(2025), 4079–4093 (p. 4084), which was read.

The argument formalized here
(`TopologyByExample.OpenProblems.Solutions.TbeOp2816.exists_factor_quotient`) was proposed by an
AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents
and by Lean; it is not taken from the primary source. Given `f : H → ℝ`
with `f ∘ q = v ∘ π` for a factorization of `f ∘ q` through a metrizable group `K`, the function
`v` is constant on cosets of the closure `C` of `π (ker q)`, and `f` factors through the
first-countable, hence metrizable, Hausdorff group `K ⧸ C`. Not claimed as new; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2816


/-- **TBE-OP-2816 is proved.** Every Hausdorff quotient group (image under a continuous open
surjective homomorphism) of an M-factorizable Hausdorff topological group is M-factorizable. -/
theorem proved :
    ArhangelskiiTkachenkoGroups2.QuotientOfBigMFactorizableGroupBigMFactorizable := by
  intro G H _ _ _ _ q _ _ hG _ _ hq hqo hqs f hf
  obtain ⟨K, _, _, π, v, _, _, _, hπ, hπs, hv, hfac⟩ := hG (f ∘ q) (hf.comp hq)
  exact exists_factor_quotient q hq hqo hqs π hπ hπs v hv f hfac

end TopologyByExample.OpenProblems.Solutions.TbeOp2816

end
end _Consolidated_027

-- Source: TbeOp3567.lean
section _Consolidated_028

/-!
# Extending continuous actions to Dieudonné completions

For TBE-OP-3567 and TBE-OP-3568, extend individual orbits. Density then gives the action
law with a right factor from the original group, and joint continuity at the identity.
Locally one may translate into a neighbourhood of the identity by a suitably chosen element
of the original group. This yields continuity everywhere and the full action law.

The group structure on the completion and the embedding homomorphism are given in both
questions. The argument works for any such completion and every complete Hausdorff uniform
space. In particular no extra condition on the target besides Dieudonné completeness
and separation is used.

Antonyan and Sanchis, *Extension of locally pseudocompact group actions* (2002),
Theorem 3 and Question 2 (p. 245 for the question), treat the first-countable case
and ask about Dieudonné complete b_f-spaces, with the space acted on unchanged.
Uniqueness follows from density. For a Moscow group the group structure assumed
on the completion is supplied by Arhangel'skii, *Moscow spaces, Pestov-Tkačenko
Problem, and C-embeddings* (2000), Theorem 1.2. Existence of that structure is
separate from the extension proved here.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3567

open ArhangelskiiTkachenkoGroups2

variable {X G M : Type}

section Action

variable [Group G] [Group M] [TopologicalSpace G] [TopologicalSpace M]
  [IsTopologicalGroup M] {e : G →* M}

/-- Joint continuity follows from continuous orbits, a continuous action on the dense
subgroup, and the action law for right factors in that subgroup. -/
theorem continuous_of_continuous_orbits [TopologicalSpace X] [RegularSpace X] (he : IsEmbedding e)
    (hd : Dense (range e)) {A : M → X → X}
    (h₁ : ∀ x, A 1 x = x) (hm : ∀ n g x, A (n * e g) x = A n (A (e g) x))
    (horb : ∀ x, Continuous (fun m => A m x))
    (hc : Continuous (fun p : G × X => A (e p.1) p.2)) :
    Continuous (fun p : M × X => A p.1 p.2) := by
  have atOne (x : X) : Tendsto (fun p : M × X => A p.1 p.2) (𝓝 (1, x)) (𝓝 x) := by
    intro O hO
    obtain ⟨F, hf, hf', hfo⟩ := exists_mem_nhds_isClosed_subset hO
    have hf₁ : F ∈ 𝓝 (A (e 1) x) := by rwa [map_one, h₁]
    have hh := mem_map.mp ((hc.tendsto (1, x)) hf₁)
    rw [nhds_prod_eq] at hh
    obtain ⟨B, hb, U, hu, hb'⟩ := mem_prod_iff.mp hh
    rw [he.isInducing.nhds_eq_comap, map_one] at hb
    obtain ⟨W, hw, hw'⟩ := mem_comap.mp hb
    obtain ⟨V, hv, hv', h₁v⟩ := mem_nhds_iff.mp hw
    rw [mem_map, nhds_prod_eq]
    refine mem_of_superset (prod_mem_prod (hv'.mem_nhds h₁v) hu) ?_
    rintro ⟨m, y⟩ ⟨hmV, hy⟩
    apply hfo
    have hsub : V ∩ range e ⊆ (fun t => A t y) ⁻¹' F := by
      rintro _ ⟨h, g, rfl⟩
      exact hb' (show (g, y) ∈ B ×ˢ U from ⟨hw' (hv h), hy⟩)
    exact closure_minimal hsub (hf'.preimage (horb y)) (hd.open_subset_closure_inter hv' hmV)
  rw [continuous_iff_continuousAt]
  rintro ⟨m, x⟩
  intro O hO
  have hh := mem_map.mp (atOne (A m x) hO)
  rw [nhds_prod_eq] at hh
  obtain ⟨W, hw, U, hu, hsub⟩ := mem_prod_iff.mp hh
  obtain ⟨V, hv, hvo, h₁v⟩ := mem_nhds_iff.mp hw
  obtain ⟨B, hb, hbo, hxb⟩ := mem_nhds_iff.mp hu
  have hg : Continuous (fun n : M => m * n⁻¹) := continuous_const.mul continuous_inv
  have h₁m : m * m⁻¹ ∈ V := by rwa [mul_inv_cancel]
  obtain ⟨_, ⟨hv', hb'⟩, g, rfl⟩ := mem_closure_iff.mp (hd m) _
    ((hvo.preimage hg).inter (hbo.preimage (horb x))) ⟨h₁m, hxb⟩
  have hA : Continuous (fun y => A (e g) y) :=
    hc.comp (continuous_const.prodMk continuous_id)
  rw [mem_map, nhds_prod_eq]
  filter_upwards [prod_mem_prod
    ((continuous_id.mul (continuous_const (y := (e g)⁻¹))).tendsto m (hvo.mem_nhds hv'))
    ((hA.tendsto x) (hbo.mem_nhds hb'))] with p hp
  have hp' : A (p.1 * (e g)⁻¹) (A (e g) p.2) ∈ O :=
    hsub (show (p.1 * (e g)⁻¹, A (e g) p.2) ∈ W ×ˢ U from ⟨hv hp.1, hb hp.2⟩)
  rw [← hm, inv_mul_cancel_right] at hp'
  exact hp'

/-- Extend a continuous action to a group carrying the Dieudonné completion. -/
theorem extend_action [UniformSpace X] [CompleteSpace X] [T2Space X]
    {a : G → X → X} (ha : IsGAction a) (he : IsDieudonneCompletion G M e) :
    ∃ A : M → X → X, IsGAction A ∧ ∀ g x, A (e g) x = a g x := by
  obtain ⟨hac, ha₁, ham⟩ := ha
  have hf (x : X) : Continuous fun g => a g x :=
    hac.comp (continuous_id.prodMk continuous_const)
  choose F hF hF' using fun x => extend_complete he (hf x)
  let A (m : M) (x : X) := F x m
  have hAe (g : G) (x : X) : A (e g) x = a g x := hF' x g
  have hd : DenseRange e := he.2.2.2.1
  have h₁ (x : X) : A 1 x = x := by rw [← map_one e, hAe, ha₁]
  have hright (m : M) (g : G) (x : X) : A (m * e g) x = A m (A (e g) x) := by
    refine congrFun (hd.equalizer ((hF x).comp (continuous_id.mul (continuous_const (y := e g))))
      (hF (A (e g) x)) ?_) m
    funext h
    change A (e h * e g) x = A (e h) (A (e g) x)
    rw [← map_mul, hAe, hAe, hAe, ham]
  have hc : Continuous (fun p : G × X => A (e p.1) p.2) := by simpa only [hAe] using hac
  have hj := continuous_of_continuous_orbits he.2.2.1 hd h₁ hright hF hc
  have hA (m : M) : Continuous (A m) := hj.comp (continuous_const.prodMk continuous_id)
  have hm (m n : M) (x : X) : A (m * n) x = A m (A n x) := by
    exact congrFun (hd.equalizer
      ((hF x).comp ((continuous_const (y := m)).mul continuous_id)) ((hA m).comp (hF x))
      (funext fun g => hright m g x)) n
  exact ⟨A, ⟨hj, h₁, hm⟩, hAe⟩

end Action

/-- TBE-OP-3567, for a Dieudonné complete k_R-space. -/
theorem action_kr : MoscowGroupActionDieudonneKRSpaceExtendsToDieudonne := by
  rintro G X _ _ _ a _ _ _ ⟨u, rfl, hu⟩ hX ha M _ _ e ht _ he
  have : T35Space X := hX.1
  exact extend_action ha he

/-- TBE-OP-3568, for a locally pseudocompact Dieudonné complete space. -/
theorem action_locally_pseudocompact :
    MoscowGroupActionDieudonneLocallyPseudocompactExtendsToDieudonne := by
  rintro G X _ _ _ a _ _ _ ⟨u, rfl, hu⟩ hX _ ha M _ _ e ht _ he
  exact extend_action ha he

end TopologyByExample.OpenProblems.Solutions.TbeOp3567

end
end _Consolidated_028

-- Source: TbeOp3572.lean
section _Consolidated_029

/-!
# The free topological group of a `σ`-discrete Tychonoff space is `σ`-discrete

We prove that if `X` is a Tychonoff space which is a countable union of discrete subspaces, then
its Markov free topological group `F(X)` is also a countable union of discrete subspaces.

Source question: A. V. Arhangel'skii and M. Tkachenko, *Topological Groups and Related
Structures* (2008), Open Problem 7.6.16 (the book was not read; the statement used is the one
recorded in our catalogue). The question is reported to have been answered positively by
P. Li, L.-H. Xie and C. Xue, Topology Appl. 230 (2017) 154–160 (not read). Here `σ`-discrete
means a countable union of discrete subspaces, not necessarily closed, as in the catalogue
wording; whether this is the book's notion was not checked.

The argument: write `X = ⋃ₙ Dₙ` with each `Dₙ` discrete and give each point `x` a colour `c x`
with `x ∈ D (c x)`. Every element of `F(X)` is the image of a reduced word, and we sort reduced
words by their pattern of signs and colours; there are countably many patterns. To see that the
elements coming from words with one pattern form a discrete set, fix a reduced word `L` and let
`A` be its set of letters. Choose pairwise disjoint open sets `O a ∋ a` (`a ∈ A`) with
`O a ∩ D (c a) = {a}`, and bump functions `u a` equal to `1` at `a` and vanishing off `O a`. In
the metric group of right-continuous step functions `ℝ → F(A)` supported in `[0, 1)`, the map
`x ↦ ∏_{a ∈ A} pulse (a, u a x)` is continuous, so it extends to a continuous homomorphism `Φ`
on `F(X)`. If a word `L'` with the same pattern gives an element whose image under `Φ` lies
within distance `1` of that of `L`, the two images agree at some time `t ∈ [0, 1)`; evaluating
there and comparing reduced words forces every letter of `L'` to lie in the corresponding set
`O a`, and in `D (c a)`, so `L' = L`. The argument was proposed by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean.
Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set FreeGroup TopologyByExample.OpenProblems.Solutions.TbeOp3572.StepGroup
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3572

variable {X : Type}

/-- The product of the pulses `pulse (of a) (u a x)` over the letters `a` of a list `l`. -/
def pulseMap (l : List X) (u : X → X → ℝ) (x : X) : Step (FreeGroup X) :=
  (l.map fun a => pulse (FreeGroup X) (of a) (u a x)).prod

/-- The product of pulses is continuous in the point when the bump functions are. -/
theorem continuous_pulseMap [TopologicalSpace X] (l : List X) (u : X → X → ℝ)
    (hu : ∀ a, Continuous (u a)) : Continuous (pulseMap l u) :=
  continuous_list_prod _ fun a _ => (continuous_pulse (of a)).comp (hu a)

/-- The value of the product of pulses at time `t`. -/
theorem evalHom_pulseMap (l : List X) (u : X → X → ℝ) (x : X) (t : ℝ) :
    evalHom _ t (pulseMap l u x) =
      (l.map fun a => if 0 ≤ t ∧ t < max 0 (min (u a x) 1) then of a else 1).prod := by
  rw [pulseMap, map_list_prod, List.map_map]
  rfl

/-- The word of nontrivial factors of a word of letters is that word. -/
theorem factorWord_map_some (W : List (X × Bool)) :
    factorWord (W.map fun p => (some p.1, p.2)) = W := by
  induction W with
  | nil => rfl
  | cons p W ih =>
    simp only [factorWord, List.map_cons, List.filterMap_cons, Option.map_some] at ih ⊢
    rw [ih]

/-- The signed version of a factor with positive sign is the factor with that sign. -/
theorem cond_factor (o : Option X) (b : Bool) :
    cond b (factor (o, true)) (factor (o, true))⁻¹ = factor (o, b) := by
  rcases o with _ | a
  · cases b <;> simp [factor_none]
  · cases b <;> simp [factor_some]

section Pulses

variable (A : Finset X) (O : X → Set X) (u : X → X → ℝ)
  (hdisj : (A : Set X).PairwiseDisjoint O)
  (hpos : ∀ a x, 0 < u a x → x ∈ O a)
include hdisj hpos

omit hdisj in
/-- A pulse factor that is nontrivial at some time lies in the corresponding open set. -/
theorem mem_of_ite_ne_one {a x : X} {t : ℝ}
    (h : (if 0 ≤ t ∧ t < max 0 (min (u a x) 1) then of a else 1) ≠ (1 : FreeGroup X)) :
    x ∈ O a := by
  refine hpos a x ?_
  by_contra hle
  rw [not_lt] at hle
  rw [max_eq_left (min_le_of_left_le hle)] at h
  split_ifs at h with h'
  · linarith [h'.1, h'.2]
  · exact h rfl

/-- At each time, the product of pulses is trivial or a single letter `a` with `x ∈ O a`. -/
theorem exists_evalHom_pulseMap (x : X) (t : ℝ) :
    ∃ o : Option X, evalHom _ t (pulseMap A.toList u x) = factor (o, true) ∧
      ∀ a, o = some a → x ∈ O a := by
  classical
  rw [evalHom_pulseMap]
  have huniq : ∀ a ∈ A.toList, ∀ b ∈ A.toList,
      (if 0 ≤ t ∧ t < max 0 (min (u a x) 1) then of a else (1 : FreeGroup X)) ≠ 1 →
      (if 0 ≤ t ∧ t < max 0 (min (u b x) 1) then of b else (1 : FreeGroup X)) ≠ 1 → a = b := by
    intro a ha b hb hga hgb
    by_contra hab
    exact Set.disjoint_left.1 (hdisj (Finset.mem_coe.2 (Finset.mem_toList.1 ha))
      (Finset.mem_coe.2 (Finset.mem_toList.1 hb)) hab) (mem_of_ite_ne_one O u hpos hga)
      (mem_of_ite_ne_one O u hpos hgb)
  rcases list_prod_map_eq_of_unique
      (fun a => if 0 ≤ t ∧ t < max 0 (min (u a x) 1) then of a else (1 : FreeGroup X))
      A.toList A.nodup_toList huniq with h | ⟨a, -, hga, h⟩
  · exact ⟨none, by rw [h, factor_none], by simp⟩
  · refine ⟨some a, ?_, ?_⟩
    · rw [h, factor_some, Bool.cond_true]
      split_ifs at hga ⊢
      · rfl
      · exact absurd rfl hga
    · rintro b ⟨⟩
      exact mem_of_ite_ne_one O u hpos hga

/-- At a time in `[0, 1)`, the product of pulses at a letter `a ∈ A` is `of a`. -/
theorem evalHom_pulseMap_self (haO : ∀ a ∈ A, a ∈ O a) (hua : ∀ a ∈ A, u a a = 1) {a : X}
    (ha : a ∈ A) {t : ℝ} (ht : t ∈ Ico (0 : ℝ) 1) :
    evalHom _ t (pulseMap A.toList u a) = of a := by
  classical
  rw [evalHom_pulseMap, list_prod_map_eq_of_forall_ne _ a _ A.nodup_toList
    (Finset.mem_toList.2 ha) fun b hb hba => ?_]
  · simp only [ht.1, hua a ha, min_self, zero_le_one, sup_of_le_right, ht.2, and_self, ↓reduceIte]
  · by_contra hgb
    exact Set.disjoint_left.1 (hdisj (Finset.mem_coe.2 ha)
      (Finset.mem_coe.2 (Finset.mem_toList.1 hb)) (Ne.symm hba)) (haO a ha)
      (mem_of_ite_ne_one O u hpos hgb)

end Pulses

/-- **Arhangel'skii–Tkachenko, Open Problem 7.6.16.** The Markov free topological group of a
`σ`-discrete Tychonoff space is `σ`-discrete. -/
theorem proved : SigmaDiscreteSpaceFreeGroupSigmaDiscrete := by
  intro X G _ _ _ ι hX hσ hF
  classical
  obtain ⟨D, hDcov, hD⟩ := hσ
  have hc : ∀ x, ∃ n, x ∈ D n := fun x => mem_iUnion.1 (hDcov ▸ mem_univ x)
  choose c hc using hc
  have hsurj := lift_surjective hF
  obtain ⟨-, -, -, hU⟩ := hF
  let E : List (Bool × ℕ) → Set G := fun s =>
    {g | ∃ L : List (X × Bool), reduce L = L ∧ L.map (fun p => (p.2, c p.1)) = s ∧
      lift ι (mk L) = g}
  refine isSigmaDiscreteSpace_of_cover E (fun g => ?_) (fun s => ?_)
  · obtain ⟨z, rfl⟩ := hsurj g
    exact ⟨_, z.toWord, reduce_toWord z, rfl, by rw [mk_toWord]⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.2 ?_
  rintro g ⟨L, hLred, rfl, rfl⟩
  set A : Finset X := (L.map Prod.fst).toFinset
  obtain ⟨O, u, -, hdisj, haO, hOD, hu, -, hua, hpos⟩ := exists_isolating D hD c hc A
  set f := pulseMap A.toList u
  obtain ⟨Φ, ⟨hΦc, hΦ⟩, -⟩ :=
    hU (Step (FreeGroup X)) inferInstance inferInstance f (continuous_pulseMap _ _ hu)
  -- Evaluating `Φ` at time `t` on the image of a word.
  have heval : ∀ (t : ℝ) (w : List (X × Bool)), evalHom _ t (Φ (lift ι (mk w))) =
      (w.map fun p => cond p.2 (evalHom _ t (f p.1)) (evalHom _ t (f p.1))⁻¹).prod := by
    intro t w
    have hcomp : (evalHom _ t).comp (Φ.comp (lift ι)) = lift fun x => evalHom _ t (f x) :=
      FreeGroup.ext_hom _ _ fun x => by simp only [MonoidHom.coe_comp, Function.comp_apply,
          lift_apply_of, hΦ, evalHom_apply]
    rw [← lift_mk (f := fun x => evalHom _ t (f x)), ← hcomp]
    rfl
  -- The value at `L` itself.
  have hL : ∀ t ∈ Ico (0 : ℝ) 1, evalHom _ t (Φ (lift ι (mk L))) = mk L := by
    intro t ht
    rw [heval]
    have : (L.map fun p => cond p.2 (evalHom _ t (f p.1)) (evalHom _ t (f p.1))⁻¹) =
        (L.map fun p => (some p.1, p.2)).map factor := by
      rw [List.map_map]
      refine List.map_congr_left fun p hp => ?_
      have hpA : p.1 ∈ A := List.mem_toFinset.2 (List.mem_map_of_mem hp)
      simp only [Function.comp_apply, factor_some]
      rw [evalHom_pulseMap_self A O u hdisj hpos haO hua hpA ht]
    rw [this, prod_map_factor, factorWord_map_some]
  refine ⟨Φ ⁻¹' Metric.ball (Φ (lift ι (mk L))) 1, Metric.isOpen_ball.preimage hΦc, ?_⟩
  ext g'
  constructor
  · rintro ⟨hball, L', hL'red, hpat, rfl⟩
    obtain ⟨t, ht, heq⟩ := exists_eq_of_dist_lt_one (Metric.mem_ball.1 hball)
    have heq' : evalHom _ t (Φ (lift ι (mk L'))) = evalHom _ t (Φ (lift ι (mk L))) := heq
    choose o ho hoO using fun x => exists_evalHom_pulseMap A O u hdisj hpos x t
    rw [hL t ht, heval] at heq'
    have hprod : (L'.map fun p => cond p.2 (evalHom _ t (f p.1)) (evalHom _ t (f p.1))⁻¹) =
        (L'.map fun p => (o p.1, p.2)).map factor := by
      rw [List.map_map]
      refine List.map_congr_left fun p _ => ?_
      rw [Function.comp_apply, show evalHom _ t (f p.1) = factor (o p.1, true) from ho p.1,
        cond_factor]
    rw [hprod, prod_map_factor] at heq'
    have hlen : L'.length = L.length := by
      simpa only [List.length_map] using congrArg List.length hpat
    have hword := eq_map_of_mk_factorWord hLred heq' (by simpa only [List.length_map] using hlen)
    have hLL : L' = L := by
      refine List.ext_getElem hlen fun i h1 h2 => ?_
      have e1 := congrArg (fun l => l[i]?) hword
      have e2 := congrArg (fun l => l[i]?) hpat
      simp only [List.getElem?_map, List.getElem?_eq_getElem h1, List.getElem?_eq_getElem h2,
        Option.map_some, Option.some.injEq, Prod.mk.injEq] at e1 e2
      have hxA : L[i].1 ∈ A := List.mem_toFinset.2 (List.mem_map_of_mem (List.getElem_mem h2))
      have hx' : L'[i].1 ∈ O L[i].1 ∩ D (c L[i].1) :=
        ⟨hoO _ _ e1.1, e2.2 ▸ hc _⟩
      exact Prod.ext (hOD _ hxA hx') e1.2
    subst hLL
    rfl
  · rintro rfl
    exact ⟨Metric.mem_ball_self one_pos, L, hLred, rfl, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3572

end
end
end _Consolidated_029

-- Source: FreeBoolean/ObstructionCantor.lean
section _Consolidated_030

/-!
# The Cantor set with rays made open

Let `K ⊆ ℝ` be Cantor's middle-thirds set. `CantorLeft` is `K` with every left ray
`(-∞, t] ∩ K`, `t ∈ K`, made open (`K(∅]` in Reznichenko's notation), and `CantorRight` is `K`
with every right ray `[t, ∞) ∩ K` made open (`K[∅)`). Both are separable, first countable,
Hausdorff, zero-dimensional (hence Tychonoff) spaces, and the function `(x, y) ↦ [y < x]` is
continuous on `CantorLeft × CantorRight` (`continuous_cantorHalfGraph`) but not separately
factorizable through spaces with a countable network
(`not_isSepCnwFactorizable_cantorHalfGraph`), because `K` is uncountable. Consequently, if
`CantorLeft` and `CantorRight` are continuous images (for instance retracts) of groups `G` and
`H`, then `G × H` is not `ℝ`-factorizable (`not_isRFactorizableGroup_prod_of_cantor`), and as a
paratopological group it is not `ℝ₃`-factorizable
(`not_isRThreeFactorizableParatop_prod_of_cantor`).

The topology of `CantorLeft` is generated by the Euclidean topology of `K` together with the left
rays, which are closed in the Euclidean topology (`rayTopology_eq_inf_generateFrom`).

## References

* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (§3).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.FreeBoolean

universe u w

/-- A totally disconnected subset of `ℝ` has dense complement. -/
theorem dense_compl_of_isTotallyDisconnected {S : Set ℝ} (hS : IsTotallyDisconnected S) :
    Dense Sᶜ := by
  rw [← interior_eq_empty_iff_dense_compl, eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨a, b, ⟨hax, hxb⟩, hab⟩ :=
    mem_nhds_iff_exists_Ioo_subset.1 (mem_interior_iff_mem_nhds.1 hx)
  have hsub := hS _ hab isPreconnected_Ioo
  have hm : (x + b) / 2 ∈ Ioo a b := ⟨by linarith, by linarith⟩
  have := hsub ⟨hax, hxb⟩ hm
  linarith

/-- The Cantor set has dense complement. -/
theorem dense_compl_cantorSet : Dense cantorSetᶜ :=
  dense_compl_of_isTotallyDisconnected (totallyDisconnectedSpace_subtype_iff.1
    cantorSetHomeomorphNatToBool.symm.totallyDisconnectedSpace)

/-- The Cantor set is uncountable. -/
theorem not_countable_cantorSet : ¬ cantorSet.Countable := by
  intro h
  have : Countable cantorSet := h.to_subtype
  have : Countable (ℕ → Bool) := cantorSetHomeomorphNatToBool.symm.injective.countable
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨m, hm⟩ := hf fun n => !f n n
  have := congr_fun hm m
  cases h : f m m <;> simp [h] at this

/-- The Cantor set with every left ray `(-∞, t] ∩ K`, `t ∈ K`, made open (`K(∅]` in
Reznichenko's notation). -/
abbrev CantorLeft : Type := LeftRays cantorSet cantorSet

/-- The Cantor set with every right ray `[t, ∞) ∩ K`, `t ∈ K`, made open (`K[∅)` in
Reznichenko's notation). -/
abbrev CantorRight : Type := RightRays cantorSet cantorSet

instance : ZeroDimensionalSpace CantorLeft := RaySpace.zeroDimensionalSpace dense_compl_cantorSet

instance : ZeroDimensionalSpace CantorRight :=
  RaySpace.zeroDimensionalSpace (α := ℝᵒᵈ) dense_compl_cantorSet

example : T2Space CantorLeft := inferInstance
example : T35Space CantorLeft := inferInstance
example : SeparableSpace CantorLeft := inferInstance
example : FirstCountableTopology CantorLeft := inferInstance
example : T2Space CantorRight := inferInstance
example : T35Space CantorRight := inferInstance
example : SeparableSpace CantorRight := inferInstance
example : FirstCountableTopology CantorRight := inferInstance

/-- Reznichenko's function `(x, y) ↦ [y < x]` on `CantorLeft × CantorRight`. -/
noncomputable abbrev cantorHalfGraph : CantorLeft × CantorRight → ℝ :=
  halfGraph cantorSet cantorSet cantorSet cantorSet

theorem continuous_cantorHalfGraph : Continuous cantorHalfGraph :=
  continuous_halfGraph fun _ hc => ⟨hc.1, hc.2⟩

theorem not_isSepCnwFactorizable_cantorHalfGraph :
    ¬ IsSepCnwFactorizable.{0, 0, w} cantorHalfGraph :=
  not_isSepCnwFactorizable_halfGraph (by rw [inter_self]; exact not_countable_cantorSet)

/-- **Reznichenko's obstruction for the Cantor set** (topological groups). If `CantorLeft` and
`CantorRight` are continuous images (for instance retracts) of groups `G` and `H`, then the group
`G × H` is not `ℝ`-factorizable. -/
theorem not_isRFactorizableGroup_prod_of_cantor {G H : Type u} [Group G] [Group H]
    [TopologicalSpace G] [TopologicalSpace H] {r₁ : G → CantorLeft} {r₂ : H → CantorRight}
    (hr₁ : Continuous r₁) (hr₂ : Continuous r₂) (hs₁ : Surjective r₁) (hs₂ : Surjective r₂) :
    ¬ IsRFactorizableGroup (G × H) :=
  not_isRFactorizableGroup_prod_of_rays hr₁ hr₂ hs₁ hs₂
    (by rw [inter_self]; exact not_countable_cantorSet) fun _ hc => ⟨hc.1, hc.2⟩

/-- **Reznichenko's obstruction for the Cantor set** (paratopological groups). If `CantorLeft`
and `CantorRight` are continuous images (for instance retracts) of groups `G` and `H`, then the
paratopological group `G × H` is not `ℝ₃`-factorizable. -/
theorem not_isRThreeFactorizableParatop_prod_of_cantor {G H : Type} [Group G] [Group H]
    [TopologicalSpace G] [TopologicalSpace H] {r₁ : G → CantorLeft} {r₂ : H → CantorRight}
    (hr₁ : Continuous r₁) (hr₂ : Continuous r₂) (hs₁ : Surjective r₁) (hs₂ : Surjective r₂) :
    ¬ IsRThreeFactorizableParatop (G × H) :=
  not_isRThreeFactorizableParatop_prod_of_rays hr₁ hr₂ hs₁ hs₂
    (by rw [inter_self]; exact not_countable_cantorSet) fun _ hc => ⟨hc.1, hc.2⟩

end TopologyByExample.FreeBoolean

end
end _Consolidated_030

-- Source: FreeGroups/FreeTychParatopExists.lean
section _Consolidated_031

/-!
# Existence of free Tychonoff paratopological groups over zero-dimensional spaces

For a zero-dimensional `T₀` space `X`, the group `FreeTychParatop X` satisfies the universal
property `IsFreeTychParatopGroup` of the free Tychonoff paratopological group: it is a Tychonoff
paratopological group, the generator map is an embedding, and every continuous map from `X` to a
Tychonoff paratopological group extends uniquely to a continuous homomorphism
(`FreeTychParatop.isFreeTychParatopGroup`). In particular such a group exists over the one-point
compactification of every discrete space (`FreeTychParatop.isFreeTychParatopGroup_onePoint`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.FreeTychParatop

/-- Over a zero-dimensional `T₀` space, `FreeTychParatop X` is a free Tychonoff paratopological
group. -/
theorem isFreeTychParatopGroup (X : Type) [TopologicalSpace X] [ZeroDimensionalSpace X]
    [T0Space X] : IsFreeTychParatopGroup X (FreeTychParatop X) ι := by
  refine ⟨continuous_mul, inferInstance, isEmbedding_ι, fun H _ _ hH _ f hf => ?_⟩
  have : ContinuousMul H := ⟨hH⟩
  refine ⟨lift f, ⟨continuous_lift hf, lift_ι f⟩, fun φ hφ => hom_ext fun x => ?_⟩
  rw [hφ.2 x, lift_ι]

/-- A free Tychonoff paratopological group exists over the one-point compactification of a
discrete space. -/
theorem isFreeTychParatopGroup_onePoint (D : Type) [TopologicalSpace D] [DiscreteTopology D] :
    IsFreeTychParatopGroup (OnePoint D) (FreeTychParatop (OnePoint D)) ι :=
  have := FreeParatopCompact.zeroDimensionalSpace_onePoint (D := D)
  isFreeTychParatopGroup (OnePoint D)

end TopologyByExample.FreeTychParatop

end
end _Consolidated_031
