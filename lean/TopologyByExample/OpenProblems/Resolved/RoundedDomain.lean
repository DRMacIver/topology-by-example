/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17

/-!
# A criterion for Scott domain representations

A basic set may be refined at each of its points, with an interpolating relation
recording which refinements are allowed. Assume that a family of basic sets has
a common point whenever it is pairwise intersecting and each of its members has
a refinement in the family.

Order the rounded upward closed families with a common point by inclusion.
Bounded and directed suprema are unions. A basic set in a family gives a principal
cone way below the family. These cones suffice both to prove continuity of the
domain and to identify its maximal elements with the original space.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Resolved.SorgenfreyCuts

section
variable {D : Type} [PartialOrder D]

private def directed (S : Set D) : Prop :=
  S.Nonempty ∧ ∀ a ∈ S, ∀ b ∈ S, ∃ c ∈ S, a ≤ c ∧ b ≤ c

private def supremum (S : Set D) (s : D) : Prop :=
  (∀ a ∈ S, a ≤ s) ∧ ∀ u : D, (∀ a ∈ S, a ≤ u) → s ≤ u

private def below (k d : D) : Prop :=
  ∀ S : Set D, ∀ s : D, directed S → supremum S s → d ≤ s → ∃ a ∈ S, k ≤ a

private theorem below_le {k d : D} (h : below k d) : k ≤ d := by
  have hd : directed {d} := by
    refine ⟨⟨d, rfl⟩, ?_⟩
    intro a ha b hb
    exact ⟨d, rfl, le_of_eq (mem_singleton_iff.mp ha), le_of_eq (mem_singleton_iff.mp hb)⟩
  have hs : supremum {d} d := by
    refine ⟨?_, fun u hu ↦ hu d rfl⟩
    rintro _ rfl
    exact le_rfl
  obtain ⟨_, rfl, ha⟩ := h {d} d hd hs le_rfl
  exact ha

/-- The topology in the catalogue definition. -/
@[instance_reducible] private def scott (D : Type) [PartialOrder D] : TopologicalSpace D where
  IsOpen U :=
    (∀ a ∈ U, ∀ b : D, a ≤ b → b ∈ U) ∧
    ∀ S : Set D, ∀ s : D, directed S → supremum S s → s ∈ U → (S ∩ U).Nonempty
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ _ hS _ _ ↦
    let ⟨a, ha⟩ := hS.1; ⟨a, ha, trivial⟩⟩
  isOpen_inter := fun _ _ hU hV ↦
    ⟨fun a ha b hab ↦ ⟨hU.1 a ha.1 b hab, hV.1 a ha.2 b hab⟩,
     fun S s hS hs hUV ↦
      let ⟨a, haS, haU⟩ := hU.2 S s hS hs hUV.1
      let ⟨b, hbS, hbV⟩ := hV.2 S s hS hs hUV.2
      let ⟨c, hcS, hac, hbc⟩ := hS.2 a haS b hbS
      ⟨c, hcS, hU.1 a haU c hac, hV.1 b hbV c hbc⟩⟩
  isOpen_sUnion := fun _ h𝒮 ↦
    ⟨fun a ⟨U, hU, haU⟩ b hab ↦ ⟨U, hU, (h𝒮 U hU).1 a haU b hab⟩,
     fun S s hS hs ⟨U, hU, hsU⟩ ↦
      let ⟨a, haS, haU⟩ := (h𝒮 U hU).2 S s hS hs hsU
      ⟨a, haS, U, hU, haU⟩⟩

end

variable {X I : Type}

private abbrev Dom (R : I → I → Prop) (B : I → Set X) :=
  {s : Set I // (∀ i ∈ s, ∀ j, R i j → j ∈ s) ∧
    (∀ i ∈ s, ∃ j ∈ s, R j i) ∧ ∃ x, ∀ i ∈ s, x ∈ B i}

section
variable {R : I → I → Prop} {B : I → Set X}

