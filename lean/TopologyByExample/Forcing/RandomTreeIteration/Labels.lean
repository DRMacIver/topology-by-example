/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Step
public import TopologyByExample.Forcing.QSetIteration.Escape
public import TopologyByExample.Forcing.QSetIteration.Step
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.QSetIteration.NoNew
import TopologyByExample.Forcing.QSetIteration.Preserve
import TopologyByExample.Forcing.Iteration.FiniteSupport
import all TopologyByExample.Forcing.SouslinFree.Preserve

/-!
# Catching families of sets with labels

Let `r` be a relation on `ω₁ × I` and let `E` be a family of subsets of `I`. The rows of `r` catch
`E` with labels if the following holds for each set `Y` of pairs `(ξ, y)`, where `y` is a subset of
`ω` from a fixed set of labels, such that the indices `ξ` are unbounded: there are `(η, y) ∈ Y` and
`e ∈ E` such that for each neighbourhood of `y` the rows of the indices with labels in this
neighbourhood cover `e`.

This property is stronger than catching without labels. It is preserved by finite support iterations
of posets with clustered colourings, posets with linked colourings and labels, and posets which add
no reals. The posets which make a set of reals a `Q`-set belong to the second class.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CanjarIteration

/-- The set `Y` of pairs of an index and a label contains `(η, y)` such that the rows of the indices
with labels in any neighbourhood of `y` cover a fixed member of `E`. -/
@[expose] def Caught (F r E Y : ZFSet.{u}) : Prop :=
  ∃ η y, ZFSet.pair η y ∈ Y ∧ ∃ e ∈ E, ∀ O ∈ F, Avoids O y → ∀ i ∈ e, ∃ ξ y',
    ZFSet.pair ξ y' ∈ Y ∧ ZFSet.pair ξ i ∈ r ∧ Avoids O y'

/-- The rows of `r` catch the family `E` in the model `N`, with labels in `Z` and neighbourhoods
given by `F`. -/
@[expose] def CatchesLabelled (W Z F r E : ZFSet.{u}) (N : Set ZFSet.{u}) : Prop :=
  ∀ Y ∈ N, Y ⊆ ZFSet.prod W Z → (∀ β ∈ W, ∃ ξ y, ZFSet.pair ξ y ∈ Y ∧ β ∈ ξ) → Caught F r E Y

variable {W Z F I r E : ZFSet.{u}} {N : Set ZFSet.{u}} [TransitiveModel N]

/-- Labels may be forgotten. -/
theorem CatchesLabelled.catches (h : CatchesLabelled W Z F r E N) (hZ : ∅ ∈ Z) (hF : ∅ ∈ F) :
    Catches W r E N := by
  intro Y hY hYW hu
  obtain ⟨_, _, -, e, he, h⟩ := h _ (prod_mem hY (singleton_mem (empty_mem N))) (fun z hz ↦ by
    obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hYW hξ, ZFSet.mem_singleton.mp hy ▸ hZ⟩) fun β hβ ↦ by
      obtain ⟨ξ, hξ, hβξ⟩ := hu β hβ
      exact ⟨ξ, ∅, ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_singleton.mpr rfl⟩, hβξ⟩
  refine ⟨e, he, fun i hi ↦ ?_⟩
  obtain ⟨ξ, y, hy, hr, -⟩ := h ∅ hF (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) i hi
  exact ⟨ξ, (ZFSet.pair_mem_prod.mp hy).1, hr⟩

/-- The pairs `(i, O)` such that some row with label in the neighbourhood `O` contains `i`. -/
private noncomputable def code (W Z F I r Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun i O ↦ ∃ ξ ∈ W, ∃ y ∈ Z, ZFSet.pair ξ y ∈ Y ∧ ZFSet.pair ξ i ∈ r ∧
    ∀ n ∈ O, n ∉ y) I F

private theorem code_mem {Y : ZFSet.{u}} (hW : W ∈ N) (hZ : Z ∈ N) (hF : F ∈ N) (hI : I ∈ N)
    (hr : r ∈ N) (hY : Y ∈ N) : code W Z F I r Y ∈ N :=
  pairSep_mem (by
    unfold Definable2
    definable_terms) hI hF

