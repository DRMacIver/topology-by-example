/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Recursion
public import TopologyByExample.OpenProblems.RecentProgress3Part1

/-!
# The topology of the orbit and the maps on its kernel

Use the topology induced from the orbit of zero. Left translations are continuous
by the denominator identities. The labels give a surjective homomorphism with dense
nonabelian kernel. Coding all continuous maps on this kernel now yields rigidity.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open TopologicalSpace RecentProgress3Part1

/-- Data from the orbit construction needed for all the applications. -/
structure Strong {G : Type} [Group G] [TopologicalSpace G] (ε : G →* Label × Label) : Prop where
  left : IsLeftTopologicalGroup G
  onto : Function.Surjective ε
  dense : Dense (ε.ker : Set G)
  noncomm : ∃ a b : ε.ker, a * b ≠ b * a
  rigid : ∀ f : ε.ker → G, Continuous f →
    ∃ a : G, (∀ x, f x = a) ∨ (∀ x, f x = a * x.val)

/-- The label homomorphism on the final subgroup. -/
def label : orbitGroup →* Label × Label :=
  (MonoidHom.snd _ _).comp orbitGroup.subtype

/-- A generator supplied by a request. -/
def generator (i : Index) : orbitGroup := ⟨(moves i).1, mem_groupAt _ (mem_univ _)⟩

theorem window_exists {U : Set Plane} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ w : Window, w.val.val ⊆ U := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨s, hs, hxs, hsub⟩ :=
    (isBasis_countableBasis Plane).exists_subset_of_mem_open hx ho
  exact ⟨⟨⟨s, hs⟩, x, hxs⟩, hsub⟩

theorem generator_spec {i : Index} {w : Window} {d : Label × Label} {b : ℝ}
    (hi : request i = .inr (w, d, b)) :
    pt (generator i) ∈ w.val.val ∧ label (generator i) = d ∧ generator i ≠ 1 ∧
      ∀ j < i, generator j ≠ 1 → generator i * generator j ≠ generator j * generator i := by
  have h := (moves_spec i).2
  rw [hi] at h
  refine ⟨h.1, h.2.1, fun he ↦ h.2.2.1 (congrArg Subtype.val he), ?_⟩
  intro j hj hne he
  exact h.2.2.2 _ (mem_groupAt moves hj) (fun e ↦ hne (Subtype.ext e))
    (congrArg Subtype.val he)

theorem label_onto : Function.Surjective label := by
  intro d
  obtain ⟨w, -⟩ := window_exists isOpen_univ univ_nonempty
  obtain ⟨i, hi⟩ := request.surjective (.inr (w, d, 0))
  exact ⟨generator i, (generator_spec hi).2.1⟩

theorem label_noncomm : ∃ a b : label.ker, a * b ≠ b * a := by
  obtain ⟨w, -⟩ := window_exists isOpen_univ univ_nonempty
  obtain ⟨i, hi⟩ := request.surjective (.inr (w, 1, 0))
  obtain ⟨j, hj⟩ := request.surjective (.inr (w, 1, 1))
  have hne : i ≠ j := by
    intro he
    rw [he, hj] at hi
    exact one_ne_zero (Prod.mk.inj (Prod.mk.inj (Sum.inr.inj hi)).2).2
  have hi' := generator_spec hi
  have hj' := generator_spec hj
  refine ⟨⟨_, hi'.2.1⟩, ⟨_, hj'.2.1⟩, ?_⟩
  intro he
  have hc : generator i * generator j = generator j * generator i := congrArg Subtype.val he
  rcases lt_or_gt_of_ne hne with hij | hji
  · exact hj'.2.2.2 i hij hi'.2.2.1 hc.symm
  · exact hi'.2.2.2 j hji hj'.2.2.1 hc

/-- The label kernel has dense orbit even in the plane. -/
theorem dense_kernel_orbit :
    Dense ((fun a : orbitGroup ↦ pt a) '' (label.ker : Set orbitGroup)) := by
  apply dense_iff_inter_open.mpr
  intro U ho hn
  obtain ⟨w, hw⟩ := window_exists ho hn
  obtain ⟨i, hi⟩ := request.surjective (.inr (w, 1, 0))
  have h := generator_spec hi
  exact ⟨_, hw h.1, generator i, h.2.1, rfl⟩

/-- The orbit topology on the final subgroup. -/
abbrev orbitTopology : TopologicalSpace orbitGroup :=
  induced (fun a : orbitGroup ↦ pt a) inferInstance

attribute [local instance] orbitTopology

/-- Realize the subgroup with the topology given by its orbit in the complex plane. -/
theorem strong_label
    (he : IsEmbedding (fun a : orbitGroup ↦ pt a)) : Strong label := by
  let e : orbitGroup → Plane := fun a ↦ pt a
  change IsEmbedding e at he
  have h := orbit_valid.1
  refine ⟨?_, label_onto,
    he.toIsInducing.dense_iff.mpr (fun x ↦ dense_kernel_orbit (e x)), label_noncomm, ?_⟩
  · intro g
    apply he.toIsInducing.continuous_iff.mpr
    have heq : e ∘ (fun x ↦ g * x) = act g ∘ e := by
      funext x
      exact h.pt_mul x.property g
    rw [heq]
    exact continuous_iff_continuousAt.mpr fun x ↦
      (continuousAt_act g (h.den_pt g.property x.property)).comp (f := e) (x := x)
        he.continuous.continuousAt
  intro f hf
  have hei : IsInducing (e ∘ (Subtype.val : label.ker → orbitGroup)) :=
    he.toIsInducing.comp IsEmbedding.subtypeVal.toIsInducing
  obtain ⟨c, hc⟩ := exists_code hei (he.continuous.comp hf)
  have hr : Represents c orbitGroup := by
    intro g hg hg'
    let x : label.ker := ⟨⟨g, hg⟩, hg'⟩
    exact ⟨f x, (f x).property, hc x⟩
  obtain ⟨⟨a, b⟩, ha⟩ := resolved c hr
  have hfa (x : label.ker) : e (f x) = formula (a, b) (e x.val) :=
    (hc x).read_eq.symm.trans (ha x.val x.val.property x.property)
  refine ⟨a, ?_⟩
  cases b
  · exact Or.inl (fun x ↦ he.injective (hfa x))
  · exact Or.inr (fun x ↦ he.injective ((hfa x).trans (h.pt_mul x.val.property a).symm))

theorem exists_strong : ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G)
    (ε : G →* Label × Label), T35Space G ∧ Strong ε := by
  let e : orbitGroup → Plane := fun a ↦ pt a
  have he : IsEmbedding e := .induced orbit_valid.1.injective
  exact ⟨orbitGroup, inferInstance, inferInstance, label, he.t35Space, strong_label he⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2656
