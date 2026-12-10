/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties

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
