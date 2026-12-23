/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CpDefinitions
public import TopologyByExample.Theorems.TopologicalGroupDefinitions
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Order.Zorn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.Ultrafilter

/-!
# Every subgroup of `C_p(K)` is `ℝ`-factorizable for compact `K`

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
open TopologyByExample

namespace TopologyByExample.CompactCpRFactorizable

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
    ext; simp [box]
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
    RFactorizableGroup G := by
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
space is `ℝ`-factorizable. -/
public theorem rFactorizableGroup_of_subgroup_cpSpace_compact :
    ∀ (X G : Type) [TopologicalSpace X] [CommGroup G] [TopologicalSpace G],
      CompactSpace X → T2Space X → IsTopologicalGroup G → T2Space G →
      (∃ e : G ≃ₜ CpSpace X, ∀ a b : G, ∀ x : X,
        (e (a * b)).val x = (e a).val x + (e b).val x) →
      ∀ H : Subgroup G, RFactorizableGroup H := by
  rintro X G _ _ _ _ _ _ _ ⟨e, he⟩ H
  let b := fun x : H ↦ (e x.val).val
  apply factor b
  · exact IsEmbedding.subtypeVal.comp (e.isEmbedding.comp IsEmbedding.subtypeVal)
  · rintro _ ⟨x, rfl⟩
    obtain ⟨M, hM⟩ := (isCompact_range (e x.val).property.abs).bddAbove
    obtain ⟨m, hm⟩ := exists_nat_gt M
    exact ⟨m, fun t ↦ (hM (mem_range_self t)).trans hm.le⟩
  · exact fun x y ↦ funext (he x.val y.val)

end TopologyByExample.CompactCpRFactorizable
