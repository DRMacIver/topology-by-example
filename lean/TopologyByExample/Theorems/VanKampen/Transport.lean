/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VanKampen.Primitive
public import Mathlib.Topology.Homotopy.LocallyContractible
import Mathlib.Topology.Subpath
import Mathlib.Tactic.TypeStar

/-!
# Local transport on an open cover

A transport prescribes a group element on paths in each member of the
cover, respecting concatenation and homotopies there. Pull it back to a
simply connected, strongly locally contractible test space. There it admits
a primitive which records transport along sufficiently small paths. This
requires no local properties of the space being covered.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.VanKampen

variable {X Y Z G ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] [Group G] {U : ι → Set X}

/-- A path regarded as a path in a subspace containing its range. -/
def liftPath {x y : X} (p : Path x y) {S : Set X} (h : range p ⊆ S) :
    Path (⟨x, h p.source_mem_range⟩ : S) ⟨y, h p.target_mem_range⟩ where
  toFun t := ⟨p t, h (mem_range_self _)⟩
  continuous_toFun := p.continuous.subtype_mk _
  source' := Subtype.ext p.source
  target' := Subtype.ext p.target

/-- Multiplicative, homotopy-invariant transport in each member of a family.
The values of `run` on paths outside single members are immaterial. -/
structure Transport (U : ι → Set X) (G : Type*) [Group G] where
  /-- The prescribed group element. -/
  run : ∀ {x y : X}, Path x y → G
  /-- The second path acts on the left. -/
  trans : ∀ i {x y z : X} (p : Path x y) (q : Path y z), range p ⊆ U i → range q ⊆ U i →
    run (p.trans q) = run q * run p
  /-- Invariance for homotopies within one member. -/
  invariant : ∀ i {x y : U i} (p q : Path x y), p.Homotopic q →
    run (p.map continuous_subtypeVal) = run (q.map continuous_subtypeVal)

namespace Transport

variable (T : Transport U G)

/-- Prescribed increments are realised by a labelling throughout a set. -/
def Patch (f : C(Y, X)) (W : Set Y) (k : Y → G) : Prop :=
  ∀ {a b : Y} (p : Path a b), range p ⊆ W → T.run (p.map f.continuous) = (k b)⁻¹ * k a

/-- A primitive realises the prescribed increments on all sufficiently small paths. -/
def Primitive (f : C(Y, X)) (k : Y → G) : Prop :=
  ∀ y, ∃ W : Set Y, IsOpen W ∧ y ∈ W ∧ T.Patch f W k

/-- A single chart over a simply connected set admits endpoint labels. -/
theorem exists_patch (f : C(Y, X)) (W : Set Y) [SimplyConnectedSpace W]
    (i : ι) (hi : ∀ y ∈ W, f y ∈ U i) : ∃ k, T.Patch f W k := by
  classical
  obtain ⟨c⟩ := (inferInstance : Nonempty W)
  let r (y : W) := (PathConnectedSpace.joined c y).somePath
  let F : C(W, U i) :=
    ⟨fun y ↦ ⟨f y, hi _ y.property⟩, (f.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  let g : C(W, X) := ⟨fun z ↦ f z, f.continuous.comp continuous_subtypeVal⟩
  let k (y : Y) := if h : y ∈ W then (T.run ((r ⟨y, h⟩).map g.continuous))⁻¹ else 1
  refine ⟨k, ?_⟩
  intro a b p hp
  let x : W := ⟨a, hp p.source_mem_range⟩
  let y : W := ⟨b, hp p.target_mem_range⟩
  have e : T.run ((r y).map g.continuous) =
      T.run (((r x).trans (liftPath p hp)).map g.continuous) :=
    T.invariant i _ _
      ((SimplyConnectedSpace.paths_homotopic (r y) ((r x).trans (liftPath p hp))).map F)
  have hm {s t : W} (q : Path s t) : range (q.map g.continuous) ⊆ U i := by
    rintro _ ⟨u, rfl⟩
    exact (F (q u)).property
  rw [Path.map_trans, T.trans i _ _ (hm _) (hm _)] at e
  dsimp only [k]
  rw [dite_eq_left (hp p.target_mem_range), dite_eq_left (hp p.source_mem_range),
    inv_inv, e, mul_inv_cancel_right]
  rfl

/-- On a simply connected test space with contractible neighbourhood bases,
open-cover transport has a primitive. -/
theorem exists_primitive [SimplyConnectedSpace Y] [StronglyLocallyContractibleSpace Y]
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) (f : C(Y, X)) :
    ∃ k, T.Primitive f k := by
  have localPatch (y : Y) : ∃ (W : Set Y) (g : Y → G), IsOpen W ∧ y ∈ W ∧ T.Patch f W g := by
    obtain ⟨i, hi⟩ := hc (f y)
    obtain ⟨S, ⟨hs, hs'⟩, he⟩ := (contractible_basis y).mem_iff.mp
      (((ho i).preimage f.continuous).mem_nhds hi)
    obtain ⟨g, hg⟩ := T.exists_patch f S i (fun _ hz ↦ he hz)
    exact ⟨interior S, g, isOpen_interior, mem_interior_iff_mem_nhds.mpr hs,
      fun _ h ↦ hg _ (h.trans interior_subset)⟩
  choose W g hopen hmem hg using localPatch
  have ha (p : I → Y) (hp : Continuous p) : FreeCharts.Agree W g p := by
    intro i j a b hab hi hj
    let q : Path (p 0) (p 1) := ⟨⟨p, hp⟩, rfl, rfl⟩
    have e := Path.range_subpath_of_le q a b hab
    exact (hg i (q.subpath a b) (e ▸ image_subset_iff.mpr hi)).symm.trans
      (hg j (q.subpath a b) (e ▸ image_subset_iff.mpr hj))
  obtain ⟨k, hk⟩ := FreeCharts.exists_primitive hopen (fun y ↦ ⟨y, hmem y⟩) g ha
  exact ⟨k, fun y ↦ ⟨W y, hopen y, hmem y, fun p hp ↦
    (hg y p hp).trans (hk y p (range_subset_iff.mp hp)).symm⟩⟩

variable {T} {f : C(Y, X)} {k g : Y → G}

/-- Primitives pull back along any continuous map. -/
theorem Primitive.comp (h : T.Primitive f k) (e : C(Z, Y)) :
    T.Primitive (f.comp e) (k ∘ e) := by
  intro z
  obtain ⟨W, ho, hz, hp⟩ := h (e z)
  refine ⟨e ⁻¹' W, ho.preimage e.continuous, hz, ?_⟩
  intro a b p hW
  apply hp (p.map e.continuous)
  rintro _ ⟨t, rfl⟩
  exact hW (mem_range_self _)

/-- Any two primitives over a path connected domain give the same increments. -/
theorem Primitive.increment_eq [PathConnectedSpace Y] (hk : T.Primitive f k)
    (hg : T.Primitive f g) (a b : Y) : (k b)⁻¹ * k a = (g b)⁻¹ * g a := by
  choose W ho hw hk' using hk
  choose V hv hm hg' using hg
  refine FreeCharts.increment_eq (U := fun y ↦ W y ∩ V y)
    (fun y ↦ (ho y).inter (hv y)) (fun y ↦ ⟨y, hw y, hm y⟩) ?_ a b
  intro i x y p hp
  exact (hk' i p (range_subset_iff.mpr fun t ↦ (hp t).1)).symm.trans
    (hg' i p (range_subset_iff.mpr fun t ↦ (hp t).2))

end Transport

end TopologyByExample.VanKampen
