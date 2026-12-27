/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PartialFunctions
public import TopologyByExample.Forcing.Cardinals.Powerset
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Cardinals.CountableUnions
import TopologyByExample.Forcing.Cardinals.FiniteSequences
import TopologyByExample.Forcing.Cardinals.FunctionsGCH
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The number of small subsets and of functions

* `hasInjectionIn_of_definable`: a definable relation in which each `x` has a value, and each value
  determines `x`, gives an injection.
* `exists_surjection_apply_empty`: a surjection with a prescribed value at `∅`.
* `hasInjectionIn_finPartialFunsIn`: there are at most `κ` finite partial functions between sets of
  size at most `κ`.
* `b3_card_insert_self_inj`: one more member does not increase the size of an infinite set.
* `hasInjectionIn_cntSubsetsIn_funsIn`: there are at most `κ ^ ω` countable subsets of a set of size
  at most `κ`.
* `hasInjectionIn_funsIn_of_domain_inj`: the functions from `a` inject into the functions from `b`
  if `a` injects into `b`.
* `b3_ch_omega_funs_inj_aleph1` and `b3_hasInjectionIn_funsIn_omega_aleph1_of_ch`: under `CH` there
  are at most `ℵ₁` sequences of natural numbers, and at most `ℵ₁` sequences of countable ordinals.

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
theorem b3_card_insert_self_inj {κ : ZFSet.{u}} (hκM : κ ∈ M) (hWκ : ZFSet.omega ⊆ κ) :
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
      (fun x hx ↦ ?_) fun x _ x' _ y _ h h' ↦ ?_) (b3_card_insert_self_inj hκ hωκ)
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

/-- Under `CH` there are at most `ℵ₁` functions from `ω` to `ω`. -/
theorem b3_ch_omega_funs_inj_aleph1 (hCH : CHIn M) :
    HasInjectionIn M (funsIn M ZFSet.omega ZFSet.omega) (aleph1In M) := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hωω := prod_mem hω hω
  have hF := funsIn_mem hω hω
  exact hasInjectionIn_trans hF (powersetIn_mem hωω) aleph1In_mem
    (hasInjectionIn_of_subset hF fun f hf ↦ (mem_powersetIn hωω).mpr
      ⟨((mem_funsIn hω hω).mp hf).1, ((mem_funsIn hω hω).mp hf).2.1⟩)
    (hasInjectionIn_trans (powersetIn_mem hωω) (powersetIn_mem hω) aleph1In_mem
      (hasInjectionIn_powersetIn_of_hasInjectionIn hωω hω hasInjectionIn_omega_prod_omega) hCH)

/-- Under `CH` there are at most `ℵ₁` functions from `ω` to `ω₁`: such a function is bounded, and
is given by its bound and by a function from `ω` to `ω`. -/
theorem b3_hasInjectionIn_funsIn_omega_aleph1_of_ch (hCH : CHIn M) :
    HasInjectionIn M (funsIn M ZFSet.omega (aleph1In M)) (aleph1In M) := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 := aleph1In_mem (M := M)
  have hF := funsIn_mem hω h1
  have hW := funsIn_mem hω hω
  have hP := powersetIn_mem (prod_mem h1 hω)
  -- the member `e δ` of the family is an injection from `δ` to `ω`
  obtain ⟨e, he, hef, hei⟩ := exists_selector_of_definable (P := fun δ f ↦
    IsInjection δ ZFSet.omega f) h1 hP
    (((PureDelta0.isInjection 0 2 1).toDefinable2 [ZFSet.omega] (by simpa using hω)).of_iff
      fun _ _ ↦ Iff.rfl) fun δ hδ ↦ by
      obtain ⟨f, hf, hfi⟩ := isCountableIn_of_mem_aleph1In hδ
      refine ⟨f, (mem_powersetIn (prod_mem h1 hω)).mpr ⟨hf, fun z hz ↦ ?_⟩, hfi⟩
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfi.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hδ ha, hb⟩
  refine hasInjectionIn_trans hF (prod_mem h1 hW) h1 (hasInjectionIn_of_definable
    (P := fun f z ↦ ∃ δ ∈ aleph1In M, ∃ h ∈ funsIn M ZFSet.omega ZFSet.omega, z = ZFSet.pair δ h ∧
      ∀ n ∈ ZFSet.omega, apply f n ∈ δ ∧ apply h n = apply (apply e δ) (apply f n))
    hF (prod_mem h1 hW) (by zfdef) (fun f hf ↦ ?_) fun f hf g hg z _ h h' ↦ ?_)
    (hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In omega_subset_aleph1In h1 hW
      (hasInjectionIn_refl h1) (b3_ch_omega_funs_inj_aleph1 hCH))
  · obtain ⟨hfM, hff⟩ := (mem_funsIn hω h1).mp hf
    obtain ⟨δ, hδ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hfM)
      (fun y hy ↦ (mem_ran.mp hy).elim fun _ h ↦ (ZFSet.pair_mem_prod.mp (hff.1 h)).2)
      (hasInjectionIn_ran_of_func hω hfM hff)
    have hδM := trans h1 hδ
    have hn {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : apply f n ∈ δ :=
      hb _ (mem_ran.mpr ⟨n, pair_apply_mem (isFunction_of_isFunc hff)
        ((dom_eq_of_isFunc hff).symm ▸ hn)⟩)
    obtain ⟨h, hh, hhf, hhe⟩ := exists_selector_of_definable (P := fun n y ↦
      y = apply (apply e δ) (apply f n)) hω hω (by zfdef) fun n h ↦
        ⟨_, apply_mem_codomain (hei δ hδ).1 (hn h), rfl⟩
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hδ, (mem_funsIn hω hω).mpr ⟨hh, hhf⟩⟩, δ, hδ, h,
      (mem_funsIn hω hω).mpr ⟨hh, hhf⟩, rfl, fun n h' ↦ ⟨hn h', hhe n h'⟩⟩
  · obtain ⟨δ, hδ, k, -, rfl, hk⟩ := h
    obtain ⟨δ', -, k', -, h2, hk'⟩ := h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    have hi := hei δ hδ
    refine eq_of_apply_eq ((mem_funsIn hω h1).mp hf).2 ((mem_funsIn hω h1).mp hg).2 fun n hn ↦
      hi.apply_inj (hk n hn).1 (hk' n hn).1 ((hk n hn).2.symm.trans (hk' n hn).2)

end TopologyByExample.Forcing
