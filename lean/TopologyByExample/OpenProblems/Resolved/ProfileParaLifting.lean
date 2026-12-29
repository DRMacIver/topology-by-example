/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.OpenProblems.Resolved.ProfileParaEmbedding
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups1Part02
import Mathlib.Tactic

/-!
# Lifting cosets through decreasing chains of open subgroups

An increasing clopen cover indexed by ω₁ on a pseudo-ℵ₁-compact P-space
stabilizes at a countable stage. This lets one replace a neighbourhood
by a member of any decreasing chain of open subgroups, as long as
one tests only sets saturated by the intersection of the chain.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.ParaInversion

open ArhangelskiiTkachenkoGroups2
open TopologyByExample.DowkerAlephTwo (Omega1 countable_Iio_omega1 mk_omega1)
open TopologicalSpace

open Solutions.TbeOp2343

/-- Every countable family of countable ordinals is strictly bounded. -/
public theorem bound {S : Set Omega1} (hs : S.Countable) :
    ∃ k : Omega1, ∀ i ∈ S, i < k := by
  by_contra! h
  have hc : (univ : Set Omega1).Countable := by
    refine (hs.biUnion (fun i _ ↦ (countable_Iio_omega1 i).insert i)).mono ?_
    intro j _
    obtain ⟨i, hi, hji⟩ := h j
    refine mem_iUnion₂.mpr ⟨i, hi, ?_⟩
    exact (lt_or_eq_of_le hji).elim Or.inr Or.inl
  have := countable_univ_iff.mp hc
  exact Cardinal.aleph0_lt_aleph_one.not_ge (mk_omega1 ▸
    (Cardinal.mk_le_aleph0 (α := Omega1)))

variable {X : Type} [TopologicalSpace X]

