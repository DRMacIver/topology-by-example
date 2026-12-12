/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Spaces.RadialInterval

/-!
# Networks in the radial interval topology

Work in the presentation as a wedge of uncountably many lines.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RadialInterval

open Collapse

/-- The common point of the lines in the wedge. -/
def vertex : Wedge := mk zeroSet (0, Slope.vertical)

/-- The line of direction d in the wedge. -/
def branch (d : Slope) (t : ℝ) : Wedge := mk zeroSet (t, d)

/-- Each branch parametrization is continuous. -/
theorem continuous_branch (d : Slope) : Continuous (branch d) :=
  continuous_mk.comp (continuous_id.prodMk continuous_const)

/-- All zero coordinates give the same point. -/
theorem branch_zero (d : Slope) : branch d 0 = vertex := mk_eq_mk_of_mem rfl rfl

/-- For a fixed real basic set bounded away from zero the copies on all lines are locally finite. -/
theorem locallyFinite_branches {B : Set ℝ} (hb : 0 ∉ closure B) :
    LocallyFinite (fun d ↦ branch d '' B) := by
  intro q
  obtain ⟨⟨t, d⟩, rfl⟩ := surjective_mk q
  by_cases ht : t = 0
  · subst t
    let E : Set (ℝ × Slope) := closure B ×ˢ univ
    have hc : IsClosed (mk zeroSet '' E) :=
      isClosedMap_mk isClosed_zeroSet _ (isClosed_closure.prod isClosed_univ)
    have hn : mk zeroSet (0, d) ∉ mk zeroSet '' E := by
      rintro ⟨p, hp, he⟩
      exact hb ((show p.1 = 0 from mem_of_mk_eq_mk_of_mem he rfl) ▸ hp.1)
    refine ⟨_, hc.isOpen_compl.mem_nhds hn, (finite_empty).subset ?_⟩
    rintro e ⟨_, ⟨x, hx, rfl⟩, h⟩
    exact (h ⟨(x, e), ⟨subset_closure hx, trivial⟩, rfl⟩).elim
  · let V : Set (ℝ × Slope) := {0}ᶜ ×ˢ {d}
    have ho : IsOpen (mk zeroSet '' V) := isOpen_image_mk
      (isOpen_compl_singleton.prod (isOpen_discrete _)) fun _ hv ha ↦ (hv.1 ha).elim
    refine ⟨_, ho.mem_nhds (mem_image_of_mem _ (show (t, d) ∈ V from ⟨ht, rfl⟩)),
      (finite_singleton d).subset ?_⟩
    rintro e ⟨_, ⟨x, hx, rfl⟩, p, hp, he⟩
    have he' : p = (x, e) := eq_of_mk_eq_mk_of_notMem he hp.1
    subst p
    exact hp.2

/-- The noncentral basic sets and the central singleton form a σ-locally finite network. -/
theorem sigmaLocallyFiniteNetwork : SigmaLocallyFiniteNetwork RadialInterval := by
  classical
  apply (SigmaLocallyFiniteNetwork.invariant homeomorphWedge).mpr
  obtain ⟨b, hb⟩ := exists_seq_basis ℝ
  let L := fun n ↦ if 0 ∈ closure (b n) then ∅ else range fun d ↦ branch d '' b n
  let C := fun n ↦ Nat.casesOn (motive := fun _ ↦ Set (Set Wedge)) n {({vertex} : Set Wedge)} L
  refine ⟨⟨C, ?_, ?_⟩⟩
  · intro q U ho hx
    obtain ⟨⟨t, d⟩, rfl⟩ := surjective_mk q
    change branch d t ∈ U at hx
    change ∃ V ∈ ⋃ n, C n, branch d t ∈ V ∧ V ⊆ U
    by_cases ht : t = 0
    · rw [ht, branch_zero] at hx ⊢
      exact ⟨{vertex}, mem_iUnion.mpr ⟨0, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩
    have hn : branch d ⁻¹' U ∩ {0}ᶜ ∈ 𝓝 t :=
      inter_mem ((ho.preimage (continuous_branch d)).mem_nhds hx)
        (isOpen_compl_singleton.mem_nhds ht)
    obtain ⟨_, ⟨n, rfl⟩, htn, hs⟩ := hb.exists_closure_subset hn
    have hz : 0 ∉ closure (b n) := fun h ↦ (hs h).2 rfl
    refine ⟨_, mem_iUnion.mpr ⟨n + 1, ?_⟩, mem_image_of_mem (branch d) htn,
      image_subset_iff.mpr fun _ h ↦ (hs (subset_closure h)).1⟩
    change branch d '' b n ∈ L n
    rw [show L n = _ from ite_eq_right hz]
    exact mem_range_self d
  · rintro (_ | n)
    · change LocallyFinite (fun b : ({({vertex} : Set Wedge)} : Set (Set Wedge)) ↦ b.val)
      exact locallyFinite_of_finite _
    · change LocallyFinite (fun b : L n ↦ b.val)
      by_cases hz : 0 ∈ closure (b n)
      · rw [show L n = ∅ from ite_eq_left hz]
        exact locallyFinite_of_finite _
      · rw [show L n = _ from ite_eq_right hz]
        exact (locallyFinite_branches hz).on_range