/-- If the countable set `code` belongs to a model in which `E` is caught, then `E` is caught by the
given set, which need not be in the model. -/
private theorem CatchesLabelled.of_code (h : CatchesLabelled W Z F r E N) (hW : W ∈ N) (hZ : Z ∈ N)
    (hF : F ∈ N) (hI : I ∈ N) (hr : r ∈ N) (hE : E ∈ N) (hEI : ∀ e ∈ E, e ⊆ I) {Y : ZFSet.{u}}
    (hY : code W Z F I r Y ∈ N) (hYs : Y ⊆ ZFSet.prod W Z)
    (hu : ∀ β ∈ W, ∃ ξ y, ZFSet.pair ξ y ∈ Y ∧ β ∈ ξ) : Caught F r E Y := by
  by_contra hno
  obtain ⟨U, hU⟩ : ∃ U, U = code W Z F I r Y := ⟨_, rfl⟩
  have hUm {i O : ZFSet.{u}} : ZFSet.pair i O ∈ U ↔ i ∈ I ∧ O ∈ F ∧
      ∃ ξ ∈ W, ∃ y ∈ Z, ZFSet.pair ξ y ∈ Y ∧ ZFSet.pair ξ i ∈ r ∧ ∀ n ∈ O, n ∉ y :=
    hU ▸ Filling.pair_mem_pairSep
  rw [← hU] at hY
  let Y' := ZFSet.pairSep (fun ξ y ↦ (∀ i ∈ I, ∀ O ∈ F, ZFSet.pair ξ i ∈ r → (∀ n ∈ O, n ∉ y) →
    ZFSet.pair i O ∈ U) ∧ ¬ ∃ e ∈ E, ∀ O ∈ F, (∀ n ∈ O, n ∉ y) → ∀ i ∈ e, ZFSet.pair i O ∈ U) W Z
  have hY' : Y' ∈ N := pairSep_mem (by
    unfold Definable2
    definable_terms) hW hZ
  obtain ⟨η, y, hy, e, he, hc⟩ := h Y' hY' (fun z hz ↦ by
    obtain ⟨ξ, hξ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩) fun β hβ ↦ by
      obtain ⟨ξ, y, hξy, hβξ⟩ := hu β hβ
      obtain ⟨hξ, hy⟩ := ZFSet.pair_mem_prod.mp (hYs hξy)
      refine ⟨ξ, y, Filling.pair_mem_pairSep.mpr ⟨hξ, hy, fun i hi O hO hr ha ↦
        hUm.mpr ⟨hi, hO, ξ, hξ, y, hy, hξy, hr, ha⟩, ?_⟩, hβξ⟩
      rintro ⟨e, he, h⟩
      refine hno ⟨ξ, y, hξy, e, he, fun O hO ha i hi ↦ ?_⟩
      obtain ⟨-, -, ξ', -, y', -, h1, h2, h3⟩ := hUm.mp (h O hO ha i hi)
      exact ⟨ξ', y', h1, h2, h3⟩
  refine (Filling.pair_mem_pairSep.mp hy).2.2.2 ⟨e, he, fun O hO ha i hi ↦ ?_⟩
  obtain ⟨ξ, y', h1, h2, h3⟩ := hc O hO ha i hi
  exact (Filling.pair_mem_pairSep.mp h1).2.2.1 i (hEI e he hi) O hO h2 h3

/-- An extension without new subsets of `I × F` keeps the property. -/
private theorem CatchesLabelled.of_no_new {N' : Set ZFSet.{u}} [TransitiveModel N']
    (h : CatchesLabelled W Z F r E N) (hN : N ⊆ N') (hW : W ∈ N) (hZ : Z ∈ N)
    (hF : F ∈ N) (hI : I ∈ N) (hr : r ∈ N) (hE : E ∈ N) (hEI : ∀ e ∈ E, e ⊆ I)
    (hn : ∀ C ∈ N', C ⊆ ZFSet.prod I F → C ∈ N) : CatchesLabelled W Z F r E N' :=
  fun _ hY hYs hu ↦ h.of_code hW hZ hF hI hr hE hEI
    (hn _ (code_mem (hN hW) (hN hZ) (hN hF) (hN hI) (hN hr) hY) fun z hz ↦ by
      obtain ⟨i, hi, O, hO, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hO⟩) hYs hu

section Table

/-- The condition `q` forces that the set of pairs named by the table `T` catches `E`. -/
private def CoversAt (W Z F r E R T q : ZFSet.{u}) : Prop :=
  ∃ η ∈ W, ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair η y) ∈ T ∧ ∃ e ∈ E, ∀ O ∈ F, (∀ n ∈ O, n ∉ y) →
    ∀ i ∈ e, ∀ q' ∈ W, ZFSet.pair q' q ∈ R → ∃ ρ ∈ W, ZFSet.pair ρ q' ∈ R ∧
      ∃ ξ ∈ W, ∃ y' ∈ Z, ZFSet.pair ρ (ZFSet.pair ξ y') ∈ T ∧ ZFSet.pair ξ i ∈ r ∧ ∀ n ∈ O, n ∉ y'

/-- The condition `q` forces the indices in the set named by the table `T` to be bounded. -/
private def BoundsAt (W Z R T q : ZFSet.{u}) : Prop :=
  ∃ γ ∈ W, ∀ ζ ∈ W, ZFSet.pair ζ q ∈ R → ∀ ξ ∈ W, ∀ y ∈ Z, ZFSet.pair ζ (ZFSet.pair ξ y) ∈ T →
    γ ∉ ξ

variable {R T c : ZFSet.{u}}

