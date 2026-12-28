/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalCodeClean
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06

/-!
# A common point for infinitely many open sets

Reflection gives an infinite family of compatible boxes in every uncountable
family of nonempty open sets. A cover isolating the distinguished points
therefore admits neither a point-finite refinement nor a point-star refinement.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.CodedSpaces

namespace Plain

variable {E : Prop} (s : System (cfg E))

/-- Caliber for any uncountable index set contained in the underlying set. -/
theorem caliber (A : Set Pt) (ha : ¬A.Countable) (U : Pt → Set Pt)
    (ho : ∀ x, IsOpen[s.space] (U x)) (hne : ∀ x, (U x).Nonempty) :
    ∃ z : Pt, ∃ y : ℕ → Pt, Injective y ∧ ∀ n, y n ∈ A ∧ z ∈ U (y n) := by
  classical
  choose R hr _hd hs hp hu using fun x => clean s (U x) (ho x) (hne x)
  choose w hw using fun x i => hp x i
  let F : Family := ⟨fun _ => A, fun _ => R, fun _ => id, fun _ => hr⟩
  let a := b (Classical.arbitrary Pt)
  obtain ⟨M, hm, hseed, hM⟩ := F.model {a} (countable_singleton _)
  obtain ⟨x, hx, hnew⟩ := not_subset.mp (show ¬ A ⊆ b ⁻¹' M from
    fun h => ha ((hm.preimage b_inj).mono h))
  have htype := hM a (hseed (mem_singleton _)) x hx hnew (by
    intro i t ht _ u e
    have h := ((hw x i t ht).2.trans e)
    rw [raw_none] at h
    contradiction)
  obtain ⟨C, hc, hsub, v, hv⟩ := F.pack M hm (fun _ => w)
  obtain ⟨y, hy, hpetal⟩ := hv _ htype
  obtain ⟨z, _, hcl, he⟩ := fresh s C hc (fun i => if i ∈ M then w x i else v i)
    ∅ countable_empty
  refine ⟨z, y, hy, fun n => ⟨(hpetal n).1.1, hu _ (s.lift (hs (y n)) z ?_)⟩⟩
  intro i t ht
  right
  let B := restrictBox (R x) M
  by_cases hi : i ∈ dom B
  · have eq : restrictBox (F.g a (y n)) (dom B) = B := (hpetal n).1.2
    have h : (i, t) ∈ B := eq ▸
      (show (i, t) ∈ restrictBox (F.g a (y n)) (dom B) from ⟨ht, hi⟩)
    have hm' : i ∈ M := h.2
    refine ⟨hcl i (hsub hm'), ?_⟩
    rw [he i (hsub hm'), ite_eq_left hm']
    exact hw x i _ h.1
  · obtain ⟨hiC, hiM, hval⟩ := (hpetal n).2 i (mem_dom ht) hi
    refine ⟨hcl i hiC, ?_⟩
    rw [he i hiC, ite_eq_right hiM, hval]
    exact hw (y n) i t ht

/-- Countable cellularity. -/
theorem ccc (S : Set (Set Pt)) (ho : ∀ U ∈ S, IsOpen[s.space] U ∧ U.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable := by
  classical
  choose x hx using fun U : S => (ho U U.property).2
  have hinj : Injective x := by
    intro U V he
    by_contra hn
    exact disjoint_left.mp (hd U.property V.property (fun e => hn (Subtype.ext e)))
      (hx U) (show x U ∈ V.val by rw [he]; exact hx V)
  let f (z : Pt) := if h : z ∈ range x then h.choose.val else univ
  have hf (z : Pt) : IsOpen[s.space] (f z) ∧ (f z).Nonempty := by
    unfold f
    split
    next h => exact ho _ h.choose.property
    · exact ⟨@isOpen_univ Pt s.space, univ_nonempty⟩
  have he (U : S) : f (x U) = U.val := by
    have h := mem_range_self U (f := x)
    simp only [f, dite_eq_left h, hinj h.choose_spec]
  have hc : (range x).Countable := by
    by_contra hn
    obtain ⟨z, y, hy, hm⟩ := caliber s _ hn f (fun z => (hf z).1) (fun z => (hf z).2)
    obtain ⟨U, hU⟩ := (hm 0).1
    obtain ⟨V, hV⟩ := (hm 1).1
    have huv : U.val ≠ V.val := by
      intro e
      exact hy.ne Nat.zero_ne_one (hU.symm.trans ((congrArg x (Subtype.ext e)).trans hV))
    exact disjoint_left.mp (hd U.property V.property huv)
      (show z ∈ U.val by rw [← he, hU]; exact (hm 0).2)
      (show z ∈ V.val by rw [← he, hV]; exact (hm 1).2)
  have h : (univ : Set S).Countable := (hc.preimage hinj).mono fun _ _ => mem_range_self _
  exact countable_univ_iff.mp h

private theorem cover :
    ∃ U : Set (Set Pt), (∀ u ∈ U, IsOpen[s.space] u) ∧ ⋃₀ U = univ ∧
      ∀ u ∈ U, (u ∩ D).Subsingleton := by
  choose V ho hx h using fun x => isolate s x ∅ countable_empty
  refine ⟨range V, forall_mem_range.mpr ho, eq_univ_of_forall fun x =>
    mem_sUnion.mpr ⟨_, mem_range_self x, hx x⟩, ?_⟩
  rintro _ ⟨x, rfl⟩ y hy z hz
  have e (a : Pt) (ha : a ∈ V x ∩ D) : a = x :=
    by_contra fun hn => (h x a ha.1 hn).2.1 ha.2
  exact (e y hy).trans (e z hz).symm

private theorem through (V : Set (Set Pt)) (ho : ∀ v ∈ V, IsOpen[s.space] v)
    (hc : ⋃₀ V = univ) : ∃ z, ∃ y : ℕ → Pt, ∃ W : ℕ → V, Injective y ∧
      ∀ n, y n ∈ D ∧ y n ∈ (W n).val ∧ z ∈ (W n).val := by
  choose U hu hm using fun x : Pt => mem_sUnion.mp (show x ∈ ⋃₀ V by rw [hc]; trivial)
  obtain ⟨z, y, hy, h⟩ := caliber s D large U (fun x => ho _ (hu x)) (fun x => ⟨x, hm x⟩)
  exact ⟨z, y, fun n => ⟨_, hu (y n)⟩, hy, fun n => ⟨(h n).1, hm _, (h n).2⟩⟩

/-- An open refinement of the distinguished cover cannot be point-finite. -/
theorem not_meta : ¬ @MetacompactSpace Pt s.space := by
  let := s.space
  intro h
  obtain ⟨U, ho, hc, hu⟩ := cover s
  obtain ⟨V, hv, hcov, hf, hsub⟩ := h.pointFinite_refinement U ho hc
  obtain ⟨z, y, W, hy, hw⟩ := through s V hv hcov
  have hinj : Injective W := by
    intro n m e
    obtain ⟨u, hmem, h⟩ := hsub _ (W m).property
    apply hy
    exact hu u hmem ⟨h (by rw [← e]; exact (hw n).2.1), (hw n).1⟩
      ⟨h (hw m).2.1, (hw m).1⟩
  exact infinite_range_of_injective hinj ((hf z).subset (range_subset_iff.mpr fun n => (hw n).2.2))

/-- A point-star must meet at least two distinguished points. -/
theorem not_full : ¬ @FullyT4Space Pt s.space := by
  let := s.space
  intro h
  obtain ⟨U, ho, hc, hu⟩ := cover s
  obtain ⟨V, hv, hcov, hs⟩ := h.pointStar_refinement U ho hc
  obtain ⟨z, y, W, hy, hw⟩ := through s V hv hcov
  obtain ⟨u, hmem, h⟩ := hs z
  have hm (n) : y n ∈ u ∩ D :=
    ⟨h _ (W n).property (hw n).2.2 (hw n).2.1, (hw n).1⟩
  exact hy.ne Nat.zero_ne_one (hu _ hmem (hm 0) (hm 1))

end Plain

/-- Extremal disconnectedness and perfect normality without metacompactness. -/
theorem op9932 : FrontierMined.Curated100Frontier9932 := by
  obtain ⟨s⟩ := system_exists (Plain.cfg True)
  exact ⟨Pt, s.space, Plain.extremal s trivial, s.perfect, Plain.not_meta s⟩

/-- Extremal disconnectedness and perfect normality without point-star refinements. -/
theorem op9189 : FrontierMined.Curated100Frontier9189 := by
  obtain ⟨s⟩ := system_exists (Plain.cfg True)
  exact ⟨Pt, s.space, Plain.extremal s trivial, s.perfect, Plain.not_full s⟩

/-- Countable cellularity and perfect normality without metacompactness. -/
theorem op7441 : FrontierMined.Curated100Frontier7441 := by
  obtain ⟨s⟩ := system_exists (Plain.cfg True)
  exact ⟨Pt, s.space, Plain.ccc s, s.perfect, Plain.not_meta s⟩

end TopologyByExample.OpenProblems.Resolved.CodedSpaces
