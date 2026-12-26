/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.InternalForms.Alephs
public import TopologyByExample.Forcing.DiamondModels.Colouring
public import TopologyByExample.Forcing.DiamondModels.Flip
import TopologyByExample.Forcing.MeasuredModel.Elementary
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.NoNewReals.Reflect
import TopologyByExample.Forcing.Unpredictable.Limit
import TopologyByExample.Forcing.QSetIteration.Truth

/-!
# Moving a filter at the coordinate of an ordinal

Let `G` be a generic filter for an iteration and `e` an injection of `ω₁` into the set of the
coordinates. Suppose that `σ₁`, `σ₂` and `σE` are names, and that the value of `σE` is closed and
unbounded. We find a countable limit point `δ` of this set such that each involution of the ground
model for the coordinate `e(δ)` gives a generic filter `G'` with a given condition and the same
extension. It has the same part before `e(δ)`, and the values of the three names have the same
members below `δ`.

For this we take a countable elementary submodel `N` which contains the data, such that the filter
meets in `N` the dense sets of `N`, and let `δ` be its set of countable ordinals. The coordinate
`e(δ)` does not belong to `N`, so the new filter contains the same conditions of `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiamondModels

open TransitiveModel PPointLimit LaverHitting.Successor Unpredictable Runs
open RandomGuess (Has)
open PartitionTight (sep_mem_model)

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {B e : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The filter `G'` arises from `G` by moving the coordinate `γ` with the involution `Ψ`. The
values of the names in `U` have the same members in `δ`. -/
structure IsMoved (S : CSIterSpec M κ) (B Ψ δ γ : ZFSet.{u}) (hγ : γ ∈ κ) (U : List ZFSet.{u})
    (G G' : Set ZFSet.{u}) : Prop where
  /-- The new filter is generic. -/
  generic : IsGeneric (P S (ZFSet.mem_insert κ κ)) G'
  /-- The extensions coincide. -/
  carrier : carrier S (ZFSet.mem_insert κ κ) G = carrier S (ZFSet.mem_insert κ κ) G'
  /-- The early parts coincide. -/
  low : upTo S (ZFSet.mem_insert_of_mem κ hγ) G' = upTo S (ZFSet.mem_insert_of_mem κ hγ) G
  /-- The values of the names coincide below `δ`. -/
  same : ∀ τ ∈ U, ∀ t ∈ δ, t ∈ val G τ ↔ t ∈ val G' τ
  /-- The filter at `γ` is moved. -/
  img : ∀ T ∈ coord G γ, img B Ψ T ∈ coord G' γ

/-- **A filter can be moved at the coordinate of an ordinal.** -/
theorem exists_moved (hI : Invariant S ∅) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hproper : IsProperIn M.carrier (P S (ZFSet.mem_insert κ κ)))
    (hS : SubsetsOf S B) (hB : B ∈ M.carrier) (hBc : IsCountableIn M.carrier B)
    (he : e ∈ M.carrier) (hef : IsInjection (aleph1In M.carrier) κ e)
    (hG : IsGeneric (P S (ZFSet.mem_insert κ κ)) G) {p₀ : ZFSet.{u}} (hp₀ : p₀ ∈ G)
    {σ₁ σ₂ σE : ZFSet.{u}}
    (hσ₁ : σ₁ ∈ M.carrier) (hσ₁n : IsName (P S (ZFSet.mem_insert κ κ)).P σ₁)
    (hσ₂ : σ₂ ∈ M.carrier) (hσ₂n : IsName (P S (ZFSet.mem_insert κ κ)).P σ₂)
    (hσE : σE ∈ M.carrier) (hσEn : IsName (P S (ZFSet.mem_insert κ κ)).P σE)
    (hE : PureDelta0.ClubAt (aleph1In M.carrier) (val G σE)) :
    ∃ δ ∈ aleph1In M.carrier, δ ≠ ∅ ∧ (∀ β ∈ δ, ∃ ξ ∈ val G σE, β ∈ ξ ∧ ξ ∈ δ) ∧
      ∃ γ, ∃ hγ : γ ∈ κ, ZFSet.pair δ γ ∈ e ∧ ∀ Ψ ∈ M.carrier, IsInvolution B Ψ →
        SymmetricAt S hγ B Ψ →
          ∃ G', p₀ ∈ G' ∧ IsMoved S B Ψ δ γ hγ [σ₁, σ₂, σE] G G' := by
  have hκ := ZFSet.mem_insert κ κ
  have hκo := csIter_isOrdinal S hκ
  have hWM : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hPM := (P S hκ).P_mem
  have heκ {δ d : ZFSet.{u}} (h : ZFSet.pair δ d ∈ e) : δ ∈ aleph1In M.carrier ∧ d ∈ κ :=
    ZFSet.pair_mem_prod.mp (hef.1.1 h)
  -- The submodel.
  let X := B ∪ aleph1In M.carrier
  let U := insert σ₁ (insert σ₂ (insert σE (values (P S hκ).P)))
  have hXM : X ∈ M.carrier := union_mem hB hWM
  have hUM : U ∈ M.carrier := insert_mem hσ₁ (insert_mem hσ₂ (insert_mem hσE (values_mem hPM)))
  have hTM : puts (P S hκ) X U ∈ M.carrier := puts_mem hXM hUM
  obtain ⟨θ, N, hm, hxs, hQ, q, hq, hqN⟩ := MeasuredModel.exists_model_generic hproper hG
    (xs := [p₀, B, U, puts (P S hκ) X U, aleph1In M.carrier, e, σ₁, σ₂, σE])
    (by simpa using ⟨trans hPM (hG.subset hp₀), hB, hUM, hTM, hWM, he, hσ₁, hσ₂, hσE⟩)
  have hAN := meetsIn_of_isNGenericIn hm hG hq hqN
  have hp₀N := (hxs p₀ (by simp)).1
  have hBN := hm.countable_subset (hxs B (by simp)).1 hBc
  have hUN := (hxs U (by simp)).1
  have hTN := (hxs (puts (P S hκ) X U) (by simp)).1
  have hWN := (hxs (aleph1In M.carrier) (by simp)).1
  have heN := (hxs e (by simp)).1
  have h₁N := (hxs σ₁ (by simp)).1
  have h₂N := (hxs σ₂ (by simp)).1
  have hEσN := (hxs σE (by simp)).1
  have hne : ∃ a, a ∈ N := ⟨_, hWN⟩
  have hBX : B ⊆ X := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have hWX : aleph1In M.carrier ⊆ X := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have hUv : ∀ p ∈ (P S hκ).P, ∀ d ∈ dom p, apply p d ∈ U := fun p hp d hd ↦
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (mem_values hp
      (pair_apply_mem ((mem_csIterP S hκ).mp hp).2.1 hd))))
  have hσ₁U : σ₁ ∈ U := ZFSet.mem_insert _ _
  have hσ₂U : σ₂ ∈ U := ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
  have hσEU : σE ∈ U := ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  let δ := N ∩ aleph1In M.carrier
  obtain ⟨hδo, hδ⟩ := elemSubmodel_inter_aleph1In_isOrdinal hm.mem hm.regular hm.large hm.elem
  have hmδ {x : ZFSet.{u}} : x ∈ δ ↔ x ∈ N ∧ x ∈ aleph1In M.carrier := ZFSet.mem_inter
  -- The coordinate of `δ` does not belong to the submodel.
  obtain ⟨γ, hδγ, -⟩ := hef.1.2 δ hδ
  have hγ : γ ∈ κ := (heκ hδγ).2
  have hγN : γ ∉ N := fun h ↦ by
    obtain ⟨x, hxN, hx⟩ := hm.pick (A := ZFSet.sep (fun x ↦ ZFSet.pair x γ ∈ e)
      (aleph1In M.carrier)) (sep_mem_model hm hWN (by bdef hne))
      ⟨δ, ZFSet.mem_sep.mpr ⟨hδ, hδγ⟩⟩
    obtain ⟨hxW, hx⟩ := ZFSet.mem_sep.mp hx
    obtain rfl := hef.2 x hxW δ hδ γ hγ hx hδγ
    exact ZFSet.mem_irrefl δ (hmδ.mpr ⟨hxN, hδ⟩)
  have hEδ {β : ZFSet.{u}} (hβ : β ∈ δ) : ∃ ξ ∈ val G σE, ξ ∈ N ∧ β ∈ ξ ∧ ξ ∈ δ := by
    obtain ⟨hβN, hβW⟩ := hmδ.mp hβ
    have hPN := hQ.carrier
    have hLN := hQ.order
    let F (p : ZFSet.{u}) := ∃ ξ ∈ aleph1In M.carrier, β ∈ ξ ∧
      ZFSet.pair ξ (ZFSet.pair σE p) ∈ puts (P S hκ) X U
    let D := ZFSet.sep (fun p ↦ F p ∨ ∀ r ∈ (P S hκ).P, ZFSet.pair r p ∈ (P S hκ).le → ¬ F r)
      (P S hκ).P
    have hD : D ∈ N := sep_mem_model hm hPN (by unfold F; bdef hne)
    obtain ⟨p, hp, hpN, hpD⟩ := hAN D hD ZFSet.sep_subset fun p hp ↦ by
      by_cases h : ∃ r ∈ (P S hκ).P, ZFSet.pair r p ∈ (P S hκ).le ∧ F r
      · obtain ⟨r, hr, hrp, h⟩ := h
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl h⟩, hrp⟩
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun r hr hrp h' ↦ h ⟨r, hr, hrp, h'⟩⟩, .refl hp⟩
    obtain ⟨hpP, h⟩ := ZFSet.mem_sep.mp hpD
    rcases h with h | h
    · obtain ⟨ξ, hξN, hξ⟩ := hm.pick (A := ZFSet.sep (fun ξ ↦ β ∈ ξ ∧
        ZFSet.pair ξ (ZFSet.pair σE p) ∈ puts (P S hκ) X U) (aleph1In M.carrier))
        (sep_mem_model hm hWN (by bdef hne)) (by
          obtain ⟨ξ, h1, h2⟩ := h
          exact ⟨ξ, ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩)
      obtain ⟨hξW, hβξ, hξ⟩ := ZFSet.mem_sep.mp hξ
      exact ⟨ξ, ((mem_puts (hWX hξW) hσEU hpP).mp hξ).mem_val hG hp (hm.trans hξN) hσE hσEn, hξN,
        hβξ, hmδ.mpr ⟨hξN, hξW⟩⟩
    · obtain ⟨ξ, hξ, hβξ⟩ := hE.2.1 β hβW
      have hξW := hE.1 hξ
      obtain ⟨r, hr, hrf⟩ := exists_putsIn hG (trans hWM hξW) hσE hσEn hξ
      obtain ⟨v, hv, hvr, hvp⟩ := hG.directed hr hp
      exact (h v (hG.subset hv) hvp ⟨ξ, hξW, hβξ, (mem_puts (hWX hξW) hσEU
        (hG.subset hv)).mpr (hrf.mono hvr)⟩).elim
  have hδ0 : δ ≠ ∅ := by
    obtain ⟨x, hxN, hx⟩ := hm.pick hWN ⟨_, omega_mem_aleph1In⟩
    exact fun h ↦ ZFSet.notMem_empty x (h ▸ hmδ.mpr ⟨hxN, hx⟩)
  refine ⟨δ, hδ, hδ0, fun β hβ ↦ ?_, γ, hγ, hδγ, fun Ψ hΨ hinv hsym ↦ ?_⟩
  · obtain ⟨ξ, h1, -, h2, h3⟩ := hEδ hβ
    exact ⟨ξ, h1, h2, h3⟩
  -- The moved filter.
  have hsκ : insert γ γ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ (hlim γ hγ)
  have hsub : insert γ γ ⊆ κ := hκo.isTransitive _ (hlim γ hγ)
  have hγi := ZFSet.mem_insert_of_mem κ hγ
  have hγκ := hκo.isTransitive γ hγ
  obtain ⟨F, hF⟩ := exists_flip (hs := hsκ) hinv hB hΨ hsym
  have hI' : Invariant S (insert γ γ) := fun c hc _ ↦ hI c hc (ZFSet.notMem_empty c)
  obtain ⟨G', hG'⟩ := exists_twin hI' hsκ F κ hκ hsub G hG
  have hu := upTo_generic hsκ hsub hG
  have hbase : upTo S hsκ G' = shift S hsκ B Ψ (upTo S hsκ G) := hG'.base.trans (hF _ hu)
  have hlow : upTo S hγi G' = upTo S hγi G := by
    rw [← upTo_upTo (hb := hsκ) subset_succ, hbase, upTo_shift hinv hB hΨ hsym hu,
      upTo_upTo subset_succ]
  have hcoord : ∀ d ∈ κ, d ∈ N → coord G d = coord G' d := fun d hd hdN ↦ by
    by_cases hdγ : d ∈ γ
    · rw [← coord_upTo (hc := hγi) hγκ hG hdγ, ← hlow, coord_upTo hγκ hG'.right hdγ]
    · refine hG'.coord d hd fun h ↦ ?_
      rcases ZFSet.mem_insert_iff.mp h with rfl | h
      · exact hγN hdN
      · exact hdγ h
  refine ⟨G', (same_mem hm hQ hTN hG hG'.right hAN hS hBN hBX hUN hUv hcoord
    (hG.subset hp₀) hp₀N).mp hp₀, hG'.right, hG'.carrier, hlow, fun τ hτ t ht ↦ ?_, fun T hT ↦ ?_⟩
  · have hsame (hτ : τ ∈ U) (hτN : τ ∈ N) (hn : IsName (P S hκ).P τ) :
        t ∈ val G τ ↔ t ∈ val G' τ :=
      same_val hm hQ hTN hG hG'.right hAN hS hBN hBX hUN hUv hcoord (hWX (hmδ.mp ht).2)
        (hmδ.mp ht).1 hτ hτN hn
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hτ
    rcases hτ with rfl | rfl | rfl
    exacts [hsame hσ₁U h₁N hσ₁n, hsame hσ₂U h₂N hσ₂n, hsame hσEU hEσN hσEn]
  · have hi := ZFSet.mem_insert γ γ
    have hTu : T ∈ coord (upTo S hsκ G) γ := coord_upTo (hc := hsκ) hsub hG hi ▸ hT
    have hTP := (coord_generic hγ hu).subset hTu
    have hK := upTo_generic hγi subset_succ hu
    rw [← coord_upTo (hc := hsκ) hsub hG'.right hi, hbase, coord_shift hinv hB hΨ hsym hu]
    refine ⟨(hsym _ hK).img T hTP, ?_⟩
    rwa [hinv.img_img ((hsym _ hK).sub T hTP)]

end TopologyByExample.Forcing.DiamondModels
