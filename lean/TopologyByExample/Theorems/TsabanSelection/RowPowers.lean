/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.SparseCompacts

/-!
# Hurewicz finite powers of sparse compact unions

On the tail, the sparse prefix criterion applies. On each of fewer than 𝔟 remaining
slices a coordinate varies over one compact piece, so a uniform majorant reduces
the dimension by one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets.Rows

open CardinalCharacteristics SelectionPrinciples

variable {f : BoundingIndex → ℕ → ℕ}

private theorem bounded_powers (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) (hu : IsUnbounded (range f)) (m : ℕ) :
    ∀ (ι : Type) [Fintype ι], Fintype.card ι = m →
      ∀ Q : (ι → family f) → ℕ → ℕ, Continuous Q → IsEventuallyBounded (range Q) := by
  classical
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro ι _ hι Q hq
    let A := family f
    let P (x : ι → A) := increasingMajorant (Q x)
    have hp : Continuous P := continuous_increasingMajorant.comp hq
    obtain ⟨a, u, hu'⟩ := bound_tail hf hi hu hp
      (fun x ↦ (strictMono_increasingMajorant (Q x)).monotone)
    let J := ι × Iio a
    have hb (j : J) : ∃ b : ℕ → ℕ, ∀ x : ι → A,
        (x j.1).val ∈ piece j.2.val (f j.2.val) → P x ≤ᶠ[atTop] b := by
      let B := piece j.2.val (f j.2.val)
      let : CompactSpace B := isCompact_iff_compactSpace.mp (isCompact_piece _ _)
      let I := {i : ι // i ≠ j.1}
      let e (y : B) : A := ⟨y.val, Or.inr (mem_iUnion.mpr ⟨_, y.property⟩)⟩
      have he : Continuous e := continuous_subtypeVal.subtype_mk _
      let p := Homeomorph.funSplitAt A j.1
      let q (y : (I → A) × B) := p.symm (e y.2, y.1)
      have hq : Continuous q := p.symm.continuous.comp
        ((he.comp continuous_snd).prodMk continuous_fst)
      obtain ⟨g, hg, hle⟩ := exists_uniform_bound (hp.comp hq)
      have hI : Fintype.card I < m := by
        rw [← hι]
        exact Fintype.card_subtype_lt (x := j.1) (not_not_intro rfl)
      obtain ⟨b, h⟩ := ih _ hI I rfl g hg
      refine ⟨b, fun x hx ↦ ?_⟩
      let y : B := ⟨(x j.1).val, hx⟩
      let z : I → A := fun i ↦ x i.val
      have eq : q (z, y) = x := p.symm_apply_apply x
      filter_upwards [h _ (mem_range_self z)] with n hn
      have hm : P (q (z, y)) n ≤ g z n := hle z y n
      exact eq ▸ hm.trans hn
    choose b hb using hb
    have hJ : #J < boundingNumber := by
      change #(ι × Iio a) < boundingNumber
      rw [mk_prod, lift_id, lift_id]
      exact Cardinal.mul_lt_of_lt aleph0_lt_boundingNumber.le
        (mk_le_aleph0.trans_lt aleph0_lt_boundingNumber) (cardinal_initial_boundingIndex a)
    obtain ⟨v, hv⟩ := isEventuallyBounded_of_cardinal_lt
      (mk_range_le.trans_lt hJ : #(range b) < boundingNumber)
    apply isEventuallyBounded_range_of_majorant Q
    refine ⟨fun n ↦ max (u n) (v n), ?_⟩
    rintro _ ⟨x, rfl⟩
    by_cases ht : ∀ i, ∀ c < a, (x i).val ∉ piece c (f c)
    · exact (hu' x ht).mono fun n hn ↦ hn.trans (le_max_left _ _)
    push Not at ht
    obtain ⟨i, c, hc, hx⟩ := ht
    let j : J := (i, ⟨c, hc⟩)
    exact ((hb j x hx).trans (hv _ (mem_range_self j))).mono
      fun n hn ↦ hn.trans (le_max_right _ _)

/-- Every finite power of the union of the pieces and the finite supports is Hurewicz. -/
theorem hurewicz_powers (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) (hu : IsUnbounded (range f))
    {ι : Type} [Finite ι] : Hurewicz (ι → family f) := by
  let : Fintype ι := Fintype.ofFinite _
  let : ZeroDimensionalSpace (family f) :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  exact hurewicz_of_continuous_images_bounded (bounded_powers hf hi hu _ ι rfl)

/-- In particular, the union itself is Hurewicz. -/
theorem hurewicz_family (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) (hu : IsUnbounded (range f)) :
    Hurewicz (family f) := by
  let : ZeroDimensionalSpace (family f) :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  exact hurewicz_of_continuous_surjective (fun x : Unit → family f ↦ x ())
    (continuous_apply ()) (fun x ↦ ⟨fun _ ↦ x, rfl⟩) (hurewicz_powers hf hi hu)

end TopologyByExample.ScaleSets.Rows
