/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RSWPol
import all TopologyByExample.Spaces.RSWPol

/-!
# A point-finite closed cover of the remainder of Pol's compactum

Outside the Rubin–Schori–Walsh copy the distance coordinates in Lelek's map
eventually vanish. The initial one is always one. Fix the last positive coordinate
and bound its reciprocal between two successive natural numbers. These two indices
define a closed set, and each point has only finitely many possible indices.
Both coordinate blocks vanish beyond the first index, so projection to a finite
cube embeds each closed set.

The coordinate argument in the original construction was written by Gemini
(Google's AI model) working under the direction of David R. MacIver.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.ArclessPol

open RSWPol

private def coord (i : ℕ) : C(PolCompactum, ℝ) :=
  ⟨fun x ↦ (x.val.1 i : ℝ), continuous_subtypeVal.comp
    ((continuous_apply i).comp (continuous_fst.comp continuous_subtypeVal))⟩

private theorem exists_last {x : PolCompactum} (hx : x ∉ range rswToPol) :
    ∃ m, IsGreatest {i | 0 < coord i x} m := by
  obtain ⟨z, hz, he⟩ := x.property
  have hnot : z ∉ M_Q := by
    rintro ⟨y, hy, rfl⟩
    exact hx ⟨⟨y, hy⟩, Subtype.ext he⟩
  obtain ⟨m, hm⟩ := mem_iUnion.mp (iUnion_remExhaust_eq.symm.subset ⟨hz, hnot⟩)
  have hbd : BddAbove {i | 0 < coord i x} := by
    refine ⟨m, fun i hi ↦ le_of_not_gt fun hmi ↦ ?_⟩
    have h0 : x.val.1 i = 0 := by
      rw [← he]
      exact lelekD_eq_zero_of_mem_remExhaust hm hmi
    exact (show 0 < (x.val.1 i : ℝ) from hi).ne (by rw [h0]; rfl)
  apply hbd.exists_isGreatest_of_nonempty
  refine ⟨0, ?_⟩
  change 0 < (x.val.1 0 : ℝ)
  rw [← he]
  exact zero_lt_one

private def layer (m k : ℕ) : Set PolCompactum :=
  (⋂ i, ⋂ (_ : m < i), {x | coord i x = 0}) ∩
    ({x | (k : ℝ) * coord m x ≤ 1} ∩ {x | 1 ≤ ((k : ℝ) + 1) * coord m x})

private theorem layer_closed (m k : ℕ) : IsClosed (layer m k) := by
  refine IsClosed.inter (isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq (coord i).continuous continuous_const) ?_
  exact (isClosed_le (continuous_const.mul (coord m).continuous) continuous_const).inter
    (isClosed_le continuous_const (continuous_const.mul (coord m).continuous))

private theorem last_of_mem {x : PolCompactum} {m k : ℕ} (hx : x ∈ layer m k) :
    IsGreatest {i | 0 < coord i x} m := by
  constructor
  · refine lt_of_le_of_ne (show 0 ≤ coord m x from (x.val.1 m).property.1) ?_
    intro h
    have hh : 1 ≤ ((k : ℝ) + 1) * coord m x := hx.2.2
    rw [← h, mul_zero] at hh
    exact zero_lt_one.not_ge hh
  · intro i hi
    exact le_of_not_gt fun h ↦ (show 0 < coord i x from hi).ne' (mem_iInter₂.mp hx.1 i h)

private theorem mem_layer_of_last {x : PolCompactum} {m : ℕ}
    (hm : IsGreatest {i | 0 < coord i x} m) : x ∈ layer m ⌊1 / coord m x⌋₊ := by
  have hpos : 0 < coord m x := hm.1
  refine ⟨mem_iInter₂.mpr fun i hi ↦ ?_, (le_div_iff₀ hpos).mp
    (Nat.floor_le (one_div_nonneg.mpr hpos.le)), (div_le_iff₀ hpos).mp
      (Nat.lt_floor_add_one _).le⟩
  exact le_antisymm (le_of_not_gt fun h ↦ hi.not_ge (hm.2 h)) (x.val.1 i).property.1

private def layers (n : ℕ) := layer (Nat.unpair n).1 (Nat.unpair n).2

private theorem layers_cover : (⋃ n, layers n) = (range rswToPol)ᶜ := by
  ext x
  constructor
  · intro hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    rintro ⟨y, rfl⟩
    exact (Nat.lt_succ_self _).not_ge
      ((last_of_mem hn).2 (rswToPol_pos y ((Nat.unpair n).1 + 1)))
  · intro hx
    obtain ⟨m, hm⟩ := exists_last hx
    refine mem_iUnion.mpr ⟨Nat.pair m ⌊1 / coord m x⌋₊, ?_⟩
    rw [layers, Nat.unpair_pair]
    exact mem_layer_of_last hm

private theorem layers_point_finite (x : PolCompactum) : {n | x ∈ layers n}.Finite := by
  by_cases hx : x ∈ range rswToPol
  · exact finite_empty.subset fun n hn ↦ (layers_cover.subset (mem_iUnion.mpr ⟨n, hn⟩) hx).elim
  obtain ⟨m, hm⟩ := exists_last hx
  refine ((finite_Iic ⌊1 / coord m x⌋₊).image (Nat.pair m)).subset ?_
  intro n hn
  have h : (Nat.unpair n).1 = m := (last_of_mem hn).unique hm
  have hh : x ∈ layer m (Nat.unpair n).2 := h ▸ (show x ∈ layers n from hn)
  exact ⟨(Nat.unpair n).2, Nat.le_floor ((le_div_iff₀ (show 0 < coord m x from hm.1)).mpr hh.2.1),
    by rw [← h, Nat.pair_unpair]⟩

private theorem snd_zero {x : PolCompactum} {i : ℕ} (h : coord i x = 0) : x.val.2 i = 0 := by
  obtain ⟨z, -, he⟩ := x.property
  change (x.val.1 i : ℝ) = 0 at h
  rw [← he] at h ⊢
  apply Subtype.ext
  change (lelekD i z : ℝ) * (z i : ℝ) = 0
  exact mul_eq_zero_of_left h _

private def prefixCoords (m : ℕ) : Fin (m + 1 + (m + 1)) → C(PolCompactum, unitInterval) :=
  Fin.append
    (fun i : Fin (m + 1) ↦ ⟨fun x ↦ x.val.1 i.val,
      (continuous_apply i.val).comp (continuous_fst.comp continuous_subtypeVal)⟩)
    (fun i : Fin (m + 1) ↦ ⟨fun x ↦ x.val.2 i.val,
      (continuous_apply i.val).comp (continuous_snd.comp continuous_subtypeVal)⟩)

private theorem prefixCoords_injOn (m k : ℕ) :
    InjOn (fun x i ↦ prefixCoords m i x) (layer m k) := by
  intro x hx y hy h
  refine Subtype.ext (Prod.ext (funext fun i ↦ ?_) (funext fun i ↦ ?_))
  · by_cases hi : i < m + 1
    · have he := congrFun h (Fin.castAdd (m + 1) (⟨i, hi⟩ : Fin (m + 1)))
      simp only [prefixCoords, Fin.append_left] at he
      exact he
    · have hmi : m < i := Nat.le_of_not_gt hi
      exact Subtype.ext ((show coord i x = 0 from mem_iInter₂.mp hx.1 i hmi).trans
        (show coord i y = 0 from mem_iInter₂.mp hy.1 i hmi).symm)
  · by_cases hi : i < m + 1
    · have he := congrFun h (Fin.natAdd (m + 1) (⟨i, hi⟩ : Fin (m + 1)))
      simp only [prefixCoords, Fin.append_right] at he
      exact he
    · have hmi : m < i := Nat.le_of_not_gt hi
      exact (snd_zero (mem_iInter₂.mp hx.1 i hmi)).trans (snd_zero (mem_iInter₂.mp hy.1 i hmi)).symm

private theorem layer_countableDimensional (m k : ℕ) : CountableDimensionalSpace (layer m k) := by
  have : CompactSpace PolCompactum := polCompactum_compact
  have : CompactSpace (layer m k) := isCompact_iff_compactSpace.mp (layer_closed m k).isCompact
  have := countableDimensional_fin_unitInterval (m + 1 + (m + 1))
  let g (x : layer m k) (i) := prefixCoords m i x.val
  have hc : Continuous g :=
    continuous_pi fun i ↦ (prefixCoords m i).continuous.comp continuous_subtypeVal
  have hi : Function.Injective g :=
    fun x y h ↦ Subtype.ext (prefixCoords_injOn m k x.property y.property h)
  exact PolishSpaces.countableDimensionalSpace_of_isEmbedding (hc.isClosedEmbedding hi).isEmbedding

/-- The remainder of Pol's compactum has a point-finite closed cover by
countable-dimensional pieces separated by finitely many real coordinates. -/
public theorem exists_layers_countableDimensional :
    ∃ F : ℕ → Set PolCompactum, (∀ n, IsClosed (F n)) ∧ (⋃ n, F n) = (range rswToPol)ᶜ ∧
      (∀ x, {n | x ∈ F n}.Finite) ∧ (∀ n, CountableDimensionalSpace (F n)) ∧
      ∀ n, ∃ (k : ℕ) (f : Fin k → C(PolCompactum, ℝ)), InjOn (fun x i ↦ f i x) (F n) := by
  refine ⟨layers, fun _ ↦ layer_closed _ _, layers_cover, layers_point_finite,
    fun _ ↦ layer_countableDimensional _ _, fun n ↦ ?_⟩
  let m := (Nat.unpair n).1
  refine ⟨m + 1 + (m + 1), fun i ↦ ⟨fun x ↦ (prefixCoords m i x : ℝ),
    continuous_subtypeVal.comp (prefixCoords m i).continuous⟩, ?_⟩
  exact fun _ hx _ hy h ↦ prefixCoords_injOn m (Nat.unpair n).2 hx hy
    (funext fun i ↦ Subtype.ext (congrFun h i))

/-- The remainder admits a point-finite closed cover with finite coordinate
projections injective on each member. -/
public theorem exists_layers :
    ∃ F : ℕ → Set PolCompactum, (∀ n, IsClosed (F n)) ∧ (⋃ n, F n) = (range rswToPol)ᶜ ∧
      (∀ x, {n | x ∈ F n}.Finite) ∧
      ∀ n, ∃ (k : ℕ) (f : Fin k → C(PolCompactum, ℝ)), InjOn (fun x i ↦ f i x) (F n) := by
  obtain ⟨F, hc, hu, hf, -, hi⟩ := exists_layers_countableDimensional
  exact ⟨F, hc, hu, hf, hi⟩

end TopologyByExample.ArclessPol
