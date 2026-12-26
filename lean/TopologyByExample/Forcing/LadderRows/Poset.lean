/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
public import TopologyByExample.Forcing.LadderRows.Extend

/-!
# The forcing poset uniformising a ladder system

The poset is given by one formula from a parameter coding `ω₁` of the ground model, the set of
indices and the ladders. In a model with a larger `ω₁` it is trivial, so that it can be used at all
stages of an iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel TreePoset

/-- The parameter of the poset. -/
def param (w E L : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair w (ZFSet.pair E L)

variable (V : Set ZFSet.{u}) [TransitiveModel V] (x : ZFSet.{u})
variable {E L p q r f y k β Φ : ZFSet.{u}}

/-- The defining property of the conditions. -/
def Cond (p : ZFSet.{u}) : Prop :=
  p = ∅ ∨ x ∈ V ∧ (∃ E L, x = param (aleph1In V) E L ∧ Good (aleph1In V) E L p) ∧ IsCountableIn V p

/-- A set containing all triples which may occur in a condition. -/
def cells : ZFSet.{u} :=
  ZFSet.prod (powersetIn V (ZFSet.prod (ZFSet.prod (aleph1In V) ZFSet.omega) ZFSet.omega))
    (ZFSet.prod (aleph1In V) ZFSet.omega)

/-- The set of conditions. -/
def conds : ZFSet.{u} := ZFSet.sep (Cond V x) (powersetIn V (cells V))

variable {V x}

/-- The first component of a pair in the model is in the model. -/
theorem fst_mem_of_pair_mem {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ V) : a ∈ V :=
  trans (trans h (by simp [ZFSet.pair] : ({a} : ZFSet.{u}) ∈ ZFSet.pair a b))
    (ZFSet.mem_singleton.mpr rfl)

/-- The second component of a pair in the model is in the model. -/
theorem snd_mem_of_pair_mem {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ V) : b ∈ V :=
  trans (trans h (by simp [ZFSet.pair] : ({a, b} : ZFSet.{u}) ∈ ZFSet.pair a b))
    (ZFSet.mem_pair.mpr (.inr rfl))

/-- A set is countable if its elements are determined by elements of a countable set. -/
theorem countable_of_rel {I B : ZFSet.{u}} (hI : I ∈ V) (hc : IsCountableIn V I) (hB : B ∈ V)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R) (h : ∀ b ∈ B, ∃ i ∈ I, R b i)
    (hu : ∀ b ∈ B, ∀ b' ∈ B, ∀ i ∈ I, R b i → R b' i → b = b') : IsCountableIn V B := by
  obtain ⟨F, hF, hf, hv⟩ := exists_selector_of_definable hB hI hR h
  refine isCountableIn_of_hasInjectionIn hB hI ⟨F, hF, hf, fun b hb b' hb' i hi h₁ h₂ ↦ ?_⟩ hc
  have hFf := isFunction_of_isFunc hf
  exact hu b hb b' hb' i hi (apply_eq_of_mem hFf h₁ ▸ hv b hb) (apply_eq_of_mem hFf h₂ ▸ hv b' hb')

/-- The set of triples is in the model. -/
theorem cells_mem : cells V ∈ V :=
  prod_mem (powersetIn_mem (prod_mem (prod_mem aleph1In_mem omega_mem) omega_mem))
    (prod_mem aleph1In_mem omega_mem)

/-- Conditions are sets of triples of the model. -/
theorem Good.subset_cells {w : ZFSet.{u}} (h : Good (aleph1In V) w L p) (hp : p ∈ V) :
    p ⊆ cells V := fun t ht ↦ by
  obtain ⟨f, c, rfl, hf, y, hy, k, hk, rfl⟩ := h.sub t ht
  refine ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn (prod_mem (prod_mem aleph1In_mem omega_mem)
    omega_mem)).mpr ⟨(fst_mem_of_pair_mem (trans hp ht)), fun z hz ↦ ?_⟩,
      ZFSet.pair_mem_prod.mpr ⟨hy, hk⟩⟩
  obtain ⟨d, hd, n, hn, k, hk, rfl⟩ := hf.sub z hz
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hn⟩, hk⟩

