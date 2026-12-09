/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Algebra.Group.Pointwise
public import TopologyByExample.OpenProblems.Definitions

/-!
# Topologies induced by maps into σ-products and into compact groups

Two facts about initial (induced) topologies used for TBE-OP-1944.

* `frechetUrysohnSpace_induced`: if `e : X → ∀ i, K i` takes values in the σ-product (every
  `e x` has finite support) and every factor `K i` is first countable, then `X` with the
  topology induced by `e` is a Fréchet–Urysohn space. This is the familiar fact that σ-products
  of first-countable spaces are Fréchet–Urysohn; we write the argument out: given `x` in the
  closure of `s`, choose `a n ∈ s` whose image lies in the `n`-th basic neighbourhood of `e x` on
  the finite set of coordinates where `e x` or one of the earlier `e (a k)` is nonzero. On every
  other coordinate all the points involved vanish, so `a n → x`.
* `isPrecompactGroup_induced`: a group with the topology induced by a homomorphism into a compact
  abelian topological group is precompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1944.SigmaProduct

open Filter Topology Set TopologyByExample.OpenProblems

variable {X I : Type*} {K : I → Type*} [∀ i, TopologicalSpace (K i)] [∀ i, Zero (K i)]

/-- A topology induced by a map into a σ-product of first-countable spaces is
Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_induced [∀ i, FirstCountableTopology (K i)]
    (e : X → ∀ i, K i) (he : ∀ x, {i | e x i ≠ 0}.Finite) :
    @FrechetUrysohnSpace X (TopologicalSpace.induced e inferInstance) := by
  classical
  let _ : TopologicalSpace X := TopologicalSpace.induced e inferInstance
  refine ⟨fun s x hx => ?_⟩
  have hcont : Continuous e := continuous_induced_dom
  have hx' : e x ∈ closure (e '' s) := image_closure_subset_closure_image hcont ⟨x, hx, rfl⟩
  choose B hB using fun i => (𝓝 (e x i)).exists_antitone_basis
  have hpick : ∀ (F : Finset I) (n : ℕ), ∃ a ∈ s, ∀ i ∈ F, e a i ∈ B i n := by
    intro F n
    have hmem : (Set.pi (F : Set I) fun i => B i n) ∈ 𝓝 (e x) :=
      set_pi_mem_nhds F.finite_toSet fun i _ => (hB i).mem n
    obtain ⟨_, hy, a, ha, rfl⟩ := mem_closure_iff_nhds.1 hx' _ hmem
    exact ⟨a, ha, hy⟩
  choose a has hai using hpick
  let F : ℕ → Finset I := fun n =>
    Nat.rec (motive := fun _ => Finset I) (he x).toFinset
      (fun k Fk => Fk ∪ (he (a Fk k)).toFinset) n
  have hF0 : F 0 = (he x).toFinset := rfl
  have hFs : ∀ n, F (n + 1) = F n ∪ (he (a (F n) n)).toFinset := fun _ => rfl
  have hFmono : ∀ m n, m ≤ n → F m ⊆ F n := by
    intro m n hmn
    induction n, hmn using Nat.le_induction with
    | base => exact subset_rfl
    | succ n _ ih => exact ih.trans (hFs n ▸ Finset.subset_union_left)
  let u : ℕ → X := fun n => a (F n) n
  refine ⟨u, fun n => has _ _, ?_⟩
  rw [nhds_induced, tendsto_comap_iff, tendsto_pi_nhds]
  intro i
  by_cases hi : ∃ m, i ∈ F m
  · obtain ⟨m, hm⟩ := hi
    refine (hB i).toHasBasis.tendsto_right_iff.2 fun k _ => ?_
    rw [eventually_atTop]
    refine ⟨max m k, fun n hn => ?_⟩
    exact (hB i).antitone (le_of_max_le_right hn)
      (hai _ _ i (hFmono m n (le_of_max_le_left hn) hm))
  · push Not at hi
    have hx0 : e x i = 0 := by
      by_contra h
      exact hi 0 (hF0 ▸ (he x).mem_toFinset.2 h)
    have hu0 : ∀ n, e (u n) i = 0 := by
      intro n
      by_contra h
      exact hi (n + 1) (hFs n ▸ Finset.mem_union_right _ ((he _).mem_toFinset.2 h))
    have : (fun n => e (u n) i) = fun _ => e x i := by
      funext n
      rw [hu0, hx0]
    simp only [Function.comp_def]
    rw [this]
    exact tendsto_const_nhds

