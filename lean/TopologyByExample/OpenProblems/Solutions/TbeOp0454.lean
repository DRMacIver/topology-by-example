/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Topology.Instances.ZMod
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.OpenProblems.Solutions.TbeOp0454.Collision

/-!
# A compact group in which every dense subgroup has uncountable tightness

The subgroup questions formalized here from Arhangel'skii and Tkachenko, *Topological Groups
and Related Structures*, Problems 4.1.4, 9.8.1 and 9.8.2, allow nonabelian groups. We use a
central extension of binary cubes. The square of an element over `(x, y, a)` is the matrix
`x ⊗ y + a Δ`, where `Δ` is the identity matrix.

In a dense subgroup let `A` consist of the matrices over zero with finitely many distinct
rows. It contains every square of an element of the subgroup with `a = 0`. By continuity
its closure contains every rank-one matrix and hence every matrix supported on finitely
many rows. Such truncations converge to the full matrix.

For `a = 1` the square lies outside the closure of any countable subset of `A`. Indeed, two
indices agree on their `x`-bits and on every row label in the countable subset. Those two
rows still agree in the closure, whereas the diagonal term separates them in the square.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0454

/-- The index set is larger than the set of sequences of naturals. -/
abbrev Index := Set (ℕ → ℕ)

/-- The additive quotient, consisting of two binary vectors and a single bit. -/
abbrev Base := (Index → ZMod 2) × (Index → ZMod 2) × ZMod 2

/-- The central coordinate, a binary matrix viewed as a function of its row index. -/
abbrev Rows := Index → Index → ZMod 2

/-- The underlying product of the extension. -/
@[ext]
structure Cube where
  /-- The two vectors and the bit. -/
  v : Base
  /-- The matrix. -/
  z : Rows

/-- Identity matrix. -/
def diagonal : Rows := by
  classical
  exact fun i j => if i = j then 1 else 0

/-- The bilinear correction to addition of matrices. -/
def twist (v w : Base) : Rows :=
  fun i j => v.1 i * w.2.1 j + v.2.2 * w.2.2 * diagonal i j

/-- There is no correction when the left operand lies over zero. -/
theorem twist_zero_left (v : Base) : twist 0 v = 0 := by
  funext i j
  simp [twist]

instance : Mul Cube := ⟨fun g h => ⟨g.v + h.v, g.z + h.z + twist g.v h.v⟩⟩

instance : One Cube := ⟨⟨0, 0⟩⟩

instance : Inv Cube := ⟨fun g => ⟨g.v, g.z + twist g.v g.v⟩⟩

instance : Group Cube := by
  refine Group.ofLeftAxioms ?_ ?_ ?_
  · intro g h k
    apply Cube.ext
    · exact add_assoc g.v h.v k.v
    · change g.z + h.z + twist g.v h.v + k.z + twist (g.v + h.v) k.v =
        g.z + (h.z + k.z + twist h.v k.v) + twist g.v (h.v + k.v)
      funext i j
      simp only [Pi.add_apply, twist, Prod.fst_add, Prod.snd_add]
      ring
  · intro g
    apply Cube.ext
    · exact zero_add g.v
    · change 0 + g.z + twist 0 g.v = g.z
      rw [zero_add, twist_zero_left, add_zero]
  · intro g
    apply Cube.ext
    · exact ZModModule.add_self g.v
    · change g.z + twist g.v g.v + g.z + twist g.v g.v = 0
      rw [add_assoc, ZModModule.add_self]

/-- Embed a matrix as an element over zero. -/
def central (z : Rows) : Cube := ⟨0, z⟩

private theorem central_mul (z t : Rows) : central z * central t = central (z + t) := by
  change Cube.mk (0 + 0) (z + t + twist 0 0) = Cube.mk 0 (z + t)
  rw [zero_add, twist_zero_left, add_zero]

private theorem central_inv (z : Rows) : (central z)⁻¹ = central z := by
  change Cube.mk 0 (z + twist 0 0) = Cube.mk 0 z
  rw [twist_zero_left, add_zero]

/-- The square depends only on the base coordinate. -/
theorem square (g : Cube) : g * g = central (twist g.v g.v) := by
  change Cube.mk (g.v + g.v) (g.z + g.z + twist g.v g.v) = Cube.mk 0 _
  rw [ZModModule.add_self, ZModModule.add_self, zero_add]

/-- Product coordinates of the extension. -/
def coords : Cube ≃ Base × Rows where
  toFun g := (g.v, g.z)
  invFun p := ⟨p.1, p.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

instance : TopologicalSpace Cube := TopologicalSpace.induced coords inferInstance

/-- The topology on the extension is the product topology. -/
def coordinates : Cube ≃ₜ Base × Rows := coords.toHomeomorphOfIsInducing ⟨rfl⟩

instance : CompactSpace Cube := coordinates.symm.compactSpace

instance : T2Space Cube := coordinates.symm.t2Space

private theorem continuous_v : Continuous Cube.v := coordinates.continuous.fst

private theorem continuous_z : Continuous Cube.z := coordinates.continuous.snd

