/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Zorn
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Sober
public import Mathlib.Topology.Spectral.Prespectral
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
public import TopologyByExample.Theorems.MillerConeBlowUp
public import TopologyByExample.Theorems.PointGames

/-!
# `TopologyByExample.Theorems.TinyBundle071`

Antichain bundle of 3 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.FirstCountableNormalCwh
section _Consolidated_001

/-!
# Collectionwise Hausdorffness of first-countable normal spaces, by induction on cardinality

A set `D` in a space is *point-separated* (`IsPointSeparated D`) when its points have pairwise
disjoint open neighbourhoods. A space is collectionwise Hausdorff when every closed discrete set is
point-separated. Tall's account of the theorem that `V = L` makes every normal space of character
at most `𝔠` collectionwise Hausdorff proceeds by induction on the cardinality `κ` of the closed
discrete set, with one step for each kind of cardinal. This file carries out that induction for
first-countable normal `T₁` spaces:

* `isPointSeparated_of_countable`: countable closed discrete sets are point-separated (normality);
* `isPointSeparated_of_regular`: for regular uncountable `κ`, Fleissner's diamond for stationary
  systems at `κ` lifts point-separation from closed discrete sets of size `< κ` to size `κ`;
* `isPointSeparated_of_cof_eq_aleph0`: the same lift for `κ` of countable cofinality, in ZFC;
* `isPointSeparated_of_diamondStat`: the induction, with the step for singular cardinals of
  uncountable cofinality taken as a hypothesis;
* `IsPointSeparated.isGδ`: in a first-countable `T₁` space a point-separated set is a `G_δ`.

## References

* F. D. Tall, *Normality versus collectionwise normality*, in: *Handbook of Set-Theoretic
  Topology*, North-Holland, 1984, Chapter 15, Theorem 2.6 and Lemmas 2.7–2.10.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Ordinal TopologicalSpace Function Order

universe u

namespace TopologyByExample.FirstCountableCwh

open OrdinalCombinatorics CompactHausdorff

variable {X : Type u} [TopologicalSpace X]

/-- A set is *point-separated* if its points have pairwise disjoint open neighbourhoods. -/
def IsPointSeparated (D : Set X) : Prop :=
  ∃ U : X → Set X, (∀ x ∈ D, IsOpen (U x) ∧ x ∈ U x) ∧ D.PairwiseDisjoint U

/-- Every subset of a closed discrete set is closed. -/
theorem isClosed_of_subset_of_isDiscrete {D t : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D)
    (ht : t ⊆ D) : IsClosed t := by
  rw [← closure_subset_iff_isClosed]
  intro y hy
  have hyD : y ∈ D := hDc.closure_subset (closure_mono ht hy)
  obtain ⟨u, hu, huD⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hDd y hyD
  have hyu : y ∈ u ∩ D := huD.symm ▸ mem_singleton y
  obtain ⟨z, hzu, hzt⟩ := mem_closure_iff.1 hy u hu hyu.1
  have hz : z ∈ u ∩ D := ⟨hzu, ht hzt⟩
  rw [huD, mem_singleton_iff] at hz
  exact hz ▸ hzt

/-- Every point has an open neighbourhood meeting a closed discrete set in at most one point. -/
theorem exists_isOpen_inter_subsingleton {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D)
    (x : X) : ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ (W ∩ D).Subsingleton := by
  by_cases hx : x ∈ D
  · obtain ⟨u, hu, hux⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hDd x hx
    have hxu : x ∈ u ∩ D := hux.symm ▸ mem_singleton x
    exact ⟨u, hu, hxu.1, hux ▸ subsingleton_singleton⟩
  · refine ⟨Dᶜ, hDc.isOpen_compl, hx, ?_⟩
    rw [compl_inter_self]
    exact subsingleton_empty

/-- A family of pairwise disjoint subsets of a closed discrete set is discrete. -/
theorem discrete_family_of_subset {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D)
    {ι : Type*} {K : ι → Set X} (hKD : ∀ i, K i ⊆ D)
    (hKdisj : Pairwise fun i j ↦ Disjoint (K i) (K j)) (x : X) :
    ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {i : ι | (K i ∩ W).Nonempty}.Subsingleton := by
  obtain ⟨W, hWo, hxW, hsub⟩ := exists_isOpen_inter_subsingleton hDc hDd x
  refine ⟨W, hWo, hxW, fun i ⟨a, haK, haW⟩ j ⟨b, hbK, hbW⟩ ↦ ?_⟩
  have hab : a = b := hsub ⟨haW, hKD i haK⟩ ⟨hbW, hKD j hbK⟩
  by_contra hij
  exact disjoint_left.1 (hKdisj hij) haK (hab ▸ hbK)

/-- In a first-countable `T₁` space, a point-separated set is a `G_δ`-set. -/
theorem IsPointSeparated.isGδ [T1Space X] [FirstCountableTopology X] {D : Set X}
    (hD : IsPointSeparated D) : IsGδ D := by
  classical
  obtain ⟨U, hU, hdisj⟩ := hD
  choose B hB using fun y : X ↦ (𝓝 y).exists_antitone_basis
  let G (n : ℕ) : Set X := ⋃ x ∈ D, interior (B x n) ∩ U x
  have hGo (n : ℕ) : IsOpen (G n) :=
    isOpen_biUnion fun x hx ↦ isOpen_interior.inter (hU x hx).1
  have hEq : D = ⋂ n, G n := by
    ext y
    refine ⟨fun hy ↦ mem_iInter.2 fun n ↦ mem_biUnion hy
      ⟨mem_interior_iff_mem_nhds.2 ((hB y).mem n), (hU y hy).2⟩, fun hy ↦ ?_⟩
    have hy' : ∀ n, ∃ x ∈ D, y ∈ interior (B x n) ∩ U x := fun n ↦ by
      simpa only [G, mem_iUnion, exists_prop] using mem_iInter.1 hy n
    choose d hdD hyd using hy'
    have hconst : ∀ n, d n = d 0 := fun n ↦ by
      by_contra hne
      exact disjoint_left.1 (hdisj (hdD n) (hdD 0) hne) (hyd n).2 (hyd 0).2
    by_contra hyD
    have hne : y ≠ d 0 := fun h ↦ hyD (h ▸ hdD 0)
    obtain ⟨n, hn⟩ := (hB (d 0)).mem_iff.1 (isOpen_compl_singleton.mem_nhds hne.symm)
    have : y ∈ B (d 0) n := hconst n ▸ interior_subset (hyd n).1
    exact hn this rfl
  rw [hEq]
  exact IsGδ.iInter_of_isOpen hGo

