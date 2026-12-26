/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.ChainSpace.WordPerm
import TopologyByExample.Theorems.Banach.Asplund.StrongEmbedding
import TopologyByExample.Theorems.Banach.Reflexivity.Dentability

/-!
# A permutation test for reflexive representability

Small slices of orbits give scalar tests for membership in a prescribed
identity neighbourhood. The resulting permutation test works for all
commuting arrays at once, without cardinality bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter Metric
open TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.Banach.StrongLinearAction

variable {G V : Type*} [Group G] [TopologicalSpace G] [NormedAddCommGroup V]
  [NormedSpace ℝ V] (π : StrongLinearAction G V)

/-- On a reflexive space a single matrix coefficient controls displacement
of a given vector under the action. -/
theorem exists_coefficient_test (hV : IsReflexive V) (v : V) {ε : ℝ} (hε : 0 < ε) :
    ∃ f : StrongDual ℝ V, ∃ a : ℝ, a < f v ∧
      ∀ g, a < π.coefficient v f g → ‖π.act g v - v‖ < ε := by
  let s := range fun g ↦ π.act g v
  have hb : Bornology.IsBounded s := by
    refine (isBounded_closedBall (x := (0 : V)) (r := ‖v‖)).subset ?_
    rintro _ ⟨g, rfl⟩
    exact mem_closedBall_zero_iff.mpr (π.act g |>.norm_map v).le
  obtain ⟨f, a, ⟨_, ⟨b, rfl⟩, h⟩, hs⟩ :=
    hV.hasSmallSlices (range_nonempty _) hb ε hε
  refine ⟨f.comp (π.operator b), a, h, fun g hg ↦ ?_⟩
  rw [← dist_eq_norm, ← (π.act b).isometry.dist_eq, ← π.mul_act]
  refine hs _ (mem_range_self (b * g)) ?_ _ (mem_range_self b) h
  rw [π.mul_act]
  exact hg

/-- If all increasing evaluations of one word in commuting sequences
lie in a sufficiently small neighbourhood, some increasing evaluation
of every permutation lies in the prescribed neighbourhood. -/
theorem exists_mem_nhds_permutation {κ : Type*} (hV : IsReflexive V)
    (he : IsEmbedding fun g x ↦ π.act g x) {U : Set G} (hU : U ∈ 𝓝 1) :
    ∃ N ∈ 𝓝 (1 : G), ∀ a : κ → ℕ → G, (∀ i j n m, Commute (a i n) (a j m)) →
      ∀ w z : List κ, w.Perm z →
        (∀ ns : List ℕ, ns.length = w.length → ns.Pairwise (· < ·) →
          wordProd (w.map a) ns ∈ N) →
        ∃ ms : List ℕ, ms.length = z.length ∧ ms.Pairwise (· < ·) ∧
          wordProd (z.map a) ms ∈ U := by
  obtain ⟨F, ε, hε, hF⟩ := exists_finite_tests he.isInducing hU
  choose f r hr hf using fun v : F ↦ π.exists_coefficient_test hV v hε
  let δ (v : F) := (f v v - r v) / 2
  have hd (v : F) : 0 < δ v := half_pos (sub_pos.mpr (hr v))
  refine ⟨{g | ∀ v : F, r v + δ v < π.coefficient v (f v) g}, ?_, ?_⟩
  · refine eventually_all.mpr fun v ↦ IsOpen.mem_nhds
      (isOpen_lt continuous_const (π.continuous_coefficient v (f v))) ?_
    change r v + δ v < f v (π.act 1 v)
    rw [π.one_act]
    unfold δ
    linarith [hr v]
  intro a ha w z hw hN
  obtain ⟨ns, ms, hn, hn', hm, hm', hh⟩ :=
    π.exists_permuted_words hV a ha hw Subtype.val f δ hd
  refine ⟨ms, hm, hm', hF _ fun v hv ↦ ?_⟩
  rw [π.one_act]
  let i : F := ⟨v, hv⟩
  apply hf i
  have h₁ := hN ns hn hn' i
  have h₂ := (abs_lt.mp (hh i)).2
  exact lt_of_add_lt_add_right ((h₁.trans (sub_lt_iff_lt_add.mp h₂)).trans_eq (add_comm ..))

end TopologyByExample.Banach.StrongLinearAction
