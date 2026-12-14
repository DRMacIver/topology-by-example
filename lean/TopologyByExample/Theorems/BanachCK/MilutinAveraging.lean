/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.MilutinStages
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.Metrizable.Urysohn

/-!
# Miljutin's averaging operator and `C(K) ◁ C(ℕ → Fin 3)`

With the stage operators `U_n : C(W) →L C(Q)` of `MilutinStages` (`W = ℕ → Fin 3`,
`Q = ℕ → [0, 1]`), the sequence `U_n f` is Cauchy in `C(Q)`, uniformly in `n`, because a continuous
function on `W` has small oscillation on long cylinders. Its limit defines a linear operator
`U : C(W) →L C(Q)` of norm at most `1`.

The heart of the matter is the *fibre property* (`avgOp_eq_of_fibre`): if `F ∈ C(W)` is constant,
equal to `c`, on the fibre `Φ⁻¹(t)` of the continuous surjection `Φ : W → Q`, then `U F (t) = c`.
In particular `U (g ∘ Φ) = g` for all `g ∈ C(Q)`, so that `C(Q)` is complemented in `C(W)`.

Every compact metrizable space `K` embeds in `Q` (the Hilbert cube), and `Φ⁻¹(K)` is a closed
subset of `W`, hence a retract of `W`. Combining the retraction with `U` gives the main theorem:
`C(K)` is isomorphic to a complemented subspace of `C(ℕ → Fin 3)` for every nonempty compact
metrizable `K`.

## Main declarations

* `Milutin.phi`: the continuous surjection `W → Q`.
* `Milutin.avgOp`: the averaging operator `U`.
* `Milutin.avgOp_eq_of_fibre`: the fibre property.
* `BanachCK.hasComplementedEmbedding_cantorTernary`: `C(K) ◁ C(ℕ → Fin 3)`.

## References

S. Z. Ditor, *On a lemma of Milutin concerning averaging operators in continuous function spaces*,
Trans. Amer. Math. Soc. 149 (1970), 443–452; A. Pełczyński, *Linear extensions, linear averagings,
and their applications to linear topological classification of spaces of continuous functions*,
Dissertationes Math. 58 (1968).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Finset Set Topology Filter

namespace TopologyByExample

namespace BanachCK

namespace Milutin

noncomputable section

/-- The continuous surjection `Φ : (ℕ → Fin 3) → (ℕ → [0, 1])`, `Φ z i = ψ (coord z i)`. -/
def phi (z : ℕ → Fin 3) : ℕ → unitInterval := fun i => ⟨digitValue (coord z i),
  digitValue_mem_Icc _⟩

theorem continuous_phi : Continuous phi := by
  refine continuous_pi fun i => Continuous.subtype_mk ?_ _
  exact continuous_digitValue.comp (continuous_pi fun k => continuous_apply _)

/-- Assemble a family of digit sequences `d i` into a single point of `ℕ → Fin 3`. -/
def assemble (d : ℕ → ℕ → Fin 3) : ℕ → Fin 3 := fun m => d m.unpair.1 m.unpair.2

theorem coord_assemble (d : ℕ → ℕ → Fin 3) (i : ℕ) : coord (assemble d) i = d i := by
  funext k
  simp [coord, assemble, Nat.unpair_pair]

theorem exists_not_pair_lt (n i : ℕ) : ∃ k, ¬ Nat.pair i k < n :=
  ⟨n, not_lt.2 (Nat.right_le_pair i n)⟩

/-- The smallest `k` with `Nat.pair i k ≥ n`. -/
def len (n i : ℕ) : ℕ := Nat.find (exists_not_pair_lt n i)

theorem lt_len_iff {n i k : ℕ} : k < len n i ↔ Nat.pair i k < n := by
  constructor
  · intro h
    exact not_not.1 (Nat.find_min (exists_not_pair_lt n i) h)
  · intro h
    by_contra hk
    have hspec : ¬ Nat.pair i (len n i) < n := Nat.find_spec (exists_not_pair_lt n i)
    have hle : len n i ≤ k := not_lt.1 hk
    rcases hle.eq_or_lt with heq | hlt
    · exact hspec (by rw [heq]; exact h)
    · exact hspec (lt_trans (Nat.pair_lt_pair_right i hlt) h)

