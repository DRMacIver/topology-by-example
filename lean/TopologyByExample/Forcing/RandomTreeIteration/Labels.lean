/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Step
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.HechlerIteration.Cond
import TopologyByExample.Forcing.Iteration.FiniteSupport.Kept
import TopologyByExample.Forcing.Extension.Decisions
import TopologyByExample.Forcing.PartitionForcing.Definability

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

* `CatchesLabelled.of_tables`: a generic filter of a poset keeps the property if densely many
  conditions decide each name in one of two ways.
* `Clustered.exists_covers_or_bounds`, `Linked.exists_covers_or_bounds`: this holds for the first
  two kinds of posets.
* `FSFrame.catchesLabelled_extend_of_succ`, `Book.catchesLabelled_extend_of_succ`: a finite support
  iteration keeps the property if its successor stages do.
* `Book.catchesLabelled_extend`: the preservation theorem.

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
@[expose] noncomputable def labelCode (W Z F I r Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun i O ↦ ∃ ξ ∈ W, ∃ y ∈ Z, ZFSet.pair ξ y ∈ Y ∧ ZFSet.pair ξ i ∈ r ∧
    ∀ n ∈ O, n ∉ y) I F

theorem code_mem {Y : ZFSet.{u}} (hW : W ∈ N) (hZ : Z ∈ N) (hF : F ∈ N) (hI : I ∈ N)
    (hr : r ∈ N) (hY : Y ∈ N) : labelCode W Z F I r Y ∈ N :=
  pairSep_mem (by
    unfold Definable2
    zfdef) hI hF

/-- If the countable set `code` belongs to a model in which `E` is caught, then `E` is caught by the
given set, which need not be in the model. -/
theorem CatchesLabelled.of_code (h : CatchesLabelled W Z F r E N) (hW : W ∈ N) (hZ : Z ∈ N)
    (hF : F ∈ N) (hI : I ∈ N) (hr : r ∈ N) (hE : E ∈ N) (hEI : ∀ e ∈ E, e ⊆ I) {Y : ZFSet.{u}}
    (hY : labelCode W Z F I r Y ∈ N) (hYs : Y ⊆ ZFSet.prod W Z)
    (hu : ∀ β ∈ W, ∃ ξ y, ZFSet.pair ξ y ∈ Y ∧ β ∈ ξ) : Caught F r E Y := by
  by_contra hno
  obtain ⟨U, hU⟩ : ∃ U, U = labelCode W Z F I r Y := ⟨_, rfl⟩
  have hUm {i O : ZFSet.{u}} : ZFSet.pair i O ∈ U ↔ i ∈ I ∧ O ∈ F ∧
      ∃ ξ ∈ W, ∃ y ∈ Z, ZFSet.pair ξ y ∈ Y ∧ ZFSet.pair ξ i ∈ r ∧ ∀ n ∈ O, n ∉ y :=
    hU ▸ pair_mem_pairSep
  rw [← hU] at hY
  let Y' := ZFSet.pairSep (fun ξ y ↦ (∀ i ∈ I, ∀ O ∈ F, ZFSet.pair ξ i ∈ r → (∀ n ∈ O, n ∉ y) →
    ZFSet.pair i O ∈ U) ∧ ¬ ∃ e ∈ E, ∀ O ∈ F, (∀ n ∈ O, n ∉ y) → ∀ i ∈ e, ZFSet.pair i O ∈ U) W Z
  have hY' : Y' ∈ N := pairSep_mem (by
    unfold Definable2
    zfdef) hW hZ
  obtain ⟨η, y, hy, e, he, hc⟩ := h Y' hY' (fun z hz ↦ by
    obtain ⟨ξ, hξ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩) fun β hβ ↦ by
      obtain ⟨ξ, y, hξy, hβξ⟩ := hu β hβ
      obtain ⟨hξ, hy⟩ := ZFSet.pair_mem_prod.mp (hYs hξy)
      refine ⟨ξ, y, pair_mem_pairSep.mpr ⟨hξ, hy, fun i hi O hO hr ha ↦
        hUm.mpr ⟨hi, hO, ξ, hξ, y, hy, hξy, hr, ha⟩, ?_⟩, hβξ⟩
      rintro ⟨e, he, h⟩
      refine hno ⟨ξ, y, hξy, e, he, fun O hO ha i hi ↦ ?_⟩
      obtain ⟨-, -, ξ', -, y', -, h1, h2, h3⟩ := hUm.mp (h O hO ha i hi)
      exact ⟨ξ', y', h1, h2, h3⟩
  refine (pair_mem_pairSep.mp hy).2.2.2 ⟨e, he, fun O hO ha i hi ↦ ?_⟩
  obtain ⟨ξ, y', h1, h2, h3⟩ := hc O hO ha i hi
  exact (pair_mem_pairSep.mp h1).2.2.1 i (hEI e he hi) O hO h2 h3

