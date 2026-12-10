/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# The Σ-product of a group: elements of countable support

For an index type `I` and a group `M`, the elements of the product `I → M` whose support
`{i | x i ≠ 1}` is countable form a subgroup `sigmaProduct I M` (the Σ-product of copies of `M`
based at the identity). With the subspace topology it is a Hausdorff topological group whenever
`M` is.

When `M` is compact and second countable, this subgroup is sequentially compact (hence countably
compact): a sequence lies in the image of the compact metrizable product over the countable union
`J` of its supports, extended by `1` off `J`. When `M` is second countable it also has countable
tightness: if `x` lies in the closure of `A`, a closing-off argument produces countable sets
`J₀ ⊆ J₁ ⊆ ⋯` of coordinates, starting from the support of `x`, and countably many points of `A`
meeting every basic box over finitely many coordinates of `Jₙ`, whose supports lie in `Jₙ₊₁`;
these points accumulate at `x`.

These are standard facts about Σ-products. The write-up of the arguments here follows a sketch
proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and was checked by the agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/
@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.CountableSupport

variable (I M : Type*) [Group M]

/-- The subgroup of `I → M` of the elements with countable support. -/
def sigmaProduct : Subgroup (I → M) where
  carrier := {x | (mulSupport x).Countable}
  one_mem' := by simp
  mul_mem' := fun hx hy => (hx.union hy).mono (mulSupport_mul _ _)
  inv_mem' := fun {x} hx => by
    change (mulSupport x⁻¹).Countable
    rwa [mulSupport_inv]

variable {I M}

/-- Membership in the Σ-product: countable support. -/
theorem mem_sigmaProduct {x : I → M} : x ∈ sigmaProduct I M ↔ (mulSupport x).Countable :=
  Iff.rfl

open scoped Classical in
/-- Extend a function defined on a countable set `J` of coordinates by `1` off `J`. -/
noncomputable def pad (J : Set I) (hJ : J.Countable) (y : J → M) : sigmaProduct I M :=
  ⟨fun i => if h : i ∈ J then y ⟨i, h⟩ else 1, hJ.mono fun i hi => by
    by_contra h
    exact hi (by simp [h])⟩

