/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.Topology.Algebra.Group.Neighborhood
import Mathlib.SetTheory.Cardinal.Free

/-!
# A universal countable model

Use a free group on generators indexed by pairs (n, k). Against every system
of test balls, the generator at (n, k) belongs to the nth ball and controls
conjugation at every stage from k on. The intersection of all these tests
defines a group topology. A fixed dense sequence in each target supplies
the images of the generators. At (n, k) use the kth term if it lies in the
nth target ball, and the identity otherwise. At each stage only finitely
many distinct conjugations have to be controlled.

This is part of the proof of Ding's theorem (TBE-OP-0117), following
the countable-group approach in Pestov and Uspenskij, *Projectively
universal countable metrizable groups*, arXiv:1409.4108v2, §§2–3,
with a direct proof of the completion and open mapping steps.

The proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Filter Function Set Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.Projective
noncomputable section

private abbrev F := FreeGroup (ℕ × ℕ)
private abbrev g (n k : ℕ) : F := FreeGroup.of (n, k)

private structure Test {H : Type} [Group H] (φ : F →* H) (U : ℕ → Set H) : Prop where
  one : ∀ n, 1 ∈ U n
  anti : Antitone U
  inv : ∀ n, ∀ x ∈ U n, x⁻¹ ∈ U n
  mul : ∀ n, ∀ x ∈ U (n+1), ∀ y ∈ U (n+1), x*y ∈ U n
  gen : ∀ n k, φ (g n k) ∈ U n
  conj : ∀ n k j, k ≤ j → ∀ x ∈ U (j+1),
    φ (g n k) * x * (φ (g n k))⁻¹ ∈ U j ∧ (φ (g n k))⁻¹ * x * φ (g n k) ∈ U j

private def ball (n : ℕ) : Set F := {x |
  ∀ (H : Type) [Group H] (φ : F →* H) (U : ℕ → Set H), Test φ U → φ x ∈ U n}

private theorem anti : Antitone ball := by
  intro n m h x hx H _ φ U t
  exact t.anti h (hx H φ U t)

private def stable (a : F) := ∀ n, ∃ m, ∀ x ∈ ball m, a*x*a⁻¹ ∈ ball n

private theorem stable_mul {a b : F} (ha : stable a) (hb : stable b) : stable (a*b) := by
  intro n
  obtain ⟨m, hm⟩ := ha n
  obtain ⟨k, hk⟩ := hb m
  refine ⟨k, fun x hx => ?_⟩
  simpa only [mul_inv_rev, mul_assoc] using hm _ (hk _ hx)

private theorem stable_all (a : F) : stable a ∧ stable a⁻¹ := by
  induction a using FreeGroup.induction_on with
  | one =>
    have h : stable 1 := fun n => ⟨n, fun x hx => by simpa⟩
    exact ⟨h, by simpa⟩
  | of i =>
    obtain ⟨n, k⟩ := i
    constructor
    · intro j
      refine ⟨max k j + 1, ?_⟩
      intro x hx H _ φ U t
      rw [map_mul, map_mul, map_inv]
      exact t.anti (le_max_right k j) (t.conj n k _ (le_max_left _ j) _ (hx H φ U t)).1
    intro j
    refine ⟨max k j + 1, ?_⟩
    intro x hx H _ φ U t
    rw [inv_inv, map_mul, map_mul, map_inv]
    exact t.anti (le_max_right k j) (t.conj n k _ (le_max_left _ j) _ (hx H φ U t)).2
  | inv_of a h => exact ⟨h.2, by simpa using h.1⟩
  | mul a b ha hb =>
    exact ⟨stable_mul ha.1 hb.1, by rw [mul_inv_rev]; exact stable_mul hb.2 ha.2⟩

