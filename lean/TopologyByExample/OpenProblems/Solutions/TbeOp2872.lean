/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Solutions.TbeOp2872.FreeProjections
public import TopologyByExample.OpenProblems.Solutions.TbeOp2872.LongOrder
public import Mathlib.Algebra.Order.Group.End

/-!
# A right `ω`-bounded Hausdorff paratopological group that is not left `ω`-bounded

Problem TBE-OP-2872 (Guran's Problem 10 in T. Banakh, M. Choban, I. Guran and I. Protasov,
*Some open problems in topological algebra*) asks whether every right `ω`-bounded paratopological
group (every neighbourhood `U` of the identity has `U * F = G` for some countable `F`) is left
`ω`-bounded (`F * U = G`). The answer is no, already for Hausdorff groups.

Let `L` be the lexicographic sum of `ω₁` copies of the rationals: a homogeneous linear order with
a countable coinitial subset in which every countable set is bounded above. Let `G` be the free
group on pairs `(e, n)` with `e` an order automorphism of `L` and `n` a natural number, acting on
`L` through the first coordinates. A basic neighbourhood of `g` fixes the image of `g` under the
projection onto the free group on a finite set of generators, and requires the action to move
finitely many given points of `L` no higher than `g` does. This topology is Hausdorff and
multiplication is jointly continuous. Downward movement can be undone from the right with
countably many correcting elements because `L` has countable coinitiality, while a cover by
countably many left translates of the neighbourhood `{u | u • p ≤ p}` would give a countable
cofinal subset of `L`.

The group is not regular, and the question for regular paratopological groups is not addressed
here. For the question as printed the answer is elementary.

The construction and proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean. No published source recording this answer was found. Not
claimed as new (it may well be known); not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Topology
open TopologyByExample.OpenProblems.SpmAndArxivSurveys

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2872

variable (L : Type) [LinearOrder L]

private abbrev Letter := (L ≃o L) × ℕ
private abbrev Words := FreeGroup (Letter L)

private def act : Words L →* (L ≃o L) := FreeGroup.lift Prod.fst

variable {L}

private def basic (g : Words L) (P : Finset L) (J : Finset (Letter L)) : Set (Words L) :=
  {h | project J h = project J g ∧ ∀ p ∈ P, act L h p ≤ act L g p}

private lemma basic_self (g : Words L) (P J) : g ∈ basic g P J :=
  ⟨rfl, fun _ _ => le_rfl⟩

private lemma basic_subset {g h : Words L} {P J} (hm : h ∈ basic g P J) :
    basic h P J ⊆ basic g P J :=
  fun _ hk => ⟨hk.1.trans hm.1, fun p hp => (hk.2 p hp).trans (hm.2 p hp)⟩

private instance wordsTopology : TopologicalSpace (Words L) where
  IsOpen U := ∀ g ∈ U, ∃ P J, basic g P J ⊆ U
  isOpen_univ := fun _ _ => ⟨∅, ∅, subset_univ _⟩
  isOpen_inter := by
    classical
    intro U V hu hv g hg
    obtain ⟨P, J, hp⟩ := hu g hg.1
    obtain ⟨Q, K, hq⟩ := hv g hg.2
    refine ⟨P ∪ Q, J ∪ K, fun t ht => ⟨hp ?_, hq ?_⟩⟩
    · exact ⟨project_eq_of_subset Finset.subset_union_left ht.1,
        fun p h => ht.2 p (Finset.mem_union_left _ h)⟩
    · exact ⟨project_eq_of_subset Finset.subset_union_right ht.1,
        fun p h => ht.2 p (Finset.mem_union_right _ h)⟩
  isOpen_sUnion := by
    rintro S hS g ⟨U, hu, hg⟩
    obtain ⟨P, J, hPJ⟩ := hS U hu g hg
    exact ⟨P, J, hPJ.trans (subset_sUnion_of_mem hu)⟩

private lemma isOpen_basic (g : Words L) (P J) : IsOpen (basic g P J) :=
  fun _ h => ⟨P, J, basic_subset h⟩

private instance wordsT2 : T2Space (Words L) where
  t2 x y hxy := by
    obtain ⟨J, hJ⟩ := exists_project_ne hxy
    exact ⟨_, _, isOpen_basic x ∅ J, isOpen_basic y ∅ J, basic_self .., basic_self ..,
      Set.disjoint_left.mpr fun _ hx hy => hJ (hx.1.symm.trans hy.1)⟩

