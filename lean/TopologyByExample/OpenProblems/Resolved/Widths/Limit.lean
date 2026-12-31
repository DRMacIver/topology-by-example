/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Widths.Counts

/-!
# A single ultrafilter for bounded groups

Cyclic generators span the entire sequence quotient of a bounded group.
We assign limits in the original group in order of increasing index within
each order, and obtain a topology in which all sequences converge along
the given selective ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Widths

open WideGroups PowerSpectrum TopologicalSpace

variable {G : Type} [AddCommGroup G] {p : Ultrafilter ℕ} {S : Set (Reduced p G)}

local notation "π" => cls (G := G)

theorem convergence (s : S → ℕ → G) (e : S → G)
    (hs : ∀ j, π p (s j) = j.val) (hspan : Submodule.span ℤ S = ⊤)
    (h : ∀ x : G, x ≠ 0 → ∃ φ : G →+ UnitAddCircle, φ x ≠ 0 ∧
      ∀ j, Tendsto (φ ∘ s j) p (𝓝 (φ (e j)))) :
    ∃ t : TopologicalSpace G, @IsTopologicalAddGroup G t _ ∧ @T2Space G t ∧
      ∀ x : ℕ → G, ∃ y, Tendsto x p (𝓝 y) := by
  let J := {x : G // x ≠ 0}
  choose φ hφ ht using fun x : J ↦ h x.val x.property
  let χ : G →+ (J → UnitAddCircle) := {
    toFun := fun y x ↦ φ x y
    map_zero' := funext fun x ↦ map_zero _
    map_add' := fun y z ↦ funext fun x ↦ map_add _ y z }
  have hi : Injective χ := by
    intro x y he
    by_contra hne
    let j : J := ⟨x - y, sub_ne_zero.mpr hne⟩
    exact hφ j (by rw [map_sub]; exact sub_eq_zero.mpr (congrFun he j))
  let t := induced χ inferInstance
  have he : IsEmbedding χ := ⟨⟨rfl⟩, hi⟩
  have : IsTopologicalAddGroup G := isTopologicalAddGroup_induced χ
  have ht' (j : S) : Tendsto (s j) p (𝓝 (e j)) :=
    he.isInducing.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun z ↦ ht z j)
  refine ⟨t, inferInstance, he.t2Space, fun x ↦ limit_of_span _ _ hs ht' ?_⟩
  rw [hspan]
  exact Submodule.mem_top

theorem single (P : Labels Unit) {U : Set (Reduced (P.p ()) G)}
    (hD : Direct U) (hspan : Submodule.span ℤ U = ⊤)
    (hsup : ∀ j : U, MixedGroups.Supply G (width (fun i : U ↦ addOrderOf i.val) j)
      (addOrderOf j.val)) :
    ∃ t : TopologicalSpace G, @IsTopologicalAddGroup G t _ ∧ @T2Space G t ∧
      ∀ x : ℕ → G, ∃ y, Tendsto x (P.p ()) (𝓝 y) := by
  let m (j : U) := addOrderOf j.val
  choose s hs hk using fun j : U ↦ representative j.val
  obtain ⟨_, _, hw⟩ := priority m
  obtain ⟨A, ha, hm⟩ := Widths.assign hw s hk hsup
  let T := (Submodule.span ℤ (range (fun (j : U) n ↦ s j n - A.e j))).toAddSubgroup
  have hd (j : U) : addOrderOf j.val • A.e j = 0 := by
    have h := A.kill j
    rw [hm] at h
    exact h
  have ht : Escapes (P.p ()) T := escapes_shift hD s hs hk _ hd
  have hmem (j : U) : (fun n ↦ A.s j n - A.e j) ∈ T := by
    rw [ha]
    exact Submodule.subset_span (Set.mem_range.mpr ⟨j, rfl⟩)
  refine convergence s A.e hs hspan fun x hx ↦ ?_
  obtain ⟨φ, hφ, hl⟩ := separate A P (fun _ ↦ ()) (fun _ ↦ T) hmem (fun _ ↦ ht) hx
  rw [ha] at hl
  exact ⟨φ, hφ, hl⟩

end TopologyByExample.OpenProblems.Resolved.Widths
