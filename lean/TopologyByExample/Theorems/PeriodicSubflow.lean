/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Dynamics.Minimal
public import Mathlib.GroupTheory.GroupAction.SubMulAction.OfStabilizer
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.TypeStar
import TopologyByExample.Theorems.Consolidated.TbeOp0381

/-!
# Countable actions detecting real functions

In a minimal compact flow, choose a countable subgroup so that every nonempty
closed subflow for the subgroup projects onto the factor defined by the subgroup
translates of one given real function. For abelian actions we also record
properties of the stabilizer of such a minimal subflow.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.HomeoGroups.AbelianOrbit

variable {G X : Type*} [Group G] [TopologicalSpace X] [CompactSpace X] [MulAction G X]
  [ContinuousConstSMul G X]

open scoped Pointwise

private theorem test_cover (hd : ∀ x : X, Dense (Set.range fun g : G => g • x))
    (f : X → ℝ) (hf : Continuous f) (n : ℕ) (F : Finset G) :
    ∃ T : Finset G, ∀ x y : X, ∃ h ∈ T,
      ∀ g ∈ F, dist (f (g • h • x)) (f (g • y)) < 1 / (n + 1 : ℝ) := by
  let V (y : X) := ⋂ g ∈ F, {z : X | dist (f (g • z)) (f (g • y)) < 1 / (n + 1 : ℝ)}
  let U (h : G) := ⋂ g ∈ F, {p : X × X |
    dist (f (g • h • p.1)) (f (g • p.2)) < 1 / (n + 1 : ℝ)}
  have hu (h : G) : IsOpen (U h) := by
    refine F.finite_toSet.isOpen_biInter fun g _ ↦ isOpen_lt ?_ continuous_const
    exact (hf.comp ((continuous_const_smul g).comp
      ((continuous_const_smul h).comp continuous_fst))).dist
      (hf.comp ((continuous_const_smul g).comp continuous_snd))
  have hcov : univ ⊆ ⋃ h, U h := by
    rintro ⟨x, y⟩ -
    have hv : IsOpen (V y) := F.finite_toSet.isOpen_biInter fun g _ ↦
      isOpen_lt ((hf.comp (continuous_const_smul g)).dist continuous_const) continuous_const
    have hy : y ∈ V y := mem_iInter₂.mpr fun g _ ↦ by
      simp only [mem_ofPred_eq, dist_self]
      positivity
    obtain ⟨_, ⟨h, rfl⟩, hmem⟩ := (hd x).exists_mem_open hv ⟨y, hy⟩
    exact mem_iUnion.mpr ⟨h, mem_iInter₂.mpr fun g hg ↦ mem_iInter₂.mp hmem g hg⟩
  obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover U hu hcov
  refine ⟨T, fun x y ↦ ?_⟩
  obtain ⟨h, hh, hp⟩ := mem_iUnion₂.mp (hT (mem_univ (x, y)))
  exact ⟨h, hh, mem_iInter₂.mp hp⟩

