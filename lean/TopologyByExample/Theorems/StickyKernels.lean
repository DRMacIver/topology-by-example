/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.MetaLindelofPoints
public import TopologyByExample.Theorems.SparseTwin062
import Mathlib.Data.Set.Finite.Range
import Mathlib.Order.Zorn
import Mathlib.Tactic.TypeStar

/-!
# Sticky sets from a point-countable cover

Assume each point specialises to a closed point. A point-countable
open cover by sets way below the whole space makes the space a D-space.
For a subordinate assignment build a maximal sticky kernel. Any point
left uncovered would start a countable enlargement in finite stages,
eventually covering every cover member that meets the enlargement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.VanDouwenDSpace

variable {X : Type*} [TopologicalSpace X] {N : X → Set X}

private def covered (N : X → Set X) (D : Set X) := ⋃ d ∈ D, N d

private structure Sticky (N : X → Set X) (D : Set X) : Prop where
  closed : ∀ d ∈ D, IsClosed ({d} : Set X)
  finite : ∀ d ∈ D, (N d ∩ D).Finite
  stick : ∀ x, (N x ∩ D).Nonempty → x ∈ covered N D

private def Extends (N : X → Set X) (A B : Set X) : Prop :=
  A ⊆ B ∧ ∀ x ∈ A, N x ∩ B ⊆ A

omit [TopologicalSpace X] in
private theorem Extends.trans {A B C : Set X} (h : Extends N A B) (k : Extends N B C) :
    Extends N A C :=
  ⟨h.1.trans k.1, fun x hx _ hy ↦ h.2 x hx ⟨hy.1, k.2 x (h.1 hx) hy⟩⟩

private theorem maximal_sticky (N : X → Set X) :
    ∃ D, Sticky N D ∧ ∀ E, Sticky N E → Extends N D E → E ⊆ D := by
  let S := {D : Set X // Sticky N D}
  let r (A B : S) := Extends N A.val B.val
  have upper (c : Set S) (hc : IsChain r c) : ∃ B : S, ∀ A ∈ c, r A B := by
    let B := ⋃ A ∈ c, A.val
    have ext (A : S) (ha : A ∈ c) : Extends N A.val B := by
      refine ⟨subset_biUnion_of_mem ha, fun x hx y hy ↦ ?_⟩
      obtain ⟨C, hc', hyc⟩ := mem_iUnion₂.mp hy.2
      by_cases he : A = C
      · exact he.symm ▸ hyc
      rcases hc ha hc' he with h | h
      · exact h.2 x hx ⟨hy.1, hyc⟩
      exact h.1 hyc
    have hs : Sticky N B := by
      constructor
      · intro d hd
        obtain ⟨A, _, ha⟩ := mem_iUnion₂.mp hd
        exact A.property.closed d ha
      · intro d hd
        obtain ⟨A, ha, hda⟩ := mem_iUnion₂.mp hd
        exact (A.property.finite d hda).subset fun _ h ↦ ⟨h.1, (ext A ha).2 d hda h⟩
      · rintro x ⟨d, hdx, hd⟩
        obtain ⟨A, ha, hda⟩ := mem_iUnion₂.mp hd
        obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (A.property.stick x ⟨d, hdx, hda⟩)
        exact mem_iUnion₂.mpr ⟨y, (ext A ha).1 hy, hxy⟩
    exact ⟨⟨B, hs⟩, ext⟩
  obtain ⟨D, hd⟩ := exists_maximal_of_chains_bounded upper (fun h k ↦ Extends.trans h k)
  exact ⟨D.val, D.property, fun E he hx ↦ (hd ⟨E, he⟩ hx).1⟩

private theorem finite_on_remainder (hn : ∀ x, x ∈ N x ∧ IsOpen (N x))
    (hp : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))
    {V : Set X} (hv : WayBelowOpen V univ) {R : Set X} (hr : IsClosed R) :
    ∃ D : Set X, D.Finite ∧ (∀ d ∈ D, d ∈ R ∧ IsClosed ({d} : Set X)) ∧
      R ∩ V ⊆ covered N D := by
  let P := {p ∈ R | IsClosed ({p} : Set X)}
  let U := insert Rᶜ (N '' P)
  have ho : ∀ u ∈ U, IsOpen u := by
    rintro _ (rfl | ⟨x, _, rfl⟩)
    · exact hr.isOpen_compl
    exact (hn x).2
  have hc : univ ⊆ ⋃₀ U := by
    intro x _
    by_cases hx : x ∈ R
    · obtain ⟨p, hxp, hpc⟩ := hp x
      have hs := specializes_iff_mem_closure.mpr hxp
      exact mem_sUnion.mpr ⟨_, Or.inr (mem_image_of_mem N (show p ∈ P from
        ⟨hs.mem_closed hr hx, hpc⟩)), hs.mem_open (hn p).2 (hn p).1⟩
    exact mem_sUnion.mpr ⟨Rᶜ, Or.inl rfl, hx⟩
  obtain ⟨F, hf, hfin, hcov⟩ := hv.2 U ho hc
  obtain ⟨D, hd, hfd, he⟩ := (hfin.inter_of_left (N '' P)).exists_subset_finite_image_eq
    (show F ∩ N '' P ⊆ N '' P from inter_subset_right)
  refine ⟨D, hfd, fun _ h ↦ hd h, fun x hx ↦ ?_⟩
  obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hcov hx.2)
  have h : u ∈ N '' D := by
    rw [he]
    exact ⟨hu, (hf hu).resolve_left fun hh ↦ (hh ▸ hxu : x ∈ Rᶜ) hx.1⟩
  obtain ⟨d, hd, rfl⟩ := h
  exact mem_iUnion₂.mpr ⟨d, hd, hxu⟩

