/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.CofiniteRefinement
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.WellOrderUpperSets

/-!
# Density at most continuum under common constructions

An open embedding missing a single point preserves and reflects the density bound.
In particular the compact supercontinuum star has density above the continuum,
as its open part projects onto a larger discrete space. The upper sets of
the successor of the continuum give a Noetherian example with large density.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

open Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

namespace SmallDensity

/-- A sum has density at most continuum precisely when both summands do. -/
theorem sum : density (X ⊕ Y) ≤ 𝔠 ↔ density X ≤ 𝔠 ∧ density Y ≤ 𝔠 := by
  rw [density_sum, max_le_iff]

/-- Project a dense set to the first factor. -/
theorem fst [Nonempty Y] (h : density (X × Y) ≤ 𝔠) : density X ≤ 𝔠 :=
  (density_le_of_continuous_surjective continuous_fst Prod.fst_surjective).trans h

/-- Project a dense set to the second factor. -/
theorem snd [Nonempty X] (h : density (X × Y) ≤ 𝔠) : density Y ≤ 𝔠 :=
  (density_le_of_continuous_surjective continuous_snd Prod.snd_surjective).trans h

/-- Forgetting the refinement gives a continuous surjection. -/
theorem cofiniteRefinement (h : density (CofiniteRefinement X) ≤ 𝔠) : density X ≤ 𝔠 :=
  (density_le_of_continuous_surjective CofiniteRefinement.continuous_val
    CofiniteRefinement.equiv.surjective).trans h

/-- A countable power has the same density bound as its base. -/
theorem countablePower : density (ℕ → X) ≤ 𝔠 ↔ density X ≤ 𝔠 := by
  constructor
  · intro h
    exact (density_le_of_continuous_surjective (continuous_apply 0)
      (fun x ↦ ⟨fun _ ↦ x, rfl⟩)).trans h
  · intro h
    obtain ⟨D, hd, hn⟩ := (density_le_iff aleph0_le_continuum).mp h
    let E : Set (ℕ → X) := Set.pi univ fun _ ↦ D
    refine (density_le_iff aleph0_le_continuum).mpr ⟨E, dense_pi _ fun _ _ ↦ hd, ?_⟩
    let f : E → ℕ → D := fun z n ↦ ⟨z.val n, z.property n (mem_univ n)⟩
    have hi : Function.Injective f := fun _ _ hz ↦
      Subtype.ext (funext fun n ↦ congrArg Subtype.val (congrFun hz n))
    refine (mk_le_of_injective hi).trans ?_
    rw [mk_arrow, mk_nat, lift_aleph0, lift_uzero]
    exact (power_le_power_right hn).trans_eq continuum_power_aleph0

