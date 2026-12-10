/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Defs
public import Mathlib.Order.Filter.Finite
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Independent families of functions modulo a filter

A family `h : Φ → M → V` is *independent* if every finite pattern of values is realized at some
point of `M`. For `|V| ≤ |M|` with `M` infinite there is such a family indexed by `Set M`
(Engelking and Karłowicz; we follow the short proof in Kunen, *Ultrafilters and independent
sets*, Trans. Amer. Math. Soc. 172 (1972), Theorem 3.4). For a filter `F` on a set `J` with a
coordinate map `c : J → M`, the family is independent modulo `F` on `Ψ ⊆ Φ` if every finite
pattern on `Ψ` meets every member of `F`.

Two steps preserve independence after removing finitely many functions: deciding a set
(Kunen 1972, Lemma 3.5) and refining a family of members indexed by pairs by a family indexed by
points (a pairwise form of Kunen 1972, Lemma 3.6).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0375

variable {Φ M V J : Type}

/-- A family of functions is independent if every finite pattern of values is realized. -/
def FunIndependent (h : Φ → M → V) : Prop :=
  ∀ (E : Finset Φ) (v : Φ → V), ∃ m, ∀ φ ∈ E, h φ m = v φ

open scoped Classical in
/-- Finitely many distinct sets are separated by their traces on some finite set. -/
theorem exists_finset_injOn_trace (E : Finset (Set M)) :
    ∃ s : Finset M, InjOn (fun A : Set M ↦ {x ∈ s | x ∈ A}) (E : Set (Set M)) := by
  have hw : ∀ A B : Set M, A ≠ B → ∃ x, ¬ (x ∈ A ↔ x ∈ B) := by
    intro A B hAB
    by_contra hc
    push Not at hc
    exact hAB (Set.ext hc)
  let w : Set M × Set M → Finset M := fun p ↦
    if hp : p.1 ≠ p.2 then {(hw p.1 p.2 hp).choose} else ∅
  refine ⟨(E ×ˢ E).biUnion w, fun A hA B hB hAB ↦ ?_⟩
  by_contra hne
  have hx := (hw A B hne).choose_spec
  set x := (hw A B hne).choose
  have hxs : x ∈ (E ×ˢ E).biUnion w :=
    Finset.mem_biUnion.mpr ⟨(A, B), Finset.mem_product.mpr ⟨hA, hB⟩, by simp [w, hne, x]⟩
  simp only at hAB
  have key : x ∈ {y ∈ (E ×ˢ E).biUnion w | y ∈ A} ↔ x ∈ {y ∈ (E ×ˢ E).biUnion w | y ∈ B} := by
    rw [hAB]
  simp only [Finset.mem_filter, hxs, true_and] at key
  exact hx key

