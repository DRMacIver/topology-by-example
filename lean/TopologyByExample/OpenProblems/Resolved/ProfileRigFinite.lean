/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileRigCompact
import Mathlib.Tactic

/-!
# Finite stages of the acting group

The kernel of the next coordinate is closed by continuity on the previous
stage. The induced Hausdorff group topology on this coordinate has open
stabilizers, so rigidity makes the kernel open as well.

The argument for an open kernel is adapted from `SemiMinimal`, written
by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Rigidity

@[expose] public noncomputable section


namespace Family
namespace J

variable {F : Family}


variable {Y : Type} [Group Y] [TopologicalSpace Y] [IsTopologicalGroup Y] [T2Space Y]
  {ψ : Y ≃* F.J}

omit [T2Space Y] in
private theorem open_kernel {H X : Type} [Group H] [MulAction H X] (h : Rigid H X)
    (q : Y →* H) (hs : Surjective q) (hc : IsClosed (q.ker : Set Y))
    (ha : ∀ x : X, ∀ᶠ y in 𝓝 (1 : Y), q y • x = x) :
    ∀ᶠ y in 𝓝 (1 : Y), q y = 1 := by
  let e := QuotientGroup.quotientKerEquivOfSurjective q hs
  have he (y : Y) : e.symm (q y) = (y : Y ⧸ q.ker) := by
    rw [MulEquiv.symm_apply_eq]
    rfl
  let t := TopologicalSpace.induced e.symm inferInstance
  have eg : @IsTopologicalGroup H t _ := isTopologicalGroup_induced e.symm
  have ht : @T2Space H t :=
    @T2Space.of_injective_continuous H _ t _ _ _ e.symm.injective continuous_induced_dom
  have hn : @nhds H t 1 = comap e.symm (𝓝 1) := by rw [nhds_induced, map_one]
  have hd := h t eg ht fun x ↦ by
    rw [hn]
    have hm := QuotientGroup.isOpenMap_coe (N := q.ker) |>.image_mem_nhds (ha x)
    refine ⟨_, hm, ?_⟩
    rintro a ⟨y, hy, hya⟩
    have he' := e.symm.injective ((he y).trans hya)
    exact he' ▸ hy
  have h' : ({1} : Set H) ∈ @nhds H t 1 := by
    rw [@nhds_discrete H t hd]
    exact mem_singleton _
  rw [hn] at h'
  obtain ⟨U, hu, hh⟩ := h'
  filter_upwards [QuotientGroup.continuous_mk (N := q.ker) |>.continuousAt
    (x := (1 : Y)) |>.preimage_mem_nhds hu] with y hy
  exact hh (show e.symm (q y) ∈ U from (he y).symm ▸ hy)

/-- Agreement on the first n factors together with pointwise kernels further out
is enough to recover convergence on the corresponding subgroup. -/
theorem Admissible.stage (h : Admissible ψ) (good : F.Good) (n : ℕ) :
    Continuous fun y : cut ψ n ↦ ψ y.val := by
  induction n with
  | zero => exact h.initial good
  | succ n ih =>
    let Q := cut ψ (n + 1)
    let q := (read F n).comp (ψ.toMonoidHom.comp Q.subtype)
    have hs : Surjective q := by
      intro a
      refine ⟨⟨ψ.symm (place F n a), ?_⟩, ?_⟩
      · intro i hi
        rw [ψ.apply_symm_apply, place_d, axis_ne (Nat.ne_of_gt hi)]
        exact (F.K i).one_mem
      change read F n (ψ (ψ.symm _)) = _
      rw [ψ.apply_symm_apply, read_place]
    have ho : IsOpen {g : F.J | read F n g = 1} := by
      apply (read F n).ker.isOpen_of_mem_nhds
      exact basic.mpr ⟨n+1, fun _ hg ↦ (hg.2.2.2 n (Nat.lt_succ_self _)).2⟩
    have hv : IsClosed {g : F.J | read F n g = 1} :=
      (read F n).ker.isClosed_of_isOpen ho
    have hall := (h.closed_cut n).isClosedMap_subtypeVal _ (hv.preimage ih)
    have he : (q.ker : Set Q) =
        (Subtype.val : Q → Y) ⁻¹'
        (Subtype.val '' {y : cut ψ n | read F n (ψ y.val) = 1}) := by
      ext y
      refine ⟨fun hy ↦ ⟨⟨y.val, ?_⟩, hy, rfl⟩, ?_⟩
      · intro i hi
        rcases hi.eq_or_lt with rfl | hi
        · change read F _ (ψ y.val) ∈ _
          rw [show read F _ (ψ y.val) = 1 from hy]
          exact (F.K _).one_mem
        exact y.property i hi
      rintro ⟨a, ha, he⟩
      change read F n (ψ y.val) = 1
      rw [← he]
      exact ha
    have hc : IsClosed (q.ker : Set Q) := he.symm ▸ hall.preimage continuous_subtypeVal
    have hn : ∀ᶠ y in 𝓝 (1 : Q), q y = 1 :=
      open_kernel (good.rigid n) q hs hc fun x ↦
        (continuous_subtypeVal.tendsto (1 : Q)).eventually (h.stab n x)
    let g := ψ.toMonoidHom.comp Q.subtype
    change Continuous g
    refine continuous_of_continuousAt_one g fun U hu ↦ ?_
    rw [map_one] at hu
    have hm := ih.continuousAt (x := (1 : cut ψ n)) |>.preimage_mem_nhds
      (show U ∈ 𝓝 (ψ (1 : cut ψ n).val) by simpa using hu)
    rw [nhds_subtype_eq_comap] at hm
    obtain ⟨V, hv, hV⟩ := hm
    apply Filter.mem_map.mpr
    filter_upwards [hn, continuous_subtypeVal.continuousAt (x := (1 : Q)) |>.preimage_mem_nhds hv]
      with y hy hy'
    obtain ⟨a, -, ha⟩ := he.subset (show y ∈ q.ker from hy)
    change ψ y.val ∈ U
    rw [← ha]
    exact hV (show a.val ∈ V from ha.symm ▸ (show y.val ∈ V from hy'))

/-- Every competing topology with open stabilizers agrees with the given topology. -/
theorem Admissible.inverse (h : Admissible ψ) (good : F.Good) : Continuous ψ := by
  obtain ⟨m, hm⟩ := h.control
  refine continuous_of_continuousAt_one ψ fun U hu ↦ ?_
  have hn := (h.stage good m).continuousAt (x := (1 : cut ψ m)) |>.preimage_mem_nhds hu
  rw [nhds_subtype_eq_comap] at hn
  obtain ⟨V, hv, hV⟩ := hn
  apply Filter.mem_map.mpr
  filter_upwards [hm, hv] with y hy hy'
  exact hV (a := (⟨y, fun i hi ↦ (hy i hi).2⟩ : cut ψ m)) hy'

end J

end Family

end

end TopologyByExample.OpenProblems.Resolved.Rigidity