/-- An extension without new subsets of `I × F` keeps the property. -/
theorem CatchesLabelled.of_no_new {N' : Set ZFSet.{u}} [TransitiveModel N']
    (h : CatchesLabelled W Z F r E N) (hN : N ⊆ N') (hW : W ∈ N) (hZ : Z ∈ N)
    (hF : F ∈ N) (hI : I ∈ N) (hr : r ∈ N) (hE : E ∈ N) (hEI : ∀ e ∈ E, e ⊆ I)
    (hn : ∀ C ∈ N', C ⊆ ZFSet.prod I F → C ∈ N) : CatchesLabelled W Z F r E N' :=
  fun _ hY hYs hu ↦ h.of_code hW hZ hF hI hr hE hEI
    (hn _ (code_mem (hN hW) (hN hZ) (hN hF) (hN hI) (hN hr) hY) fun z hz ↦ by
      obtain ⟨i, hi, O, hO, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hO⟩) hYs hu

section Table

/-- The condition `q` forces that the set of pairs named by the table `T` catches `E`. Here `O` is
the set of conditions. -/
@[expose] def LabelCoversAt (O W Z F r E R T q : ZFSet.{u}) : Prop :=
  ∃ η ∈ W, ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair η y) ∈ T ∧ ∃ e ∈ E, ∀ V ∈ F, (∀ n ∈ V, n ∉ y) →
    ∀ i ∈ e, ∀ q' ∈ O, ZFSet.pair q' q ∈ R → ∃ ρ ∈ O, ZFSet.pair ρ q' ∈ R ∧
      ∃ ξ ∈ W, ∃ y' ∈ Z, ZFSet.pair ρ (ZFSet.pair ξ y') ∈ T ∧ ZFSet.pair ξ i ∈ r ∧ ∀ n ∈ V, n ∉ y'

/-- The condition `q` forces the indices in the set named by the table `T` to be bounded. -/
@[expose] def LabelBoundsAt (O W Z R T q : ZFSet.{u}) : Prop :=
  ∃ γ ∈ W, ∀ ζ ∈ O, ZFSet.pair ζ q ∈ R → ∀ ξ ∈ W, ∀ y ∈ Z, ZFSet.pair ζ (ZFSet.pair ξ y) ∈ T →
    γ ∉ ξ

variable {O R T c : ZFSet.{u}}

/-- An extension by a filter `H` in which all sets of pairs have tables keeps the property if
densely many conditions decide each table. -/
theorem CatchesLabelled.of_tables {N' : Set ZFSet.{u}} {H : ZFSet.{u}} (hO : O ∈ N) (hR : R ∈ N)
    (hW : W ∈ N) (hZ : Z ∈ N) (hF : F ∈ N) (hr : r ∈ N) (hE : E ∈ N) (hHO : H ⊆ O)
    (hrefl : ∀ ζ ∈ O, ZFSet.pair ζ ζ ∈ R)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R)
    (hdir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R)
    (hgen : ∀ D ∈ N, (∀ ξ ∈ O, ∃ η ∈ D, η ∈ O ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D)
    (htab : ∀ Y ∈ N', ∃ T ∈ N,
      (∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T) ∧
      ∀ i ∈ ZFSet.prod W Z, i ∈ Y ↔ ∃ ζ ∈ H, ZFSet.pair ζ i ∈ T)
    (h : ∀ T ∈ N, (∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T) →
      ∀ η ∈ O, ∃ q ∈ O, ZFSet.pair q η ∈ R ∧
        (LabelCoversAt O W Z F r E R T q ∨ LabelBoundsAt O W Z R T q)) :
    CatchesLabelled W Z F r E N' := by
  intro Y hY hYs hu
  obtain ⟨T, hT, hTd, hTY⟩ := htab Y hY
  obtain ⟨q, hqH, hqD⟩ := hgen (ZFSet.sep (fun q ↦
      LabelCoversAt O W Z F r E R T q ∨ LabelBoundsAt O W Z R T q) O) (sep_mem' hO (by
      unfold LabelCoversAt LabelBoundsAt
      zfdef)) fun η hη ↦ by
    obtain ⟨q, hq, hqη, h⟩ := h T hT hTd η hη
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, h⟩, hq, hqη⟩
  obtain ⟨hqO, hq | ⟨γ, hγ, hq⟩⟩ := ZFSet.mem_sep.mp hqD
  swap
  · obtain ⟨ξ, y, hξy, hγξ⟩ := hu γ hγ
    obtain ⟨hξ, hy⟩ := ZFSet.pair_mem_prod.mp (hYs hξy)
    obtain ⟨p, hp, hpT⟩ := (hTY _ (hYs hξy)).mp hξy
    obtain ⟨v, hv, hvp, hvq⟩ := hdir p hp q hqH
    exact (hq _ (hHO hv) hvq ξ hξ y hy (hTd _ _ _ hvp hpT) hγξ).elim
  obtain ⟨η, hη, y, hy, hqT, e, he, hq⟩ := hq
  refine ⟨η, y, (hTY _ (ZFSet.pair_mem_prod.mpr ⟨hη, hy⟩)).mpr ⟨q, hqH, hqT⟩, e, he,
    fun V hV ha i hie ↦ ?_⟩
  have hiN := trans (trans hE he) hie
  have hVN := trans hF hV
  have hqN := trans hO hqO
  obtain ⟨p, hpH, hpD⟩ := hgen (ZFSet.sep (fun θ ↦
      (∃ ξ ∈ W, ∃ y' ∈ Z, ZFSet.pair θ (ZFSet.pair ξ y') ∈ T ∧
        ZFSet.pair ξ i ∈ r ∧ ∀ n ∈ V, n ∉ y') ∨
      ¬ ∃ ρ ∈ O, ZFSet.pair ρ θ ∈ R ∧ ZFSet.pair ρ q ∈ R) O) (sep_mem' hO (by zfdef))
      fun ζ hζ ↦ by
    by_cases hcomp : ∃ ρ ∈ O, ZFSet.pair ρ ζ ∈ R ∧ ZFSet.pair ρ q ∈ R
    · obtain ⟨ρ, hρ, hρζ, hρq⟩ := hcomp
      obtain ⟨σ, hσ, hσρ, h2⟩ := hq V hV ha i hie ρ hρ hρq
      exact ⟨σ, ZFSet.mem_sep.mpr ⟨hσ, .inl h2⟩, hσ, htr _ _ _ hσρ hρζ⟩
    · exact ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, .inr hcomp⟩, hζ, hrefl ζ hζ⟩
  rcases (ZFSet.mem_sep.mp hpD).2 with ⟨ξ, hξ, y', hy', h2, h3, h4⟩ | h2
  · exact ⟨ξ, y', (hTY _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hy'⟩)).mpr ⟨p, hpH, h2⟩, h3, h4⟩
  · obtain ⟨v, hv, hvp, hvq⟩ := hdir p hpH q hqH
    exact (h2 ⟨_, hHO hv, hvp, hvq⟩).elim