/-- The directions met away from the vertex. -/
def directions (A : Set Wedge) : Set Slope := {d | ∃ t ≠ 0, branch d t ∈ A}

/-- Choose distinct directions from an infinite set at each step. -/
private noncomputable def select (D : ℕ → Set Slope) (h : ∀ n, (D n).Infinite) :
    ℕ → Slope
  | n => ((h n).exists_notMem_finite (finite_range fun i : Fin n ↦ select D h i.val)).choose

private theorem select_spec (D : ℕ → Set Slope) (h : ∀ n, (D n).Infinite) (n : ℕ) :
    select D h n ∈ D n ∧ ∀ m < n, select D h m ≠ select D h n := by
  have hs :=
    ((h n).exists_notMem_finite (finite_range fun i : Fin n ↦ select D h i.val)).choose_spec
  rw [select]
  exact ⟨hs.1, fun m hm he ↦ hs.2 ⟨⟨m, hm⟩, he⟩⟩

/-- A countable family of sets meeting infinitely many directions can be pierced by a closed
set missing the vertex. -/
theorem closed_transversal {N : Set (Set Wedge)} (hc : N.Countable)
    (hn : ∀ A ∈ N, (directions A).Infinite) :
    ∃ F : Set Wedge, IsClosed F ∧ vertex ∉ F ∧ ∀ A ∈ N, (A ∩ F).Nonempty := by
  rcases N.eq_empty_or_nonempty with rfl | hh
  · exact ⟨∅, isClosed_empty, notMem_empty _, by simp⟩
  obtain ⟨A, ha⟩ := hc.exists_surjective hh
  let D := fun n ↦ directions (A n).val
  have hd (n : ℕ) : (D n).Infinite := hn _ (A n).property
  let d := select D hd
  have hi : Function.Injective d := by
    intro i j he
    rcases lt_trichotomy i j with h | h | h
    · exact ((select_spec D hd j).2 i h he).elim
    · exact h
    · exact ((select_spec D hd i).2 j h he.symm).elim
  choose t ht htA using fun n ↦ (show ∃ t ≠ 0, branch (d n) t ∈ (A n).val from
    (select_spec D hd n).1)
  let S := range fun n ↦ (t n, d n)
  have hs : IsClosed S := by
    refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)
    rintro ⟨r, u⟩ hr
    let T := {x : ℝ | (x, u) ∈ S}
    have hT : T.Subsingleton := by
      rintro x ⟨i, he⟩ y ⟨j, he'⟩
      obtain ⟨rfl, hu⟩ := Prod.mk.inj he
      obtain ⟨rfl, hu'⟩ := Prod.mk.inj he'
      rw [hi (hu.trans hu'.symm)]
    refine mem_of_superset ((hT.isClosed.isOpen_compl.prod (isOpen_discrete {u})).mem_nhds
      (show (r, u) ∈ Tᶜ ×ˢ {u} from ⟨hr, rfl⟩)) ?_
    rintro ⟨x, v⟩ ⟨h, hv⟩
    exact (show v = u from hv).symm ▸ h
  refine ⟨_, isClosedMap_mk isClosed_zeroSet S hs, ?_, ?_⟩
  · rintro ⟨_, ⟨n, rfl⟩, he⟩
    exact ht n (mem_of_mk_eq_mk_of_mem he rfl)
  · intro B hb
    obtain ⟨n, he⟩ := ha ⟨B, hb⟩
    have hm : branch (d n) (t n) ∈ B := by
      have h := htA n
      rwa [he] at h
    exact ⟨_, hm, _, mem_range_self n, rfl⟩

/-- A k-network must provide a member accumulating at the vertex along a prescribed branch. -/
theorem exists_member_on_branch {N : Set (Set Wedge)} (hn : IsKNetwork N)
    (d : Slope) {U : Set Wedge} (ho : IsOpen U) (hv : vertex ∈ U) :
    ∃ A ∈ N, vertex ∈ closure A ∧ A ⊆ U ∧ d ∈ directions A := by
  have hx : branch d ⁻¹' U ∈ 𝓝 0 :=
    (ho.preimage (continuous_branch d)).mem_nhds (show branch d 0 ∈ U by rwa [branch_zero])
  obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp hx
  let r := ε / 2
  have hr : 0 < r := half_pos hε
  have hs : branch d '' Icc 0 r ⊆ U := by
    refine image_subset_iff.mpr fun t ht ↦ he ?_
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_nonneg ht.1]
    exact ht.2.trans_lt (half_lt_self hε)
  obtain ⟨F, hf, hfin, hc, hu⟩ := hn _ (isCompact_Icc.image (continuous_branch d)) U ho hs
  let G := {A ∈ F | d ∈ directions A}
  have hsub : branch d '' Ioc 0 r ⊆ ⋃₀ G := by
    rintro _ ⟨t, ht, rfl⟩
    obtain ⟨A, ha, hm⟩ := mem_sUnion.mp (hc (mem_image_of_mem _ (Ioc_subset_Icc_self ht)))
    exact mem_sUnion.mpr ⟨A, ⟨ha, t, ht.1.ne', hm⟩, hm⟩
  have hmem : vertex ∈ closure (⋃₀ G) :=
    closure_mono hsub (image_closure_subset_closure_image (continuous_branch d)
      ⟨0, by rw [closure_Ioc hr.ne]; exact ⟨le_rfl, hr.le⟩, branch_zero d⟩)
  have hg : G.Finite := hfin.subset fun _ h ↦ h.1
  rw [hg.closure_sUnion] at hmem
  obtain ⟨A, ha, hcl⟩ := mem_iUnion₂.mp hmem
  exact ⟨A, hf ha.1, hcl, (subset_sUnion_of_mem ha.1).trans hu, ha.2⟩

/-- No σ-locally finite k-network exists on the radial interval space. -/
theorem not_sigmaLocallyFiniteKNetwork : ¬SigmaLocallyFiniteKNetwork RadialInterval := by
  intro h
  obtain ⟨B, hn, hb⟩ := (SigmaLocallyFiniteKNetwork.invariant homeomorphWedge).mp h
  let N := {A ∈ ⋃ n, B n | vertex ∈ closure A}
  have hc : N.Countable := by
    have hf (n : ℕ) := ((hb n).closure.point_finite vertex).countable.image Subtype.val
    refine (countable_iUnion hf).mono ?_
    rintro A ⟨ha, hv⟩
    obtain ⟨n, hA⟩ := mem_iUnion.mp ha
    exact mem_iUnion.mpr ⟨n, ⟨A, hA⟩, hv, rfl⟩
  let M := {A ∈ N | (directions A).Infinite}
  obtain ⟨F, hF, hv, hp⟩ := closed_transversal (N := M) (hc.mono fun _ h ↦ h.1)
    (fun _ h ↦ h.2)
  have hfin (A : Set Wedge) (ha : A ∈ N \ M) : (directions A).Countable :=
    Set.Finite.countable (by_contra fun hh ↦ ha.2 ⟨ha.1, hh⟩)
  have hd := (hc.mono (sdiff_subset (t := M))).biUnion hfin
  have hall : (univ : Set Slope).Countable := by
    refine hd.mono fun d _ ↦ ?_
    obtain ⟨A, ha, hv', hu, hda⟩ := exists_member_on_branch hn d hF.isOpen_compl hv
    refine mem_iUnion₂.mpr ⟨A, ⟨⟨ha, hv'⟩, fun hm ↦ ?_⟩, hda⟩
    obtain ⟨x, hx, hxf⟩ := hp A hm
    exact hu hx hxf
  have := countable_univ_iff.mp hall
  exact Cardinal.not_countable_real (countable_univ_iff.mpr injective_slope.countable)

end TopologyByExample.RadialInterval
