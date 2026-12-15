/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Order.Zorn
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Spaces.OmegaOne

/-!
# Countable spread, locally finite families and hereditary separability

In a space of countable spread every locally finite family of nonempty sets is countable. Hence
a space of countable spread with a σ-locally finite network has a countable network, and is
hereditarily separable. A locally countable space of countable spread is hereditarily separable.
A space with the countable chain condition all of whose subspaces are paracompact has countable
spread.

The main combinatorial input is a free-set lemma for set mappings of finite order on an uncountable
set (proved with a maximal partial colouring), and a free-set lemma on `ω₁` for countable
set mappings that only point upwards.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.SatG

universe u

/-- A set mapping `F` on an uncountable set with `|F a| ≤ n` for every `a` has an uncountable free
set `D`: no member of `D` is sent to another member of `D`. -/
theorem exists_free_of_card_le {α : Type*} (hα : ¬ (univ : Set α).Countable) (n : ℕ)
    (F : α → Set α) (hF : ∀ a, (F a).Finite ∧ (F a).ncard ≤ n) :
    ∃ D : Set α, ¬ D.Countable ∧ ∀ x ∈ D, ∀ y ∈ D, x ≠ y → y ∉ F x := by
  classical
  let R (p q : α × Fin (n + 1)) : Prop := p.1 ≠ q.1 ∧ (p.2 = q.2 → q.1 ∉ F p.1)
  obtain ⟨s, hs⟩ := zorn_subset {s : Set (α × Fin (n + 1)) | s.Pairwise R} fun t ht hd =>
    ⟨⋃₀ t, (pairwise_sUnion hd.directedOn).2 ht, fun _ hu => subset_sUnion_of_mem hu⟩
  have hinj : InjOn Prod.fst s := fun p hp q hq he =>
    by_contra fun hne => (hs.1 hp hq hne).1 he
  have hDnc : ¬ (Prod.fst '' s).Countable := by
    intro hDc
    have hL : (⋃ y ∈ Prod.fst '' s, F y).Countable :=
      hDc.biUnion fun y _ => (hF y).1.countable
    obtain ⟨x, hx⟩ : ∃ x, x ∉ Prod.fst '' s ∪ ⋃ y ∈ Prod.fst '' s, F y := by
      by_contra! h
      exact hα ((hDc.union hL).mono fun a _ => h a)
    have hxD : x ∉ Prod.fst '' s := fun h => hx (Or.inl h)
    have hxL : ∀ y ∈ Prod.fst '' s, x ∉ F y := fun y hy hxy =>
      hx (Or.inr (mem_biUnion hy hxy))
    set T : Set (α × Fin (n + 1)) := {q | q ∈ s ∧ q.1 ∈ F x} with hT
    have hTfin : T.Finite :=
      Set.Finite.of_finite_image ((hF x).1.subset (by rintro _ ⟨q, hq, rfl⟩; exact hq.2))
        (hinj.mono fun q (hq : q ∈ T) => hq.1)
    have hTcard : T.ncard ≤ n :=
      (Set.ncard_le_ncard_of_injOn Prod.fst (fun (q : α × Fin (n + 1)) (hq : q ∈ T) => hq.2)
        (hinj.mono fun q (hq : q ∈ T) => hq.1)
        (hF x).1).trans (hF x).2
    obtain ⟨i, hi⟩ : ∃ i : Fin (n + 1), i ∉ Prod.snd '' T := by
      by_contra! h
      have : (univ : Set (Fin (n + 1))) ⊆ Prod.snd '' T := fun i _ => h i
      have h1 := Set.ncard_le_ncard this (hTfin.image _)
      have h2 := Set.ncard_image_le (f := Prod.snd) hTfin
      simp only [ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin] at h1
      omega
    have good : (insert (x, i) s).Pairwise R := by
      rintro p (rfl | hp) q (rfl | hq) hne
      · exact (hne rfl).elim
      · refine ⟨fun he => hxD ⟨q, hq, he.symm⟩, fun he hqF => hi ⟨q, ⟨hq, hqF⟩, he.symm⟩⟩
      · refine ⟨fun he => hxD ⟨p, hp, he⟩, fun _ hxp => hxL _ ⟨p, hp, rfl⟩ hxp⟩
      · exact hs.1 hp hq hne
    exact hxD ⟨(x, i), hs.2 good (subset_insert _ _) (mem_insert _ _), rfl⟩
  have : ∃ i : Fin (n + 1), ¬ {x | (x, i) ∈ s}.Countable := by
    by_contra! h
    refine hDnc ((countable_iUnion h).mono ?_)
    rintro _ ⟨⟨a, i⟩, hp, rfl⟩
    exact mem_iUnion.2 ⟨i, hp⟩
  obtain ⟨i, hi⟩ := this
  refine ⟨_, hi, fun x hx y hy hne => ?_⟩
  exact (hs.1 hx hy (fun h => hne (congrArg Prod.fst h))).2 rfl