/-- If a condition does not force the indices to be bounded, then the conditions of some colour
below it name unboundedly many indices. -/
private theorem exists_colour (hO : O ∈ N) (hW : W = aleph1In N) (hZ : Z ∈ N) (hR : R ∈ N)
    (hT : T ∈ N) (hc : c ∈ N) (hcf : ZFSet.IsFunc O ZFSet.omega c) {η : ZFSet.{u}} (hη : η ∈ O)
    (hno : ¬ LabelBoundsAt O W Z R T η) :
    ∃ n ∈ ZFSet.omega.{u}, ∀ β ∈ W, ∃ ξ ∈ W, β ∈ ξ ∧ ∃ y ∈ Z, ∃ z ∈ O, ZFSet.pair z n ∈ c ∧
      ZFSet.pair z η ∈ R ∧ ZFSet.pair z (ZFSet.pair ξ y) ∈ T := by
  have hWN : W ∈ N := hW ▸ aleph1In_mem
  have hηN := trans hO hη
  let A := ZFSet.sep (fun ξ ↦ ∃ y ∈ Z, ∃ z ∈ O, ZFSet.pair z η ∈ R ∧
    ZFSet.pair z (ZFSet.pair ξ y) ∈ T) W
  have hA : A ∈ N := sep_mem' hWN (by zfdef)
  have hRn : Definable2 N (fun n ξ ↦ ∃ y ∈ Z, ∃ z ∈ O, ZFSet.pair z n ∈ c ∧ ZFSet.pair z η ∈ R ∧
      ZFSet.pair z (ZFSet.pair ξ y) ∈ T) := by
    unfold Definable2
    zfdef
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
theorem Clustered.exists_covers_or_bounds (hO : O ∈ N) (hW : W = aleph1In N) (hZ : Z ∈ N)
    (hr : r ∈ N) (hR : R ∈ N) (hT : T ∈ N) (hc : c ∈ N)
    (hFb : ∀ O ∈ F, ∃ k ∈ ZFSet.omega.{u}, O ⊆ k)
    (hFs : ∀ y ∈ Z, ∀ k ∈ ZFSet.omega.{u}, k \ y ∈ F)
    (hrefl : ∀ ζ ∈ O, ZFSet.pair ζ ζ ∈ R)
    (htr : ∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R)
    (hTd : ∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T)
    (hcol : Clustered N O R c) (hs : Spined N W I r E) (h : CatchesLabelled W Z F r E N)
    {η₀ : ZFSet.{u}} (hη₀ : η₀ ∈ O) :
    ∃ q ∈ O, ZFSet.pair q η₀ ∈ R ∧
      (LabelCoversAt O W Z F r E R T q ∨ LabelBoundsAt O W Z R T q) := by
  by_cases hno : LabelBoundsAt O W Z R T η₀
  · exact ⟨η₀, hη₀, hrefl _ hη₀, .inr hno⟩
  obtain ⟨n, hn, hu⟩ := exists_colour hO hW hZ hR hT hc hcol.func hη₀ hno
  have hWN : W ∈ N := hW ▸ aleph1In_mem
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hηN := trans hO hη₀
  have hnN := trans hω hn
  let A := ZFSet.pairSep (fun ξ y ↦ ∃ z ∈ O, ZFSet.pair z n ∈ c ∧ ZFSet.pair z η₀ ∈ R ∧
    ZFSet.pair z (ZFSet.pair ξ y) ∈ T) W Z
  have hA : A ∈ N := pairSep_mem (by
    unfold Definable2
    zfdef) hWN hZ
  obtain ⟨η, y, hηy, e, he, hcov⟩ := h A hA (fun z hz ↦ by
    obtain ⟨ξ, hξ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩) fun β hβ ↦ by
      obtain ⟨ξ, hξ, hβξ, y, hy, h⟩ := hu β hβ
      exact ⟨ξ, y, pair_mem_pairSep.mpr ⟨hξ, hy, h⟩, hβξ⟩
  obtain ⟨hη, hy, z₀, hz₀, hz₀n, hz₀η, hz₀T⟩ := pair_mem_pairSep.mp hηy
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
    zfdef
  obtain ⟨z, hz, hzf, hzs⟩ := exists_selector_of_definable hω hO hP fun j hj ↦ by
    obtain ⟨ξ, y', h1, h2, h3⟩ := hcov _ (hFs y hy j hj) (fun m hm ↦ (ZFSet.mem_sdiff.mp hm).2) _
      (hσe j hj)
    obtain ⟨hξ, hy', z, hz, h4, -, h5⟩ := pair_mem_pairSep.mp h1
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
theorem Linked.exists_covers_or_bounds {d : EscapeData.{u}} (hd : d.In N)
    (hW : d.W = aleph1In N) {j l : ZFSet.{u}} (hj : j ∈ N) (hJ : IsJoin d j) (hR : R ∈ N)
    (hT : T ∈ N) (hc : c ∈ N) (hl : l ∈ N) (hrefl : ∀ ζ ∈ d.W, ZFSet.pair ζ ζ ∈ R)
    (hTd : ∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T)
    (hL : Linked d R c l) (h : CatchesLabelled d.W d.Z d.F r E N)
    {η₀ : ZFSet.{u}} (hη₀ : η₀ ∈ d.W) :
    ∃ q ∈ d.W, ZFSet.pair q η₀ ∈ R ∧
      (LabelCoversAt d.W d.W d.Z d.F r E R T q ∨ LabelBoundsAt d.W d.W d.Z R T q) := by
  by_cases hno : LabelBoundsAt d.W d.W d.Z R T η₀
  · exact ⟨η₀, hη₀, hrefl _ hη₀, .inr hno⟩
  obtain ⟨n, hn, hu⟩ := exists_colour hd.W hW hd.Z hR hT hc hL.colour hη₀ hno
  have hWN := hd.W
  have hZN := hd.Z
  have hηN := trans hd.W hη₀
  have hnN : n ∈ N := trans omega_mem hn
  let A := ZFSet.pairSep (fun ξ w ↦ ∃ z ∈ d.W, ∃ y ∈ d.Z, ∃ v ∈ d.Z, ZFSet.pair z n ∈ c ∧
    ZFSet.pair z η₀ ∈ R ∧ ZFSet.pair z (ZFSet.pair ξ y) ∈ T ∧ ZFSet.pair z v ∈ l ∧
      ZFSet.pair (ZFSet.pair y v) w ∈ j) d.W d.Z
  have hA : A ∈ N := pairSep_mem (by
    unfold Definable2
    zfdef) hWN hZN
  obtain ⟨η, w, hηw, e, he, hcov⟩ := h A hA (fun z hz ↦ by
    obtain ⟨ξ, hξ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩) fun β hβ ↦ by
      obtain ⟨ξ, hξ, hβξ, y, hy, z, hz, h1, h2, h3⟩ := hu β hβ
      obtain ⟨v, hv, -⟩ := hL.label.2 z hz
      have hvZ := (ZFSet.pair_mem_prod.mp (hL.label.1 hv)).2
      obtain ⟨w, hw, -⟩ := hJ.func.2 _ (ZFSet.pair_mem_prod.mpr ⟨hy, hvZ⟩)
      exact ⟨ξ, w, pair_mem_pairSep.mpr ⟨hξ, (ZFSet.pair_mem_prod.mp (hJ.func.1 hw)).2,
        z, hz, y, hy, v, hvZ, h1, h2, h3, hv, hw⟩, hβξ⟩
  obtain ⟨hη, -, q, hq, y, hy, v, hv, hqn, hqη, hqT, hqv, hw⟩ := pair_mem_pairSep.mp hηw
  refine ⟨q, hq, hqη, .inl ⟨η, hη, y, hy, hqT, e, he, fun O hO ha i hi q' hq' hle ↦ ?_⟩⟩
  obtain ⟨U, hU, hUv, hcomp⟩ := hL.compat q' hq' q hq hle n hn hqn v hv hqv
  obtain ⟨V, hV, hVw, hVr⟩ := hJ.refine y v w hw O hO U hU ha hUv
  obtain ⟨ξ, w', h1, hri, hVw'⟩ := hcov V hV hVw i hi
  obtain ⟨hξ, -, z, hz, y', hy', v', hv', hzn, -, hzT, hzv, hw'⟩ := pair_mem_pairSep.mp h1
  obtain ⟨hOy', hUv'⟩ := hVr y' v' w' hw' hVw'
  obtain ⟨ρ, hρ, hρq, hρz⟩ := hcomp z hz hzn v' hv' hzv hUv'
  exact ⟨ρ, hρ, hρq, ξ, hξ, y', hy', hTd _ _ _ hρz hzT, hri, hOy'⟩

