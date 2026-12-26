/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.FreePoset
import TopologyByExample.Forcing.Examples.OCADefs
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomSouslin.Unrelated
import TopologyByExample.Forcing.HereditaryRows.FreeLimit
import all TopologyByExample.Forcing.HechlerIteration.Poset

/-!
# Copies on `ω₁` of the poset of finite free sets

Let `S` be a thin relation on `ω₁`. Under the continuum hypothesis the poset of finite free sets
with finitely many bounded sets to be avoided has a copy on `ω₁`.

* `KeepsCatching`: densely many conditions decide that a named subset of `ω₁` is bounded, or that
  the rows with indices in it cover some member of a given family of countable sets.
* `IsCopy.keepsCatching`: the poset has this property for families with spines.
* `IsCopy.countable_antichain`: antichains are countable.
* `IsCopy.exists_above`: densely many finite free sets have an element above a given ordinal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Let `T` be a set of pairs `(ζ, ξ)`, where `ζ` is a condition of the relation `R` on `W` which
puts `ξ` into a named set. Below each condition there is one which forces that the rows of `r` with
indices in the named set cover a member of `E`, or that the named set is bounded. -/
@[expose] def KeepsCatching (N : Set ZFSet.{u}) (W R r E : ZFSet.{u}) : Prop :=
  ∀ T ∈ N, (∀ ζ ζ' ξ, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ ξ ∈ T → ZFSet.pair ζ' ξ ∈ T) →
    ∀ η ∈ W, ∃ q ∈ W, ZFSet.pair q η ∈ R ∧
      ((∃ e ∈ E, ∀ i ∈ e, ∀ q' ∈ W, ZFSet.pair q' q ∈ R → ∃ ρ ∈ W, ZFSet.pair ρ q' ∈ R ∧
        ∃ ξ ∈ W, ZFSet.pair ρ ξ ∈ T ∧ ZFSet.pair ξ i ∈ r) ∨
      ∃ γ ∈ W, ∀ ζ ∈ W, ZFSet.pair ζ q ∈ R → ∀ ξ ∈ W, ZFSet.pair ζ ξ ∈ T → γ ∉ ξ)

namespace FreePoset

/-- The relation `R` on `O` is a copy of the poset with finite sets in `A` and promises in `P`. The
set `e` pairs each element of `O` with a condition. -/
structure IsCopy (A P R O e : ZFSet.{u}) : Prop where
  total : ∀ ξ ∈ O, ∃ s ∈ A, ∃ F ∈ P, ZFSet.pair ξ (ZFSet.pair s F) ∈ e
  surj : ∀ s ∈ A, ∀ F ∈ P, ∃ ξ ∈ O, ZFSet.pair ξ (ZFSet.pair s F) ∈ e
  zero : ∃ z ∈ O, z = ∅ ∧ z ∈ A ∧ z ∈ P ∧ ZFSet.pair z (ZFSet.pair z z) ∈ e
  le_iff : ∀ ξ ∈ O, ∀ η ∈ O, ∀ s ∈ A, ∀ t ∈ A, ∀ F ∈ P, ∀ H ∈ P,
    ZFSet.pair ξ (ZFSet.pair s F) ∈ e → ZFSet.pair η (ZFSet.pair t H) ∈ e →
      (ZFSet.pair ξ η ∈ R ↔ FLe s F t H)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S : ZFSet.{u}}

/-- The empty set is free. -/
theorem empty_mem_freeParts : ∅ ∈ freeParts N S :=
  mem_freeParts.mpr ⟨empty_mem N, ZFSet.empty_subset _, by simp, by simp⟩

/-- There may be no promises. -/
theorem empty_mem_promises (hS : S ∈ N) : ∅ ∈ promises N S :=
  (mem_promises (boundedSets_mem hS)).mpr ⟨empty_mem N, ZFSet.empty_subset _, by simp⟩

