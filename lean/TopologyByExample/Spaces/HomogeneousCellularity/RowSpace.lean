/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Ordinal.Arithmetic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Clopen
public import Mathlib.Topology.Bases
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Option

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
  isOpen_univ := fun _ => by simp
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
    simp [eval]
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
  simp [top, support]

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
      · simp [eval, hxi]
      · intro y hy
        obtain ⟨c', hc', hcl⟩ := hy
        rw [Finset.mem_singleton.mp hc'] at hcl
        have hya : y a = BlankOr.val i := by
          simpa using hcl (a, i, true) (Finset.mem_singleton_self _)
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
      simpa [Ordinal.type_toType] using Ordinal.typein_lt_type (· < · : Level κ → Level κ → Prop) α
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
      _ = #S * κ := by simp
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
  simpa [Row.copy_mkOfLevel] using this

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
    simpa [prevToRow] using hl'
  · rintro ⟨cl, hcl, h⟩
    refine ⟨_, ⟨cl, hcl, rfl⟩, fun l' hl' => ?_⟩
    obtain ⟨⟨⟨⟨α', r'⟩, j, b⟩, hl⟩, _, rfl⟩ := Finset.mem_image.mp hl'
    simpa [prevToRow] using h (⟨α', r'⟩, j, b) hl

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
  simpa [prevToRow] using h1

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
            ((r.formula i).support.card : Cardinal.{0}) := by simp
        rw [hmk]
        exact le_of_lt Cardinal.natCast_lt_aleph0
    _ = #(ValIdx κ) * ℵ₀ := by simp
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
      _ = #{β : Level κ // β < α} * lambdaCard κ := by simp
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
      _ = (lambdaCard κ) ^ #(ValIdx κ) := by simp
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
      _ = #(Level κ) * lambdaCard κ := by simp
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
      simp at hs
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
          _ = #(depStep n {r}) * κ := by simp
          _ ≤ κ * κ := by gcongr
          _ = κ := Cardinal.mul_eq_self hκ
      calc #((depStep n {r} ∪ ⋃ s ∈ depStep n {r}, s.deps) : Set (Row κ))
          ≤ #(depStep n {r}) + #(⋃ s ∈ depStep n {r}, s.deps) := Cardinal.mk_union_le _ _
        _ ≤ κ + κ := add_le_add ih h2
        _ = κ := Cardinal.add_eq_self hκ
  calc #(depClosure r)
      ≤ Cardinal.sum (fun n : ℕ => #(depStep n {r})) := Cardinal.mk_iUnion_le_sum_mk
    _ ≤ Cardinal.sum (fun _n : ℕ => κ) := Cardinal.sum_le_sum _ _ hstep
    _ = ℵ₀ * κ := by simp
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
  simp [extendBlank, hr]

@[simp]
theorem extendBlank_of_not_mem {κ : Cardinal.{0}} {A : Set (Row κ)}
    (x : A → BlankOr (ValIdx κ)) {r : Row κ} (hr : r ∉ A) :
    extendBlank x r = BlankOr.blank := by
  classical
  simp [extendBlank, hr]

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
    simp [extendBlank_of_mem _ hsA]⟩

/-- Restrict a point of `XSub κ B` to `XSub κ A` for nested closed sets `A ⊆ B`. -/
def restrictSub {κ : Cardinal.{0}} {A B : Set (Row κ)} (hA : IsClosedSet A) (hAB : A ⊆ B)
    (x : XSub κ B) : XSub κ A :=
  ⟨fun r => x.val ⟨r.val, hAB r.property⟩, fun r i hri => by
    have hsat := x.property ⟨r.val, hAB r.property⟩ i hri
    refine (Formula.eval_congr (r.val.formula i) ?_).mp hsat
    intro s hs
    have hsA : s ∈ A := hA r.val r.property (mem_iUnion.mpr ⟨i, hs⟩)
    simp [extendBlank_of_mem _ hsA, extendBlank_of_mem _ (hAB hsA)]⟩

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
      _ = #(ValIdx κ) * ℵ₀ := by simp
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