open scoped Classical in
/-- **Engelking–Karłowicz.** For infinite `M` and `|V| ≤ |M|` there are `2^|M|` independent
functions from `M` to `V`. -/
theorem exists_funIndependent [Infinite M] [Nonempty V] (hV : #V ≤ #M) :
    ∃ h : Set M → M → V, FunIndependent h := by
  let Q := Finset M × Finset (Finset M × V)
  have hM : #M * #M = #M := mul_eq_self (aleph0_le_mk M)
  have h1 : #(Finset M × V) ≤ #M := by
    rw [mk_prod, lift_id, lift_id, mk_finset_of_infinite]
    exact (mul_le_mul' le_rfl hV).trans hM.le
  have hQ : #Q ≤ #M := by
    rw [mk_prod, lift_id, lift_id, mk_finset_of_infinite M,
      mk_finset_of_infinite (Finset M × V)]
    exact (mul_le_mul' le_rfl h1).trans hM.le
  obtain ⟨e⟩ := (Cardinal.le_def Q M).mp hQ
  let σ : M → Q := Function.invFun e
  have hσ : Function.Surjective σ := Function.invFun_surjective e.injective
  let h : Set M → M → V := fun A m ↦
    if hx : ∃ w, ({x ∈ (σ m).1 | x ∈ A}, w) ∈ (σ m).2 then hx.choose
    else Classical.arbitrary V
  refine ⟨h, fun E v ↦ ?_⟩
  obtain ⟨s, hs⟩ := exists_finset_injOn_trace E
  let R : Finset (Finset M × V) := E.image fun A ↦ ({x ∈ s | x ∈ A}, v A)
  obtain ⟨m, hm⟩ := hσ (s, R)
  refine ⟨m, fun A hA ↦ ?_⟩
  have key : ∀ w, ({x ∈ (σ m).1 | x ∈ A}, w) ∈ (σ m).2 ↔ w = v A := by
    rw [hm]
    intro w
    constructor
    · intro hw
      obtain ⟨B, hB, hBA⟩ := Finset.mem_image.mp hw
      simp only [Prod.mk.injEq] at hBA
      rw [← hBA.2, hs hB hA hBA.1]
    · rintro rfl
      exact Finset.mem_image.mpr ⟨A, hA, rfl⟩
  have hex : ∃ w, ({x ∈ (σ m).1 | x ∈ A}, w) ∈ (σ m).2 := ⟨v A, (key _).mpr rfl⟩
  simp only [h, dite_eq_left hex]
  exact (key _).mp hex.choose_spec

/-- The set of points realizing a finite pattern. -/
def pattern (h : Φ → M → V) (c : J → M) (E : Finset Φ) (v : Φ → V) : Set J :=
  {x | ∀ φ ∈ E, h φ (c x) = v φ}

/-- The functions indexed by `Ψ` are independent modulo `F`: every finite pattern on `Ψ` meets
every member of `F`. -/
def Ind (h : Φ → M → V) (c : J → M) (F : Filter J) (Ψ : Set Φ) : Prop :=
  ∀ E : Finset Φ, (E : Set Φ) ⊆ Ψ → ∀ v : Φ → V, ∀ X ∈ F, (X ∩ pattern h c E v).Nonempty

variable {h : Φ → M → V} {c : J → M} {F G : Filter J} {Ψ Ψ' : Set Φ}

/-- Independence passes to subfamilies. -/
theorem Ind.mono (hI : Ind h c F Ψ) (hΨ : Ψ' ⊆ Ψ) : Ind h c F Ψ' :=
  fun E hE ↦ hI E (hE.trans hΨ)

/-- Independence passes to weaker filters. -/
theorem Ind.of_le (hI : Ind h c G Ψ) (hGF : G ≤ F) : Ind h c F Ψ :=
  fun E hE v X hX ↦ hI E hE v X (hGF hX)

/-- A filter modulo which some family is independent is proper. -/
theorem Ind.neBot [Nonempty V] (hI : Ind h c F Ψ) : F.NeBot := by
  refine ⟨fun hbot ↦ ?_⟩
  obtain ⟨x, hx, -⟩ := hI ∅ (by simp) (fun _ ↦ Classical.arbitrary _) ∅ (by simp [hbot])
  exact hx

/-- Independence modulo each member of a directed family gives independence modulo its
infimum. -/
theorem Ind.iInf {ι : Type} [Nonempty ι] {F : ι → Filter J} (hI : ∀ i, Ind h c (F i) Ψ)
    (hd : Directed (· ≥ ·) F) : Ind h c (⨅ i, F i) Ψ := by
  intro E hE v X hX
  obtain ⟨i, hi⟩ := (mem_iInf_of_directed hd X).mp hX
  exact hI i E hE v X hi

/-- An independent family stays independent modulo the pullback of a proper filter along the
other coordinate of a product. -/
theorem ind_comap_fst {B : Type} {h : Φ → M → V} (hh : FunIndependent h) (r : Filter B)
    [r.NeBot] : Ind h Prod.snd (comap Prod.fst r) univ := by
  intro E _ v X hX
  obtain ⟨Y, hY, hYX⟩ := mem_comap.mp hX
  obtain ⟨b, hb⟩ := r.nonempty_of_mem hY
  obtain ⟨m, hm⟩ := hh E v
  exact ⟨(b, m), hYX hb, hm⟩

/-- **Deciding a set** (Kunen 1972, Lemma 3.5): a set or its complement can be added after
removing finitely many functions. -/
theorem Ind.decide (hI : Ind h c F Ψ) (A : Set J) :
    ∃ F' ≤ F, ∃ E : Finset Φ, (E : Set Φ) ⊆ Ψ ∧ (A ∈ F' ∨ Aᶜ ∈ F') ∧
      Ind h c F' (Ψ \ E) := by
  classical
  by_cases hA : Ind h c (F ⊓ 𝓟 A) Ψ
  · exact ⟨F ⊓ 𝓟 A, inf_le_left, ∅, by simp,
      Or.inl (mem_inf_of_right (mem_principal_self A)), by simpa using hA⟩
  simp only [Ind, not_forall] at hA
  obtain ⟨E, hE, v, X, hX, hne⟩ := hA
  rw [not_nonempty_iff_eq_empty] at hne
  refine ⟨F ⊓ 𝓟 (pattern h c E v), inf_le_left, E, hE, Or.inr ?_, ?_⟩
  · rw [mem_inf_principal] at hX ⊢
    filter_upwards [hX] with x hx hxP hxA
    exact (Set.eq_empty_iff_forall_notMem.mp hne) x ⟨hx hxA, hxP⟩
  · intro E' hE' v' X' hX'
    rw [mem_inf_principal] at hX'
    obtain ⟨x, hx, hxp⟩ := hI (E ∪ E') (by
        rw [Finset.coe_union]; exact union_subset hE (hE'.trans sdiff_subset))
      (fun φ ↦ if φ ∈ E then v φ else v' φ) _ hX'
    have hxP : x ∈ pattern h c E v := fun φ hφ ↦ by
      simpa [hφ] using hxp φ (Finset.mem_union_left _ hφ)
    refine ⟨x, hx hxP, fun φ hφ ↦ ?_⟩
    have hφE : φ ∉ E := fun h' ↦ (hE' hφ).2 h'
    simpa [hφE] using hxp φ (Finset.mem_union_right _ hφ)

/-- The members of `G` attached to all pairs of distinct points of a finite set. -/
def pairMeet (G : J → J → Set J) (t : Finset J) : Set J :=
  {x | ∀ a ∈ t, ∀ b ∈ t, a ≠ b → x ∈ G a b}

/-- A finite meet of members of a filter is a member. -/
theorem pairMeet_mem {G : J → J → Set J} (hG : ∀ a b, G a b ∈ F) (t : Finset J) :
    pairMeet G t ∈ F := by
  classical
  have : pairMeet G t = ⋂ a ∈ t, ⋂ b ∈ t, {x | a ≠ b → x ∈ G a b} := by
    ext x; simp [pairMeet]
  rw [this, biInter_finset_mem]
  intro a _
  rw [biInter_finset_mem]
  intro b _
  by_cases hab : a = b
  · simp [hab]
  · simpa [hab] using hG a b

/-- **Pairwise refinement** (a pairwise form of Kunen 1972, Lemma 3.6): spending one function
whose values are finite subsets of `J`, a family of members of `F` indexed by pairs is refined by
a family indexed by points. -/
theorem Ind.refine {h : Φ → M → Finset J} {c : J → M} {F : Filter J} {Ψ : Set Φ}
    (hI : Ind h c F Ψ) {φ₀ : Φ} (hφ₀ : φ₀ ∈ Ψ) (G : J → J → Set J) (hG : ∀ a b, G a b ∈ F) :
    ∃ F' ≤ F, ∃ W : J → Set J, (∀ a, W a ∈ F') ∧ (∀ a b, a ≠ b → W a ∩ W b ⊆ G a b) ∧
      Ind h c F' (Ψ \ {φ₀}) := by
  classical
  let W' : Finset J → Set J := fun t ↦
    {x | t ⊆ h φ₀ (c x) ∧ x ∈ pairMeet G (h φ₀ (c x))}
  have hW'd : Directed (· ≥ ·) fun t ↦ 𝓟 (W' t) := by
    intro s t
    refine ⟨s ∪ t, ?_, ?_⟩ <;> simp only [ge_iff_le, principal_mono] <;> rintro x ⟨hx, hx'⟩
    · exact ⟨Finset.subset_union_left.trans hx, hx'⟩
    · exact ⟨Finset.subset_union_right.trans hx, hx'⟩
  refine ⟨F ⊓ ⨅ t, 𝓟 (W' t), inf_le_left, fun a ↦ W' {a}, fun a ↦
    mem_inf_of_right (mem_iInf_of_mem {a} (mem_principal_self _)), ?_, ?_⟩
  · rintro a b hab x ⟨⟨ha, hx⟩, ⟨hb, -⟩⟩
    exact hx a (ha (Finset.mem_singleton_self a)) b (hb (Finset.mem_singleton_self b)) hab
  · intro E hE v X hX
    obtain ⟨X₁, hX₁, X₂, hX₂, rfl⟩ := mem_inf_iff.mp hX
    obtain ⟨t, ht⟩ := (mem_iInf_of_directed hW'd X₂).mp hX₂
    rw [mem_principal] at ht
    obtain ⟨x, ⟨hx₁, hxP⟩, hxp⟩ := hI (insert φ₀ E)
      (by rw [Finset.coe_insert]; exact insert_subset hφ₀ (hE.trans sdiff_subset))
      (fun φ ↦ if φ = φ₀ then t else v φ) _ (inter_mem hX₁ (pairMeet_mem hG t))
    have h₀ : h φ₀ (c x) = t := by simpa using hxp φ₀ (Finset.mem_insert_self _ _)
    refine ⟨x, ⟨hx₁, ht ⟨h₀.ge, by rw [h₀]; exact hxP⟩⟩, fun φ hφ ↦ ?_⟩
    have hne : φ ≠ φ₀ := fun h' ↦ (hE hφ).2 h'
    simpa [hne] using hxp φ (Finset.mem_insert_of_mem hφ)

end TopologyByExample.OpenProblems.Solutions.TbeOp0375
