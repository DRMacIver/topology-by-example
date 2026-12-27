/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle047
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Data.Nat.Nth

/-!
# The bounding number as the α₄ threshold for a Cantor cube

Below the bounding number one can cut simultaneous finite initial segments
from the rows. Conversely a scale of increasing functions gives an array
in a binary cube where even a selection meeting infinitely many rows
cannot converge to the required point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function Cardinal

namespace TopologyByExample.CubeBeta

open CardinalCharacteristics

variable {J : Type}

theorem cube_alpha_one (h : #J < boundingNumber) : Alpha.Space .one (J → Bool) := by
  constructor
  intro x S hs _
  have hcnt : (⋃ n, S n).Countable := countable_iUnion fun n ↦ (hs n).1
  obtain ⟨d, hd⟩ := countable_iff_exists_injOn.mp hcnt
  let U (i : J) := {y : J → Bool | y i = x i}
  have hu (i) : U i ∈ 𝓝 x := (continuous_apply i).continuousAt.preimage_mem_nhds
    ((isOpen_discrete ({x i} : Set Bool)).mem_nhds rfl)
  have hex (i : J) (n : ℕ) : ∃ m, ∀ y ∈ S n \ U i, d y ≤ m := by
    obtain ⟨m, hm⟩ := (((hs n).2.2 _ (hu i)).image d).bddAbove
    exact ⟨m, fun y hy ↦ hm (mem_image_of_mem _ hy)⟩
  choose f hf using hex
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    (F := range f) (mk_range_le.trans_lt h)
  let A := {y | ∃ n, y ∈ S n ∧ g n < d y}
  have ha : A ⊆ ⋃ n, S n := by
    rintro y ⟨n, hy, _⟩
    exact mem_iUnion_of_mem n hy
  have rem (n) : (S n \ A).Finite := by
    refine Set.Finite.of_injOn (f := d) ?_ (hd.mono (sdiff_subset.trans (subset_iUnion S n)))
      (finite_Iic (g n))
    exact fun y hy ↦ le_of_not_gt fun h ↦ hy.2 ⟨n, hy.1, h⟩
  refine ⟨A, ha, hcnt.mono ha, ((hs 0).2.1.sdiff (rem 0)).mono ?_, ?_, rem⟩
  · intro y hy
    by_contra hn
    exact hy.2 ⟨hy.1, hn⟩
  have cut (i : J) : (A \ U i).Finite := by
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hg _ (mem_range_self i))
    refine ((finite_Iio N).biUnion (t := fun n ↦ S n \ U i)
      (fun n _ ↦ (hs n).2.2 _ (hu i))).subset ?_
    rintro y ⟨⟨n, hy, he⟩, hne⟩
    have hlt : n < N :=
      lt_of_not_ge fun hn ↦ he.not_ge ((hf i n y ⟨hy, hne⟩).trans (hN n hn))
    exact mem_iUnion₂.mpr ⟨n, hlt, hy, hne⟩
  have mem (V : Set (J → Bool)) : V ∈ cofinite ⊓ 𝓟 A ↔ (A \ V).Finite := by
    rw [mem_inf_principal', mem_cofinite, compl_union, compl_compl]
    exact Iff.rfl
  have ht : Tendsto id (cofinite ⊓ 𝓟 A) (𝓝 x) :=
    tendsto_pi_nhds.mpr fun i ↦ tendsto_nhds_of_eventually_eq ((mem (U i)).mpr (cut i))
  exact fun V hv ↦ (mem V).mp (ht hv)

/-- Width needed to place the scale coordinates together with row tags. -/
abbrev ScaleWidth := BoundingIndex ⊕ ℕ × ℕ

private theorem obstruction : ¬Alpha.Space .four (ScaleWidth → Bool) := by
  obtain ⟨f, hm, _, hu⟩ := exists_bounding_scale
  let x : ScaleWidth → Bool := fun _ ↦ false
  let p (n m : ℕ) : ScaleWidth → Bool :=
    Sum.elim (fun i ↦ decide (m ≤ f i n)) (fun j ↦ decide (j = (n, m)))
  have tag {n m j k} (h : p n m = p j k) : n = j ∧ m = k := by
    simpa [p] using congrFun h (.inr (n, m))
  have ht (n) : Tendsto (p n) atTop (𝓝 x) := by
    apply tendsto_pi_nhds.mpr
    rintro (i | ⟨j, k⟩)
    · apply tendsto_nhds_of_eventually_eq
      filter_upwards [eventually_gt_atTop (f i n)] with m hm
      simp [p, x, not_le.mpr hm]
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [eventually_gt_atTop k] with m hm
    simp [p, x, hm.ne]
  intro h
  have hr (n) : Alpha.Converges x (range (p n)) := by
    intro U hv
    have hfin : (p n ⁻¹' U)ᶜ.Finite := mem_cofinite.mp (by
      rw [Nat.cofinite_eq_atTop]
      exact ht n hv)
    refine (hfin.image (p n)).subset ?_
    rintro _ ⟨⟨m, rfl⟩, he⟩
    exact ⟨m, he, rfl⟩
  obtain ⟨A, _, _, _, hc, hk⟩ := h.out x (fun n ↦ range (p n)) (fun n ↦
    ⟨countable_range _, infinite_range_of_injective (fun _ _ he ↦ (tag he).2), hr n⟩) (by simp)
  let B := {n | (range (p n) ∩ A).Nonempty}
  have hb : B.Infinite := hk
  let r := Nat.nth (· ∈ B)
  have hs : StrictMono r := Nat.nth_strictMono hb
  have hg (n) : ∃ m, p (r n) m ∈ A := by
    obtain ⟨_, ⟨m, rfl⟩, h⟩ := (show r n ∈ B from Nat.nth_mem_of_infinite hb n)
    exact ⟨m, h⟩
  choose g hg' using hg
  let u n := p (r n) (g n)
  have hi : Injective u := fun _ _ he ↦ hs.injective (tag he).1
  apply hu
  refine ⟨g, ?_⟩
  rintro _ ⟨i, rfl⟩
  let V := {y : ScaleWidth → Bool | y (.inl i) = false}
  have hv : V ∈ 𝓝 x := by
    have ho : Continuous (fun y : ScaleWidth → Bool ↦ y (.inl i)) := continuous_apply _
    exact ho.continuousAt.preimage_mem_nhds
      ((isOpen_discrete ({false} : Set Bool)).mem_nhds rfl)
  have hf := (hc V hv).preimage hi.injOn
  have hco := hf.compl_mem_cofinite
  rw [Nat.cofinite_eq_atTop] at hco
  filter_upwards [hco] with n hn
  have he : p (r n) (g n) (.inl i) = false := by
    by_contra hne
    exact hn (show u n ∈ A \ V from ⟨hg' n, hne⟩)
  have hlt : f i (r n) < g n := lt_of_not_ge fun h ↦ by simp [p, h] at he
  exact ((hm i).monotone (hs.id_le n)).trans hlt.le

theorem lift_cube {I : Type} [Nonempty I] (j : I ↪ J) :
    ∃ e : (I → Bool) → J → Bool, IsEmbedding e := by
  let e (x : I → Bool) (i : J) := x (invFun j i)
  let r (y : J → Bool) (i : I) := y (j i)
  have hl : LeftInverse r e := fun x ↦ funext fun i ↦
    congrArg x (leftInverse_invFun j.injective i)
  exact ⟨e, IsEmbedding.of_leftInverse hl
    (continuous_pi fun _ ↦ continuous_apply _) (continuous_pi fun _ ↦ continuous_apply _)⟩

theorem cube_alpha_four_iff (J : Type) :
    Alpha.Space .four (J → Bool) ↔ #J < boundingNumber := by
  refine ⟨fun h ↦ ?_, fun h ↦ Alpha.three_four (Alpha.two_three (Alpha.one_two
    (cube_alpha_one h)))⟩
  by_contra! hn
  have hc : #ScaleWidth ≤ #J := by
    rw [ScaleWidth, mk_sum, lift_id, lift_id, cardinal_boundingIndex]
    exact (Cardinal.add_eq_left aleph0_lt_boundingNumber.le
      (mk_le_aleph0.trans aleph0_lt_boundingNumber.le)).trans_le hn
  obtain ⟨j⟩ := hc
  have : Nonempty ScaleWidth := ⟨.inr (0, 0)⟩
  obtain ⟨e, he⟩ := lift_cube j
  exact obstruction (Alpha.of_embedding he)

end TopologyByExample.CubeBeta