private theorem sup_of_compatible (S : Set (Dom R B))
    (h : ∃ x, ∀ a ∈ S, ∀ i ∈ a.val, x ∈ B i) :
    ∃ s, supremum S s := by
  obtain ⟨x, hx⟩ := h
  let t := {i | ∃ a ∈ S, i ∈ a.val}
  have hup : ∀ i ∈ t, ∀ j, R i j → j ∈ t := by
    rintro i ⟨a, ha, hi⟩ j hij
    exact ⟨a, ha, a.property.1 i hi j hij⟩
  have hr : ∀ i ∈ t, ∃ j ∈ t, R j i := by
    rintro i ⟨a, ha, hi⟩
    obtain ⟨j, hj, hji⟩ := a.property.2.1 i hi
    exact ⟨j, ⟨a, ha, hj⟩, hji⟩
  have hc : ∀ i ∈ t, x ∈ B i := by
    rintro i ⟨a, ha, hi⟩
    exact hx a ha i hi
  refine ⟨⟨t, hup, hr, x, hc⟩, fun a ha i hi ↦ ⟨a, ha, hi⟩, ?_⟩
  rintro u hu i ⟨a, ha, hi⟩
  exact hu a ha hi

private theorem reached {S : Set (Dom R B)} {s : Dom R B} (hs : supremum S s)
    {i : I} (hi : i ∈ s.val) : ∃ a ∈ S, i ∈ a.val := by
  let t := {j | ∃ a ∈ S, j ∈ a.val}
  have hup : ∀ j ∈ t, ∀ k, R j k → k ∈ t := by
    rintro j ⟨a, ha, hj⟩ k hjk
    exact ⟨a, ha, a.property.1 j hj k hjk⟩
  have hr : ∀ j ∈ t, ∃ k ∈ t, R k j := by
    rintro j ⟨a, ha, hj⟩
    obtain ⟨k, hk, hkj⟩ := a.property.2.1 j hj
    exact ⟨k, ⟨a, ha, hk⟩, hkj⟩
  obtain ⟨x, hx⟩ := s.property.2.2
  have hc : ∀ j ∈ t, x ∈ B j := by
    rintro j ⟨a, ha, hj⟩
    exact hx j (hs.1 a ha hj)
  exact hs.2 ⟨t, hup, hr, x, hc⟩ (fun a ha j hj ↦ ⟨a, ha, hj⟩) hi

private theorem sup_directed
    (cent : ∀ t : Set I, (∀ i ∈ t, ∃ j ∈ t, R j i) →
      (∀ i ∈ t, ∀ j ∈ t, (B i ∩ B j).Nonempty) → ∃ x, ∀ i ∈ t, x ∈ B i)
    (S : Set (Dom R B)) (hS : directed S) : ∃ s, supremum S s := by
  let t := {i | ∃ a ∈ S, i ∈ a.val}
  have hr : ∀ i ∈ t, ∃ j ∈ t, R j i := by
    rintro i ⟨a, ha, hi⟩
    obtain ⟨j, hj, hji⟩ := a.property.2.1 i hi
    exact ⟨j, ⟨a, ha, hj⟩, hji⟩
  have hc : ∀ i ∈ t, ∀ j ∈ t, (B i ∩ B j).Nonempty := by
    rintro i ⟨a, ha, hi⟩ j ⟨b, hb, hj⟩
    obtain ⟨c, _, hac, hbc⟩ := hS.2 a ha b hb
    obtain ⟨x, hx⟩ := c.property.2.2
    exact ⟨x, hx i (hac hi), hx j (hbc hj)⟩
  obtain ⟨x, hx⟩ := cent t hr hc
  exact sup_of_compatible S ⟨x, fun a ha i hi ↦ hx i ⟨a, ha, hi⟩⟩

private def join (a b : Dom R B) (x : X) (ha : ∀ i ∈ a.val, x ∈ B i)
    (hb : ∀ i ∈ b.val, x ∈ B i) : Dom R B := by
  refine ⟨a.val ∪ b.val, ?_, ?_, x, ?_⟩
  · rintro i (hi | hi) j hij
    · exact Or.inl (a.property.1 i hi j hij)
    · exact Or.inr (b.property.1 i hi j hij)
  · rintro i (hi | hi)
    · obtain ⟨j, hj, hji⟩ := a.property.2.1 i hi
      exact ⟨j, Or.inl hj, hji⟩
    · obtain ⟨j, hj, hji⟩ := b.property.2.1 i hi
      exact ⟨j, Or.inr hj, hji⟩
  · rintro i (hi | hi)
    · exact ha i hi
    · exact hb i hi

