/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteComponentRange
public import TopologyByExample.Theorems.HighLeverageImplications
import all TopologyByExample.Theorems.HighLeverageImplications
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.TinyBundle063
public import TopologyByExample.Theorems.SparseTwin062
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.TinyBundle018
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import all TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import TopologyByExample.Theorems.LeafBundle002

/-!
# Open orbits, path components and weak Lindelöf covers

Open orbits let us use degree zero homology to control the number of orbits,
and propagate closedness of points from discrete kernels. Discrete expansions
and small bases give two different restrictions on closed discrete subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

open CdhLocallyCompact

private theorem clopenOrbit [OpenOrbitsSpace X] (x : X) : IsClopen (orbit x) :=
  CdhOrbits.isClopen_of_invariant fun e _ ↦ (map_mem_orbit_iff e).symm

/-- With open orbits, each path component lies in a single orbit. -/
theorem OpenOrbitsSpace.finite_of_finite_paths [OpenOrbitsSpace X]
    (h : Finite (ZerothHomotopy X)) : FinitelyManyOrbitsSpace X := by
  let q : X → Quotient (homeoOrbitSetoid X) := Quotient.mk _
  have hp : ∀ ⦃x y : X⦄, Path x y → q x = q y := by
    intro x y p
    apply Quotient.sound
    exact isPathConnected_pathComponent.isConnected.isPreconnected.subset_isClopen
      (clopenOrbit x) ⟨x, mem_pathComponent_self x, mem_orbit_self x⟩
      (show y ∈ pathComponent x from ⟨p⟩)
  refine ⟨Finite.of_surjective (ZerothHomotopy.lift q hp) ?_⟩
  exact fun z ↦ Quotient.inductionOn z fun x ↦ ⟨.mk x, rfl⟩

/-- Finitely generated homology bounds the number of open orbits. -/
theorem OpenOrbitsSpace.finite_of_fg [OpenOrbitsSpace X] [FinitelyGeneratedHomologySpace X] :
    FinitelyManyOrbitsSpace X :=
  finite_of_finite_paths SatH.finite_zerothHomotopy_of_finitelyGeneratedHomology

/-- The finite Betti numbers in the Euler characteristic hypothesis suffice. -/
theorem OpenOrbitsSpace.finite_of_euler [OpenOrbitsSpace X] [h : EulerCharacteristicZeroSpace X] :
    FinitelyManyOrbitsSpace X := by
  obtain ⟨_, _, hf, _⟩ := h.out
  exact finite_of_finite_paths (FiniteComponentRange.finite_of_finiteH0 ℚ (hf 0))

/-- Every orbit in a D-space with open orbits contains a closed point. -/
theorem OpenOrbitsSpace.t1_of_vanDouwen [OpenOrbitsSpace X] (h : VanDouwenDSpace X) :
    T1Space X := by
  classical
  constructor
  intro x
  let N (y : X) := if y ∈ orbit x then univ else (orbit x)ᶜ
  have ho : ∀ y, y ∈ N y ∧ IsOpen (N y) := by
    intro y
    unfold N
    split
    · exact ⟨mem_univ _, isOpen_univ⟩
    · exact ⟨by assumption, (clopenOrbit x).isClosed.isOpen_compl⟩
  obtain ⟨D, hc, hd, he⟩ := h N ho
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (he.symm ▸ mem_univ x : x ∈ ⋃ d ∈ D, N d)
  have hyx : y ∈ orbit x := by
    by_contra hn
    simp only [N, hn] at hxy
    exact hxy (mem_orbit_self x)
  have : DiscreteTopology D := hd.to_subtype
  have hcy := hc.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.mp
    (isClosed_singleton (x := (⟨y, hy⟩ : D)))
  obtain ⟨e, rfl⟩ := hyx
  have hce : IsClosed ({e x} : Set X) := by simpa using hcy
  simpa [Set.preimage_singleton] using hce.preimage e.continuous

