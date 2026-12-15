/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.ErdosClopen
public import TopologyByExample.Theorems.NormInfinityEmbedding
public import TopologyByExample.Theorems.DispersionPoint
public import Mathlib.Topology.Baire.Lemmas

/-!
# Erdős space with a point at infinity

The space `TopologyByExample.ErdosInfinity`.

Let `E` be Erdős space, the rational-coordinate points of `ℓ²`. Adjoin a point `∞` whose
neighbourhoods are the complements of bounded sets, realised as a subspace of `ℓ² × ℝ` by the
normalised graph embedding `x ↦ ((1 + ‖x‖)⁻² x, (1 + ‖x‖)⁻¹)` together with the origin. The result
`X` is a separable metric space.

* Every nonempty clopen subset of `E` is unbounded: after a translation and a multiplication by a
  large natural number, a bounded clopen set containing a point would become a clopen
  neighbourhood of `0` inside the unit ball, which is impossible (`ErdosSpace.not_clopen_small`).
  Hence a clopen subset of `X` missing `∞` is empty, and `X` is connected.
* `X \ {∞}` is homeomorphic to `E`, which is totally disconnected; so `∞` is a dispersion point
  and `X` is biconnected.
* `X \ {∞}` is open in `X` and homeomorphic to `E`, which is meagre in itself; an open subspace of
  a Baire space is Baire, so `X` is not a Baire space.

This follows the construction of the library's `CompleteErdosInfinity`, with rational Erdős space
in place of complete Erdős space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped lp

namespace TopologyByExample

open ErdosSpace

namespace ErdosInfinity

/-- Every nonempty clopen subset of Erdős space is unbounded. -/
theorem not_clopen_bounded {V : Set ErdosSpace} (hV : IsClopen V) {a : ErdosSpace} (ha : a ∈ V)
    (R : ℝ) (hb : ∀ x ∈ V, ‖x‖ ≤ R) : False := by
  obtain ⟨N, hN⟩ := exists_nat_gt (R + ‖a‖)
  let g : ErdosSpace → ErdosSpace := fun y ↦ a + N • y
  have hg : Continuous g := continuous_const.add (continuous_nsmul N)
  refine not_clopen_small (hV.preimage hg) (by simpa [g] using ha) fun y hy ↦ ?_
  have h1 : ‖a + N • y‖ ≤ R := hb _ hy
  have h2 : ‖N • y‖ = N * ‖y‖ := by
    change ‖((N • y : ErdosSpace) : ℓ²(ℕ, ℝ))‖ = N * ‖(y : ℓ²(ℕ, ℝ))‖
    rw [AddSubgroup.coe_nsmul, ← Nat.cast_smul_eq_nsmul ℝ, norm_smul, Real.norm_natCast]
  have h3 : ‖N • y‖ ≤ R + ‖a‖ := by
    have := norm_sub_le (a + N • y) a
    rw [add_sub_cancel_left] at this
    linarith
  have hNpos : (0 : ℝ) < N := lt_of_le_of_lt (by linarith [hb a ha, norm_nonneg a]) hN
  rw [h2] at h3
  by_contra hy1
  have : (N : ℝ) * 1 ≤ N * ‖y‖ := mul_le_mul_of_nonneg_left (not_lt.1 hy1) hNpos.le
  linarith

/-- The underlying set of Erdős space in `ℓ²`. -/
def carrier : Set ℓ²(ℕ, ℝ) := {x | ∀ n, ∃ q : ℚ, x n = q}

end ErdosInfinity

