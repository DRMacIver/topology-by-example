/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.MarkedRays.Rays
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.FiniteHomotopyExamples
import all TopologyByExample.Slices.FiniteT0.BundlePart04
import all TopologyByExample.Slices.FiniteT0.BundlePart03
import TopologyByExample.Theorems.SparseTwin012
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Rays over a finite model of the projective plane

The comparison from the order complex factors through the rays, so the
torsion in its fundamental group survives there. Rational cuts on the rays
separate connected sets after a countable deletion.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Metric
open Topology.IsUpperSet
noncomputable section

namespace TopologyByExample.Rays

variable {ι : Type} [PartialOrder ι]

private theorem closed_cut (i : ι) (s : Set ℝ) (hs : IsClosed s)
    {a : ℝ} (ha : 0 < a) (hl : ∀ r ∈ s, a ≤ r) :
    IsClosed {y : Y ι | y.tag = i ∧ y.ht.val ∈ s} := by
  apply isOpen_compl_iff.mp
  constructor
  · intro j
    by_cases h : j = i
    · subst j
      simpa [Set.preimage, Set.compl_ofPred] using
        (hs.preimage (continuous_subtypeVal (p := (· ∈ Ioi (0 : ℝ))))).isOpen_compl
    simp [Set.preimage, h]
  exact fun _ _ _ _ ↦ ⟨a, ha, fun r hr h ↦ hr.not_ge (hl _ h.2)⟩

/-- Distinct points on the rays are topologically distinguishable in either direction. -/
public theorem t1 : T1Space (Y ι) := by
  constructor
  intro x
  convert closed_cut x.tag {x.ht.val} isClosed_singleton x.ht.property
    (fun _ he ↦ le_of_eq (Eq.symm he)) using 1
  ext y
  exact ⟨fun h ↦ by rw [show y = x from h]; exact ⟨rfl, rfl⟩,
    fun h ↦ Y.ext h.1 (Subtype.ext h.2)⟩

private theorem open_cut (i : ι) (r : ℝ) :
    IsOpen {y : Y ι | i < y.tag ∨ i = y.tag ∧ r < y.ht.val} := by
  constructor
  · intro j
    by_cases h : i = j
    · subst j
      simpa [Set.preimage] using
        (isOpen_lt (continuous_const (y := r))
          (continuous_subtypeVal (p := (· ∈ Ioi (0 : ℝ)))))
    by_cases h' : i < j <;> simp [Set.preimage, h, h']
  intro y hy j hj
  exact ⟨1, zero_lt_one, fun _ _ ↦ Or.inl ((hy.elim le_of_lt fun h ↦ h.1.le).trans_lt hj)⟩