/-- If a condition does not force the indices to be bounded, then the conditions of some colour
below it name unboundedly many indices. -/
private theorem exists_colour (hW : W = aleph1In N) (hZ : Z ∈ N) (hR : R ∈ N) (hT : T ∈ N)
    (hc : c ∈ N) (hcf : ZFSet.IsFunc W ZFSet.omega c) {η : ZFSet.{u}} (hη : η ∈ W)
    (hno : ¬ BoundsAt W Z R T η) :
    ∃ n ∈ ZFSet.omega.{u}, ∀ β ∈ W, ∃ ξ ∈ W, β ∈ ξ ∧ ∃ y ∈ Z, ∃ z ∈ W, ZFSet.pair z n ∈ c ∧
      ZFSet.pair z η ∈ R ∧ ZFSet.pair z (ZFSet.pair ξ y) ∈ T := by
  have hWN : W ∈ N := hW ▸ aleph1In_mem
  have hηN := trans hWN hη
  let A := ZFSet.sep (fun ξ ↦ ∃ y ∈ Z, ∃ z ∈ W, ZFSet.pair z η ∈ R ∧
    ZFSet.pair z (ZFSet.pair ξ y) ∈ T) W
  have hA : A ∈ N := sep_mem' hWN (by definable_terms)
  have hRn : Definable2 N (fun n ξ ↦ ∃ y ∈ Z, ∃ z ∈ W, ZFSet.pair z n ∈ c ∧ ZFSet.pair z η ∈ R ∧
      ZFSet.pair z (ZFSet.pair ξ y) ∈ T) := by
    unfold Definable2
    definable_terms
  obtain ⟨n, hn, h⟩ := exists_unbounded_piece (N := N) omega_mem isCountableIn_omega hA hRn
    (fun β hβ ↦ by
      by_contra! hb
      exact hno ⟨β, hW ▸ hβ, fun ζ hζ hle ξ hξ y hy h ↦
        hb ξ (ZFSet.mem_sep.mpr ⟨hξ, y, hy, ζ, hζ, hle, h⟩)⟩) (hW ▸ ZFSet.sep_subset) fun ξ hξ ↦ by
      obtain ⟨-, y, hy, z, hz, h1, h2⟩ := ZFSet.mem_sep.mp hξ
      obtain ⟨n, hn, -⟩ := hcf.2 z hz
      exact ⟨n, (ZFSet.pair_mem_prod.mp (hcf.1 hn)).2, y, hy, z, hz, hn, h1, h2⟩
  refine ⟨n, hn, fun β hβ ↦ ?_⟩
  obtain ⟨ξ, hξ, h, hβξ⟩ := h β (hW ▸ hβ)
  exact ⟨ξ, (ZFSet.mem_sep.mp hξ).1, hβξ, h⟩

