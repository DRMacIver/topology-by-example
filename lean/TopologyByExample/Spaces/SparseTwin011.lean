/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Deklan Webster,
  Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Deklan Webster, Lucas Wiman, Juliane Trianon Fraga,
  Vinicius de Oliveira Rodrigues
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Perfect
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.SparseTwin011`

Sparse DAG bundle of 7 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.HomogeneousCellularity.RowSpace
section _Consolidated_001

/-!
# Row space for homogeneous compacta of prescribed cellularity

For each infinite cardinal `κ`, we construct the compact Hausdorff zero-dimensional space
`RowSpace κ ⊆ (Row κ → BlankOr (ValIdx κ))` built from `κ⁺` levels of rows with `2^κ` copies of
every `κ`-tuple of finite Boolean formulas in earlier rows, together with closed-set restrictions
`XSub κ A`, dependency closures, and the row availability lemma.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample.HomogeneousCellularity

universe u v

/-! ### 1. The one-point compactification `BlankOr K` of discrete `K` -/

/-- `BlankOr K` is `Option K` equipped with the one-point compactification topology of
discrete `K`, where `none` is the blank point `*` and `some i` are isolated points. -/
def BlankOr (K : Type u) : Type u := Option K

namespace BlankOr

variable {K : Type u}

/-- The blank point `*`. -/
def blank : BlankOr K := none

/-- An isolated value `i : K`. -/
def val (i : K) : BlankOr K := some i

theorem blank_ne_val (i : K) : (blank : BlankOr K) ≠ val i := fun h => by
  cases h

theorem val_injective : Function.Injective (val : K → BlankOr K) := fun _ _ h => Option.some.inj h

@[elab_as_elim]
theorem cases {motive : BlankOr K → Prop} (hblank : motive blank)
    (hval : ∀ i : K, motive (val i)) (x : BlankOr K) : motive x :=
  Option.casesOn x hblank hval

instance : TopologicalSpace (BlankOr K) where
  IsOpen U := blank ∈ U → Uᶜ.Finite
  isOpen_univ := fun _ => by simp only [compl_univ, finite_empty]
  isOpen_inter s t hs ht hst := by
    rw [Set.compl_inter]
    exact (hs hst.1).union (ht hst.2)
  isOpen_sUnion S hS h := by
    obtain ⟨t, htS, hbt⟩ := mem_sUnion.mp h
    exact (hS t htS hbt).subset (compl_subset_compl.mpr (subset_sUnion_of_mem htS))

theorem isOpen_iff {U : Set (BlankOr K)} : IsOpen U ↔ (blank ∈ U → Uᶜ.Finite) := Iff.rfl

theorem isOpen_of_blank_not_mem {U : Set (BlankOr K)} (h : blank ∉ U) : IsOpen U :=
  fun hb => (h hb).elim

theorem isOpen_singleton_val (i : K) : IsOpen ({val i} : Set (BlankOr K)) :=
  isOpen_of_blank_not_mem fun h => blank_ne_val i (mem_singleton_iff.mp h)

theorem isClopen_singleton_val (i : K) : IsClopen ({val i} : Set (BlankOr K)) := by
  refine ⟨?_, isOpen_singleton_val i⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  intro _
  rw [compl_compl]
  exact finite_singleton (val i)

theorem isClopen_of_isOpen_of_blank_mem {U : Set (BlankOr K)} (hU : IsOpen U) (hb : blank ∈ U) :
    IsClopen U := by
  refine ⟨?_, hU⟩
  rw [← isOpen_compl_iff]
  exact isOpen_of_blank_not_mem (by simp [hb])

instance : CompactSpace (BlankOr K) where
  isCompact_univ := by
    rw [isCompact_iff_finite_subcover]
    intro ι U hU hcov
    have hb : blank ∈ ⋃ i, U i := hcov (mem_univ blank)
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp hb
    have hfin : (U i₀)ᶜ.Finite := hU i₀ hi₀
    classical
    have hcov' : ∀ x : BlankOr K, ∃ i, x ∈ U i := fun x => mem_iUnion.mp (hcov (mem_univ x))
    choose f hf using hcov'
    refine ⟨insert i₀ (hfin.toFinset.image f), fun x _ => ?_⟩
    simp only [mem_iUnion, Finset.mem_insert, Finset.mem_image, Finite.mem_toFinset, mem_compl_iff]
    by_cases hx : x ∈ U i₀
    · exact ⟨i₀, Or.inl rfl, hx⟩
    · exact ⟨f x, Or.inr ⟨x, hx, rfl⟩, hf x⟩

instance : T2Space (BlankOr K) where
  t2 x y hxy := by
    cases x using BlankOr.cases with
    | hblank =>
      cases y using BlankOr.cases with
      | hblank => exact (hxy rfl).elim
      | hval j =>
        refine ⟨{val j}ᶜ, {val j}, (isClopen_singleton_val j).compl.isOpen,
          isOpen_singleton_val j, by simp [blank_ne_val], mem_singleton _,
          disjoint_compl_left⟩
    | hval i =>
      refine ⟨{val i}, {val i}ᶜ, isOpen_singleton_val i,
        (isClopen_singleton_val i).compl.isOpen, mem_singleton _,
        by simp [Ne.symm hxy], disjoint_compl_right⟩

/-- Every open neighborhood of `x : BlankOr K` contains a clopen neighborhood of `x`
that is either `{val i}` or the complement of finitely many `{val i}`. -/
theorem exists_basic_clopen_subset {U : Set (BlankOr K)} {x : BlankOr K}
    (hU : IsOpen U) (hx : x ∈ U) :
    (∃ i : K, x = val i ∧ {val i} ⊆ U) ∨
    (∃ F : Finset K, x ∈ (⋃ i ∈ F, ({val i} : Set (BlankOr K)))ᶜ ∧
      (⋃ i ∈ F, ({val i} : Set (BlankOr K)))ᶜ ⊆ U) := by
  cases x using BlankOr.cases with
  | hval i =>
    exact Or.inl ⟨i, rfl, singleton_subset_iff.mpr hx⟩
  | hblank =>
    right
    have hfin : Uᶜ.Finite := hU hx
    classical
    let F : Finset K :=
      hfin.toFinset.preimage val (fun _ _ _ _ h => val_injective h)
    refine ⟨F, ?_, ?_⟩
    · simp only [mem_compl_iff, mem_iUnion, mem_singleton_iff, not_exists]
      intro i _
      exact blank_ne_val i
    · intro y hy
      by_contra hyU
      have hyF : y ∈ hfin.toFinset := hfin.mem_toFinset.mpr hyU
      cases y using BlankOr.cases with
      | hblank => exact hyU hx
      | hval i =>
        have hiF : i ∈ F := Finset.mem_preimage.mpr hyF
        exact hy (mem_iUnion₂.mpr ⟨i, hiF, rfl⟩)

end BlankOr

/-! ### 2. Finite Boolean formulas in DNF over tests `x s = val j` -/

/-- A finite Boolean formula in DNF over tests `x s = val j` (when `b = true`) and
`x s ≠ val j` (when `b = false`), represented as a finite set of finite conjunctions of literals. -/
abbrev Formula (α : Type u) (K : Type v) := Finset (Finset (α × K × Bool))

namespace Formula

variable {α β K : Type*}

/-- Evaluation of a DNF formula on a tuple `x : α → BlankOr K`. -/
def eval (φ : Formula α K) (x : α → BlankOr K) : Prop :=
  ∃ c ∈ φ, ∀ l ∈ c, if l.2.2 then x l.1 = BlankOr.val l.2.1 else x l.1 ≠ BlankOr.val l.2.1

/-- The finite set of coordinates mentioned in a formula. -/
noncomputable def support (φ : Formula α K) : Finset α := by
  classical
  exact φ.biUnion fun c => c.image Prod.fst

/-- Mapping coordinates of a formula along `f : α → β`. -/
noncomputable def map (f : α → β) (φ : Formula α K) : Formula β K := by
  classical
  exact φ.image fun c => c.image fun l => (f l.1, l.2.1, l.2.2)

theorem eval_map (f : α → β) (φ : Formula α K) (x : β → BlankOr K) :
    (φ.map f).eval x ↔ φ.eval (x ∘ f) := by
  classical
  simp only [eval, map, Finset.mem_image, exists_exists_and_eq_and]
  constructor
  · rintro ⟨c, hc, hcl⟩
    refine ⟨c, hc, fun l hl => ?_⟩
    exact hcl (f l.1, l.2.1, l.2.2) ⟨l, hl, rfl⟩
  · rintro ⟨c, hc, hcl⟩
    refine ⟨c, hc, fun l' hl' => ?_⟩
    obtain ⟨l, hl, rfl⟩ := hl'
    exact hcl l hl

theorem eval_congr (φ : Formula α K) {x y : α → BlankOr K}
    (h : ∀ s ∈ φ.support, x s = y s) :
    φ.eval x ↔ φ.eval y := by
  classical
  constructor <;> rintro ⟨c, hc, hcl⟩ <;> refine ⟨c, hc, fun l hl => ?_⟩
  · have hmem : l.1 ∈ φ.support :=
      Finset.mem_biUnion.mpr ⟨c, hc, Finset.mem_image.mpr ⟨l, hl, rfl⟩⟩
    have := hcl l hl
    rwa [h l.1 hmem] at this
  · have hmem : l.1 ∈ φ.support :=
      Finset.mem_biUnion.mpr ⟨c, hc, Finset.mem_image.mpr ⟨l, hl, rfl⟩⟩
    have := hcl l hl
    rwa [← h l.1 hmem] at this

theorem isClopen_eval (φ : Formula α K) :
    IsClopen {x : α → BlankOr K | φ.eval x} := by
  have heq : {x : α → BlankOr K | φ.eval x} =
      ⋃ c ∈ (φ : Set (Finset (α × K × Bool))), ⋂ l ∈ (c : Set (α × K × Bool)),
        if l.2.2 then {x | x l.1 = BlankOr.val l.2.1}
        else {x | x l.1 ≠ BlankOr.val l.2.1} := by
    ext x
    simp only [eval, ne_eq, Prod.forall, Bool.forall_bool, Bool.false_eq_true, ↓reduceIte,
        mem_ofPred_eq, SetLike.mem_coe, mem_iUnion, mem_iInter, exists_prop]
  rw [heq]
  refine φ.finite_toSet.isClopen_biUnion fun c _ => c.finite_toSet.isClopen_biInter fun l _ => ?_
  have hcl : IsClopen {x : α → BlankOr K | x l.1 = BlankOr.val l.2.1} :=
    (BlankOr.isClopen_singleton_val l.2.1).preimage (continuous_apply l.1)
  cases l.2.2
  · exact hcl.compl
  · exact hcl

theorem mem_support_map (f : α → β) (φ : Formula α K) {b : β} :
    b ∈ (φ.map f).support ↔ ∃ a ∈ φ.support, f a = b := by
  classical
  simp only [support, map, Finset.mem_biUnion, Finset.mem_image]
  constructor
  · rintro ⟨c', ⟨c, hc, rfl⟩, l', hl', rfl⟩
    obtain ⟨l, hl, rfl⟩ := Finset.mem_image.mp hl'
    exact ⟨l.1, ⟨c, hc, l, hl, rfl⟩, rfl⟩
  · rintro ⟨a, ⟨c, hc, l, hl, rfl⟩, rfl⟩
    exact ⟨c.image fun l => (f l.1, l.2.1, l.2.2), ⟨c, hc, rfl⟩,
      (f l.1, l.2.1, l.2.2), Finset.mem_image.mpr ⟨l, hl, rfl⟩, rfl⟩

/-- The constant-true formula `⊤`. -/
def top : Formula α K := {∅}

@[simp]
theorem eval_top (x : α → BlankOr K) : (top : Formula α K).eval x :=
  ⟨∅, Finset.mem_singleton_self ∅, fun _ h => (Finset.notMem_empty _ h).elim⟩

@[simp]
theorem support_top : (top : Formula α K).support = ∅ := by
  classical
  simp only [support, top, Finset.singleton_biUnion, Finset.image_empty]

/-- Every open neighborhood of `x` in `α → BlankOr K` contains a single-conjunction formula
`{c}` satisfied by `x` and contained in the neighborhood. -/
theorem exists_clause_subset_of_isOpen {U : Set (α → BlankOr K)} {x : α → BlankOr K}
    (hU : IsOpen U) (hx : x ∈ U) :
    ∃ c : Finset (α × K × Bool),
      ({c} : Formula α K).eval x ∧ {y | ({c} : Formula α K).eval y} ⊆ U := by
  classical
  rw [isOpen_pi_iff] at hU
  obtain ⟨I, V, hV, hIU⟩ := hU x hx
  have hbasic : ∀ a ∈ I, ∃ c : Finset (α × K × Bool),
      ({c} : Formula α K).eval x ∧
      ∀ y : α → BlankOr K, ({c} : Formula α K).eval y → y a ∈ V a := by
    intro a ha
    rcases BlankOr.exists_basic_clopen_subset (hV a ha).1 (hV a ha).2 with
      ⟨i, hxi, hiV⟩ | ⟨F, hxF, hFV⟩
    · refine ⟨{(a, i, true)}, ?_, ?_⟩
      · simp only [eval, Finset.mem_singleton, ne_eq, Prod.forall, Bool.forall_bool,
          Bool.false_eq_true, ↓reduceIte, exists_eq_left, Prod.mk.injEq, and_false,
          IsEmpty.forall_iff, and_true, and_imp, true_and, forall_eq_apply_imp_iff, forall_eq, hxi]
      · intro y hy
        obtain ⟨c', hc', hcl⟩ := hy
        rw [Finset.mem_singleton.mp hc'] at hcl
        have hya : y a = BlankOr.val i := by
          simpa only [↓reduceIte] using hcl (a, i, true) (Finset.mem_singleton_self _)
        exact hiV (hya ▸ mem_singleton _)
    · refine ⟨F.image (fun i => (a, i, false)), ?_, ?_⟩
      · simp only [eval, Finset.mem_singleton, exists_eq_left, Finset.forall_mem_image,
          Bool.false_eq_true, ↓reduceIte]
        intro i hi hxi
        exact hxF (mem_iUnion₂.mpr ⟨i, hi, hxi⟩)
      · intro y hy
        simp only [eval, Finset.mem_singleton, exists_eq_left, Finset.forall_mem_image,
          Bool.false_eq_true, ↓reduceIte] at hy
        apply hFV
        simp only [mem_compl_iff, mem_iUnion, mem_singleton_iff, not_exists]
        exact hy
  choose fc hfc_x hfc_sub using hbasic
  let c : Finset (α × K × Bool) := I.attach.biUnion fun a => fc a.val a.property
  refine ⟨c, ?_, ?_⟩
  · refine ⟨c, Finset.mem_singleton_self c, fun l hl => ?_⟩
    obtain ⟨a, _, hla⟩ := Finset.mem_biUnion.mp hl
    obtain ⟨c', hc', hcl⟩ := hfc_x a.val a.property
    rw [Finset.mem_singleton.mp hc'] at hcl
    exact hcl l hla
  · intro y hy
    apply hIU
    intro a ha
    apply hfc_sub a ha
    obtain ⟨c', hc', hcl⟩ := hy
    rw [Finset.mem_singleton.mp hc'] at hcl
    refine ⟨fc a ha, Finset.mem_singleton_self _, fun l hl => hcl l ?_⟩
    exact Finset.mem_biUnion.mpr ⟨⟨a, ha⟩, Finset.mem_attach _ _, hl⟩

/-- Every clopen subset of a compact subspace `S ⊆ (α → BlankOr K)` is the trace on `S` of a
finite DNF formula. -/
theorem exists_formula_of_isClopen_subtype {S : Set (α → BlankOr K)}
    (hS : IsCompact S) {U : Set S} (hU : IsClopen U) :
    ∃ φ : Formula α K, ∀ x : S, φ.eval x.val ↔ x ∈ U := by
  classical
  obtain ⟨W, hW_open, hW_eq⟩ := isOpen_induced_iff.mp hU.isOpen
  obtain ⟨F, hF_closed, hF_eq⟩ := isClosed_induced_iff.mp hU.isClosed
  have hU_img : Subtype.val '' U = S ∩ F := by
    ext x
    constructor
    · rintro ⟨⟨y, hyS⟩, hyU, rfl⟩
      refine ⟨hyS, ?_⟩
      have : (⟨y, hyS⟩ : S) ∈ Subtype.val ⁻¹' F := by rwa [hF_eq]
      exact this
    · rintro ⟨hxS, hxF⟩
      refine ⟨⟨x, hxS⟩, ?_, rfl⟩
      rw [← hF_eq]
      exact hxF
  have hU_comp : IsCompact (Subtype.val '' U) := by
    rw [hU_img]
    exact hS.of_isClosed_subset (hS.isClosed.inter hF_closed) inter_subset_left
  have hcover_pt : ∀ x ∈ Subtype.val '' U,
      ∃ c : Finset (α × K × Bool),
        ({c} : Formula α K).eval x ∧ {y | ({c} : Formula α K).eval y} ⊆ W := by
    intro x hx
    obtain ⟨u, huU, rfl⟩ := hx
    have hxW : u.val ∈ W := by rwa [← mem_preimage, hW_eq]
    exact exists_clause_subset_of_isOpen hW_open hxW
  choose fc hfc_x hfc_W using hcover_pt
  let openFam : (Subtype.val '' U) → Set (α → BlankOr K) :=
    fun x => {y | ({fc x.val x.property} : Formula α K).eval y}
  have hopenFam : ∀ x, IsOpen (openFam x) := fun x => (Formula.isClopen_eval _).isOpen
  have hsub : Subtype.val '' U ⊆ ⋃ x, openFam x := fun x hx =>
    mem_iUnion.mpr ⟨⟨x, hx⟩, hfc_x x hx⟩
  obtain ⟨t, ht⟩ := hU_comp.elim_finite_subcover openFam hopenFam hsub
  refine ⟨t.image (fun x => fc x.val x.property), fun u => ?_⟩
  constructor
  · rintro ⟨c, hc, hcl⟩
    obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hc
    have huW : u.val ∈ W :=
      hfc_W x.val x.property ⟨fc x.val x.property, Finset.mem_singleton_self _, hcl⟩
    rwa [← hW_eq]
  · intro huU
    have huImg : u.val ∈ Subtype.val '' U := ⟨u, huU, rfl⟩
    have huCov := ht huImg
    simp only [mem_iUnion, exists_prop] at huCov
    obtain ⟨x, hxt, hux⟩ := huCov
    obtain ⟨c, hc, hcl⟩ := hux
    rw [Finset.mem_singleton.mp hc] at hcl
    exact ⟨fc x.val x.property, Finset.mem_image_of_mem _ hxt, hcl⟩

end Formula

/-! ### 3. Levels, rows, and cardinalities -/

section Construction

variable (κ : Cardinal.{0})

/-- The index type of isolated values, of cardinality `κ`. -/
abbrev ValIdx : Type 0 := κ.out

/-- The target weight `λ = 2^κ`. -/
noncomputable def lambdaCard : Cardinal.{0} := (2 : Cardinal.{0}) ^ κ

/-- The index type of copies at each level, of cardinality `2^κ`. -/
abbrev CopyIdx : Type 0 := (lambdaCard κ).out

/-- The type of levels `< κ⁺`, well-ordered with order type `(Order.succ κ).ord`. -/
abbrev Level : Type 0 := (Order.succ κ).ord.ToType

theorem mk_valIdx : #(ValIdx κ) = κ := Cardinal.mk_out κ

theorem mk_copyIdx : #(CopyIdx κ) = lambdaCard κ := Cardinal.mk_out (lambdaCard κ)

theorem mk_level : #(Level κ) = Order.succ κ := by
  rw [← Ordinal.card_type (· < · : Level κ → Level κ → Prop), Ordinal.type_toType,
    Cardinal.card_ord]

theorem kappa_lt_lambdaCard : κ < lambdaCard κ := Cardinal.cantor κ

theorem aleph0_le_lambdaCard (hκ : ℵ₀ ≤ κ) : ℵ₀ ≤ lambdaCard κ :=
  le_of_lt (lt_of_le_of_lt hκ (kappa_lt_lambdaCard κ))

theorem succ_le_lambdaCard : Order.succ κ ≤ lambdaCard κ :=
  Order.succ_le_of_lt (kappa_lt_lambdaCard κ)

theorem lambdaCard_power_kappa (hκ : ℵ₀ ≤ κ) : (lambdaCard κ) ^ κ = lambdaCard κ := by
  rw [lambdaCard, ← Cardinal.power_mul, Cardinal.mul_eq_self hκ]

theorem mk_Iio_level (α : Level κ) : #{β : Level κ // β < α} ≤ κ := by
  have hlt : #{β : Level κ // β < α} < Order.succ κ := by
    have h1 : Ordinal.typein (· < · : Level κ → Level κ → Prop) α < (Order.succ κ).ord := by
      simpa only [
          Ordinal.type_toType] using Ordinal.typein_lt_type (· < · : Level κ → Level κ → Prop) α
    have h2 : (Ordinal.typein (· < · : Level κ → Level κ → Prop) α).card < Order.succ κ :=
      Cardinal.lt_ord.mp h1
    have h3 : (Ordinal.typein (· < · : Level κ → Level κ → Prop) α).card =
        #{β : Level κ // β < α} := by
      rw [← Ordinal.card_type (· < · : {β : Level κ // β < α} → _ → _)]
      congr 1
    exact h3 ▸ h2
  exact Order.le_of_lt_succ hlt

theorem exists_level_gt_of_card_le (hκ : ℵ₀ ≤ κ) {S : Set (Level κ)} (hS : #S ≤ κ) :
    ∃ α : Level κ, ∀ β ∈ S, β < α := by
  by_contra h
  push Not at h
  have hcov : (Set.univ : Set (Level κ)) ⊆ ⋃ β : S, {γ : Level κ | γ ≤ β.val} := by
    intro γ _
    obtain ⟨β, hβS, hγβ⟩ := h γ
    exact mem_iUnion.mpr ⟨⟨β, hβS⟩, hγβ⟩
  have hIic : ∀ β : Level κ, #{γ : Level κ | γ ≤ β} ≤ κ := by
    intro β
    have hsub : {γ : Level κ | γ ≤ β} ⊆ insert β {γ : Level κ | γ < β} := fun γ (hγ : γ ≤ β) => by
      rcases lt_or_eq_of_le hγ with hlt | rfl
      · exact Or.inr hlt
      · exact Or.inl rfl
    calc #{γ : Level κ | γ ≤ β}
        ≤ #(insert β {γ : Level κ | γ < β} : Set (Level κ)) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ #{γ : Level κ | γ < β} + 1 := Cardinal.mk_insert_le
      _ ≤ κ + 1 := add_le_add_left (mk_Iio_level κ β) 1
      _ = κ := Cardinal.add_one_eq hκ
  have hle : #(Level κ) ≤ κ := by
    calc #(Level κ)
        = #(Set.univ : Set (Level κ)) := (Cardinal.mk_univ).symm
      _ ≤ #(⋃ β : S, {γ : Level κ | γ ≤ β.val}) := Cardinal.mk_le_mk_of_subset hcov
      _ ≤ Cardinal.sum (fun β : S => #{γ : Level κ | γ ≤ β.val}) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _β : S => κ) := Cardinal.sum_le_sum _ _ fun β => hIic β.val
      _ = #S * κ := by simp only [sum_const, lift_eq_id, id_eq]
      _ ≤ κ * κ := by gcongr
      _ = κ := Cardinal.mul_eq_self hκ
  rw [mk_level] at hle
  exact not_lt_of_ge hle (Order.lt_succ κ)

/-- The type of rows at level `α`, constructed by well-founded recursion on `Level κ`. -/
noncomputable def RowAt (κ : Cardinal.{0}) : Level κ → Type 0 :=
  WellFounded.fix wellFounded_lt fun α rec =>
    (ValIdx κ → Formula (Σ β : {β : Level κ // β < α}, rec β.val β.property) (ValIdx κ)) ×
      CopyIdx κ

/-- The total type of rows `R`. -/
def Row (κ : Cardinal.{0}) : Type 0 := Σ α : Level κ, RowAt κ α

/-- The level of a row. -/
def Row.level {κ : Cardinal.{0}} (r : Row κ) : Level κ := r.1

/-- Unpacking `RowAt κ α` via `WellFounded.fix_eq`. -/
noncomputable def RowAt.equiv (κ : Cardinal.{0}) (α : Level κ) :
    RowAt κ α ≃
      (ValIdx κ → Formula (Σ β : {β : Level κ // β < α}, RowAt κ β.val) (ValIdx κ)) ×
        CopyIdx κ :=
  Equiv.cast (WellFounded.fix_eq wellFounded_lt
    (fun α rec =>
      (ValIdx κ → Formula (Σ β : {β : Level κ // β < α}, rec β.val β.property) (ValIdx κ)) ×
        CopyIdx κ) α)

/-- Embedding rows strictly below level `α` into `Row κ`. -/
def prevToRow {κ : Cardinal.{0}} {α : Level κ}
    (s : Σ β : {β : Level κ // β < α}, RowAt κ β.val) : Row κ :=
  ⟨s.1.val, s.2⟩

theorem prevToRow_injective {κ : Cardinal.{0}} {α : Level κ} :
    Function.Injective (prevToRow (κ := κ) (α := α)) := by
  rintro ⟨⟨β₁, h₁⟩, r₁⟩ ⟨⟨β₂, h₂⟩, r₂⟩ h
  simp only [prevToRow] at h
  cases h
  rfl

/-- The formula `φ_{r,i}` of row `r` for isolated value `i`. -/
noncomputable def Row.formula {κ : Cardinal.{0}} (r : Row κ) (i : ValIdx κ) :
    Formula (Row κ) (ValIdx κ) :=
  ((RowAt.equiv κ r.1 r.2).1 i).map prevToRow

/-- The copy index of row `r`. -/
noncomputable def Row.copy {κ : Cardinal.{0}} (r : Row κ) : CopyIdx κ :=
  (RowAt.equiv κ r.1 r.2).2

theorem Row.level_lt_of_mem_support {κ : Cardinal.{0}} (r : Row κ) (i : ValIdx κ)
    {s : Row κ} (hs : s ∈ (r.formula i).support) :
    s.level < r.level := by
  rw [Row.formula, Formula.mem_support_map] at hs
  obtain ⟨p, _, rfl⟩ := hs
  exact p.1.property

/-- Construct a row at level `α` from a family of formulas whose supports lie strictly below `α`
and a copy index `c`. -/
noncomputable def Row.mkOfLevel {κ : Cardinal.{0}} (α : Level κ)
    (ψ : ValIdx κ → Formula (Row κ) (ValIdx κ))
    (hψ : ∀ i, ∀ s ∈ (ψ i).support, s.level < α)
    (c : CopyIdx κ) : Row κ := by
  classical
  let pull : ValIdx κ → Formula (Σ β : {β : Level κ // β < α}, RowAt κ β.val) (ValIdx κ) :=
    fun i =>
      (ψ i).attach.image fun (cl : {cl // cl ∈ ψ i}) =>
        cl.val.attach.image fun (l : {l // l ∈ cl.val}) =>
          have hlt : l.val.1.level < α := hψ i l.val.1
            (by
              rw [Formula.support]
              exact Finset.mem_biUnion.mpr ⟨cl.val, cl.property,
                Finset.mem_image.mpr ⟨l.val, l.property, rfl⟩⟩)
          (⟨⟨l.val.1.1, hlt⟩, l.val.1.2⟩, l.val.2.1, l.val.2.2)
  exact ⟨α, (RowAt.equiv κ α).symm (pull, c)⟩

theorem Row.level_mkOfLevel {κ : Cardinal.{0}} (α : Level κ)
    (ψ : ValIdx κ → Formula (Row κ) (ValIdx κ))
    (hψ : ∀ i, ∀ s ∈ (ψ i).support, s.level < α)
    (c : CopyIdx κ) :
    (Row.mkOfLevel α ψ hψ c).level = α := rfl

theorem Row.copy_mkOfLevel {κ : Cardinal.{0}} (α : Level κ)
    (ψ : ValIdx κ → Formula (Row κ) (ValIdx κ))
    (hψ : ∀ i, ∀ s ∈ (ψ i).support, s.level < α)
    (c : CopyIdx κ) :
    (Row.mkOfLevel α ψ hψ c).copy = c := by
  unfold Row.copy Row.mkOfLevel
  dsimp only
  rw [Equiv.apply_symm_apply]

theorem Row.mkOfLevel_injective_copy {κ : Cardinal.{0}} (α : Level κ)
    (ψ : ValIdx κ → Formula (Row κ) (ValIdx κ))
    (hψ : ∀ i, ∀ s ∈ (ψ i).support, s.level < α) :
    Function.Injective (Row.mkOfLevel α ψ hψ) := by
  intro c₁ c₂ h
  have := congrArg Row.copy h
  simpa only [copy_mkOfLevel] using this

theorem Row.formula_mkOfLevel_eval {κ : Cardinal.{0}} (α : Level κ)
    (ψ : ValIdx κ → Formula (Row κ) (ValIdx κ))
    (hψ : ∀ i, ∀ s ∈ (ψ i).support, s.level < α)
    (c : CopyIdx κ) (i : ValIdx κ) (x : Row κ → BlankOr (ValIdx κ)) :
    ((Row.mkOfLevel α ψ hψ c).formula i).eval x ↔ (ψ i).eval x := by
  classical
  unfold Row.formula Row.mkOfLevel
  dsimp only
  rw [Equiv.apply_symm_apply, Formula.eval_map]
  simp only [Formula.eval, Finset.mem_image, Finset.mem_attach, true_and, Subtype.exists]
  constructor
  · rintro ⟨_, ⟨cl, hcl, rfl⟩, h⟩
    refine ⟨cl, hcl, fun l hl => ?_⟩
    have hl' := h _ (Finset.mem_image_of_mem _ (Finset.mem_attach cl ⟨l, hl⟩))
    rcases l with ⟨⟨α', r'⟩, j, b⟩
    simpa only [ne_eq, Function.comp_apply, prevToRow] using hl'
  · rintro ⟨cl, hcl, h⟩
    refine ⟨_, ⟨cl, hcl, rfl⟩, fun l' hl' => ?_⟩
    obtain ⟨⟨⟨⟨α', r'⟩, j, b⟩, hl⟩, _, rfl⟩ := Finset.mem_image.mp hl'
    simpa only [Function.comp_apply, prevToRow, ne_eq] using h (⟨α', r'⟩, j, b) hl

theorem Row.support_mkOfLevel_subset {κ : Cardinal.{0}} (α : Level κ)
    (ψ : ValIdx κ → Formula (Row κ) (ValIdx κ))
    (hψ : ∀ i, ∀ s ∈ (ψ i).support, s.level < α)
    (c : CopyIdx κ) (i : ValIdx κ) :
    ((Row.mkOfLevel α ψ hψ c).formula i).support ⊆ (ψ i).support := by
  classical
  intro s hs
  unfold Row.formula Row.mkOfLevel at hs
  dsimp only at hs
  rw [Equiv.apply_symm_apply, Formula.mem_support_map] at hs
  obtain ⟨p, hp, rfl⟩ := hs
  simp only [Formula.support, Finset.mem_biUnion, Finset.mem_image, Finset.mem_attach, true_and,
    Subtype.exists] at hp ⊢
  obtain ⟨_, ⟨cl, hcl, rfl⟩, l', hl', hpEq⟩ := hp
  obtain ⟨⟨⟨⟨α', r'⟩, j, b⟩, hl⟩, _, rfl⟩ := Finset.mem_image.mp hl'
  refine ⟨cl, hcl, (⟨α', r'⟩, j, b), hl, ?_⟩
  have h1 := congrArg prevToRow hpEq
  simpa only [prevToRow] using h1

/-- The set of immediate dependencies of a row `r`. -/
noncomputable def Row.deps {κ : Cardinal.{0}} (r : Row κ) : Set (Row κ) :=
  ⋃ i : ValIdx κ, ((r.formula i).support : Set (Row κ))

theorem Row.mk_deps_le {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (r : Row κ) :
    #(r.deps) ≤ κ := by
  calc #(r.deps)
      ≤ Cardinal.sum (fun i : ValIdx κ => #((r.formula i).support : Set (Row κ))) :=
        Cardinal.mk_iUnion_le_sum_mk
    _ ≤ Cardinal.sum (fun _i : ValIdx κ => ℵ₀) := Cardinal.sum_le_sum _ _ fun i => by
        have hmk : #((r.formula i).support : Set (Row κ)) =
            ((r.formula i).support.card : Cardinal.{0}) := by simp only [SetLike.coe_sort_coe,
                mk_fintype, Fintype.card_coe]
        rw [hmk]
        exact le_of_lt Cardinal.natCast_lt_aleph0
    _ = #(ValIdx κ) * ℵ₀ := by simp only [sum_const, lift_eq_id, mk_out, id_eq]
    _ = κ * ℵ₀ := by rw [mk_valIdx]
    _ = κ := Cardinal.mul_eq_left hκ hκ Cardinal.aleph0_ne_zero

private theorem mk_finset_le_max {α : Type 0} : #(Finset α) ≤ max #α ℵ₀ := by
  by_cases hfin : #α < ℵ₀
  · have : Finite α := Cardinal.lt_aleph0_iff_finite.mp hfin
    let : Fintype α := Fintype.ofFinite α
    exact le_of_lt (lt_of_lt_of_le (Cardinal.lt_aleph0_of_finite (Finset α)) (le_max_right _ _))
  · push Not at hfin
    rw [max_eq_left hfin]
    have : Infinite α := Cardinal.infinite_iff.mpr hfin
    exact le_of_eq (Cardinal.mk_finset_of_infinite α)

theorem mk_rowAt_le (hκ : ℵ₀ ≤ κ) (α : Level κ) : #(RowAt κ α) ≤ lambdaCard κ := by
  refine WellFounded.induction (C := fun α => #(RowAt κ α) ≤ lambdaCard κ)
    wellFounded_lt α fun α ih => ?_
  have hlam : ℵ₀ ≤ lambdaCard κ := aleph0_le_lambdaCard κ hκ
  have hprev : #(Σ β : {β : Level κ // β < α}, RowAt κ β.val) ≤ lambdaCard κ := by
    rw [Cardinal.mk_sigma]
    calc Cardinal.sum (fun β : {β : Level κ // β < α} => #(RowAt κ β.val))
        ≤ Cardinal.sum (fun _β : {β : Level κ // β < α} => lambdaCard κ) :=
          Cardinal.sum_le_sum _ _ fun β => ih β.val β.property
      _ = #{β : Level κ // β < α} * lambdaCard κ := by simp only [sum_const, lift_eq_id, id_eq]
      _ ≤ κ * lambdaCard κ := by gcongr; exact mk_Iio_level κ α
      _ ≤ lambdaCard κ * lambdaCard κ := by gcongr; exact le_of_lt (kappa_lt_lambdaCard κ)
      _ = lambdaCard κ := Cardinal.mul_eq_self hlam
  have hlit : #((Σ β : {β : Level κ // β < α}, RowAt κ β.val) × ValIdx κ × Bool) ≤
      lambdaCard κ := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id, mk_valIdx, Cardinal.mk_bool]
    have h1 : κ * 2 ≤ lambdaCard κ := by
      calc κ * 2 ≤ lambdaCard κ * lambdaCard κ := by
            gcongr
            · exact le_of_lt (kappa_lt_lambdaCard κ)
            · exact le_trans (le_of_lt (Cardinal.natCast_lt_aleph0 (n := 2))) hlam
        _ = lambdaCard κ := Cardinal.mul_eq_self hlam
    calc #(Σ β : {β : Level κ // β < α}, RowAt κ β.val) * (κ * 2)
        ≤ lambdaCard κ * lambdaCard κ := by gcongr
      _ = lambdaCard κ := Cardinal.mul_eq_self hlam
  have hform : #(Formula (Σ β : {β : Level κ // β < α}, RowAt κ β.val) (ValIdx κ)) ≤
      lambdaCard κ := by
    have hclause : #(Finset ((Σ β : {β : Level κ // β < α}, RowAt κ β.val) × ValIdx κ × Bool)) ≤
        lambdaCard κ :=
      mk_finset_le_max.trans (max_le hlit hlam)
    exact mk_finset_le_max.trans (max_le hclause hlam)
  rw [Cardinal.mk_congr (RowAt.equiv κ α), Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
    Cardinal.mk_pi, mk_copyIdx]
  have hpi : Cardinal.prod (fun _i : ValIdx κ =>
      #(Formula (Σ β : {β : Level κ // β < α}, RowAt κ β.val) (ValIdx κ))) ≤ lambdaCard κ := by
    calc Cardinal.prod (fun _i : ValIdx κ =>
          #(Formula (Σ β : {β : Level κ // β < α}, RowAt κ β.val) (ValIdx κ)))
        ≤ Cardinal.prod (fun _i : ValIdx κ => lambdaCard κ) :=
          Cardinal.prod_le_prod _ _ fun _ => hform
      _ = (lambdaCard κ) ^ #(ValIdx κ) := by simp only [prod_const, lift_eq_id, id_eq, mk_out]
      _ = (lambdaCard κ) ^ κ := by rw [mk_valIdx]
      _ = lambdaCard κ := lambdaCard_power_kappa κ hκ
  calc Cardinal.prod _ * lambdaCard κ
      ≤ lambdaCard κ * lambdaCard κ := by gcongr
    _ = lambdaCard κ := Cardinal.mul_eq_self hlam

theorem mk_row (hκ : ℵ₀ ≤ κ) : #(Row κ) = lambdaCard κ := by
  apply le_antisymm
  · rw [Row, Cardinal.mk_sigma]
    have hlam : ℵ₀ ≤ lambdaCard κ := aleph0_le_lambdaCard κ hκ
    calc Cardinal.sum (fun α : Level κ => #(RowAt κ α))
        ≤ Cardinal.sum (fun _α : Level κ => lambdaCard κ) :=
          Cardinal.sum_le_sum _ _ fun α => mk_rowAt_le κ hκ α
      _ = #(Level κ) * lambdaCard κ := by simp only [sum_const, lift_eq_id, mk_toType, card_ord,
          id_eq]
      _ = Order.succ κ * lambdaCard κ := by rw [mk_level]
      _ ≤ lambdaCard κ * lambdaCard κ := by gcongr; exact succ_le_lambdaCard κ
      _ = lambdaCard κ := Cardinal.mul_eq_self hlam
  · have hne : Nonempty (Level κ) := by
      rw [← Cardinal.mk_ne_zero_iff, mk_level]
      exact (lt_of_le_of_lt zero_le (Order.lt_succ κ)).ne'
    obtain ⟨α₀⟩ := hne
    have hpsi : ∀ i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
        s.level < α₀ := by
      intro i s hs
      simp only [Formula.support_top, Finset.notMem_empty] at hs
    rw [← mk_copyIdx κ]
    exact Cardinal.mk_le_of_injective (Row.mkOfLevel_injective_copy α₀ (fun _ => Formula.top) hpsi)

/-! ### 4. Closed sets of rows, dependency closure, and spaces `XSub` / `RowSpace` -/

/-- A set of rows `A` is closed under dependencies if it contains every dependency of every row
in `A`. -/
def IsClosedSet {κ : Cardinal.{0}} (A : Set (Row κ)) : Prop :=
  ∀ r ∈ A, r.deps ⊆ A

theorem isClosedSet_empty {κ : Cardinal.{0}} : IsClosedSet (∅ : Set (Row κ)) :=
  fun _ h => h.elim

theorem isClosedSet_univ {κ : Cardinal.{0}} : IsClosedSet (Set.univ : Set (Row κ)) :=
  fun _ _ _ _ => mem_univ _

theorem isClosedSet_iUnion {κ : Cardinal.{0}} {ι : Sort*} {A : ι → Set (Row κ)}
    (hA : ∀ i, IsClosedSet (A i)) : IsClosedSet (⋃ i, A i) := by
  intro r hr s hs
  obtain ⟨i, hri⟩ := mem_iUnion.mp hr
  exact mem_iUnion.mpr ⟨i, hA i r hri hs⟩

theorem isClosedSet_insert {κ : Cardinal.{0}} {A : Set (Row κ)} {r : Row κ}
    (hA : IsClosedSet A) (hr : r.deps ⊆ A) : IsClosedSet (insert r A) := by
  intro s hs
  rcases mem_insert_iff.mp hs with rfl | hsA
  · exact hr.trans (subset_insert s A)
  · exact (hA s hsA).trans (subset_insert r A)

/-- `n`-step dependency expansion of a set of rows. -/
noncomputable def depStep {κ : Cardinal.{0}} : ℕ → Set (Row κ) → Set (Row κ)
  | 0, S => S
  | n + 1, S => depStep n S ∪ ⋃ r ∈ depStep n S, r.deps

/-- The dependency closure of a single row `r`. -/
noncomputable def depClosure {κ : Cardinal.{0}} (r : Row κ) : Set (Row κ) :=
  ⋃ n : ℕ, depStep n {r}

theorem mem_depClosure_self {κ : Cardinal.{0}} (r : Row κ) : r ∈ depClosure r :=
  mem_iUnion.mpr ⟨0, mem_singleton r⟩

theorem isClosedSet_depClosure {κ : Cardinal.{0}} (r : Row κ) : IsClosedSet (depClosure r) := by
  intro s hs t ht
  obtain ⟨n, hsn⟩ := mem_iUnion.mp hs
  exact mem_iUnion.mpr ⟨n + 1, Or.inr (mem_iUnion₂.mpr ⟨s, hsn, ht⟩)⟩

theorem mk_depClosure_le {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (r : Row κ) :
    #(depClosure r) ≤ κ := by
  have hstep : ∀ n : ℕ, #(depStep n {r}) ≤ κ := by
    intro n
    induction n with
    | zero =>
      simp only [depStep, Cardinal.mk_singleton]
      exact le_trans (le_of_lt (Cardinal.natCast_lt_aleph0 (n := 1))) hκ
    | succ n ih =>
      simp only [depStep]
      have h2 : #(⋃ s ∈ depStep n {r}, s.deps) ≤ κ := by
        rw [biUnion_eq_iUnion]
        calc #(⋃ s : depStep n {r}, s.val.deps)
            ≤ Cardinal.sum (fun s : depStep n {r} => #(s.val.deps)) :=
              Cardinal.mk_iUnion_le_sum_mk
          _ ≤ Cardinal.sum (fun _s : depStep n {r} => κ) :=
              Cardinal.sum_le_sum _ _ fun s => Row.mk_deps_le hκ s.val
          _ = #(depStep n {r}) * κ := by simp only [sum_const, lift_eq_id, id_eq]
          _ ≤ κ * κ := by gcongr
          _ = κ := Cardinal.mul_eq_self hκ
      calc #((depStep n {r} ∪ ⋃ s ∈ depStep n {r}, s.deps) : Set (Row κ))
          ≤ #(depStep n {r}) + #(⋃ s ∈ depStep n {r}, s.deps) := Cardinal.mk_union_le _ _
        _ ≤ κ + κ := add_le_add ih h2
        _ = κ := Cardinal.add_eq_self hκ
  calc #(depClosure r)
      ≤ Cardinal.sum (fun n : ℕ => #(depStep n {r})) := Cardinal.mk_iUnion_le_sum_mk
    _ ≤ Cardinal.sum (fun _n : ℕ => κ) := Cardinal.sum_le_sum _ _ hstep
    _ = ℵ₀ * κ := by simp only [sum_const, lift_eq_id, mk_eq_aleph0, id_eq]
    _ = κ := Cardinal.mul_eq_right hκ hκ Cardinal.aleph0_ne_zero

/-- Extend a partial tuple `x : A → BlankOr (ValIdx κ)` to all of `Row κ` by setting rows
outside `A` to `BlankOr.blank`. -/
noncomputable def extendBlank {κ : Cardinal.{0}} {A : Set (Row κ)}
    (x : A → BlankOr (ValIdx κ)) : Row κ → BlankOr (ValIdx κ) := by
  classical
  exact fun r => if hr : r ∈ A then x ⟨r, hr⟩ else BlankOr.blank

@[simp]
theorem extendBlank_of_mem {κ : Cardinal.{0}} {A : Set (Row κ)}
    (x : A → BlankOr (ValIdx κ)) {r : Row κ} (hr : r ∈ A) :
    extendBlank x r = x ⟨r, hr⟩ := by
  classical
  simp only [extendBlank, hr, ↓reduceDIte]

@[simp]
theorem extendBlank_of_not_mem {κ : Cardinal.{0}} {A : Set (Row κ)}
    (x : A → BlankOr (ValIdx κ)) {r : Row κ} (hr : r ∉ A) :
    extendBlank x r = BlankOr.blank := by
  classical
  simp only [extendBlank, hr, ↓reduceDIte]

/-- The full space `X = RowSpace κ ⊆ (Row κ → BlankOr (ValIdx κ))`. -/
abbrev RowSpace (κ : Cardinal.{0}) : Type 0 :=
  {x : Row κ → BlankOr (ValIdx κ) //
    ∀ (r : Row κ) (i : ValIdx κ), x r = BlankOr.val i → (r.formula i).eval x}

/-- The space `X_A` defined by the rows in `A` alone (for closed `A`). -/
abbrev XSub (κ : Cardinal.{0}) (A : Set (Row κ)) : Type 0 :=
  {x : A → BlankOr (ValIdx κ) //
    ∀ (r : A) (i : ValIdx κ), x r = BlankOr.val i → (r.val.formula i).eval (extendBlank x)}

/-- The all-blank point of `RowSpace κ`. -/
def RowSpace.allBlank (κ : Cardinal.{0}) : RowSpace κ :=
  ⟨fun _ => BlankOr.blank, fun _ i h => (BlankOr.blank_ne_val i h).elim⟩

instance (κ : Cardinal.{0}) : Nonempty (RowSpace κ) := ⟨RowSpace.allBlank κ⟩

theorem isClosed_rowSpace_set (κ : Cardinal.{0}) :
    IsClosed {x : Row κ → BlankOr (ValIdx κ) |
      ∀ (r : Row κ) (i : ValIdx κ), x r = BlankOr.val i → (r.formula i).eval x} := by
  have heq : {x : Row κ → BlankOr (ValIdx κ) |
      ∀ (r : Row κ) (i : ValIdx κ), x r = BlankOr.val i → (r.formula i).eval x} =
      ⋂ r : Row κ, ⋂ i : ValIdx κ,
        ({x | x r = BlankOr.val i} ∩ {x | (r.formula i).eval x}ᶜ)ᶜ := by
    ext x
    simp only [mem_ofPred_eq, mem_iInter, mem_compl_iff, mem_inter_iff, not_and, not_not]
  rw [heq]
  refine isClosed_iInter fun r => isClosed_iInter fun i => ?_
  rw [isClosed_compl_iff]
  exact ((BlankOr.isClopen_singleton_val i).preimage (continuous_apply r)).isOpen.inter
    (Formula.isClopen_eval (r.formula i)).compl.isOpen

instance (κ : Cardinal.{0}) : CompactSpace (RowSpace κ) :=
  isCompact_iff_compactSpace.mp (isClosed_rowSpace_set κ).isCompact

theorem isClosed_xSub_set {κ : Cardinal.{0}} {A : Set (Row κ)} :
    IsClosed {x : A → BlankOr (ValIdx κ) |
      ∀ (r : A) (i : ValIdx κ), x r = BlankOr.val i → (r.val.formula i).eval (extendBlank x)} := by
  have hcont_ext : Continuous (extendBlank (κ := κ) (A := A)) := by
    rw [continuous_pi_iff]
    intro r
    by_cases hr : r ∈ A
    · have : (fun x : A → BlankOr (ValIdx κ) => extendBlank x r) = fun x => x ⟨r, hr⟩ := by
        ext x; exact extendBlank_of_mem x hr
      rw [this]
      exact continuous_apply (⟨r, hr⟩ : A)
    · have : (fun x : A → BlankOr (ValIdx κ) => extendBlank x r) = fun _ => BlankOr.blank := by
        ext x; exact extendBlank_of_not_mem x hr
      rw [this]
      exact continuous_const
  have heq : {x : A → BlankOr (ValIdx κ) |
      ∀ (r : A) (i : ValIdx κ), x r = BlankOr.val i → (r.val.formula i).eval (extendBlank x)} =
      ⋂ r : A, ⋂ i : ValIdx κ,
        ({x | x r = BlankOr.val i} ∩ {x | (r.val.formula i).eval (extendBlank x)}ᶜ)ᶜ := by
    ext x
    simp only [mem_ofPred_eq, mem_iInter, mem_compl_iff, mem_inter_iff, not_and, not_not]
  rw [heq]
  refine isClosed_iInter fun r => isClosed_iInter fun i => ?_
  rw [isClosed_compl_iff]
  exact ((BlankOr.isClopen_singleton_val i).preimage (continuous_apply r)).isOpen.inter
    ((Formula.isClopen_eval (r.val.formula i)).compl.isOpen.preimage hcont_ext)

instance compactSpace_xSub {κ : Cardinal.{0}} {A : Set (Row κ)} :
    CompactSpace (XSub κ A) :=
  isCompact_iff_compactSpace.mp isClosed_xSub_set.isCompact

/-- Restrict a point of `RowSpace κ` to `XSub κ A` for a closed set `A`. -/
def restrictFromFull {κ : Cardinal.{0}} {A : Set (Row κ)} (hA : IsClosedSet A)
    (x : RowSpace κ) : XSub κ A :=
  ⟨fun r => x.val r.val, fun r i hri => by
    have hsat := x.property r.val i hri
    refine (Formula.eval_congr (r.val.formula i) ?_).mp hsat
    intro s hs
    have hsA : s ∈ A := hA r.val r.property (mem_iUnion.mpr ⟨i, hs⟩)
    simp only [extendBlank_of_mem _ hsA]⟩

/-- Restrict a point of `XSub κ B` to `XSub κ A` for nested closed sets `A ⊆ B`. -/
def restrictSub {κ : Cardinal.{0}} {A B : Set (Row κ)} (hA : IsClosedSet A) (hAB : A ⊆ B)
    (x : XSub κ B) : XSub κ A :=
  ⟨fun r => x.val ⟨r.val, hAB r.property⟩, fun r i hri => by
    have hsat := x.property ⟨r.val, hAB r.property⟩ i hri
    refine (Formula.eval_congr (r.val.formula i) ?_).mp hsat
    intro s hs
    have hsA : s ∈ A := hA r.val r.property (mem_iUnion.mpr ⟨i, hs⟩)
    simp only [extendBlank_of_mem _ (hAB hsA), extendBlank_of_mem _ hsA]⟩

theorem continuous_restrictSub {κ : Cardinal.{0}} {A B : Set (Row κ)} (hA : IsClosedSet A)
    (hAB : A ⊆ B) : Continuous (restrictSub hA hAB) := by
  refine Continuous.subtype_mk ?_ _
  rw [continuous_pi_iff]
  intro r
  exact (continuous_apply (⟨r.val, hAB r.property⟩ : B)).comp continuous_subtypeVal

/-- The homeomorphism `XSub κ Set.univ ≃ₜ RowSpace κ`. -/
def xSubUnivHomeomorph (κ : Cardinal.{0}) : XSub κ Set.univ ≃ₜ RowSpace κ where
  toFun x := ⟨fun r => x.val ⟨r, mem_univ r⟩, fun r i hri => by
    have hsat := x.property ⟨r, mem_univ r⟩ i hri
    have heq : extendBlank x.val = fun s => x.val ⟨s, mem_univ s⟩ := by
      ext s; exact extendBlank_of_mem x.val (mem_univ s)
    rwa [heq] at hsat⟩
  invFun x := restrictFromFull isClosedSet_univ x
  left_inv x := by ext r; rfl
  right_inv x := by ext r; rfl
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    rw [continuous_pi_iff]
    intro r
    exact (continuous_apply (⟨r, mem_univ r⟩ : (Set.univ : Set (Row κ)))).comp continuous_subtypeVal
  continuous_invFun := by
    refine Continuous.subtype_mk ?_ _
    rw [continuous_pi_iff]
    intro r
    exact (continuous_apply r.val).comp continuous_subtypeVal

/-! ### 5. Availability of rows -/

/-- For any closed set `A` and any clopen subset `U ⊆ XSub κ A`, there is a finite DNF formula `φ`
over `Row κ` whose support is contained in `A` and whose evaluation on `extendBlank x` agrees with
membership in `U`. -/
theorem exists_formula_on_xSub {κ : Cardinal.{0}} {A : Set (Row κ)}
    {U : Set (XSub κ A)} (hU : IsClopen U) :
    ∃ φ : Formula (Row κ) (ValIdx κ),
      (∀ s ∈ φ.support, s ∈ A) ∧
      ∀ x : XSub κ A, φ.eval (extendBlank x.val) ↔ x ∈ U := by
  obtain ⟨φ₀, hφ₀⟩ := Formula.exists_formula_of_isClopen_subtype isClosed_xSub_set.isCompact hU
  let φ : Formula (Row κ) (ValIdx κ) := φ₀.map Subtype.val
  refine ⟨φ, ?_, ?_⟩
  · intro s hs
    rw [Formula.mem_support_map] at hs
    obtain ⟨a, _, rfl⟩ := hs
    exact a.property
  · intro x
    rw [Formula.eval_map]
    have hcomp : extendBlank x.val ∘ (Subtype.val : A → Row κ) = x.val := by
      ext a
      exact extendBlank_of_mem x.val a.property
    rw [hcomp]
    exact hφ₀ x

/-- **Availability of rows**: given a closed set `A` and a family `G : ValIdx κ → Set (XSub κ A)`
of clopen sets, there are `2^κ` distinct rows whose dependencies lie in `A` and whose formulas
implement `G`. -/
theorem exists_fresh_rows {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {A : Set (Row κ)}
    (G : ValIdx κ → Set (XSub κ A)) (hG : ∀ i, IsClopen (G i)) :
    ∃ f : CopyIdx κ → Row κ,
      Function.Injective f ∧
      ∀ c : CopyIdx κ,
        (f c).deps ⊆ A ∧
        ∀ (i : ValIdx κ) (x : XSub κ A), ((f c).formula i).eval (extendBlank x.val) ↔ x ∈ G i := by
  have hrep : ∀ i : ValIdx κ, ∃ φ : Formula (Row κ) (ValIdx κ),
      (∀ s ∈ φ.support, s ∈ A) ∧ ∀ x : XSub κ A, φ.eval (extendBlank x.val) ↔ x ∈ G i :=
    fun i => exists_formula_on_xSub (hG i)
  choose ψ hψ_sub hψ_eval using hrep
  let S : Set (Level κ) := ⋃ i : ValIdx κ, Row.level '' ((ψ i).support : Set (Row κ))
  have hS : #S ≤ κ := by
    calc #S
        ≤ Cardinal.sum (fun i : ValIdx κ => #(Row.level '' ((ψ i).support : Set (Row κ)))) :=
          Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun i : ValIdx κ => #((ψ i).support : Set (Row κ))) :=
          Cardinal.sum_le_sum _ _ fun i => Cardinal.mk_image_le
      _ ≤ Cardinal.sum (fun _i : ValIdx κ => ℵ₀) := Cardinal.sum_le_sum _ _ fun i => by
          have hmk : #((ψ i).support : Set (Row κ)) = ((ψ i).support.card : Cardinal.{0}) := by simp
          rw [hmk]
          exact le_of_lt Cardinal.natCast_lt_aleph0
      _ = #(ValIdx κ) * ℵ₀ := by simp only [sum_const, lift_eq_id, mk_out, id_eq]
      _ = κ * ℵ₀ := by rw [mk_valIdx]
      _ = κ := Cardinal.mul_eq_left hκ hκ Cardinal.aleph0_ne_zero
  obtain ⟨α, hα⟩ := exists_level_gt_of_card_le κ hκ hS
  have hψ_lt : ∀ i, ∀ s ∈ (ψ i).support, s.level < α := by
    intro i s hs
    exact hα s.level (mem_iUnion.mpr ⟨i, s, hs, rfl⟩)
  refine ⟨Row.mkOfLevel α ψ hψ_lt, Row.mkOfLevel_injective_copy α ψ hψ_lt, fun c => ⟨?_, ?_⟩⟩
  · intro s hs
    obtain ⟨i, hsi⟩ := mem_iUnion.mp hs
    exact hψ_sub i s (Row.support_mkOfLevel_subset α ψ hψ_lt c i hsi)
  · intro i x
    rw [Row.formula_mkOfLevel_eval]
    exact hψ_eval i x

/-- Pick a single fresh row outside a forbidden set `E` of size `< 2^κ`. -/
theorem exists_fresh_row {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {A E : Set (Row κ)}
    (hE : #E < lambdaCard κ) (G : ValIdx κ → Set (XSub κ A)) (hG : ∀ i, IsClopen (G i)) :
    ∃ r : Row κ, r ∉ E ∧ r.deps ⊆ A ∧
      ∀ (i : ValIdx κ) (x : XSub κ A), (r.formula i).eval (extendBlank x.val) ↔ x ∈ G i := by
  obtain ⟨f, hf_inj, hf_prop⟩ := exists_fresh_rows hκ G hG
  have hnot : ¬ range f ⊆ E := by
    intro hsub
    have hle : #(range f) ≤ #E := Cardinal.mk_le_mk_of_subset hsub
    rw [Cardinal.mk_range_eq f hf_inj, mk_copyIdx] at hle
    exact not_lt_of_ge hle hE
  obtain ⟨r, ⟨c, rfl⟩, hrE⟩ := Set.not_subset.mp hnot
  exact ⟨f c, hrE, (hf_prop c).1, (hf_prop c).2⟩

/-- Pick a `ValIdx κ`-indexed family of distinct fresh rows outside `E` (when `#E < 2^κ`). -/
theorem exists_fresh_row_family {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {A E : Set (Row κ)}
    (hE : #E < lambdaCard κ) (G : ValIdx κ → Set (XSub κ A))
    (hG : ∀ i, IsClopen (G i)) :
    ∃ a : ValIdx κ → Row κ,
      Function.Injective a ∧
      (∀ i, a i ∉ E) ∧
      (∀ i, (a i).deps ⊆ A) ∧
      ∀ i j (x : XSub κ A), ((a i).formula j).eval (extendBlank x.val) ↔ x ∈ G j := by
  obtain ⟨f, hf_inj, hf_prop⟩ := exists_fresh_rows hκ G hG
  have hdiff : lambdaCard κ ≤ #(range f \ E : Set (Row κ)) := by
    by_contra hlt
    push Not at hlt
    have hcov : range f ⊆ (range f \ E) ∪ E := fun r hr => by
      by_cases hrE : r ∈ E
      · exact Or.inr hrE
      · exact Or.inl ⟨hr, hrE⟩
    have hle : #(range f) ≤ #(range f \ E : Set (Row κ)) + #E :=
      (Cardinal.mk_le_mk_of_subset hcov).trans (Cardinal.mk_union_le _ _)
    rw [Cardinal.mk_range_eq f hf_inj, mk_copyIdx] at hle
    exact not_le_of_gt (Cardinal.add_lt_of_lt (aleph0_le_lambdaCard κ hκ) hlt hE) hle
  have hkle : #(ValIdx κ) ≤ #(range f \ E : Set (Row κ)) := by
    rw [mk_valIdx]
    exact (le_of_lt (kappa_lt_lambdaCard κ)).trans hdiff
  obtain ⟨g⟩ := (Cardinal.le_def _ _).mp hkle
  refine ⟨fun i => (g i).val, fun i j h => g.injective (Subtype.ext h), fun i => (g i).property.2,
    ?_, ?_⟩
  · intro i
    dsimp only
    obtain ⟨c, hc⟩ := (g i).property.1
    rw [← hc]
    exact (hf_prop c).1
  · intro i j x
    dsimp only
    obtain ⟨c, hc⟩ := (g i).property.1
    rw [← hc]
    exact (hf_prop c).2 j x

end Construction

end TopologyByExample.HomogeneousCellularity

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.RealPower
section _Consolidated_002

/-!
# The countable power of the real line

The space `ℕ → ℝ` of all real sequences with the product topology. Its row of properties follows
from the transfer theorems of the countable power; this file proves the result about it shown on
its page:

* `TopologyByExample.RealPower.exists_isEmbedding`: every separable metrizable space embeds in it.

The embedding is the composite of an embedding in the Hilbert cube `ℕ → unitInterval` (Mathlib's
`Metric.PiNatEmbed.exists_embedding_to_hilbert_cube`, through the distances to a dense sequence)
with the inclusion of the Hilbert cube in `ℕ → ℝ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology TopologicalSpace

namespace TopologyByExample

namespace RealPower

/-- Every separable metrizable space embeds in the countable power `ℕ → ℝ` of the real line. -/
theorem exists_isEmbedding (X : Type*) [TopologicalSpace X] [MetrizableSpace X]
    [SeparableSpace X] : ∃ F : X → ℕ → ℝ, IsEmbedding F := by
  let := metrizableSpaceMetric X
  obtain ⟨F, hF⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := X)
  exact ⟨fun x n ↦ (F x n : ℝ), (IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal).comp hF⟩

end RealPower

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.ThinTopology
section _Consolidated_003

/-!
# Refining a topology while preserving selected ultrafilter limits

Make every set belonging to all the selected ultrafilters open. If some selected
ultrafilter contains each nonempty open set, then intersecting an old open with
such a set leaves its closure unchanged. On the other hand, for a countable
family of free ultrafilters every infinite set contains an infinite subset missed
by all of them. This subset is closed and discrete in the refinement.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Spaces.ThinTopology

variable {X : Type*} (F : Set (Ultrafilter X))

/-- Every selected ultrafilter contains this set. -/
def Large (S : Set X) : Prop := ∀ p ∈ F, S ∈ p

/-- All the selected ultrafilters contain the cofinite filter. -/
def Free : Prop := ∀ p ∈ F, (p : Filter X) ≤ cofinite

theorem large_univ : Large F univ := fun _ _ ↦ univ_mem

private theorem split (p : Ultrafilter X) (S : {s : Set X // s.Infinite}) :
    ∃ T : {s : Set X // s.Infinite},
      T.val ⊆ S.val ∧ T.valᶜ ∈ p ∧ (S.val \ T.val).Nonempty := by
  let e := S.property.natEmbedding _
  let f (n : ℕ) := (e n).val
  have hf : Function.Injective f := fun _ _ h ↦ e.injective (Subtype.ext h)
  let E := range fun n ↦ f (2 * n)
  let O := range fun n ↦ f (2 * n + 1)
  have hE : E.Infinite :=
    infinite_range_of_injective fun i j h ↦ by have := hf h; omega
  have hO : O.Infinite :=
    infinite_range_of_injective fun i j h ↦ by have := hf h; omega
  have he : E ⊆ S.val := range_subset_iff.mpr fun _ ↦ (e _).property
  have ho : O ⊆ S.val := range_subset_iff.mpr fun _ ↦ (e _).property
  have hd : Disjoint E O := by
    apply Set.disjoint_left.mpr
    rintro _ ⟨i, rfl⟩ ⟨j, h⟩
    have := hf h
    omega
  rcases p.mem_or_compl_mem E with h | h
  · obtain ⟨x, hx⟩ := hE.nonempty
    exact ⟨⟨O, hO⟩, ho, mem_of_superset h (Set.disjoint_left.mp hd),
      x, he hx, Set.disjoint_left.mp hd hx⟩
  obtain ⟨x, hx⟩ := hO.nonempty
  exact ⟨⟨E, hE⟩, he, h, x, ho hx, Set.disjoint_left.mp hd.symm hx⟩

/-- Thin an infinite set by taking a diagonal through a decreasing sequence of
infinite subsets, each missed by the next ultrafilter. -/
theorem thin (hc : F.Countable) (hf : Free F) {K : Set X} (hi : K.Infinite) :
    ∃ A ⊆ K, A.Infinite ∧ Large F Aᶜ := by
  rcases F.eq_empty_or_nonempty with h | h
  · exact ⟨K, Subset.rfl, hi, fun p hp ↦ (notMem_empty p (h ▸ hp)).elim⟩
  obtain ⟨p, hp⟩ := hc.exists_eq_range h
  choose step hs using split (X := X)
  let S : ℕ → {s : Set X // s.Infinite} :=
    Nat.rec ⟨K, hi⟩ fun n s ↦ step (p n) s
  have hm : Antitone fun n ↦ (S n).val :=
    antitone_nat_of_succ_le fun n ↦ (hs (p n) (S n)).1
  have hd (n : ℕ) : ((S n).val \ (S (n+1)).val).Nonempty := (hs (p n) (S n)).2.2
  choose f hmem using hd
  have hne {i j : ℕ} (hij : i < j) : f i ≠ f j := by
    intro he
    exact (hmem i).2 (he.symm ▸ hm hij (hmem j).1)
  have hinj : Function.Injective f := by
    intro i j hij
    exact le_antisymm (le_of_not_gt fun h ↦ hne h hij.symm) (le_of_not_gt fun h ↦ hne h hij)
  refine ⟨range f, range_subset_iff.mpr fun n ↦ hm (Nat.zero_le n) (hmem n).1,
    infinite_range_of_injective hinj, ?_⟩
  intro u hu
  rw [hp] at hu
  obtain ⟨n, rfl⟩ := hu
  have hu : p n ∈ F := hp.symm ▸ mem_range_self n
  have ht : (S (n+1)).valᶜ ∈ p n := (hs (p n) (S n)).2.1
  have hfin := ((Finset.range (n+1)).finite_toSet.image f).compl_mem_cofinite
  refine mem_of_superset (inter_mem ht (hf _ hu hfin)) ?_
  rintro _ ⟨hx, hy⟩ ⟨i, rfl⟩
  rcases le_or_gt (n+1) i with hle | hlt
  · exact hx (hm hle (hmem i).1)
  exact hy ⟨i, Finset.mem_range.mpr hlt, rfl⟩

variable [TopologicalSpace X]

/-- Every nonempty open belongs to some selected ultrafilter. -/
def Hits : Prop := ∀ U : Set X, IsOpen U → U.Nonempty → ∃ p ∈ F, U ∈ p

/-- In a countable nontrivial connected Hausdorff space take one free ultrafilter
converging to each point. -/
theorem exists_hits (X : Type*) [TopologicalSpace X] [T2Space X] [PreconnectedSpace X]
    [Nontrivial X] [Countable X] :
    ∃ F : Set (Ultrafilter X), F.Countable ∧ Free F ∧ Hits F := by
  let : ConnectedSpace X := connectedSpace_iff_univ.mpr ⟨univ_nonempty, isPreconnected_univ⟩
  let f (x : X) := Ultrafilter.of (𝓝[≠] x)
  refine ⟨range f, countable_range _, ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact (Ultrafilter.of_le _).trans (nhdsNE_le_cofinite x)
  rintro U hu ⟨x, hx⟩
  exact ⟨f x, mem_range_self x,
    Ultrafilter.of_le _ (mem_nhdsWithin_of_mem_nhds (hu.mem_nhds hx))⟩

/-- A basic open set is an old open set intersected with a large set. -/
@[instance_reducible] def topology : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ V S : Set X,
    IsOpen V ∧ x ∈ V ∧ Large F S ∧ x ∈ S ∧ V ∩ S ⊆ U
  isOpen_univ x hx := ⟨univ, univ, isOpen_univ, hx, large_univ F, hx, subset_univ _⟩
  isOpen_inter _ _ hU hW x hx := by
    obtain ⟨V, S, hv, hxv, hs, hxs, hi⟩ := hU x hx.1
    obtain ⟨V', S', hv', hxv', hs', hxs', hi'⟩ := hW x hx.2
    exact ⟨V ∩ V', S ∩ S', hv.inter hv', ⟨hxv, hxv'⟩,
      fun p hp ↦ inter_mem (hs p hp) (hs' p hp), ⟨hxs, hxs'⟩,
      fun _ h ↦ ⟨hi ⟨h.1.1, h.2.1⟩, hi' ⟨h.1.2, h.2.2⟩⟩⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨V, S, hv, hxv, hs, hxs, hi⟩ := h U hu x hxu
    exact ⟨V, S, hv, hxv, hs, hxs, hi.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_iff {U : Set X} :
    @IsOpen X (topology F) U ↔ ∀ x ∈ U, ∃ V S : Set X,
      IsOpen V ∧ x ∈ V ∧ Large F S ∧ x ∈ S ∧ V ∩ S ⊆ U :=
  Iff.rfl

theorem isOpen {U : Set X} (hu : IsOpen U) : @IsOpen X (topology F) U :=
  (isOpen_iff F).mpr fun x hx ↦ ⟨U, univ, hu, hx, large_univ F, mem_univ x, inter_subset_left⟩

theorem t2 [T2Space X] : @T2Space X (topology F) := by
  refine @T2Space.mk X (topology F) ?_
  intro x y h
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation h
  exact ⟨U, V, isOpen F hu, isOpen F hv, hx, hy, hd⟩

/-- A map preserving the family of ultrafilters stays continuous in the refinement. -/
theorem continuous {f : X → X} (hc : Continuous f) (hm : ∀ p ∈ F, p.map f ∈ F) :
    @Continuous X X (topology F) (topology F) f := by
  rw [continuous_def]
  intro U hu
  refine (isOpen_iff F).mpr fun x hx ↦ ?_
  obtain ⟨V, S, hv, hxv, hs, hxs, hi⟩ := (isOpen_iff F).mp hu (f x) hx
  exact ⟨f ⁻¹' V, f ⁻¹' S, hv.preimage hc, hxv,
    fun p hp ↦ Ultrafilter.mem_map.mp (hs _ (hm p hp)), hxs, fun _ h ↦ hi h⟩

/-- The selected ultrafilters retain their limits. -/
theorem le_nhds {p : Ultrafilter X} (hp : p ∈ F) {x : X} (hl : (p : Filter X) ≤ 𝓝 x) :
    (p : Filter X) ≤ @nhds X (topology F) x := by
  rw [@le_nhds_iff X (topology F)]
  intro U hx hu
  obtain ⟨V, S, hv, hxv, hs, _, hi⟩ := (isOpen_iff F).mp hu x hx
  exact mem_of_superset (inter_mem (hl (hv.mem_nhds hxv)) (hs p hp)) hi

/-- A refined basic open has exactly the old closure of its open factor. -/
theorem closure_eq (hh : Hits F) {V S : Set X} (hv : IsOpen V) (hs : Large F S) :
    @closure X (topology F) (V ∩ S) = closure V := by
  ext x
  rw [@mem_closure_iff X (topology F), mem_closure_iff]
  constructor
  · intro h U hu hx
    obtain ⟨y, hy, hyv, _⟩ := h U (isOpen F hu) hx
    exact ⟨y, hy, hyv⟩
  intro h U hu hx
  obtain ⟨W, T, hw, hxw, ht, _, hi⟩ := (isOpen_iff F).mp hu x hx
  obtain ⟨p, hp, hpw⟩ := hh _ (hw.inter hv) (h W hw hxw)
  obtain ⟨y, ⟨hyw, hyv⟩, hyt, hys⟩ :=
    Ultrafilter.nonempty_of_mem (inter_mem hpw (inter_mem (ht p hp) (hs p hp)))
  exact ⟨y, hi ⟨hyw, hyt⟩, hyv, hys⟩

/-- Two points have intersecting closures of every pair of neighbourhoods in
the original topology if and only if they do in the refinement. -/
theorem touch_iff (hh : Hits F) (x y : X) :
    (∀ U V : Set X, IsOpen U → IsOpen V → x ∈ U → y ∈ V →
      (closure U ∩ closure V).Nonempty) ↔
    (letI := topology F
     ∀ U V : Set X, IsOpen U → IsOpen V → x ∈ U → y ∈ V →
       (closure U ∩ closure V).Nonempty) := by
  have preserve {U : Set X} (hu : IsOpen U) :
      @closure X (topology F) U = closure U := by
    simpa only [inter_univ] using closure_eq F hh hu (large_univ F)
  constructor
  · intro h U V hu hv hx hy
    obtain ⟨A, S, ha, hxa, hs, _, hi⟩ := (isOpen_iff F).mp hu x hx
    obtain ⟨B, T, hb, hyb, ht, _, hj⟩ := (isOpen_iff F).mp hv y hy
    have hmeet := h A B ha hb hxa hyb
    rw [← closure_eq F hh ha hs, ← closure_eq F hh hb ht] at hmeet
    let := topology F
    exact hmeet.mono (inter_subset_inter (closure_mono hi) (closure_mono hj))
  intro h U V hu hv hx hy
  rw [← preserve hu, ← preserve hv]
  exact h U V (isOpen F hu) (isOpen F hv) hx hy

/-- A countable family of free ultrafilters ensures all compact subsets are finite. -/
theorem finite (hc : F.Countable) (hf : Free F) {K : Set X} (hk : @IsCompact X (topology F) K) :
    K.Finite := by
  by_contra hi
  obtain ⟨A, ha, hinf, ht⟩ := thin F hc hf hi
  have ho {U : Set X} (hu : U ⊆ A) : @IsOpen X (topology F) Uᶜ :=
    (isOpen_iff F).mpr fun x hx ↦ ⟨univ, Uᶜ, isOpen_univ, mem_univ x,
      fun p hp ↦ mem_of_superset (ht p hp) (compl_subset_compl.mpr hu), hx, inter_subset_right⟩
  let := topology F
  have hclosed : IsClosed A := isOpen_compl_iff.mp (ho Subset.rfl)
  have hd : IsDiscrete A := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
    refine ⟨(A \ {x})ᶜ, ho sdiff_subset, ?_⟩
    ext y
    exact ⟨fun hy ↦ by_contra fun hn ↦ hy.1 ⟨hy.2, hn⟩, by
      rintro rfl
      exact ⟨fun h ↦ h.2 rfl, hx⟩⟩
  exact hinf ((show IsCompact A from (inter_eq_self_of_subset_right ha) ▸
    hk.inter_right hclosed).finite hd)

end TopologyByExample.Spaces.ThinTopology

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.TwistedCantorLevels
section _Consolidated_004

/-!
# A countably compact, totally disconnected space that is not a Baire space

The space `TopologyByExample.TwistedCantorLevels`.

The points are pairs `(y, k)` with `y` in the Cantor space `ℕ → Bool` and `k ∈ ω + 1`
(`WithTop ℕ`). For an open set `U ∋ y` and `m : ℕ`,

* a basic neighbourhood of `(y, n)`, `n < ω`, is `U × {n}` together with the points `(y', k)`,
  `y' ∈ U \ {y}`, `m ≤ k < ω`;
* a basic neighbourhood of `(y, ω)` is `U × [m, ω]`.

Each row `{k = r}` is closed with empty interior (the Cantor space has no isolated points), so the
space is a countable union of closed nowhere dense sets and is not a Baire space. The projection
to the Cantor space is continuous and each column is a copy of `ω + 1`, so the space is totally
disconnected. A sequence either visits some row infinitely often, and then clusters at a point
of that row over a cluster point of its first coordinates, or eventually leaves every finite set
of rows, and then clusters at `(y, ω)` for a cluster point `y` of its first coordinates. So the
space is countably compact. (The space is `T₁` but not
Hausdorff: `(y, n)` and `(y, ω)` cannot be separated.)

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- A point of the Cantor space together with a level in `ω + 1`. -/
@[ext]
structure TwistedCantorLevels : Type where
  /-- The Cantor-space coordinate. -/
  y : ℕ → Bool
  /-- The level, in `ω + 1`. -/
  k : WithTop ℕ

namespace TwistedCantorLevels

/-- The basic neighbourhood of `x` determined by an open set `U ∋ x.y` and a level `m`. -/
def basic (x : TwistedCantorLevels) (U : Set (ℕ → Bool)) (m : ℕ) : Set TwistedCantorLevels :=
  {z | z.y ∈ U ∧ (z.k = x.k ∨ ((m : WithTop ℕ) ≤ z.k ∧ (x.k = ⊤ ∨ (z.y ≠ x.y ∧ z.k ≠ ⊤))))}

theorem basic_mono {x : TwistedCantorLevels} {U U' : Set (ℕ → Bool)} {m m' : ℕ} (hU : U ⊆ U')
    (hm : m' ≤ m) :
    basic x U m ⊆ basic x U' m' := by
  rintro z ⟨hz, h | ⟨hmz, h⟩⟩
  · exact ⟨hU hz, Or.inl h⟩
  · exact ⟨hU hz, Or.inr ⟨(WithTop.coe_le_coe.mpr hm).trans hmz, h⟩⟩

/-- Open sets contain a basic neighbourhood of each of their points. -/
instance instTopologicalSpace : TopologicalSpace TwistedCantorLevels where
  IsOpen W := ∀ x ∈ W, ∃ U, IsOpen U ∧ x.y ∈ U ∧ ∃ m : ℕ, basic x U m ⊆ W
  isOpen_univ x _ := ⟨univ, isOpen_univ, mem_univ _, 0, subset_univ _⟩
  isOpen_inter W₁ W₂ h₁ h₂ x hx := by
    obtain ⟨U₁, hU₁, hx₁, m₁, hb₁⟩ := h₁ x hx.1
    obtain ⟨U₂, hU₂, hx₂, m₂, hb₂⟩ := h₂ x hx.2
    exact ⟨U₁ ∩ U₂, hU₁.inter hU₂, ⟨hx₁, hx₂⟩, max m₁ m₂, subset_inter
      ((basic_mono inter_subset_left (le_max_left _ _)).trans hb₁)
      ((basic_mono inter_subset_right (le_max_right _ _)).trans hb₂)⟩
  isOpen_sUnion S hS x := by
    rintro ⟨W, hWS, hxW⟩
    obtain ⟨U, hU, hxU, m, hb⟩ := hS W hWS x hxW
    exact ⟨U, hU, hxU, m, hb.trans (subset_sUnion_of_mem hWS)⟩

theorem exists_basic_subset {x : TwistedCantorLevels} {W : Set TwistedCantorLevels} (hW : W ∈ 𝓝 x) :
    ∃ U, IsOpen U ∧ x.y ∈ U ∧ ∃ m : ℕ, basic x U m ⊆ W := by
  obtain ⟨O, hOW, hO, hxO⟩ := mem_nhds_iff.mp hW
  obtain ⟨U, hU, hxU, m, hb⟩ := hO x hxO
  exact ⟨U, hU, hxU, m, hb.trans hOW⟩

theorem isOpen_basic (x : TwistedCantorLevels) {U : Set (ℕ → Bool)} (hU : IsOpen U) (m : ℕ) :
    IsOpen (basic x U m) := by
  intro z hz
  obtain ⟨hzU, h⟩ := hz
  by_cases hzx : z = x
  · subst hzx
    exact ⟨U, hU, hzU, m, subset_rfl⟩
  by_cases hxt : x.k = ⊤
  · refine ⟨U, hU, hzU, m, ?_⟩
    rintro w ⟨hwU, hw | ⟨hmw, -⟩⟩
    · refine ⟨hwU, Or.inr ⟨?_, Or.inl hxt⟩⟩
      rcases h with h | ⟨hmz, -⟩
      · rw [hw, h, hxt]; exact le_top
      · rw [hw]; exact hmz
    · exact ⟨hwU, Or.inr ⟨hmw, Or.inl hxt⟩⟩
  have hzy : z.y ≠ x.y := by
    rcases h with h | ⟨-, h | ⟨h, -⟩⟩
    · exact fun hy ↦ hzx (TwistedCantorLevels.ext hy h)
    · exact absurd h hxt
    · exact h
  have hzt : z.k ≠ ⊤ := by
    rcases h with h | ⟨-, h | ⟨-, h⟩⟩
    · rw [h]; exact hxt
    · exact absurd h hxt
    · exact h
  refine ⟨U \ {x.y}, hU.sdiff isClosed_singleton, ⟨hzU, hzy⟩, m, ?_⟩
  rintro w ⟨⟨hwU, hwx⟩, hw | ⟨hmw, hw⟩⟩
  · refine ⟨hwU, ?_⟩
    rcases h with h | ⟨hmz, -⟩
    · exact Or.inl (hw.trans h)
    · exact Or.inr ⟨hw ▸ hmz, Or.inr ⟨hwx, hw ▸ hzt⟩⟩
  · rcases hw with hw | ⟨-, hwt⟩
    · exact absurd hw hzt
    · exact ⟨hwU, Or.inr ⟨hmw, Or.inr ⟨hwx, hwt⟩⟩⟩

/-- The row at level `r`. -/
def row (r : WithTop ℕ) : Set TwistedCantorLevels := {z | z.k = r}

theorem isOpen_compl_row (r : WithTop ℕ) : IsOpen (row r)ᶜ := by
  intro x hx
  induction r using WithTop.recTopCoe with
  | top =>
    refine ⟨univ, isOpen_univ, mem_univ _, 0, ?_⟩
    rintro z ⟨-, hz | ⟨-, hz | ⟨-, hzt⟩⟩⟩
    · exact fun h ↦ hx (hz.symm.trans h)
    · exact absurd hz hx
    · exact hzt
  | coe n =>
    refine ⟨univ, isOpen_univ, mem_univ _, n + 1, ?_⟩
    rintro z ⟨-, hz | ⟨hmz, -⟩⟩
    · exact fun h ↦ hx (hz.symm.trans h)
    · intro h
      change z.k = (n : WithTop ℕ) at h
      rw [h] at hmz
      have : n + 1 ≤ n := by exact_mod_cast hmz
      omega

/-- The Cantor space has no isolated points. -/
theorem exists_ne_mem {y : ℕ → Bool} {U : Set (ℕ → Bool)} (hU : IsOpen U) (hy : y ∈ U) :
    ∃ y' ∈ U, y' ≠ y := by
  let f : ℕ → ℕ → Bool := fun j ↦ Function.update y j (!y j)
  have hf : Tendsto f atTop (𝓝 y) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    refine eventually_atTop.mpr ⟨i + 1, fun j hj ↦ ?_⟩
    simp only [f]
    rw [Function.update_of_ne (by omega)]
  obtain ⟨j, hj⟩ := (hf.eventually (hU.mem_nhds hy)).exists
  refine ⟨f j, hj, fun h ↦ ?_⟩
  have := congrFun h j
  simp only [Function.update_self, Bool.not_eq_eq_eq_not, Bool.eq_not_self, f] at this

theorem interior_row (r : WithTop ℕ) : interior (row r) = ∅ := by
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  have hxr : x.k = r := interior_subset hx
  obtain ⟨U, hU, hxU, m, hb⟩ := exists_basic_subset (isOpen_interior.mem_nhds hx)
  cases hk : x.k using WithTop.recTopCoe with
  | top =>
    have hz : (⟨x.y, m⟩ : TwistedCantorLevels) ∈ basic x U m := ⟨hxU, Or.inr ⟨le_rfl, Or.inl hk⟩⟩
    have := interior_subset (hb hz)
    change ((m : ℕ) : WithTop ℕ) = r at this
    rw [← hxr, hk] at this
    exact WithTop.coe_ne_top this
  | coe n =>
    obtain ⟨y', hy'U, hy'⟩ := exists_ne_mem hU hxU
    have hz : (⟨y', (max m (n + 1) : ℕ)⟩ : TwistedCantorLevels) ∈ basic x U m :=
      ⟨hy'U, Or.inr ⟨WithTop.coe_le_coe.mpr (le_max_left _ _),
        Or.inr ⟨hy', WithTop.coe_ne_top⟩⟩⟩
    have := interior_subset (hb hz)
    change ((max m (n + 1) : ℕ) : WithTop ℕ) = r at this
    rw [← hxr, hk] at this
    have : max m (n + 1) = n := by simpa only [ENat.some_eq_natCast, Nat.cast_inj] using this
    omega

theorem not_baireSpace : ¬ BaireSpace TwistedCantorLevels := by
  intro _
  have hd := dense_iInter_of_isOpen (f := fun r : WithTop ℕ ↦ (row r)ᶜ) isOpen_compl_row
    (fun r ↦ interior_eq_empty_iff_dense_compl.mp (interior_row r))
  have hempty : (⋂ r : WithTop ℕ, (row r)ᶜ) = ∅ :=
    eq_empty_of_forall_notMem fun x hx ↦ mem_iInter.mp hx x.k rfl
  rw [hempty] at hd
  have h := hd.closure_eq
  rw [closure_empty] at h
  exact eq_empty_iff_forall_notMem.mp h.symm ⟨fun _ ↦ false, ⊤⟩ (mem_univ _)

theorem continuous_y : Continuous (fun z : TwistedCantorLevels ↦ z.y) :=
  continuous_def.mpr fun U hU _ hx ↦ ⟨U, hU, hx, 0, fun _ hz ↦ hz.1⟩

instance : TotallyDisconnectedSpace TwistedCantorLevels := by
  refine ⟨fun t _ ht ↦ ?_⟩
  have hy : ∀ a ∈ t, ∀ b ∈ t, a.y = b.y := fun a ha b hb ↦
    (ht.image _ continuous_y.continuousOn).subsingleton (mem_image_of_mem _ ha)
      (mem_image_of_mem _ hb)
  have key : ∀ c ∈ t, ∀ d ∈ t, ∀ n : ℕ, c.k = n → d.k ≠ n → False := by
    intro c hc d hd n hcn hdn
    obtain ⟨z, hzt, hzu, hzv⟩ := ht (basic c univ (n + 1)) (row n)ᶜ
      (isOpen_basic c isOpen_univ _) (isOpen_compl_row n)
      (fun z _ ↦ by
        by_cases hz : z.k = n
        · exact Or.inl ⟨mem_univ _, Or.inl (hz.trans hcn.symm)⟩
        · exact Or.inr hz)
      ⟨c, hc, mem_univ _, Or.inl rfl⟩ ⟨d, hd, hdn⟩
    rcases hzu with ⟨-, hz | ⟨-, hz | ⟨hzy, -⟩⟩⟩
    · exact hzv (hz.trans hcn)
    · rw [hcn] at hz; exact WithTop.coe_ne_top hz
    · exact hzy (hy z hzt c hc)
  intro a ha b hb
  by_contra hab
  have hk : a.k ≠ b.k := fun h ↦ hab (TwistedCantorLevels.ext (hy a ha b hb) h)
  cases hak : a.k using WithTop.recTopCoe with
  | top =>
    cases hbk : b.k using WithTop.recTopCoe with
    | top => exact hk (hak.trans hbk.symm)
    | coe n => exact key b hb a ha n hbk (by rw [hak]; exact WithTop.top_ne_coe)
  | coe n => exact key a ha b hb n hak (fun h ↦ hk (hak.trans h.symm))

instance : CountablyCompactSpace TwistedCantorLevels := by
  refine ⟨isCountablyCompact_iff_seq_clusterPt.mpr fun u _ ↦ ?_⟩
  by_cases h : ∃ r : WithTop ℕ, ∃ᶠ n in atTop, (u n).k = r
  · obtain ⟨r, hr⟩ := h
    have : (atTop ⊓ 𝓟 {n | (u n).k = r}).NeBot := frequently_iff_neBot.mp hr
    obtain ⟨y, -, hy⟩ := isCompact_univ (X := ℕ → Bool)
      (f := map (fun n ↦ (u n).y) (atTop ⊓ 𝓟 {n | (u n).k = r})) (le_principal_iff.mpr univ_mem)
    refine ⟨⟨y, r⟩, mem_univ _, mapClusterPt_iff_frequently.mpr fun W hW ↦ ?_⟩
    obtain ⟨U, hU, hyU, m, hb⟩ := exists_basic_subset hW
    have h1 := frequently_inf_principal.mp
      (frequently_map.mp (hy.frequently (hU.mem_nhds hyU)))
    exact h1.mono fun n hn ↦ hb ⟨hn.2, Or.inl hn.1⟩
  · push Not at h
    obtain ⟨y, -, hy⟩ := isCompact_univ (X := ℕ → Bool)
      (f := map (fun n ↦ (u n).y) atTop) (le_principal_iff.mpr univ_mem)
    refine ⟨⟨y, ⊤⟩, mem_univ _, mapClusterPt_iff_frequently.mpr fun W hW ↦ ?_⟩
    obtain ⟨U, hU, hyU, m, hb⟩ := exists_basic_subset hW
    have h1 := frequently_map.mp (hy.frequently (hU.mem_nhds hyU))
    have h2 : ∀ᶠ n in atTop, ∀ j ∈ Finset.range m, (u n).k ≠ j :=
      (Finset.eventually_all (Finset.range m)).mpr fun j _ ↦ (h j).mono fun _ h ↦ h
    refine (h1.and_eventually h2).mono fun n ⟨hnU, hn⟩ ↦ hb ⟨hnU, Or.inr ⟨?_, Or.inl rfl⟩⟩
    cases hk : (u n).k using WithTop.recTopCoe with
    | top => exact le_top
    | coe c =>
      refine WithTop.coe_le_coe.mpr (not_lt.mp fun hc ↦ hn c (Finset.mem_range.mpr hc) ?_)
      exact hk

end TwistedCantorLevels

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.Wallace.NoOmegaBounded
section _Consolidated_005

/-!
# No `ω`-bounded group topology on a group mapping onto `ℤ`

`not_isOmegaBounded_of_addMonoidHom` says that if an additive group `A` has a homomorphism onto
`ℤ` (not assumed continuous), then no Hausdorff group topology on `A` is `ω`-bounded, that is,
has compact closures of all countable sets. In particular no Hausdorff group topology on a free
abelian group `I →₀ ℤ` of nonzero rank is `ω`-bounded (`finsupp_int_not_isOmegaBounded`).

The proof is an elementary argument written by the agents; no source was read for it, it may
well be known, and it is not claimed as new. Take `g` with `φ g = 1`, let `K` be the closure of
the multiples of `g`, which is compact, and put `S N = ∑_{n ≤ N} n!`. The points `S M • g` with
`M > N` lie in the compact, hence closed, set `S N • g + (N + 1)! • K`, so a cluster point `h` of
the sequence lies in each of these sets. Then `φ h ≡ S N` modulo `(N + 1)!` for every `N`, which
fails once `N ≥ 2` and `N! > |φ h|` since `N! ≤ S N ≤ 2 * N!`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0667

open Filter Topology Finset

/-- The factorial sums `∑_{n ≤ N} n!`. -/
def factSum (N : ℕ) : ℕ := ∑ n ∈ range (N + 1), n.factorial

/-- `N! ≤ ∑_{n ≤ N} n!`. -/
lemma factorial_le_factSum (N : ℕ) : N.factorial ≤ factSum N := by
  unfold factSum
  exact single_le_sum (f := fun n => n.factorial) (fun _ _ => Nat.zero_le _)
    (mem_range.2 (Nat.lt_succ_self N))

/-- `∑_{n ≤ N} n! ≤ 2 * N!`. -/
lemma factSum_le_two_mul (N : ℕ) : factSum N ≤ 2 * N.factorial := by
  induction N with
  | zero => simp [factSum]
  | succ N ih =>
    have h : factSum (N + 1) = factSum N + (N + 1).factorial := by
      simp [factSum, sum_range_succ _ (N + 1)]
    rcases N with _ | N
    · simp only [factSum, zero_add, Nat.reduceAdd, sum_range_succ, range_one, sum_singleton,
        Nat.factorial_zero, Nat.factorial_one, mul_one, Std.le_refl]
    · rw [h, Nat.factorial_succ (N + 1)]
      have : 2 * (N + 1).factorial ≤ (N + 1 + 1) * (N + 1).factorial :=
        Nat.mul_le_mul_right _ (by omega)
      nlinarith

/-- For `N < M`, `(N + 1)!` divides `∑_{n ≤ M} n! - ∑_{n ≤ N} n!`. -/
lemma factorial_dvd_factSum_sub {N M : ℕ} (h : N < M) :
    (N + 1).factorial ∣ factSum M - factSum N := by
  have hs : factSum M = factSum N + ∑ n ∈ Ico (N + 1) (M + 1), n.factorial := by
    unfold factSum
    rw [sum_range_add_sum_Ico _ (by omega)]
  rw [hs, Nat.add_sub_cancel_left]
  refine dvd_sum fun n hn => Nat.factorial_dvd_factorial ?_
  exact (mem_Ico.1 hn).1

/-- No integer is congruent to `∑_{n ≤ N} n!` modulo `(N + 1)!` for every `N`. -/
lemma not_forall_factSum_modEq (a : ℤ) :
    ¬ ∀ N : ℕ, ∃ c : ℤ, a = factSum N + ((N + 1).factorial : ℤ) * c := by
  intro hall
  set N := a.natAbs + 2 with hN
  obtain ⟨c, hc⟩ := hall N
  have h1 : (N.factorial : ℤ) ≤ factSum N := by exact_mod_cast factorial_le_factSum N
  have h2 : (factSum N : ℤ) ≤ 2 * N.factorial := by exact_mod_cast factSum_le_two_mul N
  have h3 : (N : ℤ) ≤ N.factorial := by exact_mod_cast Nat.self_le_factorial N
  have h4 : ((N + 1).factorial : ℤ) = (N + 1) * N.factorial := by
    push_cast [Nat.factorial_succ]; ring
  have habs : -(a.natAbs : ℤ) ≤ a ∧ a ≤ a.natAbs := by
    omega
  have hNa : (N : ℤ) = a.natAbs + 2 := by rw [hN]; push_cast; ring
  rw [h4] at hc
  have hF : (0 : ℤ) < N.factorial := by exact_mod_cast Nat.factorial_pos N
  rcases le_or_gt 0 c with hc0 | hc0
  · nlinarith
  · have : c ≤ -1 := by omega
    nlinarith

variable {A : Type*} [AddGroup A] [TopologicalSpace A]

/-- **No `ω`-bounded group topology on a group mapping onto `ℤ`.** If an additive group `A` has a
homomorphism `φ : A →+ ℤ` and an element `g` with `φ g = 1`, then no Hausdorff group topology on
`A` has compact closures of all countable sets. The homomorphism need not be continuous. -/
theorem not_isOmegaBounded_of_addMonoidHom [IsTopologicalAddGroup A] [T2Space A]
    (φ : A →+ ℤ) (g : A) (hg : φ g = 1) :
    ¬ ∀ C : Set A, C.Countable → IsCompact (closure C) := by
  intro hω
  set K := closure (Set.range fun q : ℤ => q • g) with hK
  have hKc : IsCompact K := hω _ (Set.countable_range _)
  have hmem : ∀ q : ℤ, q • g ∈ K := fun q => subset_closure ⟨q, rfl⟩
  set s : ℕ → A := fun M => (factSum M : ℤ) • g with hs
  obtain ⟨h, -, hh⟩ :=
    hKc.exists_mapClusterPt (f := atTop) (u := s) (tendsto_principal.2 (Eventually.of_forall
      fun M => hmem _))
  apply not_forall_factSum_modEq (φ h)
  intro N
  let T : A → A := fun k => s N + ((N + 1).factorial : ℤ) • k
  have hT : Continuous T := continuous_const.add (continuous_zsmul _)
  have hAc : IsClosed (T '' K) := (hKc.image hT).isClosed
  have hev : ∀ᶠ M in atTop, s M ∈ T '' K := by
    filter_upwards [eventually_gt_atTop N] with M hM
    obtain ⟨q, hq⟩ := factorial_dvd_factSum_sub hM
    refine ⟨(q : ℤ) • g, hmem _, ?_⟩
    have hle : factSum N ≤ factSum M :=
      sum_le_sum_of_subset (range_subset_range.2 (by omega))
    have hz : (factSum M : ℤ) = factSum N + ((N + 1).factorial : ℤ) * q := by
      have : factSum M = factSum N + (N + 1).factorial * q := by rw [← hq]; omega
      exact_mod_cast this
    simp only [T, hs, hz, add_zsmul, mul_zsmul]
  have hcl : h ∈ T '' K := by
    rw [← hAc.closure_eq]
    exact mem_closure_iff_clusterPt.2
      (ClusterPt.mono (hh : ClusterPt h (map s atTop)) (tendsto_principal.2 hev))
  obtain ⟨k, -, hk⟩ := hcl
  refine ⟨φ k, ?_⟩
  rw [← hk]
  simp only [hs, natCast_zsmul, map_add, map_nsmul, hg, Int.nsmul_eq_mul, mul_one, T]

/-- No Hausdorff group topology on a free abelian group `I →₀ ℤ` with `I` nonempty is
`ω`-bounded. -/
theorem finsupp_int_not_isOmegaBounded {I : Type*} (i : I) (t : TopologicalSpace (I →₀ ℤ))
    [@IsTopologicalAddGroup (I →₀ ℤ) t _] [@T2Space (I →₀ ℤ) t] :
    ¬ ∀ C : Set (I →₀ ℤ), C.Countable → IsCompact (closure C) :=
  not_isOmegaBounded_of_addMonoidHom (Finsupp.applyAddHom i) (Finsupp.single i 1) (by simp)


end TopologyByExample.OpenProblems.Solutions.TbeOp0667

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.Wallace.Result
section _Consolidated_006

/-!
# The Wallace semigroup deduction

This file formalizes Section 9, the final deduction of the Wallace-semigroup corollary in the
current paper under `paper/`.

The paper constructs a Hausdorff group topology on the free Abelian group and proves a
free-ultrafilter subsequence limit property.  Here that output is named
`HasWallaceLimitProperty`.  We prove from it that the nonnegative cone is Hausdorff, countably
compact, cancellative on both sides, a topological semigroup, and not a group.

Every declaration in this file is proved from its explicitly stated hypotheses.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/Result.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
the deprecated `Mathlib.Data.Real.Basic` import replaced by `Mathlib.Basic.Real.Basic`,
`letI` replaced by `let` in a proof, and in the two continuum-indexed theorems the topology
assumption on `ContinuumFreeAbelianGroup` made an implicit argument `{t : ...}` instead of an
instance argument (to satisfy the `concreteInstances` linter; the statements mean the same).

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

universe u

namespace TopologyByExample.Wallace

/-- The precise additive form of a Hausdorff Wallace semigroup.

The final conjunct says that the additive monoid has a noninvertible element, hence is not a
group.  An additive monoid is used rather than a bare semigroup because the counterexample in the
paper is the nonnegative cone and contains zero. -/
def IsWallaceSemigroup (S : Type u) [TopologicalSpace S] [AddMonoid S] : Prop :=
  ContinuousAdd S ∧ IsCancelAdd S ∧ T2Space S ∧ CountablyCompactSpace S ∧
    ∃ x : S, ¬ IsAddUnit x

/-- The existential statement of the Wallace counterexample, bundled with its topology and
additive monoid structure. -/
def WallaceCounterexampleExists : Prop :=
  ∃ (S : Type) (topology : TopologicalSpace S) (monoid : AddMonoid S),
    @IsWallaceSemigroup S topology monoid

/-- A convenient unbundled form of the accumulation-point criterion used for countable
compactness. -/
def HasInfiniteSetAccumulationProperty
    (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ B : Set X, B.Infinite → ∃ x : X, AccPt x (Filter.principal B)

/-- In a T1 space, the accumulation-point property implies countable compactness.

This invokes mathlib's standard equivalence
`isCountablyCompact_iff_infinite_subset_has_accPt`; it is not a custom compactness notion. -/
theorem countablyCompact_of_infiniteSet_accumulation
    {X : Type u} [TopologicalSpace X] [T1Space X]
    (hacc : HasInfiniteSetAccumulationProperty X) :
    CountablyCompactSpace X := by
  rw [← isCountablyCompact_univ_iff]
  refine isCountablyCompact_iff_infinite_subset_has_accPt.2 ?_
  intro B _hB hBinf
  obtain ⟨x, hx⟩ := hacc B hBinf
  exact ⟨x, Set.mem_univ x, hx⟩

/-- An injective sequence converging along a free ultrafilter has its limit as an accumulation
point of its range. -/
theorem accPt_range_of_free_ultrafilter_limit
    {X : Type u} [TopologicalSpace X]
    {h : ℕ → X} {p : Ultrafilter ℕ} {x : X}
    (hinj : Function.Injective h)
    (hfree : (p : Filter ℕ) ≤ cofinite)
    (htendsto : Tendsto h p (𝓝 x)) :
    AccPt x (Filter.principal (Set.range h)) := by
  have hcluster : MapClusterPt x cofinite h := htendsto.mapClusterPt.mono hfree
  refine accPt_iff_clusterPt.2 <| ClusterPt.mono hcluster <| le_inf ?_ ?_
  · exact tendsto_principal.mpr
      ((Set.finite_singleton x).preimage hinj.injOn).compl_mem_cofinite
  · exact tendsto_principal.mpr <| Eventually.of_forall fun n => ⟨n, rfl⟩

/-- The exact part of the paper's construction used by the Wallace corollary.

Every injective sequence contained in `P` has a genuine subsequence (`StrictMono φ`) converging
to a point of `P` along a free ultrafilter. -/
def HasWallaceLimitProperty
    {F : Type u} [TopologicalSpace F] [AddZeroClass F]
    (P : AddSubmonoid F) : Prop :=
  ∀ s : ℕ → F, Function.Injective s → (∀ n, s n ∈ P) →
    ∃ (φ : ℕ → ℕ) (x : F) (p : Ultrafilter ℕ),
      StrictMono φ ∧ x ∈ P ∧ (p : Filter ℕ) ≤ cofinite ∧
        Tendsto (s ∘ φ) p (𝓝 x)

/-- A limit in the ambient space is also a limit in a subspace when the sequence and its limit
lie in that subspace. -/
theorem tendsto_subtype_of_tendsto
    {X : Type u} [TopologicalSpace X] {P : Set X} {p : Filter ℕ}
    {u : ℕ → X} {x : X}
    (hu : ∀ n, u n ∈ P) (hx : x ∈ P)
    (htendsto : Tendsto u p (𝓝 x)) :
    Tendsto (fun n => (⟨u n, hu n⟩ : P)) p (𝓝 (⟨x, hx⟩ : P)) := by
  rw [Topology.IsInducing.subtypeVal.tendsto_nhds_iff]
  exact htendsto

/-- The paper's free-ultrafilter limit property gives the accumulation-point property on the
subspace `P`. -/
theorem infiniteSet_accumulation_of_wallaceLimitProperty
    {F : Type u} [TopologicalSpace F] [AddZeroClass F]
    (P : AddSubmonoid F)
    (hlimits : HasWallaceLimitProperty (F := F) P) :
    HasInfiniteSetAccumulationProperty P := by
  intro B hBinf
  let e : ℕ ↪ B := hBinf.natEmbedding
  let eP : ℕ → P := fun n => (e n : P)
  let s : ℕ → F := fun n => eP n
  have ePinj : Function.Injective eP :=
    Subtype.val_injective.comp e.injective
  have sinj : Function.Injective s :=
    Subtype.val_injective.comp ePinj
  have hsmem : ∀ n, s n ∈ P := fun n => (eP n).property
  obtain ⟨φ, x, p, hφ, hx, hfree, htendsto⟩ := hlimits s sinj hsmem
  let u : ℕ → P := fun n => ⟨s (φ n), hsmem (φ n)⟩
  have uinj : Function.Injective u :=
    ePinj.comp hφ.injective
  have utendsto : Tendsto u p (𝓝 (⟨x, hx⟩ : P)) := by
    exact tendsto_subtype_of_tendsto (fun n => hsmem (φ n)) hx htendsto
  have hacc : AccPt (⟨x, hx⟩ : P) (Filter.principal (Set.range u)) :=
    accPt_range_of_free_ultrafilter_limit uinj hfree utendsto
  refine ⟨⟨x, hx⟩, hacc.mono <| Filter.principal_mono.2 ?_⟩
  intro y hy
  obtain ⟨n, rfl⟩ := hy
  change eP (φ n) ∈ B
  exact (e (φ n)).property

/-- The algebraic witness `a ∈ P`, `-a ∉ P` is not an additive unit of the cone. -/
theorem not_isAddUnit_of_neg_not_mem
    {F : Type u} [AddCommGroup F] (P : AddSubmonoid F)
    {a : F} (ha : a ∈ P) (hneg : -a ∉ P) :
    ¬ IsAddUnit (⟨a, ha⟩ : P) := by
  intro hunit
  obtain ⟨b, hab⟩ := hunit.exists_neg
  have habF : a + (b : F) = 0 := congrArg Subtype.val hab
  apply hneg
  rw [← eq_neg_of_add_eq_zero_right habF]
  exact b.property

/-- A countably compact additive submonoid `P` of a Hausdorff Abelian group with continuous
addition is a Wallace semigroup whenever `a ∈ P` and `-a ∉ P` for some `a`. -/
theorem addSubmonoid_isWallace
    {F : Type u} [TopologicalSpace F] [AddCommGroup F]
    [ContinuousAdd F] [T2Space F]
    (P : AddSubmonoid F)
    (hcompact : CountablyCompactSpace P)
    {a : F} (ha : a ∈ P) (hneg : -a ∉ P) :
    IsWallaceSemigroup P := by
  let : CountablyCompactSpace P := hcompact
  refine ⟨inferInstance, inferInstance, inferInstance, inferInstance, ?_⟩
  exact ⟨⟨a, ha⟩, not_isAddUnit_of_neg_not_mem P ha hneg⟩

/-- The Wallace conclusion from the exact accumulation-point hypothesis. -/
theorem addSubmonoid_isWallace_of_accumulation
    {F : Type u} [TopologicalSpace F] [AddCommGroup F]
    [ContinuousAdd F] [T2Space F]
    (P : AddSubmonoid F)
    (hacc : HasInfiniteSetAccumulationProperty P)
    {a : F} (ha : a ∈ P) (hneg : -a ∉ P) :
    IsWallaceSemigroup P :=
  addSubmonoid_isWallace P
    (countablyCompact_of_infiniteSet_accumulation hacc) ha hneg

/-- The Wallace conclusion from the free-ultrafilter limit property proved in the paper. -/
theorem addSubmonoid_isWallace_of_limitProperty
    {F : Type u} [TopologicalSpace F] [AddCommGroup F]
    [ContinuousAdd F] [T2Space F]
    (P : AddSubmonoid F)
    (hlimits : HasWallaceLimitProperty (F := F) P)
    {a : F} (ha : a ∈ P) (hneg : -a ∉ P) :
    IsWallaceSemigroup P :=
  addSubmonoid_isWallace_of_accumulation P
    (infiniteSet_accumulation_of_wallaceLimitProperty P hlimits) ha hneg

/-- The coordinatewise nonnegative cone in the free Abelian group `ι →₀ ℤ`. -/
def positiveCone (ι : Type u) : AddSubmonoid (ι →₀ ℤ) where
  carrier := {x | ∀ i, 0 ≤ x i}
  zero_mem' i := by simp only [Finsupp.coe_zero, Pi.zero_apply, Std.le_refl]
  add_mem' hx hy i := add_nonneg (hx i) (hy i)

theorem single_one_mem_positiveCone (ι : Type u) (i : ι) :
    Finsupp.single i (1 : ℤ) ∈ positiveCone ι := by
  classical
  intro j
  by_cases hij : i = j
  · subst j
    simp only [Finsupp.single_eq_same, zero_le_one]
  · rw [Finsupp.single_eq_of_ne (Ne.symm hij)]

theorem neg_single_one_not_mem_positiveCone (ι : Type u) (i : ι) :
    -Finsupp.single i (1 : ℤ) ∉ positiveCone ι := by
  intro h
  have hi := h i
  simp only [Finsupp.coe_neg, Pi.neg_apply, Finsupp.single_eq_same, Int.reduceNeg, Int.neg_nonneg,
      Int.reduceLE] at hi

/-- The formalized Wallace deduction for a free Abelian group: if the topology has the exact
free-ultrafilter limit property constructed by the paper, its nonnegative cone is a Wallace
semigroup. -/
theorem positiveCone_isWallace_of_limitProperty
    (ι : Type u) [TopologicalSpace (ι →₀ ℤ)]
    [IsTopologicalAddGroup (ι →₀ ℤ)] [T2Space (ι →₀ ℤ)]
    (i : ι)
    (hlimits : HasWallaceLimitProperty (F := ι →₀ ℤ) (positiveCone ι)) :
    IsWallaceSemigroup (positiveCone ι) :=
  addSubmonoid_isWallace_of_limitProperty (positiveCone ι) hlimits
    (single_one_mem_positiveCone ι i) (neg_single_one_not_mem_positiveCone ι i)

/-- A concrete index type of cardinality continuum for the free Abelian group in the paper. -/
abbrev ContinuumFreeAbelianGroup := ℝ →₀ ℤ

/-- The nonnegative cone in the free Abelian group indexed by the continuum. -/
abbrev continuumPositiveCone : AddSubmonoid ContinuumFreeAbelianGroup :=
  positiveCone ℝ

/-- The corollary in its concrete continuum-indexed form.

The hypothesis is precisely the construction-specific property supplied by the main theorem of
the paper; the entire deduction after that point is proved here. -/
theorem continuumPositiveCone_isWallace_of_limitProperty
    {t : TopologicalSpace ContinuumFreeAbelianGroup}
    [IsTopologicalAddGroup ContinuumFreeAbelianGroup]
    [T2Space ContinuumFreeAbelianGroup]
    (hlimits : HasWallaceLimitProperty
      (F := ContinuumFreeAbelianGroup) continuumPositiveCone) :
    IsWallaceSemigroup continuumPositiveCone :=
  positiveCone_isWallace_of_limitProperty ℝ (0 : ℝ) hlimits

/-- Existential form of the Wallace conclusion from a Hausdorff topological group structure and
the construction-specific limit property supplied by the paper. -/
theorem wallaceCounterexampleExists_of_limitProperty
    {t : TopologicalSpace ContinuumFreeAbelianGroup}
    [IsTopologicalAddGroup ContinuumFreeAbelianGroup]
    [T2Space ContinuumFreeAbelianGroup]
    (hlimits : HasWallaceLimitProperty
      (F := ContinuumFreeAbelianGroup) continuumPositiveCone) :
    WallaceCounterexampleExists := by
  refine ⟨continuumPositiveCone, inferInstance, inferInstance, ?_⟩
  exact continuumPositiveCone_isWallace_of_limitProperty hlimits

end TopologyByExample.Wallace

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.Wallace.SeparationInterface
section _Consolidated_007

/-!
# Minimal construction interface for the Wallace counterexample

The construction supplies characters compatible with all prescribed ultrafilter limits and
separating the points of the free group.  For the Wallace corollary it is enough that, for every
nonzero element `x`, one compatible character does not annihilate `x`.  This file isolates
precisely that output.

No topology on the free Abelian group and no compactness conclusion is stored in
`SeparationPackage`; both are derived below from its algebraic and filter-theoretic fields.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/SeparationInterface.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and Mathlib
and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`; proofs repaired
for Mathlib API changes (`isTopologicalAddGroup_induced`, `simp` normal forms, `letI` replaced by
`let`) and the projection `.1` written `.val` (also in the structure field `character_limit`, which
is the same term); no statement changed. For this repository's linters, docstrings were added to the
fields of `SeparationPackage`.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology

universe u

namespace TopologyByExample.Wallace

noncomputable section

/-- An injective sequence bundled with the proof of injectivity. -/
def InjectiveSequence' (G : Type u) :=
  {s : ℕ → G // Function.Injective s}

/--
The minimal post-fusion data needed for Wallace's problem.

The difficult construction must supply the coding, the prepared subsequences and free
ultrafilters, and a compatible separating character for every nonzero element.  The structure
does not assume any topology or compactness property of the free Abelian group.
-/
structure SeparationPackage (I : Type u) where
  /-- The type of codes. -/
  Code : Type u
  /-- The codes enumerate the injective sequences in `I →₀ ℤ`. -/
  codeEquiv : Code ≃ InjectiveSequence' (I →₀ ℤ)
  /-- The coordinate attached to each code. -/
  codeIndex : Code → I
  /-- The subsequence selected for each code. -/
  subsequence : Code → ℕ → ℕ
  subsequence_strictMono : ∀ c, StrictMono (subsequence c)
  /-- The ultrafilter attached to each code. -/
  ultrafilter : Code → Ultrafilter ℕ
  ultrafilter_free : ∀ c, (ultrafilter c : Filter ℕ) ≤ cofinite
  /-- The character attached to each nonzero element. -/
  character : {x : I →₀ ℤ // x ≠ 0} → (I →₀ ℤ) →+ UnitAddCircle
  character_self_ne_zero : ∀ x, character x x ≠ 0
  character_limit :
    ∀ (c : Code) (x : {x : I →₀ ℤ // x ≠ 0}),
      Tendsto
        (fun n ↦ character x ((codeEquiv c).val (subsequence c n)))
        (ultrafilter c)
        (nhds (character x (Finsupp.single (codeIndex c) (1 : ℤ))))

namespace SeparationPackage

variable {I : Type u}

/-- Simultaneous evaluation by all compatible separating characters. -/
def evaluation (C : SeparationPackage I) :
    (I →₀ ℤ) →+ ({x : I →₀ ℤ // x ≠ 0} → UnitAddCircle) where
  toFun y x := C.character x y
  map_zero' := by
    funext x
    exact map_zero (C.character x)
  map_add' x y := by
    funext z
    exact map_add (C.character z) x y

/-- The initial topology induced by the compatible separating characters. -/
@[reducible] def initialTopology (C : SeparationPackage I) :
    TopologicalSpace (I →₀ ℤ) :=
  TopologicalSpace.induced C.evaluation inferInstance

theorem evaluation_injective (C : SeparationPackage I) :
    Function.Injective C.evaluation := by
  intro x y hxy
  by_contra hne
  have hsub : x - y ≠ 0 := sub_ne_zero.mpr hne
  let z : {z : I →₀ ℤ // z ≠ 0} := ⟨x - y, hsub⟩
  have hz := C.character_self_ne_zero z
  apply hz
  rw [map_sub]
  have hcoord : C.character z x = C.character z y := congrFun hxy z
  rw [hcoord, sub_self]

theorem initial_isTopologicalAddGroup (C : SeparationPackage I) :
    @IsTopologicalAddGroup (I →₀ ℤ) C.initialTopology _ := by
  exact isTopologicalAddGroup_induced C.evaluation

theorem initial_t2Space (C : SeparationPackage I) :
    @T2Space (I →₀ ℤ) C.initialTopology := by
  let : TopologicalSpace (I →₀ ℤ) := C.initialTopology
  exact C.evaluation_injective.isEmbedding_induced.t2Space

/-- The prepared subsequence converges to its prescribed basis point in the initial topology. -/
theorem prepared_tendsto_basis (C : SeparationPackage I) (c : C.Code) :
    Tendsto
      (fun n ↦ (C.codeEquiv c).val (C.subsequence c n))
      (C.ultrafilter c)
      (@nhds (I →₀ ℤ) C.initialTopology
        (Finsupp.single (C.codeIndex c) (1 : ℤ))) := by
  let : TopologicalSpace (I →₀ ℤ) := C.initialTopology
  have hinducing : IsInducing C.evaluation := ⟨rfl⟩
  refine hinducing.tendsto_nhds_iff.mpr ?_
  refine tendsto_pi_nhds.2 fun x ↦ ?_
  simpa only [ne_eq, evaluation, AddMonoidHom.coe_mk, ZeroHom.coe_mk,
      Function.comp_apply] using C.character_limit c x

/-- The package supplies the exact free-ultrafilter limit property used by the cone argument. -/
theorem positiveCone_hasWallaceLimitProperty (C : SeparationPackage I) :
    @HasWallaceLimitProperty (I →₀ ℤ) C.initialTopology _ (positiveCone I) := by
  let : TopologicalSpace (I →₀ ℤ) := C.initialTopology
  intro s hs _hscone
  let encoded : InjectiveSequence' (I →₀ ℤ) := ⟨s, hs⟩
  let c : C.Code := C.codeEquiv.symm encoded
  have hcoded : (C.codeEquiv c).val = s := by
    exact congrArg Subtype.val (C.codeEquiv.apply_symm_apply encoded)
  refine ⟨C.subsequence c, Finsupp.single (C.codeIndex c) 1, C.ultrafilter c,
    C.subsequence_strictMono c, single_one_mem_positiveCone I (C.codeIndex c),
    C.ultrafilter_free c, ?_⟩
  rw [← hcoded]
  exact C.prepared_tendsto_basis c

/-- A minimal construction package yields a Hausdorff group topology with the Wallace limit
property on the nonnegative cone. -/
theorem exists_initialTopology_with_wallaceLimitProperty (C : SeparationPackage I) :
    ∃ topology : TopologicalSpace (I →₀ ℤ),
      @IsTopologicalAddGroup (I →₀ ℤ) topology _ ∧
      @T2Space (I →₀ ℤ) topology ∧
      @HasWallaceLimitProperty (I →₀ ℤ) topology _ (positiveCone I) := by
  exact ⟨C.initialTopology, C.initial_isTopologicalAddGroup, C.initial_t2Space,
    C.positiveCone_hasWallaceLimitProperty⟩

/-- Once the genuinely constructed package is available on a nonempty index type, the Wallace
counterexample follows with no further hypotheses. -/
theorem wallaceCounterexampleExists {I : Type} (C : SeparationPackage I) [Nonempty I] :
    WallaceCounterexampleExists := by
  let topology : TopologicalSpace (I →₀ ℤ) := C.initialTopology
  let : TopologicalSpace (I →₀ ℤ) := topology
  let : IsTopologicalAddGroup (I →₀ ℤ) := C.initial_isTopologicalAddGroup
  let : T2Space (I →₀ ℤ) := C.initial_t2Space
  let i : I := Classical.choice inferInstance
  refine ⟨positiveCone I, inferInstance, inferInstance, ?_⟩
  exact positiveCone_isWallace_of_limitProperty I i C.positiveCone_hasWallaceLimitProperty

end SeparationPackage

end

end TopologyByExample.Wallace

end
end _Consolidated_007
