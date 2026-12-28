/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.CompactPoints.Setting
public import TopologyByExample.Forcing.FarRelationRows.Promise
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.SouslinFree.Catch

/-!
# Promises for a sequence of closed sets of points

A promise is an uncountable family of pairs `(α, W)` such that some point inside `W` belongs to the
set with number `α` of the decreasing sequence. We suppose that every set of points which meets
each set of the sequence has a countable subset whose closure contains some set of the sequence.
Then each promise `f` has a bound `β` such that each point of the set with number `β` is inside `W`
for uncountably many `(α, W)` in `f`. With the countable families of good sets we find a good set
`O` and a number `α` such that, for uncountably many `(α', W)` in `f`, all points of the set with
number `α` which contain `O` contain `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I : ZFSet.{u}}
variable {A C F O W W' X δ ξ α β f g p : ZFSet.{u}}

/-- A promise: an uncountable family of pairs `(α, W)` such that some point inside `W` belongs to
the set with number `α` of the sequence. -/
@[expose] def IsPromise (V : Set ZFSet.{u}) [TransitiveModel V] (R k I f : ZFSet.{u}) : Prop :=
  (∀ α ∈ aleph1In V, ∀ W ∈ realsIn V, ZFSet.pair α W ∈ f →
    ∃ ξ ∈ aleph1In V, At I ξ α ∧ Inside V R k ξ W) ∧ Often V (fun _ ↦ True) f

/-- Every set of points which meets each set of the sequence has a countable subset whose closure
contains some set of the sequence. -/
@[expose] def Close (V : Set ZFSet.{u}) [TransitiveModel V] (R k I : ZFSet.{u}) : Prop :=
  ∀ H ∈ V, H ⊆ aleph1In V → (∀ β ∈ aleph1In V, ∃ ξ ∈ H, At I ξ β) →
    ∃ c ∈ V, c ⊆ H ∧ IsCountableIn V c ∧ ∃ β ∈ aleph1In V, ∀ ξ ∈ aleph1In V, At I ξ β →
      ∀ A ∈ realsIn V, (∀ η ∈ c, In k η A) → ∀ a ∈ realsIn V, In k ξ a → ¬ Far R A a

/-- For each countable `δ` some set is far from a set belonging to all points of some set of the
sequence, while its complement is far from a set which meets the first `δ` sets. -/
@[expose] def Supplied (V : Set ZFSet.{u}) [TransitiveModel V] (R k I : ZFSet.{u}) : Prop :=
  ∀ δ ∈ aleph1In V, ∃ W ∈ realsIn V, Good V R k I δ W ∧ ∃ b ∈ realsIn V, Far R W b ∧
    ∃ γ ∈ aleph1In V, Within V k I γ b

/-- Each point is inside a set far from a set which belongs to all points of some set of the
sequence. -/
@[expose] def Pointed (V : Set ZFSet.{u}) [TransitiveModel V] (R k I : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ aleph1In V, ∃ W ∈ realsIn V, Inside V R k ξ W ∧ ∃ b ∈ realsIn V, Far R W b ∧
    ∃ γ ∈ aleph1In V, Within V k I γ b

theorem IsPromise.mono (hf : IsPromise V R k I f) (hs : g ⊆ f) (hg : Often V (fun _ ↦ True) g) :
    IsPromise V R k I g := ⟨fun α hα W hW h ↦ hf.1 α hα W hW (hs h), hg⟩

namespace PointSetting

variable (S : PointSetting V R k I)

include S

/-- If each point is far from some set of the sequence, then the good sets needed for lower bounds
exist. -/
theorem supplied (hP : Pointed V R k I) : Supplied V R k I := fun δ hδ ↦ by
  obtain ⟨ξ, hξ, hξδ⟩ := S.exists_at hδ
  obtain ⟨W, hW, hi, h⟩ := hP ξ hξ
  exact ⟨W, hW, good_of_inside hξ hi fun α hα ↦ S.at_anti hα hξδ, h⟩

theorem definable_isPromise : Definable1 V (IsPromise V R k I) := by
  have h1 := aleph1In_mem (M := V)
  have h2 := realsIn_mem (V := V)
  have h3 := S.definable_inside
  have h5 := S.seq_mem
  unfold IsPromise Often At
  zfdef [h3]

/-- **A promise has a bound.** Each point of the set with number `β` is inside many of the sets of
the promise. -/
theorem exists_bound (hC : Close V R k I) (hfV : f ∈ V) (hf : IsPromise V R k I f) :
    ∃ β ∈ aleph1In V, ∀ ξ ∈ aleph1In V, At I ξ β → Often V (Inside V R k ξ) f := by
  by_contra! hno
  have h1 := aleph1In_mem (M := V)
  have hP := realsIn_mem (V := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hin := S.definable_inside
  have hd := definable_often hin
  let H := ZFSet.sep (fun ξ ↦ ¬ Often V (Inside V R k ξ) f) (aleph1In V)
  have hH : H ∈ V := sep_mem_of_definable (by zfdef [hd]) h1
  obtain ⟨c, hc, hcH, hcc, β, hβ, h⟩ := hC H hH ZFSet.sep_subset fun β hβ ↦ by
    obtain ⟨ξ, hξ, h, h'⟩ := hno β hβ
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, h'⟩, h⟩
  obtain ⟨γ, hγ, hb⟩ := exists_countable_bound hc hcc
    (R := fun ξ γ ↦ ∀ α ∈ aleph1In V, ∀ W ∈ realsIn V, ZFSet.pair α W ∈ f → Inside V R k ξ W →
      γ ∉ α) (by zfdef [hin]) fun ξ hξ ↦ by
        have := (ZFSet.mem_sep.mp (hcH hξ)).2
        unfold Often at this
        push Not at this
        exact this
  obtain ⟨ζ, hζ, hγζ, hβζ⟩ := exists_aleph1In_upper hγ hβ
  obtain ⟨α, hα, W, hW, hαW, -, hζα⟩ := hf.2 ζ hζ
  obtain ⟨η, hη, hηα, F, hF, hFk, hWF⟩ := hf.1 α hα W hW hαW
  obtain ⟨D, hD, hD1, hD2⟩ := S.between (co_mem hW) hF hWF
  have hαt := (ho.mem hα).isTransitive
  have hηβ := S.at_le (fun x hx ↦ hαt _ hζα (hβζ hx)) hβ hηα
  refine h η hη hηβ _ (co_mem hD) (fun ξ hξ ↦ ?_) F hF hFk hD2
  refine (S.ultra (ZFSet.sep_subset (hcH hξ)) hD).resolve_left fun hξD ↦ ?_
  obtain ⟨γ', hγ', hb'⟩ := hb ξ hξ
  exact hb' α hα W hW hαW ⟨D, hD, hξD, hD1⟩ (hαt _ hζα (hγζ hγ'))

/-- **Good sets for a promise.** Below a good set there is a good set `O'` such that, for some
`α < δ` and for uncountably many of the sets of the promise, all points of the set with number `α`
which contain `O'` contain the set of the promise. -/
theorem exists_shrink (hF : NoFree V R) (hδ : δ ∈ aleph1In V) (h0 : ∅ ∈ δ) (hfV : f ∈ V)
    (hβ : β ∈ δ) (hf : ∀ ξ ∈ aleph1In V, At I ξ β → Often V (Inside V R k ξ) f)
    (hO : O ∈ realsIn V) (hOg : Good V R k I δ O) :
    ∃ O' ∈ realsIn V, O' ⊆ O ∧ Good V R k I δ O' ∧ ∃ α ∈ δ, Often V (Below V k I O' α) f := by
  obtain ⟨p, hp, hpO, hpB⟩ := S.exists_point hδ h0 hO hOg
  obtain ⟨C, hC, hCs, hCc, hCg, hcov⟩ := S.exists_family hF hδ h0 hp hpB hO hpO
  have h1 := aleph1In_mem (M := V)
  have hP := realsIn_mem (V := V)
  have hδV := trans h1 hδ
  have hin := S.definable_inside
  have hpV := trans h1 hp
  have hI := S.seq_mem
  have hk := S.filt_mem
  let H := ZFSet.sep (fun α ↦ ∃ W ∈ realsIn V, ZFSet.pair α W ∈ f ∧ Inside V R k p W) (aleph1In V)
  have hH : H ∈ V := sep_mem_of_definable (by zfdef [hin]) h1
  obtain ⟨i, hi, h⟩ := exists_unbounded_piece (I := ZFSet.prod C δ) (A := H)
    (R := fun i ξ ↦ ∃ O' ∈ C, ∃ α ∈ δ, i = ZFSet.pair O' α ∧ ∃ W ∈ realsIn V, ZFSet.pair ξ W ∈ f ∧
      Below V k I O' α W) (prod_mem hC hδV)
    (isCountableIn_prod hC hδV hCc (isCountableIn_of_mem_aleph1In hδ)) hH
    (by unfold Below At In; zfdef) (fun γ hγ ↦ by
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

end PointSetting

end TopologyByExample.Forcing.CompactPoints