/-- Open path components are simply connected if degree one detects all loops
and the first homology vanishes. -/
theorem LocalHomotopy.weak_of_open_paths_abelian_trivial
    [AbelianFundamentalGroupSpace X] [TrivialFirstHomologySpace X]
    (h : OpenPathComponents X) : WeakLocalSimple X := by
  intro x
  refine ⟨pathComponent x, (paths_iff.mp h x).mem_nhds (mem_pathComponent_self x), ?_⟩
  have := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  refine simply_connected_iff_loops_nullhomotopic.mpr ⟨this, fun y p ↦ ?_⟩
  have := HighLeverage.subsingleton_pi1_of_abelian_trivialH1 x
  let e := (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected y
    (⟨x, mem_pathComponent_self x⟩ : pathComponent x)).trans
    (HighLeverage.fundamentalGroupPathComponentEquiv x)
  have he : FundamentalGroup.fromPath ⟦p⟧ = FundamentalGroup.fromPath ⟦Path.refl y⟧ :=
    e.injective (Subsingleton.elim _ _)
  exact Quotient.exact (congrArg FundamentalGroup.toPath he)

/-- A weakly Lindelöf space with discrete open expansions has no uncountable
discrete family of nonempty closed sets. -/
theorem WeaklyLindelofSpace.countable_closed_family [WeaklyLindelofSpace X]
    [CollectionwiseNormalSpace X] {ι : Type*} {F : ι → Set X} (hc : ∀ i, IsClosed (F i))
    (hd : IsDiscreteFamily F) (hn : ∀ i, (F i).Nonempty) : Countable ι := by
  obtain ⟨W, ho, hs, -, hw⟩ := CollectionwiseNormalSpace.discrete_open_expansion
    F (fun _ ↦ univ) hc hd (fun _ ↦ isOpen_univ) (fun _ ↦ subset_univ _)
  exact countable_univ_iff.mp ((countable_nonempty hw.locallyFinite ho).mono
    fun i _ ↦ (hn i).mono (hs i))

/-- A weakly Lindelöf collectionwise normal space has countable extent. -/
theorem WeaklyLindelofSpace.countable_extent [WeaklyLindelofSpace X]
    [CollectionwiseNormalSpace X] : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  apply countableExtent_iff.mpr
  intro D hc hd
  let F (d : D) := ({d.val} : Set X)
  have : DiscreteTopology D := hd.to_subtype
  have hF : ∀ d, IsClosed (F d) := fun d ↦ by
    simpa [F] using hc.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.mp
      (isClosed_singleton (x := d))
  refine countable_coe_iff.mp (countable_closed_family hF ?_ fun _ ↦ singleton_nonempty _)
  intro x
  by_cases hx : x ∈ D
  · obtain ⟨U, ho, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
    have he' : ∀ i : D, (U ∩ F i).Nonempty → i.val = x := by
      rintro i ⟨_, hz, rfl : _ = i.val⟩
      exact (he ▸ (show i.val ∈ U ∩ D from ⟨hz, i.property⟩) : i.val ∈ {x})
    exact ⟨U, ho, (show x ∈ U ∩ D by rw [he]; exact rfl).1,
      fun i j hi hj ↦ Subtype.ext ((he' i hi).trans (he' j hj).symm)⟩
  · refine ⟨Dᶜ, hc.isOpen_compl, hx, ?_⟩
    rintro i j ⟨z, hz, hzi⟩ _
    exact (hz ((show z = i.val from hzi).symm ▸ i.property)).elim

