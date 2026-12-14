/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Data.Rat.Denumerable
import Mathlib.Order.Interval.Finset.Nat

/-!
# A coherent locally compact countable space with no nonempty compact open set

Label the natural numbers with rational heights, using each height infinitely
often. A basic neighbourhood at a tag consists of all tags from there on whose
height is strictly below a bound above the given height. Compactness of a
nonempty subset amounts to attainment of the greatest height. For saturated
sets, repetition of heights makes this criterion stable under intersection.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.HeightTails

/-- A point is determined by its position in the enumeration. -/
@[ext] structure X where
  /-- Index in a list of rational heights. -/
  tag : ℕ

namespace X

instance : Countable X := Function.Injective.countable (f := tag) fun _ _ h ↦ X.ext h

/-- Pair natural tags with rational heights and repetition indices. -/
noncomputable def enumeration : ℕ ≃ ℚ × ℕ := nonempty_equiv_of_countable.some

/-- The first coordinate supplies the height and the second gives repetitions. -/
noncomputable def height (x : X) : ℚ := (enumeration x.tag).1

theorem later (m : ℕ) (q : ℚ) : ∃ x : X, m < x.tag ∧ x.height = q := by
  let f (n : ℕ) := enumeration.symm (q, n)
  have hi : Function.Injective f := fun _ _ h ↦ congrArg Prod.snd (enumeration.symm.injective h)
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := (infinite_range_of_injective hi).exists_gt m
  exact ⟨⟨f k⟩, hk, by simp [height, f]⟩

/-- A horizontal cut in a tail of the enumeration. -/
def basic (n : ℕ) (q : ℚ) : Set X := {y | n ≤ y.tag ∧ y.height < q}

instance : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ q, x.height < q ∧ basic x.tag q ⊆ U
  isOpen_univ x _ := ⟨_, lt_add_one x.height, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨q, hq, h⟩ := hu x hx.1
    obtain ⟨r, hr, k⟩ := hv x hx.2
    exact ⟨min q r, lt_min hq hr, fun _ hy ↦
      ⟨h ⟨hy.1, (lt_min_iff.mp hy.2).1⟩, k ⟨hy.1, (lt_min_iff.mp hy.2).2⟩⟩⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨q, hq, k⟩ := h _ hu x hx
    exact ⟨q, hq, k.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_basic (n : ℕ) (q : ℚ) : IsOpen (basic n q) :=
  fun _ hx ↦ ⟨q, hx.2, fun _ hy ↦ ⟨hx.1.trans hy.1, hy.2⟩⟩

theorem isOpen_tail (n : ℕ) : IsOpen {x : X | n ≤ x.tag} :=
  fun x hx ↦ ⟨_, lt_add_one x.height, fun _ hy ↦ le_trans hx hy.1⟩

instance : TDSpace X where
  isLocallyClosed_singleton x := by
    refine ⟨_, _, isOpen_tail x.tag, (isOpen_tail (x.tag+1)).isClosed_compl, ?_⟩
    ext y
    simp only [mem_singleton_iff, mem_inter_iff, mem_ofPred_eq, mem_compl_iff]
    exact ⟨fun h ↦ by subst y; omega, fun h ↦ X.ext (by omega)⟩

instance : T0Space X := t0Space_of_tdSpace

instance : SecondCountableTopology X := by
  let B := range fun p : ℕ × ℚ ↦ basic p.1 p.2
  have hb : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hU ↦ ?_
    · rintro _ ⟨⟨n, q⟩, rfl⟩
      exact isOpen_basic n q
    obtain ⟨q, hq, h⟩ := hU x hx
    exact ⟨_, ⟨(x.tag, q), rfl⟩, ⟨le_rfl, hq⟩, h⟩
  exact ⟨⟨B, countable_range _, hb.eq_generateFrom⟩⟩

theorem spec {x y : X} (hn : x.tag ≤ y.tag) (hq : y.height ≤ x.height) : SpecLE x y := by
  apply specLE_iff_forall_isOpen.mpr
  intro U hU hx
  obtain ⟨q, hq', h⟩ := hU x hx
  exact h ⟨hn, hq.trans_lt hq'⟩

/-- An open set covering a highest point covers all but finitely many members. -/
theorem compact_of_max {K : Set X} {x : X} (hx : x ∈ K)
    (hm : ∀ y ∈ K, y.height ≤ x.height) : IsCompact K := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U hU hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  have hf : (K \ U i).Finite := by
    refine ((finite_Iio x.tag).preimage (show Function.Injective tag from
      fun _ _ h ↦ X.ext h).injOn).subset ?_
    intro y hy
    exact lt_of_not_ge fun hn ↦ hy.2
      (specLE_iff_forall_isOpen.mp (spec hn (hm y hy.1)) _ (hU i) hi)
  obtain ⟨s, hs⟩ := hf.isCompact.elim_finite_subcover U hU (sdiff_subset.trans hcov)
  refine ⟨insert i s, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_biUnion (Finset.mem_insert_self _ _) h
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hs ⟨hy, h⟩)
  exact mem_biUnion (Finset.mem_insert_of_mem hj) hyj

/-- The cover by strict cuts would otherwise have no finite subcover. -/
theorem max_of_compact {K : Set X} (hk : IsCompact K) (he : K.Nonempty) :
    ∃ x ∈ K, ∀ y ∈ K, y.height ≤ x.height := by
  by_contra h
  push Not at h
  have hc : K ⊆ ⋃ z ∈ K, basic 0 z.height := by
    intro y hy
    obtain ⟨z, hz, hlt⟩ := h y hy
    exact mem_biUnion hz ⟨Nat.zero_le _, hlt⟩
  obtain ⟨s, hsub, hfin, hs⟩ := hk.elim_finite_subcover_image
    (fun z _ ↦ isOpen_basic 0 z.height) hc
  obtain ⟨y, hy⟩ := he
  obtain ⟨z, hz, _⟩ := mem_iUnion₂.mp (hs hy)
  obtain ⟨m, hm, hmax⟩ := hfin.toFinset.exists_max_image height
    (hfin.toFinset_nonempty.mpr ⟨z, hz⟩)
  obtain ⟨w, hw, hmw⟩ := mem_iUnion₂.mp (hs (hsub (hfin.mem_toFinset.mp hm)))
  exact (hmax w (hfin.mem_toFinset.mpr hw)).not_gt hmw.2

