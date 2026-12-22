/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitVariedLayout
import all TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Operators.CoreProductTransfers
import TopologyByExample.Theorems.LeafBundle025

/-!
# Varying fibre sizes in the moving examples

A new leaf over every nonmaximal point gives semiregularity. Extend
these leaves a second time to break semiregularity, or take a product
to remove all cuts. The reserved leaves leave the old endpoints free
for the two independent cardinal tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.VariedOrder

open Set FastCap Decoration FiniteT0 Moving MarkedFibres FrameOrder RootedProduct

variable {X : Type} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
  [Finite X] {S : Set X} {P Q : X → Prop} {A B H D : Prop}
  {r : Slices.Row 32} {p s c : Bool}

omit [TopologicalSpace X] [Topology.IsUpperSet X] [Finite X] in
/-- Extending a maximal point produces a failure of semiregularity. -/
theorem not_semi {m : X} (mx : IsMax m) (hm : m ∈ S) :
    ¬ SemiregularSpace (Decoration X S) := by
  intro h
  let t : S := ⟨m, hm⟩
  apply not_top_le_of t m
  apply semiregularSpace_iff_common_upper_bounds.mp h
  intro z hz
  refine ⟨top t, le_rfl, ?_⟩
  cases z with
  | of p => exact of_le_top.mpr (mx (of_le_of.mp hz))
  | top p => exact top_le_top.mpr (Subtype.ext (mx.eq_of_le (of_le_top.mp hz)).symm)

