/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanSize
public import TopologyByExample.Theorems.CozeroComplements
import Mathlib.Order.Filter.Cocardinal
import Mathlib.Topology.Separation.Connected

/-!
# Cozero complements in uncountable stars

A continuous real function vanishing at the hub vanishes on all but
countably many arms. A cozero set supported by one punctured arm therefore
has no disjoint cozero set with dense union. The proof still works when
a sphere is attached at the hub.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.IndependentProjection.Fan

open Space WedgeAt

variable {ι X Y : Type} {F : Filter ι} {P : Set X} {o : X} [TopologicalSpace X]

private theorem zeros (hG : cocountable ≤ F) (hP : Dense P)
    {g : Space F P o → ℝ} (hg : Continuous g) (h : g hub = 0) :
    {i | ¬ ∀ x, g (arm i x) = 0}.Countable := by
  obtain ⟨B, hb⟩ := (𝓝 (0 : ℝ)).exists_antitone_basis
  have step (n : ℕ) : {i | ¬ MapsTo (g ∘ arm i) P (B n)}.Countable := by
    obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp (hb.mem n)
    have hv' := ((ho.preimage hg).2 (show hub ∈ g ⁻¹' V by rwa [mem_preimage, h])).2
    apply mem_cocountable.mp (hG (hv'.mono ?_))
    exact fun _ hi _ hy ↦ hv (hi hy)
  refine (countable_iUnion step).mono ?_
  rintro i hi
  by_contra he
  refine hi (fun x ↦ ?_)
  have hz : P ⊆ (g ∘ arm i) ⁻¹' {0} := by
    intro y hy
    by_contra hne
    obtain ⟨n, hn⟩ := hb.mem_iff.mp
      (isOpen_compl_singleton.mem_nhds (show (0 : ℝ) ≠ g (arm i y) from Ne.symm hne))
    have ht : MapsTo (g ∘ arm i) P (B n) := by
      by_contra hn'
      exact he (mem_iUnion.mpr ⟨n, hn'⟩)
    exact hn (ht hy) rfl
  exact closure_minimal hz (isClosed_singleton.preimage
    (hg.comp (continuous_arm i))) (hP x)

variable [Uncountable ι] [ConnectedSpace X] [Nontrivial X] [PerfectlyNormalSpace X] [T2Space X]

private theorem obstruction [TopologicalSpace Y] (hF : F ≤ cofinite) (hG : cocountable ≤ F)
    (hP : Dense P) (e : Space F P o → Y) (r : Y → Space F P o) (he : Continuous e)
    (hr : Continuous r) (hi : Function.LeftInverse r e)
    (ho : ∀ U, IsOpen U → hub ∉ U → IsOpen (e '' U)) :
    ¬ CozeroComplementedSpace Y := by
  intro hc
  let i := Classical.arbitrary ι
  let U := (retract i ∘ r) ⁻¹' {o}ᶜ
  have hu : IsCozero U :=
    IsCozero.preimage (isZeroSet_of_closed_perfectlyNormal
      isOpen_compl_singleton.isClosed_compl) ((continuous_retract hF i).comp hr)
  obtain ⟨V, hv, hd, h⟩ := hc.out U hu
  obtain ⟨g, hg, heq⟩ := hv
  have hg0 : g (e hub) = 0 := by
    have hm : {o}ᶜ ⊆ (g ∘ e ∘ arm i) ⁻¹' {0} := by
      intro x hx
      change e (arm i x) ∈ g ⁻¹' {0}
      rw [heq]
      exact disjoint_left.mp hd (show e (arm i x) ∈ U by
        simpa [U, hi _] using hx)
    have h' := closure_minimal hm (isClosed_singleton.preimage
      (hg.comp (he.comp (continuous_arm i)))) (dense_compl_singleton o o)
    simpa using h'
  have bad := (zeros hG hP (hg.comp he) hg0).insert i
  obtain ⟨j, hj⟩ := (ne_univ_iff_exists_notMem
    (insert i {k | ¬ ∀ x, (g ∘ e) (arm k x) = 0})).mp
    (fun eq ↦ not_countable_univ (eq ▸ bad))
  rw [mem_insert_iff, not_or, mem_ofPred_eq, not_not] at hj
  obtain ⟨x, hx⟩ := exists_ne o
  have hu' := open_arm (F := F) (P := P) (o := o) j (isOpen_compl_singleton (x := o)) (by simp)
  have hh : (hub : Space F P o) ∉ arm j '' {o}ᶜ := by
    rintro ⟨y, hy, h⟩
    rw [arm_ne j (show y ≠ o from hy)] at h
    contradiction
  obtain ⟨_, ⟨_, ⟨y, -, rfl⟩, rfl⟩, h'⟩ :=
    h.inter_open_nonempty _ (ho _ hu' hh) ⟨_, mem_image_of_mem _ (mem_image_of_mem _ hx)⟩
  rcases h' with ha | ha
  · change retract i (r (e (arm j y))) ≠ o at ha
    exact ha (by rw [hi _, retract_other (Ne.symm hj.1)])
  have hg' : e (arm j y) ∈ g ⁻¹' {0} := hj.2 y
  rw [heq] at hg'
  exact hg' ha

theorem not_cozero_tag (hF : F ≤ cofinite) (hG : cocountable ≤ F) (hP : Dense P) {s : Tag.S} :
    ¬ CozeroComplementedSpace (Tagged F P o s) :=
  obstruction hF hG hP inr retractRight WedgeAt.continuous_inr continuous_retractRight
    retractRight_inr (fun _ ↦ isOpen_image_inr_of_notMem)

theorem not_cozero (hF : F ≤ cofinite) (hG : cocountable ≤ F) (hP : Dense P) :
    ¬ CozeroComplementedSpace (Space F P o) :=
  obstruction hF hG hP id id continuous_id continuous_id (fun _ ↦ rfl)
    (fun _ h _ ↦ by simpa using h)

end TopologyByExample.IndependentProjection.Fan
