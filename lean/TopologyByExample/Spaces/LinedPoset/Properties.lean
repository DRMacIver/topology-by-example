/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LinedPoset.Basic
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompactOpenBases
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.QuasiSoberCompactOpenBasis

/-!
# Properties of ordered sets with lines attached below

Conditions on the ordered set `P` and the upper sets `R a` under which the space with lines
attached is sober, coherent, semiregular, meta-Lindelöf or collectionwise Hausdorff, and under
which its homeomorphism group is a topological group.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped Filter

namespace TopologyByExample.LinedPoset

open Space

variable {A P : Type} [PartialOrder P] {R : A → UpperSet P}

/-! ### Principal neighbourhoods -/

/-- Each open neighbourhood contains the least neighbourhood of some point below. -/
instance bSpace : BSpace (Space R) := by
  refine ⟨fun U hU x hx ↦ ?_⟩
  have sat (y : Space R) (V : Set (Space R)) (hV : IsOpen V) (h : ∀ z, z ⤳ y ↔ z ∈ V) :
      IsOpen (saturation {y}) := by
    convert hV using 1
    rw [saturation_singleton_eq]
    exact Set.ext fun z ↦ specLE_iff_specializes.trans (h z)
  have mem {x y : Space R} (h : x ⤳ y) : x ∈ saturation {y} := by
    rw [saturation_singleton_eq]
    exact specLE_iff_specializes.2 h
  rcases x with p | ⟨a, n⟩ | a | ⟨a, n⟩
  · exact ⟨pt p, hx, sat _ _ (isOpen_above p) fun _ ↦ specializes_pt, mem specializes_rfl⟩
  · exact ⟨low a n, hx, sat _ _ (isOpen_ray a n) fun _ ↦ specializes_low, mem specializes_rfl⟩
  · obtain ⟨n, hn⟩ := (isOpen_iff.1 hU).2.2 a hx
    exact ⟨low a n, hn (low_mem_ray.2 ⟨rfl, le_rfl⟩),
      sat _ _ (isOpen_ray a n) fun _ ↦ specializes_low, mem (sup_specializes_low a n)⟩
  · exact ⟨top a n, hx, sat _ _ (isOpen_top a n) fun _ ↦ specializes_top, mem specializes_rfl⟩

/-- A basic open set for each point. -/
def basic : Space R → Set (Space R)
  | pt p => above R p
  | low a n => ray R a n
  | sup a => ray R a 0
  | top a n => {top a n}

theorem isTopologicalBasis_basic : IsTopologicalBasis (range (basic (R := R))) := by
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hU ↦ ?_
  · rintro _ ⟨p | ⟨a, n⟩ | a | ⟨a, n⟩, rfl⟩
    exacts [isOpen_above p, isOpen_ray a n, isOpen_ray a 0, isOpen_top a n]
  · rcases x with p | ⟨a, n⟩ | a | ⟨a, n⟩
    · exact ⟨_, ⟨pt p, rfl⟩, pt_mem_above.2 le_rfl, (isOpen_iff.1 hU).1 p hx⟩
    · exact ⟨_, ⟨low a n, rfl⟩, low_mem_ray.2 ⟨rfl, le_rfl⟩, (isOpen_iff.1 hU).2.1 a n hx⟩
    · obtain ⟨n, hn⟩ := (isOpen_iff.1 hU).2.2 a hx
      exact ⟨_, ⟨low a n, rfl⟩, sup_mem_ray.2 rfl, hn⟩
    · exact ⟨_, ⟨top a n, rfl⟩, rfl, singleton_subset_iff.2 hx⟩

theorem isCompact_basic (x : Space R) : IsCompact (basic x) := by
  rcases x with p | ⟨a, n⟩ | a | ⟨a, n⟩
  exacts [isCompact_above p, isCompact_ray a n, isCompact_ray a 0, isCompact_singleton]

instance prespectralSpace : PrespectralSpace (Space R) :=
  .of_isTopologicalBasis' isTopologicalBasis_basic isCompact_basic

/-! ### Sobriety and coherence -/

