/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Option
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Ordinal.Arithmetic
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Clopen
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Separation.Hausdorff
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle01
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle06
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Spaces.HomogeneousCellularity.Bundle01`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.HomogeneousCellularity.DeltaSystem
section _Consolidated_001

/-!
# General finite Δ-system lemma

For any regular uncountable cardinal `θ` and any family `(F i)_{i ∈ I}` of finite sets
indexed by a set `I` of cardinality at least `θ`, there exists a subset `J ⊆ I` of
cardinality at least `θ` and a finite root `Δ` such that `F i ∩ F j = Δ` for all distinct
`i, j ∈ J`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.HomogeneousCellularity

universe u

/-- Pigeonhole principle for a regular cardinal `θ`: if `f : ι → α` with `#α < θ` and `θ ≤ #ι`,
then some fiber has cardinality at least `θ`. -/
theorem exists_fiber_card_ge_of_isRegular {ι α : Type u} {θ : Cardinal.{u}}
    (hθ : θ.IsRegular) (hα : #α < θ) (hι : θ ≤ #ι) (f : ι → α) :
    ∃ a : α, θ ≤ #{i : ι // f i = a} := by
  by_contra h
  push Not at h
  have hlt : Cardinal.sum (fun a : α => #{i : ι // f i = a}) < θ :=
    Cardinal.sum_lt_of_isRegular hθ hα h
  have hsum : Cardinal.sum (fun a : α => #{i : ι // f i = a}) = #ι := by
    rw [← Cardinal.mk_sigma]
    exact Cardinal.mk_congr (Equiv.sigmaFiberEquiv f)
  exact not_le_of_gt (hsum ▸ hlt) hι

/-- Finite Δ-system lemma for any regular uncountable cardinal `θ` (uniform cardinality bound). -/
private theorem exists_delta_system_le {ι R : Type u} [DecidableEq R] {θ : Cardinal.{u}}
    (hθ : θ.IsRegular) (hθ_unc : ℵ₀ < θ) :
    ∀ n : ℕ, ∀ (I : Set ι) (F : ι → Finset R),
      θ ≤ #I → (∀ i ∈ I, (F i).card ≤ n) →
      ∃ J ⊆ I, θ ≤ #J ∧ ∃ Δ : Finset R, ∀ i ∈ J, ∀ j ∈ J, i ≠ j → F i ∩ F j = Δ
  | 0, I, F, hI, hcard => by
    refine ⟨I, Subset.rfl, hI, ∅, fun i hi j _ _ => ?_⟩
    have hi0 : F i = ∅ := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero (hcard i hi))
    simp [hi0]
  | n + 1, I, F, hI, hcard => by
    -- Take a maximal subset `M ⊆ I` whose images under `F` are pairwise disjoint.
    let P : Set (Set ι) :=
      {M | M ⊆ I ∧ ∀ i ∈ M, ∀ j ∈ M, i ≠ j → Disjoint (F i) (F j)}
    have hchain : ∀ c ⊆ P, IsChain (· ⊆ ·) c → ∃ ub ∈ P, ∀ s ∈ c, s ⊆ ub := by
      intro c hc hch
      refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs => subset_sUnion_of_mem hs⟩
      · exact sUnion_subset fun s hs => (hc hs).1
      · intro i hi j hj hij
        obtain ⟨s₁, hs₁, his₁⟩ := mem_sUnion.mp hi
        obtain ⟨s₂, hs₂, hjs₂⟩ := mem_sUnion.mp hj
        rcases hch.total hs₁ hs₂ with h12 | h21
        · exact (hc hs₂).2 i (h12 his₁) j hjs₂ hij
        · exact (hc hs₁).2 i his₁ j (h21 hjs₂) hij
    obtain ⟨M, hMP, hMmax⟩ := zorn_subset P hchain
    by_cases hM : θ ≤ #M
    · refine ⟨M, hMP.1, hM, ∅, fun i hi j hj hij => ?_⟩
      exact Finset.disjoint_iff_inter_eq_empty.mp (hMP.2 i hi j hj hij)
    · push Not at hM
      -- `U = ⋃ i ∈ M, F i` has cardinality `< θ`.
      let U : Set R := ⋃ i : M, (F i.val : Set R)
      have hU_lt : #U < θ := by
        have hle : #U ≤ Cardinal.sum (fun i : M => #(F i.val : Set R)) :=
          Cardinal.mk_iUnion_le_sum_mk
        have hfin : ∀ i : M, #(F i.val : Set R) ≤ (n + 1 : Cardinal.{u}) := by
          intro i
          have hmk : #(F i.val : Set R) = ((F i.val).card : Cardinal.{u}) := by simp
          rw [hmk]
          exact_mod_cast hcard i.val (hMP.1 i.property)
        have hsum_le : Cardinal.sum (fun i : M => #(F i.val : Set R)) ≤
            #M * (n + 1 : Cardinal.{u}) := by
          calc Cardinal.sum (fun i : M => #(F i.val : Set R))
              ≤ Cardinal.sum (fun _i : M => (n + 1 : Cardinal.{u})) :=
                Cardinal.sum_le_sum _ _ hfin
            _ = #M * (n + 1 : Cardinal.{u}) := by simp
        refine lt_of_le_of_lt (hle.trans hsum_le) ?_
        exact Cardinal.mul_lt_of_lt hθ.aleph0_le hM (by exact_mod_cast hθ.nat_lt (n + 1))
      -- Split off empty `F i` if there are `θ` of them.
      let I₀ : Set ι := {i ∈ I | F i = ∅}
      by_cases hI₀ : θ ≤ #I₀
      · refine ⟨I₀, fun _ h => h.1, hI₀, ∅, fun i hi j _ _ => ?_⟩
        simp [hi.2]
      · push Not at hI₀
        let I₁ : Set ι := {i ∈ I | (F i).Nonempty}
        have hI₁ : θ ≤ #I₁ := by
          by_contra hlt
          push Not at hlt
          have hcov : I ⊆ I₀ ∪ I₁ := fun i hi => by
            by_cases hne : (F i).Nonempty
            · exact Or.inr ⟨hi, hne⟩
            · exact Or.inl ⟨hi, Finset.not_nonempty_iff_eq_empty.mp hne⟩
          have hle : #I ≤ #I₀ + #I₁ :=
            (Cardinal.mk_le_mk_of_subset hcov).trans (Cardinal.mk_union_le I₀ I₁)
          exact not_le_of_gt (Cardinal.add_lt_of_lt hθ.aleph0_le hI₀ hlt) (hI.trans hle)
        -- Every `i ∈ I₁` intersects `U` by maximality of `M`.
        have hinter : ∀ i : I₁, ∃ u : U, u.val ∈ F i.val := by
          intro ⟨i, hiI, hiNe⟩
          by_contra hno
          push Not at hno
          have hdisj : ∀ j ∈ M, Disjoint (F i) (F j) := by
            intro j hjM
            rw [Finset.disjoint_left]
            intro r hri hrj
            have hrU : r ∈ U := mem_iUnion.mpr ⟨⟨j, hjM⟩, hrj⟩
            exact hno ⟨r, hrU⟩ hri
          have hiM : i ∈ M := by
            have hP' : insert i M ∈ P := by
              refine ⟨insert_subset hiI hMP.1, fun a ha b hb hab => ?_⟩
              rcases mem_insert_iff.mp ha with rfl | haM <;>
              rcases mem_insert_iff.mp hb with rfl | hbM
              · exact (hab rfl).elim
              · exact hdisj b hbM
              · exact (hdisj a haM).symm
              · exact hMP.2 a haM b hbM hab
            exact hMmax hP' (subset_insert i M) (mem_insert i M)
          obtain ⟨r, hri⟩ := hiNe
          exact hno ⟨r, mem_iUnion.mpr ⟨⟨i, hiM⟩, hri⟩⟩ hri
        choose pick hpick using hinter
        obtain ⟨⟨u, _⟩, hu⟩ := exists_fiber_card_ge_of_isRegular hθ hU_lt hI₁ pick
        let I₂ : Set ι := {i ∈ I₁ | u ∈ F i}
        have hI₂ : θ ≤ #I₂ := by
          refine hu.trans (Cardinal.mk_le_of_injective
            (f := fun x : {i : I₁ // pick i = ⟨u, _⟩} => ⟨x.val.val, x.val.property, ?_⟩) ?_)
          · have hx := hpick x.val
            rwa [x.property] at hx
          · intro a b hab
            dsimp only at hab
            exact Subtype.ext (Subtype.ext (Subtype.mk.inj hab))
        let G : ι → Finset R := fun i => (F i).erase u
        have hGcard : ∀ i ∈ I₂, (G i).card ≤ n := by
          intro i hi
          have hle := hcard i hi.1.1
          have hpos : (F i).card = (G i).card + 1 := (Finset.card_erase_add_one hi.2).symm
          omega
        obtain ⟨J, hJI₂, hJθ, Δ, hΔ⟩ :=
          exists_delta_system_le hθ hθ_unc n I₂ G hI₂ hGcard
        refine ⟨J, hJI₂.trans fun _ h => h.1.1, hJθ, insert u Δ, fun i hi j hj hij => ?_⟩
        have hui : u ∈ F i := (hJI₂ hi).2
        have huj : u ∈ F j := (hJI₂ hj).2
        ext r
        simp only [Finset.mem_inter, Finset.mem_insert]
        by_cases hru : r = u
        · subst hru; simp [hui, huj]
        · have hmem := Finset.ext_iff.mp (hΔ i hi j hj hij) r
          simp only [G, Finset.mem_inter, Finset.mem_erase, hru, ne_eq, not_false_eq_true,
            true_and] at hmem
          simp [hru, hmem]

/-- The finite Δ-system lemma for any regular uncountable cardinal `θ`:
given a family `(F i)_{i ∈ I}` of finite sets with `θ ≤ #I`, there is `J ⊆ I`
with `θ ≤ #J` and a finite root `Δ` such that `F i ∩ F j = Δ` for all distinct `i, j ∈ J`. -/
theorem exists_delta_system {ι R : Type u} [DecidableEq R] {θ : Cardinal.{u}}
    (hθ : θ.IsRegular) (hθ_unc : ℵ₀ < θ) (I : Set ι) (F : ι → Finset R) (hI : θ ≤ #I) :
    ∃ J ⊆ I, θ ≤ #J ∧ ∃ Δ : Finset R, ∀ i ∈ J, ∀ j ∈ J, i ≠ j → F i ∩ F j = Δ := by
  have hnat : #(ULift.{u} ℕ) < θ := by
    rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
    exact hθ_unc
  obtain ⟨⟨n⟩, hn⟩ :=
    exists_fiber_card_ge_of_isRegular hθ hnat hI (fun i : I => ULift.up (F i.val).card)
  let Iₙ : Set ι := {i ∈ I | (F i).card = n}
  have hIₙ : θ ≤ #Iₙ := by
    refine hn.trans (Cardinal.mk_le_of_injective
      (f := fun x : {i : I // ULift.up (F i.val).card = ULift.up n} =>
        ⟨x.val.val, x.val.property, ?_⟩) ?_)
    · exact congrArg ULift.down x.property
    · intro a b hab
      dsimp only at hab
      exact Subtype.ext (Subtype.ext (Subtype.mk.inj hab))
  obtain ⟨J, hJsub, hJθ, Δ, hΔ⟩ :=
    exists_delta_system_le hθ hθ_unc n Iₙ F hIₙ (fun i hi => le_of_eq hi.2)
  exact ⟨J, hJsub.trans fun _ h => h.1, hJθ, Δ, hΔ⟩

end TopologyByExample.HomogeneousCellularity

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.HomogeneousCellularity.RowSpace
section _Consolidated_002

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

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.HomogeneousCellularity.Extensions
section _Consolidated_003

/-!
# Pointed extension lemmas for the row space

This file formalizes Section 2 of the proof ("Matching pointed extensions"):
* `PartialIso κ p q`: a pointed homeomorphism `X_A ≃ₜ X_B` between closed row sets sending
  `p ↾ A` to `q ↾ B`.
* `realizeIsolatedPair`: the two-row (bit + row) realization of `E(Y, G)` with an isolated value
  at the indicated point.
* `extendIsolated` (Lemma 1): extending by one row on the left when `p_r = val j`, adding two rows
  on the right.
* `extendStep` (Lemma 2): extending by one row on the left in general, adding at most `κ` rows on
  each side via diagonalization and order reversal.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample.HomogeneousCellularity

/-! ### 0. Topology helpers -/

/-- A continuous bijection from a compact space to a `T₂` space is a homeomorphism. -/
noncomputable def homeoOfContinuousBijective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [CompactSpace X] [T2Space Y] (f : X → Y) (hf : Continuous f)
    (hbij : Function.Bijective f) : X ≃ₜ Y :=
  let e := Equiv.ofBijective f hbij
  { toEquiv := e
    continuous_toFun := hf
    continuous_invFun := by
      rw [continuous_iff_isClosed]
      intro s hs
      have heq : e.symm ⁻¹' s = f '' s := by
        ext y
        constructor
        · intro hy
          exact ⟨e.symm y, hy, e.apply_symm_apply y⟩
        · rintro ⟨x, hxs, rfl⟩
          change e.symm (e x) ∈ s
          rwa [e.symm_apply_apply]
      change IsClosed (e.symm ⁻¹' s)
      rw [heq]
      exact (hs.isCompact.image hf).isClosed }

/-- Piecewise definition on a clopen set is continuous. -/
theorem continuous_if_clopen {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {S : Set X} (hS : IsClopen S) {f g : X → Y} (hf : Continuous f) (hg : Continuous g)
    [∀ x, Decidable (x ∈ S)] :
    Continuous (fun x => if x ∈ S then f x else g x) := by
  rw [continuous_def]
  intro U hU
  have heq : (fun x => if x ∈ S then f x else g x) ⁻¹' U = (S ∩ f ⁻¹' U) ∪ (Sᶜ ∩ g ⁻¹' U) := by
    ext x; by_cases hx : x ∈ S <;> simp [hx]
  rw [heq]
  exact (hS.isOpen.inter (hU.preimage hf)).union (hS.compl.isOpen.inter (hU.preimage hg))

/-! ### 1. Partial pointed homeomorphisms `PartialIso` -/

/-- A pointed homeomorphism `X_A ≃ₜ X_B` between closed sets of rows `A, B`, carrying `p ↾ A`
to `q ↾ B`. -/
structure PartialIso (κ : Cardinal.{0}) (p q : RowSpace κ) where
  /-- Left closed set of rows. -/
  A : Set (Row κ)
  /-- Right closed set of rows. -/
  B : Set (Row κ)
  /-- Closure of `A` under dependencies. -/
  hA : IsClosedSet A
  /-- Closure of `B` under dependencies. -/
  hB : IsClosedSet B
  /-- Homeomorphism `X_A ≃ₜ X_B`. -/
  h : XSub κ A ≃ₜ XSub κ B
  /-- Preservation of the indicated points. -/
  hpq : h (restrictFromFull hA p) = restrictFromFull hB q

namespace PartialIso

variable {κ : Cardinal.{0}} {p q : RowSpace κ}

/-- `ψ` extends `φ` if `φ.A ⊆ ψ.A`, `φ.B ⊆ ψ.B`, and `ψ.h` commutes with the restriction maps. -/
def Extends (φ ψ : PartialIso κ p q) : Prop :=
  ∃ (hA : φ.A ⊆ ψ.A) (hB : φ.B ⊆ ψ.B),
    ∀ x : XSub κ ψ.A, restrictSub φ.hB hB (ψ.h x) = φ.h (restrictSub φ.hA hA x)

theorem extends_refl (φ : PartialIso κ p q) : φ.Extends φ :=
  ⟨Subset.rfl, Subset.rfl, fun x => by
    have h1 : restrictSub φ.hB Subset.rfl (φ.h x) = φ.h x := by ext r; rfl
    have h2 : restrictSub φ.hA Subset.rfl x = x := by ext r; rfl
    rw [h1, h2]⟩

theorem extends_trans {φ₁ φ₂ φ₃ : PartialIso κ p q}
    (h12 : φ₁.Extends φ₂) (h23 : φ₂.Extends φ₃) : φ₁.Extends φ₃ := by
  obtain ⟨hA12, hB12, hc12⟩ := h12
  obtain ⟨hA23, hB23, hc23⟩ := h23
  refine ⟨hA12.trans hA23, hB12.trans hB23, fun x => ?_⟩
  have hL : restrictSub φ₁.hB (hB12.trans hB23) (φ₃.h x) =
      restrictSub φ₁.hB hB12 (restrictSub φ₂.hB hB23 (φ₃.h x)) := by ext r; rfl
  have hR : restrictSub φ₁.hA (hA12.trans hA23) x =
      restrictSub φ₁.hA hA12 (restrictSub φ₂.hA hA23 x) := by ext r; rfl
  rw [hL, hc23, hc12, hR]

/-- Swapping the left and right sides of a `PartialIso`. -/
def symm (φ : PartialIso κ p q) : PartialIso κ q p where
  A := φ.B
  B := φ.A
  hA := φ.hB
  hB := φ.hA
  h := φ.h.symm
  hpq := by rw [← φ.hpq, Homeomorph.symm_apply_apply]

theorem extends_symm {φ ψ : PartialIso κ p q} (h : φ.Extends ψ) :
    φ.symm.Extends ψ.symm := by
  obtain ⟨hA, hB, hc⟩ := h
  refine ⟨hB, hA, fun (y : XSub κ ψ.B) => ?_⟩
  apply φ.h.injective
  have h1 := hc (ψ.h.symm y)
  rw [ψ.h.apply_symm_apply] at h1
  exact h1.symm.trans (φ.h.apply_symm_apply (restrictSub φ.hB hB y)).symm

/-- The empty partial isomorphism between `X_∅` and `X_∅`. -/
def empty (κ : Cardinal.{0}) (p q : RowSpace κ) : PartialIso κ p q where
  A := ∅
  B := ∅
  hA := isClosedSet_empty
  hB := isClosedSet_empty
  h :=
    { toFun := fun x => x
      invFun := fun x => x
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      continuous_toFun := continuous_id
      continuous_invFun := continuous_id }
  hpq := by ext ⟨r, hr⟩; exact hr.elim

theorem empty_extends (φ : PartialIso κ p q) : (empty κ p q).Extends φ :=
  ⟨empty_subset _, empty_subset _, fun _ => by ext ⟨r, hr⟩; exact hr.elim⟩

end PartialIso

/-! ### 2. Permission extensions `PermExt` -/

/-- The extension `E(Y, G) = {(y, t) ∈ Y × D | ∀ i, t = val i → y ∈ G i}`. -/
abbrev PermExt {κ : Cardinal.{0}} {Y : Type 0} (G : ValIdx κ → Set Y) : Type 0 :=
  {yt : Y × BlankOr (ValIdx κ) // ∀ i : ValIdx κ, yt.2 = BlankOr.val i → yt.1 ∈ G i}

theorem isClosed_permExt {κ : Cardinal.{0}} {Y : Type 0} [TopologicalSpace Y]
    {G : ValIdx κ → Set Y} (hG : ∀ i, IsClopen (G i)) :
    IsClosed {yt : Y × BlankOr (ValIdx κ) | ∀ i : ValIdx κ, yt.2 = BlankOr.val i → yt.1 ∈ G i} := by
  have heq : {yt : Y × BlankOr (ValIdx κ) | ∀ i : ValIdx κ, yt.2 = BlankOr.val i → yt.1 ∈ G i} =
      ⋂ i : ValIdx κ, ({yt : Y × BlankOr (ValIdx κ) | yt.2 = BlankOr.val i} ∩
        {yt : Y × BlankOr (ValIdx κ) | yt.1 ∈ G i}ᶜ)ᶜ := by
    ext yt
    simp only [mem_ofPred_eq, mem_iInter, mem_compl_iff, mem_inter_iff, not_and, not_not]
  rw [heq]
  refine isClosed_iInter fun i => ?_
  rw [isClosed_compl_iff]
  exact ((BlankOr.isClopen_singleton_val i).preimage continuous_snd).isOpen.inter
    ((hG i).compl.isOpen.preimage continuous_fst)

theorem compactSpace_permExt {κ : Cardinal.{0}} {Y : Type 0} [TopologicalSpace Y]
    [CompactSpace Y] {G : ValIdx κ → Set Y} (hG : ∀ i, IsClopen (G i)) :
    CompactSpace (PermExt G) :=
  isCompact_iff_compactSpace.mp (isClosed_permExt hG).isCompact

/-- The clopen permission sets on `XSub κ A` determined by a row `r` with `r.deps ⊆ A`. -/
def rowPerms {κ : Cardinal.{0}} {A : Set (Row κ)} (r : Row κ) (i : ValIdx κ) :
    Set (XSub κ A) :=
  {x : XSub κ A | (r.formula i).eval (extendBlank x.val)}

theorem isClopen_rowPerms {κ : Cardinal.{0}} {A : Set (Row κ)} (r : Row κ) (i : ValIdx κ) :
    IsClopen (rowPerms (A := A) r i) := by
  have hcont_ext : Continuous (fun x : XSub κ A => extendBlank x.val) := by
    rw [continuous_pi_iff]
    intro s
    by_cases hs : s ∈ A
    · have : (fun x : XSub κ A => extendBlank x.val s) = fun x => x.val ⟨s, hs⟩ := by
        ext x; exact extendBlank_of_mem x.val hs
      rw [this]
      exact (continuous_apply (⟨s, hs⟩ : A)).comp continuous_subtypeVal
    · have : (fun x : XSub κ A => extendBlank x.val s) = fun _ => BlankOr.blank := by
        ext x; exact extendBlank_of_not_mem x.val hs
      rw [this]
      exact continuous_const
  exact (Formula.isClopen_eval (r.formula i)).preimage hcont_ext

/-- Natural homeomorphism `XSub κ (insert r A) ≃ₜ PermExt G` when `r ∉ A`, `r.deps ⊆ A`, and
`r` implements `G` on `XSub κ A`. -/
noncomputable def xSubInsertHomeomorph {κ : Cardinal.{0}} {A : Set (Row κ)} (hA : IsClosedSet A)
    {r : Row κ} (hrA : r ∉ A) (hrDeps : r.deps ⊆ A)
    {G : ValIdx κ → Set (XSub κ A)} (hG : ∀ i, IsClopen (G i))
    (hrG : ∀ (i : ValIdx κ) (x : XSub κ A), (r.formula i).eval (extendBlank x.val) ↔ x ∈ G i) :
    XSub κ (insert r A) ≃ₜ PermExt G := by
  classical
  have : CompactSpace (PermExt G) := compactSpace_permExt hG
  let toF : XSub κ (insert r A) → PermExt G := fun x =>
    ⟨(restrictSub hA (subset_insert r A) x, x.val ⟨r, mem_insert r A⟩), fun i hi => by
      have hsat := x.property ⟨r, mem_insert r A⟩ i hi
      rw [← hrG i]
      refine (Formula.eval_congr (r.formula i) ?_).mp hsat
      intro s hs
      have hsA : s ∈ A := hrDeps (mem_iUnion.mpr ⟨i, hs⟩)
      simp [restrictSub, extendBlank_of_mem _ hsA, extendBlank_of_mem _ (subset_insert r A hsA)]⟩
  let invF : PermExt G → XSub κ (insert r A) := fun yt =>
    ⟨fun s => if hs : s.val = r then yt.val.2 else yt.val.1.val ⟨s.val, by
        rcases mem_insert_iff.mp s.property with h | h
        · exact (hs h).elim
        · exact h⟩,
      fun s i hsi => by
        rcases mem_insert_iff.mp s.property with hsr | hsA
        · simp only [hsr, ↓reduceDIte] at hsi
          have hyG : yt.val.1 ∈ G i := yt.property i hsi
          have hsat : (r.formula i).eval (extendBlank yt.val.1.val) := (hrG i _).mpr hyG
          have hcongr : (s.val.formula i).eval (extendBlank yt.val.1.val) := by
            simpa [hsr] using hsat
          refine (Formula.eval_congr (s.val.formula i) ?_).mp hcongr
          intro u hu
          have huA : u ∈ A := by
            have : u ∈ r.deps := mem_iUnion.mpr ⟨i, by simpa [hsr] using hu⟩
            exact hrDeps this
          have hur : u ≠ r := fun h => hrA (h ▸ huA)
          simp [extendBlank_of_mem _ huA, extendBlank_of_mem _ (subset_insert r A huA), hur]
        · have hsr : s.val ≠ r := fun h => hrA (h ▸ hsA)
          simp only [hsr, ↓reduceDIte] at hsi
          have hsat := yt.val.1.property ⟨s.val, hsA⟩ i hsi
          refine (Formula.eval_congr (s.val.formula i) ?_).mp hsat
          intro u hu
          have huA : u ∈ A := hA s.val hsA (mem_iUnion.mpr ⟨i, hu⟩)
          have hur : u ≠ r := fun h => hrA (h ▸ huA)
          simp [extendBlank_of_mem _ huA, extendBlank_of_mem _ (subset_insert r A huA), hur]⟩
  have hcont : Continuous toF := by
    refine Continuous.subtype_mk (Continuous.prodMk (continuous_restrictSub hA (subset_insert r A))
      ((continuous_apply (⟨r, mem_insert r A⟩ : (insert r A : Set (Row κ)))).comp
        continuous_subtypeVal)) _
  have hbij : Function.Bijective toF := by
    refine Function.bijective_iff_has_inverse.mpr ⟨invF, fun x => ?_, fun yt => ?_⟩
    · ext ⟨s, hs⟩
      dsimp [toF, invF, restrictSub]
      by_cases hsr : s = r
      · subst hsr; simp
      · simp [hsr]
    · apply Subtype.ext
      apply Prod.ext
      · ext ⟨s, hs⟩
        have hsr : s ≠ r := fun h => hrA (h ▸ hs)
        simp [toF, invF, restrictSub, hsr]
      · simp [toF, invF]
  exact homeoOfContinuousBijective toF hcont hbij

@[simp]
theorem xSubInsertHomeomorph_apply_fst {κ : Cardinal.{0}} {A : Set (Row κ)} (hA : IsClosedSet A)
    {r : Row κ} (hrA : r ∉ A) (hrDeps : r.deps ⊆ A)
    {G : ValIdx κ → Set (XSub κ A)} (hG : ∀ i, IsClopen (G i))
    (hrG : ∀ (i : ValIdx κ) (x : XSub κ A), (r.formula i).eval (extendBlank x.val) ↔ x ∈ G i)
    (x : XSub κ (insert r A)) :
    (xSubInsertHomeomorph hA hrA hrDeps hG hrG x).val.1 =
      restrictSub hA (subset_insert r A) x := rfl

@[simp]
theorem xSubInsertHomeomorph_apply_snd {κ : Cardinal.{0}} {A : Set (Row κ)} (hA : IsClosedSet A)
    {r : Row κ} (hrA : r ∉ A) (hrDeps : r.deps ⊆ A)
    {G : ValIdx κ → Set (XSub κ A)} (hG : ∀ i, IsClopen (G i))
    (hrG : ∀ (i : ValIdx κ) (x : XSub κ A), (r.formula i).eval (extendBlank x.val) ↔ x ∈ G i)
    (x : XSub κ (insert r A)) :
    (xSubInsertHomeomorph hA hrA hrDeps hG hrG x).val.2 = x.val ⟨r, mem_insert r A⟩ := rfl

/-- Helper: transporting `PermExt` along a homeomorphism of bases. -/
def permExtMap {κ : Cardinal.{0}} {Y Z : Type 0} [TopologicalSpace Y] [TopologicalSpace Z]
    (h : Y ≃ₜ Z) {G : ValIdx κ → Set Y} :
    PermExt G ≃ₜ PermExt (fun i => h.symm ⁻¹' G i) where
  toFun yt := ⟨(h yt.val.1, yt.val.2), fun i hi => by
    change h.symm (h yt.val.1) ∈ G i
    rw [Homeomorph.symm_apply_apply]
    exact yt.property i hi⟩
  invFun zt := ⟨(h.symm zt.val.1, zt.val.2), fun i hi => zt.property i hi⟩
  left_inv yt := by apply Subtype.ext; apply Prod.ext <;> simp
  right_inv zt := by apply Subtype.ext; apply Prod.ext <;> simp
  continuous_toFun := Continuous.subtype_mk
    ((h.continuous.comp continuous_fst).prodMk continuous_snd |>.comp continuous_subtypeVal) _
  continuous_invFun := Continuous.subtype_mk
    ((h.symm.continuous.comp continuous_fst).prodMk continuous_snd |>.comp continuous_subtypeVal) _

@[simp]
theorem permExtMap_apply_fst {κ : Cardinal.{0}} {Y Z : Type 0} [TopologicalSpace Y]
    [TopologicalSpace Z] (h : Y ≃ₜ Z) {G : ValIdx κ → Set Y} (yt : PermExt G) :
    (permExtMap h yt).val.1 = h yt.val.1 := rfl

@[simp]
theorem permExtMap_apply_snd {κ : Cardinal.{0}} {Y Z : Type 0} [TopologicalSpace Y]
    [TopologicalSpace Z] (h : Y ≃ₜ Z) {G : ValIdx κ → Set Y} (yt : PermExt G) :
    (permExtMap h yt).val.2 = yt.val.2 := rfl

/-! ### 3. Two-row realization of an isolated value (`realizeIsolatedPair`) -/

set_option linter.longDeclaration false in
/-- Given a closed set `A`, a forbidden set `E` with `A ⊆ E` and `#E < 2^κ`, clopen permissions
`G` on `XSub κ A`, a point `p : RowSpace κ`, and an isolated value `j : ValIdx κ` such that
`p ↾ A ∈ G j`, there exist two distinct fresh rows `b, u ∉ E` (`b ≠ u`) with `b.deps ⊆ A` and
`u.deps ⊆ insert b A`, and a homeomorphism `Φ : XSub κ (insert u (insert b A)) ≃ₜ PermExt G`
commuting with projection to `XSub κ A` and sending `p ↾ (insert u (insert b A))` to
`(p ↾ A, BlankOr.val j)`. -/
theorem realizeIsolatedPair {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    {A E : Set (Row κ)} (hA : IsClosedSet A) (hAE : A ⊆ E) (hE : #E < lambdaCard κ)
    (G : ValIdx κ → Set (XSub κ A)) (hG : ∀ i, IsClopen (G i))
    (p : RowSpace κ) (j : ValIdx κ) (hpG : restrictFromFull hA p ∈ G j) :
    ∃ (b u : Row κ) (_ : b ∉ E) (_ : u ∉ E) (_ : u ≠ b)
      (hbDeps : b.deps ⊆ A) (huDeps : u.deps ⊆ insert b A)
      (Φ : XSub κ (insert u (insert b A)) ≃ₜ PermExt G),
      (∀ x, (Φ x).val.1 = restrictSub hA ((subset_insert b A).trans (subset_insert u _)) x) ∧
      (Φ (restrictFromFull (isClosedSet_insert (isClosedSet_insert hA hbDeps) huDeps) p)).val =
        (restrictFromFull hA p, BlankOr.val j) := by
  classical
  have : CompactSpace (PermExt G) := compactSpace_permExt hG
  -- Step 1: Choose a fresh bit `b ∉ E` with permission `G j` for `j` and `∅` for `i ≠ j`.
  -- (Using value `j` itself as the "on" value avoids needing a separate element `0 : ValIdx κ`!)
  let bitPerm : ValIdx κ → Set (XSub κ A) := fun i => if i = j then G j else ∅
  have hBitPerm : ∀ i, IsClopen (bitPerm i) := fun i => by
    by_cases hij : i = j
    · simp [bitPerm, hij, hG j]
    · simp [bitPerm, hij, isClopen_empty]
  obtain ⟨b, hbE, hbDeps, hbG⟩ := exists_fresh_row hκ hE bitPerm hBitPerm
  have hbA : b ∉ A := fun h => hbE (hAE h)
  have hAb : IsClosedSet (insert b A) := isClosedSet_insert hA hbDeps
  -- Note: on `XSub κ (insert b A)`, the `b`-coordinate is always `blank` or `val j`,
  -- and `val j` is allowed iff the `A`-restriction is in `G j`.
  have hb_only : ∀ x : XSub κ (insert b A),
      x.val ⟨b, mem_insert b A⟩ = BlankOr.blank ∨ x.val ⟨b, mem_insert b A⟩ = BlankOr.val j := by
    intro x
    cases hx : x.val ⟨b, mem_insert b A⟩ using BlankOr.cases with
    | hblank => exact Or.inl rfl
    | hval i =>
      right
      by_contra hij
      have hsat := x.property ⟨b, mem_insert b A⟩ i hx
      have hsat' : (b.formula i).eval (extendBlank (restrictSub hA (subset_insert b A) x).val) := by
        refine (Formula.eval_congr (b.formula i) ?_).mp hsat
        intro s hs
        have hsA : s ∈ A := hbDeps (mem_iUnion.mpr ⟨i, hs⟩)
        simp [restrictSub, extendBlank_of_mem _ hsA, extendBlank_of_mem _ (subset_insert b A hsA)]
      have hmem : restrictSub hA (subset_insert b A) x ∈ bitPerm i := (hbG i _).mp hsat'
      have hne : i ≠ j := fun h => hij (by rw [h])
      simp [bitPerm, hne] at hmem
  have hb_mem_Gj : ∀ x : XSub κ (insert b A),
      x.val ⟨b, mem_insert b A⟩ = BlankOr.val j → restrictSub hA (subset_insert b A) x ∈ G j := by
    intro x hxj
    have hsat := x.property ⟨b, mem_insert b A⟩ j hxj
    have hsat' : (b.formula j).eval (extendBlank (restrictSub hA (subset_insert b A) x).val) := by
      refine (Formula.eval_congr (b.formula j) ?_).mp hsat
      intro s hs
      have hsA : s ∈ A := hbDeps (mem_iUnion.mpr ⟨j, hs⟩)
      simp [restrictSub, extendBlank_of_mem _ hsA, extendBlank_of_mem _ (subset_insert b A hsA)]
    have hmem := (hbG j _).mp hsat'
    simpa [bitPerm] using hmem
  -- Step 2: Orient the bit at `p`: define clopen `O ⊆ XSub κ (insert b A)` ("bit reads on").
  let O : Set (XSub κ (insert b A)) :=
    if p.val b = BlankOr.val j then
      {x | x.val ⟨b, mem_insert b A⟩ = BlankOr.val j}
    else
      {x | restrictSub hA (subset_insert b A) x ∈ G j ∧
        x.val ⟨b, mem_insert b A⟩ ≠ BlankOr.val j}
  have hO_clopen : IsClopen O := by
    have h1 : IsClopen {x : XSub κ (insert b A) | x.val ⟨b, mem_insert b A⟩ = BlankOr.val j} :=
      (BlankOr.isClopen_singleton_val j).preimage
        ((continuous_apply (⟨b, mem_insert b A⟩ : (insert b A : Set (Row κ)))).comp
          continuous_subtypeVal)
    have h2 : IsClopen {x : XSub κ (insert b A) | restrictSub hA (subset_insert b A) x ∈ G j} :=
      (hG j).preimage (continuous_restrictSub hA (subset_insert b A))
    by_cases hpb : p.val b = BlankOr.val j
    · simpa [O, hpb] using h1
    · simp only [O, hpb, ↓reduceIte]
      exact h2.inter h1.compl
  have hp_in_O : restrictFromFull hAb p ∈ O := by
    by_cases hpb : p.val b = BlankOr.val j
    · simp [O, hpb, restrictFromFull]
    · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, restrictFromFull]
      exact ⟨hpG, hpb⟩
  have hO_sub_Gj : ∀ x ∈ O, restrictSub hA (subset_insert b A) x ∈ G j := by
    intro x hx
    by_cases hpb : p.val b = BlankOr.val j
    · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq] at hx
      exact hb_mem_Gj x hx
    · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq] at hx
      exact hx.1
  -- Step 3: Choose a fresh row `u ∉ insert b E` with deps in `insert b A`.
  have hEb : #(insert b E : Set (Row κ)) < lambdaCard κ := by
    calc #(insert b E : Set (Row κ))
        ≤ #E + 1 := Cardinal.mk_insert_le
      _ < lambdaCard κ := Cardinal.add_lt_of_lt (aleph0_le_lambdaCard κ hκ) hE
          (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 1)) (aleph0_le_lambdaCard κ hκ))
  let uPerm : ValIdx κ → Set (XSub κ (insert b A)) := fun i =>
    if i = j then ∅
    else {x | restrictSub hA (subset_insert b A) x ∈ G i} ∩ Oᶜ
  have huPerm : ∀ i, IsClopen (uPerm i) := fun i => by
    by_cases hij : i = j
    · simp [uPerm, hij, isClopen_empty]
    · simp only [uPerm, hij, ↓reduceIte]
      exact ((hG i).preimage (continuous_restrictSub hA (subset_insert b A))).inter hO_clopen.compl
  obtain ⟨u, huEb, huDeps, huG⟩ := exists_fresh_row hκ hEb uPerm huPerm
  have huE : u ∉ E := fun h => huEb (mem_insert_of_mem b h)
  have hub : u ≠ b := fun h => huEb (h ▸ mem_insert b E)
  have huAb : u ∉ insert b A := fun h => by
    rcases mem_insert_iff.mp h with rfl | hA'
    · exact hub rfl
    · exact huE (hAE hA')
  have hAbu : IsClosedSet (insert u (insert b A)) := isClosedSet_insert hAb huDeps
  -- Helper: projection from `XSub κ (insert u (insert b A))` to `insert b A` and `A`.
  let projAb : XSub κ (insert u (insert b A)) → XSub κ (insert b A) :=
    restrictSub hAb (subset_insert u (insert b A))
  let projA : XSub κ (insert u (insert b A)) → XSub κ A :=
    restrictSub hA ((subset_insert b A).trans (subset_insert u (insert b A)))
  -- Helper: when `projAb x ∈ O`, `u` is forced blank!
  have hu_blank_of_O : ∀ x : XSub κ (insert u (insert b A)),
      projAb x ∈ O → x.val ⟨u, mem_insert u _⟩ = BlankOr.blank := by
    intro x hxO
    cases hxu : x.val ⟨u, mem_insert u _⟩ using BlankOr.cases with
    | hblank => rfl
    | hval i =>
      exfalso
      have hsat := x.property ⟨u, mem_insert u _⟩ i hxu
      have hsat' : (u.formula i).eval (extendBlank (projAb x).val) := by
        refine (Formula.eval_congr (u.formula i) ?_).mp hsat
        intro s hs
        have hsAb : s ∈ insert b A := huDeps (mem_iUnion.mpr ⟨i, hs⟩)
        simp [projAb, restrictSub, extendBlank_of_mem _ hsAb,
          extendBlank_of_mem _ (subset_insert u _ hsAb)]
      have hmem := (huG i _).mp hsat'
      by_cases hij : i = j
      · simp [uPerm, hij] at hmem
      · simp only [uPerm, hij, ↓reduceIte, mem_inter_iff, mem_compl_iff] at hmem
        exact hmem.2 hxO
  -- Helper: `x_u` can never be `val j`.
  have hu_ne_j : ∀ x : XSub κ (insert u (insert b A)),
      x.val ⟨u, mem_insert u _⟩ ≠ BlankOr.val j := by
    intro x hxj
    have hsat := x.property ⟨u, mem_insert u _⟩ j hxj
    have hsat' : (u.formula j).eval (extendBlank (projAb x).val) := by
      refine (Formula.eval_congr (u.formula j) ?_).mp hsat
      intro s hs
      have hsAb : s ∈ insert b A := huDeps (mem_iUnion.mpr ⟨j, hs⟩)
      simp [projAb, restrictSub, extendBlank_of_mem _ hsAb,
        extendBlank_of_mem _ (subset_insert u _ hsAb)]
    have hmem := (huG j _).mp hsat'
    simp [uPerm] at hmem
  -- Step 4: Define the decoding map `Φ : XSub κ (insert u (insert b A)) → PermExt G`.
  let toF : XSub κ (insert u (insert b A)) → PermExt G := fun x =>
    ⟨(projA x, if projAb x ∈ O then BlankOr.val j else x.val ⟨u, mem_insert u _⟩),
      fun i hi => by
        by_cases hxO : projAb x ∈ O
        · simp only [hxO, ↓reduceIte] at hi
          have hij : j = i := BlankOr.val_injective hi
          subst hij
          exact hO_sub_Gj (projAb x) hxO
        · simp only [hxO, ↓reduceIte] at hi
          have hsat := x.property ⟨u, mem_insert u _⟩ i hi
          have hsat' : (u.formula i).eval (extendBlank (projAb x).val) := by
            refine (Formula.eval_congr (u.formula i) ?_).mp hsat
            intro s hs
            have hsAb : s ∈ insert b A := huDeps (mem_iUnion.mpr ⟨i, hs⟩)
            simp [projAb, restrictSub, extendBlank_of_mem _ hsAb,
              extendBlank_of_mem _ (subset_insert u _ hsAb)]
          have hmem := (huG i _).mp hsat'
          by_cases hij : i = j
          · simp [uPerm, hij] at hmem
          · simp only [uPerm, hij, ↓reduceIte, mem_inter_iff] at hmem
            exact hmem.1⟩
  have hcont : Continuous toF := by
    refine Continuous.subtype_mk (Continuous.prodMk
      (continuous_restrictSub hA ((subset_insert b A).trans (subset_insert u _))) ?_) _
    have hO_pre : IsClopen {x : XSub κ (insert u (insert b A)) | projAb x ∈ O} :=
      hO_clopen.preimage (continuous_restrictSub hAb (subset_insert u _))
    exact continuous_if_clopen hO_pre continuous_const
      ((continuous_apply (⟨u, mem_insert u _⟩ : (insert u (insert b A) : Set (Row κ)))).comp
        continuous_subtypeVal)
  -- Step 5: Prove `toF` is bijective!
  have hbij : Function.Bijective toF := by
    constructor
    · -- Injective
      intro x₁ x₂ heq
      have hA_eq : projA x₁ = projA x₂ := congrArg (fun yt => yt.val.1) heq
      have hT_eq : (if projAb x₁ ∈ O then BlankOr.val j else x₁.val ⟨u, mem_insert u _⟩) =
          (if projAb x₂ ∈ O then BlankOr.val j else x₂.val ⟨u, mem_insert u _⟩) :=
        congrArg (fun yt => yt.val.2) heq
      have hO_iff : projAb x₁ ∈ O ↔ projAb x₂ ∈ O := by
        constructor <;> intro h
        · by_contra h2
          simp only [h, h2, ↓reduceIte] at hT_eq
          exact hu_ne_j x₂ hT_eq.symm
        · by_contra h1
          simp only [h1, h, ↓reduceIte] at hT_eq
          exact hu_ne_j x₁ hT_eq
      have hb_eq : x₁.val ⟨b, mem_insert_of_mem u (mem_insert b A)⟩ =
          x₂.val ⟨b, mem_insert_of_mem u (mem_insert b A)⟩ := by
        have h1 := hb_only (projAb x₁)
        have h2 := hb_only (projAb x₂)
        by_cases hpb : p.val b = BlankOr.val j
        · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq] at hO_iff
          rcases h1 with h1b | h1j <;> rcases h2 with h2b | h2j
          · exact h1b.trans h2b.symm
          · exfalso
            have := hO_iff.mpr h2j
            exact BlankOr.blank_ne_val j (h1b.symm.trans this)
          · exfalso
            have := hO_iff.mp h1j
            exact BlankOr.blank_ne_val j (h2b.symm.trans this)
          · exact h1j.trans h2j.symm
        · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq] at hO_iff
          have hGj_iff : restrictSub hA (subset_insert b A) (projAb x₁) ∈ G j ↔
              restrictSub hA (subset_insert b A) (projAb x₂) ∈ G j := by
            have : restrictSub hA (subset_insert b A) (projAb x₁) =
                restrictSub hA (subset_insert b A) (projAb x₂) := hA_eq
            rw [this]
          rcases h1 with h1b | h1j <;> rcases h2 with h2b | h2j
          · exact h1b.trans h2b.symm
          · exfalso
            have hx2G : restrictSub hA (subset_insert b A) (projAb x₂) ∈ G j :=
              hb_mem_Gj (projAb x₂) h2j
            have hx1G : restrictSub hA (subset_insert b A) (projAb x₁) ∈ G j := hGj_iff.mpr hx2G
            have hx1O : projAb x₁ ∈ O := by
              simp only [O, hpb, ↓reduceIte, mem_ofPred_eq]
              exact ⟨hx1G, fun h => BlankOr.blank_ne_val j (h1b.symm.trans h)⟩
            exact (hO_iff.mp ⟨hx1G, fun h => BlankOr.blank_ne_val j (h1b.symm.trans h)⟩).2 h2j
          · exfalso
            have hx1G : restrictSub hA (subset_insert b A) (projAb x₁) ∈ G j :=
              hb_mem_Gj (projAb x₁) h1j
            have hx2G : restrictSub hA (subset_insert b A) (projAb x₂) ∈ G j := hGj_iff.mp hx1G
            exact (hO_iff.mpr ⟨hx2G, fun h => BlankOr.blank_ne_val j (h2b.symm.trans h)⟩).2 h1j
          · exact h1j.trans h2j.symm
      have hu_eq : x₁.val ⟨u, mem_insert u _⟩ = x₂.val ⟨u, mem_insert u _⟩ := by
        by_cases h1 : projAb x₁ ∈ O
        · exact (hu_blank_of_O x₁ h1).trans (hu_blank_of_O x₂ (hO_iff.mp h1)).symm
        · have h2 : projAb x₂ ∉ O := fun h => h1 (hO_iff.mpr h)
          simpa [h1, h2] using hT_eq
      ext ⟨s, hs⟩
      rcases mem_insert_iff.mp hs with rfl | hs'
      · exact hu_eq
      · rcases mem_insert_iff.mp hs' with rfl | hsA
        · exact hb_eq
        · exact congrFun (congrArg Subtype.val hA_eq) ⟨s, hsA⟩
    · -- Surjective
      intro yt
      -- Pick the unique `b`-value and `u`-value for `yt = (y, t)`:
      -- First construct `xb : XSub κ (insert b A)` over `yt.val.1` that is in `O` iff `t = val j`.
      let bVal : BlankOr (ValIdx κ) :=
        if yt.val.2 = BlankOr.val j then
          if p.val b = BlankOr.val j then BlankOr.val j else BlankOr.blank
        else
          if yt.val.1 ∈ G j then
            if p.val b = BlankOr.val j then BlankOr.blank else BlankOr.val j
          else BlankOr.blank
      let uVal : BlankOr (ValIdx κ) :=
        if yt.val.2 = BlankOr.val j then BlankOr.blank else yt.val.2
      -- Build `xb : XSub κ (insert b A)` via `xSubInsertHomeomorph`
      have hxb_mem : ∀ i : ValIdx κ, bVal = BlankOr.val i → yt.val.1 ∈ bitPerm i := by
        intro i hi
        by_cases ht : yt.val.2 = BlankOr.val j
        · by_cases hpb : p.val b = BlankOr.val j
          · simp only [bVal, ht, hpb, ↓reduceIte] at hi
            have hij : j = i := BlankOr.val_injective hi
            subst hij
            simpa [bitPerm] using yt.property j ht
          · simp only [bVal, ht, hpb, ↓reduceIte] at hi
            exact (BlankOr.blank_ne_val i hi).elim
        · by_cases hyG : yt.val.1 ∈ G j
          · by_cases hpb : p.val b = BlankOr.val j
            · simp only [bVal, ht, hyG, hpb, ↓reduceIte] at hi
              exact (BlankOr.blank_ne_val i hi).elim
            · simp only [bVal, ht, hyG, hpb, ↓reduceIte] at hi
              have hij : j = i := BlankOr.val_injective hi
              subst hij
              simpa [bitPerm] using hyG
          · simp only [bVal, ht, hyG, ↓reduceIte] at hi
            exact (BlankOr.blank_ne_val i hi).elim
      let eB := xSubInsertHomeomorph hA hbA hbDeps hBitPerm hbG
      let xb : XSub κ (insert b A) := eB.symm ⟨(yt.val.1, bVal), hxb_mem⟩
      have hxb_A : restrictSub hA (subset_insert b A) xb = yt.val.1 := by
        have h := congrArg (fun z => z.val.1) (eB.apply_symm_apply ⟨(yt.val.1, bVal), hxb_mem⟩)
        exact h
      have hxb_b : xb.val ⟨b, mem_insert b A⟩ = bVal := by
        have h := congrArg (fun z => z.val.2) (eB.apply_symm_apply ⟨(yt.val.1, bVal), hxb_mem⟩)
        exact h
      have hxb_O_iff : xb ∈ O ↔ yt.val.2 = BlankOr.val j := by
        by_cases ht : yt.val.2 = BlankOr.val j
        · simp only [ht, iff_true]
          have hyG : yt.val.1 ∈ G j := yt.property j ht
          by_cases hpb : p.val b = BlankOr.val j
          · simp [O, hpb, hxb_b, bVal, ht]
          · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, hxb_A, hxb_b, bVal, ht]
            exact ⟨hyG, BlankOr.blank_ne_val j⟩
        · simp only [ht, iff_false]
          by_cases hpb : p.val b = BlankOr.val j
          · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, hxb_b, bVal, ht]
            split_ifs <;> exact BlankOr.blank_ne_val j
          · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, hxb_A, hxb_b, bVal, ht, not_and,
              not_not]
            intro hyG
            simp [hyG]
      -- Now build `x : XSub κ (insert u (insert b A))` via `xSubInsertHomeomorph`
      have hxu_mem : ∀ i : ValIdx κ, uVal = BlankOr.val i → xb ∈ uPerm i := by
        intro i hi
        by_cases ht : yt.val.2 = BlankOr.val j
        · simp only [uVal, ht, ↓reduceIte] at hi
          exact (BlankOr.blank_ne_val i hi).elim
        · simp only [uVal, ht, ↓reduceIte] at hi
          have hij : i ≠ j := fun h => ht (hi.trans (by rw [h]))
          simp only [uPerm, hij, ↓reduceIte, mem_inter_iff, mem_compl_iff, mem_ofPred_eq,
            hxb_A, hxb_O_iff]
          exact ⟨yt.property i hi, ht⟩
      let eU := xSubInsertHomeomorph hAb huAb huDeps huPerm huG
      let x : XSub κ (insert u (insert b A)) := eU.symm ⟨(xb, uVal), hxu_mem⟩
      have hx_Ab : projAb x = xb := by
        have h := congrArg (fun z => z.val.1) (eU.apply_symm_apply ⟨(xb, uVal), hxu_mem⟩)
        exact h
      have hx_u : x.val ⟨u, mem_insert u _⟩ = uVal := by
        have h := congrArg (fun z => z.val.2) (eU.apply_symm_apply ⟨(xb, uVal), hxu_mem⟩)
        exact h
      refine ⟨x, ?_⟩
      apply Subtype.ext
      apply Prod.ext
      · change projA x = yt.val.1
        have : projA x = restrictSub hA (subset_insert b A) (projAb x) := by ext s; rfl
        rw [this, hx_Ab, hxb_A]
      · dsimp only [toF]
        rw [hx_Ab, hx_u]
        by_cases ht : yt.val.2 = BlankOr.val j
        · simp [hxb_O_iff, ht]
        · simp [hxb_O_iff, ht, uVal]
  let Φ : XSub κ (insert u (insert b A)) ≃ₜ PermExt G :=
    homeoOfContinuousBijective toF hcont hbij
  refine ⟨b, u, hbE, huE, hub, hbDeps, huDeps, Φ, fun x => rfl, ?_⟩
  change (projA (restrictFromFull hAbu p),
    if projAb (restrictFromFull hAbu p) ∈ O then BlankOr.val j
    else (restrictFromFull hAbu p).val ⟨u, mem_insert u _⟩) =
    (restrictFromFull hA p, BlankOr.val j)
  have h1 : projA (restrictFromFull hAbu p) = restrictFromFull hA p := by ext s; rfl
  have h2 : projAb (restrictFromFull hAbu p) = restrictFromFull hAb p := by ext s; rfl
  simp only [h1, h2, hp_in_O, ↓reduceIte]

/-! ### 4. Lemma 1 (`extendIsolated`) and Lemma 2 (`extendStep`) -/

/-- **Lemma 1**: If `r ∉ φ.A` has `r.deps ⊆ φ.A` and `p_r = val j`, we can extend `φ` by adding
`r` on the left and two fresh rows on the right. -/
theorem extendIsolated {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {p q : RowSpace κ}
    (φ : PartialIso κ p q) (hB_lt : #φ.B < lambdaCard κ)
    {r : Row κ} (hrA : r ∉ φ.A) (hrDeps : r.deps ⊆ φ.A)
    (j : ValIdx κ) (hpr : p.val r = BlankOr.val j) :
    ∃ ψ : PartialIso κ p q,
      φ.Extends ψ ∧ ψ.A = insert r φ.A ∧ #(ψ.B \ φ.B : Set (Row κ)) ≤ 2 := by
  -- Transport permissions of `r` across `φ.h` to `XSub κ φ.B`.
  let G_A : ValIdx κ → Set (XSub κ φ.A) := rowPerms r
  let G_B : ValIdx κ → Set (XSub κ φ.B) := fun i => φ.h.symm ⁻¹' G_A i
  have hG_A : ∀ i, IsClopen (G_A i) := isClopen_rowPerms r
  have hG_B : ∀ i, IsClopen (G_B i) := fun i => (hG_A i).preimage φ.h.symm.continuous
  have hqG : restrictFromFull φ.hB q ∈ G_B j := by
    change φ.h.symm (restrictFromFull φ.hB q) ∈ rowPerms r j
    rw [← φ.hpq, Homeomorph.symm_apply_apply]
    have hsat := p.property r j hpr
    refine (Formula.eval_congr (r.formula j) ?_).mp hsat
    intro s hs
    have hsA : s ∈ φ.A := hrDeps (mem_iUnion.mpr ⟨j, hs⟩)
    simp [restrictFromFull, extendBlank_of_mem _ hsA]
  obtain ⟨b, u, hbB, huB, hub, hbDeps, huDeps, Φ, hΦ_proj, hΦ_q⟩ :=
    realizeIsolatedPair hκ φ.hB Subset.rfl hB_lt G_B hG_B q j hqG
  let eL : XSub κ (insert r φ.A) ≃ₜ PermExt G_A :=
    xSubInsertHomeomorph φ.hA hrA hrDeps hG_A (fun _ _ => Iff.rfl)
  let hNew : XSub κ (insert r φ.A) ≃ₜ XSub κ (insert u (insert b φ.B)) :=
    (eL.trans (permExtMap φ.h)).trans Φ.symm
  have hA' : IsClosedSet (insert r φ.A) := isClosedSet_insert φ.hA hrDeps
  have hB' : IsClosedSet (insert u (insert b φ.B)) :=
    isClosedSet_insert (isClosedSet_insert φ.hB hbDeps) huDeps
  have hpq' : hNew (restrictFromFull hA' p) = restrictFromFull hB' q := by
    apply Φ.injective
    simp only [hNew, Homeomorph.trans_apply, Homeomorph.apply_symm_apply]
    apply Subtype.ext
    rw [hΦ_q]
    apply Prod.ext
    · rw [permExtMap_apply_fst]
      change φ.h (restrictSub φ.hA (subset_insert r φ.A) (restrictFromFull hA' p)) =
        restrictFromFull φ.hB q
      have : restrictSub φ.hA (subset_insert r φ.A) (restrictFromFull hA' p) =
          restrictFromFull φ.hA p := by ext s; rfl
      rw [this, φ.hpq]
    · rw [permExtMap_apply_snd]
      exact hpr
  let ψ : PartialIso κ p q := ⟨insert r φ.A, insert u (insert b φ.B), hA', hB', hNew, hpq'⟩
  refine ⟨ψ, ?_, rfl, ?_⟩
  · refine ⟨subset_insert r φ.A, (subset_insert b φ.B).trans (subset_insert u _), fun x => ?_⟩
    have h1 := hΦ_proj (hNew x)
    simp only [hNew, Homeomorph.trans_apply, Homeomorph.apply_symm_apply] at h1
    exact h1.symm
  · have hsub : (ψ.B \ φ.B : Set (Row κ)) ⊆ {u, b} := by
      intro s ⟨hs, hsB⟩
      rcases mem_insert_iff.mp hs with rfl | hs'
      · exact Or.inl rfl
      · rcases mem_insert_iff.mp hs' with rfl | hs''
        · exact Or.inr rfl
        · exact (hsB hs'').elim
    calc #(ψ.B \ φ.B : Set (Row κ))
        ≤ #({u, b} : Set (Row κ)) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ 2 := by
        calc #({u, b} : Set (Row κ))
            ≤ #({b} : Set (Row κ)) + 1 := Cardinal.mk_insert_le
          _ = 1 + 1 := by simp
          _ = 2 := one_add_one_eq_two

/-- Helper: picking a `ValIdx κ`-indexed family of disjoint fresh pairs `(b i, u i)` on the left
for Lemma 2, without transfinite recursion on the pairs (first pick `b`, then pick `u`). -/
private theorem pickInjectiveFromFamilies {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    {E : Set (Row κ)} (hE : #E < lambdaCard κ)
    (F : ValIdx κ → CopyIdx κ → Row κ) (hFinj : ∀ i, Function.Injective (F i)) :
    ∃ g : ValIdx κ → Row κ,
      Function.Injective g ∧ (∀ i, g i ∉ E) ∧ ∀ i, ∃ c : CopyIdx κ, g i = F i c := by
  classical
  -- Well-order `ValIdx κ` with order type `κ.ord` so every initial segment has size `< κ`.
  let W := κ.ord.ToType
  have hW : #W = κ := by
    rw [← Ordinal.card_type (· < · : W → W → Prop), Ordinal.type_toType, Cardinal.card_ord]
  obtain ⟨e⟩ := Cardinal.eq.mp (hW.trans (mk_valIdx κ).symm)
  -- Build `g' : W → Row κ` by `WellFounded.fix`.
  have hstep : ∀ (w : W) (prev : ∀ v : W, v < w → Row κ),
      ∃ r : Row κ, r ∉ E ∧ (∀ v (hv : v < w), r ≠ prev v hv) ∧ ∃ c, r = F (e w) c := by
    intro w prev
    let used : Set (Row κ) := E ∪ range (fun v : {v : W // v < w} => prev v.val v.property)
    have hlt_w : #{v : W // v < w} < κ := by
      have h1 : Ordinal.typein (· < · : W → W → Prop) w < κ.ord := by
        simpa [W, Ordinal.type_toType] using Ordinal.typein_lt_type (· < · : W → W → Prop) w
      have h2 := Cardinal.lt_ord.mp h1
      have h3 : (Ordinal.typein (· < · : W → W → Prop) w).card = #{v : W // v < w} := by
        rw [← Ordinal.card_type (· < · : {v : W // v < w} → _ → _)]
        congr 1
      exact h3 ▸ h2
    have hused : #used < lambdaCard κ := by
      have hrng : #(range (fun v : {v : W // v < w} => prev v.val v.property)) < lambdaCard κ :=
        (Cardinal.mk_range_le).trans_lt (hlt_w.trans (kappa_lt_lambdaCard κ))
      exact (Cardinal.mk_union_le _ _).trans_lt
        (Cardinal.add_lt_of_lt (aleph0_le_lambdaCard κ hκ) hE hrng)
    have hnot : ¬ range (F (e w)) ⊆ used := by
      intro hsub
      have hle : #(range (F (e w))) ≤ #used := Cardinal.mk_le_mk_of_subset hsub
      rw [Cardinal.mk_range_eq _ (hFinj (e w)), mk_copyIdx] at hle
      exact not_lt_of_ge hle hused
    obtain ⟨r, ⟨c, rfl⟩, hrUsed⟩ := Set.not_subset.mp hnot
    refine ⟨F (e w) c, fun h => hrUsed (Or.inl h), fun v hv hEq =>
      hrUsed (Or.inr ⟨⟨v, hv⟩, hEq.symm⟩), c, rfl⟩
  let g' : W → Row κ :=
    WellFounded.fix wellFounded_lt fun w prev => (hstep w prev).choose
  have hg'_spec : ∀ w : W,
      g' w ∉ E ∧ (∀ v < w, g' w ≠ g' v) ∧ ∃ c, g' w = F (e w) c := by
    intro w
    have hfix : g' w = (hstep w (fun v _ => g' v)).choose :=
      WellFounded.fix_eq wellFounded_lt (fun w prev => (hstep w prev).choose) w
    rw [hfix]
    exact (hstep w (fun v _ => g' v)).choose_spec
  refine ⟨fun i => g' (e.symm i), ?_, fun i => (hg'_spec (e.symm i)).1, fun i => ?_⟩
  · intro i₁ i₂ h
    by_contra hne
    have hwne : e.symm i₁ ≠ e.symm i₂ := fun h' => hne (e.symm.injective h')
    rcases lt_or_gt_of_ne hwne with hlt | hgt
    · exact (hg'_spec (e.symm i₂)).2.1 (e.symm i₁) hlt h.symm
    · exact (hg'_spec (e.symm i₁)).2.1 (e.symm i₂) hgt h
  · simpa using (hg'_spec (e.symm i)).2.2

set_option linter.longDeclaration false in
/-- **Lemma 2**: If `r ∉ φ.A` has `r.deps ⊆ φ.A`, there is an extension `ψ` of `φ` with `r ∈ ψ.A`,
adding at most `κ` rows on each side. -/
theorem extendStep {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {p q : RowSpace κ}
    (φ : PartialIso κ p q) (hA_lt : #φ.A < lambdaCard κ) (hB_lt : #φ.B < lambdaCard κ)
    {r : Row κ} (hrA : r ∉ φ.A) (hrDeps : r.deps ⊆ φ.A) :
    ∃ ψ : PartialIso κ p q,
      φ.Extends ψ ∧ r ∈ ψ.A ∧
      #(ψ.A \ φ.A : Set (Row κ)) ≤ κ ∧ #(ψ.B \ φ.B : Set (Row κ)) ≤ κ := by
  classical
  -- Case 1: `p_r` is isolated (`val j`). Use Lemma 1!
  cases hpr : p.val r using BlankOr.cases with
  | hval j =>
    obtain ⟨ψ, hext, hAeq, hBcard⟩ := extendIsolated hκ φ hB_lt hrA hrDeps j hpr
    refine ⟨ψ, hext, hAeq ▸ mem_insert r φ.A, ?_, ?_⟩
    · rw [hAeq]
      have hsub : (insert r φ.A \ φ.A : Set (Row κ)) ⊆ {r} := fun s ⟨hs, hsA⟩ => by
        rcases mem_insert_iff.mp hs with rfl | h
        · exact mem_singleton _
        · exact (hsA h).elim
      exact (Cardinal.mk_le_mk_of_subset hsub).trans
        (by
          simp only [Cardinal.mk_fintype, Fintype.card_unique, Nat.cast_one]
          exact le_trans (le_of_lt (Cardinal.natCast_lt_aleph0 (n := 1))) hκ)
    · exact hBcard.trans (le_trans (le_of_lt (Cardinal.natCast_lt_aleph0 (n := 2))) hκ)
  | hblank =>
    -- Case 2: `p_r = blank`. Transport permissions of `r` across `φ.h` to `XSub κ φ.B`.
    let G_A : ValIdx κ → Set (XSub κ φ.A) := rowPerms r
    let G_B : ValIdx κ → Set (XSub κ φ.B) := fun i => φ.h.symm ⁻¹' G_A i
    have hG_A : ∀ i, IsClopen (G_A i) := isClopen_rowPerms r
    have hG_B : ∀ i, IsClopen (G_B i) := fun i => (hG_A i).preimage φ.h.symm.continuous
    -- Subcase 2a: Some fresh copy `s ∉ φ.B` implementing `G_B` has `q_s = blank`.
    by_cases hBlankCopy : ∃ s : Row κ, s ∉ φ.B ∧ s.deps ⊆ φ.B ∧
        (∀ i (y : XSub κ φ.B), (s.formula i).eval (extendBlank y.val) ↔ y ∈ G_B i) ∧
        q.val s = BlankOr.blank
    · obtain ⟨s, hsB, hsDeps, hsG, hqs⟩ := hBlankCopy
      let eL : XSub κ (insert r φ.A) ≃ₜ PermExt G_A :=
        xSubInsertHomeomorph φ.hA hrA hrDeps hG_A (fun _ _ => Iff.rfl)
      let eR : XSub κ (insert s φ.B) ≃ₜ PermExt G_B :=
        xSubInsertHomeomorph φ.hB hsB hsDeps hG_B hsG
      let hNew : XSub κ (insert r φ.A) ≃ₜ XSub κ (insert s φ.B) :=
        (eL.trans (permExtMap φ.h)).trans eR.symm
      have hA' : IsClosedSet (insert r φ.A) := isClosedSet_insert φ.hA hrDeps
      have hB' : IsClosedSet (insert s φ.B) := isClosedSet_insert φ.hB hsDeps
      have hpq' : hNew (restrictFromFull hA' p) = restrictFromFull hB' q := by
        apply eR.injective
        simp only [hNew, Homeomorph.trans_apply, Homeomorph.apply_symm_apply]
        apply Subtype.ext
        apply Prod.ext
        · rw [permExtMap_apply_fst]
          change φ.h (restrictSub φ.hA (subset_insert r φ.A) (restrictFromFull hA' p)) =
            restrictSub φ.hB (subset_insert s φ.B) (restrictFromFull hB' q)
          have h1 : restrictSub φ.hA (subset_insert r φ.A) (restrictFromFull hA' p) =
              restrictFromFull φ.hA p := by ext u; rfl
          have h2 : restrictSub φ.hB (subset_insert s φ.B) (restrictFromFull hB' q) =
              restrictFromFull φ.hB q := by ext u; rfl
          rw [h1, h2, φ.hpq]
        · rw [permExtMap_apply_snd]
          exact hpr.trans hqs.symm
      let ψ : PartialIso κ p q := ⟨insert r φ.A, insert s φ.B, hA', hB', hNew, hpq'⟩
      refine ⟨ψ, ⟨subset_insert r φ.A, subset_insert s φ.B, fun x => ?_⟩, mem_insert r φ.A, ?_, ?_⟩
      · have h1 := congrArg (fun z => z.val.1) (eR.apply_symm_apply (permExtMap φ.h (eL x)))
        exact h1
      · have hsub : (insert r φ.A \ φ.A : Set (Row κ)) ⊆ {r} := fun u ⟨hu, huA⟩ =>
          (mem_insert_iff.mp hu).elim (fun h => h ▸ mem_singleton _) (fun h => (huA h).elim)
        exact (Cardinal.mk_le_mk_of_subset hsub).trans
          (by
            simp only [Cardinal.mk_fintype, Fintype.card_unique, Nat.cast_one]
            exact le_trans (le_of_lt (Cardinal.natCast_lt_aleph0 (n := 1))) hκ)
      · have hsub : (insert s φ.B \ φ.B : Set (Row κ)) ⊆ {s} := fun u ⟨hu, huB⟩ =>
          (mem_insert_iff.mp hu).elim (fun h => h ▸ mem_singleton _) (fun h => (huB h).elim)
        exact (Cardinal.mk_le_mk_of_subset hsub).trans
          (by
            simp only [Cardinal.mk_fintype, Fintype.card_unique, Nat.cast_one]
            exact le_trans (le_of_lt (Cardinal.natCast_lt_aleph0 (n := 1))) hκ)
    · -- Subcase 2b: Every fresh copy implementing `G_B` takes an isolated value at `q`.
      push Not at hBlankCopy
      obtain ⟨a, ha_inj, haB, haDeps, haG⟩ := exists_fresh_row_family hκ hB_lt G_B hG_B
      -- Extract `j i` such that `q.val (a i) = BlankOr.val (j i)`.
      have hq_iso : ∀ i : ValIdx κ, ∃ j : ValIdx κ, q.val (a i) = BlankOr.val j := by
        intro i
        cases hqai : q.val (a i) using BlankOr.cases with
        | hblank => exact (hBlankCopy (a i) (haB i) (haDeps i) (haG i) hqai).elim
        | hval j => exact ⟨j, rfl⟩
      choose j hj using hq_iso
      -- Note `q ↾ B ∈ G_B (j i)` for all `i`.
      have hqG : ∀ i : ValIdx κ, restrictFromFull φ.hB q ∈ G_B (j i) := by
        intro i
        rw [← haG i (j i)]
        have hsat := q.property (a i) (j i) (hj i)
        refine (Formula.eval_congr ((a i).formula (j i)) ?_).mp hsat
        intro s hs
        have hsB : s ∈ φ.B := haDeps i (mem_iUnion.mpr ⟨j i, hs⟩)
        simp [restrictFromFull, extendBlank_of_mem _ hsB]
      -- Enlarge right side by `range a`, then add diagonal row `d`.
      let B₁ : Set (Row κ) := φ.B ∪ range a
      have hB₁_closed : IsClosedSet B₁ := by
        intro s hs
        rcases hs with hsB | ⟨i, rfl⟩
        · exact (φ.hB s hsB).trans subset_union_left
        · exact (haDeps i).trans subset_union_left
      have hB₁_lt : #B₁ < lambdaCard κ := by
        have hrng : #(range a) < lambdaCard κ := by
          rw [Cardinal.mk_range_eq a ha_inj, mk_valIdx]
          exact kappa_lt_lambdaCard κ
        exact (Cardinal.mk_union_le _ _).trans_lt
          (Cardinal.add_lt_of_lt (aleph0_le_lambdaCard κ hκ) hB_lt hrng)
      let dPerm : ValIdx κ → Set (XSub κ B₁) := fun i =>
        {y : XSub κ B₁ | restrictSub φ.hB subset_union_left y ∈ G_B i ∧
          y.val ⟨a i, Or.inr ⟨i, rfl⟩⟩ ≠ BlankOr.val (j i)}
      have hdPerm : ∀ i, IsClopen (dPerm i) := fun i =>
        ((hG_B i).preimage (continuous_restrictSub φ.hB subset_union_left)).inter
          ((BlankOr.isClopen_singleton_val (j i)).preimage
            ((continuous_apply (⟨a i, Or.inr ⟨i, rfl⟩⟩ : B₁)).comp continuous_subtypeVal)).compl
      obtain ⟨d, hdB₁, hdDeps, hdG⟩ := exists_fresh_row hκ hB₁_lt dPerm hdPerm
      let B' : Set (Row κ) := insert d B₁
      have hB'_closed : IsClosedSet B' := isClosedSet_insert hB₁_closed hdDeps
      -- Necessarily `q.val d = blank`!
      have hqd : q.val d = BlankOr.blank := by
        cases hq : q.val d using BlankOr.cases with
        | hblank => rfl
        | hval i =>
          exfalso
          have hsat := q.property d i hq
          have hsat' : (d.formula i).eval (extendBlank (restrictFromFull hB₁_closed q).val) := by
            refine (Formula.eval_congr (d.formula i) ?_).mp hsat
            intro s hs
            have hsB₁ : s ∈ B₁ := hdDeps (mem_iUnion.mpr ⟨i, hs⟩)
            simp [restrictFromFull, extendBlank_of_mem _ hsB₁]
          have hmem := (hdG i _).mp hsat'
          exact hmem.2 (hj i)
      -- On the left: `A₁ = insert r φ.A` with `h₁ : XSub κ A₁ ≃ₜ PermExt G_B`.
      let A₁ : Set (Row κ) := insert r φ.A
      have hA₁_closed : IsClosedSet A₁ := isClosedSet_insert φ.hA hrDeps
      have hA₁_lt : #A₁ < lambdaCard κ :=
        Cardinal.mk_insert_le.trans_lt (Cardinal.add_lt_of_lt (aleph0_le_lambdaCard κ hκ) hA_lt
          (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 1)) (aleph0_le_lambdaCard κ hκ)))
      let eL : XSub κ A₁ ≃ₜ PermExt G_A :=
        xSubInsertHomeomorph φ.hA hrA hrDeps hG_A (fun _ _ => Iff.rfl)
      let h₁ : XSub κ A₁ ≃ₜ PermExt G_B := eL.trans (permExtMap φ.h)
      -- Pulled-back permissions `H i k` on `XSub κ A₁` for each `i : ValIdx κ`.
      let H : ValIdx κ → ValIdx κ → Set (XSub κ A₁) := fun i k =>
        {x : XSub κ A₁ | φ.h (restrictSub φ.hA (subset_insert r φ.A) x) ∈ G_B k ∧
          (k = j i → x.val ⟨r, mem_insert r φ.A⟩ ≠ BlankOr.val i)}
      have hH_clopen : ∀ i k, IsClopen (H i k) := fun i k => by
        have h1 : IsClopen
            {x : XSub κ A₁ | φ.h (restrictSub φ.hA (subset_insert r φ.A) x) ∈ G_B k} :=
          (hG_B k).preimage
            (φ.h.continuous.comp (continuous_restrictSub φ.hA (subset_insert r φ.A)))
        by_cases hkj : k = j i
        · have h2 : IsClopen {x : XSub κ A₁ | x.val ⟨r, mem_insert r φ.A⟩ ≠ BlankOr.val i} :=
            ((BlankOr.isClopen_singleton_val i).preimage
              ((continuous_apply (⟨r, mem_insert r φ.A⟩ : A₁)).comp continuous_subtypeVal)).compl
          have heq : H i k =
              {x : XSub κ A₁ | φ.h (restrictSub φ.hA (subset_insert r φ.A) x) ∈ G_B k} ∩
              {x : XSub κ A₁ | x.val ⟨r, mem_insert r φ.A⟩ ≠ BlankOr.val i} := by
            ext x; simp [H, hkj]
          rw [heq]; exact h1.inter h2
        · have heq : H i k =
              {x : XSub κ A₁ | φ.h (restrictSub φ.hA (subset_insert r φ.A) x) ∈ G_B k} := by
            ext x; simp [H, hkj]
          rw [heq]; exact h1
      have hp_H : ∀ i : ValIdx κ, restrictFromFull hA₁_closed p ∈ H i (j i) := by
        intro i
        refine ⟨?_, fun _ => by simp [restrictFromFull, hpr, BlankOr.blank_ne_val]⟩
        have : restrictSub φ.hA (subset_insert r φ.A) (restrictFromFull hA₁_closed p) =
            restrictFromFull φ.hA p := by ext s; rfl
        rw [this, φ.hpq]
        exact hqG i
      -- Pick disjoint pairs `(b i, u i)` outside `A₁`, each realizing `H i` at `j i`!
      -- Step A: pick `b : ValIdx κ → Row κ` injective outside `A₁`, bit for `H i (j i)`.
      let bitP : ValIdx κ → ValIdx κ → Set (XSub κ A₁) := fun i k =>
        if k = j i then H i (j i) else ∅
      have hBitP : ∀ i k, IsClopen (bitP i k) := fun i k => by
        by_cases h : k = j i
        · simp [bitP, h, hH_clopen]
        · simp [bitP, h, isClopen_empty]
      have hF_b : ∀ i, ∃ f : CopyIdx κ → Row κ, Function.Injective f ∧
          ∀ c, (f c).deps ⊆ A₁ ∧
            ∀ k (x : XSub κ A₁), ((f c).formula k).eval (extendBlank x.val) ↔ x ∈ bitP i k :=
        fun i => exists_fresh_rows hκ (bitP i) (hBitP i)
      choose Fb hFb_inj hFb_prop using hF_b
      obtain ⟨b, hb_inj, hbA₁, hb_mem⟩ := pickInjectiveFromFamilies hκ hA₁_lt Fb hFb_inj
      have hbDeps : ∀ i, (b i).deps ⊆ A₁ := fun i => by
        obtain ⟨c, hc⟩ := hb_mem i; rw [hc]; exact (hFb_prop i c).1
      have hbG : ∀ i k (x : XSub κ A₁),
          ((b i).formula k).eval (extendBlank x.val) ↔ x ∈ bitP i k := fun i k x => by
        obtain ⟨c, hc⟩ := hb_mem i; rw [hc]; exact (hFb_prop i c).2 k x
      -- Step B: For each `i`, orient `b i` at `p`, giving clopen `O i ⊆ XSub κ (insert (b i) A₁)`.
      have hAb : ∀ i, IsClosedSet (insert (b i) A₁) :=
        fun i => isClosedSet_insert hA₁_closed (hbDeps i)
      let O : ∀ i : ValIdx κ, Set (XSub κ (insert (b i) A₁)) := fun i =>
        if p.val (b i) = BlankOr.val (j i) then
          {x | x.val ⟨b i, mem_insert (b i) A₁⟩ = BlankOr.val (j i)}
        else
          {x | restrictSub hA₁_closed (subset_insert (b i) A₁) x ∈ H i (j i) ∧
            x.val ⟨b i, mem_insert (b i) A₁⟩ ≠ BlankOr.val (j i)}
      have hO_clopen : ∀ i, IsClopen (O i) := fun i => by
        have h1 : IsClopen {x : XSub κ (insert (b i) A₁) |
            x.val ⟨b i, mem_insert (b i) A₁⟩ = BlankOr.val (j i)} :=
          (BlankOr.isClopen_singleton_val (j i)).preimage
            ((continuous_apply (⟨b i, mem_insert (b i) A₁⟩ : (insert (b i) A₁ : Set (Row κ)))).comp
              continuous_subtypeVal)
        have h2 : IsClopen {x : XSub κ (insert (b i) A₁) |
            restrictSub hA₁_closed (subset_insert (b i) A₁) x ∈ H i (j i)} :=
          (hH_clopen i (j i)).preimage (continuous_restrictSub hA₁_closed (subset_insert (b i) A₁))
        by_cases hpb : p.val (b i) = BlankOr.val (j i)
        · simpa [O, hpb] using h1
        · simp only [O, hpb, ↓reduceIte]
          exact h2.inter h1.compl
      -- Step C: Pick `u : ValIdx κ → Row κ` injective outside `A₁ ∪ range b`.
      let E₁ : Set (Row κ) := A₁ ∪ range b
      have hE₁_lt : #E₁ < lambdaCard κ := by
        have hrng : #(range b) < lambdaCard κ := by
          rw [Cardinal.mk_range_eq b hb_inj, mk_valIdx]
          exact kappa_lt_lambdaCard κ
        exact (Cardinal.mk_union_le _ _).trans_lt
          (Cardinal.add_lt_of_lt (aleph0_le_lambdaCard κ hκ) hA₁_lt hrng)
      let uP : ∀ i : ValIdx κ, ValIdx κ → Set (XSub κ (insert (b i) A₁)) := fun i k =>
        if k = j i then ∅
        else {x | restrictSub hA₁_closed (subset_insert (b i) A₁) x ∈ H i k} ∩ (O i)ᶜ
      have huP : ∀ i k, IsClopen (uP i k) := fun i k => by
        by_cases hkj : k = j i
        · simp [uP, hkj, isClopen_empty]
        · simp only [uP, hkj, ↓reduceIte]
          exact ((hH_clopen i k).preimage
            (continuous_restrictSub hA₁_closed (subset_insert (b i) A₁))).inter (hO_clopen i).compl
      have hF_u : ∀ i, ∃ f : CopyIdx κ → Row κ, Function.Injective f ∧
          ∀ c, (f c).deps ⊆ insert (b i) A₁ ∧
            ∀ k (x : XSub κ (insert (b i) A₁)),
              ((f c).formula k).eval (extendBlank x.val) ↔ x ∈ uP i k :=
        fun i => exists_fresh_rows hκ (uP i) (huP i)
      choose Fu hFu_inj hFu_prop using hF_u
      obtain ⟨u, hu_inj, huE₁, hu_mem⟩ := pickInjectiveFromFamilies hκ hE₁_lt Fu hFu_inj
      have huDeps : ∀ i, (u i).deps ⊆ insert (b i) A₁ := fun i => by
        obtain ⟨c, hc⟩ := hu_mem i; rw [hc]; exact (hFu_prop i c).1
      have huG : ∀ i k (x : XSub κ (insert (b i) A₁)),
          ((u i).formula k).eval (extendBlank x.val) ↔ x ∈ uP i k := fun i k x => by
        obtain ⟨c, hc⟩ := hu_mem i; rw [hc]; exact (hFu_prop i c).2 k x
      -- Assemble `A' = A₁ ∪ range b ∪ range u`.
      let A' : Set (Row κ) := E₁ ∪ range u
      have hA'_closed : IsClosedSet A' := by
        intro s hs
        rcases hs with (hsA₁ | ⟨i, rfl⟩) | ⟨i, rfl⟩
        · exact (hA₁_closed s hsA₁).trans (subset_union_left.trans subset_union_left)
        · exact (hbDeps i).trans (subset_union_left.trans subset_union_left)
        · exact (huDeps i).trans (insert_subset (Or.inl (Or.inr ⟨i, rfl⟩))
            (subset_union_left.trans subset_union_left))
      have hPairSub : ∀ i, insert (b i) A₁ ⊆ A' := fun i =>
        insert_subset (Or.inl (Or.inr ⟨i, rfl⟩)) (subset_union_left.trans subset_union_left)
      -- Auxiliary facts about each pair `(b i, u i)` inside `XSub κ A'`:
      have hb_only : ∀ (i : ValIdx κ) (x : XSub κ (insert (b i) A₁)),
          x.val ⟨b i, mem_insert _ _⟩ = BlankOr.blank ∨
          x.val ⟨b i, mem_insert _ _⟩ = BlankOr.val (j i) := by
        intro i x
        cases hx : x.val ⟨b i, mem_insert _ _⟩ using BlankOr.cases with
        | hblank => exact Or.inl rfl
        | hval k =>
          right
          by_contra hkj
          have hsat := x.property ⟨b i, mem_insert _ _⟩ k hx
          have hsat' : ((b i).formula k).eval
              (extendBlank (restrictSub hA₁_closed (subset_insert _ _) x).val) := by
            refine (Formula.eval_congr ((b i).formula k) ?_).mp hsat
            intro s hs
            have hsA₁ : s ∈ A₁ := hbDeps i (mem_iUnion.mpr ⟨k, hs⟩)
            simp [restrictSub, extendBlank_of_mem _ hsA₁,
              extendBlank_of_mem _ (subset_insert (b i) A₁ hsA₁)]
          have hmem := (hbG i k _).mp hsat'
          have hne : k ≠ j i := fun h => hkj (by rw [h])
          simp [bitP, hne] at hmem
      have hb_mem_H : ∀ (i : ValIdx κ) (x : XSub κ (insert (b i) A₁)),
          x.val ⟨b i, mem_insert _ _⟩ = BlankOr.val (j i) →
          restrictSub hA₁_closed (subset_insert _ _) x ∈ H i (j i) := by
        intro i x hxj
        have hsat := x.property ⟨b i, mem_insert _ _⟩ (j i) hxj
        have hsat' : ((b i).formula (j i)).eval
            (extendBlank (restrictSub hA₁_closed (subset_insert _ _) x).val) := by
          refine (Formula.eval_congr ((b i).formula (j i)) ?_).mp hsat
          intro s hs
          have hsA₁ : s ∈ A₁ := hbDeps i (mem_iUnion.mpr ⟨j i, hs⟩)
          simp [restrictSub, extendBlank_of_mem _ hsA₁,
            extendBlank_of_mem _ (subset_insert (b i) A₁ hsA₁)]
        simpa [bitP] using (hbG i (j i) _).mp hsat'
      have hO_sub_H : ∀ (i : ValIdx κ) (x : XSub κ (insert (b i) A₁)),
          x ∈ O i → restrictSub hA₁_closed (subset_insert _ _) x ∈ H i (j i) := by
        intro i x hx
        by_cases hpb : p.val (b i) = BlankOr.val (j i)
        · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq] at hx
          exact hb_mem_H i x hx
        · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq] at hx
          exact hx.1
      have hu_eval : ∀ (i : ValIdx κ) (x : XSub κ A') (k : ValIdx κ),
          x.val ⟨u i, Or.inr ⟨i, rfl⟩⟩ = BlankOr.val k →
          restrictSub (hAb i) (hPairSub i) x ∈ uP i k := by
        intro i x k hxk
        have hsat := x.property ⟨u i, Or.inr ⟨i, rfl⟩⟩ k hxk
        rw [← huG i k]
        refine (Formula.eval_congr ((u i).formula k) ?_).mp hsat
        intro s hs
        have hsAb : s ∈ insert (b i) A₁ := huDeps i (mem_iUnion.mpr ⟨k, hs⟩)
        simp [restrictSub, extendBlank_of_mem _ hsAb, extendBlank_of_mem _ (hPairSub i hsAb)]
      -- Decoding coordinate for each `i`:
      let dec : ValIdx κ → XSub κ A' → BlankOr (ValIdx κ) := fun i x =>
        if restrictSub (hAb i) (hPairSub i) x ∈ O i then BlankOr.val (j i)
        else x.val ⟨u i, Or.inr ⟨i, rfl⟩⟩
      have hdec_H : ∀ (i : ValIdx κ) (x : XSub κ A') (k : ValIdx κ),
          dec i x = BlankOr.val k →
          restrictSub hA₁_closed (subset_union_left.trans subset_union_left) x ∈ H i k := by
        intro i x k hk
        by_cases hxO : restrictSub (hAb i) (hPairSub i) x ∈ O i
        · simp only [dec, hxO, ↓reduceIte] at hk
          have hkj : j i = k := BlankOr.val_injective hk
          subst hkj
          exact hO_sub_H i _ hxO
        · simp only [dec, hxO, ↓reduceIte] at hk
          have hmem := hu_eval i x k hk
          by_cases hkj : k = j i
          · simp [uP, hkj] at hmem
          · simp only [uP, hkj, ↓reduceIte, mem_inter_iff] at hmem
            exact hmem.1
      have hu_blank_of_O : ∀ (i : ValIdx κ) (x : XSub κ A'),
          restrictSub (hAb i) (hPairSub i) x ∈ O i →
          x.val ⟨u i, Or.inr ⟨i, rfl⟩⟩ = BlankOr.blank := by
        intro i x hxO
        cases hxu : x.val ⟨u i, Or.inr ⟨i, rfl⟩⟩ using BlankOr.cases with
        | hblank => rfl
        | hval k =>
          exfalso
          have hmem := hu_eval i x k hxu
          by_cases hkj : k = j i
          · simp [uP, hkj] at hmem
          · simp only [uP, hkj, ↓reduceIte, mem_inter_iff, mem_compl_iff] at hmem
            exact hmem.2 hxO
      have hu_ne_j : ∀ (i : ValIdx κ) (x : XSub κ A'),
          x.val ⟨u i, Or.inr ⟨i, rfl⟩⟩ ≠ BlankOr.val (j i) := by
        intro i x hxj
        have hmem := hu_eval i x (j i) hxj
        simp [uP] at hmem
      -- Define `toF : XSub κ A' → XSub κ B'`!
      let projA : XSub κ A' → XSub κ φ.A :=
        restrictSub φ.hA ((subset_insert r φ.A).trans (subset_union_left.trans subset_union_left))
      let projA₁ : XSub κ A' → XSub κ A₁ :=
        restrictSub hA₁_closed (subset_union_left.trans subset_union_left)
      let toF_raw : XSub κ A' → B' → BlankOr (ValIdx κ) := fun x s =>
        if hs : s.val = d then x.val ⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩
        else if hsB : s.val ∈ φ.B then (φ.h (projA x)).val ⟨s.val, hsB⟩
        else
          have hsA : s.val ∈ range a := by
            rcases mem_insert_iff.mp s.property with h | (h | h)
            · exact (hs h).elim
            · exact (hsB h).elim
            · exact h
          dec hsA.choose x
      have toF_raw_d : ∀ x, toF_raw x ⟨d, mem_insert d B₁⟩ =
          x.val ⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩ := fun x => by
        simp [toF_raw]
      have toF_raw_B : ∀ x (s : φ.B),
          toF_raw x ⟨s.val, mem_insert_of_mem d (Or.inl s.property)⟩ = (φ.h (projA x)).val s := by
        intro x s
        have hsd : s.val ≠ d := fun h => hdB₁ (Or.inl (h ▸ s.property))
        simp [toF_raw, hsd, s.property]
      have toF_raw_a : ∀ x (i : ValIdx κ),
          toF_raw x ⟨a i, mem_insert_of_mem d (Or.inr ⟨i, rfl⟩)⟩ = dec i x := by
        intro x i
        have had : a i ≠ d := fun h => hdB₁ (Or.inr ⟨i, h⟩)
        have haB' : a i ∉ φ.B := haB i
        simp only [toF_raw, had, ↓reduceDIte, haB']
        congr 1
        exact ha_inj (Exists.choose_spec (show a i ∈ range a from ⟨i, rfl⟩))
      let toF : XSub κ A' → XSub κ B' := fun x =>
        ⟨toF_raw x, fun s k hsk => by
          rcases mem_insert_iff.mp s.property with hsd | (hsB | ⟨i, hsi⟩)
          · -- `s = d`: `x_r = val k`.
            have hxr : x.val ⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩ = BlankOr.val k := by
              have hEq : s = ⟨d, mem_insert d B₁⟩ := Subtype.ext hsd
              rw [hEq, toF_raw_d] at hsk
              exact hsk
            have hsat_r := x.property ⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩ k hxr
            have hGA : projA x ∈ G_A k := by
              change (r.formula k).eval (extendBlank (projA x).val)
              refine (Formula.eval_congr (r.formula k) ?_).mp hsat_r
              intro w hw
              have hwA : w ∈ φ.A := hrDeps (mem_iUnion.mpr ⟨k, hw⟩)
              simp [projA, restrictSub, extendBlank_of_mem _ hwA,
                extendBlank_of_mem _ ((subset_insert r φ.A).trans
                  (subset_union_left.trans subset_union_left) hwA)]
            have hGB : φ.h (projA x) ∈ G_B k := by
              change φ.h.symm (φ.h (projA x)) ∈ G_A k
              rwa [Homeomorph.symm_apply_apply]
            have hdec_ne : dec k x ≠ BlankOr.val (j k) := by
              intro hdec_eq
              have hHk := hdec_H k x (j k) hdec_eq
              exact hHk.2 rfl hxr
            -- Construct the `B₁`-restriction of `toF_raw x` and evaluate `d.formula k`.
            let y₁ : XSub κ B₁ :=
              ⟨fun t => toF_raw x ⟨t.val, mem_insert_of_mem d t.property⟩, fun t m htm => by
                rcases t.property with htB | ⟨i, hti⟩
                · have hEq : toF_raw x ⟨t.val, mem_insert_of_mem d (Or.inl htB)⟩ =
                      (φ.h (projA x)).val ⟨t.val, htB⟩ := toF_raw_B x ⟨t.val, htB⟩
                  dsimp only at htm
                  rw [hEq] at htm
                  have hsat := (φ.h (projA x)).property ⟨t.val, htB⟩ m htm
                  refine (Formula.eval_congr (t.val.formula m) ?_).mp hsat
                  intro w hw
                  have hwB : w ∈ φ.B := φ.hB t.val htB (mem_iUnion.mpr ⟨m, hw⟩)
                  have hwB₁ : w ∈ B₁ := Or.inl hwB
                  rw [extendBlank_of_mem _ hwB, extendBlank_of_mem _ hwB₁]
                  exact (toF_raw_B x ⟨w, hwB⟩).symm
                · have hEq : toF_raw x ⟨t.val, mem_insert_of_mem d t.property⟩ = dec i x := by
                    have : (⟨t.val, mem_insert_of_mem d t.property⟩ : B') =
                        ⟨a i, mem_insert_of_mem d (Or.inr ⟨i, rfl⟩)⟩ := Subtype.ext hti.symm
                    rw [this, toF_raw_a]
                  dsimp only at htm
                  rw [hEq] at htm
                  have hHm := hdec_H i x m htm
                  have hsat : ((a i).formula m).eval (extendBlank (φ.h (projA x)).val) :=
                    (haG i m (φ.h (projA x))).mpr hHm.1
                  have hsat' : (t.val.formula m).eval (extendBlank (φ.h (projA x)).val) := by
                    simpa [hti] using hsat
                  refine (Formula.eval_congr (t.val.formula m) ?_).mp hsat'
                  intro w hw
                  have hwB : w ∈ φ.B := haDeps i (mem_iUnion.mpr ⟨m, by simpa [hti] using hw⟩)
                  have hwB₁ : w ∈ B₁ := Or.inl hwB
                  rw [extendBlank_of_mem _ hwB, extendBlank_of_mem _ hwB₁]
                  exact (toF_raw_B x ⟨w, hwB⟩).symm⟩
            have hy₁_d : y₁ ∈ dPerm k := by
              refine ⟨?_, ?_⟩
              · have : restrictSub φ.hB subset_union_left y₁ = φ.h (projA x) := by
                  ext w; exact toF_raw_B x w
                rwa [this]
              · simpa [y₁, toF_raw_a] using hdec_ne
            have hsat_d : (d.formula k).eval (extendBlank y₁.val) := (hdG k y₁).mpr hy₁_d
            have hsat_s : (s.val.formula k).eval (extendBlank y₁.val) := by simpa [hsd] using hsat_d
            refine (Formula.eval_congr (s.val.formula k) ?_).mp hsat_s
            intro w hw
            have hwB₁ : w ∈ B₁ := hdDeps (mem_iUnion.mpr ⟨k, by simpa [hsd] using hw⟩)
            simp [y₁, extendBlank_of_mem _ hwB₁, extendBlank_of_mem _ (mem_insert_of_mem d hwB₁)]
          · -- `s ∈ φ.B`
            have hEq : toF_raw x s = (φ.h (projA x)).val ⟨s.val, hsB⟩ := toF_raw_B x ⟨s.val, hsB⟩
            rw [hEq] at hsk
            have hsat := (φ.h (projA x)).property ⟨s.val, hsB⟩ k hsk
            refine (Formula.eval_congr (s.val.formula k) ?_).mp hsat
            intro w hw
            have hwB : w ∈ φ.B := φ.hB s.val hsB (mem_iUnion.mpr ⟨k, hw⟩)
            have hwB' : w ∈ B' := mem_insert_of_mem d (Or.inl hwB)
            rw [extendBlank_of_mem _ hwB, extendBlank_of_mem _ hwB']
            exact (toF_raw_B x ⟨w, hwB⟩).symm
          · -- `s = a i`
            have hEq : toF_raw x s = dec i x := by
              have : s = ⟨a i, mem_insert_of_mem d (Or.inr ⟨i, rfl⟩)⟩ := Subtype.ext hsi.symm
              rw [this, toF_raw_a]
            rw [hEq] at hsk
            have hHk := hdec_H i x k hsk
            have hsat : ((a i).formula k).eval (extendBlank (φ.h (projA x)).val) :=
              (haG i k (φ.h (projA x))).mpr hHk.1
            have hsat' : (s.val.formula k).eval (extendBlank (φ.h (projA x)).val) := by
              simpa [hsi] using hsat
            refine (Formula.eval_congr (s.val.formula k) ?_).mp hsat'
            intro w hw
            have hwB : w ∈ φ.B := haDeps i (mem_iUnion.mpr ⟨k, by simpa [hsi] using hw⟩)
            have hwB' : w ∈ B' := mem_insert_of_mem d (Or.inl hwB)
            rw [extendBlank_of_mem _ hwB, extendBlank_of_mem _ hwB']
            exact (toF_raw_B x ⟨w, hwB⟩).symm⟩
      -- Continuity of `toF`:
      have hcont : Continuous toF := by
        refine Continuous.subtype_mk ?_ _
        rw [continuous_pi_iff]
        intro s
        rcases mem_insert_iff.mp s.property with hsd | (hsB | ⟨i, hsi⟩)
        · have hfun : (fun x => (toF x).val s) =
              fun x => x.val ⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩ := by
            ext x
            have hEq : s = ⟨d, mem_insert d B₁⟩ := Subtype.ext hsd
            rw [hEq]; exact toF_raw_d x
          rw [hfun]
          exact (continuous_apply (⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩ : A')).comp
            continuous_subtypeVal
        · have hfun : (fun x => (toF x).val s) = fun x => (φ.h (projA x)).val ⟨s.val, hsB⟩ := by
            ext x; exact toF_raw_B x ⟨s.val, hsB⟩
          rw [hfun]
          exact ((continuous_apply (⟨s.val, hsB⟩ : φ.B)).comp continuous_subtypeVal).comp
            (φ.h.continuous.comp (continuous_restrictSub φ.hA _))
        · have hfun : (fun x => (toF x).val s) = dec i := by
            ext x
            have hEq : s = ⟨a i, mem_insert_of_mem d (Or.inr ⟨i, rfl⟩)⟩ := Subtype.ext hsi.symm
            rw [hEq]; exact toF_raw_a x i
          rw [hfun]
          have hOi : IsClopen {x : XSub κ A' | restrictSub (hAb i) (hPairSub i) x ∈ O i} :=
            (hO_clopen i).preimage (continuous_restrictSub (hAb i) (hPairSub i))
          exact continuous_if_clopen hOi continuous_const
            ((continuous_apply (⟨u i, Or.inr ⟨i, rfl⟩⟩ : A')).comp continuous_subtypeVal)
      -- Bijectivity of `toF`:
      have hbij : Function.Bijective toF := by
        constructor
        · -- Injective
          intro x₁ x₂ heq
          have hr_eq : x₁.val ⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩ =
              x₂.val ⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩ := by
            have := congrFun (congrArg Subtype.val heq) ⟨d, mem_insert d B₁⟩
            simpa [toF, toF_raw_d] using this
          have hA_eq : projA x₁ = projA x₂ := by
            apply φ.h.injective
            ext s
            have := congrFun (congrArg Subtype.val heq)
              ⟨s.val, mem_insert_of_mem d (Or.inl s.property)⟩
            simpa [toF, toF_raw_B] using this
          have hA₁_eq : projA₁ x₁ = projA₁ x₂ := by
            ext ⟨s, hs⟩
            rcases mem_insert_iff.mp hs with rfl | hsA
            · exact hr_eq
            · exact congrFun (congrArg Subtype.val hA_eq) ⟨s, hsA⟩
          have hPair_eq : ∀ i : ValIdx κ,
              x₁.val ⟨b i, Or.inl (Or.inr ⟨i, rfl⟩)⟩ = x₂.val ⟨b i, Or.inl (Or.inr ⟨i, rfl⟩)⟩ ∧
              x₁.val ⟨u i, Or.inr ⟨i, rfl⟩⟩ = x₂.val ⟨u i, Or.inr ⟨i, rfl⟩⟩ := by
            intro i
            have hdec_eq : dec i x₁ = dec i x₂ := by
              have := congrFun (congrArg Subtype.val heq)
                ⟨a i, mem_insert_of_mem d (Or.inr ⟨i, rfl⟩)⟩
              simpa [toF, toF_raw_a] using this
            let xb₁ := restrictSub (hAb i) (hPairSub i) x₁
            let xb₂ := restrictSub (hAb i) (hPairSub i) x₂
            have hO_iff : xb₁ ∈ O i ↔ xb₂ ∈ O i := by
              constructor <;> intro h
              · by_contra h2
                simp only [dec, xb₁, xb₂, h, h2, ↓reduceIte] at hdec_eq
                exact hu_ne_j i x₂ hdec_eq.symm
              · by_contra h1
                simp only [dec, xb₁, xb₂, h1, h, ↓reduceIte] at hdec_eq
                exact hu_ne_j i x₁ hdec_eq
            have hb_eq : x₁.val ⟨b i, Or.inl (Or.inr ⟨i, rfl⟩)⟩ =
                x₂.val ⟨b i, Or.inl (Or.inr ⟨i, rfl⟩)⟩ := by
              have h1 := hb_only i xb₁
              have h2 := hb_only i xb₂
              by_cases hpb : p.val (b i) = BlankOr.val (j i)
              · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq] at hO_iff
                rcases h1 with h1b | h1j <;> rcases h2 with h2b | h2j
                · exact h1b.trans h2b.symm
                · exact (BlankOr.blank_ne_val (j i) (h1b.symm.trans (hO_iff.mpr h2j))).elim
                · exact (BlankOr.blank_ne_val (j i) (h2b.symm.trans (hO_iff.mp h1j))).elim
                · exact h1j.trans h2j.symm
              · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq] at hO_iff
                have hH_iff : restrictSub hA₁_closed (subset_insert (b i) A₁) xb₁ ∈ H i (j i) ↔
                    restrictSub hA₁_closed (subset_insert (b i) A₁) xb₂ ∈ H i (j i) := by
                  have : restrictSub hA₁_closed (subset_insert (b i) A₁) xb₁ =
                      restrictSub hA₁_closed (subset_insert (b i) A₁) xb₂ := hA₁_eq
                  rw [this]
                rcases h1 with h1b | h1j <;> rcases h2 with h2b | h2j
                · exact h1b.trans h2b.symm
                · exfalso
                  have h2H := hb_mem_H i xb₂ h2j
                  have h1H := hH_iff.mpr h2H
                  exact (hO_iff.mp
                    ⟨h1H, fun h => BlankOr.blank_ne_val (j i) (h1b.symm.trans h)⟩).2 h2j
                · exfalso
                  have h1H := hb_mem_H i xb₁ h1j
                  have h2H := hH_iff.mp h1H
                  exact (hO_iff.mpr
                    ⟨h2H, fun h => BlankOr.blank_ne_val (j i) (h2b.symm.trans h)⟩).2 h1j
                · exact h1j.trans h2j.symm
            have hu_eq : x₁.val ⟨u i, Or.inr ⟨i, rfl⟩⟩ = x₂.val ⟨u i, Or.inr ⟨i, rfl⟩⟩ := by
              by_cases h1 : xb₁ ∈ O i
              · exact (hu_blank_of_O i x₁ h1).trans (hu_blank_of_O i x₂ (hO_iff.mp h1)).symm
              · have h2 : xb₂ ∉ O i := fun h => h1 (hO_iff.mpr h)
                simpa [dec, xb₁, xb₂, h1, h2] using hdec_eq
            exact ⟨hb_eq, hu_eq⟩
          ext ⟨s, hs⟩
          rcases hs with (hsA₁ | ⟨i, rfl⟩) | ⟨i, rfl⟩
          · exact congrFun (congrArg Subtype.val hA₁_eq) ⟨s, hsA₁⟩
          · exact (hPair_eq i).1
          · exact (hPair_eq i).2
        · -- Surjective
          intro y
          let yB : XSub κ φ.B :=
            restrictSub φ.hB (subset_union_left.trans (subset_insert d B₁)) y
          let xA : XSub κ φ.A := φ.h.symm yB
          let t : BlankOr (ValIdx κ) := y.val ⟨d, mem_insert d B₁⟩
          have ht_G : ∀ k : ValIdx κ, t = BlankOr.val k → xA ∈ G_A k := by
            intro k hk
            have hsat := y.property ⟨d, mem_insert d B₁⟩ k hk
            have hsat' : (d.formula k).eval
                (extendBlank (restrictSub hB₁_closed (subset_insert d B₁) y).val) := by
              refine (Formula.eval_congr (d.formula k) ?_).mp hsat
              intro w hw
              have hwB₁ : w ∈ B₁ := hdDeps (mem_iUnion.mpr ⟨k, hw⟩)
              simp [restrictSub, extendBlank_of_mem _ hwB₁,
                extendBlank_of_mem _ (mem_insert_of_mem d hwB₁)]
            have hmem := (hdG k _).mp hsat'
            exact hmem.1
          let xA₁ : XSub κ A₁ := eL.symm ⟨(xA, t), ht_G⟩
          have hxA₁_A : restrictSub φ.hA (subset_insert r φ.A) xA₁ = xA := by
            have h := congrArg (fun z => z.val.1) (eL.apply_symm_apply ⟨(xA, t), ht_G⟩)
            exact h
          have hxA₁_r : xA₁.val ⟨r, mem_insert r φ.A⟩ = t := by
            have h := congrArg (fun z => z.val.2) (eL.apply_symm_apply ⟨(xA, t), ht_G⟩)
            exact h
          -- For each `i`, `z_i = y_{a_i}` satisfies the permissions `H i` at `xA₁`:
          let z : ValIdx κ → BlankOr (ValIdx κ) :=
            fun i => y.val ⟨a i, mem_insert_of_mem d (Or.inr ⟨i, rfl⟩)⟩
          have hz_H : ∀ i k, z i = BlankOr.val k → xA₁ ∈ H i k := by
            intro i k hzk
            refine ⟨?_, fun hkj hxr => ?_⟩
            · rw [hxA₁_A, Homeomorph.apply_symm_apply]
              have hsat := y.property ⟨a i, mem_insert_of_mem d (Or.inr ⟨i, rfl⟩)⟩ k hzk
              rw [← haG i k]
              refine (Formula.eval_congr ((a i).formula k) ?_).mp hsat
              intro w hw
              have hwB : w ∈ φ.B := haDeps i (mem_iUnion.mpr ⟨k, hw⟩)
              have hwB' : w ∈ B' := mem_insert_of_mem d (Or.inl hwB)
              simp [yB, restrictSub, extendBlank_of_mem _ hwB, extendBlank_of_mem _ hwB']
            · rw [hxA₁_r] at hxr
              have hsat := y.property ⟨d, mem_insert d B₁⟩ i hxr
              have hsat' : (d.formula i).eval
                  (extendBlank (restrictSub hB₁_closed (subset_insert d B₁) y).val) := by
                refine (Formula.eval_congr (d.formula i) ?_).mp hsat
                intro w hw
                have hwB₁ : w ∈ B₁ := hdDeps (mem_iUnion.mpr ⟨i, hw⟩)
                simp [restrictSub, extendBlank_of_mem _ hwB₁,
                  extendBlank_of_mem _ (mem_insert_of_mem d hwB₁)]
              have hmem := (hdG i _).mp hsat'
              exact hmem.2 (hkj ▸ hzk)
          -- Choose `(bVal i, uVal i)` for each `i` just as in `realizeIsolatedPair`:
          let bVal : ValIdx κ → BlankOr (ValIdx κ) := fun i =>
            if z i = BlankOr.val (j i) then
              if p.val (b i) = BlankOr.val (j i) then BlankOr.val (j i) else BlankOr.blank
            else
              if xA₁ ∈ H i (j i) then
                if p.val (b i) = BlankOr.val (j i) then BlankOr.blank else BlankOr.val (j i)
              else BlankOr.blank
          let uVal : ValIdx κ → BlankOr (ValIdx κ) := fun i =>
            if z i = BlankOr.val (j i) then BlankOr.blank else z i
          let xRaw : A' → BlankOr (ValIdx κ) := fun s =>
            if hs : s.val ∈ A₁ then xA₁.val ⟨s.val, hs⟩
            else if hsB : s.val ∈ range b then bVal hsB.choose
            else
              have hsU : s.val ∈ range u := by
                rcases s.property with (h | h) | h
                · exact (hs h).elim
                · exact (hsB h).elim
                · exact h
              uVal hsU.choose
          have hxRaw_A₁ : ∀ s : A₁, xRaw ⟨s.val, Or.inl (Or.inl s.property)⟩ = xA₁.val s := by
            intro s; simp [xRaw, s.property]
          have hxRaw_b : ∀ i, xRaw ⟨b i, Or.inl (Or.inr ⟨i, rfl⟩)⟩ = bVal i := by
            intro i
            simp only [xRaw, hbA₁ i, ↓reduceDIte, mem_range, exists_apply_eq_apply]
            congr 1
            exact hb_inj (Exists.choose_spec (show ∃ i', b i' = b i from ⟨i, rfl⟩))
          have hxRaw_u : ∀ i, xRaw ⟨u i, Or.inr ⟨i, rfl⟩⟩ = uVal i := by
            intro i
            have huA₁ : u i ∉ A₁ := fun h => huE₁ i (Or.inl h)
            have huB' : u i ∉ range b := fun h => huE₁ i (Or.inr h)
            simp only [xRaw, huA₁, huB', ↓reduceDIte]
            congr 1
            exact hu_inj (Exists.choose_spec (show ∃ i', u i' = u i from ⟨i, rfl⟩))
          -- Prove `xRaw` defines an element `x : XSub κ A'`:
          have hx_valid : ∀ (s : A') (k : ValIdx κ),
              xRaw s = BlankOr.val k → (s.val.formula k).eval (extendBlank xRaw) := by
            intro s k hsk
            rcases s.property with (hsA₁ | ⟨i, hsbi⟩) | ⟨i, hsui⟩
            · rw [hxRaw_A₁ ⟨s.val, hsA₁⟩] at hsk
              have hsat := xA₁.property ⟨s.val, hsA₁⟩ k hsk
              refine (Formula.eval_congr (s.val.formula k) ?_).mp hsat
              intro w hw
              have hwA₁ : w ∈ A₁ := hA₁_closed s.val hsA₁ (mem_iUnion.mpr ⟨k, hw⟩)
              have hwA' : w ∈ A' := Or.inl (Or.inl hwA₁)
              rw [extendBlank_of_mem _ hwA₁, extendBlank_of_mem _ hwA']
              exact (hxRaw_A₁ ⟨w, hwA₁⟩).symm
            · have hEq : xRaw s = bVal i := by
                have : s = ⟨b i, Or.inl (Or.inr ⟨i, rfl⟩)⟩ := Subtype.ext hsbi.symm
                rw [this, hxRaw_b i]
              rw [hEq] at hsk
              have hbit : xA₁ ∈ bitP i k := by
                by_cases hzi : z i = BlankOr.val (j i)
                · by_cases hpb : p.val (b i) = BlankOr.val (j i)
                  · simp only [bVal, hzi, hpb, ↓reduceIte] at hsk
                    have hkj : j i = k := BlankOr.val_injective hsk
                    subst hkj
                    simpa [bitP] using hz_H i (j i) hzi
                  · simp only [bVal, hzi, hpb, ↓reduceIte] at hsk
                    exact (BlankOr.blank_ne_val k hsk).elim
                · by_cases hxH : xA₁ ∈ H i (j i)
                  · by_cases hpb : p.val (b i) = BlankOr.val (j i)
                    · simp only [bVal, hzi, hxH, hpb, ↓reduceIte] at hsk
                      exact (BlankOr.blank_ne_val k hsk).elim
                    · simp only [bVal, hzi, hxH, hpb, ↓reduceIte] at hsk
                      have hkj : j i = k := BlankOr.val_injective hsk
                      subst hkj
                      simpa [bitP] using hxH
                  · simp only [bVal, hzi, hxH, ↓reduceIte] at hsk
                    exact (BlankOr.blank_ne_val k hsk).elim
              have hsat : (s.val.formula k).eval (extendBlank xA₁.val) := by
                simpa [hsbi] using (hbG i k xA₁).mpr hbit
              refine (Formula.eval_congr (s.val.formula k) ?_).mp hsat
              intro w hw
              have hwA₁ : w ∈ A₁ := hbDeps i (mem_iUnion.mpr ⟨k, by simpa [hsbi] using hw⟩)
              have hwA' : w ∈ A' := Or.inl (Or.inl hwA₁)
              rw [extendBlank_of_mem _ hwA₁, extendBlank_of_mem _ hwA']
              exact (hxRaw_A₁ ⟨w, hwA₁⟩).symm
            · have hEq : xRaw s = uVal i := by
                have : s = ⟨u i, Or.inr ⟨i, rfl⟩⟩ := Subtype.ext hsui.symm
                rw [this, hxRaw_u i]
              rw [hEq] at hsk
              by_cases hzi : z i = BlankOr.val (j i)
              · simp only [uVal, hzi, ↓reduceIte] at hsk
                exact (BlankOr.blank_ne_val k hsk).elim
              · simp only [uVal, hzi, ↓reduceIte] at hsk
                have hkj : k ≠ j i := fun h => hzi (hsk.trans (by rw [h]))
                -- Build `xbi : XSub κ (insert (b i) A₁)` matching `xRaw` on `insert (b i) A₁`:
                let xbi : XSub κ (insert (b i) A₁) :=
                  ⟨fun w => xRaw ⟨w.val, hPairSub i w.property⟩, fun w m hwm => by
                    rcases mem_insert_iff.mp w.property with hwb | hwA₁
                    · have hEq : xRaw ⟨w.val, hPairSub i w.property⟩ = bVal i := by
                        have : (⟨w.val, hPairSub i w.property⟩ : A') =
                            ⟨b i, Or.inl (Or.inr ⟨i, rfl⟩)⟩ := Subtype.ext hwb
                        rw [this, hxRaw_b i]
                      dsimp only at hwm
                      rw [hEq] at hwm
                      have hbit : xA₁ ∈ bitP i m := by
                        by_cases hxH : xA₁ ∈ H i (j i)
                        · by_cases hpb : p.val (b i) = BlankOr.val (j i)
                          · simp only [bVal, hzi, hxH, hpb, ↓reduceIte] at hwm
                            exact (BlankOr.blank_ne_val m hwm).elim
                          · simp only [bVal, hzi, hxH, hpb, ↓reduceIte] at hwm
                            have hmj : j i = m := BlankOr.val_injective hwm
                            subst hmj
                            simpa [bitP] using hxH
                        · simp only [bVal, hzi, hxH, ↓reduceIte] at hwm
                          exact (BlankOr.blank_ne_val m hwm).elim
                      have hsat : (w.val.formula m).eval (extendBlank xA₁.val) := by
                        simpa [hwb] using (hbG i m xA₁).mpr hbit
                      refine (Formula.eval_congr (w.val.formula m) ?_).mp hsat
                      intro v hv
                      have hvA₁ : v ∈ A₁ := hbDeps i (mem_iUnion.mpr ⟨m, by simpa [hwb] using hv⟩)
                      simp [extendBlank_of_mem _ hvA₁,
                        extendBlank_of_mem _ (subset_insert (b i) A₁ hvA₁), hxRaw_A₁ ⟨v, hvA₁⟩]
                    · have hwm' : xA₁.val ⟨w.val, hwA₁⟩ = BlankOr.val m :=
                        (hxRaw_A₁ ⟨w.val, hwA₁⟩).symm.trans hwm
                      have hsat := xA₁.property ⟨w.val, hwA₁⟩ m hwm'
                      refine (Formula.eval_congr (w.val.formula m) ?_).mp hsat
                      intro v hv
                      have hvA₁ : v ∈ A₁ := hA₁_closed w.val hwA₁ (mem_iUnion.mpr ⟨m, hv⟩)
                      rw [extendBlank_of_mem _ hvA₁,
                        extendBlank_of_mem _ (subset_insert (b i) A₁ hvA₁)]
                      exact (hxRaw_A₁ ⟨v, hvA₁⟩).symm⟩
                have hxbi_A₁ : restrictSub hA₁_closed (subset_insert (b i) A₁) xbi = xA₁ := by
                  ext w; exact hxRaw_A₁ w
                have hxbi_not_O : xbi ∉ O i := by
                  have hxbi_b : xbi.val ⟨b i, mem_insert (b i) A₁⟩ = bVal i := hxRaw_b i
                  by_cases hpb : p.val (b i) = BlankOr.val (j i)
                  · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, hxbi_b, bVal, hzi]
                    split_ifs <;> exact BlankOr.blank_ne_val (j i)
                  · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, hxbi_A₁, hxbi_b, bVal, hzi,
                      not_and, not_not]
                    intro hxH
                    simp [hxH]
                have hmem : xbi ∈ uP i k := by
                  simp only [uP, hkj, ↓reduceIte, mem_inter_iff, mem_compl_iff, mem_ofPred_eq,
                    hxbi_A₁]
                  exact ⟨hz_H i k hsk, hxbi_not_O⟩
                have hsat : (s.val.formula k).eval (extendBlank xbi.val) := by
                  simpa [hsui] using (huG i k xbi).mpr hmem
                refine (Formula.eval_congr (s.val.formula k) ?_).mp hsat
                intro v hv
                have hvAb : v ∈ insert (b i) A₁ :=
                  huDeps i (mem_iUnion.mpr ⟨k, by simpa [hsui] using hv⟩)
                simp [xbi, extendBlank_of_mem _ hvAb, extendBlank_of_mem _ (hPairSub i hvAb)]
          let x : XSub κ A' := ⟨xRaw, hx_valid⟩
          refine ⟨x, ?_⟩
          have hx_A : projA x = xA := by
            have : projA x = restrictSub φ.hA (subset_insert r φ.A) xA₁ := by
              ext w; exact hxRaw_A₁ ⟨w.val, subset_insert r φ.A w.property⟩
            rw [this, hxA₁_A]
          ext ⟨s, hs⟩
          rcases mem_insert_iff.mp hs with hsd | (hsB | ⟨i, hsi⟩)
          · subst hsd
            rw [show (toF x).val ⟨s, hs⟩ =
                x.val ⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩ from toF_raw_d x]
            exact (hxRaw_A₁ ⟨r, mem_insert r φ.A⟩).trans hxA₁_r
          · rw [show (toF x).val ⟨s, hs⟩ =
                (φ.h (projA x)).val ⟨s, hsB⟩ from toF_raw_B x ⟨s, hsB⟩, hx_A,
              Homeomorph.apply_symm_apply]
            rfl
          · subst hsi
            rw [show (toF x).val ⟨a i, hs⟩ = dec i x from toF_raw_a x i]
            have hxbi_A₁ : restrictSub hA₁_closed (subset_insert (b i) A₁)
                (restrictSub (hAb i) (hPairSub i) x) = xA₁ := by
              ext w; exact hxRaw_A₁ w
            have hxbi_b : (restrictSub (hAb i) (hPairSub i) x).val ⟨b i, mem_insert (b i) A₁⟩ =
                bVal i := hxRaw_b i
            have hxbi_O_iff : restrictSub (hAb i) (hPairSub i) x ∈ O i ↔
                z i = BlankOr.val (j i) := by
              by_cases hzi : z i = BlankOr.val (j i)
              · simp only [hzi, iff_true]
                by_cases hpb : p.val (b i) = BlankOr.val (j i)
                · simp [O, hpb, hxbi_b, bVal, hzi]
                · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, hxbi_A₁, hxbi_b, bVal, hzi]
                  exact ⟨hz_H i (j i) hzi, BlankOr.blank_ne_val (j i)⟩
              · simp only [hzi, iff_false]
                by_cases hpb : p.val (b i) = BlankOr.val (j i)
                · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, hxbi_b, bVal, hzi]
                  split_ifs <;> exact BlankOr.blank_ne_val (j i)
                · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, hxbi_A₁, hxbi_b, bVal, hzi,
                    not_and, not_not]
                  intro hxH; simp [hxH]
            by_cases hzi : z i = BlankOr.val (j i)
            · simp [dec, hxbi_O_iff, hzi, z]
            · simp only [dec, hxbi_O_iff, hzi, ↓reduceIte]
              simp [x, hxRaw_u i, uVal, hzi, z]
      -- Build the homeomorphism `hNew : XSub κ A' ≃ₜ XSub κ B'` and verify all properties!
      let hNew : XSub κ A' ≃ₜ XSub κ B' :=
        homeoOfContinuousBijective toF hcont hbij
      have hpq' : hNew (restrictFromFull hA'_closed p) = restrictFromFull hB'_closed q := by
        ext ⟨s, hs⟩
        rcases mem_insert_iff.mp hs with hsd | (hsB | ⟨i, hsi⟩)
        · subst hsd
          change toF_raw (restrictFromFull hA'_closed p) ⟨s, hs⟩ = q.val s
          rw [show toF_raw (restrictFromFull hA'_closed p) ⟨s, hs⟩ =
              (restrictFromFull hA'_closed p).val ⟨r, Or.inl (Or.inl (mem_insert r φ.A))⟩ from
              toF_raw_d (restrictFromFull hA'_closed p)]
          exact hpr.trans hqd.symm
        · change toF_raw (restrictFromFull hA'_closed p) ⟨s, hs⟩ = q.val s
          rw [show toF_raw (restrictFromFull hA'_closed p) ⟨s, hs⟩ =
              (φ.h (projA (restrictFromFull hA'_closed p))).val ⟨s, hsB⟩ from
              toF_raw_B (restrictFromFull hA'_closed p) ⟨s, hsB⟩]
          have h1 : projA (restrictFromFull hA'_closed p) = restrictFromFull φ.hA p := by
            ext w; rfl
          rw [h1, φ.hpq]
          rfl
        · subst hsi
          have hEq : (⟨a i, hs⟩ : B') = ⟨a i, mem_insert_of_mem d (Or.inr ⟨i, rfl⟩)⟩ := rfl
          change toF_raw (restrictFromFull hA'_closed p) ⟨a i, hs⟩ = q.val (a i)
          rw [hEq, toF_raw_a, hj i]
          have hp_in_Oi :
              restrictSub (hAb i) (hPairSub i) (restrictFromFull hA'_closed p) ∈ O i := by
            by_cases hpb : p.val (b i) = BlankOr.val (j i)
            · simp [O, hpb, restrictSub, restrictFromFull]
            · simp only [O, hpb, ↓reduceIte, mem_ofPred_eq, restrictSub, restrictFromFull]
              exact ⟨hp_H i, hpb⟩
          simp [dec, hp_in_Oi]
      let ψ : PartialIso κ p q := ⟨A', B', hA'_closed, hB'_closed, hNew, hpq'⟩
      refine ⟨ψ, ?_, Or.inl (Or.inl (mem_insert r φ.A)), ?_, ?_⟩
      · refine ⟨(subset_insert r φ.A).trans (subset_union_left.trans subset_union_left),
          subset_union_left.trans (subset_insert d B₁), fun x => ?_⟩
        ext s
        change toF_raw x ⟨s.val, mem_insert_of_mem d (Or.inl s.property)⟩ = (φ.h (projA x)).val s
        exact toF_raw_B x s
      · -- `#(A' \ φ.A) ≤ κ`
        have hsub : (A' \ φ.A : Set (Row κ)) ⊆ ({r} ∪ range b) ∪ range u := by
          intro s ⟨hs, hsA⟩
          rcases hs with ((hsA₁ | hsB') | hsU)
          · rcases mem_insert_iff.mp hsA₁ with rfl | h
            · exact Or.inl (Or.inl (mem_singleton _))
            · exact (hsA h).elim
          · exact Or.inl (Or.inr hsB')
          · exact Or.inr hsU
        calc #(A' \ φ.A : Set (Row κ))
            ≤ #((({r} ∪ range b) ∪ range u : Set (Row κ))) := Cardinal.mk_le_mk_of_subset hsub
          _ ≤ #({r} ∪ range b : Set (Row κ)) + #(range u) := Cardinal.mk_union_le _ _
          _ ≤ (#({r} : Set (Row κ)) + #(range b)) + #(range u) :=
              add_le_add_left (Cardinal.mk_union_le _ _) _
          _ ≤ (κ + κ) + κ := by
              have h1 : #({r} : Set (Row κ)) ≤ κ := by
                simp only [Cardinal.mk_fintype, Fintype.card_unique, Nat.cast_one]
                exact le_trans (le_of_lt (Cardinal.natCast_lt_aleph0 (n := 1))) hκ
              have h2 : #(range b) ≤ κ := by
                rw [Cardinal.mk_range_eq b hb_inj, mk_valIdx]
              have h3 : #(range u) ≤ κ := by
                rw [Cardinal.mk_range_eq u hu_inj, mk_valIdx]
              gcongr
          _ = κ := by rw [Cardinal.add_eq_self hκ, Cardinal.add_eq_self hκ]
      · -- `#(B' \ φ.B) ≤ κ`
        have hsub : (B' \ φ.B : Set (Row κ)) ⊆ insert d (range a) := by
          intro s ⟨hs, hsB⟩
          rcases mem_insert_iff.mp hs with rfl | (h | h)
          · exact mem_insert _ _
          · exact (hsB h).elim
          · exact mem_insert_of_mem _ h
        calc #(B' \ φ.B : Set (Row κ))
            ≤ #(insert d (range a) : Set (Row κ)) := Cardinal.mk_le_mk_of_subset hsub
          _ ≤ #(range a) + 1 := Cardinal.mk_insert_le
          _ = κ + 1 := by rw [Cardinal.mk_range_eq a ha_inj, mk_valIdx]
          _ = κ := Cardinal.add_one_eq hκ

end TopologyByExample.HomogeneousCellularity

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.HomogeneousCellularity.Homogeneity
section _Consolidated_004

/-!
# Back-and-forth homogeneity of the row space

This file formalizes Section 3 ("Back and forth"):
* `limitChain`: the limit of a chain of `PartialIso κ p q` extensions.
* `extendIncludeRow`: including any specified row on the left (via its dependency closure in
  nondecreasing level order), adding at most `κ` rows on each side.
* `isHomogeneous_rowSpace`: transfinite back-and-forth of length `2^κ`, proving
  `IsHomogeneousSpace (RowSpace κ)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample.HomogeneousCellularity

/-! ### 1. Limit of a chain of extensions -/

/-- The limit of a nonempty chain of `PartialIso κ p q` extensions. -/
noncomputable def limitChain {κ : Cardinal.{0}} {p q : RowSpace κ} {ι : Type*}
    (φ : ι → PartialIso κ p q)
    (hchain : ∀ i j : ι, (φ i).Extends (φ j) ∨ (φ j).Extends (φ i)) :
    PartialIso κ p q := by
  classical
  let A : Set (Row κ) := ⋃ i : ι, (φ i).A
  let B : Set (Row κ) := ⋃ i : ι, (φ i).B
  have hA : IsClosedSet A := isClosedSet_iUnion fun i => (φ i).hA
  have hB : IsClosedSet B := isClosedSet_iUnion fun i => (φ i).hB
  have hA_sub : ∀ i : ι, (φ i).A ⊆ A := fun i => subset_iUnion (fun i => (φ i).A) i
  have hB_sub : ∀ i : ι, (φ i).B ⊆ B := fun i => subset_iUnion (fun i => (φ i).B) i
  -- Agreement of forward maps on overlapping `B`-coordinates:
  have hfwd_agree : ∀ (x : XSub κ A) (i j : ι) (s : Row κ) (hi : s ∈ (φ i).B) (hj : s ∈ (φ j).B),
      ((φ i).h (restrictSub (φ i).hA (hA_sub i) x)).val ⟨s, hi⟩ =
      ((φ j).h (restrictSub (φ j).hA (hA_sub j) x)).val ⟨s, hj⟩ := by
    intro x i j s hi hj
    rcases hchain i j with ⟨hAij, hBij, hcij⟩ | ⟨hAji, hBji, hcji⟩
    · have h1 := hcij (restrictSub (φ j).hA (hA_sub j) x)
      have hres : restrictSub (φ i).hA hAij (restrictSub (φ j).hA (hA_sub j) x) =
          restrictSub (φ i).hA (hA_sub i) x := by ext u; rfl
      rw [hres] at h1
      exact (congrFun (congrArg Subtype.val h1) ⟨s, hi⟩).symm
    · have h1 := hcji (restrictSub (φ i).hA (hA_sub i) x)
      have hres : restrictSub (φ j).hA hAji (restrictSub (φ i).hA (hA_sub i) x) =
          restrictSub (φ j).hA (hA_sub j) x := by ext u; rfl
      rw [hres] at h1
      exact congrFun (congrArg Subtype.val h1) ⟨s, hj⟩
  -- Agreement of inverse maps on overlapping `A`-coordinates:
  have hinv_agree : ∀ (y : XSub κ B) (i j : ι) (s : Row κ) (hi : s ∈ (φ i).A) (hj : s ∈ (φ j).A),
      ((φ i).h.symm (restrictSub (φ i).hB (hB_sub i) y)).val ⟨s, hi⟩ =
      ((φ j).h.symm (restrictSub (φ j).hB (hB_sub j) y)).val ⟨s, hj⟩ := by
    intro y i j s hi hj
    rcases hchain i j with hij | hji
    · obtain ⟨hBij, hAij, hcij⟩ := PartialIso.extends_symm hij
      have h1 := hcij (restrictSub (φ j).symm.hA (hB_sub j) y)
      have hres : restrictSub (φ i).symm.hA hBij (restrictSub (φ j).symm.hA (hB_sub j) y) =
          restrictSub (φ i).symm.hA (hB_sub i) y := by ext u; rfl
      rw [hres] at h1
      exact (congrFun (congrArg Subtype.val h1) ⟨s, hi⟩).symm
    · obtain ⟨hBji, hAji, hcji⟩ := PartialIso.extends_symm hji
      have h1 := hcji (restrictSub (φ i).symm.hA (hB_sub i) y)
      have hres : restrictSub (φ j).symm.hA hBji (restrictSub (φ i).symm.hA (hB_sub i) y) =
          restrictSub (φ j).symm.hA (hB_sub j) y := by ext u; rfl
      rw [hres] at h1
      exact congrFun (congrArg Subtype.val h1) ⟨s, hj⟩
  -- Forward map `toF : XSub κ A → XSub κ B`:
  let toF_raw : XSub κ A → B → BlankOr (ValIdx κ) := fun x s =>
    let hi := mem_iUnion.mp s.property
    ((φ hi.choose).h (restrictSub (φ hi.choose).hA (hA_sub hi.choose) x)).val
      ⟨s.val, hi.choose_spec⟩
  have htoF_eq : ∀ (x : XSub κ A) (i : ι) (s : Row κ) (hs : s ∈ (φ i).B),
      toF_raw x ⟨s, hB_sub i hs⟩ = ((φ i).h (restrictSub (φ i).hA (hA_sub i) x)).val ⟨s, hs⟩ := by
    intro x i s hs
    exact hfwd_agree x _ i s _ hs
  let toF : XSub κ A → XSub κ B := fun x =>
    ⟨toF_raw x, fun s k hsk => by
      obtain ⟨i, hi⟩ := mem_iUnion.mp s.property
      have hEq : toF_raw x s = ((φ i).h (restrictSub (φ i).hA (hA_sub i) x)).val ⟨s.val, hi⟩ :=
        htoF_eq x i s.val hi
      rw [hEq] at hsk
      have hsat := ((φ i).h (restrictSub (φ i).hA (hA_sub i) x)).property ⟨s.val, hi⟩ k hsk
      refine (Formula.eval_congr (s.val.formula k) ?_).mp hsat
      intro w hw
      have hwB : w ∈ (φ i).B := (φ i).hB s.val hi (mem_iUnion.mpr ⟨k, hw⟩)
      rw [extendBlank_of_mem _ hwB, extendBlank_of_mem _ (hB_sub i hwB)]
      exact (htoF_eq x i w hwB).symm⟩
  -- Inverse map `invF : XSub κ B → XSub κ A`:
  let invF_raw : XSub κ B → A → BlankOr (ValIdx κ) := fun y s =>
    let hi := mem_iUnion.mp s.property
    ((φ hi.choose).h.symm (restrictSub (φ hi.choose).hB (hB_sub hi.choose) y)).val
      ⟨s.val, hi.choose_spec⟩
  have hinvF_eq : ∀ (y : XSub κ B) (i : ι) (s : Row κ) (hs : s ∈ (φ i).A),
      invF_raw y ⟨s, hA_sub i hs⟩ =
      ((φ i).h.symm (restrictSub (φ i).hB (hB_sub i) y)).val ⟨s, hs⟩ := by
    intro y i s hs
    exact hinv_agree y _ i s _ hs
  let invF : XSub κ B → XSub κ A := fun y =>
    ⟨invF_raw y, fun s k hsk => by
      obtain ⟨i, hi⟩ := mem_iUnion.mp s.property
      have hEq : invF_raw y s =
          ((φ i).h.symm (restrictSub (φ i).hB (hB_sub i) y)).val ⟨s.val, hi⟩ :=
        hinvF_eq y i s.val hi
      rw [hEq] at hsk
      have hsat := ((φ i).h.symm (restrictSub (φ i).hB (hB_sub i) y)).property ⟨s.val, hi⟩ k hsk
      refine (Formula.eval_congr (s.val.formula k) ?_).mp hsat
      intro w hw
      have hwA : w ∈ (φ i).A := (φ i).hA s.val hi (mem_iUnion.mpr ⟨k, hw⟩)
      rw [extendBlank_of_mem _ hwA, extendBlank_of_mem _ (hA_sub i hwA)]
      exact (hinvF_eq y i w hwA).symm⟩
  -- Continuity of `toF` and `invF`:
  have hcont_toF : Continuous toF := by
    refine Continuous.subtype_mk ?_ _
    rw [continuous_pi_iff]
    intro s
    obtain ⟨i, hi⟩ := mem_iUnion.mp s.property
    have hfun : (fun x => (toF x).val s) =
        fun x => ((φ i).h (restrictSub (φ i).hA (hA_sub i) x)).val ⟨s.val, hi⟩ := by
      ext x; exact htoF_eq x i s.val hi
    rw [hfun]
    exact ((continuous_apply (⟨s.val, hi⟩ : (φ i).B)).comp continuous_subtypeVal).comp
      ((φ i).h.continuous.comp (continuous_restrictSub (φ i).hA (hA_sub i)))
  have hcont_invF : Continuous invF := by
    refine Continuous.subtype_mk ?_ _
    rw [continuous_pi_iff]
    intro s
    obtain ⟨i, hi⟩ := mem_iUnion.mp s.property
    have hfun : (fun y => (invF y).val s) =
        fun y => ((φ i).h.symm (restrictSub (φ i).hB (hB_sub i) y)).val ⟨s.val, hi⟩ := by
      ext y; exact hinvF_eq y i s.val hi
    rw [hfun]
    exact ((continuous_apply (⟨s.val, hi⟩ : (φ i).A)).comp continuous_subtypeVal).comp
      ((φ i).h.symm.continuous.comp (continuous_restrictSub (φ i).hB (hB_sub i)))
  -- Left and right inverse:
  have hleft : Function.LeftInverse invF toF := by
    intro x
    ext ⟨s, hs⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hs
    change invF_raw (toF x) ⟨s, hA_sub i hi⟩ = x.val ⟨s, hA_sub i hi⟩
    rw [hinvF_eq (toF x) i s hi]
    have hres : restrictSub (φ i).hB (hB_sub i) (toF x) =
        (φ i).h (restrictSub (φ i).hA (hA_sub i) x) := by
      ext ⟨w, hw⟩; exact htoF_eq x i w hw
    rw [hres, Homeomorph.symm_apply_apply]
    rfl
  have hright : Function.RightInverse invF toF := by
    intro y
    ext ⟨s, hs⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hs
    change toF_raw (invF y) ⟨s, hB_sub i hi⟩ = y.val ⟨s, hB_sub i hi⟩
    rw [htoF_eq (invF y) i s hi]
    have hres : restrictSub (φ i).hA (hA_sub i) (invF y) =
        (φ i).h.symm (restrictSub (φ i).hB (hB_sub i) y) := by
      ext ⟨w, hw⟩; exact hinvF_eq y i w hw
    rw [hres, Homeomorph.apply_symm_apply]
    rfl
  exact
    { A := A
      B := B
      hA := hA
      hB := hB
      h :=
        { toFun := toF
          invFun := invF
          left_inv := hleft
          right_inv := hright
          continuous_toFun := hcont_toF
          continuous_invFun := hcont_invF }
      hpq := by
        ext ⟨s, hs⟩
        obtain ⟨i, hi⟩ := mem_iUnion.mp hs
        change toF_raw (restrictFromFull hA p) ⟨s, hB_sub i hi⟩ = q.val s
        rw [htoF_eq (restrictFromFull hA p) i s hi]
        have hres : restrictSub (φ i).hA (hA_sub i) (restrictFromFull hA p) =
            restrictFromFull (φ i).hA p := by ext w; rfl
        rw [hres, (φ i).hpq]
        rfl }

theorem limitChain_A {κ : Cardinal.{0}} {p q : RowSpace κ} {ι : Type*}
    (φ : ι → PartialIso κ p q)
    (hchain : ∀ i j : ι, (φ i).Extends (φ j) ∨ (φ j).Extends (φ i)) :
    (limitChain φ hchain).A = ⋃ i : ι, (φ i).A := rfl

theorem limitChain_B {κ : Cardinal.{0}} {p q : RowSpace κ} {ι : Type*}
    (φ : ι → PartialIso κ p q)
    (hchain : ∀ i j : ι, (φ i).Extends (φ j) ∨ (φ j).Extends (φ i)) :
    (limitChain φ hchain).B = ⋃ i : ι, (φ i).B := rfl

theorem extends_limitChain {κ : Cardinal.{0}} {p q : RowSpace κ} {ι : Type*}
    (φ : ι → PartialIso κ p q)
    (hchain : ∀ i j : ι, (φ i).Extends (φ j) ∨ (φ j).Extends (φ i)) (i : ι) :
    (φ i).Extends (limitChain φ hchain) := by
  classical
  refine ⟨subset_iUnion (fun j => (φ j).A) i, subset_iUnion (fun j => (φ j).B) i, fun x => ?_⟩
  ext ⟨s, hs⟩
  -- Unfold the coordinatewise definition of `(limitChain φ hchain).h`
  let j := (mem_iUnion.mp (subset_iUnion (fun k => (φ k).B) i hs)).choose
  have hj : s ∈ (φ j).B := (mem_iUnion.mp (subset_iUnion (fun k => (φ k).B) i hs)).choose_spec
  change ((φ j).h (restrictSub (φ j).hA (subset_iUnion (fun k => (φ k).A) j) x)).val ⟨s, hj⟩ =
    ((φ i).h (restrictSub (φ i).hA (subset_iUnion (fun k => (φ k).A) i) x)).val ⟨s, hs⟩
  rcases hchain j i with ⟨hAji, hBji, hcji⟩ | ⟨hAij, hBij, hcij⟩
  · have h1 := hcji (restrictSub (φ i).hA (subset_iUnion (fun k => (φ k).A) i) x)
    have hres : restrictSub (φ j).hA hAji
        (restrictSub (φ i).hA (subset_iUnion (fun k => (φ k).A) i) x) =
        restrictSub (φ j).hA (subset_iUnion (fun k => (φ k).A) j) x := by ext u; rfl
    rw [hres] at h1
    exact (congrFun (congrArg Subtype.val h1) ⟨s, hj⟩).symm
  · have h1 := hcij (restrictSub (φ j).hA (subset_iUnion (fun k => (φ k).A) j) x)
    have hres : restrictSub (φ i).hA hAij
        (restrictSub (φ j).hA (subset_iUnion (fun k => (φ k).A) j) x) =
        restrictSub (φ i).hA (subset_iUnion (fun k => (φ k).A) i) x := by ext u; rfl
    rw [hres] at h1
    exact congrFun (congrArg Subtype.val h1) ⟨s, hs⟩

/-! ### 2. Including an arbitrary row via its dependency closure -/

/-- Lexicographic strict well-order on `Row κ`: first by `Row.level`, then by `WellOrderingRel`. -/
private def rowLex {κ : Cardinal.{0}} (r₁ r₂ : Row κ) : Prop :=
  r₁.level < r₂.level ∨ (r₁.level = r₂.level ∧ WellOrderingRel r₁ r₂)

private theorem wf_rowLex {κ : Cardinal.{0}} : WellFounded (@rowLex κ) := by
  have h1 : WellFounded (Prod.Lex (· < · : Level κ → Level κ → Prop)
      (WellOrderingRel : Row κ → Row κ → Prop)) :=
    WellFounded.prod_lex wellFounded_lt (inferInstance : IsWellOrder (Row κ) WellOrderingRel).wf
  refine Subrelation.wf (r := InvImage (Prod.Lex (· < ·) WellOrderingRel) (fun r => (r.level, r)))
    ?_ (InvImage.wf _ h1)
  intro a b hab
  change Prod.Lex (· < ·) WellOrderingRel (a.level, a) (b.level, b)
  rcases hab with hlt | ⟨heq, hwo⟩
  · exact Prod.Lex.left _ _ hlt
  · rw [heq]
    exact Prod.Lex.right _ hwo

private theorem rowLex_total {κ : Cardinal.{0}} (r₁ r₂ : Row κ) :
    rowLex r₁ r₂ ∨ r₁ = r₂ ∨ rowLex r₂ r₁ := by
  rcases lt_trichotomy r₁.level r₂.level with hlt | heq | hgt
  · exact Or.inl (Or.inl hlt)
  · rcases trichotomous_of WellOrderingRel r₁ r₂ with h1 | h2 | h3
    · exact Or.inl (Or.inr ⟨heq, h1⟩)
    · exact Or.inr (Or.inl h2)
    · exact Or.inr (Or.inr (Or.inr ⟨heq.symm, h3⟩))
  · exact Or.inr (Or.inr (Or.inl hgt))

/-- Include any specified row `r* : Row κ` on the left by processing its dependency closure
in `rowLex` order, adding at most `κ` rows on each side. -/
theorem extendIncludeRow {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {p q : RowSpace κ}
    (φ₀ : PartialIso κ p q) (hA₀ : #φ₀.A < lambdaCard κ) (hB₀ : #φ₀.B < lambdaCard κ)
    (r₀ : Row κ) :
    ∃ ψ : PartialIso κ p q,
      φ₀.Extends ψ ∧ r₀ ∈ ψ.A ∧
      #(ψ.A \ φ₀.A : Set (Row κ)) ≤ κ ∧ #(ψ.B \ φ₀.B : Set (Row κ)) ≤ κ := by
  classical
  let C : Set (Row κ) := depClosure r₀
  have hC_closed : IsClosedSet C := isClosedSet_depClosure r₀
  have hC_card : #C ≤ κ := mk_depClosure_le hκ r₀
  let ltC : C → C → Prop := fun x y => rowLex x.val y.val
  have hwfC : WellFounded ltC := InvImage.wf Subtype.val wf_rowLex
  -- Build a well-ordered chain `S : C → {ψ : PartialIso κ p q // ...}` by `WellFounded.fix`,
  -- carrying the compatibility and cardinality invariants inside a Sigma/Subtype structure.
  let Good (c : C) (prev : ∀ d : C, ltC d c → PartialIso κ p q) (ψ : PartialIso κ p q) : Prop :=
    φ₀.Extends ψ ∧
    (∀ d (hd : ltC d c), (prev d hd).Extends ψ) ∧
    c.val ∈ ψ.A ∧
    #(ψ.A \ φ₀.A : Set (Row κ)) ≤ κ ∧
    #(ψ.B \ φ₀.B : Set (Row κ)) ≤ κ
  -- Helper: from a compatible prefix `prev`, build the next step `ψ`.
  have hstep : ∀ (c : C) (prev : ∀ d : C, ltC d c → PartialIso κ p q),
      (∀ d (hd : ltC d c), φ₀.Extends (prev d hd) ∧
        d.val ∈ (prev d hd).A ∧
        #((prev d hd).A \ φ₀.A : Set (Row κ)) ≤ κ ∧
        #((prev d hd).B \ φ₀.B : Set (Row κ)) ≤ κ) →
      (∀ d₁ (hd₁ : ltC d₁ c) d₂ (hd₂ : ltC d₂ c),
        (prev d₁ hd₁).Extends (prev d₂ hd₂) ∨ (prev d₂ hd₂).Extends (prev d₁ hd₁)) →
      ∃ ψ : PartialIso κ p q, Good c prev ψ := by
    intro c prev hprev hch
    -- Take the limit of `{φ₀} ∪ {prev d | d < c}`!
    let idx := Option {d : C // ltC d c}
    let fam : idx → PartialIso κ p q
      | none => φ₀
      | some d => prev d.val d.property
    have hfam_chain : ∀ i j : idx, (fam i).Extends (fam j) ∨ (fam j).Extends (fam i) := by
      rintro (_ | d₁) (_ | d₂)
      · exact Or.inl (PartialIso.extends_refl φ₀)
      · exact Or.inl (hprev d₂.val d₂.property).1
      · exact Or.inr (hprev d₁.val d₁.property).1
      · exact hch d₁.val d₁.property d₂.val d₂.property
    let lim : PartialIso κ p q := limitChain fam hfam_chain
    have hφ₀_lim : φ₀.Extends lim := extends_limitChain fam hfam_chain none
    have hprev_lim : ∀ d (hd : ltC d c), (prev d hd).Extends lim := fun d hd =>
      extends_limitChain fam hfam_chain (some ⟨d, hd⟩)
    -- Size bounds on `lim.A \ φ₀.A` and `lim.B \ φ₀.B`:
    have hidx_le : #{d : C // ltC d c} ≤ κ :=
      (Cardinal.mk_subtype_le _).trans hC_card
    have hlimA_diff : #(lim.A \ φ₀.A : Set (Row κ)) ≤ κ := by
      have hsub : (lim.A \ φ₀.A : Set (Row κ)) ⊆
          ⋃ d : {d : C // ltC d c}, ((prev d.val d.property).A \ φ₀.A) := by
        intro s ⟨hs, hs0⟩
        rw [limitChain_A] at hs
        obtain ⟨i, hi⟩ := mem_iUnion.mp hs
        cases i with
        | none => exact (hs0 hi).elim
        | some d => exact mem_iUnion.mpr ⟨d, hi, hs0⟩
      calc #(lim.A \ φ₀.A : Set (Row κ))
          ≤ #(⋃ d : {d : C // ltC d c}, ((prev d.val d.property).A \ φ₀.A)) :=
            Cardinal.mk_le_mk_of_subset hsub
        _ ≤ Cardinal.sum (fun d : {d : C // ltC d c} =>
              #((prev d.val d.property).A \ φ₀.A : Set (Row κ))) :=
            Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _d : {d : C // ltC d c} => κ) :=
            Cardinal.sum_le_sum _ _ fun d => (hprev d.val d.property).2.2.1
        _ = #{d : C // ltC d c} * κ := by simp
        _ ≤ κ * κ := by gcongr
        _ = κ := Cardinal.mul_eq_self hκ
    have hlimB_diff : #(lim.B \ φ₀.B : Set (Row κ)) ≤ κ := by
      have hsub : (lim.B \ φ₀.B : Set (Row κ)) ⊆
          ⋃ d : {d : C // ltC d c}, ((prev d.val d.property).B \ φ₀.B) := by
        intro s ⟨hs, hs0⟩
        rw [limitChain_B] at hs
        obtain ⟨i, hi⟩ := mem_iUnion.mp hs
        cases i with
        | none => exact (hs0 hi).elim
        | some d => exact mem_iUnion.mpr ⟨d, hi, hs0⟩
      calc #(lim.B \ φ₀.B : Set (Row κ))
          ≤ #(⋃ d : {d : C // ltC d c}, ((prev d.val d.property).B \ φ₀.B)) :=
            Cardinal.mk_le_mk_of_subset hsub
        _ ≤ Cardinal.sum (fun d : {d : C // ltC d c} =>
              #((prev d.val d.property).B \ φ₀.B : Set (Row κ))) :=
            Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _d : {d : C // ltC d c} => κ) :=
            Cardinal.sum_le_sum _ _ fun d => (hprev d.val d.property).2.2.2
        _ = #{d : C // ltC d c} * κ := by simp
        _ ≤ κ * κ := by gcongr
        _ = κ := Cardinal.mul_eq_self hκ
    by_cases hc_in : c.val ∈ lim.A
    · exact ⟨lim, hφ₀_lim, hprev_lim, hc_in, hlimA_diff, hlimB_diff⟩
    · -- All dependencies of `c.val` are in `C` with strictly lower level, hence in `lim.A`!
      have hcDeps : c.val.deps ⊆ lim.A := by
        intro s hs
        have hsC : s ∈ C := hC_closed c.val c.property hs
        obtain ⟨i, hsi⟩ := mem_iUnion.mp hs
        have hlt : s.level < c.val.level := Row.level_lt_of_mem_support c.val i hsi
        have hltC : ltC ⟨s, hsC⟩ c := Or.inl hlt
        have hs_in : s ∈ (prev ⟨s, hsC⟩ hltC).A := (hprev ⟨s, hsC⟩ hltC).2.1
        obtain ⟨hsub, _, _⟩ := hprev_lim ⟨s, hsC⟩ hltC
        exact hsub hs_in
      have hlimA_lt : #lim.A < lambdaCard κ := by
        have hcov : lim.A ⊆ φ₀.A ∪ (lim.A \ φ₀.A) := fun s hs => by
          by_cases h0 : s ∈ φ₀.A
          · exact Or.inl h0
          · exact Or.inr ⟨hs, h0⟩
        exact ((Cardinal.mk_le_mk_of_subset hcov).trans (Cardinal.mk_union_le _ _)).trans_lt
          (Cardinal.add_lt_of_lt (aleph0_le_lambdaCard κ hκ) hA₀
            (hlimA_diff.trans_lt (kappa_lt_lambdaCard κ)))
      have hlimB_lt : #lim.B < lambdaCard κ := by
        have hcov : lim.B ⊆ φ₀.B ∪ (lim.B \ φ₀.B) := fun s hs => by
          by_cases h0 : s ∈ φ₀.B
          · exact Or.inl h0
          · exact Or.inr ⟨hs, h0⟩
        exact ((Cardinal.mk_le_mk_of_subset hcov).trans (Cardinal.mk_union_le _ _)).trans_lt
          (Cardinal.add_lt_of_lt (aleph0_le_lambdaCard κ hκ) hB₀
            (hlimB_diff.trans_lt (kappa_lt_lambdaCard κ)))
      obtain ⟨ψ, hlim_ψ, hc_ψ, hψA_diff, hψB_diff⟩ :=
        extendStep hκ lim hlimA_lt hlimB_lt hc_in hcDeps
      refine ⟨ψ, PartialIso.extends_trans hφ₀_lim hlim_ψ,
        fun d hd => PartialIso.extends_trans (hprev_lim d hd) hlim_ψ, hc_ψ, ?_, ?_⟩
      · have hsub : (ψ.A \ φ₀.A : Set (Row κ)) ⊆ (lim.A \ φ₀.A) ∪ (ψ.A \ lim.A) := by
          intro s ⟨hs, hs0⟩
          by_cases hsl : s ∈ lim.A
          · exact Or.inl ⟨hsl, hs0⟩
          · exact Or.inr ⟨hs, hsl⟩
        calc #(ψ.A \ φ₀.A : Set (Row κ))
            ≤ #((lim.A \ φ₀.A) ∪ (ψ.A \ lim.A) : Set (Row κ)) := Cardinal.mk_le_mk_of_subset hsub
          _ ≤ #(lim.A \ φ₀.A : Set (Row κ)) + #(ψ.A \ lim.A : Set (Row κ)) :=
              Cardinal.mk_union_le _ _
          _ ≤ κ + κ := add_le_add hlimA_diff hψA_diff
          _ = κ := Cardinal.add_eq_self hκ
      · have hsub : (ψ.B \ φ₀.B : Set (Row κ)) ⊆ (lim.B \ φ₀.B) ∪ (ψ.B \ lim.B) := by
          intro s ⟨hs, hs0⟩
          by_cases hsl : s ∈ lim.B
          · exact Or.inl ⟨hsl, hs0⟩
          · exact Or.inr ⟨hs, hsl⟩
        calc #(ψ.B \ φ₀.B : Set (Row κ))
            ≤ #((lim.B \ φ₀.B) ∪ (ψ.B \ lim.B) : Set (Row κ)) := Cardinal.mk_le_mk_of_subset hsub
          _ ≤ #(lim.B \ φ₀.B : Set (Row κ)) + #(ψ.B \ lim.B : Set (Row κ)) :=
              Cardinal.mk_union_le _ _
          _ ≤ κ + κ := add_le_add hlimB_diff hψB_diff
          _ = κ := Cardinal.add_eq_self hκ
  -- Run `WellFounded.fix` on `C`!
  let nextVal (c : C) (prev : ∀ d : C, ltC d c → PartialIso κ p q) : PartialIso κ p q :=
    if h : ∃ ψ, Good c prev ψ then h.choose else φ₀
  let chain : C → PartialIso κ p q := WellFounded.fix hwfC nextVal
  have hchain_good : ∀ c : C, Good c (fun d _ => chain d) (chain c) := by
    intro c
    refine WellFounded.induction (C := fun c => Good c (fun d _ => chain d) (chain c))
      hwfC c fun c ih => ?_
    have hfix : chain c = nextVal c (fun d _ => chain d) :=
      WellFounded.fix_eq hwfC nextVal c
    have hex : ∃ ψ, Good c (fun d _ => chain d) ψ := by
      refine hstep c (fun d _ => chain d)
        (fun d hd => ⟨(ih d hd).1, (ih d hd).2.2.1, (ih d hd).2.2.2.1, (ih d hd).2.2.2.2⟩) ?_
      intro d₁ hd₁ d₂ hd₂
      rcases rowLex_total d₁.val d₂.val with h12 | heq | h21
      · exact Or.inl ((ih d₂ hd₂).2.1 d₁ h12)
      · have : d₁ = d₂ := Subtype.ext heq
        subst this
        exact Or.inl (PartialIso.extends_refl _)
      · exact Or.inr ((ih d₁ hd₁).2.1 d₂ h21)
    rw [hfix]
    simp only [nextVal, hex, ↓reduceDIte]
    exact hex.choose_spec
  -- Now take the limit of `{chain c | c : C}` (we only need `chain ⟨r₀, mem_depClosure_self r₀⟩`!)
  let c₀ : C := ⟨r₀, mem_depClosure_self r₀⟩
  have hg₀ := hchain_good c₀
  exact ⟨chain c₀, hg₀.1, hg₀.2.2.1, hg₀.2.2.2.1, hg₀.2.2.2.2⟩

/-- Include any specified row `r₀ : Row κ` on the right, adding at most `κ` rows on each side. -/
theorem extendIncludeRowRight {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {p q : RowSpace κ}
    (φ₀ : PartialIso κ p q) (hA₀ : #φ₀.A < lambdaCard κ) (hB₀ : #φ₀.B < lambdaCard κ)
    (r₀ : Row κ) :
    ∃ ψ : PartialIso κ p q,
      φ₀.Extends ψ ∧ r₀ ∈ ψ.B ∧
      #(ψ.A \ φ₀.A : Set (Row κ)) ≤ κ ∧ #(ψ.B \ φ₀.B : Set (Row κ)) ≤ κ := by
  obtain ⟨ψ, hext, hr₀, hBdiff, hAdiff⟩ :=
    extendIncludeRow hκ φ₀.symm hB₀ hA₀ r₀
  exact ⟨ψ.symm, PartialIso.extends_symm hext, hr₀, hAdiff, hBdiff⟩

/-! ### 3. Main back-and-forth homogeneity theorem -/

set_option linter.longDeclaration false in
/-- For every infinite cardinal `κ`, `RowSpace κ` is homogeneous. -/
theorem homogeneousSpace_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    HomogeneousSpace (RowSpace κ) := by
  classical
  refine ⟨fun p q => ?_⟩
  -- Well-order `Row κ` with order type `(lambdaCard κ).ord`.
  let I : Type 0 := (lambdaCard κ).ord.ToType
  have hI_mk : #I = lambdaCard κ := by
    rw [← Ordinal.card_type (· < · : I → I → Prop), Ordinal.type_toType, Cardinal.card_ord]
  obtain ⟨enum⟩ := Cardinal.eq.mp (hI_mk.trans (mk_row κ hκ).symm)
  have hIio_lt : ∀ ξ : I, #{η : I // η < ξ} < lambdaCard κ := by
    intro ξ
    have h1 : Ordinal.typein (· < · : I → I → Prop) ξ < (lambdaCard κ).ord := by
      simpa [I, Ordinal.type_toType] using Ordinal.typein_lt_type (· < · : I → I → Prop) ξ
    have h2 : (Ordinal.typein (· < · : I → I → Prop) ξ).card < lambdaCard κ :=
      Cardinal.lt_ord.mp h1
    have h3 : (Ordinal.typein (· < · : I → I → Prop) ξ).card = #{η : I // η < ξ} := by
      rw [← Ordinal.card_type (· < · : {η : I // η < ξ} → _ → _)]
      congr 1
    exact h3 ▸ h2
  have hIic_le : ∀ ξ : I, #{η : I // η ≤ ξ} ≤ max κ #{η : I // η < ξ} := by
    intro ξ
    have hsub : {η : I | η ≤ ξ} ⊆ insert ξ {η : I | η < ξ} := fun η (hη : η ≤ ξ) => by
      rcases lt_or_eq_of_le hη with hlt | rfl
      · exact Or.inr hlt
      · exact Or.inl rfl
    calc #{η : I // η ≤ ξ}
        ≤ #(insert ξ {η : I | η < ξ} : Set I) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ #{η : I // η < ξ} + 1 := Cardinal.mk_insert_le
      _ ≤ max κ #{η : I // η < ξ} + 1 := add_le_add_left (le_max_right _ _) 1
      _ = max κ #{η : I // η < ξ} := Cardinal.add_one_eq (hκ.trans (le_max_left _ _))
  -- Invariant at stage `ξ : I`:
  let Good (ξ : I) (prev : ∀ η : I, η < ξ → PartialIso κ p q) (ψ : PartialIso κ p q) : Prop :=
    (∀ η (hη : η < ξ), (prev η hη).Extends ψ) ∧
    enum ξ ∈ ψ.A ∧
    enum ξ ∈ ψ.B ∧
    #ψ.A ≤ max κ #{η : I // η ≤ ξ} ∧
    #ψ.B ≤ max κ #{η : I // η ≤ ξ}
  have hstep : ∀ (ξ : I) (prev : ∀ η : I, η < ξ → PartialIso κ p q),
      (∀ η (hη : η < ξ),
        #(prev η hη).A ≤ max κ #{ζ : I // ζ ≤ η} ∧
        #(prev η hη).B ≤ max κ #{ζ : I // ζ ≤ η}) →
      (∀ η₁ (h₁ : η₁ < ξ) η₂ (h₂ : η₂ < ξ),
        (prev η₁ h₁).Extends (prev η₂ h₂) ∨ (prev η₂ h₂).Extends (prev η₁ h₁)) →
      ∃ ψ : PartialIso κ p q, Good ξ prev ψ := by
    intro ξ prev hprev hch
    let idx := Option {η : I // η < ξ}
    let fam : idx → PartialIso κ p q
      | none => PartialIso.empty κ p q
      | some η => prev η.val η.property
    have hfam_ch : ∀ i j : idx, (fam i).Extends (fam j) ∨ (fam j).Extends (fam i) := by
      rintro (_ | η₁) (_ | η₂)
      · exact Or.inl (PartialIso.extends_refl _)
      · exact Or.inl (PartialIso.empty_extends _)
      · exact Or.inr (PartialIso.empty_extends _)
      · exact hch η₁.val η₁.property η₂.val η₂.property
    let lim : PartialIso κ p q := limitChain fam hfam_ch
    let M : Cardinal.{0} := max κ #{η : I // η < ξ}
    have hM_inf : ℵ₀ ≤ M := hκ.trans (le_max_left _ _)
    have hM_lt : M < lambdaCard κ := max_lt (kappa_lt_lambdaCard κ) (hIio_lt ξ)
    have hη_le_M : ∀ η : {η : I // η < ξ}, max κ #{ζ : I // ζ ≤ η.val} ≤ M := by
      intro η
      refine max_le (le_max_left _ _) ?_
      refine le_trans ?_ (le_max_right _ _)
      exact Cardinal.mk_le_of_injective
        (f := fun ζ : {ζ : I // ζ ≤ η.val} => ⟨ζ.val, lt_of_le_of_lt ζ.property η.property⟩)
        (fun a b hab => Subtype.ext (Subtype.mk.inj hab))
    have hlimA_le : #lim.A ≤ M := by
      have hsub : lim.A ⊆ ⋃ η : {η : I // η < ξ}, (prev η.val η.property).A := by
        intro s hs
        rw [limitChain_A] at hs
        obtain ⟨i, hi⟩ := mem_iUnion.mp hs
        cases i with
        | none => exact hi.elim
        | some η => exact mem_iUnion.mpr ⟨η, hi⟩
      calc #lim.A
          ≤ #(⋃ η : {η : I // η < ξ}, (prev η.val η.property).A) :=
            Cardinal.mk_le_mk_of_subset hsub
        _ ≤ Cardinal.sum (fun η : {η : I // η < ξ} => #(prev η.val η.property).A) :=
            Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _η : {η : I // η < ξ} => M) :=
            Cardinal.sum_le_sum _ _ fun η => (hprev η.val η.property).1.trans (hη_le_M η)
        _ = #{η : I // η < ξ} * M := by simp
        _ ≤ M * M := by gcongr; exact le_max_right _ _
        _ = M := Cardinal.mul_eq_self hM_inf
    have hlimB_le : #lim.B ≤ M := by
      have hsub : lim.B ⊆ ⋃ η : {η : I // η < ξ}, (prev η.val η.property).B := by
        intro s hs
        rw [limitChain_B] at hs
        obtain ⟨i, hi⟩ := mem_iUnion.mp hs
        cases i with
        | none => exact hi.elim
        | some η => exact mem_iUnion.mpr ⟨η, hi⟩
      calc #lim.B
          ≤ #(⋃ η : {η : I // η < ξ}, (prev η.val η.property).B) :=
            Cardinal.mk_le_mk_of_subset hsub
        _ ≤ Cardinal.sum (fun η : {η : I // η < ξ} => #(prev η.val η.property).B) :=
            Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _η : {η : I // η < ξ} => M) :=
            Cardinal.sum_le_sum _ _ fun η => (hprev η.val η.property).2.trans (hη_le_M η)
        _ = #{η : I // η < ξ} * M := by simp
        _ ≤ M * M := by gcongr; exact le_max_right _ _
        _ = M := Cardinal.mul_eq_self hM_inf
    -- Step 1: include `enum ξ` on the left.
    obtain ⟨ψ₁, hlim_ψ₁, hξA, hψ₁A_diff, hψ₁B_diff⟩ :=
      extendIncludeRow hκ lim (hlimA_le.trans_lt hM_lt) (hlimB_le.trans_lt hM_lt) (enum ξ)
    have hψ₁A_le : #ψ₁.A ≤ M := by
      have hcov : ψ₁.A ⊆ lim.A ∪ (ψ₁.A \ lim.A) := fun s hs =>
        if h : s ∈ lim.A then Or.inl h else Or.inr ⟨hs, h⟩
      calc #ψ₁.A
          ≤ #(lim.A ∪ (ψ₁.A \ lim.A) : Set (Row κ)) := Cardinal.mk_le_mk_of_subset hcov
        _ ≤ #lim.A + #(ψ₁.A \ lim.A : Set (Row κ)) := Cardinal.mk_union_le _ _
        _ ≤ M + M := add_le_add hlimA_le (hψ₁A_diff.trans (le_max_left _ _))
        _ = M := Cardinal.add_eq_self hM_inf
    have hψ₁B_le : #ψ₁.B ≤ M := by
      have hcov : ψ₁.B ⊆ lim.B ∪ (ψ₁.B \ lim.B) := fun s hs =>
        if h : s ∈ lim.B then Or.inl h else Or.inr ⟨hs, h⟩
      calc #ψ₁.B
          ≤ #(lim.B ∪ (ψ₁.B \ lim.B) : Set (Row κ)) := Cardinal.mk_le_mk_of_subset hcov
        _ ≤ #lim.B + #(ψ₁.B \ lim.B : Set (Row κ)) := Cardinal.mk_union_le _ _
        _ ≤ M + M := add_le_add hlimB_le (hψ₁B_diff.trans (le_max_left _ _))
        _ = M := Cardinal.add_eq_self hM_inf
    -- Step 2: include `enum ξ` on the right.
    obtain ⟨ψ₂, hψ₁_ψ₂, hξB, hψ₂A_diff, hψ₂B_diff⟩ :=
      extendIncludeRowRight hκ ψ₁ (hψ₁A_le.trans_lt hM_lt) (hψ₁B_le.trans_lt hM_lt) (enum ξ)
    have hM_le_Iic : M ≤ max κ #{η : I // η ≤ ξ} := by
      refine max_le (le_max_left _ _) (le_trans ?_ (le_max_right _ _))
      exact Cardinal.mk_le_of_injective
        (f := fun η : {η : I // η < ξ} => ⟨η.val, le_of_lt η.property⟩)
        (fun a b hab => Subtype.ext (Subtype.mk.inj hab))
    have hψ₂A_le : #ψ₂.A ≤ max κ #{η : I // η ≤ ξ} := by
      have hcov : ψ₂.A ⊆ ψ₁.A ∪ (ψ₂.A \ ψ₁.A) := fun s hs =>
        if h : s ∈ ψ₁.A then Or.inl h else Or.inr ⟨hs, h⟩
      calc #ψ₂.A
          ≤ #(ψ₁.A ∪ (ψ₂.A \ ψ₁.A) : Set (Row κ)) := Cardinal.mk_le_mk_of_subset hcov
        _ ≤ #ψ₁.A + #(ψ₂.A \ ψ₁.A : Set (Row κ)) := Cardinal.mk_union_le _ _
        _ ≤ M + M := add_le_add hψ₁A_le (hψ₂A_diff.trans (le_max_left _ _))
        _ = M := Cardinal.add_eq_self hM_inf
        _ ≤ max κ #{η : I // η ≤ ξ} := hM_le_Iic
    have hψ₂B_le : #ψ₂.B ≤ max κ #{η : I // η ≤ ξ} := by
      have hcov : ψ₂.B ⊆ ψ₁.B ∪ (ψ₂.B \ ψ₁.B) := fun s hs =>
        if h : s ∈ ψ₁.B then Or.inl h else Or.inr ⟨hs, h⟩
      calc #ψ₂.B
          ≤ #(ψ₁.B ∪ (ψ₂.B \ ψ₁.B) : Set (Row κ)) := Cardinal.mk_le_mk_of_subset hcov
        _ ≤ #ψ₁.B + #(ψ₂.B \ ψ₁.B : Set (Row κ)) := Cardinal.mk_union_le _ _
        _ ≤ M + M := add_le_add hψ₁B_le (hψ₂B_diff.trans (le_max_left _ _))
        _ = M := Cardinal.add_eq_self hM_inf
        _ ≤ max κ #{η : I // η ≤ ξ} := hM_le_Iic
    refine ⟨ψ₂, ?_, ?_, hξB, hψ₂A_le, hψ₂B_le⟩
    · intro η hη
      exact PartialIso.extends_trans
        (PartialIso.extends_trans (extends_limitChain fam hfam_ch (some ⟨η, hη⟩)) hlim_ψ₁)
        hψ₁_ψ₂
    · obtain ⟨hsub, _, _⟩ := hψ₁_ψ₂
      exact hsub hξA
  -- Run transfinite recursion of length `λ = 2^κ`!
  let nextVal (ξ : I) (prev : ∀ η : I, η < ξ → PartialIso κ p q) : PartialIso κ p q :=
    if h : ∃ ψ, Good ξ prev ψ then h.choose else PartialIso.empty κ p q
  let chain : I → PartialIso κ p q := WellFounded.fix wellFounded_lt nextVal
  have hchain_good : ∀ ξ : I, Good ξ (fun η _ => chain η) (chain ξ) := by
    intro ξ
    refine WellFounded.induction (C := fun ξ => Good ξ (fun η _ => chain η) (chain ξ))
      wellFounded_lt ξ fun ξ ih => ?_
    have hfix : chain ξ = nextVal ξ (fun η _ => chain η) :=
      WellFounded.fix_eq wellFounded_lt nextVal ξ
    have hex : ∃ ψ, Good ξ (fun η _ => chain η) ψ := by
      refine hstep ξ (fun η _ => chain η)
        (fun η hη => ⟨(ih η hη).2.2.2.1, (ih η hη).2.2.2.2⟩) ?_
      intro η₁ h₁ η₂ h₂
      rcases lt_trichotomy η₁ η₂ with h12 | rfl | h21
      · exact Or.inl ((ih η₂ h₂).1 η₁ h12)
      · exact Or.inl (PartialIso.extends_refl _)
      · exact Or.inr ((ih η₁ h₁).1 η₂ h21)
    rw [hfix]
    simp only [nextVal, hex, ↓reduceDIte]
    exact hex.choose_spec
  have hchain_ch : ∀ ξ₁ ξ₂ : I, (chain ξ₁).Extends (chain ξ₂) ∨ (chain ξ₂).Extends (chain ξ₁) := by
    intro ξ₁ ξ₂
    rcases lt_trichotomy ξ₁ ξ₂ with h12 | rfl | h21
    · exact Or.inl ((hchain_good ξ₂).1 ξ₁ h12)
    · exact Or.inl (PartialIso.extends_refl _)
    · exact Or.inr ((hchain_good ξ₁).1 ξ₂ h21)
  let final : PartialIso κ p q := limitChain chain hchain_ch
  have hfinalA : final.A = Set.univ := by
    ext r
    simp only [mem_univ, iff_true]
    rw [limitChain_A]
    exact mem_iUnion.mpr ⟨enum.symm r, by simpa using (hchain_good (enum.symm r)).2.1⟩
  have hfinalB : final.B = Set.univ := by
    ext r
    simp only [mem_univ, iff_true]
    rw [limitChain_B]
    exact mem_iUnion.mpr ⟨enum.symm r, by simpa using (hchain_good (enum.symm r)).2.2.1⟩
  let eA : XSub κ Set.univ ≃ₜ XSub κ final.A :=
    { toFun := restrictSub final.hA (by rw [hfinalA])
      invFun := restrictSub isClosedSet_univ (by rw [hfinalA])
      left_inv := fun x => by ext r; rfl
      right_inv := fun x => by ext r; rfl
      continuous_toFun := continuous_restrictSub final.hA (by rw [hfinalA])
      continuous_invFun := continuous_restrictSub isClosedSet_univ (by rw [hfinalA]) }
  let eB : XSub κ final.B ≃ₜ XSub κ Set.univ :=
    { toFun := restrictSub isClosedSet_univ (by rw [hfinalB])
      invFun := restrictSub final.hB (by rw [hfinalB])
      left_inv := fun x => by ext r; rfl
      right_inv := fun x => by ext r; rfl
      continuous_toFun := continuous_restrictSub isClosedSet_univ (by rw [hfinalB])
      continuous_invFun := continuous_restrictSub final.hB (by rw [hfinalB]) }
  let H : RowSpace κ ≃ₜ RowSpace κ :=
    (((xSubUnivHomeomorph κ).symm.trans eA).trans final.h).trans (eB.trans (xSubUnivHomeomorph κ))
  refine ⟨H, ?_⟩
  have h1 : eA ((xSubUnivHomeomorph κ).symm p) = restrictFromFull final.hA p := by ext r; rfl
  have h2 : eB (restrictFromFull final.hB q) = (xSubUnivHomeomorph κ).symm q := by ext r; rfl
  simp only [H, Homeomorph.trans_apply, h1, final.hpq, h2, Homeomorph.apply_symm_apply]

end TopologyByExample.HomogeneousCellularity

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.HomogeneousCellularity.Properties
section _Consolidated_005

/-!
# Topological properties and cardinal invariants of `RowSpace κ`

For every infinite cardinal `κ`, we prove that `RowSpace κ` is:
* compact, Hausdorff, zero-dimensional (`ZeroDimensionalSpace`), and totally separated;
* homogeneous (`HomogeneousSpace`) and strongly 2-homogeneous (`StronglyTwoHomogeneousSpace`);
* of cellularity `κ` (`cellularity_le_kappa`, `exists_pairwiseDisjoint_open_kappa`) and weight
  `2^κ` (`exists_clopen_basis_rowSpace`, `weight_basis_ge_lambda`);
* infinite, disconnected, and with a non-torsion homeomorphism group (via copy-index shifts);
* for `ℵ₀ < κ`, failing the countable chain condition (and hence admitting no compatible
  topological group structure by `compact_t2_admitsGroup_implies_ccc`).

We also package `HomogeneousCellularityAlephOne := RowSpace (Order.succ ℵ₀)` for the main space
library.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set TopologicalSpace

namespace TopologyByExample.HomogeneousCellularity

/-! ### 1. Clopen basis, zero-dimensionality, and strong 2-homogeneity -/

/-- `RowSpace κ` has a clopen basis of cardinality at most `2^κ`. -/
theorem exists_clopen_basis_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ∃ ℬ : Set (Set (RowSpace κ)),
      IsTopologicalBasis ℬ ∧ (∀ U ∈ ℬ, IsClopen U) ∧ #ℬ ≤ lambdaCard κ := by
  classical
  let f : Finset (Row κ × ValIdx κ × Bool) → Set (RowSpace κ) :=
    fun c => {x : RowSpace κ | ({c} : Formula (Row κ) (ValIdx κ)).eval x.val}
  refine ⟨range f, ?_, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨c, rfl⟩
      exact ((Formula.isClopen_eval ({c} : Formula (Row κ) (ValIdx κ))).preimage
        continuous_subtypeVal).isOpen
    · intro x U hx hU
      obtain ⟨W, hW_open, hW_eq⟩ := isOpen_induced_iff.mp hU
      have hxW : x.val ∈ W := by rwa [← mem_preimage, hW_eq]
      obtain ⟨c, hcx, hcW⟩ := Formula.exists_clause_subset_of_isOpen hW_open hxW
      refine ⟨f c, ⟨c, rfl⟩, hcx, fun y hy => ?_⟩
      have hyW : y.val ∈ W := hcW hy
      rwa [← mem_preimage, hW_eq] at hyW
  · rintro _ ⟨c, rfl⟩
    exact (Formula.isClopen_eval ({c} : Formula (Row κ) (ValIdx κ))).preimage continuous_subtypeVal
  · have hlam : ℵ₀ ≤ lambdaCard κ := aleph0_le_lambdaCard κ hκ
    have hlit : #(Row κ × ValIdx κ × Bool) ≤ lambdaCard κ := by
      simp only [Cardinal.mk_prod, Cardinal.lift_id, mk_row κ hκ, mk_valIdx, Cardinal.mk_bool]
      have h1 : κ * 2 ≤ lambdaCard κ := by
        calc κ * 2 ≤ lambdaCard κ * lambdaCard κ := by
              gcongr
              · exact le_of_lt (kappa_lt_lambdaCard κ)
              · exact le_trans (le_of_lt (Cardinal.natCast_lt_aleph0 (n := 2))) hlam
          _ = lambdaCard κ := Cardinal.mul_eq_self hlam
      calc lambdaCard κ * (κ * 2) ≤ lambdaCard κ * lambdaCard κ := by gcongr
        _ = lambdaCard κ := Cardinal.mul_eq_self hlam
    have hinf : Infinite (Row κ × ValIdx κ × Bool) := by
      rw [Cardinal.infinite_iff]
      have hne_v : Nonempty (ValIdx κ) := by
        rw [← Cardinal.mk_ne_zero_iff, mk_valIdx]
        exact (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 0)) hκ).ne'
      obtain ⟨i₀⟩ := hne_v
      have hle : lambdaCard κ ≤ #(Row κ × ValIdx κ × Bool) := by
        rw [← mk_row κ hκ]
        exact Cardinal.mk_le_of_injective (f := fun r => (r, i₀, true))
          (fun _ _ h => (Prod.mk.inj h).1)
      exact hlam.trans hle
    calc #(range f)
        ≤ #(Finset (Row κ × ValIdx κ × Bool)) := Cardinal.mk_range_le
      _ = #(Row κ × ValIdx κ × Bool) := Cardinal.mk_finset_of_infinite _
      _ ≤ lambdaCard κ := hlit

/-- `RowSpace κ` is zero-dimensional. -/
theorem zeroDimensionalSpace_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ZeroDimensionalSpace (RowSpace κ) := by
  obtain ⟨ℬ, hℬ_basis, hℬ_clopen, _⟩ := exists_clopen_basis_rowSpace hκ
  exact ZeroDimensionalSpace.of_isTopologicalBasis hℬ_clopen hℬ_basis

/-- `RowSpace κ` is strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneousSpace_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    StronglyTwoHomogeneousSpace (RowSpace κ) := by
  have : ZeroDimensionalSpace (RowSpace κ) := zeroDimensionalSpace_rowSpace hκ
  have : HomogeneousSpace (RowSpace κ) := homogeneousSpace_rowSpace hκ
  exact stronglyTwoHomogeneous_of_totallySeparated

/-! ### 2. Weight lower bound, disconnectedness, and infiniteness -/

/-- A single-row point with `x r = BlankOr.val i` and `blank` elsewhere, for a row `r`
whose formula for every `i` is `Formula.top`. -/
noncomputable def singleTopPoint {κ : Cardinal.{0}} (α₀ : Level κ)
    (hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀)
    (c : CopyIdx κ) (i : ValIdx κ) : RowSpace κ := by
  classical
  let r₀ := Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi c
  refine ⟨fun s => if s = r₀ then BlankOr.val i else BlankOr.blank, fun s j hsj => ?_⟩
  by_cases hsr : s = r₀
  · subst hsr
    simp only [↓reduceIte] at hsj
    rw [Row.formula_mkOfLevel_eval]
    exact Formula.eval_top _
  · simp only [hsr, ↓reduceIte] at hsj
    exact (BlankOr.blank_ne_val j hsj).elim

/-- Every topological basis of `RowSpace κ` has cardinality at least `2^κ`. -/
theorem weight_basis_ge_lambda {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    {ℬ : Set (Set (RowSpace κ))} (hℬ : IsTopologicalBasis ℬ) :
    lambdaCard κ ≤ #ℬ := by
  classical
  have hne_L : Nonempty (Level κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_level]
    exact (lt_of_le_of_lt zero_le (Order.lt_succ κ)).ne'
  have hne_V : Nonempty (ValIdx κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_valIdx]
    exact (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 0)) hκ).ne'
  obtain ⟨α₀⟩ := hne_L
  obtain ⟨i₀⟩ := hne_V
  have hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀ := fun _ _ hs => by simp at hs
  let r : CopyIdx κ → Row κ := Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi
  have hr_inj : Function.Injective r := Row.mkOfLevel_injective_copy α₀ _ hpsi
  let U : CopyIdx κ → Set (RowSpace κ) := fun c => {x : RowSpace κ | x.val (r c) = BlankOr.val i₀}
  have hU_clopen : ∀ c, IsClopen (U c) := fun c =>
    (BlankOr.isClopen_singleton_val i₀).preimage
      ((continuous_apply (r c)).comp continuous_subtypeVal)
  have hU_inj : Function.Injective U := by
    intro c₁ c₂ hEq
    by_contra hne
    let x := singleTopPoint α₀ hpsi c₁ i₀
    have hx₁ : x ∈ U c₁ := by simp [U, x, singleTopPoint, r]
    have hx₂ : x ∉ U c₂ := by
      have hrne : r c₂ ≠ r c₁ := fun h => hne (hr_inj h).symm
      simp [U, x, singleTopPoint, r, hrne, BlankOr.blank_ne_val]
    exact hx₂ (hEq ▸ hx₁)
  have hfin_cov : ∀ c : CopyIdx κ, ∃ t : Finset ℬ, U c = ⋃ b ∈ t, b.val := by
    intro c
    have hU_comp : IsCompact (U c) := (hU_clopen c).isClosed.isCompact
    have hpt : ∀ x ∈ U c, ∃ b : ℬ, x ∈ b.val ∧ b.val ⊆ U c := by
      intro x hx
      obtain ⟨V, hVℬ, hxV, hVU⟩ := hℬ.exists_subset_of_mem_open hx (hU_clopen c).isOpen
      exact ⟨⟨V, hVℬ⟩, hxV, hVU⟩
    choose fb hfb_x hfb_sub using hpt
    obtain ⟨t, ht⟩ := hU_comp.elim_finite_subcover
      (fun x : U c => (fb x.val x.property).val)
      (fun x => hℬ.isOpen (fb x.val x.property).property)
      (fun x hx => mem_iUnion.mpr ⟨⟨x, hx⟩, hfb_x x hx⟩)
    refine ⟨t.image (fun x => fb x.val x.property), subset_antisymm ?_ ?_⟩
    · intro x hx
      have := ht hx
      simp only [mem_iUnion, exists_prop] at this ⊢
      obtain ⟨y, hyt, hxy⟩ := this
      exact ⟨fb y.val y.property, Finset.mem_image_of_mem _ hyt, hxy⟩
    · intro x hx
      simp only [mem_iUnion, exists_prop] at hx
      obtain ⟨b, hbt, hxb⟩ := hx
      obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hbt
      exact hfb_sub y.val y.property hxb
  choose cov hcov using hfin_cov
  have hcov_inj : Function.Injective cov := by
    intro c₁ c₂ hEq
    apply hU_inj
    rw [hcov c₁, hcov c₂, hEq]
  have hle : lambdaCard κ ≤ #(Finset ℬ) := by
    rw [← mk_copyIdx κ]
    exact Cardinal.mk_le_of_injective hcov_inj
  by_cases hfin : #ℬ < ℵ₀
  · exfalso
    have : Finite ℬ := Cardinal.lt_aleph0_iff_finite.mp hfin
    let : Fintype ℬ := Fintype.ofFinite ℬ
    have hlt : #(Finset ℬ) < ℵ₀ := Cardinal.lt_aleph0_of_finite (Finset ℬ)
    exact not_lt_of_ge (hκ.trans (le_of_lt (kappa_lt_lambdaCard κ))) (hlt.trans_le' hle)
  · push Not at hfin
    have : Infinite ℬ := Cardinal.infinite_iff.mpr hfin
    rwa [Cardinal.mk_finset_of_infinite ℬ] at hle

/-- `RowSpace κ` is infinite (for infinite `κ`). -/
theorem not_finite_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) : ¬ Finite (RowSpace κ) := by
  intro hfin
  have hne_L : Nonempty (Level κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_level]
    exact (lt_of_le_of_lt zero_le (Order.lt_succ κ)).ne'
  have hne_V : Nonempty (ValIdx κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_valIdx]
    exact (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 0)) hκ).ne'
  obtain ⟨α₀⟩ := hne_L
  obtain ⟨i₀⟩ := hne_V
  have hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀ := fun _ _ hs => by simp at hs
  have hinj : Function.Injective (fun c : CopyIdx κ => singleTopPoint α₀ hpsi c i₀) := by
    intro c₁ c₂ hEq
    by_contra hne
    have h1 := congrFun (congrArg Subtype.val hEq)
      (Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi c₁)
    have hrne : Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi c₁ ≠
        Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi c₂ :=
      fun h => hne (Row.mkOfLevel_injective_copy α₀ _ hpsi h)
    simp only [singleTopPoint, ↓reduceIte, hrne] at h1
    exact BlankOr.blank_ne_val i₀ h1.symm
  have hle : lambdaCard κ ≤ #(RowSpace κ) := by
    rw [← mk_copyIdx κ]
    exact Cardinal.mk_le_of_injective hinj
  exact not_lt_of_ge (aleph0_le_lambdaCard κ hκ |>.trans hle)
    (Cardinal.lt_aleph0_of_finite (RowSpace κ))

/-- `RowSpace κ` is disconnected (for infinite `κ`). -/
theorem not_preconnected_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ¬ PreconnectedSpace (RowSpace κ) := by
  intro hconn
  obtain ⟨ℬ, hℬ_basis, hℬ_clopen, _⟩ := exists_clopen_basis_rowSpace hκ
  have hinf : Infinite (RowSpace κ) := not_finite_iff_infinite.mp (not_finite_rowSpace hκ)
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (RowSpace κ)
  obtain ⟨U, hUℬ, hxU, hUsub⟩ := hℬ_basis.exists_subset_of_mem_open
    (show x ∈ ({y} : Set _)ᶜ from hxy) isOpen_compl_singleton
  have hUcl : IsClopen U := hℬ_clopen U hUℬ
  have hyU : y ∉ U := fun hy => hUsub hy rfl
  have hsub := hconn.isPreconnected_univ U Uᶜ hUcl.isOpen hUcl.compl.isOpen
    (fun z _ => em (z ∈ U))
    ⟨x, mem_univ x, hxU⟩ ⟨y, mem_univ y, hyU⟩
  obtain ⟨z, _, hzU, hzc⟩ := hsub
  exact hzc hzU

/-! ### 3. Cellularity `c(RowSpace κ) = κ` -/

private noncomputable def supportClosureStep {κ : Cardinal.{0}} [DecidableEq (Row κ)]
    (x : RowSpace κ) (r : Row κ) (rec : ∀ s : Row κ, s.level < r.level → Finset (Row κ)) :
    Finset (Row κ) :=
  match x.val r with
  | none => {r}
  | some i =>
    insert r ((r.formula i).support.attach.biUnion fun s =>
      rec s.val (Row.level_lt_of_mem_support r i s.property))

private noncomputable def supportClosure {κ : Cardinal.{0}} [DecidableEq (Row κ)]
    (x : RowSpace κ) : Row κ → Finset (Row κ) :=
  WellFounded.fix (InvImage.wf Row.level wellFounded_lt) (supportClosureStep x)

private theorem supportClosure_eq {κ : Cardinal.{0}} [DecidableEq (Row κ)]
    (x : RowSpace κ) (r : Row κ) :
    supportClosure x r =
      match x.val r with
      | none => {r}
      | some i =>
        insert r ((r.formula i).support.attach.biUnion fun s => supportClosure x s.val) :=
  WellFounded.fix_eq (InvImage.wf Row.level wellFounded_lt) (supportClosureStep x) r

private theorem mem_supportClosure_self {κ : Cardinal.{0}} [DecidableEq (Row κ)]
    (x : RowSpace κ) (r : Row κ) : r ∈ supportClosure x r := by
  rw [supportClosure_eq]
  cases x.val r with
  | none => exact Finset.mem_singleton_self r
  | some i => exact Finset.mem_insert_self r _

private theorem supportClosure_closed {κ : Cardinal.{0}} [DecidableEq (Row κ)]
    (x : RowSpace κ) :
    ∀ (r s : Row κ) (i : ValIdx κ),
      s ∈ supportClosure x r → x.val s = BlankOr.val i →
      (s.formula i).support ⊆ supportClosure x r := by
  intro r
  refine WellFounded.induction
    (C := fun r => ∀ (s : Row κ) (i : ValIdx κ),
      s ∈ supportClosure x r → x.val s = BlankOr.val i →
      (s.formula i).support ⊆ supportClosure x r)
    (InvImage.wf Row.level wellFounded_lt) r fun r ih s i hs hxsi => ?_
  rw [supportClosure_eq] at hs ⊢
  cases hxr : x.val r with
  | none =>
    simp only [hxr] at hs
    rw [Finset.mem_singleton.mp hs] at hxsi
    exact (BlankOr.blank_ne_val i (hxr.symm.trans hxsi)).elim
  | some j =>
    simp only [hxr] at hs ⊢
    rcases Finset.mem_insert.mp hs with rfl | hs_bi
    · have hij : j = i := BlankOr.val_injective (hxr.symm.trans hxsi)
      subst hij
      intro u hu
      exact Finset.mem_insert_of_mem (Finset.mem_biUnion.mpr
        ⟨⟨u, hu⟩, Finset.mem_attach _ _, mem_supportClosure_self x u⟩)
    · obtain ⟨t, _, hst⟩ := Finset.mem_biUnion.mp hs_bi
      have hsub := ih t.val (Row.level_lt_of_mem_support r j t.property) s i hst hxsi
      intro u hu
      exact Finset.mem_insert_of_mem (Finset.mem_biUnion.mpr
        ⟨t, Finset.mem_attach _ _, hsub hu⟩)

private theorem exists_finite_witness {κ : Cardinal.{0}} {U : Set (RowSpace κ)}
    (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ (x : RowSpace κ) (F : Finset (Row κ)),
      (∀ (y : Row κ → BlankOr (ValIdx κ)), (∀ r ∈ F, y r = x.val r) →
        ∀ r ∈ F, ∀ i : ValIdx κ, y r = BlankOr.val i → (r.formula i).eval y) ∧
      (∀ (y : RowSpace κ), (∀ r ∈ F, y.val r = x.val r) → y ∈ U) := by
  classical
  obtain ⟨x, hxU⟩ := hne
  obtain ⟨W, hW_open, hW_eq⟩ := isOpen_induced_iff.mp hU
  have hxW : x.val ∈ W := by rwa [← mem_preimage, hW_eq]
  obtain ⟨c, hcx, hcW⟩ := Formula.exists_clause_subset_of_isOpen hW_open hxW
  let F : Finset (Row κ) := (c.image Prod.fst).biUnion (supportClosure x)
  refine ⟨x, F, ?_, ?_⟩
  · intro y hyF r hrF i hyri
    have hxri : x.val r = BlankOr.val i := (hyF r hrF).symm.trans hyri
    have hsat := x.property r i hxri
    refine (Formula.eval_congr (r.formula i) ?_).mp hsat
    intro s hs
    obtain ⟨r₀, hr₀c, hrr₀⟩ := Finset.mem_biUnion.mp hrF
    have hs_cl : s ∈ supportClosure x r₀ := supportClosure_closed x r₀ r i hrr₀ hxri hs
    have hsF : s ∈ F := Finset.mem_biUnion.mpr ⟨r₀, hr₀c, hs_cl⟩
    exact (hyF s hsF).symm
  · intro y hyF
    have hcy : ({c} : Formula (Row κ) (ValIdx κ)).eval y.val := by
      refine (Formula.eval_congr ({c} : Formula (Row κ) (ValIdx κ)) ?_).mp hcx
      intro s hs
      have hsc : s ∈ c.image Prod.fst := by
        simpa [Formula.support] using hs
      have hsF : s ∈ F := Finset.mem_biUnion.mpr ⟨s, hsc, mem_supportClosure_self x s⟩
      exact (hyF s hsF).symm
    have hyW : y.val ∈ W := hcW hcy
    rwa [← mem_preimage, hW_eq] at hyW

/-- Every pairwise disjoint family of nonempty open subsets of `RowSpace κ` has size `≤ κ`. -/
theorem cellularity_le_kappa {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    {𝒰 : Set (Set (RowSpace κ))} (h𝒰_open : ∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty)
    (h𝒰_disj : 𝒰.PairwiseDisjoint id) : #𝒰 ≤ κ := by
  classical
  by_contra hgt
  push Not at hgt
  have hsucc : Order.succ κ ≤ #𝒰 := Order.succ_le_of_lt hgt
  have hreg : (Order.succ κ).IsRegular := Cardinal.isRegular_succ hκ
  have hunc : ℵ₀ < Order.succ κ := lt_of_le_of_lt hκ (Order.lt_succ κ)
  have hwit : ∀ U : 𝒰, ∃ (x : RowSpace κ) (F : Finset (Row κ)),
      (∀ (y : Row κ → BlankOr (ValIdx κ)), (∀ r ∈ F, y r = x.val r) →
        ∀ r ∈ F, ∀ i : ValIdx κ, y r = BlankOr.val i → (r.formula i).eval y) ∧
      (∀ (y : RowSpace κ), (∀ r ∈ F, y.val r = x.val r) → y ∈ U.val) :=
    fun U => exists_finite_witness (h𝒰_open U.val U.property).1 (h𝒰_open U.val U.property).2
  choose x F hF_sat hF_mem using hwit
  let I : Set 𝒰 := Set.univ
  have hI : Order.succ κ ≤ #I := by simpa [I] using hsucc
  obtain ⟨J, _, hJ_card, Δ, hΔ⟩ := exists_delta_system hreg hunc I F hI
  have hD_mk : #(BlankOr (ValIdx κ)) = κ := by
    change #(Option (ValIdx κ)) = κ
    rw [Cardinal.mk_option, mk_valIdx, Cardinal.add_one_eq hκ]
  have hfun_lt : #(Δ → BlankOr (ValIdx κ)) < Order.succ κ := by
    rw [Cardinal.mk_pi]
    calc Cardinal.prod (fun _ : Δ => #(BlankOr (ValIdx κ)))
        = κ ^ #(Δ : Set (Row κ)) := by simp [hD_mk]
      _ = κ ^ (Δ.card : Cardinal.{0}) := by
          have hmk : #(Δ : Set (Row κ)) = (Δ.card : Cardinal.{0}) := by simp
          rw [hmk]
      _ ≤ κ := by
          have hpow : ∀ n : ℕ, κ ^ (n : Cardinal.{0}) ≤ κ := by
            intro n
            induction n with
            | zero =>
              simp only [Nat.cast_zero, power_zero]
              exact le_trans (le_of_lt (Cardinal.natCast_lt_aleph0 (n := 1))) hκ
            | succ m ih =>
              rw [Nat.cast_succ, Cardinal.power_add, power_one]
              calc κ ^ (m : Cardinal.{0}) * κ ≤ κ * κ := by gcongr
                _ = κ := Cardinal.mul_eq_self hκ
          exact hpow Δ.card
      _ < Order.succ κ := Order.lt_succ κ
  let restrictΔ : J → (Δ → BlankOr (ValIdx κ)) := fun U r => (x U.val).val r.val
  obtain ⟨f₀, hf₀⟩ := exists_fiber_card_ge_of_isRegular hreg hfun_lt hJ_card restrictΔ
  have htwo : (2 : Cardinal.{0}) ≤ #{U : J // restrictΔ U = f₀} :=
    (le_of_lt (lt_trans (Cardinal.natCast_lt_aleph0 (n := 2)) hunc)).trans hf₀
  have hnontriv : Nontrivial {U : J // restrictΔ U = f₀} := by
    rw [← Cardinal.one_lt_iff_nontrivial]
    exact lt_of_lt_of_le (by norm_num) htwo
  obtain ⟨⟨U₁, hU₁⟩, ⟨U₂, hU₂⟩, hne⟩ := exists_pair_ne {U : J // restrictΔ U = f₀}
  have hneU : U₁.val ≠ U₂.val := fun h => hne (Subtype.ext (Subtype.ext h))
  have hneSet : U₁.val.val ≠ U₂.val.val := fun h => hneU (Subtype.ext h)
  have hinter : F U₁.val ∩ F U₂.val = Δ := hΔ U₁.val U₁.property U₂.val U₂.property hneU
  let yRaw : Row κ → BlankOr (ValIdx κ) := fun r =>
    if r ∈ F U₁.val then (x U₁.val).val r
    else if r ∈ F U₂.val then (x U₂.val).val r
    else BlankOr.blank
  have hy₁ : ∀ r ∈ F U₁.val, yRaw r = (x U₁.val).val r := fun r hr => by
    simp [yRaw, hr]
  have hy₂ : ∀ r ∈ F U₂.val, yRaw r = (x U₂.val).val r := fun r hr => by
    by_cases hr₁ : r ∈ F U₁.val
    · have hrΔ : r ∈ Δ := hinter ▸ Finset.mem_inter.mpr ⟨hr₁, hr⟩
      have h1 := congrFun hU₁ ⟨r, hrΔ⟩
      have h2 := congrFun hU₂ ⟨r, hrΔ⟩
      simp only [yRaw, hr₁, ↓reduceIte]
      exact h1.trans h2.symm
    · simp [yRaw, hr₁, hr]
  let y : RowSpace κ := ⟨yRaw, fun r i hyri => by
    by_cases hr₁ : r ∈ F U₁.val
    · exact hF_sat U₁.val yRaw hy₁ r hr₁ i hyri
    · by_cases hr₂ : r ∈ F U₂.val
      · exact hF_sat U₂.val yRaw hy₂ r hr₂ i hyri
      · simp only [yRaw, hr₁, hr₂, ↓reduceIte] at hyri
        exact (BlankOr.blank_ne_val i hyri).elim⟩
  have hyU₁ : y ∈ U₁.val.val := hF_mem U₁.val y hy₁
  have hyU₂ : y ∈ U₂.val.val := hF_mem U₂.val y hy₂
  exact Set.disjoint_left.mp (h𝒰_disj U₁.val.property U₂.val.property hneSet) hyU₁ hyU₂

/-- There exists a pairwise disjoint family of `κ` nonempty open subsets of `RowSpace κ`. -/
theorem exists_pairwiseDisjoint_open_kappa {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ∃ 𝒰 : Set (Set (RowSpace κ)),
      (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ := by
  classical
  have hne_L : Nonempty (Level κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_level]
    exact (lt_of_le_of_lt zero_le (Order.lt_succ κ)).ne'
  have hne_C : Nonempty (CopyIdx κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_copyIdx]
    exact (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 0)) (aleph0_le_lambdaCard κ hκ)).ne'
  obtain ⟨α₀⟩ := hne_L
  obtain ⟨c₀⟩ := hne_C
  have hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀ := fun _ _ hs => by simp at hs
  let r₀ : Row κ := Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi c₀
  let V : ValIdx κ → Set (RowSpace κ) := fun i => {x : RowSpace κ | x.val r₀ = BlankOr.val i}
  have hV_inj : Function.Injective V := by
    intro i₁ i₂ hEq
    have hx₁ : singleTopPoint α₀ hpsi c₀ i₁ ∈ V i₁ := by
      simp [V, singleTopPoint, r₀]
    have hx₂ : singleTopPoint α₀ hpsi c₀ i₁ ∈ V i₂ := hEq ▸ hx₁
    simp only [V, singleTopPoint, r₀, mem_ofPred_eq, ↓reduceIte] at hx₂
    exact BlankOr.val_injective hx₂
  refine ⟨range V, ?_, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨((BlankOr.isClopen_singleton_val i).preimage
      ((continuous_apply r₀).comp continuous_subtypeVal)).isOpen,
      ⟨singleTopPoint α₀ hpsi c₀ i, by simp [V, singleTopPoint, r₀]⟩⟩
  · rintro _ ⟨i₁, rfl⟩ _ ⟨i₂, rfl⟩ hne
    rw [Function.onFun, id_eq, id_eq, Set.disjoint_left]
    intro x hx₁ hx₂
    have heq : i₁ = i₂ := BlankOr.val_injective (hx₁.symm.trans hx₂)
    exact hne (by rw [heq])
  · rw [Cardinal.mk_range_eq V hV_inj, mk_valIdx]

/-- When `ℵ₀ < κ`, `RowSpace κ` does not satisfy the countable chain condition. -/
theorem not_ccc_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ < κ) :
    ¬ (∀ S : Set (Set (RowSpace κ)),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  obtain ⟨𝒰, h𝒰_open, h𝒰_disj, h𝒰_mk⟩ := exists_pairwiseDisjoint_open_kappa (le_of_lt hκ)
  have hcnt : 𝒰.Countable := hccc 𝒰 h𝒰_open h𝒰_disj
  have hle : #𝒰 ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hcnt
  exact not_lt_of_ge (h𝒰_mk ▸ hle) hκ

/-! ### 4. Non-torsion homeomorphism group via copy-index shifts -/

private lemma formula_map_comp_id {R V : Type} (e : R ≃ R) (φ : Formula R V) :
    (φ.map e).map e.symm = φ := by
  classical
  ext cl
  simp only [Formula.map, Finset.mem_image]
  constructor
  · rintro ⟨_, ⟨cl'', hcl'', rfl⟩, rfl⟩
    convert hcl'' using 1
    ext l
    simp only [Finset.mem_image]
    constructor
    · rintro ⟨_, ⟨l', hl', rfl⟩, rfl⟩; simpa using hl'
    · intro hl; exact ⟨(e l.1, l.2.1, l.2.2), ⟨l, hl, rfl⟩, by simp⟩
  · intro hcl
    refine ⟨_, ⟨cl, hcl, rfl⟩, ?_⟩
    ext l
    simp only [Finset.mem_image]
    constructor
    · rintro ⟨_, ⟨l', hl', rfl⟩, rfl⟩; simpa using hl'
    · intro hl; exact ⟨(e l.1, l.2.1, l.2.2), ⟨l, hl, rfl⟩, by simp⟩

private noncomputable def formulaEquiv {R V : Type} (e : R ≃ R) :
    (V → Formula R V) ≃ (V → Formula R V) where
  toFun φ i := (φ i).map e
  invFun φ i := (φ i).map e.symm
  left_inv φ := funext fun i => formula_map_comp_id e (φ i)
  right_inv φ := funext fun i => formula_map_comp_id e.symm (φ i)

/-- Any permutation `σ : CopyIdx κ ≃ CopyIdx κ` lifts recursively to `RowAt κ α`. -/
private noncomputable def permRowAt {κ : Cardinal.{0}} (σ : CopyIdx κ ≃ CopyIdx κ) :
    ∀ α : Level κ, RowAt κ α ≃ RowAt κ α :=
  WellFounded.fix wellFounded_lt fun α rec =>
    let prevEquiv : (Σ β : {β : Level κ // β < α}, RowAt κ β.val) ≃
        (Σ β : {β : Level κ // β < α}, RowAt κ β.val) :=
      Equiv.sigmaCongrRight fun β => rec β.val β.property
    (RowAt.equiv κ α).trans (((formulaEquiv prevEquiv).prodCongr σ).trans (RowAt.equiv κ α).symm)

private noncomputable def permRow {κ : Cardinal.{0}} (σ : CopyIdx κ ≃ CopyIdx κ) :
    Row κ ≃ Row κ :=
  Equiv.sigmaCongrRight (permRowAt σ)

private theorem permRow_eval {κ : Cardinal.{0}} (σ : CopyIdx κ ≃ CopyIdx κ)
    (r : Row κ) (i : ValIdx κ) (x : Row κ → BlankOr (ValIdx κ)) :
    ((permRow σ r).formula i).eval x ↔ (r.formula i).eval (x ∘ permRow σ) := by
  have hfix : permRowAt σ r.1 =
      (RowAt.equiv κ r.1).trans
        (((formulaEquiv (Equiv.sigmaCongrRight fun β : {β : Level κ // β < r.1} =>
          permRowAt σ β.val)).prodCongr σ).trans (RowAt.equiv κ r.1).symm) :=
    WellFounded.fix_eq wellFounded_lt _ r.1
  rw [Row.formula, Row.formula, Formula.eval_map, Formula.eval_map]
  change ((((RowAt.equiv κ r.1) (permRowAt σ r.1 r.2)).1 i).eval (x ∘ prevToRow)) ↔ _
  rw [hfix]
  simp only [Equiv.trans_apply, Equiv.apply_symm_apply, Equiv.prodCongr_apply, Prod.map_fst,
    formulaEquiv, Equiv.coe_fn_mk, Formula.eval_map]
  rfl

private theorem permRow_mkOfLevel_top {κ : Cardinal.{0}} (σ : CopyIdx κ ≃ CopyIdx κ)
    (α₀ : Level κ)
    (hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀)
    (c : CopyIdx κ) :
    permRow σ (Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi c) =
      Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (σ c) := by
  have hfix : permRowAt σ α₀ =
      (RowAt.equiv κ α₀).trans
        (((formulaEquiv (Equiv.sigmaCongrRight fun β : {β : Level κ // β < α₀} =>
          permRowAt σ β.val)).prodCongr σ).trans (RowAt.equiv κ α₀).symm) :=
    WellFounded.fix_eq wellFounded_lt _ α₀
  change (⟨α₀, permRowAt σ α₀ ((RowAt.equiv κ α₀).symm _)⟩ : Row κ) =
    ⟨α₀, (RowAt.equiv κ α₀).symm _⟩
  congr 1
  rw [hfix]
  simp only [Equiv.trans_apply, Equiv.apply_symm_apply, Equiv.prodCongr_apply, Prod.map_apply,
    formulaEquiv, Equiv.coe_fn_mk]
  congr 1

/-- The autohomeomorphism of `RowSpace κ` induced by a permutation `σ : CopyIdx κ ≃ CopyIdx κ`. -/
private noncomputable def permHomeo {κ : Cardinal.{0}} (σ : CopyIdx κ ≃ CopyIdx κ) :
    RowSpace κ ≃ₜ RowSpace κ where
  toFun x := ⟨fun r => x.val ((permRow σ).symm r), fun r i hri => by
    have hsat := x.property ((permRow σ).symm r) i hri
    have h := (permRow_eval σ ((permRow σ).symm r) i (fun s => x.val ((permRow σ).symm s))).mpr
    simp only [Equiv.apply_symm_apply] at h
    exact h (by
      have hcomp : (fun s => x.val ((permRow σ).symm s)) ∘ permRow σ = x.val := by
        ext s; simp
      rwa [hcomp])⟩
  invFun x := ⟨fun r => x.val (permRow σ r), fun r i hri => by
    have hsat := x.property (permRow σ r) i hri
    exact (permRow_eval σ r i x.val).mp hsat⟩
  left_inv x := by ext r; simp
  right_inv x := by ext r; simp
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    rw [continuous_pi_iff]
    intro r
    exact (continuous_apply ((permRow σ).symm r)).comp continuous_subtypeVal
  continuous_invFun := by
    refine Continuous.subtype_mk ?_ _
    rw [continuous_pi_iff]
    intro r
    exact (continuous_apply (permRow σ r)).comp continuous_subtypeVal

/-- `RowSpace κ` does not have a torsion homeomorphism group. -/
theorem not_torsionHomeomorphismGroup_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ¬ TorsionHomeomorphismGroup (RowSpace κ) := by
  intro htors
  classical
  have hinfC : Infinite (CopyIdx κ) := by
    rw [Cardinal.infinite_iff, mk_copyIdx]
    exact aleph0_le_lambdaCard κ hκ
  -- Embed `ℤ` into `CopyIdx κ` and define a shift permutation `σ` of infinite order.
  have hleZ : #ℤ ≤ #(CopyIdx κ) := by
    rw [Cardinal.mk_int, mk_copyIdx]
    exact aleph0_le_lambdaCard κ hκ
  obtain ⟨emb⟩ := (Cardinal.le_def _ _).mp hleZ
  let σ_fun : CopyIdx κ → CopyIdx κ := fun c =>
    if h : ∃ z : ℤ, emb z = c then emb (h.choose + 1) else c
  let σ_inv : CopyIdx κ → CopyIdx κ := fun c =>
    if h : ∃ z : ℤ, emb z = c then emb (h.choose - 1) else c
  have hσ_emb : ∀ z : ℤ, σ_fun (emb z) = emb (z + 1) := by
    intro z
    have hex : ∃ w : ℤ, emb w = emb z := ⟨z, rfl⟩
    simp only [σ_fun, hex, ↓reduceDIte]
    congr 1
    exact congrArg (· + 1) (emb.injective hex.choose_spec)
  have hσinv_emb : ∀ z : ℤ, σ_inv (emb z) = emb (z - 1) := by
    intro z
    have hex : ∃ w : ℤ, emb w = emb z := ⟨z, rfl⟩
    simp only [σ_inv, hex, ↓reduceDIte]
    congr 1
    exact congrArg (· - 1) (emb.injective hex.choose_spec)
  let σ : CopyIdx κ ≃ CopyIdx κ :=
    { toFun := σ_fun
      invFun := σ_inv
      left_inv := fun c => by
        by_cases h : ∃ z : ℤ, emb z = c
        · obtain ⟨z, rfl⟩ := h
          rw [hσ_emb, hσinv_emb]
          simp
        · simp [σ_fun, σ_inv, h]
      right_inv := fun c => by
        by_cases h : ∃ z : ℤ, emb z = c
        · obtain ⟨z, rfl⟩ := h
          rw [hσinv_emb, hσ_emb]
          simp
        · simp [σ_fun, σ_inv, h] }
  -- Check that `(permHomeo σ)^[n]` shifts `singleTopPoint (emb 0)` to `singleTopPoint (emb n)`!
  have hne_L : Nonempty (Level κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_level]
    exact (lt_of_le_of_lt zero_le (Order.lt_succ κ)).ne'
  have hne_V : Nonempty (ValIdx κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_valIdx]
    exact (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 0)) hκ).ne'
  obtain ⟨α₀⟩ := hne_L
  obtain ⟨i₀⟩ := hne_V
  have hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀ := fun _ _ hs => by simp at hs
  have hshift_one : ∀ z : ℤ,
      permHomeo σ (singleTopPoint α₀ hpsi (emb z) i₀) =
        singleTopPoint α₀ hpsi (emb (z + 1)) i₀ := by
    intro z
    ext r
    change (singleTopPoint α₀ hpsi (emb z) i₀).val ((permRow σ).symm r) =
      (singleTopPoint α₀ hpsi (emb (z + 1)) i₀).val r
    have hiff : (permRow σ).symm r = Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (emb z) ↔
        r = Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (emb (z + 1)) := by
      rw [Equiv.symm_apply_eq, permRow_mkOfLevel_top]
      change r = Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (σ_fun (emb z)) ↔ _
      rw [hσ_emb]
    simp only [singleTopPoint, hiff]
  have hshift_nat : ∀ n : ℕ,
      (permHomeo σ : RowSpace κ → RowSpace κ)^[n] (singleTopPoint α₀ hpsi (emb 0) i₀) =
        singleTopPoint α₀ hpsi (emb (n : ℤ)) i₀ := by
    intro n
    induction n with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply', ih, hshift_one, Nat.cast_succ]
  obtain ⟨n, hn_pos, hn_id⟩ := htors.out (permHomeo σ)
  have hEq : singleTopPoint α₀ hpsi (emb (n : ℤ)) i₀ = singleTopPoint α₀ hpsi (emb 0) i₀ := by
    rw [← hshift_nat n, hn_id, id_eq]
  have hval := congrFun (congrArg Subtype.val hEq)
    (Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (emb (n : ℤ)))
  have hrne : Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (emb (n : ℤ)) ≠
      Row.mkOfLevel α₀ (fun _ => Formula.top) hpsi (emb 0) := by
    intro h
    have h0 : (n : ℤ) = 0 := emb.injective (Row.mkOfLevel_injective_copy α₀ _ hpsi h)
    omega
  simp only [singleTopPoint, ↓reduceIte, hrne] at hval
  exact BlankOr.blank_ne_val i₀ hval.symm

/-! ### 5. Concrete space instance `HomogeneousCellularityAlephOne` (`κ = ℵ₁`) -/

/-- The homogeneous zero-dimensional compact Hausdorff space of cellularity `ℵ₁` and weight
`2^{ℵ₁}` (`RowSpace (Order.succ ℵ₀)`). -/
abbrev HomogeneousCellularityAlephOne : Type 0 := RowSpace (Order.succ ℵ₀)

namespace HomogeneousCellularityAlephOne

theorem aleph0_lt : (ℵ₀ : Cardinal.{0}) < Order.succ ℵ₀ := Order.lt_succ ℵ₀

theorem aleph0_le : (ℵ₀ : Cardinal.{0}) ≤ Order.succ ℵ₀ := le_of_lt aleph0_lt

instance : CompactSpace HomogeneousCellularityAlephOne := inferInstance

instance : T2Space HomogeneousCellularityAlephOne := inferInstance

instance : ZeroDimensionalSpace HomogeneousCellularityAlephOne :=
  zeroDimensionalSpace_rowSpace aleph0_le

instance : HomogeneousSpace HomogeneousCellularityAlephOne :=
  homogeneousSpace_rowSpace aleph0_le

instance : StronglyTwoHomogeneousSpace HomogeneousCellularityAlephOne :=
  stronglyTwoHomogeneousSpace_rowSpace aleph0_le

theorem not_ccc :
    ¬ (∀ S : Set (Set HomogeneousCellularityAlephOne),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  not_ccc_rowSpace aleph0_lt

theorem not_finite : ¬ Finite HomogeneousCellularityAlephOne :=
  not_finite_rowSpace aleph0_le

theorem not_preconnected : ¬ PreconnectedSpace HomogeneousCellularityAlephOne :=
  not_preconnected_rowSpace aleph0_le

theorem not_torsionHomeomorphismGroup :
    ¬ TorsionHomeomorphismGroup HomogeneousCellularityAlephOne :=
  not_torsionHomeomorphismGroup_rowSpace aleph0_le

end HomogeneousCellularityAlephOne

end TopologyByExample.HomogeneousCellularity

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.HomogeneousCellularity.CardinalInvariants
section _Consolidated_006

/-!
# Cellularity and weight of `RowSpace κ`

For every infinite cardinal `κ`, the space `RowSpace κ` has cellularity exactly `κ`
(`topCellularity_rowSpace`) and weight exactly `2^κ` (`topWeight_rowSpace`). Hence
(`exists_homogeneous_compact_cellularity`) for every infinite cardinal `κ` there is a
zero-dimensional, homogeneous and 2-homogeneous compact Hausdorff space of cellularity `κ` and
weight `2^κ`; in particular the cellularity of homogeneous compacta is unbounded.

For `HomogeneousCellularityAlephOne` this gives cellularity `ℵ₁` and weight `2^{ℵ₁}`.

The mathematical proof was originally written by GPT-6.3 Astra and formalized in Lean 4 by
Gemini (Google's AI model) working under the direction of David R. MacIver, who reviews it and
is responsible for it.
-/

@[expose] public section

open Set TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.HomogeneousCellularity

/-- The topological weight of `RowSpace κ` is `2^κ`. -/
theorem topWeight_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    topWeight (RowSpace κ) = (2 : Cardinal.{0}) ^ κ := by
  apply le_antisymm
  · obtain ⟨ℬ, hℬ_basis, _, hℬ_card⟩ := exists_clopen_basis_rowSpace hκ
    have hmem : #ℬ ∈ {c : Cardinal.{0} |
        ∃ ℬ' : Set (Set (RowSpace κ)), TopologicalSpace.IsTopologicalBasis ℬ' ∧ #ℬ' = c} :=
      ⟨ℬ, hℬ_basis, rfl⟩
    exact (csInf_le (OrderBot.bddBelow _) hmem).trans hℬ_card
  · apply le_csInf
    · refine ⟨#({U : Set (RowSpace κ) | IsOpen U}), {U : Set (RowSpace κ) | IsOpen U}, ?_, rfl⟩
      refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h => h) ?_
      intro x u hx hu
      exact ⟨u, hu, hx, Subset.rfl⟩
    · rintro c ⟨ℬ, hℬ_basis, rfl⟩
      exact weight_basis_ge_lambda hκ hℬ_basis

/-- The cellularity of `RowSpace κ` is `κ`. -/
theorem topCellularity_rowSpace {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    topCellularity (RowSpace κ) = κ := by
  apply le_antisymm
  · apply csSup_le
    · exact ⟨0, ∅, by simp, by simp, by simp⟩
    · rintro c ⟨𝒰, hne, hdisj, rfl⟩
      exact cellularity_le_kappa hκ hne hdisj
  · obtain ⟨𝒰, hne, hdisj, hcard⟩ := exists_pairwiseDisjoint_open_kappa hκ
    have hmem : #𝒰 ∈ {c : Cardinal.{0} |
        ∃ 𝒰' : Set (Set (RowSpace κ)), (∀ U ∈ 𝒰', IsOpen U ∧ U.Nonempty) ∧
          𝒰'.PairwiseDisjoint id ∧ #𝒰' = c} :=
      ⟨𝒰, hne, hdisj, rfl⟩
    have hbdd : BddAbove {c : Cardinal.{0} |
        ∃ 𝒰' : Set (Set (RowSpace κ)), (∀ U ∈ 𝒰', IsOpen U ∧ U.Nonempty) ∧
          𝒰'.PairwiseDisjoint id ∧ #𝒰' = c} := by
      refine ⟨#(Set (RowSpace κ)), ?_⟩
      rintro c ⟨𝒰', _, _, rfl⟩
      exact Cardinal.mk_subtype_le _
    exact hcard.ge.trans (le_csSup hbdd hmem)

/-- For every infinite cardinal `κ`, there exists a zero-dimensional homogeneous (in fact,
strongly 2-homogeneous) compact Hausdorff space of cellularity `κ` and weight `2^κ`. -/
theorem exists_homogeneous_compact_cellularity (κ : Cardinal.{0}) (hκ : ℵ₀ ≤ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧
      IsHomogeneousSpace X ∧
      TwoHomogeneous X ∧
      topCellularity X = κ ∧
      topWeight X = (2 : Cardinal.{0}) ^ κ := by
  refine ⟨RowSpace κ, inferInstance, inferInstance, inferInstance, ?_, ?_,
    topCellularity_rowSpace hκ, topWeight_rowSpace hκ⟩
  · exact (homogeneousSpace_rowSpace hκ).out
  · exact (stronglyTwoHomogeneousSpace_rowSpace hκ).out

namespace HomogeneousCellularityAlephOne

/-- The cellularity of `HomogeneousCellularityAlephOne` is `ℵ₁` and its weight is `2^{ℵ₁}`. -/
theorem topCellularity_eq_and_topWeight_eq :
    topCellularity HomogeneousCellularityAlephOne = Order.succ ℵ₀ ∧
      topWeight HomogeneousCellularityAlephOne = (2 : Cardinal.{0}) ^ Order.succ ℵ₀ :=
  ⟨topCellularity_rowSpace aleph0_le, topWeight_rowSpace aleph0_le⟩

end HomogeneousCellularityAlephOne

end TopologyByExample.HomogeneousCellularity

end

end _Consolidated_006
