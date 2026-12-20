/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorontoStudyClasses

/-!
# Weak quasi-minimality for partition topologies

For an infinite partition space which is neither discrete nor indiscrete,
the smallness of every block and a sharp cofinality condition together
characterise embeddability in every full-sized subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology

namespace TopologyByExample

universe u

namespace TorontoStudy

variable {X I : Type u} [Infinite X]

/-- A full subset meets many blocks in at least a given number of
points, whenever that number is less than the cardinal of the space. -/
public theorem many_large_fibres {p : X → I} (hc : #I = (#X).ord.cof)
    (hi : #I < #X) (hs : ∀ i, #{x | p x = i} < #X)
    {A : Set X} (ha : #X ≤ #A) {μ : Cardinal.{u}} (hm : μ < #X) :
    #I ≤ #{i | μ ≤ #{x | x ∈ A ∧ p x = i}} := by
  let D := {i | μ ≤ #{x | x ∈ A ∧ p x = i}}
  by_contra! h
  have hbig : #(⋃ i : D, {x | p x = i.val}) < #X :=
    small_union _ (h.trans_eq hc) (fun i ↦ hs i.val)
  let F (i : I) := {x | x ∈ A ∧ p x = i ∧ i ∉ D}
  have hsmall : #(⋃ i, F i) < #X := by
    refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt (aleph0_le_mk X) hi
      ((ciSup_le' fun i ↦ ?_).trans_lt hm))
    by_cases hd : i ∈ D
    · have : F i = ∅ := eq_empty_of_forall_notMem fun _ hx ↦ hx.2.2 hd
      exact (mk_set_eq_zero_iff.mpr this).trans_le zero_le
    · have hl : #{x | x ∈ A ∧ p x = i} < μ := lt_of_not_ge hd
      exact (mk_le_mk_of_subset (show F i ⊆ {x | x ∈ A ∧ p x = i} from
        fun _ hx ↦ ⟨hx.1, hx.2.1⟩)).trans hl.le
  apply ha.not_gt
  refine (mk_le_mk_of_subset ?_).trans_lt (mk_union_le _ _ |>.trans_lt
    (add_lt_of_lt (aleph0_le_mk X) hbig hsmall))
  intro x hx
  by_cases hd : p x ∈ D
  · exact Or.inl (mem_iUnion.mpr ⟨⟨p x, hd⟩, rfl⟩)
  · exact Or.inr (mem_iUnion.mpr ⟨p x, hx, rfl, hd⟩)

/-- On each full-size subset one can realise a copy of the partition
by sending distinct blocks injectively into distinct blocks. -/
public theorem copy_partition {p : X → I} (hc : #I = (#X).ord.cof)
    (hi : #I < #X) (hs : ∀ i, #{x | p x = i} < #X) {A : Set X} (ha : #X ≤ #A) :
    ∃ (g : I → I) (f : X → X), Function.Injective g ∧ Function.Injective f ∧
      p ∘ f = g ∘ p ∧ range f ⊆ A := by
  let B (i : I) := {x | p x = i}
  let D (i : I) := {x | x ∈ A ∧ p x = i}
  obtain ⟨g, hg, hF⟩ := distinct_choices (fun i ↦ {j | #(B i) ≤ #(D j)})
    fun i ↦ many_large_fibres hc hi hs ha (hs i)
  have hex (i : I) : Nonempty (B i ↪ D (g i)) := (Cardinal.le_def _ _).mp (hF i)
  let e (i : I) := Classical.choice (hex i)
  let f (x : X) := (e (p x) ⟨x, rfl⟩).val
  have hf (x : X) : p (f x) = g (p x) := (e (p x) ⟨x, rfl⟩).property.2
  have he : Function.Injective f := by
    intro x y h
    have eq : p x = p y := hg ((hf x).symm.trans ((congrArg p h).trans (hf y)))
    have hy : f y = (e (p x) ⟨y, eq.symm⟩).val := by
      unfold f
      generalize p x = i at *
      subst i
      rfl
    exact congrArg Subtype.val ((e (p x)).injective
      (show e (p x) ⟨x, rfl⟩ = e (p x) ⟨y, eq.symm⟩ from Subtype.ext (h.trans hy)))
  refine ⟨g, f, hg, he, funext hf, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact (e (p x) ⟨x, rfl⟩).property.1

/-- A partition with the cofinality many blocks, fewer than the
underlying cardinal, all small, gives a weakly quasi-minimal space.
The inducing map to a discrete space labels the blocks. -/
public theorem weak_of_partition [TopologicalSpace X] [TopologicalSpace I]
    [DiscreteTopology I] {p : X → I} (hp : IsInducing p) (hc : #I = (#X).ord.cof)
    (hi : #I < #X) (hs : ∀ i, #{x | p x = i} < #X) : WeaklyQuasiMinimal X := by
  intro A ha
  obtain ⟨g, f, hg, he, hf, hr⟩ := copy_partition hc hi hs ha
  have hg' : IsInducing g := by
    refine ⟨le_antisymm (Continuous.le_induced continuous_of_discreteTopology) ?_⟩
    exact fun U _ ↦ ⟨g '' U, isOpen_discrete _, preimage_image_eq _ hg⟩
  have hf' : IsInducing f := by
    apply hp.of_comp_iff.mp
    rw [hf]
    exact hg'.comp hp
  exact ⟨f, ⟨hf', he⟩, hr⟩

/-- Exact criterion for weak quasi-minimality in the nontrivial
non-T₀ case of a partition topology. -/
public theorem weak_partition_iff [TopologicalSpace X] [TopologicalSpace I]
    [DiscreteTopology I] {p : X → I} (hp : IsInducing p) (hs : Function.Surjective p)
    (ht : ¬ T0Space X) (hn : ¬ IndiscreteTopology X) :
    WeaklyQuasiMinimal X ↔
      #I = (#X).ord.cof ∧ #I < #X ∧ ∀ i, #{x | p x = i} < #X :=
  ⟨fun h ↦ h.class_cardinal ht hn hs
    (fun _ _ ↦ hp.inseparable_iff.symm.trans inseparable_iff_eq),
    fun ⟨hc, hi, hb⟩ ↦ weak_of_partition hp hc hi hb⟩

end TorontoStudy
end TopologyByExample