/-- Selecting a maximal set meeting each member of a point-countable refinement
at most once works even without T₁. Use the closures of the selected singletons. -/
theorem WeaklyLindelofSpace.lindelof_of_collectionwise_meta [WeaklyLindelofSpace X]
    [CollectionwiseNormalSpace X] [hm : MetaLindelofSpace X] : LindelofSpace X := by
  refine HighLeverage.lindelofSpace_of_countable_open_refinement fun U ho hc ↦ ?_
  obtain ⟨V, hv, hp⟩ := hm.refineCover U ho hc
  let P : Set (Set X) := {A | ∀ v ∈ V 0, (v ∩ A).Subsingleton}
  have hchain : ∀ c ⊆ P, IsChain (· ⊆ ·) c → ∃ b ∈ P, ∀ a ∈ c, a ⊆ b := by
    intro c h hch
    refine ⟨⋃₀ c, fun v hV x hx y hy ↦ ?_, fun _ ha ↦ subset_sUnion_of_mem ha⟩
    obtain ⟨a, ha, hxa⟩ := mem_sUnion.mp hx.2
    obtain ⟨b, hb, hyb⟩ := mem_sUnion.mp hy.2
    rcases hch.total ha hb with hab | hba
    · exact h hb v hV ⟨hx.1, hab hxa⟩ ⟨hy.1, hyb⟩
    · exact h ha v hV ⟨hx.1, hxa⟩ ⟨hy.1, hba hyb⟩
  obtain ⟨A, hA, hmax⟩ := zorn_subset P hchain
  have hd : IsDiscreteFamily (fun a : A ↦ closure ({a.val} : Set X)) := by
    intro x
    obtain ⟨v, hV, hx⟩ := Refinements.member (hv 0).cover x
    have hvo := (hv 0).isOpen v hV
    have hit (a : A) (ha : (v ∩ closure ({a.val} : Set X)).Nonempty) : a.val ∈ v := by
      obtain ⟨z, hz, hza⟩ := ha
      obtain ⟨_, ht, rfl⟩ := mem_closure_iff.mp hza v hvo hz
      exact ht
    exact ⟨v, hvo, hx, fun a b ha hb ↦ Subtype.ext
      (hA v hV ⟨hit a ha, a.property⟩ ⟨hit b hb, b.property⟩)⟩
  have ha : A.Countable := countable_coe_iff.mp (countable_closed_family
    (fun _ ↦ isClosed_closure) hd fun a ↦ ⟨_, subset_closure (mem_singleton a.val)⟩)
  refine ⟨⋃ a ∈ A, {v ∈ V 0 | a ∈ v}, ha.biUnion fun a _ ↦ hp a, ?_, ?_⟩
  · intro v h
    obtain ⟨_, _, hV, -⟩ := mem_iUnion₂.mp h
    exact (hv 0).refines v hV
  · refine eq_univ_of_forall fun x ↦ ?_
    by_contra hn
    have hmiss (v) (hV : v ∈ V 0) (hx : x ∈ v) (a) (ha : a ∈ A) (hav : a ∈ v) : False :=
      hn (mem_sUnion.mpr ⟨v, mem_iUnion₂.mpr ⟨a, ha, hV, hav⟩, hx⟩)
    have hi : insert x A ∈ P := by
      rintro v hV a ⟨hav, rfl | ha⟩ b ⟨hbv, rfl | hb⟩
      · rfl
      · exact (hmiss v hV hav b hb hbv).elim
      · exact (hmiss v hV hbv a ha hav).elim
      · exact hA v hV ⟨hav, ha⟩ ⟨hbv, hb⟩
    obtain ⟨v, hV, hx⟩ := Refinements.member (hv 0).cover x
    exact hmiss v hV hx x (hmax hi (subset_insert _ _) (mem_insert _ _)) hx