/-- For a clustered colouring, densely many conditions decide the name in one of the two ways. -/
private theorem Clustered.exists_covers_or_bounds (hW : W = aleph1In N) (hZ : Z ∈ N) (hr : r ∈ N)
    (hR : R ∈ N) (hT : T ∈ N) (hc : c ∈ N)
    (hFb : ∀ O ∈ F, ∃ k ∈ ZFSet.omega.{u}, O ⊆ k)
    (hFs : ∀ y ∈ Z, ∀ k ∈ ZFSet.omega.{u}, k \ y ∈ F)
    (hrefl : ∀ ζ ∈ W, ZFSet.pair ζ ζ ∈ R)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R)
    (hTd : ∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T)
    (hcol : Clustered N W R c) (hs : Spined N W I r E) (h : CatchesLabelled W Z F r E N)
    {η₀ : ZFSet.{u}} (hη₀ : η₀ ∈ W) :
    ∃ q ∈ W, ZFSet.pair q η₀ ∈ R ∧ (CoversAt W Z F r E R T q ∨ BoundsAt W Z R T q) := by
  by_cases hno : BoundsAt W Z R T η₀
  · exact ⟨η₀, hη₀, hrefl _ hη₀, .inr hno⟩
  obtain ⟨n, hn, hu⟩ := exists_colour hW hZ hR hT hc hcol.func hη₀ hno
  have hWN : W ∈ N := hW ▸ aleph1In_mem
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hηN := trans hWN hη₀
  have hnN := trans hω hn
  let A := ZFSet.pairSep (fun ξ y ↦ ∃ z ∈ W, ZFSet.pair z n ∈ c ∧ ZFSet.pair z η₀ ∈ R ∧
    ZFSet.pair z (ZFSet.pair ξ y) ∈ T) W Z
  have hA : A ∈ N := pairSep_mem (by
    unfold Definable2
    definable_terms) hWN hZ
  obtain ⟨η, y, hηy, e, he, hcov⟩ := h A hA (fun z hz ↦ by
    obtain ⟨ξ, hξ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩) fun β hβ ↦ by
      obtain ⟨ξ, hξ, hβξ, y, hy, h⟩ := hu β hβ
      exact ⟨ξ, y, Filling.pair_mem_pairSep.mpr ⟨hξ, hy, h⟩, hβξ⟩
  obtain ⟨hη, hy, z₀, hz₀, hz₀n, hz₀η, hz₀T⟩ := Filling.pair_mem_pairSep.mp hηy
  obtain ⟨σ, hσ, hσf, hσe, hσs⟩ := hs e he
  have hyN := trans hZ hy
  have hσp {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) : ZFSet.pair j (apply σ j) ∈ σ :=
    pair_apply_mem (isFunction_of_isFunc hσf) ((dom_eq_of_isFunc hσf).symm ▸ hj)
  have hran : ran σ ∈ N := ran_mem hσ
  -- Conditions with labels closer and closer to `y`, whose rows contain the terms of the spine.
  have hP : Definable2 N (fun j z ↦ ZFSet.pair z n ∈ c ∧ ∃ ξ ∈ W, ∃ y' ∈ Z,
      ZFSet.pair z (ZFSet.pair ξ y') ∈ T ∧ (∃ i ∈ ran σ, ZFSet.pair j i ∈ σ ∧ ZFSet.pair ξ i ∈ r) ∧
        ∀ m ∈ j, m ∉ y → m ∉ y') := by
    unfold Definable2
    definable_terms
  obtain ⟨z, hz, hzf, hzs⟩ := exists_selector_of_definable hω hWN hP fun j hj ↦ by
    obtain ⟨ξ, y', h1, h2, h3⟩ := hcov _ (hFs y hy j hj) (fun m hm ↦ (ZFSet.mem_sdiff.mp hm).2) _
      (hσe j hj)
    obtain ⟨hξ, hy', z, hz, h4, -, h5⟩ := Filling.pair_mem_pairSep.mp h1
    exact ⟨z, hz, h4, ξ, hξ, y', hy', h5, ⟨_, mem_ran.mpr ⟨j, hσp hj⟩, hσp hj, h2⟩,
      fun m hm hmy ↦ h3 m (ZFSet.mem_sdiff.mpr ⟨hm, hmy⟩)⟩
  obtain ⟨q, hq, hqz, hqc⟩ := hcol.cluster z hz hzf n hn z₀ hz₀ hz₀n fun j hj ↦ (hzs j hj).1
  refine ⟨q, hq, htr _ _ _ hqz hz₀η, .inl ⟨η, hη, y, hy, hTd _ _ _ hqz hz₀T, e, he,
    fun O hO ha i hi q' hq' hle ↦ ?_⟩⟩
  obtain ⟨k, hk, hkr⟩ := hσs i hi
  obtain ⟨l, hl, hOl⟩ := hFb O hO
  obtain ⟨m, hm, hkm, hlm⟩ : ∃ m ∈ ZFSet.omega.{u}, k ⊆ m ∧ l ⊆ m := by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
    exact ⟨_, zfNat_mem_omega (max k l), zfNat_subset_iff.mpr (le_max_left k l),
      zfNat_subset_iff.mpr (le_max_right k l)⟩
  obtain ⟨j, hj, hmj, ρ, hρ, hρq, hρz⟩ := hqc q' hq' hle m hm
  obtain ⟨-, ξ, hξ, y', hy', hzξ, ⟨i', -, hi', hri⟩, hyy'⟩ := hzs j hj
  refine ⟨ρ, hρ, hρq, ξ, hξ, y', hy', hTd _ _ _ hρz hzξ, hkr j hj (hkm.trans hmj) ξ hξ ?_,
    fun a haO ↦ hyy' a (hmj (hlm (hOl haO))) (ha a haO)⟩
  rwa [(isFunction_of_isFunc hσf).2 _ _ _ (hσp hj) hi']

/-- For a linked colouring, densely many conditions decide the name in one of the two ways. -/
private theorem Linked.exists_covers_or_bounds {d : EscapeData.{u}} (hd : d.In N)
    (hW : d.W = aleph1In N) {j l : ZFSet.{u}} (hj : j ∈ N) (hJ : IsJoin d j) (hR : R ∈ N)
    (hT : T ∈ N) (hc : c ∈ N) (hl : l ∈ N) (hrefl : ∀ ζ ∈ d.W, ZFSet.pair ζ ζ ∈ R)
    (hTd : ∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T)
    (hL : Linked d R c l) (h : CatchesLabelled d.W d.Z d.F r E N)
    {η₀ : ZFSet.{u}} (hη₀ : η₀ ∈ d.W) :
    ∃ q ∈ d.W, ZFSet.pair q η₀ ∈ R ∧
      (CoversAt d.W d.Z d.F r E R T q ∨ BoundsAt d.W d.Z R T q) := by
  by_cases hno : BoundsAt d.W d.Z R T η₀
  · exact ⟨η₀, hη₀, hrefl _ hη₀, .inr hno⟩
  obtain ⟨n, hn, hu⟩ := exists_colour hW hd.Z hR hT hc hL.colour hη₀ hno
  have hWN := hd.W
  have hZN := hd.Z
  have hηN := trans hd.W hη₀
  have hnN : n ∈ N := trans omega_mem hn
  let A := ZFSet.pairSep (fun ξ w ↦ ∃ z ∈ d.W, ∃ y ∈ d.Z, ∃ v ∈ d.Z, ZFSet.pair z n ∈ c ∧
    ZFSet.pair z η₀ ∈ R ∧ ZFSet.pair z (ZFSet.pair ξ y) ∈ T ∧ ZFSet.pair z v ∈ l ∧
      ZFSet.pair (ZFSet.pair y v) w ∈ j) d.W d.Z
  have hA : A ∈ N := pairSep_mem (by
    unfold Definable2
    definable_terms) hWN hZN
  obtain ⟨η, w, hηw, e, he, hcov⟩ := h A hA (fun z hz ↦ by
    obtain ⟨ξ, hξ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩) fun β hβ ↦ by
      obtain ⟨ξ, hξ, hβξ, y, hy, z, hz, h1, h2, h3⟩ := hu β hβ
      obtain ⟨v, hv, -⟩ := hL.label.2 z hz
      have hvZ := (ZFSet.pair_mem_prod.mp (hL.label.1 hv)).2
      obtain ⟨w, hw, -⟩ := hJ.func.2 _ (ZFSet.pair_mem_prod.mpr ⟨hy, hvZ⟩)
      exact ⟨ξ, w, Filling.pair_mem_pairSep.mpr ⟨hξ, (ZFSet.pair_mem_prod.mp (hJ.func.1 hw)).2,
        z, hz, y, hy, v, hvZ, h1, h2, h3, hv, hw⟩, hβξ⟩
  obtain ⟨hη, -, q, hq, y, hy, v, hv, hqn, hqη, hqT, hqv, hw⟩ := Filling.pair_mem_pairSep.mp hηw
  refine ⟨q, hq, hqη, .inl ⟨η, hη, y, hy, hqT, e, he, fun O hO ha i hi q' hq' hle ↦ ?_⟩⟩
  obtain ⟨U, hU, hUv, hcomp⟩ := hL.compat q' hq' q hq hle n hn hqn v hv hqv
  obtain ⟨V, hV, hVw, hVr⟩ := hJ.refine y v w hw O hO U hU ha hUv
  obtain ⟨ξ, w', h1, hri, hVw'⟩ := hcov V hV hVw i hi
  obtain ⟨hξ, -, z, hz, y', hy', v', hv', hzn, -, hzT, hzv, hw'⟩ := Filling.pair_mem_pairSep.mp h1
  obtain ⟨hOy', hUv'⟩ := hVr y' v' w' hw' hVw'
  obtain ⟨ρ, hρ, hρq, hρz⟩ := hcomp z hz hzn v' hv' hzv hUv'
  exact ⟨ρ, hρ, hρq, ξ, hξ, y', hy', hTd _ _ _ hρz hzT, hri, hOy'⟩

end Table

namespace Book

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- A successor stage keeps the property if densely many conditions decide each name. -/
private theorem catchesLabelled_succ (hZ : Z ∈ M.carrier) (hF : F ∈ M.carrier)
    (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β))
    (hr : r ∈ (M.extend _ hK).carrier) (hE : E ∈ (M.extend _ hK).carrier)
    (h : ∀ T ∈ (M.extend _ hK).carrier, (∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ B.rel hβ (B.res G β) →
        ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T) → ∀ η ∈ aleph1In M.carrier,
      ∃ q ∈ aleph1In M.carrier, ZFSet.pair q η ∈ B.rel hβ (B.res G β) ∧
        (CoversAt (aleph1In M.carrier) Z F r E (B.rel hβ (B.res G β)) T q ∨
          BoundsAt (aleph1In M.carrier) Z (B.rel hβ (B.res G β)) T q)) :
    CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hG).carrier := by
  intro Y hY hYs hu
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hsub : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hW := aleph1In_mem (M := M.carrier)
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  obtain ⟨R, hRe⟩ : ∃ R, R = B.rel hβ (B.res G β) := ⟨_, rfl⟩
  have hR : R ∈ (M.extend _ hK).carrier := hRe ▸
    fsEvalRel_mem_ext hMN (name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
  obtain ⟨hrefl, -, htr⟩ := (fsIter_isPreorder_iff M B.mem B.func hil (name_mem hβ)).mp hgood.1 _ hK
  change ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ B.rel hβ (B.res G β) at hrefl
  change ∀ ξ η ζ, ZFSet.pair ξ η ∈ B.rel hβ (B.res G β) → ZFSet.pair η ζ ∈
    B.rel hβ (B.res G β) → ZFSet.pair ξ ζ ∈ B.rel hβ (B.res G β) at htr
  obtain ⟨T, hT, hTd, hTY⟩ := exists_succ_table hβ hgood hG hK (prod_mem hW hZ) hY
  replace h := h T hT hTd
  -- Two coordinates of the generic filter have a common extension.
  have hcommon {p q : ZFSet.{u}} (hp : p ∈ G) (hpd : β ∈ dom p) (hq : q ∈ G) (hqd : β ∈ dom q) :
      ∃ v ∈ G, β ∈ dom v ∧ apply v β ∈ aleph1In M.carrier ∧
        ZFSet.pair (apply v β) (apply p β) ∈ B.rel hβ (B.res G β) ∧
        ZFSet.pair (apply v β) (apply q β) ∈ B.rel hβ (B.res G β) := by
    obtain ⟨u, hu, hup, huq⟩ := hG.directed hp hq
    obtain ⟨v, hv, hvd, hvu⟩ := exists_top hβ hG hu
    have hvK := restrict_mem_res hi hil hsub hG hv
    exact ⟨v, hv, hvd, (dom_apply hi (hG.subset hv) hvd).1,
      rel_of_le hβ hgood hK ((B.poset hi).le_trans hvu hup) hpd hvK,
      rel_of_le hβ hgood hK ((B.poset hi).le_trans hvu huq) hqd hvK⟩
  rw [← hRe] at h hrefl htr hTd hcommon
  have hWN := hMN hW
  have hZN := hMN hZ
  have hFN := hMN hF
  obtain ⟨q, hqG, hqd, hqD⟩ := exists_top_mem hβ hG hK (D := ZFSet.sep (fun q ↦
      CoversAt (aleph1In M.carrier) Z F r E R T q ∨ BoundsAt (aleph1In M.carrier) Z R T q)
        (aleph1In M.carrier)) (sep_mem' hWN (by
      unfold CoversAt BoundsAt
      definable_terms)) fun η hη ↦ by
    obtain ⟨q, hq, hqη, h⟩ := h η hη
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, h⟩, hq, hRe ▸ hqη⟩
  obtain ⟨hqW, hq | ⟨γ, hγ, hq⟩⟩ := ZFSet.mem_sep.mp hqD
  swap
  · obtain ⟨ξ, y, hξy, hγξ⟩ := hu γ hγ
    obtain ⟨hξ, hy⟩ := ZFSet.pair_mem_prod.mp (hYs hξy)
    obtain ⟨p, hp, hpd, hpT⟩ := (hTY _ (hYs hξy)).mp hξy
    obtain ⟨v, hv, hvd, hvW, hvp, hvq⟩ := hcommon hp hpd hqG hqd
    exact (hq _ hvW hvq ξ hξ y hy (hTd _ _ _ hvp hpT) hγξ).elim
  obtain ⟨η, hη, y, hy, hqT, e, he, hq⟩ := hq
  refine ⟨η, y, (hTY _ (ZFSet.pair_mem_prod.mpr ⟨hη, hy⟩)).mpr ⟨q, hqG, hqd, hqT⟩, e, he,
    fun O hO ha i hie ↦ ?_⟩
  have hiN := trans (trans hE he) hie
  have hON := trans hFN hO
  have hqN := trans hWN hqW
  obtain ⟨p, hpG, hpd, hpD⟩ := exists_top_mem hβ hG hK (D := ZFSet.sep (fun θ ↦
      (∃ ξ ∈ aleph1In M.carrier, ∃ y' ∈ Z, ZFSet.pair θ (ZFSet.pair ξ y') ∈ T ∧
        ZFSet.pair ξ i ∈ r ∧ ∀ n ∈ O, n ∉ y') ∨
      ¬ ∃ ρ ∈ aleph1In M.carrier, ZFSet.pair ρ θ ∈ R ∧ ZFSet.pair ρ (apply q β) ∈ R)
        (aleph1In M.carrier)) (sep_mem' hWN (by definable_terms)) fun ζ hζ ↦ by
    rw [← hRe]
    by_cases hcomp : ∃ ρ ∈ aleph1In M.carrier, ZFSet.pair ρ ζ ∈ R ∧ ZFSet.pair ρ (apply q β) ∈ R
    · obtain ⟨ρ, hρ, hρζ, hρq⟩ := hcomp
      obtain ⟨σ, hσ, hσρ, h2⟩ := hq O hO ha i hie ρ hρ hρq
      exact ⟨σ, ZFSet.mem_sep.mpr ⟨hσ, .inl h2⟩, hσ, htr _ _ _ hσρ hρζ⟩
    · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inr hcomp⟩, hζ, hrefl ζ hζ⟩
  rcases (ZFSet.mem_sep.mp hpD).2 with ⟨ξ, hξ, y', hy', h2, h3, h4⟩ | h2
  · exact ⟨ξ, y', (hTY _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hy'⟩)).mpr ⟨p, hpG, hpd, h2⟩, h3, h4⟩
  · obtain ⟨v, hv, hvd, hvW, hvp, hvq⟩ := hcommon hpG hpd hqG hqd
    exact (h2 ⟨_, hvW, hvp, hvq⟩).elim

