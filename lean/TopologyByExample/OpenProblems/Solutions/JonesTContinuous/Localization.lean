/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Basic
public import TopologyByExample.Theorems.Composants

/-!
# A localization lemma for Jones's set function `T`

In a compact Hausdorff connected space `X` we prove (`jonesT_union_inter_subset`): if `U` is open,
`closure U` misses `B`, and the frontier of `U` misses `T(A ∪ B)`, then `T(A ∪ B) ∩ U ⊆ T(A)`.
So the part of `T(A ∪ B)` cut off by `U` does not depend on `B`. The proof glues a continuum
neighbourhood of a point of `U` missing `A` with finitely many continua covering the frontier
of `U` and missing `A ∪ B`; the glued closed set has finitely many components.

Consequences: every nonempty relatively clopen part of `T(A)` meets `A`
(`eq_empty_of_jonesT_eq_union`); `T({x})` is connected (`isConnected_jonesT_singleton`); and a
splitting criterion for `T(A ∪ B) = T(A) ∪ T(B)` (`jonesT_union_subset_of_separated`).

The connectedness of `T({x})` is used in the proof of Theorem 3.4 of J. Camargo and
C. Uzcátegui, *Continuity of the Jones' set function T*, Proc. Amer. Math. Soc. 145 (2017)
893–899 (arXiv:1511.07083, read). The localization lemma and the proofs in this file are our own
arguments; S. Macías's book *Topics on Continua* (2005), where facts of this kind are treated,
was not obtained. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.JonesTContinuous

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X] [ConnectedSpace X]

