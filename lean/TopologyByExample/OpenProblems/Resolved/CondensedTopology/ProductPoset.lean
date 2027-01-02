/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductMeasure
public import TopologyByExample.Forcing.Capture.Mixed.Horizontal.Split

/-!
# A Prikry type forcing with small tables

Let `U` be a normal fine `κ`-complete ultrafilter on the small subsets of `Λ = l + 1`, where
`l > κ` is regular. A condition `(n, F, A)` has a length `n`, a table `F : a × ω → κ` on a set
`a ⊆ Λ` of size at most `κ`, and a set `A ∈ U`. An extension chooses for each new level `i`
some `x ∈ A` and replaces the entries `F (α, i)` with `α ∈ a ∩ x` by the order types of
`x ∩ α`. All other entries on `a` are kept.

The generic filter gives a sequence of regular cardinals `L n < κ`, from the row of `l`, and
functions `τ_α` in the product of the `L n` for `α < l`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel CaptureHorizontal

/-- The parameters of the forcing. -/
structure Setup (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The measurable cardinal. -/
  κ : ZFSet.{u}
  /-- The index set of the rows. -/
  Λ : ZFSet.{u}
  /-- The normal ultrafilter. -/
  U : ZFSet.{u}
  /-- The table of order types. -/
  T : ZFSet.{u}
  /-- The length of the scale. -/
  l : ZFSet.{u}
  base : Base V κ Λ U
  types : Types V κ Λ T
  lmem : l ∈ Λ
  reg : IsRegularCardinalIn V l
  above : κ ∈ l
  top : ∀ α ∈ Λ, α ∈ l ∨ α = l

section Terms

variable {V : Set ZFSet.{u}} [TransitiveModel V] {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- First projections of definable terms. -/
theorem defTerm_fst (ht : DefTerm V t) : DefTerm V fun ρ ↦ fst (t ρ) := by
  refine .app1 (F := fst) ?_ (fun _ h ↦ fst_mem h) ht
  exact ((definable_fst (V := V)).reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

/-- Second projections of definable terms. -/
theorem defTerm_snd (ht : DefTerm V t) : DefTerm V fun ρ ↦ snd (t ρ) := by
  unfold snd
  zfdef [ht, ht.shift, ht.shift.shift]

end Terms

macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible refine defTerm_fst ?_)
macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible refine defTerm_snd ?_)

/-- The rows of a table. -/
def dd (F : ZFSet.{u}) : ZFSet.{u} := dom (dom F)

/-- The entries of a table. -/
def vl (F α i : ZFSet.{u}) : ZFSet.{u} := apply F (ZFSet.pair α i)

/-- The code of a triple. -/
def cd (n F A : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair n (ZFSet.pair F A)

/-- The length of a condition. -/
def ln (p : ZFSet.{u}) : ZFSet.{u} := fst p

/-- The table of a condition. -/
def fn (p : ZFSet.{u}) : ZFSet.{u} := fst (snd p)

/-- The set of measure one of a condition. -/
def lg (p : ZFSet.{u}) : ZFSet.{u} := snd (snd p)

@[simp] theorem ln_cd (n F A : ZFSet.{u}) : ln (cd n F A) = n := fst_pair _ _
@[simp] theorem fn_cd (n F A : ZFSet.{u}) : fn (cd n F A) = F := by
  rw [fn, cd, snd_pair, fst_pair]
@[simp] theorem lg_cd (n F A : ZFSet.{u}) : lg (cd n F A) = A := by
  rw [lg, cd, snd_pair, snd_pair]

theorem cd_ne_empty (n F A : ZFSet.{u}) : cd n F A ≠ ∅ := fun h ↦
  ZFSet.notMem_empty {n} (h ▸ by simp [cd, ZFSet.pair])

section Terms

variable {V : Set ZFSet.{u}} [TransitiveModel V] {t s r : (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem defTerm_dd (ht : DefTerm V t) : DefTerm V fun ρ ↦ dd (t ρ) := ht.dom.dom
theorem defTerm_ln (ht : DefTerm V t) : DefTerm V fun ρ ↦ ln (t ρ) := defTerm_fst ht
theorem defTerm_fn (ht : DefTerm V t) : DefTerm V fun ρ ↦ fn (t ρ) := defTerm_fst (defTerm_snd ht)
theorem defTerm_lg (ht : DefTerm V t) : DefTerm V fun ρ ↦ lg (t ρ) := defTerm_snd (defTerm_snd ht)
theorem defTerm_vl (ht : DefTerm V t) (hs : DefTerm V s) (hr : DefTerm V r) :
    DefTerm V fun ρ ↦ vl (t ρ) (s ρ) (r ρ) := ht.apply (hs.pair hr)
theorem defTerm_cd (ht : DefTerm V t) (hs : DefTerm V s) (hr : DefTerm V r) :
    DefTerm V fun ρ ↦ cd (t ρ) (s ρ) (r ρ) := ht.pair (hs.pair hr)
theorem defTerm_ot (ht : DefTerm V t) (hs : DefTerm V s) (hr : DefTerm V r) :
    DefTerm V fun ρ ↦ ot (t ρ) (s ρ) (r ρ) := (ht.apply hs).apply hr

end Terms

macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible refine defTerm_dd ?_)
macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible refine defTerm_ln ?_)
macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible refine defTerm_fn ?_)
macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible refine defTerm_lg ?_)
macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible refine defTerm_vl ?_ ?_ ?_)
macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible refine defTerm_cd ?_ ?_ ?_)

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Setup

