/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.OpenProblems.Resolved.ProjectiveAction
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.Algebra.Field.Rat
import Mathlib.Algebra.AlgebraicCard
import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Tactic.NormNum

/-!
# The projective action with fixed points

As in the projective examples of HomeomorphismProfilesPart05, use the algebraic
closure of the rationals. Here the whole projective line carries the topology.
Every projective permutation has a fixed point, but the action is doubly transitive.

If compact sets are finite, continuity of composition would give continuous
addition on the affine chart. The chart would then be zero-dimensional by
countability. A clopen neighbourhood of one missing zero, intersected with its
image under inversion, is clopen even in the whole projective line. Indeed
its possible boundary at infinity is eliminated when inversion exchanges zero
and infinity and fixes one. This contradicts connectedness.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section
open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ProjectiveAction

theorem countable_field : Countable (AlgebraicClosure ℚ) := by
  apply countable_univ_iff.mp
  exact (Algebraic.countable ℚ _).mono fun x _ ↦ Algebra.IsAlgebraic.isAlgebraic x

variable {K : Type} [Field K] [TopologicalSpace (Option K)]
variable (hc : ∀ g : projective K, Continuous (fun x : Option K ↦ g • x))

private def act (g : projective K) : Option K ≃ₜ Option K where
  toFun := fun x ↦ g • x
  invFun := fun y ↦ g⁻¹ • y
  left_inv := inv_smul_smul g
  right_inv := smul_inv_smul g
  continuous_toFun := hc g
  continuous_invFun := hc _

