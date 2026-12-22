/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Spaces.FiniteSubsetOrder.Examples
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# The upper sets of the finite-subset order

We give the four-level order on finite subsets of two copies of a well-ordered set the topology
of its upper sets. Homeomorphisms are automorphisms of the order, so they are translations.
Four levels give four orbits.

Points of the lowest level are minimal, and uncountably many of them lie below each point of the
highest level. The least neighbourhoods of the minimal points therefore give a cover without
point-countable refinements, and countably many of them miss a point of the highest level. The
retractions onto four-point circles used for the coded topology are still continuous.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology
open scoped symmDiff Cardinal

namespace TopologyByExample.FiniteSubsetOrder

/-- The four-level order on finite subsets with its upper sets as open sets. -/
abbrev Upper (I : Type) := Point I

namespace Upper

variable {I : Type} [LinearOrder I]

instance : TopologicalSpace (Upper I) := Topology.upperSet _
instance : Topology.IsUpperSet (Upper I) := ⟨rfl⟩

/-- The topology is an Alexandrov topology. -/
instance alexandrov : AlexandrovDiscrete (Upper I) := inferInstance

private theorem level_mono {p q : Upper I} (h : p ≤ q) : p.level ≤ q.level :=
  h.eq_or_lt.elim (fun h ↦ h ▸ le_rfl) fun h ↦ (Point.level_lt h).le

/-- The topology of a partial order is T₀. -/
theorem t0Space : T0Space (Upper I) :=
  ⟨fun _ _ h ↦ le_antisymm (Topology.IsUpperSet.specializes_iff_le.1 h.specializes')
    (Topology.IsUpperSet.specializes_iff_le.1 h.specializes)⟩

/-- The point with a given finite set and level. -/
abbrev pt (x : Subsets I) (k : Fin 4) : Upper I := ⟨x, k⟩

/-- The space contains the empty set on the lowest level. -/
instance nonempty : Nonempty (Upper I) := ⟨pt ∅ 0⟩

private theorem isOpen_Ici (p : Upper I) : IsOpen (Ici p) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici p)

/-- Homeomorphisms are automorphisms of the order. -/
def toOrderIso (f : Upper I ≃ₜ Upper I) : Point I ≃o Point I where
  toEquiv := f.toEquiv
  map_rel_iff' {p q} := by
    change f p ≤ f q ↔ p ≤ q
    rw [← Topology.IsUpperSet.specializes_iff_le, ← Topology.IsUpperSet.specializes_iff_le]
    exact f.isInducing.specializes_iff

/-- Translation by a finite set. -/
def translate (g : Subsets I) : Upper I ≃ₜ Upper I where
  toEquiv := (Point.translate g).toEquiv
  continuous_toFun := Topology.IsUpperSet.monotone_iff_continuous.1 (Point.translate g).monotone
  continuous_invFun :=
    Topology.IsUpperSet.monotone_iff_continuous.1 (Point.translate g).symm.monotone

/-- The levels are the homeomorphism orbits. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace (Upper I) := by
  refine ⟨Finite.of_surjective (α := Fin 4)
    (fun k ↦ Quotient.mk (homeoOrbitSetoid (Upper I)) (pt ∅ k)) fun q ↦ ?_⟩
  obtain ⟨⟨x, k⟩, rfl⟩ := Quotient.exists_rep q
  exact ⟨k, Quotient.sound ⟨translate x, Point.ext (symmDiff_bot x) rfl⟩⟩

/-- Every homeomorphism is a translation, hence an involution. -/
theorem torsion [WellFoundedLT I] : TorsionHomeomorphismGroup (Upper I) := by
  refine ⟨fun f ↦ ⟨2, by decide, ?_⟩⟩
  obtain ⟨g, hg⟩ := Point.eq_translate (toOrderIso f)
  have hf (p : Point I) : f p = Point.translate g p :=
    congrArg (fun ψ : Point I ≃o Point I ↦ ψ p) hg
  funext p
  change f (f p) = p
  rw [hf, hf]
  exact Point.ext (by simp) rfl

/-- The lowest level consists of minimal points. -/
private theorem eq_of_le_zero {p : Upper I} {x : Subsets I} (h : p ≤ pt x 0) : p = pt x 0 := by
  rcases h with h | h
  · exact h
  · exact absurd h.1 (Fin.not_lt_zero _)