private def emptyAt (R : I → I → Prop) (B : I → Set X) (x : X) : Dom R B :=
  ⟨∅, fun _ h ↦ False.elim h, fun _ h ↦ False.elim h, x, fun _ h ↦ False.elim h⟩

private def cone (tr : ∀ ⦃i j k⦄, R i j → R j k → R i k)
    (interp : ∀ i j, R i j → ∃ k, R i k ∧ R k j)
    (mono : ∀ i j, R i j → B i ⊆ B j) (i : I) (x : X) (hx : x ∈ B i) : Dom R B :=
  ⟨{j | R i j}, fun _ hij _ hjk ↦ tr hij hjk, fun j hj ↦ interp _ j hj,
    x, fun j hij ↦ mono _ j hij hx⟩

private theorem approximants (tr : ∀ ⦃i j k⦄, R i j → R j k → R i k)
    (interp : ∀ i j, R i j → ∃ k, R i k ∧ R k j)
    (mono : ∀ i j, R i j → B i ⊆ B j) (d : Dom R B) :
    directed {k | below k d} ∧ supremum {k | below k d} d := by
  obtain ⟨x, hx⟩ := d.property.2.2
  refine ⟨⟨⟨emptyAt R B x, ?_⟩, ?_⟩, fun _ h ↦ below_le h, ?_⟩
  · intro S s hS _ _
    obtain ⟨a, ha⟩ := hS.1
    exact ⟨a, ha, empty_subset _⟩
  · intro a ha b hb
    let c := join a b x (fun i hi ↦ hx i (below_le ha hi)) (fun i hi ↦ hx i (below_le hb hi))
    refine ⟨c, ?_, subset_union_left, subset_union_right⟩
    intro S s hS hs hds
    obtain ⟨u, hu, hau⟩ := ha S s hS hs hds
    obtain ⟨v, hv, hbv⟩ := hb S s hS hs hds
    obtain ⟨w, hw, huw, hvw⟩ := hS.2 u hu v hv
    exact ⟨w, hw, union_subset (le_trans hau huw) (le_trans hbv hvw)⟩
  · intro u hu i hi
    obtain ⟨j, hj, hji⟩ := d.property.2.1 i hi
    let a := cone tr interp mono j x (hx j hj)
    have h : below a d := by
      intro S s _ hs hds
      obtain ⟨v, hv, hjv⟩ := reached hs (hds hj)
      exact ⟨v, hv, fun k hjk ↦ v.property.1 j hjv k hjk⟩
    exact hu a h hji

end

