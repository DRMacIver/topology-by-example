/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LinedPoset.Collapse
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# A star with lines attached

Take a set `ι` of isolated points. Attach one line below all of them, and one further line below
each of them. The result is contractible, sober and one-dimensional. For uncountable `ι` it is
not weakly Lindelöf, although every nonempty set has an accumulation point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Cardinal
open ContinuousMap (HomotopicRel)

namespace TopologyByExample

/-- The outer points of the star, with no order relations between distinct points. -/
structure LinedStarLeaf (ι : Type) where
  /-- The label of the point. -/
  label : ι

/-- The discrete order. -/
instance LinedStarLeaf.instPartialOrder (ι : Type) : PartialOrder (LinedStarLeaf ι) where
  le p q := p = q
  le_refl _ := rfl
  le_trans _ _ _ := Eq.trans
  le_antisymm _ _ h _ := h

namespace LinedStar

variable {ι : Type}

theorem le_iff {p q : LinedStarLeaf ι} : p ≤ q ↔ p = q := Iff.rfl

theorem isMax (p : LinedStarLeaf ι) : IsMax p := fun _ h ↦ (le_iff.1 h).ge

/-- The central line lies below all outer points, and each other line below one of them. -/
def below : Option ι → UpperSet (LinedStarLeaf ι)
  | none => ⊥
  | some i => ⟨{p | p.label = i}, fun _ _ h hp ↦ h ▸ hp⟩

@[simp] theorem mem_below_none (p : LinedStarLeaf ι) : p ∈ below none := UpperSet.mem_bot
@[simp] theorem mem_below_some {p : LinedStarLeaf ι} {i : ι} : p ∈ below (some i) ↔ p.label = i :=
  Iff.rfl

end LinedStar

open LinedPoset LinedPoset.Space

/-- The star over `ι` with lines attached. -/
abbrev LinedStar (ι : Type) : Type := Space (LinedStar.below (ι := ι))

namespace LinedStar

variable {ι : Type}

instance wellFoundedGT : WellFoundedGT (LinedStarLeaf ι) :=
  wellFoundedGT_of_rank (fun _ ↦ 0) 0 (fun _ _ h ↦ absurd (le_iff.1 h.le) h.ne) fun _ ↦ le_rfl

private theorem Ici_eq (p : LinedStarLeaf ι) : Ici p = {p} := (isMax p).Ici_eq

private theorem principal_of_subset {p : LinedStarLeaf ι} {s : Set (LinedStarLeaf ι)}
    (h : s ⊆ {p}) : Principal s := by
  obtain h | h := subset_singleton_iff_eq.1 h
  exacts [Or.inl h, Or.inr ⟨p, h.trans (Ici_eq p).symm⟩]

instance quasiSober : QuasiSober (LinedStar ι) := LinedPoset.quasiSober

instance coherent : CoherentSpace (LinedStar ι) := by
  refine LinedPoset.coherent (fun p q ↦ ?_) (fun a p ↦ ?_) ?_
  · exact principal_of_subset (p := p) (inter_subset_left.trans (Ici_eq p).subset)
  · exact principal_of_subset (p := p) (inter_subset_left.trans (Ici_eq p).subset)
  · have hs (i : ι) : (below (some i) : Set (LinedStarLeaf ι)) ⊆ {⟨i⟩} := by
      rintro ⟨j⟩ rfl
      rfl
    rintro (_ | i) (_ | j) hab
    · exact absurd rfl hab
    · exact principal_of_subset (inter_subset_right.trans (hs j))
    · exact principal_of_subset (inter_subset_left.trans (hs i))
    · exact principal_of_subset (inter_subset_left.trans (hs i))

instance semiregular : SemiregularSpace (LinedStar ι) :=
  LinedPoset.semiregular (fun _ q h ↦ ⟨q, isMax q, le_rfl, h⟩)
    (fun _ q h ↦ ⟨q, isMax q, le_rfl, h⟩) fun q ↦ ⟨q, isMax q, le_rfl⟩

instance metaLindelof : MetaLindelofSpace (LinedStar ι) := by
  refine LinedPoset.metaLindelof (fun q ↦ ?_) fun q ↦ ?_
  · exact (countable_singleton q).mono fun p hp ↦ le_iff.1 hp
  · refine (Set.toFinite {none, some q.label}).countable.mono ?_
    rintro (_ | i) h
    · exact .inl rfl
    · exact .inr (congrArg some (mem_below_some.1 h).symm)

instance collectionwiseHausdorff : CollectionwiseHausdorffSpace (LinedStar ι) :=
  LinedPoset.collectionwiseHausdorff fun p _ h ↦ absurd (mem_below_none p) (h none)

/-- Every nonempty set has an accumulation point. -/
theorem exists_accPt {s : Set (LinedStar ι)} (hs : s.Nonempty) :
    ∃ x, AccPt x (Filter.principal s) :=
  LinedPoset.exists_accPt (fun p ↦ ⟨none, mem_below_none p⟩) hs