/-- An increasing clopen cover stabilizes at a countable stage. -/
public theorem stabilize (hp : IsPSpace X) (ha : IsPseudoAlephOneCompact X)
    (A : Omega1 → Set X) (ho : ∀ i, IsClopen (A i)) (hm : Monotone A)
    (hc : ∀ x, ∃ i, x ∈ A i) : ∃ i, ∀ x, x ∈ A i := by
  let D (i : Omega1) := A i ∩ ⋂ j ∈ Iio i, (A j)ᶜ
  have hd (i : Omega1) : IsOpen (D i) := (ho i).isOpen.inter
    (isOpen_biInter_of_isPSpace hp (countable_Iio_omega1 i) fun j _ ↦
      (ho j).isClosed.isOpen_compl)
  have cov (x : X) : ∃ i, x ∈ D i := by
    obtain ⟨i, hi, h⟩ := wellFounded_lt.has_min {i | x ∈ A i} (hc x)
    exact ⟨i, hi, mem_iInter₂.mpr fun _ hj hx ↦ h _ hx hj⟩
  have dd (i j : Omega1) (h : (D i ∩ D j).Nonempty) : i = j := by
    obtain ⟨x, ⟨hi, hi'⟩, hj, hj'⟩ := h
    exact le_antisymm (le_of_not_gt fun h ↦ mem_iInter₂.mp hi' j h hj)
      (le_of_not_gt fun h ↦ mem_iInter₂.mp hj' i h hi)
  let S := {i | (D i).Nonempty}
  have hs : S.Countable := by
    apply countable_coe_iff.mp
    refine ha S (fun i ↦ D i.val) (fun i ↦ ⟨hd _, i.property⟩) ?_
    intro x
    obtain ⟨i, hi⟩ := cov x
    exact ⟨_, hd _, hi, fun _ _ hj hk ↦ Subtype.ext ((dd _ _ hj).symm.trans (dd _ _ hk))⟩
  obtain ⟨k, hk⟩ := bound hs
  refine ⟨k, fun x ↦ ?_⟩
  obtain ⟨i, hi⟩ := cov x
  exact hm (hk i ⟨x, hi⟩).le hi.1

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Every union of cosets of an open subgroup is clopen. -/
public theorem clopen_saturated {H : Subgroup G} (ho : IsOpen (H : Set G)) {A : Set G}
    (h : ∀ x y, x⁻¹ * y ∈ H → x ∈ A → y ∈ A) : IsClopen A := by
  have : DiscreteTopology (G ⧸ H) := QuotientGroup.discreteTopology ho
  let q : G → G ⧸ H := QuotientGroup.mk
  have he : A = q ⁻¹' (q '' A) := by
    refine Subset.antisymm (subset_preimage_image _ _) ?_
    rintro y ⟨x, hx, hxy⟩
    exact h x y (QuotientGroup.eq.mp hxy) hx
  rw [he]
  exact (show IsClopen (q '' A) from
    ⟨isClosed_discrete _, isOpen_discrete _⟩).preimage QuotientGroup.continuous_mk

/-- At some countable level of a descending chain of open subgroups,
every coset of its intersection represented at that level meets W. -/
public theorem lift_cosets (hp : IsPSpace G) (ha : IsPseudoAlephOneCompact G)
    {H : Omega1 → Subgroup G} (ho : ∀ i, IsOpen (H i : Set G)) (hm : Antitone H)
    (W : Subgroup G) (hw : IsOpen (W : Set G)) :
    ∃ i, ∀ y ∈ H i, ∃ w ∈ W, ∀ j, y⁻¹ * w ∈ H j := by
  have : Countable (G ⧸ W) := countable_quotient ha hw
  have : DiscreteTopology (G ⧸ W) := QuotientGroup.discreteTopology hw
  let q : G → G ⧸ W := fun y ↦ QuotientGroup.mk y⁻¹
  let S := {c : G ⧸ W | ∀ y : G, (∀ i, y ∈ H i) → q y ≠ c}
  have bad (c : S) : ∃ i, ∀ y ∈ H i, q y ≠ c.val := by
    let A (i : Omega1) := (H i : Set G) ∩ q ⁻¹' {c.val}
    have hc (i) : IsClopen (A i) := IsClopen.inter
      ⟨(H i).isClosed_of_isOpen (ho i), ho i⟩
      ((show IsClopen {c.val} from ⟨isClosed_discrete _, isOpen_discrete _⟩).preimage
        (QuotientGroup.continuous_mk.comp continuous_inv))
    obtain ⟨i, hi⟩ := stabilize hp ha (fun i ↦ (A i)ᶜ) (fun i ↦ (hc i).compl)
      (fun _ _ hij ↦ compl_subset_compl.mpr
        (inter_subset_inter_left _ (hm hij))) (fun x ↦ by
          by_contra! h
          simp only [notMem_compl_iff] at h
          obtain ⟨k, _⟩ := bound finite_empty.countable
          exact c.property x (fun i ↦ (h i).1) (h k).2)
    exact ⟨i, fun y hy he ↦ hi y ⟨hy, he⟩⟩
  choose f hf using bad
  obtain ⟨i, hi⟩ := bound (countable_range f)
  refine ⟨i, fun y hy ↦ ?_⟩
  have h : q y ∉ S := fun hy' ↦
    hf ⟨q y, hy'⟩ y (hm (hi _ (mem_range_self _)).le hy) rfl
  change ¬ ∀ z : G, (∀ i, z ∈ H i) → q z ≠ q y at h
  push Not at h
  obtain ⟨z, hz, he⟩ := h
  refine ⟨y * z⁻¹, ?_, fun j ↦ ?_⟩
  · simpa using (QuotientGroup.eq.mp (show q y = q z from he.symm))
  simpa using (H j).inv_mem (hz j)




omit [IsTopologicalGroup G] in
/-- A countable intersection of open subgroups is open in a P-group. -/
public theorem open_meet (hp : IsPSpace G) {I : Type} {S : Set I} (hc : S.Countable)
    {H : I → Subgroup G} (ho : ∀ i ∈ S, IsOpen (H i : Set G)) :
    IsOpen ((⨅ i ∈ S, H i : Subgroup G) : Set G) := by
  have h : ((⨅ i ∈ S, H i : Subgroup G) : Set G) = ⋂ i ∈ S, (H i : Set G) := by
    ext
    simp
  exact h.symm ▸ isOpen_biInter_of_isPSpace hp hc (f := fun i ↦ (H i : Set G)) ho

/-- Every transfinite sequence hits arbitrarily small prescribed cosets
at arbitrarily late stages. -/
public theorem cluster (hp : IsPSpace G) (ha : IsPseudoAlephOneCompact G)
    {H : Omega1 → Subgroup G} (ho : ∀ i, IsOpen (H i : Set G)) (hm : Antitone H)
    (a : Omega1 → G) : ∃ x : G, ∀ i, ∃ j ≥ i, x⁻¹ * a j ∈ H i := by
  by_contra! h
  let A (i : Omega1) := {x : G | ∀ j ≥ i, x⁻¹ * a j ∉ H i}
  have hc (i) : IsClopen (A i) := by
    refine clopen_saturated (ho i) ?_
    intro x y hxy hx j hj hy
    apply hx j hj
    simpa using (H i).mul_mem hxy hy
  have h' : Monotone A :=
    fun _ _ hij _ hx _ hk hy ↦ hx _ (hij.trans hk) (hm hij hy)
  obtain ⟨k, hk⟩ := stabilize hp ha A hc h' h
  exact hk (a k) k le_rfl (by simp)

end TopologyByExample.OpenProblems.Resolved.ParaInversion
