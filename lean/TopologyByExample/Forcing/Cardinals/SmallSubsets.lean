/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneUnions
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.Hessenberg
public import TopologyByExample.Forcing.Cardinals.PartialFunctions
public import TopologyByExample.Forcing.Cardinals.Powerset
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.Cardinals.CountableUnions
import TopologyByExample.Forcing.Cardinals.FiniteSequences
import TopologyByExample.Forcing.Cardinals.FunctionsGCH
import TopologyByExample.Forcing.Cardinals.Regular
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Definability.PureBridges
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The number of small subsets and of functions

* `hasInjectionIn_of_definable`: a definable relation in which each `x` has a value, and each
value determines `x`, gives an injection. * `exists_surjection_apply_empty`: a surjection with a
prescribed value at `∅`. * `hasInjectionIn_finPartialFunsIn`: there are at most `κ` finite partial
functions between sets of size at most `κ`. * `card_insert_self_inj`: one more member does not
increase the size of an infinite set. * `hasInjectionIn_cntSubsetsIn_funsIn`: there are at most `κ
^ ω` countable subsets of a set of size at most `κ`. * `hasInjectionIn_funsIn_of_domain_inj`: the
functions from `a` inject into the functions from `b` if `a` injects into `b`. *
`hasInjectionIn_aleph2_of_small_subsets_of_gch` and `hasInjectionIn_funsIn_aleph2_aleph2_of_gch`:
sets of small subsets, and of functions, under `GCH`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}