private theorem continuous_mk {X : Type} [TopologicalSpace X] {v : X → Base} {z : X → Rows}
    (hv : Continuous v) (hz : Continuous z) : Continuous fun x => Cube.mk (v x) (z x) :=
  coordinates.symm.continuous.comp (hv.prodMk hz)

private theorem continuous_twist {X : Type} [TopologicalSpace X] {v w : X → Base}
    (hv : Continuous v) (hw : Continuous w) : Continuous fun x => twist (v x) (w x) :=
  continuous_pi fun i => continuous_pi fun j =>
    (((continuous_apply i).comp hv.fst).mul ((continuous_apply j).comp hw.snd.fst)).add
      ((hv.snd.snd.mul hw.snd.snd).mul continuous_const)

instance : IsTopologicalGroup Cube where
  continuous_mul := by
    have h := continuous_v.comp (continuous_fst (X := Cube) (Y := Cube))
    have k := continuous_v.comp (continuous_snd (X := Cube) (Y := Cube))
    exact continuous_mk (h.add k)
      (((continuous_z.comp continuous_fst).add (continuous_z.comp continuous_snd)).add
        (continuous_twist h k))
  continuous_inv := continuous_mk continuous_v
    (continuous_z.add (continuous_twist continuous_v continuous_v))

/-- Central elements with only finitely many different rows. -/
def finiteRows : Subgroup Cube where
  carrier := {g | g.v = 0 ∧ (range g.z).Finite}
  one_mem' := ⟨rfl, finite_range_const⟩
  mul_mem' := by
    rintro g h ⟨hg, hs⟩ ⟨hh, ht⟩
    change g.v + h.v = 0 ∧ (range (g.z + h.z + twist g.v h.v)).Finite
    rw [hg, hh, zero_add, twist_zero_left, add_zero]
    refine ⟨rfl, ((hs.prod ht).image (fun p => p.1 + p.2)).subset ?_⟩
    rintro _ ⟨i, rfl⟩
    exact ⟨(g.z i, h.z i), ⟨mem_range_self _, mem_range_self _⟩, rfl⟩
  inv_mem' := by
    rintro ⟨v, z⟩ ⟨hv, hz⟩
    change v = 0 at hv
    subst v
    change (central z)⁻¹ ∈ {g | g.v = 0 ∧ (range g.z).Finite}
    rw [central_inv]
    exact ⟨rfl, hz⟩

private theorem bit_open (a : ZMod 2) : IsOpen {g : Cube | g.v.2.2 = a} :=
  (isOpen_discrete {a}).preimage continuous_v.snd.snd

private theorem square_mapsTo (H : Subgroup Cube) :
    MapsTo (fun g : Cube => g * g) ({g | g.v.2.2 = 0} ∩ (H : Set Cube))
      (↑(H ⊓ finiteRows) : Set Cube) := by
  rintro g ⟨hg, hH⟩
  refine ⟨H.mul_mem hH hH, ?_⟩
  change g * g ∈ finiteRows
  rw [square]
  refine ⟨rfl, (finite_range (fun a : ZMod 2 => fun j => a * g.v.2.1 j)).subset ?_⟩
  rintro _ ⟨i, rfl⟩
  refine ⟨g.v.1 i, ?_⟩
  change g.v.2.2 = 0 at hg
  funext j
  simp [central, twist, hg]

variable {H : Subgroup Cube}

/-- Every rank-one matrix belongs to the closure. The open bit condition allows
approximation by elements of the dense subgroup before taking squares. -/
theorem rankOne_mem (hH : Dense (H : Set Cube)) (x y : Index → ZMod 2) :
    central (fun i j => x i * y j) ∈ (H ⊓ finiteRows).topologicalClosure := by
  let g : Cube := ⟨(x, y, 0), 0⟩
  have hg := (square_mapsTo H).closure (continuous_id.mul continuous_id)
    (hH.open_subset_closure_inter (bit_open 0) (show g.v.2.2 = 0 from rfl))
  change g * g ∈ (H ⊓ finiteRows).topologicalClosure at hg
  rw [square] at hg
  have he : twist g.v g.v = fun i j => x i * y j := by
    funext i j
    simp [g, twist]
  rwa [he] at hg

/-- All matrices are in this closure, by finite sums of single rows and a limit. -/
theorem central_mem (hH : Dense (H : Set Cube)) (z : Rows) :
    central z ∈ (H ⊓ finiteRows).topologicalClosure := by
  classical
  let cut (s : Finset Index) : Rows := fun i => if i ∈ s then z i else 0
  have hcut (s : Finset Index) : central (cut s) ∈ (H ⊓ finiteRows).topologicalClosure := by
    induction s using Finset.induction_on with
    | empty =>
      have he : cut ∅ = 0 := by
        funext i
        simp [cut]
      rw [he]
      exact (H ⊓ finiteRows).topologicalClosure.one_mem
    | @insert i s hi ih =>
      let x : Index → ZMod 2 := fun j => if j = i then 1 else 0
      have he : cut (insert i s) = (fun j k => x j * z i k) + cut s := by
        funext j k
        by_cases h : j = i
        · subst j
          simp [x, cut, hi]
        · simp [x, cut, h]
      rw [he, ← central_mul]
      exact (H ⊓ finiteRows).topologicalClosure.mul_mem (rankOne_mem hH x (z i)) ih
  have ht : Tendsto cut atTop (𝓝 z) := by
    refine tendsto_pi_nhds.mpr fun i => tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop ({i} : Finset Index)] with s hs
    simp [cut, Finset.singleton_subset_iff.mp hs]
  have hc : Continuous central := continuous_mk continuous_const continuous_id
  exact (H ⊓ finiteRows).isClosed_topologicalClosure.mem_of_tendsto
    ((hc.tendsto _).comp ht) (Eventually.of_forall hcut)

