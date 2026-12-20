/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.Instances.Discrete
public import Mathlib.GroupTheory.FreeGroup.Basic

/-!
# Reflection for real-valued functions on subgroups of powers of the integers

A failure of factorization reflects to a projection of a subgroup on at most
aleph-one coordinates. At each countable stage retain a failure of continuity
over the coordinates already chosen and add enough coordinates for continuity
at every point of the current subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.IntegerPowerReflection

open Set Filter Topology TopologicalSpace Cardinal Function

variable {G I J : Type} [Group G] [TopologicalSpace G]
  {Z : Type} [TopologicalSpace Z] [DiscreteTopology Z]

omit [Group G] [DiscreteTopology Z] in
private theorem finite_test {e : G → I → Z} (he : IsEmbedding e) {x : G} {U : Set G}
    (h : U ∈ 𝓝 x) : ∃ F : Finset I, ∀ y, (∀ i ∈ F, e y i = e x i) → y ∈ U := by
  rw [he.isInducing.nhds_eq_comap, nhds_pi] at h
  obtain ⟨V, hv, hs⟩ := mem_comap.mp h
  obtain ⟨F, A, ha, ht⟩ := Filter.mem_pi'.mp hv
  refine ⟨F, fun y hy ↦ hs (ht ?_)⟩
  intro i hi
  rw [hy i hi]
  exact mem_of_mem_nhds (ha i)

private theorem test_mem {Y : Type} [TopologicalSpace Y] {e : Y → I → Z}
    (he : Continuous e) (x : Y) (F : Finset I) :
    {y | ∀ i ∈ F, e y i = e x i} ∈ 𝓝 x := by
  refine he.continuousAt.preimage_mem_nhds
    (set_pi_mem_nhds F.finite_toSet (s := fun i ↦ {e x i}) ?_)
  exact fun i _ ↦ isOpen_discrete _ |>.mem_nhds rfl

private def Tests (e : G → I → Z) (f : G → ℝ) : Prop :=
  ∀ x : G, ∀ U : Set ℝ, IsOpen U → f x ∈ U →
    ∃ F : Finset I, ∀ y, (∀ i ∈ F, e y i = e x i) → f y ∈ U

omit [Group G] [TopologicalSpace G] in
private theorem desc {Y : Type} [TopologicalSpace Y] {p : G → Y} (hp : Surjective p)
    (f : G → ℝ) (h : ∀ x : G, ∀ U : Set ℝ, IsOpen U → f x ∈ U →
      ∃ V ∈ 𝓝 (p x), ∀ y, p y ∈ V → f y ∈ U) :
    ∃ g : Y → ℝ, Continuous g ∧ ∀ x, f x = g (p x) := by
  let g := f ∘ surjInv hp
  have hg (x : G) : f x = g (p x) := by
    by_contra hn
    obtain ⟨V, hv, hs⟩ := h x _ isClosed_singleton.isOpen_compl hn
    exact hs (surjInv hp (p x)) (by rw [surjInv_eq hp]; exact mem_of_mem_nhds hv) rfl
  refine ⟨g, continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr ?_, hg⟩
  rintro z hz
  obtain ⟨x, rfl⟩ := hp z
  obtain ⟨V, hv, hs⟩ := h x U hu (by rw [hg]; exact hz)
  exact mem_of_superset hv fun y hy ↦ hs (surjInv hp y) (by rwa [surjInv_eq hp])