include hc in
/-- A countable projective action with no extra homeomorphisms. -/
theorem properties [Countable K] [CharZero K] [IsAlgClosed K]
    (all : ∀ e : Option K ≃ₜ Option K, ∃ g : projective K, ∀ x, e x = g • x) :
    CountableHomeomorphismGroup (Option K) ∧ FinitelyManyOrbitsSpace (Option K) ∧
    ¬ AbelianHomeomorphismGroup (Option K) ∧ ¬ TorsionHomeomorphismGroup (Option K) ∧
    HomeomorphismFixedPointProperty (Option K) ∧ StronglyTwoHomogeneousSpace (Option K) := by
  have hsurj : Function.Surjective (act hc) := by
    intro e
    obtain ⟨g, hg⟩ := all e
    exact ⟨g, Homeomorph.ext fun x ↦ (hg x).symm⟩
  let tr := act hc (lin 1 1 one_ne_zero)
  have ht (x : K) : tr (some x) = some (x + 1) := by
    change some (1 * x + 1) = _
    rw [one_mul]
  refine ⟨⟨hsurj.countable⟩, ?_, ?_, ?_, ⟨?_⟩, ⟨?_⟩⟩
  · refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
      ⟨{none, some 0}, (finite_singleton _).insert _, ?_⟩
    rintro (_ | x)
    · exact ⟨none, mem_insert _ _, Homeomorph.refl _, rfl⟩
    · exact ⟨some 0, by simp, act hc (lin 1 x one_ne_zero), by
        change some (1 * 0 + x) = some x
        simp⟩
  · intro h
    have he := DFunLike.congr_fun (h.out tr (act hc (lin 2 0 two_ne_zero))) (some 0)
    change some (2 * (1 * 0 + 1) + 0) = some (1 * (2 * 0 + 0) + (1 : K)) at he
    norm_num at he
  · intro h
    obtain ⟨n, hn, he⟩ := h.out tr
    have hi (m : ℕ) : ((tr : Option K → Option K)^[m]) (some 0) = some (m : K) := by
      induction m with
      | zero => simp
      | succ m ih => rw [Function.iterate_succ_apply', ih, ht, Nat.cast_succ]
    have hz := hi n
    rw [he, id_eq] at hz
    exact (Nat.ne_of_gt hn) (Nat.cast_eq_zero.mp (Option.some.inj hz.symm))
  · intro e
    obtain ⟨g, hg⟩ := all e
    obtain ⟨x, hx⟩ := fixed g
    exact ⟨x, (hg x).trans hx⟩
  · intro x y u v hxy huv
    obtain ⟨g, hx, hy⟩ := two x y u v hxy huv
    exact ⟨act hc g, hx, hy⟩

private theorem no_clopen_chart [T2Space (Option K)] [PreconnectedSpace (Option K)]
    (e : Option K ≃ₜ Option K) (he : e none = some 0) (hz : e (some 0) = none)
    (ho : e (some 1) = some 1)
    (S : Set K) (hs : @IsClopen K (TopologicalSpace.induced some inferInstance) S)
    (h1 : 1 ∈ S) (h0 : 0 ∉ S) : False := by
  let : TopologicalSpace K := TopologicalSpace.induced some inferInstance
  obtain ⟨U, hU, hu⟩ := isOpen_induced_iff.mp hs.isOpen
  obtain ⟨V, hV, hv⟩ := isClosed_induced_iff.mp hs.isClosed
  let W := U \ {none}
  let D := insert none V
  have hW : IsOpen W := hU.sdiff isClosed_singleton
  have hD : IsClosed D := show IsClosed ({none} ∪ V) from isClosed_singleton.union hV
  have hWD (x : Option K) : x ∈ W ↔ x ∈ D ∧ x ≠ none := by
    cases x with
    | none => simp [W]
    | some x =>
      have hxu : some x ∈ U ↔ x ∈ S := Set.ext_iff.mp hu x
      have hxv : some x ∈ V ↔ x ∈ S := Set.ext_iff.mp hv x
      simp [W, D, hxu, hxv]
  have hz' : some 0 ∉ D := by
    simp [D, show some (0 : K) ∉ V from fun h ↦ h0 ((Set.ext_iff.mp hv 0).mp h)]
  have hA : IsClopen (W ∩ e ⁻¹' W) := by
    refine ⟨?_, hW.inter (hW.preimage e.continuous)⟩
    have heq : W ∩ e ⁻¹' W = D ∩ e ⁻¹' D := by
      ext x
      refine ⟨fun h ↦ ⟨((hWD x).mp h.1).1, ((hWD (e x)).mp h.2).1⟩, fun h ↦ ?_⟩
      refine ⟨(hWD x).mpr ⟨h.1, ?_⟩, (hWD (e x)).mpr ⟨h.2, ?_⟩⟩
      · rintro rfl
        exact hz' (he ▸ (show e none ∈ D from h.2))
      · intro hx
        exact hz' ((e.injective (hx.trans hz.symm)) ▸ h.1)
    exact heq.symm ▸ hD.inter (hD.preimage e.continuous)
  have hx : some 1 ∈ W := ⟨(Set.ext_iff.mp hu 1).mpr h1, by simp⟩
  have hall := hA.eq_univ ⟨some 1, hx, show e (some 1) ∈ W by rwa [ho]⟩
  have hn : none ∈ W ∩ e ⁻¹' W := hall.symm ▸ mem_univ _
  exact hn.1.2 rfl

include hc in
/-- Compact-open composition fails when compact sets are finite. -/
theorem negative [Countable K] [T2Space (Option K)] [PreconnectedSpace (Option K)]
    (hfin : ∀ S : Set (Option K), IsCompact S → S.Finite) :
    ¬ CompactOpenHomeoGroup (Option K) := by
  intro h
  let : TopologicalSpace K := TopologicalSpace.induced some inferInstance
  have hs : Topology.IsEmbedding (some : K → Option K) :=
    ⟨⟨rfl⟩, Option.some_injective K⟩
  have : T2Space K := hs.t2Space
  let : TopologicalSpace (Option K ≃ₜ Option K) := compactOpenHomeoTopology _
  let tr (x : K) := act hc (lin 1 x one_ne_zero)
  have ht (x y : K) : tr x (some y) = some (y + x) := by
    change some (1 * y + x) = _
    rw [one_mul]
  have hc' (y : Option K) : Continuous (fun x : K ↦ tr x y) := by
    cases y with
    | none => exact continuous_const
    | some z =>
      have he : (fun x : K ↦ tr x (some z)) = fun x ↦ tr z (some x) := by
        funext x
        rw [ht, ht, add_comm]
      rw [he]
      exact (tr z).continuous.comp hs.continuous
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
    exact (hfin S hS).isOpen_biInter fun x _ ↦ hU.preimage (hc' x)
  have eval : Continuous (fun f : C(Option K, Option K) ↦ f (some 0)) :=
    continuous_eval_const _
  have ev : Continuous (fun f : Option K ≃ₜ Option K ↦ f (some 0)) :=
    eval.comp (show Continuous (fun f : Option K ≃ₜ Option K ↦ f.toContinuousMap)
      from continuous_induced_dom)
  have comp := ev.comp (h.continuous_comp.comp
    ((htr.comp continuous_fst).prodMk (htr.comp continuous_snd)))
  have add : Continuous (fun p : K × K ↦ p.1 + p.2) := by
    apply hs.continuous_iff.mpr
    change Continuous (fun p : K × K ↦ tr p.2 (tr p.1 (some 0))) at comp
    simpa only [ht, zero_add, Function.comp_def] using comp
  have neg : Continuous (fun x : K ↦ -x) := by
    apply hs.continuous_iff.mpr
    have h' : Continuous (fun x : K ↦ some ((-1) * x + 0)) :=
      (act hc (lin (-1) 0 (neg_ne_zero.mpr one_ne_zero))).continuous.comp hs.continuous
    simpa [Function.comp_def] using h'
  have : ContinuousAdd K := ⟨add⟩
  have : ContinuousNeg K := ⟨neg⟩
  have : IsTopologicalAddGroup K := ⟨⟩
  let : UniformSpace K := IsTopologicalAddGroup.rightUniformSpace K
  have : ZeroDimensionalSpace K :=
    CompletelyRegularSpace.zeroDimensionalSpace_of_cardinalMk_lt_continuum
      ((mk_le_aleph0_iff.mpr inferInstance).trans_lt aleph0_lt_continuum)
  obtain ⟨S, hS, h1, h0⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
    (show (1 : K) ∈ ({0}ᶜ : Set K) from one_ne_zero) isOpen_compl_singleton
  exact no_clopen_chart (act hc (invLine K)) flip_inf flip_zero flip_one S hS h1
    (fun h ↦ h0 h rfl)

end TopologyByExample.OpenProblems.Resolved.ProjectiveAction
