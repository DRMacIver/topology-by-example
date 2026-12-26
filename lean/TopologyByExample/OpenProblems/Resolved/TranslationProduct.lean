/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.OpenProblems.Solutions.PeriodicBooleanGroup
import TopologyByExample.Spaces.VanMill.Main
import TopologyByExample.Theorems.TinyBundle062
import Mathlib.GroupTheory.Perm.ViaEmbedding

/-!
# A product of two groups with periodic homeomorphisms

Multiply van Mill's connected Boolean group, whose homeomorphisms are translations, by a totally
separated group with periodic homeomorphisms in which countable dense sets are matched. A
homeomorphism of the product permutes the connected fibres by a homeomorphism of the second factor
and acts on each fibre as a translation, so it is periodic. It cannot move two points of one fibre
to two different fibres. The second factor is not separable: if `D` is a countable dense set and
`d ∈ D`, a homeomorphism taking `D` onto the smaller dense set `D \ {d}` has infinite order. So
matching of countable dense sets holds vacuously in the product.

The connected factor is due to J. van Mill, *A topological group having no homeomorphisms other
than translations*, Trans. Amer. Math. Soc. 280 (1983), 491–498.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster. The application to TBE-OP-11651 was written by Codex
(OpenAI's GPT-6 model) working under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.TranslationProduct

/-- A space with periodic homeomorphisms in which countable dense sets are matched is not
separable, unless it is finite or has isolated points. -/
private theorem not_separable {Z : Type} [TopologicalSpace Z] [T1Space Z]
    [TorsionHomeomorphismGroup Z] [CountableDenseHomogeneousSpace Z]
    (hcrowd : ∀ z : Z, ¬ IsOpen ({z} : Set Z)) [Nonempty Z] : ¬ SeparableSpace Z := by
  rintro ⟨D, hDc, hD⟩
  obtain ⟨d, hd⟩ := hD.nonempty
  have : ∀ z : Z, (𝓝[≠] z).NeBot := fun z ↦ by
    rw [Filter.neBot_iff]
    exact fun h ↦ hcrowd z ((isOpen_singleton_iff_punctured_nhds z).2 h)
  have hD' : Dense (D \ {d}) := hD.sdiff_singleton d
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out D (D \ {d}) hDc hD
    (hDc.mono sdiff_subset) hD'
  obtain ⟨n, hn, hper⟩ := TorsionHomeomorphismGroup.out h
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  have hmaps : MapsTo h D D := fun x hx ↦ (hh ▸ mem_image_of_mem h hx : h x ∈ D \ {d}).1
  have h1 : h ((h : Z → Z)^[m] d) ∈ D \ {d} := hh ▸ mem_image_of_mem h (hmaps.iterate m hd)
  rw [← iterate_succ_apply' (h : Z → Z), hper] at h1
  exact h1.2 rfl

/-- An infinite discrete space has a homeomorphism of infinite order. -/
private theorem crowded {Z : Type} [TopologicalSpace Z] [TorsionHomeomorphismGroup Z]
    [HomogeneousSpace Z] [Infinite Z] (z : Z) : ¬ IsOpen ({z} : Set Z) := by
  intro hz
  have hdisc : DiscreteTopology Z := by
    refine discreteTopology_iff_isOpen_singleton.2 fun y ↦ ?_
    obtain ⟨h, hh⟩ := HomogeneousSpace.out z y
    have := h.isOpenMap _ hz
    rwa [image_singleton, hh] at this
  let i : ℤ ↪ Z := (Classical.choice (inferInstance : Nonempty (ℤ ≃ ℕ))).toEmbedding.trans
    (Infinite.natEmbedding Z)
  let σ : Equiv.Perm ℤ := Equiv.addRight 1
  let e : Equiv.Perm Z := σ.viaEmbedding i
  have he : ∀ k : ℤ, e (i k) = i (k + 1) := fun k ↦ Equiv.Perm.viaEmbedding_apply σ i k
  let h : Z ≃ₜ Z := ⟨e, continuous_of_discreteTopology, continuous_of_discreteTopology⟩
  obtain ⟨n, hn, hper⟩ := TorsionHomeomorphismGroup.out h
  have hiter : ∀ m : ℕ, (h : Z → Z)^[m] (i 0) = i m := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [iterate_succ_apply', ih]
      exact (he m).trans (by push_cast; rfl)
  have h1 := hiter n
  rw [hper] at h1
  have h2 : (0 : ℤ) = n := i.injective h1
  omega

private abbrev V := VanMill.Carrier

private theorem totallySeparated {Z : Type} [TopologicalSpace Z] [StronglyTwoHomogeneousSpace Z]
    (hZ : ¬ PreconnectedSpace Z) : TotallySeparatedSpace Z := by
  rw [preconnectedSpace_iff_clopen] at hZ
  push Not at hZ
  obtain ⟨U, hU, h0, h1⟩ := hZ
  obtain ⟨a, ha⟩ := h0
  obtain ⟨b, hb⟩ := (ne_univ_iff_exists_notMem U).1 h1
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  obtain ⟨h, hx, hy⟩ := StronglyTwoHomogeneousSpace.out x y a b hxy (by rintro rfl; exact hb ha)
  exact ⟨h ⁻¹' U, hU.preimage h.continuous, by simpa [hx], by simpa [hy]⟩

section Product

variable {Z : Type} [TopologicalSpace Z] [TotallySeparatedSpace Z]

/-- The second coordinate of the image depends only on the second coordinate. -/
private theorem snd_eq (h : V × Z ≃ₜ V × Z) (v v' : V) (z : Z) : (h (v, z)).2 = (h (v', z)).2 := by
  have hc : Continuous fun v : V ↦ (h (v, z)).2 := by fun_prop
  exact (isPreconnected_univ.image _ hc.continuousOn).subsingleton
    ⟨v, trivial, rfl⟩ ⟨v', trivial, rfl⟩

/-- The action on the second factor. -/
private noncomputable def base (h : V × Z ≃ₜ V × Z) : Z ≃ₜ Z where
  toFun z := (h (0, z)).2
  invFun z := (h.symm (0, z)).2
  left_inv z := by
    have h1 : h (0, z) = ((h (0, z)).1, (h (0, z)).2) := rfl
    change (h.symm (0, (h (0, z)).2)).2 = z
    rw [snd_eq h.symm 0 (h (0, z)).1, ← h1, h.symm_apply_apply]
  right_inv z := by
    have h1 : h.symm (0, z) = ((h.symm (0, z)).1, (h.symm (0, z)).2) := rfl
    change (h (0, (h.symm (0, z)).2)).2 = z
    rw [snd_eq h 0 (h.symm (0, z)).1, ← h1, h.apply_symm_apply]
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

private theorem exists_shift (h : V × Z ≃ₜ V × Z) (z : Z) :
    ∃ a : V, ∀ v, h (v, z) = (v + a, base h z) := by
  have h2 : ∀ v, (h (v, z)).2 = base h z := fun v ↦ snd_eq h v 0 z
  have h3 : ∀ v, (h.symm (v, base h z)).2 = z := fun v ↦
    (snd_eq h.symm v 0 _).trans ((base h).symm_apply_apply z)
  let e : V ≃ₜ V :=
    { toFun := fun v ↦ (h (v, z)).1
      invFun := fun v ↦ (h.symm (v, base h z)).1
      left_inv := fun v ↦ by
        change (h.symm ((h (v, z)).1, base h z)).1 = v
        rw [← h2 v, Prod.mk.eta, h.symm_apply_apply]
      right_inv := fun v ↦ by
        change (h ((h.symm (v, base h z)).1, z)).1 = v
        have h4 : ((h.symm (v, base h z)).1, z) = h.symm (v, base h z) :=
          Prod.ext rfl (h3 v).symm
        rw [h4, h.apply_symm_apply]
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  obtain ⟨a, ha⟩ := VanMill.translations e
  exact ⟨a, fun v ↦ Prod.ext (ha v) (h2 v)⟩

private theorem torsion [TorsionHomeomorphismGroup Z] : TorsionHomeomorphismGroup (V × Z) := by
  refine ⟨fun h ↦ ?_⟩
  choose a ha using exists_shift h
  obtain ⟨n, hn, hper⟩ := TorsionHomeomorphismGroup.out (base h)
  have hiter : ∀ (m : ℕ) (z : Z), ∃ b : V, ∀ v,
      (h : V × Z → V × Z)^[m] (v, z) = (v + b, (base h : Z → Z)^[m] z) := by
    intro m
    induction m with
    | zero => exact fun z ↦ ⟨0, fun v ↦ by simp⟩
    | succ m ih =>
      intro z
      obtain ⟨b, hb⟩ := ih z
      refine ⟨b + a ((base h : Z → Z)^[m] z), fun v ↦ ?_⟩
      rw [iterate_succ_apply', hb, ha, iterate_succ_apply', add_assoc]
  refine ⟨n + n, by omega, funext fun ⟨v, z⟩ ↦ ?_⟩
  obtain ⟨b, hb⟩ := hiter n z
  rw [iterate_add_apply, hb, hper, id, hb, hper, id, add_assoc, VanMill.boolean b, add_zero]
  rfl

private theorem not_strongly [Nontrivial Z] : ¬ StronglyTwoHomogeneousSpace (V × Z) := by
  intro hs
  obtain ⟨v, v', hv⟩ := exists_pair_ne V
  obtain ⟨z, z', hz⟩ := exists_pair_ne Z
  obtain ⟨h, h1, h2⟩ := hs.out (v, z) (v', z) (v, z) (v, z')
    (fun he ↦ hv (congrArg Prod.fst he)) (fun he ↦ hz (congrArg Prod.snd he))
  have h3 := snd_eq h v v' z
  rw [h1, h2] at h3
  exact hz h3

end Product

/-- **TBE-OP-11656.** There is a T₀ topological group in which countable dense sets are matched
and all homeomorphisms are periodic, and which is not strongly 2-homogeneous. -/
public theorem op11656 : FrontierMined.HomeomorphismObstructionRowMUA11656 := by
  obtain ⟨Z, t, h2, htor, hcomp, hT2, hconn, -, -, -, -, -, hcdh, hgrp⟩ :=
    Solutions.PeriodicBooleanGroup.op6293
  have hsep := totallySeparated hconn
  have hhom : HomogeneousSpace Z := ⟨fun x y ↦ by
    by_cases hxy : x = y
    · exact ⟨Homeomorph.refl Z, hxy⟩
    · obtain ⟨h, h1, _⟩ := h2.out x y y x hxy (Ne.symm hxy)
      exact ⟨h, h1⟩⟩
  have hinf : Infinite Z := by
    by_contra hf
    rw [not_infinite_iff_finite] at hf
    exact hcomp inferInstance
  have hns : ¬ SeparableSpace (V × Z) := fun hs ↦ not_separable (Z := Z) crowded
    ((Prod.snd_surjective (α := V) (β := Z)).denseRange.separableSpace continuous_snd)
  refine ⟨V × Z, inferInstance, inferInstance, torsion, not_strongly,
    ⟨fun D _ hDc hD _ _ ↦ (hns ⟨D, hDc, hD⟩).elim⟩, ?_⟩
  obtain ⟨g₁, h₁⟩ := (inferInstance : AdmitsTopologicalGroupStructure V).out
  obtain ⟨g₂, h₂⟩ := hgrp.out
  exact ⟨⟨inferInstance, inferInstance⟩⟩

/-- **TBE-OP-11651.** The same product as in TBE-OP-11656 has discontinuous compact-open
group operations. Otherwise continuity would descend to the totally separated factor. -/
public theorem op11651 : FrontierMined.HomeomorphismObstructionRowMUA11651 := by
  obtain ⟨Z, t, htwo, htor, _, ht, hconn, _, _, hbad, _, _, _, hgrp⟩ :=
    Solutions.PeriodicBooleanGroup.op6293
  have hsep := totallySeparated hconn
  have : Nontrivial Z := by
    by_contra! h
    exact hconn inferInstance
  refine ⟨V × Z, inferInstance, inferInstance, torsion, fun _ ↦
    hbad (HomeoGroups.prod_compactOpenHomeoGroup_right (X := V)), not_strongly, ?_⟩
  obtain ⟨g₁, h₁⟩ := (inferInstance : AdmitsTopologicalGroupStructure V).out
  obtain ⟨g₂, h₂⟩ := hgrp.out
  exact ⟨⟨inferInstance, inferInstance⟩⟩

end TopologyByExample.OpenProblems.Resolved.TranslationProduct