end Table

namespace FSFrame

variable {M : CTM.{u}} {I : FSFrame M.carrier} {book : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc I.L I.names book}

/-- A successor stage keeps the property if densely many conditions decide each name. -/
theorem catchesLabelled_succ {β : ZFSet.{u}} (hZ : Z ∈ M.carrier) (hF : F ∈ M.carrier)
    (hβ : β ∈ I.L) (hα : insert β β ∈ insert I.L I.L)
    (hgood : I.Good β (I.le book β) (apply book β)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf (insert β β) hα) G)
    (hK : IsGeneric (I.before hb hbf hβ) (I.res G β))
    (hr : r ∈ (M.extend _ hK).carrier) (hE : E ∈ (M.extend _ hK).carrier) {R : ZFSet.{u}}
    (hR : R = I.eval (apply book β) (genericSet (I.before hb hbf hβ) (I.res G β)))
    (h : ∀ T ∈ (M.extend _ hK).carrier,
      (∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T) →
      ∀ η ∈ I.W, ∃ q ∈ I.W, ZFSet.pair q η ∈ R ∧
        (LabelCoversAt I.W (aleph1In M.carrier) Z F r E R T q ∨
          LabelBoundsAt I.W (aleph1In M.carrier) Z R T q)) :
    CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hG).carrier := by
  subst hR
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  let Q := I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ) hgood hK
  obtain ⟨-, hdir, hgen⟩ := I.coord_succ (hβ := hβ) hgood hG hK
  exact .of_tables (hMN I.W_mem) Q.le_mem (hMN aleph1In_mem) (hMN hZ) (hMN hF) hr hE
    ZFSet.sep_subset Q.le_refl (fun _ _ _ h h' ↦ Q.le_trans h h') hdir hgen
    (fun Y hY ↦ I.exists_succ_table hgood hG hK (prod_mem aleph1In_mem hZ) hY) h

