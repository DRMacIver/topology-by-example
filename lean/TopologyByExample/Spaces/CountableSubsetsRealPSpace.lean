/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PSpaces

/-!
# A countably compact P-space that is not weakly locally compact

The points are the countable subsets of `ℝ` together with one extra point `p`. A set `U` is open
when its countable-set part is closed under taking subsets and, if `p ∈ U`, all but countably many
singletons `{r}` lie in `U`. Both conditions survive countable intersections, so this is a
P-space.

It is countably compact: if a countable open cover `U₀, U₁, …` had no finite subcover, pick for
each `n` a countable set `Sₙ` missed by `U₀, …, Uₙ` (beyond the member containing `p`). The union
`S` of the `Sₙ` is a point, lying in some `Uₘ`, and then `Sₙ ∈ Uₘ` for every `n ≥ m` since `Uₘ` is
closed under subsets, a contradiction.

The point `p` has no compact neighbourhood. Let `K` be compact and contain an open `U ∋ p`, which
contains `{r}` for all `r` outside a countable set `C`. Covering `K` by the open set of `p`, `∅`
and all singletons, together with the down-sets of points, shows that every point of `K` with
two or more elements lies inside a countable set `A`. Choose a countably infinite `D` disjoint
from `C ∪ A`. Then `K` is covered by the open set of `p`, `∅` and the singletons outside `D`,
together with the down-set of `A` and the down-sets of the singletons `{r}`, `r ∈ D`; each of the
latter is needed to cover `{r} ∈ K`, so there is no finite subcover.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableSubsetsRealPSpace

/-- The countable subsets of `ℝ`. -/
abbrev CSet := {S : Set ℝ // S.Countable}

/-- The singleton `{r}` as a countable set. -/
def sing (r : ℝ) : CSet := ⟨{r}, countable_singleton r⟩

/-- The carrier: countable subsets of `ℝ` and an extra point `p`. -/
inductive Pt : Type
  /-- The extra point. -/
  | p : Pt
  /-- A countable subset of `ℝ`. -/
  | pt : CSet → Pt

/-- The open sets: down-closed on countable sets, and cocountable on singletons if they
contain `p`. -/
def IsOpenPt (U : Set Pt) : Prop :=
  (∀ S T : CSet, T.val ⊆ S.val → Pt.pt S ∈ U → Pt.pt T ∈ U) ∧
    (Pt.p ∈ U → {r : ℝ | Pt.pt (sing r) ∉ U}.Countable)

/-- The topology on `Pt`. -/
instance : TopologicalSpace Pt where
  IsOpen := IsOpenPt
  isOpen_univ := ⟨fun _ _ _ _ => mem_univ _, fun _ => by simp⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun S T hTS h => ⟨hU.1 S T hTS h.1, hV.1 S T hTS h.2⟩, fun h => ?_⟩
    refine ((hU.2 h.1).union (hV.2 h.2)).mono fun r hr => ?_
    by_contra hc
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at hc
    exact hr ⟨hc.1, hc.2⟩
  isOpen_sUnion F hF := by
    refine ⟨fun S T hTS h => ?_, fun h => ?_⟩
    · obtain ⟨U, hUF, hSU⟩ := mem_sUnion.1 h
      exact mem_sUnion.2 ⟨U, hUF, (hF U hUF).1 S T hTS hSU⟩
    · obtain ⟨U, hUF, hpU⟩ := mem_sUnion.1 h
      refine Set.Countable.mono ?_ ((hF U hUF).2 hpU)
      intro r hr hrU
      exact hr (mem_sUnion.2 ⟨U, hUF, hrU⟩)

/-- Unfolding the open sets. -/
theorem isOpen_iff (U : Set Pt) : IsOpen U ↔ IsOpenPt U := Iff.rfl

/-- The down-set of a countable set. -/
def down (S : CSet) : Set Pt := Pt.pt '' {T : CSet | T.val ⊆ S.val}

/-- Down-sets of points are open. -/
theorem isOpen_down (S : CSet) : IsOpen (down S) := by
  refine ⟨fun A B hBA hA => ?_, fun h => ?_⟩
  · obtain ⟨T, hT, hTA⟩ := hA
    cases hTA
    exact ⟨B, hBA.trans hT, rfl⟩
  · obtain ⟨T, _, hT⟩ := h
    cases hT

/-- Membership of a point in a down-set. -/
theorem pt_mem_down {S T : CSet} : Pt.pt T ∈ down S ↔ T.val ⊆ S.val := by
  constructor
  · rintro ⟨T', hT', h⟩
    cases h
    exact hT'
  · exact fun h => ⟨T, h, rfl⟩

/-- The open set made of `p` and the subsingletons disjoint from `D`, for countable `D`. -/
def small (D : Set ℝ) : Set Pt :=
  insert Pt.p (Pt.pt '' {T : CSet | T.val.Subsingleton ∧ Disjoint T.val D})

/-- The set `small D` is open for countable `D`. -/
theorem isOpen_small {D : Set ℝ} (hD : D.Countable) : IsOpen (small D) := by
  refine ⟨fun A B hBA hA => ?_, fun _ => ?_⟩
  · rcases hA with h | ⟨T, hT, hTA⟩
    · cases h
    · cases hTA
      exact mem_insert_of_mem _ ⟨B, ⟨hT.1.anti hBA, hT.2.mono_left hBA⟩, rfl⟩
  · refine hD.mono fun r hr => ?_
    by_contra hrD
    exact hr (mem_insert_of_mem _ ⟨sing r, ⟨subsingleton_singleton,
      disjoint_singleton_left.2 hrD⟩, rfl⟩)

/-- Membership of a point in `small D`. -/
theorem pt_mem_small {D : Set ℝ} {T : CSet} :
    Pt.pt T ∈ small D ↔ T.val.Subsingleton ∧ Disjoint T.val D := by
  constructor
  · rintro (h | ⟨T', hT', h⟩)
    · cases h
    · cases h
      exact hT'
  · exact fun h => mem_insert_of_mem _ ⟨T, h, rfl⟩

/-- The space is a P-space. -/
theorem pSpace : PSpace Pt := by
  refine ⟨fun s hs => ?_⟩
  obtain ⟨T, hTo, hTc, rfl⟩ := hs
  refine ⟨fun A B hBA h => mem_sInter.2 fun t ht => (hTo t ht).1 A B hBA (mem_sInter.1 h t ht),
    fun h => ?_⟩
  refine (hTc.biUnion fun t ht => (hTo t ht).2 (mem_sInter.1 h t ht)).mono fun r hr => ?_
  simp only [mem_sInter, not_forall, mem_ofPred_eq] at hr
  obtain ⟨t, ht, hrt⟩ := hr
  exact mem_biUnion ht hrt

/-- The space is countably compact. -/
theorem countablyCompactSpace : CountablyCompactSpace Pt := by
  refine ⟨isCountablyCompact_iff_countable_open_cover.2 fun U hUo hcov => ?_⟩
  by_contra hfin
  push Not at hfin
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hcov (mem_univ Pt.p))
  have hx : ∀ n : ℕ, ∃ S : CSet, ∀ i ≤ n + j, Pt.pt S ∉ U i := by
    intro n
    obtain ⟨x, -, hx⟩ := not_subset.1 (hfin (Finset.range (n + j + 1)))
    simp only [mem_iUnion, Finset.mem_range, not_exists] at hx
    cases x with
    | p => exact absurd hj (hx j (by omega))
    | pt S => exact ⟨S, fun i hi => hx i (by omega)⟩
  choose S hS using hx
  let A : CSet := ⟨⋃ n, (S n).val, countable_iUnion fun n => (S n).property⟩
  obtain ⟨m, hm⟩ := mem_iUnion.1 (hcov (mem_univ (Pt.pt A)))
  exact hS m m (by omega) ((hUo m).1 A (S m) (subset_iUnion (fun n => (S n).val) m) hm)