/-- The space has countable extent. -/
theorem countableExtent (s : Set (LinedStar ι)) (h : ¬s.Countable) :
    ∃ x, AccPt x (Filter.principal s) :=
  exists_accPt (ne_empty_iff_nonempty.1 fun h' ↦ h (by simp [h']))

instance countableDimensional : CountableDimensionalSpace (LinedStar ι) :=
  LinedPoset.countableDimensional (fun _ ↦ 0) fun _ _ h ↦ absurd (le_iff.1 h.le) h.ne

instance dimAtMostOne : DimAtMostOneSpace (LinedStar ι) := by
  classical
  refine ⟨LinedPoset.coveringDimLe ∅ (fun p ↦ .inl ⟨none, mem_below_none p⟩) fun p ↦ ?_⟩
  refine ⟨{.inl none, .inl (some p.label)}, Finset.card_le_two, ?_, fun q ↦ q.property.elim⟩
  rintro (_ | i) h
  · simp
  · simp [← mem_below_some.1 h]

instance compactOpen : CompactOpenHomeoGroup (LinedStar ι) :=
  LinedPoset.compactOpen fun p ↦ .inl (isMax p)

instance hasIsolatedPoint [Nonempty ι] : HasIsolatedPoint (LinedStar ι) :=
  ⟨⟨_, isOpen_pt (isMax ⟨Classical.arbitrary ι⟩)⟩⟩

/-- For uncountable `ι` the space is not weakly Lindelöf. -/
theorem not_weaklyLindelof [Uncountable ι] : ¬WeaklyLindelofSpace (LinedStar ι) := by
  intro h
  obtain ⟨V, hV, hc, hd⟩ := h.out (range (line below)) (by rintro _ ⟨a, rfl⟩; exact isOpen_line a)
    (eq_univ_of_forall fun x ↦ by
      rcases x with p | ⟨a, n⟩ | a | ⟨a, n⟩
      · exact ⟨_, ⟨none, rfl⟩, pt_mem_line.2 (mem_below_none p)⟩
      all_goals exact ⟨_, ⟨a, rfl⟩, by simp⟩)
  have hmem (i : ι) : line below (some i) ∈ V := by
    obtain ⟨x, rfl, v, hv, hx⟩ := hd.inter_open_nonempty _ (isOpen_top (R := below) (some i) 0)
      ⟨_, rfl⟩
    obtain ⟨a, rfl⟩ := hV hv
    rwa [top_mem_line.1 hx]
  refine not_countable_univ (α := ι) ((hc.preimage_of_injOn (f := fun i ↦ line below (some i))
    fun i _ j _ hij ↦ ?_).mono fun i _ ↦ hmem i)
  have : (sup (some i) : LinedStar ι) ∈ line below (some j) :=
    (congrArg (sup (some i) ∈ ·) hij).mp (sup_mem_line.2 rfl)
  exact Option.some.inj (sup_mem_line.1 this)

/-- The space contracts to the limit of its central line, keeping that point fixed. -/
theorem contraction : HomotopicRel (ContinuousMap.id (LinedStar ι))
    (ContinuousMap.const _ (sup none)) {sup none} := by
  let G : Option ι → LinedStar ι
    | none => sup none
    | some i => pt ⟨i⟩
  have h1 (p q : LinedStarLeaf ι) : p ≤ q → (pt q : LinedStar ι) ⤳ pt p := pt_specializes_pt.2
  have h2 : ∀ a, ∀ p ∈ below a, (pt p : LinedStar ι) ⤳ G a := by
    rintro (_ | i) ⟨j⟩ hp
    · exact pt_specializes_sup (mem_below_none _)
    · obtain rfl : j = i := hp
      exact specializes_rfl
  have s1 : HomotopicRel (desc pt G h1 h2) (collapse below) {sup none} := by
    refine homotopicRel_of_specializes _ ?_ rfl
    refine desc_specializes _ _ _ _ (fun _ ↦ specializes_rfl) ?_
    rintro (_ | i)
    exacts [specializes_rfl, pt_specializes_sup rfl]
  have s2 : HomotopicRel (desc pt G h1 h2) (ContinuousMap.const _ (sup none)) {sup none} := by
    refine homotopicRel_of_specializes _ ?_ rfl
    rintro (p | ⟨_ | i, n⟩ | ⟨_ | i⟩ | ⟨_ | i, n⟩)
    all_goals first | exact specializes_rfl | exact pt_specializes_sup (mem_below_none _)
  exact ((homotopicRel_collapse (sup none) rfl).trans s1.symm).trans s2

instance contractible : ContractibleSpace (LinedStar ι) := (contractible_hSpace_of _ contraction).1

instance hSpace : AdmitsHSpaceStructure (LinedStar ι) := (contractible_hSpace_of _ contraction).2