/-- A limit with a countable cofinal set keeps the property. -/
theorem catchesLabelled_limit {α K : ZFSet.{u}} (hZ : Z ∈ M.carrier)
    (hα : α ∈ insert I.L I.L) (hccc : HasCCC M.carrier (I.poset book hb hbf α hα))
    (h0 : α ≠ ∅) (hlim : ∀ β ∈ α, insert β β ∈ α) (hK : K ∈ M.carrier)
    (hKc : IsCountableIn M.carrier K) (hKα : K ⊆ α) (hcof : ∀ γ ∈ α, ¬ K ⊆ γ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G)
    (h : ∀ β, ∀ hβ : β ∈ α,
      ∀ hK : IsGeneric (I.poset book hb hbf β (I.stage_of_mem hα hβ)) (I.res G β),
        CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hK).carrier) :
    CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hG).carrier := by
  intro Y hY hYs hu
  have hαM := I.stage_mem hα
  have hαo := I.ordinal hα
  have hW := aleph1In_mem (M := M.carrier)
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hG
  obtain ⟨D, hD, -, hYD⟩ := exists_decisions M _ hG hY (prod_mem hW hZ)
  have hWG := hMG hW
  have hZG := hMG hZ
  have hDG := hMG hD
  have hαG := hMG hαM
  have hIG := hMG I.W_mem
  obtain ⟨g, hg⟩ : ∃ g, g = genericSet (I.poset book hb hbf α hα) G := ⟨_, rfl⟩
  have hgG : g ∈ (M.extend _ hG).carrier := hg ▸ genericSet_mem_genericExtension _ hG.toIsFilter
  have hgm {p : ZFSet.{u}} : p ∈ g ↔ p ∈ G := hg ▸ mem_genericSet hG.subset
  have hR : Definable2 (M.extend _ hG).carrier (fun β ξ ↦ ∃ p ∈ g,
      (∀ x ∈ α, ∀ ζ ∈ I.W, ZFSet.pair x ζ ∈ p → x ∈ β) ∧
        ∃ y ∈ Z, ZFSet.pair p (ZFSet.pair ξ y) ∈ D) := by
    unfold Definable2
    zfdef
  have hA : ZFSet.sep (fun ξ ↦ ∃ y ∈ Z, ZFSet.pair ξ y ∈ Y) (aleph1In M.carrier) ∈
      (M.extend _ hG).carrier := sep_mem' hWG (by zfdef)
  obtain ⟨β, hβK, hβu⟩ := exists_unbounded_piece (N := (M.extend _ hG).carrier) (hMG hK)
    (hKc.in_larger_model hMG) hA hR (fun β hβ ↦ by
      obtain ⟨ξ, y, hξy, hβξ⟩ := hu β (h1 ▸ hβ)
      obtain ⟨hξ, hy⟩ := ZFSet.pair_mem_prod.mp (hYs hξy)
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, y, hy, hξy⟩, hβξ⟩) (h1.symm ▸ ZFSet.sep_subset) fun ξ hξ ↦ by
      obtain ⟨hξ, y, hy, hξy⟩ := ZFSet.mem_sep.mp hξ
      obtain ⟨p, hp, hpD⟩ := (hYD _ (hYs hξy)).mp hξy
      obtain ⟨-, hps, -, hpf⟩ := (I.mem_conds hαM).mp (hG.subset hp)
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
  have hβi := I.stage_of_mem hα hβ
  have hs : β ⊆ α := hαo.isTransitive _ hβ
  have hKβ := I.iter_generic_restrict hb hbf hα hβi hs hG
  have hMK : M.carrier ⊆ (M.extend _ hKβ).carrier := subset_genericExtension _ hKβ.one_mem
  have hWK := hMK hW
  have hZK := hMK hZ
  have hDK := hMK hD
  obtain ⟨k, hk⟩ : ∃ k, k = genericSet (I.poset book hb hbf β hβi) (I.res G β) := ⟨_, rfl⟩
  have hkK : k ∈ (M.extend _ hKβ).carrier := hk ▸ genericSet_mem_genericExtension _ hKβ.toIsFilter
  have hkm {p : ZFSet.{u}} : p ∈ k ↔ p ∈ I.res G β := hk ▸ mem_genericSet hKβ.subset
  let A := ZFSet.pairSep (fun ξ y ↦ ∃ p ∈ k, ZFSet.pair p (ZFSet.pair ξ y) ∈ D)
    (aleph1In M.carrier) Z
  have hA : A ∈ (M.extend _ hKβ).carrier := pairSep_mem (by
    unfold Definable2
    zfdef) hWK hZK
  have hAY {ξ y : ZFSet.{u}} (h : ZFSet.pair ξ y ∈ A) : ZFSet.pair ξ y ∈ Y := by
    obtain ⟨hξ, hy, p, hp, hpD⟩ := pair_mem_pairSep.mp h
    exact (hYD _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩)).mpr ⟨p, (hkm.mp hp).1, hpD⟩
  obtain ⟨η, y, hηy, e, he, hcov⟩ := h β hβ hKβ A hA (fun z hz ↦ by
    obtain ⟨ξ, hξ, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩) fun b hb ↦ by
      obtain ⟨ξ, hξ, ⟨p, hp, hpd, y, hy, hpD⟩, hbξ⟩ := hβu b hb
      have hpG := hgm.mp hp
      have hpβ : p ∈ I.conds β := (I.mem_conds_iff (I.stage_mem hβi) hαM hs).mpr
        ⟨hG.subset hpG, fun x hx ↦ by
          obtain ⟨ζ, hx⟩ := mem_dom.mp hx
          have h := ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp (hG.subset hpG)).2.1 hx)
          exact hpd x h.1 ζ h.2 hx⟩
      exact ⟨ξ, y, pair_mem_pairSep.mpr ⟨(ZFSet.mem_sep.mp hξ).1, hy, p,
        hkm.mpr ⟨hpG, hpβ⟩, hpD⟩, hbξ⟩
  refine ⟨η, y, hAY hηy, e, he, fun O hO ha i hi ↦ ?_⟩
  obtain ⟨ξ, y', h1, h2⟩ := hcov O hO ha i hi
  exact ⟨ξ, y', hAY h1, h2⟩

