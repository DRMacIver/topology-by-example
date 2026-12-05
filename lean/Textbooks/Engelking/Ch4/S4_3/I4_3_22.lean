import Engelking.Glossary.Ch4
import Engelking.Ch2.S2_3.I2_3_22
open Set Topology
namespace Engelking

universe u

open Classical in
/-- Auxiliary: the distance from `x` to `F`, with the convention that it is `1` when `F` is empty
(so that it is positive everywhere in that case). -/
private noncomputable def dposAux {Y : Type*} [MetricSpace Y] (F : Set Y) (x : Y) : ℝ :=
  if F.Nonempty then Metric.infDist x F else 1

private lemma dposAux_continuous {Y : Type*} [MetricSpace Y] (F : Set Y) :
    Continuous (dposAux F) := by
  unfold dposAux
  split_ifs with h
  · exact Metric.continuous_infDist_pt F
  · exact continuous_const

private lemma dposAux_pos_of_notMem {Y : Type*} [MetricSpace Y] {F : Set Y} (hF : IsClosed F)
    {x : Y} (hx : x ∉ F) : 0 < dposAux F x := by
  unfold dposAux
  split_ifs with h
  · exact (hF.notMem_iff_infDist_pos h).1 hx
  · exact one_pos

private lemma dposAux_eq_zero_of_mem {Y : Type*} [MetricSpace Y] {F : Set Y} {x : Y}
    (hx : x ∈ F) : dposAux F x = 0 := by
  unfold dposAux
  simp [Set.nonempty_of_mem hx, Metric.infDist_zero_of_mem hx]

/-- Engelking 4.3.22. Every `G_δ`-subset `A` of a metrizable space `X` is homeomorphic to a closed subspace
of the product `X × ℝ^ℕ₀`, where `ℝ^ℕ₀` is the Cartesian product of countably many copies of `ℝ`. -/
theorem nonempty_homeomorph_closed_subspace_prod_RN0_of_isGδ {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) {A : Set X} (hA : IsGδ A) :
    ∃ C : Set (X × (ℕ → ℝ)), IsClosed C ∧ Nonempty (A ≃ₜ C) := by
  obtain ⟨ρ, hρ, hτ⟩ := hX
  subst hτ
  let _ : MetricSpace X := hρ.toMetricSpace
  rw [← IsMetric.toMetricSpace_topology hρ] at hA ⊢
  -- Write `A = ⋂ n, U n` with `U n` open; the complement is `⋃ n, (U n)ᶜ`.
  obtain ⟨U, hUo, rfl⟩ := isGδ_iff_eq_iInter_nat.1 hA
  -- The functions `f_i(x) = ρ(x, (U i)ᶜ)`, which are positive exactly on `U i`.
  have hpos : ∀ a ∈ ⋂ n, U n, ∀ i, 0 < dposAux (U i)ᶜ a := by
    intro a ha i
    exact dposAux_pos_of_notMem (hUo i).isClosed_compl (fun h => h (mem_iInter.1 ha i))
  -- A point `p` of the graph-like set has its first coordinate in `A`.
  have hmemC : ∀ p : X × (ℕ → ℝ), (∀ i, p.2 i * dposAux (U i)ᶜ p.1 = 1) → p.1 ∈ ⋂ n, U n := by
    intro p hp
    refine mem_iInter.2 fun i => ?_
    by_contra hi
    have h0 : dposAux (U i)ᶜ p.1 = 0 := dposAux_eq_zero_of_mem (mem_compl hi)
    have h1 := hp i
    rw [h0, mul_zero] at h1
    exact zero_ne_one h1
  refine ⟨{p : X × (ℕ → ℝ) | ∀ i, p.2 i * dposAux (U i)ᶜ p.1 = 1}, ?_, ⟨?_⟩⟩
  · have hset : {p : X × (ℕ → ℝ) | ∀ i, p.2 i * dposAux (U i)ᶜ p.1 = 1} =
        ⋂ i, {p : X × (ℕ → ℝ) | p.2 i * dposAux (U i)ᶜ p.1 = 1} := by
      ext p
      simp
    rw [hset]
    refine isClosed_iInter fun i => isClosed_eq ?_ continuous_const
    exact ((continuous_apply i).comp continuous_snd).mul
      ((dposAux_continuous _).comp continuous_fst)
  · exact
    { toFun := fun a => ⟨((a : X), fun i => 1 / dposAux (U i)ᶜ (a : X)), by
        simp only [Set.mem_ofPred_eq]
        exact fun i => one_div_mul_cancel (hpos (a : X) a.2 i).ne'⟩
      invFun := fun p => ⟨p.1.1, hmemC p.1 p.2⟩
      left_inv := fun a => Subtype.ext rfl
      right_inv := fun p => by
        apply Subtype.ext
        refine Prod.ext rfl ?_
        funext i
        have hp : p.1.2 i * dposAux (U i)ᶜ p.1.1 = 1 := p.2 i
        have hne : dposAux (U i)ᶜ p.1.1 ≠ 0 := (hpos _ (hmemC p.1 p.2) i).ne'
        show 1 / dposAux (U i)ᶜ p.1.1 = p.1.2 i
        rw [div_eq_iff hne]
        exact hp.symm
      continuous_toFun := by
        refine Continuous.subtype_mk (continuous_subtype_val.prodMk
          (continuous_pi fun i => ?_)) _
        exact continuous_const.div ((dposAux_continuous _).comp continuous_subtype_val)
          fun a => (hpos (a : X) a.2 i).ne'
      continuous_invFun := (continuous_fst.comp continuous_subtype_val).subtype_mk _ }

end Engelking
