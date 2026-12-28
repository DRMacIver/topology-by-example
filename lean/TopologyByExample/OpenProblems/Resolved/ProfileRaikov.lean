/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileBlocks
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.Theorems.RaikovCompleteAbelian
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import Mathlib.Tactic

/-!
# A countable Raĭkov-complete nonmetrizable Fréchet group under CH

A Cauchy filter in the topology of the chosen tests has a coordinatewise
limit. If its support were infinite, small pairwise differences on a test
detecting this support would fail on any sufficiently late block. Thus
the limit belongs to the group, and the same estimates on finite blocks
give actual convergence. Metrizability is impossible by the Baire theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ProfileTests

variable {A : Set Test} {l : Filter G}

private def Small (A : Set Test) (l : Filter G) : Prop :=
  ∀ f ∈ A, ∀ m, ∃ E ∈ l, ∀ x ∈ E, ∀ y ∈ E, Pass f m (x - y)

private theorem point [l.NeBot] (h : Small A l) (hc : ∀ i, coord i ∈ A) :
    ∃ v : ℕ → ZMod 2, ∀ i, ∀ᶠ x in l, x i = v i := by
  have he (i) : ∃ b, ∀ᶠ x in l, x i = b := by
    obtain ⟨E, he, hp⟩ := h _ (hc i) 1
    obtain ⟨y, hy⟩ := Filter.nonempty_of_mem he
    refine ⟨y i, mem_of_superset he fun x hx ↦ sub_eq_zero.mp ?_⟩
    exact coord_zero (hp x hx y hy)
  exact Classical.axiomOfChoice he

