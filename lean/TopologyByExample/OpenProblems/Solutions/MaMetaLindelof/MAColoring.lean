/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Order.Filter.Cocardinal
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Separation.Hausdorff
public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Colouring compact sets under `MA(ℵ₁)`

Let `X` be a Hausdorff space and let `(B t)` be a family of at most `ℵ₁` compact subsets of `X`,
point-countable in the sense that every point lies in only countably many `B t`. Suppose that each
index `t` carries a countable set `Y t` that is not covered, up to an infinite remainder, by
finitely many of the other sets `B s`. Under `MA(ℵ₁)` there is a colouring `c : T → ℕ` such that,
for every `t`, infinitely many points of `Y t` avoid every `B s` with `s ≠ t` of the same colour
(`exists_nat_coloring_of_martinsAxiom`).

The proof is a variant of Lemma 1 of Gruenhage–Koszmider (Fund. Math. 149, 1996): the poset of
finite approximations `MACond` is ccc (by a Δ-system argument, an ultrafilter step and
compactness), and a generic filter meeting `ℵ₁` dense sets gives the colouring.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.MaMetaLindelof

open Set Cardinal Filter TopologyByExample.SetTheory

variable {X T : Type}

/-- A forcing condition for the colouring: a finite set `F` of indices, a colour `c t` and a finite
set `f t ⊆ Y t` of promised points for each index, such that the promised points of `t` avoid
`B s` for every other `s ∈ F` of the same colour. Only the values on `F` matter for the order. -/
structure MACond (B Y : T → Set X) where
  /-- The finite domain of the condition. -/
  F : Finset T
  /-- The colours. -/
  c : T → ℕ
  /-- The promised points. -/
  f : T → Finset X
  /-- Promised points of `t` lie in `Y t`. -/
  hf : ∀ t, (f t : Set X) ⊆ Y t
  /-- Separation between indices of the same colour. -/
  hsep : ∀ t ∈ F, ∀ s ∈ F, s ≠ t → c s = c t → Disjoint (f t : Set X) (B s)

namespace MACond

variable {B Y : T → Set X}

/-- The extension order (larger is stronger). -/
instance : Preorder (MACond B Y) where
  le p q := p.F ⊆ q.F ∧ ∀ t ∈ p.F, q.c t = p.c t ∧ p.f t ⊆ q.f t
  le_refl _ := ⟨subset_rfl, fun _ _ ↦ ⟨rfl, subset_rfl⟩⟩
  le_trans _ _ _ hpq hqr := ⟨hpq.1.trans hqr.1, fun t ht ↦
    ⟨(hqr.2 t (hpq.1 ht)).1.trans (hpq.2 t ht).1, (hpq.2 t ht).2.trans (hqr.2 t (hpq.1 ht)).2⟩⟩

/-- Unfolding the extension order: `q` extends `p` when it keeps `p`'s colours and enlarges its
promises. -/
theorem le_def {p q : MACond B Y} :
    p ≤ q ↔ p.F ⊆ q.F ∧ ∀ t ∈ p.F, q.c t = p.c t ∧ p.f t ⊆ q.f t := Iff.rfl

instance : Nonempty (MACond B Y) :=
  ⟨⟨∅, fun _ ↦ 0, fun _ ↦ ∅, fun _ ↦ by simp, fun t ht ↦ by simp at ht⟩⟩

