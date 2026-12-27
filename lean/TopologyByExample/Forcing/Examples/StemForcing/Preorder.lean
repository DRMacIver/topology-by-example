/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SmallSubsets
public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.IndependentSplitting.Uniform
public meta import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# The product of Mathias forcing with an ultrafilter and Hechler forcing

A condition of this poset is a quadruple of a finite set `s` of natural numbers, a member `B` of a
nonprincipal ultrafilter, a finite sequence `t` and a function `f` from `ω` to `ω`. The pair
`(s, t)` is its stem. Two conditions with the same stem are compatible, and there are countably many
stems. Under `CH` the poset is the image of `ω₁`, so that it is given by a preorder on `ω₁`.

* `b3_exists_eStems`: a surjection from `ω₁` onto the pairs of a stem and a countable ordinal.
* `b3Stage7bProps`: the properties of the preorder which are used below.
* `uniform_stage7bRaw`: these properties are first-order.
* `b3_exists_stage7b_preorder_of_ch`: under `CH` there is a preorder on `ω₁` with these properties.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A surjection from `ω₁` onto the pairs of a stem and a countable ordinal which sends `∅` to the
empty stem with `∅`. -/
theorem b3_exists_eStems {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∃ eStems ∈ M, IsSurjection (aleph1In M) (ZFSet.prod (ZFSet.prod (b3FinSubsetsIn M ZFSet.omega)
      (finSeqs ZFSet.omega)) (aleph1In M)) eStems ∧
      apply eStems ∅ = ZFSet.pair (ZFSet.pair ∅ ∅) ∅ := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hF := b3FinSubsetsIn_mem hW
  have hT := finSeqs_mem_of_mem hW
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  have hω := isCardinalIn_alephNatIn (M := M) 0
  have hcount {X : ZFSet.{u}} (hX : X ∈ M) (h : IsCountableIn M X) :
      HasInjectionIn M X (aleph1In M) :=
    hasInjectionIn_trans hX hW h1 h (hasInjectionIn_of_subset hW omega_subset_aleph1In)
  have hb {X Y : ZFSet.{u}} (hX : X ∈ M) (hY : Y ∈ M) (h : HasInjectionIn M X (aleph1In M))
      (h' : HasInjectionIn M Y (aleph1In M)) : HasInjectionIn M (ZFSet.prod X Y) (aleph1In M) :=
    hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In omega_subset_aleph1In hX hY h h'
  exact exists_surjection_apply_empty h1 h01 (prod_mem (prod_mem hF hT) h1)
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨(mem_b3FinSubsetsIn hW).mpr
      ⟨empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩, mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩, h01⟩)
    (hb (prod_mem hF hT) h1 (hb hF hT
      (hcount hF (b3_hasInjectionIn_finSubsetsIn hW hW hω (fun _ h ↦ h) (hasInjectionIn_refl hW)))
      (hcount hT (hasInjectionIn_finSeqs_card hW hω (fun _ h ↦ h) hT))) (hasInjectionIn_refl h1))

/-- The properties of a preorder `R` of conditions with stems. The transitive model is `N`, the set
of conditions is `O1` with the largest element `z`, the stems are the members of `FinW × FSW`, the
set `W` is the set of natural numbers, and `eStems` sends a condition to the pair of its stem and
another member of `O1`. -/
@[expose] def Stage7bRaw (N : Set ZFSet.{u}) (R O1 FinW eStems FSW W z : ZFSet.{u}) : Prop :=
  R ⊆ ZFSet.prod O1 O1 ∧
  (∀ ξ ∈ O1, ZFSet.pair ξ ξ ∈ R) ∧
  (∀ ξ₁ ∈ O1, ∀ ξ₂ ∈ O1, ∀ ξ₃ ∈ O1,
    ZFSet.pair ξ₁ ξ₂ ∈ R → ZFSet.pair ξ₂ ξ₃ ∈ R → ZFSet.pair ξ₁ ξ₃ ∈ R) ∧
  (∀ ξ ∈ O1, ZFSet.pair ξ z ∈ R) ∧
  (∀ st ∈ ZFSet.prod FinW FSW, ∀ ξ₁ ∈ O1, ∀ ξ₂ ∈ O1,
    (∃ η₁ ∈ O1, ZFSet.pair ξ₁ (ZFSet.pair st η₁) ∈ eStems) →
    (∃ η₂ ∈ O1, ZFSet.pair ξ₂ (ZFSet.pair st η₂) ∈ eStems) →
    ∃ ξ₃ ∈ O1, (∃ η₃ ∈ O1, ZFSet.pair ξ₃ (ZFSet.pair st η₃) ∈ eStems) ∧
      ZFSet.pair ξ₃ ξ₁ ∈ R ∧ ZFSet.pair ξ₃ ξ₂ ∈ R) ∧
  (∀ ξ' ∈ O1, ∀ ξ ∈ O1, ZFSet.pair ξ' ξ ∈ R →
    ∀ s ∈ FinW, ∀ t ∈ FSW, ∀ η ∈ O1,
      ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems →
      ∀ s' ∈ FinW, ∀ t' ∈ FSW, ∀ η' ∈ O1,
        ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems →
        s ⊆ s' ∧ t ⊆ t') ∧
  (∀ n ∈ W, ∀ ξ ∈ O1, ∃ ξ' ∈ O1, ZFSet.pair ξ' ξ ∈ R ∧
    ∃ s' ∈ FinW, ∃ t' ∈ FSW, ∃ η' ∈ O1,
      ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems ∧ ∃ m ∈ s', n ∈ m) ∧
  (∀ A ∈ N, A ⊆ W → ∀ ξ ∈ O1, ∃ ξ' ∈ O1, ZFSet.pair ξ' ξ ∈ R ∧ ∃ N₀ ∈ W,
    (∀ ξ'' ∈ O1, ZFSet.pair ξ'' ξ' ∈ R →
      ∀ s'' ∈ FinW, ∀ t'' ∈ FSW, ∀ η'' ∈ O1,
        ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
        ∀ m ∈ s'', m ∉ N₀ → m ∈ A) ∨
    (∀ ξ'' ∈ O1, ZFSet.pair ξ'' ξ' ∈ R →
      ∀ s'' ∈ FinW, ∀ t'' ∈ FSW, ∀ η'' ∈ O1,
        ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
        ∀ m ∈ s'', m ∉ N₀ → m ∉ A)) ∧
  (∀ n ∈ W, ∀ ξ ∈ O1, ∃ ξ' ∈ O1, ZFSet.pair ξ' ξ ∈ R ∧
    ∃ s' ∈ FinW, ∃ t' ∈ FSW, ∃ η' ∈ O1,
      ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems ∧ n ∈ dom t') ∧
  (∀ g ∈ N, ZFSet.IsFunc W W g → ∀ ξ ∈ O1, ∃ ξ' ∈ O1, ZFSet.pair ξ' ξ ∈ R ∧ ∃ N₀ ∈ W,
    ∀ ξ'' ∈ O1, ZFSet.pair ξ'' ξ' ∈ R →
      ∀ s'' ∈ FinW, ∀ t'' ∈ FSW, ∀ η'' ∈ O1,
        ZFSet.pair ξ'' (ZFSet.pair (ZFSet.pair s'' t'') η'') ∈ eStems →
        ∀ n ∈ W, n ∉ N₀ → ∀ y₁ ∈ W, ∀ y₂ ∈ W,
          ZFSet.pair n y₁ ∈ g → ZFSet.pair n y₂ ∈ t'' → y₁ ⊆ y₂)

/-- The properties used below of a preorder `R` on the set `O1` in a transitive model `N`:

* `∅` is the largest element of the preorder,
* two conditions with the same stem have a lower bound with this stem,
* a stronger condition has a larger stem,
* the first coordinates of the stems of a generic filter give an infinite set of natural numbers,
  and each set of natural numbers in the model contains or misses almost all of it,
* the second coordinates give a function from `ω` to `ω` which dominates those in the model. -/
@[expose] def b3Stage7bProps (N : Set ZFSet.{u}) (O1 FinW eStems R : ZFSet.{u}) : Prop :=
  Stage7bRaw N R O1 FinW eStems (finSeqs ZFSet.omega) ZFSet.omega ∅

open TreePoset FormulaMeta in
/-- The properties of the preorder are first-order. -/
theorem uniform_stage7bRaw : Uniform.{u} fun N _ ρ ↦
    Stage7bRaw N (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) := by
  unfold Stage7bRaw
  uform_auto

/-- The pointwise maximum of two functions. -/
private theorem b3_omegaFunsIn_max {N : Set ZFSet.{u}} [TransitiveModel N]
    {f₁ f₂ : ZFSet.{u}} (hf₁ : f₁ ∈ omegaFunsIn N) (hf₂ : f₂ ∈ omegaFunsIn N) :
    ∃ f₃ ∈ omegaFunsIn N, ∀ n ∈ ZFSet.omega,
      ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega, ∀ y₃ ∈ ZFSet.omega,
        ZFSet.pair n y₁ ∈ f₁ → ZFSet.pair n y₂ ∈ f₂ → ZFSet.pair n y₃ ∈ f₃ →
        y₁ ⊆ y₃ ∧ y₂ ⊆ y₃ := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨hf₁M, hf₁F⟩ := (mem_funsIn hW hW).mp hf₁
  obtain ⟨hf₂M, hf₂F⟩ := (mem_funsIn hW hW).mp hf₂
  have hmax {a b : ZFSet.{u}} (ha : a ∈ ZFSet.omega) (hb : b ∈ ZFSet.omega) :
      ∃ c ∈ ZFSet.omega, a ⊆ c ∧ b ⊆ c := by
    rcases (isOrdinal_omega.mem ha).mem_trichotomous (isOrdinal_omega.mem hb) with h | h | h
    · exact ⟨b, hb, (isOrdinal_omega.mem hb).isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨b, hb, h.subset, fun _ h ↦ h⟩
    · exact ⟨a, ha, fun _ h ↦ h, (isOrdinal_omega.mem ha).isTransitive _ h⟩
  obtain ⟨g, hg, hgf, h⟩ := exists_selector_of_definable (P := fun n y ↦
    apply f₁ n ⊆ y ∧ apply f₂ n ⊆ y) hW hW (by zfdef) fun n hn ↦
      hmax (apply_mem_codomain hf₁F hn) (apply_mem_codomain hf₂F hn)
  refine ⟨g, (mem_funsIn hW hW).mpr ⟨hg, hgf⟩, fun n hn y₁ _ y₂ _ y₃ _ h1 h2 h3 ↦ ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hf₁F) h1,
    ← apply_eq_of_mem (isFunction_of_isFunc hf₂F) h2,
    ← apply_eq_of_mem (isFunction_of_isFunc hgf) h3]
  exact h n hn

/-- A finite sequence can be prolonged to any length by values of a function. -/
private theorem b3_extend_finSeq_by_fun {N : Set ZFSet.{u}} [TransitiveModel N]
    {t f n : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega) (hf : f ∈ omegaFunsIn N)
    (hn : n ∈ ZFSet.omega) :
    ∃ t' ∈ finSeqs ZFSet.omega, t ⊆ t' ∧ n ∈ dom t' ∧
      ∀ i ∈ dom t', i ∉ dom t → ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
        ZFSet.pair i y₁ ∈ f → ZFSet.pair i y₂ ∈ t' → y₁ ⊆ y₂ := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨k, hkW, htF⟩ := mem_finSeqs.mp ht
  have hd : dom t = k := dom_eq_of_isFunc htF
  by_cases hnk : n ∈ k
  · exact ⟨t, ht, fun _ h ↦ h, hd.symm ▸ hnk, fun _ hi hni ↦ (hni hi).elim⟩
  obtain ⟨hfM, hfF⟩ := (mem_funsIn hW hW).mp hf
  have htM : t ∈ N := trans (finSeqs_mem_of_mem hW) ht
  have hn' : insert n n ∈ ZFSet.omega := ZFSet.omega_succ hn
  have hkM : k ∈ N := trans hW hkW
  have hs : k ⊆ insert n n := fun i hi ↦ by
    rcases (isOrdinal_omega.mem hkW).mem_trichotomous (isOrdinal_omega.mem hn) with h | rfl | h
    · exact ZFSet.mem_insert_of_mem _ ((isOrdinal_omega.mem hn).isTransitive _ h hi)
    · exact ZFSet.mem_insert_of_mem _ hi
    · exact (hnk h).elim
  obtain ⟨t', ht', ht'F, h⟩ := exists_selector_of_definable (P := fun i y ↦
    (i ∈ k ∧ y = apply t i) ∨ (i ∉ k ∧ y = apply f i)) (trans hW hn') hW (by zfdef) fun i hi ↦ by
      by_cases hik : i ∈ k
      · exact ⟨_, apply_mem_codomain htF hik, .inl ⟨hik, rfl⟩⟩
      · exact ⟨_, apply_mem_codomain hfF (isOrdinal_omega.isTransitive _ hn' hi), .inr ⟨hik, rfl⟩⟩
  have hd' := dom_eq_of_isFunc ht'F
  refine ⟨t', mem_finSeqs.mpr ⟨_, hn', ht'F⟩, fun z hz ↦ ?_, hd'.symm ▸ ZFSet.mem_insert _ _,
    fun i hi hni y₁ _ y₂ _ h1 h2 ↦ ?_⟩
  · obtain ⟨i, hi, y, -, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hz)
    rw [← apply_eq_of_mem (isFunction_of_isFunc htF) hz,
      ← ((h i (hs hi)).resolve_right fun h ↦ h.1 hi).2]
    exact pair_apply_mem (isFunction_of_isFunc ht'F) (hd'.symm ▸ hs hi)
  · rw [← apply_eq_of_mem (isFunction_of_isFunc hfF) h1,
      ← apply_eq_of_mem (isFunction_of_isFunc ht'F) h2,
      ((h i (hd' ▸ hi)).resolve_left fun h ↦ hni (hd.symm ▸ h.1)).2]

/-- The order of the conditions, given by the maps `eStems` and `ψ`: the stem grows, the member of
the ultrafilter shrinks, the function grows, the new members of the first coordinate of the stem lie
in the old member of the ultrafilter, and the new values of the second coordinate dominate the old
function. -/
private def b3Stage7bOrderCond (N : Set ZFSet.{u}) [TransitiveModel N]
    (eStems U ψ ξ' ξ : ZFSet.{u}) : Prop :=
  let FinW := b3FinSubsetsIn N ZFSet.omega
  let FSW := finSeqs ZFSet.omega
  let F := omegaFunsIn N
  ∃ s ∈ FinW, ∃ t ∈ FSW, ∃ η ∈ aleph1In N,
    ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems ∧
    ∃ B ∈ U, ∃ f ∈ F, ZFSet.pair η (ZFSet.pair B f) ∈ ψ ∧
    ∃ s' ∈ FinW, ∃ t' ∈ FSW, ∃ η' ∈ aleph1In N,
      ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems ∧
      ∃ B' ∈ U, ∃ f' ∈ F, ZFSet.pair η' (ZFSet.pair B' f') ∈ ψ ∧
      s ⊆ s' ∧ B' ⊆ B ∧ (∀ m ∈ s', m ∉ s → m ∈ B) ∧ t ⊆ t' ∧
      (∀ n ∈ ZFSet.omega, ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
        ZFSet.pair n y₁ ∈ f → ZFSet.pair n y₂ ∈ f' → y₁ ⊆ y₂) ∧
      (∀ n ∈ ZFSet.omega, n ∈ dom t' → n ∉ dom t →
        ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
        ZFSet.pair n y₁ ∈ f → ZFSet.pair n y₂ ∈ t' → y₁ ⊆ y₂)

open FormulaMeta in
/-- The order of the conditions is definable. -/
private theorem b3_stage7b_preorder_mem {N : Set ZFSet.{u}} [TransitiveModel N]
    {eStems U ψ : ZFSet.{u}} (heM : eStems ∈ N) (hUM : U ∈ N) (hψM : ψ ∈ N) :
    ZFSet.pairSep (b3Stage7bOrderCond N eStems U ψ) (aleph1In N) (aleph1In N) ∈ N := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hF := b3FinSubsetsIn_mem (M := N) hW
  have hT := finSeqs_mem_of_mem (M := N) hW
  have hFn : omegaFunsIn N ∈ N := funsIn_mem hW hW
  refine pairSep_mem ?_ h1 h1
  unfold b3Stage7bOrderCond
  zfdef

/-- Helper for `b3_exists_stage7b_preorder_of_ch`: verify clauses (1)–(4) for the pulled-back order
`R`. -/
private theorem b3_stage7b_preorder_clauses14 {N : Set ZFSet.{u}} [TransitiveModel N]
    {eStems U ψ R : ZFSet.{u}}
    (hUPW : U ⊆ TransitiveModel.powersetIn N ZFSet.omega)
    (hWU : ZFSet.omega ∈ U)
    (hUInf : ∀ A ∈ U, ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, n ∈ m ∧ m ∈ A)
    (hUInter : ∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U)
    (heStemsSurj : IsSurjection (aleph1In N)
      (ZFSet.prod (ZFSet.prod (b3FinSubsetsIn N ZFSet.omega) (finSeqs ZFSet.omega))
        (aleph1In N)) eStems)
    (heStems0 : apply eStems ∅ = ZFSet.pair (ZFSet.pair ∅ ∅) ∅)
    (hψSurj : IsSurjection (aleph1In N) (ZFSet.prod U (omegaFunsIn N)) ψ)
    (hψ0 : apply ψ ∅ = ZFSet.pair ZFSet.omega (ZFSet.prod ZFSet.omega ({∅} : ZFSet.{u})))
    (hMemR : ∀ {ξ' ξ}, ξ' ∈ aleph1In N → ξ ∈ aleph1In N →
      (ZFSet.pair ξ' ξ ∈ R ↔ b3Stage7bOrderCond N eStems U ψ ξ' ξ)) :
    let FinW := b3FinSubsetsIn N ZFSet.omega
    let FSW := finSeqs ZFSet.omega
    (∀ ξ ∈ aleph1In N, ZFSet.pair ξ ξ ∈ R) ∧
    (∀ ξ₁ ∈ aleph1In N, ∀ ξ₂ ∈ aleph1In N, ∀ ξ₃ ∈ aleph1In N,
      ZFSet.pair ξ₁ ξ₂ ∈ R → ZFSet.pair ξ₂ ξ₃ ∈ R → ZFSet.pair ξ₁ ξ₃ ∈ R) ∧
    (∀ ξ ∈ aleph1In N, ZFSet.pair ξ ∅ ∈ R) ∧
    (∀ st ∈ ZFSet.prod FinW FSW, ∀ ξ₁ ∈ aleph1In N, ∀ ξ₂ ∈ aleph1In N,
      (∃ η₁ ∈ aleph1In N, ZFSet.pair ξ₁ (ZFSet.pair st η₁) ∈ eStems) →
      (∃ η₂ ∈ aleph1In N, ZFSet.pair ξ₂ (ZFSet.pair st η₂) ∈ eStems) →
      ∃ ξ₃ ∈ aleph1In N, (∃ η₃ ∈ aleph1In N, ZFSet.pair ξ₃ (ZFSet.pair st η₃) ∈ eStems) ∧
        ZFSet.pair ξ₃ ξ₁ ∈ R ∧ ZFSet.pair ξ₃ ξ₂ ∈ R) ∧
    (∀ ξ' ∈ aleph1In N, ∀ ξ ∈ aleph1In N, ZFSet.pair ξ' ξ ∈ R →
      ∀ s ∈ FinW, ∀ t ∈ FSW, ∀ η ∈ aleph1In N,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems →
      ∀ s' ∈ FinW, ∀ t' ∈ FSW, ∀ η' ∈ aleph1In N,
        ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems →
      s ⊆ s' ∧ t ⊆ t') ∧
    (∀ n ∈ ZFSet.omega, ∀ ξ ∈ aleph1In N, ∃ ξ' ∈ aleph1In N, ZFSet.pair ξ' ξ ∈ R ∧
      ∃ s' ∈ FinW, ∃ t' ∈ FSW, ∃ η' ∈ aleph1In N,
        ZFSet.pair ξ' (ZFSet.pair (ZFSet.pair s' t') η') ∈ eStems ∧ ∃ m ∈ s', n ∈ m) := by
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have h1M : aleph1In N ∈ N := aleph1In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  let FinW := b3FinSubsetsIn N ZFSet.omega
  let FSW := finSeqs ZFSet.omega
  let F := omegaFunsIn N
  have hDec : ∀ ξ ∈ aleph1In N,
      ∃ s ∈ FinW, ∃ t ∈ FSW, ∃ η ∈ aleph1In N,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems ∧
        ∃ B ∈ U, ∃ f ∈ F, ZFSet.pair η (ZFSet.pair B f) ∈ ψ := fun ξ hξ => by
    obtain ⟨stη, hξe, _⟩ := heStemsSurj.1.2 ξ hξ
    obtain ⟨st, hst, η, hη,
      hEq1⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (heStemsSurj.1.1 hξe)).2
    obtain ⟨s, hs, t, ht, hEq2⟩ := ZFSet.mem_prod.mp hst; subst hEq1; subst hEq2
    obtain ⟨Bf, hηψ, _⟩ := hψSurj.1.2 η hη
    obtain ⟨B, hBU, f, hfF, hEq3⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hψSurj.1.1 hηψ)).2
    subst hEq3; exact ⟨s, hs, t, ht, η, hη, hξe, B, hBU, f, hfF, hηψ⟩
  have hEnc : ∀ {s t B f}, s ∈ FinW → t ∈ FSW → B ∈ U → f ∈ F →
      ∃ ξ ∈ aleph1In N, ∃ η ∈ aleph1In N,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems ∧
          ZFSet.pair η (ZFSet.pair B f) ∈ ψ := by
    intro s t B f hs ht hBU hfF
    obtain ⟨η, hη, hηψ⟩ := hψSurj.2 (ZFSet.pair B f) (ZFSet.pair_mem_prod.mpr ⟨hBU, hfF⟩)
    obtain ⟨ξ, hξ, hξe⟩ := heStemsSurj.2 (ZFSet.pair (ZFSet.pair s t) η)
      (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, hη⟩)
    exact ⟨ξ, hξ, η, hη, hξe, hηψ⟩
  have hUniqE := (isFunction_of_isFunc heStemsSurj.1).2
  have hUniqΨ := (isFunction_of_isFunc hψSurj.1).2
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- Reflexive
    intro ξ hξ
    obtain ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ⟩ := hDec ξ hξ
    exact (hMemR hξ hξ).mpr ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ,
      s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ, fun _ h => h, fun _ h => h,
      fun _ h1 h2 => (h2 h1).elim, fun _ h => h, fun n _ y₁ _ y₂ _ h1 h2 => by
        rw [(isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW hW).mp hf).2).2 n y₁ y₂ h1 h2],
      fun _ _ h1 h2 => (h2 h1).elim⟩
  · -- Transitive
    intro ξ₁ hξ₁ ξ₂ hξ₂ ξ₃ hξ₃ h12 h23
    obtain ⟨s₂, hs₂, t₂, ht₂, η₂, hη₂, h2e, B₂, hB₂, f₂, hf₂, h2ψ,
      s₁, hs₁, t₁, ht₁, η₁, hη₁, h1e, B₁, hB₁, f₁, hf₁, h1ψ,
      hs21, hB12, hm12, ht21, hf21, hdt12⟩ := (hMemR hξ₁ hξ₂).mp h12
    obtain ⟨s₃, hs₃, t₃, ht₃, η₃, hη₃, h3e, B₃, hB₃, f₃, hf₃, h3ψ,
      s₂', _, t₂', _, η₂', _, h2e', B₂', _, f₂', _, h2ψ',
      hs32, hB23, hm23, ht32, hf32, hdt23⟩ := (hMemR hξ₂ hξ₃).mp h23
    have hE2 := ZFSet.pair_inj.mp (hUniqE ξ₂ _ _ h2e h2e')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2.1; rcases hE2.2 with rfl
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hUniqΨ η₂ _ _ h2ψ h2ψ')
    have ht₁Fn := (mem_finSeqs.mp ht₁).choose_spec.2
    refine (hMemR hξ₁ hξ₃).mpr ⟨s₃, hs₃, t₃, ht₃, η₃, hη₃, h3e, B₃, hB₃, f₃, hf₃, h3ψ,
      s₁, hs₁, t₁, ht₁, η₁, hη₁, h1e, B₁, hB₁, f₁, hf₁, h1ψ,
      fun x hx => hs21 (hs32 hx), fun x hx => hB23 (hB12 hx), fun m hm1 hm3 => ?_,
      fun x hx => ht21 (ht32 hx), fun n hn y₃ hy₃ y₁ hy₁ hny₃ hny₁ => ?_,
      fun n hn hnd1 hnd3 y₃ hy₃ y₁ hy₁ hny₃ hny₁ => ?_⟩
    · by_cases hm2 : m ∈ s₂
      · exact hm23 m hm2 hm3
      · exact hB23 (hm12 m hm1 hm2)
    · have hf₂F := ((TransitiveModel.mem_funsIn hW hW).mp hf₂).2
      obtain ⟨y₂, hny₂, _⟩ := hf₂F.2 n hn; have hy₂ := (ZFSet.pair_mem_prod.mp (hf₂F.1 hny₂)).2
      exact fun k hk => hf21 n hn y₂ hy₂ y₁ hy₁ hny₂ hny₁ (hf32 n hn y₃ hy₃ y₂ hy₂ hny₃ hny₂ hk)
    · by_cases hnd2 : n ∈ dom t₂
      · obtain ⟨y₂, hny₂⟩ := mem_dom.mp hnd2
        have hEq : y₁ = y₂ := (isFunction_of_isFunc ht₁Fn).2 n y₁ y₂ hny₁ (ht21 hny₂)
        exact hEq ▸ hdt23 n hn hnd2 hnd3 y₃ hy₃ y₂ ((ZFSet.pair_mem_prod.mp (ht₁Fn.1
          (ht21 hny₂))).2) hny₃ hny₂
      · have hf₂F := ((TransitiveModel.mem_funsIn hW hW).mp hf₂).2
        obtain ⟨y₂, hny₂, _⟩ := hf₂F.2 n hn; have hy₂ := (ZFSet.pair_mem_prod.mp (hf₂F.1 hny₂)).2
        exact fun k hk =>
          hdt12 n hn hnd1 hnd2 y₂ hy₂ y₁ hy₁ hny₂ hny₁ (hf32 n hn y₃ hy₃ y₂ hy₂ hny₃ hny₂ hk)
  · -- Top `∅`
    intro ξ hξ
    obtain ⟨s', hs', t', ht', η', hη', hξ'e, B', hB', f', hf', hη'ψ⟩ := hDec ξ hξ
    have h0e : ZFSet.pair ∅ (ZFSet.pair (ZFSet.pair ∅ ∅) ∅) ∈ eStems :=
      heStems0 ▸ pair_apply_mem (isFunction_of_isFunc heStemsSurj.1)
        ((dom_eq_of_isFunc heStemsSurj.1).symm ▸ h01)
    have h0ψ : ZFSet.pair ∅ (ZFSet.pair ZFSet.omega (ZFSet.prod ZFSet.omega {∅})) ∈ ψ :=
      hψ0 ▸ pair_apply_mem (isFunction_of_isFunc hψSurj.1) ((dom_eq_of_isFunc hψSurj.1).symm ▸ h01)
    have h0FinW : (∅ : ZFSet.{u}) ∈ FinW := (mem_b3FinSubsetsIn hW).mpr
      ⟨TransitiveModel.empty_mem N, fun _ h => (ZFSet.notMem_empty _ h).elim, isFiniteIn_empty⟩
    have h0FSW : (∅ : ZFSet.{u}) ∈ FSW := mem_finSeqs.mpr
      ⟨∅, ZFSet.omega_zero, fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h =>
        (ZFSet.notMem_empty _ h).elim⟩
    have hf0F : ZFSet.prod ZFSet.omega ({∅} : ZFSet.{u}) ∈ F :=
      (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hψSurj.1.1 h0ψ)).2).2
    refine (hMemR hξ h01).mpr ⟨∅, h0FinW, ∅, h0FSW, ∅, h01, h0e, ZFSet.omega, hWU,
      ZFSet.prod ZFSet.omega {∅}, hf0F, h0ψ, s', hs', t', ht', η', hη', hξ'e, B', hB', f', hf',
        hη'ψ,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
        ((TransitiveModel.mem_powersetIn hW).mp (hUPW hB')).2,
      fun m hm _ => ((mem_b3FinSubsetsIn hW).mp hs').2.1 hm, fun _ h =>
        (ZFSet.notMem_empty _ h).elim,
      fun _ _ y₁ _ _ _ h1 _ => by
        rw [ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h1).2]; exact fun _ h =>
          (ZFSet.notMem_empty _ h).elim,
      fun _ _ _ _ y₁ _ _ _ h1 _ => by
        rw [ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h1).2]; exact fun _ h =>
          (ZFSet.notMem_empty _ h).elim⟩
  · -- (2) Pairwise directed on each stem fibre `C_{s,t}`
    intro st hst ξ₁ hξ₁ ξ₂ hξ₂ ⟨η₁, hη₁, h1e⟩ ⟨η₂, hη₂, h2e⟩
    obtain ⟨s, hs, t, ht, rfl⟩ := ZFSet.mem_prod.mp hst
    obtain ⟨Bf₁, h1ψ, _⟩ := hψSurj.1.2 η₁ hη₁
    obtain ⟨B₁, hB₁, f₁, hf₁,
      hE1⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hψSurj.1.1 h1ψ)).2; subst hE1
    obtain ⟨Bf₂, h2ψ, _⟩ := hψSurj.1.2 η₂ hη₂
    obtain ⟨B₂, hB₂, f₂, hf₂,
      hE2⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hψSurj.1.1 h2ψ)).2; subst hE2
    obtain ⟨f₃, hf₃, hf₃Max⟩ := b3_omegaFunsIn_max hf₁ hf₂
    obtain ⟨ξ₃, hξ₃, η₃, hη₃, h3e, h3ψ⟩ := hEnc hs ht (hUInter B₁ hB₁ B₂ hB₂) hf₃
    have hF1F := ((TransitiveModel.mem_funsIn hW hW).mp hf₁).2
    have hF2F := ((TransitiveModel.mem_funsIn hW hW).mp hf₂).2
    refine ⟨ξ₃, hξ₃, ⟨η₃, hη₃, h3e⟩,
      (hMemR hξ₃ hξ₁).mpr ⟨s, hs, t, ht, η₁, hη₁, h1e, B₁, hB₁, f₁, hf₁, h1ψ,
        s, hs, t, ht, η₃, hη₃, h3e, B₁ ∩ B₂, hUInter B₁ hB₁ B₂ hB₂, f₃, hf₃, h3ψ,
        fun _ h => h, fun _ h => (ZFSet.mem_inter.mp h).1, fun _ h1 h2 => (h2 h1).elim, fun _ h =>
          h,
        fun n hn y₁ hy₁ y₃ hy₃ hny₁ hny₃ => by
          obtain ⟨y₂, hny₂, _⟩ := hF2F.2 n hn
          exact (hf₃Max n hn y₁ hy₁ y₂ (ZFSet.pair_mem_prod.mp
            (hF2F.1 hny₂)).2 y₃ hy₃ hny₁ hny₂ hny₃).1,
        fun _ _ h1 h2 => (h2 h1).elim⟩,
      (hMemR hξ₃ hξ₂).mpr ⟨s, hs, t, ht, η₂, hη₂, h2e, B₂, hB₂, f₂, hf₂, h2ψ,
        s, hs, t, ht, η₃, hη₃, h3e, B₁ ∩ B₂, hUInter B₁ hB₁ B₂ hB₂, f₃, hf₃, h3ψ,
        fun _ h => h, fun _ h => (ZFSet.mem_inter.mp h).2, fun _ h1 h2 => (h2 h1).elim, fun _ h =>
          h,
        fun n hn y₂ hy₂ y₃ hy₃ hny₂ hny₃ => by
          obtain ⟨y₁, hny₁, _⟩ := hF1F.2 n hn
          exact (hf₃Max n hn y₁ (ZFSet.pair_mem_prod.mp
            (hF1F.1 hny₁)).2 y₂ hy₂ y₃ hy₃ hny₁ hny₂ hny₃).2,
        fun _ _ h1 h2 => (h2 h1).elim⟩⟩
  · -- (3) Stem monotonicity
    intro ξ' hξ' ξ hξ hR s _ t _ η _ hξe s' _ t' _ η' _ hξ'e
    obtain ⟨s₀, _, t₀, _, η₀, _, h0e, _, _, _, _, _, s₀', _, t₀', _, η₀', _, h0e',
      _, _, _, _, _, hsSub, _, _, htSub, _, _⟩ := (hMemR hξ' hξ).mp hR
    obtain ⟨h1, _⟩ := ZFSet.pair_inj.mp (hUniqE ξ _ _ hξe h0e)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨h2, _⟩ := ZFSet.pair_inj.mp (hUniqE ξ' _ _ hξ'e h0e')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hsSub, htSub⟩
  · -- (4) Mathias-Prikry real `x` is infinite
    intro n hn ξ hξ
    obtain ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ⟩ := hDec ξ hξ
    obtain ⟨m, hmW, hnm, hmB⟩ := hUInf B hB n hn
    obtain ⟨hsM, hsW, hsFin⟩ := (mem_b3FinSubsetsIn hW).mp hs
    have hs'In : insert m s ∈ FinW := (mem_b3FinSubsetsIn hW).mpr
      ⟨TransitiveModel.insert_mem (TransitiveModel.trans hW hmW) hsM,
       fun x hx => (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hmW) (fun h => hsW h),
       isFiniteIn_insert (TransitiveModel.trans hW hmW) hsM hsFin⟩
    obtain ⟨ξ', hξ', η', hη', hξ'e, hη'ψ⟩ := hEnc hs'In ht hB hf
    refine ⟨ξ', hξ', (hMemR hξ' hξ).mpr ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ,
      insert m s, hs'In, t, ht, η', hη', hξ'e, B, hB, f, hf, hη'ψ,
      fun _ h => ZFSet.mem_insert_of_mem _ h, fun _ h => h,
      fun x hx hns => (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hmB) (fun h => (hns h).elim),
      fun _ h => h, fun k _ y₁ _ y₂ _ h1 h2 => by
        rw [(isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW hW).mp hf).2).2 k y₁ y₂ h1 h2],
      fun _ _ h1 h2 => (h2 h1).elim⟩,
      insert m s, hs'In, t, ht, η', hη', hξ'e, m, ZFSet.mem_insert _ _, hnm⟩

/-- Under `CH` there is a preorder on `ω₁` with the properties of `b3Stage7bProps`. -/
theorem b3_exists_stage7b_preorder_of_ch {N : Set ZFSet.{u}} [TransitiveModel N]
    (hCH : CHIn N) {eStems : ZFSet.{u}} (heStemsM : eStems ∈ N)
    (heStemsSurj : IsSurjection (aleph1In N)
      (ZFSet.prod (ZFSet.prod (b3FinSubsetsIn N ZFSet.omega) (finSeqs ZFSet.omega))
        (aleph1In N)) eStems)
    (heStems0 : apply eStems ∅ = ZFSet.pair (ZFSet.pair ∅ ∅) ∅) :
    ∃ R ∈ N, b3Stage7bProps N (aleph1In N) (b3FinSubsetsIn N ZFSet.omega) eStems R := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have h1M : aleph1In N ∈ N := aleph1In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  let FinW := b3FinSubsetsIn N ZFSet.omega
  let FSW := finSeqs ZFSet.omega
  obtain ⟨U, hUM, hUPW, hWU, hUInf, hUInter, hUDich⟩ :=
    IndependentSplitting.exists_isUltrafilterIn_subset (N := N)
  let F := omegaFunsIn N
  have hFM : F ∈ N := funsIn_mem hW hW
  -- the pairs of a member of `U` and a function are listed by `ψ`
  obtain ⟨ψ, hψM, hψSurj, hψ0⟩ : ∃ ψ ∈ N, IsSurjection (aleph1In N) (ZFSet.prod U F) ψ ∧
      apply ψ ∅ = ZFSet.pair ZFSet.omega (ZFSet.prod ZFSet.omega ({∅} : ZFSet.{u})) := by
    refine exists_surjection_apply_empty h1M h01 (prod_mem hUM hFM) (ZFSet.pair_mem_prod.mpr ⟨hWU,
      (mem_funsIn hW hW).mpr ⟨prod_mem hW (singleton_mem (empty_mem N)), fun z hz ↦ ?_,
        fun n hn ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
          ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩⟩)
      (hasInjectionIn_prod_of_bounds h1M isCardinalIn_aleph1In omega_subset_aleph1In hUM hFM
        (hasInjectionIn_trans hUM (powersetIn_mem hW) h1M (hasInjectionIn_of_subset hUM hUPW) hCH)
        (b3_ch_omega_funs_inj_aleph1 hCH))
    obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hy ▸ ZFSet.omega_zero⟩
  let R := ZFSet.pairSep (b3Stage7bOrderCond N eStems U ψ) (aleph1In N) (aleph1In N)
  have hRM : R ∈ N := b3_stage7b_preorder_mem heStemsM hUM hψM
  -- Helper: decode any `ξ ∈ ω₁^N` uniquely into `(s, t, η, B, f)`!
  have hDec : ∀ ξ ∈ aleph1In N,
      ∃ s ∈ FinW, ∃ t ∈ FSW, ∃ η ∈ aleph1In N,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems ∧
      ∃ B ∈ U, ∃ f ∈ F, ZFSet.pair η (ZFSet.pair B f) ∈ ψ := fun ξ hξ => by
    obtain ⟨stη, hξstη, _⟩ := heStemsSurj.1.2 ξ hξ
    obtain ⟨st, hst, η, hη,
      hE1⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (heStemsSurj.1.1 hξstη)).2
    obtain ⟨s, hs, t, ht, hE2⟩ := ZFSet.mem_prod.mp hst
    subst hE1; subst hE2
    obtain ⟨Bf, hηBf, _⟩ := hψSurj.1.2 η hη
    obtain ⟨B, hB, f, hf, hE3⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hψSurj.1.1 hηBf)).2
    subst hE3
    exact ⟨s, hs, t, ht, η, hη, hξstη, B, hB, f, hf, hηBf⟩
  have hMemR {ξ' ξ : ZFSet.{u}} (hξ' : ξ' ∈ aleph1In N) (hξ : ξ ∈ aleph1In N) :
      ZFSet.pair ξ' ξ ∈ R ↔ b3Stage7bOrderCond N eStems U ψ ξ' ξ :=
    (pair_mem_pairSep ..).trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hξ', hξ, h⟩⟩
  have hEnc : ∀ {s t B f}, s ∈ FinW → t ∈ FSW → B ∈ U → f ∈ F →
      ∃ ξ ∈ aleph1In N, ∃ η ∈ aleph1In N,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ eStems ∧ ZFSet.pair η (ZFSet.pair B f) ∈ ψ :=
    fun {s t B f} hs ht hB hf => by
      obtain ⟨η, hη1, hηBf⟩ := hψSurj.2 (ZFSet.pair B f) (ZFSet.pair_mem_prod.mpr ⟨hB, hf⟩)
      obtain ⟨ξ, hξ1, hξstη⟩ := heStemsSurj.2 (ZFSet.pair (ZFSet.pair s t) η)
        (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, hη1⟩)
      exact ⟨ξ, hξ1, η, hη1, hξstη, hηBf⟩
  have hUniqE := (isFunction_of_isFunc heStemsSurj.1).2
  have hUniqΨ := (isFunction_of_isFunc hψSurj.1).2
  obtain ⟨hc1a, hc1b, hc1c, hc2, hc3, hc4⟩ :=
    b3_stage7b_preorder_clauses14 hUPW hWU hUInf hUInter heStemsSurj heStems0 hψSurj hψ0 hMemR
  refine ⟨R, hRM, fun z hz ↦ ?_, hc1a, hc1b, hc1c, hc2, hc3, hc4, ?_, ?_, ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · -- (5) Mathias-Prikry real `x` is not split by any `A ∈ 𝒫^N(ω)`
    intro A hAM hASub ξ hξ
    obtain ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ⟩ := hDec ξ hξ
    obtain ⟨N₀, hN₀W, hsBound⟩ := b3_finSubset_omega_bounded hs
    have hAPW : A ∈ TransitiveModel.powersetIn N ZFSet.omega :=
      (TransitiveModel.mem_powersetIn hW).mpr ⟨hAM, hASub⟩
    rcases hUDich A hAPW with hAU | hCompU
    · obtain ⟨ξ', hξ', η', hη', hξ'e, hη'ψ⟩ := hEnc hs ht (hUInter B hB A hAU) hf
      refine ⟨ξ', hξ', (hMemR hξ' hξ).mpr ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ,
        s, hs, t, ht, η', hη', hξ'e, B ∩ A, hUInter B hB A hAU, f, hf, hη'ψ,
        fun _ h => h, fun _ h => (ZFSet.mem_inter.mp h).1, fun _ h1 h2 => (h2 h1).elim, fun _ h =>
          h,
        fun k _ y₁ _ y₂ _ h1 h2 => by
          rw [(isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW hW).mp hf).2).2 k y₁ y₂ h1 h2],
        fun _ _ h1 h2 => (h2 h1).elim⟩, N₀, hN₀W, Or.inl ?_⟩
      intro ξ'' hξ'' hR'' s'' _ t'' _ η'' _ hξ''e m hm'' hmNotN₀
      obtain ⟨s₀, _, t₀, _, η₀, _, h0e, B₀, _, _, _, h0ψ, s₀'', _, t₀'', _, _, _, h0e'',
        _, _, _, _, _, _, _, hmB₀, _, _, _⟩ := (hMemR hξ'' hξ').mp hR''
      obtain ⟨h1, hηEq⟩ := ZFSet.pair_inj.mp (hUniqE ξ' _ _ hξ'e h0e)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; subst hηEq
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hUniqΨ η' _ _ hη'ψ h0ψ)
      obtain ⟨h2, _⟩ := ZFSet.pair_inj.mp (hUniqE ξ'' _ _ hξ''e h0e'')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact (ZFSet.mem_inter.mp (hmB₀ m hm'' fun hms => hmNotN₀ (hsBound m hms))).2
    · obtain ⟨ξ', hξ', η', hη', hξ'e, hη'ψ⟩ := hEnc hs ht (hUInter B hB (ZFSet.omega \ A) hCompU) hf
      refine ⟨ξ', hξ', (hMemR hξ' hξ).mpr ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ,
        s, hs, t, ht, η', hη', hξ'e, B ∩ (ZFSet.omega \ A), hUInter B hB _ hCompU, f, hf, hη'ψ,
        fun _ h => h, fun _ h => (ZFSet.mem_inter.mp h).1, fun _ h1 h2 => (h2 h1).elim, fun _ h =>
          h,
        fun k _ y₁ _ y₂ _ h1 h2 => by
          rw [(isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW hW).mp hf).2).2 k y₁ y₂ h1 h2],
        fun _ _ h1 h2 => (h2 h1).elim⟩, N₀, hN₀W, Or.inr ?_⟩
      intro ξ'' hξ'' hR'' s'' _ t'' _ η'' _ hξ''e m hm'' hmNotN₀
      obtain ⟨s₀, _, t₀, _, η₀, _, h0e, B₀, _, _, _, h0ψ, s₀'', _, t₀'', _, _, _, h0e'',
        _, _, _, _, _, _, _, hmB₀, _, _, _⟩ := (hMemR hξ'' hξ').mp hR''
      obtain ⟨h1, hηEq⟩ := ZFSet.pair_inj.mp (hUniqE ξ' _ _ hξ'e h0e)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; subst hηEq
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hUniqΨ η' _ _ hη'ψ h0ψ)
      obtain ⟨h2, _⟩ := ZFSet.pair_inj.mp (hUniqE ξ'' _ _ hξ''e h0e'')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp (hmB₀ m hm'' fun hms =>
        hmNotN₀ (hsBound m hms))).2).2
  · -- (6) Hechler real `d` is total
    intro n hn ξ hξ
    obtain ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ⟩ := hDec ξ hξ
    obtain ⟨t', ht', htt', hnt', hDomExt⟩ := b3_extend_finSeq_by_fun ht hf hn
    obtain ⟨ξ', hξ', η', hη', hξ'e, hη'ψ⟩ := hEnc hs ht' hB hf
    refine ⟨ξ', hξ', (hMemR hξ' hξ).mpr ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ,
      s, hs, t', ht', η', hη', hξ'e, B, hB, f, hf, hη'ψ,
      fun _ h => h, fun _ h => h, fun _ h1 h2 => (h2 h1).elim, htt',
      fun k _ y₁ _ y₂ _ h1 h2 => by
        rw [(isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW hW).mp hf).2).2 k y₁ y₂ h1 h2],
      fun i _ hi1 hi2 => hDomExt i hi1 hi2⟩,
      s, hs, t', ht', η', hη', hξ'e, hnt'⟩
  · -- (7) Hechler real `d` dominates every `g ∈ omegaFunsIn N`
    intro g hgM hgFunc ξ hξ
    have hgIn : g ∈ F := (TransitiveModel.mem_funsIn hW hW).mpr ⟨hgM, hgFunc⟩
    obtain ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ⟩ := hDec ξ hξ
    obtain ⟨f', hf', hf'Max⟩ := b3_omegaFunsIn_max hf hgIn
    obtain ⟨N₀, hN₀W, htFn⟩ := mem_finSeqs.mp ht
    have hDomT : dom t = N₀ := dom_eq_of_isFunc htFn
    obtain ⟨ξ', hξ', η', hη', hξ'e, hη'ψ⟩ := hEnc hs ht hB hf'
    have hfFn := ((TransitiveModel.mem_funsIn hW hW).mp hf).2
    have hf'Fn := ((TransitiveModel.mem_funsIn hW hW).mp hf').2
    refine ⟨ξ', hξ', (hMemR hξ' hξ).mpr ⟨s, hs, t, ht, η, hη, hξe, B, hB, f, hf, hηψ,
      s, hs, t, ht, η', hη', hξ'e, B, hB, f', hf', hη'ψ,
      fun _ h => h, fun _ h => h, fun _ h1 h2 => (h2 h1).elim, fun _ h => h,
      fun n hn y₁ hy₁ y₃ hy₃ hny₁ hny₃ => by
        obtain ⟨y₂, hny₂, _⟩ := hgFunc.2 n hn
        exact (hf'Max n hn y₁ hy₁ y₂ (ZFSet.pair_mem_prod.mp
          (hgFunc.1 hny₂)).2 y₃ hy₃ hny₁ hny₂ hny₃).1,
      fun _ _ h1 h2 => (h2 h1).elim⟩, N₀, hN₀W, ?_⟩
    intro ξ'' hξ'' hR'' s'' _ t'' _ η'' _ hξ''e n hn hnNotN₀ y₁ hy₁ y₂ hy₂ hng hnt''
    obtain ⟨s₀, _, t₀, _, η₀, _, h0e, _, _, f₀, _, h0ψ, s₀'', _, t₀'', _, _, _, h0e'',
      _, _, _, _, _, _, _, _, _, _, hdt⟩ := (hMemR hξ'' hξ').mp hR''
    obtain ⟨h1, hηEq⟩ := ZFSet.pair_inj.mp (hUniqE ξ' _ _ hξ'e h0e)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; subst hηEq
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hUniqΨ η' _ _ hη'ψ h0ψ)
    obtain ⟨h2, _⟩ := ZFSet.pair_inj.mp (hUniqE ξ'' _ _ hξ''e h0e'')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨yf, hnyf, _⟩ := hfFn.2 n hn; have hyf := (ZFSet.pair_mem_prod.mp (hfFn.1 hnyf)).2
    obtain ⟨yf', hnyf', _⟩ := hf'Fn.2 n hn; have hyf' := (ZFSet.pair_mem_prod.mp (hf'Fn.1 hnyf')).2
    have hSub1 := (hf'Max n hn yf hyf y₁ hy₁ yf' hyf' hnyf hng hnyf').2
    have hSub2 := hdt n hn (mem_dom.mpr ⟨y₂,
      hnt''⟩) (hDomT.symm ▸ hnNotN₀) yf' hyf' y₂ hy₂ hnyf' hnt''
    exact fun k hk => hSub2 (hSub1 hk)

end TopologyByExample.Forcing