private theorem finite [l.NeBot] (h : Small A l) (ha : Exhaustive A) {v : ℕ → ZMod 2}
    (hv : ∀ i, ∀ᶠ x in l, x i = v i) : {i | v i ≠ 0}.Finite := by
  by_contra hs
  obtain ⟨f, hf, hd⟩ := ha _ hs
  obtain ⟨E, he, hp⟩ := h f hf 1
  obtain ⟨x, hx⟩ := Filter.nonempty_of_mem he
  let n := x.support.sup id + 1
  obtain ⟨y, hy, hy'⟩ := (Eventually.and (show ∀ᶠ z in l, z ∈ E from he)
    ((eventually_all_finset (f n)).mpr fun i _ ↦ hv i)).exists
  have hsub : f n ⊆ (x - y).support := by
    intro i hi
    have hz : x i = 0 := by
      by_contra hne
      have hh : i ≤ x.support.sup id := Finset.le_sup (f := id) (Finsupp.mem_support_iff.mpr hne)
      exact not_lt.mpr hh ((hd n).2 i hi).2
    have hn : v i ≠ 0 := ((hd n).2 i hi).1
    simp [Finsupp.mem_support_iff, hz, hy' i hi, hn]
  have hh := hp x hx y hy n
  rw [one_mul, Finset.inter_eq_right.mpr hsub] at hh
  exact not_lt.mpr hh (hd n).1

private theorem limit [l.NeBot] (h : Small A l) {z : G}
    (hz : ∀ i, ∀ᶠ x in l, x i = z i) : l ≤ @nhds G (basis A).topology z := by
  let := (basis A).topology
  let := (basis A).isTopologicalAddGroup
  have ht : Tendsto (fun x ↦ x - z) l (𝓝 0) := by
    rw [(basis A).nhds_zero_hasBasis.tendsto_right_iff]
    rintro _ ⟨F, hF, m, rfl⟩
    apply (eventually_all_finset F).mpr
    intro f hf
    obtain ⟨E, he, hp⟩ := h f (hF hf) m
    filter_upwards [he] with x hx n
    obtain ⟨y, hy, hy'⟩ := (Eventually.and (show ∀ᶠ w in l, w ∈ E from he)
      ((eventually_all_finset (f n)).mpr fun i _ ↦ hz i)).exists
    have hs : (x - z).support ∩ f n = (x - y).support ∩ f n := by
      ext i
      by_cases hi : i ∈ f n
      · simp [hi, hy' i hi]
      simp [hi]
    rw [hs]
    exact hp x hx y hy n
  apply tendsto_id'.mp
  change Tendsto (fun x : G ↦ x) l (𝓝 z)
  simpa using (ht.add (tendsto_const_nhds (x := z)))

private theorem complete (u : UniformSpace G) [IsUniformAddGroup G]
    (ht : u.toTopologicalSpace = (basis A).topology)
    (hc : ∀ i, coord i ∈ A) (ha : Exhaustive A) : CompleteSpace G := by
  classical
  constructor
  intro l hl
  obtain ⟨hl, hh⟩ := cauchy_iff.mp hl
  have hs : Small A l := by
    intro f hf m
    have hv : checkSet {f} m ∈ 𝓝 (0 : G) := by
      rw [ht]
      exact (basis A).mem_nhds_zero ⟨{f}, by simpa, m, rfl⟩
    rw [uniformity_eq_comap_nhds_zero] at hh
    obtain ⟨E, he, he'⟩ := hh _ (preimage_mem_comap hv)
    refine ⟨E, he, fun x hx y hy ↦ ?_⟩
    exact he' (mk_mem_prod hy hx) f (Finset.mem_singleton_self _)
  obtain ⟨v, hv⟩ := point hs hc
  have hf := finite hs ha hv
  let z : G := Finsupp.onFinset hf.toFinset v fun _ h ↦ hf.mem_toFinset.mpr h
  refine ⟨z, ?_⟩
  rw [ht]
  exact limit hs hv

private theorem nonmetric (u : UniformSpace G) [IsUniformAddGroup G] [CompleteSpace G]
    (ht : u.toTopologicalSpace = (basis A).topology) : ¬ MetrizableSpace G := by
  intro hm
  have : (uniformity G).IsCountablyGenerated := IsUniformAddGroup.uniformity_countably_generated
  obtain ⟨x, y, hy⟩ := nonempty_interior_of_iUnion_of_closed
    (fun _ ↦ isClosed_singleton) (iUnion_of_singleton G)
  obtain rfl := mem_singleton_iff.mp (interior_subset hy)
  have hu : Tendsto (fun i : ℕ ↦ Finsupp.single i (1 : ZMod 2)) atTop (𝓝 (0 : G)) := by
    rw [ht]
    exact units _
  have hv := (tendsto_const_nhds (x := y)).add hu
  rw [add_zero] at hv
  obtain ⟨n, hn⟩ := (hv.eventually (mem_interior_iff_mem_nhds.mp hy)).exists
  have hz : Finsupp.single n (1 : ZMod 2) = 0 := add_left_cancel (hn.trans (add_zero y).symm)
  exact Finsupp.single_ne_zero.mpr one_ne_zero hz

open ArhangelskiiTkachenkoGroups1 RecentProgress2

/-- Under CH a countable Raĭkov-complete Hausdorff Fréchet group can fail to be
metrizable. -/
public theorem counterexample (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (X : Type) (_ : Group X) (_ : TopologicalSpace X),
      Countable X ∧ IsRaikovCompleteGroup X ∧ FrechetUrysohnSpace X ∧ ¬ MetrizableSpace X := by
  obtain ⟨A, hc, ha, hf⟩ := select ch
  let := (basis A).topology
  let := (basis A).isTopologicalAddGroup
  let := IsTopologicalAddGroup.rightUniformSpace G
  have := isUniformAddGroup_of_addCommGroup (G := G)
  have := t2 hc
  have := complete _ rfl hc ha
  exact ⟨Multiplicative G, inferInstance, inferInstance, inferInstanceAs (Countable G),
    raikovCompleteGroup_multiplicative G, hf, nonmetric (A := A) _ rfl⟩

/-- TBE-OP-0451 has a counterexample under CH. -/
public theorem op451 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ At361RaikovCompleteFrechetGroupMetrizable := by
  obtain ⟨X, g, t, _, hr, hf, hn⟩ := counterexample ch
  exact fun h ↦ hn (h X hr hf)

/-- The counterexample also resolves the countable case under CH. -/
public theorem op1120 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ At361CountableRaikovCompleteFrechetGroupMetrizable := by
  obtain ⟨X, g, t, hc, hr, hf, hn⟩ := counterexample ch
  exact fun h ↦ hn (h X hc hr hf)

/-- Countability supplies the required countable networks in TBE-OP-3288. -/
public theorem op3288 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ ArhangelskiiOmegaMonolithicRaikovCompleteFrechetGroupMetrizable := by
  obtain ⟨X, g, t, hc, hr, hf, hn⟩ := counterexample ch
  intro h
  refine hn (h X hr (fun S _ ↦ ?_) hf)
  exact ⟨range (fun x : closure S ↦ {x}), countable_range _,
    fun _ _ x hx ↦ ⟨{x}, mem_range_self x, rfl, singleton_subset_iff.mpr hx⟩⟩

assert_standard_axioms op451
assert_standard_axioms op1120
assert_standard_axioms op3288

end TopologyByExample.OpenProblems.Resolved.ProfileTests