/-- Every invariant compact set for this countable subgroup sees every value of
the orbit map formed with the same subgroup. -/
theorem exists_detecting_subgroup (hd : ∀ x : X, Dense (Set.range fun g : G => g • x))
    (f : X → ℝ) (hf : Continuous f) :
    ∃ H : Subgroup G, Countable H ∧
      ∀ K : Set X, K.Nonempty → IsClosed K → (∀ h : H, ∀ x ∈ K, (h : G) • x ∈ K) →
        ∀ y : X, ∃ z ∈ K, ∀ h : H, f ((h : G) • z) = f ((h : G) • y) := by
  classical
  choose T hT using test_cover hd f hf
  let ops (n : ℕ) (F : Finset G) :=
    (T n F : Set G) ∪ ((F : Set G) * (F : Set G)⁻¹)
  have hops (n : ℕ) (F : Finset G) : (ops n F).Countable :=
    ((T n F).finite_toSet.union (F.finite_toSet.mul F.finite_toSet.inv)).countable
  obtain ⟨D, h1, hc, hD⟩ := ScreenableDowker.exists_countable_closed ops hops
    (countable_singleton (1 : G))
  have hdiv (x : G) (hx : x ∈ D) (y : G) (hy : y ∈ D) : x * y⁻¹ ∈ D := by
    have hs : (({x, y} : Finset G) : Set G) ⊆ D := by simp [insert_subset_iff, hx, hy]
    exact hD 0 _ hs (Or.inr (Set.mul_mem_mul (by simp) (Set.inv_mem_inv.mpr (by simp))))
  let H := Subgroup.ofDiv D ⟨1, h1 rfl⟩ hdiv
  refine ⟨H, hc.to_subtype, fun K hK hcl hi y ↦ ?_⟩
  let A (p : Finset H × ℕ) := K ∩ ⋂ g ∈ p.1, {z : X |
    dist (f ((g : G) • z)) (f ((g : G) • y)) ≤ 1 / (p.2 + 1 : ℝ)}
  have ha (p) : IsClosed (A p) := hcl.inter (isClosed_iInter fun g ↦ isClosed_iInter fun _ ↦
    isClosed_le ((hf.comp (continuous_const_smul (g : G))).dist continuous_const) continuous_const)
  have ham : Antitone A := by
    intro p q hpq z hz
    refine ⟨hz.1, mem_iInter₂.mpr fun g hg ↦ ?_⟩
    have hle : 1 / (q.2 + 1 : ℝ) ≤ 1 / (p.2 + 1 : ℝ) :=
      one_div_le_one_div_of_le (by positivity) (add_le_add_left (Nat.cast_le.mpr hpq.2) _)
    exact hle.trans' (mem_iInter₂.mp hz.2 g (hpq.1 hg))
  have hne (p) : (A p).Nonempty := by
    let F := p.1.image (Subtype.val : H → G)
    have hs : (F : Set G) ⊆ D := by
      intro g hg
      obtain ⟨h, -, rfl⟩ := Finset.mem_image.mp hg
      exact h.property
    obtain ⟨x, hx⟩ := hK
    obtain ⟨g, hg, he⟩ := hT p.2 F x y
    refine ⟨g • x, hi ⟨g, hD p.2 _ hs (Or.inl hg)⟩ x hx, mem_iInter₂.mpr fun h hh ↦ ?_⟩
    exact (he h (Finset.mem_image_of_mem _ hh)).le
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    A ham.directed_ge hne (fun p ↦ (ha p).isCompact) ha
  refine ⟨z, (mem_iInter.mp hz (∅, 0)).1, fun h ↦ ?_⟩
  by_contra hne
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hne)
  exact hn.not_ge (mem_iInter₂.mp (mem_iInter.mp hz ({h}, n)).2 h (by simp))
/-- A minimal compact subflow for the action of a subgroup. -/
theorem minimal_subflow [Nonempty X] (H : Subgroup G) :
    ∃ K : Set X, K.Nonempty ∧ IsClosed K ∧ (∀ h : H, ∀ x ∈ K, (h : G) • x ∈ K) ∧
      ∀ x ∈ K, closure (range fun h : H ↦ (h : G) • x) = K := by
  let A := {K : Set X | K.Nonempty ∧ IsClosed K ∧ ∀ h : H, ∀ x ∈ K, (h : G) • x ∈ K}
  have hu : univ ∈ A := ⟨univ_nonempty, isClosed_univ, fun _ _ _ ↦ mem_univ _⟩
  obtain ⟨K, -, hK, hmin⟩ := zorn_superset_nonempty A (by
    intro c hc hc' hne
    have : Nonempty c := hne.to_subtype
    have dir : Directed (· ⊇ ·) (Subtype.val : c → Set X) := by
      intro i j
      rcases hc'.total i.property j.property with hij | hji
      · exact ⟨i, le_rfl, hij⟩
      · exact ⟨j, hji, le_rfl⟩
    have hc₁ (i : c) : (i : Set X).Nonempty := (hc i.property).1
    have hc₂ (i : c) : IsClosed (i : Set X) := (hc i.property).2.1
    refine ⟨⋂ i : c, (i : Set X), ⟨?_, isClosed_iInter hc₂, ?_⟩, ?_⟩
    · exact IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ dir hc₁
        (fun i ↦ (hc₂ i).isCompact) hc₂
    · exact fun h x hx ↦ mem_iInter.mpr fun i ↦
        (hc i.property).2.2 h x (mem_iInter.mp hx i)
    · exact fun t ht ↦ iInter_subset _ (⟨t, ht⟩ : c)) univ hu
  obtain ⟨hne, hcl, hi⟩ := hK
  refine ⟨K, hne, hcl, hi, fun x hx ↦ ?_⟩
  have hsub : closure (range fun h : H ↦ (h : G) • x) ⊆ K :=
    closure_minimal (range_subset_iff.mpr fun h ↦ hi h x hx) hcl
  refine hsub.antisymm (hmin ⟨(range_nonempty _).closure, isClosed_closure, ?_⟩ hsub)
  intro h
  refine closure_minimal ?_ (isClosed_closure.preimage (continuous_const_smul (h : G)))
  rintro _ ⟨g, rfl⟩
  exact subset_closure ⟨h * g, by simp [mul_smul]⟩
section Stabilizer

variable {B : Type*} [CommGroup B] [MulAction B X] [ContinuousConstSMul B X]

