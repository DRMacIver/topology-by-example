/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PnRows.SouslinOrder
public import TopologyByExample.Forcing.Layer009
import TopologyByExample.Forcing.CoherentTree.Skeleton
import TopologyByExample.Forcing.OstaszewskiTrees.Reflect
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A Souslin order from a Souslin tree

If there is a binary Souslin tree in a model, then there is a Souslin order on `ω₁` in which each
element has arbitrarily large successors. One takes a node of each height, and replaces a countable
initial segment, which contains all elements with bounded sets of successors, by a chain below all
other elements.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T : ZFSet.{u}}

private theorem exists_max {a b : ZFSet.{u}} (ha : a ∈ aleph1In N) (hb : b ∈ aleph1In N) :
    ∃ c ∈ aleph1In N, a ⊆ c ∧ b ⊆ c := by
  have ho := isOrdinal_aleph1In (M := N)
  rcases (ho.mem ha).mem_trichotomous (ho.mem hb) with h | rfl | h
  · exact ⟨b, hb, (ho.mem hb).isTransitive _ h, fun _ h ↦ h⟩
  · exact ⟨a, ha, fun _ h ↦ h, fun _ h ↦ h⟩
  · exact ⟨a, ha, fun _ h ↦ h, (ho.mem ha).isTransitive _ h⟩