/-- The space is sober when `P` has no infinite strictly increasing sequence. -/
theorem quasiSober [WellFoundedGT P] : QuasiSober (Space R) := by
  refine ⟨fun {S} hS hcl ↦ ?_⟩
  suffices h : ∃ x ∈ S, ∃ V : Set (Space R), IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, y ∈ S → x ⤳ y by
    obtain ⟨x, hx, V, hV, hxV, h⟩ := h
    refine ⟨x, Subset.antisymm (hcl.closure_subset_iff.2 (singleton_subset_iff.2 hx)) ?_⟩
    refine fun z hz ↦ mem_closure_iff.2 fun U hU hzU ↦ ⟨x, ?_, rfl⟩
    obtain ⟨y, hyS, hyU, hyV⟩ := hS.isPreirreducible U V hU hV ⟨z, hz, hzU⟩ ⟨x, hx, hxV⟩
    exact (h y hyV hyS).mem_open hU hyU
  by_cases hp : ∃ p, pt p ∈ S
  · obtain ⟨p, hp, hmax⟩ := WellFounded.has_min (wellFounded_gt (α := P)) {p | pt p ∈ S} hp
    refine ⟨pt p, hp, above R p, isOpen_above p, pt_mem_above.2 le_rfl, ?_⟩
    rintro _ ⟨q, hq, rfl⟩ hqS
    rcases (mem_Ici.1 hq).eq_or_lt with rfl | h
    · exact specializes_rfl
    · exact absurd h (hmax q hqS)
  by_cases ht : ∃ a n, top a n ∈ S
  · obtain ⟨a, n, h⟩ := ht
    exact ⟨_, h, {top a n}, isOpen_top a n, rfl, by rintro _ rfl _; exact specializes_rfl⟩
  push Not at hp ht
  by_cases hs : ∃ a, sup a ∈ S
  · obtain ⟨a, h⟩ := hs
    refine ⟨_, h, ray R a 0, isOpen_ray a 0, sup_mem_ray.2 rfl, ?_⟩
    rintro (p | ⟨b, m⟩ | b | ⟨b, m⟩) hy hyS
    · exact absurd hyS (hp p)
    · obtain ⟨rfl, -⟩ := low_mem_ray.1 hy
      exact sup_specializes_low b m
    · obtain rfl := sup_mem_ray.1 hy
      exact specializes_rfl
    · exact absurd hyS (ht b m)
  push Not at hs
  obtain ⟨p | ⟨a, n⟩ | a | ⟨a, n⟩, hx⟩ := hS.nonempty
  · exact absurd hx (hp p)
  · obtain ⟨m, hm⟩ := (isOpen_iff.1 hcl.isOpen_compl).2.2 a (hs a)
    have hb (k : ℤ) (hk : low a k ∈ S) : k ≤ m := by
      by_contra! h
      exact hm (low_mem_ray.2 ⟨rfl, h.le⟩) hk
    obtain ⟨k, hk, hmax⟩ := Int.exists_greatest_of_bdd (P := fun k ↦ low a k ∈ S) ⟨m, hb⟩ ⟨n, hx⟩
    refine ⟨_, hk, ray R a k, isOpen_ray a k, low_mem_ray.2 ⟨rfl, le_rfl⟩, ?_⟩
    rintro (p | ⟨b, l⟩ | b | ⟨b, l⟩) hy hyS
    · exact absurd hyS (hp p)
    · obtain ⟨rfl, h⟩ := low_mem_ray.1 hy
      rw [le_antisymm h (hmax l hyS)]
    · exact absurd hyS (hs b)
    · exact absurd hyS (ht b l)
  · exact absurd hx (hs a)
  · exact absurd hx (ht a n)

/-- A set which is empty or has a least element and is closed upwards. -/
def Principal (s : Set P) : Prop := s = ∅ ∨ ∃ r, s = Ici r

private theorem isCompact_image {s : Set P} (h : Principal s) :
    IsCompact (pt '' s : Set (Space R)) := by
  obtain rfl | ⟨r, rfl⟩ := h
  · simp
  · exact isCompact_above r

/-- The space is coherent when the basic upper sets of `P` meet in principal sets. -/
theorem coherent [WellFoundedGT P] (h1 : ∀ p q : P, Principal (Ici p ∩ Ici q))
    (h2 : ∀ a p, Principal (Ici p ∩ (R a : Set P)))
    (h3 : ∀ a b, a ≠ b → Principal ((R a : Set P) ∩ R b)) : CoherentSpace (Space R) := by
  have := quasiSober (R := R)
  have := SatF.wellFilteredSpace_of_quasiSober (X := Space R)
  have pp (p q : P) : IsCompact (above R p ∩ above R q) := by
    rw [above, above, ← image_inter fun _ _ h ↦ Space.pt.inj h]
    exact isCompact_image (h1 p q)
  have pr (p : P) (a : A) (n : ℤ) : IsCompact (above R p ∩ ray R a n) := by
    convert isCompact_image (R := R) (h2 a p) using 1
    ext (q | ⟨b, m⟩ | b | ⟨b, m⟩) <;> simp
  have rr (a : A) (m : ℤ) (b : A) (n : ℤ) : IsCompact (ray R a m ∩ ray R b n) := by
    by_cases hab : a = b
    · subst hab
      rcases le_total m n with h | h
      · rw [inter_eq_right.2 (ray_anti h)]
        exact isCompact_ray a n
      · rw [inter_eq_left.2 (ray_anti h)]
        exact isCompact_ray a m
    · convert isCompact_image (R := R) (h3 a b hab) using 1
      ext (q | ⟨c, k⟩ | c | ⟨c, k⟩) <;> simp <;> grind
  have tt (a : A) (n : ℤ) (s : Set (Space R)) : IsCompact ({top a n} ∩ s) :=
    ((finite_singleton _).subset inter_subset_left).isCompact
  have : QuasiSeparatedSpace (Space R) := by
    refine .of_isTopologicalBasis isTopologicalBasis_basic ?_
    rintro (p | ⟨a, m⟩ | a | ⟨a, m⟩) (q | ⟨b, n⟩ | b | ⟨b, n⟩) <;>
      first
        | exact pp _ _ | exact pr _ _ _ | exact rr _ _ _ _ | exact tt _ _ _
        | (rw [inter_comm]; first | exact pr _ _ _ | exact tt _ _ _)
  exact .of_prespectral

