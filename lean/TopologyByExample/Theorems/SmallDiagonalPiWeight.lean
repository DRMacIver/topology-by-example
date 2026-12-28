/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalTests
public import TopologyByExample.Theorems.PiBases

/-!
# Countable π-weight and small diagonals

A compact Hausdorff space with a small diagonal has countable π-weight
if it satisfies the countable chain condition. More generally each of
its Hausdorff images satisfying the countable chain condition has countable
π-weight. A chain of countable families and a minimal closed set replace
the elementary submodels of Dow and Hart, *Elementary chains and compact
spaces with a small diagonal*, Theorem 2.2.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SmallDiagonal

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private structure Chain (Y : Type*) [TopologicalSpace Y] where
  B : OmegaOne → Set (Set Y)
  mono : Monotone B
  univ_mem : ∀ a, univ ∈ B a
  inter : ∀ a, ∀ U ∈ B a, ∀ V ∈ B a, U ∩ V ∈ B a
  isOpen : ∀ a, ∀ U ∈ B a, IsOpen U
  shrink : ∀ a, ∀ U ∈ B a, U.Nonempty →
    ∃ V ∈ ⋃ b, B b, V.Nonempty ∧ closure V ⊆ U
  miss : ∀ a, ∃ U ∈ ⋃ b, B b, U.Nonempty ∧ (closure U)ᶜ ∈ ⋃ b, B b ∧
    ∀ V ∈ B a, V.Nonempty → ¬ V ⊆ closure U