omit [Finite X] in
/-- Extending nonmaximal marked points preserves any marked cut. -/
theorem retain [Nontrivial X] (hc : Cuts P)
    (hs : ∀ x : X, IsMax x → x ∈ S → ¬P x) : Cuts (marks (S := S) P False) := by
  obtain ⟨h, x, hx, px⟩ := hc
  refine ⟨(collapse S).connected.mpr h, of x, ?_, px⟩
  by_cases k : x ∈ S
  · have hcl := (isClosed_or_isOpen_of_cut hx).resolve_right fun ho ↦
      hs x ((isOpen_singleton_iff_isMax x).mp ho) k px
    exact (separates_min ((isClosed_singleton_iff_isMin _).mp hcl) k).disconnected
  have hc' : Continuous (collapse S).r :=
    Topology.IsUpperSet.monotone_iff_continuous.mp (collapse S).mr
  have he : (collapse S).r '' ({of x}ᶜ : Set (Decoration X S)) = {x}ᶜ := by
    ext y
    constructor
    · rintro ⟨z | t, l, rfl⟩
      · exact fun e ↦ l (congrArg of (show z = x from e))
      exact fun e ↦ k ((show t.val = x from e) ▸ t.property)
    exact fun l ↦ ⟨of y, fun e ↦ l (of_injective e), rfl⟩
  exact fun hh ↦ hx (he ▸ hh.image _ hc'.continuousOn)

/-- The base and marking data before the cardinal is chosen. -/
def Witness (r : Slices.Row 32) (p s : Bool) (A B H D C : Prop) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (_ : Finite X) (_ : T0Space X) (P Q : X → Prop),
    Body X r p s ∧ MarkedFibres.Sites P Q A B H D C False

/-- If no cut is requested, use the rooted factor and copy both markings. -/
theorem Layout.finish (g : Layout P Q A B H D) (f : Body X r p s)
    (hr : ∃ x, Q x ∧ ¬P x) (hc : c = true → Cuts P) : Witness r p s A B H D (c = true) := by
  cases c with
  | true =>
    exact ⟨X, inferInstance, inferInstance, t0Space_of_isUpperSet, P, Q, f,
      g.sites hr (iff_of_true (hc rfl) rfl)⟩
  | false =>
    obtain ⟨Z, _, _, _, _, _, _, _, _, _, _, _⟩ := Marker.trivial
    let : Topology.IsUpperSet (X × Z) := Topology.IsUpperSet.prod
    have : Nontrivial X := by
      by_contra! hs
      exact f.not_normal inferInstance
    obtain ⟨m, _, hm⟩ := Finite.exists_le_maximal (p := fun _ : Z ↦ True)
      (a := ⊥) trivial
    have hmax : IsMax m := fun _ l ↦ hm.2 trivial l
    have hs : SemiregularSpace (X × Z) ↔ s = true := by
      rw [CoreProductTransfers.semiregularSpace_prod_iff,
        and_iff_left (inferInstance : SemiregularSpace Z)]
      exact f.semi
    have f' := f.extend projection RootedProduct.dimension.mpr hs Contracts.product
    obtain ⟨a, ha, na⟩ := hr
    refine ⟨X × Z, inferInstance, inferInstance, t0Space_of_isUpperSet, _, _, f',
      (g.product hmax).sites ⟨(a, ⊥), ha, na⟩ (iff_of_false ?_ Bool.false_ne_true)⟩
    rintro ⟨hx, q, hq, -⟩
    have : PreconnectedSpace X := projection.connected.mp hx
    have : PreconnectedSpace Z := preconnectedSpace_iff_comparability.mpr
      fun y z ↦ .trans y ⊥ z (.symm _ _ (.rel _ _ bot_le)) (.rel _ _ bot_le)
    obtain ⟨x, x', hhx⟩ := exists_pair_ne X
    obtain ⟨y, y', hhy⟩ := exists_pair_ne Z
    apply hq
    simpa [Set.sdiff_eq] using
      PolishSpaces.isPreconnected_prod_diff_singleton isPreconnected_univ isPreconnected_univ
        (mem_univ x) (mem_univ x') hhx (mem_univ y) (mem_univ y') hhy q

/-- Every moving quotient can leave an extra set free without altering
any of the endpoint data. -/
theorem Layout.enlarge (g : Layout P (fun _ ↦ False) A B H D) (f : Body X r p s)
    (hc : c = true → Cuts P) : Witness r p s A B H D (c = true) := by
  have : Nontrivial X := by
    by_contra! hs
    exact f.not_normal inferInstance
  let S := {x : X | ¬IsMax x}
  obtain ⟨z, b, a, l, k, mb, ma, ne, -, -⟩ := g.low
  have nb : b ∈ S := fun m ↦
    ne (le_antisymm (k.trans (m l)) (mb (k.trans (m l))))
  let t : S := ⟨b, nb⟩
  let g' := g.decorate (S := S)
    (fun x ↦ not_congr (isMax_apply_iff_of_preservesOrder g.order x)) (fun _ m i ↦ i m)
  have f' := f.decorate (S := S) (t := true)
    (iff_of_true Semiregularization.semiregularSpace rfl)
  have hc' : c = true → Cuts (marks (S := S) P False) :=
    fun e ↦ retain (hc e) (fun _ m i ↦ (i m).elim)
  cases s with
  | true => exact g'.finish f' ⟨top t, trivial, fun k ↦ k.1⟩ hc'
  | false =>
    let T : Set (Decoration X S) := {x | reserved (fun _ ↦ False) x}
    let g'' := g'.decorate (S := T) g'.reserve (fun _ _ ↦ id)
    have f'' := f'.decorate (S := T) (t := false)
      (iff_of_false (not_semi (isMax_top t) trivial) Bool.false_ne_true)
    have : Nontrivial (Decoration X S) := Function.Injective.nontrivial of_injective
    refine g''.finish f'' ⟨of (top t), trivial, fun k ↦ k.1⟩ (fun e ↦ retain (hc' e) ?_)
    rintro (x | v) _ h j
    · exact h
    exact j.1

/-- The modification applies for either value of the control flag. -/
theorem varied {L : Prop} (h : Moving.Model r p s A B H D (c = true) L) :
    Witness r p s A B H D (c = true) := by
  obtain ⟨U, _, _, _, M, f, h, -⟩ := h
  let : PartialOrder U := specializationOrder U
  let : Topology.IsUpperSet U := isUpperSet_specializationOrder U
  obtain ⟨g⟩ := Layout.of_motion h
  exact g.enlarge f h.cuts.mpr

end TopologyByExample.FinitePoset.Extended.VariedOrder
