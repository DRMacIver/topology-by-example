/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Cardinals.Inequalities
public import Mathlib.Topology.Spectral.Prespectral
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.NormalDimension
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.RadialMore
import Mathlib.Topology.Order.SuccPred

/-!
# Well orders with their order topologies

Initial segments are compact and open. The intervals ending at a point
give a decreasing well-ordered basis. Successors also relate the cardinality
of the space to the size of any dense subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

namespace OrdinalTopologySpace

section Linear

variable [LinearOrder X] [WellFoundedLT X] [OrderTopology X]

private theorem compact_initial (x : X) : IsCompact (Iic x) := by
  have : Nonempty X := ⟨x⟩
  let : OrderBot X := WellFoundedLT.toOrderBot X
  let : ConditionallyCompleteLinearOrderBot X :=
    WellFoundedLT.conditionallyCompleteLinearOrderBot X
  exact Icc_bot (a := x) ▸ isCompact_Icc

private theorem open_initial (x : X) : IsOpen (Iic x) := by
  let : SuccOrder X := SuccOrder.ofLinearWellFoundedLT X
  exact SuccOrder.isOpen_Iic

omit [TopologicalSpace X] [WellFoundedLT X] [OrderTopology X] in
private theorem minimum_singleton {x : X} (h : ¬ ∃ a, a < x) : Iic x = {x} := by
  ext y
  exact ⟨fun hy ↦ le_antisymm hy (le_of_not_gt fun he ↦ h ⟨y, he⟩),
    fun hy ↦ (show y = x from hy).le⟩

private theorem compact_interval (a x : X) : IsCompact (Ioc a x) := by
  have he : Ioc a x = Iic x ∩ (Iic a)ᶜ := by ext; simp [and_comm]
  rw [he]
  exact (compact_initial x).inter_right (open_initial a).isClosed_compl

private theorem left_interval {U : Set X} {x : X} (hu : U ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x, V ⊆ Iic x ∧ ∀ z ∈ V, Icc z x ⊆ U := by
  by_cases hx : ∃ a, a < x
  · obtain ⟨a, ha, hs⟩ := exists_Ioc_subset_of_mem_nhds hu hx
    exact ⟨Ioc a x, (isOpen_Ioi.inter (open_initial x)).mem_nhds ⟨ha, le_rfl⟩,
      Ioc_subset_Iic_self, fun _ hz _ hy ↦ hs ⟨hz.1.trans_le hy.1, hy.2⟩⟩
  · have ho := open_initial x
    rw [minimum_singleton hx] at ho
    refine ⟨{x}, ho.mem_nhds rfl, singleton_subset_iff.mpr le_rfl, ?_⟩
    rintro _ rfl
    simpa using (mem_of_mem_nhds hu)

end Linear

/-- Pull back the order of a subset of the naturals. -/
theorem of_countable_discrete [Countable X] [DiscreteTopology X] : OrdinalTopologySpace X := by
  obtain ⟨f, hi⟩ := Countable.exists_injective_nat X
  let o : LinearOrder X := LinearOrder.lift' f hi
  have hw : WellFoundedLT X := InvImage.wf f wellFounded_lt
  have hd : @DiscreteTopology X (Preorder.topology X) := by
    let : TopologicalSpace X := Preorder.topology X
    have : OrderTopology X := ⟨rfl⟩
    apply discreteTopology_iff_isOpen_singleton.mpr
    intro x
    have hf : (Iio x).Finite := (finite_Iio (f x)).preimage hi.injOn
    rw [← show Iic x \ Iio x = {x} by
      ext y
      simp [le_antisymm_iff, and_comm]]
    exact (open_initial x).sdiff hf.isClosed
  exact ⟨o, hw, ⟨DiscreteTopology.eq_bot.trans hd.eq_bot.symm⟩⟩

/-- Left half-open intervals ending at each point are compact open neighbourhoods. -/
theorem compactOpenBasis [h : OrdinalTopologySpace X] : PrespectralSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  let : SuccOrder X := SuccOrder.ofLinearWellFoundedLT X
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ hU ↦ hU.1) fun x U hx ho ↦ ?_⟩
  by_cases hp : ∃ a, a < x
  · obtain ⟨a, ha, hs⟩ := exists_Ioc_subset_of_mem_nhds (ho.mem_nhds hx) hp
    exact ⟨Ioc a x, ⟨SuccOrder.isOpen_Ioc, compact_interval a x⟩, ⟨ha, le_rfl⟩, hs⟩
  · exact ⟨Iic x, ⟨open_initial x, compact_initial x⟩, le_rfl,
      by rwa [minimum_singleton hp, singleton_subset_iff]⟩

