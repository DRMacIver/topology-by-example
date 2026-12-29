/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Eval
import TopologyByExample.OpenProblems.Resolved.MixedGroups.Supply

/-!
# Countable projections from labelled columns

Under CH we can list all Cantor patterns on countable initial segments
and prescribe a fresh column for each pattern and each order. A designated
generator on this column then realizes any prescribed countable tuple
of values annihilated by the order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FinalRows

variable {I A : Type} [AddCommGroup A]

private theorem patterns (hc : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ (B : OmegaOne → OmegaOne) (w : OmegaOne → OmegaOne → ℕ → Bool),
      ∀ J : Set OmegaOne, J.Countable → ∀ u : OmegaOne → ℕ → Bool,
        ∃ ξ, J ⊆ Iic (B ξ) ∧ ∀ α ∈ J, w ξ α = u α := by
  have hΩ : #OmegaOne = 𝔠 := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
    rw [mk_toType, Ordinal.card_omega, hc]
  have he : #OmegaOne = #(OmegaOne × (ℕ → ℕ → Bool)) := by
    simp only [mk_prod, mk_arrow, mk_bool, mk_nat, lift_id, two_power_aleph0,
      continuum_power_aleph0, hΩ, mul_eq_self aleph0_le_continuum]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  choose r hr using fun β ↦ Set.countable_iff_exists_injOn.mp (OmegaOne.countable_Iic β)
  refine ⟨fun ξ ↦ (e ξ).1, fun ξ α ↦ (e ξ).2 (r (e ξ).1 α), ?_⟩
  intro J hj u
  obtain ⟨β, hb⟩ := OmegaOne.bddAbove_of_countable hj
  obtain ⟨ξ, hξ⟩ := e.surjective (β, u ∘ invFunOn (r β) (Iic β))
  refine ⟨ξ, ?_⟩
  simp only [hξ]
  exact ⟨fun _ hi ↦ hb hi, fun _ hi ↦ congrArg u ((hr β).leftInvOn_invFunOn (hb hi))⟩

private theorem distinct_columns (M : Matrix I) (B : OmegaOne → OmegaOne)
    (w : OmegaOne → OmegaOne → ℕ → Bool) :
    ∃ f : OmegaOne ↪ I, ∀ ξ, ∀ α ∈ Iic (B ξ), M.row α (f ξ) = w ξ α := by
  have next (ξ : OmegaOne) (p : Iio ξ → I) :
      ∃ i ∉ range p, ∀ α ∈ Iic (B ξ), M.row α i = w ξ α := by
    have := (OmegaOne.countable_Iio ξ).to_subtype
    exact M.columns _ (OmegaOne.countable_Iic _) _ _ (countable_range p)
  choose select hn hs using next
  let step (ξ : OmegaOne) (p : ∀ η < ξ, I) : I := select ξ (fun η ↦ p η.val η.property)
  let f : OmegaOne → I := wellFounded_lt.fix step
  have hf (ξ : OmegaOne) : f ξ = select ξ (fun η ↦ f η.val) :=
    wellFounded_lt.fix_eq step ξ
  have hne (ξ η : OmegaOne) (h : η < ξ) : f ξ ≠ f η := by
    intro he
    exact hn ξ (fun ν ↦ f ν.val) ⟨⟨η, h⟩, he.symm.trans (hf ξ)⟩
  have hi : Injective f := fun ξ η he ↦
    le_antisymm (le_of_not_gt fun h ↦ hne ξ η h he) (le_of_not_gt fun h ↦ hne η ξ h he.symm)
  refine ⟨⟨f, hi⟩, fun ξ α hα ↦ ?_⟩
  change M.row α (f ξ) = _
  rw [hf]
  exact hs _ _ _ hα

private theorem labelled_columns (hc : 𝔠 = (ℵ₁ : Cardinal.{0})) (M : Matrix I) :
    ∃ label : ℕ × OmegaOne ↪ I,
      ∀ m : ℕ, ∀ J : Set OmegaOne, J.Countable → ∀ u : OmegaOne → ℕ → Bool,
        ∃ ξ, ∀ α ∈ J, M.row α (label (m, ξ)) = u α := by
  obtain ⟨B, w, hw⟩ := patterns hc
  have he : #OmegaOne = #(ℕ × OmegaOne) := by
    rw [mk_prod, lift_id, lift_id, mk_nat, aleph0_mul_mk_eq]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  obtain ⟨f, hf⟩ := distinct_columns M (fun η ↦ B (e η).2) (fun η ↦ w (e η).2)
  refine ⟨e.symm.toEmbedding.trans f, fun m J hj u ↦ ?_⟩
  obtain ⟨ξ, hξ, h⟩ := hw J hj u
  have hcol := hf (e.symm (m, ξ))
  rw [e.apply_symm_apply] at hcol
  exact ⟨ξ, fun α hα ↦ (hcol α (hξ hα)).trans (h α hα)⟩

/-- A single labelling suffices for all subgroups containing the designated generators. -/
public theorem exists_rich_label (hc : 𝔠 = (ℵ₁ : Cardinal.{0})) (M : Matrix I)
    (C : Characters A) (a : ℕ → A) (ha : ∀ m, m ≠ 1 → addOrderOf (a m) = m)
    (h : ∀ (x : A) (t : UnitAddCircle), addOrderOf x • t = 0 →
      ∃ ψ : A →+ UnitAddCircle, ψ x = t) :
    ∃ label : ℕ × OmegaOne ↪ I, ∀ {G : Type} [AddCommGroup G] (e : G →+ (I →₀ A)),
      Injective e → Supported e a label → Rich ((eval C M).comp e) := by
  obtain ⟨label, hl⟩ := labelled_columns hc M
  refine ⟨label, ?_⟩
  intro G _ e he hsup m s hs J hj t ht
  have hm := hs.ne_one
  choose ψ hψ using fun α ↦ h (a m) (t α) (by rw [ha m hm, ht])
  choose u hu using fun α ↦ C.onto (ψ α)
  obtain ⟨ξ, hξ⟩ := hl m J hj u
  obtain ⟨x, hx⟩ := hsup s hs ξ
  refine ⟨x, he ?_, fun α hα ↦ ?_⟩
  · have hk := addOrderOf_nsmul_eq_zero (a m)
    rw [ha m hm] at hk
    rw [map_nsmul, hx, Finsupp.smul_single, hk, Finsupp.single_zero, map_zero]
  · change (Finsupp.liftAddHom fun i ↦ C.map (M.row α i)) (e x) = _
    rw [hx, Finsupp.liftAddHom_apply_single, hξ α hα, hu, hψ]

/-- Restricting the homomorphism to a subgroup preserves density on tails. -/
public theorem DenseTails.comp {G H : Type} [AddCommGroup G] [AddCommGroup H]
    {χ : H →+ (OmegaOne → UnitAddCircle)} (hd : DenseTails χ) {e : G →+ H} (he : Injective e) :
    DenseTails (χ.comp e) := by
  intro m s hs
  apply hd (e ∘ s)
  refine ⟨he.comp hs.inj, fun n ↦ ?_, fun q hq y ↦ ?_⟩
  · rw [comp_apply, ← map_nsmul, hs.kill, map_zero]
  refine (hs.finite q hq (invFun e y)).subset ?_
  intro n hn
  change q • e (s n) = y at hn
  rw [← map_zsmul] at hn
  exact (leftInverse_invFun he _).symm.trans (congrArg (invFun e) hn)

end TopologyByExample.OpenProblems.Resolved.FinalRows
