/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.EmbedAll
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Series
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.EmbedValue
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ZeroLocal
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Restrictions of the iteration of splitting rounds

An iteration given by a rule for the colors consists of a Cohen array at the first stage and of
products of countable compact families at the later stages. We consider the iterations given by the
same rule on a smaller set of indices and labels. They are complete suborders of the large
iteration if, at every later stage, the small color assignment is the restriction of the large one
to the reals of the small extension, and every finite set of labels is contained in the color of
all reals read from a suitable real.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Embed

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms SplitModel.Rounds Project
open SplitModel.TraceFamily

variable {M : CTM.{u}} {I L : ZFSet.{u}}

/-- The iteration of a series, all of whose names are used. -/
@[simps] def iter {hi : I ∈ M.carrier} {hl : L ∈ M.carrier} {θ : Rule.{u}} {ξ : ℕ → ZFSet.{u}}
    (J : Series hi hl θ ξ) : Iter M where
  I := frame hi hl
  b := J.book
  mem := J.mem
  func := J.func
  good := J.good

/-- The conditions which link the iterands at a stage in a small and in a large extension: the small
color assignment is a restriction of the large one, and it has enough reals with large colors. -/
structure Linked (V₀ V : Set ZFSet.{u}) [TransitiveModel V₀] [TransitiveModel V] (θ : Rule.{u})
    (ξ : ℕ → ZFSet.{u}) (β L₀ g₀ g : ZFSet.{u}) : Prop where
  colors : ∀ C₀ ∈ V₀, θ V₀ (envCons C₀ (envCons g₀ (envCons β ξ))) →
    ∀ C ∈ V, θ V (envCons C (envCons g (envCons β ξ))) →
      ∀ x ∈ cantorRealsIn V₀, apply C₀ x = apply C x
  supply : ∀ C₀ ∈ V₀, θ V₀ (envCons C₀ (envCons g₀ (envCons β ξ))) →
    Supply V₀ (cantorRealsIn V₀) C₀ L₀

variable {I₀ L₀ : ZFSet.{u}} {hi₀ : I₀ ∈ M.carrier} {hl₀ : L₀ ∈ M.carrier}
  {hi : I ∈ M.carrier} {hl : L ∈ M.carrier} {θ : Rule.{u}} {ξ : ℕ → ZFSet.{u}}

/-- A smaller alphabet gives a restricted iteration. -/
theorem iter_sub (J₀ : Series hi₀ hl₀ θ ξ) (J : Series hi hl θ ξ) (hI : I₀ ⊆ I) (hL : L₀ ⊆ L) :
    (iter J₀).Sub (iter J) where
  W := frame_mono hi₀ hl₀ hi hl hI hL
  L := rfl

variable {J₀ : Series hi₀ hl₀ θ ξ} {J : Series hi hl θ ξ}

/-- The local conditions hold at the first stage. -/
theorem local_zero (hI : I₀ ⊆ I) (hL : L₀ ⊆ L) (h0 : ∅ ∈ aleph1In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (J.cut h0) K) (hK₀ : IsGeneric (J₀.cut h0) ((frame hi₀ hl₀).res K ∅)) :
    Iter.Local (iter J₀) (iter J) (ZFSet.mem_insert_of_mem _ h0) K := by
  have he : (iter J).rel ∅ K = _ := J.zero h0 rfl hK
  have he₀ : (iter J₀).rel ∅ ((iter J₀).I.res K ∅) = _ := J₀.zero h0 rfl hK₀
  refine ⟨fun x hx y hy ↦ ?_, fun x hx y hy ↦ ?_, fun _ B _ hB ↦ ?_⟩
  all_goals rw [he, he₀]
  · exact Zero.order_iff hi₀ hl₀ hi hl hI hL hx hy
  · exact (Zero.joined hi₀ hl₀ hi hl hI hL hx hy).1
  · exact Zero.predense hi₀ hl₀ hi hl hI hL hB