private theorem addPoint {f : X → Y} (hf : IsOpenEmbedding f) (p : Y)
    (hp : ∀ y, y = p ∨ y ∈ range f) : density Y ≤ 𝔠 ↔ density X ≤ 𝔠 := by
  rw [density_le_iff aleph0_le_continuum, density_le_iff aleph0_le_continuum]
  constructor
  · rintro ⟨D, hd, hn⟩
    refine ⟨f ⁻¹' D, ?_, ?_⟩
    · rw [dense_iff_inter_open]
      intro U ho hne
      obtain ⟨_, ⟨x, hx, rfl⟩, hxD⟩ :=
        hd.inter_open_nonempty (f '' U) (hf.isOpenMap U ho) (hne.image f)
      exact ⟨x, hx, hxD⟩
    · let g : (f ⁻¹' D) → D := fun x ↦ ⟨f x, x.property⟩
      have hi : Function.Injective g := fun _ _ e ↦
        Subtype.ext (hf.injective (congrArg Subtype.val e))
      exact (mk_le_of_injective hi).trans hn
  · rintro ⟨D, hd, hn⟩
    refine ⟨insert p (f '' D), ?_, ?_⟩
    · rw [dense_iff_inter_open]
      intro U ho hne
      obtain ⟨y, hy⟩ := hne
      rcases hp y with rfl | ⟨x, rfl⟩
      · exact ⟨y, hy, mem_insert _ _⟩
      obtain ⟨z, hz, hzD⟩ :=
        hd.inter_open_nonempty (f ⁻¹' U) (ho.preimage hf.continuous) ⟨x, hy⟩
      exact ⟨f z, hz, mem_insert_of_mem _ ⟨z, hzD, rfl⟩⟩
    · exact mk_insert_le.trans ((add_le_add (mk_image_le.trans hn)
        (one_le_aleph0.trans aleph0_le_continuum)).trans_eq (add_eq_self aleph0_le_continuum))

/-- Adjoining the closed point of the open extension preserves the bound both ways. -/
theorem openExtension : density (OpenExtension X) ≤ 𝔠 ↔ density X ≤ 𝔠 := by
  apply addPoint OpenExtension.isOpenEmbedding_some OpenExtension.point
  rintro (_ | x)
  · exact Or.inl rfl
  · exact Or.inr ⟨x, rfl⟩

/-- Adjoining the cofinite point preserves the bound both ways. -/
theorem cofinitePoint : density (CofinitePoint X) ≤ 𝔠 ↔ density X ≤ 𝔠 := by
  apply addPoint CofinitePoint.openEmbedding CofinitePoint.point
  rintro (_ | x)
  · exact Or.inl rfl
  · exact Or.inr ⟨x, rfl⟩

/-- The one-point compactification has the bound precisely when the original space does. -/
theorem onePoint : density (OnePoint X) ≤ 𝔠 ↔ density X ≤ 𝔠 :=
  addPoint OnePoint.isOpenEmbedding_coe OnePoint.infty
    (OnePoint.forall.mpr ⟨Or.inl rfl, fun x ↦ Or.inr ⟨x, rfl⟩⟩)

/-- The isolated outer layer of the duplicate lies inside every dense set. -/
theorem duplicate (h : density (AlexandroffDuplicate X) ≤ 𝔠) : #X ≤ 𝔠 := by
  obtain ⟨D, hd, hn⟩ := (density_le_iff aleph0_le_continuum).mp h
  let f : X → D := fun x ↦ ⟨AlexandroffDuplicate.outer x,
    hd.mem_of_isOpen_singleton (AlexandroffDuplicate.isOpen_singleton_outer x)⟩
  have hi : Function.Injective f := fun _ _ he ↦
    AlexandroffDuplicate.outer_inj.mp (congrArg Subtype.val he)
  exact (mk_le_of_injective hi).trans hn

/-- Delete the cone point and project from the remaining open cylinder. -/
theorem uniformCone : density (UniformCone X) ≤ 𝔠 ↔ density X ≤ 𝔠 := by
  have hh : ∀ y : UniformCone X, y = UniformCone.apex ∨ y ∈ range UniformCone.of := by
    rintro (_ | x)
    · exact Or.inl rfl
    · exact Or.inr ⟨x, rfl⟩
  rw [addPoint UniformCone.isOpenEmbedding_of UniformCone.apex hh]
  constructor
  · intro h
    have : Nonempty ConeHeight := ⟨⟨1, zero_lt_one, le_rfl⟩⟩
    exact (density_le_of_continuous_surjective continuous_fst Prod.fst_surjective).trans h
  · intro h
    obtain ⟨D, hd, hn⟩ := (density_le_iff aleph0_le_continuum).mp h
    refine (density_le_iff aleph0_le_continuum).mpr
      ⟨D ×ˢ (univ : Set ConeHeight), hd.prod dense_univ, ?_⟩
    have hh' : #(univ : Set ConeHeight) ≤ #ℝ :=
      (mk_univ.trans_le (mk_le_of_injective Subtype.val_injective))
    rw [mk_real] at hh'
    have hle : Cardinal.lift.{u} #(univ : Set ConeHeight) ≤ 𝔠 := by
      simpa only [lift_continuum] using Cardinal.lift_le.{u}.mpr hh'
    rw [mk_congr (Equiv.Set.prod _ _), mk_prod, lift_uzero]
    exact (mul_le_mul' hn hle).trans_eq (mul_eq_self aleph0_le_continuum)

end SmallDensity

/-- Each dense subset of the star meets all of its open spikes. -/
theorem CompactSupercontinuumStar.not_smallDensity :
    ¬ density CompactSupercontinuumStar.Space ≤ 𝔠 := by
  intro h
  have hbase := SmallDensity.onePoint.mp h
  have : Nonempty (Set.Ico (0 : ℝ) 1) := ⟨⟨0, le_rfl, zero_lt_one⟩⟩
  unfold CompactSupercontinuumStar.Base at hbase
  rw [density_prod_discrete_left, max_le_iff] at hbase
  have hd := card_le_continuum_iff.mp hbase.1
  rw [mk_congr (WithTopology.equiv (Set ℝ) ⊥), mk_set, mk_real] at hd
  exact (cantor 𝔠).not_ge hd

/-- Every infinite subspace of a cofinite space has a countably infinite dense subset. -/
theorem HasCofiniteTopology.hereditarilySeparable [HasCofiniteTopology X] :
    HereditarilySeparableSpace X := by
  constructor
  intro s
  have : HasCofiniteTopology s := of_embedding IsEmbedding.subtypeVal
  rcases finite_or_infinite s with hs | hs
  · exact ⟨⟨univ, finite_univ.countable, dense_univ⟩⟩
  let f := Infinite.natEmbedding s
  refine ⟨⟨range f, countable_range f, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U ho hne
  by_contra hn
  apply infinite_range_of_injective f.injective
  exact ((out U).mp ho hne).subset fun x hx hu ↦ hn ⟨x, hu, hx⟩

/-- A countable local π-base in a nonempty cofinite space has complements covering
all but at most one point. -/
theorem HasCofiniteTopology.countable_of_piCharacter [HasCofiniteTopology X]
    [h : CountablePiCharacter X] : Countable X := by
  cases isEmpty_or_nonempty X with
  | inl h => infer_instance
  | inr hne =>
    obtain ⟨x⟩ := hne
    obtain ⟨B, hb, hc⟩ := h.out x
    have hcov : (⋃ U ∈ B, Uᶜ).Countable :=
      hc.biUnion fun U hu ↦ ((out U).mp (hb.1 U hu).1 (hb.1 U hu).2).countable
    apply countable_univ_iff.mp
    refine (hcov.insert x).mono fun y _ ↦ ?_
    by_cases hy : y = x
    · exact Or.inl hy
    have : T1Space X := t1
    obtain ⟨U, hu, he⟩ := hb.2 {y}ᶜ isClosed_singleton.isOpen_compl (Ne.symm hy)
    exact Or.inr (mem_iUnion₂.mpr ⟨U, hu, fun hU ↦ he hU rfl⟩)

/-- After the first move only finitely many points need to be covered. -/
theorem HasCofiniteTopology.strategicallyRothberger [HasCofiniteTopology X] :
    CoverGames.Wins .point .one .history X := by
  have := canonical (A := X)
  have e := homeomorph (_root_.CofiniteTopology.of (X := X))
  exact (CoverGames.wins_iff e).mpr CoverGames.cofinite_space

/-- Selecting an open set containing a focal point suffices on every turn. -/
theorem HasFocalPoint.markovRothberger_pair [h : HasFocalPoint X] :
    CoverGames.Wins .point .one .current X := by
  obtain ⟨p, hp⟩ := h.out
  apply CoverGames.markov_of_sequence (fun _ ↦ p)
  exact fun x ↦ ⟨0, fun _ ho hx ↦ (hp x).mem_open ho hx⟩

namespace UpperSetSupercontinuumOrdinal

/-- The initial ordinal of the successor of the continuum, with all upper sets open. -/
abbrev Space := Topology.WithUpperSet (Order.succ Cardinal.continuum.{0}).ord.ToType

/-- The space has the successor cardinal of the continuum, hence is nonempty. -/
theorem nonempty : Nonempty Space := by
  change Nonempty (Order.succ Cardinal.continuum.{0}).ord.ToType
  rw [Ordinal.nonempty_toType_iff, ne_eq, ord_eq_zero]
  exact (continuum_pos.trans (Order.lt_succ _)).ne'

/-- Cantor's theorem bounds the successor by the power set cardinal. -/
theorem cardinality : #Space ≤ 2 ^ 𝔠 := by
  change #(Order.succ Cardinal.continuum.{0}).ord.ToType ≤ 2 ^ 𝔠
  rw [mk_ord_toType]
  exact Order.succ_le_of_lt (cantor 𝔠)

/-- Upper sets in a linear order form a chain under inclusion. -/
theorem hereditarilyConnected : HereditarilyConnectedSpace Space := by
  let : LinearOrder Space :=
    inferInstanceAs (LinearOrder (Order.succ Cardinal.continuum.{0}).ord.ToType)
  exact hereditarilyConnectedSpace_iff_isChain_isOpen.mpr fun _ hs _ ht _ ↦
    (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hs).total
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp ht)

/-- Every dense subset is cofinal in the successor cardinal. -/
theorem not_smallDensity : ¬ density Space ≤ 𝔠 := by
  intro h
  obtain ⟨D, hd, hn⟩ := (density_le_iff aleph0_le_continuum).mp h
  have hc : IsCofinal D := by
    intro x
    obtain ⟨y, hy, hyD⟩ := hd.inter_open_nonempty (Ici x)
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)) nonempty_Ici
    exact ⟨y, hyD, hy⟩
  have hle : Order.cof (Order.succ Cardinal.continuum.{0}).ord.ToType ≤ 𝔠 :=
    (Order.cof_le hc).trans hn
  rw [Ordinal.cof_toType, (isRegular_succ aleph0_le_continuum).cof_ord] at hle
  exact (Order.lt_succ 𝔠).not_ge hle

end UpperSetSupercontinuumOrdinal

end TopologyByExample