private theorem smallCodes {α : Type*} (ha : #α ≤ 𝔠) :
    #{s : Set α // #s ≤ ℵ₀} ≤ 𝔠 :=
  (mk_bounded_set_le α ℵ₀).trans
    ((power_le_power_right (max_le ha aleph0_le_continuum)).trans_eq continuum_power_aleph0)

/-- Insert the closure of a countable union of basic sets between the inner open
set and the closure of the outer one. -/
private theorem betweenByCode [WeaklyLindelofSpace X]
    {B : Set (Set X)} (hb : IsTopologicalBasis B) {V U : Set X}
    (hv : IsOpen V) (ho : IsOpen U) (hvu : closure V ⊆ U) :
    ∃ C : {c : Set B // #c ≤ ℵ₀}, V ⊆ closure (⋃ b ∈ C.val, b.val) ∧
      closure (⋃ b ∈ C.val, b.val) ⊆ closure U := by
  have pick : ∀ x : X, ∃ b : B, x ∈ b.val ∧ (b.val ⊆ U ∨ b.val ⊆ (closure V)ᶜ) := by
    intro x
    by_cases h : x ∈ closure V
    · obtain ⟨b, hB, hx, hu⟩ := hb.exists_subset_of_mem_open (hvu h) ho
      exact ⟨⟨b, hB⟩, hx, .inl hu⟩
    · obtain ⟨b, hB, hx, hu⟩ := hb.exists_subset_of_mem_open
        (show x ∈ (closure V)ᶜ from h) isClosed_closure.isOpen_compl
      exact ⟨⟨b, hB⟩, hx, .inr hu⟩
  choose b hx hu using pick
  obtain ⟨S, hS, hD⟩ := WeaklyLindelofSpace.elim (fun x ↦ (b x).val)
    (fun x ↦ hb.isOpen (b x).property) (fun x ↦ ⟨x, hx x⟩)
  let C := {c ∈ b '' S | c.val ⊆ U}
  refine ⟨⟨C, le_aleph0_iff_set_countable.mpr ((hS.image b).mono (sep_subset _ _))⟩,
    fun x hxs ↦ mem_closure_iff.mpr fun W hw hxw ↦ ?_, ?_⟩
  · obtain ⟨z, ⟨hz, hzv⟩, hzb⟩ := hD.inter_open_nonempty (W ∩ V) (hw.inter hv)
      ⟨x, hxw, hxs⟩
    obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp hzb
    have h := (hu i).resolve_right fun hh ↦ hh hzi (subset_closure hzv)
    exact ⟨z, hz, mem_iUnion₂.mpr ⟨b i, ⟨mem_image_of_mem b hi, h⟩, hzi⟩⟩
  · exact closure_mono (iUnion₂_subset fun a (ha : a ∈ C) ↦ ha.2)

private theorem separateByCode [WeaklyLindelofSpace X] [NormalSpace X]
    {B : Set (Set X)} (hb : IsTopologicalBasis B) {s t : Set X}
    (hs : IsClosed s) (ht : IsClosed t) (hd : Disjoint s t) :
    ∃ C : {c : Set B // #c ≤ ℵ₀}, s ⊆ closure (⋃ b ∈ C.val, b.val) ∧
      Disjoint (closure (⋃ b ∈ C.val, b.val)) t := by
  obtain ⟨U, ho, hsu, hut⟩ := normal_exists_closure_subset hs ht.isOpen_compl
    (disjoint_left.mp hd)
  obtain ⟨V, hv, hsv, hvu⟩ := normal_exists_closure_subset hs ho hsu
  obtain ⟨C, hc, hcu⟩ := betweenByCode hb hv ho hvu
  exact ⟨C, hsv.trans hc, disjoint_left.mpr fun _ h ↦ hut (hcu h)⟩

/-- Jones's counting argument using a weak Lindelöf cover and a basis of size at most
the continuum in place of a countable dense set. -/
theorem WeaklyLindelofSpace.no_large_discrete [WeaklyLindelofSpace X] [NormalSpace X]
    [hw : WeightAtMostContinuum X] :
    ¬ ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  rintro ⟨D, hc, hd, hD⟩
  obtain ⟨B, hb, hB⟩ := hw.out
  have closed (s : Set D) : IsClosed (Subtype.val '' s : Set X) :=
    isClosed_of_subset_discrete_closed (image_subset_iff.mpr fun d _ ↦ d.property) hd hc
  choose f hf hg using fun s : Set D ↦ separateByCode hb (closed s) (closed sᶜ)
    (disjoint_compl_right.image Subtype.val_injective.injOn (subset_univ _) (subset_univ _))
  have recover (s : Set D) (d : D) : d ∈ s ↔ d.val ∈ closure (⋃ b ∈ (f s).val, b.val) :=
    ⟨fun h ↦ hf s (mem_image_of_mem _ h), fun h ↦ by
      by_contra hn
      exact disjoint_left.mp (hg s) h (mem_image_of_mem _ hn)⟩
  have hi : Function.Injective f := fun s t h ↦ Set.ext fun d ↦ by
    rw [recover s, recover t, h]
  have h := (mk_le_of_injective hi).trans (smallCodes hB)
  rw [mk_set] at h
  exact (Cardinal.cantor #D).not_ge (h.trans hD)

open Cardinals

private theorem dense_small [hw : WeightAtMostContinuum X] :
    ∃ D : Set X, Dense D ∧ #D ≤ 𝔠 := by
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density X
  exact ⟨D, hd, hc.trans ((density_le_weight X).trans
    ((weight_le_iff aleph0_le_continuum).mpr hw.out))⟩

private theorem small_functions {α : Type*} {β : Type*} [Countable α] (hb : #β ≤ 𝔠) :
    #(α → β) ≤ 𝔠 := by
  rw [mk_arrow]
  have ha := Cardinal.lift_le.mpr (mk_le_aleph0 (α := α))
  rw [lift_aleph0] at ha
  refine (power_le_power_right (Cardinal.lift_le.mpr hb)).trans ?_
  rw [lift_continuum]
  exact (power_le_power_left (aleph0_lt_continuum.trans_le le_rfl).ne_bot ha).trans_eq
    continuum_power_aleph0

/-- The countably paracompact form of Jones's argument. Two successive open
expansions leave room to insert countable unions of basis elements. -/
theorem WeaklyLindelofSpace.no_large_discrete_of_countablyParacompact
    [WeaklyLindelofSpace X] [CountablyParacompactSpace X] [hw : WeightAtMostContinuum X] :
    ¬ ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  rintro ⟨D, hc, hd, hD⟩
  obtain ⟨B, hb, hB⟩ := hw.out
  let Code := {c : Set B // #c ≤ ℵ₀}
  let T (c : Code) := closure (⋃ b ∈ c.val, b.val)
  let A := {a : ℕ → Code // ⋂ n, T (a n) = ∅}
  have ha : #A ≤ #D :=
    (mk_le_of_injective (Subtype.val_injective (p := fun a : ℕ → Code ↦
      ⋂ n, T (a n) = ∅))).trans ((small_functions (smallCodes hB)).trans hD)
  obtain ⟨d⟩ := (Cardinal.le_def _ _).mp ha
  let F (n : ℕ) := {x : X | ∃ a : A, (d a).val = x ∧ ∀ k < n, x ∈ T (a.val k)}
  have hf (n) : IsClosed (F n) := by
    apply isClosed_of_subset_discrete_closed _ hd hc
    rintro _ ⟨a, rfl, -⟩
    exact (d a).property
  have hanti : Antitone F := by
    rintro i j hij x ⟨a, h, he⟩
    exact ⟨a, h, fun k hk ↦ he k (hk.trans_le hij)⟩
  have he : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨a, ha, -⟩ := mem_iInter.mp hx 0
    apply eq_empty_iff_forall_notMem.mp a.property x
    refine mem_iInter.mpr fun k ↦ ?_
    obtain ⟨b, h, hb⟩ := mem_iInter.mp hx (k + 1)
    obtain rfl := d.injective (Subtype.ext (h.trans ha.symm))
    exact hb k (Nat.lt_succ_self k)
  obtain ⟨G, hg, hfg, hga, hge⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hf hanti he
  obtain ⟨H, hh, hgh, -, hhe⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty
      (fun _ ↦ isClosed_closure) (fun _ _ h ↦ closure_mono (hga h)) hge
  choose a hga hah using fun n ↦ betweenByCode hb (hg n) (hh n) (hgh n)
  have hta : ⋂ n, T (a n) = ∅ :=
    eq_empty_of_subset_empty ((iInter_mono hah).trans hhe.subset)
  let b : A := ⟨a, hta⟩
  apply eq_empty_iff_forall_notMem.mp hta (d b).val
  apply mem_iInter.mpr
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih => exact hga n (hfg n ⟨b, rfl, ih⟩)

/-- In a radial space with countable π-character, points are limits of sequences
in any given dense set, provided singletons are closed. -/
theorem RadialSpace.approximate [hr : RadialSpace X] [hp : CountablePiCharacter X]
    [T1Space X] {D : Set X} (hd : Dense D) (x : X) :
    ∃ u : ℕ → D, Tendsto (fun n ↦ (u n).val) atTop (𝓝 x) := by
  by_cases hx : x ∈ D
  · exact ⟨fun _ ↦ ⟨x, hx⟩, tendsto_const_nhds⟩
  obtain ⟨B, ⟨ho, hb⟩, hc⟩ := hp.out x
  have : Countable B := hc.to_subtype
  have : Nonempty B := by
    obtain ⟨b, h, _⟩ := hb _ isOpen_univ (mem_univ x)
    exact ⟨⟨b, h⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat B
  choose d hm hn using fun n ↦ hd.inter_open_nonempty (e n).val
    (ho _ (e n).property).1 (ho _ (e n).property).2
  have hcl : x ∈ closure (range d) := by
    refine mem_closure_iff.mpr fun U hu hxU ↦ ?_
    obtain ⟨b, h, hs⟩ := hb U hu hxU
    obtain ⟨n, hn⟩ := he ⟨b, h⟩
    exact ⟨d n, hs (by simpa [hn] using hm n), mem_range_self _⟩
  obtain ⟨S, hne, hl, _, hs, ht⟩ := hr.out _ _ hcl
  have hmiss (n) : x ∉ closure ({d n} : Set X) := by
    rw [closure_singleton, mem_singleton_iff]
    exact fun h ↦ hx (h.symm ▸ hn n)
  obtain ⟨u, hu⟩ := CompactHausdorff.exists_seq_tendsto_of_wellOrdered_not_mem_closure
    ht (fun s : S ↦ by
      obtain ⟨n, hn⟩ := hs s.property
      exact ⟨n, hn.symm⟩) hmiss
  exact ⟨fun n ↦ ⟨(u n).val, range_subset_iff.mpr hn (hs (u n).property)⟩, hu⟩

/-- Countably many limits per sequence suffice in the radial cardinal estimate. -/
theorem RadialSpace.card_bound [RadialSpace X] [CountablePiCharacter X] [T1Space X]
    [WeightAtMostContinuum X] (h : ∀ u : ℕ → X, {x | Tendsto u atTop (𝓝 x)}.Countable) :
    #X ≤ 𝔠 := by
  obtain ⟨D, hd, hc⟩ := dense_small (X := X)
  let L (u : ℕ → D) := {x | Tendsto (fun n ↦ (u n).val) atTop (𝓝 x)}
  have hu : (⋃ u, L u) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr (approximate hd x)
  have hle := mk_iUnion_le L
  rw [hu, mk_univ] at hle
  refine hle.trans ((mul_le_mul' (small_functions hc) ?_).trans_eq continuum_mul_self)
  exact ciSup_le' fun u ↦ (le_aleph0_iff_set_countable.mpr (h _)).trans aleph0_le_continuum

/-- Hausdorff spaces have at most one limit per sequence. -/
theorem RadialSpace.card_bound_hausdorff [RadialSpace X] [CountablePiCharacter X]
    [T2Space X] [WeightAtMostContinuum X] : #X ≤ 𝔠 :=
  card_bound fun _ ↦ Set.Subsingleton.countable fun _ hx _ hy ↦ tendsto_nhds_unique hx hy

/-- A finite covering dimension bounds the number of limits without Hausdorffness. -/
theorem RadialSpace.card_bound_dim [RadialSpace X] [CountablePiCharacter X]
    [T1Space X] [WeightAtMostContinuum X] [hf : FiniteDimensionalSpace X] : #X ≤ 𝔠 := by
  obtain ⟨n, hn⟩ := hf.out
  apply card_bound
  intro u
  let S := {x | Tendsto u atTop (𝓝 x)}
  apply Set.Finite.countable
  by_contra hi
  have : Infinite S := Set.infinite_coe_iff.mpr hi
  let e : Fin (n + 2) ↪ S := Fin.valEmbedding.trans (Infinite.natEmbedding S)
  exact limits_of_dimension hn u (fun i ↦ (e i).val) (fun i ↦ (e i).property)
    (Subtype.val_injective.comp e.injective)

/-- Transporting a single local π-base along an orbit bounds its size by
the number of countable sequences in a dense subset. -/
theorem small_orbit [T2Space X] [hp : CountablePiCharacter X] [WeightAtMostContinuum X]
    (x : X) : #(orbit x) ≤ 𝔠 := by
  obtain ⟨D, hd, hc⟩ := dense_small (X := X)
  obtain ⟨B, ⟨ho, hb⟩, hB⟩ := hp.out x
  have : Countable B := hB.to_subtype
  choose e he using fun y : orbit x ↦ (show ∃ h : X ≃ₜ X, h x = y.val from y.property)
  have pick (y : orbit x) (b : B) : ∃ d : D, d.val ∈ e y '' b.val := by
    obtain ⟨d, h, h'⟩ := hd.inter_open_nonempty _ ((e y).isOpenMap _ (ho _ b.property).1)
      ((ho _ b.property).2.image (e y))
    exact ⟨⟨d, h'⟩, h⟩
  choose f hf using pick
  have hi : Function.Injective f := by
    intro y z h
    by_contra hn
    obtain ⟨U, V, hu, hv, hy, hz, hdj⟩ := t2_separation (Subtype.val_injective.ne hn)
    obtain ⟨b, hbb, hsub⟩ := hb _
      ((hu.preimage (e y).continuous).inter (hv.preimage (e z).continuous))
      ⟨by simpa [he], by simpa [he]⟩
    let i : B := ⟨b, hbb⟩
    have h₁ : (f y i).val ∈ U := image_subset_iff.mpr
      (hsub.trans inter_subset_left) (hf y i)
    rw [h] at h₁
    exact disjoint_left.mp hdj h₁ (image_subset_iff.mpr (hsub.trans inter_subset_right) (hf z i))
  exact (mk_le_of_injective hi).trans (small_functions hc)

/-- A basis of size at most continuum can meet at most continuum many open orbits. -/
theorem OpenOrbitsSpace.card_bound [T2Space X] [CountablePiCharacter X] [OpenOrbitsSpace X]
    [WeightAtMostContinuum X] : #X ≤ 𝔠 := by
  obtain ⟨D, hd, hc⟩ := dense_small (X := X)
  have cover : (⋃ d : D, orbit d.val) = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨d, hdx, hd'⟩ := hd.inter_open_nonempty (orbit x) (clopenOrbit x).isOpen
      ⟨x, mem_orbit_self x⟩
    obtain ⟨e, he⟩ := hdx
    refine mem_iUnion.mpr ⟨⟨d, hd'⟩, ?_⟩
    exact ⟨e.symm, e.symm_apply_eq.mpr he.symm⟩
  have h := mk_iUnion_le (fun d : D ↦ orbit d.val)
  rw [cover, mk_univ] at h
  have hb : (⨆ d : D, #(orbit d.val)) ≤ 𝔠 := ciSup_le' fun d : D ↦ small_orbit d.val
  exact h.trans ((mul_le_mul' hc hb).trans_eq continuum_mul_self)

end TopologyByExample
