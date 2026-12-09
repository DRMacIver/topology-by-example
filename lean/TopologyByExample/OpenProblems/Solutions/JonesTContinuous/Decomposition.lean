/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Localization

/-!
# Continuity of Jones's set function `T`: the decomposition into blocks

Let `X` be a compact Hausdorff connected space for which Jones's set function `T` is continuous on
the Vietoris hyperspace `2^X`. We prove:

* `JonesTCont.inter_interior_nonempty`: if `x ∈ T(C)` for a nonempty closed `C`, then `C` meets
  the interior of every compact connected set `W` with `x` in its interior;
* `JonesTCont.jonesT_jonesT`: `T` is idempotent on closed sets;
* `JonesTCont.exists_jonesT_singleton_minimal`: every `T({x})` contains a point `x₀` with
  `T({z}) = T({x₀})` for all `z ∈ T({x₀})` (a Zorn argument);
* `JonesTCont.jonesT_singleton_eq`: the sets `T({x})` partition `X`, that is `T({z}) = T({x})`
  whenever `z ∈ T({x})`; hence the relation `y ∈ T({x})` is symmetric
  (`JonesTCont.mem_jonesT_singleton_comm`) and distinct blocks are disjoint
  (`JonesTCont.disjoint_jonesT_singleton`);
* `JonesTCont.eq_univ_of_interior_nonempty`: a block with nonempty interior is all of `X`;
* `JonesTCont.interior_jonesT_singleton_eq_empty`: if `X` is the union of two proper
  subcontinua, every block has empty interior.

References: J. Camargo and C. Uzcátegui, *Continuity of the Jones' set function T*, Proc. Amer.
Math. Soc. 145 (2017) 893–899 (arXiv:1511.07083), read in full. The partition theorem (their
Theorem 3.4) and the empty-interior theorem (their Theorem 3.12) follow the paper, rewritten with
open sets instead of sequences and for compact Hausdorff rather than metric spaces; the case of
a disconnected set of minimal blocks in Theorem 3.4 is shortened, and the case `T({p}) = X` of
Theorem 3.12 (where the paper cites S. Macías, *Topics on Continua*, 2005, Theorem 3.1.34) is
done by a direct argument. Idempotence (cited in the paper from the same book, Theorem 3.2.8) and
the existence of a minimal block (cited from S. Macías, Colloq. Math. 109 (2007) 163–170,
Theorem 3.7) are proved here by our own arguments; those two sources were not obtained. Not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.JonesTContinuous

variable {X : Type*} [TopologicalSpace X]

/-- The family `x ↦ {x}` as a map into `2^X`. -/
def vsing [T1Space X] (x : X) : VietorisHyperspace X :=
  ⟨{x}, isClosed_singleton, singleton_nonempty x⟩

/-- The underlying set of `vsing x`. -/
theorem vsing_val [T1Space X] (x : X) : (vsing x).val = {x} := rfl

/-- `x ↦ {x}` is continuous into `2^X`. -/
theorem continuous_vsing [T1Space X] : Continuous (vsing (X := X)) := by
  refine continuous_vietoris_iff.2 ⟨fun U hU => ?_, fun U hU => ?_⟩
  · convert hU using 1
    ext x
    simp [vsing]
  · convert hU using 1
    ext x
    simp [vsing]

namespace JonesTCont

variable [T2Space X]

/-- The set of `x` with `T({x}) ⊆ U` is open, for open `U`. -/
theorem isOpen_singleton_subset (h : JonesTCont X) {U : Set X} (hU : IsOpen U) :
    IsOpen {x : X | jonesT ({x} : Set X) ⊆ U} :=
  h.isOpen_subset continuous_vsing hU

/-- The set of `x` with `T({x})` meeting `V` is open, for open `V`. -/
theorem isOpen_singleton_inter (h : JonesTCont X) {V : Set X} (hV : IsOpen V) :
    IsOpen {x : X | (jonesT ({x} : Set X) ∩ V).Nonempty} :=
  h.isOpen_inter continuous_vsing hV