/-- Erdős space together with a point at infinity. -/
def ErdosInfinity : Type :=
  {z : ℓ²(ℕ, ℝ) × ℝ // z ∈ NormInfinity.extension ErdosInfinity.carrier}

namespace ErdosInfinity

/-- The metric inherited from `ℓ² × ℝ`. -/
instance : MetricSpace ErdosInfinity := inferInstanceAs (MetricSpace (Subtype _))

/-- The added point at infinity. -/
def point : ErdosInfinity := ⟨0, Or.inl rfl⟩

/-- Include an Erdős point. -/
def ofErdos (x : ErdosSpace) : ErdosInfinity :=
  ⟨NormInfinity.embed x.val, Or.inr ⟨x.val, x.property, rfl⟩⟩

/-- The inclusion of Erdős space is continuous. -/
theorem continuous_ofErdos : Continuous ofErdos :=
  (NormInfinity.continuous_embed.comp continuous_subtypeVal).subtype_mk _

/-- The inclusion of Erdős space is injective. -/
theorem ofErdos_injective : Function.Injective ofErdos := fun _ _ h ↦
  Subtype.ext (NormInfinity.embed_injective (congrArg Subtype.val h))

/-- No Erdős point is the point at infinity. -/
theorem ofErdos_ne_point (x : ErdosSpace) : ofErdos x ≠ point := fun h ↦
  NormInfinity.embed_ne_zero x.val (congrArg Subtype.val h)

/-- Every point is the point at infinity or an Erdős point. -/
theorem eq_point_or_mem_range (z : ErdosInfinity) : z = point ∨ z ∈ range ofErdos := by
  rcases z.property with hz | ⟨x, hx, he⟩
  · exact Or.inl (Subtype.ext hz)
  · exact Or.inr ⟨⟨x, hx⟩, Subtype.ext he⟩

/-- The distance from an Erdős point to the point at infinity. -/
theorem dist_ofErdos_point (x : ErdosSpace) :
    dist (ofErdos x) point = (1 + ‖x.val‖)⁻¹ := by
  change dist (NormInfinity.embed x.val) 0 = _
  rw [dist_zero_right, NormInfinity.norm_embed]
  rfl

/-- A clopen set omitting infinity is empty. -/
theorem eq_empty_of_isClopen_of_notMem {U : Set ErdosInfinity} (hU : IsClopen U)
    (hp : point ∉ U) : U = ∅ := by
  refine eq_empty_of_forall_notMem fun z hz ↦ ?_
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hU.compl.isOpen point hp
  obtain hzp | ⟨a, rfl⟩ := eq_point_or_mem_range z
  · exact hp (hzp ▸ hz)
  · refine not_clopen_bounded (hU.preimage continuous_ofErdos) hz r⁻¹ fun x hx ↦ ?_
    have hd : r ≤ dist (ofErdos x) point := by
      by_contra h
      exact hball (lt_of_not_ge h) hx
    rw [dist_ofErdos_point] at hd
    have hi := (inv_le_inv₀ (NormInfinity.height_pos x.val) hr).mpr hd
    have hb : 1 + ‖x.val‖ ≤ r⁻¹ := by simpa [NormInfinity.height] using hi
    change ‖x.val‖ ≤ r⁻¹
    linarith

/-- Erdős space with a point at infinity is connected. -/
instance : PreconnectedSpace ErdosInfinity := by
  refine preconnectedSpace_iff_clopen.mpr fun U hU ↦ ?_
  by_cases hp : point ∈ U
  · right
    have he := eq_empty_of_isClopen_of_notMem hU.compl (by simpa using hp)
    exact compl_empty_iff.1 he
  · exact Or.inl (eq_empty_of_isClopen_of_notMem hU hp)

/-- Points other than the point at infinity have nonzero second coordinate. -/
theorem snd_ne_zero {z : ErdosInfinity} (hz : z ≠ point) : z.val.2 ≠ 0 := by
  obtain h | ⟨x, rfl⟩ := eq_point_or_mem_range z
  · exact (hz h).elim
  · exact ne_of_gt (NormInfinity.height_pos x.val)

/-- Recover an Erdős point from the punctured extension. -/
def punctureRecover (z : {z : ErdosInfinity // z ≠ point}) : ErdosSpace :=
  ⟨NormInfinity.recover z.val.val, by
    obtain h | ⟨x, hx⟩ := eq_point_or_mem_range z.val
    · exact (z.property h).elim
    · rw [← hx]
      change ∀ n, ∃ q : ℚ, NormInfinity.recover (NormInfinity.embed x.val) n = q
      rw [NormInfinity.recover_embed]
      exact x.property⟩

/-- `punctureRecover` is a left inverse of the inclusion. -/
theorem ofErdos_punctureRecover (z : {z : ErdosInfinity // z ≠ point}) :
    ofErdos (punctureRecover z) = z.val :=
  Subtype.ext (NormInfinity.embed_recover (snd_ne_zero z.property)
    (NormInfinity.norm_eq_of_mem_extension z.val.property))

/-- `punctureRecover` is continuous. -/
theorem continuous_punctureRecover : Continuous punctureRecover := by
  refine Continuous.subtype_mk (continuous_iff_continuousAt.mpr fun z ↦ ?_) _
  exact ((NormInfinity.continuousAt_recover (snd_ne_zero z.property)).comp
    continuous_subtypeVal.continuousAt).comp continuous_subtypeVal.continuousAt

/-- The punctured extension is homeomorphic to Erdős space. -/
def punctureHomeomorph : ErdosSpace ≃ₜ {z : ErdosInfinity // z ≠ point} where
  toFun x := ⟨ofErdos x, ofErdos_ne_point x⟩
  invFun := punctureRecover
  left_inv x := ofErdos_injective (ofErdos_punctureRecover ⟨ofErdos x, ofErdos_ne_point x⟩)
  right_inv z := Subtype.ext (ofErdos_punctureRecover z)
  continuous_toFun := continuous_ofErdos.subtype_mk _
  continuous_invFun := continuous_punctureRecover

/-- The inclusion of Erdős space is an open embedding. -/
theorem isOpenEmbedding_ofErdos : IsOpenEmbedding ofErdos :=
  (isOpen_compl_singleton (x := point)).isOpenEmbedding_subtypeVal.comp
    punctureHomeomorph.isOpenEmbedding

/-- The complement of the point at infinity is totally disconnected. -/
theorem isTotallyDisconnected_compl_point :
    IsTotallyDisconnected ({point}ᶜ : Set ErdosInfinity) := by
  apply totallyDisconnectedSpace_subtype_iff.mp
  exact ⟨isTotallyDisconnected_of_image continuous_punctureRecover.continuousOn
    punctureHomeomorph.symm.injective (isTotallyDisconnected_of_totallyDisconnectedSpace _)⟩

/-- `∞` is a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint ErdosInfinity where
  exists_point := ⟨point, isTotallyDisconnected_compl_point⟩

/-- Erdős space with a point at infinity is not a Baire space. -/
theorem not_baireSpace : ¬ BaireSpace ErdosInfinity := by
  intro h
  have : BaireSpace ErdosSpace := isOpenEmbedding_ofErdos.baireSpace
  have hm : (univ : Set ErdosSpace)ᶜ ∈ residual ErdosSpace := isMeagre_univ
  obtain ⟨x, hx⟩ := (dense_of_mem_residual hm).nonempty
  exact hx (mem_univ x)

end ErdosInfinity

end TopologyByExample