/-- A limit with a countable cofinal set keeps the property. -/
private theorem catchesLabelled_limit {α K : ZFSet.{u}} (hZ : Z ∈ M.carrier) (hα : B.Index α)
    (h0 : α ≠ ∅) (hlim : ∀ β ∈ α, insert β β ∈ α) (hK : K ∈ M.carrier)
    (hKc : IsCountableIn M.carrier K) (hKα : K ⊆ α) (hcof : ∀ γ ∈ α, ¬ K ⊆ γ)
    (hG : IsGeneric (B.poset hα) G)
    (h : ∀ β, ∀ hβ : β ∈ α, ∀ hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β),
      CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hK).carrier) :
    CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hG).carrier := by
  intro Y hY hYs hu
  have hαM := B.index_mem hα
  have hαo := B.index_ordinal hα
  have hW := aleph1In_mem (M := M.carrier)
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hα) hG
  obtain ⟨D, hD, -, hYD⟩ := exists_decisions M _ hG hY (prod_mem hW hZ)
  have hWG := hMG hW
  have hZG := hMG hZ
  have hDG := hMG hD
  have hαG := hMG hαM
  obtain ⟨g, hg⟩ : ∃ g, g = genericSet (B.poset hα) G := ⟨_, rfl⟩
  have hgG : g ∈ (M.extend _ hG).carrier := hg ▸ genericSet_mem_genericExtension _ hG.toIsFilter
  have hgm {p : ZFSet.{u}} : p ∈ g ↔ p ∈ G := hg ▸ mem_genericSet hG.subset
  have hR : Definable2 (M.extend _ hG).carrier (fun β ξ ↦ ∃ p ∈ g,
      (∀ x ∈ α, ∀ ζ ∈ aleph1In M.carrier, ZFSet.pair x ζ ∈ p → x ∈ β) ∧
        ∃ y ∈ Z, ZFSet.pair p (ZFSet.pair ξ y) ∈ D) := by
    unfold Definable2
    definable_terms
  have hA : ZFSet.sep (fun ξ ↦ ∃ y ∈ Z, ZFSet.pair ξ y ∈ Y) (aleph1In M.carrier) ∈
      (M.extend _ hG).carrier := sep_mem' hWG (by definable_terms)
  obtain ⟨β, hβK, hβu⟩ := exists_unbounded_piece (N := (M.extend _ hG).carrier) (hMG hK)
    (hKc.in_larger_model hMG) hA hR (fun β hβ ↦ by
      obtain ⟨ξ, y, hξy, hβξ⟩ := hu β (h1 ▸ hβ)
      obtain ⟨hξ, hy⟩ := ZFSet.pair_mem_prod.mp (hYs hξy)
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, y, hy, hξy⟩, hβξ⟩) (h1.symm ▸ ZFSet.sep_subset) fun ξ hξ ↦ by
      obtain ⟨hξ, y, hy, hξy⟩ := ZFSet.mem_sep.mp hξ
      obtain ⟨p, hp, hpD⟩ := (hYD _ (hYs hξy)).mp hξy
      obtain ⟨-, hps, -, hpf⟩ := (mem_fsDomain hαM).mp (hG.subset hp)
      obtain ⟨γ, hγ, hpγ⟩ := exists_bound_finite_subset_limit hαo h0 hlim (fun x hx ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hx
        exact (ZFSet.pair_mem_prod.mp (hps hy)).1) hpf
      obtain ⟨β, hβK, hβγ⟩ : ∃ β ∈ K, β ∉ γ := by
        by_contra! h
        exact hcof γ hγ h
      have hγβ : γ ⊆ β := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hγ) (hαo.mem (hKα hβK)) with h | rfl | h
        exacts [(hαo.mem (hKα hβK)).isTransitive _ h, fun _ h ↦ h, (hβγ h).elim]
      exact ⟨β, hβK, p, hgm.mpr hp, fun x _ ζ _ hx ↦ hγβ (hpγ (mem_dom.mpr ⟨ζ, hx⟩)), y, hy, hpD⟩
  rw [h1] at hβu
  have hβ := hKα hβK
  have hβi := B.index_of_mem hα hβ
  have hs := B.subset_of_mem hα hβ
  have hKβ := res_generic hα hβi hs hG
  have hMK : M.carrier ⊆ (M.extend _ hKβ).carrier := subset_genericExtension _ hKβ.one_mem
  have hWK := hMK hW
  have hZK := hMK hZ
  have hDK := hMK hD
  obtain ⟨k, hk⟩ : ∃ k, k = genericSet (B.poset hβi) (B.res G β) := ⟨_, rfl⟩
  have hkK : k ∈ (M.extend _ hKβ).carrier := hk ▸ genericSet_mem_genericExtension _ hKβ.toIsFilter
  have hkm {p : ZFSet.{u}} : p ∈ k ↔ p ∈ B.res G β := hk ▸ mem_genericSet hKβ.subset
  let A := ZFSet.pairSep (fun ξ y ↦ ∃ p ∈ k, ZFSet.pair p (ZFSet.pair ξ y) ∈ D)
    (aleph1In M.carrier) Z
  have hA : A ∈ (M.extend _ hKβ).carrier := pairSep_mem (by
    unfold Definable2
    definable_terms) hWK hZK
  have hAY {ξ y : ZFSet.{u}} (h : ZFSet.pair ξ y ∈ A) : ZFSet.pair ξ y ∈ Y := by
    obtain ⟨hξ, hy, p, hp, hpD⟩ := Filling.pair_mem_pairSep.mp h
    exact (hYD _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩)).mpr ⟨p, (hkm.mp hp).1, hpD⟩
  obtain ⟨η, y, hηy, e, he, hcov⟩ := h β hβ hKβ A hA (fun z hz ↦ by
    obtain ⟨ξ, hξ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩) fun b hb ↦ by
      obtain ⟨ξ, hξ, ⟨p, hp, hpd, y, hy, hpD⟩, hbξ⟩ := hβu b hb
      have hpG := hgm.mp hp
      have hpβ := (mem_fsDomain_iff_dom_subset (B.index_mem hβi) hαM hs).mpr
        ⟨hG.subset hpG, fun x hx ↦ by
          obtain ⟨ζ, hx⟩ := mem_dom.mp hx
          have h := ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp (hG.subset hpG)).2.1 hx)
          exact hpd x h.1 ζ h.2 hx⟩
      exact ⟨ξ, y, Filling.pair_mem_pairSep.mpr ⟨(ZFSet.mem_sep.mp hξ).1, hy, p,
        hkm.mpr ⟨hpG, hpβ⟩, hpD⟩, hbξ⟩
  refine ⟨η, y, hAY hηy, e, he, fun O hO ha i hi ↦ ?_⟩
  obtain ⟨ξ, y', h1, h2⟩ := hcov O hO ha i hi
  exact ⟨ξ, y', hAY h1, h2⟩