omit [DiscreteTopology Z] in
private theorem controls [Group Z] (e : G →* (I → Z))
    (he : IsEmbedding e) (f : G → ℝ) (hf : Continuous f)
    (h : IsRFactorizableGroup G) :
    ∃ S : Set I, S.Countable ∧ ∀ x : G, ∀ U : Set ℝ, IsOpen U → f x ∈ U →
      ∃ F : Finset I, (↑F : Set I) ⊆ S ∧ ∀ y, (∀ i ∈ F, e y i = e x i) → f y ∈ U := by
  obtain ⟨H, _, _, p, g, _, _, _, hp, _, hg, eq⟩ := h f hf
  let B := {U : Set H | U ∈ countableBasis H ∧ 1 ∈ U}
  have hb : B.Countable := (countable_countableBasis H).mono fun _ h' ↦ h'.1
  have : Countable B := hb.to_subtype
  have hB := isBasis_countableBasis H
  choose F hF using fun U : B ↦ finite_test he (x := 1)
    (hp.continuousAt.preimage_mem_nhds ((hB.isOpen U.property.1).mem_nhds
      (by rw [map_one]; exact U.property.2)))
  refine ⟨⋃ u, (F u : Set I), countable_iUnion fun u ↦ (F u).countable_toSet, ?_⟩
  intro x U hu hx
  have ho : IsOpen {z | g (p x * z) ∈ U} :=
    hu.preimage (hg.comp (continuous_const.mul continuous_id))
  obtain ⟨V, hv, h1, hs⟩ := hB.exists_subset_of_mem_open
    (show (1 : H) ∈ _ from by simpa only [mem_ofPred_eq, mul_one, ← eq] using hx) ho
  let v : B := ⟨V, hv, h1⟩
  refine ⟨F v, subset_iUnion (fun u ↦ (F u : Set I)) v, ?_⟩
  intro y hy
  have hV : p (x⁻¹ * y) ∈ V := hF v _ (fun i hi ↦ by
    simp only [map_mul, map_inv, Pi.mul_apply, Pi.inv_apply, hy i hi, inv_mul_cancel,
      map_one, Pi.one_apply])
  have heq : g (p x * p (x⁻¹ * y)) ∈ U := hs hV
  simpa only [map_mul, map_inv, mul_inv_cancel_left, ← eq] using heq

