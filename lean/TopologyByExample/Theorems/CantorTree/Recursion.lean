/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorTree.Cantors
public import TopologyByExample.Theorems.CantorTree.Fresh
public import TopologyByExample.Theorems.CantorTree.Plan

/-!
# Choosing the common limit points and separating curves

At each stage we record one point and one curve. The perfect pieces around the core
points are shared by all stages, so their saturations cost one fixed meagre set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section
open Set Topology Cardinal
namespace TopologyByExample.MetricZFC
open MillerPlane Conj5Carrier

/-- Stages indexed by the initial ordinal of the continuum. -/
abbrev Idx := (continuum.{0}).ord.ToType

private theorem small (i : Idx) : #(Iio i) < continuum := by
  have hc : #Idx = continuum := Cardinal.mk_ord_toType _
  simpa only [hc] using Cardinal.mk_Iio_lt i (by simp [Idx])

private theorem enumerate {Y : Type} [Nonempty Y] (h : #Y ≤ continuum) :
    ∃ f : Idx → Y, Function.Surjective f := by
  have hc : #Idx = continuum := Cardinal.mk_ord_toType _
  obtain ⟨e⟩ := h.trans_eq hc.symm
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

variable (S : Scheme)

private structure Pair where
  r : carrier
  J : LocalCurve ((Subtype.val : carrier → ℝ × ℝ) '' S.D.points)
  good : S.good J

variable {S} (Q : Prepared S.D S.root)

private structure Valid (c : Coloring S.D.points) (R : Set carrier)
    {ι : Type} (old : ι → Pair S) (out : Pair S) : Prop where
  witness : ∃ C : CantorPiece S.D.points, C.points ⊆ insert out.r Q.points ∧
    Disjoint C.points c.deleted ∧ ColorWitness c C.points
  fresh : out.r ∈ S.D.points ∨
    (out.r ∉ Conj5Carrier.saturation Q.points ∧
      ∀ i, out.r ∉ composant (old i).r ∧ out.r.val ∉ (old i).J.curve)
  avoids : ∀ p ∈ insert out.r (range fun i ↦ (old i).r),
    p ∉ S.D.points → p.val ∉ out.J.curve
  color : (∀ p ∈ S.D.points, p.val ∈ out.J.curve → p ∈ R) ∨
    (∀ p ∈ S.D.points, p.val ∈ out.J.curve → p ∉ R)

private theorem nextPair (c : Coloring S.D.points) (R : Set carrier)
    {ι : Type} (hi : #ι < continuum) (old : ι → Pair S) :
    ∃ out, Valid Q c R old out := by
  let A := Conj5Carrier.saturation Q.points ∪ Conj5Carrier.saturation exceptionalSeed
  have hA : ComposantSaturated A := by
    intro p q hp hq
    exact hp.imp (fun h ↦ saturation_saturated _ h hq) (fun h ↦ saturation_saturated _ h hq)
  have hD : S.D.points ⊆ A := fun _ hx ↦ Or.inl (Conj5Carrier.subset_saturation _ (Q.sub hx))
  have hac : IsSigmaCompact A := by
    apply isSigmaCompact_of_isGδ_compl
    unfold A
    rw [compl_union]
    exact (isGδ_compl_of_isSigmaCompact Q.sigma).inter
      (isGδ_compl_of_isSigmaCompact (isSigmaCompact_saturation_countable countable_exceptionalSeed))
  have hH := residual S hi hA (Q.meagre.union (isMeagre_saturation_countable
    countable_exceptionalSeed)) hac
    (fun _ hx ↦ Or.inr (Conj5Carrier.subset_saturation _ hx))
    hD (fun i ↦ (old i).r) (fun i ↦ (old i).J) (fun i ↦ (old i).good) c.finite
  obtain ⟨x, hx⟩ := c.red_nonempty
  obtain ⟨y, hy⟩ := c.blue_nonempty
  obtain ⟨r, hr, hred, hblue⟩ := isPreconnected_closed_iff.mp hH
    (closure c.red) (closure c.blue) isClosed_closure isClosed_closure
    (by rw [← closure_union, c.colors_union, (S.D.dense.sdiff_finite c.finite).closure_eq]
        exact subset_univ _)
    ⟨x, Or.inl (c.red_subset hx), subset_closure hx⟩
    ⟨y, Or.inl ⟨hy.1, fun h ↦ hy.2 (Or.inl h)⟩, subset_closure hy⟩
  have hdel : r ∉ c.deleted := by
    rcases hr with h | h
    · exact h.2
    · exact fun h' ↦ h.1 (hD (c.deleted_subset h'))
  have hq : r ∈ S.D.points ∨ r ∉ Conj5Carrier.saturation Q.points :=
    hr.imp And.left fun h he ↦ h.1 (Or.inl he)
  have hcard : #↥(insert r (range fun i ↦ (old i).r)) < continuum :=
    Cardinal.mk_insert_le.trans_lt (add_lt_of_lt aleph0_le_continuum
      (mk_range_le.trans_lt hi) (one_lt_aleph0.trans_le aleph0_le_continuum))
  obtain ⟨J, hg, ha, hj⟩ := S.chooseCurve R _ hcard
  exact ⟨⟨r, J, hg⟩, Q.witness c ⟨hred, hblue⟩ hdel hq,
    hr.imp And.left (fun h ↦ ⟨fun he ↦ h.1 (Or.inl he), h.2⟩), ha, hj⟩

variable (c : Idx → Coloring S.D.points) (R : Idx → S.D.Subsets)

private def seq : Idx → Pair S :=
  wellFounded_lt.fix (C := fun _ : Idx ↦ Pair S) fun i old ↦
    (nextPair Q (c i) (R i).val (small i) (fun j ↦ old j.val j.property)).choose