/-- Under the continuum hypothesis the poset has a copy on `ω₁`. -/
theorem Thin.exists_isCopy (hCH : CHIn N) (hS : Thin N S) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
      ∃ e ∈ N, IsCopy (freeParts N S) (promises N S) R (aleph1In N) e := by
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hA := freeParts_mem hS.mem
  have hB := boundedSets_mem hS.mem
  have hP := promises_mem hS.mem
  have hAi : HasInjectionIn N (freeParts N S) (aleph1In N) :=
    hasInjectionIn_trans hA (nsvFinSubsetsIn_mem h1) h1
      (hasInjectionIn_of_subset hA ZFSet.sep_subset) (hasInjectionIn_nsvFinSubsetsIn h1 h1
        isCardinalIn_aleph1In omega_subset_aleph1In (hasInjectionIn_refl h1))
  have hBi : HasInjectionIn N (boundedSets N S) (aleph1In N) :=
    hasInjectionIn_trans hB (cntSubsetsIn_mem h1) h1 (hasInjectionIn_of_subset hB fun x hx ↦ by
      obtain ⟨h2, h3, -⟩ := mem_boundedSets.mp hx
      exact (mem_cntSubsetsIn h1).mpr ⟨h2, h3, hS.bounded x h2 h3 (ZFSet.mem_sep.mp hx).2⟩)
        (oca_ch_cntSubsets_aleph1_inj hCH)
  have hPi : HasInjectionIn N (promises N S) (aleph1In N) :=
    hasInjectionIn_nsvFinSubsetsIn hB h1 isCardinalIn_aleph1In omega_subset_aleph1In hBi
  let C := ZFSet.prod (freeParts N S) (promises N S)
  have hC : C ∈ N := prod_mem hA hP
  have hz0 : ZFSet.pair ∅ ∅ ∈ C :=
    ZFSet.pair_mem_prod.mpr ⟨empty_mem_freeParts, empty_mem_promises hS.mem⟩
  have h0 : ∅ ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨e, he, hef, hes, he0⟩ := Hechler.exists_pointed h1 hC h0 hz0
    (hasSurjectionIn_of_hasInjectionIn hC h1 hz0 (hasInjectionIn_trans hC (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map hA hP h1 h1 hAi hPi)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)))
  let R := ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In N, ∃ η ∈ aleph1In N, p = ZFSet.pair ξ η ∧
    ∃ s ∈ freeParts N S, ∃ t ∈ freeParts N S, ∃ F ∈ promises N S, ∃ H ∈ promises N S,
      ZFSet.pair ξ (ZFSet.pair s F) ∈ e ∧ ZFSet.pair η (ZFSet.pair t H) ∈ e ∧ FLe s F t H)
        (ZFSet.prod (aleph1In N) (aleph1In N))
  have hR : R ∈ N := by
    refine sep_mem_of_definable ?_ (prod_mem h1 h1)
    unfold FLe
    generalize freeParts N S = A at *
    generalize promises N S = P at *
    zfdef
  refine ⟨R, hR, ZFSet.sep_subset, e, he, ⟨fun ξ hξ ↦ ?_, fun s hs F hF ↦
    hes _ (ZFSet.pair_mem_prod.mpr ⟨hs, hF⟩),
    ⟨∅, h0, rfl, empty_mem_freeParts, empty_mem_promises hS.mem, he0⟩, ?_⟩⟩
  · obtain ⟨c, hc, -⟩ := hef.2 ξ hξ
    obtain ⟨s, hs, F, hF, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 hc)).2
    exact ⟨s, hs, F, hF, hc⟩
  · intro ξ hξ η hη s hs t ht F hF H hH h h'
    refine ⟨fun hp ↦ ?_, fun hle ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, ξ, hξ, η,
      hη, rfl, s, hs, t, ht, F, hF, H, hH, h, h', hle⟩⟩
    obtain ⟨-, ξ', -, η', -, hp, s', -, t', -, F', -, H', -, h1, h2, hle⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h h1)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h' h2)
    exact hle

namespace IsCopy

section Order

variable {A P R O e : ZFSet.{u}} (h : IsCopy A P R O e)
include h

/-- The copied relation is reflexive. -/
theorem refl {ξ : ZFSet.{u}} (hξ : ξ ∈ O) : ZFSet.pair ξ ξ ∈ R := by
  obtain ⟨s, hs, F, hF, hc⟩ := h.total ξ hξ
  exact (h.le_iff ξ hξ ξ hξ s hs s hs F hF F hF hc hc).mpr .refl