/-- A set mapping of finite order on an uncountable set has an uncountable free set. -/
theorem exists_free_of_finite {α : Type*} (hα : ¬ (univ : Set α).Countable) (F : α → Set α)
    (hF : ∀ a, (F a).Finite) :
    ∃ D : Set α, ¬ D.Countable ∧ ∀ x ∈ D, ∀ y ∈ D, x ≠ y → y ∉ F x := by
  have : ∃ n : ℕ, ¬ {a | (F a).ncard = n}.Countable := by
    by_contra! h
    refine hα ((countable_iUnion h).mono fun a _ => mem_iUnion.2 ⟨(F a).ncard, rfl⟩)
  obtain ⟨n, hn⟩ := this
  let A : Set α := {a | (F a).ncard = n}
  have hA : ¬ (univ : Set A).Countable := by
    rw [countable_univ_iff, countable_coe_iff]; exact hn
  obtain ⟨D, hD, hfree⟩ := exists_free_of_card_le hA n (fun b => Subtype.val ⁻¹' F b.val)
    fun b => ⟨(hF b.val).preimage Subtype.val_injective.injOn,
      ((Set.ncard_le_ncard_of_injOn Subtype.val (fun a ha => ha) Subtype.val_injective.injOn
        (hF b.val))).trans b.property.le⟩
  refine ⟨Subtype.val '' D, fun hc => hD ?_, ?_⟩
  · exact (hc.preimage Subtype.val_injective).mono (subset_preimage_image _ _)
  · rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hne
    exact hfree a ha b hb (fun h => hne (congrArg Subtype.val h))

variable {X : Type u} [TopologicalSpace X]

/-- In a space of countable spread, every locally finite family of nonempty sets is countable. -/
theorem countable_of_locallyFinite [CountableSpread X] {ι : Type*} {f : ι → Set X}
    (hf : LocallyFinite f) (hne : ∀ i, (f i).Nonempty) : Countable ι := by
  by_contra hι
  choose x hx using hne
  choose t ht hfin using fun i => hf (x i)
  obtain ⟨D, hD, hfree⟩ := exists_free_of_finite (α := ι) (by rwa [countable_univ_iff])
    (fun i => {j | (f j ∩ t i).Nonempty}) hfin
  refine hD (countable_coe_iff.mp (CountableSpread.countable_index (fun d : D => x d)
    (fun d => interior (t d)) (fun _ => isOpen_interior) ?_))
  intro i j
  refine ⟨fun h => ?_, fun h => h ▸ mem_interior_iff_mem_nhds.2 (ht i)⟩
  by_contra hne'
  exact hfree i i.property j j.property (fun h => hne' (Subtype.ext h))
    ⟨x j, hx j, interior_subset h⟩

/-- A space of countable spread with a σ-locally finite network has a countable network, hence is
hereditarily separable. -/
theorem countableSpread_sigmaLocallyFiniteNetwork_hereditarilySeparable [CountableSpread X]
    [SigmaLocallyFiniteNetwork X] : HereditarilySeparableSpace X := by
  obtain ⟨B, hn, hfB⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  have hc : (⋃ n, {b ∈ B n | b.Nonempty}).Countable := by
    refine countable_iUnion fun n => ?_
    have hlf : LocallyFinite (fun b : {b ∈ B n | b.Nonempty} => (b : Set X)) :=
      (hfB n).comp_injective (f := fun b : B n => (b : Set X))
        (g := fun b : {b ∈ B n | b.Nonempty} => (⟨b.val, b.property.1⟩ : B n))
        (fun a b h => Subtype.ext (by simpa using congrArg Subtype.val h))
    exact countable_coe_iff.mp (countable_of_locallyFinite hlf fun b => b.property.2)
  have : CountableNetwork X := ⟨⟨_, hc, fun x U hU hx => by
    obtain ⟨A, hA, hxA, hAU⟩ := hn x U hU hx
    obtain ⟨m, hm⟩ := mem_iUnion.1 hA
    exact ⟨A, mem_iUnion.2 ⟨m, hm, ⟨x, hxA⟩⟩, hxA, hAU⟩⟩⟩
  exact CountableNetwork.hereditarilySeparable

/-- A set mapping on `ω₁` with countable values lying strictly above the argument has an
uncountable free set. -/
theorem exists_free_forward (F : OmegaOne → Set OmegaOne) (hc : ∀ a, (F a).Countable)
    (hfw : ∀ a, F a ⊆ Ioi a) :
    ∃ D : Set OmegaOne, ¬ D.Countable ∧ ∀ x ∈ D, ∀ y ∈ D, x ≠ y → y ∉ F x := by
  obtain ⟨D, hD⟩ := zorn_subset
    {D : Set OmegaOne | ∀ x ∈ D, ∀ y ∈ D, x ≠ y → y ∉ F x} fun c hcS hch => by
    refine ⟨⋃₀ c, ?_, fun s hs => subset_sUnion_of_mem hs⟩
    rintro x ⟨s, hs, hx⟩ y ⟨t, ht, hy⟩ hne
    rcases hch.total hs ht with h | h
    · exact hcS ht x (h hx) y hy hne
    · exact hcS hs x hx y (h hy) hne
  refine ⟨D, fun hDc => ?_, hD.1⟩
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hDc.union (hDc.biUnion fun d _ => hc d))
  obtain ⟨a, hab⟩ := exists_gt b
  have haD : a ∉ D := fun h => (hb (Or.inl h)).not_gt hab
  have hgood : ∀ x ∈ D, x < a ∧ a ∉ F x := fun x hx =>
    ⟨(hb (Or.inl hx)).trans_lt hab, fun h => (hb (Or.inr (mem_biUnion hx h))).not_gt hab⟩
  have hins : ∀ x ∈ insert a D, ∀ y ∈ insert a D, x ≠ y → y ∉ F x := by
    rintro x (rfl | hx) y (rfl | hy) hne
    · exact (hne rfl).elim
    · exact fun h => (hgood y hy).1.not_gt (hfw _ h)
    · exact (hgood x hx).2
    · exact hD.1 x hx y hy hne
  exact haD (hD.2 hins (subset_insert _ _) (mem_insert _ _))

/-- Choosing a point outside the closure of a countable subset of a nonseparable subspace. -/
theorem exists_mem_not_mem_closure {S : Set X} (hS : ¬ SeparableSpace S) {T : Set X}
    (hTS : T ⊆ S) (hT : T.Countable) : ∃ p ∈ S, p ∉ closure T := by
  by_contra! h
  refine hS ⟨⟨Subtype.val ⁻¹' T, hT.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_closure_eq, IsInducing.subtypeVal.closure_eq_preimage_closure_image,
    Subtype.image_preimage_coe, inter_eq_right.2 hTS]
  exact eq_univ_of_forall fun p => h p.val p.property

