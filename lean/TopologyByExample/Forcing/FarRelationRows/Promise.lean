/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Families
import TopologyByExample.Forcing.SouslinFree.Catch

/-!
# Promises

A promise is an uncountable family of pairs `(α, W)` such that some ultrafilter inside `W` contains
the set with number `α` of the decreasing sequence. We suppose that no countable set of ultrafilters
separates too much: every family of ultrafilters which meets each set of the sequence has a
countable subfamily which is not separated from any infinite subset of some set of the sequence.
Then each promise `f` has a bound `β` such that each ultrafilter containing the set with number `β`
is inside `W` for uncountably many `(α, W)` in `f`. With the countable families of good sets we find
a good set and a number `β` such that the intersection of the two sets is almost contained in `W`
for uncountably many `(α, W)` in `f`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k B : ZFSet.{u}}
variable {A C F O W W' X δ ξ α β f g p : ZFSet.{u}}

/-- For uncountably many `α` the family `f` contains a pair `(α, W)` with the property `P`. -/
@[expose] def Often (V : Set ZFSet.{u}) [TransitiveModel V] (P : ZFSet.{u} → Prop)
    (f : ZFSet.{u}) : Prop :=
  ∀ γ ∈ aleph1In V, ∃ α ∈ aleph1In V, ∃ W ∈ reals V, ZFSet.pair α W ∈ f ∧ P W ∧ γ ∈ α

/-- A promise: an uncountable family of pairs `(α, W)` such that some ultrafilter inside `W`
contains the set with number `α` of the sequence. -/
@[expose] def IsPromise (V : Set ZFSet.{u}) [TransitiveModel V] (R k B f : ZFSet.{u}) : Prop :=
  (∀ α ∈ aleph1In V, ∀ W ∈ reals V, ZFSet.pair α W ∈ f →
    ∃ ξ ∈ aleph1In V, In k ξ (apply B α) ∧ Inside V R k ξ W) ∧ Often V (fun _ ↦ True) f

/-- Every family of ultrafilters which meets each set of the sequence has a countable subfamily
which is not separated from the infinite subsets of some set of the sequence. -/
@[expose] def Close (V : Set ZFSet.{u}) [TransitiveModel V] (R k B : ZFSet.{u}) : Prop :=
  ∀ H ∈ V, H ⊆ aleph1In V → (∀ β ∈ aleph1In V, ∃ ξ ∈ H, In k ξ (apply B β)) →
    ∃ c ∈ V, c ⊆ H ∧ IsCountableIn V c ∧ ∃ β ∈ aleph1In V, ∀ a ∈ reals V, IsInfiniteSubOmega a →
      a ⊆ apply B β → ∀ A ∈ reals V, (∀ ξ ∈ c, In k ξ A) → ¬ Far R A a

theorem Often.mono {P Q : ZFSet.{u} → Prop} (h : Often V P f)
    (hs : ∀ α W, W ∈ reals V → ZFSet.pair α W ∈ f → P W → ZFSet.pair α W ∈ g ∧ Q W) :
    Often V Q g := fun γ hγ ↦ by
  obtain ⟨α, hα, W, hW, h, hP, h'⟩ := h γ hγ
  obtain ⟨h1, h2⟩ := hs α W hW h hP
  exact ⟨α, hα, W, hW, h1, h2, h'⟩

theorem IsPromise.mono (hf : IsPromise V R k B f) (hs : g ⊆ f) (hg : Often V (fun _ ↦ True) g) :
    IsPromise V R k B g := ⟨fun α hα W hW h ↦ hf.1 α hα W hW (hs h), hg⟩

/-- For a definable property it is definable that it holds often. -/
theorem definable_often {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 V P) :
    Definable2 V fun f x ↦ Often V (P x) f := by
  have h1 := aleph1In_mem (M := V)
  have h2 := reals_mem (V := V)
  unfold Often
  zfdef [hP]

theorem Setting.definable_isPromise (S : Setting V R k B) : Definable1 V (IsPromise V R k B) := by
  have h1 := aleph1In_mem (M := V)
  have h2 := reals_mem (V := V)
  have h3 := S.definable_inside
  have h4 := S.filt_mem
  have h5 := S.seq_mem
  have h6 := definable_apply h5
  have h7 : ∀ x ∈ V, apply B x ∈ V := fun x hx ↦ apply_mem h5 hx
  unfold IsPromise Often In
  zfdef [h3, h6]
  exact h7

namespace Setting

variable (S : Setting V R k B)

include S

/-- **A promise has a bound.** Each ultrafilter which contains the set with number `β` is inside
many of the sets of the promise. -/
theorem exists_bound (hC : Close V R k B) (hfV : f ∈ V) (hf : IsPromise V R k B f) :
    ∃ β ∈ aleph1In V, ∀ ξ ∈ aleph1In V, In k ξ (apply B β) → Often V (Inside V R k ξ) f := by
  by_contra! hno
  have h1 := aleph1In_mem (M := V)
  have hP := reals_mem (V := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hin := S.definable_inside
  have hd := definable_often hin
  let H := ZFSet.sep (fun ξ ↦ ¬ Often V (Inside V R k ξ) f) (aleph1In V)
  have hH : H ∈ V := sep_mem_of_definable (by zfdef [hd]) h1
  obtain ⟨c, hc, hcH, hcc, β, hβ, h⟩ := hC H hH ZFSet.sep_subset fun β hβ ↦ by
    obtain ⟨ξ, hξ, h, h'⟩ := hno β hβ
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, h'⟩, h⟩
  obtain ⟨γ, hγ, hb⟩ := exists_countable_bound hc hcc
    (R := fun ξ γ ↦ ∀ α ∈ aleph1In V, ∀ W ∈ reals V, ZFSet.pair α W ∈ f → Inside V R k ξ W →
      γ ∉ α) (by zfdef [hin]) fun ξ hξ ↦ by
        have := (ZFSet.mem_sep.mp (hcH hξ)).2
        unfold Often at this
        push Not at this
        exact this
  obtain ⟨ζ, hζ, hγζ, hβζ⟩ := exists_max hγ hβ
  obtain ⟨α, hα, W, hW, hαW, -, hζα⟩ := hf.2 ζ hζ
  obtain ⟨η, hη, hηB, F, hF, hFk, hWF⟩ := hf.1 α hα W hW hαW
  obtain ⟨D, hD, hD1, hD2⟩ := S.between (co_mem hW) hF hWF
  have hαt := (ho.mem hα).isTransitive
  have hηβ : In k η (apply B β) := S.up hηB (S.seq_reals hβ)
    (S.seq_le hα (fun x hx ↦ hαt _ hζα (hβζ hx)) hβ)
  have hBr := S.seq_reals hβ
  refine h _ (inter_reals hF hBr) (S.infinite (S.inter hFk hηβ))
    (fun _ h ↦ (ZFSet.mem_inter.mp h).2) _ (co_mem hD) (fun ξ hξ ↦ ?_)
    (S.mono_right (co_mem hD) (inter_reals hF hBr) hF (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hD2)
  refine (S.ultra (ZFSet.sep_subset (hcH hξ)) hD).resolve_left fun hξD ↦ ?_
  obtain ⟨γ', hγ', hb'⟩ := hb ξ hξ
  refine hb' α hα W hW hαW ⟨D, hD, hξD, hD1⟩ (hαt _ hζα (hγζ ?_))
  exact hγ'

/-- **Good sets for a promise.** Below a good set there is a good set whose intersection with a set
of the sequence is almost contained in uncountably many of the sets of the promise. -/
theorem exists_shrink (hF : NoFree V R) (hδ : δ ∈ aleph1In V) (h0 : ∅ ∈ δ) (hfV : f ∈ V)
    (hβ : β ∈ δ) (hf : ∀ ξ ∈ aleph1In V, In k ξ (apply B β) → Often V (Inside V R k ξ) f)
    (hO : O ∈ reals V) (hOg : Good V R B δ O) :
    ∃ O' ∈ reals V, O' ⊆ O ∧ Good V R B δ O' ∧ ∃ α ∈ δ,
      Often V (fun W ↦ AlmostSubset (O' ∩ apply B α) W) f := by
  obtain ⟨K, hK, hKO, hm⟩ := hOg
  obtain ⟨p, hp, hpK, hpB⟩ := S.exists_point hδ h0 hK hm
  obtain ⟨C, hC, hCs, hCc, hCg, hcov⟩ := S.exists_family hF hδ h0 hp hpB hO ⟨K, hK, hpK, hKO⟩
  have h1 := aleph1In_mem (M := V)
  have hP := reals_mem (V := V)
  have hδV := trans h1 hδ
  have hin := S.definable_inside
  have hal := definable2_almostSubset (M := V)
  have hpV := trans h1 hp
  have hBm := S.seq_mem
  have hdB := definable_apply hBm
  have hBV : ∀ x ∈ V, apply B x ∈ V := fun x hx ↦ apply_mem hBm hx
  have hiV : ∀ a ∈ V, ∀ b ∈ V, a ∩ b ∈ V := fun a ha b hb ↦ inter_mem ha hb
  let H := ZFSet.sep (fun α ↦ ∃ W ∈ reals V, ZFSet.pair α W ∈ f ∧ Inside V R k p W) (aleph1In V)
  have hH : H ∈ V := sep_mem_of_definable (by zfdef [hin]) h1
  obtain ⟨i, hi, h⟩ := exists_unbounded_piece (I := ZFSet.prod C δ) (A := H)
    (R := fun i ξ ↦ ∃ O' ∈ C, ∃ α ∈ δ, i = ZFSet.pair O' α ∧ ∃ W ∈ reals V, ZFSet.pair ξ W ∈ f ∧
      AlmostSubset (O' ∩ apply B α) W) (prod_mem hC hδV)
    (isCountableIn_prod hC hδV hCc (isCountableIn_of_mem_aleph1In hδ)) hH
    (by zfdef [hal, definable_inter, hdB] <;> first | exact hBV | exact hiV) (fun γ hγ ↦ by
      obtain ⟨α, hα, W, hW, h, hi, h'⟩ := hf p hp (hpB β hβ) γ hγ
      exact ⟨α, ZFSet.mem_sep.mpr ⟨hα, W, hW, h, hi⟩, h'⟩) ZFSet.sep_subset fun ξ hξ ↦ by
      obtain ⟨-, W, hW, h, hi⟩ := ZFSet.mem_sep.mp hξ
      obtain ⟨O', hO', α, hα, hs⟩ := hcov W hW hi
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hO', hα⟩, O', hO', α, hα, rfl, W, hW, h, hs⟩
  obtain ⟨O', hO', α, hα, rfl⟩ := ZFSet.mem_prod.mp hi
  refine ⟨O', hCs hO', (hCg O' hO').2, (hCg O' hO').1, α, hα, fun γ hγ ↦ ?_⟩
  obtain ⟨ξ, hξ, ⟨O₁, -, α₁, -, he, W, hW, h, hs⟩, hγξ⟩ := h γ hγ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ξ, ZFSet.sep_subset hξ, W, hW, h, hs, hγξ⟩

end Setting

end TopologyByExample.Forcing.FarRelationRows