/-- If `x ∈ T(C)` for a nonempty closed set `C` and `W` is a compact connected set with `x` in
its interior, then `C` meets the interior of `W`. -/
theorem inter_interior_nonempty (h : JonesTCont X) {C : Set X} (hC : IsClosed C)
    (hne : C.Nonempty) {x : X} (hx : x ∈ jonesT C) {W : Set X} (hWc : IsCompact W)
    (hWn : IsConnected W) (hxW : x ∈ interior W) : (C ∩ interior W).Nonempty := by
  by_contra hCW
  rw [not_nonempty_iff_eq_empty, ← disjoint_iff_inter_eq_empty] at hCW
  have hCcl : C ⊆ closure Wᶜ := by
    rw [closure_compl]
    exact fun c hc hcW => Set.disjoint_left.1 hCW hc hcW
  obtain ⟨F, hFf, hFW, hFne, hFT⟩ := exists_finite_mem (h.isOpen_inter_vietoris isOpen_interior)
    (A := ⟨C, hC, hne⟩) ⟨x, hx, hxW⟩ hCcl
  obtain ⟨y, hyT, hyW⟩ := hFT
  obtain ⟨w, hwW, hwF⟩ := hyT W hWc hWn hyW
  exact hFW hwF hwW

variable [CompactSpace X] [ConnectedSpace X]

/-- **Idempotence.** `T(T(A)) = T(A)` for closed `A`. -/
theorem jonesT_jonesT (h : JonesTCont X) {A : Set X} (hA : IsClosed A) :
    jonesT (jonesT A) = jonesT A := by
  refine Subset.antisymm (fun x hx K hKc hKn hxK => ?_) (subset_jonesT _)
  rcases A.eq_empty_or_nonempty with rfl | hAne
  · rw [jonesT_empty, jonesT_empty] at hx
    exact absurd hx (notMem_empty x)
  obtain ⟨y, hyT, hyK⟩ := h.inter_interior_nonempty (isClosed_jonesT A)
    (hAne.mono (subset_jonesT A)) hx hKc hKn hxK
  exact hyT K hKc hKn hyK

/-- `T(A)` is saturated: if `y ∈ T(A)` for closed `A`, then `T({y}) ⊆ T(A)`. -/
theorem jonesT_singleton_subset (h : JonesTCont X) {A : Set X} (hA : IsClosed A) {y : X}
    (hy : y ∈ jonesT A) : jonesT ({y} : Set X) ⊆ jonesT A := by
  rw [← h.jonesT_jonesT hA]
  exact jonesT_mono (singleton_subset_iff.2 hy)

/-- Every `T({x})` contains a point `x₀` whose block `T({x₀})` is minimal: `T({z}) = T({x₀})`
for every `z ∈ T({x₀})`. -/
theorem exists_jonesT_singleton_minimal (h : JonesTCont X) (x : X) :
    ∃ x₀ ∈ jonesT ({x} : Set X), ∀ z ∈ jonesT ({x₀} : Set X),
      jonesT ({z} : Set X) = jonesT {x₀} := by
  set S : Set (Set X) := {s | ∃ z ∈ jonesT ({x} : Set X), s = jonesT ({z} : Set X)}
  have hxS : jonesT ({x} : Set X) ∈ S := ⟨x, subset_jonesT _ rfl, rfl⟩
  obtain ⟨m, -, hmin⟩ := zorn_superset_nonempty S (fun c hcS hc hcne => by
    have : Nonempty c := hcne.to_subtype
    have hI : (⋂₀ c).Nonempty := by
      refine IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
        (fun a ha b hb => ?_) (fun s hs => ?_) (fun s hs => ?_) (fun s hs => ?_)
      · rcases hc.total ha hb with hab | hab
        exacts [⟨a, ha, subset_rfl, hab⟩, ⟨b, hb, hab, subset_rfl⟩]
      · obtain ⟨z, -, rfl⟩ := hcS hs
        exact ⟨z, subset_jonesT _ rfl⟩
      · obtain ⟨z, -, rfl⟩ := hcS hs
        exact (isClosed_jonesT _).isCompact
      · obtain ⟨z, -, rfl⟩ := hcS hs
        exact isClosed_jonesT _
    obtain ⟨w, hw⟩ := hI
    obtain ⟨s₀, hs₀⟩ := hcne
    obtain ⟨z₀, hz₀, rfl⟩ := hcS hs₀
    refine ⟨jonesT {w}, ⟨w, h.jonesT_singleton_subset isClosed_singleton hz₀ (hw _ hs₀), rfl⟩,
      fun s hs => ?_⟩
    obtain ⟨z, -, rfl⟩ := hcS hs
    exact h.jonesT_singleton_subset isClosed_singleton (hw _ hs)) _ hxS
  obtain ⟨x₀, hx₀, rfl⟩ := hmin.prop
  refine ⟨x₀, hx₀, fun z hz => ?_⟩
  have hsub := h.jonesT_singleton_subset isClosed_singleton hz
  exact hmin.eq_of_subset
    ⟨z, h.jonesT_singleton_subset isClosed_singleton hx₀ hz, rfl⟩ hsub