private lemma para : IsParatopologicalGroup (Words L) := by
  classical
  apply continuous_def.mpr
  intro U hu
  apply isOpen_prod_iff.mpr
  intro g h hmul
  obtain ⟨P, J, hPJ⟩ := hu (g * h) hmul
  refine ⟨_, _, isOpen_basic g (P.image (act L h)) J, isOpen_basic h P J,
    basic_self .., basic_self .., ?_⟩
  rintro ⟨s, t⟩ ⟨hs, ht⟩
  apply hPJ
  refine ⟨by simp [map_mul, hs.1, ht.1], ?_⟩
  intro p hp
  simp only [map_mul, RelIso.mul_apply]
  exact ((act L s).monotone (ht.2 p hp)).trans (hs.2 _ (Finset.mem_image_of_mem _ hp))

private lemma lift_move
    (homog : ∀ x y : L, ∃ e : L ≃o L, e x = y) (J : Finset (Letter L))
    (w : FreeGroup J) (c m : L) : ∃ a : Words L, project J a = w ∧ act L a c = m := by
  classical
  let b : Words L := FreeGroup.map Subtype.val w
  obtain ⟨e, he⟩ := homog (act L b c) m
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset (J.image Prod.snd)
  have hJ : (e, n) ∉ J := fun h => hn (Finset.mem_image_of_mem _ h)
  refine ⟨FreeGroup.of (e, n) * b, ?_, ?_⟩
  · simp [project_of_notMem hJ, b, project_include]
  · simpa [act] using he

private lemma rightBounded [Nonempty L] (homog : ∀ x y : L, ∃ e : L ≃o L, e x = y)
    (coi : ∃ C : Set L, C.Countable ∧ ∀ x : L, ∃ c ∈ C, c ≤ x) :
    IsRightOmegaBounded (Words L) := by
  classical
  intro U hu h1
  obtain ⟨P, J, hPJ⟩ := hu 1 h1
  let S := insert (Classical.arbitrary L) P
  have hS : S.Nonempty := Finset.insert_nonempty ..
  let m := S.min' hS
  let M := S.max' hS
  obtain ⟨C, hC, hc⟩ := coi
  have := hC.to_subtype
  choose a ha hm using fun q : FreeGroup J × C => lift_move homog J q.1 q.2.val M
  refine ⟨range a, countable_range a, ?_⟩
  intro g
  obtain ⟨c, hcC, hcg⟩ := hc ((act L g).symm m)
  let q : FreeGroup J × C := (project J g, ⟨c, hcC⟩)
  refine ⟨a q, mem_range_self q, g * (a q)⁻¹, hPJ ⟨?_, ?_⟩, by group⟩
  · simp [ha, q]
  · intro p hp
    have hpS : p ∈ S := Finset.mem_insert_of_mem hp
    have hpa : (act L (a q)).symm p ≤ c := by
      apply (act L (a q)).le_iff_le.mp
      rw [OrderIso.apply_symm_apply]
      exact (S.le_max' p hpS).trans_eq (hm q).symm
    change act L (g * (a q)⁻¹) p ≤ act L 1 p
    simp only [map_mul, map_inv, map_one, RelIso.mul_apply, RelIso.one_apply]
    change act L g ((act L (a q)).symm p) ≤ p
    apply ((act L g).monotone (hpa.trans hcg)).trans
    simpa [m] using S.min'_le p hpS

private lemma not_leftBounded [Nonempty L] (homog : ∀ x y : L, ∃ e : L ≃o L, e x = y)
    (cf : ∀ S : Set L, S.Countable → ∃ x : L, ∀ s ∈ S, s < x) :
    ¬ IsLeftOmegaBounded (Words L) := by
  classical
  intro left
  let p := Classical.arbitrary L
  obtain ⟨F, hF, hcov⟩ := left _ (isOpen_basic (1 : Words L) {p} ∅) (basic_self ..)
  obtain ⟨x, hx⟩ := cf _ (hF.image fun a => act L a p)
  obtain ⟨e, he⟩ := homog p x
  obtain ⟨a, ha, u, hu, hprod⟩ := hcov (FreeGroup.of (e, 0))
  have hp := hu.2 p (Finset.mem_singleton_self p)
  have hle := (act L a).monotone hp
  have heq : act L a (act L u p) = x := by
    rw [← RelIso.mul_apply, ← map_mul, ← hprod]
    simpa [act] using he
  rw [heq, map_one, RelIso.one_apply] at hle
  exact (hx _ (mem_image_of_mem _ ha)).not_ge hle

/-- Right countable boundedness does not force left countable boundedness for a Hausdorff
paratopological group. -/
theorem disproved : ¬ BanakhGuranRightOmegaBoundedParatopGroupIsLeftOmegaBounded := by
  intro h
  obtain ⟨L, _, hL, homog, coi, cf⟩ := exists_asymmetric_order
  exact not_leftBounded homog cf (h (Words L) para (rightBounded homog coi))

end TopologyByExample.OpenProblems.Solutions.TbeOp2872
