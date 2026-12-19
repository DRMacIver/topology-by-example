/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle060
import Mathlib.Topology.Algebra.Group.Basic

/-!
# Products with a hyperconnected uniquely homogeneous factor

A homeomorphism permutes the copies of the hyperconnected factor. The
action on each copy varies continuously in the compact-open topology,
which is discrete for Noetherian T₁ uniquely homogeneous spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups.HyperconnectedProduct

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [PreirreducibleSpace X] [T2Space Y]

private theorem snd_eq (e : X × Y ≃ₜ X × Y) (x u : X) (y : Y) :
    (e (x, y)).2 = (e (u, y)).2 := by
  have h : Continuous (fun a : X ↦ (e (a, y)).2) :=
    continuous_snd.comp (e.continuous.comp (continuous_id.prodMk continuous_const))
  exact (isPreirreducible_iff_subsingleton.mp
    (PreirreducibleSpace.isPreirreducible_univ.image _ h.continuousOn))
    (mem_image_of_mem _ (mem_univ x)) (mem_image_of_mem _ (mem_univ u))

private def second (e : X × Y ≃ₜ X × Y) (a : X) : Y ≃ₜ Y where
  toFun y := (e (a, y)).2
  invFun y := (e.symm (a, y)).2
  left_inv y := by dsimp only; rw [snd_eq e.symm a (e (a, y)).1, Prod.mk.eta, e.symm_apply_apply]
  right_inv y := by dsimp only; rw [snd_eq e a (e.symm (a, y)).1, Prod.mk.eta, e.apply_symm_apply]
  continuous_toFun :=
    continuous_snd.comp (e.continuous.comp (continuous_const.prodMk continuous_id))
  continuous_invFun :=
    continuous_snd.comp (e.symm.continuous.comp (continuous_const.prodMk continuous_id))

private def first (e : X × Y ≃ₜ X × Y) (a : X) (y : Y) : X ≃ₜ X where
  toFun x := (e (x, y)).1
  invFun x := (e.symm (x, (e (a, y)).2)).1
  left_inv x := by dsimp only; rw [snd_eq e a x, Prod.mk.eta, e.symm_apply_apply]
  right_inv x := by
    have h : (e.symm (x, (e (a, y)).2)).2 = y := by
      rw [snd_eq e.symm x (e (a, y)).1, Prod.mk.eta, e.symm_apply_apply]
    dsimp only
    nth_rw 2 [← h]
    rw [Prod.mk.eta, e.apply_symm_apply]
  continuous_toFun :=
    continuous_fst.comp (e.continuous.comp (continuous_id.prodMk continuous_const))
  continuous_invFun :=
    continuous_fst.comp (e.symm.continuous.comp (continuous_id.prodMk continuous_const))

variable [Nonempty X] [Nonempty Y] [T1Space X] [NoetherianSpace X] [UniquelyHomogeneousSpace X]
  [PreconnectedSpace Y]

/-- Every homeomorphism of this product acts separately on the two coordinates. -/
theorem splits (e : X × Y ≃ₜ X × Y) :
    ∃ (f : X ≃ₜ X) (g : Y ≃ₜ Y), e = f.prodCongr g := by
  obtain ⟨a⟩ := ‹Nonempty X›
  obtain ⟨b⟩ := ‹Nonempty Y›
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have : DiscreteTopology (X ≃ₜ X) := discreteHomeo_of_noetherian_unique
  have hc : Continuous (first e a) := by
    apply continuous_induced_rng.mpr
    apply ContinuousMap.continuous_of_continuous_uncurry
    exact continuous_fst.comp (e.continuous.comp continuous_swap)
  refine ⟨first e a b, second e a, Homeomorph.ext ?_⟩
  rintro ⟨x, y⟩
  exact Prod.ext (congrArg (fun f : X ≃ₜ X ↦ f x)
    (hc.isConst_of_preconnectedSpace y b)) (snd_eq e x a y)

/-- Matching dense sets after taking their products with a common countable
dense set in the second factor gives a match in the first factor. -/
theorem cdh [SeparableSpace Y] [CountableDenseHomogeneousSpace (X × Y)] :
    CountableDenseHomogeneousSpace X := by
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense Y
  obtain ⟨y, hy⟩ := hdense.nonempty
  refine ⟨fun A B ha hda hb hdb ↦ ?_⟩
  obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out _ _ (ha.prod hd) (hda.prod hdense)
    (hb.prod hd) (hdb.prod hdense)
  obtain ⟨f, g, rfl⟩ := splits e
  refine ⟨f, Set.ext fun x ↦ ?_⟩
  constructor
  · rintro ⟨u, hu, rfl⟩
    have hm : (f.prodCongr g) (u, y) ∈ B ×ˢ D :=
      he ▸ mem_image_of_mem _ (show (u, y) ∈ A ×ˢ D from ⟨hu, hy⟩)
    exact hm.1
  · intro hx
    obtain ⟨p, hp, heq⟩ := show (x, y) ∈ (f.prodCongr g) '' (A ×ˢ D) by
      rw [he]
      exact ⟨hx, hy⟩
    exact ⟨p.1, hp.1, congrArg Prod.fst heq⟩