private abbrev basis : GroupFilterBasis F where
  sets := range ball
  nonempty := ⟨_, 0, rfl⟩
  inter_sets := by
    rintro _ _ ⟨m, rfl⟩ ⟨n, rfl⟩
    exact ⟨_, ⟨max m n, rfl⟩, subset_inter (anti (le_max_left _ _)) (anti (le_max_right _ _))⟩
  one' := by
    rintro _ ⟨n, rfl⟩ H _ φ U t
    rw [map_one]
    exact t.one n
  mul' := by
    rintro _ ⟨n, rfl⟩
    refine ⟨_, ⟨n+1, rfl⟩, ?_⟩
    rintro _ ⟨x, hx, y, hy, rfl⟩ H _ φ U t
    rw [map_mul]
    exact t.mul n _ (hx H φ U t) _ (hy H φ U t)
  inv' := by
    rintro _ ⟨n, rfl⟩
    refine ⟨_, ⟨n, rfl⟩, ?_⟩
    intro x hx H _ φ U t
    rw [map_inv]
    exact t.inv n _ (hx H φ U t)
  conj' := by
    rintro a _ ⟨n, rfl⟩
    obtain ⟨m, hm⟩ := (stable_all a).1 n
    exact ⟨_, ⟨m, rfl⟩, fun _ hx => hm _ hx⟩

private theorem ball_basis :
    HasBasis (@nhds F basis.topology 1) (fun _ : ℕ => True) ball := by
  refine ⟨?_⟩
  intro U
  rw [basis.nhds_one_hasBasis.mem_iff]
  exact ⟨fun ⟨_, ⟨n, e⟩, hs⟩ => ⟨n, trivial, e.symm ▸ hs⟩,
    fun ⟨n, _, hs⟩ => ⟨ball n, ⟨n, rfl⟩, hs⟩⟩

variable {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]

private structure Nh (H : Type) [Group H] [TopologicalSpace H] where
  s : Set H
  op : IsOpen s
  one : 1 ∈ s
  inv : ∀ x ∈ s, x⁻¹ ∈ s

private def full (H : Type) [Group H] [TopologicalSpace H] : Nh H :=
  ⟨univ, isOpen_univ, mem_univ _, fun _ _ => mem_univ _⟩

private theorem shrink (V : Nh H) (W : Set H) (hW : W ∈ 𝓝 (1 : H)) (z : ℕ → H) (n : ℕ) :
    ∃ U : Nh H, U.s ⊆ W ∧ U.s ⊆ V.s ∧
      (∀ x ∈ U.s, ∀ y ∈ U.s, x*y ∈ V.s) ∧ ∀ k ≤ n, ∀ x ∈ U.s,
      z k * x * (z k)⁻¹ ∈ V.s ∧ (z k)⁻¹ * x * z k ∈ V.s := by
  have hv := V.op.mem_nhds V.one
  obtain ⟨A, hA, hAA⟩ := exists_nhds_one_split hv
  let C (k : Fin (n+1)) := {x | z k.val * x * (z k.val)⁻¹ ∈ V.s} ∩
    {x | (z k.val)⁻¹ * x * z k.val ∈ V.s}
  have hC (k : Fin (n+1)) : C k ∈ 𝓝 (1 : H) := by
    apply inter_mem
    · exact (show Continuous (fun x => z k.val * x * (z k.val)⁻¹) by
        fun_prop).continuousAt.preimage_mem_nhds (by simpa)
    exact (show Continuous (fun x => (z k.val)⁻¹ * x * z k.val) by
      fun_prop).continuousAt.preimage_mem_nhds (by simpa)
  let T := W ∩ (V.s ∩ (A ∩ ⋂ k, C k))
  have hT : T ∈ 𝓝 (1 : H) := inter_mem hW (inter_mem hv (inter_mem hA (iInter_mem.mpr hC)))
  let U := interior T ∩ (fun x : H => x⁻¹) ⁻¹' interior T
  have hopen : IsOpen U := isOpen_interior.inter (isOpen_interior.preimage continuous_inv)
  have h1 : 1 ∈ U := ⟨mem_interior_iff_mem_nhds.mpr hT, by
    simpa using mem_interior_iff_mem_nhds.mpr hT⟩
  have hinv : ∀ x ∈ U, x⁻¹ ∈ U := fun x hx => ⟨hx.2, by simpa using hx.1⟩
  have sub : U ⊆ T := fun _ hx => interior_subset hx.1
  refine ⟨⟨U, hopen, h1, hinv⟩, fun _ hx => (sub hx).1, fun _ hx => (sub hx).2.1, ?_, ?_⟩
  · exact fun _ hx _ hy => hAA _ (sub hx).2.2.1 _ (sub hy).2.2.1
  intro k hk x hx
  exact mem_iInter.mp (sub hx).2.2.2 ⟨k, Nat.lt_succ_of_le hk⟩

