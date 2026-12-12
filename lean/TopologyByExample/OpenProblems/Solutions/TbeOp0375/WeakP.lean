/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0375.Recursion

/-!
# Pair-good ultrafilters are weak `P_κ`-points

Let `p` be an ultrafilter on `K` that is pair-good for every index type of cardinality at most
`|K|`. Then `p` is not in the closure of any set `S` of fewer than `|K|` other ultrafilters on
`K`: some member of `p` belongs to no member of `S`. This is the conclusion of Kunen's Lemma 4
(*Locally compact linearly Lindelöf spaces*, Comment. Math. Univ. Carolinae 43 (2002)), stated
there for good ultrafilters with a reference to Baker–Kunen and to Dow. The argument here is our
own: strong induction on `|S| = λ`. Enumerate `S` in order type `λ`; by induction each initial
segment is avoided by a member `A γ` of `p`. Index a pair-good refinement by the successor
cardinal `λ⁺`, attaching to the pair `x < y` the member `A (e_y x)` for an injection
`e_y` of the predecessors of `y` into `λ`. Each member of `S` then contains at most `λ` of the
refining sets, so one of the `λ⁺` refining sets lies in no member of `S`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0375

variable {K : Type}

/-- Two distinct ultrafilters are separated by a member of the first. -/
theorem exists_mem_notMem_of_ne {p u : Ultrafilter K} (h : u ≠ p) : ∃ D ∈ p, D ∉ u := by
  by_contra hc
  push Not at hc
  exact h (Ultrafilter.coe_le_coe.mp fun D hD ↦ hc D hD)