/-- **The induction on the stages.** Suppose that the rows of each `r i` catch the family `E i` of
subsets of `X` in the ground model, with labels, and that the successor of each stage whose name is
used keeps this if all stages up to it do. Then the rows catch the families at all stages of a ccc
iteration. -/
theorem catchesLabelled_extend_of_succ {ι : Type*} {r E : ι → ZFSet.{u}} {X : ZFSet.{u}}
    (hccc : ∀ (α : ZFSet.{u}) (hα : α ∈ insert I.L I.L),
      HasCCC M.carrier (I.poset book hb hbf α hα))
    (hZ : Z ∈ M.carrier) (hF : F ∈ M.carrier) (hX : X ∈ M.carrier)
    (hXc : IsCountableIn M.carrier (ZFSet.prod X F)) (hr : ∀ i, r i ∈ M.carrier)
    (hE : ∀ i, E i ∈ M.carrier) (hEX : ∀ i, ∀ e ∈ E i, e ⊆ X)
    (h : ∀ i, CatchesLabelled (aleph1In M.carrier) Z F (r i) (E i) M.carrier)
    (hsucc : ∀ (β : ZFSet.{u}) (_ : β ∈ I.L), I.Good β (I.le book β) (apply book β) →
      (∀ γ, γ ⊆ β → ∀ (hγ : γ ∈ insert I.L I.L) (K : Set ZFSet.{u})
        (hK : IsGeneric (I.poset book hb hbf γ hγ) K) (i : ι),
          CatchesLabelled (aleph1In M.carrier) Z F (r i) (E i) (M.extend _ hK).carrier) →
      ∀ (hα : insert β β ∈ insert I.L I.L) (G : Set ZFSet.{u})
        (hG : IsGeneric (I.poset book hb hbf (insert β β) hα) G) (i : ι),
          CatchesLabelled (aleph1In M.carrier) Z F (r i) (E i) (M.extend _ hG).carrier)
    (α : ZFSet.{u}) :
    ∀ (hα : α ∈ insert I.L I.L) (G : Set ZFSet.{u})
      (hG : IsGeneric (I.poset book hb hbf α hα) G) (i : ι),
      CatchesLabelled (aleph1In M.carrier) Z F (r i) (E i) (M.extend _ hG).carrier := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα G hG i
  have hαo := I.ordinal hα
  have hW := aleph1In_mem (M := M.carrier)
  have hXF := prod_mem hX hF
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  by_cases h0 : α = ∅
  · subst h0
    exact (h i).of_no_new hMG hW hZ hF hX (hr i) (hE i) (hEX i) fun C hC hCX ↦
      I.no_new_zero hα hG hXF hC hCX
  by_cases hlim : ∀ β ∈ α, insert β β ∈ α
  · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro Y hY hYs hu
      obtain ⟨β, hβ, hK, hC⟩ := I.no_new_limit hα (hccc α hα) h0 hlim omega_mem (fun _ h ↦ h) hno
        hG hXF hXc (code_mem (hMG hW) (hMG hZ) (hMG hF) (hMG hX) (hMG (hr i)) hY) fun z hz ↦ by
          obtain ⟨i, hi, O, hO, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hi, hO⟩
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      exact (ih β hβ _ _ hK i).of_code (hMK hW) (hMK hZ) (hMK hF) (hMK hX) (hMK (hr i))
        (hMK (hE i)) (hEX i) hC hYs hu
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact catchesLabelled_limit hZ hα (hccc α hα) h0 hlim hK hKc hKα hcof hG
        fun β hβ hK ↦ ih β hβ _ _ hK i
  · push Not at hlim
    obtain ⟨β, hβ, hno⟩ := hlim
    obtain rfl : insert β β = α := by
      rcases ZFSet.mem_insert_iff.mp (FSCond.succ_mem_insert hαo hβ) with h | h
      exacts [h, (hno h).elim]
    have hβL := I.stage_subset hα hβ
    by_cases hgood : I.Good β (I.le book β) (apply book β)
    · refine hsucc β hβL hgood (fun γ hγβ hγ ↦ ih γ ?_ hγ) hα G hG i
      rcases (I.ordinal hγ).mem_trichotomous (hαo.mem hβ) with h | rfl | h
      exacts [ZFSet.mem_insert_of_mem _ h, hβ, (ZFSet.mem_irrefl _ (hγβ h)).elim]
    · have hK := I.iter_generic_restrict hb hbf hα (ZFSet.mem_insert_of_mem _ hβL)
        (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      exact (ih β hβ _ _ hK i).of_no_new (I.extend_subset hb hbf hα (ZFSet.mem_insert_of_mem _ hβL)
          (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hK hG rfl) (hMK hW) (hMK hZ) (hMK hF)
        (hMK hX) (hMK (hr i)) (hMK (hE i)) (hEX i) fun C hC hCX ↦
          I.no_new_bad (hβ := hβL) hgood hG hK hXF hC hCX

end FSFrame

namespace Book

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- A successor stage keeps the property if densely many conditions decide each name. -/
theorem catchesLabelled_succ (hZ : Z ∈ M.carrier) (hF : F ∈ M.carrier)
    (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β))
    (hr : r ∈ (M.extend _ hK).carrier) (hE : E ∈ (M.extend _ hK).carrier)
    (h : ∀ T ∈ (M.extend _ hK).carrier, (∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ B.rel hβ (B.res G β) →
        ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T) → ∀ η ∈ aleph1In M.carrier,
      ∃ q ∈ aleph1In M.carrier, ZFSet.pair q η ∈ B.rel hβ (B.res G β) ∧
        (LabelCoversAt (aleph1In M.carrier) (aleph1In M.carrier) Z F r E
            (B.rel hβ (B.res G β)) T q ∨
          LabelBoundsAt (aleph1In M.carrier) (aleph1In M.carrier) Z (B.rel hβ (B.res G β)) T q)) :
    CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hG).carrier :=
  FSFrame.catchesLabelled_succ (I := fsFrame M.carrier) (hb := B.mem) (hbf := B.func) hZ hF hβ
    (B.index_succ hβ) hgood hG hK hr hE rfl h

