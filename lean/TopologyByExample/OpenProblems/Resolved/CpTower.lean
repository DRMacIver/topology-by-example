/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
import TopologyByExample.Spaces.PuncturedTower
import TopologyByExample.Theorems.FunctionSpaceSelection
import TopologyByExample.Theorems.RadialMore

/-!
# A Fréchet–Urysohn pointwise function space that is not monolithic

Under CH use the Michael modification of a sparse tower. The γ-property of the
domain gives Fréchet–Urysohn convergence. The indicators of its isolated points
form an uncountable discrete subspace in the closure of the countable set of
indicators of cylinders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.CpTower

open Set Filter Function Topology TopologicalSpace
open Cardinal hiding univ
open MichaelModification GammaPair SelectionPrinciples

variable {X : Type} [TopologicalSpace X]

private theorem pseudo [CompletelyRegularSpace X] (h : OmegaGamma X) :
    IsPseudoradialSpace (CpSpace X) := by
  let e : CpSpace X ≃ₜ PointwiseFunctionSpace X ℝ :=
    { toFun := fun f ↦ ⟨⟨f.val, f.property⟩⟩
      invFun := fun g ↦ ⟨g.toFun, g.toContinuousMap.continuous⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := continuous_induced_rng.mpr continuous_subtypeVal
      continuous_invFun := PointwiseFunctionSpace.isEmbedding_toFun.continuous.subtype_mk _ }
  have : FrechetUrysohnSpace (PointwiseFunctionSpace X ℝ) :=
    PointwiseFunctionSpace.frechet_iff_gerlitsNagy.mpr (selectionS1_of_omegaGamma h)
  have hp := (RadialMore.pseudo_iff e).mpr RadialMore.pseudo_seq
  exact fun A ha ↦ hp.out A (fun S n l w hs x ht ↦ ha S n l w x hs ht)

private noncomputable def mark (U : Set X) (h : IsClopen U) : CpSpace X :=
  ⟨U.indicator (fun _ ↦ 1), h.continuous_indicator continuous_const⟩

private theorem not_monolithic [T1Space X] (e : X → Bits) (he : Continuous e) (hi : Injective e)
    {D : Set X} (hd : ¬ D.Countable) (ho : ∀ x ∈ D, IsOpen ({x} : Set X)) :
    ¬ IsMonolithicSpace (CpSpace X) := by
  classical
  let initial (n : ℕ) (x : X) (i : Fin n) := e x i
  let cylinder (p : Σ n, Fin n → Bool) := {x | initial p.1 x = p.2}
  have hcl (p : Σ n, Fin n → Bool) : IsClopen (cylinder p) := by
    have hc : Continuous (initial p.1) :=
      continuous_pi fun i ↦ (continuous_apply i.val).comp he
    exact (isClopen_discrete {p.2}).preimage hc
  let a (p : Σ n, Fin n → Bool) := mark (cylinder p) (hcl p)
  let point (x : D) := mark {x.val} ⟨isClosed_singleton, ho x x.property⟩
  have hx (x : D) : point x ∈ closure (range a) := by
    let p (n : ℕ) : Σ m, Fin m → Bool := ⟨n, initial n x.val⟩
    refine mem_closure_of_tendsto (f := fun n ↦ a (p n)) (b := atTop) ?_
      (Eventually.of_forall fun _ ↦ mem_range_self _)
    apply tendsto_subtype_rng.mpr
    refine tendsto_pi_nhds.mpr fun y ↦ tendsto_nhds_of_eventually_eq ?_
    by_cases h : y = x.val
    · exact Eventually.of_forall fun n ↦ by
        change (cylinder (p n)).indicator (fun _ ↦ (1 : ℝ)) y =
          ({x.val} : Set X).indicator (fun _ ↦ 1) y
        rw [indicator_of_mem (show y ∈ cylinder (p n) from congrArg (initial n) h),
          indicator_of_mem (show y ∈ ({x.val} : Set X) from h)]
    obtain ⟨i, hi⟩ := Function.ne_iff.mp (hi.ne h)
    filter_upwards [eventually_gt_atTop i] with n hn
    change (cylinder (p n)).indicator (fun _ ↦ (1 : ℝ)) y =
      ({x.val} : Set X).indicator (fun _ ↦ 1) y
    have hy : y ∉ cylinder (p n) := fun hy ↦ hi (congrFun hy ⟨i, hn⟩)
    rw [indicator_of_notMem hy, indicator_of_notMem (show y ∉ ({x.val} : Set X) from h)]
  intro hm
  obtain ⟨N, hn, hc⟩ := hm (range a)
  have hN : Countable N :=
    mk_le_aleph0_iff.mp (hc.trans (max_le le_rfl (mk_range_le.trans mk_le_aleph0)))
  let V (x : D) := {g : closure (range a) | 0 < g.val.val x.val}
  have hv (x : D) : IsOpen (V x) := by
    have he : Continuous (fun g : closure (range a) ↦ g.val.val x.val) :=
      (continuous_apply x.val).comp (continuous_subtypeVal.comp continuous_subtypeVal)
    exact isOpen_lt continuous_const he
  have hmem (x : D) : (⟨point x, hx x⟩ : closure (range a)) ∈ V x := by
    change 0 < ({x.val} : Set X).indicator (fun _ ↦ (1 : ℝ)) x.val
    simp
  choose f hf hpoint hsub using fun x ↦ hn _ (hv x) _ (hmem x)
  have hinj : Injective (fun x : D ↦ (⟨f x, hf x⟩ : N)) := by
    intro x y h
    have hm : (⟨point x, hx x⟩ : closure (range a)) ∈ V y :=
      hsub y (by rw [← show f x = f y from congrArg Subtype.val h]; exact hpoint x)
    change 0 < ({x.val} : Set X).indicator (fun _ ↦ (1 : ℝ)) y.val at hm
    by_contra hne
    rw [indicator_of_notMem (show y.val ∉ ({x.val} : Set X) from
      fun h ↦ hne (Subtype.ext h.symm))] at hm
    exact lt_irrefl _ hm
  exact hd (countable_coe_iff.mp hinj.countable)

/-- The positive consistency direction of TBE-OP-4500. -/
public theorem of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    CardinalInvariantsAndPartitions.CpPseudoradialNotMonolithic := by
  obtain ⟨L, hg, hd, _⟩ := MichaelTower.exists_family h
  have : T2Space (Space MichaelTower.core L) := hausdorff
  have : ZeroDimensionalSpace (Space MichaelTower.core L) := zero_dimensional
  exact ⟨Space MichaelTower.core L, inferInstance, inferInstance, pseudo hg,
    not_monolithic out continuous_out injective_out hd fun _ hx ↦ open_singleton hx⟩

end TopologyByExample.OpenProblems.Resolved.CpTower
