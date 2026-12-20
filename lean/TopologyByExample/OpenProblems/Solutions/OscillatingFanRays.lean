/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import all TopologyByExample.OpenProblems.Solutions.OscillatingFan
import all TopologyByExample.OpenProblems.Solutions.OscillatingFanCone
import all TopologyByExample.OpenProblems.Solutions.OscillatingFanJump
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer048
public import TopologyByExample.Theorems.MarkerRigidity

/-!
# Crowded quasicomponents in the punctured fan

Clopen sets in the puncture are constant along each positive or negative ray.
The surviving points on either ray are dense there.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.PolishBiconnectedVL
open TopologyByExample.OpenProblems.Solutions.Dijkstra
open TopologyByExample.MarkerTree

namespace TopologyByExample.OpenProblems.Solutions.OscillatingFan

noncomputable section

private theorem ray_connected (p : Cantor) : IsPreconnected (range (rayPt p)) := by
  let f (u : ℕ → ℝ) : Ambient := (u, fun i ↦ if p i then u 0 else 0)
  have hf : Continuous f := by
    refine continuous_id.prodMk (continuous_pi fun i ↦ ?_)
    cases p i <;> simp [continuous_apply, continuous_const]
  apply fanEmb.isInducing.isPreconnected_image.mp
  have he : encodeFan '' range (rayPt p) = f '' range orbit := by
    rw [← range_comp, ← range_comp]
    congr 1
    funext t
    exact Prod.ext rfl (funext (digit_ray p t))
  rw [he]
  exact height_connected.image _ hf.continuousOn

private theorem ray_avoid {C : Set ℝ} (hc : C.Countable) {p : Cantor} {t : ℝ} {U : Set Fan}
    (ho : IsOpen U) (ht : rayPt p t ∈ U) :
    ∃ s ≠ t, s ∉ C ∧ rayPt p s ∈ Base ∧ rayPt p s ∈ U := by
  let := TopologicalSpace.metrizableSpaceMetric Fan
  let x := rayPt p t
  let y := rayPt p (t + 1)
  have hne : x ≠ y := fun h ↦ (show t ≠ t + 1 by linarith) (congrArg Fan.ht h)
  obtain ⟨ε, he, hs⟩ := Metric.isOpen_iff.mp ho x ht
  by_contra! hn
  refine not_countable_Ioo (lt_min he (dist_pos.mpr hne))
    (((((bad_countable p).insert 0).union hc).image (fun s ↦ dist x (rayPt p s))).mono ?_)
  intro u hu
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp hu.2
  have hi := isPreconnected_iff_ordConnected.mp
    ((ray_connected p).image (dist x) (continuous_const.dist continuous_id).continuousOn)
  obtain ⟨_, ⟨s, rfl⟩, heq⟩ := hi.out (mem_image_of_mem _ (mem_range_self t))
    (mem_image_of_mem _ (mem_range_self (t + 1))) (show u ∈ Icc (dist x x) (dist x y) by
      rw [dist_self]
      exact ⟨hu.1.le, h₂.le⟩)
  refine ⟨s, ?_, heq⟩
  by_cases hC : s ∈ C
  · exact Or.inr hC
  left
  by_cases hz : s = 0
  · exact Or.inl hz
  have hst : s ≠ t := by
    rintro rfl
    exact hu.1.ne ((dist_self x).symm.trans heq)
  exact Or.inr fun h ↦ hn s hst hC (base_of_safe p h hz) (hs (by
    rw [Metric.mem_ball, dist_comm, heq]
    exact h₁))

private theorem ray_near {p : Cantor} {t : ℝ} {U : Set Fan}
    (ho : IsOpen U) (ht : rayPt p t ∈ U) :
    ∃ s ≠ t, rayPt p s ∈ Base ∧ rayPt p s ∈ U := by
  obtain ⟨s, hs, -, h⟩ := ray_avoid countable_empty ho ht
  exact ⟨s, hs, h⟩

private def origin : Keep := ⟨vertex, vertex_in⟩

private abbrev Z := ({origin}ᶜ : Set Keep)

private def inj (x : Z) : Fan := x.val.val

private theorem inj_emb : IsEmbedding inj :=
  IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal

private theorem inj_range : range inj = Base := by
  ext x
  refine ⟨?_, fun ⟨h, hn⟩ ↦ ⟨⟨⟨x, h⟩, fun he ↦ hn (congrArg Subtype.val he)⟩, rfl⟩⟩
  rintro ⟨x, rfl⟩
  exact ⟨x.val.property, fun h ↦ x.property (Subtype.ext h)⟩

private theorem open_lift {S : Set Z} (hs : IsOpen S) :
    ∃ U : Set Fan, IsOpen U ∧ inj ⁻¹' U = S :=
  inj_emb.isInducing.isOpen_iff.mp hs

/-- Every point is an accumulation point of its own quasicomponent. -/
@[expose] public def CrowdedQuasicomponents (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (O : Set X), IsOpen O → x ∈ O → ∃ y ≠ x, y ∈ O ∧ y ∈ qclass x

private theorem crowded_avoid {C : Set ℝ} (hc : C.Countable) (x : Z) (O : Set Z)
    (ho : IsOpen O) (hx : x ∈ O) :
    ∃ y ≠ x, (inj y).ht ∉ C ∧ y ∈ O ∧ y ∈ qclass x := by
  obtain ⟨U, hu, rfl⟩ := open_lift ho
  let p := (inj x).label
  let t := (inj x).ht
  have ht : rayPt p t = inj x := rayPt_eq _
  have hn : t ≠ 0 := by
    intro h
    apply x.property
    apply Subtype.ext
    change inj x = vertex
    rw [← ht, h, vertex_eq]
  let A := if t > 0 then Ioi (0 : ℝ) else Iio 0
  have ha : IsOpen A := by unfold A; split <;> [exact isOpen_Ioi; exact isOpen_Iio]
  have hat : t ∈ A := by unfold A; split <;> simp only [mem_Ioi, mem_Iio] <;> grind only
  obtain ⟨s, hs, hsC, hb, hu', hs'⟩ := ray_avoid hc (hu.inter (ha.preimage cont_height))
    (p := p) (t := t) ⟨by rwa [ht], hat⟩
  rw [← inj_range] at hb
  obtain ⟨y, hy⟩ := hb
  refine ⟨y, fun h ↦ hs (congrArg Fan.ht (hy.symm.trans (congrArg inj h))),
    by rw [hy]; exact hsC, show inj y ∈ U by rwa [hy], ?_⟩
  intro S hc hxS
  by_contra hnS
  obtain ⟨B, hb, he⟩ := open_lift hc.isOpen
  obtain ⟨C, hc, hf⟩ := open_lift hc.isClosed.isOpen_compl
  have hd : Disjoint B C := by
    rw [disjoint_iff_inter_eq_empty]
    apply not_nonempty_iff_eq_empty.mp
    rintro ⟨a, ha⟩
    obtain ⟨r, -, hr, hr'⟩ := ray_near (hb.inter hc) (p := a.label) (t := a.ht)
      (by rwa [rayPt_eq])
    rw [← inj_range] at hr
    obtain ⟨b, hbr⟩ := hr
    have hm : b ∈ inj ⁻¹' B ∩ inj ⁻¹' C := by rw [← preimage_inter, mem_preimage, hbr]; exact hr'
    rw [he, hf] at hm
    exact hm.2 hm.1
  refine no_mix hb hc hd ?_ (q := p) (x := t) (y := s) ?_ ?_ (Or.inl ?_)
  · rw [← inj_range]
    rintro _ ⟨z, rfl⟩
    change z ∈ inj ⁻¹' (B ∪ C)
    rw [preimage_union, he, hf, union_compl_self]
    trivial
  · rw [ht]
    exact show x ∈ inj ⁻¹' B by rwa [he]
  · rw [← hy]
    exact show y ∈ inj ⁻¹' C by rwa [hf]
  · change s ∈ A at hs'
    unfold A at hat hs'
    by_cases ht0 : t > 0 <;> simp only [ht0, ↓reduceIte, mem_Ioi, mem_Iio] at hat hs' <;>
      rw [mem_uIcc] <;> grind only

private theorem crowded_q (x : Z) (O : Set Z) (ho : IsOpen O) (hx : x ∈ O) :
    ∃ y ≠ x, y ∈ O ∧ y ∈ qclass x := by
  obtain ⟨y, hy, -, h⟩ := crowded_avoid countable_empty x O ho hx
  exact ⟨y, hy, h⟩

end

end TopologyByExample.OpenProblems.Solutions.OscillatingFan