/-- A successor stage which settles all relations with values in `I × F` keeps the property. -/
theorem catchesLabelled_succ_of_settles (hZ : Z ∈ M.carrier) (hF : F ∈ M.carrier)
    (hI : I ∈ M.carrier) (hEI : ∀ e ∈ E, e ⊆ I) (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β))
    (hr : r ∈ (M.extend _ hK).carrier) (hE : E ∈ (M.extend _ hK).carrier)
    (hS : Settles (M.extend _ hK).carrier (aleph1In M.carrier) (ZFSet.prod I F)
      (B.rel hβ (B.res G β)))
    (h : CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hK).carrier) :
    CatchesLabelled (aleph1In M.carrier) Z F r E (M.extend _ hG).carrier := by
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  exact h.of_no_new (fsIter_extend_subset B.mem B.func (B.index_succ hβ) (B.index_lt hβ)
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hK hG rfl) (hMK aleph1In_mem) (hMK hZ) (hMK hF)
      (hMK hI) hr hE hEI fun C hC hCI ↦ no_new_settles hβ hgood hG hK (prod_mem hI hF) hS hC hCI

/-- **The induction on the stages.** Suppose that the rows of each `r i` catch the family `E i` of
subsets of `I` in the ground model, with labels, and that the successor of each stage whose name is
used keeps this if all stages up to it do. Then the rows catch the families at all stages. -/
theorem catchesLabelled_extend_of_succ {ι : Type*} {r E : ι → ZFSet.{u}}
    (hZ : Z ∈ M.carrier) (hF : F ∈ M.carrier) (hI : I ∈ M.carrier)
    (hIc : IsCountableIn M.carrier (ZFSet.prod I F)) (hr : ∀ i, r i ∈ M.carrier)
    (hE : ∀ i, E i ∈ M.carrier) (hEI : ∀ i, ∀ e ∈ E i, e ⊆ I)
    (h : ∀ i, CatchesLabelled (aleph1In M.carrier) Z F (r i) (E i) M.carrier)
    (hsucc : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β →
      (∀ γ, γ ⊆ β → ∀ hγ : B.Index γ, ∀ K, ∀ hK : IsGeneric (B.poset hγ) K, ∀ i,
        CatchesLabelled (aleph1In M.carrier) Z F (r i) (E i) (M.extend _ hK).carrier) →
      ∀ G, ∀ hG : IsGeneric (B.poset (B.index_succ hβ)) G, ∀ i,
        CatchesLabelled (aleph1In M.carrier) Z F (r i) (E i) (M.extend _ hG).carrier)
    (α : ZFSet.{u}) :
    ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G, ∀ i,
      CatchesLabelled (aleph1In M.carrier) Z F (r i) (E i) (M.extend _ hG).carrier :=
  FSFrame.catchesLabelled_extend_of_succ (I := fsFrame M.carrier) (hb := B.mem) (hbf := B.func)
    (fun _ hα ↦ fsIter_hasCCC M B.mem B.func _ hα) hZ hF hI hIc hr hE hEI h
    (fun β hβ hgood ih _ ↦ hsucc β hβ hgood ih) α

