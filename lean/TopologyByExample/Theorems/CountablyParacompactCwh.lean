/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
public import TopologyByExample.Theorems.CountablyParacompactSeparation
public import TopologyByExample.Theorems.FirstCountableNormalCwh
public import TopologyByExample.Theorems.Paracompactness

/-!
# Collectionwise Hausdorffness in first-countable countably paracompact spaces from `♢`

Watson's theorem that `V = L` makes first-countable countably paracompact spaces collectionwise
Hausdorff has one place where countable paracompactness enters, and it enters only through
countable discrete families of closed sets, each of which has a locally finite open expansion.
This file carries Fleissner's diamond argument for stationary systems through with that single
input, in place of normality.

* `exists_locallyFinite_open_of_discrete_countable`: in a countably paracompact space a countable
  discrete family of closed sets has a locally finite open expansion;
* `exists_neighbourhood_assignment`: Watson's Lemma 3. Given a colouring `m` of the indices by
  natural numbers, the neighbourhoods of the members of a discrete family of compact sets can be
  chosen so that the colours met by neighbourhoods meeting a given one are controlled by a finite
  set of finite sets;
* `stationary_system_contradiction`: at a regular uncountable `κ`, under `♢` for stationary
  systems, the obstruction systems cannot all be stationary (Watson's Lemma 2(a), stationary half);
* `isPointSeparated_of_regular_countablyParacompact`: the regular-cardinal step of the induction on
  the size of a closed discrete set;
* `diamondStat_aleph_one_countablyParacompact_firstCountable_separated`: under `♢` for stationary
  systems at `ℵ₁`, in a first-countable Hausdorff countably paracompact space, every closed discrete
  set of size at most `ℵ₁` is separated by pairwise disjoint open sets;
* `exists_disjoint_nonempty_open_family_of_closedDiscrete`: the same hypotheses give, for a closed
  discrete set of regular uncountable size `κ`, a family of `κ` pairwise disjoint nonempty open
  sets. Unlike the separation theorem this needs no induction on the cardinal.

## References

* W. S. Watson, *Separation in countably paracompact spaces*, Trans. Amer. Math. Soc. 290 (1985),
  831–842, Theorem 1 with Lemmas 2(a) and 3.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Ordinal TopologicalSpace Function Order
open scoped TopologyByExample

universe u

namespace TopologyByExample.CountablyParacompactCwh

open OrdinalCombinatorics CompactHausdorff FirstCountableCwh

variable {X : Type u} [TopologicalSpace X]

/-- In a countably paracompact space, a countable discrete family of closed sets has a locally
finite open expansion. The sets `Fₙ` (the union of the members with index at least `n`) decrease
to the empty set, so by Ishikawa's characterisation they are contained in decreasing open sets whose
closures have empty intersection; the open set attached to `A i` is the one of level `e i`. -/
theorem exists_locallyFinite_open_of_discrete_countable [CountablyParacompactSpace X]
    {ι : Type*} [Countable ι] {A : ι → Set X} (hAc : ∀ i, IsClosed (A i))
    (hAd : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {i | (A i ∩ W).Nonempty}.Subsingleton) :
    ∃ U : ι → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, A i ⊆ U i) ∧ LocallyFinite U := by
  classical
  obtain ⟨e, he⟩ := exists_injective_nat ι
  let F : ℕ → Set X := fun n ↦ ⋃ i : {i : ι // n ≤ e i}, A i.val
  have hFc : ∀ n, IsClosed (F n) := fun n ↦ by
    refine isClosed_iUnion_of_discrete (fun i ↦ hAc i.val) fun x ↦ ?_
    obtain ⟨W, hW, hxW, hsub⟩ := hAd x
    exact ⟨W, hW, hxW, fun a ha b hb ↦ Subtype.ext (hsub ha hb)⟩
  have hFa : Antitone F := fun a b hab ↦ iUnion_subset fun i ↦
    subset_iUnion (fun j : {j : ι // a ≤ e j} ↦ A j.val) ⟨i.val, hab.trans i.property⟩
  have hF : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨W, hWo, hxW, hsub⟩ := hAd x
    obtain ⟨⟨i₀, hi₀⟩, hxi₀⟩ := mem_iUnion.1 (mem_iInter.1 hx 0)
    obtain ⟨⟨i₁, hi₁⟩, hxi₁⟩ := mem_iUnion.1 (mem_iInter.1 hx (e i₀ + 1))
    have hii : i₀ = i₁ := hsub ⟨x, hxi₀, hxW⟩ ⟨x, hxi₁, hxW⟩
    subst hii
    omega
  obtain ⟨G, hGo, hFG, hGa, hG⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hFc hFa hF
  refine ⟨fun i ↦ G (e i), fun i ↦ hGo _, fun i ↦ ?_, fun x ↦ ?_⟩
  · exact (subset_iUnion (fun j : {j : ι // e i ≤ e j} ↦ A j.val) ⟨i, le_rfl⟩).trans (hFG _)
  · have : ∃ k, x ∉ closure (G k) := by
      by_contra! h
      exact (eq_empty_iff_forall_notMem.1 hG) x (mem_iInter.2 h)
    obtain ⟨k, hk⟩ := this
    refine ⟨(closure (G k))ᶜ, isClosed_closure.isOpen_compl.mem_nhds hk, ?_⟩
    refine ((Set.finite_lt_nat k).preimage he.injOn).subset fun i hi ↦ ?_
    by_contra hik
    obtain ⟨y, hy1, hy2⟩ := hi
    exact hy2 (subset_closure (hGa (not_lt.1 hik) hy1))

/-- A compact set has an open neighbourhood meeting only finitely many members of a locally finite
family. -/
theorem exists_open_finite_meet_of_isCompact {ι : Type*} {F : ι → Set X} (hF : LocallyFinite F)
    {K : Set X} (hK : IsCompact K) :
    ∃ W : Set X, IsOpen W ∧ K ⊆ W ∧ {i | (F i ∩ W).Nonempty}.Finite := by
  have hnb : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {i | (F i ∩ W).Nonempty}.Finite :=
    fun x ↦ by
      obtain ⟨U, hU, hfin⟩ := hF x
      obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.1 hU
      exact ⟨W, hWo, hxW, hfin.subset fun i ⟨y, hyF, hyW⟩ ↦ ⟨y, hyF, hWU hyW⟩⟩
  choose W hWo hxW hWfin using hnb
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover W hWo fun x _ ↦ mem_iUnion.2 ⟨x, hxW x⟩
  refine ⟨⋃ x ∈ t, W x, isOpen_biUnion fun x _ ↦ hWo x, ht, ?_⟩
  refine (t.finite_toSet.biUnion fun x _ ↦ hWfin x).subset ?_
  rintro i ⟨y, hyF, hyW⟩
  obtain ⟨x, hxt, hyWx⟩ := mem_iUnion₂.1 hyW
  exact mem_iUnion₂.2 ⟨x, hxt, y, hyF, hyWx⟩

/-- In a countably paracompact Hausdorff space, a discrete family `C` of compact sets, with the
indices cut into countably many fibres of `f`, has a locally finite family of open sets `U j`
containing the compact sets of the fibre `j`. -/
theorem exists_locallyFinite_open_cover_fibres [CountablyParacompactSpace X] [T2Space X]
    {I J : Type*} [Countable J] {C : I → Set X} (hCc : ∀ β, IsCompact (C β))
    (hCdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {β : I | (C β ∩ W).Nonempty}.Subsingleton)
    (f : I → J) :
    ∃ U : J → Set X, (∀ j, IsOpen (U j)) ∧ (∀ β, C β ⊆ U (f β)) ∧ LocallyFinite U := by
  let A : J → Set X := fun j ↦ ⋃ β : {β : I // f β = j}, C β.val
  have hAc : ∀ j, IsClosed (A j) := fun j ↦ by
    refine isClosed_iUnion_of_discrete (fun β ↦ (hCc β.val).isClosed) fun x ↦ ?_
    obtain ⟨W, hW, hxW, hsub⟩ := hCdisc x
    exact ⟨W, hW, hxW, fun a ha b hb ↦ Subtype.ext (hsub ha hb)⟩
  have hAd : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {j | (A j ∩ W).Nonempty}.Subsingleton := fun x ↦ by
    obtain ⟨W, hW, hxW, hsub⟩ := hCdisc x
    refine ⟨W, hW, hxW, fun j₁ ⟨y₁, hy₁A, hy₁W⟩ j₂ ⟨y₂, hy₂A, hy₂W⟩ ↦ ?_⟩
    obtain ⟨⟨β₁, rfl⟩, hy₁⟩ := mem_iUnion.1 hy₁A
    obtain ⟨⟨β₂, rfl⟩, hy₂⟩ := mem_iUnion.1 hy₂A
    exact congrArg f (hsub ⟨y₁, hy₁, hy₁W⟩ ⟨y₂, hy₂, hy₂W⟩)
  obtain ⟨U, hUo, hAU, hUlf⟩ := exists_locallyFinite_open_of_discrete_countable hAc hAd
  exact ⟨U, hUo, fun β ↦ (subset_iUnion (fun γ : {γ : I // f γ = f β} ↦ C γ.val)
    ⟨β, rfl⟩).trans (hAU _), hUlf⟩

/-- **Watson's Lemma 3.** In a countably paracompact Hausdorff space, let `C β` be a discrete
family of compact sets with neighbourhood bases `N β ξ`, and let `m` colour the indices by natural
numbers. Then there are a neighbourhood assignment `g` and finite sets `h β` of colours such that
whenever `N β (g β)` meets `N δ (g δ)`, the colour of `δ` lies in `h β`, and for every `β` only
finitely many different sets `h δ` occur among the `δ` with `N δ (g δ)` meeting `N β (g β)`. -/
theorem exists_neighbourhood_assignment [CountablyParacompactSpace X] [T2Space X]
    {I : Type*} {C : I → Set X} {N : I → I → Set X} (hCc : ∀ β, IsCompact (C β))
    (hCdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {β : I | (C β ∩ W).Nonempty}.Subsingleton)
    (hNbase : ∀ (β : I) (O : Set X), IsOpen O → C β ⊆ O → ∃ ξ, N β ξ ⊆ O) (m : I → ℕ) :
    ∃ (g : I → I) (h : I → Finset ℕ),
      (∀ β δ, (N β (g β) ∩ N δ (g δ)).Nonempty → m δ ∈ h β) ∧
      ∀ β, {s : Finset ℕ | ∃ δ, h δ = s ∧ (N β (g β) ∩ N δ (g δ)).Nonempty}.Finite := by
  classical
  obtain ⟨U, hUo, hCU, hUlf⟩ := exists_locallyFinite_open_cover_fibres hCc hCdisc m
  choose W₀ hW₀o hCW₀ hW₀fin using fun β ↦ exists_open_finite_meet_of_isCompact hUlf (hCc β)
  let h : I → Finset ℕ := fun β ↦ (hW₀fin β).toFinset
  obtain ⟨V, hVo, hCV, hVlf⟩ := exists_locallyFinite_open_cover_fibres hCc hCdisc h
  choose W₁ hW₁o hCW₁ hW₁fin using fun β ↦ exists_open_finite_meet_of_isCompact hVlf (hCc β)
  have hO : ∀ β, IsOpen (U (m β) ∩ W₀ β ∩ V (h β) ∩ W₁ β) := fun β ↦
    (((hUo _).inter (hW₀o β)).inter (hVo _)).inter (hW₁o β)
  have hCO : ∀ β, C β ⊆ U (m β) ∩ W₀ β ∩ V (h β) ∩ W₁ β := fun β x hx ↦
    ⟨⟨⟨hCU β hx, hCW₀ β hx⟩, hCV β hx⟩, hCW₁ β hx⟩
  choose g hg using fun β ↦ hNbase β _ (hO β) (hCO β)
  refine ⟨g, h, fun β δ ⟨y, hyβ, hyδ⟩ ↦ ?_, fun β ↦ ?_⟩
  · exact (hW₀fin β).mem_toFinset.2 ⟨y, (hg δ hyδ).1.1.1, (hg β hyβ).1.1.2⟩
  · refine (hW₁fin β).subset ?_
    rintro s ⟨δ, rfl, y, hyβ, hyδ⟩
    exact ⟨y, (hg δ hyδ).1.2, (hg β hyβ).2⟩

/-! ### The stationary case -/

private lemma isRegularCardinalOrder_ord_toType {κ : Cardinal.{u}} (hreg : κ.IsRegular) :
    IsRegularCardinalOrder κ.ord.ToType :=
  ⟨by rw [Ordinal.type_toType, Ordinal.cof_toType, hreg.cof_ord]⟩

private lemma cof_ord_toType_eq {κ : Cardinal.{u}} (hreg : κ.IsRegular) :
    Order.cof κ.ord.ToType = κ := by
  rw [Ordinal.cof_toType, hreg.cof_ord]

/-- **Watson's Lemma 2(a), stationary half.** Let `κ` be regular and uncountable and assume `♢` for
stationary systems at `κ`. In a countably paracompact Hausdorff space, let `C β` (`β < κ`) be a
discrete family of compact sets with neighbourhood bases `N β ξ`. Then the obstruction sets
`{α | closure (⋃ β < α, N β (p β)) meets ⋃ γ ≥ α, C γ}` cannot be stationary for every choice `p` of
neighbourhoods. -/
theorem stationary_system_contradiction
    {κ : Cardinal.{u}} (hκinf : (ℵ₀ : Cardinal.{u}) < κ) (hreg : κ.IsRegular)
    (hdiam : DiamondForStationarySystemsAt κ)
    [T2Space X] [CountablyParacompactSpace X]
    {C : κ.ord.ToType → Set X} {N : κ.ord.ToType → κ.ord.ToType → Set X}
    (hCc : ∀ β, IsCompact (C β))
    (hCdisc : ∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      {β : κ.ord.ToType | (C β ∩ W).Nonempty}.Subsingleton)
    (hNo : ∀ β ξ, IsOpen (N β ξ)) (hCN : ∀ β ξ, C β ⊆ N β ξ)
    (hNbase : ∀ (β : κ.ord.ToType) (O : Set X), IsOpen O → C β ⊆ O → ∃ ξ, N β ξ ⊆ O)
    (hSstat : ∀ p : κ.ord.ToType → κ.ord.ToType, IsStationary
      {α : κ.ord.ToType | (closure (⋃ β : Iio α, N β.val (p β.val)) ∩
        ⋃ γ : Ici α, C γ.val).Nonempty}) :
    False := by
  classical
  let I := κ.ord.ToType
  have : IsRegularCardinalOrder I := isRegularCardinalOrder_ord_toType hreg
  have hI_cof : Order.cof I = κ := cof_ord_toType_eq hreg
  have : NoMaxOrder I := noMaxOrder_ord_toType_wf hκinf.le
  let := SuccOrder.ofLinearWellFoundedLT I
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  have : Infinite I := Cardinal.infinite_iff.2 (hIcard ▸ hκinf.le)
  -- a code for pairs (point of `I`, finite set of colours) by points of `I`
  have hcode : #(I × Finset ℕ) ≤ #I := by
    have h1 : #(I × Finset ℕ) = #I * ℵ₀ := by
      rw [Cardinal.mk_prod, Cardinal.mk_finset_of_infinite, Cardinal.mk_nat]
      simp
    rw [h1, Cardinal.mul_eq_left (hIcard ▸ hκinf.le) (hIcard ▸ hκinf.le) aleph0_ne_zero]
  obtain ⟨enc⟩ := (Cardinal.le_def _ _).1 hcode
  have : Nonempty (I × Finset ℕ) := ⟨(Classical.arbitrary I, ∅)⟩
  let dec : I → I × Finset ℕ := Function.invFun enc
  have hdec : ∀ z, dec (enc z) = z := Function.leftInverse_invFun enc.injective
  let S (p : I → I) : Set I :=
    {α : I | (closure (⋃ β : Iio α, N β.val (p β.val)) ∩ ⋃ γ : Ici α, C γ.val).Nonempty}
  let S' (c : I → I) : Set I := S fun β ↦ (dec (c β)).1
  have hS'coh : ∀ (c c' : I → I) (α : I), (∀ β < α, c β = c' β) → (α ∈ S' c ↔ α ∈ S' c') := by
    intro c c' α hEq
    have hUeq : (⋃ β : Iio α, N β.val (dec (c β.val)).1) =
        ⋃ β : Iio α, N β.val (dec (c' β.val)).1 := by
      congr 1; funext β; rw [hEq β.val β.property]
    simp only [S', S, mem_ofPred_eq, hUeq]
  have hS'stat : ∀ c : I → I, IsStationary (S' c) := fun c ↦
    hSstat (fun β ↦ (dec (c β)).1)
  obtain ⟨G, hG⟩ := hdiam S' ⟨hS'stat, hS'coh⟩
  let ga (α : I) (β : Iio α) : I := (dec (G α β)).1
  let ja (α : I) (β : Iio α) : Finset ℕ := (dec (G α β)).2
  let B (α : I) : Set X := closure (⋃ β : Iio α, N β.val (ga α β))
  have hγex : ∀ α : I, ∃ γ : I, α ≤ γ ∧
      ((B α ∩ ⋃ δ : Ici α, C δ.val).Nonempty → (B α ∩ C γ).Nonempty) := fun α ↦ by
    by_cases hne : (B α ∩ ⋃ δ : Ici α, C δ.val).Nonempty
    · obtain ⟨x, hxB, hxU⟩ := hne
      obtain ⟨⟨γ, hαγ⟩, hxC⟩ := mem_iUnion.1 hxU
      exact ⟨γ, hαγ, fun _ ↦ ⟨x, hxB, hxC⟩⟩
    · exact ⟨α, le_rfl, fun h ↦ (hne h).elim⟩
  choose γ hγ_ge hγ_hit using hγex
  let Dg : Set I := {α : I | ∀ α' < α, γ α' < α}
  have hDgClub : IsClub Dg := by
    refine ⟨?_, ?_⟩
    · intro t ht htne _ a ha α' hα'a
      obtain ⟨c, hct, hα'c, hca⟩ := ha.exists_between hα'a
      exact lt_of_lt_of_le (ht hct α' hα'c) hca
    · intro a
      have hstep_bdd : ∀ x : I, BddAbove (insert x (γ '' Iic x)) := fun x ↦ by
        by_contra hnb
        rw [← not_isCofinal_iff_bddAbove, not_not] at hnb
        have hle : Order.cof I ≤ #(insert x (γ '' Iic x) : Set I) := Order.cof_le hnb
        rw [hI_cof] at hle
        have hlt : #(insert x (γ '' Iic x) : Set I) < κ :=
          (Cardinal.mk_insert_le).trans_lt
            (Cardinal.add_lt_of_lt hκinf.le
              (Cardinal.mk_image_le.trans_lt (mk_Iic_ord_lt_wf hκinf.le x))
              (one_lt_aleph0.trans hκinf))
        exact hlt.not_ge hle
      let step (x : I) : I :=
        Order.succ (wellFounded_lt.min (upperBounds (insert x (γ '' Iic x))) (hstep_bdd x))
      have hstep_γ (x α' : I) (h : α' ≤ x) : γ α' < step x :=
        lt_of_le_of_lt
          (wellFounded_lt.min_mem _ (hstep_bdd x) (mem_insert_of_mem x ⟨α', h, rfl⟩))
          (Order.lt_succ _)
      have hbdd : BddAbove (range fun n : ℕ ↦ step^[n] a) := by
        by_contra hnb
        rw [← not_isCofinal_iff_bddAbove, not_not] at hnb
        have hle : Order.cof I ≤ #(range fun n : ℕ ↦ step^[n] a) := Order.cof_le hnb
        rw [hI_cof] at hle
        have hcnt : #(range fun n : ℕ ↦ step^[n] a) ≤ (ℵ₀ : Cardinal.{u}) :=
          Cardinal.le_aleph0_iff_set_countable.2 (countable_range _)
        exact hκinf.not_ge (hle.trans hcnt)
      let Ubs : Set I := upperBounds (range fun n : ℕ ↦ step^[n] a)
      let l : I := wellFounded_lt.min Ubs hbdd
      have hlub : IsLUB (range fun n : ℕ ↦ step^[n] a) l :=
        ⟨wellFounded_lt.min_mem Ubs hbdd,
         fun x hx ↦ le_of_not_gt (wellFounded_lt.not_lt_min Ubs hx)⟩
      refine ⟨l, fun α' hα'l ↦ ?_, hlub.1 ⟨0, rfl⟩⟩
      obtain ⟨_, ⟨n, rfl⟩, hα'n, _⟩ := hlub.exists_between hα'l
      exact lt_of_lt_of_le (hstep_γ (step^[n] a) α' hα'n.le)
        (by simpa only [Function.iterate_succ_apply'] using hlub.1 ⟨n + 1, rfl⟩)
  have hγ_inj : InjOn γ Dg := fun α₁ h₁ α₂ h₂ hEq ↦ by
    rcases lt_trichotomy α₁ α₂ with hlt | rfl | hgt
    · exact ((lt_of_lt_of_le (h₂ α₁ hlt) (hγ_ge α₂)).ne hEq).elim
    · rfl
    · exact ((lt_of_lt_of_le (h₁ α₂ hgt) (hγ_ge α₁)).ne hEq.symm).elim
  -- the colours met by the neighbourhoods near a point `V`, according to the guess at `α`
  let J (α : I) (V : Set X) : Set ℕ :=
    {n | ∃ β : Iio α, (N β.val (ga α β) ∩ V).Nonempty ∧ n ∈ ja α β}
  let goodN (α : I) : Set ℕ := {n | ∃ (x : X) (V : Set X), x ∈ B α ∩ C (γ α) ∧ IsOpen V ∧
    x ∈ V ∧ (J α V).Finite ∧ n ∉ J α V}
  let m : I → ℕ := fun δ ↦
    if h : ∃ n, ∃ α ∈ Dg, γ α = δ ∧ n ∈ goodN α then h.choose else 0
  obtain ⟨g, h, hgh1, hgh2⟩ := exists_neighbourhood_assignment hCc hCdisc hNbase m
  let p : I → I := fun β ↦ enc (g β, h β)
  obtain ⟨α, ⟨hαS, hαg⟩, hαD⟩ := hG p hDgClub
  have hαdec : ∀ β : Iio α, dec (G α β) = (g β.val, h β.val) := fun β ↦ by
    rw [← hαg β]; exact hdec _
  have hga : ∀ β : Iio α, ga α β = g β.val := fun β ↦ by simp only [ga, hαdec β]
  have hja : ∀ β : Iio α, ja α β = h β.val := fun β ↦ by simp only [ja, hαdec β]
  have hBne : (B α ∩ ⋃ δ : Ici α, C δ.val).Nonempty := by
    have hEq : (⋃ β : Iio α, N β.val (ga α β)) =
        ⋃ β : Iio α, N β.val (dec (p β.val)).1 := by
      congr 1; funext β; simp only [ga, p, hdec, ← hαg β]
    rw [show B α = closure (⋃ β : Iio α, N β.val (dec (p β.val)).1) from by simp only [B, hEq]]
    exact hαS
  obtain ⟨x, hxB, hxC⟩ := hγ_hit α hBne
  set δ := γ α with hδ
  -- `α` is good
  have hJfin : (J α (N δ (g δ))).Finite := by
    refine ((hgh2 δ).biUnion fun s _ ↦ s.finite_toSet).subset ?_
    rintro n ⟨β, ⟨y, hy1, hy2⟩, hn⟩
    rw [hga β] at hy1
    rw [hja β] at hn
    exact mem_iUnion₂.2 ⟨h β.val, ⟨β.val, rfl, y, hy2, hy1⟩, hn⟩
  obtain ⟨b, hb⟩ := hJfin.bddAbove
  have hgood : b + 1 ∈ goodN α :=
    ⟨x, N δ (g δ), ⟨hxB, hxC⟩, hNo _ _, hCN _ _ hxC, hJfin, fun hmem ↦ by
      have := hb hmem
      omega⟩
  have hex : ∃ n, ∃ α' ∈ Dg, γ α' = δ ∧ n ∈ goodN α' := ⟨b + 1, α, hαD, rfl, hgood⟩
  have hm : m δ = hex.choose := by simp only [m, hex, ↓reduceDIte]
  obtain ⟨α', hα'D, hα'δ, hmgood⟩ := hex.choose_spec
  have hα'α : α' = α := hγ_inj hα'D hαD hα'δ
  subst hα'α
  rw [← hm] at hmgood
  obtain ⟨x', V', ⟨hx'B, hx'C⟩, hV'o, hx'V', -, hnot⟩ := hmgood
  obtain ⟨y, ⟨hyV', hyN⟩, hyU⟩ := mem_closure_iff.1 hx'B (V' ∩ N δ (g δ))
    (hV'o.inter (hNo _ _)) ⟨hx'V', hCN _ _ hx'C⟩
  obtain ⟨β, hyβ⟩ := mem_iUnion.1 hyU
  have hmδ : m δ ∈ h β.val := hgh1 β.val δ ⟨y, (hga β) ▸ hyβ, hyN⟩
  exact hnot ⟨β, ⟨y, hyβ, hyV'⟩, (hja β).symm ▸ hmδ⟩

/-! ### Assembling the data from a closed discrete set -/

/-- A closed discrete set `D` in a first-countable space, numbered injectively by `κ.ord.ToType`,
gives a discrete family `C` of singletons (and empty sets) with countable neighbourhood bases
`N β ξ`, indexed along `κ.ord.ToType` by listing a countable base at each point against a
surjection onto `ℕ`. -/
theorem exists_family_of_closedDiscrete {κ : Cardinal.{u}} (hκinf : (ℵ₀ : Cardinal.{u}) < κ)
    [FirstCountableTopology X] {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D)
    (inj : D ↪ κ.ord.ToType) :
    ∃ (C : κ.ord.ToType → Set X) (N : κ.ord.ToType → κ.ord.ToType → Set X),
      (∀ d : D, C (inj d) = {(d : X)}) ∧ (∀ β, (¬ ∃ d : D, inj d = β) → C β = ∅) ∧
      (∀ β, IsCompact (C β)) ∧
      (∀ x : X, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
        {β : κ.ord.ToType | (C β ∩ W).Nonempty}.Subsingleton) ∧
      (∀ β ξ, IsOpen (N β ξ)) ∧ (∀ β ξ, C β ⊆ N β ξ) ∧
      (∀ (β : κ.ord.ToType) (O : Set X), IsOpen O → C β ⊆ O → ∃ ξ, N β ξ ⊆ O) := by
  classical
  let I := κ.ord.ToType
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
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
  have hC_empty (β : I) (h : ¬ ∃ d : D, inj d = β) : C β = ∅ := dite_eq_right h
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
  exact ⟨C, N, hC_inj, hC_empty, hCc, hCdisc, hNo, hCN, hNbase⟩

/-! ### The regular-cardinal step and the separation theorem at `ℵ₁` -/

/-- **Fleissner's step at a regular cardinal, for countably paracompact spaces** (Watson, Lemma
2(a)): under `♢` for stationary systems at a regular uncountable `κ`, if in a first-countable
Hausdorff countably paracompact space every closed discrete set of size `< κ` is point-separated,
then so is every closed discrete set of size `≤ κ`. -/
theorem isPointSeparated_of_regular_countablyParacompact {κ : Cardinal.{u}}
    (hκinf : (ℵ₀ : Cardinal.{u}) < κ) (hreg : κ.IsRegular)
    (hdiam : DiamondForStationarySystemsAt κ) [T2Space X] [CountablyParacompactSpace X]
    [FirstCountableTopology X]
    (h_lt : ∀ D' : Set X, IsClosed D' → IsDiscrete D' → #D' < κ → IsPointSeparated D')
    {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D) (hD : #D ≤ κ) : IsPointSeparated D := by
  classical
  let I := κ.ord.ToType
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  obtain ⟨inj⟩ := (Cardinal.le_def _ _).1 (hIcard ▸ hD : #D ≤ #I)
  obtain ⟨C, N, hC_inj, hC_empty, hCc, hCdisc, hNo, hCN, hNbase⟩ :=
    exists_family_of_closedDiscrete hκinf hDc hDd inj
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
    have hmem (β : s) (h : ∃ d : D, inj d = β.val) : (h.choose : X) ∈ D' :=
      ⟨h.choose, show inj h.choose ∈ s by rw [h.choose_spec]; exact β.property, rfl⟩
    refine ⟨fun β ↦ if h : ∃ d : D, inj d = β.val then U h.choose else ∅,
      fun β ↦ ?_, fun β ↦ ?_, fun β₁ β₂ hne ↦ ?_⟩
    · dsimp only; split_ifs with h
      · exact (hU _ (hmem β h)).1
      · exact isOpen_empty
    · dsimp only; split_ifs with h
      · have hCβ := hC_inj h.choose
        rw [h.choose_spec] at hCβ
        rw [hCβ]
        exact singleton_subset_iff.2 (hU _ (hmem β h)).2
      · exact (hC_empty _ h).subset
    · dsimp only; split_ifs with h₁ h₂
      · refine hUdisj (hmem β₁ h₁) (hmem β₂ h₂) fun heq ↦ hne (Subtype.ext ?_)
        rw [← h₁.choose_spec, ← h₂.choose_spec, Subtype.ext heq]
      all_goals simp
  by_cases hSstat : ∀ p : I → I, IsStationary
      {α : I | (closure (⋃ β : Iio α, N β.val (p β.val)) ∩ ⋃ γ : Ici α, C γ.val).Nonempty}
  · exact (stationary_system_contradiction hκinf hreg hdiam hCc hCdisc hNo hCN hNbase
      hSstat).elim
  · push Not at hSstat
    obtain ⟨p, hpnot⟩ := hSstat
    obtain ⟨O, hOo, hCO, hOdisj⟩ :=
      cwnCompact_regular_nonstationary_sep hκinf h_lt' hNo hCN hpnot
    refine isPointSeparated_of_subtype (U := fun d ↦ O (inj d)) (fun d ↦ ⟨hOo _, ?_⟩)
      fun a b hab ↦ hOdisj (inj.injective.ne hab)
    exact hCO (inj d) (by rw [hC_inj]; rfl)

/-- **Watson's theorem at `ℵ₁`.** Under `♢` for stationary systems at `ℵ₁`, in a first-countable
Hausdorff countably paracompact space every closed discrete set of size at most `ℵ₁` is separated
by pairwise disjoint open sets. Countable closed discrete sets are separated in ZFC. -/
theorem diamondStat_aleph_one_countablyParacompact_firstCountable_separated
    (hdiam : DiamondForStationarySystemsAt (ℵ₁ : Cardinal.{u})) [T2Space X]
    [CountablyParacompactSpace X] [FirstCountableTopology X]
    {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D) (hD : #D ≤ ℵ₁) :
    ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ (x : X) ∈ U x) ∧
      Pairwise fun x y ↦ Disjoint (U x) (U y) := by
  have hps : IsPointSeparated D :=
    isPointSeparated_of_regular_countablyParacompact Cardinal.aleph0_lt_aleph_one
      Cardinal.isRegular_aleph_one hdiam
      (fun D' hD'c hD'd hD'card ↦ by
        have : DiscreteTopology D' := isDiscrete_iff_discreteTopology.1 hD'd
        obtain ⟨U, hU, hUdisj⟩ :=
          CountablyParacompactSpace.exists_pairwise_disjoint_of_countable hD'c
            (Cardinal.le_aleph0_iff_set_countable.1 (Cardinal.lt_aleph_one_iff.1 hD'card))
        exact isPointSeparated_of_subtype hU hUdisj) hDc hDd hD
  obtain ⟨U, hU, hdisj⟩ := hps
  exact ⟨fun x ↦ U x, fun x ↦ hU x x.property,
    fun x y hxy ↦ hdisj x.property y.property (Subtype.val_injective.ne hxy)⟩

/-! ### Large families of disjoint open sets -/

/-- **Watson's Lemma 2(a), extent form.** Let `κ` be regular and uncountable and assume `♢` for
stationary systems at `κ`. In a first-countable Hausdorff countably paracompact space, a closed
discrete set of size `κ` yields `κ` pairwise disjoint nonempty open sets. In contrast with the
separation theorem, no induction hypothesis is needed: at a club of stages not met by the
obstruction system, the open set cut out at stage `δ` is nonempty and misses all later ones. -/
theorem exists_disjoint_nonempty_open_family_of_closedDiscrete {κ : Cardinal.{u}}
    (hκinf : (ℵ₀ : Cardinal.{u}) < κ) (hreg : κ.IsRegular)
    (hdiam : DiamondForStationarySystemsAt κ) [T2Space X] [CountablyParacompactSpace X]
    [FirstCountableTopology X] {D : Set X} (hDc : IsClosed D) (hDd : IsDiscrete D)
    (hD : #D = κ) :
    ∃ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) ∧ 𝒰.PairwiseDisjoint id ∧ #𝒰 = κ := by
  classical
  let I := κ.ord.ToType
  have hIcard : #I = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
  obtain ⟨e⟩ : Nonempty (I ≃ D) := Cardinal.eq.1 (hIcard.trans hD.symm)
  let inj : D ↪ I := e.symm.toEmbedding
  obtain ⟨C, N, hC_inj, hC_empty, hCc, hCdisc, hNo, hCN, hNbase⟩ :=
    exists_family_of_closedDiscrete hκinf hDc hDd inj
  have hCne (β : I) : (C β).Nonempty := by
    have := hC_inj (e β)
    have h2 : inj (e β) = β := e.symm_apply_apply β
    rw [h2] at this
    rw [this]
    exact singleton_nonempty _
  have : NoMaxOrder I := noMaxOrder_ord_toType_wf hκinf.le
  let := SuccOrder.ofLinearWellFoundedLT I
  have hI_cof : Order.cof I = κ := cof_ord_toType_eq hreg
  by_cases hSstat : ∀ p : I → I, IsStationary
      {α : I | (closure (⋃ β : Iio α, N β.val (p β.val)) ∩ ⋃ γ : Ici α, C γ.val).Nonempty}
  · exact (stationary_system_contradiction hκinf hreg hdiam hCc hCdisc hNo hCN hNbase
      hSstat).elim
  · push Not at hSstat
    obtain ⟨p, hpnot⟩ := hSstat
    obtain ⟨E, hEclub, hEdisj⟩ := not_isStationary_iff.1 hpnot
    let O (δ : I) : Set X := N δ (p δ) \ closure (⋃ β : Iio δ, N β.val (p β.val))
    have hOo (δ : I) : IsOpen (O δ) := (hNo _ _).sdiff isClosed_closure
    have hOne (δ : I) (hδ : δ ∈ E) : (O δ).Nonempty := by
      obtain ⟨x, hx⟩ := hCne δ
      refine ⟨x, hCN _ _ hx, fun hxcl ↦ ?_⟩
      exact disjoint_left.1 hEdisj ⟨x, hxcl, mem_iUnion.2 ⟨⟨δ, Set.mem_Ici.2 le_rfl⟩, hx⟩⟩ hδ
    have hOdisj : ∀ δ ∈ E, ∀ δ' ∈ E, δ < δ' → Disjoint (O δ) (O δ') := by
      intro δ _ δ' _ hlt
      refine disjoint_left.2 fun x hx hx' ↦ hx'.2 (subset_closure ?_)
      exact mem_iUnion.2 ⟨⟨δ, hlt⟩, hx.1⟩
    have hOinj : InjOn O E := by
      intro δ hδ δ' hδ' heq
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · obtain ⟨x, hx⟩ := hOne δ hδ
        exact disjoint_left.1 (hOdisj δ hδ δ' hδ' hlt) hx (heq ▸ hx)
      · obtain ⟨x, hx⟩ := hOne δ' hδ'
        exact disjoint_left.1 (hOdisj δ' hδ' δ hδ hgt) hx (heq ▸ hx)
    have hEcard : #E = κ := by
      refine le_antisymm (hIcard ▸ Cardinal.mk_set_le E) ?_
      have := Order.cof_le hEclub.isCofinal
      rwa [hI_cof] at this
    refine ⟨O '' E, ?_, ?_, ?_⟩
    · rintro _ ⟨δ, hδ, rfl⟩
      exact ⟨hOo δ, hOne δ hδ⟩
    · rintro _ ⟨δ, hδ, rfl⟩ _ ⟨δ', hδ', rfl⟩ hne
      have hne' : δ ≠ δ' := fun h ↦ hne (h ▸ rfl)
      rcases lt_or_gt_of_ne hne' with hlt | hgt
      · exact hOdisj δ hδ δ' hδ' hlt
      · exact (hOdisj δ' hδ' δ hδ hgt).symm
    · rw [Cardinal.mk_image_eq_of_injOn _ _ hOinj, hEcard]

end TopologyByExample.CountablyParacompactCwh