/-- Rounded refinements and the intersection property give a Scott domain representation. -/
public theorem represent {X I : Type} [TopologicalSpace X] [T1Space X]
    (R : I → I → Prop) (B : I → Set X)
    (tr : ∀ ⦃i j k⦄, R i j → R j k → R i k)
    (interp : ∀ i j, R i j → ∃ k, R i k ∧ R k j)
    (mono : ∀ i j, R i j → B i ⊆ B j)
    (shrink : ∀ i x, x ∈ B i → ∃ j, R j i ∧ x ∈ B j)
    (base : TopologicalSpace.IsTopologicalBasis (Set.range B))
    (cent : ∀ s : Set I, (∀ i ∈ s, ∃ j ∈ s, R j i) →
      (∀ i ∈ s, ∀ j ∈ s, (B i ∩ B j).Nonempty) → ∃ x, ∀ i ∈ s, x ∈ B i) :
    IsScottDomainRepresentable X := by
  classical
  let D := Dom R B
  let : TopologicalSpace D := scott D
  let M := {d : D // ∀ e : D, d ≤ e → e = d}
  refine ⟨D, inferInstance, sup_directed cent, ?_, approximants tr interp mono, ?_⟩
  · rintro S ⟨u, hu⟩
    obtain ⟨x, hx⟩ := u.property.2.2
    exact sup_of_compatible S ⟨x, fun a ha i hi ↦ hx i (hu a ha hi)⟩
  let p (x : X) : D := ⟨{i | x ∈ B i}, fun i hi j hij ↦ mono i j hij hi, by
    intro i hi
    obtain ⟨j, hji, hj⟩ := shrink i x hi
    exact ⟨j, hj, hji⟩, x, fun _ h ↦ h⟩
  have eq_of_le {x y : X} (h : p x ≤ p y) : x = y := by
    by_contra hne
    obtain ⟨_, ⟨i, rfl⟩, hi, hsub⟩ := base.exists_subset_of_mem_open
      (show x ∈ ({y}ᶜ : Set X) from hne) isClosed_singleton.isOpen_compl
    exact hsub (h (show i ∈ (p x).val from hi)) rfl
  let m (x : X) : M := ⟨p x, by
    intro d hd
    obtain ⟨y, hy⟩ := d.property.2.2
    have hdy : d ≤ p y := fun i hi ↦ hy i hi
    obtain rfl := eq_of_le (le_trans hd hdy)
    exact le_antisymm hdy hd⟩
  have bij : Function.Bijective m := by
    constructor
    · intro x y he
      exact eq_of_le (le_of_eq (congrArg Subtype.val he))
    · intro d
      obtain ⟨x, hx⟩ := d.val.property.2.2
      exact ⟨x, Subtype.ext (d.property (p x) (fun i hi ↦ hx i hi))⟩
  have con : Continuous m := by
    apply Continuous.subtype_mk
    refine continuous_def.mpr fun U hU ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
    let S : Set D := {a | ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, a ≤ p y}
    have hS : directed S := by
      refine ⟨⟨emptyAt R B x, Set.univ, isOpen_univ, trivial, fun _ _ ↦ empty_subset _⟩, ?_⟩
      rintro a ⟨V, hV, hxV, ha⟩ b ⟨W, hW, hxW, hb⟩
      let c := join a b x (fun _ hi ↦ ha x hxV hi) (fun _ hi ↦ hb x hxW hi)
      refine ⟨c, ⟨V ∩ W, hV.inter hW, ⟨hxV, hxW⟩, ?_⟩, subset_union_left, subset_union_right⟩
      exact fun y hy ↦ union_subset (ha y hy.1) (hb y hy.2)
    have hs : supremum S (p x) := by
      constructor
      · rintro a ⟨V, _, hxV, ha⟩
        exact ha x hxV
      · intro u hu i hi
        obtain ⟨j, hji, hj⟩ := shrink i x hi
        let a := cone tr interp mono j x hj
        have ha : a ∈ S := ⟨B j, base.isOpen ⟨j, rfl⟩, hj,
          fun _ hy k hjk ↦ mono j k hjk hy⟩
        exact hu a ha hji
    change (∀ a ∈ U, ∀ b : D, a ≤ b → b ∈ U) ∧
      ∀ T : Set D, ∀ s : D, directed T → supremum T s → s ∈ U → (T ∩ U).Nonempty at hU
    obtain ⟨a, ⟨V, hV, hxV, ha⟩, haU⟩ := hU.2 S (p x) hS hs hx
    exact ⟨V, fun y hy ↦ hU.1 a haU (p y) (ha y hy), hV, hxV⟩
  have opn : IsOpenMap m := by
    refine base.isOpenMap_iff.mpr ?_
    rintro _ ⟨i, rfl⟩
    let U : Set D := {d | i ∈ d.val}
    have hU : IsOpen U := by
      refine ⟨fun a ha b hab ↦ hab ha, ?_⟩
      intro S s _ hs hi
      obtain ⟨a, ha, hia⟩ := reached hs hi
      exact ⟨a, ha, hia⟩
    refine isOpen_induced_iff.mpr ⟨U, hU, ?_⟩
    ext d
    obtain ⟨x, rfl⟩ := bij.2 d
    exact ⟨fun h ↦ ⟨x, h, rfl⟩, fun ⟨y, hy, h⟩ ↦ bij.1 h ▸ hy⟩
  exact ⟨(Equiv.ofBijective m bij).toHomeomorphOfContinuousOpen con opn⟩

end TopologyByExample.OpenProblems.Resolved.SorgenfreyCuts
