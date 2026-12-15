/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomologyPairs
public import TopologyByExample.Theorems.DomainTheoryProperties
import all TopologyByExample.Theorems.PairLoops
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Spaces.AntipodalSequences
import all TopologyByExample.Spaces.AntipodalSequences
import all TopologyByExample.Spaces.CWManifoldLandmarks
public import Mathlib.Topology.Order.UpperLowerSetTopology

/-!
# Sign triples and finite homotopy examples

The nonzero triples of signs, ordered by filling in zero coordinates, form
a simply connected finite space. Dividing by simultaneous sign reversal
gives a finite quotient with fundamental group of order two. A shrinking bouquet of
four-point circles gives a countable space in which arbitrarily small loops need not contract.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
noncomputable section

namespace TopologyByExample.SignTriples

/-- A coordinate which can be zero, positive or negative. -/
inductive Sign
  /-- A zero coordinate. -/
  | zero
  /-- The two nonzero signs. -/
  | mark (b : Bool)
  deriving DecidableEq, Fintype

open Sign

instance : PartialOrder Sign where
  le x y := x = zero ∨ x = y
  le_refl _ := Or.inr rfl
  le_trans := by
    rintro x y z (rfl | rfl) h
    · exact Or.inl rfl
    exact h
  le_antisymm := by
    rintro x y (rfl | rfl) h
    · exact (h.elim id id).symm
    rfl

private theorem bottom (u : Sign) : zero ≤ u := Or.inl rfl

private theorem persist {a b : Sign} (h : a ≤ b) (ha : a ≠ zero) : a = b :=
  (show a = zero ∨ a = b from h).resolve_left ha

private theorem stay {a b : Sign} (h : a ≤ b) (ha : a ≠ zero) : b ≠ zero :=
  (persist h ha) ▸ ha