/-! ### Isolated points -/

/-- Maximal elements of `P` are isolated. -/
theorem isOpen_pt {p : P} (h : IsMax p) : IsOpen ({pt p} : Set (Space R)) := by
  convert isOpen_above (R := R) p
  rw [above, show Ici p = {p} from h.Ici_eq, image_singleton]

private theorem mem_closure_of_isOpen {x : Space R} {s : Set (Space R)} (h : IsOpen {x})
    (hx : x ∈ closure s) : x ∈ s := by
  obtain ⟨y, rfl, hy⟩ := mem_closure_iff.1 hx _ h rfl
  exact hy

/-- The space is semiregular when points of `P` are separated by the maximal elements above
them. -/
theorem semiregular (h1 : ∀ p q : P, ¬p ≤ q → ∃ m, IsMax m ∧ q ≤ m ∧ ¬p ≤ m)
    (h2 : ∀ a, ∀ q ∉ R a, ∃ m, IsMax m ∧ q ≤ m ∧ m ∉ R a) (h3 : ∀ q : P, ∃ m, IsMax m ∧ q ≤ m) :
    SemiregularSpace (Space R) := by
  have key (V : Set (Space R)) (hV : IsOpen V)
      (h : ∀ x ∉ V, ∀ U, IsOpen U → x ∈ U → ∃ y ∈ U, IsOpen {y} ∧ y ∉ V) :
      interior (closure V) = V := by
    refine Subset.antisymm (fun x hx ↦ ?_) (interior_maximal subset_closure hV)
    by_contra hxV
    obtain ⟨y, hyU, hy, hyV⟩ := h x hxV _ isOpen_interior hx
    exact hyV (mem_closure_of_isOpen hy (interior_subset hyU))
  have line {V U : Set (Space R)} (hU : IsOpen U) (b : A)
      (hx : (∃ m, low b m ∈ U) ∨ sup b ∈ U) (h : ∀ m, ∃ k ≥ m, top b k ∉ V) :
      ∃ y ∈ U, IsOpen {y} ∧ y ∉ V := by
    obtain ⟨m, hm⟩ : ∃ m, ray R b m ⊆ U :=
      hx.elim (fun ⟨m, h⟩ ↦ ⟨m, (isOpen_iff.1 hU).2.1 b m h⟩) ((isOpen_iff.1 hU).2.2 b)
    obtain ⟨k, hk, hkV⟩ := h m
    exact ⟨_, hm (top_mem_ray.2 ⟨rfl, hk⟩), isOpen_top b k, hkV⟩
  have order {V U : Set (Space R)} (hU : IsOpen U) (q : P) (hx : pt q ∈ U)
      (h : ∃ m, IsMax m ∧ q ≤ m ∧ pt m ∉ V) : ∃ y ∈ U, IsOpen {y} ∧ y ∉ V := by
    obtain ⟨m, hm, hqm, hmV⟩ := h
    exact ⟨_, (isOpen_iff.1 hU).1 q hx (pt_mem_above.2 hqm), isOpen_pt hm, hmV⟩
  refine isTopologicalBasis_basic.of_isOpen_of_subset (fun s hs ↦ hs ▸ isOpen_interior) ?_ |> .mk
  have hray (a : A) (n : ℤ) : interior (closure (ray R a n)) = ray R a n := by
    refine key _ (isOpen_ray a n) ?_
    rintro (p | ⟨b, m⟩ | b | ⟨b, m⟩) hx U hU hxU
    · exact order hU p hxU (h2 a p hx)
    · have hx' : ∀ k, ray R b k ⊆ U → ∃ y ∈ U, IsOpen {y} ∧ y ∉ ray R a n := fun k hk ↦ by
        exact ⟨top b m, (isOpen_iff.1 hU).2.1 b m hxU (top_mem_ray.2 ⟨rfl, le_rfl⟩),
          isOpen_top b m, hx⟩
      exact hx' m ((isOpen_iff.1 hU).2.1 b m hxU)
    · exact line hU b (.inr hxU) fun m ↦ ⟨m, le_rfl, fun h ↦ hx (top_mem_ray.1 h).1⟩
    · exact ⟨_, hxU, isOpen_top b m, hx⟩
  rintro _ ⟨p | ⟨a, n⟩ | a | ⟨a, n⟩, rfl⟩
  · refine key _ (isOpen_above p) ?_
    rintro (q | ⟨b, m⟩ | b | ⟨b, m⟩) hx U hU hxU
    · obtain ⟨m, hm, hqm, h⟩ := h1 p q (mt pt_mem_above.2 hx)
      exact order hU q hxU ⟨m, hm, hqm, mt pt_mem_above.1 h⟩
    · exact line hU b (.inl ⟨m, hxU⟩) fun m ↦ ⟨m, le_rfl, top_notMem_above⟩
    · exact line hU b (.inr hxU) fun m ↦ ⟨m, le_rfl, top_notMem_above⟩
    · exact ⟨_, hxU, isOpen_top b m, hx⟩
  · exact hray a n
  · exact hray a 0
  · refine key _ (isOpen_top a n) ?_
    have other (b : A) (m : ℤ) : ∃ k ≥ m, (top b k : Space R) ∉ ({top a n} : Set (Space R)) :=
      ⟨max m (n + 1), le_max_left _ _, fun h ↦ by
        have := (Space.top.inj (mem_singleton_iff.1 h)).2
        omega⟩
    rintro (q | ⟨b, m⟩ | b | ⟨b, m⟩) hx U hU hxU
    · obtain ⟨m, hm, hqm⟩ := h3 q
      exact order hU q hxU ⟨m, hm, hqm, fun h ↦ nomatch mem_singleton_iff.1 h⟩
    · exact line hU b (.inl ⟨m, hxU⟩) (other b)
    · exact line hU b (.inr hxU) (other b)
    · exact ⟨_, hxU, isOpen_top b m, hx⟩

