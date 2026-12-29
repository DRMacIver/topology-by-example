/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Fibres.Null

/-!
# A bounded group topology without convergent sequences

Every bounded group whose infinite multiples have sizes fixed by countable
powers admits, under CH, a countably compact Hausdorff group topology
without nontrivial convergent sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

open Widths WideGroups PowerSpectrum

variable {G : Type} [AddCommGroup G]

local notation "π" => cls (G := G)

theorem thick_topology (hch : 𝔠 = (ℵ₁ : Cardinal.{0})) (h : Thick G)
    {N : ℕ} (hn : 0 < N) (hb : ∀ x : G, N • x = 0) :
    ∃ t : TopologicalSpace G, @IsTopologicalAddGroup G t _ ∧ @T2Space G t ∧
      @CountablyCompactSpace G t ∧ Stops G := by
  obtain ⟨R, -⟩ := labels hch
  let i : Label := (0, Embedding.refl _)
  let P : Labels Unit := {
    p := fun _ ↦ R.p i
    free := fun _ ↦ R.free i
    sel := fun _ ↦ R.sel i
    apart := fun {_ _} _ ↦ Subsingleton.elim _ _ }
  let p := P.p ()
  have hQ (x : Reduced p G) : N • x = 0 := by
    obtain ⟨s, hs, -⟩ := representative x
    rw [← hs, ← map_nsmul, show N • s = 0 from funext fun n ↦ hb (s n), map_zero]
  obtain ⟨U, hD, hspan⟩ := cyclic_of_bounded hn hQ
  let m (j : U) := addOrderOf j.val
  choose s hs hk using fun j : U ↦ representative j.val
  obtain ⟨_, _, hw⟩ := priority m
  obtain ⟨A, ha, hm⟩ := Widths.assign hw s hk (h.supply hn hb hD)
  have hd (j : U) : addOrderOf j.val • A.e j = 0 := by
    have hh := A.kill j
    rw [hm] at hh
    exact hh
  apply realise A P
  · refine top_unique ?_
    rw [← hspan]
    apply Submodule.span_le.mpr
    intro y hy
    let j : U := ⟨y, hy⟩
    refine ⟨fun n ↦ A.s j n - A.e j, Submodule.subset_span (Set.mem_range.mpr ⟨j, rfl⟩), ?_⟩
    have hz : π p (fun _ ↦ A.e j) = 0 := class_zero.mpr ⟨_, .of_forall fun _ ↦ rfl⟩
    change π p (A.s j - fun _ ↦ A.e j) = y
    rw [map_sub, ha, hs, hz, sub_zero]
  unfold shifts
  rw [ha]
  exact escapes_shift hD _ hs hk _ hd

end TopologyByExample.OpenProblems.Resolved.Fibres