/-- The set of points whose block is minimal, in the sense of
`exists_jonesT_singleton_minimal`. -/
def minimalBlocks (X : Type*) [TopologicalSpace X] : Set X :=
  {x | ∀ z ∈ jonesT ({x} : Set X), jonesT ({z} : Set X) = jonesT ({x} : Set X)}

omit [T2Space X] [CompactSpace X] [ConnectedSpace X] in
/-- The block of a point of `minimalBlocks X` lies in `minimalBlocks X`. -/
theorem jonesT_singleton_subset_minimalBlocks {x : X} (hx : x ∈ minimalBlocks X) :
    jonesT ({x} : Set X) ⊆ minimalBlocks X := by
  intro y hy z hz
  rw [hx y hy] at hz ⊢
  exact hx z hz

/-- Every block meets `minimalBlocks X`. -/
theorem jonesT_singleton_inter_minimalBlocks (h : JonesTCont X) (y : X) :
    (jonesT ({y} : Set X) ∩ minimalBlocks X).Nonempty := by
  obtain ⟨x₀, hx₀, hmin⟩ := h.exists_jonesT_singleton_minimal y
  exact ⟨x₀, hx₀, hmin⟩

/-- `minimalBlocks X` is closed. -/
theorem isClosed_minimalBlocks (h : JonesTCont X) : IsClosed (minimalBlocks X) := by
  refine closure_subset_iff_isClosed.1 fun x hx z hz => ?_
  by_contra hne
  have hzx := h.jonesT_singleton_subset isClosed_singleton hz
  obtain ⟨y, hyx, hyz⟩ : ∃ y ∈ jonesT ({x} : Set X), y ∉ jonesT ({z} : Set X) := by
    by_contra hall
    push Not at hall
    exact hne (Subset.antisymm hzx hall)
  obtain ⟨V, O, hV, hO, hyV, hzO, hVO⟩ := normal_separation isClosed_singleton (isClosed_jonesT _)
    (disjoint_singleton_left.2 hyz)
  set Nz := {z' : X | jonesT ({z'} : Set X) ⊆ O}
  have hNz : IsOpen Nz := h.isOpen_singleton_subset hO
  have hN : IsOpen ({x' : X | (jonesT ({x'} : Set X) ∩ Nz).Nonempty} ∩
      {x' : X | (jonesT ({x'} : Set X) ∩ V).Nonempty}) :=
    (h.isOpen_singleton_inter hNz).inter (h.isOpen_singleton_inter hV)
  obtain ⟨x', ⟨⟨z', hz'x', hz'N⟩, ⟨v, hvx', hvV⟩⟩, hx'M⟩ :=
    mem_closure_iff.1 hx _ hN ⟨⟨z, hz, hzO⟩, ⟨y, hyx, hyV (mem_singleton y)⟩⟩
  have hv : v ∈ jonesT ({z'} : Set X) := by rw [hx'M z' hz'x']; exact hvx'
  exact Set.disjoint_left.1 hVO hvV (hz'N hv)

/-- If `minimalBlocks X = N ∪ N'` with `N`, `N'` disjoint and closed, then the set of points whose
block misses `N` is closed. -/
theorem isClosed_setOf_disjoint (h : JonesTCont X) {N N' : Set X} (hN : IsClosed N)
    (hN' : IsClosed N') (hM : minimalBlocks X = N ∪ N') (hNN' : Disjoint N N') :
    IsClosed {x : X | Disjoint (jonesT ({x} : Set X)) N} := by
  obtain ⟨U, U', hU, hU', hNU, hNU', hUU'⟩ := normal_separation hN hN' hNN'
  have hblock : ∀ n ∈ N, jonesT ({n} : Set X) ⊆ U := by
    intro n hn
    have hnM : n ∈ minimalBlocks X := hM ▸ Or.inl hn
    refine (isConnected_jonesT_singleton n).isPreconnected.subset_left_of_subset_union hU hU'
      hUU' ?_ ⟨n, subset_jonesT _ rfl, hNU hn⟩
    refine (jonesT_singleton_subset_minimalBlocks hnM).trans ?_
    rw [hM]
    exact union_subset_union hNU hNU'
  refine closure_subset_iff_isClosed.1 fun x hx => ?_
  change Disjoint _ _
  rw [Set.disjoint_left]
  intro m hmx hmN
  set V := {z : X | jonesT ({z} : Set X) ⊆ U}
  have hV : IsOpen V := h.isOpen_singleton_subset hU
  obtain ⟨x', ⟨z, hzx', hzV⟩, hx'⟩ :=
    mem_closure_iff.1 hx _ (h.isOpen_singleton_inter hV) ⟨m, hmx, hblock m hmN⟩
  obtain ⟨m', hm'z, hm'M⟩ := h.jonesT_singleton_inter_minimalBlocks z
  have hm'N : m' ∈ N := by
    rw [hM] at hm'M
    exact hm'M.resolve_right fun hm'N' => Set.disjoint_left.1 hUU' (hzV hm'z) (hNU' hm'N')
  exact Set.disjoint_left.1 hx'
    (h.jonesT_singleton_subset isClosed_singleton hzx' hm'z) hm'N

/-- `minimalBlocks X` is preconnected. -/
theorem isPreconnected_minimalBlocks (h : JonesTCont X) : IsPreconnected (minimalBlocks X) := by
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  intro u v hu hv hcov hdis
  by_contra hne
  push Not at hne
  obtain ⟨⟨a, haM, hau⟩, ⟨b, hbM, hbv⟩⟩ : (minimalBlocks X \ u).Nonempty ∧
      (minimalBlocks X \ v).Nonempty := ⟨not_subset.1 hne.1, not_subset.1 hne.2⟩
  have hav : a ∈ v := (hcov haM).resolve_left hau
  have hbu : b ∈ u := (hcov hbM).resolve_right hbv
  set N := minimalBlocks X ∩ u
  set N' := minimalBlocks X ∩ v
  have hM : minimalBlocks X = N ∪ N' := by
    ext y
    constructor
    · intro hy
      rcases hcov hy with h1 | h1
      exacts [Or.inl ⟨hy, h1⟩, Or.inr ⟨hy, h1⟩]
    · rintro (h1 | h1)
      exacts [h1.1, h1.1]
  have hNN' : Disjoint N N' := by
    refine Set.disjoint_left.2 fun y hy hy' => ?_
    have : y ∈ minimalBlocks X ∩ (u ∩ v) := ⟨hy.1, hy.2, hy'.2⟩
    rw [hdis] at this
    exact this
  have hMc := h.isClosed_minimalBlocks
  set R := {x : X | Disjoint (jonesT ({x} : Set X)) N}
  have hRcl : IsClosed R := h.isClosed_setOf_disjoint (hMc.inter hu) (hMc.inter hv) hM hNN'
  have hRo : IsOpen R := by
    convert h.isOpen_singleton_subset (hMc.inter hu).isOpen_compl using 1
    ext x
    exact subset_compl_iff_disjoint_right.symm
  -- `a ∈ N'`, whose block lies in `N'`, is in `R`; `b ∈ N` is not
  have haR : a ∈ R := by
    have hsub := jonesT_singleton_subset_minimalBlocks haM
    refine Set.disjoint_left.2 fun y hy hyN => ?_
    have hpre := (isConnected_jonesT_singleton a).isPreconnected
    have hy' : y ∈ N := hyN
    have hsplit : jonesT ({a} : Set X) ⊆ v := by
      have hcov' : jonesT ({a} : Set X) ⊆ u ∪ v := hsub.trans hcov
      have hdis' : jonesT ({a} : Set X) ∩ (u ∩ v) = ∅ :=
        eq_empty_of_subset_empty fun w ⟨hw, hwuv⟩ => by
          have : w ∈ minimalBlocks X ∩ (u ∩ v) := ⟨hsub hw, hwuv⟩
          rwa [hdis] at this
      rcases isPreconnected_iff_subset_of_disjoint_closed.1 hpre u v hu hv hcov' hdis' with
        h1 | h1
      · exact absurd (h1 (subset_jonesT _ rfl)) fun hau' => by
          have : a ∈ minimalBlocks X ∩ (u ∩ v) := ⟨haM, hau', hav⟩
          rw [hdis] at this
          exact this
      · exact h1
    have : y ∈ minimalBlocks X ∩ (u ∩ v) := ⟨hy'.1, hy'.2, hsplit hy⟩
    rw [hdis] at this
    exact this
  have hbR : b ∉ R := fun hb =>
    Set.disjoint_left.1 hb (subset_jonesT _ (mem_singleton b)) ⟨hbM, hbu⟩
  rcases isClopen_iff.1 ⟨hRcl, hRo⟩ with hR | hR
  · rw [hR] at haR
    exact haR
  · exact hbR (hR ▸ mem_univ b)

/-- Every point lies in `minimalBlocks X`. -/
theorem minimalBlocks_eq_univ (h : JonesTCont X) : minimalBlocks X = univ := by
  refine eq_univ_of_forall fun y => ?_
  by_contra hy
  obtain ⟨x₀, hx₀y, hx₀M⟩ := h.jonesT_singleton_inter_minimalBlocks y
  obtain ⟨U, V, hU, hV, hMU, hyV, hUV⟩ := normal_separation h.isClosed_minimalBlocks
    isClosed_singleton (disjoint_singleton_right.2 hy)
  set W' := {z : X | jonesT ({z} : Set X) ⊆ U}
  have hW' : IsOpen W' := h.isOpen_singleton_subset hU
  set S := minimalBlocks X ∪ ⋃ z ∈ W', jonesT ({z} : Set X)
  have hSpre : IsPreconnected S := by
    refine isPreconnected_of_forall x₀ fun w hw => ?_
    rcases hw with hwM | hw
    · exact ⟨minimalBlocks X, subset_union_left, hx₀M, hwM, h.isPreconnected_minimalBlocks⟩
    · obtain ⟨z, hzW, hwz⟩ := mem_iUnion₂.1 hw
      obtain ⟨m, hmz, hmM⟩ := h.jonesT_singleton_inter_minimalBlocks z
      refine ⟨minimalBlocks X ∪ jonesT {z},
        union_subset_union_right _ (subset_biUnion_of_mem (u := fun z => jonesT {z}) hzW),
        Or.inl hx₀M, Or.inr hwz, ?_⟩
      exact h.isPreconnected_minimalBlocks.union m hmM hmz
        (isConnected_jonesT_singleton z).isPreconnected
  have hSU : S ⊆ U := union_subset hMU (iUnion₂_subset fun z hz => hz)
  set K := closure S
  have hyK : y ∉ K := fun hyK =>
    Set.disjoint_left.1 (hUV.closure_left hV) (closure_mono hSU hyK) (hyV (mem_singleton y))
  have hW'S : W' ⊆ S := fun z hz =>
    Or.inr (mem_iUnion₂.2 ⟨z, hz, subset_jonesT _ (mem_singleton z)⟩)
  have hx₀K : x₀ ∈ interior K :=
    interior_mono (hW'S.trans subset_closure)
      (hW'.interior_eq.symm ▸ (jonesT_singleton_subset_minimalBlocks hx₀M).trans hMU)
  obtain ⟨k, hkK, hky⟩ := hx₀y K isClosed_closure.isCompact
    ⟨⟨x₀, interior_subset hx₀K⟩, hSpre.closure⟩ hx₀K
  rw [mem_singleton_iff.1 hky] at hkK
  exact hyK hkK

/-- **Partition.** If `z ∈ T({x})` then `T({z}) = T({x})`. -/
theorem jonesT_singleton_eq (h : JonesTCont X) {x z : X} (hz : z ∈ jonesT ({x} : Set X)) :
    jonesT ({z} : Set X) = jonesT {x} := by
  have hx : x ∈ minimalBlocks X := h.minimalBlocks_eq_univ ▸ mem_univ x
  exact hx z hz

/-- **Symmetry.** `y ∈ T({x})` iff `x ∈ T({y})`. -/
theorem mem_jonesT_singleton_comm (h : JonesTCont X) {x y : X} :
    y ∈ jonesT ({x} : Set X) ↔ x ∈ jonesT ({y} : Set X) := by
  constructor
  · intro hy
    rw [h.jonesT_singleton_eq hy]
    exact subset_jonesT _ rfl
  · intro hx
    rw [h.jonesT_singleton_eq hx]
    exact subset_jonesT _ rfl

/-- Two blocks that meet are equal. -/
theorem jonesT_singleton_eq_of_inter (h : JonesTCont X) {x y : X}
    (hne : (jonesT ({x} : Set X) ∩ jonesT {y}).Nonempty) :
    jonesT ({x} : Set X) = jonesT {y} := by
  obtain ⟨z, hzx, hzy⟩ := hne
  rw [← h.jonesT_singleton_eq hzx, h.jonesT_singleton_eq hzy]

/-- Distinct blocks are disjoint: if `y ∉ T({x})` then `T({x})` and `T({y})` are disjoint. -/
theorem disjoint_jonesT_singleton (h : JonesTCont X) {x y : X}
    (hxy : y ∉ jonesT ({x} : Set X)) : Disjoint (jonesT ({x} : Set X)) (jonesT {y}) := by
  rw [Set.disjoint_iff_inter_eq_empty, ← not_nonempty_iff_eq_empty]
  intro hne
  rw [h.jonesT_singleton_eq_of_inter hne] at hxy
  exact hxy (subset_jonesT _ rfl)

/-- A block with nonempty interior is the whole space. -/
theorem eq_univ_of_interior_nonempty (h : JonesTCont X) {p : X}
    (hp : (interior (jonesT ({p} : Set X))).Nonempty) : jonesT ({p} : Set X) = univ := by
  by_contra hne
  have hnotopen : ¬IsOpen (jonesT ({p} : Set X)) := fun ho =>
    (isClopen_iff.1 ⟨isClosed_jonesT _, ho⟩).elim
      (fun he => (he ▸ subset_jonesT {p} (mem_singleton p) : p ∈ (∅ : Set X))) hne
  obtain ⟨x₀, hx₀, hx₀i⟩ : ∃ x₀ ∈ jonesT ({p} : Set X), x₀ ∉ interior (jonesT {p}) := by
    by_contra hall
    push Not at hall
    exact hnotopen (interior_eq_iff_isOpen.1 (Subset.antisymm interior_subset hall))
  set O := interior (jonesT ({p} : Set X))
  have hN : IsOpen {x' : X | (jonesT ({x'} : Set X) ∩ O).Nonempty} :=
    h.isOpen_singleton_inter isOpen_interior
  have hx₀N : x₀ ∈ {x' : X | (jonesT ({x'} : Set X) ∩ O).Nonempty} := by
    change (jonesT ({x₀} : Set X) ∩ O).Nonempty
    rw [h.jonesT_singleton_eq hx₀]
    exact hp.mono fun w hw => ⟨interior_subset hw, hw⟩
  obtain ⟨x', hx'N, hx'p⟩ : ∃ x' ∈ {x' : X | (jonesT ({x'} : Set X) ∩ O).Nonempty},
      x' ∉ jonesT ({p} : Set X) := by
    by_contra hall
    push Not at hall
    exact hx₀i (interior_mono hall (hN.interior_eq.symm ▸ hx₀N))
  obtain ⟨w, hwx', hwO⟩ := hx'N
  have heq := h.jonesT_singleton_eq_of_inter ⟨w, hwx', interior_subset hwO⟩
  exact hx'p (heq ▸ subset_jonesT _ (mem_singleton x'))