/-- Countable closed discrete sets in a normal space are point-separated. -/
theorem isPointSeparated_of_countable [NormalSpace X] [T1Space X] {D : Set X} (hDc : IsClosed D)
    (hDd : IsDiscrete D) (hD : D.Countable) : IsPointSeparated D := by
  classical
  obtain ⟨O, hOo, hKO, hOdisj⟩ := normal_cwnClosed_countable
    (Cardinal.le_aleph0_iff_set_countable.2 hD) (K := fun d : D ↦ {(d : X)})
    (fun _ ↦ isClosed_singleton)
    (discrete_family_of_subset hDc hDd (fun d ↦ singleton_subset_iff.2 d.property)
      fun a b hab ↦ disjoint_singleton.2 fun h ↦ hab (Subtype.ext h))
  refine ⟨fun x ↦ if h : x ∈ D then O ⟨x, h⟩ else ∅, fun x hx ↦ ?_, fun x hx y hy hxy ↦ ?_⟩
  · simp only [dite_eq_left hx]
    exact ⟨hOo _, hKO ⟨x, hx⟩ (mem_singleton x)⟩
  · simp only [Function.onFun, dite_eq_left hx, dite_eq_left hy]
    exact hOdisj fun h ↦ hxy (congrArg Subtype.val h)

/-- Converts a separation indexed by the points of `D` into a separation in the sense of
`IsPointSeparated`. -/
theorem isPointSeparated_of_subtype {D : Set X} {U : D → Set X}
    (hU : ∀ x : D, IsOpen (U x) ∧ (x : X) ∈ U x) (hdisj : Pairwise fun x y ↦ Disjoint (U x) (U y)) :
    IsPointSeparated D := by
  classical
  refine ⟨fun x ↦ if h : x ∈ D then U ⟨x, h⟩ else ∅, fun x hx ↦ ?_, fun x hx y hy hxy ↦ ?_⟩
  · simp only [dite_eq_left hx]
    exact hU ⟨x, hx⟩
  · simp only [Function.onFun, dite_eq_left hx, dite_eq_left hy]
    exact hdisj fun h ↦ hxy (congrArg Subtype.val h)

