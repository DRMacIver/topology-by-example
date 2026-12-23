/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Labels
public import TopologyByExample.Forcing.HereditaryRows.FreeCopy
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.HereditaryRows.LimitBelow
import all TopologyByExample.Forcing.RandomTreeIteration.Labels
import all TopologyByExample.Forcing.HereditaryRows.FreeCopy

/-!
# Finite free sets keep catching with labels

Suppose that the rows of a relation catch a family of countable sets with labels. The poset of
finite free sets for a thin relation keeps this property.

* `KeepsLabels`: densely many conditions decide that the indices in a named set of pairs are
  bounded, or that the named set is caught.
* `FreePoset.IsCopy.keepsLabels`: the poset has this property for families with spines.
* `Book.KeptLabels`, `Book.catchesLabelled_extend_kept`: finite support iterations of posets which
  keep the property or settle all relations with values in a countable set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Let `T` be a set of pairs `(ζ, (ξ, y))`, where `ζ` is a condition of the relation `R` on `W`
which puts the pair of the index `ξ` and the label `y` into a named set. Below each condition there
is one which forces that the named set is caught, or that its indices are bounded. -/
@[expose] def KeepsLabels (N : Set ZFSet.{u}) (W Z F R r E : ZFSet.{u}) : Prop :=
  ∀ T ∈ N, (∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T) →
    ∀ η ∈ W, ∃ q ∈ W, ZFSet.pair q η ∈ R ∧
      ((∃ η ∈ W, ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair η y) ∈ T ∧ ∃ e ∈ E, ∀ O ∈ F,
        (∀ n ∈ O, n ∉ y) → ∀ i ∈ e, ∀ q' ∈ W, ZFSet.pair q' q ∈ R → ∃ ρ ∈ W, ZFSet.pair ρ q' ∈ R ∧
          ∃ ξ ∈ W, ∃ y' ∈ Z, ZFSet.pair ρ (ZFSet.pair ξ y') ∈ T ∧ ZFSet.pair ξ i ∈ r ∧
            ∀ n ∈ O, n ∉ y') ∨
      ∃ γ ∈ W, ∀ ζ ∈ W, ZFSet.pair ζ q ∈ R → ∀ ξ ∈ W, ∀ y ∈ Z,
        ZFSet.pair ζ (ZFSet.pair ξ y) ∈ T → γ ∉ ξ)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {W Z F I r E R c : ZFSet.{u}}

/-- Relations with a clustered colouring keep the property. -/
theorem Clustered.keepsLabels (hcol : Clustered N W R c) (hW : W = aleph1In N) (hZ : Z ∈ N)
    (hr : r ∈ N) (hR : R ∈ N) (hc : c ∈ N) (hFb : ∀ O ∈ F, ∃ k ∈ ZFSet.omega.{u}, O ⊆ k)
    (hFs : ∀ y ∈ Z, ∀ k ∈ ZFSet.omega.{u}, k \ y ∈ F) (hrefl : ∀ ζ ∈ W, ZFSet.pair ζ ζ ∈ R)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R)
    (hs : Spined N W I r E) (h : CatchesLabelled W Z F r E N) : KeepsLabels N W Z F R r E :=
  fun _ hT hTd _ hη ↦
    hcol.exists_covers_or_bounds hW hZ hr hR hT hc hFb hFs hrefl htr hTd hs h hη

/-- Relations with a linked colouring keep the property. -/
theorem Linked.keepsLabels {d : EscapeData.{u}} {j l : ZFSet.{u}} (hL : Linked d R c l)
    (hd : d.In N) (hW : d.W = aleph1In N) (hj : j ∈ N) (hJ : IsJoin d j) (hR : R ∈ N) (hc : c ∈ N)
    (hl : l ∈ N) (hrefl : ∀ ζ ∈ d.W, ZFSet.pair ζ ζ ∈ R) (h : CatchesLabelled d.W d.Z d.F r E N) :
    KeepsLabels N d.W d.Z d.F R r E :=
  fun _ hT hTd _ hη ↦ hL.exists_covers_or_bounds hd hW hj hJ hR hT hc hl hrefl hTd h hη

