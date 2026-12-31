/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Poset
public import TopologyByExample.Forcing.Sorted.Orders
import TopologyByExample.Forcing.HechlerSouslin.Colour
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# The poset of finite colourings is sorted

Let `D` be a tree order on `X` with countably many predecessors of each element and without
uncountable chains, and let `X` have size `ℵ₁`. We number the pairs of an element and a colour by
countable ordinals. The sort of a finite colouring `p` at `u` consists of the pairs in `p` with
numbers less than `u` and of the size of `p`.

Let `p₀, …, pₙ` and `q` have the same sort at `v₀ < … < vₙ < u`, where `n` is the size of `q`, and
suppose that no `pᵢ` is compatible with `q`. Then some element `aᵢ` of `pᵢ` is comparable with an
element `bᵢ` of `q` of the same colour. The number of `aᵢ` is at least `vᵢ` and less than `u`, that
of `bᵢ` is at least `u`, so `aᵢ` is below `bᵢ`. There are `i < j` with `bᵢ = bⱼ`. The elements `aᵢ`
and `aⱼ` are different predecessors of `bᵢ`, so they are comparable. Hence `pᵢ` and `pⱼ` are not
compatible.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Sorted

open TransitiveModel CccPrecaliber IndependentSplitting CoherentTree

variable {N : Set ZFSet.{u}} [TransitiveModel N] {X D O Y P i e p q : ZFSet.{u}}

/-- The members of `p` with numbers less than `u` are those of `r`. -/
private def Part (i u p r : ZFSet.{u}) : Prop :=
  ∀ a ∈ p, a ∈ r ↔ ∃ ξ ∈ u, ZFSet.pair a ξ ∈ i

/-- The sort of a colouring. -/
private def SortOf (N : Set ZFSet.{u}) (P i e u p ξ : ZFSet.{u}) : Prop :=
  ∃ r ∈ P, r ⊆ p ∧ Part i u p r ∧ ∃ k ∈ (ZFSet.omega : ZFSet.{u}),
    ZFSet.pair (ZFSet.pair r k) ξ ∈ e ∧ ∃ f ∈ N, IsBijection k p f

/-- The numbers of the members of `p` are less than `β`. -/
private def Below (i p β : ZFSet.{u}) : Prop := ∀ a ∈ p, ∃ ξ ∈ β, ZFSet.pair a ξ ∈ i

private theorem definable_below (hi : i ∈ N) : Definable2 N (Below i) := by
  unfold Below
  tvdef

private theorem definable_sort (hP : P ∈ N) (hi : i ∈ N) (he : e ∈ N) :
    Definable3 N (SortOf N P i e) := by
  have hb : Definable3 N IsBijection := (Delta0Pred.isBijection trans nonempty 0 1 2).toDefinable
  unfold SortOf Part
  tvdef [hb]