/-- Each point lies above the lowest point with the same set. -/
private theorem zero_le (p : Upper I) : pt (Point.set p) 0 ≤ p :=
  Point.same_le _ (Fin.zero_le _)

omit [LinearOrder I] in
private theorem zero_injective : Injective fun x : Subsets I ↦ pt x 0 :=
  fun _ _ h ↦ congrArg Point.set h

private theorem cover : ⋃₀ range (fun x : Subsets I ↦ Ici (pt x 0)) = univ :=
  eq_univ_of_forall fun p ↦ ⟨_, ⟨p.set, rfl⟩, zero_le p⟩

/-- Below the empty set on the highest level there is a point for every left index. -/
private theorem left_le (i : I) : pt {Sum.inl i} 0 ≤ pt ∅ 3 :=
  Or.inr ⟨show (0 : Fin 4) < 3 by decide, Or.inr (Or.inl ⟨rfl, show (2 : Fin 4) ≤ 3 by decide, i,
    symmDiff_bot _⟩)⟩

omit [LinearOrder I] in
private theorem left_injective : Injective fun i : I ↦ pt {Sum.inl i} 0 :=
  zero_injective.comp fun i j h ↦ by simpa using h

/-- Countably many least neighbourhoods miss a point of the highest level, which is isolated. -/
theorem not_weaklyLindelof [Uncountable I] : ¬WeaklyLindelofSpace (Upper I) := by
  intro h
  obtain ⟨V, hVU, hV, hd⟩ := h.out (range fun x : Subsets I ↦ Ici (pt x 0))
    (by rintro _ ⟨x, rfl⟩; exact isOpen_Ici _) cover
  let C : Set (Subsets I) := {x | Ici (pt x 0) ∈ V}
  have hC : C.Countable := hV.preimage_of_injOn fun x _ y _ hxy ↦
    zero_injective (Ici_injective hxy)
  obtain ⟨s, hs⟩ := exists_far hC
  obtain ⟨p, hp, W, hW, hpW⟩ := hd.inter_open_nonempty _ (isOpen_Ici (pt s 3)) ⟨_, self_mem_Ici⟩
  obtain ⟨x, rfl⟩ := hVU hW
  have hp3 : pt s 3 = p := Point.le_of_level_eq hp
    (le_antisymm (level_mono hp) (Fin.le_last _))
  subst hp3
  have := Point.link_of_le hpW
  exact hs x hW 0 3 (by rwa [symmDiff_comm])

/-- The point above all the sets with one left element lies in uncountably many members of each
refinement. -/
theorem not_metaLindelof [Uncountable I] : ¬MetaLindelofSpace (Upper I) := by
  intro h
  obtain ⟨V, hV, hc⟩ := h.refineCover (range fun x : Subsets I ↦ Ici (pt x 0))
    (by rintro _ ⟨x, rfl⟩; exact isOpen_Ici _) cover
  have hv (i : I) : ∃ v ∈ V 0, pt {Sum.inl i} 0 ∈ v :=
    mem_sUnion.1 ((hV 0).cover ▸ mem_univ _)
  choose v hvV hv using hv
  have hinj : Injective v := by
    intro i j hij
    obtain ⟨_, ⟨x, rfl⟩, hsub⟩ := (hV 0).refines _ (hvV i)
    exact left_injective ((eq_of_le_zero (hsub (hv i))).symm.trans
      (eq_of_le_zero (hsub (hij ▸ hv j))))
  have hsub : (univ : Set I) ⊆ v ⁻¹' {w ∈ V 0 | pt ∅ 3 ∈ w} := fun i _ ↦
    ⟨hvV i, Topology.IsUpperSet.isOpen_iff_isUpperSet.1 ((hV 0).isOpen _ (hvV i)) (left_le i)
      (hv i)⟩
  exact not_countable_univ (((hc _).preimage_of_injOn hinj.injOn).mono hsub)

