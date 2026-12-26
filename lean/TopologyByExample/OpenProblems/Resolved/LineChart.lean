/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.LineProbe
public import TopologyByExample.OpenProblems.Resolved.MotionProfile
import TopologyByExample.OpenProblems.Resolved.LinePairs
import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.UniformSpace.Uniformizable
import Mathlib.Data.Finsupp.Encodable

/-!
# Translations in the affine chart of projective space

A coordinate transvection acts on the usual affine chart as a translation
and fixes the entire complement. The chart is the set moved by any one of
the nontrivial translations. Contact there implies that the chart is
preconnected. With only finite compact sets, continuous compact-open group
operations would make the chart a topological group.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology Filter
open TopologyByExample.OpenProblems.Resolved.ContactRigid

namespace TopologyByExample.OpenProblems.Resolved.Motion.Line

variable {I : Type} [Zero I] {l : Filter I}

/-- The coordinate hyperplane of vectors with zeroth coordinate zero. -/
def Plane (I K : Type) [Zero I] [Field K] : AddSubgroup (V I K) where
  carrier := {x | x 0 = 0}
  zero_mem' := rfl
  add_mem' := fun {x y} hx hy ↦ by
    change (x + y) 0 = 0
    rw [Finsupp.add_apply, show x 0 = 0 from hx, show y 0 = 0 from hy, add_zero]
  neg_mem' := fun {x} hx ↦ by
    change (-x) 0 = 0
    rw [Finsupp.neg_apply, show x 0 = 0 from hx, neg_zero]

variable {K : Type} [Field K]

/-- The standard affine chart in which the zeroth coordinate is normalized to one. -/
def chart (v : Plane I K) : POn I K := proj (basis K (0 : I) + v.val)

private theorem unit (v : Plane I K) : (basis K (0 : I) + v.val) 0 = 1 := by
  rw [Finsupp.add_apply, show v.val 0 = 0 from v.property, add_zero]
  exact Finsupp.single_eq_same

theorem chart_injective : Function.Injective (chart (I := I) (K := K)) := by
  intro x y he
  exact Subtype.ext (add_left_cancel (same_top ((unit x).trans_ne one_ne_zero)
    ((unit x).trans (unit y).symm) he))