/-- The conditions are the sets of the model with the defining property. -/
theorem mem_conds : p ∈ conds V x ↔ p ∈ V ∧ Cond V x p := by
  rw [conds, ZFSet.mem_sep, mem_powersetIn cells_mem]
  refine ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun ⟨hp, h⟩ ↦ ⟨⟨hp, ?_⟩, h⟩⟩
  rcases h with rfl | ⟨-, ⟨E, L, -, h⟩, -⟩
  exacts [ZFSet.empty_subset _, h.subset_cells hp]

/-- The conditions are defined by one formula in all transitive models. -/
theorem uniform_cond : Uniform.{u} fun V _ ρ ↦ Cond V (ρ 1) (ρ 0) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ v c, ρ 3 = ZFSet.pair v c ∧
      ∃ E L, c = ZFSet.pair E L ∧ v = ρ 1 ∧ ρ 0 = ZFSet.omega ∧ Good (ρ 1) E L (ρ 2)) :=
    .bex_pair 3 (.bex_pair 0 ((PureDelta0.eq 3 5).and (pureDelta0_good 4 5 1 0 6)))
  have hw : Uniform.{u} fun _ _ ρ ↦ ρ 0 = ZFSet.omega := .bounded (PureDelta0.isOmega 0)
  have h' := Uniform.subst (fun _ ↦ aleph1In_mem) uniform_aleph1
    (Uniform.subst (P := fun _ _ ρ ↦ ∃ v c, ρ 3 = ZFSet.pair v c ∧
      ∃ E L, c = ZFSet.pair E L ∧ v = ρ 1 ∧ ρ 0 = ZFSet.omega ∧ Good (ρ 1) E L (ρ 2))
      (fun _ ↦ omega_mem) hw (.bounded h))
  refine ((Uniform.bounded (PureDelta0.isEmpty 0)).or
    (h'.and uniform_countable)).of_iff fun V _ ρ hρ ↦ ?_
  refine or_congr_right ((and_congr_left fun _ ↦ ?_).trans (and_iff_right (hρ 1)).symm)
  constructor
  · rintro ⟨v, c, h, E, L, rfl, rfl, -, hg⟩
    exact ⟨E, L, h, hg⟩
  · rintro ⟨E, L, h, hg⟩
    exact ⟨_, _, h, E, L, rfl, rfl, rfl, hg⟩

/-- Uniform predicates are definable in each model. -/
theorem _root_.TopologyByExample.Forcing.TreePoset.Uniform.definablePred
    {P : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop} (hP : Uniform P) :
    DefinablePred V (fun ρ ↦ P V ρ) := by
  obtain ⟨φ, hφ⟩ := hP
  refine ⟨φ.reindex (2 * ·), fun _ ↦ ∅, fun _ ↦ empty_mem V, fun ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  refine (hφ V ρ hρ).symm.trans ?_
  refine iff_of_eq (congrArg _ (funext fun i ↦ ?_))
  simp [interleave]

/-- The set of conditions is in the model. -/
theorem conds_mem : conds V x ∈ V := by
  by_cases hx : x ∈ V
  · have h : Definable2 V (fun p x ↦ Cond V x p) :=
      (uniform_cond.definablePred (V := V)).of_iff fun _ _ ↦ Iff.rfl
    have h' : Definable1 V (Cond V x) := by zfdef [h]
    exact sep_mem_of_definable h' (powersetIn_mem cells_mem)
  · have he : conds V x = {∅} := ZFSet.ext fun p ↦ by
      rw [mem_conds, ZFSet.mem_singleton]
      exact ⟨fun h ↦ h.2.elim id fun h ↦ (hx h.1).elim, fun h ↦ h ▸ ⟨empty_mem V, .inl rfl⟩⟩
    exact he ▸ singleton_mem (empty_mem V)

/-- The empty set is a condition. -/
theorem empty_mem_conds : ∅ ∈ conds V x := mem_conds.mpr ⟨empty_mem V, .inl rfl⟩

variable (V x) in
/-- The poset uniformising all colourings of the ladder system coded by the parameter. -/
def ladderPoset : ForcingPoset V where
  P := conds V x
  le := ZFSet.pairSep (fun p q ↦ q ⊆ p) (conds V x) (conds V x)
  one := ∅
  P_mem := conds_mem
  le_mem := pairSep_mem ((PureDelta0.subset 1 0).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    conds_mem conds_mem
  one_mem := empty_mem V
  one_mem_P := empty_mem_conds
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun p hp ↦ pair_mem_sep.mpr ⟨hp, hp, fun _ h ↦ h⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨hp, -, h₁⟩ := pair_mem_sep.mp h
    obtain ⟨-, hr, h₂⟩ := pair_mem_sep.mp h'
    exact pair_mem_sep.mpr ⟨hp, hr, fun _ h ↦ h₁ (h₂ h)⟩
  le_one := fun p hp ↦ pair_mem_sep.mpr ⟨hp, empty_mem_conds, ZFSet.empty_subset _⟩

/-- The order of the poset is reverse inclusion. -/
theorem le_iff : (ladderPoset V x).Le p q ↔ p ∈ conds V x ∧ q ∈ conds V x ∧ q ⊆ p := pair_mem_sep

/-- **Uniform definability.** One formula defines the order in every transitive model. -/
theorem uniform_le : Uniform.{u} fun V _ ρ ↦ (ladderPoset V (ρ 2)).Le (ρ 0) (ρ 1) := by
  refine ((uniform_cond.reindex (fun | 0 => 0 | _ => 2)).and
    ((uniform_cond.reindex (fun | 0 => 1 | _ => 2)).and
      (.bounded (PureDelta0.subset 1 0)))).of_iff fun V _ ρ hρ ↦ ?_
  rw [le_iff, mem_conds, mem_conds]
  exact ⟨fun ⟨h₁, h₂, h₃⟩ ↦ ⟨⟨hρ 0, h₁⟩, ⟨hρ 1, h₂⟩, h₃⟩, fun ⟨h₁, h₂, h₃⟩ ↦ ⟨h₁.2, h₂.2, h₃⟩⟩

/-! ### Conditions for a ladder system -/

variable (S : System V E L)

include S

/-- The parameter is in the model. -/
theorem System.param_mem : param (aleph1In V) E L ∈ V :=
  pair_mem aleph1In_mem (pair_mem S.index_mem S.ladder_mem)

/-- The conditions of the poset for a ladder system. -/
theorem System.mem_conds : p ∈ conds V (param (aleph1In V) E L) ↔
    p ∈ V ∧ Good (aleph1In V) E L p ∧ IsCountableIn V p := by
  rw [LadderPoset.mem_conds]
  refine and_congr_right fun hp ↦ ⟨?_, fun ⟨h, hc⟩ ↦ .inr ⟨S.param_mem, ⟨E, L, rfl, h⟩, hc⟩⟩
  rintro (rfl | ⟨-, ⟨E', L', he, h⟩, hc⟩)
  · exact ⟨⟨fun t ht ↦ (ZFSet.notMem_empty _ ht).elim,
      fun _ _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ _ _ ⟨_, _, _, _, h⟩ ↦ (ZFSet.notMem_empty _ h).elim⟩, TreePoset.empty_countable⟩
  · obtain ⟨-, he⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h, hc⟩

/-- The triples of a condition. -/
theorem System.exists_cell (hp : p ∈ conds V (param (aleph1In V) E L)) {t : ZFSet.{u}}
    (ht : t ∈ p) : ∃ f y k, t = cell f y k ∧ f ∈ V ∧ Colour (aleph1In V) f ∧ y ∈ aleph1In V ∧
      k ∈ ZFSet.omega := by
  obtain ⟨hpV, hg, -⟩ := S.mem_conds.mp hp
  obtain ⟨f, c, rfl, hf, y, hy, k, hk, rfl⟩ := hg.sub t ht
  exact ⟨f, y, k, rfl, fst_mem_of_pair_mem (trans hpV ht), hf, hy, hk⟩

/-- The functions of a condition are defined below one countable ordinal. -/
theorem System.exists_height (hp : p ∈ conds V (param (aleph1In V) E L)) :
    ∃ β ∈ aleph1In V, ∀ f y k, cell f y k ∈ p → y ∈ β := by
  obtain ⟨hpV, hg, hc⟩ := S.mem_conds.mp hp
  have hR : Definable2 V fun t y ↦ ∃ f ∈ V, ∃ k ∈ V, t = cell f y k := by
    unfold cell; zfdef
  obtain ⟨β, hβ, h⟩ := exists_countable_bound hpV hc hR fun t ht ↦ by
    obtain ⟨f, y, k, rfl, hf, -, hy, hk⟩ := S.exists_cell hp ht
    exact ⟨y, hy, f, hf, k, trans omega_mem hk, rfl⟩
  refine ⟨β, hβ, fun f y k ht ↦ ?_⟩
  obtain ⟨y', hy', f', -, k', -, he⟩ := h _ ht
  exact (cell_inj.mp he).2.1 ▸ hy'

/-- The colourings of a condition form a countable set. -/
theorem System.exists_colours (hp : p ∈ conds V (param (aleph1In V) E L)) :
    ∃ Φ ∈ V, IsCountableIn V Φ ∧ (∀ f ∈ Φ, Colour (aleph1In V) f) ∧
      ∀ f, f ∈ Φ ↔ ∃ y k, cell f y k ∈ p := by
  obtain ⟨hpV, hg, hc⟩ := S.mem_conds.mp hp
  have hR : Definable2 V fun f t ↦ ∃ c ∈ V, t = ZFSet.pair f c := by zfdef
  have hdc : IsCountableIn V (dom p) := countable_of_rel hpV hc (dom_mem hpV) hR
    (fun f hf ↦ by
      obtain ⟨c, h⟩ := mem_dom.mp hf
      exact ⟨_, h, c, snd_mem_of_pair_mem (trans hpV h), rfl⟩)
    fun f _ f' _ t _ ⟨_, _, h⟩ ⟨_, _, h'⟩ ↦ (ZFSet.pair_inj.mp (h.symm.trans h')).1
  refine ⟨dom p, dom_mem hpV, hdc, fun f hf ↦ ?_, fun f ↦ ?_⟩
  · obtain ⟨c, hc⟩ := mem_dom.mp hf
    obtain ⟨f', y, k, he, -, h, -⟩ := S.exists_cell hp hc
    exact (ZFSet.pair_inj.mp he).1 ▸ h
  · rw [mem_dom]
    refine ⟨fun ⟨c, hc⟩ ↦ ?_, fun ⟨y, k, h⟩ ↦ ⟨_, h⟩⟩
    obtain ⟨f', y, k, he, -⟩ := S.exists_cell hp hc
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨y, k, hc⟩

/-- **Extension of conditions**, without conditions on the given condition. -/
theorem System.exists_le (hp : p ∈ conds V (param (aleph1In V) E L)) (hΦ : Φ ∈ V)
    (hΦc : IsCountableIn V Φ) (hΦf : ∀ f ∈ Φ, Colour (aleph1In V) f) (hβ : β ∈ aleph1In V) :
    ∃ q, (ladderPoset V (param (aleph1In V) E L)).Le q p ∧ ∀ f ∈ Φ, ∀ y ∈ β, Def q f y := by
  obtain ⟨hpV, hg, hc⟩ := S.mem_conds.mp hp
  obtain ⟨Ψ, hΨ, hΨc, hΨf, hm⟩ := S.exists_colours hp
  obtain ⟨γ, hγ, hh⟩ := S.exists_height hp
  obtain ⟨δ, hδ, hγδ, hβδ⟩ := TreePoset.exists_max hγ hβ
  obtain ⟨q, hq, hqg, hqc, hpq, -, hd, -⟩ := exists_extend (g := ∅) S hpV hg hδ
    (fun f y k h ↦ hγδ (hh f y k h)) (union_mem hΦ hΨ) (isCountableIn_union hΦ hΨ hΦc hΨc)
    (fun f hf ↦ (ZFSet.mem_union.mp hf).elim (hΦf f) (hΨf f))
    (fun f y k h ↦ ZFSet.mem_union.mpr (.inr ((hm f).mpr ⟨y, k, h⟩))) (empty_mem V)
    (by simp) (fun t ht ↦ (ZFSet.notMem_empty _ ht).elim)
    fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim
  exact ⟨q, le_iff.mpr ⟨S.mem_conds.mpr ⟨hq, hqg, hqc⟩, hp, hpq⟩,
    fun f hf y hy ↦ hd f (ZFSet.mem_union.mpr (.inl hf)) y (hβδ hy)⟩

end TopologyByExample.Forcing.LadderPoset
