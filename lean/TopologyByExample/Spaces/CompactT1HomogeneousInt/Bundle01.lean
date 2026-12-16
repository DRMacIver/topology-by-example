/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Spaces.CompactT1HomogeneousInt.Bundle01`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CompactT1HomogeneousInt.Basic
section _Consolidated_001

/-!
# A compact T₁ topology on the integers given by lines of powers of two

Let `P = {4ⁿ : n ∈ ℕ}` and `Q = {2 · 4ⁿ : n ∈ ℕ}`. For `k : ℤ` put `a k = k + P`, `g k = k + Q`
and `G k = a k ∪ a (k + 1) ∪ g k`. We call the sets `a k` and `g k` *atoms*; two distinct atoms
meet in a finite set, since they lie in translates of the powers of two.

A set `C ⊆ ℤ` is declared closed (`IsCl C`) if `C = ℤ`, or if
* `C` lies in a finite set together with finitely many atoms,
* `C` contains `a k` whenever it meets `a k` in an infinite set, and
* `C` contains `G k` whenever it meets `g k` in an infinite set.

These sets are the closed sets of a topology on the type synonym `Space := ℤ`. It is T₁ and
compact, and the translations are homeomorphisms, so it is homogeneous. The rigidity part (every
homeomorphism is a translation) is in `TopologyByExample.OpenProblems.Solutions.TbeOp4927.Rigid`.

The construction is the agents' own and uses only elementary facts; not claimed as new.

The properties `TopologyByExample.HomogeneousSpace` and `TopologyByExample.BihomogeneousSpace`
are those of `TopologyByExample.Theorems.PolishSpacesProperties`, used by the homeomorphism-group
study (`TopologyByExample.Theorems.HomeomorphismGroupProperties`); that study's homogeneous,
non-bihomogeneous witnesses (for example `TopologyByExample.RightOrderIntegers` in
`TopologyByExample.Spaces.HomeomorphismGroupSpaces`) are not compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4927

/-! ### Arithmetic of powers of two -/

/-- The powers of two, as a set of integers. -/
def D : Set ℤ := range fun p : ℕ => (2 : ℤ) ^ p

/-- The powers of four. -/
def P : Set ℤ := range fun n : ℕ => (4 : ℤ) ^ n

/-- Twice the powers of four. -/
def Q : Set ℤ := range fun n : ℕ => 2 * (4 : ℤ) ^ n

theorem P_subset_D : P ⊆ D := by
  rintro _ ⟨n, rfl⟩
  exact ⟨2 * n, by simp only [pow_mul]; norm_num⟩

theorem Q_subset_D : Q ⊆ D := by
  rintro _ ⟨n, rfl⟩
  exact ⟨2 * n + 1, by simp only [pow_succ, pow_mul]; norm_num; ring⟩

theorem P_disjoint_Q : Disjoint P Q := by
  rw [Set.disjoint_left]
  rintro _ ⟨n, rfl⟩ ⟨m, hm⟩
  have h := congrArg (fun z : ℤ => (z : ZMod 3)) hm
  have h4 : ((4 : ℤ) : ZMod 3) = 1 := by decide
  simp only [Int.cast_mul, Int.cast_pow, h4, one_pow, mul_one] at h
  exact absurd h (by decide)

theorem one_mem_P : (1 : ℤ) ∈ P := ⟨0, by simp⟩

theorem two_mem_Q : (2 : ℤ) ∈ Q := ⟨0, by simp⟩

theorem pos_of_mem_D {x : ℤ} (hx : x ∈ D) : 0 < x := by
  obtain ⟨p, rfl⟩ := hx
  positivity

theorem one_le_of_mem_P {x : ℤ} (hx : x ∈ P) : 1 ≤ x := pos_of_mem_D (P_subset_D hx)

theorem two_pow_le_of_ne {p q : ℕ} (h : p ≠ q) :
    (2 : ℤ) ^ p ≤ 2 * |(2 : ℤ) ^ p - 2 ^ q| := by
  rcases lt_or_gt_of_ne h with h | h
  · have : (2 : ℤ) ^ (p + 1) ≤ 2 ^ q := pow_le_pow_right₀ (by norm_num) h
    rw [pow_succ] at this
    rw [abs_of_neg (by linarith [pow_pos (two_pos : (0 : ℤ) < 2) p])]
    linarith [pow_pos (two_pos : (0 : ℤ) < 2) p]
  · have : (2 : ℤ) ^ (q + 1) ≤ 2 ^ p := pow_le_pow_right₀ (by norm_num) h
    rw [pow_succ] at this
    rw [abs_of_pos (by linarith [pow_pos (two_pos : (0 : ℤ) < 2) q])]
    linarith [pow_pos (two_pos : (0 : ℤ) < 2) q]

/-- Two distinct translates of the powers of two meet in a finite set. -/
theorem finite_D_inter {j k : ℤ} (h : j ≠ k) : {x : ℤ | x - j ∈ D ∧ x - k ∈ D}.Finite := by
  refine (Set.finite_Icc j (j + 2 * |k - j|)).subset ?_
  rintro x ⟨⟨p, hp⟩, ⟨q, hq⟩⟩
  have hpq : p ≠ q := by
    rintro rfl
    exact h (by simp only at hp hq; linarith)
  have := two_pow_le_of_ne hpq
  simp only at hp hq
  rw [hp, hq] at this
  have e : x - j - (x - k) = k - j := by ring
  rw [e] at this
  constructor <;> linarith [pow_pos (two_pos : (0 : ℤ) < 2) p]

/-! ### Atoms -/

/-- The line `a k = k + P`. -/
def a (k : ℤ) : Set ℤ := {x | x - k ∈ P}

/-- The set `g k = k + Q`. -/
def g (k : ℤ) : Set ℤ := {x | x - k ∈ Q}

/-- The set `G k = a k ∪ a (k + 1) ∪ g k`. -/
def G (k : ℤ) : Set ℤ := a k ∪ a (k + 1) ∪ g k

theorem mem_a {k x : ℤ} : x ∈ a k ↔ x - k ∈ P := Iff.rfl

theorem mem_g {k x : ℤ} : x ∈ g k ↔ x - k ∈ Q := Iff.rfl

theorem a_subset_G (k : ℤ) : a k ⊆ G k := fun _ hx => Or.inl (Or.inl hx)

theorem a_succ_subset_G (k : ℤ) : a (k + 1) ⊆ G k := fun _ hx => Or.inl (Or.inr hx)

theorem g_subset_G (k : ℤ) : g k ⊆ G k := fun _ hx => Or.inr hx

theorem finite_a_inter_a {j k : ℤ} (h : j ≠ k) : (a j ∩ a k).Finite :=
  (finite_D_inter h).subset fun _ hx => ⟨P_subset_D hx.1, P_subset_D hx.2⟩

theorem finite_g_inter_g {j k : ℤ} (h : j ≠ k) : (g j ∩ g k).Finite :=
  (finite_D_inter h).subset fun _ hx => ⟨Q_subset_D hx.1, Q_subset_D hx.2⟩

theorem disjoint_a_g (k : ℤ) : Disjoint (a k) (g k) :=
  Set.disjoint_left.2 fun _ h1 h2 => Set.disjoint_left.1 P_disjoint_Q h1 h2

theorem finite_a_inter_g (j k : ℤ) : (a j ∩ g k).Finite := by
  by_cases h : j = k
  · subst h
    simp [(disjoint_a_g j).inter_eq]
  · exact (finite_D_inter h).subset fun _ hx => ⟨P_subset_D hx.1, Q_subset_D hx.2⟩

theorem infinite_a (k : ℤ) : (a k).Infinite := by
  refine Set.infinite_of_injective_forall_mem (f := fun n : ℕ => k + (4 : ℤ) ^ n) ?_ ?_
  · intro m n hmn
    exact pow_right_injective₀ (by norm_num : (0 : ℤ) < 4) (by norm_num) (by simpa using hmn)
  · intro n
    exact ⟨n, by simp⟩

theorem infinite_g (k : ℤ) : (g k).Infinite := by
  refine Set.infinite_of_injective_forall_mem (f := fun n : ℕ => k + 2 * (4 : ℤ) ^ n) ?_ ?_
  · intro m n hmn
    exact pow_right_injective₀ (by norm_num : (0 : ℤ) < 4) (by norm_num) (by simpa using hmn)
  · intro n
    exact ⟨n, by simp⟩

theorem self_not_mem_G (k : ℤ) : k ∉ G k := by
  rintro ((h | h) | h)
  · have := one_le_of_mem_P h; omega
  · have := one_le_of_mem_P h; omega
  · have := pos_of_mem_D (Q_subset_D h); omega

theorem G_ne_univ (k : ℤ) : G k ≠ univ := fun h => self_not_mem_G k (h ▸ mem_univ k)

theorem a_injective : Function.Injective a := by
  intro j k h
  have h1 : j + 1 ∈ a k := h ▸ (show j + 1 ∈ a j by simp [mem_a, one_mem_P])
  have h2 : k + 1 ∈ a j := h ▸ (show k + 1 ∈ a k by simp [mem_a, one_mem_P])
  have := one_le_of_mem_P h1
  have := one_le_of_mem_P h2
  omega

/-- A line inside `G k` is `a k` or `a (k + 1)`. -/
theorem eq_of_a_subset_G {i k : ℤ} (h : a i ⊆ G k) : i = k ∨ i = k + 1 := by
  by_contra hne
  push Not at hne
  have hfin : (a i ∩ G k).Finite := by
    simp only [G, Set.inter_union_distrib_left]
    exact ((finite_a_inter_a hne.1).union (finite_a_inter_a hne.2)).union
      (finite_a_inter_g i k)
  rw [Set.inter_eq_left.2 h] at hfin
  exact infinite_a i hfin

/-! ### The closed sets -/

/-- The set of a finite set together with finitely many atoms. -/
def cover (F A B : Finset ℤ) : Set ℤ := (F : Set ℤ) ∪ (⋃ k ∈ A, a k) ∪ ⋃ k ∈ B, g k

/-- The nontrivial closed sets: the conditions other than `C = univ`. -/
def Good (C : Set ℤ) : Prop :=
  (∃ F A B : Finset ℤ, C ⊆ cover F A B) ∧ (∀ k, (C ∩ a k).Infinite → a k ⊆ C) ∧
    (∀ k, (C ∩ g k).Infinite → G k ⊆ C)

/-- The closed sets of the topology. -/
def IsCl (C : Set ℤ) : Prop := C = univ ∨ Good C

theorem isCl_empty : IsCl ∅ :=
  Or.inr ⟨⟨∅, ∅, ∅, empty_subset _⟩, fun k h => by simp at h, fun k h => by simp at h⟩

theorem isCl_sInter (S : Set (Set ℤ)) (hS : S ⊆ {C | IsCl C}) : IsCl (⋂₀ S) := by
  by_cases hu : ∀ C ∈ S, C = univ
  · left
    exact Set.sInter_eq_univ.2 hu
  push Not at hu
  obtain ⟨C₀, hC₀, hne⟩ := hu
  have hg : Good C₀ := (hS hC₀).resolve_left hne
  refine Or.inr ⟨?_, ?_, ?_⟩
  · obtain ⟨F, A, B, h⟩ := hg.1
    exact ⟨F, A, B, (Set.sInter_subset_of_mem hC₀).trans h⟩
  · intro k hk
    refine Set.subset_sInter fun C hC => ?_
    rcases hS hC with h | h
    · simp [h]
    · exact h.2.1 k (hk.mono (inter_subset_inter_left _ (Set.sInter_subset_of_mem hC)))
  · intro k hk
    refine Set.subset_sInter fun C hC => ?_
    rcases hS hC with h | h
    · simp [h]
    · exact h.2.2 k (hk.mono (inter_subset_inter_left _ (Set.sInter_subset_of_mem hC)))

theorem isCl_union {C E : Set ℤ} (hC : IsCl C) (hE : IsCl E) : IsCl (C ∪ E) := by
  rcases hC with rfl | hC
  · simp [IsCl]
  rcases hE with rfl | hE
  · simp [IsCl]
  refine Or.inr ⟨?_, ?_, ?_⟩
  · obtain ⟨F, A, B, h⟩ := hC.1
    obtain ⟨F', A', B', h'⟩ := hE.1
    refine ⟨F ∪ F', A ∪ A', B ∪ B', union_subset (h.trans ?_) (h'.trans ?_)⟩ <;>
    · intro x hx
      simp only [cover, Finset.coe_union, mem_union, mem_iUnion, Finset.mem_union,
        exists_prop] at hx ⊢
      aesop
  · intro k hk
    rw [union_inter_distrib_right, Set.infinite_union] at hk
    rcases hk with hk | hk
    · exact (hC.2.1 k hk).trans subset_union_left
    · exact (hE.2.1 k hk).trans subset_union_right
  · intro k hk
    rw [union_inter_distrib_right, Set.infinite_union] at hk
    rcases hk with hk | hk
    · exact (hC.2.2 k hk).trans subset_union_left
    · exact (hE.2.2 k hk).trans subset_union_right

/-! ### The space -/

/-- The integers with the topology whose closed sets are the sets satisfying `IsCl`. -/
def Space : Type := ℤ

/-- An integer as a point of `Space`. -/
def pt (n : ℤ) : Space := n

/-- The integer underlying a point of `Space`. -/
def val (x : Space) : ℤ := x

/-- A set of integers as a set of points of `Space`. -/
def sp (s : Set ℤ) : Set Space := s

@[simp] theorem val_pt (n : ℤ) : val (pt n) = n := rfl

@[simp] theorem pt_val (x : Space) : pt (val x) = x := rfl

instance : TopologicalSpace Space :=
  TopologicalSpace.ofClosed {C : Set ℤ | IsCl C} isCl_empty isCl_sInter
    (fun _ hA _ hB => isCl_union hA hB)

theorem isClosed_iff {C : Set Space} : IsClosed C ↔ IsCl C := by
  rw [← isOpen_compl_iff]
  exact iff_of_eq (congrArg IsCl (compl_compl C))

theorem isClosed_sp {s : Set ℤ} : IsClosed (sp s) ↔ IsCl s := isClosed_iff

theorem isClosed_a (k : ℤ) : IsClosed (sp (a k)) := by
  refine isClosed_sp.2 (Or.inr ⟨⟨∅, {k}, ∅, fun x hx => by simp [cover, hx]⟩, ?_, ?_⟩)
  · intro j hj
    by_cases h : k = j
    · subst h; exact subset_rfl
    · exact absurd (finite_a_inter_a h) hj
  · intro j hj
    exact absurd (finite_a_inter_g k j) hj

theorem isClosed_G (k : ℤ) : IsClosed (sp (G k)) := by
  refine isClosed_sp.2 (Or.inr ⟨⟨∅, {k, k + 1}, {k}, fun x hx => ?_⟩, ?_, ?_⟩)
  · rcases hx with (hx | hx) | hx <;> simp [cover, hx]
  · intro j hj
    by_cases h1 : j = k
    · subst h1; exact a_subset_G j
    by_cases h2 : j = k + 1
    · subst h2; exact a_succ_subset_G k
    refine absurd ?_ hj
    rw [Set.inter_comm]
    simp only [G, Set.inter_union_distrib_left]
    exact ((finite_a_inter_a h1).union (finite_a_inter_a h2)).union (finite_a_inter_g j k)
  · intro j hj
    by_cases h : j = k
    · subst h; exact subset_rfl
    refine absurd ?_ hj
    rw [Set.inter_comm]
    simp only [G, Set.inter_union_distrib_left]
    exact ((Set.inter_comm (a k) (g j) ▸ finite_a_inter_g k j).union
      (Set.inter_comm (a (k + 1)) (g j) ▸ finite_a_inter_g (k + 1) j)).union (finite_g_inter_g h)

theorem isClosed_singleton' (x : Space) : IsClosed ({x} : Set Space) := by
  refine isClosed_iff.2 (Or.inr ⟨⟨{val x}, ∅, ∅, fun y hy => ?_⟩, ?_, ?_⟩)
  · rw [Set.mem_singleton_iff.1 hy]
    exact Or.inl (Or.inl (Finset.mem_coe.2 (Finset.mem_singleton_self _)))
  · intro k hk; exact absurd ((Set.finite_singleton (val x)).subset inter_subset_left) hk
  · intro k hk; exact absurd ((Set.finite_singleton (val x)).subset inter_subset_left) hk

instance : T1Space Space := ⟨isClosed_singleton'⟩

/-! ### Compactness -/

/-- A set which is contained in every closed set meeting it in an infinite set is compact. -/
theorem isCompact_of_forall {S : Set Space}
    (hS : ∀ C : Set Space, IsClosed C → (C ∩ S).Infinite → S ⊆ C) : IsCompact S := by
  intro f hf hfS
  by_cases hfin : ∃ T ∈ f, T.Finite
  · obtain ⟨T, hT, hTf⟩ := hfin
    have hc : IsCompact (S ∩ T) := (hTf.subset inter_subset_right).isCompact
    obtain ⟨x, hx, hxf⟩ := hc (le_inf hfS (le_principal_iff.2 hT) |>.trans
      (by rw [inf_principal]))
    exact ⟨x, hx.1, hxf⟩
  push Not at hfin
  obtain ⟨p, hp⟩ : S.Nonempty := by
    by_contra h
    rw [Set.not_nonempty_iff_eq_empty] at h
    exact hf.ne (by simpa [h] using hfS)
  refine ⟨p, hp, clusterPt_iff_nonempty.2 fun U hU V hV => ?_⟩
  obtain ⟨W, hWU, hWo, hpW⟩ := mem_nhds_iff.1 hU
  have hfinW : (Wᶜ ∩ S).Finite := by
    by_contra h
    exact hS Wᶜ hWo.isClosed_compl h hp hpW
  have hVS : V ∩ S ∈ f := inter_mem hV (le_principal_iff.1 hfS)
  have hni : ¬ V ∩ S ⊆ Wᶜ ∩ S := fun h => hfin _ hVS (hfinW.subset h)
  obtain ⟨y, hy, hyW⟩ := Set.not_subset.1 hni
  refine ⟨y, hWU ?_, hy.1⟩
  by_contra h
  exact hyW ⟨h, hy.2⟩

theorem isCompact_a (k : ℤ) : IsCompact (sp (a k)) := by
  refine isCompact_of_forall fun C hC hk => ?_
  rcases isClosed_iff.1 hC with h | h
  · exact h ▸ subset_univ _
  · exact h.2.1 k hk

theorem isCompact_g (k : ℤ) : IsCompact (sp (g k)) := by
  refine isCompact_of_forall fun C hC hk => ?_
  rcases isClosed_iff.1 hC with h | h
  · exact h ▸ subset_univ _
  · exact (g_subset_G k).trans (h.2.2 k hk)

theorem isCompact_cover (F A B : Finset ℤ) : IsCompact (sp (cover F A B)) :=
  (((show (sp (F : Set ℤ)).Finite from F.finite_toSet).isCompact).union
    (A.finite_toSet.isCompact_biUnion fun k _ => isCompact_a k)).union
    (B.finite_toSet.isCompact_biUnion fun k _ => isCompact_g k)

instance : CompactSpace Space := by
  refine ⟨fun f hf _ => ?_⟩
  by_cases h0 : ClusterPt (pt 0) f
  · exact ⟨_, mem_univ _, h0⟩
  rw [clusterPt_iff_nonempty] at h0
  push Not at h0
  obtain ⟨U, hU, V, hV, hUV⟩ := h0
  obtain ⟨W, hWU, hWo, h0W⟩ := mem_nhds_iff.1 hU
  have hC : IsCl Wᶜ := isClosed_iff.1 hWo.isClosed_compl
  have hne : (Wᶜ : Set ℤ) ≠ univ := fun h => (h ▸ mem_univ (0 : ℤ) : pt 0 ∈ Wᶜ) h0W
  obtain ⟨F, A, B, hsub⟩ := (hC.resolve_left hne).1
  have hK : IsCompact (Wᶜ : Set Space) :=
    (isCompact_cover F A B).of_isClosed_subset hWo.isClosed_compl hsub
  have hVW : V ⊆ Wᶜ := fun y hy hyW => (Set.not_nonempty_iff_eq_empty.2 hUV) ⟨y, hWU hyW, hy⟩
  obtain ⟨x, -, hx⟩ := hK (le_principal_iff.2 (mem_of_superset hV hVW))
  exact ⟨x, mem_univ _, hx⟩

/-! ### Homogeneity -/

theorem preimage_a (s k : ℤ) : (· + s) ⁻¹' a k = a (k - s) := by
  ext x; simp only [mem_preimage, mem_a]; ring_nf

theorem preimage_g (s k : ℤ) : (· + s) ⁻¹' g k = g (k - s) := by
  ext x; simp only [mem_preimage, mem_g]; ring_nf

theorem preimage_G (s k : ℤ) : (· + s) ⁻¹' G k = G (k - s) := by
  simp only [G, preimage_union, preimage_a, preimage_g]
  congr 3; ring

theorem isCl_preimage {C : Set ℤ} (hC : IsCl C) (s : ℤ) : IsCl ((· + s) ⁻¹' C) := by
  rcases hC with rfl | ⟨⟨F, A, B, hsub⟩, ha, hg⟩
  · exact Or.inl rfl
  have hinj : Function.Injective (· + s : ℤ → ℤ) := add_left_injective s
  refine Or.inr ⟨⟨F.image (· - s), A.image (· - s), B.image (· - s), fun x hx => ?_⟩, ?_, ?_⟩
  · have := hsub hx
    simp only [cover, mem_union, Finset.mem_coe, mem_iUnion, exists_prop] at this
    simp only [cover, mem_union, Finset.coe_image, mem_image, Finset.mem_coe, mem_iUnion,
      exists_prop, Finset.mem_image, exists_exists_and_eq_and]
    rcases this with (h | ⟨k, hk, h⟩) | ⟨k, hk, h⟩
    · exact Or.inl (Or.inl ⟨_, h, by ring⟩)
    · exact Or.inl (Or.inr ⟨k, hk, by rw [← preimage_a]; exact h⟩)
    · exact Or.inr ⟨k, hk, by rw [← preimage_g]; exact h⟩
  · intro k hk
    have e : (· + s) ⁻¹' C ∩ a k = (· + s) ⁻¹' (C ∩ a (k + s)) := by
      rw [preimage_inter, preimage_a, add_sub_cancel_right]
    rw [e] at hk
    have := ha (k + s) (fun hf => hk (hf.preimage hinj.injOn))
    rw [← add_sub_cancel_right k s, ← preimage_a]
    exact preimage_mono this
  · intro k hk
    have e : (· + s) ⁻¹' C ∩ g k = (· + s) ⁻¹' (C ∩ g (k + s)) := by
      rw [preimage_inter, preimage_g, add_sub_cancel_right]
    rw [e] at hk
    have := hg (k + s) (fun hf => hk (hf.preimage hinj.injOn))
    rw [← add_sub_cancel_right k s, ← preimage_G]
    exact preimage_mono this

theorem continuous_add_right (s : ℤ) : Continuous fun x : Space => pt (val x + s) :=
  continuous_iff_isClosed.2 fun _ hC => isClosed_iff.2 (isCl_preimage (isClosed_iff.1 hC) s)

/-- Translation by `s` as a homeomorphism of `Space`. -/
def translate (s : ℤ) : Space ≃ₜ Space where
  toFun x := pt (val x + s)
  invFun x := pt (val x - s)
  left_inv x := show val x + s - s = val x by ring
  right_inv x := show val x - s + s = val x by ring
  continuous_toFun := continuous_add_right s
  continuous_invFun := by simpa [sub_eq_add_neg] using continuous_add_right (-s)

theorem val_translate (s : ℤ) (x : Space) : val (translate s x) = val x + s := rfl

instance : TopologyByExample.HomogeneousSpace Space :=
  ⟨fun x y => ⟨translate (val y - val x), by
    change val x + (val y - val x) = val y; ring⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4927

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CompactT1HomogeneousInt.Rigid
section _Consolidated_002

/-!
# Every homeomorphism of `Space` is a translation

For the space `Space` of `TopologyByExample.OpenProblems.Solutions.TbeOp4927.Basic` (the
integers, with the closed sets generated by the lines `a k = k + {4ⁿ}` and the sets
`G k = a k ∪ a (k + 1) ∪ (k + {2 · 4ⁿ})`) we show that every homeomorphism is a translation
(`exists_translation`). Hence no homeomorphism exchanges two points (`not_bihomogeneous`): `Space`
is a compact T₁ homogeneous space which is not bihomogeneous.

Outline. The infinite closed sets are exactly the sets containing a line, so a homeomorphism `h`
permutes the lines: `h '' a k = a (σ k)`. The closed set `h '' G k` contains exactly the lines
`a (σ k)` and `a (σ (k + 1))` and infinitely many further points, which must fill out a whole
`G m`; so `{m, m + 1} = {σ k, σ (k + 1)}`. Thus `σ` moves consecutive integers to consecutive
integers, so `σ` is `k ↦ σ 0 + k` or `k ↦ σ 0 - k`. Since `x` is the least element of `a (x - 1)`
and lies on `a (x - 4ⁿ)` for every `n`, the first case makes `h` a translation and the second is
impossible.

The construction and the argument are the agents' own; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4927

/-- A set covered by a finite set and finitely many atoms, if infinite, meets one atom in an
infinite set. -/
theorem exists_atom {C : Set ℤ} {F A B : Finset ℤ} (hsub : C ⊆ cover F A B)
    (hinf : C.Infinite) :
    (∃ k ∈ A, (C ∩ a k).Infinite) ∨ ∃ k ∈ B, (C ∩ g k).Infinite := by
  by_contra hne
  push Not at hne
  obtain ⟨hA, hB⟩ := hne
  refine hinf (((F.finite_toSet.union (A.finite_toSet.biUnion fun k hk =>
    hA k hk)).union (B.finite_toSet.biUnion fun k hk => hB k hk)).subset fun x hx => ?_)
  have := hsub hx
  simp only [cover, mem_union, Finset.mem_coe, mem_iUnion, exists_prop] at this ⊢
  rcases this with (h | ⟨k, hk, h⟩) | ⟨k, hk, h⟩
  · exact Or.inl (Or.inl h)
  · exact Or.inl (Or.inr ⟨k, hk, hx, h⟩)
  · exact Or.inr ⟨k, hk, hx, h⟩

/-- Every infinite closed set contains a line. -/
theorem exists_a_subset {C : Set Space} (hC : IsClosed C) (hinf : C.Infinite) :
    ∃ j, sp (a j) ⊆ C := by
  rcases isClosed_iff.1 hC with h | ⟨⟨F, A, B, hsub⟩, ha, hg⟩
  · exact ⟨0, h ▸ subset_univ _⟩
  rcases exists_atom hsub hinf with ⟨k, -, hk⟩ | ⟨k, -, hk⟩
  · exact ⟨k, ha k hk⟩
  · exact ⟨k, (a_subset_G k).trans (hg k hk)⟩

/-- A closed set meeting a line in an infinite set contains it. -/
theorem a_subset_of_infinite {C : Set Space} (hC : IsClosed C) {k : ℤ}
    (h : (C ∩ sp (a k)).Infinite) : sp (a k) ⊆ C := by
  rcases isClosed_iff.1 hC with hu | hg
  · exact hu ▸ subset_univ _
  · exact hg.2.1 k h

theorem symm_image_image' (h : Space ≃ₜ Space) (s : Set Space) : h.symm '' (h '' s) = s := by
  rw [image_image]; simp

theorem image_symm_image' (h : Space ≃ₜ Space) (s : Set Space) : h '' (h.symm '' s) = s := by
  rw [image_image]; simp

theorem infinite_sp_a (k : ℤ) : (sp (a k)).Infinite := infinite_a k

/-- A homeomorphism maps each line onto a line. -/
theorem exists_image_a (h : Space ≃ₜ Space) (k : ℤ) : ∃ j, h '' sp (a k) = sp (a j) := by
  obtain ⟨j, hj⟩ := exists_a_subset (h.isClosed_image.2 (isClosed_a k))
    ((infinite_sp_a k).image h.injective.injOn)
  refine ⟨j, Subset.antisymm ?_ hj⟩
  have hsub : h.symm '' sp (a j) ⊆ sp (a k) := by
    have := image_mono (f := h.symm) hj
    rwa [symm_image_image' h] at this
  have hk : sp (a k) ⊆ h.symm '' sp (a j) := by
    refine a_subset_of_infinite (h.symm.isClosed_image.2 (isClosed_a j)) ?_
    rw [inter_eq_left.2 hsub]
    exact (infinite_sp_a j).image h.symm.injective.injOn
  have := image_mono (f := h) hk
  rwa [image_symm_image' h] at this

/-- The permutation of the lines induced by a homeomorphism. -/
noncomputable def σ (h : Space ≃ₜ Space) (k : ℤ) : ℤ := (exists_image_a h k).choose

theorem image_a (h : Space ≃ₜ Space) (k : ℤ) : h '' sp (a k) = sp (a (σ h k)) :=
  (exists_image_a h k).choose_spec

theorem sp_a_injective : Injective fun k => sp (a k) := a_injective

theorem mem_a_iff (h : Space ≃ₜ Space) (k : ℤ) (x : Space) :
    h x ∈ sp (a (σ h k)) ↔ x ∈ sp (a k) := by
  rw [← image_a, h.injective.mem_set_image]

theorem σ_injective (h : Space ≃ₜ Space) : Injective (σ h) := by
  intro j k hjk
  have e : h '' sp (a j) = h '' sp (a k) := by rw [image_a, image_a, hjk]
  exact sp_a_injective (h.injective.image_injective e)

theorem eq_σ_of_subset {h : Space ≃ₜ Space} {j k : ℤ} (hj : sp (a j) ⊆ h '' sp (G k)) :
    j = σ h k ∨ j = σ h (k + 1) := by
  obtain ⟨i, hi⟩ := exists_image_a h.symm j
  have hiG : a i ⊆ G k := by
    have := image_mono (f := h.symm) hj
    rwa [symm_image_image' h, hi] at this
  have hji : sp (a j) = sp (a (σ h i)) := by
    rw [← image_a, ← hi, image_symm_image' h]
  have := sp_a_injective hji
  rcases eq_of_a_subset_G hiG with rfl | rfl
  · exact Or.inl this
  · exact Or.inr this

theorem infinite_g_diff (k : ℤ) : (g k \ (a k ∪ a (k + 1))).Infinite := by
  rw [← sdiff_inter_self_eq_sdiff]
  refine (infinite_g k).sdiff ?_
  rw [union_inter_distrib_right]
  exact (finite_a_inter_g k k).union (finite_a_inter_g (k + 1) k)

/-- Consecutive lines go to consecutive lines. -/
theorem σ_succ (h : Space ≃ₜ Space) (k : ℤ) :
    σ h (k + 1) = σ h k + 1 ∨ σ h (k + 1) = σ h k - 1 := by
  set C : Set Space := h '' sp (G k) with hCdef
  have hC : IsClosed C := h.isClosed_image.2 (isClosed_G k)
  have hne : C ≠ univ := by
    intro hu
    have : h (pt k) ∈ C := hu ▸ mem_univ _
    exact self_not_mem_G k (h.injective.mem_set_image.1 this)
  obtain ⟨⟨F, A, B, hsub⟩, ha, hg⟩ := (isClosed_iff.1 hC).resolve_left hne
  set R : Set Space := h '' sp (g k \ (a k ∪ a (k + 1))) with hRdef
  have hRC : R ⊆ C := image_mono fun x hx => g_subset_G k hx.1
  have hR : R.Infinite := (show (sp (g k \ (a k ∪ a (k + 1)))).Infinite from
    infinite_g_diff k).image h.injective.injOn
  have hinj := σ_injective h
  have hσ : σ h (k + 1) ≠ σ h k := fun e => by have := hinj e; omega
  rcases exists_atom (hRC.trans hsub) hR with ⟨j, -, hj⟩ | ⟨m, -, hm⟩
  · exfalso
    have hjC : sp (a j) ⊆ C := ha j (hj.mono (inter_subset_inter_left _ hRC))
    have hdisj : ∀ i, i = k ∨ i = k + 1 → R ∩ h '' sp (a i) = ∅ := by
      intro i hi
      rw [hRdef, ← image_inter h.injective]
      refine image_eq_empty.2 (eq_empty_of_forall_notMem fun x hx => hx.1.2 ?_)
      rcases hi with rfl | rfl
      · exact Or.inl hx.2
      · exact Or.inr hx.2
    rcases eq_σ_of_subset hjC with rfl | rfl
    · have hj' : (R ∩ h '' sp (a k)).Infinite := by rw [image_a]; exact hj
      rw [hdisj k (Or.inl rfl)] at hj'
      exact hj' finite_empty
    · have hj' : (R ∩ h '' sp (a (k + 1))).Infinite := by rw [image_a]; exact hj
      rw [hdisj (k + 1) (Or.inr rfl)] at hj'
      exact hj' finite_empty
  · have hGC : G m ⊆ C := hg m (hm.mono (inter_subset_inter_left _ hRC))
    have h1 := eq_σ_of_subset ((a_subset_G m).trans hGC)
    have h2 := eq_σ_of_subset ((a_succ_subset_G m).trans hGC)
    omega

/-- An injective map `ℤ → ℤ` moving consecutive integers to consecutive integers is a
translation or a reflection. -/
theorem affine_of_succ {f : ℤ → ℤ} (hinj : Injective f)
    (hs : ∀ k, f (k + 1) = f k + 1 ∨ f (k + 1) = f k - 1) :
    (∀ k, f k = f 0 + k) ∨ ∀ k, f k = f 0 - k := by
  have hd : ∀ k, f (k + 1) - f k = f (k + 1 + 1) - f (k + 1) := by
    intro k
    have h1 := hs k
    have h2 := hs (k + 1)
    have h3 : f (k + 1 + 1) ≠ f k := fun e => by have := hinj e; omega
    omega
  have hc : ∀ k, f (k + 1) - f k = f 1 - f 0 := by
    intro k
    induction k using Int.induction_on with
    | zero => simp
    | succ i ih => rw [← hd, ih]
    | pred i ih =>
      have := hd (-(i : ℤ) - 1)
      rw [show -(i : ℤ) - 1 + 1 = -i by ring] at this
      rw [show -(i : ℤ) - 1 + 1 = -i by ring]
      omega
  have hlin : ∀ k, f k = f 0 + k * (f 1 - f 0) := by
    intro k
    induction k using Int.induction_on with
    | zero => simp
    | succ i ih => linear_combination hc i + ih
    | pred i ih =>
      have := hc (-(i : ℤ) - 1)
      rw [show -(i : ℤ) - 1 + 1 = -i by ring] at this
      linear_combination ih - this
  rcases hs 0 with h0 | h0
  · left; intro k; rw [hlin k]; simp only [zero_add] at h0; rw [h0]; ring
  · right; intro k; rw [hlin k]; simp only [zero_add] at h0; rw [h0]; ring

theorem exists_four_pow_gt (z : ℤ) : ∃ n : ℕ, z < (4 : ℤ) ^ n := by
  refine ⟨z.toNat, ?_⟩
  have h1 : z ≤ (z.toNat : ℤ) := Int.self_le_toNat z
  have h2 : z.toNat < 4 ^ z.toNat := Nat.lt_pow_self (by norm_num)
  have h3 : ((z.toNat : ℕ) : ℤ) < ((4 ^ z.toNat : ℕ) : ℤ) := by exact_mod_cast h2
  push_cast at h3
  omega

theorem pt_mem_sp_a {n k : ℤ} : pt n ∈ sp (a k) ↔ n - k ∈ P := Iff.rfl

theorem mem_sp_a {x : Space} {k : ℤ} : x ∈ sp (a k) ↔ val x - k ∈ P := Iff.rfl

/-- Every homeomorphism of `Space` is a translation. -/
theorem exists_translation (h : Space ≃ₜ Space) : ∃ t : ℤ, ∀ x, val (h x) = val x + t := by
  rcases affine_of_succ (σ_injective h) (σ_succ h) with hσ | hσ
  · refine ⟨σ h 0, fun x => ?_⟩
    have h1 : x ∈ sp (a (val x - 1)) := mem_sp_a.2 (by simpa using one_mem_P)
    rw [← mem_a_iff h, hσ, mem_sp_a] at h1
    have h2 : h x ∈ sp (a (val (h x) - 1)) := mem_sp_a.2 (by simpa using one_mem_P)
    have e : val (h x) - 1 = σ h (val (h x) - 1 - σ h 0) := by rw [hσ]; ring
    rw [e, mem_a_iff, mem_sp_a] at h2
    have := one_le_of_mem_P h1
    have := one_le_of_mem_P h2
    omega
  · exfalso
    obtain ⟨x⟩ : Nonempty Space := ⟨pt 0⟩
    obtain ⟨n, hn⟩ := exists_four_pow_gt (val (h x) - σ h 0 + val x)
    have h1 : x ∈ sp (a (val x - 4 ^ n)) := mem_sp_a.2 (by rw [sub_sub_cancel]; exact ⟨n, rfl⟩)
    rw [← mem_a_iff h, hσ, mem_sp_a] at h1
    have := one_le_of_mem_P h1
    omega

/-- No homeomorphism of `Space` exchanges `0` and `1`. -/
theorem not_bihomogeneous : ¬ TopologyByExample.BihomogeneousSpace Space := by
  rintro ⟨hb⟩
  obtain ⟨h, h0, h1⟩ := hb (pt 0) (pt 1)
  obtain ⟨t, ht⟩ := exists_translation h
  have e0 := ht (pt 0)
  have e1 := ht (pt 1)
  rw [h0] at e0
  rw [h1] at e1
  simp only [val_pt] at e0 e1
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp4927

end

end _Consolidated_002
