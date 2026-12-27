/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.FarRelationRows.Promise
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.TreePoset.Poset

/-!
# Bounds of promises for a large list of ultrafilters

Let `k` list nonprincipal ultrafilters with numbers in an arbitrary set `J`, for example all of
them, and suppose that each family of these ultrafilters which meets all sets of the sequence `B`
has a countable subfamily whose closure contains a set of the sequence. Then each promise has a
bound for all ultrafilters of the list `k`.

* `CloseOn`: the hypothesis on families of ultrafilters. In the generic extension it follows from
  `exists_close_wide`.
* `CloseOn.exists_bound`: bounds of promises.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows.Joint

open TransitiveModel TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {A B C D H J R a b f k y ξ : ZFSet.{u}}

/-! ### Closures -/

/-- Every family of ultrafilters of the list which meets each set of the sequence has a countable
subfamily which is not separated from the infinite subsets of some set of the sequence. -/
@[expose] def CloseOn (V : Set ZFSet.{u}) [TransitiveModel V] (R J k B : ZFSet.{u}) : Prop :=
  ∀ H ∈ V, H ⊆ J → (∀ β ∈ aleph1In V, ∃ ξ ∈ H, In k ξ (apply B β)) →
    ∃ c ∈ V, c ⊆ H ∧ IsCountableIn V c ∧ ∃ β ∈ aleph1In V, ∀ a ∈ realsIn V, IsInfiniteSubOmega a →
      a ⊆ apply B β → ∀ A ∈ realsIn V, (∀ ξ ∈ c, In k ξ A) → ¬ Far R A a

/-! ### Bounds of promises -/

/-- **A promise has a bound.** Each ultrafilter of the list `k` which contains the set with number
`β` is inside many of the sets of the promise. The promise is given by another list `l`. -/
theorem CloseOn.exists_bound {l : ZFSet.{u}} (S : Setting V R l B) (L : UltraList V J k)
    (hJ : J ∈ V) (hC : CloseOn V R J k B) (hfV : f ∈ V) (hf : IsPromise V R l B f) :
    ∃ β ∈ aleph1In V, ∀ ξ ∈ J, In k ξ (apply B β) → Often V (Inside V R k ξ) f := by
  by_contra! hno
  have hP := realsIn_mem (V := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hin : Definable2 V fun ξ W ↦ Inside V R k ξ W := by
    unfold Inside In Far
    exact .bex' (.const hP) (.and (.mem' (.pair (.var 1) (.var 0)) (.const L.filt_mem))
      (.mem' (.pair (defTerm_co (.var 2)) (.var 0)) (.const S.rel_mem)))
  have hd := definable_often hin
  let H := ZFSet.sep (fun ξ ↦ ¬ Often V (Inside V R k ξ) f) J
  have hH : H ∈ V := sep_mem_of_definable (by zfdef [hd]) hJ
  obtain ⟨c, hc, hcH, hcc, β, hβ, h⟩ := hC H hH ZFSet.sep_subset fun β hβ ↦ by
    obtain ⟨ξ, hξ, h, h'⟩ := hno β hβ
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, h'⟩, h⟩
  obtain ⟨γ, hγ, hb⟩ := exists_countable_bound hc hcc
    (R := fun ξ γ ↦ ∀ α ∈ aleph1In V, ∀ W ∈ realsIn V, ZFSet.pair α W ∈ f → Inside V R k ξ W →
      γ ∉ α) (by
        have h1 := aleph1In_mem (M := V)
        zfdef [hin]) fun ξ hξ ↦ by
        have := (ZFSet.mem_sep.mp (hcH hξ)).2
        unfold Often at this
        push Not at this
        exact this
  obtain ⟨ζ, hζ, hγζ, hβζ⟩ := exists_aleph1In_upper hγ hβ
  obtain ⟨α, hα, W, hW, hαW, -, hζα⟩ := hf.2 ζ hζ
  obtain ⟨η, hη, hηB, F, hF, hFk, hWF⟩ := hf.1 α hα W hW hαW
  obtain ⟨D, hD, hD1, hD2⟩ := S.between (co_mem hW) hF hWF
  have hαt := (ho.mem hα).isTransitive
  have hηβ : In l η (apply B β) := S.up hηB (S.seq_reals hβ)
    (S.seq_le hα (fun x hx ↦ hαt _ hζα (hβζ hx)) hβ)
  have hBr := S.seq_reals hβ
  refine h _ (inter_reals hF hBr) (S.infinite (S.inter hFk hηβ))
    (fun _ h ↦ (ZFSet.mem_inter.mp h).2) _ (co_mem hD) (fun ξ hξ ↦ ?_)
    (S.mono_right (co_mem hD) (inter_reals hF hBr) hF (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hD2)
  refine (L.ultra (ZFSet.sep_subset (hcH hξ)) hD).resolve_left fun hξD ↦ ?_
  obtain ⟨γ', hγ', hb'⟩ := hb ξ hξ
  exact hb' α hα W hW hαW ⟨D, hD, hξD, hD1⟩ (hαt _ hζα (hγζ hγ'))

end TopologyByExample.Forcing.FarRelationRows.Joint
