/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Compactification.StoneCech
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Theorems.TinyBundle003
import all TopologyByExample.Theorems.LeafBundle022
import TopologyByExample.Theorems.SparseTwin023

/-!
# Prescribing the supports of distinct weak P-points

A linked matrix construction gives a weak P-point above each ultrafilter on the
naturals in the Rudin–Keisler order. Since only continuum many maps are available,
the family of weak P-points must have size at least `2 ^ 𝔠`. Pushing these points
forward along an injection into a given infinite set preserves the avoidance
property. A transfinite selection now supplies distinct points on all the requested
supports, even when supports repeat.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
Generalised by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Cardinal Topology

namespace TopologyByExample.Watson

variable {X : Type}

/-- An ultrafilter that contains all cofinite sets. -/
def Free (p : Ultrafilter X) : Prop := (p : Filter X) ≤ cofinite

/-- A weak P-point in the remainder of the discrete ground set. -/
def Weak (p : Ultrafilter X) : Prop :=
  Free p ∧ ∀ s : Set (Ultrafilter X), s.Countable → (∀ q ∈ s, Free q ∧ q ≠ p) →
    ∃ U : Set X, U ∈ p ∧ ∀ q ∈ s, U ∉ q

/-- The weak P-points of the remainder of the discrete naturals. -/
abbrev Points := {p : StoneCechRemainder // SpecialPoints.IsWeakPPoint p}

/-- Every ultrafilter on the naturals is a Rudin–Keisler image of a weak P-point. -/
theorem weak_projection (v : Ultrafilter ℕ) :
    ∃ p : StoneCechRemainder, SpecialPoints.IsWeakPPoint p ∧ ∃ g : ℕ → ℕ, p.val.map g = v :=
  ZeroSetFSpace.project v

/-- Each weak P-point has at most continuum many images under maps of the naturals.
The linked matrix construction makes every ultrafilter one of these images. -/
theorem many : 2 ^ 𝔠 ≤ #Points := by
  let f (x : Points × (ℕ → ℕ)) := x.1.val.val.map x.2
  have hf : Function.Surjective f := by
    intro v
    obtain ⟨p, hp, g, he⟩ := weak_projection v
    exact ⟨(⟨p, hp⟩, g), he⟩
  have h := mk_le_of_surjective hf
  simp only [UltrafilterCardinalities.stoneCech, mk_prod, mk_arrow, lift_id, mk_nat,
    aleph0_power_aleph0] at h
  by_contra! hlt
  exact h.not_gt (mul_lt_of_lt (aleph0_le_continuum.trans (cantor _).le) hlt (cantor _))

private theorem push_injective {f : ℕ → X} (hf : Function.Injective f) :
    Function.Injective (fun p : StoneCechRemainder ↦ p.val.map f) := by
  obtain ⟨g, hg⟩ := hf.hasLeftInverse
  intro p q he
  apply Subtype.ext
  simpa only [Ultrafilter.map_map, hg.comp_eq_id, Ultrafilter.map_id] using
    congrArg (Ultrafilter.map g) he

/-- The pushforward of a weak P-point along an injection is a weak P-point.
A free ultrafilter containing the range necessarily comes from the remainder
of the domain, as can be seen by applying a left inverse. -/
theorem push_weak {p : StoneCechRemainder} (hp : SpecialPoints.IsWeakPPoint p)
    {f : ℕ → X} (hf : Function.Injective f) : Weak (p.val.map f) := by
  constructor
  · have hcof : (p.val : Filter ℕ) ≤ cofinite :=
      p.val.le_cofinite_or_eq_pure.resolve_right (by
        rintro ⟨n, hn⟩
        exact p.property ⟨n, hn.symm⟩)
    intro S hs
    change f ⁻¹' S ∈ p.val
    exact hcof (mem_cofinite.mpr ((mem_cofinite.mp hs).preimage hf.injOn))
  intro s hs hq
  let g (v : StoneCechRemainder) := v.val.map f
  have havoid := hp (g ⁻¹' s) (hs.preimage (push_injective hf)) (fun h ↦ (hq _ h).2 rfl)
  have hN : (closure (g ⁻¹' s))ᶜ ∈ 𝓝 p := isClosed_closure.isOpen_compl.mem_nhds havoid
  obtain ⟨_, ⟨B, rfl⟩, hpB, hdis⟩ :=
    StoneCechRemainder.isTopologicalBasis_basic.mem_nhds_iff.mp hN
  change B ∈ p.val at hpB
  refine ⟨f '' B, ?_, ?_⟩
  · rw [Ultrafilter.mem_map]
    exact Filter.mem_of_superset hpB (Set.subset_preimage_image f B)
  intro q hqs hqB
  obtain ⟨r, hr⟩ := hf.hasLeftInverse
  have he : (q.map r).map f = q := by
    rw [Ultrafilter.map_map]
    apply Ultrafilter.eq_of_le
    intro T hT
    change (f ∘ r) ⁻¹' T ∈ q
    refine Filter.mem_of_superset (Filter.inter_mem hqB hT) ?_
    rintro _ ⟨⟨n, _, rfl⟩, hn⟩
    simpa only [mem_preimage, Function.comp_apply, hr n] using hn
  have hu : q.map r ∉ range (pure : ℕ → Ultrafilter ℕ) := by
    rintro ⟨n, hn⟩
    have hneq := (hq q hqs).1 (finite_singleton (f n)).compl_mem_cofinite
    change {f n}ᶜ ∈ q at hneq
    rw [← hn, Ultrafilter.map_pure] at he
    rw [← he] at hneq
    simp at hneq
  let u : StoneCechRemainder := ⟨q.map r, hu⟩
  have hub : u ∈ StoneCechRemainder.basicSet B := by
    change r ⁻¹' B ∈ q
    refine Filter.mem_of_superset hqB ?_
    rintro _ ⟨n, hn, rfl⟩
    simpa only [mem_preimage, hr n] using hn
  exact hdis hub (subset_closure (show u ∈ g ⁻¹' s by
    change (q.map r).map f ∈ s
    rwa [he]))

/-- At least two to the continuum many weak P-points concentrate on any infinite set. -/
theorem enough (A : Set X) (hA : A.Infinite) :
    2 ^ 𝔠 ≤ #{p : Ultrafilter X | Weak p ∧ A ∈ p} := by
  let e := hA.natEmbedding A
  let f (n : ℕ) : X := (e n).val
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  let F (p : Points) : {q : Ultrafilter X // Weak q ∧ A ∈ q} :=
    ⟨p.val.val.map f, push_weak p.property hf,
      Ultrafilter.mem_map.mpr (Filter.univ_mem' fun n ↦ (e n).property)⟩
  exact many.trans (mk_le_of_injective (f := F) fun p q h ↦
    Subtype.ext (push_injective hf (congrArg Subtype.val h)))

/-- Assign a distinct weak P-point to each label, concentrating on the prescribed
infinite set. No regularity of the continuum or of its power set is needed. -/
theorem choose_weak {ι : Type} (hι : #ι ≤ 2 ^ 𝔠) (A : ι → Set X)
    (hA : ∀ i, (A i).Infinite) :
    ∃ p : ι → Ultrafilter X, Function.Injective p ∧ (∀ i, Weak (p i)) ∧ ∀ i, A i ∈ p i := by
  classical
  rcases isEmpty_or_nonempty ι with h | h
  · exact ⟨isEmptyElim, fun a ↦ isEmptyElim a, fun a ↦ isEmptyElim a, fun a ↦ isEmptyElim a⟩
  let K : Cardinal.{0} := 2 ^ 𝔠
  have hk : ℵ₀ ≤ K := aleph0_le_continuum.trans (cantor _).le
  obtain ⟨e⟩ : Nonempty (ι ↪ NovakRecursion.Index K) := by
    rw [← Cardinal.le_def]
    exact hι.trans_eq (Cardinal.mk_ord_toType K).symm
  obtain ⟨r, hr⟩ := e.injective.hasLeftInverse
  let C (a : NovakRecursion.Index K) := {p : Ultrafilter X | Weak p ∧ A (r a) ∈ p}
  have hC : ∀ a, K ≤ #(C a) := fun a ↦ enough _ (hA _)
  let p := NovakRecursion.points K hk id C hC
  have good (j : ι) : Weak (p (e j)) ∧ A j ∈ p (e j) := by
    have hh := (NovakRecursion.points_spec K hk id C hC (e j)).1
    simpa only [C, mem_ofPred_eq, hr j, p] using hh
  exact ⟨p ∘ e, (NovakRecursion.points_injective K hk id C hC).comp e.injective,
    fun i ↦ (good i).1, fun i ↦ (good i).2⟩

end TopologyByExample.Watson