/-- A commutative group with the topology induced by a homomorphism into a compact abelian
topological group is a precompact group. -/
theorem isPrecompactGroup_induced {G L : Type*} [CommGroup G] [AddCommGroup L] [TopologicalSpace L]
    [IsTopologicalAddGroup L] [CompactSpace L] (e : Additive G →+ L) :
    @IsPrecompactGroup G _
      (TopologicalSpace.induced (fun g => e (Additive.ofMul g)) inferInstance) := by
  classical
  set f : G → L := fun g => e (Additive.ofMul g) with hf_def
  let _ : TopologicalSpace G := TopologicalSpace.induced f inferInstance
  have hf_mul : ∀ a b : G, f (a * b) = f a + f b := fun a b =>
    e.map_add (Additive.ofMul a) (Additive.ofMul b)
  have hf_inv : ∀ a : G, f a⁻¹ = -f a := fun a => e.map_neg (Additive.ofMul a)
  have hf_one : f 1 = 0 := e.map_zero
  have hfc : Continuous f := continuous_induced_dom
  refine ⟨{ continuous_mul := ?_, continuous_inv := ?_ }, ?_⟩
  · refine continuous_induced_rng.2 ?_
    have : f ∘ (fun p : G × G => p.1 * p.2) = fun p => f p.1 + f p.2 := by
      funext p
      exact hf_mul p.1 p.2
    rw [this]
    exact (hfc.comp continuous_fst).add (hfc.comp continuous_snd)
  · refine continuous_induced_rng.2 ?_
    have : f ∘ (fun a : G => a⁻¹) = fun a => -f a := by
      funext a
      exact hf_inv a
    rw [this]
    exact hfc.neg
  · intro U hU h1
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
    have h0 : (0 : L) ∈ V := hf_one ▸ h1
    obtain ⟨W, hW, -, hWneg, hWW⟩ := exists_closed_nhds_zero_neg_eq_add_subset (hV.mem_nhds h0)
    obtain ⟨t, ht⟩ := compact_covered_by_add_left_translates (isCompact_univ (X := L))
      ⟨0, mem_interior_iff_mem_nhds.2 hW⟩
    let pick : L → G := fun k => if h : ∃ x : G, k + f x ∈ W then h.choose else 1
    refine ⟨t.image pick, eq_univ_of_forall fun z => ?_⟩
    obtain ⟨k, hkt, hkz⟩ := mem_iUnion₂.1 (ht (mem_univ (f z)))
    have hex : ∃ x : G, k + f x ∈ W := ⟨z, hkz⟩
    have hp : k + f (pick k) ∈ W := by
      simp only [pick, hex, ↓reduceDIte]
      exact hex.choose_spec
    refine mem_iUnion₂.2 ⟨pick k, Finset.mem_image_of_mem _ hkt, (pick k)⁻¹ * z, ?_,
      mul_inv_cancel_left _ _⟩
    have hneg : -(k + f (pick k)) ∈ W := hWneg ▸ Set.neg_mem_neg.2 hp
    have heq : f ((pick k)⁻¹ * z) = (k + f z) + -(k + f (pick k)) := by
      rw [hf_mul, hf_inv]
      abel
    change f ((pick k)⁻¹ * z) ∈ V
    rw [heq]
    exact hWW (Set.add_mem_add hkz hneg)

end TopologyByExample.OpenProblems.Solutions.TbeOp1944.SigmaProduct
