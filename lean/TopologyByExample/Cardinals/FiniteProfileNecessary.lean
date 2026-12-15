/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfile
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Constraints on the sizes of finite profiles

Take an antichain of maximum size. If the density is smaller, there is
a class strictly above a member of the antichain. Dually the Lindelöf
degree detects a class strictly below a member. They are distinct even
when the two members coincide.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Cardinals.Unfloored

open Set Cardinal

variable {X : Type} [TopologicalSpace X] [Finite X] {D : Set (Set X)}

private abbrev kernels (X : Type) [TopologicalSpace X] :=
  range fun x : X ↦ nhdsKer {x}

private theorem smaller (hD : IsAntichain (· ≤ ·) D) (hk : D ⊆ kernels X)
    (ha : density X < #D) : ∃ U ∈ D, ∃ V ∈ kernels X, V ∉ D ∧ V < U := by
  rw [density_eq_mk_minimalOpens] at ha
  obtain ⟨U, hu, hn⟩ := not_subset.mp (fun hs ↦ ha.not_ge (mk_le_mk_of_subset hs))
  obtain ⟨x, rfl⟩ := hk hu
  have ho : IsOpen (nhdsKer {x}) ∧ (nhdsKer {x}).Nonempty :=
    ⟨isOpen_nhdsKer, x, subset_nhdsKer (mem_singleton x)⟩
  obtain ⟨W, hw, hsub, hne⟩ : ∃ W, (IsOpen W ∧ W.Nonempty) ∧ W ≤ nhdsKer {x} ∧
      ¬ nhdsKer {x} ≤ W := by
    by_contra! h
    exact hn ⟨ho, fun _ hw hsub ↦ h _ hw hsub⟩
  obtain ⟨y, hy⟩ := hw.2
  have hl := lt_of_le_of_lt (nhdsKer_minimal (singleton_subset_iff.2 hy) hw.1)
    (lt_of_le_not_ge hsub hne)
  exact ⟨_, hu, _, ⟨y, rfl⟩, fun hd ↦ hl.ne (hD.eq hd hu hl.le), hl⟩

private theorem larger (hD : IsAntichain (· ≤ ·) D) (hk : D ⊆ kernels X)
    (hb : lindelofDegree X < #D) : ∃ U ∈ D, ∃ V ∈ kernels X, V ∉ D ∧ U < V := by
  rw [lindelofDegree_eq_mk_maximalKernels] at hb
  obtain ⟨U, hu, hn⟩ := not_subset.mp (fun hs ↦ hb.not_ge (mk_le_mk_of_subset hs))
  obtain ⟨V, hsub, hm⟩ := Finite.exists_le_maximal (p := (· ∈ kernels X)) (hk hu)
  have hl := lt_of_le_of_ne hsub (fun he ↦ hn (he.symm ▸ hm))
  exact ⟨_, hu, V, hm.1, fun hd ↦ hl.ne (hD.eq hu hd hl.le), hl⟩

private theorem needed {r w a b : ℕ} (hn : weight X = r) (hw : spread X = w)
    (ha : density X = a) (hb : lindelofDegree X = b) :
    w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ r := by
  obtain ⟨A, hA, hd⟩ := exists_isAntichain_mk_eq_spread X
  let k (x : X) := nhdsKer {x}
  let D := k '' A
  have hk : D ⊆ kernels X := image_subset_range _ _
  have hD : IsAntichain (· ≤ ·) D := by
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hne hsub
    exact hne (congrArg k (hA.eq hx hy (specializes_iff_nhdsKer_subset.mpr hsub)))
  have he : #D = w := by
    refine (mk_image_eq_of_injOn k A ?_).trans (hd.trans hw)
    exact fun _ hx _ hy h ↦ hA.eq hx hy (specializes_iff_nhdsKer_subset.mpr h.le)
  rw [weight_eq_mk_range_nhdsKer] at hn
  have one {y : Set X} (hy' : y ∈ kernels X) (hy : y ∉ D) : w + 1 ≤ r := by
    have h := (mk_le_mk_of_subset (insert_subset hy' hk)).trans_eq hn
    rw [mk_insert hy, he] at h
    exact_mod_cast h
  split
  · rename_i ha'
    obtain ⟨x, hx, y, hy', hy, hyx⟩ := smaller hD hk (by rw [ha, he]; exact_mod_cast ha')
    split
    · rename_i hb'
      obtain ⟨u, hu, z, hz', hz, huz⟩ := larger hD hk (by rw [hb, he]; exact_mod_cast hb')
      have hz'' : z ∉ insert y D := by
        rintro (rfl | hz'')
        · have hl := huz.trans hyx
          exact hl.ne (hD.eq hu hx hl.le)
        exact hz hz''
      have h := (mk_le_mk_of_subset (insert_subset hz' (insert_subset hy' hk))).trans_eq hn
      rw [mk_insert hz'', mk_insert hy, he] at h
      exact_mod_cast h
    simpa using one hy' hy
  split
  · rename_i hb'
    obtain ⟨_, _, y, hy', hy, _⟩ := larger hD hk (by rw [hb, he]; exact_mod_cast hb')
    simpa using one hy' hy
  have h := he.ge.trans ((mk_le_mk_of_subset hk).trans_eq hn)
  simpa using (show w ≤ r by exact_mod_cast h)

/-- Necessary conditions for the unfloored invariants on a nonempty finite space. -/
theorem size_constraints [Nonempty X] {n r w a b e : ℕ} (h : Profile X n r a b w e) :
    0 < a ∧ 0 < b ∧ a ≤ w ∧ b ≤ w ∧
    w + (if a < w then 1 else 0) + (if b < w then 1 else 0) ≤ r := by
  refine ⟨?_, ?_, ?_, ?_, needed h.weight h.spread h.density h.lindelofDegree⟩
  · obtain ⟨B, hB, _⟩ := (isPiBase_minimalOpens X).2 univ isOpen_univ univ_nonempty
    have hne := mk_ne_zero_iff.mpr (show Nonempty ↥(minimalOpens X) from ⟨B, hB⟩)
    rw [← density_eq_mk_minimalOpens, h.density] at hne
    exact Nat.pos_of_ne_zero (by exact_mod_cast hne)
  · obtain ⟨B, hB, _⟩ := sUnion_eq_univ_iff.mp (sUnion_maximalKernels X)
      (Classical.arbitrary X)
    have hne := mk_ne_zero_iff.mpr (show Nonempty ↥(maximalKernels X) from ⟨B, hB⟩)
    rw [← lindelofDegree_eq_mk_maximalKernels, h.lindelofDegree] at hne
    exact Nat.pos_of_ne_zero (by exact_mod_cast hne)
  · exact_mod_cast h.density.ge.trans ((density_le_spread X).trans_eq h.spread)
  · exact_mod_cast h.lindelofDegree.ge.trans ((lindelofDegree_le_spread X).trans_eq h.spread)

assert_standard_axioms size_constraints

/-- Counting repeated least neighbourhoods. Each maximal kernel not represented by
a closed point costs one extra copy. If there is an extra copy anywhere, some
kernel is not represented by a closed point. -/
theorem repetition_constraints {n r w a b e : ℕ} (h : Profile X n r a b w e) :
    e ≤ b ∧ r + (b - e) ≤ n ∧ (r < n → b < r ∨ e < b) := by
  let k (x : X) := nhdsKer {x}
  let C := {x : X | IsClosed ({x} : Set X)}
  have hr : #(range k) = r := (weight_eq_mk_range_nhdsKer X).symm.trans h.weight
  have he : #C = e := (extent_eq_mk_closed X).symm.trans h.extent
  have hb := (lindelofDegree_eq_mk_maximalKernels X).symm.trans h.lindelofDegree
  have hclosed {x y : X} (hx : x ∈ C) (hxy : k x ⊆ k y) : y = x := by
    have hc : IsClosed ({x} : Set X) := hx
    exact mem_singleton_iff.mp ((closure_subset_iff_isClosed.mpr hc)
      (specializes_iff_mem_closure.mp (specializes_iff_nhdsKer_subset.mpr hxy)))
  have he' : #(k '' C) = e :=
    (mk_image_eq_of_injOn _ _ (fun _ hx _ _ heq ↦ (hclosed hx heq.le).symm)).trans he
  have hsub : k '' C ⊆ maximalKernels X := by
    rintro _ ⟨x, hx, rfl⟩
    refine ⟨⟨x, rfl⟩, ?_⟩
    rintro _ ⟨y, rfl⟩ hxy
    obtain rfl := hclosed hx hxy
    exact le_rfl
  have heb := he'.ge.trans ((mk_le_mk_of_subset hsub).trans_eq hb)
  obtain ⟨R, hR, hi⟩ := exists_image_eq_injOn_of_subset_range (Subset.refl (range k))
  have hr' : #R = r := by rw [← mk_image_eq_of_injOn k R hi, hR, hr]
  have hsum := (mk_sum_compl R).trans h.size
  rw [hr'] at hsum
  have hex : maximalKernels X ⊆ k '' C ∪ k '' Rᶜ := by
    intro U hU
    obtain ⟨x, hx, rfl⟩ := show U ∈ k '' R by rw [hR]; exact hU.1
    by_cases hc : IsClosed ({x} : Set X)
    · exact Or.inl ⟨x, hc, rfl⟩
    obtain ⟨y, hy, hne⟩ := not_subset.mp (fun hs ↦ hc (closure_subset_iff_isClosed.mp hs))
    have hxy : k x ⊆ k y :=
      specializes_iff_nhdsKer_subset.mp (specializes_iff_mem_closure.mpr hy)
    have hyx := (hU.2 ⟨y, rfl⟩ hxy).antisymm hxy
    exact Or.inr ⟨y, fun hyR ↦ hne (mem_singleton_iff.mpr (hi hyR hx hyx)), hyx⟩
  have hle := hb.ge.trans ((mk_le_mk_of_subset hex).trans
    ((mk_union_le _ _).trans (add_le_add he'.le mk_image_le)))
  have hbn : (r : Cardinal) + b ≤ e + n := by
    rw [← hsum, add_left_comm (e : Cardinal)]
    exact add_le_add_right hle _
  have hbn' : r + b ≤ e + n := by exact_mod_cast hbn
  have heb' : e ≤ b := by exact_mod_cast heb
  refine ⟨heb', by omega, fun hrn ↦ ?_⟩
  obtain ⟨y, hy⟩ : ∃ y, y ∉ R := by
    by_contra! hall
    rw [eq_univ_of_forall hall, mk_univ, h.size] at hr'
    exact hrn.ne (by exact_mod_cast hr'.symm)
  have hy' : k y ∉ k '' C := by
    rintro ⟨x, hx, heq⟩
    have hyx := hclosed hx heq.le
    subst y
    obtain ⟨z, hz, heq'⟩ := show k x ∈ k '' R by rw [hR]; exact mem_range_self x
    exact hy (hclosed hx heq'.ge ▸ hz)
  have hlt := (mk_le_mk_of_subset
    (insert_subset (mem_range_self (f := k) y) (image_subset_range k C))).trans_eq hr
  rw [mk_insert hy', he'] at hlt
  have : e + 1 ≤ r := by exact_mod_cast hlt
  omega

assert_standard_axioms repetition_constraints

end TopologyByExample.Cardinals.Unfloored
