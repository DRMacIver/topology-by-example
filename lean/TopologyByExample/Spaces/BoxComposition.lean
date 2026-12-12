/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoxRealPower
public import TopologyByExample.Theorems.ClopenComposition
public import TopologyByExample.Theorems.EngelkingIntegration

/-!
# Composition on the homeomorphism group of the real box power

A compact subset meets only finitely many eventual-equality classes. An arbitrarily small
translation can therefore move zero to a class missed by the compact set. A second
homeomorphism fixes the compact set and changes the zeroth coordinate on a clopen
neighbourhood of that class. Their composition witnesses discontinuity at the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.BoxRealPower

/-- A compact set of box sequences meets only finitely many eventual-equality classes. -/
theorem finite_image_toNabla {K : Set Space} (hK : IsCompact K) : (toNabla '' K).Finite := by
  have : PSpace Nabla := by
    refine ⟨fun s hs ↦ ?_⟩
    obtain ⟨U, hU, rfl⟩ := hs.eq_iInter_nat
    exact nabla_isOpen_iInter _ hU
  exact anticompactSpace_of_pSpace_of_t1Space.finite_of_isCompact _
    (hK.image isQuotientMap_toNabla.continuous)

private theorem escape {K W : Set Space} (hK : IsCompact K) (hW : IsOpen W) (hw : W.Nonempty) :
    ∃ y ∈ W, toNabla y ∉ toNabla '' K := by
  obtain ⟨b, hb⟩ := exists_block hW hw
  choose rep hrep using isQuotientMap_toNabla.surjective
  have hf := finite_image_toNabla hK
  choose v hv havoid using fun n ↦ (Ioo_infinite (b.lt n)).exists_notMem_finite
    (hf.image fun q ↦ (rep q).coord n)
  let y : Space := ⟨v⟩
  refine ⟨y, hb (b.open_subset_closed hv), fun hy ↦ ?_⟩
  have he : EventuallyEqual (rep (toNabla y)) y := Quotient.exact (hrep (toNabla y))
  obtain ⟨n, hn⟩ := he
  exact havoid n ⟨_, hy, hn n le_rfl⟩

private theorem shift {K : Set Space} (hK : IsCompact K) {y : Space}
    (hy : toNabla y ∉ toNabla '' K) :
    ∃ g : Space ≃ₜ Space, (∀ x ∈ K, g x = x) ∧ (g y).coord 0 = 2 := by
  obtain ⟨C, hc, hyC, sub⟩ := nabla_exists_isClopen_mem
    (finite_image_toNabla hK).isClosed.isOpen_compl hy
  let d := coordinateLine 0 0 (2 - y.coord 0)
  let v := C.indicator (fun _ ↦ d)
  have hv : Continuous v := hc.continuous_indicator continuous_const
  have hzero (q : Nabla) (n : ℕ) (hn : 1 ≤ n) : (v q).coord n = 0 := by
    by_cases h : q ∈ C
    · simp [v, h, d, coordinateLine, Function.update_of_ne (Nat.ne_of_gt hn)]
      rfl
    · rw [show v q = 0 from indicator_of_notMem h _]
      rfl
  have hadd (x : Space) : toNabla (x + v (toNabla x)) = toNabla x := by
    apply Quotient.sound
    refine ⟨1, fun n hn ↦ ?_⟩
    change x.coord n + (v (toNabla x)).coord n = x.coord n
    rw [hzero _ n hn, add_zero]
  have hsub (x : Space) : toNabla (x + -v (toNabla x)) = toNabla x := by
    apply Quotient.sound
    refine ⟨1, fun n hn ↦ ?_⟩
    change x.coord n + -(v (toNabla x)).coord n = x.coord n
    rw [hzero _ n hn, neg_zero, add_zero]
  let g : Space ≃ₜ Space :=
    { toFun := fun x ↦ x + v (toNabla x)
      invFun := fun x ↦ x + -v (toNabla x)
      left_inv := fun x ↦ by dsimp; rw [hadd, add_neg_cancel_right]
      right_inv := fun x ↦ by dsimp; rw [hsub, neg_add_cancel_right]
      continuous_toFun := continuous_id.add (hv.comp isQuotientMap_toNabla.continuous)
      continuous_invFun := continuous_id.add (hv.comp isQuotientMap_toNabla.continuous).neg }
  refine ⟨g, fun x hx ↦ ?_, ?_⟩
  · have h : toNabla x ∉ C := fun hc ↦ sub hc ⟨x, hx, rfl⟩
    change x + v (toNabla x) = x
    rw [show v (toNabla x) = 0 from indicator_of_notMem h _, add_zero]
  · change y.coord 0 + (v (toNabla y)).coord 0 = 2
    simp [v, hyC, d, coordinateLine]

/-- The compact-open homeomorphism group of the countable box power of the real line
does not have continuous composition. -/
theorem not_continuous_comp :
    let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
    ¬Continuous (fun p : (Space ≃ₜ Space) × (Space ≃ₜ Space) ↦ p.1.trans p.2) := by
  intro t h
  have : T2Space Space := T2Space.of_injective_continuous
    (fun _ _ he ↦ Space.ext he) continuous_toProduct
  let U := (fun x : Space ↦ x.coord 0) ⁻¹' Iio (1 : ℝ)
  have hu : IsOpen U := isOpen_Iio.preimage (continuous_coord 0)
  have hz : (0 : Space) ∈ U := show (0 : ℝ) < 1 from zero_lt_one
  let B := Homeomorph.toContinuousMap ⁻¹' {f : C(Space, Space) | MapsTo f {0} U}
  have ho : IsOpen B :=
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hu).preimage continuous_induced_dom
  have hc := ho.preimage h
  rw [isOpen_prod_iff] at hc
  obtain ⟨A, D, hA, hD, ha, hd, sub⟩ :=
    hc (Homeomorph.refl Space) (Homeomorph.refl Space) (by simp [B, MapsTo, hz])
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp hD
  rw [← he] at hd
  obtain ⟨K, V, hK, _, _, test⟩ := HomeoGroups.compactOpenControl 0 hs hd
  have ht : Continuous (fun y : Space ↦ Homeomorph.addLeft y) := by
    rw [continuous_induced_rng]
    exact ContinuousMap.continuous_of_continuous_uncurry _ continuous_box_add
  have hi : Homeomorph.addLeft (0 : Space) = Homeomorph.refl Space := by ext; simp
  have hmem : Homeomorph.addLeft (0 : Space) ∈ A := hi.symm ▸ ha
  obtain ⟨y, hy, hyK⟩ := escape hK (hA.preimage ht) ⟨0, hmem⟩
  obtain ⟨g, hg, hgy⟩ := shift hK hyK
  have hgD : g ∈ D := by
    rw [← he]
    exact test g fun x hx ↦ .inl (hg x hx)
  have hfg : ((Homeomorph.addLeft y).trans g).toContinuousMap ∈
      {f : C(Space, Space) | MapsTo f {0} U} :=
    sub (show (Homeomorph.addLeft y, g) ∈ A ×ˢ D from ⟨hy, hgD⟩)
  have hlt : (g (y + 0)).coord 0 < 1 := hfg (mem_singleton _)
  rw [add_zero, hgy] at hlt
  norm_num at hlt

/-- The box power fails the compact-open group property. -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup Space :=
  fun h ↦ not_continuous_comp h.continuous_comp

end TopologyByExample.BoxRealPower