/-- A locally countable space of countable spread is hereditarily separable. -/
theorem countableSpread_locallyCountable_hereditarilySeparable [CountableSpread X]
    [LocallyCountableSpace X] : HereditarilySeparableSpace X := by
  classical
  refine ⟨fun S => ?_⟩
  by_contra hS
  obtain ⟨p0, -⟩ : S.Nonempty := by
    by_contra h
    exact hS ⟨⟨∅, countable_empty, fun p => absurd ⟨p, p.property⟩ h⟩⟩
  have hg : ∀ T : Set X, ∃ p : X, T ⊆ S → T.Countable → p ∈ S ∧ p ∉ closure T := by
    intro T
    by_cases h : T ⊆ S ∧ T.Countable
    · obtain ⟨p, hp⟩ := exists_mem_not_mem_closure hS h.1 h.2
      exact ⟨p, fun _ _ => hp⟩
    · exact ⟨p0, fun h1 h2 => (h ⟨h1, h2⟩).elim⟩
  choose g hg using hg
  let y : OmegaOne → X := WellFounded.fix wellFounded_lt fun α ih =>
    g (range fun β : Iio α => ih β.val β.property)
  have hy : ∀ α, y α = g (y '' Iio α) := fun α => by
    change WellFounded.fix _ _ α = _
    rw [WellFounded.fix_eq]
    congr 1
    ext p
    simp [y]
  have hmem : ∀ α, y α ∈ S ∧ y α ∉ closure (y '' Iio α) := by
    intro α
    induction α using WellFoundedLT.induction with
    | _ α ih =>
      rw [hy α]
      refine hg _ ?_ ((OmegaOne.countable_Iio α).image y)
      rintro _ ⟨β, hβ, rfl⟩
      exact (ih β hβ).1
  have hinj : Function.Injective y := by
    have hlt : ∀ α β, β < α → y β ≠ y α := fun α β h he =>
      (hmem α).2 (subset_closure ⟨β, h, he⟩)
    intro a b h
    rcases lt_trichotomy a b with h' | h' | h'
    · exact (hlt b a h' h).elim
    · exact h'
    · exact (hlt a b h' h.symm).elim
  choose N hN hNc using fun x : X => LocallyCountableSpace.out x
  let V : OmegaOne → Set X := fun α =>
    interior (N (y α)) ∩ (closure (y '' Iio α))ᶜ
  have hVo : ∀ α, IsOpen (V α) := fun α => isOpen_interior.inter isClosed_closure.isOpen_compl
  have hVm : ∀ α, y α ∈ V α := fun α =>
    ⟨mem_interior_iff_mem_nhds.2 (hN _), (hmem α).2⟩
  have hVc : ∀ α, (V α).Countable := fun α =>
    (hNc _).mono (inter_subset_left.trans interior_subset)
  obtain ⟨D, hD, hfree⟩ := exists_free_forward (fun α => {β | α < β ∧ y β ∈ V α})
    (fun α => ((hVc α).preimage hinj).mono fun β hβ => hβ.2) (fun α β hβ => hβ.1)
  refine hD (countable_coe_iff.mp (CountableSpread.countable_index (fun d : D => y d)
    (fun d => V d) (fun d => hVo d) ?_))
  intro i j
  refine ⟨fun h => ?_, fun h => h ▸ hVm i⟩
  by_contra hne
  rcases lt_or_gt_of_ne (fun h => hne (Subtype.ext h) : (i : OmegaOne) ≠ j) with hlt | hlt
  · exact hfree i i.property j j.property (fun h => hne (Subtype.ext h)) ⟨hlt, h⟩
  · exact h.2 (subset_closure ⟨j, hlt, rfl⟩)

/-- In a space with the countable chain condition, every locally finite family of nonempty open
sets is countable. -/
theorem countable_of_locallyFinite_of_ccc
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) {ι : Type*} {v : ι → Set X} (hv : ∀ i, IsOpen (v i) ∧ (v i).Nonempty)
    (hf : LocallyFinite v) : Countable ι := by
  let G : Set (Set X) := {V | IsOpen V ∧ V.Nonempty ∧ {i | (V ∩ v i).Nonempty}.Finite}
  obtain ⟨M, hM⟩ := zorn_subset {M : Set (Set X) | M ⊆ G ∧ M.PairwiseDisjoint id} fun c hc hch => by
    refine ⟨⋃₀ c, ⟨sUnion_subset fun M hMc => (hc hMc).1, ?_⟩,
      fun M hMc => subset_sUnion_of_mem hMc⟩
    intro U₁ hU₁ U₂ hU₂ hne
    rcases mem_sUnion.1 hU₁ with ⟨M₁, hM₁, h₁⟩
    rcases mem_sUnion.1 hU₂ with ⟨M₂, hM₂, h₂⟩
    rcases hch.total hM₁ hM₂ with h | h
    · exact (hc hM₂).2 (h h₁) h₂ hne
    · exact (hc hM₁).2 h₁ (h h₂) hne
  have hMc : M.Countable := hccc M (fun s hs => ⟨(hM.1.1 hs).1, (hM.1.1 hs).2.1⟩) hM.1.2
  have hdense : ∀ i, ∃ m ∈ M, (m ∩ v i).Nonempty := by
    intro i
    by_contra! hi
    have hi' : ∀ m ∈ M, ¬ (m ∩ v i).Nonempty := fun m hm => not_nonempty_iff_eq_empty.2 (hi m hm)
    obtain ⟨p, hp⟩ := (hv i).2
    obtain ⟨t, ht, hfin⟩ := hf p
    have hVG : v i ∩ interior t ∈ G :=
      ⟨(hv i).1.inter isOpen_interior, ⟨p, hp, mem_interior_iff_mem_nhds.2 ht⟩,
        hfin.subset fun j ⟨q, hq⟩ => ⟨q, hq.2, interior_subset hq.1.2⟩⟩
    have hins : insert (v i ∩ interior t) M ∈
        {M : Set (Set X) | M ⊆ G ∧ M.PairwiseDisjoint id} := by
      refine ⟨insert_subset hVG hM.1.1, hM.1.2.insert fun m hm _ => ?_⟩
      refine disjoint_left.2 fun a ha ham => ?_
      exact hi' m hm ⟨a, ham, ha.1⟩
    have hVM : v i ∩ interior t ∈ M := hM.2 hins (subset_insert _ _) (mem_insert _ _)
    exact hi' _ hVM ⟨p, ⟨hp, mem_interior_iff_mem_nhds.2 ht⟩, hp⟩
  refine countable_univ_iff.1 ((hMc.biUnion fun m hm => (hM.1.1 hm).2.2.countable).mono ?_)
  intro i _
  obtain ⟨m, hm, hmi⟩ := hdense i
  exact mem_biUnion hm hmi

/-- A space with the countable chain condition in which every subspace is paracompact has
countable spread. -/
theorem ccc_hereditarilyParacompact_countableSpread
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) [HereditarilyParacompactSpace X] : CountableSpread X := by
  refine ⟨fun s hs => ?_⟩
  rw [isDiscrete_iff_forall_mem_exists_isOpen] at hs
  choose O hO hOs using hs
  let Y : Set X := ⋃ p : s, O p p.property
  have hYo : IsOpen Y := isOpen_iUnion fun p => hO p p.property
  have := HereditarilyParacompactSpace.out Y
  have hpt : ∀ (p : s) (k : s), (p : X) ∈ O k k.property → k = p := fun p k h => by
    have : (p : X) ∈ O k k.property ∩ s := ⟨h, p.property⟩
    rw [hOs k k.property] at this
    exact Subtype.ext this.symm
  obtain ⟨v, hvo, hvc, hvf, hvs⟩ := precise_refinement (X := Y)
    (fun p : s => Subtype.val ⁻¹' O p p.property)
    (fun p => (hO p p.property).preimage continuous_subtypeVal)
    (eq_univ_of_forall fun y => by
      obtain ⟨y, hy⟩ := y
      obtain ⟨p, hp⟩ := mem_iUnion.1 hy
      exact mem_iUnion.2 ⟨p, hp⟩)
  have hvne : ∀ p : s, (v p).Nonempty := by
    intro p
    have hpO : (p : X) ∈ O p p.property := by
      have : (p : X) ∈ ({(p : X)} : Set X) := mem_singleton _
      rw [← hOs p p.property] at this
      exact this.1
    have hpY : (p : X) ∈ Y := mem_iUnion.2 ⟨p, hpO⟩
    have hmem : (⟨p, hpY⟩ : Y) ∈ ⋃ k, v k := by rw [hvc]; trivial
    obtain ⟨k, hk⟩ := mem_iUnion.1 hmem
    have := hpt p k (hvs k hk)
    exact ⟨_, this ▸ hk⟩
  have hccY := ccc_of_isOpenEmbedding hYo.isOpenEmbedding_subtypeVal hccc
  exact countable_coe_iff.mp (countable_of_locallyFinite_of_ccc hccY
    (fun p => ⟨hvo p, hvne p⟩) hvf)

end TopologyByExample.SatG