variable (S : Setup V)

theorem kV : S.κ ∈ V := S.base.kmem
theorem LV : S.Λ ∈ V := S.base.lmem
theorem UV : S.U ∈ V := S.base.umem
theorem TV : S.T ∈ V := S.types.mem
theorem lV : S.l ∈ V := trans S.LV S.lmem
theorem kL : S.κ ∈ S.Λ := S.base.ord.isTransitive _ S.lmem S.above
theorem kO : S.κ.IsOrdinal := S.base.reg.1.1
theorem wk : ZFSet.omega ⊆ S.κ := S.base.reg.2.1

end Setup

macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible exact DefTerm.const (Setup.kV _))
macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible exact DefTerm.const (Setup.LV _))
macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible exact DefTerm.const (Setup.UV _))
macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible exact DefTerm.const (Setup.TV _))
macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible exact DefTerm.const (Setup.lV _))

section Tables

variable {a κ F G α i : ZFSet.{u}}

/-- A function on a product with `ω` has the expected set of rows. -/
theorem dd_of_func (h : ZFSet.IsFunc (ZFSet.prod a ZFSet.omega) κ F) : dd F = a := by
  rw [dd, dom_eq_of_isFunc h]
  ext x
  rw [mem_dom]
  exact ⟨fun ⟨_, h⟩ ↦ (ZFSet.pair_mem_prod.1 h).1,
    fun h ↦ ⟨∅, ZFSet.pair_mem_prod.2 ⟨h, ZFSet.omega_zero⟩⟩⟩

/-- A table with prescribed entries. -/
theorem exists_table (ha : a ∈ V) (hκ : κ ∈ V) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable3 V R) (h : ∀ α ∈ a, ∀ i ∈ ZFSet.omega, ∃ y ∈ κ, R α i y) :
    ∃ F ∈ V, ZFSet.IsFunc (ZFSet.prod a ZFSet.omega) κ F ∧
      ∀ α ∈ a, ∀ i ∈ ZFSet.omega, R α i (vl F α i) := by
  obtain ⟨F, hF, hf, hs⟩ := exists_selector_of_definable (prod_mem ha omega_mem) hκ
    (P := fun z y ↦ ∀ α ∈ a, ∀ i ∈ ZFSet.omega, z = ZFSet.pair α i → R α i y) (by zfdef [hd])
    fun z hz ↦ by
      obtain ⟨α, hα, i, hi, rfl⟩ := ZFSet.mem_prod.1 hz
      obtain ⟨y, hy, hr⟩ := h α hα i hi
      refine ⟨y, hy, fun α' _ i' _ he ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
      exact hr
  exact ⟨F, hF, hf, fun α hα i hi ↦ hs _ (ZFSet.pair_mem_prod.2 ⟨hα, hi⟩) α hα i hi rfl⟩

/-- Entries of a table lie in its range. -/
theorem vl_mem (h : ZFSet.IsFunc (ZFSet.prod a ZFSet.omega) κ F) (hα : α ∈ a)
    (hi : i ∈ ZFSet.omega) : vl F α i ∈ κ :=
  apply_mem_codomain h (ZFSet.pair_mem_prod.2 ⟨hα, hi⟩)