variable [UniquelyHomogeneousSpace Y]

/-- The actions on the factors are both sharply transitive and every
homeomorphism acts separately in the two coordinates. -/
theorem uniquelyHomogeneous : UniquelyHomogeneousSpace (X × Y) := by
  refine ⟨fun p q ↦ ?_⟩
  obtain ⟨f, hf, uf⟩ := UniquelyHomogeneousSpace.out p.1 q.1
  obtain ⟨g, hg, ug⟩ := UniquelyHomogeneousSpace.out p.2 q.2
  refine ⟨f.prodCongr g, Prod.ext hf hg, fun e he ↦ ?_⟩
  obtain ⟨u, v, rfl⟩ := splits e
  rw [uf u (congrArg Prod.fst he), ug v (congrArg Prod.snd he)]

/-- If the Hausdorff factor carries a compatible group structure, the
compact-open homeomorphism group of the product is a topological group. -/
theorem compactOpen [AdmitsTopologicalGroupStructure Y] :
    CompactOpenHomeoGroup (X × Y) := by
  obtain ⟨gY, hY⟩ := AdmitsTopologicalGroupStructure.out (X := Y)
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
  have : DiscreteTopology (X ≃ₜ X) := discreteHomeo_of_noetherian_unique
  obtain ⟨a⟩ := ‹Nonempty X›
  let H := X × Y ≃ₜ X × Y
  choose f g he using (splits (X := X) (Y := Y))
  let t (e : H) := (e (a, 1)).2
  have ht : Continuous t :=
    continuous_snd.comp ((continuous_eval_const (a, (1 : Y)) (F := C(X × Y, X × Y))).comp
      (show Continuous (Homeomorph.toContinuousMap : H → C(X × Y, X × Y)) from
        continuous_induced_dom))
  let i : C(X, X × Y) := ⟨fun x ↦ (x, 1), continuous_id.prodMk continuous_const⟩
  let p : C(X × Y, X) := ⟨Prod.fst, continuous_fst⟩
  have hf : Continuous f := by
    apply continuous_induced_rng.mpr
    have hc : Continuous (fun e : H ↦ p.comp (e.toContinuousMap.comp i)) :=
      (ContinuousMap.continuous_postcomp p).comp
        ((ContinuousMap.continuous_precomp i).comp continuous_induced_dom)
    refine hc.congr (fun e ↦ ContinuousMap.ext fun x ↦ ?_)
    exact congrArg (fun u : H ↦ (u (x, 1)).1) (he e)
  let act (z : (X ≃ₜ X) × Y) := z.1.prodCongr (Homeomorph.mulLeft z.2)
  have ha : Continuous act := by
    apply continuous_induced_rng.mpr
    apply ContinuousMap.continuous_of_continuous_uncurry
    have h : Continuous (fun z : (X ≃ₜ X) × X ↦ z.1 z.2) :=
      continuous_prod_of_discrete_left.mpr fun k ↦ k.continuous
    exact (h.comp ((continuous_fst.comp continuous_fst).prodMk
      (continuous_fst.comp continuous_snd))).prodMk
        ((continuous_snd.comp continuous_fst).mul (continuous_snd.comp continuous_snd))
  have eq (e : H) : e = act (f e, t e) := by
    have ht' : g e 1 = t e := congrArg (fun u : H ↦ (u (a, 1)).2) (he e).symm
    have hg : g e = Homeomorph.mulLeft (t e) :=
      (UniquelyHomogeneousSpace.out 1 (t e)).unique ht' (mul_one _)
    exact (he e).trans (congrArg (Homeomorph.prodCongr (f e)) hg)
  have hc : Continuous (fun u : (X ≃ₜ X) × (X ≃ₜ X) ↦ u.1.trans u.2) :=
    continuous_of_discreteTopology
  have hi : Continuous (fun u : X ≃ₜ X ↦ u.symm) := continuous_of_discreteTopology
  constructor
  · change Continuous (fun u : H × H ↦ u.1.trans u.2)
    refine (ha.comp ((hc.comp ((hf.comp continuous_fst).prodMk
      (hf.comp continuous_snd))).prodMk ((ht.comp continuous_snd).mul
        (ht.comp continuous_fst)))).congr ?_
    rintro ⟨u, v⟩
    change act ((f u).trans (f v), t v * t u) = u.trans v
    conv_rhs => rw [eq u, eq v]
    exact Homeomorph.ext fun z ↦ Prod.ext rfl (mul_assoc _ _ _)
  · change Continuous (fun e : H ↦ e.symm)
    refine (ha.comp ((hi.comp hf).prodMk ht.inv)).congr ?_
    intro e
    change act ((f e).symm, (t e)⁻¹) = e.symm
    conv_rhs => rw [eq e]
    exact Homeomorph.ext fun z ↦ rfl

end TopologyByExample.HomeoGroups.HyperconnectedProduct