/-- Two conditions that agree on their common indices and have no cross conflicts are
compatible. -/
theorem compatible_of {p q : MACond B Y}
    (h1 : ∀ t ∈ p.F, t ∈ q.F → p.c t = q.c t ∧ p.f t = q.f t)
    (h2 : ∀ t ∈ p.F, ∀ s ∈ q.F, s ∉ p.F → Disjoint (p.f t : Set X) (B s))
    (h3 : ∀ t ∈ q.F, ∀ s ∈ p.F, s ∉ q.F → Disjoint (q.f t : Set X) (B s)) :
    Compatible p q := by
  classical
  let r : MACond B Y :=
    { F := p.F ∪ q.F
      c := fun t ↦ if t ∈ p.F then p.c t else q.c t
      f := fun t ↦ if t ∈ p.F then p.f t else q.f t
      hf := fun t ↦ by split_ifs; exacts [p.hf t, q.hf t]
      hsep := by
        intro t ht s hs hst hc
        rw [Finset.mem_union] at ht hs
        by_cases htp : t ∈ p.F <;> by_cases hsp : s ∈ p.F <;>
          simp only [htp, hsp, ↓reduceIte] at hc ⊢
        · exact p.hsep t htp s hsp hst hc
        · exact h2 t htp s (hs.resolve_left hsp) hsp
        · have htq := ht.resolve_left htp
          by_cases hsq : s ∈ q.F
          · exact q.hsep t htq s hsq hst (by rw [← (h1 s hsp hsq).1]; exact hc)
          · exact h3 t htq s hsp hsq
        · exact q.hsep t (ht.resolve_left htp) s (hs.resolve_left hsp) hst hc }
  refine ⟨r, ⟨Finset.subset_union_left, fun t ht ↦ ?_⟩,
    ⟨Finset.subset_union_right, fun t ht ↦ ?_⟩⟩
  · simp [r, ht]
  · by_cases htp : t ∈ p.F
    · simp [r, htp, h1 t htp ht]
    · simp [r, htp]

/-- The finite subsets of a countable set form a countable family. -/
theorem countable_finsets_subset {Z : Set X} (hZ : Z.Countable) :
    {u : Finset X | (u : Set X) ⊆ Z}.Countable := by
  have : {u : Finset X | (u : Set X) ⊆ Z} =
      (fun u : Finset X ↦ (u : Set X)) ⁻¹' {s | s.Finite ∧ s ⊆ Z} := by
    ext u; simp [Finset.finite_toSet]
  rw [this]
  exact (countable_ofPred_finite_subset hZ).preimage Finset.coe_injective

/-- The data of a condition on a set `Δ` of indices: colours and promised points. -/
def key (Δ : Set T) (q : MACond B Y) : ∀ t : Δ, ℕ × {u : Finset X | (u : Set X) ⊆ Y t} :=
  fun t ↦ (q.c t, ⟨q.f t, q.hf t⟩)

/-- Conditions with the same key on `Δ` agree on `Δ`. -/
theorem eq_of_key_eq {Δ : Set T} {p q : MACond B Y} (h : key Δ p = key Δ q) {t : T}
    (ht : t ∈ Δ) : p.c t = q.c t ∧ p.f t = q.f t := by
  have := congrFun h ⟨t, ht⟩
  simp only [key, Prod.mk.injEq, Subtype.mk.injEq] at this
  exact this

/-- Keys on a finite set range over a countable type. -/
theorem countable_key {Δ : Set T} (hΔ : Δ.Finite) (hYc : ∀ t, (Y t).Countable) :
    Countable (∀ t : Δ, ℕ × {u : Finset X | (u : Set X) ⊆ Y t}) := by
  have := hΔ.to_subtype
  have : ∀ t : Δ, Countable {u : Finset X | (u : Set X) ⊆ Y t} :=
    fun t ↦ (countable_finsets_subset (hYc t)).to_subtype
  infer_instance

end MACond

/-- Pigeonhole: if `g` takes countably many values on an uncountable set `s`, some fibre of `g`
in `s` is uncountable. -/
theorem exists_not_countable_fiber {α β : Type*} (g : α → β) {s : Set α}
    (hg : (g '' s).Countable) (hs : ¬s.Countable) : ∃ b, ¬{x | x ∈ s ∧ g x = b}.Countable := by
  by_contra h
  push Not at h
  have hsub : s ⊆ ⋃ b ∈ g '' s, {x | x ∈ s ∧ g x = b} := fun x hx ↦
    mem_iUnion₂.2 ⟨g x, mem_image_of_mem g hx, hx, rfl⟩
  exact hs ((hg.biUnion fun b _ ↦ h b).mono hsub)