/-- A definable relation in which each member of `X` has a value in `Y`, and each value determines
the member of `X`, gives an injection. -/
theorem hasInjectionIn_of_definable {X Y : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hX : X ∈ M) (hY : Y ∈ M) (hP : Definable2 M P) (h : ∀ x ∈ X, ∃ y ∈ Y, P x y)
    (hi : ∀ x ∈ X, ∀ x' ∈ X, ∀ y ∈ Y, P x y → P x' y → x = x') : HasInjectionIn M X Y := by
  obtain ⟨f, hf, hff, hfP⟩ := exists_selector_of_definable hX hY hP h
  refine ⟨f, hf, hff, fun x hx x' hx' y hy h1 h2 ↦ hi x hx x' hx' y hy ?_ ?_⟩
  · exact apply_eq_of_mem (isFunction_of_isFunc hff) h1 ▸ hfP x hx
  · exact apply_eq_of_mem (isFunction_of_isFunc hff) h2 ▸ hfP x' hx'

/-- Functions with the same domain and the same values are equal. -/
theorem eq_of_apply_eq {a c c' f g : ZFSet.{u}} (hf : ZFSet.IsFunc a c f)
    (hg : ZFSet.IsFunc a c' g) (h : ∀ x ∈ a, apply f x = apply g x) : f = g := by
  have key {c c' f g : ZFSet.{u}} (hf : ZFSet.IsFunc a c f) (hg : ZFSet.IsFunc a c' g)
      (h : ∀ x ∈ a, apply f x = apply g x) : f ⊆ g := fun z hz ↦ by
    obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    rw [← apply_eq_of_mem (isFunction_of_isFunc hf) hz, h x hx]
    exact pair_apply_mem (isFunction_of_isFunc hg) (dom_eq_of_isFunc hg ▸ hx)
  exact subset_antisymm (key hf hg h) (key hg hf fun x hx ↦ (h x hx).symm)

/-- A nonempty set which injects into `W` is the image of `W` under a map with a prescribed value at
`∅`. -/
theorem exists_surjection_apply_empty {W T t₀ : ZFSet.{u}} (hW : W ∈ M) (h0 : ∅ ∈ W) (hT : T ∈ M)
    (ht : t₀ ∈ T) (hTW : HasInjectionIn M T W) :
    ∃ e ∈ M, IsSurjection W T e ∧ apply e ∅ = t₀ := by
  obtain ⟨d, hd, hdf, hds⟩ := hasSurjectionIn_of_hasInjectionIn hT hW ht hTW
  have hdi := isFunction_of_isFunc hdf
  have h0M := empty_mem M
  have htM := trans hT ht
  obtain ⟨ξ₁, hξ₁, h1⟩ := hds _ ht
  have hξM := trans hW hξ₁
  have h1' := apply_eq_of_mem hdi h1
  -- exchange the values at `∅` and at `ξ₁`
  obtain ⟨e, he, hef, h⟩ := exists_selector_of_definable (P := fun ξ p ↦ (ξ = ∅ ∧ p = t₀) ∨
    (ξ ≠ ∅ ∧ ξ = ξ₁ ∧ p = apply d ∅) ∨ (ξ ≠ ∅ ∧ ξ ≠ ξ₁ ∧ p = apply d ξ)) hW hT (by zfdef)
    fun ξ hξ ↦ by
      by_cases h : ξ = ∅
      · exact ⟨t₀, ht, .inl ⟨h, rfl⟩⟩
      by_cases h' : ξ = ξ₁
      · exact ⟨_, apply_mem_codomain hdf h0, .inr (.inl ⟨h, h', rfl⟩)⟩
      · exact ⟨_, apply_mem_codomain hdf hξ, .inr (.inr ⟨h, h', rfl⟩)⟩
  have he0 : apply e ∅ = t₀ := (h ∅ h0).elim (·.2) fun h ↦ (h.elim (·.1) (·.1) rfl).elim
  have hv {ξ : ZFSet.{u}} (hξ : ξ ∈ W) : ZFSet.pair ξ (apply e ξ) ∈ e :=
    pair_apply_mem (isFunction_of_isFunc hef) ((dom_eq_of_isFunc hef).symm ▸ hξ)
  refine ⟨e, he, ⟨hef, fun p hp ↦ ?_⟩, he0⟩
  obtain ⟨ξ, hξ, hp'⟩ := hds p hp
  obtain rfl := apply_eq_of_mem hdi hp'
  by_cases h2 : ξ = ξ₁
  · exact ⟨∅, h0, by rw [h2, h1', ← he0]; exact hv h0⟩
  by_cases h3 : ξ = ∅
  · have h4 := ((h ξ₁ hξ₁).resolve_left fun h ↦ h2 (h3.trans h.1.symm)).resolve_right
      fun h ↦ h.2.1 rfl
    exact ⟨ξ₁, hξ₁, by rw [h3, ← h4.2.2]; exact hv hξ₁⟩
  · have h4 := ((h ξ hξ).resolve_left fun h ↦ h3 h.1).resolve_left fun h ↦ h2 h.2.1
    exact ⟨ξ, hξ, by rw [← h4.2.2]; exact hv hξ⟩

/-- There are at most `κ` finite partial functions between sets of size at most `κ`. -/
theorem hasInjectionIn_finPartialFunsIn {A B : ZFSet.{u}} (hA : A ∈ M) (hB : B ∈ M) (hκ : κ ∈ M)
    (hκc : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ) (hAκ : HasInjectionIn M A κ)
    (hBκ : HasInjectionIn M B κ) : HasInjectionIn M (finPartialFunsIn M A B) κ := by
  have hAB := prod_mem hA hB
  have hP := finPartialFunsIn_mem hA hB
  have hF := finSeqs_mem_of_mem hAB
  refine hasInjectionIn_trans hP hF hκ (hasInjectionIn_of_definable (P := fun p s ↦ ran s = p) hP hF
    (by zfdef) (fun p hp ↦ ?_) fun p _ q _ s _ h h' ↦ h.symm.trans h') (hasInjectionIn_trans hF
      (finSeqs_mem_of_mem hκ) hκ (hasInjectionIn_finSeqs_map hAB hκ
        (hasInjectionIn_prod_of_bounds hκ hκc hωκ hA hB hAκ hBκ))
      (hasInjectionIn_finSeqs_card hκ hκc hωκ (finSeqs_mem_of_mem hκ)))
  obtain ⟨-, hps, hpf, k, f, -, hfI, hfS⟩ := (mem_finPartialFunsIn hA hB).mp hp
  -- list the domain, and compose the list with `x ↦ (x, p x)`
  have he : ZFSet.IsFunc (dom p) (ZFSet.prod A B) (ZFSet.pairSep (fun x z ↦ z ∈ p ∧ ∃ y,
      z = ZFSet.pair x y) (dom p) (ZFSet.prod A B)) := by
    refine ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp hx
      refine ⟨_, ZFSet.mem_pairSep.mpr ⟨x, hx, _, hps hy, rfl, hy, y, rfl⟩, fun z hz ↦ ?_⟩
      obtain ⟨a, -, b, -, he, hb, y', rfl⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [hpf.2 _ _ _ hb hy]
  refine ⟨_, mem_finSeqs.mpr ⟨zfNat k, zfNat_mem_omega k, isFunc_compFunc hfI.1 he⟩, ?_⟩
  ext z
  rw [mem_ran]
  constructor
  · rintro ⟨i, hi⟩
    obtain ⟨-, -, x, -, -, h⟩ := pair_mem_compFunc.mp hi
    obtain ⟨a, -, b, -, he, h, -⟩ := ZFSet.mem_pairSep.mp h
    exact (ZFSet.pair_inj.mp he).2 ▸ h
  · intro hz
    obtain ⟨x, y, rfl⟩ := hpf.1 z hz
    have hx : x ∈ dom p := mem_dom.mpr ⟨y, hz⟩
    obtain ⟨i, hi, hix⟩ := hfS.2 x hx
    exact ⟨i, pair_mem_compFunc.mpr ⟨hi, hps hz, x, hx, hix, ZFSet.mem_pairSep.mpr ⟨x, hx, _,
      hps hz, rfl, hz, y, rfl⟩⟩⟩

/-- If `κ` contains the natural numbers, then `κ ∪ {κ}` injects into `κ`. -/
theorem card_insert_self_inj {κ : ZFSet.{u}} (hκM : κ ∈ M) (hWκ : ZFSet.omega ⊆ κ) :
    HasInjectionIn M (insert κ κ) κ := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hne {x : ZFSet.{u}} (hx : x ∈ κ) : x ≠ κ := fun h ↦ ZFSet.mem_irrefl κ (h ▸ hx)
  have h0 (x : ZFSet.{u}) : insert x x ≠ ∅ := fun h ↦
    ZFSet.notMem_empty x (h ▸ ZFSet.mem_insert x x)
  refine hasInjectionIn_of_definable (P := fun x y ↦ (x = κ ∧ y = ∅) ∨
    (x ∈ ZFSet.omega ∧ x ≠ κ ∧ y = insert x x) ∨ (x ∉ ZFSet.omega ∧ x ≠ κ ∧ y = x))
    (insert_mem hκM hκM) hκM (by zfdef) (fun x hx ↦ ?_) fun x _ x' _ y _ h h' ↦ ?_
  · by_cases h : x = κ
    · exact ⟨∅, hWκ ZFSet.omega_zero, .inl ⟨h, rfl⟩⟩
    · have hxκ := (ZFSet.mem_insert_iff.mp hx).resolve_left h
      by_cases h' : x ∈ ZFSet.omega
      · exact ⟨_, hWκ (ZFSet.omega_succ h'), .inr (.inl ⟨h', h, rfl⟩)⟩
      · exact ⟨x, hxκ, .inr (.inr ⟨h', h, rfl⟩)⟩
  · rcases h with ⟨rfl, rfl⟩ | ⟨h1, h2, rfl⟩ | ⟨h1, h2, rfl⟩ <;>
      rcases h' with ⟨rfl, h'⟩ | ⟨h1', h2', h'⟩ | ⟨h1', h2', h'⟩
    · rfl
    · exact (h0 _ h'.symm).elim
    · exact (h1' (h' ▸ ZFSet.omega_zero)).elim
    · exact (h0 _ h').elim
    · rcases ZFSet.mem_insert_iff.mp (h' ▸ ZFSet.mem_insert x x) with h | h
      · exact h
      rcases ZFSet.mem_insert_iff.mp (h'.symm ▸ ZFSet.mem_insert x' x') with h3 | h3
      · exact h3.symm
      · exact (ZFSet.mem_asymm h h3).elim
    · exact (h1' (h' ▸ ZFSet.omega_succ h1)).elim
    · exact (h1 (h' ▸ ZFSet.omega_zero)).elim
    · exact (h1 (h' ▸ ZFSet.omega_succ h1')).elim
    · exact h'

/-- There are at most `κ ^ ω` countable subsets of a set of size at most `κ`. -/
theorem hasInjectionIn_cntSubsetsIn_funsIn (hκ : κ ∈ M) (hωκ : ZFSet.omega ⊆ κ) {P : ZFSet.{u}}
    (hP : P ∈ M) (hPκ : HasInjectionIn M P κ) :
    HasInjectionIn M (cntSubsetsIn M P) (funsIn M ZFSet.omega κ) := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hC := cntSubsetsIn_mem hP
  have hP' := insert_mem hP hP
  have hF := funsIn_mem hW hP'
  have hP1 : HasInjectionIn M (insert P P) κ := by
    obtain ⟨e, he, hef, hei⟩ := hPκ
    refine hasInjectionIn_trans hP' (insert_mem hκ hκ) hκ (hasInjectionIn_of_definable
      (P := fun x y ↦ (x = P ∧ y = κ) ∨ (x ∈ P ∧ y = apply e x)) hP' (insert_mem hκ hκ) (by zfdef)
      (fun x hx ↦ ?_) fun x _ x' _ y _ h h' ↦ ?_) (card_insert_self_inj hκ hωκ)
    · rcases ZFSet.mem_insert_iff.mp hx with h | h
      · exact ⟨κ, ZFSet.mem_insert _ _, .inl ⟨h, rfl⟩⟩
      · exact ⟨_, ZFSet.mem_insert_of_mem _ (apply_mem_codomain hef h), .inr ⟨h, rfl⟩⟩
    · have hno {x : ZFSet.{u}} (h : x ∈ P) (h' : κ = apply e x) : False := by
        have h2 := apply_mem_codomain hef h
        exact ZFSet.mem_irrefl κ (by rwa [← h'] at h2)
      rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rcases h' with ⟨h3, h4⟩ | ⟨h3, h4⟩
      · exact h1.trans h3.symm
      · exact (hno h3 (h2.symm.trans h4)).elim
      · exact (hno h1 (h4.symm.trans h2)).elim
      · exact IsInjection.apply_inj ⟨hef, hei⟩ h1 h3 (h2.symm.trans h4)
  -- a countable set `A` is given by a sequence with the range `A ∪ {P}`
  refine hasInjectionIn_trans hC hF (funsIn_mem hW hκ) (hasInjectionIn_of_definable
    (P := fun A f ↦ ran f = insert P A) hC hF (by zfdef) (fun A hA ↦ ?_)
      fun A hA B hB f _ h h' ↦ ?_) (hasInjectionIn_funsIn_of_codomain hW hP' hκ hP1)
  · obtain ⟨hAM, hAP, hAc⟩ := (mem_cntSubsetsIn hP).mp hA
    exact exists_funsIn_ran_eq_of_isCountableIn (insert_mem hP hAM) hP'
      (fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ ZFSet.mem_insert _ _) fun h ↦
        ZFSet.mem_insert_of_mem _ (hAP h)) (isCountableIn_insert hP hAM hAc) (ZFSet.mem_insert _ _)
  · have hn {A : ZFSet.{u}} (hA : A ∈ cntSubsetsIn M P) : P ∉ A := fun h ↦
      ZFSet.mem_irrefl _ (((mem_cntSubsetsIn hP).mp hA).2.1 h)
    have he := h.symm.trans h'
    ext x
    constructor <;> intro hx
    · exact (ZFSet.mem_insert_iff.mp (he ▸ ZFSet.mem_insert_of_mem P hx)).resolve_left
        fun (e : x = P) ↦ hn hA (e ▸ hx)
    · exact (ZFSet.mem_insert_iff.mp (he.symm ▸ ZFSet.mem_insert_of_mem P hx)).resolve_left
        fun (e : x = P) ↦ hn hB (e ▸ hx)

/-- There are at most `κ` countable subsets of a set of size at most `κ` if `κ ^ ω = κ`. -/
theorem hasInjectionIn_cntSubsetsIn (hκ : κ ∈ M) (hωκ : ZFSet.omega ⊆ κ)
    (hκω : HasInjectionIn M (funsIn M ZFSet.omega κ) κ) {P : ZFSet.{u}} (hP : P ∈ M)
    (hPκ : HasInjectionIn M P κ) : HasInjectionIn M (cntSubsetsIn M P) κ :=
  hasInjectionIn_trans (cntSubsetsIn_mem hP) (funsIn_mem omega_mem hκ) hκ
    (hasInjectionIn_cntSubsetsIn_funsIn hκ hωκ hP hPκ) hκω

/-- If `a` injects into `b`, then the functions from `a` inject into the functions from `b`. -/
theorem hasInjectionIn_funsIn_of_domain_inj {a b c : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hc : c ∈ M) (h0 : ∅ ∈ c) (hinj : HasInjectionIn M a b) :
    HasInjectionIn M (funsIn M a c) (funsIn M b c) := by
  obtain ⟨e, he, hef, hei⟩ := hinj
  have hen := isFunction_of_isFunc hef
  have h0M := empty_mem M
  refine hasInjectionIn_of_definable (P := fun f g ↦ ∀ x ∈ a, apply g (apply e x) = apply f x)
    (funsIn_mem ha hc) (funsIn_mem hb hc) (by zfdef) (fun f hf ↦ ?_) fun f hf g hg k _ h h' ↦ ?_
  · obtain ⟨hfM, hff⟩ := (mem_funsIn ha hc).mp hf
    obtain ⟨g, hg, hgf, h⟩ := exists_selector_of_definable hb hc (P := fun y z ↦
      ∀ x ∈ a, apply e x = y → z = apply f x) (by zfdef) fun y _ ↦ by
        by_cases h : ∃ x ∈ a, apply e x = y
        · obtain ⟨x, hx, rfl⟩ := h
          refine ⟨_, apply_mem_codomain hff hx, fun x' hx' he' ↦ ?_⟩
          rw [hei x hx x' hx' _ (apply_mem_codomain hef hx)
            (pair_apply_mem hen (dom_eq_of_isFunc hef ▸ hx))
            (he' ▸ pair_apply_mem hen (dom_eq_of_isFunc hef ▸ hx'))]
        · exact ⟨∅, h0, fun x hx he' ↦ (h ⟨x, hx, he'⟩).elim⟩
    exact ⟨g, (mem_funsIn hb hc).mpr ⟨hg, hgf⟩, fun x hx ↦
      h _ (apply_mem_codomain hef hx) x hx rfl⟩
  · have hff := ((mem_funsIn ha hc).mp hf).2
    have hgf := ((mem_funsIn ha hc).mp hg).2
    exact eq_of_apply_eq hff hgf fun x hx ↦ (h x hx).symm.trans (h' x hx)

/-- Under `GCH`, a set of subsets of `X` which all have size at most `ℵ₁` has size at most `ℵ₂`, if
`X` has size at most `ℵ₂`. -/
theorem hasInjectionIn_aleph2_of_small_subsets_of_gch {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {S X : ZFSet.{u}} (hSM : S ∈ M) (hXM : X ∈ M)
    (hX2 : HasInjectionIn M X (aleph2In M))
    (hSub : S ⊆ TransitiveModel.powersetIn M X)
    (hSmall : ∀ A ∈ S, HasInjectionIn M A (aleph1In M)) :
    HasInjectionIn M S (aleph2In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW2 : ZFSet.omega.{u} ∈ aleph2In M :=
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
      (mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega)
  have h2Reg : IsRegularCardinalIn M (aleph2In M) :=
    (isRegularCardinalIn_cardSuccIn h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)).1
  obtain ⟨e, heM, heInj⟩ := hX2
  -- Build the family `F_pow : β ↦ powersetIn M β` for `β ∈ ω₂`, whose union `U` has size `≤ ℵ₂`.
  have hPowDef : Definable2 M (fun β P => P = TransitiveModel.powersetIn M β) := by
    refine (DefinablePred.all ((PureDelta0.mem 0 2).toDefinablePred.iff
      (PureDelta0.subset 0 1).toDefinablePred)).of_iff fun ρ hρ => ?_
    simp only [envCons_zero, envCons_succ]
    constructor
    · intro hAll; ext A; rw [TransitiveModel.mem_powersetIn (hρ 0)]
      exact ⟨fun hA => ⟨hTrans (hρ 1) hA, (hAll A (hTrans (hρ 1) hA)).mp hA⟩,
        fun ⟨hAM, hASub⟩ => (hAll A hAM).mpr hASub⟩
    · intro hEq A hAM; rw [hEq, TransitiveModel.mem_powersetIn (hρ 0), and_iff_right hAM]
  obtain ⟨SPow, hSPowM, hSPowMem⟩ := TransitiveModel.replacement_of_definable hPowDef h2M
    fun β hβ => ⟨TransitiveModel.powersetIn M β,
      ⟨TransitiveModel.powersetIn_mem (hTrans h2M hβ), rfl⟩, fun _ ⟨_, h⟩ => h⟩
  let FPow := ZFSet.sep (fun pr => ∃ β ∈ aleph2In M, ∃ P ∈ SPow,
    pr = ZFSet.pair β P ∧ P = TransitiveModel.powersetIn M β) (ZFSet.prod (aleph2In M) SPow)
  have hFPowM : FPow ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans h2M (DefinablePred.bex_const hTrans hSPowM
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hPowDef.reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem h2M hSPowM)
  have hFPowFunc : ZFSet.IsFunc (aleph2In M) SPow FPow := by
    refine ⟨ZFSet.sep_subset, fun β hβ => ?_⟩
    have hPM := TransitiveModel.powersetIn_mem (hTrans h2M hβ)
    have hPS : TransitiveModel.powersetIn M β ∈ SPow := (hSPowMem _).mpr ⟨hPM, β, hβ, rfl⟩
    refine ⟨TransitiveModel.powersetIn M β, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hPS⟩, β, hβ, _, hPS, rfl, rfl⟩, fun P' hP' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, hP'Eq⟩ := ZFSet.mem_sep.mp hP'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hP'Eq
  let U := ZFSet.sUnion (ran FPow)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hFPowM)
  have hUInj2 : HasInjectionIn M U (aleph2In M) := by
    refine hasInjectionIn_sUnion_of_indexed_card h2M isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2) h2M (hasInjectionIn_refl h2M) hFPowM
      (isFunction_of_isFunc hFPowFunc) (dom_eq_of_isFunc hFPowFunc) fun β hβ => ?_
    have hApp : apply FPow β = TransitiveModel.powersetIn M β := apply_eq_of_mem
      (isFunction_of_isFunc hFPowFunc) (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, (hSPowMem _).mpr
          ⟨TransitiveModel.powersetIn_mem (hTrans h2M hβ), β, hβ, rfl⟩⟩,
          β, hβ, _, (hSPowMem _).mpr ⟨TransitiveModel.powersetIn_mem (hTrans h2M hβ), β, hβ, rfl⟩,
          rfl, rfl⟩)
    rw [hApp]
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hTrans h2M hβ))
      (TransitiveModel.powersetIn_mem h1M) h2M
      (hasInjectionIn_powersetIn_of_hasInjectionIn (hTrans h2M hβ) h1M
        (hasInjectionIn_of_mem_cardSuccIn h1M hβ))
      (hGCH (aleph1In M) h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  -- Map `A ∈ S` injectively into `U` via `A ↦ e[A]`.
  let Φ := ZFSet.sep (fun pr => ∃ A ∈ S, ∃ B ∈ U, pr = ZFSet.pair A B ∧
    (∀ y ∈ B, ∃ x ∈ A, ZFSet.pair x y ∈ e) ∧ ∀ x ∈ A, ∀ y ∈ aleph2In M, ZFSet.pair x y ∈ e → y ∈ B)
    (ZFSet.prod S U)
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=S, 2=U, 3=e, 4=ω₂`
        ∃ A ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair A B ∧
          (∀ y ∈ B, ∃ x ∈ A, ZFSet.pair x y ∈ ρ 3) ∧
          ∀ x ∈ A, ∀ y ∈ ρ 4, ZFSet.pair x y ∈ ρ 3 → y ∈ B) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 7))).and
          (PureDelta0.ball 1 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 7).imp
            (PureDelta0.mem 0 2)))))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 (M := M)
      [S, U, e, aleph2In M] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hSM hUM)
  have hSInjU : HasInjectionIn M S U := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun A hAS => ?_⟩, fun A₁ hA₁ A₂ hA₂ B _ h1 h2 => ?_⟩
    · have hAX := (TransitiveModel.mem_powersetIn hXM).mp (hSub hAS)
      let B := ran (restrict e A)
      have hBM : B ∈ M := ran_mem (restrict_mem heM hAX.1)
      have hBMem : ∀ y, y ∈ B ↔ ∃ x ∈ A, ZFSet.pair x y ∈ e := fun y => by
        simp only [B, mem_ran, mem_restrict]
        exact ⟨fun ⟨x, hxe, x', hx'A, y', hEq⟩ =>
            let ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; ⟨x, hx'A, hxe⟩,
          fun ⟨x, hxA, hxe⟩ => ⟨x, hxe, x, hxA, y, rfl⟩⟩
      have hBSub2 : B ⊆ aleph2In M := fun y hy =>
        let ⟨_, _, hxe⟩ := (hBMem y).mp hy; (ZFSet.pair_mem_prod.mp (heInj.1.1 hxe)).2
      have hBInj1 : HasInjectionIn M B (aleph1In M) := by
        refine hasInjectionIn_trans hBM hAX.1 h1M (hasInjectionIn_of_hasSurjectionIn hBM hAX.1
          ⟨restrict e A, restrict_mem heM hAX.1, ⟨fun z hz => by
              obtain ⟨hze, x, hxA, y, rfl⟩ := mem_restrict.mp hz
              exact ZFSet.pair_mem_prod.mpr ⟨hxA, (hBMem y).mpr ⟨x, hxA, hze⟩⟩,
            fun x hxA => let ⟨y, hxy, hu⟩ := heInj.1.2 x (hAX.2 hxA)
              ⟨y, pair_mem_restrict.mpr ⟨hxy, hxA⟩, fun y' hy' => hu y' (mem_restrict.mp hy').1⟩⟩,
            fun y hy => let ⟨x, hxA, hxe⟩ := (hBMem y).mp hy
              ⟨x, hxA, pair_mem_restrict.mpr ⟨hxe, hxA⟩⟩⟩) (hSmall A hAS)
      obtain ⟨β, hβ2, hβBnd⟩ := exists_bound_lt_of_regular h2M h2Reg hW2 hBM hBSub2
        ⟨aleph1In M, aleph1In_mem_aleph2In, hBInj1⟩
      have hBU : B ∈ U := ZFSet.mem_sUnion.mpr ⟨TransitiveModel.powersetIn M β,
        mem_ran.mpr ⟨β, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hβ2, (hSPowMem _).mpr ⟨TransitiveModel.powersetIn_mem (hTrans h2M hβ2), β, hβ2, rfl⟩⟩,
          β, hβ2, _, (hSPowMem _).mpr
            ⟨TransitiveModel.powersetIn_mem (hTrans h2M hβ2), β, hβ2, rfl⟩,
          rfl, rfl⟩⟩,
        (TransitiveModel.mem_powersetIn (hTrans h2M hβ2)).mpr ⟨hBM, hβBnd⟩⟩
      refine ⟨B, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hAS, hBU⟩, A, hAS, B, hBU, rfl,
        fun y hy => (hBMem y).mp hy, fun x hxA y _ hxy => (hBMem y).mpr ⟨x, hxA, hxy⟩⟩,
        fun B' hB' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hB'1, hB'2⟩ := ZFSet.mem_sep.mp hB'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      ext y; rw [hBMem y]
      exact ⟨hB'1 y, fun ⟨x, hxA, hxy⟩ =>
        hB'2 x hxA y (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2 hxy⟩
    · obtain ⟨_, _, _, _, _, hEq1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨_, _, _, _, _, hEq2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      have hX1 := ((TransitiveModel.mem_powersetIn hXM).mp (hSub hA₁)).2
      have hX2' := ((TransitiveModel.mem_powersetIn hXM).mp (hSub hA₂)).2
      ext x; constructor
      · intro hx1
        obtain ⟨y, hxy, _⟩ := heInj.1.2 x (hX1 hx1)
        have hy2 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2
        obtain ⟨x', hx'2, hx'y⟩ := h2a y (h1b x hx1 y hy2 hxy)
        exact (heInj.2 x (hX1 hx1) x' (hX2' hx'2) y hy2 hxy hx'y) ▸ hx'2
      · intro hx2
        obtain ⟨y, hxy, _⟩ := heInj.1.2 x (hX2' hx2)
        have hy2 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2
        obtain ⟨x', hx'1, hx'y⟩ := h1a y (h2b x hx2 y hy2 hxy)
        exact (heInj.2 x (hX2' hx2) x' (hX1 hx'1) y hy2 hxy hx'y) ▸ hx'1
  exact hasInjectionIn_trans hSM hUM h2M hSInjU hUInj2

/-- Under `GCH`, `|funsIn M ω₂ ω₂| ≤ ℵ₃`. -/
theorem hasInjectionIn_funsIn_aleph2_aleph2_of_gch {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph2In M) (aleph2In M)) (aleph3In M) := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have h3M : aleph3In M ∈ M := aleph3In_mem
  have hProdM := TransitiveModel.prod_mem h2M h2M
  exact hasInjectionIn_trans (TransitiveModel.funsIn_mem h2M h2M)
    (TransitiveModel.powersetIn_mem hProdM) h3M
    (hasInjectionIn_of_subset (TransitiveModel.funsIn_mem h2M h2M) fun f hf =>
      let ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn h2M h2M).mp hf
      (TransitiveModel.mem_powersetIn hProdM).mpr ⟨hfM, hfFunc.1⟩)
    (hasInjectionIn_trans (TransitiveModel.powersetIn_mem hProdM)
      (TransitiveModel.powersetIn_mem h2M) h3M
      (hasInjectionIn_powersetIn_of_hasInjectionIn hProdM h2M
        (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2)))
      (hGCH (aleph2In M) h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2)))

end TopologyByExample.Forcing