/-- Predecessors index a decreasing well-ordered neighbourhood basis. -/
theorem wellBased_of_ordinal [h : OrdinalTopologySpace X] : RadialMore.WellBased X := by
  obtain ⟨o, hw, ht⟩ := h.out
  let : SuccOrder X := SuccOrder.ofLinearWellFoundedLT X
  refine ⟨fun x ↦ ?_⟩
  by_cases hp : ∃ a, a < x
  · have : Nonempty (Iio x) := ⟨⟨hp.choose, hp.choose_spec⟩⟩
    apply RadialMore.based (B := fun a : Iio x ↦ Ioc a.val x)
    refine ⟨hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩, ?_⟩
    · obtain ⟨a, ha, hs⟩ := exists_Ioc_subset_of_mem_nhds hu hp
      exact ⟨⟨a, ha⟩, trivial, hs⟩
    · rintro ⟨a, _, hs⟩
      exact mem_of_superset (SuccOrder.isOpen_Ioc.mem_nhds ⟨a.property, le_rfl⟩) hs
    · exact fun _ _ hab ↦ Ioc_subset_Ioc_left hab
  · have ho := open_initial x
    rw [minimum_singleton hp] at ho
    rw [(isOpen_singleton_iff_nhds_eq_pure _).mp ho]
    exact RadialMore.based_countable _

/-- Every bounded initial segment of a closed discrete subspace is finite. -/
theorem countableExtent [h : OrdinalTopologySpace X] :
    ∀ D : Set X, ¬ D.Countable → ∃ x, AccPt x (𝓟 D) := by
  obtain ⟨o, hw, ht⟩ := h.out
  apply countableExtent_iff.mpr
  intro D hc hd
  let f (x : D) := (D ∩ Iic x.val).ncard
  have hf : StrictMono f := by
    intro x y hxy
    have hfin := ((compact_initial y.val).inter_left hc).finite
      (hd.mono (inter_subset_left (t := Iic y.val)))
    apply ncard_lt_ncard _ hfin
    exact ⟨inter_subset_inter_right D (Iic_subset_Iic.mpr hxy.le),
      fun h ↦ hxy.not_ge (h ⟨y.property, le_rfl⟩).2⟩
  exact hf.injective.countable

/-- Extend a closed set to the left up to the first obstruction from the other set. -/
theorem ultranormal [h : OrdinalTopologySpace X] : UltranormalSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  refine ⟨fun A B ha hb hd ↦ ?_⟩
  let U := {x | ∃ a ∈ A, x ≤ a ∧ Icc x a ⊆ Bᶜ}
  have hA : A ⊆ U := fun x hx ↦ ⟨x, hx, le_rfl, by
    rw [Icc_self, singleton_subset_iff]
    exact hd.le_compl_right hx⟩
  have hB : B ⊆ Uᶜ := by
    rintro x hx ⟨a, _, hxa, hs⟩
    exact hs ⟨le_rfl, hxa⟩ hx
  refine ⟨U, ⟨isOpen_compl_iff.mp ?_, ?_⟩, hA, hB⟩
  · apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨V, hv, hle, hs⟩ := left_interval
      (ha.isOpen_compl.mem_nhds (show x ∈ Aᶜ from fun ha' ↦ hx (hA ha')))
    apply mem_of_superset hv
    rintro z hz ⟨a, ha', hza, hsub⟩
    have hxa : x ≤ a := le_of_not_gt fun hax ↦ hs z hz ⟨hza, hax.le⟩ ha'
    exact hx ⟨a, ha', hxa, (Icc_subset_Icc_left (hle hz)).trans hsub⟩
  · apply isOpen_iff_mem_nhds.mpr
    rintro x ⟨a, ha', hxa, hsub⟩
    obtain ⟨V, hv, hle, hs⟩ := left_interval
      (hb.isOpen_compl.mem_nhds (hsub ⟨le_rfl, hxa⟩))
    refine mem_of_superset hv fun z hz ↦ ⟨a, ha', (hle hz).trans hxa, ?_⟩
    intro y hy
    rcases le_total y x with h | h
    · exact hs z hz ⟨hy.1, h⟩
    · exact hsub ⟨h, hy.2⟩

