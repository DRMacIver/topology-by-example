/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileRigControl
import Mathlib.Tactic

/-!
# Recovering the topology over the kernel product

After the acting components lie in their kernels, subtract a small
diagonal translation. All that remains belongs to a single compact
set, on which the original topology is already recovered.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Rigidity

@[expose] public noncomputable section


namespace Family
namespace J

variable {F : Family}


/-- The compact set of transformations with no translation and all
acting entries in their kernels. -/
def core (F : Family) := {g : F.J | g.v = 0 ∧ ∀ i, g.d.val i ∈ F.K i}

theorem compact_core (h : F.Good) : IsCompact (core F) := by
  let t (i : ℕ) : TopologicalSpace (F.K i) := ⊥
  have hd (i : ℕ) : DiscreteTopology (F.K i) := ⟨rfl⟩
  have hf := h.finite
  let M := Multiplicative (ZMod 2) × ∀ i, F.K i
  let f : M →* F.J := {
    toFun := fun p ↦ ⟨p.1.toAdd, 0, ⟨fun i ↦ (p.2 i).val,
      Eventually.of_forall (fun i ↦ (p.2 i).property)⟩⟩
    map_one' := rfl
    map_mul' := fun a b ↦ J.ext (by simp [mul_c]; rfl) (by simp [mul_v]) rfl }
  have hc : Continuous f := by
    refine continuous_of_continuousAt_one f fun U hu ↦ ?_
    rw [map_one] at hu
    obtain ⟨n, hn⟩ := basic.mp hu
    have hfirst : ∀ᶠ p : M in 𝓝 1, p.1 = 1 := continuous_fst.continuousAt.eventually
      (isOpen_discrete {1} |>.mem_nhds (mem_singleton _))
    have hrest (i : ℕ) : ∀ᶠ p : M in 𝓝 1, p.2 i = 1 :=
      ((continuous_apply i).comp continuous_snd).continuousAt.eventually
        (isOpen_discrete {1} |>.mem_nhds (mem_singleton _))
    apply Filter.mem_map.mpr
    filter_upwards [hfirst, (eventually_all_finset (Finset.range n)).mpr fun i _ ↦ hrest i]
      with p hp hp'
    exact hn ⟨congrArg Multiplicative.toAdd hp, fun i ↦ rfl,
      fun i ↦ (p.2 i).property, fun i hi ↦ ⟨rfl, congrArg Subtype.val
        (hp' i (Finset.mem_range.mpr hi))⟩⟩
  have he : core F = range f := by
    ext g
    constructor
    · rintro ⟨hv, hd⟩
      exact ⟨(Multiplicative.ofAdd g.c, fun i ↦ ⟨g.d.val i, hd i⟩), J.ext rfl hv.symm rfl⟩
    rintro ⟨p, rfl⟩
    exact ⟨rfl, fun i ↦ (p.2 i).property⟩
  rw [he]
  exact isCompact_range hc

variable {Y : Type} [Group Y] [TopologicalSpace Y] [IsTopologicalGroup Y] [T2Space Y]
  {ψ : Y ≃* F.J}

/-- Small translations are already controlled, regardless of the acting component. -/
theorem Admissible.translation (h : Admissible ψ) :
    Tendsto (fun y ↦ tr (ψ y).v) (𝓝 (1 : Y)) (𝓝 1) := by
  obtain ⟨m, hm⟩ := h.control
  intro U hu
  obtain ⟨n, hn⟩ := basic.mp hu
  apply Filter.mem_map.mpr
  filter_upwards [hm, (eventually_all_finset (Finset.range (max m n))).mpr fun i _ ↦ h.zero i]
    with y hy hzero
  have he (i : ℕ) (hi : i < max m n) := hzero i (Finset.mem_range.mpr hi)
  refine hn ⟨rfl, fun i ↦ ?_, fun i ↦ (F.K i).one_mem,
    fun i hi ↦ ⟨he i (hi.trans_le (le_max_right _ _)), rfl⟩⟩
  rcases lt_or_ge i m with hi | hi
  · simp [tr, he i (hi.trans_le (le_max_left _ _))]
  exact (hy i hi).1

omit [IsTopologicalGroup Y] in
/-- On a compact subset containing the identity, the inverse is continuous. -/
theorem Admissible.compact (h : Admissible ψ) (good : F.Good)
    {A : Type} {l : Filter A} (f : A → Y) (hf : Tendsto f l (𝓝 1))
    (hc : ∀ᶠ a in l, ψ (f a) ∈ core F) : Tendsto (ψ ∘ f) l (𝓝 1) := by
  intro U hu
  obtain ⟨V, hV, ho, he⟩ := mem_nhds_iff.mp hu
  have hd := ((compact_core good).inter_right ho.isClosed_compl).image h.continuous
  have hn : (1 : Y) ∉ ψ.symm '' (core F \ V) := by
    rintro ⟨g, ⟨-, hg⟩, hg'⟩
    exact hg ((ψ.symm.injective (hg'.trans (map_one ψ.symm).symm)).symm ▸ he)
  apply Filter.mem_map.mpr
  filter_upwards [hf.eventually (hd.isClosed.isOpen_compl.mem_nhds hn), hc] with a ha ha'
  exact hV (by_contra fun ht ↦ ha ⟨_, ⟨ha', ht⟩, ψ.symm_apply_apply _⟩)

/-- Convergence after restriction to the kernel product. -/
theorem Admissible.initial (h : Admissible ψ) (good : F.Good) :
    Continuous fun y : cut ψ 0 ↦ ψ y.val := by
  let f := ψ.toMonoidHom.comp (cut ψ 0).subtype
  change Continuous f
  apply continuous_of_continuousAt_one
  have hl : Tendsto (Subtype.val : cut ψ 0 → Y) (𝓝 1) (𝓝 1) := continuous_subtypeVal.tendsto _
  have hv := h.translation.comp hl
  let u (a : cut ψ 0) := a.val * (ψ.symm (tr (ψ a.val).v))⁻¹
  have hu : Tendsto u (𝓝 1) (𝓝 1) := by
    have ht : Tendsto ψ.symm (𝓝 1) (𝓝 1) := by simpa using h.continuous.tendsto 1
    simpa [u, comp_def] using hl.mul (ht.comp hv).inv
  have hc : ∀ᶠ a in 𝓝 1, ψ (u a) ∈ core F := by
    apply Eventually.of_forall
    intro a
    have hk (i : ℕ) : (ψ a.val).d.val i ∈ F.K i := a.property i (Nat.zero_le _)
    rw [show u a = _ from rfl, map_mul, map_inv, ψ.apply_symm_apply]
    unfold core
    simp only [mem_ofPred_eq, mul_v, mul_d, inv_v, inv_d, tr, inv_one, actRow_one,
      actRow_fix hk, add_neg_cancel, mul_one]
    exact ⟨True.intro, hk⟩
  have hh := (h.compact good u hu hc).mul hv
  rw [one_mul] at hh
  change Tendsto f (𝓝 1) (𝓝 (f 1))
  rw [map_one]
  exact hh.congr fun a ↦ by simp [f, u]

end J

end Family

end

end TopologyByExample.OpenProblems.Resolved.Rigidity
