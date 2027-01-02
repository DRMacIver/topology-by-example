/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CondensedTopology.Remainders
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Spaces.RemainderGap
import TopologyByExample.Theorems.TinyBundle033

/-!
# Almost disjoint regular opens in the Stone–Čech remainder

At each countable stage of a binary tree we interpolate a nested family of clopen
intervals. The lower bounds admit a common clopen upper bound below all the upper
endpoints, by countable separation. The intersection of the gaps has infinite interior,
so there is room to split again. On a branch, regularization of the union of the lower
endpoints respects every interval. The clopen bounds at the first split therefore
determine the intersection of the two regular opens exactly.

If the number of branches exceeds the continuum, discarding the compact members
preserves the cardinality. For the continuum itself we put one noncompact regular
open inside each member of a disjoint family of basic clopens.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.CondensedTopology
namespace RegularOpenTree

open StoneCechRemainder ClopenPatterns

local notation "X" => StoneCechRemainder

/-- Compact pairwise intersections of noncompact sets force the indexing map to be injective. -/
private theorem family_of_map {ι : Type} (U : ι → Set X)
    (hU : ∀ i, IsRegularOpen (U i) ∧ ¬ IsCompact (U i))
    (hpair : Pairwise fun i j ↦ IsCompact (U i ∩ U j)) :
    HasRemainderFamilyOfSize #ι := by
  have hinj : Function.Injective U := by
    intro i j he
    by_contra hne
    have hc : IsCompact (U i ∩ U j) := hpair hne
    rw [← he, inter_self] at hc
    exact (hU i).2 hc
  refine ⟨range U, ⟨?_, ?_⟩, mk_range_eq U hinj⟩
  · rintro _ ⟨i, rfl⟩
    exact hU i
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    exact hpair (fun h ↦ hne (congrArg U h))

/-- Inside a nonempty clopen, regularize one side of an inseparable pair of open sets. -/
private theorem exists_noncompact_regular {A : Set X} (ha : IsClopen A) (hne : A.Nonempty) :
    ∃ U : Set X, U ⊆ A ∧ IsRegularOpen U ∧ ¬ IsCompact U := by
  obtain ⟨U, V, hu, hv, huA, -, hd, hg⟩ := exists_clopen_gap A ha hne
  refine ⟨interior (closure U), interior_subset.trans (closure_minimal huA ha.isClosed),
    isRegularOpen_interior_closure _, fun hc ↦ ?_⟩
  apply hg _ ⟨hc.isClosed, isOpen_interior⟩ (interior_maximal subset_closure hu)
  exact disjoint_compl_left.mono
    (interior_subset.trans (closure_minimal hd.subset_compl_right hv.isClosed_compl)) Subset.rfl

