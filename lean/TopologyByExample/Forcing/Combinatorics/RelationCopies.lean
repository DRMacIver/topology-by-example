/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Basic
public import TopologyByExample.Forcing.Cardinals.AlephOne
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Copies of a relation on a given set

Let `C` be a set in a transitive model `N` which has an injection into `O` in `N`. Then each
relation on `C` which is definable in `N` has a copy on `O`: there are a function `e` of `O` onto
`C` and a relation `R` on `O`, both in `N`, such that `(ξ, η) ∈ R` if and only if `e(ξ)` and `e(η)`
are related. The element of `C` which corresponds to a given element of `O` may be prescribed.

* `exists_pointed_surjection`: a surjection with a prescribed value.
* `exists_relation_copy`: the copy of a relation.
* `exists_relation_copy_prod`: the copy of a relation on a product of two sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- A surjection may be given any prescribed value at one point. -/
theorem exists_pointed_surjection {A B a b : ZFSet.{u}} (hA : A ∈ N) (hB : B ∈ N) (ha : a ∈ A)
    (hb : b ∈ B) (h : HasSurjectionIn N A B) : ∃ e ∈ N, ZFSet.IsFunc A B e ∧
      (∀ y ∈ B, ∃ x ∈ A, ZFSet.pair x y ∈ e) ∧ ZFSet.pair a b ∈ e := by
  obtain ⟨g, hg, hgf, hgs⟩ := h
  obtain ⟨c, hc, hcb⟩ := hgs b hb
  have hfn := isFunction_of_isFunc hgf
  let P (x y : ZFSet.{u}) := (x = a ∧ y = b) ∨ (x = c ∧ ZFSet.pair a y ∈ g) ∨
    (x ≠ a ∧ x ≠ c ∧ ZFSet.pair x y ∈ g)
  let e := ZFSet.sep (fun p ↦ ∃ x ∈ A, ∃ y ∈ B, p = ZFSet.pair x y ∧ P x y) (ZFSet.prod A B)
  have hm (x y : ZFSet.{u}) : ZFSet.pair x y ∈ e ↔ x ∈ A ∧ y ∈ B ∧ P x y := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h1, h2, h3⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, x, h1, y, h2, rfl, h3⟩⟩
    rintro ⟨-, x', h1, y', h2, h, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨h1, h2, h3⟩
  have he : e ∈ N := by
    have haN := trans hA ha
    have hbN := trans hB hb
    have hcN := trans hA hc
    exact sep_mem_of_definable (by zfdef) (prod_mem hA hB)
  refine ⟨e, he, ⟨ZFSet.sep_subset, fun x hx ↦ ?_⟩, fun y hy ↦ ?_,
    (hm _ _).mpr ⟨ha, hb, Or.inl ⟨rfl, rfl⟩⟩⟩
  · by_cases hxa : x = a
    · subst hxa
      refine ⟨b, (hm _ _).mpr ⟨hx, hb, Or.inl ⟨rfl, rfl⟩⟩, fun y hy ↦ ?_⟩
      rcases ((hm _ _).mp hy).2.2 with h | ⟨rfl, h⟩ | h
      · exact h.2
      · exact hfn.2 _ _ _ h hcb
      · exact (h.1 rfl).elim
    · by_cases hxc : x = c
      · subst hxc
        obtain ⟨y, hy, hu⟩ := hgf.2 a ha
        refine ⟨y, (hm _ _).mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hgf.1 hy)).2, Or.inr (Or.inl
          ⟨rfl, hy⟩)⟩, fun z hz ↦ ?_⟩
        rcases ((hm _ _).mp hz).2.2 with h | ⟨-, h⟩ | h
        · exact (hxa h.1).elim
        · exact hu z h
        · exact (h.2.1 rfl).elim
      · obtain ⟨y, hy, hu⟩ := hgf.2 x hx
        refine ⟨y, (hm _ _).mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hgf.1 hy)).2, Or.inr (Or.inr
          ⟨hxa, hxc, hy⟩)⟩, fun z hz ↦ ?_⟩
        rcases ((hm _ _).mp hz).2.2 with h | h | h
        · exact (hxa h.1).elim
        · exact (hxc h.1).elim
        · exact hu z h.2.2
  · obtain ⟨x, hx, hxy⟩ := hgs y hy
    by_cases hxa : x = a
    · exact ⟨c, hc, (hm _ _).mpr ⟨hc, hy, Or.inr (Or.inl ⟨rfl, hxa ▸ hxy⟩)⟩⟩
    · by_cases hxc : x = c
      · exact ⟨a, ha, (hm _ _).mpr ⟨ha, hy, Or.inl ⟨rfl, hfn.2 _ _ _ (hxc ▸ hxy) hcb⟩⟩⟩
      · exact ⟨x, hx, (hm _ _).mpr ⟨hx, hy, Or.inr (Or.inr ⟨hxa, hxc, hxy⟩)⟩⟩