open Cardinals in
/-- All points other than a possible last point have distinct isolated successors. -/
theorem cardinality_of_density [h : OrdinalTopologySpace X] (hD : density X ≤ 𝔠) : #X ≤ 𝔠 := by
  classical
  obtain ⟨o, hw, ht⟩ := h.out
  let : SuccOrder X := SuccOrder.ofLinearWellFoundedLT X
  obtain ⟨D, hd, hn⟩ := (density_le_iff aleph0_le_continuum).mp hD
  have hs (x : X) (hx : ¬ IsMax x) : Order.succ x ∈ D := by
    apply hd.mem_of_isOpen_singleton
    rw [← (Order.covBy_succ_of_not_isMax hx).Ioc_eq]
    exact SuccOrder.isOpen_Ioc
  let f (x : X) : Option D := if hx : IsMax x then none else some ⟨Order.succ x, hs x hx⟩
  have hne (x y : X) (hxy : x < y) : f x ≠ f y := by
    have hx : ¬ IsMax x := not_isMax_iff.mpr ⟨y, hxy⟩
    by_cases hy : IsMax y
    · simp [f, hx, hy]
    intro he
    have heq : Order.succ x = Order.succ y := by simpa [f, hx, hy] using he
    exact (Order.lt_succ_iff_not_isMax.mpr hy).not_ge (heq ▸ Order.succ_le_of_lt hxy)
  have hi : Function.Injective f := by
    intro x y he
    exact le_antisymm (le_of_not_gt fun h' ↦ hne y x h' he.symm)
      (le_of_not_gt fun h' ↦ hne x y h' he)
  apply (mk_le_of_injective hi).trans
  rw [mk_option]
  exact (add_le_add hn (one_le_aleph0.trans aleph0_le_continuum)).trans_eq
    (add_eq_self aleph0_le_continuum)

/-- Countable local bases force every closed initial segment to be countable. -/
theorem locallyCountable [h : OrdinalTopologySpace X] [FirstCountableTopology X] :
    LocallyCountableSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  refine ⟨fun x ↦ ⟨Iic x, (open_initial x).mem_nhds le_rfl, ?_⟩⟩
  refine wellFounded_lt.induction (C := fun x : X ↦ (Iic x).Countable) x fun x ih ↦ ?_
  by_cases hp : ∃ a, a < x
  · obtain ⟨U, ho, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
    choose a ha hs using fun n ↦ exists_Ioc_subset_of_mem_nhds
      ((ho n).2.mem_nhds (ho n).1) hp
    apply ((countable_iUnion fun n ↦ ih (a n) (ha n)).insert x).mono
    intro y hy
    rcases eq_or_ne y x with h | h
    · exact Or.inl h
    obtain ⟨n, _, hn⟩ := hb.toHasBasis.mem_iff.mp
      (isClosed_singleton.isOpen_compl.mem_nhds (show x ∈ ({y} : Set X)ᶜ from Ne.symm h))
    exact Or.inr (mem_iUnion.mpr ⟨n, le_of_not_gt fun he ↦ hn (hs n ⟨he, hy⟩) rfl⟩)
  · rw [minimum_singleton hp]
    exact countable_singleton _

section Tails

variable [LinearOrder X] [WellFoundedLT X] [OrderTopology X]

private theorem bounded (hn : ¬ LindelofSpace X) (f : ℕ → X) : BddAbove (range f) := by
  by_contra h
  apply hn
  have he : ⋃ n, Iic (f n) = Set.univ := by
    apply eq_univ_of_forall
    intro x
    by_contra hx
    apply h
    refine ⟨x, ?_⟩
    rintro _ ⟨n, rfl⟩
    exact le_of_not_ge fun hg ↦ hx (mem_iUnion.mpr ⟨n, hg⟩)
  exact ⟨he ▸ isLindelof_iUnion fun n ↦ (compact_initial (f n)).isLindelof⟩

/-- Every open cover admits a tail whose bounded initial intervals lie in cover members. -/
theorem tail (hn : ¬ LindelofSpace X) (U : Set (Set X)) (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = Set.univ) : ∃ c, ∀ y, ∃ u ∈ U, Ioc c y ⊆ u := by
  have : Nonempty X := by
    by_contra! h
    exact hn inferInstance
  let : OrderBot X := WellFoundedLT.toOrderBot X
  let : ConditionallyCompleteLinearOrderBot X :=
    WellFoundedLT.conditionallyCompleteLinearOrderBot X
  by_contra! h
  choose g hg using h
  let x (n : ℕ) := g^[n] ⊥
  have ste (n : ℕ) : x (n+1) = g (x n) := Function.iterate_succ_apply' _ _ _
  have hu : ∀ y, ∃ u ∈ U, y ∈ u := fun y ↦ mem_sUnion.mp (hc.symm ▸ mem_univ y)
  have lt (n : ℕ) : x n < x (n+1) := by
    rw [ste]
    obtain ⟨u, hU, _⟩ := hu (x n)
    by_contra! he
    exact hg (x n) u hU ((Ioc_eq_empty_of_le he).symm ▸ empty_subset u)
  let s := ⨆ n, x n
  have hx (n : ℕ) : x n ≤ s := le_ciSup (bounded hn x) n
  obtain ⟨u, hU, hsu⟩ := hu s
  obtain ⟨a, ha, hs⟩ := exists_Ioc_subset_of_mem_nhds ((ho u hU).mem_nhds hsu)
    ⟨x 0, (lt 0).trans_le (hx 1)⟩
  obtain ⟨n, hna⟩ := exists_lt_of_lt_ciSup ha
  exact hg (x n) u hU ((Ioc_subset_Ioc hna.le (ste n ▸ hx (n+1))).trans hs)

