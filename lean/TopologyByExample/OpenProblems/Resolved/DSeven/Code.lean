/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DSeven.Blocks

/-!
# Coding large families in the remainder

Use one layer of the exhaustion for each initial segment of a subset of the
singular cardinal. Distinct subsets have different codes on every sufficiently
late layer. The resulting marked points have disjoint neighbourhoods when
the families in the layers do, and are discrete in general.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.DSeven

open Set Filter Topology Cardinal Function

variable {X : Type} [TopologicalSpace X] [T35Space X] [SigmaCompactSpace X]
  {κ : Cardinal.{0}} {c : Prop} {K : CompactExhaustion X} {R : Set X}

theorem coded (s : Scale κ) (h : Spacious c K R κ) :
    ∃ p : Pack c (Rem X) (Set κ.ord.ToType), ∀ A, p.x A ∈ ext R := by
  let P (n : ℕ) (W : Set X) := ∃ p : Pack c X (s.Alphabet n), ∀ a, p.U a ⊆ R ∩ W
  obtain ⟨W, hw, he, hb, hd⟩ := select_layers (K := K) (P := P)
    fun n m => bounded s h (s.alphabet_lt n) m
  choose p hp using hw
  let U (A : Set κ.ord.ToType) := ⋃ n, (p n).U (s.encode A n)
  have ho (A) : IsOpen (U A) := isOpen_iUnion fun _ => (p _).op _
  let x (A : Set κ.ord.ToType) (n : ℕ) := (p n).x (s.encode A n)
  have hx (A n) : x A n ∈ (p n).U (s.encode A n) := (p n).mem _
  have hW (A n) : x A n ∈ W n := (hp n _ (hx A n)).2
  choose q hq hq' using fun A => escape_limit K (x := x A) (fun n => he n (hW A n))
  refine ⟨⟨q, fun A => ext (U A), fun _ => ext_open _, fun A =>
    hq A _ (ho A) (fun n => mem_iUnion.mpr ⟨n, hx A n⟩), ?_, ?_⟩, ?_⟩
  · intro A B hne
    apply hq' A
    filter_upwards [s.differ hne] with n hn
    intro hmem
    obtain ⟨m, hm⟩ := mem_iUnion.mp hmem
    by_cases heq : n = m
    · subst m
      exact (p n).sep _ _ hn hm
    exact disjoint_left.mp (hd heq) (hW A n) (hp m _ hm).2
  · intro hc A B hne
    obtain ⟨m, hm⟩ := eventually_atTop.mp (s.differ hne)
    choose k hk using hb
    let t := (Finset.range m).sup k
    refine disjoint_left.mpr fun z ha hb' => ?_
    have hz : z ∈ ext (U A ∩ U B) := by
      rw [ext_inter]
      exact ⟨ha, hb'⟩
    obtain ⟨y, ⟨hy, hy'⟩, hn⟩ := escapes_of_ext K ⟨z, hz⟩ t
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy'
    have hwi := (hp i _ hi).2
    have hwj := (hp j _ hj).2
    have hij : i = j := by_contra fun hne => disjoint_left.mp (hd hne) hwi hwj
    subst j
    rcases lt_or_ge i m with hlt | hge
    · exact hn (K.subset (Finset.le_sup (f := k) (Finset.mem_range.mpr hlt)) (hk i hwi))
    · exact disjoint_left.mp ((p i).disj hc (hm i hge)) hi hj
  · intro A
    refine ext_mono (U := U A) ?_ (hq A _ (ho A) (fun n => mem_iUnion.mpr ⟨n, hx A n⟩))
    intro z hz
    obtain ⟨n, hn⟩ := mem_iUnion.mp hz
    exact (hp n _ hn).1

theorem lt_cellular (s : Scale κ) (h : Spacious True K R κ) :
    κ < topCellularity (Rem X) := by
  obtain ⟨p, -⟩ := coded s h
  exact Scale.many.trans_le p.cellularity

theorem lt_spread (s : Scale κ) (h : Spacious c K R κ) :
    κ < topSpread (Rem X) := by
  obtain ⟨p, -⟩ := coded s h
  exact Scale.many.trans_le p.spread

theorem lt_size (s : Scale κ) (h : Spacious c K R κ) :
    κ < #(ext R) := by
  obtain ⟨p, hp⟩ := coded s h
  exact Scale.many.trans_le (mk_le_of_injective
    (show Injective (fun A => (⟨p.x A, hp A⟩ : ext R)) from
      fun _ _ he => p.inj (congrArg Subtype.val he)))

omit [SigmaCompactSpace X] in
theorem large_open (s : Scale κ) (hκ : ℵ₀ < κ) (K : CompactExhaustion X)
    (ho : IsOpen R) (hr : ∀ m, κ ≤ #↥(R \ K m)) : Spacious False K R κ :=
  fun _ ha m => discrete s hκ (ho.sdiff (K.isCompact m).isClosed) (hr m) ha

end TopologyByExample.OpenProblems.Resolved.DSeven