/-! ### Covers and closed discrete sets -/

/-- The space is meta-Lindelöf when each element of `P` has countably many elements below it and
lies above countably many lines. -/
theorem metaLindelof (h1 : ∀ q : P, (Iic q).Countable) (h2 : ∀ q : P, {a | q ∈ R a}.Countable) :
    MetaLindelofSpace (Space R) := by
  refine ⟨fun U hU hc ↦ ⟨fun _ ↦ {v | (v ∈ range (above R) ∨
    v ∈ range fun x : A × ℤ ↦ ray R x.1 x.2) ∧ ∃ u ∈ U, v ⊆ u}, fun _ ↦ ⟨?_, ?_, fun v hv ↦ hv.2⟩,
    fun x ↦ ?_⟩⟩
  · rintro _ ⟨⟨p, rfl⟩ | ⟨a, rfl⟩, -⟩
    exacts [isOpen_above p, isOpen_ray _ _]
  · refine eq_univ_of_forall fun x ↦ ?_
    have hx (x : Space R) : ∃ u ∈ U, x ∈ u := mem_sUnion.1 (hc ▸ mem_univ x)
    rcases x with p | ⟨a, n⟩ | a | ⟨a, n⟩
    · obtain ⟨u, hu, h⟩ := hx (pt p)
      exact ⟨_, ⟨.inl ⟨p, rfl⟩, u, hu, (isOpen_iff.1 (hU u hu)).1 p h⟩, pt_mem_above.2 le_rfl⟩
    · obtain ⟨u, hu, h⟩ := hx (low a n)
      exact ⟨_, ⟨.inr ⟨(a, n), rfl⟩, u, hu, (isOpen_iff.1 (hU u hu)).2.1 a n h⟩,
        low_mem_ray.2 ⟨rfl, le_rfl⟩⟩
    · obtain ⟨u, hu, h⟩ := hx (sup a)
      obtain ⟨n, hn⟩ := (isOpen_iff.1 (hU u hu)).2.2 a h
      exact ⟨_, ⟨.inr ⟨(a, n), rfl⟩, u, hu, hn⟩, sup_mem_ray.2 rfl⟩
    · obtain ⟨u, hu, h⟩ := hx (low a n)
      exact ⟨_, ⟨.inr ⟨(a, n), rfl⟩, u, hu, (isOpen_iff.1 (hU u hu)).2.1 a n h⟩,
        top_mem_ray.2 ⟨rfl, le_rfl⟩⟩
  · have hline (b : A) : (range fun n : ℤ ↦ ray R b n).Countable := countable_range _
    rcases x with q | ⟨b, m⟩ | b | ⟨b, m⟩
    · refine (((h1 q).image (above R)).union ((h2 q).biUnion fun b _ ↦ hline b)).mono ?_
      rintro _ ⟨⟨⟨p, rfl⟩ | ⟨⟨a, n⟩, rfl⟩, -⟩, hx⟩
      · exact .inl ⟨p, pt_mem_above.1 hx, rfl⟩
      · exact .inr (mem_iUnion₂.2 ⟨a, pt_mem_ray.1 hx, n, rfl⟩)
    all_goals
      refine (hline b).mono ?_
      rintro _ ⟨⟨⟨p, rfl⟩ | ⟨⟨a, n⟩, rfl⟩, -⟩, hx⟩
      · simp at hx
      · simp only [low_mem_ray, sup_mem_ray, top_mem_ray] at hx
        obtain ⟨rfl, -⟩ := hx
        exact ⟨n, rfl⟩

