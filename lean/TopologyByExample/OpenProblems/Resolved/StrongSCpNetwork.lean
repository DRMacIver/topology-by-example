/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import all TopologyByExample.OpenProblems.Resolved.OnePointStrongS
import TopologyByExample.Spaces.TodorcevicStrongS
import TopologyByExample.Operators.OnePoint

/-!
# A separable compactum whose pointwise function space has uncountable netweight

Under CH compactify Todorčević's strong S-space by one point. Its finite powers are
hereditarily separable, so the whole pointwise function space is hereditarily Lindelöf.
A countable network would yield a countable separating family on the compactum.

This file was written by Codex (OpenAI's GPT-6.3 Astra model) working under the direction
of Deklan Webster.
-/

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.StrongSCpNetwork

open TkachukCpOpenProblems

private abbrev K := OnePoint TodorcevicStrongSSpace

private theorem powers (ch : (𝔠 : Cardinal.{0}) = ℵ₁) (n : ℕ) :
    HereditarilySeparableSpace (Fin n → K) := by
  let π : (Fin n → TodorcevicStrongSSpace × K) → Fin n → K := fun x i => (x i).2
  have hc : Continuous π := continuous_pi fun _ => continuous_snd.comp (continuous_apply _)
  have he : Function.Surjective π := fun f => ⟨fun i => (Classical.arbitrary _, f i), rfl⟩
  refine ⟨fun A => ?_⟩
  have : SeparableSpace (π ⁻¹' A) := (OnePointStrongS.powers ch n).out _
  let p : (π ⁻¹' A) → A := fun x => ⟨π x.val, x.prop⟩
  have hp : Function.Surjective p := by
    rintro ⟨x, hx⟩
    obtain ⟨y, rfl⟩ := he x
    exact ⟨⟨y, hx⟩, rfl⟩
  exact hp.denseRange.separableSpace ((hc.comp continuous_subtypeVal).subtype_mk _)

private abbrev Pattern := Σ n : ℕ, Fin n → ↥(countableBasis ℝ)

private def cell {X : Type} [TopologicalSpace X] (p : Pattern) (s : Fin p.1 → X) :
    Set (CpSpace X) := {f | ∀ i, f.val (s i) ∈ (p.2 i).val}

private theorem cell_basis {X : Type} [TopologicalSpace X] {U : Set (CpSpace X)}
    (hu : IsOpen U) {f : CpSpace X} (hf : f ∈ U) :
    ∃ (p : Pattern) (s : Fin p.1 → X), f ∈ cell p s ∧ cell p s ⊆ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨F, W, hw, hs⟩ := isOpen_pi_iff.mp hv _ hf
  choose B hb hfb hbw using fun x : F =>
    (isBasis_countableBasis ℝ).exists_subset_of_mem_open (hw x x.prop).2 (hw x x.prop).1
  let e := (Fintype.equivFin F).symm
  refine ⟨⟨Fintype.card F, fun i => ⟨B (e i), hb _⟩⟩, fun i => e i,
    fun i => hfb (e i), fun g hg => hs fun x hx => ?_⟩
  obtain ⟨i, hi⟩ := e.surjective ⟨x, hx⟩
  have h : g.val (e i) ∈ B (e i) := hg i
  rw [hi] at h
  exact hbw ⟨x, hx⟩ h

/-- Finite patterns in the real countable basis turn hereditary separability on the domain
powers into hereditary Lindelöfness in the function space. -/
public theorem cp_hl {X : Type} [TopologicalSpace X]
    (hs : ∀ n : ℕ, HereditarilySeparableSpace (Fin n → X)) :
    HereditarilyLindelofSpace (CpSpace X) := by
  classical
  have : Countable (countableBasis ℝ) := (countable_countableBasis ℝ).to_subtype
  refine ⟨fun A _ => isLindelof_of_countable_subcover ?_⟩
  intro ι U ho hcov
  let T (p : Pattern) := {s : Fin p.1 → X | ∃ i, cell p s ⊆ U i}
  have sep (p : Pattern) : SeparableSpace (T p) := (hs _).out _
  choose D hc hd using fun p => exists_countable_dense (T p)
  let idx (p : Pattern) (s : T p) := s.prop.choose
  refine ⟨⋃ p, idx p '' D p, countable_iUnion fun p => (hc p).image _, ?_⟩
  intro f hf
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hf)
  obtain ⟨p, s, hsf, hu⟩ := cell_basis (ho i) hi
  let W : Set (T p) := ⋂ j, {t | f.val (t.val j) ∈ (p.2 j).val}
  have hw : IsOpen W := isOpen_iInter_of_finite fun j =>
    (isOpen_of_mem_countableBasis (p.2 j).prop).preimage
      (f.prop.comp ((continuous_apply j).comp continuous_subtypeVal))
  obtain ⟨t, ht, htd⟩ := dense_iff_inter_open.mp (hd p) W hw
    ⟨⟨s, i, hu⟩, mem_iInter.mpr hsf⟩
  exact mem_iUnion₂.mpr ⟨idx p t, mem_iUnion.mpr ⟨p, mem_image_of_mem _ htd⟩,
    t.prop.choose_spec (mem_iInter.mp ht)⟩

private theorem network {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    (hn : HasCountableNetwork (univ : Set (CpSpace K))) : SecondCountableTopology K := by
  classical
  obtain ⟨N, hc, hN⟩ := hn
  let I := {U ∈ N | U.Nonempty}
  have : Countable I := (show I.Countable from hc.mono (fun _ h => h.1)).to_subtype
  let g (i : I) := i.prop.2.choose
  let e (x : K) (i : I) := (g i).val.val x
  have hcont : Continuous e := continuous_pi fun i => (g i).val.prop
  have hinj : Function.Injective e := by
    intro x y hxy
    by_contra hne
    obtain ⟨f, hx, hy, _⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (X := K) (x := x)) (isClosed_singleton (x := y))
      (disjoint_singleton_left.mpr hne)
    have eval (t : K) : Continuous (fun u : CpSpace K => u.val t) :=
      (continuous_apply t).comp continuous_subtypeVal
    let U := {u : (univ : Set (CpSpace K)) | u.val.val x ≠ u.val.val y}
    have hu : IsOpen U := isOpen_ne_fun
      ((eval x).comp continuous_subtypeVal) ((eval y).comp continuous_subtypeVal)
    let a : (univ : Set (CpSpace K)) := ⟨⟨f, f.continuous⟩, trivial⟩
    have ha : a ∈ U := by
      change f x ≠ f y
      rw [hx (mem_singleton _), hy (mem_singleton _)]
      exact zero_ne_one
    obtain ⟨V, hv, hav, hsub⟩ := hN _ hu _ ha
    let i : I := ⟨V, hv, a, hav⟩
    exact hsub i.prop.2.choose_spec (congrFun hxy i)
  exact (hcont.isClosedEmbedding hinj).isEmbedding.secondCountableTopology

/-- TBE-OP-0845. The entire pointwise function space works as the Lindelöf subspace. -/
public theorem op0845 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ZfcCompactSeparableCpLindelofUncountableNetWeight := by
  have hb := TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch ch
  have := TodorcevicStrongSSpace.t2Space hb
  have := TodorcevicStrongSSpace.locallyCompactSpace hb
  have := TodorcevicStrongSSpace.separableSpace hb
  have := cp_hl (powers ch)
  refine ⟨K, inferInstance, univ, inferInstance, inferInstance, inferInstance, inferInstance,
    isLindelof_iff_lindelofSpace.mp (HereditarilyLindelofSpace.isLindelof _), fun hn => ?_⟩
  have := network hn
  have : SecondCountableTopology TodorcevicStrongSSpace :=
    OnePoint.isOpenEmbedding_coe.isEmbedding.secondCountableTopology
  exact TodorcevicStrongSSpace.not_lindelofSpace inferInstance

end TopologyByExample.OpenProblems.Resolved.StrongSCpNetwork