private theorem subcover (c : X) (U : Set (Set X)) (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = Set.univ) : ∃ F : Set (Set X), F.Finite ∧ Iic c ⊆ ⋃₀ F ∧
      ∀ v ∈ F, IsClopen v ∧ ∃ u ∈ U, v ⊆ u := by
  have : OrdinalTopologySpace X := ⟨inferInstance, inferInstance, inferInstance⟩
  have h (x : X) : ∃ V, IsClopen V ∧ x ∈ V ∧ ∃ u ∈ U, V ⊆ u := by
    obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ U by rw [hc]; trivial)
    obtain ⟨V, hv, hxv, hs⟩ := compactOpenBasis.isTopologicalBasis
      |>.exists_subset_of_mem_open hx (ho u hu)
    exact ⟨V, ⟨hv.2.isClosed, hv.1⟩, hxv, u, hu, hs⟩
  choose V hv hx hs using h
  obtain ⟨t, -, ht⟩ := (compact_initial c).elim_nhds_subcover V fun x _ ↦
    (hv x).isOpen.mem_nhds (hx x)
  refine ⟨V '' t, t.finite_toSet.image _, ?_, ?_⟩
  · intro x hxc
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht hxc)
    exact mem_sUnion.mpr ⟨V i, ⟨i, hi, rfl⟩, hxi⟩
  · rintro _ ⟨i, _, rfl⟩
    exact ⟨hv i, hs i⟩

private theorem tail_clopen (c : X) : IsClopen (Ioi c) :=
  ⟨by simpa using (open_initial c).isClosed_compl, isOpen_Ioi⟩

private theorem strong (hn : ¬ LindelofSpace X) : StronglyCollectionwiseNormalSpace X := by
  constructor
  intro R hr
  choose U ho hx hu using hr
  have hc : ⋃₀ range U = Set.univ := by
    rw [sUnion_range]
    exact iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hx x⟩
  obtain ⟨c, htail⟩ := tail hn (range U) (forall_mem_range.mpr ho) hc
  obtain ⟨F, hf, hsub, hF⟩ := subcover c (range U) (forall_mem_range.mpr ho) hc
  let G := insert (Ioi c) F
  have hG (v : Set X) (hv : v ∈ G) : IsClopen v ∧ ∀ y ∈ v, ∀ z ∈ v, R y z := by
    rcases hv with rfl | hv
    · refine ⟨tail_clopen c, fun y hy z hz ↦ ?_⟩
      obtain ⟨_, ⟨i, rfl⟩, hs⟩ := htail (max y z)
      exact hu i y (hs ⟨hy, le_max_left _ _⟩) z (hs ⟨hz, le_max_right _ _⟩)
    · obtain ⟨hcl, _, ⟨i, rfl⟩, hs⟩ := hF v hv
      exact ⟨hcl, fun y hy z hz ↦ hu i y (hs hy) z (hs hz)⟩
  refine ⟨fun x y ↦ ∀ v ∈ G, x ∈ v ↔ y ∈ v, fun x ↦ ?_, fun x y z hxy hyz ↦ ?_⟩
  · let W := fun v : Set X ↦ {y | x ∈ v ↔ y ∈ v}
    have hw (v : Set X) (hv : v ∈ G) : IsOpen (W v) := by
      by_cases h : x ∈ v
      · simpa [W, h] using (hG v hv).1.isOpen
      · simp only [W, h, false_iff]
        exact (hG v hv).1.isClosed.isOpen_compl
    exact ⟨⋂ v ∈ G, W v, (hf.insert _).isOpen_biInter hw,
      mem_iInter₂.mpr fun _ _ ↦ Iff.rfl, fun _ hy _ hz v hv ↦
        (show x ∈ v ↔ _ from mem_iInter₂.mp hy v hv).symm.trans (mem_iInter₂.mp hz v hv)⟩
  · have hex : ∃ v ∈ G, x ∈ v := by
      rcases le_or_gt x c with h | h
      · obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hsub h)
        exact ⟨v, Or.inr hv, hxv⟩
      · exact ⟨Ioi c, Or.inl rfl, h⟩
    obtain ⟨v, hv, hxv⟩ := hex
    exact (hG v hv).2 x hxv z ((hyz v hv).mp ((hxy v hv).mp hxv))