open scoped Classical in
/-- Restricting to `J` and extending by `1` gives back an element supported in `J`. -/
theorem pad_restrict (J : Set I) (hJ : J.Countable) (x : sigmaProduct I M)
    (hx : mulSupport x.val ⊆ J) : pad J hJ (fun i => x.val i) = x := by
  apply Subtype.ext
  funext i
  change (if h : i ∈ J then x.val i else 1) = x.val i
  split_ifs with h
  · rfl
  · by_contra h'
    exact h (hx (Ne.symm h'))

variable [TopologicalSpace M]

open scoped Classical in
/-- Extension by `1` is continuous. -/
theorem continuous_pad (J : Set I) (hJ : J.Countable) : Continuous (pad (M := M) J hJ) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  by_cases h : i ∈ J
  · simpa only [h, ↓reduceDIte] using (continuous_apply (⟨i, h⟩ : J) :
      Continuous (fun y : J → M => y ⟨i, h⟩))
  · simpa only [h, ↓reduceDIte] using (continuous_const : Continuous (fun _ : J → M => (1 : M)))

/-- The Σ-product of a compact second-countable group is sequentially compact. -/
instance seqCompactSpace_sigmaProduct [CompactSpace M] [SecondCountableTopology M] :
    SeqCompactSpace (sigmaProduct I M) := by
  refine ⟨fun {s} _ => ?_⟩
  set J := ⋃ n, mulSupport (s n).val
  have hJ : J.Countable := countable_iUnion fun n => (s n).property
  have : Countable J := hJ.to_subtype
  let t (n : ℕ) : J → M := fun i => (s n).val i
  obtain ⟨u, φ, hφ, hu⟩ := CompactSpace.tendsto_subseq t
  have ht (n : ℕ) : pad J hJ (t n) = s n :=
    pad_restrict J hJ (s n) (subset_iUnion (fun k => mulSupport (s k).val) n)
  exact ⟨pad J hJ u, trivial, φ, hφ, by
    simpa only [comp_def, ht] using (continuous_pad J hJ).continuousAt.tendsto.comp hu⟩

/-- The Σ-product of a second-countable group has countable tightness. -/
instance countablyTightSpace_sigmaProduct [SecondCountableTopology M] :
    CountablyTightSpace (sigmaProduct I M) := by
  refine ⟨fun A x hx => ?_⟩
  classical
  set b := countableBasis M
  have hb : IsTopologicalBasis b := isBasis_countableBasis M
  let box (F : Finset (I × Set M)) : Set (sigmaProduct I M) := {y | ∀ p ∈ F, y.val p.1 ∈ p.2}
  let Φ (S : Set I) : Set (Finset (I × Set M)) := {F | ∀ p ∈ F, p.1 ∈ S ∧ p.2 ∈ b}
  have hΦ (S : Set I) (hS : S.Countable) : (Φ S).Countable := by
    refine MapsTo.countable_of_injOn (f := fun F : Finset (I × Set M) => (F : Set (I × Set M)))
      (t := {t | t.Finite ∧ t ⊆ S ×ˢ b}) (fun F hF => ⟨F.finite_toSet, fun p hp => hF p hp⟩)
      Finset.coe_injective.injOn ?_
    exact countable_ofPred_finite_subset (hS.prod (countable_countableBasis M))
  have hbox (S : Set I) (F : Finset (I × Set M)) (hF : F ∈ Φ S) : IsOpen (box F) := by
    have : box F = ⋂ p ∈ F, (fun y : sigmaProduct I M => y.val p.1) ⁻¹' p.2 := by
      ext y
      simp [box]
    rw [this]
    exact isOpen_biInter_finset fun p hp =>
      (hb.isOpen (hF p hp).2).preimage ((continuous_apply p.1).comp continuous_subtypeVal)
  have key (F : Finset (I × Set M)) : ∃ a, (A ∩ box F).Nonempty → a ∈ A ∩ box F := by
    by_cases h : (A ∩ box F).Nonempty
    · exact ⟨h.some, fun _ => h.some_mem⟩
    · exact ⟨x, fun h' => absurd h' h⟩
  choose c hc using key
  let step (S : Set I) : Set I := S ∪ ⋃ F ∈ Φ S, mulSupport (c F).val
  let J (n : ℕ) : Set I := step^[n] (mulSupport x.val)
  have hJs (n : ℕ) : J (n + 1) = step (J n) := iterate_succ_apply' step n _
  have hJc (n : ℕ) : (J n).Countable := by
    induction n with
    | zero => exact x.property
    | succ n ih =>
      rw [hJs]
      exact ih.union ((hΦ _ ih).biUnion fun F _ => (c F).property)
  have hJmono : Monotone J := monotone_nat_of_le_succ fun n => by
    rw [hJs]
    exact subset_union_left
  let K := ⋃ n, J n
  refine ⟨c '' ⋃ n, {F ∈ Φ (J n) | (A ∩ box F).Nonempty}, ?_, ?_, ?_⟩
  · rintro _ ⟨F, hF, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 hF
    exact (hc F hn.2).1
  · exact (countable_iUnion fun n => (hΦ _ (hJc n)).mono (sep_subset _ _)).image c
  rw [mem_closure_iff]
  intro o ho hxo
  obtain ⟨t, ht, rfl⟩ := isOpen_induced_iff.1 ho
  obtain ⟨E, u, hu, hEu⟩ := isOpen_pi_iff.1 ht x.val hxo
  have hV (i : I) (hi : i ∈ E) : ∃ V ∈ b, x.val i ∈ V ∧ V ⊆ u i :=
    hb.exists_subset_of_mem_open (hu i hi).2 (hu i hi).1
  choose! V hVb hxV hVu using hV
  let E' := E.filter (· ∈ K)
  have hm (i : I) (hi : i ∈ E') : ∃ m, i ∈ J m := mem_iUnion.1 (Finset.mem_filter.1 hi).2
  choose! m hm using hm
  set n := E'.sup m
  have hn (i : I) (hi : i ∈ E') : i ∈ J n := hJmono (Finset.le_sup hi) (hm i hi)
  let F := E'.image fun i => (i, V i)
  have hFΦ : F ∈ Φ (J n) := by
    intro p hp
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hp
    exact ⟨hn i hi, hVb i (Finset.mem_filter.1 hi).1⟩
  have hxF : x ∈ box F := by
    intro p hp
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 hp
    exact hxV i (Finset.mem_filter.1 hi).1
  have hne : (A ∩ box F).Nonempty := by
    rw [inter_comm]
    exact mem_closure_iff.1 hx _ (hbox _ _ hFΦ) hxF
  obtain ⟨-, hcF⟩ := hc F hne
  refine ⟨c F, ?_, mem_image_of_mem c (mem_iUnion.2 ⟨n, hFΦ, hne⟩)⟩
  apply hEu
  intro i hi
  by_cases hiK : i ∈ K
  · exact hVu i hi (hcF (i, V i) (Finset.mem_image_of_mem _ (Finset.mem_filter.2 ⟨hi, hiK⟩)))
  · have h1 : (c F).val i = 1 := by
      by_contra h
      refine hiK (mem_iUnion.2 ⟨n + 1, ?_⟩)
      rw [hJs]
      exact Or.inr (mem_biUnion hFΦ h)
    have h2 : x.val i = 1 := by
      by_contra h
      exact hiK (mem_iUnion.2 ⟨0, h⟩)
    rw [h1, ← h2]
    exact (hu i hi).2

/-- The Σ-product of a Hausdorff topological group is a Hausdorff topological group. -/
theorem isTopologicalGroup_t2_sigmaProduct [IsTopologicalGroup M] [T2Space M] :
    IsTopologicalGroup (sigmaProduct I M) ∧ T2Space (sigmaProduct I M) :=
  ⟨inferInstance, inferInstance⟩

/-- The Σ-product of a compact second-countable group is countably compact. -/
theorem countablyCompactSpace_sigmaProduct [CompactSpace M] [SecondCountableTopology M] :
    CountablyCompactSpace (sigmaProduct I M) :=
  inferInstance

end TopologyByExample.OpenProblems.Solutions.CountableSupport
