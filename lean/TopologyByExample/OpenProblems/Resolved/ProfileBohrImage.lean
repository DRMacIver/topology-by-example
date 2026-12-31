/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileBohrLayers
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A compact non-dyadic image of a Bohr group

In the product of the countable Boolean direct sum and a large Boolean
cube, the first component has a first missing bit. With the Bohr topology
this gives a continuous choice among countably many layers. On one layer
use the whole cube, and on the rest choose the isolated points of the
compactum.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers


open ArhangelskiiTkachenkoGroups2

noncomputable section

private abbrev V := (ℕ →₀ ZMod 2) × Big
private abbrev G := Multiplicative V

local instance : TopologicalSpace G := bohrTopology G

private theorem test (L : V →+ ZMod 2) : Continuous (fun x : G ↦ L x.toAdd) := by
  let χ := (ZMod.toCircle.compAddMonoidHom L).toMonoidHom
  rw [continuous_iff_le_induced]
  refine (iInf_le _ χ).trans_eq ?_
  change TopologicalSpace.induced (ZMod.toCircle ∘ (L ∘ Multiplicative.toAdd)) _ = _
  rw [← induced_compose, Bohr.induced_toCircle]
  rfl

private theorem coord (n : ℕ) : Continuous (fun x : G ↦ x.toAdd.1 n) := by
  exact test ⟨⟨fun v ↦ v.1 n, rfl⟩, fun _ _ ↦ rfl⟩

private theorem cube : Continuous (fun x : G ↦ x.toAdd.2) := by
  apply continuous_pi
  intro i
  exact test ⟨⟨fun v ↦ v.2 i, rfl⟩, fun _ _ ↦ rfl⟩

private theorem missing (x : G) : ∃ n, x.toAdd.1 n = 0 := by
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset x.toAdd.1.support
  exact ⟨n, Finsupp.notMem_support_iff.mp hn⟩

private def first (x : G) := Nat.find (missing x)

private theorem first_open (n : ℕ) : IsOpen {x | first x = n} := by
  simp only [first, Nat.find_eq_iff]
  change IsOpen ({x : G | x.toAdd.1 n = 0} ∩ {x | ∀ m < n, x.toAdd.1 m ≠ 0})
  apply IsOpen.inter
  · exact (isOpen_discrete {0}).preimage (coord n)
  · rw [show {x : G | ∀ m < n, x.toAdd.1 m ≠ 0} = ⋂ m ∈ Iio n, {x : G | x.toAdd.1 m ≠ 0} by
      ext; simp]
    exact (finite_Iio n).isOpen_biInter
      (fun m _ ↦ (isClosed_discrete {0}).isOpen_compl.preimage (coord m))

private theorem realize (n : ℕ) (y : Big) : ∃ x : G, first x = n ∧ x.toAdd.2 = y := by
  let u (k : ℕ) : ZMod 2 := if k < n then 1 else 0
  let v := Finsupp.onFinset (Finset.range n) u (fun k hk ↦ Finset.mem_range.mpr
    (lt_of_not_ge fun h ↦ hk (ite_eq_right (not_lt.mpr h))))
  refine ⟨Multiplicative.ofAdd (v, y), ?_, rfl⟩
  rw [first, Nat.find_eq_iff]
  exact ⟨show v n = 0 from by simp [v, u], fun m hm ↦ show v m ≠ 0 from by simp [v, u, hm]⟩

private def choose (d : ℕ → Big) (x : G) : ℕ → layers d
  | 0 => upper d x.toAdd.2
  | n + 1 => mark d n

private def image (d : ℕ → Big) (x : G) := choose d x (first x)

private theorem continuous_image (d : ℕ → Big) : Continuous (image d) := by
  have hc (n : ℕ) : Continuous (fun x ↦ choose d x n) := by
    cases n with
    | zero =>
      exact (cube.prodMk (continuous_const (y := (OnePoint.infty : OnePoint ℕ)))).subtype_mk _
    | succ k => exact continuous_const
  refine continuous_iff_continuousAt.mpr fun x ↦ (hc (first x)).continuousAt.congr ?_
  filter_upwards [(first_open (first x)).mem_nhds (show first x = first x from rfl)] with y hy
  exact congrArg (choose d y) (Eq.symm hy)

private theorem surjective_image (d : ℕ → Big) : Surjective (image d) := by
  rintro ⟨⟨y, t⟩, hy⟩
  cases t with
  | infty =>
    obtain ⟨x, hx, he⟩ := realize 0 y
    exact ⟨x, by rw [image, hx]; exact Subtype.ext (Prod.ext he rfl)⟩
  | coe n =>
    obtain ⟨x, hx, he⟩ := realize (n + 1) y
    exact ⟨x, by rw [image, hx]; exact Subtype.ext (Prod.ext (hy n rfl).symm rfl)⟩

/-- TBE-OP-1512. A Boolean group with the Bohr topology maps continuously onto
a compact Hausdorff space that is not dyadic. -/
public theorem op1512 : ¬ CompactContinuousImageOfBohrAbelianDyadic := by
  intro h
  obtain ⟨d, hd⟩ := dense_seq
  exact not_dyadic hd (h G (layers d) (image d) inferInstance inferInstance
    (continuous_image d) (surjective_image d))

assert_standard_axioms op1512

end

end TopologyByExample.OpenProblems.Resolved.BohrLayers
