/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Zorn
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.Paracompact
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.SmallClasses
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Anticompactness without separation, and σ-locally finite networks of locally countable spaces

A space with no nontrivial convergent sequence, all of whose compact subspaces are hereditarily
Lindelöf, is anticompact. The proof of the corresponding theorem for sequentially discrete spaces
uses sequential discreteness only through the *thinning property*: every point has an open
neighbourhood missing infinitely many points of any given infinite set. This holds in a space with
no nontrivial convergent sequence, and no separation axiom is needed. The hypothesis on compact
subspaces holds in hereditarily Lindelöf spaces, in spaces with a σ-locally finite network, and in
locally countable spaces.

A locally countable paracompact space has a σ-locally finite network consisting of singletons.
A locally countable space of countable spread has at most `ℵ₁` points, hence at most `𝔠`.

## Main results

* `TopologyByExample.SatN.anticompactSpace_of_hereditarilyLindelofSpace`
* `TopologyByExample.SatN.anticompactSpace_of_sigmaLocallyFiniteNetwork`
* `TopologyByExample.SatN.anticompactSpace_of_locallyCountableSpace`
* `TopologyByExample.SatN.sigmaLocallyFiniteNetwork_of_paracompactSpace`
* `TopologyByExample.SatN.mk_le_aleph_one_of_countableSpread`
* `TopologyByExample.SatN.mk_le_continuum_of_countableSpread`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SatN

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### The thinning property -/

/-- Every point has an open neighbourhood missing infinitely many points of any infinite set. -/
def Thinning (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, A.Infinite → ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ (A \ U).Infinite

/-- A space with no nontrivial convergent sequence has the thinning property: otherwise an
injective enumeration of an infinite set converges to a point. -/
theorem thinning_of_not_hasNontrivialConvergentSequence
    (hn : ¬HasNontrivialConvergentSequence X) : Thinning X := by
  intro A hA x
  by_contra! h
  let a := hA.natEmbedding A
  have ht : Tendsto (fun n ↦ (a n : X)) atTop (𝓝 x) := by
    rw [tendsto_nhds]
    intro U hU hxU
    have hfin : {n | (a n : X) ∉ U}.Finite := by
      refine Set.Finite.of_finite_image (f := fun n ↦ (a n : X))
        ((h U hU hxU).subset ?_)
        (Subtype.val_injective.comp a.injective).injOn
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨(a n).property, hn⟩
    rw [← Nat.cofinite_eq_atTop]
    exact mem_of_superset hfin.compl_mem_cofinite fun n hn ↦ not_not.1 hn
  exact hn ⟨fun n ↦ (a n : X), x, Subtype.val_injective.comp a.injective, ht⟩

/-- Every finite set has an open neighbourhood missing infinitely many points of an infinite
set, in a space with the thinning property. -/
theorem Thinning.exists_superset (hT : Thinning X) {A : Set X} (hA : A.Infinite) {E : Set X}
    (hE : E.Finite) : ∃ U : Set X, IsOpen U ∧ E ⊆ U ∧ (A \ U).Infinite := by
  induction E, hE using Set.Finite.induction_on with
  | empty => exact ⟨∅, isOpen_empty, subset_rfl, by simpa using hA⟩
  | @insert x E _ _ ih =>
    obtain ⟨U, hU, hEU, hAU⟩ := ih
    obtain ⟨V, hV, hxV, hAV⟩ := hT _ hAU x
    exact ⟨U ∪ V, hU.union hV,
      insert_subset (Or.inr hxV) (hEU.trans subset_union_left), by rwa [← sdiff_sdiff]⟩

/-- In a space with the thinning property, a decreasing sequence of infinite closed sets, the
first of them compact, has an infinite intersection. -/
theorem Thinning.infinite_iInter (hT : Thinning X) {F : ℕ → Set X} (hF : Antitone F)
    (hc : ∀ n, IsClosed (F n)) (h0 : IsCompact (F 0)) (hi : ∀ n, (F n).Infinite) :
    (⋂ n, F n).Infinite := by
  intro hfin
  choose k hk using fun n ↦ ((hi n).sdiff hfin).nonempty
  have hrange : (range k).Infinite := by
    intro hr
    have := hr.to_subtype
    obtain ⟨z, hz⟩ := Finite.exists_infinite_fiber (rangeFactorization k)
    have hz' : (rangeFactorization k ⁻¹' {z}).Infinite := Set.infinite_coe_iff.1 hz
    have hzmem : (z : X) ∈ ⋂ n, F n := by
      refine mem_iInter.2 fun n ↦ ?_
      obtain ⟨m, hm, hnm⟩ := hz'.exists_gt n
      have hkm : k m = z := congrArg Subtype.val hm
      exact hkm ▸ hF hnm.le (hk m).1
    obtain ⟨m, hm⟩ := hz'.nonempty
    have hkm : k m = z := congrArg Subtype.val hm
    exact (hk m).2 (hkm ▸ hzmem)
  obtain ⟨O, hO, hEO, hinf⟩ := hT.exists_superset hrange hfin
  obtain ⟨N, hN⟩ : ∃ N, F N ⊆ O := by
    by_contra! hne
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ F n \ O) (fun n ↦ sdiff_subset_sdiff_left (hF n.le_succ))
      (fun n ↦ not_subset.1 (hne n)) (h0.diff hO) (fun n ↦ (hc n).sdiff hO)
    rw [mem_iInter] at hy
    exact (hy 0).2 (hEO (mem_iInter.2 fun n ↦ (hy n).1))
  refine hinf (((finite_Iio N).image k).subset ?_)
  rintro _ ⟨⟨n, rfl⟩, hnO⟩
  refine ⟨n, ?_, rfl⟩
  by_contra hn
  exact hnO (hN (hF (not_lt.1 hn) (hk n).1))