/-- The limit of the central line is fixed by every homeomorphism. -/
instance fixedPoint [Infinite ι] : HomeomorphismFixedPointProperty (LinedStar ι) := by
  have hpt (p : LinedStarLeaf ι) (z : LinedStar ι) : z ⤳ pt p ↔ z = pt p := by
    rw [specializes_pt, above, Ici_eq, image_singleton, mem_singleton_iff]
  have hsup : {z : LinedStar ι | z ⤳ sup none}.Infinite :=
    infinite_of_injective_forall_mem (f := fun i : ι ↦ (pt ⟨i⟩ : LinedStar ι))
      (fun i j h ↦ by simpa using h) fun i ↦ pt_specializes_sup (mem_below_none _)
  refine fixed_of_unique (sup none) fun y ↦ ⟨fun ⟨h1, h2⟩ ↦ ?_, ?_⟩
  · rcases y with p | ⟨a, n⟩ | ⟨_ | i⟩ | ⟨a, n⟩
    · exact absurd ((finite_singleton (pt p)).subset fun z hz ↦ (hpt p z).1 hz) h1
    · exact absurd (h2 (low a (n + 1)) (low_specializes_low (by omega)) (by simp))
        (infinite_low a (n + 1))
    · rfl
    · refine absurd ((Set.toFinite {pt ⟨i⟩, sup (some i)}).subset fun z hz ↦ ?_) h1
      replace hz := specializes_sup.1 hz
      rcases z with ⟨⟨j⟩⟩ | ⟨a, n⟩ | a | ⟨a, n⟩
      · obtain rfl : j = i := pt_mem_ray.1 (hz 0)
        exact .inl rfl
      · have := (low_mem_ray.1 (hz (n + 1))).2
        omega
      · obtain rfl := sup_mem_ray.1 (hz 0)
        exact .inr rfl
      · have := (top_mem_ray.1 (hz (n + 1))).2
        omega
    · exact absurd ((finite_singleton (top a n)).subset fun z hz ↦ specializes_top.1 hz) h1
  · rintro rfl
    refine ⟨hsup, fun z hz hne ↦ ?_⟩
    replace hz := specializes_sup.1 hz
    rcases z with p | ⟨a, n⟩ | a | ⟨a, n⟩
    · exact (finite_singleton (pt p)).subset fun z hz ↦ (hpt p z).1 hz
    · have := (low_mem_ray.1 (hz (n + 1))).2
      omega
    · obtain rfl := sup_mem_ray.1 (hz 0)
      exact absurd rfl hne
    · have := (top_mem_ray.1 (hz (n + 1))).2
      omega

/-- Permute the outer points, and translate the lines. -/
def permute (e : ι ≃ ι) (k : ℤ) : LinedStar ι ≃ₜ LinedStar ι :=
  relabel { toFun p := ⟨e p.label⟩
            invFun p := ⟨e.symm p.label⟩
            left_inv p := by simp
            right_inv p := by simp
            map_rel_iff' {p q} := by
              obtain ⟨i⟩ := p
              obtain ⟨j⟩ := q
              change LinedStarLeaf.mk (e i) = ⟨e j⟩ ↔ (⟨i⟩ : LinedStarLeaf ι) = ⟨j⟩
              simp }
    (Equiv.optionCongr e)
    (by rintro (_ | i) ⟨j⟩ <;> simp) fun _ ↦ k

instance finitelyManyOrbits : FinitelyManyOrbitsSpace (LinedStar ι) := by
  classical
  let c : LinedStar ι → Fin 4 × Bool
    | pt _ => (0, false)
    | low a _ => (1, a.isSome)
    | sup a => (2, a.isSome)
    | top a _ => (3, a.isSome)
  refine finitelyManyOrbits_of c ?_
  rintro (⟨⟨i⟩⟩ | ⟨_ | i, n⟩ | ⟨_ | i⟩ | ⟨_ | i, n⟩)
    (⟨⟨j⟩⟩ | ⟨_ | j, m⟩ | ⟨_ | j⟩ | ⟨_ | j, m⟩) h <;>
    first
      | (exfalso; revert h; simp [c]; done)
      | exact ⟨permute (Equiv.swap i j) (m - n), by simp [permute, relabel]⟩
      | exact ⟨permute (Equiv.swap i j) 0, by simp [permute, relabel]⟩
      | exact ⟨permute (Equiv.refl _) (m - n), by simp [permute, relabel]⟩
      | exact ⟨permute (Equiv.refl _) 0, by simp [permute, relabel]⟩

/-- The number of points is bounded by any infinite cardinal bounding `ι`. -/
theorem mk_le {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (h : #ι ≤ κ) : #(LinedStar ι) ≤ κ := by
  refine LinedPoset.mk_le hκ ((mk_le_of_injective (f := LinedStarLeaf.label) ?_).trans h) ?_
  · rintro ⟨i⟩ ⟨j⟩ rfl
    rfl
  · rw [mk_option]
    exact add_le_of_le hκ h (one_le_aleph0.trans hκ)

end LinedStar

end TopologyByExample