private theorem enlarge (hn : ∀ x, x ∈ N x ∧ IsOpen (N x))
    (hp : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))
    (W : X → ℕ → Set X) (hw : ∀ d n, WayBelowOpen (W d n) univ)
    (hstar : ∀ x d, d ∈ N x → ∃ n, x ∈ W d n)
    {D : Set X} (hd : Sticky N D) {p : X} (hpc : IsClosed ({p} : Set X))
    (hpout : p ∉ covered N D) :
    ∃ B, Sticky N B ∧ Extends N D B ∧ p ∈ B := by
  classical
  let R (E : Set X) := (covered N (D ∪ E))ᶜ
  have hr (E : Set X) : IsClosed (R E) :=
    (isOpen_biUnion fun d (_ : d ∈ D ∪ E) ↦ (hn d).2).isClosed_compl
  choose T ht hsub hcov using fun (E : Set X) d n ↦
    finite_on_remainder hn hp (hw d n) (hr E)
  let E : ℕ → Set X := Nat.rec {p} fun n A ↦ A ∪ ⋃ d ∈ A, ⋃ j ≤ n, T A d j
  have eq (n : ℕ) : E (n + 1) = E n ∪ ⋃ d ∈ E n, ⋃ j ≤ n, T (E n) d j := rfl
  have mono : Monotone E := monotone_nat_of_le_succ fun n ↦ by
    rw [eq]
    exact subset_union_left
  have fin (n : ℕ) : (E n).Finite := by
    induction n with
    | zero => exact finite_singleton p
    | succ n ih =>
      rw [eq]
      exact ih.union (ih.biUnion fun d _ ↦ (finite_Iic n).biUnion fun j _ ↦ ht _ _ _)
  have valid (n : ℕ) : ∀ d ∈ E n, d ∉ covered N D ∧ IsClosed ({d} : Set X) := by
    induction n with
    | zero =>
      rintro _ (rfl : _ = p)
      exact ⟨hpout, hpc⟩
    | succ n ih =>
      rw [eq]
      rintro d (h | h)
      · exact ih d h
      obtain ⟨a, _, h⟩ := mem_iUnion₂.mp h
      obtain ⟨j, _, h⟩ := mem_iUnion₂.mp h
      obtain ⟨hrd, hdc⟩ := hsub (E n) a j d h
      exact ⟨fun hc ↦ hrd (biUnion_mono subset_union_left (fun _ _ ↦ subset_rfl) hc), hdc⟩
  have stable (n : ℕ) (d : X) (hdn : d ∈ E n) (m : ℕ) : N d ∩ E m ⊆ E n := by
    induction m with
    | zero => exact inter_subset_right.trans (mono (Nat.zero_le _))
    | succ m ih =>
      rcases le_or_gt n m with h | h
      · rw [eq]
        rintro y ⟨hy, h' | h'⟩
        · exact ih ⟨hy, h'⟩
        obtain ⟨a, _, h'⟩ := mem_iUnion₂.mp h'
        obtain ⟨j, _, h'⟩ := mem_iUnion₂.mp h'
        exact ((hsub (E m) a j y h').1 (mem_iUnion₂.mpr ⟨d, Or.inr (mono h hdn), hy⟩)).elim
      exact inter_subset_right.trans (mono h)
  let B := D ∪ ⋃ n, E n
  have he : Extends N D B := by
    refine ⟨subset_union_left, fun d h y hy ↦ ?_⟩
    rcases hy.2 with h' | h'
    · exact h'
    obtain ⟨n, hn⟩ := mem_iUnion.mp h'
    exact ((valid n y hn).1 (mem_iUnion₂.mpr ⟨d, h, hy.1⟩)).elim
  have incl (n : ℕ) : E n ⊆ B := (subset_iUnion E n).trans subset_union_right
  refine ⟨B, ?_, he, incl 0 rfl⟩
  constructor
  · rintro d (h | h)
    · exact hd.closed d h
    obtain ⟨n, h⟩ := mem_iUnion.mp h
    exact (valid n d h).2
  · rintro d (h | h)
    · exact (hd.finite d h).subset fun _ hy ↦ ⟨hy.1, he.2 d h hy⟩
    obtain ⟨n, h⟩ := mem_iUnion.mp h
    refine (fin n).subset fun y hy ↦ ?_
    rcases hy.2 with hy' | hy'
    · exact ((valid n d h).1 (hd.stick d ⟨y, hy.1, hy'⟩)).elim
    obtain ⟨m, hm⟩ := mem_iUnion.mp hy'
    exact stable n d h m ⟨hy.1, hm⟩
  · rintro x ⟨d, hdx, h | h⟩
    · exact biUnion_mono he.1 (fun _ _ ↦ subset_rfl) (hd.stick x ⟨d, hdx, h⟩)
    obtain ⟨n, hdn⟩ := mem_iUnion.mp h
    obtain ⟨j, hx⟩ := hstar x d hdx
    let m := max n j
    by_cases hxr : x ∈ R (E m)
    · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov (E m) d j ⟨hxr, hx⟩)
      refine mem_iUnion₂.mpr ⟨y, incl (m + 1) ?_, hxy⟩
      rw [eq]
      exact Or.inr (mem_iUnion₂.mpr ⟨d, mono (le_max_left n j) hdn,
        mem_iUnion₂.mpr ⟨j, le_max_right n j, hy⟩⟩)
    exact biUnion_mono (union_subset he.1 (incl m)) (fun _ _ ↦ subset_rfl) (not_not.mp hxr)

/-- A point-countable cover by open sets way below the whole space gives the
D-property provided every point specialises to a closed point. -/
theorem of_pointCountable_wayBelow
    (hp : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))
    (V : Set (Set X)) (ho : ∀ v ∈ V, IsOpen v)
    (hc : ⋃₀ V = univ) (hw : ∀ v ∈ V, WayBelowOpen v univ)
    (hcnt : ∀ x, {v ∈ V | x ∈ v}.Countable) : VanDouwenDSpace X := by
  choose A ha hx using fun x : X ↦ mem_sUnion.mp (hc.ge (mem_univ x))
  choose W hW using fun d : X ↦ (hcnt d).exists_eq_range ⟨A d, ha d, hx d⟩
  have hwt (d : X) (n : ℕ) : WayBelowOpen (W d n) univ :=
    hw _ (show W d n ∈ {v ∈ V | d ∈ v} by rw [hW]; exact mem_range_self _).1
  intro M hm
  let N (x : X) := M x ∩ A x
  have hn (x : X) : x ∈ N x ∧ IsOpen (N x) :=
    ⟨⟨(hm x).1, hx x⟩, (hm x).2.inter (ho _ (ha x))⟩
  have hstar (x d : X) (h : d ∈ N x) : ∃ n, x ∈ W d n := by
    obtain ⟨n, he⟩ := (hW d).le (show A x ∈ {v ∈ V | d ∈ v} from ⟨ha x, h.2⟩)
    exact ⟨n, he.symm ▸ hx x⟩
  obtain ⟨D, hd, hmax⟩ := maximal_sticky N
  have cov : univ ⊆ covered N D := by
    intro x _
    obtain ⟨p, hxp, hpc⟩ := hp x
    have h : p ∈ covered N D := by
      by_contra h
      obtain ⟨B, hb, he, hpb⟩ := enlarge hn hp W hwt hstar hd hpc h
      exact h (mem_iUnion₂.mpr ⟨p, hmax B hb he hpb, (hn p).1⟩)
    exact (specializes_iff_mem_closure.mpr hxp).mem_open
      (isOpen_biUnion fun d _ ↦ (hn d).2) h
  have closed (A : Set X) (h : A ⊆ D) : IsClosed A := by
    refine isClosed_of_closure_subset fun x hxa ↦ ?_
    obtain ⟨d, hdd, hxd⟩ := mem_iUnion₂.mp (cov (mem_univ x))
    have hfin := (hd.finite d hdd).subset (inter_subset_inter_right (N d) h)
    have hcl : IsClosed (N d ∩ A) := by
      simpa only [biUnion_of_singleton] using
        (hfin.isClosed_biUnion fun y hy ↦ hd.closed y (h hy.2))
    exact (hcl.closure_eq ▸ (hn d).2.inter_closure ⟨hxd, hxa⟩ : x ∈ N d ∩ A).2
  refine ⟨D, closed D subset_rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr
    (fun A h ↦ ⟨A, closed A h, inter_eq_left.mpr h⟩), eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨d, hdd, hxd⟩ := mem_iUnion₂.mp (cov (mem_univ x))
  exact mem_iUnion₂.mpr ⟨d, hdd, hxd.1⟩

variable [hm : MetaLindelofSpace X]

/-- A meta-Lindelöf space with closed specialisations and a cover by open
sets way below the whole space is a D-space. -/
theorem of_meta_wayBelow
    (hp : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X))
    (hw : ∀ x : X, ∃ v : Set X, IsOpen v ∧ x ∈ v ∧ WayBelowOpen v univ) :
    VanDouwenDSpace X := by
  let U := {v : Set X | IsOpen v ∧ WayBelowOpen v univ}
  have hc : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, hv, hx, h⟩ := hw x
    exact mem_sUnion.mpr ⟨v, ⟨hv, h⟩, hx⟩
  obtain ⟨V, hv, hcnt⟩ := hm.refineCover U (fun _ h ↦ h.1) hc
  refine of_pointCountable_wayBelow hp _ (hv 0).isOpen (hv 0).cover ?_ hcnt
  intro v h
  obtain ⟨u, hu, hsub⟩ := (hv 0).refines v h
  refine ⟨subset_univ _, fun W ho hc ↦ ?_⟩
  obtain ⟨F, hf, hfin, hcov⟩ := hu.2.2 W ho hc
  exact ⟨F, hf, hfin, hsub.trans hcov⟩

/-- Core compactness suffices in the presence of the meta-Lindelöf property
and closed specialisations. -/
theorem of_meta_core [CoreCompactSpace X]
    (hp : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X)) :
    VanDouwenDSpace X :=
  of_meta_wayBelow hp fun x ↦ CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x trivial

