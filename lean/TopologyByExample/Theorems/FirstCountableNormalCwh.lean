/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner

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