/-- The members of a table are its entries. -/
theorem pair_vl_mem (h : ZFSet.IsFunc (ZFSet.prod a ZFSet.omega) κ F) (hα : α ∈ a)
    (hi : i ∈ ZFSet.omega) : ZFSet.pair (ZFSet.pair α i) (vl F α i) ∈ F :=
  pair_apply_mem (isFunction_of_isFunc h)
    ((dom_eq_of_isFunc h).symm ▸ ZFSet.pair_mem_prod.2 ⟨hα, hi⟩)

/-- Inclusion of tables. -/
theorem sub_iff {b : ZFSet.{u}} (h : ZFSet.IsFunc (ZFSet.prod a ZFSet.omega) κ F)
    (h' : ZFSet.IsFunc (ZFSet.prod b ZFSet.omega) κ G) :
    F ⊆ G ↔ a ⊆ b ∧ ∀ α ∈ a, ∀ i ∈ ZFSet.omega, vl G α i = vl F α i := by
  have hG := isFunction_of_isFunc h'
  constructor
  · intro hs
    refine ⟨fun α hα ↦ ?_, fun α hα i hi ↦ apply_eq_of_mem hG (hs (pair_vl_mem h hα hi))⟩
    exact (ZFSet.pair_mem_prod.1 (ZFSet.pair_mem_prod.1
      (h'.1 (hs (pair_vl_mem h hα ZFSet.omega_zero)))).1).1
  · rintro ⟨hs, he⟩ z hz
    obtain ⟨w, hw, y, -, rfl⟩ := ZFSet.mem_prod.1 (h.1 hz)
    obtain ⟨α, hα, i, hi, rfl⟩ := ZFSet.mem_prod.1 hw
    have := he α hα i hi
    rw [show vl F α i = y from apply_eq_of_mem (isFunction_of_isFunc h) hz] at this
    exact this ▸ pair_vl_mem h' (hs hα) hi

end Tables

namespace Setup

variable (S : Setup V)

/-- A set of size at most `κ` is traced by the enumeration `e` on all members of `A`. -/
def Trace (a A e : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc S.κ a e ∧ (∀ α ∈ a, ∃ ξ ∈ S.κ, α = apply e ξ) ∧
    ∀ y ∈ A, ∀ α ∈ a, α ∈ y ↔ ∃ ξ ∈ S.κ, ξ ∈ y ∧ α = apply e ξ

/-- Properties of almost all small sets which are used by the forcing. -/
def Good (y : ZFSet.{u}) : Prop :=
  y ∩ S.κ ∈ S.κ ∧ (∀ ξ ∈ y, ξ ∈ S.κ → insert ξ ξ ∈ y) ∧ S.κ ∈ y ∧ S.l ∈ y ∧
    IsRegularUncountableIn V (ot S.T y S.l)

/-- Tables with at most `κ` rows. -/
structure Tab (F : ZFSet.{u}) : Prop where
  mem : F ∈ V
  sub : dd F ⊆ S.Λ
  size : HasInjectionIn V (dd F) S.κ
  func : ZFSet.IsFunc (ZFSet.prod (dd F) ZFSet.omega) S.κ F
  kmem : S.κ ∈ dd F
  lmem : S.l ∈ dd F

/-- The conditions. -/
structure Valid (n F A : ZFSet.{u}) : Prop where
  nat : n ∈ ZFSet.omega
  tab : S.Tab F
  large : A ∈ S.U
  trace : ∃ e ∈ V, S.Trace (dd F) A e
  good : ∀ y ∈ A, S.Good y
  low : ∀ y ∈ A, ∀ i ∈ n, vl F S.l i ∈ y
  inc : ∀ i ∈ n, ∀ j ∈ i, vl F S.l j ∈ vl F S.κ i
  lift : ∀ i ∈ n, vl F S.κ i ∈ vl F S.l i
  unc : ∀ i ∈ n, IsRegularUncountableIn V (vl F S.l i)

/-- The condition `q` extends the condition `p`. -/
structure Ext (q p : ZFSet.{u}) : Prop where
  len : ln p ⊆ ln q
  dom : dd (fn p) ⊆ dd (fn q)
  sub : lg q ⊆ lg p
  out : ∀ α ∈ dd (fn p), ∀ i ∈ ZFSet.omega, i ∈ ln p ∨ i ∉ ln q → vl (fn q) α i = vl (fn p) α i
  new : ∀ i ∈ ln q, i ∉ ln p → ∃ x ∈ lg p, ∀ α ∈ dd (fn p),
    (α ∈ x → vl (fn q) α i = ot S.T x α) ∧ (α ∉ x → vl (fn q) α i = vl (fn p) α i)

/-- Codes of conditions. -/
def IsCond (p : ZFSet.{u}) : Prop := p = cd (ln p) (fn p) (lg p) ∧ S.Valid (ln p) (fn p) (lg p)

theorem definable_uncountable : Definable1 V (IsRegularUncountableIn V) := by
  unfold IsRegularUncountableIn IsRegularCardinalIn IsCardinalIn
  have hi := definable_hasInjectionIn (V := V)
  zfdef [hi]

theorem definable_trace : Definable3 V S.Trace := by
  unfold Trace
  zfdef

theorem definable_good : Definable1 V S.Good := by
  unfold Good
  have hu := definable_uncountable (V := V)
  zfdef [hu]

theorem definable_tab : Definable1 V S.Tab := by
  have hi := definable_hasInjectionIn (V := V)
  have h : Definable1 V fun F ↦ dd F ⊆ S.Λ ∧ HasInjectionIn V (dd F) S.κ ∧
      ZFSet.IsFunc (ZFSet.prod (dd F) ZFSet.omega) S.κ F ∧ S.κ ∈ dd F ∧ S.l ∈ dd F := by zfdef [hi]
  exact h.of_iff fun ρ hρ ↦
    ⟨fun ⟨a, b, c, d, e⟩ ↦ ⟨hρ 0, a, b, c, d, e⟩, fun ⟨_, a, b, c, d, e⟩ ↦ ⟨a, b, c, d, e⟩⟩

theorem definable_valid : Definable3 V S.Valid := by
  have ht := S.definable_tab
  have hr := S.definable_trace
  have hg := S.definable_good
  have hu := definable_uncountable (V := V)
  have h : Definable3 V fun n F A ↦ n ∈ ZFSet.omega ∧ S.Tab F ∧ A ∈ S.U ∧
      (∃ e ∈ V, S.Trace (dd F) A e) ∧ (∀ y ∈ A, S.Good y) ∧
      (∀ y ∈ A, ∀ i ∈ n, vl F S.l i ∈ y) ∧ (∀ i ∈ n, ∀ j ∈ i, vl F S.l j ∈ vl F S.κ i) ∧
      (∀ i ∈ n, vl F S.κ i ∈ vl F S.l i) ∧
      ∀ i ∈ n, IsRegularUncountableIn V (vl F S.l i) := by zfdef [ht, hr, hg, hu]
  exact h.of_iff fun _ _ ↦ ⟨
    fun ⟨a, b, c, d, e, f, g, h, i⟩ ↦ ⟨a, b, c, d, e, f, g, h, i⟩,
    fun ⟨a, b, c, d, e, f, g, h, i⟩ ↦ ⟨a, b, c, d, e, f, g, h, i⟩⟩

theorem definable_ext : Definable2 V S.Ext := by
  have h : Definable2 V fun q p ↦ ln p ⊆ ln q ∧ dd (fn p) ⊆ dd (fn q) ∧ lg q ⊆ lg p ∧
      (∀ α ∈ dd (fn p), ∀ i ∈ ZFSet.omega, i ∈ ln p ∨ i ∉ ln q →
        vl (fn q) α i = vl (fn p) α i) ∧
      ∀ i ∈ ln q, i ∉ ln p → ∃ x ∈ lg p, ∀ α ∈ dd (fn p),
        (α ∈ x → vl (fn q) α i = ot S.T x α) ∧
          (α ∉ x → vl (fn q) α i = vl (fn p) α i) := by zfdef
  exact h.of_iff fun _ _ ↦ ⟨fun ⟨a, b, c, d, e⟩ ↦ ⟨a, b, c, d, e⟩,
    fun ⟨a, b, c, d, e⟩ ↦ ⟨a, b, c, d, e⟩⟩

theorem definable_isCond : Definable1 V S.IsCond := by
  unfold IsCond
  have hv := S.definable_valid
  zfdef [hv]

variable {S} {n F A p q r x : ZFSet.{u}}

@[simp] theorem isCond_cd : S.IsCond (cd n F A) ↔ S.Valid n F A := by simp [IsCond]

theorem Ext.refl (p : ZFSet.{u}) : S.Ext p p :=
  ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ h ↦ h, fun _ _ _ _ _ ↦ rfl, fun _ h h' ↦ (h' h).elim⟩

theorem Ext.trans (h : S.Ext r q) (h' : S.Ext q p) (hn : ln r ⊆ ZFSet.omega) : S.Ext r p := by
  refine ⟨fun _ hx ↦ h.len (h'.len hx), fun _ hx ↦ h.dom (h'.dom hx),
    fun _ hx ↦ h'.sub (h.sub hx), fun α hα i hi hh ↦ ?_, fun i hi hip ↦ ?_⟩
  · rw [h.out α (h'.dom hα) i hi (hh.imp (h'.len ·) id),
      h'.out α hα i hi (hh.imp id fun hn hq ↦ hn (h.len hq))]
  · by_cases hiq : i ∈ ln q
    · obtain ⟨x, hx, hx'⟩ := h'.new i hiq hip
      refine ⟨x, hx, fun α hα ↦ ?_⟩
      rw [h.out α (h'.dom hα) i (hn hi) (.inl hiq)]
      exact hx' α hα
    · obtain ⟨x, hx, hx'⟩ := h.new i hi hiq
      refine ⟨x, h'.sub hx, fun α hα ↦ ⟨(hx' α (h'.dom hα)).1, fun hax ↦ ?_⟩⟩
      rw [(hx' α (h'.dom hα)).2 hax, h'.out α hα i (hn hi) (.inr hiq)]

theorem IsCond.code (h : S.IsCond p) : p = cd (ln p) (fn p) (lg p) := h.1
theorem IsCond.valid (h : S.IsCond p) : S.Valid (ln p) (fn p) (lg p) := h.2

theorem IsCond.len_sub (h : S.IsCond p) : ln p ⊆ ZFSet.omega :=
  isOrdinal_omega.isTransitive _ h.2.nat

theorem IsCond.ne_empty (h : S.IsCond p) : p ≠ ∅ := by
  rw [h.1]
  exact cd_ne_empty _ _ _

theorem Valid.mem (h : S.Valid n F A) : cd n F A ∈ V :=
  pair_mem (TransitiveModel.trans omega_mem h.nat)
    (pair_mem h.tab.mem (TransitiveModel.trans S.UV h.large))

theorem Tab.sub_prod (h : S.Tab F) :
    F ⊆ ZFSet.prod (ZFSet.prod S.Λ ZFSet.omega) S.κ := fun z hz ↦ by
  obtain ⟨w, hw, y, hy, rfl⟩ := ZFSet.mem_prod.1 (h.func.1 hz)
  obtain ⟨α, hα, i, hi, rfl⟩ := ZFSet.mem_prod.1 hw
  exact ZFSet.pair_mem_prod.2 ⟨ZFSet.pair_mem_prod.2 ⟨h.sub hα, hi⟩, hy⟩

variable (S)

/-- The set of all tables. -/
def tabs : ZFSet.{u} :=
  ZFSet.sep S.Tab (powersetIn V (ZFSet.prod (ZFSet.prod S.Λ ZFSet.omega) S.κ))

/-- The set of all codes of conditions. -/
def conds : ZFSet.{u} :=
  ZFSet.sep S.IsCond (ZFSet.prod ZFSet.omega (ZFSet.prod S.tabs S.U))

theorem amb_mem : ZFSet.prod (ZFSet.prod S.Λ ZFSet.omega) S.κ ∈ V :=
  prod_mem (prod_mem S.LV omega_mem) S.kV

theorem tabs_mem : S.tabs ∈ V := sep_mem_of_definable S.definable_tab (powersetIn_mem S.amb_mem)

variable {S} in
theorem mem_tabs : F ∈ S.tabs ↔ S.Tab F := by
  rw [tabs, ZFSet.mem_sep, mem_powersetIn S.amb_mem]
  exact ⟨fun h ↦ h.2, fun h ↦ ⟨⟨h.mem, h.sub_prod⟩, h⟩⟩

theorem conds_mem : S.conds ∈ V :=
  sep_mem_of_definable S.definable_isCond (prod_mem omega_mem (prod_mem S.tabs_mem S.UV))

variable {S} in
theorem mem_conds : p ∈ S.conds ↔ S.IsCond p := by
  rw [conds, ZFSet.mem_sep]
  refine ⟨fun h ↦ h.2, fun h ↦ ⟨?_, h⟩⟩
  rw [h.1]
  exact ZFSet.pair_mem_prod.2 ⟨h.2.nat, ZFSet.pair_mem_prod.2 ⟨mem_tabs.2 h.2.tab, h.2.large⟩⟩

/-- The order on codes with a largest element `∅`. -/
def Below (q p : ZFSet.{u}) : Prop := p = ∅ ∨ (S.IsCond q ∧ S.IsCond p ∧ S.Ext q p)

/-- The forcing. -/
def poset : ForcingPoset V where
  P := insert ∅ S.conds
  le := ZFSet.sep (fun z ↦ S.Below (fst z) (snd z))
    (ZFSet.prod (insert ∅ S.conds) (insert ∅ S.conds))
  one := ∅
  P_mem := insert_mem (empty_mem _) S.conds_mem
  le_mem := by
    have hc := insert_mem (empty_mem V) S.conds_mem
    have h1 := S.definable_isCond
    have h2 := S.definable_ext
    exact sep_mem_of_definable (by unfold Below; zfdef [h1, h2]) (prod_mem hc hc)
  one_mem := empty_mem _
  one_mem_P := by simp
  le_subset := ZFSet.sep_subset
  le_refl p hp := by
    refine ZFSet.mem_sep.2 ⟨ZFSet.pair_mem_prod.2 ⟨hp, hp⟩, ?_⟩
    rw [fst_pair, snd_pair]
    rcases ZFSet.mem_insert_iff.1 hp with rfl | hp
    · exact .inl rfl
    · exact .inr ⟨mem_conds.1 hp, mem_conds.1 hp, .refl _⟩
  le_trans p q r h h' := by
    obtain ⟨h1, h⟩ := ZFSet.mem_sep.1 h
    obtain ⟨h2, h'⟩ := ZFSet.mem_sep.1 h'
    rw [fst_pair, snd_pair] at h h'
    refine ZFSet.mem_sep.2 ⟨ZFSet.pair_mem_prod.2
      ⟨(ZFSet.pair_mem_prod.1 h1).1, (ZFSet.pair_mem_prod.1 h2).2⟩, ?_⟩
    rw [fst_pair, snd_pair]
    rcases h' with rfl | ⟨hq, hr, h'⟩
    · exact .inl rfl
    · obtain ⟨hp, -, h⟩ := h.resolve_left hq.ne_empty
      exact .inr ⟨hp, hr, h.trans h' hp.len_sub⟩
  le_one p hp := by
    refine ZFSet.mem_sep.2 ⟨ZFSet.pair_mem_prod.2 ⟨hp, by simp⟩, ?_⟩
    rw [fst_pair, snd_pair]
    exact .inl rfl

theorem mem_poset : p ∈ S.poset.P ↔ p = ∅ ∨ S.IsCond p := by
  rw [poset, ZFSet.mem_insert_iff, mem_conds]

theorem poset_le : S.poset.Le q p ↔ q ∈ S.poset.P ∧ S.Below q p := by
  unfold ForcingPoset.Le
  change ZFSet.pair q p ∈ ZFSet.sep (fun z ↦ S.Below (fst z) (snd z))
    (ZFSet.prod S.poset.P S.poset.P) ↔ _
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, fst_pair, snd_pair]
  refine ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, ?_⟩, h.2⟩⟩
  rw [mem_poset]
  exact h.2.imp id fun h ↦ h.2.1

theorem poset_le_cond (hp : S.IsCond p) : S.poset.Le q p ↔ S.IsCond q ∧ S.Ext q p := by
  rw [poset_le, mem_poset]
  constructor
  · rintro ⟨-, h⟩
    have := h.resolve_left hp.ne_empty
    exact ⟨this.1, this.2.2⟩
  · exact fun h ↦ ⟨.inr h.1, .inr ⟨h.1, hp, h.2⟩⟩

end Setup

end TopologyByExample.Forcing.ProductModel