/-- The point `p` has no compact neighbourhood. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Pt := by
  intro h
  obtain ⟨K, hK, hKn⟩ := h.exists_compact_mem_nhds Pt.p
  obtain ⟨U, hUK, hUo, hpU⟩ := mem_nhds_iff.1 hKn
  have hC := hUo.2 hpU
  -- First cover: `p`, the subsingletons, and the down-sets of all points.
  obtain ⟨t₁, ht₁⟩ := hK.elim_finite_subcover
    (fun i : Option CSet => i.elim (small ∅) down)
    (fun i => by cases i with
      | none => exact isOpen_small countable_empty
      | some S => exact isOpen_down S)
    (fun x _ => by
      cases x with
      | p => exact mem_iUnion.2 ⟨none, mem_insert _ _⟩
      | pt S => exact mem_iUnion.2 ⟨some S, pt_mem_down.2 subset_rfl⟩)
  let A : Set ℝ := ⋃ S ∈ {S : CSet | some S ∈ t₁}, S.val
  have hA : A.Countable :=
    ((t₁.finite_toSet.preimage (Option.some_injective _).injOn).countable).biUnion
      fun S _ => S.property
  have hbig : ∀ T : CSet, Pt.pt T ∈ K → ¬ T.val.Subsingleton → T.val ⊆ A := by
    intro T hT hns
    obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht₁ hT)
    cases i with
    | none => exact absurd (pt_mem_small.1 hi).1 hns
    | some S =>
      exact (pt_mem_down.1 hi).trans (subset_biUnion_of_mem (u := fun S : CSet => S.val)
        (show S ∈ {S : CSet | some S ∈ t₁} from hit))
  -- Choose a countably infinite `D` avoiding `C ∪ A`.
  have hinf : ({r : ℝ | Pt.pt (sing r) ∉ U} ∪ A)ᶜ.Infinite :=
    fun hfin => Cardinal.not_countable_real (by
      simpa only [union_compl_self] using (hC.union hA).union hfin.countable)
  let f := hinf.natEmbedding
  let D : Set ℝ := range fun n => (f n : ℝ)
  have hDc : D.Countable := countable_range _
  have hDinf : D.Infinite :=
    infinite_range_of_injective fun a b hab => f.injective (Subtype.ext hab)
  have hDU : ∀ r ∈ D, Pt.pt (sing r) ∈ U ∧ r ∉ A := by
    rintro r ⟨n, rfl⟩
    have := (f n).property
    simp only [mem_compl_iff, mem_union, mem_ofPred_eq, not_or, not_not] at this
    exact this
  let Aset : CSet := ⟨A, hA⟩
  -- Second cover.
  obtain ⟨t₂, ht₂⟩ := hK.elim_finite_subcover
    (fun i : Option (Option ℝ) => i.elim (small D) fun j => j.elim (down Aset) fun r =>
      down (sing r))
    (fun i => by
      rcases i with _ | _ | r
      · exact isOpen_small hDc
      · exact isOpen_down Aset
      · exact isOpen_down (sing r))
    (fun x hx => by
      cases x with
      | p => exact mem_iUnion.2 ⟨none, mem_insert _ _⟩
      | pt T =>
        by_cases hT : T.val.Subsingleton
        · rcases hT.eq_empty_or_singleton with he | ⟨r, hr⟩
          · exact mem_iUnion.2 ⟨none, pt_mem_small.2 ⟨hT, by simp [he]⟩⟩
          · by_cases hrD : r ∈ D
            · exact mem_iUnion.2 ⟨some (some r), pt_mem_down.2 (by simp [sing, hr])⟩
            · exact mem_iUnion.2 ⟨none, pt_mem_small.2 ⟨hT, by
                simpa [hr] using hrD⟩⟩
        · exact mem_iUnion.2 ⟨some none, pt_mem_down.2 (hbig T hx hT)⟩)
  refine hDinf ((t₂.finite_toSet.preimage
    ((Option.some_injective _).comp (Option.some_injective _)).injOn).subset fun r hr => ?_)
  obtain ⟨hrU, hrA⟩ := hDU r hr
  obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht₂ (hUK hrU))
  rcases i with _ | _ | r'
  · exact absurd hr (disjoint_singleton_left.1 (pt_mem_small.1 hi).2)
  · exact absurd ((pt_mem_down.1 hi) rfl) hrA
  · have : r = r' := (pt_mem_down.1 hi) rfl
    subst this
    exact hit

end TopologyByExample.CountableSubsetsRealPSpace