private theorem seq_valid (i : Idx) :
    Valid Q (c i) (R i).val (fun j : Iio i ↦ seq Q c R j.val) (seq Q c R i) := by
  rw [seq, WellFounded.fix_eq]
  exact (nextPair Q (c i) (R i).val (small i)
    (fun j ↦ seq Q c R j.val)).choose_spec

private def points : Set carrier :=
  Q.points ∪ (range (fun i ↦ (seq Q c R i).r) \ S.D.points)

private theorem independent : ComposantIndependent (points Q c R) := by
  apply Q.independent.union_of_saturation
  · rintro _ ⟨⟨i, rfl⟩, hi⟩ _ ⟨⟨j, rfl⟩, hj⟩ hij
    rcases lt_trichotomy i j with h | rfl | h
    · exact False.elim ((((seq_valid Q c R j).fresh.resolve_left hj).2 ⟨i, h⟩).1 hij)
    · rfl
    · exact False.elim ((((seq_valid Q c R i).fresh.resolve_left hi).2 ⟨j, h⟩).1
        (mem_composant_symm hij))
  · rintro _ ⟨⟨⟨i, rfl⟩, hi⟩, h⟩
    exact False.elim (((seq_valid Q c R i).fresh.resolve_left hi).1 h)

private theorem trace (i : Idx) {p : carrier} (hp : p ∈ points Q c R)
    (hj : p.val ∈ (seq Q c R i).J.curve) : p ∈ S.D.points := by
  rcases hp with h | ⟨⟨j, rfl⟩, hn⟩
  · exact Q.avoids ⟨h, S.inside _ (seq Q c R i).good _ hj⟩
  rcases lt_trichotomy i j with h | rfl | h
  · exact False.elim ((((seq_valid Q c R j).fresh.resolve_left hn).2 ⟨i, h⟩).2 hj)
  · exact False.elim ((seq_valid Q c R i).avoids _ (mem_insert _ _) hn hj)
  · exact False.elim ((seq_valid Q c R i).avoids _ (Or.inr ⟨⟨j, h⟩, rfl⟩) hn hj)

private theorem common (hR : Function.Surjective R)
    {U V : Set carrier} (hu : U ⊆ points Q c R) (hv : V ⊆ points Q c R)
    (hU : IsPreconnected U) (hV : IsPreconnected V)
    (un : ¬U.Subsingleton) (vn : ¬V.Subsingleton) :
    (U ∩ V ∩ S.D.points).Nonempty := by
  have count (x : carrier) : (points Q c R ∩ composant x).Countable := by
    apply Set.Subsingleton.countable
    intro a ha b hb
    exact independent Q c R a ha.1 b hb.1
      (indecomposable_carrier.mem_composant_trans (mem_composant_symm ha.2) hb.2)
  obtain ⟨i, hi⟩ := hR ⟨U ∩ S.D.points, inter_subset_right⟩
  have sep := (seq Q c R i).J.separating_carrier
  have hc := (seq_valid Q c R i).color
  rw [hi] at hc
  rcases hc with hr | hb
  · obtain ⟨x, hx, hxv⟩ := sep.inter_nonempty hV
      (dense_of_countable_composant_intersections count hv hV vn)
    have hd := trace Q c R i (hv hxv) hx
    exact ⟨x, ⟨(hr x hd hx).1, hxv⟩, hd⟩
  · obtain ⟨x, hx, hxu⟩ := sep.inter_nonempty hU
      (dense_of_countable_composant_intersections count hu hU un)
    have hd := trace Q c R i (hu hxu) hx
    exact False.elim (hb x hd hx ⟨hxu, hd⟩)

/-- Simultaneously solve all punctured colourings and all core partitions. -/
theorem Scheme.exists_plan (S : Scheme) : ∃ p : Plan, ComposantIndependent p.points := by
  obtain ⟨Q⟩ := nonempty_prepared S.D S.closed_root S.meagre_root
  have := nonempty_coloring S.D
  have : Nonempty S.D.Subsets := ⟨⟨∅, empty_subset _⟩⟩
  obtain ⟨c, hc⟩ := enumerate (cardinal_coloring S.D)
  obtain ⟨R, hR⟩ := enumerate S.D.cardinal_subsets
  let M := points Q c R
  refine ⟨⟨S.D, M, fun _ h ↦ Or.inl (Q.sub h), ?_, ?_⟩, independent Q c R⟩
  · intro t
    obtain ⟨i, rfl⟩ := hc t
    obtain ⟨C, hC, hd, hw⟩ := (seq_valid Q c R i).witness
    refine ⟨C, hC.trans (insert_subset ?_ subset_union_left), hd, hw⟩
    by_cases h : (seq Q c R i).r ∈ S.D.points
    · exact Or.inl (Q.sub h)
    · exact Or.inr ⟨⟨i, rfl⟩, h⟩
  · intro U V hU hV un vn
    have sub (A : Set M) : Subtype.val '' A ⊆ M := by
      rintro _ ⟨x, _, rfl⟩
      exact x.property
    have ns (A : Set M) (h : ¬A.Subsingleton) : ¬(Subtype.val '' A).Subsingleton :=
      fun hs ↦ h fun _ hx _ hy ↦ Subtype.ext (hs (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
    obtain ⟨_, ⟨⟨x, hx, rfl⟩, ⟨y, hy, he⟩⟩, hd⟩ :=
      common Q c R hR (sub U) (sub V)
        (hU.image _ continuous_subtypeVal.continuousOn)
        (hV.image _ continuous_subtypeVal.continuousOn) (ns U un) (ns V vn)
    exact ⟨x, ⟨hx, Subtype.val_injective he ▸ hy⟩, hd⟩

end TopologyByExample.MetricZFC
