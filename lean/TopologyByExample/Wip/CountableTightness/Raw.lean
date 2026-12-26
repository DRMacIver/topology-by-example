/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Uniform
public import TopologyByExample.Forcing.CountableTightness.Relevant
import TopologyByExample.Forcing.FarRelationRows.Setting

/-!
# The spaces before the closed sequences are chosen

`Raw` collects the conditions of `Relevant` which speak of the spaces only. Each space has an open
cover without countable subcover.

The spaces with indices in `I` are compact for one ultrafilter `P` on the natural numbers: each
sequence of points has a limit along `P`. We show that sequences on an infinite set `N` of natural
numbers then converge along the image of `P` under a function to `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit PartitionTight
open IndependentSplitting (IsUltrafilterIn)
open FarRelationRows (defTerm_apply)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X Y U A : ZFSet.{u}}
variable {I J P c e i s x y z β γ : ZFSet.{u}}

/-- In the space with index `i` each sequence has a limit along `P`. -/
def LimitsAt (V : Set ZFSet.{u}) [TransitiveModel V] (U P i : ZFSet.{u}) : Prop :=
  ∀ s ∈ V, ZFSet.IsFunc ZFSet.omega (aleph1In V) s → ∃ x ∈ aleph1In V, ∀ γ ∈ aleph1In V,
    At U i γ x → ZFSet.sep (fun k ↦ At U i γ (apply s k)) ZFSet.omega ∈ P

/-- In the space with index `i` each sequence on an infinite set has a convergent subsequence. -/
def SequentialAt (V : Set ZFSet.{u}) [TransitiveModel V] (U i : ZFSet.{u}) : Prop :=
  ∀ N ∈ V, IsInfiniteSubOmega N → ∀ s ∈ V, ZFSet.IsFunc N (aleph1In V) s →
    ∃ N' ∈ V, N' ⊆ N ∧ IsInfiniteSubOmega N' ∧ ∃ x ∈ aleph1In V, ConvAt V U i N' s x

/-- **One ultrafilter suffices.** If the spaces with indices in `I` are compact for the ultrafilter
`P`, and the others are sequentially compact, then sequences converge as required in `Relevant`. -/
theorem Converge.of_ultrafilter (hP : IsUltrafilterIn V P)
    (h1 : ∀ i ∈ X, i ∉ I → SequentialAt V U i) (h2 : ∀ i ∈ X, i ∈ I → LimitsAt V U P i) :
    Converge V X U I where
  subseq := h1
  filter N hN hNi := by
    have hω := omega_mem (M := V)
    have hO := aleph1In_mem (M := V)
    obtain ⟨e, he, hef, hes⟩ := exists_selector_of_definable hω hN (P := fun k m ↦ k ∈ m)
      (by zfdef) fun k hk ↦ hNi.2 k hk
    have hpre {b} (hb : b ∈ V) : ZFSet.sep (fun k ↦ apply e k ∈ b) ZFSet.omega ∈ V := by
      refine sep_mem_of_definable ?_ hω
      exact .mem' (defTerm_apply he (.var 0)) (.const hb)
    refine ⟨{b | b ⊆ N ∧ ZFSet.sep (fun k ↦ apply e k ∈ b) ZFSet.omega ∈ P}, fun b hb ↦ ?_,
      fun b hb c hc ↦ ?_, fun n hn ↦ ?_, fun i hi hiI s hs hsf ↦ ?_⟩
    · obtain ⟨m, -, -, hm⟩ := hP.often _ hb.2 _ ZFSet.omega_zero
      exact ⟨hb.1, _, (ZFSet.mem_sep.mp hm).2⟩
    · refine ⟨fun x hx ↦ hb.1 (ZFSet.mem_inter.mp hx).1, ?_⟩
      convert hP.inter _ hb.2 _ hc.2 using 1
      ext k
      simp only [ZFSet.mem_sep, ZFSet.mem_inter]
      tauto
    · refine ⟨ZFSet.sep_subset, ?_⟩
      have hnV := trans hω hn
      have hbV : ZFSet.sep (fun k ↦ n ∈ k) N ∈ V := sep_mem_of_definable (by zfdef) hN
      refine (hP.ultra _ (hpre hbV) ZFSet.sep_subset).resolve_right fun h ↦ ?_
      obtain ⟨m, hmω, hm, h⟩ := hP.often _ h n hn
      replace h := (ZFSet.mem_sdiff.mp h).2
      refine h (ZFSet.mem_sep.mpr ⟨hmω, ZFSet.mem_sep.mpr ⟨apply_mem_codomain hef hmω, ?_⟩⟩)
      have hmN := hNi.1 (apply_mem_codomain hef hmω)
      exact (isOrdinal_omega.mem hmN).isTransitive.mem_trans hm (hes _ hmω)
    · obtain ⟨c, hc, hcf, hcs⟩ := exists_selector_of_definable hω hO
        (P := fun k x ↦ x = apply s (apply e k))
        (.eq' (.var 1) (defTerm_apply hs (defTerm_apply he (.var 0)))) fun k hk ↦
          ⟨_, apply_mem_codomain hsf (apply_mem_codomain hef hk), rfl⟩
      obtain ⟨x, hx, h⟩ := h2 i hi hiI c hc hcf
      refine ⟨x, hx, fun γ hγ hxγ ↦ ⟨ZFSet.sep_subset, ?_⟩⟩
      convert h γ hγ hxγ using 1
      ext k
      simp only [ZFSet.mem_sep]
      refine and_congr_right fun hk ↦ ?_
      rw [hcs k hk, and_iff_right (apply_mem_codomain hef hk)]

/-- The conditions on the spaces, without closed sequences. -/
structure Raw (V : Set ZFSet.{u}) [TransitiveModel V] (X U I : ZFSet.{u}) : Prop
    extends Converge V X U I where
  index_mem : X ∈ V
  open_mem : U ∈ V
  /-- The basic open sets cover the space. -/
  cover : ∀ i ∈ X, ∀ x ∈ aleph1In V, ∃ γ ∈ aleph1In V, At U i γ x
  /-- The basic open sets form a base. -/
  inter : ∀ i ∈ X, ∀ x ∈ aleph1In V, ∀ γ ∈ aleph1In V, ∀ β ∈ aleph1In V, At U i γ x → At U i β x →
    ∃ η ∈ aleph1In V, At U i η x ∧ ∀ y ∈ aleph1In V, At U i η y → At U i γ y ∧ At U i β y
  /-- Points are closed. -/
  separate : ∀ i ∈ X, ∀ x ∈ aleph1In V, ∀ y ∈ aleph1In V, x ≠ y →
    ∃ γ ∈ aleph1In V, At U i γ x ∧ ¬ At U i γ y
  /-- Different indices belong to different spaces. -/
  ext : ∀ i ∈ X, ∀ j ∈ X, (∀ γ ∈ aleph1In V, ∀ x ∈ aleph1In V, At U i γ x ↔ At U j γ x) → i = j
  /-- The spaces are regular. -/
  regular : ∀ i ∈ X, ∀ x ∈ aleph1In V, ∀ γ ∈ aleph1In V, At U i γ x →
    ∃ β ∈ aleph1In V, At U i β x ∧ ∀ y ∈ aleph1In V, ¬ At U i γ y →
      ∃ η ∈ aleph1In V, At U i η y ∧ ∀ w ∈ aleph1In V, At U i η w → ¬ At U i β w
  /-- The spaces are hereditarily separable. -/
  separable : ∀ i ∈ X, ∀ L ∈ V, L ⊆ aleph1In V → ∃ D ∈ ctbl V (aleph1In V), D ⊆ L ∧
    ∀ x ∈ L, ∀ γ ∈ aleph1In V, At U i γ x → ∃ y ∈ D, At U i γ y
  /-- A single function serves for all basic open sets. -/
  bounded : ∀ i ∈ X, ∀ D ∈ V, D ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega (aleph1In V)) →
    IsCountableIn V D → (∀ k ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∀ j ∈ m, ∀ x ∈ aleph1In V,
      ZFSet.pair k (ZFSet.pair m x) ∈ D → ZFSet.pair k (ZFSet.pair j x) ∈ D) →
    ∃ r ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega r ∧ ∀ γ ∈ aleph1In V, ∃ n ∈ ZFSet.omega,
      ∀ k ∈ ZFSet.omega, n ∈ k → (∃ j ∈ ZFSet.omega, ∀ x ∈ aleph1In V,
        ZFSet.pair k (ZFSet.pair j x) ∈ D → At U i γ x) →
          ∀ x ∈ aleph1In V, ZFSet.pair k (ZFSet.pair (apply r k) x) ∈ D → At U i γ x
  /-- Some open cover has no countable subcover. -/
  uncovered : ∀ i ∈ X, ∃ J ∈ V, J ⊆ aleph1In V ∧ (∀ x ∈ aleph1In V, ∃ γ ∈ J, At U i γ x) ∧
    ∀ c ∈ ctbl V (aleph1In V), c ⊆ J → ∃ x ∈ aleph1In V, ∀ γ ∈ c, ¬ At U i γ x

/-- The conditions pass to subfamilies. -/
theorem Raw.mono (R : Raw V X U I) (hY : Y ∈ V) (h : Y ⊆ X) : Raw V Y U I where
  subseq i hi := R.subseq i (h hi)
  filter N hN hNi :=
    let ⟨F, h1, h2, h3, h4⟩ := R.filter N hN hNi
    ⟨F, h1, h2, h3, fun i hi ↦ h4 i (h hi)⟩
  index_mem := hY
  open_mem := R.open_mem
  cover i hi := R.cover i (h hi)
  inter i hi := R.inter i (h hi)
  separate i hi := R.separate i (h hi)
  ext i hi j hj := R.ext i (h hi) j (h hj)
  regular i hi := R.regular i (h hi)
  separable i hi := R.separable i (h hi)
  bounded i hi := R.bounded i (h hi)
  uncovered i hi := R.uncovered i (h hi)

end TopologyByExample.Forcing.SpacePromise
