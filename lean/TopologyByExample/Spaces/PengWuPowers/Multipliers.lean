/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Extension
public import TopologyByExample.Theorems.SparseTwin007

/-!
# A countable dense subgroup with injective evaluations

Take an increasing sequence of faithful subgroups. Its union contains arbitrarily close
pointwise approximations to every term of a fixed dense sequence in the product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.PengWuPowers

open Cardinal

theorem separable_product : SeparableSpace (OmegaOne → ℝ) := by
  have h : #OmegaOne ≤ #(ℕ → Bool) := by
    rw [mk_omegaOne, mk_arrow, lift_id, lift_id, mk_bool, mk_eq_aleph0, two_power_aleph0]
    exact aleph_one_le_continuum
  obtain ⟨e⟩ := h
  exact OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective

theorem dense_stage : ∃ S : Stage, Dense (S.group : Set (OmegaOne → ℝ)) := by
  have : SeparableSpace (OmegaOne → ℝ) := separable_product
  obtain ⟨d, hd⟩ := exists_dense_seq (OmegaOne → ℝ)
  let p := Nat.pairEquiv.symm
  have step (i : ℕ) (S : Stage) :
      ∃ T : Stage, S.group ≤ T.group ∧ ∃ f ∈ T.group, ∀ a,
        dist (f a) (d (p i).1 a) < 1 / ((p i).2 + 1 : ℝ) :=
    S.extend _ (by positivity)
  choose next hle hnext using step
  let S : ℕ → Stage := Nat.rec Stage.start next
  let G (i : ℕ) := (S i).group
  have hm : Monotone G := monotone_nat_of_le_succ (fun i ↦ hle i (S i))
  let H := ⨆ i, G i
  have he : (H : Set (OmegaOne → ℝ)) = ⋃ i, (G i : Set (OmegaOne → ℝ)) :=
    AddSubgroup.coe_iSup_of_directed hm.directed_le
  have hc : Countable H := by
    change Countable (H : Set (OmegaOne → ℝ))
    rw [countable_coe_iff, he]
    exact countable_iUnion fun i ↦ countable_coe_iff.mp (S i).countable
  have hf : ∀ f ∈ H, ∀ a, f a = 0 → f = 0 := by
    intro f h
    obtain ⟨i, hi⟩ := mem_iUnion.mp (he ▸ (show f ∈ (H : Set (OmegaOne → ℝ)) from h))
    exact (S i).faithful f hi
  have h₁ : 1 ∈ H := (le_iSup G 0) (S 0).one
  refine ⟨⟨H, hc, h₁, hf⟩, fun x ↦ ?_⟩
  suffices hs : range d ⊆ closure (H : Set (OmegaOne → ℝ)) from
    closure_minimal hs isClosed_closure (hd x)
  rintro _ ⟨k, rfl⟩
  have aux (m : ℕ) : ∃ f ∈ H, ∀ a, dist (f a) (d k a) < 1 / (m + 1 : ℝ) := by
    let i := Nat.pairEquiv (k, m)
    obtain ⟨f, h, hu⟩ := hnext i (S i)
    refine ⟨f, le_iSup G (i + 1) (show f ∈ G (i + 1) from h), ?_⟩
    simpa only [p, i, Equiv.symm_apply_apply] using hu
  choose f hf hu using aux
  refine mem_closure_of_tendsto (f := f) (b := atTop) ?_ (Eventually.of_forall hf)
  rw [tendsto_pi_nhds]
  intro a
  rw [tendsto_iff_dist_tendsto_zero]
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    tendsto_one_div_add_atTop_nhds_zero_nat (fun _ ↦ dist_nonneg) (fun m ↦ (hu m a).le)

/-- The countable family of coefficient functions. -/
def coeff : AddSubgroup (OmegaOne → ℝ) := dense_stage.choose.group

instance : Countable coeff := dense_stage.choose.countable

theorem coeff_dense : Dense (coeff : Set (OmegaOne → ℝ)) := dense_stage.choose_spec

/-- The identity multiplier. -/
def unit : coeff := ⟨1, dense_stage.choose.one⟩

theorem coeff_ne {f : coeff} (hf : f ≠ 0) (a : OmegaOne) : f.val a ≠ 0 :=
  fun h ↦ hf (Subtype.ext (dense_stage.choose.faithful _ f.property a h))

variable {k : ℕ}

/-- Evaluate each component of a vector of multipliers on the same row. -/
def sample (v : Fin k → coeff) (a : OmegaOne) : Fin k → ℝ := fun i ↦ (v i).val a

theorem sample_zero (a : OmegaOne) : sample (k := k) 0 a = 0 := rfl

theorem sample_ne {v : Fin k → coeff} (hv : v ≠ 0) (a : OmegaOne) : sample v a ≠ 0 := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hv
  exact fun h ↦ coeff_ne hi a (congrFun h i)

end TopologyByExample.PengWuPowers
