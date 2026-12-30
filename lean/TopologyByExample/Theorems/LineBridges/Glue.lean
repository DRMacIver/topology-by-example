/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Primitive

/-!
# Extending a representation across two-sided attachments

Normalise the primitive on each side independently. Prescribing
one value at each anchor assigns any desired value to the crossing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

open CategoryTheory VanKampen AsphericalUnion

namespace TwoSided

variable {X ι G : Type} [TopologicalSpace X] [Group G] (C : TwoSided X ι)

/-- The representation agrees with the given representation on the root. -/
def Extends (A : FundamentalGroupoid C.root ⥤ SingleObj G)
    (F : FundamentalGroupoid X ⥤ SingleObj G) : Prop :=
  ∀ {x y : C.root} (p : Path x y), label F (p.map continuous_subtypeVal) = label A p

private theorem labels (A : FundamentalGroupoid C.root ⥤ SingleObj G) (d : ι → G) (i : ι) :
    ∃ k : X → G, (∀ b, k (C.anchor i b) = if b then d i else 1) ∧
      ∀ {x y : X} (p : Path x y) (_ : range p ⊆ C.body i) (hp : range p ⊆ C.root),
        (k y)⁻¹ * k x = label A (liftPath p hp) := by
  classical
  have hs (b : Bool) : C.side i b ⊆ C.root := fun _ h ↦ (C.of_side h).2
  let e (b : Bool) : C(C.side i b, C.root) := ⟨Set.inclusion (hs b), continuous_inclusion _⟩
  choose a ha he using fun b ↦ Labelling.primitive A (C.simple_side i b)
    (e b) (C.anchor_side i b) (if b then d i else 1)
  let k (x : X) := if x ∈ C.side i false then a false x else a true x
  have hk (b : Bool) (x : X) (hx : x ∈ C.side i b) : k x = a b x := by
    cases b
    · exact ite_eq_left hx
    exact ite_eq_right fun h ↦ disjoint_left.mp (C.disjoint i) h hx
  refine ⟨k, fun b ↦ (hk b _ (C.anchor_side i b)).trans (ha b), ?_⟩
  intro x y p hi hp
  obtain ⟨b, hb⟩ := C.one_side i p hi hp
  rw [hk b x (hb p.source_mem_range), hk b y (hb p.target_mem_range)]
  exact (he b p hb).symm

/-- Any representation on the root extends, with arbitrary values on crossings. -/
theorem glue (A : FundamentalGroupoid C.root ⥤ SingleObj G) (d : ι → G) :
    ∃ F : FundamentalGroupoid X ⥤ SingleObj G, C.Extends A F ∧
      ∀ i, label F (C.crossing i) = d i := by
  choose k hk he using C.labels A d
  let V : ∀ j, FundamentalGroupoid (C.family j) ⥤ SingleObj G
    | none => A
    | some i => Labelling.increments fun x ↦ k i x.val
  have h : Compatible C.family V := by
    rintro (_ | i) (_ | j) x y p hi hj
    · rfl
    · exact (he j p hj hi).symm
    · exact he i p hi hj
    by_cases hij : i = j
    · subst j
      rfl
    have hu := (subset_inter hi hj).trans (C.meet i j hij)
    exact (he i p hi hu).trans (he j p hj hu).symm
  obtain ⟨F, hF, -⟩ := VanKampen.glue C.isOpen C.covers h
  refine ⟨F, fun p ↦ hF none p, ?_⟩
  intro i
  have h := hF (some i) (liftPath (C.crossing i) (C.crossing_mem i))
  change label F (C.crossing i) = (k i (C.anchor i false))⁻¹ * k i (C.anchor i true) at h
  rw [h, hk, hk]
  simp

end TwoSided

end TopologyByExample.LineBridges