/-- **Copies of a relation.** A definable relation `L` on a set `C` of size at most that of `O` has
a copy on `O`. The element `c₀` of `C` corresponds to the element `o` of `O`. -/
theorem exists_relation_copy {O C o c₀ : ZFSet.{u}} {L : ZFSet.{u} → ZFSet.{u} → Prop}
    (hO : O ∈ N) (hC : C ∈ N) (hi : HasInjectionIn N C O) (ho : o ∈ O) (hc : c₀ ∈ C)
    (hL : Definable2 N L) : ∃ R ∈ N, R ⊆ ZFSet.prod O O ∧ ∃ e ∈ N, ZFSet.IsFunc O C e ∧
      (∀ c ∈ C, ∃ ξ ∈ O, ZFSet.pair ξ c ∈ e) ∧ ZFSet.pair o c₀ ∈ e ∧
        ∀ ξ η c d, ZFSet.pair ξ c ∈ e → ZFSet.pair η d ∈ e → (ZFSet.pair ξ η ∈ R ↔ L c d) := by
  obtain ⟨e, he, hef, hes, he0⟩ :=
    exists_pointed_surjection hO hC ho hc (hasSurjectionIn_of_hasInjectionIn hC hO hc hi)
  have hfn := isFunction_of_isFunc hef
  refine ⟨_, pairSep_mem (P := fun ξ η ↦ ∃ c ∈ C, ∃ d ∈ C, ZFSet.pair ξ c ∈ e ∧
    ZFSet.pair η d ∈ e ∧ L c d) (by zfdef [hL]) hO hO, fun z hz ↦ ?_, e, he, hef, hes, he0,
    fun ξ η c d h1 h2 ↦ pair_mem_pairSep.trans ⟨?_, fun h ↦ ?_⟩⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · rintro ⟨-, -, c', -, d', -, h3, h4, h⟩
    rwa [hfn.2 _ _ _ h1 h3, hfn.2 _ _ _ h2 h4]
  · obtain ⟨hξ, hc⟩ := ZFSet.pair_mem_prod.mp (hef.1 h1)
    obtain ⟨hη, hd⟩ := ZFSet.pair_mem_prod.mp (hef.1 h2)
    exact ⟨hξ, hη, c, hc, d, hd, h1, h2, h⟩

/-- **Copies of a relation between pairs.** A definable relation `L` on a product `S × F`, whose
factors have size at most that of `O`, has a copy on `O` if `O × O` has the size of `O`. The pair
`(s₀, f₀)` corresponds to the element `o` of `O`. -/
theorem exists_relation_copy_prod {O S F o s₀ f₀ : ZFSet.{u}}
    {L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hO : O ∈ N) (hS : S ∈ N)
    (hF : F ∈ N) (hOO : HasInjectionIn N (ZFSet.prod O O) O) (hSi : HasInjectionIn N S O)
    (hFi : HasInjectionIn N F O) (ho : o ∈ O) (hs : s₀ ∈ S) (hf : f₀ ∈ F)
    (hL : DefinablePred N fun ρ ↦ L (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :
    ∃ R ∈ N, R ⊆ ZFSet.prod O O ∧ ∃ e ∈ N, IsSurjection O (ZFSet.prod S F) e ∧
      (∀ ξ ∈ O, ∃ s ∈ S, ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) ∧
      (∀ s ∈ S, ∀ φ ∈ F, ∃ ξ ∈ O, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) ∧
      ZFSet.pair o (ZFSet.pair s₀ f₀) ∈ e ∧
      ∀ ξ η s φ t ψ, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e → ZFSet.pair η (ZFSet.pair t ψ) ∈ e →
        (ZFSet.pair ξ η ∈ R ↔ L s φ t ψ) := by
  have hC := prod_mem hS hF
  have hL' : Definable2 N fun c d ↦ ∃ s ∈ S, ∃ φ ∈ F, ∃ t ∈ S, ∃ ψ ∈ F,
      c = ZFSet.pair s φ ∧ d = ZFSet.pair t ψ ∧ L s φ t ψ := by
    have hS' := DefTerm.const hS
    have hF' := DefTerm.const hF
    refine .bex' hS' (.bex' hF' (.bex' hS' (.bex' hF' (.and ?_ (.and ?_ (hL.reindex
      fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 0))))))
    all_goals zfdef
  obtain ⟨R, hR, hRO, e, he, hef, hes, he0, h⟩ := exists_relation_copy hO hC
    (hasInjectionIn_trans hC (prod_mem hO hO) hO (hasInjectionIn_prod_map hS hF hO hO hSi hFi) hOO)
    ho (ZFSet.pair_mem_prod.mpr ⟨hs, hf⟩) (L := fun c d ↦ ∃ s ∈ S, ∃ φ ∈ F, ∃ t ∈ S, ∃ ψ ∈ F,
      c = ZFSet.pair s φ ∧ d = ZFSet.pair t ψ ∧ L s φ t ψ) hL'
  refine ⟨R, hR, hRO, e, he, ⟨hef, hes⟩, fun ξ hξ ↦ ?_, fun s hs φ hφ ↦
    hes _ (ZFSet.pair_mem_prod.mpr ⟨hs, hφ⟩), he0,
    fun ξ η s φ t ψ h1 h2 ↦ (h _ _ _ _ h1 h2).trans ⟨?_, fun hl ↦ ?_⟩⟩
  · obtain ⟨c, hc, -⟩ := hef.2 ξ hξ
    obtain ⟨s, hs, φ, hφ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 hc)).2
    exact ⟨s, hs, φ, hφ, hc⟩
  · rintro ⟨s', -, φ', -, t', -, ψ', -, h3, h4, hl⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
    exact hl
  · obtain ⟨hs, hφ⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 h1)).2
    obtain ⟨ht, hψ⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 h2)).2
    exact ⟨s, hs, φ, hφ, t, ht, ψ, hψ, rfl, rfl, hl⟩

end TopologyByExample.Forcing