/-- **Empty interior.** If `X` is the union of two proper subcontinua, every block `T({p})` has
empty interior. -/
theorem interior_jonesT_singleton_eq_empty (h : JonesTCont X)
    (hdec : ∃ A B : Set X, IsCompact A ∧ IsConnected A ∧ A ≠ univ ∧ IsCompact B ∧
      IsConnected B ∧ B ≠ univ ∧ A ∪ B = univ) (p : X) :
    interior (jonesT ({p} : Set X)) = ∅ := by
  obtain ⟨A, B, hAc, hAn, hAu, hBc, -, hBu, hAB⟩ := hdec
  rw [← not_nonempty_iff_eq_empty]
  intro hp
  have huniv := h.eq_univ_of_interior_nonempty hp
  obtain ⟨y, hyB⟩ := (ne_univ_iff_exists_notMem B).1 hBu
  obtain ⟨x, hxA⟩ := (ne_univ_iff_exists_notMem A).1 hAu
  have hBcA : Bᶜ ⊆ A := fun z hz => ((hAB ▸ mem_univ z : z ∈ A ∪ B)).resolve_right hz
  have hyA : y ∈ interior A := interior_mono hBcA (hBc.isClosed.isOpen_compl.interior_eq.symm ▸ hyB)
  have hxp : x ∈ jonesT ({p} : Set X) := huniv ▸ mem_univ x
  have hyx : y ∈ jonesT ({x} : Set X) := by
    rw [h.jonesT_singleton_eq hxp, huniv]
    exact mem_univ y
  obtain ⟨z, hzA, hzx⟩ := hyx A hAc hAn hyA
  rw [mem_singleton_iff.1 hzx] at hzA
  exact hxA hzA

end JonesTCont

end TopologyByExample.OpenProblems.Solutions.JonesTContinuous