/-- The filters of the two stages have the same small codes. -/
theorem small_filter_iff {β p : ZFSet.{u}} (hβ : β ∈ aleph1In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (J.cut hβ) K)
    (hK₀ : IsGeneric (J₀.cut hβ) ((frame hi₀ hl₀).res K β)) (hp : p ∈ codes M.carrier I₀ L₀) :
    p ∈ genericSet (J.cut hβ) K ↔ p ∈ genericSet (J₀.cut hβ) ((frame hi₀ hl₀).res K β) := by
  rw [mem_genericSet hK.subset, mem_genericSet hK₀.subset]
  refine ⟨fun h ↦ ⟨h, ?_⟩, And.left⟩
  have hβM := trans aleph1In_mem hβ
  obtain ⟨h1, h2, h3, h4⟩ := ((frame hi hl).mem_conds hβM).1 (hK.subset h)
  refine ((frame hi₀ hl₀).mem_conds hβM).2 ⟨h1, fun z hz ↦ ?_, h3, h4⟩
  have hs := code_down hi₀ hl₀ hp fun h0 ↦ by
    obtain ⟨a, -, b, -, he⟩ := ZFSet.mem_prod.1 (h2 h0)
    exact Decode.pair_ne a b he.symm
  have hz' := hs hz
  obtain ⟨a, ha, b, -, rfl⟩ := ZFSet.mem_prod.1 (h2 hz)
  exact ZFSet.pair_mem_prod.2 ⟨ha, (Decode.pair_down (alphabet_mem aleph1In_mem hi₀ hl₀)
    (large hi₀ hl₀) hz').2⟩

/-- **The local conditions at a later stage.** -/
theorem local_later (hI : I₀ ⊆ I) (hL : L₀ ⊆ L) {β : ZFSet.{u}} (hβ : β ∈ aleph1In M.carrier)
    (h0 : β ≠ ∅) {K : Set ZFSet.{u}} (hK : IsGeneric (J.cut hβ) K)
    (hK₀ : IsGeneric (J₀.cut hβ) ((frame hi₀ hl₀).res K β))
    (hm : (M.extend _ hK₀).carrier ⊆ (M.extend _ hK).carrier)
    (h : Linked (M.extend _ hK₀).carrier (M.extend _ hK).carrier θ ξ β L₀
      (genericSet (J₀.cut hβ) ((frame hi₀ hl₀).res K β)) (genericSet (J.cut hβ) K)) :
    Iter.Local (iter J₀) (iter J) (ZFSet.mem_insert_of_mem _ hβ) K := by
  obtain ⟨C₀, hC₀, hθ₀, T₀, hT₀, ht₀, D₀, hQ₀, hv₀⟩ := J₀.product hβ h0 hK₀
  obtain ⟨C, hC, hθ, T, hT, ht, D, hQ, hv⟩ := J.product hβ h0 hK
  have hLV₀ : L₀ ∈ (M.extend _ hK₀).carrier := subset_genericExtension _ hK₀.one_mem hl₀
  have hLV : L ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem hl
  have hf₀ := ht₀.func
  have hf := ht.func
  have hcol := h.colors C₀ hC₀ hθ₀ C hC hθ
  have hW := (iter_sub J₀ J hI hL).W
  have hin : Inside (M.extend _ hK₀).carrier (M.extend _ hK).carrier
      (cantorRealsIn (M.extend _ hK₀).carrier) C₀ L₀ T₀ L T := by
    refine Inside.of_colors (X' := cantorRealsIn (M.extend _ hK).carrier) (C' := C) hm
      cantorRealsIn_mem hC₀ hLV₀ hL
      (fun x hx ↦ mem_cantorRealsIn.2 ⟨hm (mem_cantorRealsIn.1 hx).1, (mem_cantorRealsIn.1 hx).2⟩)
      (fun _ hx _ ↦ hx) hcol (fun a ha K ↦ ?_) (fun a ha K ↦ ?_) fun a ha ↦ ?_
    · rw [ht₀.value ha]
      exact family_iff cantorRealsIn_mem hC₀ (trans hLV₀ ha)
    · rw [ht.value (hL ha)]
      exact family_iff cantorRealsIn_mem hC (trans hLV (hL ha))
    · rw [ht.value (hL ha)]
      exact promises (supports cantorRealsIn_mem)
  have hmem {V' : Set ZFSet.{u}} [TransitiveModel V'] {W' R' x : ZFSet.{u}}
      (B : Book.Presentation V' W' R') (hx : x ∈ W') : apply B.π x ∈ V' :=
    trans B.Q.P_mem (apply_mem_codomain B.func hx)
  have hM : M.carrier ⊆ (M.extend _ hK₀).carrier := subset_genericExtension _ hK₀.one_mem
  have hg₀ : genericSet (J₀.cut hβ) ((frame hi₀ hl₀).res K β) ∈ (M.extend _ hK₀).carrier :=
    genericSet_mem_genericExtension _ hK₀.toIsFilter
  have hc : Coded D₀ D hLV₀ hT₀ hf₀ hLV hT hf := ⟨hQ₀, hQ, hW, fun x hx ↦
    Decode.Value.unique isOrdinal_aleph1In (hmem D (hW hx)) (hm (hmem D₀ hx)) (hv x (hW hx))
      (value_up hi₀ hl₀ hM hin hg₀ (fun p hp ↦ small_filter_iff hβ hK hK₀ hp) hLV₀ hT₀ hf₀ hLV hT hf
        hx (hv₀ x hx))⟩
  have hO : ∀ α ∈ (M.extend _ hK).carrier, ZFSet.IsOrdinal α → α ∈ (M.extend _ hK₀).carrier :=
    fun α hα ho ↦ subset_genericExtension _ hK₀.one_mem
      ((isOrdinal_mem_genericExtension_iff hK ho).1 hα)
  exact ⟨fun x hx y hy ↦ hc.order_iff hin hx hy, fun x hx y hy ↦ (hc.joined hin hx hy).1,
    fun _ B hB hBW hpre ↦ hc.predense hin hO (h.supply C₀ hC₀ hθ₀) hB hBW hpre⟩

/-- **Completeness of the restricted iteration.** The small iteration is a complete suborder of the
large one at every stage, if the two are linked at each later stage. To prove the link at a stage
we may use the completeness at the stages up to this one. -/
theorem full (J₀ : Series hi₀ hl₀ θ ξ) (J : Series hi hl θ ξ) (hI : I₀ ⊆ I) (hL : L₀ ⊆ L)
    (h : ∀ β, ∀ hβ : β ∈ aleph1In M.carrier, β ≠ ∅ →
      (∀ γ ∈ insert β β, Iter.FullAt (iter J₀) (iter J) γ) →
      ∀ K, ∀ hK : IsGeneric (J.cut hβ) K,
      ∀ hK₀ : IsGeneric (J₀.cut hβ) ((frame hi₀ hl₀).res K β),
        (M.extend _ hK₀).carrier ⊆ (M.extend _ hK).carrier →
        Linked (M.extend _ hK₀).carrier (M.extend _ hK).carrier θ ξ β L₀
          (genericSet (J₀.cut hβ) ((frame hi₀ hl₀).res K β)) (genericSet (J.cut hβ) K)) :
    ∀ α ∈ insert (aleph1In M.carrier) (aleph1In M.carrier),
      Iter.FullAt (iter J₀) (iter J) α := by
  refine Iter.full_of_local_one (iter_sub J₀ J hI hL) fun β hβ hF hβ₀ hβ' K hK ↦ ?_
  have hFβ := hF β (ZFSet.mem_insert _ _) hβ₀ hβ'
  have hK₀ := hFβ.generic hK
  by_cases h0 : β = ∅
  · subst h0
    exact local_zero hI hL hβ hK hK₀
  · exact local_later hI hL hβ h0 hK hK₀ (hFβ.extension_subset hK)
      (h β hβ h0 hF K hK hK₀ (hFβ.extension_subset hK))

/-- The inclusion of a stage of the restricted iteration is a complete embedding. -/
theorem exists_embedding {α : ZFSet.{u}}
    (hα : α ∈ insert (frame hi hl).L (frame hi hl).L) (h : Iter.FullAt (iter J₀) (iter J) α) :
    ∃ i : CompleteEmbedding ((frame hi₀ hl₀).poset J₀.book J₀.mem J₀.func α hα)
      ((frame hi hl).poset J.book J.mem J.func α hα),
      ∀ p ∈ (frame hi₀ hl₀).conds α, apply i.fn p = p :=
  (h hα hα).exists_embedding

assert_standard_axioms full
assert_standard_axioms exists_embedding

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Embed