/-- For a lift with final bit one, its square lies outside the closure of every
countable set of central elements with finitely many different rows. -/
theorem square_not_mem_closure {g : Cube} (hg : g.v.2.2 = 1) {D : Set Cube}
    (hD : D ⊆ finiteRows) (hc : D.Countable) : g * g ∉ closure D := by
  have : Countable D := hc.to_subtype
  obtain ⟨i, j, hij, hx, hr⟩ := common_pair g.v.1 (fun d : D => d.val.z)
    (fun d => (hD d.property).2.countable)
  have hclosed : IsClosed {d : Cube | d.z i = d.z j} :=
    isClosed_eq ((continuous_apply i).comp continuous_z) ((continuous_apply j).comp continuous_z)
  have hd : D ⊆ {d : Cube | d.z i = d.z j} := fun d h => hr ⟨d, h⟩
  intro h
  have he : (g * g).z i = (g * g).z j := closure_minimal hd hclosed h
  rw [square] at he
  have he' := congrFun he i
  simp [central, twist, diagonal, hx, hg, hij.symm] at he'

/-- Every dense subgroup of the compact Hausdorff group `Cube` fails countable tightness. -/
theorem not_countablyTight (hH : Dense (H : Set Cube)) : ¬ CountablyTightSpace H := by
  obtain ⟨g, hg, hb⟩ := hH.exists_mem_open (bit_open 1) ⟨⟨(0, 0, 1), 0⟩, rfl⟩
  let p : H := ⟨g * g, H.mul_mem hg hg⟩
  let A := {h : H | h.val ∈ finiteRows}
  have hp : p ∈ closure A := by
    rw [closure_subtype]
    have hs : (↑(H ⊓ finiteRows) : Set Cube) ⊆ Subtype.val '' A :=
      fun d hd => ⟨⟨d, hd.1⟩, hd.2, rfl⟩
    apply closure_mono hs
    change g * g ∈ (H ⊓ finiteRows).topologicalClosure
    rw [square]
    exact central_mem hH _
  intro ht
  obtain ⟨D, hD, hc, hd⟩ := ht.out A p hp
  refine square_not_mem_closure (g := g) hb ?_ (hc.image Subtype.val) (closure_subtype.mp hd)
  rintro _ ⟨d, h, rfl⟩
  exact hD h

open ArhangelskiiTkachenkoGroups1 ArhangelskiiTkachenkoGroups2

/-- TBE-OP-0454. A sequential dense subgroup would be countably tight. -/
theorem not_denseSequentialSubgroup : ¬ At414CompactGroupDenseSequentialSubgroup := by
  intro h
  obtain ⟨H, hH, hs⟩ := h Cube inferInstance inferInstance inferInstance
  exact not_countablyTight hH CompactHausdorff.sequential_countablyTight

/-- TBE-OP-0232. A compact group can have no countably tight dense subgroup. -/
theorem not_denseCountablyTightSubgroup : ¬ At414CompactGroupDenseCountablyTightSubgroup := by
  intro h
  obtain ⟨H, hH, ht⟩ := h Cube inferInstance inferInstance inferInstance
  exact not_countablyTight hH ht

/-- TBE-OP-0653. The countably compact monolithic variant still requires countable tightness. -/
theorem not_denseCountablyCompactMonolithicTightSubgroup :
    ¬ At414CompactGroupDenseCountablyCompactMonolithicTightSubgroup := by
  intro h
  obtain ⟨H, hH, _, _, ht⟩ := h Cube inferInstance inferInstance inferInstance
  exact not_countablyTight hH ht

/-- TBE-OP-1135. The counterexample also excludes countably compact dense subgroups
of countable tightness. -/
theorem not_denseCountablyCompactCountablyTightSubgroup :
    ¬ CompactGroupDenseCountablyCompactCountablyTightSubgroup := by
  intro h
  obtain ⟨H, hH, _, ht⟩ := h Cube inferInstance inferInstance inferInstance
  exact not_countablyTight hH ht

/-- TBE-OP-1136. Adding countable compactness to sequentiality also fails. -/
theorem not_denseCountablyCompactSequentialSubgroup :
    ¬ CompactGroupDenseCountablyCompactSequentialSubgroup := by
  intro h
  obtain ⟨H, hH, _, hs⟩ := h Cube inferInstance inferInstance inferInstance
  exact not_countablyTight hH CompactHausdorff.sequential_countablyTight

end TopologyByExample.OpenProblems.Solutions.TbeOp0454