/-- If a set is caught, then the rows with indices in some unbounded set and labels given by a
function cover some set together with its neighbourhoods again and again. -/
private theorem CatchesLabelled.exists_persistent (hc : CatchesLabelled (aleph1In N) Z F r E N)
    (hF : F ∈ N) (hI : I ∈ N) (hIF : IsCountableIn N (ZFSet.prod I F)) (hE : ∀ e ∈ E, e ⊆ I)
    {A l r' : ZFSet.{u}} (hl : l ∈ N) (hlf : ZFSet.IsFunc A Z l) (hr' : r' ∈ N)
    (hrr : ∀ ξ ∈ A, ∀ i ∈ I, ∀ O ∈ F, ZFSet.pair ξ (ZFSet.pair i O) ∈ r' ↔
      ZFSet.pair ξ i ∈ r ∧ Avoids O (apply l ξ)) (hAW : A ⊆ aleph1In N)
    {B : ZFSet.{u}} (hB : B ∈ N) (hBA : B ⊆ A) (hBu : IsCofinalAleph1In N B) :
    ∃ ξ ∈ B, ∃ e ∈ E, ∀ i ∈ e, ∀ O ∈ F, Avoids O (apply l ξ) → ∀ γ ∈ aleph1In N,
      ∃ ζ ∈ B, γ ∈ ζ ∧ ZFSet.pair ζ (ZFSet.pair i O) ∈ r' := by
  have h1 := aleph1In_mem (M := N)
  have hli := isFunction_of_isFunc hlf
  obtain ⟨δ, hδ, hδb⟩ := exists_countable_bound (prod_mem hI hF) hIF
    (R := fun p γ ↦ ∀ ζ ∈ B, ZFSet.pair ζ p ∈ r' → γ ∈ ζ →
      ∀ γ' ∈ aleph1In N, ∃ ζ' ∈ B, γ' ∈ ζ' ∧ ZFSet.pair ζ' p ∈ r') (by zfdef) fun p _ ↦ by
      by_cases h : ∀ γ' ∈ aleph1In N, ∃ ζ' ∈ B, γ' ∈ ζ' ∧ ZFSet.pair ζ' p ∈ r'
      · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun _ _ _ _ ↦ h⟩
      · push Not at h
        obtain ⟨γ, hγ, h⟩ := h
        exact ⟨γ, hγ, fun ζ hζ h2 h3 ↦ (h ζ hζ h3 h2).elim⟩
  have hδN := TransitiveModel.trans h1 hδ
  let Y := ZFSet.sep (fun p ↦ ∃ ξ ∈ B, δ ∈ ξ ∧ ∃ y ∈ ran l, p = ZFSet.pair ξ y) l
  have hran := ran_mem hl
  have hY : Y ∈ N := sep_mem_of_definable (by zfdef) hl
  have hYm {ξ y : ZFSet.{u}} (h : ZFSet.pair ξ y ∈ Y) : ξ ∈ B ∧ δ ∈ ξ ∧ apply l ξ = y := by
    obtain ⟨h2, ξ', hξ', hδ', y', -, he⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hξ', hδ', apply_eq_of_mem hli h2⟩
  obtain ⟨ξ, y, hξy, e, he, h⟩ := hc Y hY (fun p hp ↦ by
    obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hlf.1 (ZFSet.mem_sep.mp hp).1)
    exact ZFSet.pair_mem_prod.mpr ⟨hAW hξ, hy⟩) fun β hβ ↦ by
      obtain ⟨ξ, hξ, h⟩ := hBu _ (union_mem_of_isOrdinal isOrdinal_aleph1In hδ hβ)
      have ho := isOrdinal_aleph1In.mem (hAW (hBA hξ))
      have hp : ZFSet.pair ξ (apply l ξ) ∈ l :=
        pair_apply_mem hli ((dom_eq_of_isFunc hlf).symm ▸ hBA hξ)
      exact ⟨ξ, _, ZFSet.mem_sep.mpr ⟨hp, ξ, hξ, (isOrdinal_aleph1In.mem hδ).mem_of_subset_of_mem ho
        (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) h, _, mem_ran.mpr ⟨_, hp⟩, rfl⟩,
          (isOrdinal_aleph1In.mem hβ).mem_of_subset_of_mem ho
            (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) h⟩
  obtain ⟨hξ, -, rfl⟩ := hYm hξy
  refine ⟨ξ, hξ, e, he, fun i hi O hO ha ↦ ?_⟩
  obtain ⟨ζ, y', h2, h3, h4⟩ := h O hO ha i hi
  obtain ⟨hζ, hδζ, rfl⟩ := hYm h2
  obtain ⟨γ, hγ, h⟩ := hδb _ (ZFSet.pair_mem_prod.mpr ⟨hE e he hi, hO⟩)
  exact h ζ hζ ((hrr ζ (hBA hζ) i (hE e he hi) O hO).mpr ⟨h3, h4⟩)
    (mem_aleph1In_trans (hAW (hBA hζ)) hγ hδζ)