/-- In a well-ordered type, a set all of whose proper initial segments have fewer than `λ`
elements has at most `λ` elements. -/
theorem card_le_of_card_Iio_lt {I : Type} [LinearOrder I] [WellFoundedLT I] {Z : Set I}
    {c : Cardinal} (h : ∀ y ∈ Z, #↥(Z ∩ Iio y) < c) : #Z ≤ c := by
  by_contra hlt
  push Not at hlt
  have hlt' : c.ord < Ordinal.type (α := Z) (· < ·) := by
    refine lt_of_le_of_ne ?_ fun heq ↦ ?_
    · rw [Cardinal.ord_le, Ordinal.card_type]; exact hlt.le
    · have := congrArg Ordinal.card heq
      rw [Cardinal.card_ord, Ordinal.card_type] at this
      exact hlt.ne this
  let z : Z := Ordinal.enum (α := Z) (· < ·) ⟨c.ord, hlt'⟩
  have hz : Ordinal.typein (α := Z) (· < ·) z = c.ord := by
    simp [z]
  have hcard : #{w : Z // w < z} = c := by
    have := Ordinal.card_typein (r := ((· < ·) : Z → Z → Prop)) z
    rw [hz, Cardinal.card_ord] at this
    exact this.symm
  have hequiv : #{w : Z // w < z} = #↥(Z ∩ Iio (z : I)) := by
    refine Cardinal.mk_congr ⟨fun w ↦ ⟨w.val.val, w.val.property, w.property⟩,
      fun w ↦ ⟨⟨w.val, w.property.1⟩, w.property.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  exact (h z z.property).ne (hequiv.symm.trans hcard)

/-- A finite set of other ultrafilters is avoided by a member of `p`. -/
theorem exists_avoid_of_finite {p : Ultrafilter K} {S : Set (Ultrafilter K)} (hpS : p ∉ S)
    (hS : S.Finite) : ∃ A ∈ p, ∀ u ∈ S, A ∉ u := by
  have hD : ∀ u ∈ S, ∃ D ∈ p, D ∉ u := fun u hu ↦
    exists_mem_notMem_of_ne fun h ↦ hpS (h ▸ hu)
  choose D hDp hDu using hD
  classical
  let D' : Ultrafilter K → Set K := fun u ↦ if hu : u ∈ S then D u hu else univ
  refine ⟨⋂ u ∈ S, D' u, (Filter.biInter_mem hS).mpr fun u hu ↦ ?_, fun u hu hA ↦ hDu u hu ?_⟩
  · simpa [D', hu] using hDp u hu
  · refine mem_of_superset hA (fun x hx ↦ ?_)
    simp only [mem_iInter] at hx
    simpa [D', hu] using hx u hu

/-- **Weak `P_κ` property of pair-good ultrafilters.** If `p` is pair-good for every index type of
cardinality at most `|K|`, then every set of fewer than `|K|` ultrafilters other than `p` is
avoided by some member of `p`. -/
theorem exists_avoid {p : Ultrafilter K} (hp : ∀ ι : Type, #ι ≤ #K → PairGood p ι)
    (S : Set (Ultrafilter K)) (hpS : p ∉ S) (hS : #S < #K) : ∃ A ∈ p, ∀ u ∈ S, A ∉ u := by
  classical
  suffices H : ∀ c : Cardinal, c < #K → ∀ S : Set (Ultrafilter K), #S = c → p ∉ S →
      ∃ A ∈ p, ∀ u ∈ S, A ∉ u from H _ hS S rfl hpS
  intro c
  induction c using WellFoundedLT.induction with
  | ind c ih =>
  intro hcK S hSc hpS
  rcases lt_or_ge c ℵ₀ with hfin | hinf
  · exact exists_avoid_of_finite hpS (lt_aleph0_iff_set_finite.mp (hSc ▸ hfin))
  -- Enumerate `S` in order type `c`.
  let O := c.ord.ToType
  have hO : #O = c := mk_ord_toType c
  obtain ⟨en⟩ : Nonempty (O ≃ S) := Cardinal.eq.mp (hO.trans hSc.symm)
  have hIio : ∀ γ : O, #(Iio γ) < c := by
    intro γ
    have h : Cardinal.ord #O = Ordinal.type (α := O) (· < ·) := by
      rw [hO, Ordinal.type_toType]
    simpa only [hO] using Cardinal.mk_Iio_lt γ h
  -- A member of `p` avoiding every member enumerated up to `γ`.
  have hA : ∀ γ : O, ∃ A ∈ p, ∀ δ ≤ γ, A ∉ (en δ : Ultrafilter K) := by
    intro γ
    let Sγ : Set (Ultrafilter K) := (fun δ ↦ (en δ : Ultrafilter K)) '' Iio γ
    have hcard : #Sγ < c := mk_image_le.trans_lt (hIio γ)
    obtain ⟨A', hA'p, hA'⟩ := ih _ hcard (hcard.trans hcK) Sγ rfl
      (fun ⟨δ, _, hδ⟩ ↦ hpS (hδ ▸ (en δ).property))
    obtain ⟨D, hDp, hDu⟩ := exists_mem_notMem_of_ne (u := en γ) (p := p)
      fun h ↦ hpS (h ▸ (en γ).property)
    refine ⟨A' ∩ D, inter_mem hA'p hDp, fun δ hδ hmem ↦ ?_⟩
    rcases lt_or_eq_of_le hδ with hlt | rfl
    · exact hA' _ ⟨δ, hlt, rfl⟩ (mem_of_superset hmem inter_subset_left)
    · exact hDu (mem_of_superset hmem inter_subset_right)
  choose A hAp hAavoid using hA
  -- The index type of the refinement: the successor cardinal.
  let I := (Order.succ c).ord.ToType
  have hI : #I = Order.succ c := mk_ord_toType _
  have hIio' : ∀ y : I, #(Iio y) ≤ #O := by
    intro y
    have h : Cardinal.ord #I = Ordinal.type (α := I) (· < ·) := by
      rw [hI, Ordinal.type_toType]
    have := Cardinal.mk_Iio_lt y h
    rw [hI, Order.lt_succ_iff] at this
    rwa [hO]
  have he : ∀ y : I, Nonempty (Iio y ↪ O) := fun y ↦ (Cardinal.le_def _ _).mp (hIio' y)
  let e : ∀ y : I, Iio y ↪ O := fun y ↦ (he y).some
  let g : I → I → Set K := fun x y ↦
    if hxy : x < y then A (e y ⟨x, hxy⟩) else if hyx : y < x then A (e x ⟨y, hyx⟩) else univ
  have hg : ∀ x y, g x y ∈ p := by
    intro x y
    simp only [g]
    split_ifs
    · exact hAp _
    · exact hAp _
    · exact univ_mem
  obtain ⟨V, hVp, hVg⟩ := hp I (hI ▸ Order.succ_le_of_lt hcK) g hg
  let Z : O → Set I := fun γ ↦ {x | V x ∈ (en γ : Ultrafilter K)}
  have hkey : ∀ γ, ∀ y ∈ Z γ, ∀ x ∈ Z γ, ∀ hxy : x < y, e y ⟨x, hxy⟩ < γ := by
    intro γ y hy x hx hxy
    have hmem : g x y ∈ (en γ : Ultrafilter K) :=
      mem_of_superset (inter_mem hx hy) (hVg x y hxy.ne)
    simp only [g, dite_eq_left hxy] at hmem
    by_contra hge
    exact hAavoid _ γ (le_of_not_gt hge) hmem
  have hZ : ∀ γ, #(Z γ) ≤ c := by
    intro γ
    apply card_le_of_card_Iio_lt
    intro y hy
    refine lt_of_le_of_lt ?_ (hIio γ)
    refine mk_le_of_injective (f := fun x : ↥(Z γ ∩ Iio y) ↦
      (⟨e y ⟨x.val, x.property.2⟩, hkey γ y hy x.val x.property.1 x.property.2⟩ : Iio γ)) ?_
    intro x x' hxx'
    have := (e y).injective (congrArg Subtype.val hxx')
    exact Subtype.ext (by simpa using this)
  have hU : #(⋃ γ, Z γ) < #I := by
    refine (mk_iUnion_le _).trans_lt ?_
    rw [hO, hI]
    exact (mul_le_mul' le_rfl (ciSup_le' hZ)).trans_lt
      ((mul_eq_self hinf).trans_lt (Order.lt_succ_of_not_isMax (not_isMax c)))
  obtain ⟨x, hx⟩ : (⋃ γ, Z γ)ᶜ.Nonempty := by
    by_contra hn
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hn
    rw [hn, mk_univ] at hU
    exact hU.false
  refine ⟨V x, hVp x, fun u hu hVu ↦ hx (mem_iUnion.mpr ⟨en.symm ⟨u, hu⟩, ?_⟩)⟩
  simp only [Z, mem_ofPred_eq, Equiv.apply_symm_apply]
  exact hVu

end TopologyByExample.OpenProblems.Solutions.TbeOp0375