omit [ConnectedSpace X] in
/-- **Localization lemma.** If `U` is open, `closure U` misses `B` and `frontier U` misses
`T(A ∪ B)`, then `T(A ∪ B) ∩ U ⊆ T(A)`. -/
theorem jonesT_union_inter_subset {A B U : Set X} (hU : IsOpen U)
    (hB : Disjoint (closure U) B) (hFr : Disjoint (frontier U) (jonesT (A ∪ B))) :
    jonesT (A ∪ B) ∩ U ⊆ jonesT A := by
  classical
  rintro z ⟨hzT, hzU⟩
  by_contra hzA
  obtain ⟨W, hWc, hWn, hzW, hWA⟩ := notMem_jonesT.1 hzA
  have : Nonempty X := ⟨z⟩
  have hcov : ∀ w ∈ frontier U, ∃ K : Set X,
      IsCompact K ∧ IsConnected K ∧ w ∈ interior K ∧ Disjoint K (A ∪ B) :=
    fun w hw => notMem_jonesT.1 fun h => Set.disjoint_left.1 hFr hw h
  choose! K hKc hKn hwK hKd using hcov
  obtain ⟨t, htF, hFt⟩ := isClosed_frontier.isCompact.elim_nhds_subcover (fun w => interior (K w))
    fun w hw => isOpen_interior.mem_nhds (hwK w hw)
  set G : Set X := (W ∩ closure U) ∪ ⋃ w ∈ t, K w with hGdef
  have hGc : IsClosed G :=
    (hWc.isClosed.inter isClosed_closure).union
      (isClosed_biUnion_finset fun w hw => (hKc w (htF w hw)).isClosed)
  have hKG : ∀ w ∈ t, K w ⊆ G := fun w hw =>
    subset_union_of_subset_right (subset_biUnion_of_mem (u := fun w => K w) hw) _
  have hzG : z ∈ G := Or.inl ⟨interior_subset hzW, subset_closure hzU⟩
  -- every point of `G` lies in the component of `z` or of some `w ∈ t`
  have hrep : ∀ g ∈ G, g ∈ connectedComponentIn G z ∨
      ∃ w ∈ t, g ∈ connectedComponentIn G w := by
    intro g hg
    rcases hg with ⟨hgW, hgU⟩ | hg
    · by_cases hWU : W ⊆ closure U
      · left
        exact hWn.isPreconnected.subset_connectedComponentIn (interior_subset hzW)
          (fun x hx => Or.inl ⟨hx, hWU hx⟩) hgW
      · right
        have hne : (W ∩ (closure U)ᶜ).Nonempty := by
          rcases not_subset.1 hWU with ⟨x, hxW, hxU⟩
          exact ⟨x, hxW, hxU⟩
        have hg' : g ∈ W \ (closure U)ᶜ := ⟨hgW, fun h => h hgU⟩
        obtain ⟨v, hvL, hvcl⟩ := connectedComponentIn_diff_inter_closure_nonempty
          hWn.isPreconnected hWc isClosed_closure.isOpen_compl hne hg'
        have hvW : v ∈ W \ (closure U)ᶜ := connectedComponentIn_subset _ _ hvL
        have hvF : v ∈ frontier U := by
          rw [hU.frontier_eq]
          refine ⟨not_not.1 hvW.2, fun hvU => ?_⟩
          rw [closure_compl] at hvcl
          exact hvcl (interior_mono subset_closure (hU.interior_eq.symm ▸ hvU))
        obtain ⟨w, hwt, hvw⟩ := mem_iUnion₂.1 (hFt hvF)
        refine ⟨w, hwt, ?_⟩
        have hpre : IsPreconnected (connectedComponentIn (W \ (closure U)ᶜ) g ∪ K w) :=
          isPreconnected_connectedComponentIn.union v hvL (interior_subset hvw)
            (hKn w (htF w hwt)).isPreconnected
        have hsub : connectedComponentIn (W \ (closure U)ᶜ) g ∪ K w ⊆ G := by
          refine union_subset (fun x hx => ?_) (hKG w hwt)
          have hx' := connectedComponentIn_subset _ _ hx
          exact Or.inl ⟨hx'.1, not_not.1 hx'.2⟩
        exact hpre.subset_connectedComponentIn
          (Or.inr (interior_subset (hwK w (htF w hwt)))) hsub
          (Or.inl (mem_connectedComponentIn hg'))
    · right
      obtain ⟨w, hwt, hgw⟩ := mem_iUnion₂.1 hg
      exact ⟨w, hwt, (hKn w (htF w hwt)).isPreconnected.subset_connectedComponentIn
        (interior_subset (hwK w (htF w hwt))) (hKG w hwt) hgw⟩
  set Wz := connectedComponentIn G z with hWz
  -- the components of points of `t` that miss `Wz`
  set R : Set X := ⋃ w ∈ t.filter (fun w => Disjoint (connectedComponentIn G w) Wz),
    connectedComponentIn G w
  have hRc : IsClosed R :=
    isClosed_biUnion_finset fun w _ => isClosed_connectedComponentIn_of_isClosed hGc w
  have hzR : z ∉ R := by
    intro hz
    obtain ⟨w, hw, hzw⟩ := mem_iUnion₂.1 hz
    exact Set.disjoint_left.1 (Finset.mem_filter.1 hw).2 hzw (mem_connectedComponentIn hzG)
  have hO : (interior W ∩ U) \ R ⊆ Wz := by
    rintro x ⟨⟨hxW, hxU⟩, hxR⟩
    have hxG : x ∈ G := Or.inl ⟨interior_subset hxW, subset_closure hxU⟩
    rcases hrep x hxG with hx | ⟨w, hwt, hxw⟩
    · exact hx
    · by_cases hdis : Disjoint (connectedComponentIn G w) Wz
      · exact absurd (mem_iUnion₂.2 ⟨w, Finset.mem_filter.2 ⟨hwt, hdis⟩, hxw⟩) hxR
      · obtain ⟨y, hyw, hyz⟩ := not_disjoint_iff.1 hdis
        have e1 : connectedComponentIn G w = connectedComponentIn G y :=
          connectedComponentIn_eq hyw
        have e2 : connectedComponentIn G z = connectedComponentIn G y :=
          connectedComponentIn_eq hyz
        change x ∈ connectedComponentIn G z
        rw [e2, ← e1]
        exact hxw
  have hzint : z ∈ interior Wz :=
    interior_mono hO ((isOpen_interior.inter hU).sdiff hRc |>.interior_eq.symm ▸ ⟨⟨hzW, hzU⟩, hzR⟩)
  have hWzA : Disjoint Wz (A ∪ B) := by
    refine Set.disjoint_left.2 fun x hx hxAB => ?_
    rcases connectedComponentIn_subset G z hx with ⟨hxW, hxU⟩ | hx'
    · rcases hxAB with hxA | hxB
      · exact Set.disjoint_left.1 hWA hxW hxA
      · exact Set.disjoint_left.1 hB hxU hxB
    · obtain ⟨w, hwt, hxw⟩ := mem_iUnion₂.1 hx'
      exact Set.disjoint_left.1 (hKd w (htF w hwt)) hxw hxAB
  obtain ⟨y, hyW, hyAB⟩ := hzT Wz (isClosed_connectedComponentIn_of_isClosed hGc z).isCompact
    (isConnected_connectedComponentIn_iff.2 hzG) hzint
  exact Set.disjoint_left.1 hWzA hyW hyAB

/-- Every relatively clopen part of `T(A)` missing `A` is empty. -/
theorem eq_empty_of_jonesT_eq_union {A P Q : Set X} (hP : IsClosed P) (hQ : IsClosed Q)
    (hPQ : Disjoint P Q) (hcov : jonesT A = P ∪ Q) (hQA : Disjoint Q A) : Q = ∅ := by
  obtain ⟨U, V, hU, hV, hQU, hPV, hUV⟩ := normal_separation hQ hP hPQ.symm
  have hAP : A ⊆ P := fun a ha => by
    have : a ∈ P ∪ Q := hcov ▸ subset_jonesT A ha
    exact this.resolve_right fun haQ => Set.disjoint_left.1 hQA haQ ha
  have hclU : Disjoint (closure U) V := (hUV.symm.closure_right hV).symm
  have hsub := jonesT_union_inter_subset (A := ∅) (B := A) hU
    (hclU.mono_right (hAP.trans hPV)) (by
      rw [empty_union, hcov]
      refine Set.disjoint_left.2 fun x hxF hx => ?_
      rcases hx with hxP | hxQ
      · exact Set.disjoint_left.1 hclU (frontier_subset_closure hxF) (hPV hxP)
      · rw [hU.frontier_eq] at hxF
        exact hxF.2 (hQU hxQ))
  rw [empty_union, jonesT_empty] at hsub
  refine eq_empty_of_subset_empty fun q hq => hsub ⟨?_, hQU hq⟩
  rw [hcov]
  exact Or.inr hq

/-- `T({x})` is connected. -/
theorem isConnected_jonesT_singleton (x : X) : IsConnected (jonesT ({x} : Set X)) := by
  refine ⟨⟨x, subset_jonesT _ rfl⟩, ?_⟩
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  intro u v hu hv hcov hdis
  set s := jonesT ({x} : Set X)
  have hs : IsClosed s := isClosed_jonesT _
  have hxs : x ∈ s := subset_jonesT _ rfl
  have key : ∀ u v : Set X, IsClosed u → IsClosed v → s ⊆ u ∪ v → s ∩ (u ∩ v) = ∅ → x ∈ u →
      s ⊆ u := by
    intro u v hu hv hcov hdis hxu
    have hQ : s ∩ v = ∅ := by
      refine eq_empty_of_jonesT_eq_union (A := {x}) (hs.inter hu) (hs.inter hv) ?_ ?_ ?_
      · refine Set.disjoint_left.2 fun y hyu hyv => ?_
        have : y ∈ s ∩ (u ∩ v) := ⟨hyu.1, hyu.2, hyv.2⟩
        rwa [hdis] at this
      · ext y
        constructor
        · intro hy
          rcases hcov hy with h | h
          exacts [Or.inl ⟨hy, h⟩, Or.inr ⟨hy, h⟩]
        · rintro (h | h)
          exacts [h.1, h.1]
      · refine Set.disjoint_left.2 fun y hy hyx => ?_
        rw [mem_singleton_iff.1 hyx] at hy
        have : x ∈ s ∩ (u ∩ v) := ⟨hxs, hxu, hy.2⟩
        rwa [hdis] at this
    intro y hy
    rcases hcov hy with h | h
    · exact h
    · have : y ∈ s ∩ v := ⟨hy, h⟩
      rw [hQ] at this
      exact absurd this (notMem_empty y)
  rcases hcov hxs with hxu | hxv
  · exact Or.inl (key u v hu hv hcov hdis hxu)
  · refine Or.inr (key v u hv hu (by rwa [union_comm]) (by rwa [inter_comm v u]) hxv)

omit [ConnectedSpace X] in
/-- **Splitting criterion.** If `T(A ∪ B) ⊆ U ∪ V` for open `U, V` with disjoint closures,
`B` misses `closure U` and `A` misses `closure V`, then `T(A ∪ B) ⊆ T(A) ∪ T(B)`. -/
theorem jonesT_union_subset_of_separated {A B U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : Disjoint (closure U) (closure V)) (hBU : Disjoint B (closure U))
    (hAV : Disjoint A (closure V)) (hT : jonesT (A ∪ B) ⊆ U ∪ V) :
    jonesT (A ∪ B) ⊆ jonesT A ∪ jonesT B := by
  have hfr : ∀ {U V : Set X}, IsOpen U → Disjoint (closure U) (closure V) →
      jonesT (A ∪ B) ⊆ U ∪ V → Disjoint (frontier U) (jonesT (A ∪ B)) := by
    intro U V hU hUV hT
    refine Set.disjoint_left.2 fun x hxF hxT => ?_
    rcases hT hxT with hxU | hxV
    · rw [hU.frontier_eq] at hxF
      exact hxF.2 hxU
    · exact Set.disjoint_left.1 hUV (frontier_subset_closure hxF) (subset_closure hxV)
  have h1 := jonesT_union_inter_subset hU hBU.symm (hfr hU hUV hT)
  have hT' : jonesT (A ∪ B) ⊆ V ∪ U := by rw [union_comm V]; exact hT
  have h2 := jonesT_union_inter_subset (A := B) (B := A) hV hAV.symm
    (by rw [union_comm]; exact hfr hV hUV.symm hT')
  rw [union_comm B A] at h2
  intro x hx
  rcases hT hx with hxU | hxV
  exacts [Or.inl (h1 ⟨hx, hxU⟩), Or.inr (h2 ⟨hx, hxV⟩)]

end TopologyByExample.OpenProblems.Solutions.JonesTContinuous