private theorem shrink_tail (U : Set (Set X)) (c : X)
    (ht : ∀ y, ∃ u ∈ U, Ioc c y ⊆ u) :
    ∃ W : Set X → Set X, (∀ u ∈ U, IsClopen (W u) ∧ W u ⊆ u) ∧
      ∀ x > c, ∃ u ∈ U, x ∈ W u := by
  classical
  by_cases h : ∃ u ∈ U, Ioi c ⊆ u
  · obtain ⟨u, hu, hs⟩ := h
    refine ⟨fun v ↦ if v = u then Ioi c else ∅, fun v _ ↦ ?_, fun x hx ↦ ⟨u, hu, ?_⟩⟩
    · dsimp only
      split
      · subst v
        exact ⟨tail_clopen c, hs⟩
      · exact ⟨isClopen_empty, empty_subset _⟩
    · simpa using hx
  have hmiss (u : U) : (Ioi c \ u.val).Nonempty :=
    not_subset.mp fun he ↦ h ⟨u.val, u.property, he⟩
  choose m hm hmin using fun u ↦ wellFounded_lt.has_min _ (hmiss u)
  have hub (y : X) : ∃ u : U, y < m u := by
    obtain ⟨u, hu, hs⟩ := ht y
    exact ⟨⟨u, hu⟩, lt_of_not_ge fun hle ↦ (hm ⟨u, hu⟩).2 (hs ⟨(hm ⟨u, hu⟩).1, hle⟩)⟩
  have next (b : X) : ∃ u : U, b < m u ∧ ∀ v : U, b < m v → m u ≤ m v := by
    obtain ⟨v, hv⟩ := hub b
    obtain ⟨_, ⟨⟨u, rfl⟩, hbu⟩, hs⟩ := wellFounded_lt.has_min (range m ∩ Ioi b)
      ⟨m v, ⟨v, rfl⟩, hv⟩
    exact ⟨u, hbu, fun w hw ↦ le_of_not_gt (hs _ ⟨⟨w, rfl⟩, hw⟩)⟩
  choose g hg hleast using next
  let a (b : range m) := (g b.val).val
  have hlt (b d : range m) (hbd : b < d) : a b ≠ a d := by
    intro he
    have hle : m (g b.val) ≤ d.val := by
      obtain ⟨v, hv⟩ := d.property
      exact hv ▸ hleast b.val v (hv.symm ▸ hbd)
    rw [show g b.val = g d.val from Subtype.ext he] at hle
    exact (hg d.val).not_ge hle
  have hi : Function.Injective a := fun b d he ↦ le_antisymm
    (le_of_not_gt fun h' ↦ hlt d b h' he.symm) (le_of_not_gt fun h' ↦ hlt b d h' he)
  let W (u : Set X) := if h : u ∈ range a then Ioc c h.choose.val else ∅
  have hw (b : range m) : W (a b) = Ioc c b.val := by
    unfold W
    rw [dite_eq_left (mem_range_self _)]
    exact congrArg (fun d : range m ↦ Ioc c d.val) (hi (mem_range_self b).choose_spec)
  refine ⟨W, fun u _ ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases hu : u ∈ range a
    · obtain ⟨b, rfl⟩ := hu
      rw [hw]
      refine ⟨(tail_clopen c).inter ⟨isClosed_Iic, open_initial _⟩, fun y hy ↦ ?_⟩
      exact by_contra fun he ↦ hmin (g b.val) y ⟨hy.1, he⟩ (hy.2.trans_lt (hg b.val))
    · unfold W
      rw [dite_eq_right hu]
      exact ⟨isClopen_empty, empty_subset _⟩
  · obtain ⟨u, hu⟩ := hub x
    let b : range m := ⟨m u, mem_range_self _⟩
    exact ⟨a b, (g b.val).property, by rw [hw]; exact ⟨hx, hu.le⟩⟩

private theorem shrink (hn : ¬ LindelofSpace X) : ShrinkingSpace X := by
  constructor
  intro U ho hc
  obtain ⟨c, ht⟩ := tail hn U ho hc
  obtain ⟨F, hf, hsub, hF⟩ := subcover c U ho hc
  obtain ⟨W, hw, hcov⟩ := shrink_tail U c ht
  let V (u : Set X) := ⋃ v ∈ {v ∈ F | v ⊆ u}, v
  have hv (u : Set X) : IsClopen (V u) :=
    ⟨(hf.sep _).isClosed_biUnion fun v hv ↦ (hF v hv.1).1.isClosed,
      isOpen_biUnion fun v hv ↦ (hF v hv.1).1.isOpen⟩
  refine ⟨fun u ↦ V u ∪ W u, fun u hu ↦ ?_, fun x ↦ ?_⟩
  · have he := (hv u).union (hw u hu).1
    rw [he.isClosed.closure_eq]
    exact ⟨he.isOpen, union_subset (iUnion₂_subset fun v hv ↦ hv.2) (hw u hu).2⟩
  · rcases le_or_gt x c with h | h
    · obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hsub h)
      obtain ⟨u, hu, hs⟩ := (hF v hv).2
      exact ⟨u, hu, Or.inl (mem_iUnion₂.mpr ⟨v, ⟨hv, hs⟩, hxv⟩)⟩
    · obtain ⟨u, hu, hxu⟩ := hcov x h
      exact ⟨u, hu, Or.inr hxu⟩