/-- A spine of a set `e` gives a spine for the pairs of an element of `e` and a neighbourhood of a
given label. -/
private theorem Spined.exists_pairs (hs : Spined N (aleph1In N) I r E) (hZ : Z ∈ N) (hF : F ∈ N)
    (hI : I ∈ N) (hE : ∀ e ∈ E, e ⊆ I) (hFb : ∀ O ∈ F, ∃ k ∈ ZFSet.omega.{u}, O ⊆ k)
    (hFs : ∀ y ∈ Z, ∀ k ∈ ZFSet.omega.{u}, k \ y ∈ F) {A l r' e y : ZFSet.{u}}
    (hrr : ∀ ξ ∈ A, ∀ i ∈ I, ∀ O ∈ F, ZFSet.pair ξ (ZFSet.pair i O) ∈ r' ↔
      ZFSet.pair ξ i ∈ r ∧ Avoids O (apply l ξ)) (hAW : A ⊆ aleph1In N) (he : e ∈ E) (hy : y ∈ Z) :
    ∃ σ ∈ N, ZFSet.IsFunc ZFSet.omega (ZFSet.prod I F) σ ∧
      (∀ k ∈ ZFSet.omega, apply σ k ∈ ZFSet.pairSep (fun _ O ↦ Avoids O y) e F) ∧
      ∀ p ∈ ZFSet.pairSep (fun _ O ↦ Avoids O y) e F, ∃ k ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, k ⊆ j →
        ∀ ζ ∈ A, ZFSet.pair ζ (apply σ j) ∈ r' → ZFSet.pair ζ p ∈ r' := by
  have hw := omega_mem (M := N)
  have hyN := TransitiveModel.trans hZ hy
  obtain ⟨σ, hσ, hσf, hσe, hσs⟩ := hs e he
  obtain ⟨τ, hτ, hτf, hτs⟩ := exists_selector_of_definable hw (prod_mem hI hF)
    (P := fun j p ↦ ∃ i ∈ I, ∃ O ∈ F, p = ZFSet.pair i O ∧ ZFSet.pair j i ∈ σ ∧
      (∀ n ∈ O, n ∉ y) ∧ ∀ n ∈ j, n ∉ y → n ∈ O) (by zfdef) fun j hj ↦
        ⟨_, ZFSet.pair_mem_prod.mpr ⟨hE e he (hσe j hj), hFs y hy j hj⟩, _, hE e he (hσe j hj), _,
          hFs y hy j hj, rfl, pair_apply_mem (isFunction_of_isFunc hσf)
            ((dom_eq_of_isFunc hσf).symm ▸ hj), fun n hn ↦ (ZFSet.mem_sdiff.mp hn).2,
              fun n hn hny ↦ ZFSet.mem_sdiff.mpr ⟨hn, hny⟩⟩
  refine ⟨τ, hτ, hτf, fun j hj ↦ ?_, fun p hp ↦ ?_⟩
  · obtain ⟨i, -, O, hO, he, h2, h3, -⟩ := hτs j hj
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hσf) h2
    exact ZFSet.mem_pairSep.mpr ⟨_, hσe j hj, O, hO, he, h3⟩
  · obtain ⟨i, hi, O, hO, rfl, ha⟩ := ZFSet.mem_pairSep.mp hp
    obtain ⟨k, hk, h⟩ := hσs i hi
    obtain ⟨m, hm, hOm⟩ := hFb O hO
    refine ⟨k ∪ m, union_mem_of_isOrdinal isOrdinal_omega hk hm, fun j hj hkj ζ hζ hr ↦ ?_⟩
    obtain ⟨i', hi', O', hO', he', h2, h3, h4⟩ := hτs j hj
    rw [he'] at hr
    obtain ⟨h5, h6⟩ := (hrr ζ hζ i' hi' O' hO').mp hr
    refine (hrr ζ hζ i (hE e he hi) O hO).mpr ⟨h j hj (fun _ h ↦ hkj (ZFSet.mem_union.mpr (.inl h)))
      ζ (hAW hζ) (apply_eq_of_mem (isFunction_of_isFunc hσf) h2 ▸ h5), fun n hn ↦
        h6 n (h4 n (hkj (ZFSet.mem_union.mpr (.inr (hOm hn)))) (ha n hn))⟩

/-- **The poset keeps catching with labels.** -/
theorem FreePoset.IsCopy.keepsLabels {S e : ZFSet.{u}}
    (h : IsCopy (freeParts N S) (promises N S) R (aleph1In N) e) (hS : Thin N S) (hR : R ∈ N)
    (he : e ∈ N) (hZ : Z ∈ N) (hF : F ∈ N) (hI : I ∈ N) (hIF : IsCountableIn N (ZFSet.prod I F))
    (hFb : ∀ O ∈ F, ∃ k ∈ ZFSet.omega.{u}, O ⊆ k)
    (hFs : ∀ y ∈ Z, ∀ k ∈ ZFSet.omega.{u}, k \ y ∈ F) (hE : ∀ e ∈ E, e ⊆ I) (hr : r ∈ N)
    (hs : Spined N (aleph1In N) I r E) (hc : CatchesLabelled (aleph1In N) Z F r E N) :
    KeepsLabels N (aleph1In N) Z F R r E := by
  intro T hT hTd η hη
  have h1 := aleph1In_mem (M := N)
  have hηN := TransitiveModel.trans h1 hη
  let A := ZFSet.sep (fun ξ ↦ ∃ ζ ∈ aleph1In N, ZFSet.pair ζ η ∈ R ∧ ∃ y ∈ Z,
    ZFSet.pair ζ (ZFSet.pair ξ y) ∈ T) (aleph1In N)
  have hA : A ∈ N := sep_mem_of_definable (by zfdef) h1
  by_cases hu : IsCofinalAleph1In N A
  swap
  · unfold IsCofinalAleph1In at hu
    push Not at hu
    obtain ⟨γ, hγ, hb⟩ := hu
    exact ⟨η, hη, h.refl hη, .inr ⟨γ, hγ, fun ζ hζ hζη ξ hξ y hy hζξ ↦
      hb ξ (ZFSet.mem_sep.mpr ⟨hξ, ζ, hζ, hζη, y, hy, hζξ⟩)⟩⟩
  have hAW : A ⊆ aleph1In N := ZFSet.sep_subset
  -- conditions below `η` and labels for the indices in `A`
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hA h1
    (P := fun ξ ζ ↦ ZFSet.pair ζ η ∈ R ∧ ∃ y ∈ Z, ZFSet.pair ζ (ZFSet.pair ξ y) ∈ T) (by zfdef)
      fun ξ hξ ↦ (ZFSet.mem_sep.mp hξ).2
  obtain ⟨l, hl, hlf, hls⟩ := exists_selector_of_definable hA hZ
    (P := fun ξ y ↦ ∃ ζ ∈ aleph1In N, ZFSet.pair ξ ζ ∈ g ∧ ZFSet.pair ζ (ZFSet.pair ξ y) ∈ T)
      (by zfdef) fun ξ hξ ↦ by
        obtain ⟨-, y, hy, h⟩ := hgs ξ hξ
        exact ⟨y, hy, _, apply_mem_codomain hgf hξ, pair_apply_mem (isFunction_of_isFunc hgf)
          ((dom_eq_of_isFunc hgf).symm ▸ hξ), h⟩
  replace hls {ξ : ZFSet.{u}} (hξ : ξ ∈ A) :
      ZFSet.pair (apply g ξ) (ZFSet.pair ξ (apply l ξ)) ∈ T := by
    obtain ⟨ζ, -, h2, h3⟩ := hls ξ hξ
    rwa [apply_eq_of_mem (isFunction_of_isFunc hgf) h2]
  have hgW {ξ : ZFSet.{u}} (hξ : ξ ∈ A) := apply_mem_codomain hgf hξ
  have hlZ {ξ : ZFSet.{u}} (hξ : ξ ∈ A) := apply_mem_codomain hlf hξ
  obtain ⟨a, ha, b, hb, haf, hbf, hab⟩ := h.exists_coordinates hS he hA hg hgf
  -- the rows of pairs of a question and a neighbourhood
  let r' := ZFSet.pairSep (fun ξ p ↦ ∃ i ∈ I, ∃ O ∈ F, p = ZFSet.pair i O ∧ ZFSet.pair ξ i ∈ r ∧
    ∃ y ∈ Z, ZFSet.pair ξ y ∈ l ∧ ∀ n ∈ O, n ∉ y) A (ZFSet.prod I F)
  have hr' : r' ∈ N := pairSep_mem (by zfdef) hA (prod_mem hI hF)
  have hrr : ∀ ξ ∈ A, ∀ i ∈ I, ∀ O ∈ F, ZFSet.pair ξ (ZFSet.pair i O) ∈ r' ↔
      ZFSet.pair ξ i ∈ r ∧ Avoids O (apply l ξ) := by
    refine fun ξ hξ i hi O hO ↦ ⟨fun h ↦ ?_, fun ⟨h2, h3⟩ ↦ Filling.pair_mem_pairSep.mpr ⟨hξ,
      ZFSet.pair_mem_prod.mpr ⟨hi, hO⟩, i, hi, O, hO, rfl, h2, _, hlZ hξ, pair_apply_mem
        (isFunction_of_isFunc hlf) ((dom_eq_of_isFunc hlf).symm ▸ hξ), h3⟩⟩
    obtain ⟨-, -, i', -, O', -, he, h2, y, -, h3, h4⟩ := Filling.pair_mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h2, apply_eq_of_mem (isFunction_of_isFunc hlf) h3 ▸ h4⟩
  obtain ⟨ξ₀, hξ₀, _, ⟨d, hd, rfl⟩, s, hs', P, hP, hle, hq⟩ := hS.exists_limit_below hA hAW hu ha hb
    haf hbf (prod_mem hI hF) hIF hr'
    (D := fun ξ p ↦ ∃ d ∈ E, p = ZFSet.pairSep (fun _ O ↦ Avoids O (apply l ξ)) d F)
    (fun B hB hBA hBu ↦ by
      obtain ⟨ξ, hξ, d, hd, h⟩ := hc.exists_persistent hF hI hIF hE hl hlf hr' hrr hAW hB hBA hBu
      refine ⟨ξ, hξ, _, ⟨d, hd, rfl⟩, fun p hp ↦ ?_, fun p hp ↦ ?_⟩ <;>
        obtain ⟨i, hi, O, hO, rfl, ha⟩ := ZFSet.mem_pairSep.mp hp
      exacts [ZFSet.pair_mem_prod.mpr ⟨hE d hd hi, hO⟩, h i hi O hO ha])
    (by
      rintro ξ hξ _ ⟨d, hd, rfl⟩
      exact hs.exists_pairs hZ hF hI hE hFb hFs hrr hAW hd (hlZ hξ))
  obtain ⟨q, hqW, hqe⟩ := h.surj s hs' P hP
  have hqg : ZFSet.pair q (apply g ξ₀) ∈ R := (h.le_iff q hqW _ (hgW hξ₀) s hs' _
    (apply_mem_codomain haf hξ₀) P hP _ (apply_mem_codomain hbf hξ₀) hqe (hab ξ₀ hξ₀)).mpr hle
  refine ⟨q, hqW, h.trans hqW (hgW hξ₀) hη hqg (hgs ξ₀ hξ₀).1, .inl ⟨ξ₀, hAW hξ₀, _, hlZ hξ₀,
    hTd _ _ _ hqg (hls hξ₀), d, hd, fun O hO ha i hi q' hq' hq'q ↦ ?_⟩⟩
  obtain ⟨s', hs₁, P', hP', hqe'⟩ := h.total q' hq'
  obtain ⟨ξ, hξ, -, hri, s₂, hs₂, P₂, hP₂, h2, h3⟩ := hq (ZFSet.pair i O)
    (Filling.pair_mem_pairSep.mpr ⟨hi, hO, ha⟩) s' hs₁ P' hP'
      ((h.le_iff q' hq' q hqW s' hs₁ s hs' P' hP' P hP hqe' hqe).mp hq'q) _ omega_mem_aleph1In
  obtain ⟨ρ, hρ, hρe⟩ := h.surj s₂ hs₂ P₂ hP₂
  obtain ⟨h4, h5⟩ := (hrr ξ hξ i (hE d hd hi) O hO).mp hri
  exact ⟨ρ, hρ, (h.le_iff ρ hρ q' hq' s₂ hs₂ s' hs₁ P₂ hP₂ P' hP' hρe hqe').mpr h2, ξ, hAW hξ, _,
    hlZ hξ, hTd _ _ _ ((h.le_iff ρ hρ _ (hgW hξ) s₂ hs₂ _ (apply_mem_codomain haf hξ) P₂ hP₂ _
      (apply_mem_codomain hbf hξ) hρe (hab ξ hξ)).mpr h3) (hls hξ), h4, h5⟩

namespace Book

variable {M : CTM.{u}} {B : Book M}

/-- Each stage keeps catching with labels for the rows of `r`, or settles relations with values in
`J`. -/
@[expose] def KeptLabels (B : Book M) (Z F J r E : ZFSet.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      (CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hK).carrier →
        KeepsLabels (M.extend _ hK).carrier (aleph1In M.carrier) Z F (B.rel hβ K) r E) ∨
      Settles (M.extend _ hK).carrier (aleph1In M.carrier) J (B.rel hβ K)

/-- If the rows of `r` catch a family `E` in the ground model, with labels, then they do so in the
extension by each stage. -/
theorem catchesLabelled_extend_kept (hZ : Z ∈ M.carrier) (hF : F ∈ M.carrier) (hI : I ∈ M.carrier)
    (hIF : IsCountableIn M.carrier (ZFSet.prod I F)) (hB : B.KeptLabels Z F (ZFSet.prod I F) r E)
    (hr : r ∈ M.carrier) (hE : E ∈ M.carrier) (hEI : ∀ e ∈ E, e ⊆ I)
    (h : CatchesLabelled (aleph1In M.carrier) Z F r E M.carrier) (α : ZFSet.{u}) :
    ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hG).carrier := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα G hG
  have hW1 := aleph1In_mem (M := M.carrier)
  have hIF' := prod_mem hI hF
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  -- No new subsets of `I × F` since an earlier stage.
  have hnn (β : ZFSet.{u}) (hβ : β ∈ α)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β))
      (hn : ∀ C ∈ (M.extend _ hG).carrier, C ⊆ ZFSet.prod I F → C ∈ (M.extend _ hK).carrier) :
      CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hG).carrier := by
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    exact (ih β hβ _ _ hK).of_no_new (fsIter_extend_subset B.mem B.func hα (B.index_of_mem hα hβ)
      (B.subset_of_mem hα hβ) hK hG rfl) (hMK hW1) (hMK hZ) (hMK hF) (hMK hI) (hMK hr)
        (hMK hE) hEI hn
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact h.of_no_new hMG hW1 hZ hF hI hr hE hEI fun C hC hCI ↦ no_new_zero hG hIF' hC hCI
  · have hK := res_generic hα (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    have hm := ZFSet.mem_insert β β
    by_cases hgood : B.Good β
    · have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      rcases hB β hβ hgood _ hK with hS | hS
      · exact catchesLabelled_succ hZ hF hβ hgood hG hK (hMK hr) (hMK hE)
          (hS (ih β hm (B.index_lt hβ) _ hK))
      · exact hnn β hm hK fun C hC hCI ↦ no_new_settles hβ hgood hG hK hIF' hS hC hCI
    · exact hnn β hm hK fun C hC hCI ↦ no_new_bad hβ hgood hG hK hIF' hC hCI
  · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro Y hY hYs hu
      obtain ⟨β, hβ, hK, hC⟩ := no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno hG hIF' hIF
        (code_mem (hMG hW1) (hMG hZ) (hMG hF) (hMG hI) (hMG hr) hY) fun z hz ↦ by
          obtain ⟨i, hi, O, hO, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hi, hO⟩
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      exact (ih β hβ _ _ hK).of_code (hMK hW1) (hMK hZ) (hMK hF) (hMK hI) (hMK hr) (hMK hE) hEI
        hC hYs hu
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact catchesLabelled_limit hZ hα h0 hlim hK hKc hKα hcof hG fun β hβ hK ↦ ih β hβ _ _ hK

end Book

end TopologyByExample.Forcing