/-- If the stage weight of `z₀` is positive at `t`, there is a point `z` of the fibre `Φ⁻¹(t)`
agreeing with `z₀` on the first `n` positions. -/
theorem exists_fibre_point {n : ℕ} {z₀ : ℕ → Fin 3} {t : ℕ → unitInterval}
    (h : 0 < stage n z₀ fun i => (t i : ℝ)) :
    ∃ z : ℕ → Fin 3, phi z = t ∧ ∀ m < n, z m = z₀ m := by
  have hgood : ∀ i, DigitGood (coord z₀ i) (t i) (len n i) := by
    intro i k hk
    have hm : Nat.pair i k < n := lt_len_iff.1 hk
    have := stage_pos_iff.1 h _ hm
    simpa [posWeight, Nat.unpair_pair, coord] using this
  have hex : ∀ i, ∃ d : ℕ → Fin 3, (∀ k < len n i, d k = coord z₀ i k) ∧ digitValue d = t i :=
    fun i => exists_digit_continuation (t i).property (hgood i)
  choose d hd1 hd2 using hex
  refine ⟨assemble d, ?_, ?_⟩
  · funext i
    apply Subtype.ext
    simp only [phi, coord_assemble, hd2]
  · intro m hm
    have hm' : Nat.pair m.unpair.1 m.unpair.2 = m := Nat.pair_unpair m
    have hk : m.unpair.2 < len n m.unpair.1 := lt_len_iff.2 (by rw [hm']; exact hm)
    have := hd1 m.unpair.1 m.unpair.2 hk
    simp only [assemble]
    rw [this]
    simp only [coord, hm']

/-- `Φ` is surjective. -/
theorem phi_surjective : Function.Surjective phi := by
  intro t
  have hex : ∀ i, ∃ d : ℕ → Fin 3, digitValue d = t i := fun i => by
    obtain ⟨d, -, hd⟩ := exists_digit_continuation (d := fun _ => 0) (t i).property (m := 0)
      (fun k hk => absurd hk (Nat.not_lt_zero _))
    exact ⟨d, hd⟩
  choose d hd using hex
  refine ⟨assemble d, funext fun i => Subtype.ext ?_⟩
  simp only [phi, coord_assemble, hd]

/-! ### The averaging operator -/

theorem cauchySeq_stageOp (f : C(ℕ → Fin 3, ℝ)) : CauchySeq fun n => stageOp n f := by
  rw [Metric.cauchySeq_iff']
  intro ε hε
  obtain ⟨N, hN⟩ := exists_forall_norm_stageOp_sub_le f (half_pos hε)
  refine ⟨N, fun n hn => ?_⟩
  rw [dist_eq_norm]
  exact lt_of_le_of_lt (hN N le_rfl n hn) (half_lt_self hε)

/-- The limit `U f = lim U_n f` in `C(Q)`. -/
def avgFun (f : C(ℕ → Fin 3, ℝ)) : C(ℕ → unitInterval, ℝ) :=
  (cauchySeq_tendsto_of_complete (cauchySeq_stageOp f)).choose

theorem tendsto_stageOp (f : C(ℕ → Fin 3, ℝ)) :
    Tendsto (fun n => stageOp n f) atTop (𝓝 (avgFun f)) :=
  (cauchySeq_tendsto_of_complete (cauchySeq_stageOp f)).choose_spec

theorem norm_avgFun_le (f : C(ℕ → Fin 3, ℝ)) : ‖avgFun f‖ ≤ ‖f‖ := by
  refine le_of_tendsto (tendsto_stageOp f).norm (Eventually.of_forall fun n => ?_)
  exact (stageOp n).le_of_opNorm_le (norm_stageOp_le n) f |>.trans (by simp)

/-- (U7.) The averaging operator `U : C(W) →L C(Q)`, `U f = lim U_n f`, of norm at most `1`. -/
def avgOp : C(ℕ → Fin 3, ℝ) →L[ℝ] C(ℕ → unitInterval, ℝ) :=
  LinearMap.mkContinuous
    { toFun := avgFun
      map_add' := fun f g => tendsto_nhds_unique (tendsto_stageOp (f + g))
        (by simpa using (tendsto_stageOp f).add (tendsto_stageOp g))
      map_smul' := fun c f => tendsto_nhds_unique (tendsto_stageOp (c • f))
        (by simpa using (tendsto_stageOp f).const_smul c) } 1
    (fun f => by rw [one_mul]; exact norm_avgFun_le f)

theorem avgOp_apply (f : C(ℕ → Fin 3, ℝ)) : avgOp f = avgFun f := rfl

theorem norm_avgOp_le : ‖avgOp‖ ≤ 1 := LinearMap.mkContinuous_norm_le _ zero_le_one _

theorem tendsto_stageOp_apply (f : C(ℕ → Fin 3, ℝ)) (t : ℕ → unitInterval) :
    Tendsto (fun n => stageOp n f t) atTop (𝓝 (avgOp f t)) :=
  ((continuous_eval_const t).tendsto _).comp (tendsto_stageOp f)

/-- (D5.) The fibre property: if `F` is constant, equal to `c`, on the fibre `Φ⁻¹(t)`, then
`U F (t) = c`. -/
theorem avgOp_eq_of_fibre (F : C(ℕ → Fin 3, ℝ)) (t : ℕ → unitInterval) (c : ℝ)
    (hF : ∀ z, phi z = t → F z = c) : avgOp F t = c := by
  refine tendsto_nhds_unique (tendsto_stageOp_apply F t) ?_
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨N, hN⟩ := exists_forall_agree_lt F (half_pos hε)
  refine ⟨N, fun n hn => ?_⟩
  rw [Real.dist_eq, stageOp_apply]
  have hsum : c = ∑ a : Fin n → Fin 3, stage n (extend a) (fun i => (t i : ℝ)) * c := by
    rw [← Finset.sum_mul, sum_stage_eq_one, one_mul]
  have key : |∑ a : Fin n → Fin 3, stage n (extend a) (fun i => (t i : ℝ)) *
      (F (extend a) - c)| ≤ ε / 2 := by
    refine abs_sum_stage_mul_le n _ (G := fun z => F z - c) fun a hpos => ?_
    obtain ⟨z, hz, hzagree⟩ := exists_fibre_point hpos
    have h1 := hN (extend a) z fun m hm => (hzagree m (lt_of_lt_of_le hm hn)).symm
    have h2 := hF z hz
    change |F (extend a) - c| ≤ ε / 2
    rw [← h2]
    exact h1.le
  have : ∑ a : Fin n → Fin 3, stage n (extend a) (fun i => (t i : ℝ)) * F (extend a) - c =
      ∑ a : Fin n → Fin 3, stage n (extend a) (fun i => (t i : ℝ)) * (F (extend a) - c) := by
    simp_rw [mul_sub, Finset.sum_sub_distrib]
    rw [← hsum]
  rw [this]
  linarith

/-! ### Retractions and the embedding of `C(K)` -/

/-- Every nonempty closed subset of `ℕ → Fin 3` is a retract of it. -/
theorem exists_retraction {s : Set (ℕ → Fin 3)} (hs : IsClosed s) (hne : s.Nonempty) :
    ∃ r : C(ℕ → Fin 3, ℕ → Fin 3), (∀ x ∈ s, r x = x) ∧ ∀ x, r x ∈ s := by
  let _ : MetricSpace (ℕ → Fin 3) := PiNat.metricSpace
  obtain ⟨f, hf1, hf2, hf3⟩ := PiNat.exists_lipschitz_retraction_of_isClosed
    (E := fun _ : ℕ => Fin 3) hs hne
  exact ⟨⟨f, hf3.continuous⟩, hf1, fun x => hf2.le ⟨x, rfl⟩⟩

end

end Milutin

open Milutin in
/-- **Miljutin's lemma** (complemented form). For every nonempty compact metrizable space `K`,
`C(K)` is isomorphic to a complemented subspace of `C(ℕ → Fin 3)`. -/
theorem hasComplementedEmbedding_of_compact_metrizable {K : Type*} [TopologicalSpace K]
    [CompactSpace K] [TopologicalSpace.MetrizableSpace K] [Nonempty K] :
    HasComplementedEmbedding ℝ C(K, ℝ) C(ℕ → Fin 3, ℝ) := by
  let _ : MetricSpace K := TopologicalSpace.metrizableSpaceMetric K
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := K)
  let Z : Set (ℕ → Fin 3) := phi ⁻¹' range e
  have hZc : IsClosed Z := (isCompact_range he.continuous).isClosed.preimage continuous_phi
  obtain ⟨x₀⟩ := ‹Nonempty K›
  obtain ⟨z₀, hz₀⟩ := phi_surjective (e x₀)
  have hZne : Z.Nonempty := ⟨z₀, ⟨x₀, hz₀.symm⟩⟩
  obtain ⟨r, hr1, hr2⟩ := exists_retraction hZc hZne
  let e' : K ≃ₜ range e := he.toHomeomorph
  let ψ : C(ℕ → Fin 3, K) :=
    ⟨fun w => e'.symm ⟨phi (r w), hr2 w⟩, e'.symm.continuous.comp
      (Continuous.subtype_mk (continuous_phi.comp r.continuous) _)⟩
  let eC : C(K, ℕ → unitInterval) := ⟨e, he.continuous⟩
  refine ⟨{ embed := compCLM ψ, proj := (compCLM eC).comp avgOp, proj_comp_embed := ?_ }⟩
  ext g x
  change avgOp (g.comp ψ) (e x) = g x
  refine avgOp_eq_of_fibre (g.comp ψ) (e x) (g x) fun z hz => ?_
  have hzZ : z ∈ Z := ⟨x, hz.symm⟩
  have hrz : r z = z := hr1 z hzZ
  change g (e'.symm ⟨phi (r z), hr2 z⟩) = g x
  congr 1
  rw [Homeomorph.symm_apply_eq]
  apply Subtype.ext
  simp only [hrz, hz]
  rfl

end BanachCK

end TopologyByExample