end Tails

/-- Assign clopen intervals to selected members on the tail. -/
theorem shrinking [h : OrdinalTopologySpace X] : ShrinkingSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  by_cases hn : LindelofSpace X
  · exact shrinking_of_normal_paracompact
  exact shrink hn

/-- A diagonal neighbourhood covers the square of a tail in the non-Lindelöf case. -/
theorem stronglyCollectionwise [h : OrdinalTopologySpace X] :
    StronglyCollectionwiseNormalSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  by_cases hn : LindelofSpace X
  · have : FullyT4Space X := fullyT4Space_of_normalSpace_of_paracompactSpace
    exact strongCollectionwise_of_fullyT4
  exact strong hn

section Cozero

private def Covers (U S : Set X) : Prop :=
  ∃ V, IsCozero V ∧ Disjoint U V ∧ S ⊆ closure (U ∪ V)

private theorem enlarge {U S T : Set X} (h : Covers U S) (ht : IsClopen T)
    (hd : Disjoint U T) : Covers U (S ∪ T) := by
  obtain ⟨V, hv, hdv, hs⟩ := h
  have hc : IsCozero (V ∪ T) := by
    rw [← sUnion_pair]
    exact isCozero_sUnion ((countable_singleton T).insert V) (by
      rintro A (rfl | h)
      · exact hv
      · obtain rfl : A = T := h
        exact clopen_zero ht.compl)
  exact ⟨V ∪ T, hc, disjoint_union_right.mpr ⟨hdv, hd⟩, union_subset
    (hs.trans (closure_mono (union_subset_union_right _ subset_union_left)))
    (subset_union_right.trans (subset_union_right.trans subset_closure))⟩

private theorem combine {ι : Type*} [Countable ι] {U S : Set X} (A : ι → Set X)
    (h : ∀ i, Covers U (A i)) (hs : ∀ x ∈ S, x ∈ closure U ∨ ∃ i, x ∈ A i) : Covers U S := by
  choose V hv hd hsub using h
  refine ⟨⋃ i, V i, ?_, disjoint_iUnion_right.mpr hd, fun x hx ↦ ?_⟩
  · rw [← sUnion_range]
    exact isCozero_sUnion (countable_range V) (forall_mem_range.mpr hv)
  rcases hs x hx with hu | ⟨i, hi⟩
  · exact closure_mono subset_union_left hu
  · exact closure_mono (union_subset_union_right _ (subset_iUnion V i)) (hsub i hi)

variable [LinearOrder X] [WellFoundedLT X] [OrderTopology X]
variable {U : Set X} {G : ℕ → Set X}

private theorem cover_initial (ho : IsOpen U) (hG : ∀ n, IsOpen (G n))
    (he : Uᶜ = ⋂ n, G n) (x : X) : Covers U (Iic x) := by
  let : SuccOrder X := SuccOrder.ofLinearWellFoundedLT X
  refine wellFounded_lt.induction (C := fun x : X ↦ Covers U (Iic x)) x fun x ih ↦ ?_
  have h0 : Covers U ∅ :=
    ⟨∅, clopen_zero isClopen_empty.compl, disjoint_empty _, empty_subset _⟩
  by_cases hp : ∃ a, a < x
  · have step (a : X) (ha : a < x) : Iic x = Iic a ∪ Ioc a x := by
      ext y
      exact ⟨fun h ↦ (le_or_gt y a).imp_right fun h' ↦ ⟨h', h⟩,
        fun h ↦ h.elim (fun h' ↦ le_trans h' ha.le) (·.2)⟩
    by_cases hx : x ∈ U
    · obtain ⟨a, ha, hs⟩ := exists_Ioc_subset_of_mem_nhds (ho.mem_nhds hx) hp
      rw [step a ha]
      obtain ⟨V, hv, hd, hs'⟩ := ih a ha
      exact ⟨V, hv, hd, union_subset hs' (hs.trans (subset_union_left.trans subset_closure))⟩
    by_cases hc : x ∈ closure U
    · have hxG : ∀ n, x ∈ G n := mem_iInter.mp (he ▸ (show x ∈ Uᶜ from hx))
      choose a ha hs using fun n ↦ exists_Ioc_subset_of_mem_nhds
        ((hG n).mem_nhds (hxG n)) hp
      apply combine (fun n ↦ Iic (a n)) (fun n ↦ ih _ (ha n))
      intro y hy
      rcases lt_or_eq_of_le hy with h | rfl
      · obtain ⟨u, hu, hu'⟩ := mem_closure_iff.mp hc (Ioc y x)
          SuccOrder.isOpen_Ioc ⟨h, le_rfl⟩
        right
        by_contra! hle
        have huG : u ∈ ⋂ n, G n :=
          mem_iInter.mpr fun n ↦ hs n ⟨(lt_of_not_ge (hle n)).trans hu.1, hu.2⟩
        exact (show u ∈ Uᶜ from he.symm ▸ huG) hu'
      · exact Or.inl hc
    · obtain ⟨a, ha, hs⟩ := exists_Ioc_subset_of_mem_nhds
        (isClosed_closure.isOpen_compl.mem_nhds hc) hp
      rw [step a ha]
      exact enlarge (ih _ ha) ((tail_clopen a).inter ⟨isClosed_Iic, open_initial x⟩)
        (disjoint_compl_right.mono subset_closure hs)
  · rw [minimum_singleton hp]
    by_cases hx : x ∈ U
    · obtain ⟨V, hv, hd, -⟩ := h0
      exact ⟨V, hv, hd, singleton_subset_iff.mpr (subset_closure (Or.inl hx))⟩
    have ho' := open_initial x
    rw [minimum_singleton hp] at ho'
    simpa using enlarge h0 ⟨isClosed_singleton, ho'⟩ (disjoint_singleton_right.mpr hx)

