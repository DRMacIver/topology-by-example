/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.TypicalChange
import all TopologyByExample.Forcing.RandomAutomorphisms.Homogeneity

/-!
# Exchanging a block with unused coordinates

To read an arbitrary set of natural numbers off the block, move that block to fresh
coordinates. The permuted point need not belong to the condition. The finite change from
the typical change lemma does, and it retains the support of the old action.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Forcing.RandomColumns MeasureTheory Filter Set

variable {M : CTM.{u}} {κ μ S τ c c' : ZFSet.{u}}
  {hκ : κ ∈ M.carrier} {hω : ZFSet.omega ⊆ κ}
  {a e t e' : ℕ → ZFSet.{u}} {X : Set (ZFSet.{u} → Bool)}

/-- Fresh coordinates can be chosen off the support and any four sequences of coordinates. -/
def FreshBlocks (M : Set ZFSet.{u}) (κ S : ZFSet.{u}) : Prop :=
  ∀ a e t e', Coord M κ a → Coord M κ e → Coord M κ t → Coord M κ e' →
    ∃ b, Coord M κ b ∧ (∀ ξ ∈ S, ξ ∉ range b) ∧ (∀ i j, a i ≠ b j) ∧
      (∀ i, e i ∉ range b) ∧ (∀ i, t i ∉ range b) ∧ (∀ i, e' i ∉ range b)

theorem Small.freshBlocks (hs : Small M.carrier μ S) (hκ : κ ∈ M.carrier)
    (hκc : IsCardinalIn M.carrier κ) (hμ : μ ∈ M.carrier)
    (hc : IsCardinalIn M.carrier μ) (hw : ZFSet.omega ⊆ μ) (hlt : μ ∈ κ) :
    FreshBlocks M.carrier κ S := by
  intro a e t e' ha he ht he'
  obtain ⟨A, hA, hAa⟩ := ha.small hμ hw
  obtain ⟨E, hE, hEe⟩ := he.small hμ hw
  obtain ⟨T, hT, hTt⟩ := ht.small hμ hw
  obtain ⟨F, hF, hFe⟩ := he'.small hμ hw
  have h1 := (hs.union hμ hc hw hA).union hμ hc hw hE
  have h2 := (h1.union hμ hc hw hT).union hμ hc hw hF
  obtain ⟨b, hb, hf⟩ := exists_coord_notMem hμ hc hw hκ hκc hlt h2
  have h (ξ) (hξ : ξ ∈ S ∪ A ∪ E ∪ T ∪ F) : ξ ∉ range b := by
    rintro ⟨i, rfl⟩
    exact hf _ hξ
  simp only [ZFSet.mem_union, hAa, hEe, hTt, hFe] at h
  refine ⟨b, hb, fun ξ hξ ↦ h _ (.inl (.inl (.inl (.inl hξ)))),
    fun i j hij ↦ h _ (.inl (.inl (.inl (.inr (mem_range_self i))))) ⟨j, hij.symm⟩,
    fun i ↦ h _ (.inl (.inl (.inr (mem_range_self i)))),
    fun i ↦ h _ (.inl (.inr (mem_range_self i))), fun i ↦ h _ (.inr (mem_range_self i))⟩

private theorem exists_exchange (hκ : κ ∈ M.carrier) (hf : FreshBlocks M.carrier κ S)
    (ha : Coord M.carrier κ a) (he : Coord M.carrier κ e)
    (ht : Coord M.carrier κ t) (he' : Coord M.carrier κ e') :
    ∃ π ∈ M.carrier, IsBijection κ κ π ∧ ∃ f, Coord M.carrier κ f ∧
      (∀ i, f i ∉ range a) ∧
      ∀ x, (∀ ξ ∈ S, ξ ∉ range a → x ξ = permute κ π x ξ) ∧
        (∀ i, e i ∉ range a → x (e i) = permute κ π x (e i)) ∧
        (∀ i, t i ∉ range a → x (t i) = permute κ π x (t i)) ∧
        ∀ i, x (e' i) = permute κ π x (f i) := by
  obtain ⟨b, hb, hSb, hab, heb, htb, heb'⟩ := hf _ _ _ _ ha he ht he'
  obtain ⟨π, hπ, hi, h1, h2, h3⟩ := exists_swap hκ ha hb hab
  have fix (x : ZFSet.{u} → Bool) (ξ) (hξ : ξ ∉ range b) (h : ξ ∉ range a) :
      x ξ = permute κ π x ξ := by
    by_cases hx : ξ ∈ κ
    · rw [permute_apply hx, h3 ξ hx h hξ]
    · simp only [permute, hx, ite_false]
  refine ⟨π, hπ, hi, _, he'.map hκ hπ hi.1, fun i ↦ ?_,
    fun x ↦ ⟨fun ξ hξ ↦ fix x _ (hSb _ hξ), fun i ↦ fix x _ (heb i),
      fun i ↦ fix x _ (htb i), fun i ↦ ?_⟩⟩
  · rintro ⟨j, hj⟩
    exact heb' i ⟨j, hi.1.apply_inj (hb.mem j) (he'.mem i) ((h2 j).trans hj)⟩
  · rw [permute_apply (apply_mem_codomain hi.1.1 (he'.mem i))]
    by_cases h : e' i ∈ range a
    · obtain ⟨j, hj⟩ := h
      rw [← hj, h1, h2]
    · rw [h3 _ (he'.mem i) h (heb' i), h3 _ (he'.mem i) h (heb' i)]

/-- Each coded real has the change estimate at almost every suitable point, even if
its code uses coordinates within the block. -/
theorem OnCone.ae_estimate (h : OnCone hκ hω X S τ c e a) (k : ℕ)
    (hf : FreshBlocks M.carrier κ S) (he : Coord M.carrier κ e) (hc : IsLevelCode c)
    (hX : MeasurableSet X) (ht : Coord M.carrier κ t)
    (hXt : ∀ x y : ZFSet.{u} → Bool, (∀ i, x (t i) = y (t i)) → (x ∈ X ↔ y ∈ X))
    (he' : Coord M.carrier κ e') (hcM' : c' ∈ M.carrier) (hc' : IsLevelCode c') :
    ∀ᵐ x ∂coinMeasure, Gen hκ hω x → x ∈ X → DenseAt X (fun i ↦ a (k + i)) x →
      Estimate c e (fun i ↦ a (k + i)) x (valueAt c' e' x)
        (mapOf (val (pointFilter M hκ hω x) τ) (pad k (valueAt c' e' x))) := by
  let d := fun i ↦ a (k + i)
  have hd : Coord M.carrier κ d := h.coord.tail hκ k
  obtain ⟨π, hπ, hi, f, hu, hua, hxy⟩ := exists_exchange hκ hf hd he ht he'
  obtain ⟨b, hb, -, hab, heb, htb, hub⟩ := hf _ _ _ _ hd he ht hu
  have hT := (h.additive k).ae_typical hX hd hb hu hab heb htb hXt hua hub hc hcM' hc'
  have hp := measurePreserving_permute hi.1
  filter_upwards [hp.quasiMeasurePreserving.ae hT] with x hTx hx hxX hxd
  let y := permute κ π x
  have hy : Gen hκ hω y := isGeneric_permute hκ hω hπ hi.1 hx
  have hyx := model_permute hκ hω hπ hi hx
  obtain ⟨hS, hey, hty, hfy⟩ := hxy x
  have hr : valueAt c' e' x = valueAt c' f y := congrArg (value c') (funext hfy)
  obtain ⟨z, hz, hzX, hzy, hyz, hest⟩ := (h.additive k).estimate hd hb hab hu hua
    hcM' hc' hy hr (hr.symm ▸ hTx) (hxd.congr hXt hty)
  have hxz (ξ) (hξ : ξ ∈ S) : x ξ = z ξ := by
    have hξd : ξ ∉ range d := by
      rintro ⟨i, rfl⟩
      exact h.fresh _ hξ
    exact (hS ξ hξ hξd).trans (hyz _ hξd)
  have hC := real_value (subset_model hκ hω hx) hcM' hc' (real_tosses hκ hω hx he')
  exact hest.congr (fun i hi ↦ (hey i hi).symm)
    (h.agree x z hx hz hxX hzX (hzy.trans hyx) hxz _ (real_pad hC k)).symm

end TopologyByExample.RandomAutomorphisms