private theorem test_exists [PolishSpace H] :
    ∃ (φ : F →* H) (U : ℕ → Set H), Test φ U ∧ U 0 = univ ∧ (𝓝 (1 : H)).HasBasis (fun _ => True) U ∧
      ∀ n, U n ⊆ closure (φ '' ball n) := by
  classical
  obtain ⟨z, hz⟩ := TopologicalSpace.exists_dense_seq H
  obtain ⟨W, hW⟩ := (𝓝 (1 : H)).exists_antitone_basis
  choose step hstep using fun n (V : Nh H) =>
    shrink V (W n) (hW.toHasBasis.mem_of_mem trivial) z n
  let A : ℕ → Nh H := Nat.rec (full H) step
  let U (n : ℕ) := (A n).s
  let a (n k : ℕ) := if z k ∈ U n then z k else 1
  let φ : F →* H := FreeGroup.lift fun i : ℕ × ℕ => a i.1 i.2
  have he (n k : ℕ) : φ (g n k) = a n k := by
    simp [φ, g]
  have ha : Antitone U := antitone_nat_of_succ_le fun n => (hstep n (A n)).2.1
  have ht : Test φ U := by
    refine ⟨fun n => (A n).one, ha, fun n => (A n).inv,
      fun n => (hstep n (A n)).2.2.1, ?_, ?_⟩
    · intro n k
      rw [he]
      unfold a
      split
      · assumption
      exact (A n).one
    intro n k j hk x hx
    rw [he]
    unfold a
    split
    · exact (hstep j (A j)).2.2.2 k hk x hx
    simp [ha (Nat.le_succ j) hx]
  refine ⟨φ, U, ht, rfl, ⟨?_⟩, ?_⟩
  · intro S
    constructor
    · intro hs
      obtain ⟨n, _, hn⟩ := hW.toHasBasis.mem_iff.mp hs
      exact ⟨n+1, trivial, (hstep n (A n)).1.trans hn⟩
    rintro ⟨n, _, hs⟩
    exact Filter.mem_of_superset ((A n).op.mem_nhds (A n).one) hs
  intro n x hx
  rw [mem_closure_iff]
  intro S hS hs
  obtain ⟨_, ⟨hu, hv⟩, k, rfl⟩ := mem_closure_iff.mp (hz x) (U n ∩ S)
    ((A n).op.inter hS) ⟨hx, hs⟩
  have hgen : g n k ∈ ball n := fun _ _ _ _ t => t.gen n k
  exact ⟨_, hv, g n k, hgen, by rw [he]; simp [a, hu]⟩

/-- A countable group with a countable identity basis admitting continuous homomorphisms
to every Polish group, dense on appropriate identity neighbourhoods. -/
public theorem free_model :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      Countable G ∧ IsTopologicalGroup G ∧ (𝓝 (1 : G)).IsCountablyGenerated ∧
      ∀ (H : Type) [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [PolishSpace H],
      ∃ φ : G →* H, Continuous φ ∧ DenseRange φ ∧
        ∀ U ∈ 𝓝 (1 : G), closure (φ '' U) ∈ 𝓝 (1 : H) := by
  let := basis.topology
  have ht : IsTopologicalGroup F := basis.isTopologicalGroup
  refine ⟨F, inferInstance, basis.topology, inferInstance, ht, ball_basis.isCountablyGenerated, ?_⟩
  intro H _ _ _ _
  obtain ⟨φ, U, hφ, hzero, hU, hcl⟩ := test_exists (H := H)
  refine ⟨φ, continuous_of_continuousAt_one φ ?_, ?_, ?_⟩
  · rw [ContinuousAt, map_one]
    intro S hs
    obtain ⟨n, _, hn⟩ := hU.mem_iff.mp hs
    exact mem_map.mpr (ball_basis.mem_iff.mpr ⟨n, trivial, fun _ hx => hn (hx H φ U hφ)⟩)
  · intro y
    -- The zero-th set contains all generators associated to the initial dense sequence.
    exact closure_mono (image_subset_range _ _) (hcl 0 (by rw [hzero]; exact mem_univ y))
  intro V hV
  obtain ⟨n, _, hn⟩ := ball_basis.mem_iff.mp hV
  exact mem_of_superset (hU.mem_of_mem trivial) ((hcl n).trans (closure_mono (image_mono hn)))

end
end TopologyByExample.OpenProblems.Solutions.Projective