/-- The relation used at every stage has a clustered colouring, or a linked colouring with labels,
or settles relations with values in `I`. -/
@[expose] def TemperedAt (B : Book M) (d : EscapeData.{u}) (I : ZFSet.{u}) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      (∃ c ∈ (M.extend _ hK).carrier,
        Clustered (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) c) ∨
      (∃ c ∈ (M.extend _ hK).carrier, ∃ e ∈ (M.extend _ hK).carrier,
        Linked d (B.rel hβ K) c e) ∨
      Settles (M.extend _ hK).carrier (aleph1In M.carrier) I (B.rel hβ K)

/-- If the rows of `r` catch a family `E` with spines in the ground model, with labels, then they do
so in the extension by each stage. -/
theorem catchesLabelled_extend {d : EscapeData.{u}} (hd : d.In M.carrier)
    (hW : d.W = aleph1In M.carrier) {j : ZFSet.{u}} (hj : j ∈ M.carrier) (hJ : IsJoin d j)
    (hFb : ∀ O ∈ d.F, ∃ k ∈ ZFSet.omega.{u}, O ⊆ k)
    (hFs : ∀ y ∈ d.Z, ∀ k ∈ ZFSet.omega.{u}, k \ y ∈ d.F)
    (hI : I ∈ M.carrier) (hIc : IsCountableIn M.carrier (ZFSet.prod I d.F))
    (hB : B.TemperedAt d (ZFSet.prod I d.F)) (hr : r ∈ M.carrier) (hE : E ∈ M.carrier)
    (hEI : ∀ e ∈ E, e ⊆ I) (hs : Spined M.carrier (aleph1In M.carrier) I r E)
    (h : CatchesLabelled (aleph1In M.carrier) d.Z d.F r E M.carrier) (α : ZFSet.{u}) :
    ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hG).carrier := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα G hG
  have hW1 := aleph1In_mem (M := M.carrier)
  have hIF := prod_mem hI hd.F
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  -- No new subsets of `I × F` since an earlier stage.
  have hnn (β : ZFSet.{u}) (hβ : β ∈ α)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β))
      (hn : ∀ C ∈ (M.extend _ hG).carrier, C ⊆ ZFSet.prod I d.F → C ∈ (M.extend _ hK).carrier) :
      CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hG).carrier := by
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    exact (ih β hβ _ _ hK).of_no_new (fsIter_extend_subset B.mem B.func hα (B.index_of_mem hα hβ)
      (B.subset_of_mem hα hβ) hK hG rfl) (hMK hW1) (hMK hd.Z) (hMK hd.F) (hMK hI) (hMK hr)
        (hMK hE) hEI hn
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact h.of_no_new hMG hW1 hd.Z hd.F hI hr hE hEI fun C hC hCI ↦ no_new_zero hG hIF hC hCI
  · have hK := res_generic hα (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    have hm := ZFSet.mem_insert β β
    by_cases hgood : B.Good β
    · have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
        ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)) hK
      have hR : B.rel hβ (B.res G β) ∈ (M.extend _ hK).carrier :=
        fsEvalRel_mem_ext hMK (name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
      obtain ⟨hrefl, -, htr⟩ :=
        (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hβ) (name_mem hβ)).mp hgood.1 _ hK
      have hβc := ih β hm (B.index_lt hβ) _ hK
      rcases hB β hβ hgood _ hK with ⟨c, hc, hcol⟩ | ⟨c, hc, e, he, hL⟩ | hS
      · exact catchesLabelled_succ hd.Z hd.F hβ hgood hG hK (hMK hr) (hMK hE) fun T hT hTd η hη ↦
          hcol.exists_covers_or_bounds h1.symm (hMK hd.Z) (hMK hr) hR hT hc hFb hFs hrefl htr hTd
            (hs.mono hMK) hβc hη
      · refine catchesLabelled_succ hd.Z hd.F hβ hgood hG hK (hMK hr) (hMK hE)
          fun T hT hTd η hη ↦ ?_
        have := hL.exists_covers_or_bounds (hd.mono hMK) (hW.trans h1.symm) (hMK hj) hJ hR hT hc he
          (hW.symm ▸ hrefl) hTd (hW.symm ▸ hβc) (hW.symm ▸ hη)
        rwa [hW] at this
      · exact hnn β hm hK fun C hC hCI ↦ no_new_settles hβ hgood hG hK hIF hS hC hCI
    · exact hnn β hm hK fun C hC hCI ↦ no_new_bad hβ hgood hG hK hIF hC hCI
  · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro Y hY hYs hu
      obtain ⟨β, hβ, hK, hC⟩ := no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno hG hIF hIc
        (code_mem (hMG hW1) (hMG hd.Z) (hMG hd.F) (hMG hI) (hMG hr) hY) fun z hz ↦ by
          obtain ⟨i, hi, O, hO, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hi, hO⟩
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      exact (ih β hβ _ _ hK).of_code (hMK hW1) (hMK hd.Z) (hMK hd.F) (hMK hI) (hMK hr) (hMK hE) hEI
        hC hYs hu
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact catchesLabelled_limit hd.Z hα h0 hlim hK hKc hKα hcof hG fun β hβ hK ↦ ih β hβ _ _ hK

end Book

end TopologyByExample.Forcing