/-- Nonzero triples of signs, ordered by filling in zeros. -/
abbrev Sheet := {v : Sign × Sign × Sign // v.1 ≠ zero ∨ v.2.1 ≠ zero ∨ v.2.2 ≠ zero}

instance : TopologicalSpace Sheet := Topology.upperSet Sheet

instance : Topology.IsUpperSet Sheet := ⟨rfl⟩

private theorem upper_subspace {s : Set Sheet} (hs : IsOpen s) : Topology.IsUpperSet s := by
  constructor
  ext U
  change IsOpen U ↔ IsUpperSet U
  rw [hs.isOpenEmbedding_subtypeVal.isOpen_iff_image_isOpen,
    Topology.IsUpperSet.isOpen_iff_isUpperSet]
  constructor
  · intro h x y hxy hx
    obtain ⟨z, hz, he⟩ := h (show x.val ≤ y.val from hxy) ⟨x, hx, rfl⟩
    exact (Subtype.ext he : z = y) ▸ hz
  rintro h _ y hxy ⟨x, hx, rfl⟩
  have hy := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hs hxy x.property
  exact ⟨⟨y, hy⟩, h (show x ≤ ⟨y, hy⟩ from hxy) hx, rfl⟩

private def cap (b : Bool) : Set Sheet :=
  {v | v.val.1 ≠ zero ∨ v.val.2.1 ≠ zero ∨ v.val.2.2 = mark b}

private theorem open_cap (b : Bool) : IsOpen (cap b) := by
  apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
  rintro x y h (hx | hx | hx)
  · exact Or.inl (stay h.1 hx)
  · exact Or.inr (Or.inl (stay h.2.1 hx))
  exact Or.inr (Or.inr ((persist h.2.2 (by simp [hx])).symm.trans hx))

private def keep (b : Bool) (z : Sign) : Sign := if z = mark b then z else zero

private theorem keep_le (b : Bool) (z : Sign) : keep b z ≤ z := by
  unfold keep
  split
  · exact le_rfl
  exact bottom _

private theorem mono_keep (b : Bool) : Monotone (keep b) := by
  intro x y h
  by_cases hx : x = zero
  · subst x
    exact (keep_le b zero).trans (bottom _)
  exact le_of_eq (congrArg _ (persist h hx))

private def fill (b : Bool) (z : Sign → Sign) (hz : z (mark b) = mark b)
    (v : cap b) : cap b :=
  let hv : v.val.val.1 ≠ zero ∨ v.val.val.2.1 ≠ zero ∨ z v.val.val.2.2 = mark b :=
    v.property.imp_right (Or.imp_right fun h ↦ (congrArg z h).trans hz)
  ⟨⟨(v.val.val.1, v.val.val.2.1, z v.val.val.2.2),
    hv.imp_right (Or.imp_right fun h ↦ by simp [h])⟩, hv⟩

private def pole (b : Bool) : cap b :=
  ⟨⟨(zero, zero, mark b), by simp⟩, Or.inr (Or.inr rfl)⟩

private theorem cap_contractible (b : Bool) : ContractibleSpace (cap b) := by
  have := upper_subspace (open_cap b)
  let f : C(cap b, cap b) :=
    ⟨fill b (keep b) (by simp [keep]),
      by
        apply Topology.IsUpperSet.monotone_iff_continuous.mp
        intro x y h
        exact ⟨h.1, h.2.1, mono_keep b h.2.2⟩⟩
  let g : C(cap b, cap b) :=
    ⟨fill b (fun _ ↦ mark b) rfl,
      by
        apply Topology.IsUpperSet.monotone_iff_continuous.mp
        intro x y h
        exact ⟨h.1, h.2.1, le_rfl⟩⟩
  have h {u v : C(cap b, cap b)} (hu : ∀ x, v x ≤ u x) : u.Homotopic v :=
    SpecializationContractions.homotopic_of_specializes fun x ↦
      Topology.IsUpperSet.specializes_iff_le.mpr (hu x)
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨pole b, ?_⟩
  have h₁ : (ContinuousMap.id _).Homotopic f := h fun _ ↦ ⟨le_rfl, le_rfl, keep_le _ _⟩
  have h₂ : g.Homotopic f := by
    refine h fun x ↦ ⟨le_rfl, le_rfl, ?_⟩
    change keep b _ ≤ mark b
    unfold keep
    split
    · exact le_of_eq (by assumption)
    exact bottom _
  exact (h₁.trans h₂.symm).trans (h fun _ ↦ ⟨bottom _, bottom _, le_rfl⟩)

private abbrev Band := ↥(cap false ∩ cap true)

private def east (b : Bool) : Band :=
  ⟨⟨(mark b, zero, zero), by simp⟩, by simp [cap]⟩

private def north (b : Bool) : Band :=
  ⟨⟨(zero, mark b, zero), by simp⟩, by simp [cap]⟩

private theorem band_join (x y : Band) (h : x ≤ y) : Joined x y := by
  have hs : y ⤳ x := (subtype_specializes_iff _ _).mpr
    (Topology.IsUpperSet.specializes_iff_le.mpr h)
  exact (hs.joinedIn (F := univ) trivial trivial).joined.symm

private theorem east_north (b c : Bool) : Joined (east b) (north c) := by
  let p : Band := ⟨⟨(mark b, mark c, zero), by simp⟩, by simp [cap]⟩
  exact (band_join (east b) p ⟨le_rfl, bottom _, le_rfl⟩).trans
    (band_join (north c) p ⟨bottom _, le_rfl, le_rfl⟩).symm

private theorem band_pc : PathConnectedSpace Band := by
  have h (v : Band) : Joined (east true) v := by
    have h₁ : v.val.val.1 ≠ zero ∨ v.val.val.2.1 ≠ zero := by
      by_contra! hn
      have h0 : v.val.val.2.2 = mark false := by simpa [cap, hn.1, hn.2] using v.property.1
      have h1 : v.val.val.2.2 = mark true := by simpa [cap, hn.1, hn.2] using v.property.2
      exact Bool.false_ne_true (Sign.mark.inj (h0.symm.trans h1))
    rcases h₁ with hx | hy
    · cases he : v.val.val.1 with
      | zero => exact (hx he).elim
      | mark b =>
        exact ((east_north true true).trans (east_north b true).symm).trans
          (band_join (east b) v ⟨le_of_eq he.symm, bottom _, bottom _⟩)
    cases he : v.val.val.2.1 with
    | zero => exact (hy he).elim
    | mark b =>
      exact (east_north true b).trans
        (band_join (north b) v ⟨bottom _, le_of_eq he.symm, bottom _⟩)
  exact ⟨⟨east true⟩, fun x y ↦ (h x).symm.trans (h y)⟩

/-- The complements of the two poles are contractible and their intersection path connected. -/
theorem simplyConnected : SimplyConnectedSpace Sheet := by
  have hu : cap false ∪ cap true = univ := by
    apply eq_univ_of_forall
    intro v
    rcases v.property with hx | hy | hz
    · exact Or.inl (Or.inl hx)
    · exact Or.inl (Or.inr (Or.inl hy))
    cases he : v.val.2.2 with
    | zero => exact (hz he).elim
    | mark b =>
      cases b
      · exact Or.inl (Or.inr (Or.inr he))
      exact Or.inr (Or.inr (Or.inr he))
  have : ContractibleSpace (cap true) := cap_contractible true
  have : ContractibleSpace (cap false) := cap_contractible false
  have : SimplyConnectedSpace (cap true) := SimplyConnectedSpace.ofContractible _
  have : SimplyConnectedSpace (cap false) := SimplyConnectedSpace.ofContractible _
  have := band_pc
  exact CWManifolds.simplyConnected_of_open_simplyConnected_cover
    (open_cap false) (open_cap true) hu

/-- Reverse a single sign. -/
def flip : Sign → Sign
  | zero => zero
  | mark b => mark (!b)

/-- Nonzero entries stay nonzero under sign reversal. -/
theorem flip_ne {x : Sign} (h : x ≠ zero) : flip x ≠ zero := by
  cases x <;> simp_all [flip]

private theorem flip_flip (x : Sign) : flip (flip x) = x := by
  cases x <;> simp [flip]

private theorem flip_mono : Monotone flip := by
  rintro x y (rfl | rfl)
  · exact bottom _
  exact le_rfl

/-- Simultaneous sign reversal of a nonzero triple. -/
def opposite (x : Sheet) : Sheet :=
  ⟨(flip x.val.1, flip x.val.2.1, flip x.val.2.2),
    x.property.imp flip_ne (Or.imp flip_ne flip_ne)⟩

private theorem opposite_opposite (x : Sheet) : opposite (opposite x) = x := by
  apply Subtype.ext
  simp [opposite, flip_flip]

private theorem continuous_opposite : Continuous opposite := by
  apply Topology.IsUpperSet.monotone_iff_continuous.mp
  intro x y h
  exact ⟨flip_mono h.1, flip_mono h.2.1, flip_mono h.2.2⟩

private theorem incompatible {u v : Sign} (hne : u ≠ zero) (h : u ≤ v) (h' : u ≤ flip v) :
    False := by
  have he := (persist h hne).symm.trans (persist h' hne)
  have hv := stay h hne
  cases v with
  | zero => exact hv rfl
  | mark b => cases b <;> cases he

private theorem sign_cases (g : Multiplicative (ZMod 2)) :
    g = 1 ∨ g = Multiplicative.ofAdd (1 : ZMod 2) := by
  exact (zmod2_eq_zero_or_one g.toAdd).imp (fun h ↦ Multiplicative.toAdd.injective h)
    (fun h ↦ Multiplicative.toAdd.injective h)

/-- The order-two action generated by simultaneous sign reversal. -/
scoped instance signAction : MulAction (Multiplicative (ZMod 2)) Sheet where
  smul g v := if g.toAdd = 0 then v else opposite v
  one_smul v := ite_eq_left rfl
  mul_smul g h v := by
    change (if (g * h).toAdd = 0 then v else opposite v) =
      (if g.toAdd = 0 then (if h.toAdd = 0 then v else opposite v)
        else opposite (if h.toAdd = 0 then v else opposite v))
    rcases sign_cases g with rfl | rfl <;> rcases sign_cases h with rfl | rfl <;>
      simp [opposite_opposite, show (1 : ZMod 2) + 1 = 0 by decide]

/-- Nonzero sign triples modulo simultaneous reversal of all signs. -/
abbrev Space := Quotient (MulAction.orbitRel (Multiplicative (ZMod 2)) Sheet)

/-- Send a nonzero sign triple to its unordered antipodal pair. -/
def project : Sheet → Space := Quotient.mk _

/-- The sign quotient has exactly the indicated fibres. -/
theorem project_eq_iff {x y : Sheet} :
    project x = project y ↔ x = y ∨ x = opposite y := by
  unfold project
  rw [Quotient.eq'']
  change x ∈ MulAction.orbit (Multiplicative (ZMod 2)) y ↔ _
  constructor
  · rintro ⟨g, hg⟩
    rcases sign_cases g with rfl | rfl
    · exact Or.inl (hg.symm.trans (one_smul _ _))
    · exact Or.inr (hg.symm.trans (ite_eq_right one_ne_zero))
  · rintro (rfl | rfl)
    · exact ⟨1, one_smul _ _⟩
    · exact ⟨Multiplicative.ofAdd (1 : ZMod 2), ite_eq_right one_ne_zero⟩

/-- The two sign choices form a covering, locally separated by any nonzero coordinate. -/
theorem quotient_covering : IsQuotientCoveringMap project (Multiplicative (ZMod 2)) where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := by
    rcases sign_cases g with rfl | rfl
    · simp only [one_smul]
      exact continuous_id
    · change Continuous (fun v ↦ if (1 : ZMod 2) = 0 then v else opposite v)
      simpa using continuous_opposite
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint e := by
    have ho : IsOpen (Ici e) := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici _)
    refine ⟨_, ho.mem_nhds self_mem_Ici, fun g h ↦ ?_⟩
    rcases sign_cases g with rfl | rfl
    · rfl
    obtain ⟨_, ⟨x, hx, rfl⟩, hy⟩ := h
    change e ≤ if (1 : ZMod 2) = 0 then x else opposite x at hy
    simp only [one_ne_zero, ↓reduceIte] at hy
    change e ≤ x at hx
    exfalso
    rcases e.property with he | he | he
    · exact incompatible he hx.1 hy.1
    · exact incompatible he hx.2.1 hy.2.1
    exact incompatible he hx.2.2 hy.2.2

/-- The antipodal orbit space is finite. -/
theorem finite : Finite Space := Finite.of_surjective _ quotient_covering.surjective

/-- Two different pairs are represented by positive points on different axes. -/
theorem nontrivial : Nontrivial Space := by
  let a := (east true).val
  let b := (north true).val
  refine ⟨project a, project b, fun h ↦ ?_⟩
  rcases project_eq_iff.mp h with he | he <;>
    have h' := congrArg (fun x : Sheet ↦ x.val.1) he <;>
    cases h'

/-- The orbit space has at least one point. -/
theorem nonempty : Nonempty Space := ⟨project (east true).val⟩

/-- There are at least two nonzero sign triples. -/
theorem sheet_nontrivial : Nontrivial Sheet := by
  have := nontrivial
  exact quotient_covering.surjective.nontrivial

/-- At least one nonzero sign triple exists. -/
theorem sheet_nonempty : Nonempty Sheet := ⟨(east true).val⟩

/-- The finite orbit space inherits T₀ from its covering charts. -/
theorem t0 : T0Space Space := by
  refine T0Space.of_open_cover fun x ↦ ?_
  obtain ⟨v, rfl⟩ := quotient_covering.surjective x
  obtain ⟨e, hv, he⟩ := quotient_covering.isCoveringMap.isLocalHomeomorph v
  exact ⟨e.target, by rw [he]; exact e.map_source hv, e.open_target,
    e.toHomeomorphSourceTarget.t0Space⟩

private theorem pathConnected : PathConnectedSpace Space := by
  have := simplyConnected
  exact quotient_covering.surjective.pathConnectedSpace quotient_covering.continuous

/-- The finite orbit space is path connected. -/
theorem path_connected : PathPreconnectedSpace Space :=
  ⟨pathConnected.joined⟩

/-- The fundamental group at each basepoint is cyclic of order two. -/
theorem fundamentalGroup (x : Space) :
    Nonempty (FundamentalGroup Space x ≃* Multiplicative (ZMod 2)) := by
  have := simplyConnected
  obtain ⟨v, hv⟩ := quotient_covering.surjective x
  exact ⟨(quotient_covering.fundamentalGroupEquiv (x := x) ⟨v, hv⟩).trans
    MulOpposite.opMulEquiv.symm⟩

/-- Each fundamental group is finite. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace Space := by
  have := pathConnected
  exact (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.1

/-- Each fundamental group is abelian. -/
theorem abelianFundamentalGroup : AbelianFundamentalGroupSpace Space := by
  have := pathConnected
  exact (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.1

/-- Sign reversal represents an element of order two. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space := by
  have := pathConnected
  exact (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.1

/-- The integral first homology has an element of order two. -/
theorem not_torsionFreeHomology : ¬TorsionFreeHomologySpace Space := by
  have := pathConnected
  exact (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.2.2.1

end TopologyByExample.SignTriples

namespace TopologyByExample.FiniteCircleEarring

/-- A sequence of four-point circles with one closed point in common. -/
inductive Space
  /-- The common closed point. -/
  | hub
  /-- The other closed point of each circle. -/
  | tip (n : ℕ)
  /-- The first isolated point of each circle. -/
  | left (n : ℕ)
  /-- The second isolated point of each circle. -/
  | right (n : ℕ)
  deriving DecidableEq

open Space

instance : Countable Space := by
  let f : Space → Unit ⊕ ℕ ⊕ ℕ ⊕ ℕ
    | hub => .inl ()
    | tip n => .inr (.inl n)
    | left n => .inr (.inr (.inl n))
    | right n => .inr (.inr (.inr n))
  exact Function.Injective.countable (f := f) (by
    rintro (_ | _ | _ | _) (_ | _ | _ | _) <;> simp [f])

instance : Infinite Space := Infinite.of_injective tip (fun _ _ h ↦ tip.inj h)

instance : TopologicalSpace Space where
  IsOpen U := (∀ n, hub ∈ U ∨ tip n ∈ U → left n ∈ U ∧ right n ∈ U) ∧
    (hub ∈ U → Uᶜ.Finite)
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨fun n hn ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨hl, hr⟩ := hu.1 n (hn.imp And.left And.left)
      obtain ⟨hl', hr'⟩ := hv.1 n (hn.imp And.right And.right)
      exact ⟨⟨hl, hl'⟩, hr, hr'⟩
    rw [compl_inter]
    exact (hu.2 h.1).union (hv.2 h.2)
  isOpen_sUnion S hs := by
    constructor
    · intro n hn
      obtain ⟨U, hu, h⟩ : ∃ U ∈ S, hub ∈ U ∨ tip n ∈ U := by
        rcases hn with ⟨U, hu, h⟩ | ⟨U, hu, h⟩
        · exact ⟨U, hu, Or.inl h⟩
        exact ⟨U, hu, Or.inr h⟩
      exact ⟨⟨U, hu, (hs U hu).1 n h |>.1⟩, U, hu, (hs U hu).1 n h |>.2⟩
    rintro ⟨U, hu, h⟩
    exact ((hs U hu).2 h).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hu))

/-- The bouquet has countably infinitely many points. -/
theorem countablyInfinite : Cardinal.mk Space = Cardinal.aleph0 := Cardinal.mk_eq_aleph0 _

private def block (n : ℕ) : Set Space := {tip n, left n, right n}

private theorem open_block (n : ℕ) : IsOpen (block n) := by
  refine ⟨fun m h ↦ ?_, by simp [block]⟩
  have : m = n := by simpa [block] using h
  simp [this, block]

private theorem mem_block (x : Space) (hx : x ≠ hub) : ∃ n, x ∈ block n := by
  cases x with
  | hub => contradiction
  | tip n | left n | right n => exact ⟨n, by simp [block]⟩

private theorem compact_of_hub {K : Set Space} (h : hub ∈ K) : IsCompact K := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U hu hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov h)
  have hf : (K \ U i).Finite := ((hu i).2 hi).subset fun _ hx ↦ hx.2
  obtain ⟨s, hs⟩ := hf.isCompact.elim_finite_subcover U hu
    (show K \ U i ⊆ ⋃ j, U j from sdiff_subset.trans hcov)
  refine ⟨insert i s, fun x hx ↦ ?_⟩
  by_cases hxi : x ∈ U i
  · exact mem_biUnion (Finset.mem_insert_self _ _) hxi
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (hs ⟨hx, hxi⟩)
  exact mem_biUnion (Finset.mem_insert_of_mem hj) hxj

private theorem finite_of_compact {K : Set Space} (h : IsCompact K) (hh : hub ∉ K) :
    K.Finite := by
  have hc : K ⊆ ⋃ n, block n := fun x hx ↦
    mem_iUnion.mpr (mem_block x (fun he ↦ hh (he ▸ hx)))
  obtain ⟨s, hs⟩ := h.elim_finite_subcover block open_block hc
  exact (s.finite_toSet.biUnion fun n _ ↦ show (block n).Finite by
    unfold block
    exact toFinite _).subset hs

/-- Every set containing the centre is compact. -/
theorem compact : CompactSpace Space := ⟨compact_of_hub (mem_univ _)⟩

/-- Compact sets are finite or contain the centre, and this condition is stable
under binary intersections. -/
theorem coherent : CoherentSpace Space := by
  refine ⟨fun K L hk _ hl _ ↦ ?_⟩
  by_cases hK : hub ∈ K
  · by_cases hL : hub ∈ L
    · exact compact_of_hub ⟨hK, hL⟩
    exact ((finite_of_compact hl hL).subset inter_subset_right).isCompact
  exact ((finite_of_compact hk hK).subset inter_subset_left).isCompact

/-- Compact open sets form a basis at the centre and on the finite branches. -/
theorem compactOpenBasis : PrespectralSpace Space := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x U hx hu ↦ ?_⟩
  by_cases h : x = hub
  · exact ⟨U, ⟨hu, compact_of_hub (h ▸ hx)⟩, hx, subset_rfl⟩
  obtain ⟨n, hn⟩ := mem_block x h
  have hf : (block n).Finite := by unfold block; exact toFinite _
  exact ⟨U ∩ block n, ⟨hu.inter (open_block n), (hf.subset inter_subset_right).isCompact⟩,
    ⟨hx, hn⟩, inter_subset_left⟩

/-- Three rounds of deleting isolated points suffice. -/
theorem rank : FiniteCantorBendixsonRankSpace Space := by
  let D := cbDerivedSet (univ : Set Space)
  have h {x : Space} (hx : IsOpen ({x} : Set Space)) : x ∉ D := by
    intro hn
    obtain ⟨y, hy, _, hne⟩ := mem_closure_iff.mp hn.2 _ hx rfl
    exact hne hy
  have hl (n : ℕ) : left n ∉ D := h ⟨by simp, by simp⟩
  have hr (n : ℕ) : right n ∉ D := h ⟨by simp, by simp⟩
  have hh {x : Space} (hx : x ∈ cbDerivedSet D) : x = hub := by
    by_contra hn
    obtain ⟨n, hn⟩ := mem_block _ hn
    obtain ⟨y, hy, hyd, hne⟩ := mem_closure_iff.mp hx.2 _ (open_block n) hn
    simp only [block, mem_insert_iff, mem_singleton_iff] at hn hy
    rcases hn with rfl | rfl | rfl
    · rcases hy with rfl | rfl | rfl
      · exact hne rfl
      · exact hl _ hyd
      exact hr _ hyd
    · exact hl _ hx.1
    exact hr _ hx.1
  refine ⟨3, eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  change x ∈ cbDerivedSet (cbDerivedSet D) at hx
  obtain ⟨y, _, hy, hne⟩ := mem_closure_iff.mp hx.2 _ isOpen_univ trivial
  exact hne ((hh hy).trans (hh hx.1).symm)

open TwoTops

private abbrev G := Multiplicative (ZMod 2)

private def other : G := Multiplicative.ofAdd 1

private theorem other_ne : other ≠ 1 := fun h ↦ one_ne_zero
  (show (1 : ZMod 2) = 0 from congrArg Multiplicative.toAdd h)

private def branch (n : ℕ) : TwoTops G → Space
  | a => left n
  | b => right n
  | TwoTops.lower i => if i = 1 then hub else tip n

private def collapse (n : ℕ) : Space → TwoTops G
  | hub => lower 1
  | tip m => if m = n then lower other else lower 1
  | left m => if m = n then a else lower 1
  | right m => if m = n then b else lower 1

private theorem retract (n : ℕ) : Function.LeftInverse (collapse n) (branch n) := by
  rintro (_ | _ | i)
  · simp [branch, collapse]
  · simp [branch, collapse]
  rcases SignTriples.sign_cases i with rfl | he
  · simp [branch, collapse]
  change i = other at he
  simp [he, branch, collapse, other_ne]

private theorem continuous_branch (n : ℕ) : Continuous (branch n) := by
  apply continuous_def.mpr
  intro U hu i hi
  change (if i = 1 then hub else tip n) ∈ U at hi
  apply hu.1 n
  split at hi
  · exact Or.inl hi
  exact Or.inr hi

private theorem continuous_collapse (n : ℕ) : Continuous (collapse n) := by
  apply continuous_def.mpr
  intro U hu
  constructor
  · intro m hm
    by_cases h : m = n
    · subst m
      rcases hm with hm | hm
      · simpa [collapse] using hu 1 hm
      have hi : lower other ∈ U := by simpa [collapse] using hm
      simpa [collapse] using hu other hi
    simpa [collapse, h] using (show lower (1 : G) ∈ U by simpa [collapse, h] using hm)
  intro hh
  have hf : (block n).Finite := by unfold block; exact toFinite _
  refine hf.subset fun x hx ↦ ?_
  by_contra hn
  apply hx
  change lower 1 ∈ U at hh
  cases x with
  | hub => exact hh
  | tip m | left m | right m =>
    have hm : m ≠ n := by simpa [block] using hn
    simpa [collapse, hm] using hh

/-- The circles join all points to the centre. -/
theorem pathConnected : PathPreconnectedSpace Space := by
  have h : PathPreconnectedSpace (TwoTops G) := TwoTops.pathConnected
  have hj (n : ℕ) (x : TwoTops G) : Joined hub (branch n x) := by
    have he : branch n (lower 1) = hub := by simp [branch]
    exact he ▸ (h.joined (lower 1) x).map (continuous_branch n)
  have hh (v : Space) : Joined hub v := by
    cases v with
    | hub => exact Joined.refl _
    | tip n => simpa [branch, other_ne] using hj n (lower other)
    | left n => exact hj n a
    | right n => exact hj n b
  exact ⟨fun x y ↦ (hh x).symm.trans (hh y)⟩

/-- Every neighbourhood of the centre contains an entire branch and its
essential loop survives under the retraction to that branch. -/
theorem not_semiSimple : ¬LocalHomotopy.SemiSimple Space := by
  intro h
  obtain ⟨V, hv, hc⟩ := h hub
  obtain ⟨U, hu, ho, hh⟩ := mem_nhds_iff.mp hv
  have hf : (tip ⁻¹' Uᶜ).Finite := (ho.2 hh).preimage fun _ _ _ _ he ↦ tip.inj he
  obtain ⟨n, hn⟩ := hf.exists_notMem
  have ht : tip n ∈ U := by simpa using hn
  have hi : ∀ v, branch n v ∈ V := by
    rintro (_ | _ | i)
    · exact hu (ho.1 n (Or.inl hh)).1
    · exact hu (ho.1 n (Or.inl hh)).2
    apply hu
    simp only [branch]
    split <;> assumption
  have hs : Subsingleton (FundamentalGroup (TwoTops G) (lower 1)) := by
    apply LocalHomotopy.subsingleton_of_loops
    intro p
    apply LocalHomotopy.contract_section ⟨branch n, continuous_branch n⟩
      ⟨collapse n, continuous_collapse n⟩ (retract n) (lower 1) V _ p (fun _ ↦ hi _)
    change ∀ q : Path (branch n (lower 1)) (branch n (lower 1)),
      (∀ t, q t ∈ V) → q.Homotopic (Path.refl (branch n (lower 1)))
    rw [show branch n (lower 1) = hub by simp [branch]]
    exact hc
  have : PathPreconnectedSpace (TwoTops G) := TwoTops.pathConnected
  have : PathConnectedSpace (TwoTops G) := PathPreconnectedSpace.pathConnectedSpace
  let e := FundamentalGroup.fundamentalGroupMulEquivOfPathConnected
    (X := TwoTops G) (x₀ := a) (x₁ := lower 1)
  have : Subsingleton (FundamentalGroup (TwoTops G) a) := e.injective.subsingleton
  obtain ⟨f, hf⟩ := TwoTops.quotient (G := G)
  exact other_ne (hf.subsingleton.elim _ _)

end TopologyByExample.FiniteCircleEarring

namespace TopologyByExample.FiniteOpens

variable {X : Type*} [TopologicalSpace X]

/-- The number of open sets bounds the order of a shrinking of every finite open cover. -/
theorem finiteDimensional (h : Finite (Opens X)) : FiniteDimensionalSpace X := by
  classical
  refine ⟨Nat.card (Opens X), fun m U hu hc ↦ ?_⟩
  let u : Fin m → Opens X := fun i ↦ ⟨U i, hu i⟩
  choose f hf using fun p : range u ↦ p.property
  let V : Fin m → Set X := fun i ↦ if i ∈ range f then U i else ∅
  refine ⟨V, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · unfold V
    split
    · exact hu i
    exact isOpen_empty
  · unfold V
    split
    · exact subset_rfl
    exact empty_subset _
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x)
    let p : range u := ⟨u i, i, rfl⟩
    have he : U (f p) = U i := congrArg (fun v : Opens X ↦ v.carrier) (hf p)
    have hr : f p ∈ range f := ⟨p, rfl⟩
    exact mem_iUnion.mpr ⟨f p, by simp only [V, hr, ↓reduceIte, he, hi]⟩
  have sub : {i | x ∈ V i} ⊆ range f := by
    intro i hi
    by_contra hn
    simp only [V, mem_ofPred_eq, hn, ↓reduceIte, notMem_empty] at hi
  calc
    _ ≤ (range f).ncard := ncard_le_ncard sub
    _ ≤ Nat.card (range u) := by
      rw [← image_univ]
      exact (ncard_image_le (toFinite _)).trans (ncard_le_card _)
    _ ≤ Nat.card (Opens X) := Nat.card_le_card_of_injective Subtype.val Subtype.val_injective
    _ ≤ _ := Nat.le_succ _

/-- Points with a fixed membership pattern in the open sets form an indiscrete subspace. -/
theorem countableDimensional (h : Finite (Opens X)) : CountableDimensionalSpace X := by
  classical
  let f : X → Set (Opens X) := fun x ↦ {U | x ∈ U}
  obtain ⟨g, hg⟩ := exists_surjective_nat (Set (Opens X))
  let A : ℕ → Set X := fun n ↦ {x | f x = g n}
  refine ⟨A, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨i, hi⟩ := hg (f x)
    exact mem_iUnion.mpr ⟨i, hi.symm⟩
  have : IndiscreteTopology (A n) := by
    apply IndiscreteTopology.of_forall_inseparable
    intro x y
    apply IsInducing.subtypeVal.inseparable_iff.mp
    apply inseparable_iff_forall_isOpen.mpr
    intro U hu
    have he : f x.val = f y.val := x.property.trans y.property.symm
    exact Set.ext_iff.mp he ⟨U, hu⟩
  infer_instance

end TopologyByExample.FiniteOpens

namespace TopologyByExample.SignTriples

open Sign

private def axis (i : Fin 3) : Sheet :=
  ⟨(if i = 0 then mark true else zero, if i = 1 then mark true else zero,
    if i = 2 then mark true else zero), by fin_cases i <;> decide⟩

private def corner : Sheet := ⟨(mark true, mark true, mark true), by simp⟩

private def active (i : Fin 3) : Set Sheet :=
  {v | (i = 0 ∧ v.val.1 ≠ zero) ∨ (i = 1 ∧ v.val.2.1 ≠ zero) ∨
    (i = 2 ∧ v.val.2.2 ≠ zero)}

private theorem active_open (i : Fin 3) : IsOpen (active i) := by
  apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
  rintro x y h (⟨he, hx⟩ | ⟨he, hx⟩ | ⟨he, hx⟩)
  · exact Or.inl ⟨he, stay h.1 hx⟩
  · exact Or.inr (Or.inl ⟨he, stay h.2.1 hx⟩)
  exact Or.inr (Or.inr ⟨he, stay h.2.2 hx⟩)

private theorem axis_unique (i j : Fin 3) (h : project (axis i) ∈ project '' active j) :
    j = i := by
  obtain ⟨v, hv, he⟩ := h
  rcases project_eq_iff.mp he with he | he <;> subst v <;> fin_cases i <;>
    simpa [active, axis, opposite, flip] using hv

private theorem below_corner (i : Fin 3) : axis i ≤ corner := by
  fin_cases i
  · exact ⟨le_rfl, bottom _, bottom _⟩
  · exact ⟨bottom _, le_rfl, bottom _⟩
  exact ⟨bottom _, bottom _, le_rfl⟩

/-- The three coordinate opens force a triple intersection in every shrinking. -/
theorem not_dimAtMostOne : ¬DimAtMostOneSpace Space := by
  intro h
  have hc : (⋃ i, project '' active i) = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨v, rfl⟩ := quotient_covering.surjective x
    rcases v.property with h₁ | h₂ | h₃
    · exact mem_iUnion.mpr ⟨0, v, Or.inl ⟨rfl, h₁⟩, rfl⟩
    · exact mem_iUnion.mpr ⟨1, v, Or.inr (Or.inl ⟨rfl, h₂⟩), rfl⟩
    exact mem_iUnion.mpr ⟨2, v, Or.inr (Or.inr ⟨rfl, h₃⟩), rfl⟩
  obtain ⟨V, hv, hs, hcov, hord⟩ := h.out 3 (fun i ↦ project '' active i)
    (fun i ↦ quotient_covering.isCoveringMap.isOpenMap _ (active_open i)) hc
  have hall : {i | project corner ∈ V i} = univ := by
    apply eq_univ_of_forall
    intro i
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ (project (axis i)))
    obtain rfl := axis_unique i j (hs j hj)
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp
      ((hv _).preimage quotient_covering.continuous) (below_corner _) hj
  have hl := hord (project corner)
  rw [hall, ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin] at hl
  omega

/-- The fully supported positive triple specialises to a distinct axial pair. -/
theorem not_t1 : ¬T1Space Space := by
  intro h
  have he : project corner = project (axis 0) :=
    specializes_iff_eq.mp ((Topology.IsUpperSet.specializes_iff_le.mpr
      (below_corner 0)).map quotient_covering.continuous)
  have hi : project (axis 0) ∈ project '' active 1 :=
    ⟨corner, Or.inr (Or.inl ⟨rfl, by simp [corner]⟩), he⟩
  exact one_ne_zero (axis_unique 0 1 hi)

end TopologyByExample.SignTriples