/-- Missing a dense set of heights on each ray forces a connected subset to be trivial. -/
public theorem sparse [Finite ι] (S : Set (Y ι)) (hcon : IsPreconnected S)
    (gap : ∀ i : ι, ∀ l r : ℝ, 0 ≤ l → l < r →
      ∃ q : ℝ, l < q ∧ q < r ∧ ∀ v ∈ S, v.tag = i → v.ht.val ≠ q) : S.Subsingleton := by
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact subsingleton_empty
  obtain ⟨i, ⟨x, hx, rfl⟩, hmax⟩ :=
    (Y.tag '' S).toFinite.exists_maximal (hn.image Y.tag)
  have aux (q : ℝ) (hq : 0 < q)
      (hnq : ∀ v ∈ S, v.tag = x.tag → v.ht.val ≠ q)
      (y z : Y ι) (hy : y ∈ S) (hz : z ∈ S)
      (he : x.tag = y.tag) (hlt : q < y.ht.val) :
      x.tag = z.tag ∧ q ≤ z.ht.val := by
    by_contra h
    have hcl := closed_cut x.tag (Ici q) isClosed_Ici hq (fun _ hr ↦ hr)
    obtain ⟨w, hw, hw', hno⟩ := hcon _ _ (open_cut x.tag q) hcl.isOpen_compl
      (fun v hv ↦ by
        by_cases h : v.tag = x.tag ∧ q ≤ v.ht
        · exact Or.inl (Or.inr ⟨h.1.symm, h.2.lt_of_ne
            (fun e ↦ hnq v hv h.1 e.symm)⟩)
        exact Or.inr h)
      ⟨y, hy, Or.inr ⟨he, hlt⟩⟩ ⟨z, hz, fun h' ↦ h ⟨h'.1.symm, h'.2⟩⟩
    rcases hw' with h' | h'
    · exact h'.not_ge (hmax (mem_image_of_mem _ hw) h'.le)
    exact hno ⟨h'.1.symm, h'.2.le⟩
  apply Set.subsingleton_of_forall_eq x
  intro y hy
  obtain ⟨q, hq, hq', hnq⟩ := gap x.tag 0 _ le_rfl x.ht.property
  have he := (aux q hq hnq x y hx hy rfl hq').1
  have hh : y.ht.val = x.ht.val := by
    rcases lt_trichotomy y.ht.val x.ht.val with h | h | h
    · obtain ⟨a, ha, ha', hna⟩ := gap x.tag _ _ y.ht.property.le h
      exact (ha.not_ge (aux a (y.ht.property.trans ha) hna x y hx hy rfl ha').2).elim
    · exact h
    obtain ⟨a, ha, ha', hna⟩ := gap x.tag _ _ x.ht.property.le h
    exact (ha.not_ge (aux a (x.ht.property.trans ha) hna y x hy hx he ha').2).elim
  exact Y.ext he.symm (Subtype.ext hh)

/-- Rational points of the rays form a countable dispersion set. -/
public theorem disp [Finite ι] : HasCountableDispersionSet (Y ι) := by
  let D := {y : Y ι | ∃ q : ℚ, y.ht.val = q}
  have hc : D.Countable := by
    let f (y : Y ι) := (y.tag, y.ht.val)
    have hi : Function.Injective f :=
      fun _ _ he ↦ Y.ext (congrArg Prod.fst he) (Subtype.ext (congrArg Prod.snd he))
    apply ((countable_univ (α := ι)).prod
      (countable_range ((↑) : ℚ → ℝ))).preimage hi |>.mono
    rintro y ⟨q, hq⟩
    exact ⟨trivial, q, hq.symm⟩
  refine ⟨D, hc, fun S hs hcon ↦ ?_⟩
  apply sparse S hcon
  intro i l r _ h
  obtain ⟨q, hl, hr⟩ := exists_rat_btwn h
  exact ⟨q, hl, hr, fun v hv _ he ↦ hs hv ⟨q, he⟩⟩

variable [TopologicalSpace ι] [Topology.IsUpperSet ι] [Finite ι]
variable {K : Type} [MetricSpace K]

private theorem lift_map (f : C(K, ι)) :
    ∃ u : C(K, Y ι), ∀ x, (u x).tag = f x := by
  have gauge (i : ι) : ∃ g : C(K, ℝ), ∀ x, 0 < g x ↔ i ≤ f x := by
    let A := f ⁻¹' Ici i
    have ho : IsOpen A := (isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici i)).preimage f.continuous
    rcases Aᶜ.eq_empty_or_nonempty with he | hn
    · have h : A = univ := compl_empty_iff.mp he
      exact ⟨ContinuousMap.const _ 1, fun x ↦ iff_of_true zero_lt_one
        (show x ∈ A from h ▸ mem_univ x)⟩
    exact ⟨⟨_, continuous_infDist_pt (s := Aᶜ)⟩, fun x ↦
      (ho.isClosed_compl.notMem_iff_infDist_pos hn).symm.trans not_not⟩
  choose g hg using gauge
  let u (x : K) := Y.mk (f x) ⟨g (f x) x, (hg _ _).mpr le_rfl⟩
  refine ⟨⟨u, continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_⟩, fun _ ↦ rfl⟩
  have h : ∀ᶠ y in 𝓝 x, ∀ i, f y = i → u y ∈ U := by
    refine eventually_all.mpr fun i ↦ ?_
    by_cases he : f x = i
    · subst i
      obtain ⟨V, hv, hv'⟩ := isOpen_induced_iff.mp (hu.1 (f x))
      have hm : g (f x) x ∈ V := by
        change (u x).ht ∈ Subtype.val ⁻¹' V
        rw [hv']
        exact hx
      filter_upwards [(hv.preimage (g (f x)).continuous).mem_nhds hm] with y hy e
      change (u y).ht ∈ Y.mk (f y) ⁻¹' U
      rw [e, ← hv']
      change g (f y) y ∈ V
      rwa [e]
    by_cases hle : f x ≤ i
    · obtain ⟨ε, hε, hh⟩ := hu.2 _ hx i (lt_of_le_of_ne hle he)
      have hl : g i x < ε := (not_lt.mp (mt (hg i x).mp
        (fun h ↦ he (le_antisymm hle h)))).trans_lt hε
      filter_upwards [((g i).continuous.continuousAt).eventually (gt_mem_nhds hl)] with y hy e
      change Y.mk (f y) (u y).ht ∈ U
      rw [e]
      apply hh
      change g (f y) y < ε
      rwa [e]
    have ho := (isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici (f x))).preimage f.continuous
    filter_upwards [ho.mem_nhds (show x ∈ f ⁻¹' Ici (f x) from le_rfl)] with y hy e
    exact (hle (e ▸ (show f x ≤ f y from hy))).elim
  exact h.mono fun y hy ↦ hy _ rfl


omit [TopologicalSpace ι] [Topology.IsUpperSet ι] [Finite ι] in
private theorem inject {X : Type} [TopologicalSpace X] [Fintype ι]
    (l : C(McCord.Realization ι, X)) (b : C(X, WithUpperSet ι))
    (hl : b.comp l = McCord.Realization.comparison) (w : McCord.Realization ι) :
    Function.Injective (homotopyGroupMapHom (N := Fin 1) l w) := by
  have ha : Function.Injective (homotopyGroupMapHom (N := Fin 1) (b.comp l) w) := by
    rw [hl]
    have eq (r : HomotopyGroup (Fin 1) (McCord.Realization ι) w) :
        homotopyGroupMapHom McCord.Realization.comparison w r =
        McCord.Realization.homotopyGroupMulEquiv 0 w r := Quotient.inductionOn r fun _ ↦ rfl
    intro x y he
    rw [eq, eq] at he
    exact (McCord.Realization.homotopyGroupMulEquiv 0 w).injective he
  intro p q he
  apply ha
  have eq (r : HomotopyGroup (Fin 1) (McCord.Realization ι) w) :
      homotopyGroupMapHom (b.comp l) w r =
        homotopyGroupMapHom b (l w) (homotopyGroupMapHom l w r) :=
    Quotient.inductionOn r fun _ ↦ rfl
  rw [eq, eq, he]

/-- Every extension to which the tag map extends retains a torsion element. -/
public theorem example_exists :
    ∃ (ι : Type) (_ : PartialOrder ι) (_ : Finite ι) (_ : TopologicalSpace ι)
      (_ : Topology.IsUpperSet ι) (_ : ConnectedSpace ι),
      ∀ (X : Type) [TopologicalSpace X] (a : Y ι → X) (b : X → ι), Continuous a →
        Continuous b → (∀ y, b (a y) = y.tag) → ¬TorsionFreeFundamentalGroupSpace X := by
  let := SignTriples.t0
  let := SignTriples.finite
  let := SignTriples.nonempty
  let := SignTriples.path_connected
  have : PathConnectedSpace SignTriples.Space := PathPreconnectedSpace.pathConnectedSpace
  let := specializationOrder SignTriples.Space
  let := FiniteT0.isUpperSet_specializationOrder SignTriples.Space
  let := Fintype.ofFinite SignTriples.Space
  refine ⟨SignTriples.Space, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ?_⟩
  intro X _ a b ha hb he h
  let e := FiniteT0.homeomorphWithUpperSet SignTriples.Space
  let p := McCord.Realization.comparison (α := SignTriples.Space)
  let : MetricSpace (McCord.Realization SignTriples.Space) := by
    unfold McCord.Realization
    infer_instance
  obtain ⟨u, hu⟩ := lift_map (e.symm.toContinuousMap.comp p)
  let l := (⟨a, ha⟩ : C(Y SignTriples.Space, X)).comp u
  let d := e.toContinuousMap.comp (⟨b, hb⟩ : C(X, SignTriples.Space))
  have hl : d.comp l = p := by
    ext x
    exact (congrArg e ((he (u x)).trans (hu x))).trans (e.apply_symm_apply _)
  apply SignTriples.not_torsionFreeFundamentalGroup
  constructor
  intro x g n hn hg
  obtain ⟨w, hw⟩ := McCord.Realization.comparison_surjective (e x)
  have E := McCord.Realization.homotopyGroupMulEquiv 0 w
  rw [hw] at E
  let m := (HomotopyGroup.pi1MulEquivFundamentalGroup.symm.trans
    (homotopyGroupMulEquivOfHomeomorph e x)).trans E.symm
  let z := HomotopyGroup.pi1MulEquivFundamentalGroup (x := l w)
  apply m.injective
  apply inject l d hl w
  apply z.injective
  rw [map_one, map_one, map_one]
  exact h.out _ _ n hn (by rw [← map_pow, ← map_pow, ← map_pow, hg, map_one, map_one, map_one])

end TopologyByExample.Rays