/-- A compact hereditarily Lindelöf space with the thinning property is finite. -/
theorem Thinning.finite_of_compactSpace [CompactSpace X] [HereditarilyLindelofSpace X]
    (hT : Thinning X) : Finite X := by
  by_contra hX
  rw [not_finite_iff_infinite] at hX
  let 𝓕 : Set (Set X) := {F | IsClosed F ∧ F.Infinite}
  obtain ⟨M, hM⟩ : ∃ M, Minimal (· ∈ 𝓕) M := by
    refine zorn_superset 𝓕 fun c hc𝓕 hchain ↦ ?_
    rcases c.eq_empty_or_nonempty with rfl | ⟨F₀, hF₀⟩
    · exact ⟨univ, ⟨isClosed_univ, infinite_univ⟩, by simp⟩
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun F hF ↦ (hc𝓕 hF).1, ?_⟩,
      fun F hF ↦ sInter_subset_of_mem hF⟩
    obtain ⟨r, hrc, hr, hcover⟩ :=
      (HereditarilyLindelofSpace.isLindelof (⋂₀ c)ᶜ).elim_countable_subcover_image
        (b := c) (c := fun F ↦ Fᶜ) (fun F hF ↦ (hc𝓕 hF).1.isOpen_compl) (by
          intro x hx
          simp only [mem_compl_iff, mem_sInter, not_forall] at hx
          obtain ⟨F, hF, hxF⟩ := hx
          exact mem_biUnion hF hxF)
    obtain ⟨G, hG⟩ := (hr.insert F₀).exists_eq_range (insert_nonempty _ _)
    have hGc : ∀ n, G n ∈ c := fun n ↦
      insert_subset hF₀ hrc (hG ▸ mem_range_self n)
    have hleast : ∀ n, ∃ j, ∀ i ≤ n, G j ⊆ G i := by
      intro n
      induction n with
      | zero => exact ⟨0, fun i hi ↦ by rw [Nat.le_zero.1 hi]⟩
      | succ n ih =>
        obtain ⟨j, hj⟩ := ih
        rcases hchain.total (hGc j) (hGc (n + 1)) with h | h
        · exact ⟨j, fun i hi ↦ (Nat.le_succ_iff.1 hi).elim (hj i) fun he ↦ he ▸ h⟩
        · exact ⟨n + 1, fun i hi ↦
            (Nat.le_succ_iff.1 hi).elim (fun hi ↦ h.trans (hj i hi)) fun he ↦ he ▸ subset_rfl⟩
    let H : ℕ → Set X := fun n ↦ ⋂ i ∈ Iic n, G i
    have hH : (⋂ n, H n).Infinite :=
      hT.infinite_iInter (fun m n hmn ↦ biInter_subset_biInter_left (Iic_subset_Iic.2 hmn))
        (fun n ↦ isClosed_biInter fun i _ ↦ (hc𝓕 (hGc i)).1)
        (isClosed_biInter fun i _ ↦ (hc𝓕 (hGc i)).1).isCompact
        (fun n ↦ by
          obtain ⟨j, hj⟩ := hleast n
          exact (hc𝓕 (hGc j)).2.mono (subset_iInter₂ hj))
    refine hH.mono fun x hx ↦ ?_
    have hxG : ∀ n, x ∈ G n := fun n ↦ mem_iInter₂.1 (mem_iInter.1 hx n) n (mem_Iic.2 le_rfl)
    by_contra hxc
    obtain ⟨F, hFr, hxF⟩ := mem_iUnion₂.1 (hcover hxc)
    obtain ⟨n, rfl⟩ : F ∈ range G := hG ▸ mem_insert_of_mem _ hFr
    exact hxF (hxG n)
  obtain ⟨x, hxM⟩ := hM.prop.2.nonempty
  obtain ⟨U, hU, hxU, hMU⟩ := hT _ hM.prop.2 x
  exact (hM.le_of_le ⟨hM.prop.1.sdiff hU, hMU⟩ sdiff_subset hxM).2 hxU