private abbrev C (A : Type) := {s : Set A // s.Countable}

private def earlier {A : Type} (a : OmegaOne) (r : ∀ b, b < a → C A) : C A :=
  ⟨⋃ b : Iio a, (r b b.property).val, by
    have := (OmegaOne.countable_Iio a).to_subtype
    exact countable_iUnion fun b ↦ (r b b.property).property⟩

omit [Group G] [TopologicalSpace G] in
private theorem stages (next : C I → C G → C G × C I) :
    ∃ r : OmegaOne → C G × C I, ∀ a,
      r a = next (earlier a fun b _ ↦ (r b).2) (earlier a fun b _ ↦ (r b).1) := by
  let F (a : OmegaOne) (r : ∀ b, b < a → C G × C I) :=
    next (earlier a fun b h ↦ (r b h).2) (earlier a fun b h ↦ (r b h).1)
  exact ⟨wellFounded_lt.fix F, fun a ↦ WellFounded.fix_eq _ _ a⟩

private theorem within {A : Type} (s : OmegaOne → C A) {T : Set A}
    (hc : T.Countable) (hs : T ⊆ ⋃ a, (s a).val) :
    ∃ a, T ⊆ (earlier a fun b _ ↦ s b).val := by
  have : Countable T := hc.to_subtype
  choose b hb using fun t : T ↦ mem_iUnion.mp (hs t.property)
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  obtain ⟨a, ha⟩ := exists_gt c
  refine ⟨a, fun x hx ↦ ?_⟩
  exact mem_iUnion.mpr ⟨⟨b ⟨x, hx⟩, lt_of_le_of_lt (hc (mem_range_self _)) ha⟩, hb ⟨x, hx⟩⟩

omit [DiscreteTopology Z] in
private theorem reflect [Group Z] (e : G →* (I → Z)) (he : IsEmbedding e)
    (f : G → ℝ) (hf : Continuous f)
    (bad : ∀ S : C I, ¬ Tests (fun x i ↦ e x (i : S.val)) f) :
    ∃ (H : Subgroup G) (T : Set I), #T ≤ ℵ₁ ∧
      Tests (fun x : H ↦ fun i : T ↦ e x i) (fun x ↦ f x) ∧
      ∀ S : C I, S.val ⊆ T →
        ¬ Tests (fun x : H ↦ fun i : S.val ↦ e x i) (fun x ↦ f x) := by
  classical
  have step (S : C I) (D : C G) : ∃ q : C G × C I,
      (1 : G) ∈ q.1.val ∧ (∀ x ∈ D.val, x⁻¹ ∈ q.1.val ∧
        ∀ y ∈ D.val, x * y ∈ q.1.val) ∧
      (∀ x ∈ D.val, ∀ U : Set ℝ, IsOpen U → f x ∈ U →
        ∃ F : Finset I, (↑F : Set I) ⊆ q.2.val ∧
          ∀ y, (∀ i ∈ F, e y i = e x i) → f y ∈ U) ∧
      ∃ x ∈ q.1.val, ∃ U : Set ℝ, IsOpen U ∧ f x ∈ U ∧
        ∀ F : Finset S.val, ∃ y ∈ q.1.val, (∀ i ∈ F, e y i = e x i) ∧ f y ∉ U := by
    have hn := bad S
    unfold Tests at hn
    push Not at hn
    obtain ⟨x, V, hv, hx, hy⟩ := hn
    have : Countable S.val := S.property.to_subtype
    have : Countable D.val := D.property.to_subtype
    choose y hy using hy
    let A := {p : D.val × Set ℝ | p.2 ∈ countableBasis ℝ ∧ f p.1 ∈ p.2}
    have hA : A.Countable := by
      have hc : ((univ : Set D.val) ×ˢ countableBasis ℝ).Countable :=
        countable_univ.prod (countable_countableBasis ℝ)
      have hs : A ⊆ (univ : Set D.val) ×ˢ countableBasis ℝ := by
        intro p hp
        exact ⟨trivial, hp.1⟩
      exact Set.Countable.mono hs hc
    have : Countable A := hA.to_subtype
    have hB := isBasis_countableBasis ℝ
    choose F hF using fun p : A ↦ finite_test he (x := p.val.1)
      (((hB.isOpen p.property.1).preimage hf).mem_nhds p.property.2)
    let W := insert (1 : G) (insert x (range y ∪ (Inv.inv '' D.val) ∪
      range (fun p : D.val × D.val ↦ (p.1.val * p.2.val))))
    have hw : W.Countable := (((countable_range y).union (D.property.image _)).union
      (countable_range _)).insert x |>.insert 1
    refine ⟨(⟨W, hw⟩, ⟨⋃ p, (F p : Set I),
      countable_iUnion fun p ↦ (F p).countable_toSet⟩), mem_insert _ _, ?_, ?_, x,
      Or.inr (Or.inl rfl), V, hv, hx, fun L ↦ ⟨y L,
        Or.inr (Or.inr (Or.inl (Or.inl (mem_range_self _)))), hy L⟩⟩
    · intro u hu
      exact ⟨Or.inr (Or.inr (Or.inl (Or.inr ⟨u, hu, rfl⟩))),
        fun v hv ↦ Or.inr (Or.inr (Or.inr ⟨(⟨u, hu⟩, ⟨v, hv⟩), rfl⟩))⟩
    intro u hu U hU h
    obtain ⟨B, hb, hB', hs⟩ := hB.exists_subset_of_mem_open h hU
    let p : A := ⟨(⟨u, hu⟩, B), hb, hB'⟩
    exact ⟨F p, fun _ hi ↦ mem_iUnion.mpr ⟨p, hi⟩, fun z hz ↦ hs (hF p z hz)⟩
  choose next hn using step
  obtain ⟨r, hr⟩ := stages next
  let D a := earlier a (fun b _ ↦ (r b).1)
  let S a := earlier a (fun b _ ↦ (r b).2)
  have st (a) := hr a ▸ hn (S a) (D a)
  let W := ⋃ a, (r a).1.val
  let T := ⋃ a, (r a).2.val
  have h1 : (1 : G) ∈ W := mem_iUnion.mpr ⟨⊥, (st ⊥).1⟩
  have joint (x y : G) (hx : x ∈ W) (hy : y ∈ W) : ∃ a, x ∈ (D a).val ∧ y ∈ (D a).val := by
    obtain ⟨a, h⟩ := within (fun a ↦ (r a).1) (show ({x,y} : Set G).Countable by simp)
      (show ({x,y} : Set G) ⊆ W from insert_subset hx (singleton_subset_iff.mpr hy))
    exact ⟨a, h (by simp), h (by simp)⟩
  let H : Subgroup G := {
    carrier := W
    one_mem' := h1
    inv_mem' := by
      intro x hx
      obtain ⟨a, h, _⟩ := joint x x hx hx
      exact mem_iUnion.mpr ⟨a, ((st a).2.1 x h).1⟩
    mul_mem' := by
      intro x y hx hy
      obtain ⟨a, h, k⟩ := joint x y hx hy
      exact mem_iUnion.mpr ⟨a, ((st a).2.1 x h).2 y k⟩ }
  refine ⟨H, T, ?_, ?_, ?_⟩
  · refine (mk_iUnion_le _).trans ?_
    have hw : #OmegaOne = ℵ₁ := by
      change #(Ordinal.omega 1).ToType = _
      rw [mk_toType, Ordinal.card_omega]
    rw [hw]
    apply le_trans _ (Cardinal.mul_eq_self (aleph0_lt_aleph_one.le)).le
    exact mul_le_mul' le_rfl (ciSup_le fun a ↦
      (le_aleph0_iff_set_countable.mpr (r a).2.property).trans aleph0_lt_aleph_one.le)
  · intro x U ho hx
    obtain ⟨a, ha, _⟩ := joint x x x.property x.property
    obtain ⟨F, hF, h⟩ := (st a).2.2.1 x ha U ho hx
    let j (i : ↥F) : T := ⟨i, mem_iUnion.mpr ⟨a, hF i.property⟩⟩
    refine ⟨F.attach.image j, fun y hy ↦ h y ?_⟩
    intro i hi
    exact hy (j ⟨i, hi⟩) (Finset.mem_image_of_mem j (Finset.mem_attach _ _))
  intro L hl ht
  obtain ⟨a, ha⟩ := within (fun b ↦ (r b).2) L.property hl
  obtain ⟨x, hx, U, ho, hu, hh⟩ := (st a).2.2.2
  obtain ⟨F, hF⟩ := ht ⟨x, mem_iUnion.mpr ⟨a, hx⟩⟩ U ho hu
  let j : L.val → (S a).val := fun i ↦ ⟨i, ha i.property⟩
  obtain ⟨y, hy, heq, hnot⟩ := hh (F.image j)
  exact hnot (hF ⟨y, mem_iUnion.mpr ⟨a, hy⟩⟩
    fun i hi ↦ heq (j i) (Finset.mem_image_of_mem j hi))