private theorem cover_all (ho : IsOpen U) (hG : ∀ n, IsOpen (G n)) (he : Uᶜ = ⋂ n, G n) :
    Covers U Set.univ := by
  have h := cover_initial ho hG he
  by_cases hn : LindelofSpace X
  · obtain ⟨r, hr, hcover⟩ := (isLindelof_univ (X := X)).elim_countable_subcover
      Iic open_initial
      (fun x _ ↦ mem_iUnion.mpr ⟨x, le_rfl⟩)
    have : Countable r := hr
    apply combine (fun i : r ↦ Iic i.val) (fun i ↦ h i.val)
    intro x hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hcover hx)
    exact Or.inr ⟨⟨i, hi⟩, hxi⟩
  by_cases hu : ∃ c, Ioi c ⊆ U
  · obtain ⟨c, hc⟩ := hu
    obtain ⟨V, hv, hd, hs⟩ := h c
    exact ⟨V, hv, hd, fun x _ ↦ (le_or_gt x c).elim (fun hx ↦ hs hx)
      (fun hx ↦ subset_closure (Or.inl (hc hx)))⟩
  have all (n : ℕ) : ∃ c, Ioi c ⊆ G n := by
    have hc : ⋃₀ ({U, G n} : Set (Set X)) = Set.univ := by
      rw [sUnion_pair]
      exact eq_univ_of_forall fun x ↦ (em (x ∈ U)).imp_right fun hx ↦
        mem_iInter.mp (he ▸ (show x ∈ Uᶜ from hx)) n
    obtain ⟨c, ht⟩ := tail hn _ (by simp [ho, hG]) hc
    obtain ⟨d, hd, hd'⟩ := not_subset.mp (show ¬ Ioi c ⊆ U from fun hs ↦ hu ⟨c, hs⟩)
    refine ⟨c, fun y hy ↦ ?_⟩
    obtain ⟨v, hv, hs⟩ := ht (max y d)
    rcases hv with rfl | hv
    · exact (hd' (hs ⟨hd, le_max_right _ _⟩)).elim
    · obtain rfl : v = G n := hv
      exact hs ⟨hy, le_max_left _ _⟩
  choose c hc using all
  obtain ⟨b, hb⟩ := bounded hn c
  have hs : Ioi b ⊆ Uᶜ := by
    rw [he]
    exact subset_iInter fun n ↦ (Ioi_subset_Ioi (hb (mem_range_self n))).trans (hc n)
  simpa using enlarge (h b) (tail_clopen b) (disjoint_compl_right.mono_right hs)

end Cozero

/-- The exterior of a cozero set admits a relatively dense cozero subset. -/
theorem cozeroComplemented_of_ordinal [h : OrdinalTopologySpace X] : CozeroComplementedSpace X := by
  obtain ⟨o, hw, ht⟩ := h.out
  constructor
  intro U hu
  have ho := hu.isOpen
  obtain ⟨f, hf, he⟩ := hu
  obtain ⟨G, hG, he'⟩ := (show IsGδ Uᶜ from
    he ▸ IsGδ.preimage hf (isClosed_singleton.isGδ)).eq_iInter_nat
  obtain ⟨V, hv, hd, hs⟩ := cover_all ho hG he'
  exact ⟨V, hv, hd, fun x ↦ hs (mem_univ x)⟩

end OrdinalTopologySpace