/-- **The poset of finite colourings of a thin tree order is sorted.** -/
theorem exists_isSorted_colourPoset (hX : X ∈ N) (hD : D ∈ N) (T : ThinOrder N X D)
    (hXi : HasInjectionIn N X (aleph1In N)) : ∃ C Cl Bd,
      IsSorted N (colourPoset N X D hX hD).P (colourPoset N X D hX hD).le C Cl Bd := by
  have hO1 := aleph1In_mem (M := N)
  have hw := omega_mem (M := N)
  have hws := omega_subset_alephNatIn (M := N) 1
  let Q := colourPoset N X D hX hD
  let P := colourConditions N X D
  let Y := ZFSet.prod X ZFSet.omega
  let O := colourOrder X D
  have hY : Y ∈ N := prod_mem hX hw
  have hP : P ∈ N := colourConditions_mem hX hD
  have hO : O ∈ N := colourOrder_mem hX hD
  have T' : ThinOrder N Y O := thinOrder_colourOrder T hX hD
  have hm {p : ZFSet.{u}} (hp : p ∈ P) := (mem_colourConditions hX).mp hp
  have hsq : HasInjectionIn N (ZFSet.prod (aleph1In N) (aleph1In N)) (aleph1In N) :=
    hasInjectionIn_card_prod_self hO1 isCardinalIn_aleph1In hws
  obtain ⟨i, hi, hif, hii⟩ : HasInjectionIn N Y (aleph1In N) :=
    hasInjectionIn_trans hY (prod_mem hO1 hO1) hO1 (hasInjectionIn_prod_map hX hw hO1 hO1 hXi
      (hasInjectionIn_of_subset hw hws)) hsq
  obtain ⟨e, he, hef, hei⟩ : HasInjectionIn N (ZFSet.prod P ZFSet.omega) (aleph1In N) :=
    hasInjectionIn_trans (prod_mem hP hw) (prod_mem hO1 hO1) hO1 (hasInjectionIn_prod_map hP hw
      hO1 hO1 (hasInjectionIn_colourPoset (hX := hX) (hD := hD) hXi)
        (hasInjectionIn_of_subset hw hws)) hsq
  have hia {a : ZFSet.{u}} (ha : a ∈ Y) : ZFSet.pair a (apply i a) ∈ i :=
    pair_apply_mem (isFunction_of_isFunc hif) ((dom_eq_of_isFunc hif).symm ▸ ha)
  have hi1 {a : ZFSet.{u}} (ha : a ∈ Y) : apply i a ∈ aleph1In N := apply_mem_codomain hif ha
  have hiu {a ξ : ZFSet.{u}} (h : ZFSet.pair a ξ ∈ i) : apply i a = ξ :=
    apply_eq_of_mem (isFunction_of_isFunc hif) h
  have hea {z : ZFSet.{u}} (hz : z ∈ ZFSet.prod P ZFSet.omega) : ZFSet.pair z (apply e z) ∈ e :=
    pair_apply_mem (isFunction_of_isFunc hef) ((dom_eq_of_isFunc hef).symm ▸ hz)
  have hBd := definable_below hi
  -- the elements with small numbers
  have hsmall {η : ZFSet.{u}} (hη : η ∈ aleph1In N) :
      ZFSet.sep (fun a ↦ ∃ ξ ∈ η, ZFSet.pair a ξ ∈ i) Y ∈ N ∧
        IsCountableIn N (ZFSet.sep (fun a ↦ ∃ ξ ∈ η, ZFSet.pair a ξ ∈ i) Y) := by
    have hηN := trans hO1 hη
    have h : ZFSet.sep (fun a ↦ ∃ ξ ∈ η, ZFSet.pair a ξ ∈ i) Y ∈ N :=
      sep_mem_of_definable (by tvdef) hY
    refine ⟨h, SouslinPair.countable_of_relation h hηN (isCountableIn_of_mem_aleph1In hη)
      (R := fun a ξ ↦ ZFSet.pair a ξ ∈ i) (by tvdef) (fun a ha ↦ (ZFSet.mem_sep.mp ha).2)
        fun a ha b hb ξ hξ h₁ h₂ ↦ hii a (ZFSet.mem_sep.mp ha).1 b (ZFSet.mem_sep.mp hb).1 ξ
          (mem_aleph1_trans hξ hη) h₁ h₂⟩
  obtain ⟨C₁, hC₁, hCc₁, hCm₁⟩ := exists_club_closed (M := N) (R := fun η β ↦
    ∀ z ∈ ZFSet.prod P ZFSet.omega, (∃ r ∈ P, ∃ k ∈ (ZFSet.omega : ZFSet.{u}),
      z = ZFSet.pair r k ∧ Below i r η) → ∃ ξ ∈ β, ZFSet.pair z ξ ∈ e) (by
        have hPw := prod_mem hP hw
        tvdef [hBd]) fun η hη ↦ by
      have hηN := trans hO1 hη
      obtain ⟨hs, hsc⟩ := hsmall hη
      have hPη : ZFSet.sep (fun r ↦ Below i r η) P ∈ N := sep_mem_of_definable (by tvdef [hBd]) hP
      have hPc : IsCountableIn N (ZFSet.sep (fun r ↦ Below i r η) P) :=
        isCountableIn_of_subset hPη (finSubsetsIn_mem hs) (fun r hr ↦ by
          obtain ⟨hr, hb⟩ := ZFSet.mem_sep.mp hr
          obtain ⟨h₁, h₂, h₃, -⟩ := hm hr
          exact (mem_finSubsetsIn hs).mpr ⟨h₁, fun a ha ↦ ZFSet.mem_sep.mpr ⟨h₂ ha, hb a ha⟩, h₃⟩)
            (isCountableIn_finSubsetsIn hs hsc)
      obtain ⟨β, hβ, h⟩ := Forcing.exists_countable_bound (M := N) (prod_mem hPη hw)
        (isCountableIn_prod hPη hw hPc isCountableIn_omega)
          (R := fun z ξ ↦ ZFSet.pair z ξ ∈ e) (by tvdef) fun z hz ↦ by
            obtain ⟨r, hr, k, hk, rfl⟩ := ZFSet.mem_prod.mp hz
            have hz := ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hr).1, hk⟩
            exact ⟨_, apply_mem_codomain hef hz, hea hz⟩
      refine ⟨β, hβ, ?_⟩
      rintro z - ⟨r, hr, k, hk, rfl, hb⟩
      exact h _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hr, hb⟩, hk⟩)
  obtain ⟨C₂, hC₂, hCc₂, hCm₂⟩ := exists_club_closed (M := N) (R := fun η β ↦
    ∀ a ∈ Y, ZFSet.pair a η ∈ i → ∀ b ∈ Y, ZFSet.pair b a ∈ O → ∃ ξ ∈ β, ZFSet.pair b ξ ∈ i)
      (by tvdef) fun η hη ↦ by
    by_cases h : ∃ a ∈ Y, ZFSet.pair a η ∈ i
    · obtain ⟨a, ha, haη⟩ := h
      have haN := trans hY ha
      obtain ⟨β, hβ, h⟩ := Forcing.exists_countable_bound (M := N)
        (sep_mem_of_definable (P := fun b ↦ ZFSet.pair b a ∈ O) (by tvdef) hY) (T'.preds a ha)
          (R := fun b ξ ↦ ZFSet.pair b ξ ∈ i) (by tvdef) fun b hb ↦
            ⟨_, hi1 (ZFSet.mem_sep.mp hb).1, hia (ZFSet.mem_sep.mp hb).1⟩
      refine ⟨β, hβ, fun a' ha' h' b hb hba ↦ ?_⟩
      obtain rfl := hii a' ha' a ha η hη h' haη
      exact h b (ZFSet.mem_sep.mpr ⟨hb, hba⟩)
    · exact ⟨∅, zero_mem_aleph1, fun a ha h' ↦ (h ⟨a, ha, h'⟩).elim⟩
  refine ⟨C₁ ∩ C₂, SortOf N P i e, Below i, inter_mem hC₁ hC₂,
    isClubIn_inter hC₁ hC₂ hCc₁ hCc₂, definable_sort hP hi he, hBd, fun u hu p hp ↦ ?_,
      fun p hp ↦ exists_countable_bound (M := N) (hm hp).1
        (isCountableIn_of_isFiniteIn (hm hp).1 (hm hp).2.2.1)
        (R := fun a ξ ↦ ZFSet.pair a ξ ∈ i) (by tvdef) (fun a ha ↦
          ⟨_, hi1 ((hm hp).2.1 ha), hia ((hm hp).2.1 ha)⟩), fun A hA hAP h ↦ ?_, fun ξ hξ ↦ ?_⟩
  -- each colouring has a sort
  · have hu₁ := (ZFSet.mem_inter.mp hu).1
    have huO := hCc₁.1 hu₁
    have huN := trans hO1 huO
    obtain ⟨h0, hcl⟩ := hCm₁ u hu₁
    obtain ⟨hpN, hpY, ⟨n, f, hf, hfb⟩, hpD⟩ := hm hp
    have hrN : ZFSet.sep (fun a ↦ ∃ ξ ∈ u, ZFSet.pair a ξ ∈ i) p ∈ N :=
      sep_mem_of_definable (by tvdef) hpN
    have hrf : IsFiniteIn N (ZFSet.sep (fun a ↦ ∃ ξ ∈ u, ZFSet.pair a ξ ∈ i) p) :=
      isFiniteIn_of_finite hrN ((IsFiniteIn.finite (M := N) ⟨n, f, hf, hfb⟩).subset
        fun a ha ↦ (ZFSet.mem_sep.mp ha).1)
    have hr : ZFSet.sep (fun a ↦ ∃ ξ ∈ u, ZFSet.pair a ξ ∈ i) p ∈ P :=
      (mem_colourConditions hX).mpr ⟨hrN, fun a ha ↦ hpY (ZFSet.mem_sep.mp ha).1, hrf,
        fun a ha b hb ↦ hpD a (ZFSet.mem_sep.mp ha).1 b (ZFSet.mem_sep.mp hb).1⟩
    -- a bound for the numbers which is less than `u`
    obtain ⟨η, hη, hb⟩ : ∃ η ∈ u,
        Below i (ZFSet.sep (fun a ↦ ∃ ξ ∈ u, ZFSet.pair a ξ ∈ i) p) η := by
      obtain ⟨η, hη, hs⟩ := exists_bound_of_finite (M := N)
        (K := ZFSet.sep (fun ξ ↦ ∃ a ∈ p, ZFSet.pair a ξ ∈ i) u) (by
          refine finite_of_relation (IsFiniteIn.finite (M := N) ⟨n, f, hf, hfb⟩)
            (fun a ξ ↦ ZFSet.pair a ξ ∈ i) (fun a _ y z h₁ h₂ ↦ hiu h₁ ▸ hiu h₂) fun ξ hξ ↦ ?_
          obtain ⟨-, a, ha, h⟩ := ZFSet.mem_sep.mp hξ
          exact ⟨a, ha, h⟩) ZFSet.sep_subset huO h0 fun γ hγ ↦
            let ⟨β, h₁, h₂, _⟩ := hcl γ hγ; ⟨β, h₁, h₂⟩
      refine ⟨η, hη, fun a ha ↦ ?_⟩
      obtain ⟨ha, ξ, hξ, h⟩ := ZFSet.mem_sep.mp ha
      exact ⟨ξ, hs (ZFSet.mem_sep.mpr ⟨hξ, a, ha, h⟩), h⟩
    have hk := zfNat_mem_omega.{u} n
    obtain ⟨β, hβ, -, β', hβ', h⟩ := hcl η hη
    obtain ⟨ξ, hξ, h⟩ := h _ (ZFSet.pair_mem_prod.mpr ⟨hr, hk⟩) ⟨_, hr, _, hk, rfl, hb⟩
    exact ⟨ξ, mem_aleph1In_trans huO hξ (mem_aleph1In_trans huO hβ' hβ), _, hr, ZFSet.sep_subset,
      fun a ha ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨ha, h⟩⟩, _, hk, h,
        f, hf, hfb⟩
  -- the countable chain condition
  · exact T.thinIn (hX := hX) (hD := hD) (fun _ h ↦ h) A hA hAP h
  -- the chains
  by_cases hk : ∃ r ∈ P, ∃ n : ℕ, ZFSet.pair (ZFSet.pair r (zfNat.{u} n)) ξ ∈ e
  swap
  · refine ⟨1, fun v p u q _ h _ _ _ ↦ (hk ?_).elim⟩
    obtain ⟨-, ⟨r, hr, -, -, k, hk, h, -⟩, -⟩ := h 0 one_pos
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨r, hr, n, h⟩
  obtain ⟨r, hr, n, hrn⟩ := hk
  have hpart {u p : ZFSet.{u}} (h : SortOf N P i e u p ξ) : r ⊆ p ∧ Part i u p r ∧
      ∃ f ∈ N, IsBijection (zfNat n) p f := by
    obtain ⟨r', hr', hs, hpr, k, hk, h, hf⟩ := h
    have h' := hei _ (ZFSet.pair_mem_prod.mpr ⟨hr', hk⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨hr, zfNat_mem_omega n⟩) ξ hξ h hrn
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact ⟨hs, hpr, hf⟩
  refine ⟨n + 1, fun v p u q hc hv hu hq hqs ↦ ?_⟩
  by_contra! hno
  have hu₂ := (ZFSet.mem_inter.mp hu).2
  have huO := hCc₂.1 hu₂
  obtain ⟨-, hcl⟩ := hCm₂ u hu₂
  obtain ⟨hrq, hqr, g, hg, hgb⟩ := hpart hqs
  obtain ⟨hqN, hqY, hqf, hqD⟩ := hm hq
  -- a comparable pair for each member of the chain
  have key (j : ℕ) (hj : j < n + 1) : ∃ a ∈ p j, ∃ b ∈ q, a ∉ r ∧ ZFSet.pair a b ∈ O := by
    have hpj : p j ∈ P := hc.mem j hj
    obtain ⟨hvO, hs, hvu, β, hβ, hb⟩ := hv j hj
    obtain ⟨hrp, hpr, -⟩ := hpart hs
    obtain ⟨hpN, hpY, -, hpD⟩ := hm hpj
    have h : ¬ ∀ a ∈ p j, ∀ b ∈ q, ZFSet.pair a b ∉ O ∧ ZFSet.pair b a ∉ O := fun h ↦
      hno j hj ((HechlerSouslin.compat_iff (hX := hX) (hD := hD) hpj hq).mpr
        fun b hb a ha ↦ h a ha b hb)
    push Not at h
    obtain ⟨a, ha, b, hb', h⟩ := h
    have har : a ∉ r := fun h' ↦ by
      by_cases h₁ : ZFSet.pair a b ∈ O
      · exact hqD a (hrq h') b hb' h₁
      · exact hqD b hb' a (hrq h') (h h₁)
    have hbr : b ∉ r := fun h' ↦ by
      by_cases h₁ : ZFSet.pair a b ∈ O
      · exact hpD a ha b (hrp h') h₁
      · exact hpD b (hrp h') a ha (h h₁)
    refine ⟨a, ha, b, hb', har, by_contra fun h₁ ↦ hbr ((hqr b hb').mpr ?_)⟩
    obtain ⟨ξ', hξ', haξ⟩ := hb a ha
    obtain ⟨γ, hγ, -, γ', hγ', h₂⟩ := hcl ξ' (mem_aleph1In_trans huO hξ' hβ)
    obtain ⟨ζ, hζ, h₃⟩ := h₂ a (hpY ha) haξ b (hqY hb') (h h₁)
    exact ⟨ζ, mem_aleph1In_trans huO hζ (mem_aleph1In_trans huO hγ' hγ), h₃⟩
  choose! a ha b hb har hab using key
  -- two of these pairs have the same second member
  have hnum (j : ℕ) (hj : j < n + 1) : ∃ k < n, ZFSet.pair (zfNat.{u} k) (b j) ∈ g := by
    obtain ⟨z, hz, h⟩ := hgb.2.2 (b j) (hb j hj)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hz)
    exact ⟨k, zfNat_mem_iff.mp hz, h⟩
  choose! c hcn hcg using hnum
  obtain ⟨j, hj, k, hk, hjk, hck⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to
    (s := Finset.range (n + 1)) (t := Finset.range n) (f := c) (by simp) fun j hj ↦ by
      simpa using hcn j (by simpa using hj)
  have hcase (j k : ℕ) (hjk : j < k) (hk : k < n + 1) (hck : c j = c k) : False := by
    have hj := hjk.trans hk
    have hbb : b j = b k := (apply_eq_of_mem (isFunction_of_isFunc hgb.1.1) (hcg j hj)).symm.trans
      (hck ▸ apply_eq_of_mem (isFunction_of_isFunc hgb.1.1) (hcg k hk))
    have hn := (HechlerSouslin.compat_iff (hX := hX) (hD := hD) (hc.mem j hj)
      (hc.mem k hk)).mp (hc.meet j k hjk hk) _ (ha k hk) _ (ha j hj)
    rcases T'.tree _ _ _ (hab j hj) (hbb ▸ hab k hk) with h | h | h
    · obtain ⟨β, hβ, hb'⟩ := hc.bound j k hjk hk
      obtain ⟨hvO, hs, -⟩ := hv k hk
      obtain ⟨ζ, hζ, h'⟩ := hb' _ (ha j hj)
      exact har k hk (((hpart hs).2.1 _ (ha k hk)).mpr ⟨ζ, mem_aleph1In_trans hvO hζ hβ, h ▸ h'⟩)
    · exact hn.1 h
    · exact hn.2 h
  rw [Finset.mem_range] at hj hk
  rcases lt_or_gt_of_ne hjk with h | h
  · exact hcase j k h hk hck
  · exact hcase k j h hj hck.symm

end TopologyByExample.Forcing.Sorted