private theorem factor [Group Z] [Countable Z] (e : G →* (I → Z))
    (he : IsEmbedding e) (h : ∀ H : Subgroup (J → Z), IsRFactorizableGroup H)
    (hj : ℵ₁ ≤ #J) : IsRFactorizableGroup G := by
  classical
  intro f hf
  by_cases good : ∃ S : C I, Tests (fun x i ↦ e x (i : S.val)) f
  · obtain ⟨S, hs⟩ := good
    have : Countable S.val := S.property.to_subtype
    let p : G →* (S.val → Z) := {
      toFun x i := e x i
      map_one' := by ext; simp
      map_mul' := by intros; ext; simp }
    have hp : Continuous p := continuous_pi fun i ↦ (continuous_apply i.val).comp he.continuous
    have : SecondCountableTopology Z := inferInstance
    have : SecondCountableTopology (S.val → Z) := inferInstance
    have : SecondCountableTopology ↥p.range := IsEmbedding.subtypeVal.secondCountableTopology
    obtain ⟨g, hg, heq⟩ := desc p.rangeRestrict_surjective f (by
      intro x U ho hx
      obtain ⟨F, hF⟩ := hs x U ho hx
      exact ⟨_, test_mem (continuous_subtypeVal (p := fun z ↦ z ∈ p.range))
        (p.rangeRestrict x) F, hF⟩)
    exact ⟨p.range, inferInstance, inferInstance, p.rangeRestrict, g, inferInstance,
      inferInstance, inferInstance, hp.subtype_mk _, p.rangeRestrict_surjective, hg, heq⟩
  push Not at good
  obtain ⟨H, T, hc, ht, hn⟩ := reflect e he f hf good
  have ne : T.Nonempty := by
    by_contra hem
    apply hn ⟨T, by rw [not_nonempty_iff_eq_empty.mp hem]; exact countable_empty⟩ Subset.rfl
    exact ht
  have : Nonempty T := ne.to_subtype
  obtain ⟨j⟩ := (Cardinal.le_def T J).mp (hc.trans hj)
  let k := invFun j
  have hk : LeftInverse k j := leftInverse_invFun j.injective
  let p : H →* (J → Z) := {
    toFun x i := e x (k i)
    map_one' := by ext; simp
    map_mul' := by intros; ext; simp }
  obtain ⟨g, hg, heq⟩ := desc p.rangeRestrict_surjective (fun x ↦ f x.val) (by
    intro x U ho hx
    obtain ⟨F, hF⟩ := ht x U ho hx
    refine ⟨_, test_mem (continuous_subtypeVal (p := fun z ↦ z ∈ p.range))
      (p.rangeRestrict x) (F.image j), ?_⟩
    intro y hy
    apply hF y
    intro i hi
    have hv : e y (k (j i)) = e x (k (j i)) := hy _ (Finset.mem_image_of_mem j hi)
    rwa [hk i] at hv)
  obtain ⟨L, hl, hL⟩ := controls p.range.subtype IsEmbedding.subtypeVal g hg (h p.range)
  let S := (fun i ↦ (k i).val) '' L
  exfalso
  apply hn ⟨S, hl.image _⟩ (by rintro _ ⟨i, _, rfl⟩; exact (k i).property)
  intro x U ho hx
  obtain ⟨F, hF, hs⟩ := hL (p.rangeRestrict x) U ho (by rw [← heq]; exact hx)
  let l (i : ↥F) : S := ⟨k i, ⟨i, hF i.property, rfl⟩⟩
  refine ⟨F.attach.image l, fun y hy ↦ ?_⟩
  change f y.val ∈ U
  rw [heq y]
  exact hs (p.rangeRestrict y) fun i hi ↦ hy (l ⟨i, hi⟩)
    (Finset.mem_image_of_mem l (Finset.mem_attach _ _))

open PearlTopologyProceedings1 RecentProgress2

private def AllSubgroups (J : Type) : Prop :=
  ∀ (A : Type) [CommGroup A] [TopologicalSpace A], DiscreteTopology A →
    (∃ d : ℤ ≃ A, ∀ m n : ℤ, d (m + n) = d m * d n) →
      IsHereditarilyRFactorizable (J → A)

private theorem reflected (hj : ℵ₁ ≤ #J) :
    AllSubgroups J ↔ PearlL23SubgroupOfIntPowerRFactorizable := by
  constructor
  · intro h I G _ _ e _ he hm
    let A := Multiplicative ℤ
    let _ : TopologicalSpace A := ⊥
    have hd : DiscreteTopology A := ⟨rfl⟩
    let d : ℤ ≃ₜ A := Multiplicative.ofAdd.toHomeomorphOfDiscrete
    let p : G →* (I → A) := {
      toFun x i := d (e x i)
      map_one' := by
        funext i
        have hv := hm 1 1 i
        rw [mul_one] at hv
        have h0 : e 1 i = 0 := by omega
        change d (e 1 i) = 1
        rw [h0]
        rfl
      map_mul' := fun x y ↦ by
        funext i
        exact congrArg d (hm x y i) }
    have hp : IsEmbedding p :=
      (Homeomorph.piCongrRight (fun _ : I ↦ d)).isEmbedding.comp he
    have : Countable A := d.symm.injective.countable
    exact factor p hp (h A hd ⟨d.toEquiv, fun _ _ ↦ rfl⟩).2.2 hj
  rintro h A g t hd ⟨d, he⟩
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro H
  let e : A ≃ₜ ℤ := d.symm.toHomeomorphOfDiscrete
  refine h J H (fun x i ↦ e (x.val i)) inferInstance
    ((Homeomorph.piCongrRight (fun _ : J ↦ e)).isEmbedding.comp IsEmbedding.subtypeVal) ?_
  intro x y i
  change d.symm (x.val i * y.val i) = d.symm (x.val i) + d.symm (y.val i)
  apply d.injective
  rw [he, Equiv.apply_symm_apply, Equiv.apply_symm_apply, Equiv.apply_symm_apply]

private theorem omega_iff :
    TkachenkoIntPowOmegaOneHereditarilyRFactorizable ↔
      PearlL23SubgroupOfIntPowerRFactorizable := by
  apply reflected (J := OrdinalCombinatorics.OmegaOne)
  unfold OrdinalCombinatorics.OmegaOne RudinDowker.Index
  rw [mk_toType, Ordinal.card_omega]
  simp

/-- The arbitrary-power assertion reflects to the first uncountable power. -/
theorem arbitrary_iff :
    PearlL23SubgroupOfIntPowerRFactorizable ↔
      TkachenkoIntPowOmegaOneHereditarilyRFactorizable := omega_iff.symm

/-- The continuum and first uncountable powers give equivalent tests. -/
theorem continuum_iff :
    TkachenkoIntPowContinuumHereditarilyRFactorizable ↔
      TkachenkoIntPowOmegaOneHereditarilyRFactorizable :=
  (reflected (J := ℝ) (by rw [mk_real]; exact aleph_one_le_continuum)).trans arbitrary_iff

end TopologyByExample.OpenProblems.Resolved.IntegerPowerReflection