/-- An uncountable set is nonempty. -/
theorem nonempty_of_not_countable {α : Type*} {s : Set α} (hs : ¬s.Countable) : s.Nonempty := by
  by_contra h
  rw [not_nonempty_iff_eq_empty] at h
  exact hs (h ▸ countable_empty)

namespace MACond

variable {B Y : T → Set X}

/-- In a Δ-system with root `Δ`, a point `z` lies in `⋃ s ∈ y \ Δ, B s` for only countably many
members `y`, when the family `B` is point-countable. -/
theorem countable_setOf_mem_tail {C : Set (Set T)} {Δ : Set T}
    (hC : ∀ x ∈ C, ∀ y ∈ C, x ≠ y → x ∩ y = Δ) (hBpc : ∀ z : X, {t | z ∈ B t}.Countable)
    (z : X) : {y | y ∈ C ∧ z ∈ ⋃ s ∈ y \ Δ, B s}.Countable := by
  have hsub : {y | y ∈ C ∧ z ∈ ⋃ s ∈ y \ Δ, B s} ⊆
      ⋃ s ∈ {s | z ∈ B s}, {y | y ∈ C ∧ s ∈ y \ Δ} := by
    rintro y ⟨hyC, hy⟩
    obtain ⟨s, hs, hzs⟩ := mem_iUnion₂.1 hy
    exact mem_iUnion₂.2 ⟨s, hzs, hyC, hs⟩
  refine ((hBpc z).biUnion fun s _ ↦ Set.Subsingleton.countable ?_).mono hsub
  rintro y ⟨hyC, hys, hysΔ⟩ y' ⟨hy'C, hy's, -⟩
  by_contra hne
  apply hysΔ
  rw [← hC y hyC y' hy'C hne]
  exact ⟨hys, hy's⟩

/-- An uncountable family of conditions all with the same domain contains two compatible
distinct conditions. -/
theorem not_antichain_of_same_domain (hYc : ∀ t, (Y t).Countable) {A : Set (MACond B Y)}
    (hA : IsForcingAntichain A) (hAc : ¬A.Countable)
    (hE : ((fun p : MACond B Y ↦ (p.F : Set T)) '' A).Countable) : False := by
  obtain ⟨R, hR⟩ := exists_not_countable_fiber _ hE hAc
  have hRfin : R.Finite := by
    obtain ⟨p, hp⟩ := nonempty_of_not_countable hR
    rw [← hp.2]
    exact p.F.finite_toSet
  have := countable_key hRfin hYc
  obtain ⟨k, hk⟩ := exists_not_countable_fiber (fun p ↦ key R p) (to_countable _) hR
  obtain ⟨p, hp, q, hq, hpq⟩ : ∃ p ∈ {x | x ∈ {x | x ∈ A ∧ (x.F : Set T) = R} ∧ key R x = k},
      ∃ q ∈ {x | x ∈ {x | x ∈ A ∧ (x.F : Set T) = R} ∧ key R x = k}, p ≠ q := by
    by_contra h
    push Not at h
    exact hk (Set.Subsingleton.countable fun p hp q hq ↦ h p hp q hq)
  apply hA p hp.1.1 q hq.1.1 hpq
  have hpF : ∀ t, t ∈ p.F ↔ t ∈ R := fun t ↦ by rw [← Finset.mem_coe, hp.1.2]
  have hqF : ∀ t, t ∈ q.F ↔ t ∈ R := fun t ↦ by rw [← Finset.mem_coe, hq.1.2]
  refine compatible_of (fun t ht _ ↦ eq_of_key_eq (hp.2.trans hq.2.symm) ((hpF t).1 ht))
    (fun _ _ s hs hsn ↦ (hsn ((hpF s).2 ((hqF s).1 hs))).elim)
    (fun _ _ s hs hsn ↦ (hsn ((hqF s).2 ((hpF s).1 hs))).elim)

section Topology

variable [TopologicalSpace X] [T2Space X]