/-- The elements with bounded sets of successors are bounded. -/
private theorem exists_bound {R : ZFSet.{u}} (hR : R ∈ N)
    (hRt : CoherentTree.IndexTree N (aleph1In N) R)
    (hRa : ∀ A ∈ N, A ⊆ aleph1In N → ¬ IsCountableIn N A →
      ∃ α ∈ A, ∃ β ∈ A, ZFSet.pair α β ∈ R) :
    ∃ γ ∈ aleph1In N, ∀ x ∈ aleph1In N,
      (∃ δ ∈ aleph1In N, ∀ y ∈ aleph1In N, ZFSet.pair x y ∈ R → y ∈ δ) → x ∈ γ := by
  have hO := aleph1In_mem (M := N)
  let W := ZFSet.sep (fun x ↦ ∃ δ ∈ aleph1In N, ∀ y ∈ aleph1In N, ZFSet.pair x y ∈ R → y ∈ δ)
    (aleph1In N)
  have hW : W ∈ N := sep_mem_of_definable (by zfdef) hO
  let A := ZFSet.sep (fun x ↦ ∀ y ∈ W, ZFSet.pair y x ∉ R) W
  have hA : A ∈ N := sep_mem_of_definable (by zfdef) hW
  have hAO : A ⊆ aleph1In N := fun x hx ↦ ZFSet.sep_subset (ZFSet.sep_subset hx)
  have hAc : IsCountableIn N A := by
    by_contra h
    obtain ⟨α, hα, β, hβ, h⟩ := hRa A hA hAO h
    exact (ZFSet.mem_sep.mp hβ).2 α (ZFSet.mem_sep.mp hα).1 h
  have hlt {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ R) : x ∈ y := by
    obtain ⟨_, -, _, -, he, h⟩ := hRt.lt _ h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  obtain ⟨α, hα, hαA⟩ := exists_countable_bound hA hAc
    (R := fun x δ ↦ ∀ y ∈ aleph1In N, ZFSet.pair x y ∈ R → y ∈ δ) (by zfdef) fun x hx ↦
      (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hx).1).2
  obtain ⟨β, hβ, hβA⟩ := exists_bound_of_isCountableIn_aleph1 hA hAO hAc
  have hmin (x : ZFSet.{u}) : x ∈ W → x ∈ A ∨ ∃ a ∈ A, ZFSet.pair a x ∈ R := by
    induction x using ZFSet.inductionOn with
    | _ x ih =>
      intro hx
      by_cases h : x ∈ A
      · exact .inl h
      obtain ⟨y, hy, hyx⟩ : ∃ y ∈ W, ZFSet.pair y x ∈ R := by
        by_contra! hno
        exact h (ZFSet.mem_sep.mpr ⟨hx, hno⟩)
      rcases ih y (hlt hyx) hy with h | ⟨a, ha, h⟩
      · exact .inr ⟨y, h, hyx⟩
      · exact .inr ⟨a, ha, hRt.trans a (hAO ha) y (ZFSet.sep_subset hy) x (ZFSet.sep_subset hx) h
          hyx⟩
  obtain ⟨γ, hγ, h1, h2⟩ := exists_max hα hβ
  refine ⟨γ, hγ, fun x hx h ↦ ?_⟩
  rcases hmin x (ZFSet.mem_sep.mpr ⟨hx, h⟩) with h | ⟨a, ha, h⟩
  · exact h2 (hβA x h)
  · obtain ⟨δ, hδ, h'⟩ := hαA a ha
    exact h1 ((isOrdinal_aleph1In.mem hα).isTransitive _ hδ (h' x hx h))

/-- **The Souslin order of a Souslin tree.** -/
theorem exists_souslinOrder (hT : T ∈ N) (hTS : IsBinarySouslinTreeIn N T) :
    ∃ S ∈ N, IsSouslinOrder N (aleph1In N) S := by
  have hO := aleph1In_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  have hsucc {x : ZFSet.{u}} (hx : x ∈ aleph1In N) : insert x x ∈ aleph1In N :=
    (isLimitOrdinal_aleph1In (M := N)).2.2 x hx
  obtain ⟨R, hR, hRt, hRa⟩ := CoherentTree.exists_indexTree hT hTS
  obtain ⟨γ, hγ, hγb⟩ := exists_bound hR hRt hRa
  have hlt {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ R) : x ∈ y := by
    obtain ⟨_, -, _, -, he, h⟩ := hRt.lt _ h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  let S := ZFSet.pairSep (fun x y ↦ x ∈ y ∧ (x ∈ γ ∨ ZFSet.pair x y ∈ R)) (aleph1In N) (aleph1In N)
  have hγN := trans hO hγ
  have hS : S ∈ N := pairSep_mem (by zfdef) hO hO
  have hm {x y : ZFSet.{u}} (hx : x ∈ aleph1In N) (hy : y ∈ aleph1In N) :
      ZFSet.pair x y ∈ S ↔ x ∈ y ∧ (x ∈ γ ∨ ZFSet.pair x y ∈ R) := by
    refine ZFSet.mem_pairSep.trans ⟨fun ⟨a, _, b, _, he, h⟩ ↦ ?_, fun h ↦ ⟨x, hx, y, hy, rfl, h⟩⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  -- the part of an unbounded set above the initial segment
  have hpart {A : ZFSet.{u}} (hA : A ∈ N) (hAO : A ⊆ aleph1In N)
      (hu : ∀ β ∈ aleph1In N, ∃ x ∈ A, β ∈ x) :
      ZFSet.sep (fun x ↦ x ∉ γ) A ∈ N ∧ ZFSet.sep (fun x ↦ x ∉ γ) A ⊆ aleph1In N ∧
        ¬ IsCountableIn N (ZFSet.sep (fun x ↦ x ∉ γ) A) := by
    have h1 : ZFSet.sep (fun x ↦ x ∉ γ) A ∈ N := sep_mem_of_definable (by zfdef) hA
    have h2 : ZFSet.sep (fun x ↦ x ∉ γ) A ⊆ aleph1In N := fun x hx ↦ hAO (ZFSet.sep_subset hx)
    refine ⟨h1, h2, SubOstaszewski.not_isCountableIn_of_unbounded h1 h2 fun β hβ ↦ ?_⟩
    obtain ⟨δ, hδ, h3, h4⟩ := exists_max hβ hγ
    obtain ⟨x, hx, hδx⟩ := hu _ (hsucc hδ)
    have hxo := ho.mem (hAO hx)
    have hδx' : δ ∈ x := hxo.isTransitive _ hδx (ZFSet.mem_insert _ _)
    refine ⟨x, ZFSet.mem_sep.mpr ⟨hx, fun h ↦ ZFSet.mem_asymm hδx' (h4 h)⟩, ?_⟩
    rcases (ho.mem hβ).mem_trichotomous hxo with h | rfl | h
    · exact h
    · exact (ZFSet.mem_irrefl _ (h3 hδx')).elim
    · exact (ZFSet.mem_asymm hδx' (h3 h)).elim
  refine ⟨S, hS, fun z hz ↦ ?_, fun x hx y hy z hz h1 h2 ↦ ?_, fun x hx y hy z hz h1 h2 hxy ↦ ?_,
    fun x hx β hβ ↦ ?_, fun A hA hAO hu ↦ ?_, fun A hA hAO hu ↦ ?_⟩
  · obtain ⟨x, hx, y, hy, he, h⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨x, hx, y, hy, he, h.1⟩
  · obtain ⟨h3, h4⟩ := (hm hx hy).mp h1
    obtain ⟨h5, h6⟩ := (hm hy hz).mp h2
    refine (hm hx hz).mpr ⟨(ho.mem hz).isTransitive _ h5 h3, ?_⟩
    rcases h4 with h4 | h4
    · exact .inl h4
    rcases h6 with h6 | h6
    · exact .inl ((ho.mem hγ).isTransitive _ h6 h3)
    · exact .inr (hRt.trans x hx y hy z hz h4 h6)
  · obtain ⟨-, h4⟩ := (hm hx hz).mp h1
    obtain ⟨-, h6⟩ := (hm hy hz).mp h2
    refine (hm hx hy).mpr ⟨hxy, ?_⟩
    rcases h4 with h4 | h4
    · exact .inl h4
    rcases h6 with h6 | h6
    · exact .inl ((ho.mem hγ).isTransitive _ h6 hxy)
    rcases hRt.tree x hx y hy z hz h4 h6 with rfl | h | h
    · exact (ZFSet.mem_irrefl _ hxy).elim
    · exact .inr h
    · exact (ZFSet.mem_asymm hxy (hlt h)).elim
  · by_cases h : x ∈ γ
    · obtain ⟨δ, hδ, h1, h2⟩ := exists_max (hsucc hx) (hsucc hβ)
      have h3 := h1 (ZFSet.mem_insert _ _)
      exact ⟨δ, hδ, h2 (ZFSet.mem_insert _ _), (hm hx hδ).mpr ⟨h3, .inl h⟩⟩
    · have h' : ∀ δ ∈ aleph1In N, ∃ y ∈ aleph1In N, ZFSet.pair x y ∈ R ∧ y ∉ δ := by
        by_contra! h'
        exact h (hγb x hx h')
      obtain ⟨y, hy, hxy, hyβ⟩ := h' _ (hsucc hβ)
      refine ⟨y, hy, ?_, (hm hx hy).mpr ⟨hlt hxy, .inr hxy⟩⟩
      rcases (ho.mem hβ).mem_trichotomous (ho.mem hy) with h | rfl | h
      · exact h
      · exact (hyβ (ZFSet.mem_insert _ _)).elim
      · exact (hyβ (ZFSet.mem_insert_of_mem _ h)).elim
  · obtain ⟨h1, h2, h3⟩ := hpart hA hAO hu
    by_contra! hno
    refine h3 (hRt.chain _ h1 (fun x hx ↦ h2 hx) fun x hx y hy hxy ↦ ?_)
    obtain ⟨hx, hxγ⟩ := ZFSet.mem_sep.mp hx
    have hy := ZFSet.sep_subset hy
    exact ((hm (hAO hx) (hAO hy)).mp (hno x hx y hy hxy)).2.resolve_left hxγ
  · obtain ⟨h1, h2, h3⟩ := hpart hA hAO hu
    obtain ⟨x, hx, y, hy, h⟩ := hRa _ h1 h2 h3
    exact ⟨x, ZFSet.sep_subset hx, y, ZFSet.sep_subset hy, (hm (h2 hx) (h2 hy)).mpr
      ⟨hlt h, .inr h⟩⟩

/-- A Souslin order in a model is a Souslin order in each smaller model. -/
theorem IsSouslinOrder.anti {K : Set ZFSet.{u}} {L : Set ZFSet.{u}} {O S : ZFSet.{u}}
    (h : IsSouslinOrder L O S) (hK : K ⊆ L) : IsSouslinOrder K O S :=
  ⟨h.lt, h.trans, h.pred, h.above, fun A hA ↦ h.chain A (hK hA), fun A hA ↦ h.antichain A (hK hA)⟩

assert_standard_axioms exists_souslinOrder

end TopologyByExample.Forcing.PnRows