/-- **Fleissner's step at a regular cardinal** (Tall, Lemma 2.7, for first-countable spaces): under
`♢` for stationary systems at a regular uncountable `κ`, if in a normal Hausdorff first-countable
space every closed discrete set of size `< κ` is point-separated, then so is every closed discrete
set of size `≤ κ`. -/
theorem isPointSeparated_of_regular {κ : Cardinal.{u}} (hκinf : ℵ₀ < κ) (hreg : κ.IsRegular)
    (hdiam : DiamondForStationarySystemsAt κ) [NormalSpace X] [T2Space X]
    [FirstCountableTopology X]
    (h_lt : ∀ D' : Set X, IsClosed D' → IsDiscrete D' → #D' < κ → IsPointSeparated D')
    {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D) (hD : #D ≤ κ) : IsPointSeparated D := by
  classical
  let I := κ.ord.ToType
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  obtain ⟨inj⟩ := (Cardinal.le_def _ _).1 (hIcard ▸ hD : #D ≤ #I)
  have : Infinite I := Cardinal.infinite_iff.2 (hIcard ▸ hκinf.le)
  let eN : ℕ ↪ I := Infinite.natEmbedding I
  have : Nonempty I := ⟨eN 0⟩
  let g : I → ℕ := Function.invFun eN
  have hg : Function.Surjective g := Function.invFun_surjective eN.injective
  choose B hB using fun y : X ↦ (𝓝 y).exists_antitone_basis
  let pt (β : I) (h : ∃ d : D, inj d = β) : X := (h.choose : X)
  let C (β : I) : Set X := if h : ∃ d : D, inj d = β then {pt β h} else ∅
  let N (β : I) (ξ : I) : Set X :=
    if h : ∃ d : D, inj d = β then interior (B (pt β h) (g ξ)) else ∅
  have hC_inj (d : D) : C (inj d) = {(d : X)} := by
    have h : ∃ d' : D, inj d' = inj d := ⟨d, rfl⟩
    simp only [C, h, ↓reduceDIte, pt]
    rw [inj.injective h.choose_spec]
  have hCc (β : I) : IsCompact (C β) := by
    dsimp only [C]; split_ifs
    · exact isCompact_singleton
    · exact isCompact_empty
  have hCdisj : Pairwise fun β₁ β₂ ↦ Disjoint (C β₁) (C β₂) := by
    intro β₁ β₂ hne
    dsimp only [C]
    split_ifs with h₁ h₂
    · refine disjoint_singleton.2 fun heq ↦ hne ?_
      rw [← h₁.choose_spec, ← h₂.choose_spec, Subtype.ext heq]
    all_goals simp
  have hCD (β : I) : C β ⊆ D := by
    dsimp only [C]; split_ifs with h
    · exact singleton_subset_iff.2 h.choose.property
    · exact empty_subset _
  have hCdisc := discrete_family_of_subset hDc hDd hCD hCdisj
  have hNo (β ξ : I) : IsOpen (N β ξ) := by
    dsimp only [N]; split_ifs
    · exact isOpen_interior
    · exact isOpen_empty
  have hCN (β ξ : I) : C β ⊆ N β ξ := by
    dsimp only [C, N]; split_ifs with h
    · exact singleton_subset_iff.2 (mem_interior_iff_mem_nhds.2 ((hB _).mem _))
    · exact empty_subset _
  have hNbase : ∀ (β : I) (O : Set X), IsOpen O → C β ⊆ O → ∃ ξ, N β ξ ⊆ O := by
    intro β O hO hCO
    by_cases h : ∃ d : D, inj d = β
    · have hCe : C β = {pt β h} := dite_eq_left h
      have hy : pt β h ∈ O := hCO (hCe ▸ mem_singleton _)
      obtain ⟨n, hn⟩ := (hB (pt β h)).mem_iff.1 (hO.mem_nhds hy)
      obtain ⟨ξ, rfl⟩ := hg n
      have hNe : N β ξ = interior (B (pt β h) (g ξ)) := dite_eq_left h
      exact ⟨ξ, hNe ▸ interior_subset.trans hn⟩
    · have hNe : N β (Classical.arbitrary I) = ∅ := dite_eq_right h
      exact ⟨Classical.arbitrary I, hNe ▸ empty_subset O⟩
  have h_lt' : ∀ s : Set I, #s < κ →
      ∃ P : s → Set X, (∀ β, IsOpen (P β)) ∧ (∀ β, C β.val ⊆ P β) ∧
        Pairwise fun β₁ β₂ ↦ Disjoint (P β₁) (P β₂) := by
    intro s hs
    let D' : Set X := Subtype.val '' (inj ⁻¹' s)
    have hD'D : D' ⊆ D := by rintro _ ⟨d, -, rfl⟩; exact d.property
    have hD'card : #D' < κ :=
      (Cardinal.mk_image_le.trans (Cardinal.mk_preimage_of_injective _ _ inj.injective)).trans_lt hs
    obtain ⟨U, hU, hUdisj⟩ :=
      h_lt D' (isClosed_of_subset_of_isDiscrete hDc hDd hD'D) (hDd.mono hD'D) hD'card
    have hmem (β : s) (h : ∃ d : D, inj d = β.val) : pt β.val h ∈ D' :=
      ⟨h.choose, show inj h.choose ∈ s by rw [h.choose_spec]; exact β.property, rfl⟩
    refine ⟨fun β ↦ if h : ∃ d : D, inj d = β.val then U (pt β.val h) else ∅,
      fun β ↦ ?_, fun β ↦ ?_, fun β₁ β₂ hne ↦ ?_⟩
    · dsimp only; split_ifs with h
      · exact (hU _ (hmem β h)).1
      · exact isOpen_empty
    · dsimp only [C]; split_ifs with h
      · exact singleton_subset_iff.2 (hU _ (hmem β h)).2
      · exact empty_subset _
    · dsimp only; split_ifs with h₁ h₂
      · refine hUdisj (hmem β₁ h₁) (hmem β₂ h₂) fun heq ↦ hne (Subtype.ext ?_)
        rw [← h₁.choose_spec, ← h₂.choose_spec, Subtype.ext heq]
      all_goals simp
  by_cases hSstat : ∀ p : I → I, IsStationary
      {α : I | (closure (⋃ β : Iio α, N β.val (p β.val)) ∩ ⋃ γ : Ici α, C γ.val).Nonempty}
  · exact (cwnCompact_regular_stationary_contradiction hκinf hreg hdiam
      hCc hCdisj hCdisc hNbase hSstat).elim
  · push Not at hSstat
    obtain ⟨p, hpnot⟩ := hSstat
    obtain ⟨O, hOo, hCO, hOdisj⟩ :=
      cwnCompact_regular_nonstationary_sep hκinf h_lt' hNo hCN hpnot
    refine isPointSeparated_of_subtype (U := fun d ↦ O (inj d)) (fun d ↦ ⟨hOo _, ?_⟩)
      fun a b hab ↦ hOdisj (inj.injective.ne hab)
    exact hCO (inj d) (by rw [hC_inj]; rfl)

/-- **Countable cofinality** (Tall, Lemma 2.8, for points): if `κ` has countable cofinality and
in a normal space every closed discrete set of size `< κ` is point-separated, then so is every
closed discrete set of size `≤ κ`. -/
theorem isPointSeparated_of_cof_eq_aleph0 {κ : Cardinal.{u}} (hcof : κ.ord.cof = ℵ₀)
    [NormalSpace X]
    (h_lt : ∀ D' : Set X, IsClosed D' → IsDiscrete D' → #D' < κ → IsPointSeparated D')
    {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D) (hD : #D ≤ κ) : IsPointSeparated D := by
  classical
  let I := κ.ord.ToType
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  have hκinf : ℵ₀ ≤ κ := hcof ▸ Ordinal.cof_ord_le κ
  obtain ⟨inj⟩ := (Cardinal.le_def _ _).1 (hIcard ▸ hD : #D ≤ #I)
  obtain ⟨s, hs, hscard⟩ := Order.exists_cof_eq I
  rw [Ordinal.cof_toType, hcof] at hscard
  have : Countable s := Cardinal.mk_le_aleph0_iff.1 hscard.le
  have : Nonempty s := Cardinal.mk_ne_zero_iff.1 (hscard ▸ aleph0_ne_zero)
  obtain ⟨e, he⟩ := exists_surjective_nat s
  have hex (d : D) : ∃ n, inj d ≤ (e n : I) := by
    obtain ⟨b, hbs, hb⟩ := hs (inj d)
    obtain ⟨n, hn⟩ := he ⟨b, hbs⟩
    exact ⟨n, hn ▸ hb⟩
  let lev (x : X) : ℕ := if h : x ∈ D then Nat.find (hex ⟨x, h⟩) else 0
  let Dn (n : ℕ) : Set X := {x | x ∈ D ∧ lev x = n}
  have hDnD (n : ℕ) : Dn n ⊆ D := fun _ hx ↦ hx.1
  have hDnc (n : ℕ) : IsClosed (Dn n) := isClosed_of_subset_of_isDiscrete hDc hDd (hDnD n)
  have hDndisj : Pairwise fun m n ↦ Disjoint (Dn m) (Dn n) := fun m n hmn ↦
    disjoint_left.2 fun x hxm hxn ↦ hmn (hxm.2.symm.trans hxn.2)
  have hDncard (n : ℕ) : #(Dn n) < κ := by
    have hinj : Injective fun x : Dn n ↦
        (⟨inj ⟨x.val, x.property.1⟩, by
          have h1 := Nat.find_spec (hex ⟨x.val, x.property.1⟩)
          have h2 : lev x.val = n := x.property.2
          simp only [lev, x.property.1, ↓reduceDIte] at h2
          exact h1.trans_eq (congrArg (fun m ↦ ((e m : s) : I)) h2)⟩ : Iic (e n : I)) := by
      intro x y hxy
      exact Subtype.ext (congrArg Subtype.val (inj.injective (congrArg Subtype.val hxy)) :)
    exact (Cardinal.mk_le_of_injective hinj).trans_lt (mk_Iic_ord_lt_wf hκinf _)
  obtain ⟨V, hVo, hDV, hVdisc⟩ := normal_discrete_expansion_of_countable_union (K := Dn) hDnc
    (discrete_family_of_subset hDc hDd hDnD hDndisj) (P := fun n ↦ {n})
    (iUnion_eq_univ_iff.2 fun n ↦ ⟨n, rfl⟩)
    fun n ↦ ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ subset_univ _,
      fun a b hab ↦ (hab (Subtype.ext (a.property.trans b.property.symm))).elim⟩
  have hVdisj : Pairwise fun m n ↦ Disjoint (V m) (V n) := by
    intro m n hmn
    rw [disjoint_left]
    intro x hxm hxn
    obtain ⟨W, _, hxW, hsub⟩ := hVdisc x
    exact hmn (hsub ⟨x, hxm, hxW⟩ ⟨x, hxn, hxW⟩)
  choose W hW hWdisj using fun n ↦ h_lt (Dn n) (hDnc n) (hDd.mono (hDnD n)) (hDncard n)
  refine ⟨fun x ↦ W (lev x) x ∩ V (lev x), fun x hx ↦ ?_, fun x hx y hy hxy ↦ ?_⟩
  · have hxn : x ∈ Dn (lev x) := ⟨hx, rfl⟩
    exact ⟨(hW _ x hxn).1.inter (hVo _), (hW _ x hxn).2, hDV _ hxn⟩
  · by_cases hl : lev x = lev y
    · have hxn : x ∈ Dn (lev x) := ⟨hx, rfl⟩
      have hyn : y ∈ Dn (lev x) := ⟨hy, hl.symm⟩
      have := hWdisj (lev x) hxn hyn hxy
      simp only [Function.onFun] at this ⊢
      rw [← hl]
      exact this.mono inter_subset_left inter_subset_left
    · exact (hVdisj hl).mono inter_subset_right inter_subset_right

/-- **Tall's induction** for first-countable normal `T₁` spaces: under `♢` for stationary systems,
and given the step for singular cardinals of uncountable cofinality (`hsing`), every closed
discrete set is point-separated. -/
theorem isPointSeparated_of_diamondStat (hdiam : DiamondForStationarySystemsUniv.{u})
    [NormalSpace X] [T1Space X] [FirstCountableTopology X]
    (hsing : ∀ κ : Cardinal.{u}, κ.IsSingular → ℵ₀ < κ.ord.cof →
      (∀ D' : Set X, IsClosed D' → IsDiscrete D' → #D' < κ → IsPointSeparated D') →
      ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ κ → IsPointSeparated D)
    {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D) : IsPointSeparated D := by
  suffices h : ∀ κ : Cardinal.{u}, ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ κ →
      IsPointSeparated D from h _ D hDc hDd le_rfl
  intro κ
  induction κ using WellFoundedLT.induction with
  | ind κ ih =>
    intro D hDc hDd hD
    have h_lt : ∀ D' : Set X, IsClosed D' → IsDiscrete D' → #D' < κ → IsPointSeparated D' :=
      fun D' h1 h2 h3 ↦ ih _ h3 D' h1 h2 le_rfl
    rcases le_or_gt κ ℵ₀ with hκ | hκ
    · exact isPointSeparated_of_countable hDc hDd
        (Cardinal.le_aleph0_iff_set_countable.1 (hD.trans hκ))
    rcases Cardinal.isRegular_or_isSingular hκ.le with hreg | hsg
    · exact isPointSeparated_of_regular hκ hreg (hdiam κ hκ hreg) h_lt hDc hDd hD
    · have hcof : ℵ₀ ≤ κ.ord.cof :=
        Ordinal.aleph0_le_cof_iff.2 (Ordinal.one_lt_cof_iff.2 (Cardinal.isSuccLimit_ord hκ.le))
      rcases hcof.eq_or_lt with hc | hc
      · exact isPointSeparated_of_cof_eq_aleph0 hc.symm h_lt hDc hDd hD
      · exact hsing κ hsg hc h_lt D hDc hDd hD

end TopologyByExample.FirstCountableCwh
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.RadialGraph
section _Consolidated_002

/-!
# Radial graphs over widely connected metric spaces

We use the oscillating curve of the Miller cone construction over an arbitrary metric
base. Over a nontrivial widely connected base, a totally disconnected fibre preserves
wide connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample
open MillerConeBlowUp
variable {X : Type*} [MetricSpace X]
namespace RadialGraph

/-- The graph map `X → UniformCone D` driven by `dist · p`. -/
def graphMap (p : X) (D : Type*) [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] (x : X) : UniformCone D :=
  oscCurve (TopologicalSpace.denseSeq D) (dist x p)

/-- The underlying subset of `X × UniformCone D`. -/
def carrier (p : X) (D : Type*) [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] : Set (X × UniformCone D) :=
  { z | (z.1 ≠ p ∧ z.2 = graphMap p D z.1) ∨
        (z.1 = p ∧ ∃ d : D, z.2 = UniformCone.base d) }

end RadialGraph

/-- Replace a point of the metric space by a closed copy of the separable fibre. -/
abbrev RadialGraph (p : X) (D : Type*) [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] : Type _ :=
  ↥(RadialGraph.carrier p D)

namespace RadialGraph

variable {p : X} {D : Type*} [TopologicalSpace D]
  [Nonempty D] [SeparableSpace D]

/-- Inclusion of the fibre `D` over `p`. -/
def fibre (d : D) : RadialGraph p D :=
  ⟨(p, UniformCone.base d), Or.inr ⟨rfl, d, rfl⟩⟩

/-- Inclusion of the punctured metric space `{x // x ≠ p}` onto the graph part. -/
def graph (x : ({p}ᶜ : Set X)) : RadialGraph p D :=
  ⟨(x.val, graphMap p D x.val), Or.inl ⟨x.property, rfl⟩⟩

/-- Continuous projection onto `X`. -/
def proj (z : RadialGraph p D) : X := z.val.1

theorem continuous_proj : Continuous (proj (p := p) (D := D)) :=
  continuous_fst.comp continuous_subtypeVal

theorem fibre_injective : Function.Injective (fibre (p := p) (D := D)) := by
  intro d₁ d₂ h
  have h2 : UniformCone.base d₁ = UniformCone.base d₂ := congrArg (fun z ↦ z.val.2) h
  exact UniformCone.isEmbedding_base.injective h2

theorem graph_injective : Function.Injective (graph (p := p) (D := D)) := by
  intro x₁ x₂ h
  exact Subtype.ext (congrArg (fun z ↦ z.val.1) h)

theorem fibre_ne_graph (d : D) (x : ({p}ᶜ : Set X)) :
    fibre (p := p) d ≠ graph (p := p) x := by
  intro h
  have h1 : p = x.val := congrArg (fun z ↦ z.val.1) h
  exact x.property h1.symm

theorem mem_range_fibre_iff (z : RadialGraph p D) :
    z ∈ range (fibre (p := p) (D := D)) ↔ z.val.1 = p := by
  constructor
  · rintro ⟨d, rfl⟩; rfl
  · intro h1
    rcases z.property with ⟨hne, _⟩ | ⟨_, d, hd⟩
    · exact (hne h1).elim
    · exact ⟨d, Subtype.ext (Prod.ext h1.symm hd.symm)⟩

theorem mem_range_graph_iff (z : RadialGraph p D) :
    z ∈ range (graph (p := p) (D := D)) ↔ z.val.1 ≠ p := by
  constructor
  · rintro ⟨x, rfl⟩; exact x.property
  · intro hne
    rcases z.property with ⟨_, h2⟩ | ⟨heq, _⟩
    · exact ⟨⟨z.val.1, hne⟩, Subtype.ext (Prod.ext rfl h2.symm)⟩
    · exact (hne heq).elim

instance instNonempty : Nonempty (RadialGraph p D) :=
  ⟨fibre (Classical.arbitrary D)⟩

instance instNontrivial [Nontrivial X] : Nontrivial (RadialGraph p D) := by
  obtain ⟨x, hx⟩ := exists_ne p
  exact ⟨⟨fibre (Classical.arbitrary D), graph ⟨x, hx⟩, fibre_ne_graph _ _⟩⟩

theorem not_subsingleton [Nontrivial X] : ¬Subsingleton (RadialGraph p D) :=
  not_subsingleton_iff_nontrivial.2 inferInstance

/-- The fibre map `D → RadialGraph p D` is a closed embedding. -/
theorem isClosedEmbedding_fibre : IsClosedEmbedding (fibre (p := p) (D := D)) := by
  have hcomp : ((↑) : RadialGraph p D → X × UniformCone D) ∘ fibre =
      fun d ↦ (p, UniformCone.base d) := rfl
  have hemb_amb : IsEmbedding (fun d : D ↦ (p, UniformCone.base d)) :=
    (isEmbedding_prodMkRight p).comp UniformCone.isEmbedding_base
  have hemb : IsEmbedding (fibre (p := p) (D := D)) :=
    (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp (hcomp ▸ hemb_amb)
  refine ⟨hemb, ?_⟩
  have hrange : range (fibre (p := p) (D := D)) = proj ⁻¹' {p} := by
    ext z
    exact mem_range_fibre_iff z
  rw [hrange]
  exact isClosed_singleton.preimage continuous_proj

/-- `graphMap` is continuous on `{p}ᶜ`. -/
theorem continuous_graphMap_restrict :
    Continuous (fun x : ({p}ᶜ : Set X) ↦ graphMap p D x.val) := by
  rw [continuous_iff_continuousAt]
  intro x
  have hd_pos : 0 < dist x.val p := dist_pos.mpr x.property
  have hdist : ContinuousAt (fun y : ({p}ᶜ : Set X) ↦
      dist y.val p) x :=
    (continuous_subtypeVal.dist continuous_const).continuousAt
  exact ContinuousAt.comp (g := oscCurve (TopologicalSpace.denseSeq D))
    (f := fun y : ({p}ᶜ : Set X) ↦ dist y.val p)
    (continuousAt_oscCurve (TopologicalSpace.denseSeq D) hd_pos) hdist

/-- The graph map `{p}ᶜ → RadialGraph p D` is an open embedding. -/
theorem isOpenEmbedding_graph : IsOpenEmbedding (graph (p := p) (D := D)) := by
  have hcont : Continuous (graph (p := p) (D := D)) :=
    (continuous_subtypeVal.prodMk continuous_graphMap_restrict).subtype_mk _
  have hemb : IsEmbedding (graph (p := p) (D := D)) :=
    IsEmbedding.of_comp hcont continuous_proj IsEmbedding.subtypeVal
  refine ⟨hemb, ?_⟩
  have hrange : range (graph (p := p) (D := D)) = proj ⁻¹' {p}ᶜ := by
    ext z
    exact mem_range_graph_iff z
  rw [hrange]
  exact isClosed_singleton.isOpen_compl.preimage continuous_proj

/-- The distance function `dist · p` on `X` hits an entire interval
`(0, δ)`. -/
private theorem exists_dist_eq_of_lt [Nontrivial X] [PreconnectedSpace X] (p : X) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ t ∈ Ioo (0 : ℝ) δ,
      ∃ x : X, x ≠ p ∧ dist x p = t := by
  obtain ⟨q, hqp⟩ := exists_ne p
  let δ := dist q p
  have hδ : 0 < δ := dist_pos.mpr hqp
  refine ⟨δ, hδ, fun t ht ↦ ?_⟩
  let f : X → ℝ := fun x ↦ dist x p
  have hf : Continuous f := continuous_id.dist continuous_const
  have h0 : (0 : ℝ) ∈ range f := ⟨p, dist_self _⟩
  have hq : δ ∈ range f := ⟨q, rfl⟩
  have hIcc : Icc 0 δ ⊆ range f := (isPreconnected_range hf).Icc_subset h0 hq
  obtain ⟨x, hx⟩ := hIcc ⟨ht.1.le, ht.2.le⟩
  refine ⟨x, fun hxe ↦ ?_, hx⟩
  rw [hxe] at hx
  simp only [f, dist_self] at hx
  linarith [ht.1]

/-- The open graph part is dense in `RadialGraph p D`. -/
theorem denseRange_graph [Nontrivial X] [PreconnectedSpace X] :
    DenseRange (graph (p := p) (D := D)) := by
  intro z
  rcases eq_or_ne z.val.1 p with h1 | hne
  · obtain ⟨d, hd⟩ := (mem_range_fibre_iff z).mpr h1
    rw [← hd, mem_closure_iff]
    intro U hUo hfd
    obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hpU₁, hbU₂, hprod⟩ := isOpen_prod_iff.mp hWo _ _ hfd
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hU₁o p hpU₁
    have hpre_open : IsOpen (UniformCone.base ⁻¹' U₂) :=
      hU₂o.preimage UniformCone.continuous_base
    have hd_mem : d ∈ UniformCone.base ⁻¹' U₂ := hbU₂
    obtain ⟨m, hm⟩ := (TopologicalSpace.denseRange_denseSeq D).exists_mem_open hpre_open ⟨d, hd_mem⟩
    obtain ⟨δ, hδ, hdist⟩ := exists_dist_eq_of_lt p
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (lt_min hr hδ)
    obtain ⟨k, hkN, hvisit⟩ := exists_visitIdx_ge m N
    have hmid_lt : midPt k < min r δ := by
      have hle : rightEnd k ≤ 1 / ((N : ℝ) + 1) := by
        unfold rightEnd
        exact one_div_le_one_div_of_le (by positivity)
          (by exact_mod_cast Nat.add_le_add_right hkN 1)
      exact (midPt_lt_rightEnd k).trans_le (hle.trans hN.le)
    obtain ⟨x, hxp, hxdist⟩ :=
      hdist (midPt k) ⟨midPt_pos k, lt_of_lt_of_le hmid_lt (min_le_right _ _)⟩
    refine ⟨graph ⟨x, hxp⟩, ?_, mem_range_self _⟩
    apply hprod
    refine ⟨hball ?_, ?_⟩
    · change dist x p < r
      rw [hxdist]
      exact lt_of_lt_of_le hmid_lt (min_le_left _ _)
    · change graphMap p D x ∈ U₂
      rw [graphMap, hxdist, oscCurve_midPt, hvisit]
      exact hm
  · exact subset_closure ((mem_range_graph_iff z).mpr hne)

/-! ### Connectedness and wide connectedness -/

/-- `RadialGraph p D` is preconnected. -/
theorem preconnectedSpace [Nontrivial X] [WidelyConnectedSpace X] :
    PreconnectedSpace (RadialGraph p D) := by
  have hpc_punc : IsPreconnected ({p}ᶜ : Set X) :=
    WidelyConnectedSpace.isPreconnected_puncture p
  let _ : PreconnectedSpace ({p}ᶜ : Set X) :=
    isPreconnected_iff_preconnectedSpace.mp hpc_punc
  have hpc_range : IsPreconnected (range (graph (p := p) (D := D))) :=
    isPreconnected_range isOpenEmbedding_graph.continuous
  refine ⟨?_⟩
  rw [← denseRange_graph.closure_eq]
  exact hpc_range.closure

private theorem nonsubsingleton_image [TotallyDisconnectedSpace D] :
    ∀ S : Set (RadialGraph p D),
        IsPreconnected S → ¬S.Subsingleton → ¬(proj '' S).Subsingleton := by
  intro S hSc hSn hsub
  obtain ⟨z₁, hz₁, z₂, hz₂, hne⟩ := Set.not_subsingleton_iff.mp hSn
  have hproj_eq : proj z₁ = proj z₂ :=
    hsub (mem_image_of_mem proj hz₁) (mem_image_of_mem proj hz₂)
  by_cases hp : proj z₁ = p
  · have hS_sub : S ⊆ range (fibre (p := p) (D := D)) := by
      intro w hw
      rw [mem_range_fibre_iff]
      exact (hsub (mem_image_of_mem proj hw) (mem_image_of_mem proj hz₁)).trans hp
    let S₀ : Set D := fibre ⁻¹' S
    have hS₀_img : fibre '' S₀ = S := by
      ext w
      constructor
      · rintro ⟨d, hd, rfl⟩; exact hd
      · intro hw
        obtain ⟨d, rfl⟩ := hS_sub hw
        exact ⟨d, hw, rfl⟩
    have hS₀_pc : IsPreconnected S₀ :=
      isClosedEmbedding_fibre.isInducing.isPreconnected_image.mp (hS₀_img.symm ▸ hSc)
    obtain ⟨d₁, rfl⟩ := hS_sub hz₁
    obtain ⟨d₂, rfl⟩ := hS_sub hz₂
    have hd_eq : d₁ = d₂ :=
      (isTotallyDisconnected_of_totallyDisconnectedSpace (univ : Set D))
        S₀ (subset_univ _) hS₀_pc hz₁ hz₂
    exact hne (congrArg fibre hd_eq)
  · have hz₁g := (mem_range_graph_iff z₁).mpr hp
    have hp₂ : z₂.val.1 ≠ p := by
      change proj z₂ ≠ p
      rw [← hproj_eq]
      exact hp
    have hz₂g := (mem_range_graph_iff z₂).mpr hp₂
    obtain ⟨x₁, rfl⟩ := hz₁g
    obtain ⟨x₂, rfl⟩ := hz₂g
    exact hne (congrArg graph (Subtype.ext hproj_eq))

instance [Nontrivial X] [WidelyConnectedSpace X] [TotallyDisconnectedSpace D] :
    WidelyConnectedSpace (RadialGraph p D) where
  isPreconnected_univ := preconnectedSpace.isPreconnected_univ
  dense_of_preconnected A hc hn := by
    have hd := WidelyConnectedSpace.dense_of_preconnected (proj '' A)
      (hc.image proj continuous_proj.continuousOn) (nonsubsingleton_image A hc hn)
    apply Dense.of_closure
    apply Dense.mono _ (denseRange_graph (p := p) (D := D))
    rintro _ ⟨x, rfl⟩
    rw [mem_closure_iff]
    intro U hU hx
    have ho := isOpen_compl_singleton.isOpenEmbedding_subtypeVal.isOpenMap
      _ (hU.preimage isOpenEmbedding_graph.continuous)
    obtain ⟨_, ⟨y, hy, rfl⟩, z, hz, he⟩ := hd.exists_mem_open ho ⟨_, x, hx, rfl⟩
    have hneq : proj y ≠ p := he ▸ z.property
    obtain ⟨w, rfl⟩ := (mem_range_graph_iff y).2 hneq
    have hzw : z = w := Subtype.ext he
    exact ⟨graph w, hzw ▸ hz, hy⟩

end RadialGraph
end TopologyByExample
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SparseTwin052
section _Consolidated_003

/-!
# `TopologyByExample.Theorems.SparseTwin052`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CompactOpenBasisChoquet
section _Consolidated_001

/-!
# Quasi-sober spaces with a base of compact open sets are strongly Choquet

In a quasi-sober space a decreasing sequence of nonempty compact open sets has a common point
(a generic point of a minimal closed set meeting all of them). Answering every move of the strong
Choquet game with a compact open neighbourhood of the marked point inside the marked
neighbourhood therefore wins.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.SatM

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A decreasing sequence of nonempty compact open sets in a quasi-sober space has a common
point. -/
theorem exists_mem_iInter_of_antitone [QuasiSober X] {V : ℕ → Set X} (hV : Antitone V)
    (ho : ∀ n, IsOpen (V n)) (hc : ∀ n, IsCompact (V n)) (hn : ∀ n, (V n).Nonempty) :
    ∃ x, ∀ n, x ∈ V n := by
  let S : Set (Set X) := {F | IsClosed F ∧ ∀ n, (F ∩ V n).Nonempty}
  obtain ⟨F, hF⟩ : ∃ F, Minimal (· ∈ S) F := by
    refine zorn_superset S fun c hcS hch ↦ ?_
    rcases c.eq_empty_or_nonempty with rfl | hne
    · exact ⟨univ, ⟨isClosed_univ, fun n ↦ by simpa using hn n⟩, by simp⟩
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun F hF ↦ (hcS hF).1, fun n ↦ ?_⟩,
      fun F hF ↦ sInter_subset_of_mem hF⟩
    have : Nonempty c := hne.to_subtype
    have : CompactSpace (V n) := isCompact_iff_compactSpace.1 (hc n)
    let t : c → Set (V n) := fun F ↦ Subtype.val ⁻¹' (F : Set X)
    have hdir : Directed (· ⊇ ·) t := by
      intro F G
      rcases hch.total F.property G.property with h | h
      · exact ⟨F, subset_rfl, fun x hx ↦ h hx⟩
      · exact ⟨G, fun x hx ↦ h hx, subset_rfl⟩
    obtain ⟨⟨x, hxV⟩, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed t
      hdir (fun F ↦ by
        obtain ⟨y, hy, hyV⟩ := (hcS F.property).2 n
        exact ⟨⟨y, hyV⟩, hy⟩)
      (fun F ↦ (((hcS F.property).1).preimage continuous_subtypeVal).isCompact)
      (fun F ↦ ((hcS F.property).1).preimage continuous_subtypeVal)
    refine ⟨x, mem_sInter.2 fun G hG ↦ ?_, hxV⟩
    exact mem_iInter.1 hx ⟨G, hG⟩
  obtain ⟨hFc, hFn⟩ := hF.prop
  have hirr : IsIrreducible F := by
    refine ⟨?_, ?_⟩
    · obtain ⟨x, hx, -⟩ := hFn 0
      exact ⟨x, hx⟩
    · intro u v hu hv ⟨a, haF, hau⟩ ⟨b, hbF, hbv⟩
      by_contra hno
      rw [not_nonempty_iff_eq_empty] at hno
      have hmin {G : Set X} (hG : G ∈ S) (hGF : G ⊆ F) : F ⊆ G := hF.2 hG hGF
      have h1 : ∃ m, F ∩ uᶜ ∩ V m = ∅ := by
        by_contra hx
        push Not at hx
        have := hmin ⟨hFc.inter hu.isClosed_compl, hx⟩ inter_subset_left haF
        exact this.2 hau
      have h2 : ∃ m, F ∩ vᶜ ∩ V m = ∅ := by
        by_contra hx
        push Not at hx
        have := hmin ⟨hFc.inter hv.isClosed_compl, hx⟩ inter_subset_left hbF
        exact this.2 hbv
      obtain ⟨m₁, hm₁⟩ := h1
      obtain ⟨m₂, hm₂⟩ := h2
      obtain ⟨y, hyF, hyV⟩ := hFn (max m₁ m₂)
      have hy1 : y ∈ V m₁ := hV (le_max_left _ _) hyV
      have hy2 : y ∈ V m₂ := hV (le_max_right _ _) hyV
      by_cases hyu : y ∈ u
      · by_cases hyv : y ∈ v
        · exact (eq_empty_iff_forall_notMem.1 hno) y ⟨hyF, hyu, hyv⟩
        · exact (eq_empty_iff_forall_notMem.1 hm₂) y ⟨⟨hyF, hyv⟩, hy2⟩
      · exact (eq_empty_iff_forall_notMem.1 hm₁) y ⟨⟨hyF, hyu⟩, hy1⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr hFc
  refine ⟨x, fun n ↦ ?_⟩
  obtain ⟨y, hyF, hyV⟩ := hFn n
  rw [← hx.def] at hyF
  obtain ⟨z, hzV, hz⟩ := mem_closure_iff.1 hyF (V n) (ho n) hyV
  rwa [mem_singleton_iff.1 hz] at hzV

/-- A quasi-sober space with a base of compact open sets is strongly Choquet. -/
theorem stronglyChoquetSpace_of_prespectral_quasiSober [PrespectralSpace X] [QuasiSober X] :
    StronglyChoquetSpace X := by
  have hex : ∀ p : X × Set X, ∃ W : Set X, p.2 ∈ 𝓝 p.1 →
      IsOpen W ∧ IsCompact W ∧ p.1 ∈ W ∧ W ⊆ p.2 := by
    intro p
    by_cases hp : p.2 ∈ 𝓝 p.1
    · obtain ⟨W, ⟨hWo, hWc⟩, hxW, hWp⟩ :=
        (PrespectralSpace.isTopologicalBasis (X := X)).mem_nhds_iff.1 hp
      exact ⟨W, fun _ ↦ ⟨hWo, hWc, hxW, hWp⟩⟩
    · exact ⟨∅, fun h ↦ (hp h).elim⟩
  choose W hW using hex
  refine ⟨fun _ _ p ↦ W p, fun n t p hp ↦ ?_, fun p hp hr ↦ ?_⟩
  · obtain ⟨ho, -, hx, hs⟩ := hW p hp
    exact ⟨ho.mem_nhds hx, hs⟩
  · have hmono : Antitone fun n ↦ W (p n) := by
      refine antitone_nat_of_succ_le fun n ↦ ?_
      exact ((hW (p (n + 1)) (hp (n + 1))).2.2.2).trans (hr n)
    obtain ⟨x, hx⟩ := exists_mem_iInter_of_antitone hmono (fun n ↦ (hW _ (hp n)).1)
      (fun n ↦ (hW _ (hp n)).2.1) (fun n ↦ ⟨(p n).1, (hW _ (hp n)).2.2.1⟩)
    exact ⟨x, fun n ↦ (hW _ (hp n)).2.2.2 (hx n)⟩

end TopologyByExample.SatM

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.WGroupEmbeddings
section _Consolidated_002

/-!
# Separable subspaces of topological `W`-groups

A separable subspace of a topological group which is a `W`-space is pseudometrizable.
The subgroup generated by a countable dense subset is countable, so it is first countable at the
identity; its closure is then first countable at the identity as well, hence a pseudometrizable
topological group.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Pointwise

namespace TopologyByExample.SatD

universe u

/-- The subgroup generated by a countable set is countable. -/
theorem countable_closure_subgroup {G : Type*} [Group G] {S : Set G} (hS : S.Countable) :
    (Subgroup.closure S : Set G).Countable := by
  have hT : (S ∪ (fun x ↦ x⁻¹) '' S).Countable := hS.union (hS.image _)
  have := hT.to_subtype
  refine (countable_range fun l : List ↥(S ∪ (fun x ↦ x⁻¹) '' S) ↦ (l.map Subtype.val).prod).mono ?_
  intro x hx
  have hx' : x ∈ Submonoid.closure (S ∪ S⁻¹) := by
    rw [← Subgroup.closure_toSubmonoid]
    exact hx
  obtain ⟨l, hl, rfl⟩ := Submonoid.exists_list_of_mem_closure hx'
  have hl' : ∀ y ∈ l, y ∈ S ∪ (fun x ↦ x⁻¹) '' S := by
    intro y hy
    rcases hl y hy with h | h
    · exact Or.inl h
    · exact Or.inr ⟨y⁻¹, h, inv_inv y⟩
  refine ⟨l.attach.map fun y ↦ ⟨y.val, hl' y.val y.property⟩, ?_⟩
  simp [List.map_map, Function.comp_def]

section Group

variable {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-- If a dense subgroup `H` of a topological group `K` is first countable at the identity
(its neighbourhood filter at `1` within `H` is countably generated), so is the closure of `H`. -/
theorem isCountablyGenerated_nhds_one_closure (H : Subgroup G)
    (h : (𝓝[(H : Set G)] (1 : G)).IsCountablyGenerated) :
    (𝓝 (1 : H.topologicalClosure)).IsCountablyGenerated := by
  obtain ⟨A, hA⟩ := (𝓝[(H : Set G)] (1 : G)).exists_antitone_basis
  have hb : (𝓝 (1 : H.topologicalClosure)).HasBasis (fun _ : ℕ ↦ True)
      (fun n ↦ Subtype.val ⁻¹' closure (A n)) := by
    rw [hasBasis_iff]
    intro t
    constructor
    · intro ht
      rw [nhds_subtype] at ht
      obtain ⟨U, hU, hUt⟩ := ht
      obtain ⟨W, hW, hWc, hWU⟩ := exists_mem_nhds_isClosed_subset hU
      obtain ⟨n, hn⟩ := hA.mem_iff.mp (mem_nhdsWithin_of_mem_nhds hW)
      exact ⟨n, trivial, (preimage_mono ((closure_minimal hn hWc).trans hWU)).trans hUt⟩
    · rintro ⟨n, -, hn⟩
      refine mem_of_superset ?_ hn
      obtain ⟨V, hVo, hV, hVA⟩ := mem_nhdsWithin.mp (hA.mem n)
      refine mem_of_superset ((hVo.preimage continuous_subtypeVal).mem_nhds hV) ?_
      intro k hk
      have hkc : (k : G) ∈ closure (H : Set G) := k.property
      exact closure_mono hVA (hVo.inter_closure ⟨hk, hkc⟩)
  exact hb.isCountablyGenerated

end Group

/-- **Separable subspaces of topological `W`-groups are pseudometrizable.** -/
theorem embedsInWGroup_separable_pseudoMetrizable {X : Type u} [TopologicalSpace X]
    [EmbedsInWGroup X] [SeparableSpace X] : PseudoMetrizableSpace X := by
  obtain ⟨G, tG, hG, hW, e, he⟩ := EmbedsInWGroup.out (X := X)
  obtain ⟨g, htg⟩ := hG.out
  let : Group G := g
  have : IsTopologicalGroup G := htg
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense X
  let H : Subgroup G := Subgroup.closure (e '' D)
  have hHc : (H : Set G).Countable := countable_closure_subgroup (hDc.image e)
  have h1 : (𝓝[(H : Set G)] (1 : G)).IsCountablyGenerated :=
    WSpace.countably_generated (1 : G) H hHc
  have h2 := isCountablyGenerated_nhds_one_closure H h1
  let : UniformSpace H.topologicalClosure := IsTopologicalGroup.rightUniformSpace _
  have h3 : (uniformity H.topologicalClosure).IsCountablyGenerated := by
    change (Filter.comap (fun p : H.topologicalClosure × H.topologicalClosure ↦ p.2 * p.1⁻¹)
      (𝓝 (1 : H.topologicalClosure))).IsCountablyGenerated
    infer_instance
  have : PseudoMetrizableSpace H.topologicalClosure := UniformSpace.pseudoMetrizableSpace
  have hmem : ∀ x, e x ∈ H.topologicalClosure := fun x ↦ by
    have : e x ∈ closure (e '' D) := he.continuous.range_subset_closure_image_dense hDd
      (mem_range_self x)
    exact closure_mono (Subgroup.subset_closure : e '' D ⊆ H) this
  let f : X → H.topologicalClosure := fun x ↦ ⟨e x, hmem x⟩
  have hf : IsEmbedding f :=
    IsEmbedding.of_comp (he.continuous.subtype_mk hmem) continuous_subtypeVal he
  exact hf.isInducing.pseudoMetrizableSpace

end TopologyByExample.SatD

end
end _Consolidated_002

end _Consolidated_003