/-- Partition the minimal points into classes. -/
private theorem member_of_class {ι : Type*} (c : Subsets I → ι) {W : Set (Upper I)} {k : ι}
    {i : I} (hW : IsOpen W) (hi : pt {Sum.inl i} 0 ∈ W)
    (hWk : W ⊆ ⋃ x ∈ c ⁻¹' {k}, Ici (pt x 0)) : pt ∅ 3 ∈ W ∧ c {Sum.inl i} = k := by
  refine ⟨Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hW (left_le i) hi, ?_⟩
  obtain ⟨x, hx, h⟩ := mem_iUnion₂.1 (hWk hi)
  rwa [← zero_injective (eq_of_le_zero h)]

private theorem iUnion_class {ι : Type*} (c : Subsets I → ι) :
    ⋃ k, ⋃ x ∈ c ⁻¹' {k}, Ici (pt x 0) = (univ : Set (Upper I)) :=
  eq_univ_of_forall fun p ↦ mem_iUnion.2 ⟨c p.set, mem_iUnion₂.2 ⟨p.set, rfl, zero_le p⟩⟩

private theorem isOpen_class (s : Set (Subsets I)) :
    IsOpen (⋃ x ∈ s, Ici (pt x 0) : Set (Upper I)) :=
  isOpen_biUnion fun _ _ ↦ isOpen_Ici _

omit [LinearOrder I] in
/-- A classification of finite sets which is onto already for the sets with one left element. -/
private theorem exists_class {ι : Type} [Nonempty ι] (e : ι ↪ I) :
    ∃ c : Subsets I → ι, ∀ k, ∃ i, c {Sum.inl i} = k := by
  let f : ι → Subsets I := fun k ↦ {Sum.inl (e k)}
  have hf : Injective f := fun a b h ↦ e.injective (by simpa [f] using h)
  exact ⟨invFun f, fun k ↦ ⟨e k, leftInverse_invFun hf k⟩⟩

/-- Partition the least neighbourhoods into infinitely many classes. -/
theorem not_countablyMetacompact [Infinite I] : ¬CountablyMetacompactSpace (Upper I) := by
  intro hm
  obtain ⟨c, hc⟩ := exists_class (Infinite.natEmbedding I)
  let U (n : ℕ) : Set (Upper I) := ⋃ x ∈ c ⁻¹' {n}, Ici (pt x 0)
  obtain ⟨V, hVo, hV, hfin, hVU⟩ := hm.pointFinite_refinement (range U) (countable_range U)
    (by rintro _ ⟨n, rfl⟩; exact isOpen_class _) (by rw [sUnion_range]; exact iUnion_class c)
  choose a ha using hc
  have hw (n : ℕ) : ∃ w ∈ V, pt {Sum.inl (a n)} 0 ∈ w := mem_sUnion.1 (hV ▸ mem_univ _)
  choose w hwV hw using hw
  have hmem (n : ℕ) : pt ∅ 3 ∈ w n := by
    obtain ⟨_, ⟨k, rfl⟩, h⟩ := hVU _ (hwV n)
    exact (member_of_class c (hVo _ (hwV n)) (hw n) h).1
  have hinj : Injective w := by
    intro m n hmn
    obtain ⟨_, ⟨k, rfl⟩, h⟩ := hVU _ (hwV m)
    have h₁ := (member_of_class c (hVo _ (hwV m)) (hw m) h).2
    have h₂ := (member_of_class c (hVo _ (hwV m)) (hmn ▸ hw n) h).2
    rw [ha] at h₁ h₂
    exact h₁.trans h₂.symm
  have : Finite {v : V | pt ∅ 3 ∈ (v : Set (Upper I))} := hfin _
  exact not_injective_infinite_finite
    (fun n ↦ (⟨⟨w n, hwV n⟩, hmem n⟩ : {v : V | pt ∅ 3 ∈ (v : Set (Upper I))}))
    fun m n h ↦ hinj (congrArg (fun v ↦ v.val.val) h)

/-- Partition the least neighbourhoods into more classes than the proposed bound allows. -/
theorem not_finiteDimensional [Infinite I] : ¬FiniteDimensionalSpace (Upper I) := by
  rintro ⟨n, hn⟩
  obtain ⟨c, hc⟩ := exists_class ((Fin.valEmbedding (n := n + 2)).trans (Infinite.natEmbedding I))
  obtain ⟨V, hVo, hVU, hV, hord⟩ := hn (n + 2) (fun k ↦ ⋃ x ∈ c ⁻¹' {k}, Ici (pt x 0))
    (fun _ ↦ isOpen_class _) (iUnion_class c)
  have h : {k | pt ∅ 3 ∈ V k} = Set.univ := by
    refine eq_univ_of_forall fun k ↦ ?_
    obtain ⟨i, rfl⟩ := hc k
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hV ▸ mem_univ (pt {Sum.inl i} 0))
    obtain ⟨h₁, rfl⟩ := member_of_class c (hVo j) hj (hVU j)
    exact h₁
  have := hord (pt ∅ 3)
  rw [h, ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin] at this
  omega

/-- Two points of the lowest level have infinitely many common isolated points above them. -/
theorem not_coherent [Infinite I] [WellFoundedLT I] : ¬CoherentSpace (Upper I) := by
  intro h
  obtain ⟨i, -, hi⟩ := wellFounded_lt.has_min (univ : Set I) univ_nonempty
  have hi (j : I) : i ≤ j := le_of_not_gt (hi j trivial)
  have hcomp (p : Upper I) : IsCompact (Ici p) := by
    refine isCompact_of_finite_subcover fun {ι} V hV hx ↦ ?_
    obtain ⟨k, hk⟩ := mem_iUnion.1 (hx self_mem_Ici)
    exact ⟨{k}, fun y hy ↦ mem_iUnion₂.2 ⟨k, by simp,
      Topology.IsUpperSet.isOpen_iff_isUpperSet.1 (hV k) hy hk⟩⟩
  have hsat (p : Upper I) : IsSaturated (Ici p) :=
    isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦
      le_trans hx (Topology.IsUpperSet.specializes_iff_le.1 (specLE_iff_specializes.1 hxy))
  let K : Set (Upper I) := Ici (pt ∅ 0) ∩ Ici (pt {Sum.inl i} 0)
  have hK : IsCompact K := h.isCompact_inter _ _ (hcomp _) (hsat _) (hcomp _) (hsat _)
  obtain ⟨t, ht, hKt⟩ := hK.elim_nhds_subcover Ici fun p _ ↦ (isOpen_Ici p).mem_nhds self_mem_Ici
  have hmem (j : I) : pt {Sum.inr j} 3 ∈ K := by
    have h03 : (0 : Fin 4) < 3 := by decide
    have h01 : (0 : Fin 4) ≤ 1 := by decide
    refine ⟨Or.inr ⟨h03, Or.inr (Or.inr (Or.inl ⟨h01, rfl, j, bot_symmDiff _⟩))⟩,
      Or.inr ⟨h03, Or.inr (Or.inr (Or.inr ⟨rfl, rfl, i, j, hi j, ?_⟩))⟩⟩
    ext x
    by_cases h1 : x = Sum.inl i <;> by_cases h2 : x = Sum.inr j <;>
      simp_all [Finset.mem_symmDiff]
  -- No other common point above the two lowest ones lies below these.
  have hmin (j : I) (p : Upper I) (hp : p ∈ K) (hpj : p ≤ pt {Sum.inr j} 3) :
      p = pt {Sum.inr j} 3 := by
    obtain ⟨y, k⟩ := p
    have h₁ : Link 0 k ((∅ : Subsets I) ∆ y) := Point.link_of_le hp.1
    have h₂ : Link 0 k (({Sum.inl i} : Subsets I) ∆ y) := Point.link_of_le hp.2
    have h₃ : Link k 3 (y ∆ {Sum.inr j}) := Point.link_of_le hpj
    by_cases hk : k = 3
    · subst hk
      exact Point.le_of_level_eq hpj rfl
    exfalso
    have hy : y = ∅ ∨ ∃ a, y = {Sum.inl a} := by
      have h₁ : Link 0 k y := by simpa [← Finset.bot_eq_empty] using h₁
      rcases h₁ with h | ⟨-, -, h⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩
      exacts [Or.inl h, Or.inr h, absurd h hk, absurd h hk]
    have hk2 : 2 ≤ k := by
      rcases h₁ with h' | ⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩
      · rcases h₂ with h | ⟨-, h, -⟩ | ⟨-, h, -⟩ | ⟨-, h, -⟩
        · have := (symmDiff_eq_bot.1 h).trans (symmDiff_eq_bot.1 h').symm
          simp at this
        exacts [h, absurd h hk, absurd h hk]
      exacts [h, absurd h hk, absurd h hk]
    have h₃ : y = {Sum.inr j} := by
      rcases h₃ with h | ⟨h, -⟩ | ⟨h, -⟩ | ⟨h, -⟩
      · exact symmDiff_eq_bot.1 h
      all_goals exfalso; omega
    rcases hy with h | ⟨a, h⟩
    · exact (Finset.singleton_nonempty _).ne_empty (h₃.symm.trans h)
    · simp [h] at h₃
  have hsub : range (fun j : I ↦ pt {Sum.inr j} 3) ⊆ (t : Set (Upper I)) := by
    rintro _ ⟨j, rfl⟩
    obtain ⟨p, hp, hpj⟩ := mem_iUnion₂.1 (hKt (hmem j))
    have h := hmin j p (ht p hp) hpj
    exact Set.mem_of_eq_of_mem h.symm hp
  exact infinite_range_of_injective (f := fun j : I ↦ pt {Sum.inr j} 3)
    (fun a b h ↦ by simpa using congrArg Point.set h) (t.finite_toSet.subset hsub)

/-- A regular open set containing a point of the highest level contains the point of the next
level with the same finite set. -/
theorem not_semiregular : ¬SemiregularSpace (Upper I) := by
  intro h
  obtain ⟨U, hU, hmem, hsub⟩ := h.isTopologicalBasis.mem_nhds_iff.1
    ((isOpen_Ici (pt ∅ 3)).mem_nhds self_mem_Ici)
  have h2 : pt ∅ 2 ∈ U := by
    rw [← show interior (closure U) = U from hU]
    refine mem_interior.2 ⟨Ici (pt ∅ 2), fun q hq ↦ ?_, isOpen_Ici _, self_mem_Ici⟩
    have hq3 : q ≤ pt ∅ 3 := by
      rcases hq with rfl | ⟨hl, hd⟩
      · exact Point.same_le _ (by decide)
      · obtain ⟨y, k⟩ := q
        have hk : k = 3 := by
          change (2 : Fin 4) < k at hl
          omega
        subst hk
        rcases hd with hd | ⟨h, -⟩ | ⟨h, -⟩ | ⟨h, -⟩
        · obtain rfl : ∅ = y := symmDiff_eq_bot.1 hd
          exact le_rfl
        · exact absurd h (show (2 : Fin 4) ≠ 0 by decide)
        · exact absurd h (show ¬(2 : Fin 4) ≤ 1 by decide)
        · exact absurd h (show (2 : Fin 4) ≠ 0 by decide)
    exact (Topology.IsUpperSet.specializes_iff_le.2 hq3).mem_closed isClosed_closure
      (subset_closure hmem)
  exact absurd (level_mono (hsub h2)) (show ¬(3 : Fin 4) ≤ 2 by decide)

/-- The four-point circles of the coded space. -/
def circle (y : Subsets I) (i : I) : Pseudocircle → Upper I
  | .a₀ => pt (y ∆ {Sum.inl i, Sum.inr i}) 0
  | .a₁ => pt y 0
  | .b₀ => pt y 3
  | .b₁ => pt (y ∆ {Sum.inl i}) 3

private theorem circle_mono (y : Subsets I) (i : I) : Monotone (circle y i) := by
  intro a b h
  obtain ⟨h00, h01, h10, h11⟩ := Coded.circle_le y (le_refl i)
  rcases Pseudocircle.le_def.mp h with rfl | hlow
  · exact le_rfl
  cases a <;> cases b <;> simp only [Pseudocircle.IsLow, not_true, not_false_eq_true, and_self,
    and_false, false_and] at hlow
  · exact h00
  · exact h01
  · exact h10
  · exact h11

private theorem joined (p q : Upper I) : Joined p q := by
  have := Coded.eq_of_comparable (fun p : Point I ↦ Quotient.mk (pathSetoid (Upper I)) p)
    (fun p q h ↦ Quotient.sound ((Topology.IsUpperSet.specializes_iff_le.2 h).joinedIn
      (mem_univ _) (mem_univ _)).joined.symm) p q
  exact Quotient.exact this

/-- Comparable points are joined by paths, and the order is connected. -/
theorem pathConnected : PathPreconnectedSpace (Upper I) := ⟨joined⟩

/-- The retractions of the coded space give infinitely many independent loops. -/
theorem not_finitelyGeneratedFundamentalGroup [Infinite I] :
    ¬FinitelyGeneratedFundamentalGroupSpace (Upper I) := by
  let e : ℕ ↪ I := Infinite.natEmbedding I
  let i : I := e 0
  have hd : IsPair ({Sum.inl i, Sum.inr i} : Subsets I) := ⟨i, i, le_rfl, rfl⟩
  have hc (y : Subsets I) : Monotone (circle y i) := circle_mono y i
  refine PseudocircleRetractions.not_finitelyGenerated (pt ∅ 0)
    (fun n ↦ ⟨fun p ↦ Coded.retract (Coded.separated e n) {Sum.inl i, Sum.inr i}
      (.ordered p), ⟨fun U hU ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.2 fun p q h hp ↦
        Pseudocircle.isOpen_iff.mp hU (Coded.retract_mono hd h) hp⟩⟩)
    (fun n ↦ ⟨circle (Coded.separated e n) i, ⟨fun U hU ↦ Pseudocircle.isOpen_iff.mpr
      fun a b h ha ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU (hc _ h) ha⟩⟩)
    (fun n a ↦ ?_) (fun n ↦ joined _ _) (fun n ↦ pt (Coded.separated e n) 3)
    (fun n z h ↦ Coded.eq_top_of_retract h) fun z ↦ ?_
  · have := Coded.retract_circle (Coded.separated e n) i i a
    cases a <;> exact this
  · refine ⟨Ici z, isOpen_Ici z, self_mem_Ici, Set.Subsingleton.finite fun n hn m hm ↦ ?_⟩
    exact Coded.separated_unique e (fun _ ↦ Iff.rfl) (Point.link_of_le hn) (Point.link_of_le hm)

omit [LinearOrder I] in
/-- An infinite index set has as many points as the space over it. -/
theorem cardinality [Infinite I] : #(Upper I) = #I := by
  have hω := Cardinal.aleph0_le_mk I
  let f : Upper I ≃ Subsets I × Fin 4 :=
    ⟨fun p ↦ (Point.set p, Point.level p), fun p ↦ ⟨p.1, p.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr f, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
    Cardinal.mk_finset_of_infinite, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.add_eq_self hω]
  exact Cardinal.mul_eq_left hω ((Cardinal.lt_aleph0_of_finite _).le.trans hω) (by simp)

/-- A dense set contains every point of the highest level. -/
theorem density_lt {κ : Cardinal} (h : κ < #I) : ¬Cardinals.density (Upper I) ≤ κ := by
  rw [not_le]
  obtain ⟨D, hD, hc⟩ := Cardinals.exists_dense_mk_le_density (Upper I)
  refine h.trans_le (le_trans ?_ hc)
  have hmem (i : I) : pt {Sum.inl i} 3 ∈ D := by
    obtain ⟨p, hp, hpD⟩ := hD.inter_open_nonempty _ (isOpen_Ici (pt {Sum.inl i} 3))
      ⟨_, self_mem_Ici⟩
    rwa [show pt {Sum.inl i} 3 = p from Point.le_of_level_eq hp
      (le_antisymm (level_mono hp) (Fin.le_last _))]
  exact Cardinal.mk_le_of_injective (f := fun i ↦ (⟨_, hmem i⟩ : D)) fun i j h ↦ by
    simpa using congrArg (fun p : D ↦ Point.set p.val) h

/-- The first uncountable ordinal. -/
abbrev OmegaOne : Type := (ℵ₁ : Cardinal.{0}).ord.ToType

instance : Uncountable OmegaOne := by
  rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_ord_toType]
  exact Cardinal.aleph0_lt_aleph_one

/-- The space over the first uncountable ordinal has `ℵ₁` points. -/
theorem omegaOne_cardinality : #(Upper OmegaOne) = ℵ₁ :=
  cardinality.trans (Cardinal.mk_ord_toType _)

/-- The space over the larger index set has more than `2 ^ 𝔠` points. -/
theorem index_cardinality : ¬#(Upper Index) ≤ 2 ^ 𝔠 := by
  rw [cardinality, not_le]
  exact lt_mk_index

/-- The space over the larger index set has no dense set of size at most `𝔠`. -/
theorem index_density : ¬Cardinals.density (Upper Index) ≤ 𝔠 := density_lt continuum_lt_mk_index

end Upper

end TopologyByExample.FiniteSubsetOrder