private theorem outside (p : POn I K) (hp : p ∉ range chart) : p.rep 0 = 0 := by
  by_contra hn
  let v := (p.rep 0)⁻¹ • p.rep
  have hv : v 0 = 1 := by simp [v, hn]
  have hv' : v ≠ 0 := fun h ↦ one_ne_zero (hv.symm.trans (h ▸ rfl))
  have hh : v - basis K (0 : I) ∈ Plane I K := by
    change (v - basis K (0 : I)) 0 = 0
    rw [Finsupp.sub_apply, hv, basis, Finsupp.single_eq_same, sub_self]
  refine hp ⟨⟨_, hh⟩, ?_⟩
  change proj (basis K (0 : I) + (v - basis K (0 : I))) = p
  rw [add_comm, sub_add_cancel, proj_ne hv']
  exact ((Projectivization.mk_eq_mk_iff' K v p.rep hv' p.rep_ne_zero).mpr
    ⟨(p.rep 0)⁻¹, rfl⟩).trans p.mk_rep

private theorem translate (hl : l ≤ cofinite) (v : Plane I K) :
    ∃ g : groupOn l K, (∀ x : Plane I K, g • chart x = chart (x + v)) ∧
      ∀ p ∉ range (chart (I := I) (K := K)), g • p = p := by
  obtain ⟨g, hg⟩ := coord_on hl 0 v.val v.property
  refine ⟨g, fun x ↦ ?_, fun p hp ↦ ?_⟩
  · have hn : basis K (0 : I) + x.val ≠ 0 := fun he ↦ one_ne_zero ((unit x).symm.trans (he ▸ rfl))
    unfold chart
    rw [smul_proj g hn, hg, unit, one_smul, add_assoc]
    rfl
  · refine (congrArg (fun q ↦ g • q) (proj_rep p)).symm.trans ?_
    rw [smul_proj g p.rep_ne_zero, hg, outside p hp, zero_smul, add_zero, proj_rep]

theorem nontrivial_plane (I K : Type) [Zero I] [Nontrivial I] [Field K] :
    Nontrivial (Plane I K) := by
  obtain ⟨i, hi⟩ := exists_ne (0 : I)
  have h : basis K i ∈ Plane I K := Finsupp.single_eq_of_ne hi.symm
  exact ⟨⟨⟨_, h⟩, 0, fun he ↦ basis_ne K i (congrArg Subtype.val he)⟩⟩

theorem moved_on [Nontrivial I] (hl : l ≤ cofinite) (K : Type) [Field K] :
    ∃ g : groupOn l K, g ≠ 1 ∧ range (chart (I := I) (K := K)) = {x : POn I K | g • x ≠ x} := by
  have := nontrivial_plane I K
  obtain ⟨v, hv⟩ := exists_ne (0 : Plane I K)
  obtain ⟨g, hg, hf⟩ := translate hl v
  have he : range chart = {x : POn I K | g • x ≠ x} := by
    ext p
    refine ⟨?_, fun hp ↦ by_contra fun h ↦ hp (hf p h)⟩
    rintro ⟨x, rfl⟩ h
    exact hv (add_left_cancel ((chart_injective ((hg x).symm.trans h)).trans (add_zero _).symm))
  have hg' : g ≠ 1 := by
    rintro rfl
    have h : chart (0 : Plane I K) ∈ {x : POn I K | (1 : groupOn l K) • x ≠ x} :=
      he ▸ mem_range_self (0 : Plane I K)
    exact h (one_smul _ _)
  exact ⟨g, hg', he⟩

section

variable [TopologicalSpace (POn I K)]
    (hc : ∀ g : groupOn l K, Continuous (fun p : POn I K ↦ g • p))

private def act (g : groupOn l K) : POn I K ≃ₜ POn I K where
  toFun := fun x ↦ g • x
  invFun := fun x ↦ g⁻¹ • x
  left_inv := inv_smul_smul g
  right_inv := smul_inv_smul g
  continuous_toFun := hc g
  continuous_invFun := hc _

include hc in
theorem chart_regular (hl : l ≤ cofinite) [T1Space (POn I K)]
    (hf : ∀ s : Set (POn I K), IsCompact s → s.Finite) (h : CompactOpenHomeoGroup (POn I K)) :
    @T35Space (Plane I K) (TopologicalSpace.induced chart inferInstance) := by
  let : TopologicalSpace (Plane I K) := TopologicalSpace.induced chart inferInstance
  have hs : IsEmbedding (chart (I := I) (K := K)) := ⟨⟨rfl⟩, chart_injective⟩
  have : T1Space (Plane I K) := hs.t1Space
  let : TopologicalSpace (POn I K ≃ₜ POn I K) := compactOpenHomeoTopology _
  choose g hg ho using fun v : Plane I K ↦ translate hl v
  let tr (v : Plane I K) := act hc (g v)
  have ht (v x : Plane I K) : tr v (chart x) = chart (x + v) := hg v x
  have hc' (p : POn I K) : Continuous (fun v : Plane I K ↦ tr v p) := by
    by_cases h : p ∈ range chart
    · obtain ⟨x, rfl⟩ := h
      have e : (fun v : Plane I K ↦ tr v (chart x)) = fun v ↦ tr x (chart v) := by
        funext v
        rw [ht, ht, add_comm]
      rw [e]
      exact (tr x).continuous.comp hs.continuous
    · have e : (fun v : Plane I K ↦ tr v p) = fun _ ↦ p := funext fun v ↦ ho v p h
      rw [e]
      exact continuous_const
  have htr : Continuous tr := by
    refine continuous_induced_rng.mpr (ContinuousMap.continuous_compactOpen.mpr ?_)
    intro S hS U hU
    have he : {t | MapsTo ((tr t).toContinuousMap) S U} =
        ⋂ x ∈ S, {t | tr t x ∈ U} := by
      ext t
      exact ⟨fun ht ↦ mem_iInter₂.mpr fun _ hx ↦ ht hx,
        fun ht _ hx ↦ mem_iInter₂.mp ht _ hx⟩
    change IsOpen {t | MapsTo ((tr t).toContinuousMap) S U}
    rw [he]
    exact (hf S hS).isOpen_biInter fun x _ ↦ hU.preimage (hc' x)
  have eval : Continuous (fun f : C(POn I K, POn I K) ↦ f (chart 0)) := continuous_eval_const _
  have ev : Continuous (fun f : POn I K ≃ₜ POn I K ↦ f (chart 0)) :=
    eval.comp
      (show Continuous (fun f : POn I K ≃ₜ POn I K ↦ f.toContinuousMap) from continuous_induced_dom)
  have add : Continuous (fun p : Plane I K × Plane I K ↦ p.1 + p.2) := by
    apply hs.continuous_iff.mpr
    have c := ev.comp (h.continuous_comp.comp
      ((htr.comp continuous_fst).prodMk (htr.comp continuous_snd)))
    change Continuous (fun p : Plane I K × Plane I K ↦ tr p.2 (tr p.1 (chart 0))) at c
    simpa only [ht, zero_add, Function.comp_def] using c
  have neg : Continuous (fun x : Plane I K ↦ -x) := by
    apply hs.continuous_iff.mpr
    have c := ev.comp (h.continuous_symm.comp htr)
    have e (v : Plane I K) : (tr v).symm (chart 0) = chart (-v) := by
      rw [Homeomorph.symm_apply_eq, ht, neg_add_cancel]
    change Continuous (fun x : Plane I K ↦ (tr x).symm (chart 0)) at c
    simpa only [e, Function.comp_def] using c
  have : ContinuousAdd (Plane I K) := ⟨add⟩
  have : ContinuousNeg (Plane I K) := ⟨neg⟩
  have : IsTopologicalAddGroup (Plane I K) := ⟨⟩
  let : UniformSpace (Plane I K) := IsTopologicalAddGroup.rightUniformSpace (Plane I K)
  exact @T35Space.mk _ _ inferInstance UniformSpace.toCompletelyRegularSpace

end

/-- The domain of the affine chart for a countable basis. -/
abbrev H (K : Type) [Field K] := Plane ℕ K

theorem moved_chart (K : Type) [Field K] :
    ∃ g : group K, g ≠ 1 ∧ range (chart (I := ℕ) (K := K)) = {x : P K | g • x ≠ x} :=
  moved_on evens_le K

variable [TopologicalSpace (P K)]
    (hc : ∀ g : group K, Continuous (fun p : P K ↦ g • p))

include hc in
theorem chart_preconnected [T2Space (P K)]
    (hm : ∀ g : group K, g ≠ 1 → Contact (P K) {x | g • x ≠ x}) :
    IsPreconnected (range (chart (I := ℕ) (K := K))) := by
  obtain ⟨g, hg', he⟩ := moved_chart K
  have ho : IsOpen (range (chart (I := ℕ) (K := K))) := by
    rw [he]
    exact isOpen_ne_fun (hc g) continuous_id
  intro U V hu hv h hn hm'
  obtain ⟨x, hx, hu', hv'⟩ := (hm g hg' _ _ (ho.inter hu) (ho.inter hv) hn hm').nonempty
  have hx' : x ∈ range chart := he.symm ▸ hx
  rcases h hx' with hU | hV
  · obtain ⟨y, hyu, hy, hyv⟩ := (mem_closure_iff.mp hv' U hu hU)
    exact ⟨y, hy, hyu, hyv⟩
  · obtain ⟨y, hyv, hy, hyu⟩ := (mem_closure_iff.mp hu' V hv hV)
    exact ⟨y, hy, hyu, hyv⟩

include hc in
theorem bad_of_preconnected [Countable K] [T1Space (P K)]
    (hf : ∀ s : Set (P K), IsCompact s → s.Finite)
    (hp : IsPreconnected (range (chart (I := ℕ) (K := K)))) : ¬ CompactOpenHomeoGroup (P K) := by
  intro h
  let : TopologicalSpace (H K) := TopologicalSpace.induced chart inferInstance
  have hs : IsEmbedding (chart (I := ℕ) (K := K)) := ⟨⟨rfl⟩, chart_injective⟩
  have : T35Space (H K) := chart_regular hc evens_le hf h
  have hu : IsPreconnected (univ : Set (H K)) :=
    hs.isInducing.isPreconnected_image.mp (by rw [image_univ]; exact hp)
  have hn : (univ : Set (H K)).Subsingleton :=
    countable_univ.isTotallyDisconnected _ Subset.rfl hu
  have := nontrivial_plane ℕ K
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (H K)
  exact hxy (hn (mem_univ x) (mem_univ y))

include hc in
theorem bad [Countable K] [T2Space (P K)] (hf : ∀ s : Set (P K), IsCompact s → s.Finite)
    (hm : ∀ g : group K, g ≠ 1 → Contact (P K) {x | g • x ≠ x}) :
    ¬ CompactOpenHomeoGroup (P K) :=
  bad_of_preconnected hc hf (chart_preconnected hc hm)

end TopologyByExample.OpenProblems.Resolved.Motion.Line