/-- The element `∅` is the weakest condition. -/
theorem le_zero {ξ : ZFSet.{u}} (hξ : ξ ∈ O) : ZFSet.pair ξ ∅ ∈ R := by
  obtain ⟨s, hs, F, hF, hc⟩ := h.total ξ hξ
  obtain ⟨_, h0, rfl, hA, hP, hc0⟩ := h.zero
  exact (h.le_iff ξ hξ ∅ h0 s hs ∅ hA F hF ∅ hP hc hc0).mpr
    ⟨ZFSet.empty_subset _, ZFSet.empty_subset _, fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- The copied relation is transitive. -/
theorem trans {ξ η ζ : ZFSet.{u}} (hξ : ξ ∈ O) (hη : η ∈ O) (hζ : ζ ∈ O)
    (h1 : ZFSet.pair ξ η ∈ R) (h2 : ZFSet.pair η ζ ∈ R) : ZFSet.pair ξ ζ ∈ R := by
  obtain ⟨s, hs, F, hF, hc⟩ := h.total ξ hξ
  obtain ⟨t, ht, H, hH, hc'⟩ := h.total η hη
  obtain ⟨r, hr, K, hK, hc''⟩ := h.total ζ hζ
  exact (h.le_iff ξ hξ ζ hζ s hs r hr F hF K hK hc hc'').mpr
    (((h.le_iff ξ hξ η hη s hs t ht F hF H hH hc hc').mp h1).trans
      ((h.le_iff η hη ζ hζ t ht r hr H hH K hK hc' hc'').mp h2))

end Order

variable {R e : ZFSet.{u}}

/-- The conditions with indices in an unbounded set are given by two functions. -/
private theorem exists_coordinates (h : IsCopy (freeParts N S) (promises N S) R (aleph1In N) e)
    (hS : Thin N S) (he : e ∈ N) {A Z : ZFSet.{u}} (hA : A ∈ N) (hZ : Z ∈ N)
    (hZf : ZFSet.IsFunc A (aleph1In N) Z) :
    ∃ a ∈ N, ∃ b ∈ N, ZFSet.IsFunc A (freeParts N S) a ∧ ZFSet.IsFunc A (promises N S) b ∧
      ∀ ξ ∈ A, ZFSet.pair (apply Z ξ) (ZFSet.pair (apply a ξ) (apply b ξ)) ∈ e := by
  have h1 := aleph1In_mem (M := N)
  have hFr := freeParts_mem hS.mem
  have hPr := promises_mem hS.mem
  have hZp {ξ : ZFSet.{u}} (hξ : ξ ∈ A) : ZFSet.pair ξ (apply Z ξ) ∈ Z :=
    pair_apply_mem (isFunction_of_isFunc hZf) ((dom_eq_of_isFunc hZf).symm ▸ hξ)
  obtain ⟨a, ha, haf, has⟩ := exists_selector_of_definable hA hFr
    (P := fun ξ s ↦ ∃ ζ ∈ aleph1In N, ZFSet.pair ξ ζ ∈ Z ∧ ∃ F ∈ promises N S,
      ZFSet.pair ζ (ZFSet.pair s F) ∈ e) (by zfdef) fun ξ hξ ↦ by
        obtain ⟨s, hs, F, hF, hc⟩ := h.total _ (apply_mem_codomain hZf hξ)
        exact ⟨s, hs, _, apply_mem_codomain hZf hξ, hZp hξ, F, hF, hc⟩
  obtain ⟨b, hb, hbf, hbs⟩ := exists_selector_of_definable hA hPr
    (P := fun ξ F ↦ ∃ ζ ∈ aleph1In N, ZFSet.pair ξ ζ ∈ Z ∧ ∃ s ∈ freeParts N S,
      ZFSet.pair ξ s ∈ a ∧ ZFSet.pair ζ (ZFSet.pair s F) ∈ e) (by zfdef) fun ξ hξ ↦ by
        obtain ⟨ζ, hζ, hξζ, F, hF, hc⟩ := has ξ hξ
        exact ⟨F, hF, ζ, hζ, hξζ, _, apply_mem_codomain haf hξ, pair_apply_mem
          (isFunction_of_isFunc haf) ((dom_eq_of_isFunc haf).symm ▸ hξ), hc⟩
  refine ⟨a, ha, b, hb, haf, hbf, fun ξ hξ ↦ ?_⟩
  obtain ⟨ζ, -, h2, s, -, h3, h4⟩ := hbs ξ hξ
  rwa [apply_eq_of_mem (isFunction_of_isFunc hZf) h2, apply_eq_of_mem (isFunction_of_isFunc haf) h3]

/-- **The poset keeps catching.** If the rows of `r` catch a family with spines of subsets of a
countable set, then densely many conditions decide whether a named set of indices is bounded, or
covers some member of the family. -/
theorem keepsCatching (h : IsCopy (freeParts N S) (promises N S) R (aleph1In N) e)
    (hS : Thin N S) (hR : R ∈ N) (he : e ∈ N) {I r E : ZFSet.{u}} (hI : I ∈ N)
    (hIc : IsCountableIn N I) (hE : ∀ e ∈ E, e ⊆ I) (hr : r ∈ N)
    (hs : Spined N (aleph1In N) I r E) (hc : Catches (aleph1In N) r E N) :
    KeepsCatching N (aleph1In N) R r E := by
  intro T hT hTd η hη
  have h1 := aleph1In_mem (M := N)
  have hηN := TransitiveModel.trans h1 hη
  let A := ZFSet.sep (fun ξ ↦ ∃ ζ ∈ aleph1In N, ZFSet.pair ζ η ∈ R ∧ ZFSet.pair ζ ξ ∈ T)
    (aleph1In N)
  have hA : A ∈ N := sep_mem_of_definable (by zfdef) h1
  by_cases hu : IsCofinalAleph1In N A
  swap
  · unfold IsCofinalAleph1In at hu
    push Not at hu
    obtain ⟨γ, hγ, hb⟩ := hu
    exact ⟨η, hη, h.refl hη, .inr ⟨γ, hγ, fun ζ hζ hζη ξ hξ hζξ ↦
      hb ξ (ZFSet.mem_sep.mpr ⟨hξ, ζ, hζ, hζη, hζξ⟩)⟩⟩
  obtain ⟨Z, hZ, hZf, hZs⟩ := exists_selector_of_definable hA h1
    (P := fun ξ ζ ↦ ZFSet.pair ζ η ∈ R ∧ ZFSet.pair ζ ξ ∈ T) (by zfdef) fun ξ hξ ↦
      (ZFSet.mem_sep.mp hξ).2
  obtain ⟨a, ha, b, hb, haf, hbf, hab⟩ := h.exists_coordinates hS he hA hZ hZf
  obtain ⟨t, ht, H, hH, hηe⟩ := h.total η hη
  have hZW {ξ : ZFSet.{u}} (hξ : ξ ∈ A) := apply_mem_codomain hZf hξ
  obtain ⟨d, hd, s, hs, F, hF, hle, hq⟩ := hS.exists_limit hA ZFSet.sep_subset hu ha hb haf hbf ht
    hH (fun ξ hξ ↦ (h.le_iff _ (hZW hξ) η hη _ (apply_mem_codomain haf hξ) t ht _
      (apply_mem_codomain hbf hξ) H hH (hab ξ hξ) hηe).mp (hZs ξ hξ).1) hI hIc hE hr hs hc
  obtain ⟨q, hqW, hqe⟩ := h.surj s hs F hF
  refine ⟨q, hqW, (h.le_iff q hqW η hη s hs t ht F hF H hH hqe hηe).mpr hle, .inl ⟨d, hd,
    fun i hi q' hq' hq'q ↦ ?_⟩⟩
  obtain ⟨s', hs', F', hF', hqe'⟩ := h.total q' hq'
  obtain ⟨ξ, hξ, -, hri, s₂, hs₂, F₂, hF₂, h2, h3⟩ := hq i hi s' hs' F' hF'
    ((h.le_iff q' hq' q hqW s' hs' s hs F' hF' F hF hqe' hqe).mp hq'q) _ omega_mem_aleph1In
  obtain ⟨ρ, hρ, hρe⟩ := h.surj s₂ hs₂ F₂ hF₂
  exact ⟨ρ, hρ, (h.le_iff ρ hρ q' hq' s₂ hs₂ s' hs' F₂ hF₂ F' hF' hρe hqe').mpr h2, ξ,
    (ZFSet.mem_sep.mp hξ).1, hTd _ _ _ ((h.le_iff ρ hρ _ (hZW hξ) s₂ hs₂ _
      (apply_mem_codomain haf hξ) F₂ hF₂ _ (apply_mem_codomain hbf hξ) hρe (hab ξ hξ)).mpr h3)
        (hZs ξ hξ).2, hri⟩

/-- Antichains are countable. -/
theorem countable_antichain (h : IsCopy (freeParts N S) (promises N S) R (aleph1In N) e)
    (hS : Thin N S) (he : e ∈ N) {A : ZFSet.{u}} (hA : A ∈ N) (hAW : A ⊆ aleph1In N)
    (hanti : ∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η →
      ¬∃ ρ ∈ aleph1In N, ZFSet.pair ρ ξ ∈ R ∧ ZFSet.pair ρ η ∈ R) : IsCountableIn N A := by
  have h1 := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have h0 : ∅ ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hA0 := hAW
  by_contra hu
  have hAu : IsCofinalAleph1In N A := by
    intro γ hγ
    by_contra! hno
    have hγ' := isLimitOrdinal_aleph1In.2.2 γ hγ
    refine hu (isCountableIn_of_subset hA (TransitiveModel.trans h1 hγ') (fun ξ hξ ↦ ?_)
      (isCountableIn_of_mem_aleph1In hγ'))
    rcases (isOrdinal_aleph1In.mem (hAW hξ)).mem_trichotomous (isOrdinal_aleph1In.mem hγ)
      with h | h | h
    exacts [ZFSet.mem_insert_of_mem _ h, h ▸ ZFSet.mem_insert _ _, (hno ξ hξ h).elim]
  have hid := isBijection_idFunc A
  have hidf : ZFSet.IsFunc A (aleph1In N) (idFunc A) :=
    ⟨fun z hz ↦ by
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hid.1.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hAW hy⟩, hid.1.1.2⟩
  obtain ⟨a, ha, b, hb, haf, hbf, hab⟩ := h.exists_coordinates hS he hA (idFunc_mem hA) hidf
  have happ {B ξ : ZFSet.{u}} (hξ : ξ ∈ B) : apply (idFunc B) ξ = ξ :=
    apply_eq_of_mem (isFunction_of_isFunc (isBijection_idFunc B).1.1)
      (pair_mem_idFunc.mpr ⟨hξ, rfl⟩)
  have hr := prod_mem h1 hw
  obtain ⟨d, hd, s, hs, F, hF, -, hq⟩ := hS.exists_limit (I := ZFSet.omega) (E := {ZFSet.omega})
    (r := ZFSet.prod (aleph1In N) ZFSet.omega) hA hAW hAu ha hb haf hbf empty_mem_freeParts
    (empty_mem_promises hS.mem) (fun ξ _ ↦ ⟨ZFSet.empty_subset _, ZFSet.empty_subset _,
      fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩) hw isCountableIn_omega
    (fun e he ↦ by rw [ZFSet.mem_singleton.mp he]) hr (fun e he ↦ by
      obtain rfl := ZFSet.mem_singleton.mp he
      refine ⟨_, idFunc_mem hw, (isBijection_idFunc _).1.1, fun k hk ↦ (happ hk).symm ▸ hk,
        fun i hi ↦ ⟨∅, ZFSet.omega_zero, fun j _ _ ξ hξ _ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, hi⟩⟩⟩)
    fun Y _ hYW hYu ↦ by
      obtain ⟨ξ, hξ, -⟩ := hYu ∅ h0
      exact ⟨_, ZFSet.mem_singleton.mpr rfl, fun i hi ↦
        ⟨ξ, hξ, ZFSet.pair_mem_prod.mpr ⟨hYW hξ, hi⟩⟩⟩
  obtain rfl := ZFSet.mem_singleton.mp hd
  have h2 := hq ∅ ZFSet.omega_zero
  obtain ⟨ξ, hξ, -, -, s₁, hs₁, F₁, hF₁, h3, h4⟩ := h2 s hs F hF .refl ∅ h0
  obtain ⟨η, hη, hξη, -, s₂, hs₂, F₂, hF₂, h5, h6⟩ := h2 s₁ hs₁ F₁ hF₁ h3 ξ (hAW hξ)
  obtain ⟨ρ, hρ, hρe⟩ := h.surj s₂ hs₂ F₂ hF₂
  have key {ξ : ZFSet.{u}} (hξ : ξ ∈ A) (hle : FLe s₂ F₂ (apply a ξ) (apply b ξ)) :
      ZFSet.pair ρ ξ ∈ R :=
    (h.le_iff ρ hρ ξ (hAW hξ) s₂ hs₂ _ (apply_mem_codomain haf hξ) F₂ hF₂ _
      (apply_mem_codomain hbf hξ) hρe
      (by have := hab ξ hξ; rwa [happ hξ] at this)).mpr hle
  exact hanti ξ hξ η hη (fun h ↦ ZFSet.mem_irrefl _ (h ▸ hξη))
    ⟨ρ, hρ, key hξ (h5.trans h4), key hη h6⟩

/-- Densely many conditions have a finite free set with an element above a given ordinal. -/
theorem exists_above (h : IsCopy (freeParts N S) (promises N S) R (aleph1In N) e)
    (hS : Thin N S) {γ η : ZFSet.{u}} (hγ : γ ∈ aleph1In N) (hη : η ∈ aleph1In N) :
    ∃ q ∈ aleph1In N, ZFSet.pair q η ∈ R ∧ ∃ s ∈ freeParts N S, ∃ F ∈ promises N S,
      ZFSet.pair q (ZFSet.pair s F) ∈ e ∧ ∃ α ∈ s, γ ∈ α := by
  obtain ⟨s, hs, F, hF, hc⟩ := h.total η hη
  obtain ⟨δ, hδ, hb⟩ := hS.exists_bound hF hs
  obtain ⟨hsN, hsW, hsf, hsF⟩ := mem_freeParts.mp hs
  obtain ⟨β, hβ, hγβ, hβs⟩ := hS.above s hsN ((finitePartIn_iff hsN).mpr ⟨hsW, hsf⟩) _
    (union_mem_of_isOrdinal isOrdinal_aleph1In hγ hδ)
  have hβo := isOrdinal_aleph1In.mem hβ
  have hγ' : γ ∈ β := (isOrdinal_aleph1In.mem hγ).mem_of_subset_of_mem hβo
    (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hγβ
  have hδ' : δ ∈ β := (isOrdinal_aleph1In.mem hδ).mem_of_subset_of_mem hβo
    (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hγβ
  have hβN := TransitiveModel.trans aleph1In_mem hβ
  have hlt {α : ZFSet.{u}} (hα : α ∈ s) : α ∈ β := mem_aleph1In_trans hβ (hb α (.inl hα)) hδ'
  have hs' : insert β s ∈ freeParts N S := by
    refine mem_freeParts.mpr ⟨insert_mem hβN hsN, fun α hα ↦ ?_, (hsf.insert β).subset fun α hα ↦
      ZFSet.mem_insert_iff.mp hα, fun α hα α' hα' hlt' ↦ ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hα with rfl | hα
      exacts [hβ, hsW hα]
    · rcases ZFSet.mem_insert_iff.mp hα with rfl | h1 <;>
        rcases ZFSet.mem_insert_iff.mp hα' with rfl | h2
      exacts [(ZFSet.mem_irrefl _ hlt').elim, (ZFSet.mem_asymm hlt' (hlt h2)).elim, hβs α h1,
        hsF α h1 α' h2 hlt']
  obtain ⟨q, hq, hqe⟩ := h.surj _ hs' F hF
  refine ⟨q, hq, (h.le_iff q hq η hη _ hs' s hs F hF F hF hqe hc).mpr ⟨fun _ h ↦
    ZFSet.mem_insert_of_mem _ h, fun _ h ↦ h, fun α hα hαs z hz hαz ↦ ?_⟩, _, hs', F, hF, hqe, β,
      ZFSet.mem_insert _ _, hγ'⟩
  obtain rfl := (ZFSet.mem_insert_iff.mp hα).resolve_right hαs
  exact ZFSet.mem_asymm (hb α (.inr ⟨z, hz, hαz⟩)) hδ'

end IsCopy

end FreePoset

end TopologyByExample.Forcing