instance : LocallyCompactSpace X where
  local_compact_nhds x U hu := by
    obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨q, hq, h⟩ := ho x hx
    obtain ⟨r, hxr, hr⟩ := exists_between hq
    let K := {y : X | x.tag ≤ y.tag ∧ y.height ≤ r}
    have hk : K ∈ 𝓝 x := Filter.mem_of_superset
      ((isOpen_basic x.tag r).mem_nhds ⟨le_rfl, hxr⟩) fun _ hy ↦ ⟨hy.1, hy.2.le⟩
    obtain ⟨z, hz, he⟩ := later x.tag r
    exact ⟨K, hk, fun _ hy ↦ hw (h ⟨hy.1, hy.2.trans_lt hr⟩),
      compact_of_max (x := z) ⟨hz.le, he.le⟩ fun _ hy ↦ hy.2.trans he.ge⟩

instance : CoherentSpace X where
  isCompact_inter K L hk sk hl sl := by
    rcases K.eq_empty_or_nonempty with h | h
    · simp [h]
    rcases L.eq_empty_or_nonempty with k | k
    · simp [k]
    obtain ⟨x, hx, hm⟩ := max_of_compact hk h
    obtain ⟨y, hy, hn⟩ := max_of_compact hl k
    obtain ⟨z, hz, he⟩ := later (max x.tag y.tag) (min x.height y.height)
    have hkz := isSaturated_iff_forall_specLE.mp sk x hx z
      (spec ((le_max_left _ _).trans hz.le) (he.le.trans (min_le_left _ _)))
    have hlz := isSaturated_iff_forall_specLE.mp sl y hy z
      (spec ((le_max_right _ _).trans hz.le) (he.le.trans (min_le_right _ _)))
    exact compact_of_max (x := z) ⟨hkz, hlz⟩ fun w hw ↦
      (le_min (hm w hw.1) (hn w hw.2)).trans he.ge

/-- Every nonempty open set admits a strict increase of height at every member. -/
theorem not_compact_open {U : Set X} (hu : IsOpen U) (he : U.Nonempty) : ¬IsCompact U := by
  intro h
  obtain ⟨x, hx, hm⟩ := max_of_compact h he
  obtain ⟨q, hq, hs⟩ := hu x hx
  obtain ⟨r, hxr, hr⟩ := exists_between hq
  obtain ⟨z, hz, e⟩ := later x.tag r
  exact hxr.not_ge (e.ge.trans (hm z (hs ⟨hz.le, e.trans_lt hr⟩)))

theorem not_compactSpace : ¬CompactSpace X := fun _ ↦
  not_compact_open isOpen_univ ⟨⟨0⟩, trivial⟩ isCompact_univ

theorem not_prespectralSpace : ¬PrespectralSpace X := by
  intro h
  obtain ⟨K, ⟨ho, hk⟩, hx, _⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (mem_univ (⟨0⟩ : X)) isOpen_univ
  exact not_compact_open ho ⟨_, hx⟩ hk

theorem not_scottTopologySpace : ¬ScottTopologySpace X := by
  intro h
  have : AlexandrovDiscrete X := alexandrovDiscrete_of_tdSpace_of_scott
  have : BSpace X := bSpace_of_alexandrovDiscrete
  exact not_prespectralSpace prespectralSpace_of_bSpace

/-- The whole space is directed under specialization and has no upper bound. -/
theorem not_dSpace : ¬DSpace X := by
  intro hd
  have dir : DirectedOn SpecLE (univ : Set X) := by
    intro x _ y _
    obtain ⟨z, hz, he⟩ := later (max x.tag y.tag) (min x.height y.height)
    exact ⟨z, trivial, spec ((le_max_left _ _).trans hz.le) (he.le.trans (min_le_left _ _)),
      spec ((le_max_right _ _).trans hz.le) (he.le.trans (min_le_right _ _))⟩
  obtain ⟨s, hs, _⟩ := hd.exists_lub_and_mem_closure univ ⟨⟨0⟩, trivial⟩ dir
  exact Nat.not_succ_le_self s.tag (specLE_iff_forall_isOpen.mp
    (hs.1 ⟨s.tag + 1⟩ trivial) _ (isOpen_tail _) (le_refl (s.tag+1)))

theorem not_baireSpace : ¬BaireSpace X := by
  intro hb
  let f (n : ℕ) := {x : X | n ≤ x.tag}
  have dense (n : ℕ) : Dense (f n) := by
    rw [dense_iff_inter_open]
    rintro U hu ⟨x, hx⟩
    obtain ⟨q, hq, hs⟩ := hu x hx
    obtain ⟨z, hz, he⟩ := later (max x.tag n) x.height
    exact ⟨z, hs ⟨(le_max_left _ _).trans hz.le, he.trans_lt hq⟩, (le_max_right _ _).trans hz.le⟩
  have : Nonempty X := ⟨⟨0⟩⟩
  obtain ⟨x, hx⟩ := (hb.baire_property f isOpen_tail dense).nonempty
  exact Nat.not_succ_le_self x.tag (mem_iInter.mp hx (x.tag + 1))

end X
end TopologyByExample.Spaces.HeightTails