omit [CompactSpace X] in
/-- A translate meeting a minimal subflow is that subflow. -/
theorem mem_stabilizer_of_meets (H : Subgroup B) {K : Set X} (hcl : IsClosed K)
    (hi : ∀ h : H, ∀ x ∈ K, (h : B) • x ∈ K)
    (hd : ∀ x ∈ K, closure (range fun h : H ↦ (h : B) • x) = K)
    (g : B) {x : X} (hx : x ∈ K) (hg : g • x ∈ K) :
    g ∈ MulAction.stabilizer B K := by
  have hsub (a : B) {z : X} (hz : z ∈ K) (ha : a • z ∈ K) : ∀ y ∈ K, a • y ∈ K := by
    have hpre : K ⊆ (a • ·) ⁻¹' K := by
      conv_lhs => rw [← hd z hz]
      refine closure_minimal ?_ (hcl.preimage (continuous_const_smul a))
      rintro _ ⟨h, rfl⟩
      change a • (h : B) • z ∈ K
      exact (smul_comm (h : B) a z) ▸ hi h _ ha
    exact fun _ hy ↦ hpre hy
  refine MulAction.mem_stabilizer_iff.mpr (Set.Subset.antisymm ?_ ?_)
  · rintro _ ⟨y, hy, rfl⟩
    exact hsub g hx hg y hy
  · exact fun y hy ↦ ⟨g⁻¹ • y, hsub g⁻¹ hg (by simpa) _ hy, smul_inv_smul g y⟩

omit [CompactSpace X] in
/-- Finiteness of the number of orbits passes to the stabilizer of a minimal subflow. -/
theorem stabilizer_orbits (H : Subgroup B) {K : Set X} (hne : K.Nonempty) (hcl : IsClosed K)
    (hi : ∀ h : H, ∀ x ∈ K, (h : B) • x ∈ K)
    (hd : ∀ x ∈ K, closure (range fun h : H ↦ (h : B) • x) = K)
    (ho : ∃ S : Set X, S.Finite ∧ ∀ x, ∃ y ∈ S, ∃ g : B, g • y = x) :
    ∃ S : Set K, S.Finite ∧ ∀ x, ∃ y ∈ S, ∃ g : MulAction.stabilizer B K, g • y = x := by
  classical
  obtain ⟨S, hS, hrep⟩ := ho
  have hsel (y : X) : ∃ z : K, (∃ a : B, a • y ∈ K) → ∃ b : B, b • y = (z : X) := by
    by_cases ha : ∃ a : B, a • y ∈ K
    · obtain ⟨a, ha⟩ := ha
      exact ⟨⟨_, ha⟩, fun _ ↦ ⟨a, rfl⟩⟩
    · exact ⟨⟨_, hne.choose_spec⟩, fun h ↦ (ha h).elim⟩
  choose z hz using hsel
  refine ⟨z '' S, hS.image _, fun x ↦ ?_⟩
  obtain ⟨y, hy, a, ha⟩ := hrep x
  obtain ⟨b, hb⟩ := hz y ⟨a, ha.symm ▸ x.property⟩
  have hg : (a * b⁻¹) • (z y : X) = (x : X) := by
    rw [← hb, mul_smul, inv_smul_smul, ha]
  have hmem := mem_stabilizer_of_meets H hcl hi hd (a * b⁻¹) (z y).property
    (hg.symm ▸ x.property)
  exact ⟨z y, mem_image_of_mem _ hy, ⟨_, hmem⟩, Subtype.ext hg⟩

omit [CompactSpace X] in
/-- The dense orbits inside a minimal subflow, viewed via the action of its
setwise stabilizer. -/
theorem dense_stabilizer_inclusion (H : Subgroup B) {K : Set X} (hne : K.Nonempty)
    (hcl : IsClosed K) (hi : ∀ h : H, ∀ x ∈ K, (h : B) • x ∈ K)
    (hd : ∀ x ∈ K, closure (range fun h : H ↦ (h : B) • x) = K) :
    ∃ hle : H ≤ MulAction.stabilizer B K,
      ∀ x : K, Dense (range fun h : H ↦ Subgroup.inclusion hle h • x) := by
  obtain ⟨z, hz⟩ := hne
  have hle : H ≤ MulAction.stabilizer B K := fun g hg ↦
    mem_stabilizer_of_meets H hcl hi hd g hz (hi ⟨g, hg⟩ z hz)
  refine ⟨hle, fun x ↦ IsInducing.subtypeVal.dense_iff.mpr fun y ↦ ?_⟩
  rw [← range_comp]
  change (y : X) ∈ closure (range fun h : H ↦ (h : B) • (x : X))
  rw [hd _ x.property]
  exact y.property

end Stabilizer

end TopologyByExample.HomeoGroups.AbelianOrbit