/-- A family of the size of the continuum with pairwise empty intersections. -/
private theorem continuum_family : HasRemainderFamilyOfSize continuum := by
  let A (f : ℕ → Bool) := basicSet (range (StoneCechNaturals.branchCode f))
  have hA (f : ℕ → Bool) : (A f).Nonempty :=
    ⟨branchPoint f, StoneCechNaturals.range_branchCode_mem f⟩
  choose U hu hreg hnc using fun f ↦ exists_noncompact_regular (isClopen_basicSet _) (hA f)
  rw [show continuum.{0} = #(ℕ → Bool) by simp [two_power_aleph0]]
  apply family_of_map U (fun f ↦ ⟨hreg f, hnc f⟩)
  intro f g hfg
  rw [((pairwise_disjoint_branch_basic hfg).mono (hu f) (hu g)).inter_eq]
  exact isCompact_empty

/-- An interval of sets with distinct clopen endpoints. -/
private structure Interval where
  lo : Set X
  hi : Set X
  lo_clopen : IsClopen lo
  hi_clopen : IsClopen hi
  sub : lo ⊆ hi
  gap : (hi \ lo).Nonempty

/-- Every set in the first interval also belongs to the second. -/
private def Interval.Refines (p q : Interval) : Prop :=
  q.lo ⊆ p.lo ∧ p.hi ⊆ q.hi

/-- A countable nested family of intervals admits a common refinement. -/
private theorem interval_refinement {ι : Type} [LinearOrder ι] [Countable ι]
    (u : ι → Interval) (h : ∀ i j, i < j → (u j).Refines (u i)) :
    ∃ p : Interval, ∀ i, p.Refines (u i) := by
  rcases isEmpty_or_nonempty ι with he | he
  · exact ⟨⟨∅, univ, isClopen_empty, isClopen_univ, empty_subset _,
      ⟨Classical.arbitrary X, trivial, id⟩⟩, fun i ↦ isEmptyElim i⟩
  have hr (i j : ι) (hij : i ≤ j) : (u j).Refines (u i) := by
    rcases hij.eq_or_lt with rfl | hij
    · exact ⟨Subset.rfl, Subset.rfl⟩
    exact h i j hij
  have hcross (i j : ι) : (u i).lo ⊆ (u j).hi := by
    rcases le_total i j with hij | hji
    · exact (hr i j hij).1.trans (u j).sub
    exact (u i).sub.trans (hr j i hji).2
  obtain ⟨C, hC, hC'⟩ := countableSeparation.indexed
    (fun i ↦ ⟨(u i).lo, (u i).lo_clopen⟩)
    (fun i ↦ ⟨(u i).hiᶜ, (u i).hi_clopen.compl⟩)
    (disjoint_iUnion_left.mpr fun i ↦ disjoint_iUnion_right.mpr fun j ↦
      disjoint_left.mpr fun _ hi hj ↦ hj (hcross i j hi))
  let G (i : ι) := (u i).hi \ (u i).lo
  have hG (i : ι) : IsClopen (G i) := (u i).hi_clopen.inter (u i).lo_clopen.compl
  have hdir : Directed (· ⊇ ·) G := by
    have ha : Antitone G := fun i j hij ↦
      sdiff_subset_sdiff (hr i j hij).2 (hr i j hij).1
    exact fun i j ↦ ⟨max i j, ha (le_max_left i j), ha (le_max_right i j)⟩
  have hne := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed G hdir
    (fun i ↦ (u i).gap) (fun i ↦ (hG i).isClosed.isCompact) (fun i ↦ (hG i).isClosed)
  obtain ⟨D, _, hD, -, -, hDG, -⟩ := exists_two_clopens
    (infiniteGdeltaInterior _ (IsGδ.iInter_of_isOpen fun i ↦ (hG i).isOpen) hne)
  refine ⟨⟨(C : Set X) \ D, (C : Set X) ∪ D, C.isClopen.inter D.isClopen.compl,
    C.isClopen.union D.isClopen, sdiff_subset.trans subset_union_left, ?_⟩, ?_⟩
  · obtain ⟨x, hx⟩ := hD
    exact ⟨x, Or.inr hx, fun hh ↦ hh.2 hx⟩
  intro i
  constructor
  · exact fun _ hi ↦ ⟨hC (mem_iUnion.mpr ⟨i, hi⟩),
      fun hd ↦ (mem_iInter.mp (hDG hd) i).2 hi⟩
  · refine union_subset ?_ (fun _ hd ↦ (mem_iInter.mp (hDG hd) i).1)
    intro x hx
    by_contra hi
    exact hC' (mem_iUnion.mpr ⟨i, hi⟩) hx

/-- All sets selected in distinct children have exactly the same clopen intersection,
proper in each of the selected sets. -/
private def IsSplit (v : Bool → Interval) : Prop :=
  ∀ b c, b ≠ c → ∃ K : Set X, IsClopen K ∧ K ⊆ (v b).lo ∧ K ⊆ (v c).lo ∧
    (v b).hi ∩ (v c).hi ⊆ K ∧ ¬ (v b).lo ⊆ K

/-- Use two disjoint pieces of the gap. Each child adds only a proper part of
its piece to the lower bound, leaving a nonempty gap for future stages. -/
private theorem interval_split (p : Interval) :
    ∃ v : Bool → Interval, IsSplit v ∧ ∀ b, (v b).Refines p := by
  obtain ⟨U, V, hu, hv, hd, huG, hvG⟩ := exists_two_clopens (infiniteGdeltaInterior _
    (p.hi_clopen.isOpen.inter p.lo_clopen.compl.isOpen).isGδ p.gap)
  let A (b : Bool) : Clopens X := cond b U V
  have ha (b : Bool) : (A b : Set X).Nonempty ∧ (A b : Set X) ⊆ p.hi \ p.lo := by
    cases b
    · exact ⟨hv, hvG⟩
    · exact ⟨hu, huG⟩
  have had (b c : Bool) (hbc : b ≠ c) : Disjoint (A b : Set X) (A c) := by
    cases b <;> cases c
    · exact (hbc rfl).elim
    · exact hd.symm
    · exact hd
    · exact (hbc rfl).elim
  have hex (b : Bool) : ∃ q : Interval, q.Refines p ∧ q.hi ⊆ p.lo ∪ (A b : Set X) ∧
      ¬ q.lo ⊆ p.lo := by
    obtain ⟨D, E, ⟨x, hx⟩, ⟨y, hy⟩, hde, hdA, heA⟩ := exists_two_clopens
      (infiniteGdeltaInterior _ (A b).isOpen.isGδ (ha b).1)
    refine ⟨⟨p.lo ∪ D, p.lo ∪ A b, p.lo_clopen.union D.isClopen,
      p.lo_clopen.union (A b).isClopen, union_subset_union_right _ hdA,
      ⟨y, Or.inr (heA hy), ?_⟩⟩, ⟨subset_union_left, union_subset p.sub ?_⟩, Subset.rfl,
      fun hs ↦ ((ha b).2 (hdA hx)).2 (hs (Or.inr hx))⟩
    · exact fun h ↦ h.elim ((ha b).2 (heA hy)).2 (fun h' ↦ disjoint_left.mp hde h' hy)
    · exact fun _ h ↦ ((ha b).2 h).1
  choose v hsub hhi hlo using hex
  refine ⟨v, ?_, hsub⟩
  intro b c hbc
  refine ⟨p.lo, p.lo_clopen, (hsub b).1, (hsub c).1, ?_, hlo b⟩
  intro x hx
  by_contra h
  exact disjoint_left.mp (had b c hbc) ((hhi b hx.1).resolve_left h) ((hhi c hx.2).resolve_left h)

/-- Choose the two children simultaneously from a history of earlier intervals. -/
private theorem exists_step (a : OmegaOne) (u : Iio a → Interval) :
    ∃ v : Bool → Interval, IsSplit v ∧
      ((∀ i j, i < j → (u j).Refines (u i)) → ∀ b i, (v b).Refines (u i)) := by
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  by_cases hn : ∀ i j, i < j → (u j).Refines (u i)
  · obtain ⟨p, hp⟩ := interval_refinement u hn
    obtain ⟨v, hv, h⟩ := interval_split p
    refine ⟨v, hv, fun _ b i ↦ ?_⟩
    exact ⟨(hp i).1.trans (h b).1, (h b).2.trans (hp i).2⟩
  obtain ⟨v, hv, -⟩ := interval_split
    ⟨∅, univ, isClopen_empty, isClopen_univ, empty_subset _, ⟨Classical.arbitrary X, trivial, id⟩⟩
  exact ⟨v, hv, fun hh ↦ (hn hh).elim⟩

/-- The clopen intervals chosen by a branch of the binary tree. -/
private noncomputable def branch (f : OmegaOne → Bool) : OmegaOne → Interval :=
  wellFounded_lt.fix fun a prev ↦
    (exists_step a (fun i ↦ prev i.val i.property)).choose (f a)

/-- The two children depend only on the history up to the split. -/
private theorem branch_eq (f : OmegaOne → Bool) (a : OmegaOne) :
    branch f a = (exists_step a (fun i ↦ branch f i.val)).choose (f a) :=
  wellFounded_lt.fix_eq _ a

/-- Along a branch the lower bounds increase and the upper bounds decrease. -/
private theorem branch_refines (f : OmegaOne → Bool) (a : OmegaOne) :
    ∀ i < a, (branch f a).Refines (branch f i) := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    intro i hi
    rw [branch_eq f a]
    exact (exists_step a (fun i ↦ branch f i.val)).choose_spec.2
      (fun j k hjk ↦ ih k.val k.property j.val hjk) (f a) ⟨i, hi⟩

/-- Distinct branches first separate into two children of a single split. -/
private theorem first_split {f g : OmegaOne → Bool} (h : f ≠ g) :
    ∃ a K, IsClopen K ∧ K ⊆ (branch f a).lo ∧ K ⊆ (branch g a).lo ∧
      (branch f a).hi ∩ (branch g a).hi ⊆ K ∧ ¬ (branch f a).lo ⊆ K := by
  let S := {a | (branch f a, f a) ≠ (branch g a, g a)}
  have hs : S.Nonempty := by
    obtain ⟨a, ha⟩ := Function.ne_iff.mp h
    exact ⟨a, fun he ↦ ha (congrArg Prod.snd he)⟩
  obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min S hs
  have he : (fun i : Iio a ↦ branch f i.val) = (fun i ↦ branch g i.val) := by
    funext i
    have hei : (branch f i.val, f i.val) = (branch g i.val, g i.val) :=
      by_contra fun hne ↦ hmin i.val hne i.property
    exact congrArg Prod.fst hei
  have hchild := congrArg (fun u ↦ (exists_step a u).choose) he
  have hne : f a ≠ g a := by
    intro heq
    apply ha
    rw [branch_eq f a, branch_eq g a, hchild, heq]
  refine ⟨a, ?_⟩
  rw [branch_eq f a, branch_eq g a, hchild]
  exact (exists_step a (fun i ↦ branch g i.val)).choose_spec.1 _ _ hne

/-- Regularize the union of all the lower endpoints on a branch. -/
private noncomputable def region (f : OmegaOne → Bool) : Set X :=
  interior (closure (⋃ i, (branch f i).lo))

/-- Regularization remains between the clopen bounds at every stage. -/
private theorem region_bounds (f : OmegaOne → Bool) (a : OmegaOne) :
    (branch f a).lo ⊆ region f ∧ region f ⊆ (branch f a).hi := by
  constructor
  · exact interior_maximal
      ((subset_iUnion (fun i ↦ (branch f i).lo) a).trans subset_closure)
      (branch f a).lo_clopen.isOpen
  · refine interior_subset.trans (closure_minimal (iUnion_subset fun i ↦ ?_)
      (branch f a).hi_clopen.isClosed)
    rcases lt_trichotomy i a with hi | rfl | hi
    · exact (branch_refines f a i hi).1.trans (branch f a).sub
    · exact (branch f i).sub
    · exact (branch f i).sub.trans (branch_refines f i a hi).2

/-- Distinct branches determine distinct sets whose intersection is clopen. -/
private theorem region_pair {f g : OmegaOne → Bool} (h : f ≠ g) :
    IsCompact (region f ∩ region g) ∧ region f ≠ region g := by
  obtain ⟨a, K, hk, h1, h2, h3, h4⟩ := first_split h
  have he : region f ∩ region g = K := Subset.antisymm
    ((inter_subset_inter (region_bounds f a).2 (region_bounds g a).2).trans h3)
    (subset_inter (h1.trans (region_bounds f a).1) (h2.trans (region_bounds g a).1))
  refine ⟨he.symm ▸ hk.isClosed.isCompact, fun heq ↦ h4 ?_⟩
  rw [← he, ← heq, inter_self]
  exact (region_bounds f a).1

/-- The compact branch representatives are indexed injectively by subsets of the naturals. -/
private theorem compact_bound :
    #{f : OmegaOne → Bool | IsCompact (region f)} ≤ continuum := by
  let S := {f : OmegaOne → Bool | IsCompact (region f)}
  choose A hA using fun f : S ↦ exists_basic_eq_of_isClopen
    (show IsClopen (region f.val) from ⟨f.property.isClosed, isOpen_interior⟩)
  have hi : Function.Injective A := by
    intro f g he
    apply Subtype.ext
    by_contra hfg
    apply (region_pair hfg).2
    rw [← hA f, ← hA g, he]
  exact (mk_le_of_injective hi).trans_eq mk_set_nat

/-- When the branch set is larger than the continuum, removing compact representatives
leaves the full number of branches. -/
private theorem large_family (h : continuum.{0} < 2 ^ ℵ₁) :
    HasRemainderFamilyOfSize (2 ^ ℵ₁) := by
  let S := {f : OmegaOne → Bool | IsCompact (region f)}
  have hsize : #(OmegaOne → Bool) = 2 ^ ℵ₁ := by simp [OmegaOne]
  have hlt : #S < #(OmegaOne → Bool) := compact_bound.trans_lt (h.trans_eq hsize.symm)
  have : Infinite (OmegaOne → Bool) := aleph0_le_mk_iff.mp
    (aleph0_lt_continuum.trans (h.trans_eq hsize.symm)).le
  rw [← hsize, ← mk_compl_of_infinite S hlt]
  exact family_of_map (fun f : ↥Sᶜ ↦ region f.val)
    (fun f ↦ ⟨isRegularOpen_interior_closure _, f.property⟩)
    (fun _ _ hfg ↦ (region_pair (fun h ↦ hfg (Subtype.ext h))).1)

end RegularOpenTree

/-- TBE-OP-11788. The remainder admits an almost disjoint family of noncompact regular
opens of cardinality two to the first uncountable cardinal. -/
public theorem remainderFamilyTwoPowAlephOne : RemainderFamilyTwoPowAlephOne := by
  have hle : continuum.{0} ≤ 2 ^ ℵ₁ := by
    rw [← two_power_aleph0]
    exact power_le_power_left two_ne_zero aleph0_lt_aleph_one.le
  rcases hle.eq_or_lt with h | h
  · rw [RemainderFamilyTwoPowAlephOne, ← h]
    exact RegularOpenTree.continuum_family
  exact RegularOpenTree.large_family h

/-- TBE-OP-11789, positive direction under the continuum hypothesis. -/
public theorem remainderFamilyTwoPowContinuum_of_ch (h : continuum.{0} = ℵ₁) :
    RemainderFamilyTwoPowContinuum := by
  unfold RemainderFamilyTwoPowContinuum
  rw [h]
  exact remainderFamilyTwoPowAlephOne

end TopologyByExample.OpenProblems.CondensedTopology