/-- Compact neighbourhoods suffice in the presence of the meta-Lindelöf
property and closed specialisations. -/
theorem of_meta_weak [WeaklyLocallyCompactSpace X]
    (hp : ∀ x : X, ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X)) :
    VanDouwenDSpace X := by
  refine of_meta_wayBelow hp fun x ↦ ?_
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  refine ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hx,
    subset_univ _, fun U ho hc ↦ ?_⟩
  obtain ⟨F, hf, hfin, hcov⟩ := hk.elim_finite_subcover_image ho
    (by simpa only [sUnion_eq_biUnion] using (subset_univ K).trans hc)
  exact ⟨F, hf, hfin, interior_subset.trans (by simpa only [sUnion_eq_biUnion] using hcov)⟩

variable [T0Space X] [CountablyMetacompactSpace X]

/-- A core-compact countably metacompact meta-Lindelöf T₀ space is a D-space. -/
theorem of_meta_core_t0 [CoreCompactSpace X] : VanDouwenDSpace X :=
  of_meta_core fun x ↦ closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_meta_countablyMetacompact x)

/-- A weakly locally compact countably metacompact meta-Lindelöf T₀ space is a D-space. -/
theorem of_meta_weak_t0 [WeaklyLocallyCompactSpace X] : VanDouwenDSpace X :=
  of_meta_weak fun x ↦ closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_meta_countablyMetacompact x)

end TopologyByExample.VanDouwenDSpace