/-- The Δ-system case of the ccc argument. -/
theorem not_antichain_of_delta (hBc : ∀ t, IsCompact (B t))
    (hBpc : ∀ x : X, {t : T | x ∈ B t}.Countable) (hYc : ∀ t, (Y t).Countable)
    {A : Set (MACond B Y)} (hA : IsForcingAntichain A)
    (hE : ¬((fun p : MACond B Y ↦ (p.F : Set T)) '' A).Countable) : False := by
  classical
  obtain ⟨C, hCE, hCu, Δ, hΔ, hCΔ⟩ := exists_uncountable_delta_system _
    (by rintro _ ⟨p, -, rfl⟩; exact p.F.finite_toSet) hE
  have hsec : ∀ x, ∃ q : MACond B Y, x ∈ C → q ∈ A ∧ (q.F : Set T) = x := fun x ↦ by
    by_cases hx : x ∈ C
    · obtain ⟨q, hq, hqx⟩ := hCE hx
      exact ⟨q, fun _ ↦ ⟨hq, hqx⟩⟩
    · exact ⟨Classical.arbitrary _, fun h ↦ (hx h).elim⟩
  choose p hp using hsec
  have hmem : ∀ x ∈ C, ∀ t, t ∈ (p x).F ↔ t ∈ x := fun x hx t ↦ by
    rw [← Finset.mem_coe, (hp x hx).2]
  have hinc : ∀ x ∈ C, ∀ y ∈ C, x ≠ y → ¬Compatible (p x) (p y) := fun x hx y hy hxy ↦
    hA _ (hp x hx).1 _ (hp y hy).1 fun h ↦ hxy (by rw [← (hp x hx).2, ← (hp y hy).2, h])
  have := countable_key hΔ hYc
  obtain ⟨k, hC₁u⟩ := exists_not_countable_fiber (fun x ↦ key Δ (p x)) (to_countable _) hCu
  set C₁ := {x | x ∈ C ∧ key Δ (p x) = k} with hC₁
  let P : Set T → Finset X := fun x ↦ (p x).F.biUnion (p x).f
  let L : Set T → Set X := fun y ↦ ⋃ s ∈ y \ Δ, B s
  have harrow : ∀ x ∈ C₁, ∀ y ∈ C₁, x ≠ y →
      (∃ w ∈ P x, w ∈ L y) ∨ (∃ w ∈ P y, w ∈ L x) := by
    intro x hx y hy hxy
    by_contra hno
    push Not at hno
    apply hinc x hx.1 y hy.1 hxy
    have hxy' := hCΔ x hx.1 y hy.1 hxy
    refine compatible_of (fun t htx hty ↦ ?_) (fun t ht s hs hsn ↦ ?_) (fun t ht s hs hsn ↦ ?_)
    · have htΔ : t ∈ Δ := by
        rw [← hxy']
        exact ⟨(hmem x hx.1 t).1 htx, (hmem y hy.1 t).1 hty⟩
      exact eq_of_key_eq (hx.2.trans hy.2.symm) htΔ
    · refine Set.disjoint_left.2 fun w hw hwB ↦ hno.1 w (Finset.mem_biUnion.2 ⟨t, ht, hw⟩) ?_
      refine mem_iUnion₂.2 ⟨s, ⟨(hmem y hy.1 s).1 hs, fun hsΔ ↦ hsn ?_⟩, hwB⟩
      rw [← hxy'] at hsΔ
      exact (hmem x hx.1 s).2 hsΔ.1
    · refine Set.disjoint_left.2 fun w hw hwB ↦ hno.2 w (Finset.mem_biUnion.2 ⟨t, ht, hw⟩) ?_
      refine mem_iUnion₂.2 ⟨s, ⟨(hmem x hx.1 s).1 hs, fun hsΔ ↦ hsn ?_⟩, hwB⟩
      rw [← hxy'] at hsΔ
      exact (hmem y hy.1 s).2 hsΔ.2
  have hzc : ∀ z, {y | y ∈ C ∧ z ∈ L y}.Countable := countable_setOf_mem_tail hCΔ hBpc
  obtain ⟨N, hC₂u⟩ := exists_not_countable_fiber (fun x ↦ (P x).card) (to_countable _) hC₁u
  set C₂ := {x | x ∈ C₁ ∧ (P x).card = N} with hC₂
  have hne : (cocountable ⊓ 𝓟 C₂ : Filter (Set T)).NeBot := by
    rw [inf_principal_neBot_iff]
    intro U hU
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    refine hC₂u ((mem_cocountable.1 hU).mono fun x hx ↦ show x ∉ U from fun hxU ↦ ?_)
    exact (h.subset ⟨hxU, hx⟩ : x ∈ (∅ : Set (Set T)))
  let E : Ultrafilter (Set T) := Ultrafilter.of (cocountable ⊓ 𝓟 C₂)
  have hEle : (E : Filter (Set T)) ≤ cocountable ⊓ 𝓟 C₂ := Ultrafilter.of_le _
  have hC₂E : C₂ ∈ E := hEle (mem_inf_of_right (mem_principal_self _))
  have hcoE : ∀ U : Set (Set T), Uᶜ.Countable → U ∈ E := fun U hU ↦
    hEle (mem_inf_of_left (mem_cocountable.2 hU))
  have hS : ∀ x ∈ C₂, {y | ∃ w ∈ P y, w ∈ L x} ∈ E := by
    intro x hx
    have hO : {y | y ∈ C ∧ ∃ w ∈ P x, w ∈ L y}.Countable := by
      refine (((P x).countable_toSet).biUnion fun w _ ↦ hzc w).mono ?_
      rintro y ⟨hyC, w, hw, hwy⟩
      exact mem_iUnion₂.2 ⟨w, hw, hyC, hwy⟩
    have hmemE : C₂ ∩ ({y | y ∈ C ∧ ∃ w ∈ P x, w ∈ L y}ᶜ ∩ {x}ᶜ) ∈ E :=
      inter_mem hC₂E (inter_mem (hcoE _ (by simpa using hO)) (hcoE _ (by simp)))
    refine mem_of_superset hmemE ?_
    rintro y ⟨hy, hyO, hyx⟩
    rcases harrow x hx.1 y hy.1 (Ne.symm (by simpa using hyx)) with h | h
    · exact (hyO ⟨hy.1.1, h⟩).elim
    · exact h
  obtain ⟨x₀, hx₀⟩ := nonempty_of_not_countable hC₂u
  obtain ⟨y₀, w₀, -, -⟩ := Ultrafilter.nonempty_of_mem (hS x₀ hx₀)
  let pt : Set T → ℕ → X := fun y k ↦ (P y).toList.getD k w₀
  have hpt : ∀ y ∈ C₂, ∀ w ∈ P y, ∃ k : Fin N, pt y k = w := by
    intro y hy w hw
    rw [← Finset.mem_toList, List.mem_iff_getElem] at hw
    obtain ⟨i, hi, rfl⟩ := hw
    have hiN : i < N := by rw [← hy.2, ← Finset.length_toList]; exact hi
    exact ⟨⟨i, hiN⟩, by simp [pt, List.getElem?_eq_getElem hi]⟩
  have hk : ∀ x ∈ C₂, ∃ k : Fin N, {y | pt y k ∈ L x} ∈ E := by
    intro x hx
    have : ⋃ k ∈ (univ : Set (Fin N)), {y | pt y k ∈ L x} ∈ E := by
      refine mem_of_superset (inter_mem (hS x hx) hC₂E) ?_
      rintro y ⟨⟨w, hw, hwx⟩, hy⟩
      obtain ⟨k, rfl⟩ := hpt y hy w hw
      exact mem_iUnion₂.2 ⟨k, mem_univ _, hwx⟩
    obtain ⟨k, -, hk⟩ := (Ultrafilter.finite_biUnion_mem_iff finite_univ).1 this
    exact ⟨k, hk⟩
  obtain ⟨k₁, -⟩ := hk x₀ hx₀
  have : Nonempty (Fin N) := ⟨k₁⟩
  have hk' : ∀ x, ∃ k : Fin N, x ∈ C₂ → {y | pt y k ∈ L x} ∈ E := fun x ↦ by
    by_cases hx : x ∈ C₂
    · obtain ⟨k, hk⟩ := hk x hx
      exact ⟨k, fun _ ↦ hk⟩
    · exact ⟨Classical.arbitrary _, fun h ↦ (hx h).elim⟩
  choose kf hkf using hk'
  obtain ⟨k₀, hC₃u⟩ := exists_not_countable_fiber kf (to_countable _) hC₂u
  set C₃ := {x | x ∈ C₂ ∧ kf x = k₀} with hC₃
  have hk₀ : ∀ x ∈ C₃, {y | pt y k₀ ∈ L x} ∈ E := fun x hx ↦ hx.2 ▸ hkf x hx.1
  have hLc : ∀ x ∈ C, IsCompact (L x) := fun x hx ↦
    (((hp x hx).2 ▸ (p x).F.finite_toSet).subset sdiff_subset).isCompact_biUnion fun s _ ↦ hBc s
  obtain ⟨x₁, hx₁⟩ := nonempty_of_not_countable hC₃u
  have hz : (L x₁ ∩ ⋂ i : C₃, L i).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    obtain ⟨u, hu⟩ := (hLc x₁ hx₁.1.1.1).elim_finite_subfamily_closed (fun i : C₃ ↦ L i)
      (fun i ↦ (hLc i i.prop.1.1.1).isClosed)
      (Set.disjoint_iff_inter_eq_empty.2 hemp)
    have hW : {y | pt y k₀ ∈ L x₁} ∩ ⋂ i ∈ u, {y | pt y k₀ ∈ L (i : Set T)} ∈ E :=
      inter_mem (hk₀ x₁ hx₁) ((biInter_finset_mem u).2 fun i _ ↦ hk₀ i i.prop)
    obtain ⟨y, hy1, hy2⟩ := Ultrafilter.nonempty_of_mem hW
    have hmem' : pt y k₀ ∈ L x₁ ∩ ⋂ i ∈ u, L (i : Set T) :=
      ⟨hy1, mem_iInter₂.2 fun i hi ↦ mem_iInter₂.1 hy2 i hi⟩
    rw [Set.disjoint_iff_inter_eq_empty.1 hu] at hmem'
    exact hmem'
  obtain ⟨z, -, hz⟩ := hz
  exact hC₃u ((hzc z).mono fun x hx ↦
    show x ∈ {y | y ∈ C ∧ z ∈ L y} from ⟨hx.1.1.1, mem_iInter.1 hz ⟨x, hx⟩⟩)

/-- The poset of conditions is ccc. -/
theorem ccc (hBc : ∀ t, IsCompact (B t)) (hBpc : ∀ x : X, {t : T | x ∈ B t}.Countable)
    (hYc : ∀ t, (Y t).Countable) : CCC (MACond B Y) := by
  intro A hA
  by_contra hAc
  by_cases hE : ((fun p : MACond B Y ↦ (p.F : Set T)) '' A).Countable
  · exact not_antichain_of_same_domain hYc hA hAc hE
  · exact not_antichain_of_delta hBc hBpc hYc hA hE

end Topology

/-- Every condition extends to one whose domain contains a given index `t`. -/
theorem exists_le_mem (p : MACond B Y) (t : T) : ∃ q, p ≤ q ∧ t ∈ q.F := by
  classical
  by_cases ht : t ∈ p.F
  · exact ⟨p, le_rfl, ht⟩
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset (p.F.image p.c)
  refine ⟨⟨insert t p.F, Function.update p.c t n, Function.update p.f t ∅, ?_, ?_⟩,
    ⟨Finset.subset_insert _ _, fun s hs ↦ ?_⟩, Finset.mem_insert_self _ _⟩
  · intro s
    by_cases hs : s = t
    · subst hs
      simp
    · rw [Function.update_of_ne hs]
      exact p.hf s
  · intro t' ht' s hs hst hc
    by_cases ht't : t' = t
    · subst ht't
      simp
    have ht'p := (Finset.mem_insert.1 ht').resolve_left ht't
    by_cases hst' : s = t
    · subst hst'
      rw [Function.update_self, Function.update_of_ne ht't] at hc
      exact (hn (Finset.mem_image.2 ⟨t', ht'p, hc.symm⟩)).elim
    · simp only [Function.update_of_ne ht't, Function.update_of_ne hst'] at hc ⊢
      exact p.hsep t' ht'p s ((Finset.mem_insert.1 hs).resolve_left hst') hst hc
  · have hst : s ≠ t := fun h ↦ ht (h ▸ hs)
    simp [Function.update_of_ne hst]

/-- A condition whose domain contains `t` extends to one promising at least `m` points
for `t`. -/
theorem exists_le_card (hY : ∀ (t : T) (F : Finset T), t ∉ F → (Y t \ ⋃ s ∈ F, B s).Infinite)
    {p : MACond B Y} {t : T} (ht : t ∈ p.F) (m : ℕ) :
    ∃ q, p ≤ q ∧ t ∈ q.F ∧ m ≤ (q.f t).card := by
  classical
  set F' := p.F.filter (fun s ↦ s ≠ t ∧ p.c s = p.c t) with hF'
  have htF' : t ∉ F' := by simp [F']
  obtain ⟨u, hu, hcard⟩ := (hY t F' htF').exists_subset_card_eq m
  refine ⟨⟨p.F, p.c, Function.update p.f t (p.f t ∪ u), ?_, ?_⟩,
    ⟨subset_rfl, fun s _ ↦ ⟨rfl, ?_⟩⟩, ht, ?_⟩
  · intro s
    by_cases hs : s = t
    · subst hs
      rw [Function.update_self, Finset.coe_union, union_subset_iff]
      exact ⟨p.hf s, hu.trans sdiff_subset⟩
    · rw [Function.update_of_ne hs]
      exact p.hf s
  · intro t' ht' s hs hst hc
    by_cases ht't : t' = t
    · subst ht't
      rw [Function.update_self, Finset.coe_union, disjoint_union_left]
      refine ⟨p.hsep t' ht' s hs hst hc, ?_⟩
      refine Set.disjoint_left.2 fun w hw hwB ↦ (hu hw).2 (mem_iUnion₂.2 ⟨s, ?_, hwB⟩)
      simp [F', hs, hst, hc]
    · rw [Function.update_of_ne ht't]
      exact p.hsep t' ht' s hs hst hc
  · by_cases hs' : s = t
    · subst hs'
      simp
    · simp [Function.update_of_ne hs']
  · change m ≤ (Function.update p.f t (p.f t ∪ u) t).card
    rw [Function.update_self, ← hcard]
    exact Finset.card_le_card Finset.subset_union_right

end MACond

/-- **Colouring under `MA(ℵ₁)`**: for a point-countable family of at most `ℵ₁` compact sets `B t`
in a Hausdorff space and countable sets `Y t`, each infinite modulo finitely many of the other
`B s`, there is a colouring `c : T → ℕ` such that each `Y t` keeps infinitely many points outside
every `B s` with `s ≠ t` of the same colour (after Gruenhage–Koszmider, Lemma 1). -/
theorem exists_nat_coloring_of_martinsAxiom {X : Type} [TopologicalSpace X] [T2Space X]
    (hMA : MartinsAxiomKappa (ℵ₁ : Cardinal.{0})) {T : Type} (hT : #T ≤ ℵ₁)
    (B Y : T → Set X) (hBc : ∀ t, IsCompact (B t))
    (hBpc : ∀ x : X, {t : T | x ∈ B t}.Countable) (hYc : ∀ t, (Y t).Countable)
    (hY : ∀ (t : T) (F : Finset T), t ∉ F → (Y t \ ⋃ s ∈ F, B s).Infinite) :
    ∃ c : T → ℕ, ∀ t, (Y t \ ⋃ s ∈ {s : T | s ≠ t ∧ c s = c t}, B s).Infinite := by
  classical
  have hccc := MACond.ccc (B := B) (Y := Y) hBc hBpc hYc
  let E' : T × ℕ → Set (MACond B Y) := fun tm ↦ {q | tm.1 ∈ q.F ∧ tm.2 ≤ (q.f tm.1).card}
  have hdense : ∀ d ∈ range E', IsCofinal d := by
    rintro _ ⟨⟨t, m⟩, rfl⟩ p
    obtain ⟨q, hpq, htq⟩ := MACond.exists_le_mem p t
    obtain ⟨r, hqr, htr, hm⟩ := MACond.exists_le_card hY htq m
    exact ⟨r, ⟨htr, hm⟩, hpq.trans hqr⟩
  have hcard : #(range E') ≤ ℵ₁ := by
    refine mk_range_le.trans ?_
    rw [mk_prod, lift_id, lift_id, mk_nat]
    calc #T * ℵ₀ ≤ ℵ₁ * ℵ₁ := mul_le_mul' hT aleph0_lt_aleph_one.le
      _ = ℵ₁ := mul_eq_self aleph0_lt_aleph_one.le
  obtain ⟨G, ⟨-, hGdir, -⟩, hGmeet⟩ :=
    (martinsAxiomKappa_iff_cofinal _).1 hMA (MACond B Y) hccc (range E') hdense hcard
  have hGt : ∀ t m, ∃ q ∈ G, t ∈ q.F ∧ m ≤ (q.f t).card := fun t m ↦ by
    obtain ⟨q, hqG, hq⟩ := hGmeet _ ⟨(t, m), rfl⟩
    exact ⟨q, hqG, hq⟩
  choose q₀ hq₀G hq₀t using fun t ↦ hGt t 0
  refine ⟨fun t ↦ (q₀ t).c t, fun t ↦ ?_⟩
  have hcol : ∀ s, ∀ q ∈ G, s ∈ q.F → q.c s = (q₀ s).c s := by
    intro s q hq hs
    obtain ⟨r, -, hqr, hq₀r⟩ := hGdir q hq (q₀ s) (hq₀G s)
    rw [← (hqr.2 s hs).1, (hq₀r.2 s (hq₀t s).1).1]
  have hZ : ⋃ q ∈ {q | q ∈ G ∧ t ∈ q.F}, ((q.f t : Finset X) : Set X) ⊆
      Y t \ ⋃ s ∈ {s : T | s ≠ t ∧ (q₀ s).c s = (q₀ t).c t}, B s := by
    intro w hw
    obtain ⟨q, ⟨hqG, htq⟩, hwq⟩ := mem_iUnion₂.1 hw
    refine ⟨q.hf t hwq, fun hwB ↦ ?_⟩
    obtain ⟨s, ⟨hst, hc⟩, hws⟩ := mem_iUnion₂.1 hwB
    obtain ⟨r, hrG, hqr, hsr⟩ := hGdir q hqG (q₀ s) (hq₀G s)
    have hsF : s ∈ r.F := hsr.1 (hq₀t s).1
    have htF : t ∈ r.F := hqr.1 htq
    have hdisj := r.hsep t htF s hsF hst (by rw [hcol s r hrG hsF, hcol t r hrG htF, hc])
    exact Set.disjoint_left.1 hdisj ((hqr.2 t htq).2 hwq) hws
  refine Set.Infinite.mono hZ fun hfin ↦ ?_
  obtain ⟨q, hqG, htq, hm⟩ := hGt t (hfin.toFinset.card + 1)
  have hsub : q.f t ⊆ hfin.toFinset := fun w hw ↦
    hfin.mem_toFinset.2 (mem_iUnion₂.2 ⟨q, ⟨hqG, htq⟩, hw⟩)
  have := Finset.card_le_card hsub
  omega

end TopologyByExample.MaMetaLindelof