private theorem chain_of_uncountable [RegularSpace Y] (h : ¬ CountablePiWeight Y) :
    Nonempty (Chain Y) := by
  classical
  have hs : ∀ V : Set Y, IsOpen V → V.Nonempty →
      ∃ W : Set Y, IsOpen W ∧ W.Nonempty ∧ closure W ⊆ V := by
    rintro V ho ⟨x, hx⟩
    obtain ⟨W, hw, hc, hv⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hx)
    exact ⟨interior W, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.mpr hw⟩,
      (closure_minimal interior_subset hc).trans hv⟩
  choose! s ho hn hsub using hs
  let A := {B : Set (Set Y) // B.Countable ∧ ∀ U ∈ B, IsOpen U}
  have miss : ∀ b : A, ∃ U : Set Y, IsOpen U ∧ U.Nonempty ∧
      ∀ V ∈ b.val, V.Nonempty → ¬ V ⊆ closure U := by
    intro b
    by_contra! he
    refine h ⟨{V ∈ b.val | V.Nonempty},
      ⟨fun V hv ↦ ⟨b.property.2 V hv.1, hv.2⟩, ?_⟩,
      b.property.1.mono fun _ hv ↦ hv.1⟩
    intro U hu hnU
    obtain ⟨V, hv, hV, hsubV⟩ := he _ (ho U hu hnU) (hn U hu hnU)
    exact ⟨V, ⟨hv, hV⟩, hsubV.trans (hsub U hu hnU)⟩
  choose U hu hU hmiss using miss
  let extend (b : A) : A :=
    ⟨insert (U b) (insert (closure (U b))ᶜ (b.val ∪ s '' {V ∈ b.val | V.Nonempty})), by
      refine ⟨((b.property.1.union ((b.property.1.mono
        (show {V ∈ b.val | V.Nonempty} ⊆ b.val from fun _ h ↦ h.1)).image s)).insert _).insert _,
        ?_⟩
      rintro V (rfl | rfl | hv | ⟨W, hw, rfl⟩)
      · exact hu b
      · exact isClosed_closure.isOpen_compl
      · exact b.property.2 _ hv
      · exact ho W (b.property.2 _ hw.1) hw.2⟩
  let past (a : OmegaOne) (r : ∀ b, b < a → A) : Set (Set Y) :=
    ⋃ b : Iio a, (extend (r b b.property)).val
  let step (a : OmegaOne) (r : ∀ b, b < a → A) : A :=
    ⟨sInter '' {S | S.Finite ∧ S ⊆ past a r}, by
      have := (OmegaOne.countable_Iio a).to_subtype
      have hc : (past a r).Countable :=
        countable_iUnion fun b ↦ (extend (r b b.property)).property.1
      refine ⟨(countable_ofPred_finite_subset hc).image _, ?_⟩
      rintro _ ⟨S, hs, rfl⟩
      refine hs.1.isOpen_sInter fun V hv ↦ ?_
      obtain ⟨b, hb⟩ := mem_iUnion.mp (hs.2 hv)
      exact (extend (r b b.property)).property.2 V hb⟩
  let B := (wellFounded_lt (α := OmegaOne)).fix step
  have eq (a : OmegaOne) : (B a).val =
      sInter '' {S | S.Finite ∧ S ⊆ ⋃ b : Iio a, (extend (B b)).val} :=
    congrArg Subtype.val (WellFounded.fix_eq _ step a)
  have sub {a b : OmegaOne} (hab : a < b) : (extend (B a)).val ⊆ (B b).val := by
    rw [eq]
    exact fun V hv ↦ ⟨{V}, ⟨finite_singleton _,
      singleton_subset_iff.mpr (mem_iUnion.mpr ⟨⟨a, hab⟩, hv⟩)⟩, sInter_singleton V⟩
  have sub' (a : OmegaOne) : (extend (B a)).val ⊆ ⋃ b, (B b).val := by
    obtain ⟨b, hb⟩ := exists_gt a
    exact (sub hb).trans (subset_iUnion (fun a ↦ (B a).val) b)
  refine ⟨fun a ↦ (B a).val, ?_, ?_, ?_, fun a ↦ (B a).property.2, ?_, ?_⟩
  · intro a b hab
    rcases hab.eq_or_lt with rfl | hl
    · exact Subset.rfl
    exact fun _ hv ↦ sub hl (.inr (.inr (.inl hv)))
  · intro a
    rw [eq]
    exact ⟨∅, ⟨finite_empty, empty_subset _⟩, sInter_empty⟩
  · intro a
    rw [eq]
    rintro _ ⟨S, hs, rfl⟩ _ ⟨T, ht, rfl⟩
    exact ⟨S ∪ T, ⟨hs.1.union ht.1, union_subset hs.2 ht.2⟩, sInter_union S T⟩
  · intro a V hv hV
    have hvo := (B a).property.2 V hv
    exact ⟨s V, sub' a (.inr (.inr (.inr ⟨V, ⟨hv, hV⟩, rfl⟩))), hn V hvo hV, hsub V hvo hV⟩
  · intro a
    exact ⟨U (B a), sub' a (.inl rfl), hU _, sub' a (.inr (.inl rfl)), hmiss _⟩

private theorem Chain.isOpen_all (C : Chain Y) {U : Set Y} (h : U ∈ ⋃ b, C.B b) : IsOpen U := by
  obtain ⟨a, ha⟩ := mem_iUnion.mp h
  exact C.isOpen _ _ ha

private theorem Chain.inter_all (C : Chain Y) {U V : Set Y} (hu : U ∈ ⋃ b, C.B b)
    (hv : V ∈ ⋃ b, C.B b) : U ∩ V ∈ ⋃ b, C.B b := by
  obtain ⟨a, ha⟩ := mem_iUnion.mp hu
  obtain ⟨b, hb⟩ := mem_iUnion.mp hv
  exact mem_iUnion.mpr ⟨max a b, C.inter _ _ (C.mono (le_max_left _ _) ha)
    _ (C.mono (le_max_right _ _) hb)⟩

private theorem Chain.minimal [CompactSpace X] (C : Chain Y) {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) :
    ∃ F : Set X, IsClosed F ∧
      (∀ U ∈ ⋃ b, C.B b, U.Nonempty → (F ∩ f ⁻¹' U).Nonempty) ∧
      ∀ W : Set X, IsOpen W → (F ∩ W).Nonempty →
        ∃ U ∈ ⋃ b, C.B b, U.Nonempty ∧ F ∩ f ⁻¹' U ⊆ W := by
  let P := {F : Set X | IsClosed F ∧
    ∀ U ∈ ⋃ b, C.B b, U.Nonempty → (F ∩ f ⁻¹' closure U).Nonempty}
  have ht : univ ∈ P := by
    refine ⟨isClosed_univ, ?_⟩
    rintro U _ ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := hs y
    exact ⟨x, trivial, subset_closure hy⟩
  have hl : ∀ S ⊆ P, IsChain (· ⊆ ·) S → S.Nonempty →
      ∃ F ∈ P, ∀ A ∈ S, F ⊆ A := by
    intro S hp hc hn
    have := hn.to_subtype
    refine ⟨⋂₀ S, ⟨isClosed_sInter fun _ h ↦ (hp h).1, ?_⟩, fun _ h ↦ sInter_subset_of_mem h⟩
    intro U hu hU
    let D (A : S) := A.val ∩ f ⁻¹' closure U
    have hd : Directed (· ⊇ ·) D := by
      intro A B
      rcases hc.total A.property B.property with h | h
      · exact ⟨A, Subset.rfl, inter_subset_inter_left _ h⟩
      · exact ⟨B, inter_subset_inter_left _ h, Subset.rfl⟩
    have hcl (A : S) : IsClosed (D A) :=
      (hp A.property).1.inter (isClosed_closure.preimage hf)
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed D hd
      (fun A ↦ (hp A.property).2 U hu hU) (fun A ↦ (hcl A).isCompact) hcl
    obtain ⟨A, ha⟩ := hn
    exact ⟨x, mem_sInter.mpr fun B hb ↦ (mem_iInter.mp hx ⟨B, hb⟩).1,
      (mem_iInter.mp hx ⟨A, ha⟩).2⟩
  obtain ⟨F, -, hm⟩ := zorn_superset_nonempty P hl univ ht
  refine ⟨F, hm.prop.1, ?_, ?_⟩
  · intro U hu hU
    obtain ⟨a, ha⟩ := mem_iUnion.mp hu
    obtain ⟨V, hv, hV, hsub⟩ := C.shrink a U ha hU
    obtain ⟨x, hx, hh⟩ := hm.prop.2 V hv hV
    exact ⟨x, hx, hsub hh⟩
  · rintro W hw ⟨x, hx, hxw⟩
    by_contra! he
    refine (hm.2 (show F \ W ∈ P from ⟨hm.prop.1.sdiff hw, ?_⟩) sdiff_subset hx).2 hxw
    intro U hu hU
    obtain ⟨z, ⟨hz, hz'⟩, hzw⟩ := not_subset.mp (he U hu hU)
    exact ⟨z, ⟨hz, hzw⟩, subset_closure hz'⟩

private def Chain.Refines (C : Chain Y) (f : X → Y) (F : Set X) (a : OmegaOne) (V : Set X) :
    Prop :=
  ∀ W : Set X, IsOpen W → (F ∩ (W ∩ V)).Nonempty →
    ∃ U ∈ C.B a, F ∩ f ⁻¹' U ⊆ V ∧ (F ∩ (W ∩ f ⁻¹' U)).Nonempty

private theorem Chain.Refines.inter {C : Chain Y} {f : X → Y} {F : Set X} {a : OmegaOne}
    {V R : Set X} (hv : C.Refines f F a V) (hr : C.Refines f F a R) (hf : Continuous f)
    (ho : IsOpen R) : C.Refines f F a (V ∩ R) := by
  rintro W hw ⟨x, hx, hxw, hxv, hxr⟩
  obtain ⟨A, ha, haV, y, hy, ⟨hyw, hyr⟩, hya⟩ :=
    hv _ (hw.inter ho) ⟨x, hx, ⟨hxw, hxr⟩, hxv⟩
  obtain ⟨B, hb, hbR, z, hz, ⟨hzw, hza⟩, hzb⟩ :=
    hr _ (hw.inter ((C.isOpen _ _ ha).preimage hf)) ⟨y, hy, ⟨hyw, hya⟩, hyr⟩
  exact ⟨A ∩ B, C.inter a _ ha _ hb,
    fun _ h ↦ ⟨haV ⟨h.1, h.2.1⟩, hbR ⟨h.1, h.2.2⟩⟩, z, hz, hzw, hza, hzb⟩

private theorem Chain.eventually_refines (C : Chain Y) {f : X → Y} {F : Set X}
    (hm : ∀ U ∈ ⋃ b, C.B b, U.Nonempty → (F ∩ f ⁻¹' U).Nonempty)
    (hp : ∀ W : Set X, IsOpen W → (F ∩ W).Nonempty →
      ∃ U ∈ ⋃ b, C.B b, U.Nonempty ∧ F ∩ f ⁻¹' U ⊆ W)
    (hccc : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) {V : Set X} (hv : IsOpen V) :
    ∃ a, ∀ b ≥ a, C.Refines f F b V := by
  let H := {U ∈ ⋃ b, C.B b | U.Nonempty ∧ F ∩ f ⁻¹' U ⊆ V}
  obtain ⟨D, hd⟩ := zorn_subset {D : Set (Set Y) | D ⊆ H ∧ D.PairwiseDisjoint id}
    fun S hs hc ↦ ⟨⋃₀ S, ⟨sUnion_subset fun _ h ↦ (hs h).1,
      (pairwiseDisjoint_sUnion hc.directedOn).mpr fun _ h ↦ (hs h).2⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩
  have hcnt := hccc D
    (fun _ h ↦ ⟨C.isOpen_all (hd.prop.1 h).1, (hd.prop.1 h).2.1⟩) hd.prop.2
  have := hcnt.to_subtype
  choose k hk using fun d : D ↦ mem_iUnion.mp (hd.prop.1 d.property).1
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_range k)
  refine ⟨a, fun b hb W hw hn ↦ ?_⟩
  obtain ⟨U, hu, hU, hs⟩ := hp _ (hw.inter hv) hn
  have he : ∃ R ∈ D, (U ∩ R).Nonempty := by
    by_contra! hn
    have hdisj (R) (hr : R ∈ D) : Disjoint U R :=
      disjoint_iff_inter_eq_empty.mpr (hn _ hr)
    have hH : U ∈ H := ⟨hu, hU, fun _ h ↦ (hs h).2⟩
    have hi : insert U D ⊆ H ∧ (insert U D).PairwiseDisjoint id :=
      ⟨insert_subset hH hd.prop.1, hd.prop.2.insert fun R h _ ↦ hdisj R h⟩
    exact hU.ne_empty (disjoint_self.mp (hdisj _ (hd.2 hi (subset_insert _ _) (mem_insert U D))))
  obtain ⟨R, hr, hne⟩ := he
  obtain ⟨x, hx, hxr⟩ := hm _ (C.inter_all hu (hd.prop.1 hr).1) hne
  exact ⟨R, C.mono ((ha (mem_range_self (f := k) ⟨R, hr⟩)).trans hb) (hk ⟨R, hr⟩),
    (hd.prop.1 hr).2.2, x, hx, (hs ⟨hx, hxr.1⟩).1, hxr.2⟩

private theorem Chain.exists_pair [CompactSpace X] (C : Chain Y) {f : X → Y} (hf : Continuous f)
    {F : Set X} (hc : IsClosed F)
    (hm : ∀ U ∈ ⋃ b, C.B b, U.Nonempty → (F ∩ f ⁻¹' U).Nonempty)
    (a : OmegaOne) :
    ∃ p : X × X, p.1 ≠ p.2 ∧
      ∀ V : Set X, IsOpen V → p.1 ∈ V → C.Refines f F a V → p.2 ∈ closure V := by
  obtain ⟨U, hu, hU, hu', hmiss⟩ := C.miss a
  obtain ⟨x, hx, hxU⟩ := hm U hu hU
  let I := {V : Set X // IsOpen V ∧ x ∈ V ∧ C.Refines f F a V}
  have ht : C.Refines f F a univ := by
    rintro W _ ⟨y, hy, hyw, -⟩
    exact ⟨_, C.univ_mem a, subset_univ _, y, hy, hyw, trivial⟩
  let i : I := ⟨univ, isOpen_univ, trivial, ht⟩
  have : Nonempty I := ⟨i⟩
  let K (V : I) := (F \ f ⁻¹' U) ∩ closure V.val
  have hkd : Directed (· ⊇ ·) K := by
    intro V W
    refine ⟨⟨V.val ∩ W.val, V.property.1.inter W.property.1,
      ⟨V.property.2.1, W.property.2.1⟩,
      V.property.2.2.inter W.property.2.2 hf W.property.1⟩, ?_, ?_⟩
    · exact inter_subset_inter_right _ (closure_mono inter_subset_left)
    · exact inter_subset_inter_right _ (closure_mono inter_subset_right)
  have hkn (V : I) : (K V).Nonempty := by
    obtain ⟨B, hb, hs, y, -, -, hy⟩ :=
      V.property.2.2 _ isOpen_univ ⟨x, hx, trivial, V.property.2.1⟩
    obtain ⟨z, hz, hz'⟩ := not_subset.mp (hmiss _ hb ⟨_, hy⟩)
    obtain ⟨w, hw, hbw⟩ := hm _ (C.inter_all (mem_iUnion.mpr ⟨a, hb⟩) hu') ⟨z, hz, hz'⟩
    exact ⟨w, ⟨hw, fun hh ↦ hbw.2 (subset_closure hh)⟩,
      subset_closure (hs ⟨hw, hbw.1⟩)⟩
  have hkc (V : I) : IsClosed (K V) :=
    (hc.sdiff ((C.isOpen_all hu).preimage hf)).inter isClosed_closure
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K hkd hkn
    (fun V ↦ (hkc V).isCompact) hkc
  exact ⟨(x, y), fun he ↦ (mem_iInter.mp hy i).1.2 ((show x = y from he) ▸ hxU),
    fun V hv hxv hr ↦ (mem_iInter.mp hy ⟨V, hv, hxv, hr⟩).2⟩

/-- In a compact Hausdorff space with small diagonal, every family of
ω₁ pairs of distinct points has uncountably many pairs in a common
rectangle of the form U × (X ∖ closure U) for U open. -/
theorem uncountable_rectangle [CompactSpace X] [T2Space X] (h : SmallDiagonal X)
    (p : OmegaOne → X × X) (hn : ∀ a, (p a).1 ≠ (p a).2) :
    ∃ V : Set X, IsOpen V ∧ ¬ {a | (p a).1 ∈ V ∧ (p a).2 ∉ closure V}.Countable := by
  by_contra! he
  let R (V : Set X) := V ×ˢ (closure V)ᶜ
  have hr (z : X × X) (hz : z ∉ diagonal X) : ∃ V : Set X, IsOpen V ∧ z ∈ R V := by
    obtain ⟨V, W, hv, hw, hx, hy, hd⟩ := t2_separation (show z.1 ≠ z.2 from hz)
    exact ⟨V, hv, hx, fun hh ↦ (mem_closure_iff.mp hh W hw hy).ne_empty
      (disjoint_iff_inter_eq_empty.mp hd.symm)⟩
  have hc (K : Set (X × X)) (hk : IsCompact K) (hs : K ⊆ (diagonal X)ᶜ) :
      (p ⁻¹' K).Countable := by
    choose V hv hvz using fun z : K ↦ hr z (hs z.property)
    obtain ⟨S, hS⟩ := hk.elim_finite_subcover (fun z ↦ R (V z))
      (fun z ↦ (hv z).prod isClosed_closure.isOpen_compl)
      (fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hz⟩, hvz ⟨z, hz⟩⟩)
    exact (S.countable_toSet.biUnion (fun z _ ↦ he (V z) (hv z))).mono fun _ hz ↦ by
      obtain ⟨z, hzs, hpz⟩ := mem_iUnion₂.mp (hS hz)
      exact mem_iUnion₂.mpr ⟨z, hzs, hpz⟩
  have hu : ¬(range p).Countable := by
    intro hcnt
    have H := hcnt.biUnion fun z hz ↦ hc {z} isCompact_singleton (singleton_subset_iff.mpr
      (by obtain ⟨a, rfl⟩ := hz; exact hn a))
    exact not_countable_univ (H.mono fun a _ ↦ mem_iUnion₂.mpr ⟨p a, mem_range_self a, rfl⟩)
  obtain ⟨T, ht, hT, hcl⟩ := iff_on.mp h _ (range_subset_iff.mpr hn) hu
  refine hT (((hc _ isClosed_closure.isCompact hcl).image p).mono fun z hz ↦ ?_)
  obtain ⟨a, rfl⟩ := ht hz
  exact ⟨a, subset_closure hz, rfl⟩

/-- Hausdorff continuous images of compact Hausdorff spaces with small diagonal
have countable π-weight whenever they satisfy the countable chain condition. -/
theorem countablePiWeight_image [CompactSpace X] [T2Space X] [T2Space Y]
    (h : SmallDiagonal X) {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f)
    (hccc : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : CountablePiWeight Y := by
  have := hs.compactSpace hf
  by_contra hn
  obtain ⟨C⟩ := chain_of_uncountable hn
  obtain ⟨F, hc, hm, hp⟩ := C.minimal hf hs
  choose p hne hv using C.exists_pair hf hc hm
  obtain ⟨V, ho, hu⟩ := uncountable_rectangle h p hne
  obtain ⟨a, ha⟩ := C.eventually_refines hm hp hccc ho
  exact hu ((OmegaOne.countable_Iio a).mono fun b hb ↦
    lt_of_not_ge fun hba ↦ hb.2 (hv b V ho hb.1 (ha b hba)))

/-- Dow and Hart's countable π-weight conclusion for compact spaces. -/
theorem countablePiWeight [CompactSpace X] [T2Space X] (h : SmallDiagonal X)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : CountablePiWeight X :=
  countablePiWeight_image h continuous_id Function.surjective_id hccc

end TopologyByExample.SmallDiagonal