/-! ### Anticompactness -/

/-- A subspace of a space with no nontrivial convergent sequence has none. -/
theorem not_hasNontrivialConvergentSequence_subtype (hn : ¬HasNontrivialConvergentSequence X)
    (K : Set X) : ¬HasNontrivialConvergentSequence K := by
  rintro ⟨f, x, hf, ht⟩
  exact hn ⟨fun n ↦ (f n : X), x, Subtype.val_injective.comp hf,
    (continuous_subtypeVal.tendsto x).comp ht⟩

/-- A space with no nontrivial convergent sequence, all of whose compact subspaces are
hereditarily Lindelöf, is anticompact. -/
theorem anticompactSpace_of_compact_hereditarilyLindelof
    (hn : ¬HasNontrivialConvergentSequence X)
    (hK : ∀ K : Set X, IsCompact K → HereditarilyLindelofSpace K) : AnticompactSpace X where
  finite_of_isCompact K hK' := by
    have : CompactSpace K := isCompact_iff_compactSpace.mp hK'
    have := hK K hK'
    exact Set.finite_coe_iff.mp
      (thinning_of_not_hasNontrivialConvergentSequence
        (not_hasNontrivialConvergentSequence_subtype hn K)).finite_of_compactSpace

/-- A hereditarily Lindelöf space with no nontrivial convergent sequence is anticompact. -/
theorem anticompactSpace_of_hereditarilyLindelofSpace [HereditarilyLindelofSpace X]
    (hn : ¬HasNontrivialConvergentSequence X) : AnticompactSpace X :=
  anticompactSpace_of_compact_hereditarilyLindelof hn fun _ _ ↦ inferInstance

/-- A space with a σ-locally finite network and no nontrivial convergent sequence is
anticompact: its compact subspaces have countable networks, hence are hereditarily Lindelöf. -/
theorem anticompactSpace_of_sigmaLocallyFiniteNetwork [SigmaLocallyFiniteNetwork X]
    (hn : ¬HasNontrivialConvergentSequence X) : AnticompactSpace X :=
  anticompactSpace_of_compact_hereditarilyLindelof hn fun K hK ↦ by
    have : CompactSpace K := isCompact_iff_compactSpace.mp hK
    have : SigmaLocallyFiniteNetwork K := SigmaLocallyFiniteNetwork.of_isInducing
      (f := ((↑) : K → X)) IsInducing.subtypeVal
    have : CountableNetwork K := SigmaLocallyFiniteNetwork.countable_of_lindelof
    exact CountableNetwork.hereditarilyLindelof

/-- A compact subset of a locally countable space is countable. -/
theorem LocallyCountableSpace.countable_of_isCompact [LocallyCountableSpace X] {K : Set X}
    (hK : IsCompact K) : K.Countable := by
  choose s hs hsc using fun x : X ↦ LocallyCountableSpace.out x
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun x : X ↦ interior (s x))
    (fun _ ↦ isOpen_interior) fun x _ ↦ mem_iUnion.2 ⟨x, mem_interior_iff_mem_nhds.2 (hs x)⟩
  exact (t.countable_toSet.biUnion fun x _ ↦ (hsc x)).mono
    (ht.trans (iUnion₂_mono fun x _ ↦ interior_subset))

/-- A locally countable space with no nontrivial convergent sequence is anticompact. -/
theorem anticompactSpace_of_locallyCountableSpace [LocallyCountableSpace X]
    (hn : ¬HasNontrivialConvergentSequence X) : AnticompactSpace X :=
  anticompactSpace_of_compact_hereditarilyLindelof hn fun K hK ↦ by
    have := (LocallyCountableSpace.countable_of_isCompact hK).to_subtype
    exact ⟨fun s _ ↦ s.to_countable.isLindelof⟩

/-! ### Paracompact locally countable spaces -/