/-- A closed discrete set contains only elements of `P` which lie above no line. -/
theorem exists_pt_of_isClosed {D : Set (Space R)} (hc : IsClosed D) (hd : IsDiscrete D)
    {x : Space R} (hx : x ∈ D) : ∃ p, x = pt p ∧ ∀ a, p ∉ R a := by
  have key {y : Space R} (h : x ⤳ y) : x = y := by
    have hy : y ∈ D := h.mem_closed hc hx
    have := hd.to_subtype
    exact congrArg Subtype.val ((subtype_specializes_iff (x := ⟨x, hx⟩) (y := ⟨y, hy⟩)).2 h).eq
  rcases x with p | ⟨a, n⟩ | a | ⟨a, n⟩
  · exact ⟨p, rfl, fun a h ↦ by simpa using key (pt_specializes_sup h)⟩
  · have := key (low_specializes_low (R := R) (a := a) (show n - 1 ≤ n by omega))
    simp only [Space.low.injEq, true_and] at this
    omega
  · simpa using key (sup_specializes_low a 0)
  · simpa using key (top_specializes_low a n)

/-- The space is collectionwise Hausdorff when distinct elements of `P` lying above no line have
no common upper bound. -/
theorem collectionwiseHausdorff
    (h : ∀ p q : P, (∀ a, p ∉ R a) → (∀ a, q ∉ R a) → p ≠ q → Disjoint (Ici p) (Ici q)) :
    CollectionwiseHausdorffSpace (Space R) := by
  refine ⟨fun D hc hd ↦ ?_⟩
  choose p hp hpR using fun x : D ↦ exists_pt_of_isClosed hc hd x.property
  refine ⟨fun x ↦ above R (p x), fun x ↦ isOpen_above _, fun x ↦ ?_, fun x y hxy ↦ ?_⟩
  · rw [hp x]
    exact pt_mem_above.2 le_rfl
  · refine (disjoint_image_iff fun _ _ h ↦ Space.pt.inj h).2 (h _ _ (hpR x) (hpR y) fun h ↦ hxy ?_)
    exact Subtype.ext ((hp x).trans ((congrArg pt h).trans (hp y).symm))

/-- If each element of `P` lies above a line, every nonempty set has an accumulation point. -/
theorem exists_accPt (h : ∀ p, ∃ a, p ∈ R a) {s : Set (Space R)} (hs : s.Nonempty) :
    ∃ x, AccPt x (𝓟 s) := by
  obtain ⟨y, hy⟩ := hs
  suffices ∃ x, x ≠ y ∧ y ⤳ x by
    obtain ⟨x, hne, hx⟩ := this
    exact ⟨x, accPt_iff_nhds.2 fun U hU ↦ ⟨y, ⟨mem_of_mem_nhds (hx hU), hy⟩, hne.symm⟩⟩
  rcases y with p | ⟨a, n⟩ | a | ⟨a, n⟩
  · obtain ⟨a, ha⟩ := h p
    exact ⟨sup a, by simp, pt_specializes_sup ha⟩
  · exact ⟨low a (n - 1), by simp, low_specializes_low (by omega)⟩
  · exact ⟨low a 0, by simp, sup_specializes_low a 0⟩
  · exact ⟨low a n, by simp, top_specializes_low a n⟩

/-! ### Dimension -/

/-- A strictly increasing function from `P` to the natural numbers makes the space
countable-dimensional. -/
theorem countableDimensional (r : P → ℕ) (h : StrictMono r) :
    CountableDimensionalSpace (Space R) := by
  let c : Space R → (ℕ ⊕ ℤ) ⊕ (Unit ⊕ ℤ)
    | pt p => .inl (.inl (r p))
    | low _ n => .inl (.inr n)
    | sup _ => .inr (.inl ())
    | top _ n => .inr (.inr n)
  refine .of_discrete_pieces c fun x ↦ ⟨basic x, ?_, ?_, ?_⟩
  · exact isTopologicalBasis_basic.isOpen ⟨x, rfl⟩
  · rcases x with p | ⟨a, n⟩ | a | ⟨a, n⟩ <;> simp [basic]
  · rcases x with p | ⟨a, n⟩ | a | ⟨a, n⟩
    · rintro _ ⟨q, hq, rfl⟩ hc
      rcases (mem_Ici.1 hq).eq_or_lt with rfl | hlt
      · rfl
      · exact absurd (h hlt) (by simp only [c, Sum.inl.injEq] at hc; omega)
    all_goals rintro (q | ⟨b, m⟩ | b | ⟨b, m⟩) hy hc <;> simp_all [basic, c]

/-- The whole line with the given index, with everything above it. -/
def line (R : A → UpperSet P) (a : A) : Set (Space R) := ⋃ n, ray R a n

theorem isOpen_line (a : A) : IsOpen (line R a) := isOpen_iUnion fun n ↦ isOpen_ray a n

