/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrRetract.Persist
public import TopologyByExample.OpenProblems.Resolved.BohrRetract.Square

/-!
# Fitting a finite grid to the open set

An open subset of the dual contains a coset of an infinite subgroup.
Inside this subgroup we fit a finite cube. A common translation makes
all second coordinates persistent without changing any of the sums.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrRetract

variable {D : Type} [AddCommGroup D] {H : AddSubgroup D}

theorem window [Infinite D] (hD : ∀ x : D, 4 • x = 0) {U : Set (Dual D)}
    (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ a : Dual D, ∃ L : AddSubgroup (Dual D), Infinite L ∧ ∀ b ∈ L, a + b ∈ U := by
  classical
  obtain ⟨a, ha⟩ := hn
  have hm := ho.mem_nhds ha
  rw [(closedEmbedding D).isEmbedding.isInducing.nhds_eq_comap] at hm
  obtain ⟨V, hv, he⟩ := Filter.mem_comap.mp hm
  rw [nhds_pi] at hv
  obtain ⟨S, hs, W, hw, hsub⟩ := Filter.mem_pi.mp hv
  let f : Dual D →+ (S → UnitAddCircle) := {
    toFun := fun ψ d ↦ ψ d.val
    map_zero' := rfl
    map_add' := fun _ _ ↦ rfl }
  have : Finite S := hs.to_subtype
  have hr (v : f.range) (x : S) : 4 • v.val x = 0 := by
    obtain ⟨ψ, hψ⟩ := v.property
    rw [← hψ]
    change 4 • ψ x.val = 0
    rw [← map_nsmul, hD, map_zero]
  have : Finite f.range := Finite.of_injective
    (fun v : f.range ↦ fun x : S ↦ (⟨_, hr v x⟩ : Fourth))
    (fun _ _ h ↦ Subtype.ext (funext fun x ↦ congrArg Subtype.val (congrFun h x)))
  have hi : Infinite f.ker := by
    have := dual_infinite hD
    refine ⟨fun hf ↦ ?_⟩
    have := (AddMonoidHom.finite_iff_finite_ker_range f).mpr ⟨hf, inferInstance⟩
    exact _root_.not_finite (Dual D)
  refine ⟨a, f.ker, hi, fun b hb ↦ he (hsub ?_)⟩
  intro x hx
  have hz : b x = 0 := congrFun (show f b = 0 from hb) ⟨x, hx⟩
  change a x + b x ∈ W x
  rw [hz, add_zero]
  exact mem_of_mem_nhds (hw x)

theorem grid [Countable D] [Infinite H] (hD : ∀ x : D, 4 • x = 0)
    (hH : ∀ x : H, 2 • x = 0) (r : D → H) (n : ℕ)
    {U : Set (Dual H)} (ho : IsOpen U) (hn : U.Nonempty) (I : Type) [Finite I] :
    ∃ x y : (I → ZMod 2) → Dual H, Injective x ∧
      (∀ i j, x i + y j ∈ U) ∧ (∀ j, Persistent r n (y j)) ∧
      ∀ i j u v, i + j = u + v → x i + y j = x u + y v := by
  have hh (x : H) : 4 • x = 0 := Subtype.ext (hD x.val)
  obtain ⟨a, L, hL, ha⟩ := window hh ho hn
  have h2 (b : L) : 2 • b = 0 := by
    apply Subtype.ext
    ext x
    rw [AddSubgroup.coe_nsmul, AddMonoidHom.smul_apply, ← map_nsmul, hH, map_zero]
    rfl
  obtain ⟨f, hf⟩ := cube L I h2
  let F := L.subtype.comp f
  obtain ⟨b, hb⟩ := persistent_shifts hD r n F
  have he (i j) : (a - b + F i) + (b + F j) = a + F (i + j) := by rw [map_add]; abel
  refine ⟨fun i ↦ a - b + F i, fun j ↦ b + F j, fun _ _ h ↦
    hf (Subtype.ext (add_left_cancel h)), fun i j ↦ ?_, hb, fun i j u v h ↦ ?_⟩
  · rw [he]
    exact ha _ (f _).property
  rw [he, he, h]

end TopologyByExample.OpenProblems.Resolved.BohrRetract