/-- A locally countable paracompact space has a σ-locally finite network of singletons. -/
theorem sigmaLocallyFiniteNetwork_of_paracompactSpace [LocallyCountableSpace X]
    [ParacompactSpace X] : SigmaLocallyFiniteNetwork X := by
  classical
  choose s hs hsc using fun x : X ↦ LocallyCountableSpace.out x
  obtain ⟨v, hvo, hvc, hvf, hvs⟩ := precise_refinement (fun x : X ↦ interior (s x))
    (fun _ ↦ isOpen_interior)
    (eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨x, mem_interior_iff_mem_nhds.2 (hs x)⟩)
  have hvcount : ∀ b, (v b).Countable := fun b ↦
    (hsc b).mono ((hvs b).trans interior_subset)
  -- an enumeration of each nonempty `v b`
  have hg : ∀ b : {b // (v b).Nonempty}, ∃ g : ℕ → X, v b = range g := fun b ↦
    (hvcount b).exists_eq_range b.property
  choose g hg using hg
  refine ⟨⟨fun n ↦ range fun b : {b // (v b).Nonempty} ↦ ({g b n} : Set X), ?_, fun n ↦ ?_⟩⟩
  · intro x U _ hx
    obtain ⟨b, hb⟩ := mem_iUnion.1 (hvc ▸ mem_univ x : x ∈ ⋃ b, v b)
    let b' : {b // (v b).Nonempty} := ⟨b, x, hb⟩
    obtain ⟨n, hn⟩ : x ∈ range (g b') := (hg b') ▸ hb
    refine ⟨{x}, mem_iUnion.2 ⟨n, b', by simp only [hn]⟩, rfl, ?_⟩
    simpa using hx
  · have : LocallyFinite fun b : {b // (v b).Nonempty} ↦ ({g b n} : Set X) :=
      (hvf.comp_injective Subtype.val_injective).subset fun b ↦ by
        rw [Function.comp_apply, singleton_subset_iff, hg b]
        exact mem_range_self n
    exact this.on_range

/-! ### Locally countable spaces of countable spread -/

omit [TopologicalSpace X] in
/-- A union of countably many countable sets, indexed by a type of size at most `ℵ₁`, has at most
`ℵ₁` points. -/
theorem mk_iUnion_le_aleph_one {ι : Type u} (f : ι → Set X) (hf : ∀ i, (f i).Countable)
    (hι : #ι ≤ aleph 1) : #(⋃ i, f i) ≤ aleph 1 :=
  (mk_iUnion_le f).trans <| mul_le_of_le (aleph0_le_aleph 1) hι
    (ciSup_le' fun i ↦ (mk_le_aleph0_iff.2 (hf i).to_subtype).trans (aleph0_le_aleph 1))

omit [TopologicalSpace X] in
/-- On a well-founded relation, choose colours from an uncountable set so that each point has a
colour different from those of the earlier points of a given countable set. -/
theorem exists_colouring {C : Type u} (hC : ¬Countable C) (r : X → X → Prop)
    (hwf : WellFounded r) (N : X → Set X) (hN : ∀ y, (N y).Countable) :
    ∃ c : X → C, ∀ x y, x ∈ N y → r x y → c x ≠ c y := by
  classical
  obtain ⟨c0⟩ : Nonempty C := by
    by_contra h
    have := not_nonempty_iff.1 h
    exact hC inferInstance
  have hex : ∀ (y : X) (ih : ∀ x, r x y → C),
      ∃ col : C, ∀ x (hx : r x y), x ∈ N y → ih x hx ≠ col := by
    intro y ih
    by_contra! h
    refine hC (Set.countable_univ_iff.1 (((hN y).image
      (fun x ↦ if hx : r x y then ih x hx else c0)).mono fun col _ ↦ ?_))
    obtain ⟨x, hx, hxN, hxc⟩ := h col
    exact ⟨x, hxN, by simp [hx, hxc]⟩
  refine ⟨hwf.fix fun y ih ↦ Classical.choose (hex y ih), fun x y hxN hxy ↦ ?_⟩
  rw [hwf.fix_eq (fun y ih ↦ Classical.choose (hex y ih)) y]
  exact Classical.choose_spec (hex y fun x _ ↦ hwf.fix (fun y ih ↦ Classical.choose (hex y ih)) x)
    x hxy hxN

/-- A locally countable space of countable spread has at most `ℵ₁` points. -/
theorem mk_le_aleph_one_of_countableSpread [CountableSpread X] [LocallyCountableSpace X] :
    #X ≤ aleph 1 := by
  by_contra hlt
  rw [not_le] at hlt
  -- countable open neighbourhoods
  choose s hs hsc using fun x : X ↦ LocallyCountableSpace.out x
  let V : X → Set X := fun x ↦ interior (s x)
  have hVo : ∀ x, IsOpen (V x) := fun _ ↦ isOpen_interior
  have hxV : ∀ x, x ∈ V x := fun x ↦ mem_interior_iff_mem_nhds.2 (hs x)
  have hVc : ∀ x, (V x).Countable := fun x ↦ (hsc x).mono interior_subset
  -- a well-order, and the greedily chosen set `T`
  obtain ⟨r, hr⟩ : ∃ r : X → X → Prop, IsWellOrder X r := ⟨WellOrderingRel, inferInstance⟩
  have hwf : WellFounded r := hr.wf
  let F : (y : X) → (∀ x, r x y → Prop) → Prop :=
    fun y ih ↦ ∀ x (hx : r x y), ih x hx → y ∉ V x
  let f : X → Prop := hwf.fix F
  have hf : ∀ y, f y ↔ ∀ x, r x y → f x → y ∉ V x := fun y ↦ Iff.of_eq (hwf.fix_eq F y)
  let T : Set X := {y | f y}
  -- `T` has more than `ℵ₁` points
  have hTbig : aleph 1 < #T := by
    by_contra hT
    rw [not_lt] at hT
    have hU : #(⋃ x : T, V x) ≤ aleph 1 := mk_iUnion_le_aleph_one (fun x : T ↦ V x)
      (fun x ↦ hVc x) hT
    have hcover : (univ : Set X) ⊆ (⋃ x : T, V x) ∪ T := by
      intro y _
      by_cases hy : y ∈ T
      · exact Or.inr hy
      · refine Or.inl ?_
        have : ¬f y := hy
        rw [hf y] at this
        push Not at this
        obtain ⟨x, hxy, hfx, hyx⟩ := this
        exact mem_iUnion.2 ⟨⟨x, hfx⟩, hyx⟩
    have : #X ≤ aleph 1 := by
      calc #X = #(univ : Set X) := mk_univ.symm
        _ ≤ #((⋃ x : T, V x) ∪ T : Set X) := mk_le_mk_of_subset hcover
        _ ≤ #(⋃ x : T, V x) + #T := mk_union_le _ _
        _ ≤ aleph 1 := add_le_of_le (aleph0_le_aleph 1) hU hT
    exact absurd hlt (not_lt.2 this)
  -- colour `T` with `ℵ₁` colours
  let C : Type u := (aleph 1).out
  have hC : ¬Countable C := by
    rw [← mk_le_aleph0_iff, mk_out, not_le]
    exact aleph0_lt_aleph_one
  obtain ⟨c, hc⟩ := exists_colouring hC r hwf (fun y ↦ V y ∩ T)
    (fun y ↦ (hVc y).mono inter_subset_left)
  -- some colour class of `T` is uncountable
  obtain ⟨col, hcol⟩ : ∃ col : C, ¬ (T ∩ c ⁻¹' {col}).Countable := by
    by_contra! h
    have hle : #T ≤ aleph 1 := by
      have hsub : T ⊆ ⋃ col : C, T ∩ c ⁻¹' {col} := fun y hy ↦
        mem_iUnion.2 ⟨c y, hy, rfl⟩
      calc #T ≤ #(⋃ col : C, T ∩ c ⁻¹' {col}) := mk_le_mk_of_subset hsub
        _ ≤ aleph 1 := mk_iUnion_le_aleph_one _ h (by rw [mk_out])
    exact absurd hle (not_le.2 hTbig)
  -- that class is discrete
  have hcount : Countable (T ∩ c ⁻¹' {col} : Set X) :=
    CountableSpread.countable_index (X := X) (ι := (T ∩ c ⁻¹' {col} : Set X))
      (fun x ↦ x.val) (fun x ↦ V x.val) (fun x ↦ hVo x.val) (by
        rintro ⟨x, hxT, hxc⟩ ⟨y, hyT, hyc⟩
        refine ⟨fun hyx ↦ ?_, fun h ↦ ?_⟩
        · rcases trichotomous_of r x y with h | h | h
          · exact absurd hyx ((hf y).1 hyT x h hxT)
          · exact Subtype.ext h
          · exact absurd (hxc.trans hyc.symm) (hc y x ⟨hyx, hyT⟩ h).symm
        · have hxy : x = y := congrArg Subtype.val h
          subst hxy
          exact hxV x)
  exact hcol (Set.countable_coe_iff.1 hcount)

/-- A locally countable space of countable spread has at most `𝔠` points. -/
theorem mk_le_continuum_of_countableSpread [CountableSpread X] [LocallyCountableSpace X] :
    #X ≤ continuum :=
  mk_le_aleph_one_of_countableSpread.trans aleph_one_le_continuum

end TopologyByExample.SatN
