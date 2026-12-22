/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch8QSetCompacta
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.PseudoIntersectionCompactness
import Mathlib.Topology.Separation.NotNormal

/-!
# Q-sets and closed discrete subspaces of separable normal spaces

A closed discrete set in a separable normal Hausdorff Fréchet–Urysohn space gives a Q-set
of the same size by coding approximating sequences. Conversely, the branches over a Q-set
form a closed discrete set in a separable, locally compact, completely normal space.
These two implications identify the countable extent law for small normal spaces with
a countable spread law for completely normal compacta.
Together with the small-space compactness law they give a topological incompatibility.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Cardinal Filter Set TopologicalSpace Topology

namespace TopologyByExample

open CardinalCharacteristics MrowkaQSetConstruction

/-- Every subset of a Q-set is a relative Fσ. -/
def IsQSubset {X : Type} [TopologicalSpace X] (Q : Set X) : Prop :=
  ∀ S ⊆ Q, ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ S = ⋃ n, F n ∩ Q

/-- Every subset of a Q-set is itself a Q-set. -/
theorem IsQSubset.mono {X : Type} [TopologicalSpace X] {Q R : Set X}
    (hQ : IsQSubset Q) (hr : R ⊆ Q) : IsQSubset R := by
  intro S hs
  obtain ⟨F, hf, he⟩ := hQ S (hs.trans hr)
  refine ⟨F, hf, ?_⟩
  ext x
  constructor
  · intro hx
    obtain ⟨n, hy, -⟩ := mem_iUnion.mp (he ▸ hx)
    exact mem_iUnion.mpr ⟨n, hy, hs hx⟩
  · rintro hx
    obtain ⟨n, hy, hz⟩ := mem_iUnion.mp hx
    rw [he]
    exact mem_iUnion.mpr ⟨n, hy, hr hz⟩