/-- A successor stage keeps the property if its relation has a clustered colouring, or a linked
colouring with labels, or settles relations with values in `I × F`. -/
theorem catchesLabelled_succ_of_tempered {d : EscapeData.{u}} (hd : d.In M.carrier)
    (hW : d.W = aleph1In M.carrier) {j : ZFSet.{u}} (hj : j ∈ M.carrier) (hJ : IsJoin d j)
    (hFb : ∀ O ∈ d.F, ∃ k ∈ ZFSet.omega.{u}, O ⊆ k)
    (hFs : ∀ y ∈ d.Z, ∀ k ∈ ZFSet.omega.{u}, k \ y ∈ d.F) (hI : I ∈ M.carrier)
    (hr : r ∈ M.carrier) (hE : E ∈ M.carrier) (hEI : ∀ e ∈ E, e ⊆ I)
    (hs : Spined M.carrier (aleph1In M.carrier) I r E) (hβ : β ∈ aleph2In M.carrier)
    (hgood : B.Good β) (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β))
    (hB : (∃ c ∈ (M.extend _ hK).carrier, Clustered (M.extend _ hK).carrier (aleph1In M.carrier)
        (B.rel hβ (B.res G β)) c) ∨
      (∃ c ∈ (M.extend _ hK).carrier, ∃ e ∈ (M.extend _ hK).carrier,
        Linked d (B.rel hβ (B.res G β)) c e) ∨
      Settles (M.extend _ hK).carrier (aleph1In M.carrier) (ZFSet.prod I d.F)
        (B.rel hβ (B.res G β)))
    (h : CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hK).carrier) :
    CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hG).carrier := by
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)) hK
  have hR : B.rel hβ (B.res G β) ∈ (M.extend _ hK).carrier :=
    fsEvalRel_mem_ext hMK (name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
  obtain ⟨hrefl, -, htr⟩ :=
    (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hβ) (name_mem hβ)).mp hgood.1 _ hK
  rcases hB with ⟨c, hc, hcol⟩ | ⟨c, hc, e, he, hL⟩ | hS
  · exact catchesLabelled_succ hd.Z hd.F hβ hgood hG hK (hMK hr) (hMK hE) fun T hT hTd η hη ↦
      hcol.exists_covers_or_bounds (hMK aleph1In_mem) h1.symm (hMK hd.Z) (hMK hr) hR hT hc hFb hFs
        hrefl htr hTd (hs.mono hMK) h hη
  · refine catchesLabelled_succ hd.Z hd.F hβ hgood hG hK (hMK hr) (hMK hE) fun T hT hTd η hη ↦ ?_
    have := hL.exists_covers_or_bounds (hd.mono hMK) (hW.trans h1.symm) (hMK hj) hJ hR hT hc he
      (hW.symm ▸ hrefl) hTd (hW.symm ▸ h) (hW.symm ▸ hη)
    rwa [hW] at this
  · exact catchesLabelled_succ_of_settles hd.Z hd.F hI hEI hβ hgood hG hK (hMK hr) (hMK hE) hS h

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
      CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hG).carrier :=
  fun hα G hG ↦ catchesLabelled_extend_of_succ (ι := Unit) hd.Z hd.F hI hIc (fun _ ↦ hr)
    (fun _ ↦ hE) (fun _ ↦ hEI) (fun _ ↦ h) (fun β hβ hgood ih _ hG _ ↦
      have hK := res_generic (B.index_succ hβ) (B.index_lt hβ)
        (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
      catchesLabelled_succ_of_tempered hd hW hj hJ hFb hFs hI hr hE hEI hs hβ hgood hG hK
        (hB β hβ hgood _ hK) (ih β (fun _ h ↦ h) (B.index_lt hβ) _ hK ())) α hα G hG ()

end Book

end TopologyByExample.Forcing
