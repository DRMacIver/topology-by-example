/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import all TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart05
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs

/-!
# Generic translations on products of projective lines

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Matrix Pointwise

namespace TopologyByExample.OpenProblems.Resolved.ProjectiveBlockTranslations

open HomeomorphismProfiles
open Solutions.AgyHomeoBlockActions Solutions.AgyHomeoBlockActions.ActionData

variable {K : Type} [Field K]

private def tr (x : K) : PGL2 K :=
  let a := mkGL2 1 x 0 1 (by simp)
  ⟨mobiusHom K a, ⟨a, rfl⟩⟩

private theorem act (x y : K) : (tr x).val (some y) = some (y + x) := by
  simp [tr, mkGL2, mobiusHom, mobiusFun]

private theorem fix (x : K) : (tr x).val none = none := by
  simp [tr, mkGL2, mobiusHom, mobiusFun]

private theorem ne : tr (1 : K) ≠ 1 := by
  intro h
  have hh := act (1 : K) 0
  rw [h] at hh
  simp at hh

variable [Countable K] [Infinite K]

private theorem failure (R : (pgl2ProdData K).RigidSeed) :
    ¬ CompactOpenHomeoGroup ((pgl2ProdData K).BU R) := by
  classical
  let D := pgl2ProdData K
  let L : Filter (D.BU R) := (cofinite : Filter D.G).bind fun g ↦
    Filter.map (fun s : R.S ↦ (⟨g • s.val⟩ : D.BU R)) (BU.freeU D R)
  have : Infinite D.G := D.infinite_G
  have hL : L.NeBot := by
    rw [neBot_iff, Ne, ← empty_mem_iff_bot]
    intro h
    obtain ⟨g, hg⟩ := (eventually_bind.mp (show ∀ᶠ _ in L, False from h)).exists
    exact hg.exists.choose_spec
  have gen (U : Set (D.BU R)) (ho : IsOpen U) (hu : U.Nonempty) :
      ∀ᶠ z in L, z ∈ U := eventually_bind.mpr (ho.1 hu)
  have moves (a : D.G) (ha : a ≠ 1) : ∀ᶠ z in L, a • z.val ≠ z.val := by
    apply eventually_bind.mpr
    refine Eventually.of_forall fun g ↦ ?_
    rw [eventually_map]
    let b := g⁻¹ * a * g
    have hb : b ≠ 1 := by
      intro h
      apply ha
      exact mul_right_cancel (show a * g = 1 * g by
        simpa [b, mul_assoc] using congrArg (g * ·) h)
    have hfin := (R.almost_disj b hb).preimage (Subtype.val_injective (p := fun x ↦ x ∈ R.S)).injOn
    have : Infinite R.S := R.infinite.to_subtype
    apply Ultrafilter.of_le cofinite
    change {s : R.S | a • (g • s.val) ≠ g • s.val}ᶜ.Finite
    refine hfin.subset fun s hs ↦ ⟨⟨s.val, s.property, ?_⟩, s.property⟩
    have e : a • (g • s.val) = g • s.val := not_not.mp hs
    simp [b, mul_smul, e]
  have good : ∀ᶠ z in L, ∃ u v : K, z.val = (some u, some v) := by
    filter_upwards [moves (tr 1, 1) (fun h ↦ ne (congrArg Prod.fst h)),
      moves (1, tr 1) (fun h ↦ ne (congrArg Prod.snd h))] with z h k
    rcases z with ⟨⟨a, b⟩⟩
    cases a with
    | none => exact (h (Prod.ext (fix _) rfl)).elim
    | some a =>
      cases b with
      | none => exact (k (Prod.ext rfl (fix _))).elim
      | some b => exact ⟨a, b, rfl⟩
  choose f hf using fun p : Option K ↦ (pgl2Data K).transitive p none
  let F (p : Option K) (z : D.BU R) : D.G :=
    (tr (z.val.1.getD 0) * f p, tr (z.val.2.getD 0) * f p)
  let M : Filter D.G := cofinite.bind fun p ↦ Filter.map (F p) L
  have hM : M.NeBot := by
    rw [neBot_iff, Ne, ← empty_mem_iff_bot]
    intro h
    obtain ⟨p, hp⟩ := (eventually_bind.mp (show ∀ᶠ _ in M, False from h)).exists
    exact hp.exists.choose_spec
  let : TopologicalSpace (D.BU R ≃ₜ D.BU R) := compactOpenHomeoTopology (D.BU R)
  have tend (b : D.G) : Tendsto (D.buAct R) M (𝓝 (D.buAct R b)) := by
    rw [nhds_induced, tendsto_comap_iff]
    apply ContinuousMap.tendsto_nhds_compactOpen.mpr
    intro A ha U hu hsub
    change ∀ᶠ g in M, ∀ z ∈ A, D.buAct R g z ∈ U
    apply (eventually_all_finite (D.bu_compact_finite R ha)).mpr
    rintro ⟨⟨x, y⟩⟩ hz
    apply eventually_bind.mpr
    filter_upwards [show ∀ᶠ p in cofinite, p ≠ x from by simp,
      show ∀ᶠ p in cofinite, p ≠ y from by simp] with p hx hy
    have finite (q) (hq : p ≠ q) : ∃ a, (f p).val q = some a := by
      cases e : (f p).val q with
      | none => exact (hq ((f p).val.injective ((hf p).trans e.symm))).elim
      | some a => exact ⟨a, rfl⟩
    obtain ⟨a, ea⟩ := finite _ hx
    obtain ⟨c, ec⟩ := finite _ hy
    let t := D.buAct R (tr a, tr c)
    rw [eventually_map]
    filter_upwards [good, gen (t ⁻¹' U) (hu.preimage t.continuous)
      ⟨t.symm (D.buAct R b ⟨(x, y)⟩), by rw [mem_preimage, t.apply_symm_apply]; exact hsub hz⟩]
      with z h hh
    obtain ⟨u, v, he⟩ := h
    suffices D.buAct R (F p z) ⟨(x, y)⟩ = t z by rwa [this]
    apply BU.ext'
    change ((tr _).val ((f p).val x), (tr _).val ((f p).val y)) =
      ((tr a).val z.val.1, (tr c).val z.val.2)
    simp [ea, ec, he, act, add_comm]
  intro hc
  have := D.bu_t1 R
  have : T1Space (D.BU R ≃ₜ D.BU R) := t1Space_of_injective_of_continuous
    (f := Homeomorph.toContinuousMap)
    (fun _ _ h ↦ Homeomorph.ext fun x ↦ DFunLike.congr_fun h x) continuous_induced_dom
  let b : D.G := (tr 1, 1)
  have ht := (hc.continuous_comp.tendsto _).comp
    ((tend b).prodMk_nhds ((hc.continuous_symm.tendsto _).comp (tend 1)))
  have he : Homeomorph.refl (D.BU R) = (D.buAct R b).trans (D.buAct R 1).symm := by
    apply (tendsto_const_nhds_iff (l := M)).mp
    simpa only [comp_apply, comp_def, Homeomorph.self_trans_symm] using ht
  apply ne (K := K)
  apply_fun (fun e : D.BU R ≃ₜ D.BU R ↦ (e ⟨(some 0, none)⟩).val.1) at he
  change some 0 = (tr 1).val (some 0) at he
  simp [act] at he

/-- The ultrafilter construction over the algebraic closure of the binary field. -/
public theorem op6417 : HomeomorphismProfile00101011001110001001000 := by
  let D := pgl2ProdData F2Bar
  obtain ⟨R⟩ := D.exists_rigidSeed
  obtain ⟨a, b, h⟩ := pgl2_not_abelian (K := F2Bar)
  refine ⟨D.BU R, inferInstance, D.bu_countableHomeo R, D.bu_finitelyManyOrbits R,
    D.bu_not_abelian R ⟨(a, 1), (b, 1), fun he ↦ h (congrArg Prod.fst he)⟩,
    D.bu_torsion R ?_, failure R, D.bu_hfpp R ?_, D.bu_not_t2 R,
    (D.bu_connected R).toPreconnectedSpace, D.bu_t1 R, D.bu_not_compact R,
    D.bu_bihomogeneous R pgl2Prod_bihomogeneous,
    D.bu_not_stronglyTwoHomogeneous R pgl2Prod_not_s2h, D.bu_not_slh R⟩
  · intro g
    obtain ⟨n, hn, en⟩ := pgl2_f2Bar_torsion g.1
    obtain ⟨m, hm, em⟩ := pgl2_f2Bar_torsion g.2
    refine ⟨n*m, Nat.mul_pos hn hm, Prod.ext ?_ ?_⟩
    · change g.1 ^ (n * m) = 1
      rw [pow_mul, en, one_pow]
    · change g.2 ^ (n * m) = 1
      rw [Nat.mul_comm, pow_mul, em, one_pow]
  · intro g
    obtain ⟨x, hx⟩ := pgl2_hfpp g.1
    obtain ⟨y, hy⟩ := pgl2_hfpp g.2
    exact ⟨(x, y), Prod.ext hx hy⟩

/-- The corresponding construction over the algebraic numbers. -/
public theorem op6381 : HomeomorphismProfile00100011001110001001000 := by
  let D := pgl2ProdData QBar
  obtain ⟨R⟩ := D.exists_rigidSeed
  obtain ⟨a, b, h⟩ := pgl2_not_abelian (K := QBar)
  obtain ⟨u, hu⟩ := pgl2_qBar_not_torsion
  refine ⟨D.BU R, inferInstance, D.bu_countableHomeo R, D.bu_finitelyManyOrbits R,
    D.bu_not_abelian R ⟨(a, 1), (b, 1), fun he ↦ h (congrArg Prod.fst he)⟩,
    D.bu_not_torsion R ⟨(u, 1), fun n hn he ↦ hu n hn (by
      exact congrArg Prod.fst he)⟩, failure R, D.bu_hfpp R ?_, D.bu_not_t2 R,
    (D.bu_connected R).toPreconnectedSpace, D.bu_t1 R, D.bu_not_compact R,
    D.bu_bihomogeneous R pgl2Prod_bihomogeneous,
    D.bu_not_stronglyTwoHomogeneous R pgl2Prod_not_s2h, D.bu_not_slh R⟩
  intro g
  obtain ⟨x, hx⟩ := pgl2_hfpp g.1
  obtain ⟨y, hy⟩ := pgl2_hfpp g.2
  exact ⟨(x, y), Prod.ext hx hy⟩

assert_standard_axioms op6381
assert_standard_axioms op6417

end TopologyByExample.OpenProblems.Resolved.ProjectiveBlockTranslations