@[simp] theorem pt_mem_line {a p} : (pt p : Space R) ∈ line R a ↔ p ∈ R a := by simp [line]
@[simp] theorem low_mem_line {a b n} : (low b n : Space R) ∈ line R a ↔ b = a := by
  simp only [line, mem_iUnion, low_mem_ray]
  exact ⟨fun ⟨_, h⟩ ↦ h.1, fun h ↦ ⟨n, h, le_rfl⟩⟩
@[simp] theorem sup_mem_line {a b} : (sup b : Space R) ∈ line R a ↔ b = a := by simp [line]
@[simp] theorem top_mem_line {a b n} : (top b n : Space R) ∈ line R a ↔ b = a := by
  simp only [line, mem_iUnion, top_mem_ray]
  exact ⟨fun ⟨_, h⟩ ↦ h.1, fun h ↦ ⟨n, h, le_rfl⟩⟩

/-- Some member of a finite open cover contains a whole line. -/
theorem exists_line_subset (a : A) {ι : Type*} [Finite ι] {U : ι → Set (Space R)}
    (hU : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) : ∃ i, line R a ⊆ U i := by
  have h (n : ℕ) : ∃ i, (low a (-n) : Space R) ∈ U i := mem_iUnion.1 (hc ▸ mem_univ _)
  choose c hcU using h
  obtain ⟨i, hi⟩ := Finite.exists_infinite_fiber c
  have hi : (c ⁻¹' {i}).Infinite := infinite_coe_iff.1 hi
  refine ⟨i, iUnion_subset fun n ↦ ?_⟩
  obtain ⟨m, hm, hlt⟩ := hi.exists_gt n.natAbs
  obtain rfl : c m = i := hm
  exact (ray_anti (by omega)).trans ((isOpen_iff.1 (hU _)).2.1 a _ (hcU m))

/-- The lines, together with the least neighbourhoods of a set `Q` of elements of `P`, bound the
covering dimension. -/
theorem coveringDimLe {n : ℕ} (Q : Set P) (hQ : ∀ p, (∃ a, p ∈ R a) ∨ ∃ q ∈ Q, q ≤ p)
    (h : ∀ p, ∃ s : Finset (A ⊕ Q), s.card ≤ n + 1 ∧ (∀ a, p ∈ R a → .inl a ∈ s) ∧
      ∀ q : Q, q.val ≤ p → .inr q ∈ s) : CoveringDimLe (Space R) n := by
  refine .of_family (ι := A ⊕ Q) (Sum.elim (line R) fun q ↦ above R q.val) ?_ ?_ ?_ ?_
  · rintro (a | q)
    exacts [isOpen_line a, isOpen_above _]
  · refine eq_univ_of_forall fun x ↦ ?_
    rcases x with p | ⟨a, n⟩ | a | ⟨a, n⟩
    · obtain ⟨a, ha⟩ | ⟨q, hq, hqp⟩ := hQ p
      · exact mem_iUnion.2 ⟨.inl a, pt_mem_line.2 ha⟩
      · exact mem_iUnion.2 ⟨.inr ⟨q, hq⟩, pt_mem_above.2 hqp⟩
    all_goals exact mem_iUnion.2 ⟨.inl a, by simp⟩
  · rintro (a | q) m U hU hc
    · exact exists_line_subset a hU hc
    · obtain ⟨j, hj⟩ := mem_iUnion.1 (hc ▸ mem_univ (pt q.val) : pt q.val ∈ ⋃ j, U j)
      exact ⟨j, (isOpen_iff.1 (hU j)).1 _ hj⟩
  · rintro (p | ⟨b, m⟩ | b | ⟨b, m⟩)
    · obtain ⟨s, hs, h1, h2⟩ := h p
      exact ⟨s, hs, by rintro (a | q) hx <;> simp_all⟩
    all_goals
      refine ⟨{.inl b}, by simp, ?_⟩
      rintro (a | q) hx <;> simp_all

/-! ### Homeomorphisms -/

/-- If each element of `P` which is not maximal is the greatest element below some finite set of
maximal elements, the compact-open topology makes the homeomorphisms a topological group. -/
theorem compactOpen (h : ∀ p : P, IsMax p ∨ ∃ F : Set P, F.Finite ∧ F.Nonempty ∧
    (∀ m ∈ F, IsMax m ∧ p < m) ∧ (∀ q, (∀ m ∈ F, q ≤ m) → q ∉ F → q ≤ p) ∧
    ∀ a, (∀ m ∈ F, m ∈ R a) → p ∈ R a) : CompactOpenHomeoGroup (Space R) := by
  have key (y : Space R) (hy : (∀ z, z ⤳ y ↔ z = y) ∨ ∃ F : Set (Space R), F.Finite ∧
      (∀ t ∈ F, IsOpen {t}) ∧ y ∉ F ∧ (∀ t ∈ F, t ⤳ y) ∧
      ∀ z ∉ F, (∀ t ∈ F, t ⤳ z) → y ⤳ z) (ho : IsOpen {z | z ⤳ y}) :
      ∃ F : Set (Space R), F.Finite ∧ (∀ t ∈ F, IsOpen {t}) ∧
        ∀ f : Space R ≃ₜ Space R, (∀ t ∈ F, f t = t) → ∀ z, z ⤳ y → f z ⤳ y := by
    obtain hy | ⟨F, hF, hFo, hyF, hFy, hg⟩ := hy
    · refine ⟨{y}, finite_singleton y, ?_, fun f hf z hz ↦ ?_⟩
      · rintro _ rfl
        simpa only [hy, ofPred_eq_eq_singleton] using ho
      · rw [(hy z).1 hz, hf y rfl]
    · have fix (f : Space R ≃ₜ Space R) (hf : ∀ t ∈ F, f t = t) : y ⤳ f y := by
        refine hg _ (fun h ↦ hyF ?_) fun t ht ↦ ?_
        · have := f.injective (hf _ h)
          rwa [this] at h
        · simpa [hf t ht] using (hFy t ht).map f.continuous
      refine ⟨F, hF, hFo, fun f hf z hz ↦ (hz.map f.continuous).trans ?_⟩
      have := (fix f.symm fun t ht ↦ by simp [f.symm_apply_eq, hf t ht]).map f.continuous
      simpa using this
  refine .of_isolated fun x U hU hx ↦ ?_
  have low_key (a : A) (n : ℤ) : ∃ F : Set (Space R), F.Finite ∧ (∀ t ∈ F, IsOpen {t}) ∧
      ∀ f : Space R ≃ₜ Space R, (∀ t ∈ F, f t = t) → ∀ z ∈ ray R a n, f z ∈ ray R a n := by
    simp only [← specializes_low]
    refine key (low a n) (.inr ⟨{top a n}, finite_singleton _, ?_, by simp, ?_, ?_⟩) ?_
    · rintro _ rfl
      exact isOpen_top a n
    · rintro _ rfl
      exact top_specializes_low a n
    · intro z hz ht
      replace ht := ht _ rfl
      rcases z with p | ⟨b, m⟩ | b | ⟨b, m⟩
      · simp [specializes_pt] at ht
      · obtain ⟨rfl, h⟩ := top_mem_ray.1 (specializes_low.1 ht)
        exact low_specializes_low h
      · have := (top_mem_ray.1 (specializes_sup.1 ht (n + 1))).2
        omega
      · exact absurd (specializes_top.1 ht).symm hz
    · rw [show {z | z ⤳ low a n} = ray R a n from Set.ext fun _ ↦ specializes_low]
      exact isOpen_ray a n
  rcases x with p | ⟨a, n⟩ | a | ⟨a, n⟩
  · refine ⟨above R p, isOpen_above p, pt_mem_above.2 le_rfl, (isOpen_iff.1 hU).1 p hx, ?_⟩
    simp only [← specializes_pt]
    refine key (pt p) ((h p).imp (fun h z ↦ ?_) ?_) ?_
    · rw [specializes_pt, above, h.Ici_eq, image_singleton, mem_singleton_iff]
    · rintro ⟨F, hF, ⟨m₀, hm₀⟩, hFm, hq, hR⟩
      refine ⟨pt '' F, hF.image _, ?_, ?_, ?_, ?_⟩
      · rintro _ ⟨m, hm, rfl⟩
        exact isOpen_pt (hFm m hm).1
      · rintro ⟨m, hm, he⟩
        obtain rfl := Space.pt.inj he
        exact lt_irrefl _ (hFm m hm).2
      · rintro _ ⟨m, hm, rfl⟩
        exact pt_specializes_pt.2 (hFm m hm).2.le
      · intro z hz ht
        rcases z with q | ⟨b, n⟩ | b | ⟨b, n⟩
        · exact pt_specializes_pt.2 (hq q (fun m hm ↦ pt_specializes_pt.1 (ht _ ⟨m, hm, rfl⟩))
            fun h ↦ hz ⟨q, h, rfl⟩)
        · exact pt_specializes_low (hR b fun m hm ↦
            pt_mem_ray.1 (specializes_low.1 (ht _ ⟨m, hm, rfl⟩))) n
        · exact pt_specializes_sup (hR b fun m hm ↦
            pt_mem_ray.1 (specializes_sup.1 (ht _ ⟨m, hm, rfl⟩) 0))
        · simpa using specializes_top.1 (ht _ ⟨m₀, hm₀, rfl⟩)
    · rw [show {z | z ⤳ pt p} = above R p from Set.ext fun _ ↦ specializes_pt]
      exact isOpen_above p
  · exact ⟨ray R a n, isOpen_ray a n, low_mem_ray.2 ⟨rfl, le_rfl⟩, (isOpen_iff.1 hU).2.1 a n hx,
      low_key a n⟩
  · obtain ⟨n, hn⟩ := (isOpen_iff.1 hU).2.2 a hx
    exact ⟨ray R a n, isOpen_ray a n, sup_mem_ray.2 rfl, hn, low_key a n⟩
  · exact ⟨{top a n}, isOpen_top a n, rfl, singleton_subset_iff.2 hx, {top a n},
      finite_singleton _, by rintro _ rfl; exact isOpen_top a n,
      by rintro f hf _ rfl; exact hf _ rfl⟩

/-- A relabelling of `P` and of the lines, together with a translation of each line. -/
def relabel (σ : P ≃o P) (τ : A ≃ A) (h : ∀ a p, σ p ∈ R (τ a) ↔ p ∈ R a) (k : A → ℤ) :
    Space R ≃ₜ Space R := by
  let f (σ : P ≃o P) (τ : A ≃ A) (k : A → ℤ) : Space R → Space R
    | pt p => pt (σ p)
    | low a n => low (τ a) (n + k a)
    | sup a => sup (τ a)
    | top a n => top (τ a) (n + k a)
  have hf (σ : P ≃o P) (τ : A ≃ A) (h : ∀ a p, σ p ∈ R (τ a) ↔ p ∈ R a) (k : A → ℤ) :
      Continuous (f σ τ k) := by
    have hr (a : A) (n : ℤ) : ∀ x ∈ ray R a n, f σ τ k x ∈ ray R (τ a) (n + k a) := by
      rintro (p | ⟨b, m⟩ | b | ⟨b, m⟩) hx
      · exact (h a p).2 hx
      · obtain ⟨rfl, hx⟩ := low_mem_ray.1 hx
        exact low_mem_ray.2 ⟨rfl, by omega⟩
      · obtain rfl := sup_mem_ray.1 hx
        exact sup_mem_ray.2 rfl
      · obtain ⟨rfl, hx⟩ := top_mem_ray.1 hx
        exact top_mem_ray.2 ⟨rfl, by omega⟩
    refine continuous_of (fun p q hpq ↦ pt_specializes_pt.2 (σ.monotone hpq))
      (fun a n x hx ↦ specializes_low.2 (hr a n x hx)) fun a U hU ha ↦ ?_
    obtain ⟨n, hn⟩ := (isOpen_iff.1 hU).2.2 (τ a) ha
    exact ⟨n - k a, hn (low_mem_ray.2 ⟨rfl, by omega⟩)⟩
  exact {
    toFun := f σ τ k
    invFun := f σ.symm τ.symm fun a ↦ -k (τ.symm a)
    left_inv := by rintro (p | ⟨b, m⟩ | b | ⟨b, m⟩) <;> simp [f]
    right_inv := by rintro (p | ⟨b, m⟩ | b | ⟨b, m⟩) <;> simp [f]
    continuous_toFun := hf σ τ h k
    continuous_invFun := hf σ.symm τ.symm
      (fun a p ↦ by rw [← h (τ.symm a) (σ.symm p)]; simp) _ }

/-- A point which is the only one with infinitely many points above it, but none of whose proper
successors has this property, is fixed by every homeomorphism. -/
theorem fixed_of_unique {X : Type*} [TopologicalSpace X] (x : X)
    (h : ∀ y : X, ({z | z ⤳ y}.Infinite ∧ ∀ z, z ⤳ y → z ≠ y → {w | w ⤳ z}.Finite) ↔ y = x) :
    HomeomorphismFixedPointProperty X := by
  refine ⟨fun f ↦ ⟨x, (h (f x)).1 ?_⟩⟩
  have hs (y : X) : {z | z ⤳ f y} = f '' {z | z ⤳ y} := by
    ext z
    refine ⟨fun hz ↦ ⟨f.symm z, ?_, by simp⟩, ?_⟩
    · simpa using hz.map f.symm.continuous
    · rintro ⟨w, hw, rfl⟩
      exact Specializes.map hw f.continuous
  obtain ⟨h1, h2⟩ := (h x).2 rfl
  refine ⟨hs x ▸ h1.image f.injective.injOn, fun z hz hne ↦ ?_⟩
  obtain ⟨w, hw, rfl⟩ : z ∈ f '' {z | z ⤳ x} := hs x ▸ hz
  exact hs w ▸ (h2 w hw fun h ↦ hne (h ▸ rfl)).image f

/-- A classification into finitely many classes, any two points of a class being exchanged by a
homeomorphism, bounds the number of orbits. -/
theorem finitelyManyOrbits_of {X ι : Type*} [TopologicalSpace X] [Finite ι] (c : X → ι)
    (h : ∀ x y, c x = c y → ∃ f : X ≃ₜ X, f x = y) : FinitelyManyOrbitsSpace X := by
  refine ⟨Finite.of_injective (fun q : Quotient (homeoOrbitSetoid X) ↦ c q.out) fun p q hpq ↦ ?_⟩
  rw [← Quotient.out_eq p, ← Quotient.out_eq q]
  exact Quotient.sound (h _ _ hpq)

end TopologyByExample.LinedPoset