/-- Every set of size less than 𝔭 in a second countable T₁ space is a Q-set. -/
theorem isQSubset_of_lt_pseudoIntersectionNumber {X : Type} [TopologicalSpace X]
    [SecondCountableTopology X] [T1Space X] {Q : Set X} (hc : #Q < pseudoIntersectionNumber) :
    IsQSubset Q := by
  classical
  intro S hs
  have : Countable (countableBasis X) := (countable_countableBasis X).to_subtype
  let U (t : Finset (countableBasis X)) := ⋃ B ∈ t, (B : Set X)
  have hu (t) : IsOpen (U t) :=
    isOpen_biUnion fun B _ ↦ (isBasis_countableBasis X).isOpen B.property
  let P (x : Q) (t : Finset (countableBasis X)) := x.val ∈ S ↔ x.val ∉ U t
  have hfin (J : Finset Q) : ∃ t, ∀ x ∈ J, P x t := by
    let A := {x : Q | x ∈ J ∧ x.val ∉ S}
    let K := (Subtype.val '' (J : Set Q)) ∩ S
    have : Finite A := (J.finite_toSet.sep _).to_subtype
    have hk : IsClosed K := ((J.finite_toSet.image Subtype.val).inter_of_left S).isClosed
    have hsep (x : A) : ∃ B : countableBasis X, x.val.val ∈ B.val ∧ B.val ⊆ Kᶜ := by
      obtain ⟨B, hb, hx, hsub⟩ :=
        (isBasis_countableBasis X).exists_subset_of_mem_open
          (show x.val.val ∈ Kᶜ from fun h ↦ x.property.2 h.2) hk.isOpen_compl
      exact ⟨⟨B, hb⟩, hx, hsub⟩
    choose b hb hbk using hsep
    refine ⟨(finite_range b).toFinset, fun x hx ↦ ⟨?_, ?_⟩⟩
    · intro hxs hxu
      obtain ⟨B, hB, hmem⟩ := mem_iUnion₂.mp hxu
      obtain ⟨a, rfl⟩ := (finite_range b).mem_toFinset.mp hB
      exact hbk a hmem ⟨mem_image_of_mem _ hx, hxs⟩
    · intro hxu
      by_contra hxs
      let a : A := ⟨x, hx, hxs⟩
      exact hxu (mem_iUnion₂.mpr ⟨b a, (finite_range b).mem_toFinset.mpr
        (mem_range_self _), hb a⟩)
  obtain ⟨t, ht⟩ := exists_eventually_of_lt_pseudoIntersectionNumber hc P hfin
  refine ⟨fun n ↦ ⋂ m ≥ n, (U (t m))ᶜ, fun n ↦
    isClosed_iInter fun m ↦ isClosed_iInter fun _ ↦ (hu (t m)).isClosed_compl, ?_⟩
  ext x
  constructor
  · intro hx
    obtain ⟨n, hn⟩ := eventually_atTop.mp (ht ⟨x, hs hx⟩)
    exact mem_iUnion.mpr ⟨n, mem_iInter₂.mpr fun m hm ↦ (hn m hm).mp hx, hs hx⟩
  · intro hx
    obtain ⟨n, hn, hq⟩ := mem_iUnion.mp hx
    obtain ⟨m, hm, hnm⟩ := ((ht ⟨x, hq⟩).and (eventually_ge_atTop n)).exists
    exact hm.mpr (mem_iInter₂.mp hn m hnm)

/-- The graph of an integer sequence coded in Cantor space. -/
private def graphCode (v : ℕ → ℕ) (j : ℕ) : Bool :=
  decide (v (Nat.unpair j).1 = (Nat.unpair j).2)

private theorem graphCode_injective : Function.Injective graphCode := by
  intro v w h
  funext n
  have he := congrFun h (Nat.pair n (v n))
  simpa [graphCode, Nat.unpair_pair, eq_comm] using he

/-- A closed discrete set in a separable normal Hausdorff Fréchet–Urysohn space gives
a Q-set of the same size. -/
theorem exists_isQSubset_of_closed_discrete {X : Type} [TopologicalSpace X] [T2Space X]
    [NormalSpace X] [FrechetUrysohnSpace X] [SeparableSpace X]
    {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D) :
    ∃ Q : Set (ℕ → Bool), #Q = #D ∧ IsQSubset Q := by
  classical
  rcases D.eq_empty_or_nonempty with rfl | hne
  · exact ⟨∅, by simp, fun S hs ↦ ⟨fun _ ↦ ∅, fun _ ↦ isClosed_empty, by
      simp [subset_empty_iff.mp hs]⟩⟩
  have : Nonempty X := hne.to_type
  obtain ⟨d, hden⟩ := exists_dense_seq X
  have happ (x : D) : ∃ v : ℕ → ℕ, Tendsto (d ∘ v) atTop (𝓝 x.val) := by
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp (hden x.val)
    choose v hv using hu
    exact ⟨v, (show d ∘ v = u from funext hv).symm ▸ ht⟩
  choose f hf using happ
  let c : D → ℕ → Bool := graphCode ∘ f
  have hi : Function.Injective c := graphCode_injective.comp (by
    intro x y h
    have hx := hf x
    rw [h] at hx
    exact Subtype.ext (tendsto_nhds_unique hx (hf y)))
  refine ⟨range c, mk_range_eq c hi, fun S hs ↦ ?_⟩
  let A := Subtype.val '' (c ⁻¹' S)
  have ha : A ⊆ D := fun _ ⟨x, _, he⟩ ↦ he ▸ x.property
  obtain ⟨U, V, ho, hv, hau, hbv, hdisj⟩ := normal_separation
    (isClosed_of_subset_discrete_closed ha hd hc)
    (isClosed_of_subset_discrete_closed (sdiff_subset : D \ A ⊆ D) hd hc)
    disjoint_sdiff_right
  let F (n : ℕ) : Set (ℕ → Bool) :=
    ⋂ m ≥ n, ⋂ k : ℕ, ⋂ (_ : d k ∉ U), {z | z (Nat.pair m k) = false}
  have hF (n) : IsClosed (F n) :=
    isClosed_iInter fun m ↦ isClosed_iInter fun _ ↦
      isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦
        isClosed_eq (continuous_apply (Nat.pair m k)) continuous_const
  refine ⟨F, hF, ?_⟩
  ext z
  constructor
  · intro hz
    obtain ⟨x, rfl⟩ := hs hz
    have hx := hau (show x.val ∈ A from ⟨x, hz, rfl⟩)
    obtain ⟨n, hn⟩ := eventually_atTop.mp ((hf x).eventually (ho.mem_nhds hx))
    refine mem_iUnion.mpr ⟨n, mem_iInter₂.mpr fun m hm ↦
      mem_iInter₂.mpr fun k hk ↦ ?_, mem_range_self _⟩
    have hne : f x m ≠ k := fun e ↦ hk (e ▸ (show d (f x m) ∈ U from hn m hm))
    simp [c, graphCode, hne]
  · intro hz
    obtain ⟨n, hn, x, rfl⟩ := mem_iUnion.mp hz
    by_contra hnot
    have hx : x.val ∉ A := by
      rintro ⟨y, hy, he⟩
      exact hnot (Subtype.val_injective he ▸ (show c y ∈ S from hy))
    obtain ⟨m, hm, hnm⟩ := (((hf x).eventually
      (hv.mem_nhds (hbv ⟨x.property, hx⟩))).and (eventually_ge_atTop n)).exists
    have hmu : d (f x m) ∉ U := fun h ↦ disjoint_left.mp hdisj h hm
    have hfalse := mem_iInter₂.mp (mem_iInter₂.mp hn m hnm) (f x m) hmu
    simp [c, graphCode] at hfalse

/-- The countable extent law for the same class of spaces as `SmallNormalCompactness`. -/
def SmallNormalExtent : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [T2Space X] [NormalSpace X] [SeparableSpace X]
    [FirstCountableTopology X] [LocallyCompactSpace X],
    #X ≤ aleph 1 → ∀ D : Set X, IsClosed D → IsDiscrete D → D.Countable

/-- Jones's inequality gives countable extent when there are more subsets of ω₁ than reals. -/
theorem smallNormalExtent_of_continuum_lt_two_pow_aleph_one
    (hc : 𝔠 < (2 : Cardinal.{0}) ^ aleph 1) : SmallNormalExtent := by
  intro X _ _ _ _ _ _ _ D hcl hd
  have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hd
  by_contra hu
  have hle := aleph_one_le_iff.mpr (lt_of_not_ge (mt le_aleph0_iff_set_countable.mp hu))
  exact hc.not_ge ((power_le_power_left two_ne_zero hle).trans hcl.two_pow_mk_lt_continuum)

/-- Small separable first countable locally compact normal Hausdorff spaces have countable
extent exactly when Cantor space has no uncountable Q-set. -/
theorem smallNormalExtent_iff :
    SmallNormalExtent ↔ ¬∃ Q : Set (ℕ → Bool), ¬Q.Countable ∧ IsQSubset Q := by
  constructor
  · rintro h ⟨Q, hunc, hq⟩
    have hl : aleph 1 ≤ #Q :=
      aleph_one_le_iff.mpr (lt_of_not_ge fun he ↦ hunc (le_aleph0_iff_set_countable.mp he))
    obtain ⟨R, hr, hsize⟩ := le_mk_iff_exists_subset.mp hl
    have : CompletelyNormalSpace (MrowkaQSet R) :=
      MrowkaQSet.completelyNormalSpace_of_relative_fSigma (hq.mono hr)
    have hcard : #(MrowkaQSet R) ≤ aleph 1 := by
      rw [mk_congr MrowkaQSet.equivSum, mk_sum, lift_id, lift_id]
      exact add_le_of_le aleph0_lt_aleph_one.le
        (mk_le_aleph0.trans aleph0_lt_aleph_one.le) hsize.le
    have hcnt := h (MrowkaQSet R) hcard _ MrowkaQSet.isClosed_range_tip
      (isDiscrete_iff_discreteTopology.mpr MrowkaQSet.discreteTopology_range_tip)
    have hc := le_aleph0_iff_set_countable.mpr hcnt
    rw [mk_range_eq _ (fun _ _ he ↦ MrowkaQSet.tip.inj he), hsize] at hc
    exact aleph0_lt_aleph_one.not_ge hc
  · intro h X _ _ _ _ _ _ _ D hc hd
    obtain ⟨Q, he, hq⟩ := exists_isQSubset_of_closed_discrete hc hd
    by_contra hunc
    refine h ⟨Q, fun hh ↦ hunc (le_aleph0_iff_set_countable.mp ?_), hq⟩
    exact he ▸ le_aleph0_iff_set_countable.mpr hh

/-- Assuming the countable extent law, every separable completely normal Hausdorff
Fréchet–Urysohn space has countable spread. -/
theorem SmallNormalExtent.countableSpread (h : SmallNormalExtent) {X : Type}
    [TopologicalSpace X] [T2Space X] [CompletelyNormalSpace X] [SeparableSpace X]
    [FrechetUrysohnSpace X] : CountableSpread X := by
  refine ⟨fun D hd ↦ ?_⟩
  obtain ⟨U, Z, hu, hz, he⟩ := hd.isLocallyClosed
  have : SeparableSpace U := hu.isOpenEmbedding_subtypeVal.separableSpace
  have hc : IsClosed ((↑) ⁻¹' D : Set U) := by
    rw [he]
    simpa using hz.preimage (continuous_subtypeVal (p := fun x ↦ x ∈ U))
  obtain ⟨Q, hcard, hq⟩ := exists_isQSubset_of_closed_discrete hc
    (hd.preimage continuous_subtypeVal.continuousOn Subtype.val_injective)
  have hcnt : Q.Countable := by
    by_contra hnot
    exact smallNormalExtent_iff.mp h ⟨Q, hnot, hq⟩
  have hle := le_aleph0_iff_set_countable.mpr hcnt
  rw [hcard] at hle
  refine ((le_aleph0_iff_set_countable.mp hle).image Subtype.val).mono fun x hx ↦ ?_
  exact ⟨⟨x, (show D ⊆ U by rw [he]; exact inter_subset_left) hx⟩, hx, rfl⟩

/-- It suffices to test the spread law on compact Hausdorff spaces. -/
theorem smallNormalExtent_iff_compact_countableSpread :
    SmallNormalExtent ↔ ∀ (X : Type) [TopologicalSpace X] [T2Space X] [CompactSpace X]
      [CompletelyNormalSpace X] [SeparableSpace X] [FrechetUrysohnSpace X], CountableSpread X := by
  refine ⟨fun h _ _ _ _ _ _ _ ↦ h.countableSpread, fun h ↦ smallNormalExtent_iff.mpr ?_⟩
  rintro ⟨Q, hunc, hq⟩
  have : CompletelyNormalSpace (MrowkaQSet Q) :=
    MrowkaQSet.completelyNormalSpace_of_relative_fSigma hq
  have : CompletelyNormalSpace (OnePoint (MrowkaQSet Q)) :=
    completelyNormalSpace_onePoint_of_locallyCompact_t2
  have : FrechetUrysohnSpace (OnePoint (MrowkaQSet Q)) :=
    MrowkaQSet.frechetUrysohnSpace_onePoint
  have := h (OnePoint (MrowkaQSet Q))
  have : CountableSpread (MrowkaQSet Q) :=
    countableSpread_of_embedding OnePoint.isOpenEmbedding_coe.isEmbedding
  have ht : (range (MrowkaQSet.tip : ↥Q → MrowkaQSet Q)).Countable :=
    CountableSpread.out _
      (isDiscrete_iff_discreteTopology.mpr MrowkaQSet.discreteTopology_range_tip)
  have hle := le_aleph0_iff_set_countable.mpr ht
  rw [mk_range_eq _ (fun _ _ he ↦ MrowkaQSet.tip.inj he)] at hle
  exact hunc (le_aleph0_iff_set_countable.mp hle)

/-- The two normal-space laws cannot both hold. -/
theorem SmallNormalCompactness.not_smallNormalExtent (h : SmallNormalCompactness) :
    ¬SmallNormalExtent := by
  have ht := smallNormalCompactness_iff.mp h
  have hp : aleph 1 < pseudoIntersectionNumber :=
    aleph_one_le_pseudoIntersectionNumber.lt_of_ne fun he ↦ ht.ne'
      (pseudoIntersectionNumber_eq_aleph_one_iff_towerNumber_eq.mp he.symm)
  exact fun he ↦ smallNormalExtent_iff.mp he ⟨cantorQ, cantorQ_uncountable,
    isQSubset_of_lt_pseudoIntersectionNumber (cantorQ_card.trans_lt hp)⟩

/-- Both laws fail precisely when the tower number is small and there is an uncountable
Q-set. No forcing hypothesis enters this equivalence. -/
theorem smallNormal_both_fail_iff :
    (¬SmallNormalCompactness ∧ ¬SmallNormalExtent) ↔
    towerNumber = aleph 1 ∧ ∃ Q : Set (ℕ → Bool), ¬Q.Countable ∧ IsQSubset Q := by
  rw [smallNormalCompactness_iff, smallNormalExtent_iff, not_not, not_lt]
  exact and_congr_left' ⟨fun h ↦ h.antisymm aleph_one_le_towerNumber, Eq.le⟩

end TopologyByExample