/-- Clopen separators give a disjoint refinement of every finite open cover. -/
theorem dimAtMostOne_of_ultranormal [h : UltranormalSpace X] : DimAtMostOneSpace X := by
  have : NormalSpace X := normal_of_ultranormal
  refine ⟨(PolishSpaces.coveringDimLe_zero_of_clopen_separators ?_).mono (Nat.zero_le 1)⟩
  intro f
  obtain ⟨V, hv, h₀, h₁⟩ := h.out (f ⁻¹' {0}) (f ⁻¹' {1})
    (isClosed_singleton.preimage f.continuous) (isClosed_singleton.preimage f.continuous)
    (Disjoint.preimage f (disjoint_singleton.mpr zero_ne_one))
  exact ⟨V, hv, fun _ hx ↦ h₀ hx, fun _ hx ↦ h₁ hx⟩


/-- On a countable trace a well-ordered local basis always reduces to a countable one. -/
theorem alpha_one_of_wellBased [h : RadialMore.WellBased X] : Alpha.Space .one X := by
  classical
  apply Alpha.of_countably_generated
  intro x s hs
  by_cases hn : (𝓝 x).IsCountablyGenerated
  · infer_instance
  have chooseU (y : s) : ∃ U ∈ 𝓝 x, ∀ V ∈ 𝓝 x, y.val ∈ U → y.val ∈ V := by
    by_cases hy : ∀ V ∈ 𝓝 x, y.val ∈ V
    · exact ⟨univ, univ_mem, fun V hv _ ↦ hy V hv⟩
    push Not at hy
    obtain ⟨V, hv, hy⟩ := hy
    exact ⟨V, hv, fun _ _ he ↦ (hy he).elim⟩
  choose U hu hv using chooseU
  have : Countable s := hs
  have hb : (𝓝[s] x).HasBasis (fun _ : Unit ↦ True) (fun _ ↦ (⋂ y, U y) ∩ s) := by
    apply hasBasis_iff.mpr
    intro V
    rw [mem_nhdsWithin_iff_exists_mem_nhds_inter]
    refine ⟨?_, fun ⟨_, _, hs'⟩ ↦ ⟨_, RadialMore.inter (h.out x) hn hu, hs'⟩⟩
    rintro ⟨W, hw, hs'⟩
    exact ⟨(), trivial, fun y hy ↦ hs' ⟨hv ⟨y, hy.2⟩ W hw (mem_iInter.mp hy.1 _), hy.2⟩⟩
  exact hb.isCountablyGenerated

/-- The existing closed ordinal at the successor of the continuum is well ordered. -/
theorem ClosedOrdinalCPlus.ordinal : OrdinalTopologySpace ClosedOrdinalCPlus.Space :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- The initial ordinal of a cardinal, with its order topology. -/
def InitialOrdinal (κ : Cardinal.{0}) : Type := κ.ord.ToType

namespace InitialOrdinal

instance (κ : Cardinal.{0}) : LinearOrder (InitialOrdinal κ) :=
  inferInstanceAs (LinearOrder κ.ord.ToType)

instance (κ : Cardinal.{0}) : WellFoundedLT (InitialOrdinal κ) :=
  inferInstanceAs (WellFoundedLT κ.ord.ToType)

instance (κ : Cardinal.{0}) : TopologicalSpace (InitialOrdinal κ) :=
  Preorder.topology (InitialOrdinal κ)

instance (κ : Cardinal.{0}) : OrderTopology (InitialOrdinal κ) := ⟨rfl⟩

/-- The canonical order witnesses the ordinal space property. -/
theorem ordinal {κ : Cardinal.{0}} : OrdinalTopologySpace (InitialOrdinal κ) :=
  ⟨inferInstance, inferInstance, inferInstance⟩

/-- The initial ordinal of a cardinal has exactly that cardinality. -/
theorem cardinality {κ : Cardinal.{0}} : #(InitialOrdinal κ) = κ := mk_ord_toType κ

/-- The successor of the power-set cardinal strictly exceeds it. -/
theorem above : ¬ #(InitialOrdinal (Order.succ (2 ^ 𝔠))) ≤ 2 ^ 𝔠 := by
  rw [cardinality]
  exact (Order.lt_succ _).not_ge

/-- The initial ordinal of the power-set cardinal is inhabited. -/
theorem power_nonempty : Nonempty (InitialOrdinal (2 ^ 𝔠)) := by
  change Nonempty (2 ^ Cardinal.continuum.{0} : Cardinal).ord.ToType
  rw [Ordinal.nonempty_toType_iff, ne_eq, ord_eq_zero]
  exact (continuum_pos.trans (cantor 𝔠)).ne'

/-- Its cardinal successor is inhabited as well. -/
theorem successor_nonempty : Nonempty (InitialOrdinal (Order.succ (2 ^ 𝔠))) := by
  change Nonempty (Order.succ (2 ^ Cardinal.continuum.{0} : Cardinal)).ord.ToType
  rw [Ordinal.nonempty_toType_iff, ne_eq, ord_eq_zero]
  exact ((continuum_pos.trans (cantor 𝔠)).trans (Order.lt_succ _)).ne'

end InitialOrdinal

end TopologyByExample
