/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedPart03

/-!
# Reusable Cantor sets for the metric biconnected carrier

A countable family of perfect pieces supplies the compact parts of all colour witnesses.
Only one extra limit point need be inserted for each colouring.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Metric

namespace TopologyByExample.MetricZFC

open MillerPlane Conj5Carrier

/-- A composant transversal with a prepared Cantor neighbourhood at each core point. -/
structure Prepared (D : Core) (B : Set carrier) where
  /-- The union of the prepared pieces. -/
  points : Set carrier
  /-- The core is covered. -/
  sub : D.points ⊆ points
  /-- Distinct points belong to distinct composants. -/
  independent : ComposantIndependent points
  /-- The union of the used composants is meagre. -/
  meagre : IsMeagre (Conj5Carrier.saturation points)
  /-- The union of the used composants is sigma-compact. -/
  sigma : IsSigmaCompact (Conj5Carrier.saturation points)
  /-- Only the core may meet the fixed obstacle. -/
  avoids : points ∩ B ⊆ D.points
  /-- Each core point lies in a perfect compact piece with dense core trace. -/
  piece : ∀ x ∈ D.points, ∃ C : CantorPiece D.points, x ∈ C.points ∧ C.points ⊆ points

private theorem addPiece (D : Core) {B : Set carrier} (hB : IsClosed B)
    (hBm : IsMeagre B) (d : D.points) {ι : Type} [Countable ι]
    (old : ι → CantorPiece D.points) :
    ∃ C : CantorPiece D.points, d.val ∈ C.points ∧ C.points ∩ B ⊆ D.points ∧
      ∀ i, C.points ∩ Conj5Carrier.saturation (old i).points ⊆ D.points := by
  let A := B ∪ (Conj5Carrier.saturation D.points ∪ ⋃ i, Conj5Carrier.saturation (old i).points)
  have hAc : IsGδ Aᶜ := by
    unfold A
    rw [compl_union, compl_union, compl_iUnion]
    exact hB.isOpen_compl.isGδ.inter
      ((isGδ_compl_of_isSigmaCompact (isSigmaCompact_saturation_countable D.countable)).inter
        (IsGδ.iInter fun i ↦ isGδ_compl_of_isSigmaCompact
          (isSigmaCompact_saturation_compact (old i).compact)))
  have hAm : IsMeagre A := hBm.union
    ((isMeagre_saturation_countable D.countable).union (isMeagre_iUnion fun i ↦ (old i).meagre))
  have hd : ({d.val} : Set carrier) ⊆ D.points := singleton_subset_iff.mpr d.property
  obtain ⟨C, hCn, hCc, hCp, hCt, hTC, _, hCD, hCi, hCA, hCm, _⟩ :=
    Conj5Cantor.exists_relative_composant_cantor indecomposable_carrier
      D.dense isCompact_singleton (countable_singleton d.val) (singleton_nonempty _)
      isOpen_univ (subset_univ _) hAc hAm (inter_subset_left.trans hd)
      (D.independent.mono (union_subset Subset.rfl hd))
  have hCind := D.independent.union_of_saturation (C := C) hCi
    (fun _ hx ↦ hCA ⟨hx.1, Or.inr (Or.inl hx.2)⟩)
  exact ⟨⟨C, hCn, hCc, hCp, hCt, hCD, hCind, hCm⟩, hTC rfl,
    fun _ hx ↦ hCA ⟨hx.1, Or.inl hx.2⟩,
    fun i _ hx ↦ hCA ⟨hx.1, Or.inr (Or.inr (mem_iUnion.mpr ⟨i, hx.2⟩))⟩⟩

/-- Prepare countably many pieces using only countable avoidance. -/
theorem nonempty_prepared (D : Core) {B : Set carrier} (hB : IsClosed B)
    (hBm : IsMeagre B) : Nonempty (Prepared D B) := by
  have : Countable D.points := D.countable
  have : Nonempty D.points := D.dense.nonempty.to_subtype
  obtain ⟨b, hb⟩ := exists_surjective_nat D.points
  let step (n : ℕ) (old : ∀ m, m < n → CantorPiece D.points) :=
    addPiece D hB hBm (b n) (fun i : Iio n ↦ old i.val i.property)
  let f : ℕ → CantorPiece D.points := Nat.lt_wfRel.wf.fix fun n old ↦ (step n old).choose
  have hf (n : ℕ) : (b n).val ∈ (f n).points ∧ (f n).points ∩ B ⊆ D.points ∧
      ∀ i < n, (f n).points ∩ Conj5Carrier.saturation (f i).points ⊆ D.points := by
    have he : f n = (step n (fun i _ ↦ f i)).choose := WellFounded.fix_eq _ _ n
    rw [he]
    obtain ⟨hd, hC, hold⟩ := (step n (fun i _ ↦ f i)).choose_spec
    exact ⟨hd, hC, fun i hi ↦ hold ⟨i, hi⟩⟩
  let S := ⋃ n, (f n).points
  have hcover (d : carrier) (hd : d ∈ D.points) : ∃ n, d ∈ (f n).points := by
    obtain ⟨n, hn⟩ := hb ⟨d, hd⟩
    exact ⟨n, by simpa only [hn] using (hf n).1⟩
  have hsat : Conj5Carrier.saturation S = ⋃ n, Conj5Carrier.saturation (f n).points := by
    ext x
    simp only [Conj5Carrier.saturation, S, mem_iUnion]
    constructor
    · rintro ⟨p, ⟨i, hp⟩, hx⟩
      exact ⟨i, p, hp, hx⟩
    · rintro ⟨i, p, hp, hx⟩
      exact ⟨p, ⟨i, hp⟩, hx⟩
  have hpair (m n : ℕ) (hmn : m ≤ n) (x) (hx : x ∈ (f m).points)
      (y) (hy : y ∈ (f n).points) (hxy : y ∈ composant x) : x = y := by
    rcases hmn.eq_or_lt with rfl | hlt
    · exact (f m).independent x (Or.inr hx) y (Or.inr hy) hxy
    · have hd := (hf n).2.2 m hlt ⟨hy, mem_iUnion₂.mpr ⟨x, hx, hxy⟩⟩
      exact (f m).independent x (Or.inr hx) y (Or.inl hd) hxy
  refine ⟨⟨S, fun d hd ↦ mem_iUnion.mpr (hcover d hd), ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro x hx y hy hxy
    obtain ⟨m, hm⟩ := mem_iUnion.mp hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    rcases le_total m n with h | h
    · exact hpair m n h x hm y hn hxy
    · exact (hpair n m h y hn x hm (mem_composant_symm hxy)).symm
  · rw [hsat]
    exact isMeagre_iUnion fun i ↦ (f i).meagre
  · rw [hsat]
    exact isSigmaCompact_iUnion _ fun i ↦ isSigmaCompact_saturation_compact (f i).compact
  · intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx.1
    exact (hf i).2.1 ⟨hi, hx.2⟩
  · intro d hd
    obtain ⟨i, hi⟩ := hcover d hd
    exact ⟨f i, hi, subset_iUnion (fun n ↦ (f n).points) i⟩

variable {D : Core} {B : Set carrier}

private theorem Prepared.enlarge (Q : Prepared D B) {d : carrier} (hd : d ∈ D.points)
    {U : Set carrier} (hU : IsOpen U) (hdu : d ∈ U) :
    ∃ F : Set carrier, d ∈ F ∧ Perfect F ∧ F ⊆ Q.points ∩ U ∧ F ⊆ closure (D.points ∩ F) := by
  obtain ⟨C, hdC, hCQ⟩ := Q.piece d hd
  obtain ⟨V, hV, hdV, hVU, _⟩ := exists_open_between_and_isCompact_closure isCompact_singleton
    hU (singleton_subset_iff.mpr hdu)
  refine ⟨closure (V ∩ C.points), subset_closure ⟨hdV rfl, hdC⟩,
    (C.perfect.preperfect.open_inter hV).perfect_closure, ?_, ?_⟩
  · exact subset_inter ((closure_minimal inter_subset_right C.compact.isClosed).trans hCQ)
      ((closure_mono inter_subset_left).trans hVU)
  · apply closure_minimal _ isClosed_closure
    intro x hx
    apply closure_mono _ (hV.inter_closure (t := D.points ∩ C.points)
      ⟨hx.1, C.dense_trace hx.2⟩)
    exact fun y hy ↦ ⟨hy.2.1, subset_closure ⟨hy.1, hy.2.2⟩⟩

private theorem Prepared.thicken (Q : Prepared D B) {P : Set carrier} (hP : IsClosed P)
    {r : carrier} (hp : r ∉ P) (a : ℕ → carrier) (ha : ∀ n, a n ∈ D.points \ P)
    (har : Tendsto a atTop (𝓝 r)) :
    ∃ F : Set carrier, r ∈ F ∧ (∀ n, a n ∈ F) ∧ Perfect F ∧
      F ⊆ insert r Q.points \ P ∧ F ⊆ closure (D.points ∩ F) := by
  let ε (n : ℕ) := 1 / ((n : ℝ) + 1)
  have hε (n : ℕ) : 0 < ε n := by unfold ε; positivity
  have hεlim : Tendsto ε atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  choose C haC hCp hCU hCD using fun n ↦ Q.enlarge (ha n).1
    (hP.isOpen_compl.inter (show IsOpen (ball (a n) (ε n)) from isOpen_ball))
      ⟨(ha n).2, mem_ball_self (hε n)⟩
  let F := ⋃ n, C n
  have haF (n : ℕ) : a n ∈ F := mem_iUnion.mpr ⟨n, haC n⟩
  have hFp : Preperfect F := by
    apply preperfect_iff_nhds.mpr
    intro x hx U hU
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨y, ⟨hyU, hyC⟩, hyx⟩ := preperfect_iff_nhds.mp (hCp i).preperfect x hi U hU
    exact ⟨y, ⟨hyU, mem_iUnion.mpr ⟨i, hyC⟩⟩, hyx⟩
  refine ⟨closure F, mem_closure_of_tendsto har (Eventually.of_forall haF),
    fun n ↦ subset_closure (haF n), hFp.perfect_closure, ?_, ?_⟩
  · intro x hx
    by_cases he : x = r
    · subst x
      exact ⟨mem_insert _ _, hp⟩
    let δ := dist x r / 2
    have hδ : 0 < δ := half_pos (dist_pos.mpr he)
    have hlim : Tendsto (fun n ↦ ε n + dist (a n) r) atTop (𝓝 0) := by
      simpa using hεlim.add (har.dist (tendsto_const_nhds (x := r)))
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hlim.eventually (gt_mem_nhds hδ))
    have hsub : F ⊆ (⋃ n ∈ Iio N, C n) ∪ closedBall r δ := by
      intro y hy
      obtain ⟨n, hn⟩ := mem_iUnion.mp hy
      rcases lt_or_ge n N with h | h
      · exact Or.inl (mem_iUnion₂.mpr ⟨n, h, hn⟩)
      · exact Or.inr (mem_closedBall.mpr ((dist_triangle y (a n) r).trans
          ((add_le_add_left (mem_ball.mp (hCU n hn).2.2).le _).trans (hN n h).le)))
    rcases closure_minimal hsub (((finite_Iio N).isClosed_biUnion
      fun n _ ↦ (hCp n).isClosed).union isClosed_closedBall) hx with hx | hx
    · obtain ⟨n, _, hn⟩ := mem_iUnion₂.mp hx
      exact ⟨Or.inr (hCU n hn).1, (hCU n hn).2.1⟩
    · exact False.elim ((half_lt_self (dist_pos.mpr he)).not_ge (mem_closedBall.mp hx))
  · apply closure_minimal _ isClosed_closure
    intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    apply closure_mono _ (hCD n hn)
    exact fun y hy ↦ ⟨hy.1, subset_closure (mem_iUnion.mpr ⟨n, hy.2⟩)⟩

/-- Two small thickenings around sequences in the core form a compact colour witness. -/
theorem Prepared.witness (Q : Prepared D B) (c : Coloring D.points) {r : carrier}
    (hr : r ∈ closure c.red ∩ closure c.blue) (hp : r ∉ c.deleted)
    (hf : r ∈ D.points ∨ r ∉ Conj5Carrier.saturation Q.points) :
    ∃ C : CantorPiece D.points, C.points ⊆ insert r Q.points ∧
      Disjoint C.points c.deleted ∧ ColorWitness c C.points := by
  obtain ⟨a, ha, har⟩ := mem_closure_iff_seq_limit.mp hr.1
  obtain ⟨b, hb, hbr⟩ := mem_closure_iff_seq_limit.mp hr.2
  obtain ⟨U, hrU, haU, hUp, hUs, hUd⟩ :=
    Q.thicken c.finite.isClosed hp a (fun n ↦ c.red_subset (ha n)) har
  obtain ⟨V, _, hbV, hVp, hVs, hVd⟩ :=
    Q.thicken c.finite.isClosed hp b (fun n ↦ ⟨(hb n).1, fun h ↦ (hb n).2 (Or.inl h)⟩) hbr
  have hsub := union_subset hUs hVs
  have hC : U ∪ V ⊆ insert r Q.points := hsub.trans sdiff_subset
  have hI : ComposantIndependent (insert r Q.points) := by
    rcases hf with h | h
    · rw [insert_eq_of_mem (Q.sub h)]
      exact Q.independent
    exact Q.independent.insert fun x hx hx' ↦ h (mem_iUnion₂.mpr ⟨x, hx, hx'⟩)
  have hM : IsMeagre (Conj5Carrier.saturation (U ∪ V)) := by
    apply ((isMeagre_saturation_countable (countable_singleton r)).union Q.meagre).mono
    intro x hx
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hx
    rcases hC hy with rfl | h
    · exact Or.inl (mem_iUnion₂.mpr ⟨_, rfl, hxy⟩)
    · exact Or.inr (mem_iUnion₂.mpr ⟨_, h, hxy⟩)
  have hP : Perfect (U ∪ V) := by
    refine ⟨hUp.isClosed.union hVp.isClosed, preperfect_iff_nhds.mpr ?_⟩
    rintro x (hx | hx) W hW
    · obtain ⟨y, ⟨hy, hyU⟩, hxy⟩ := preperfect_iff_nhds.mp hUp.preperfect x hx W hW
      exact ⟨y, ⟨hy, Or.inl hyU⟩, hxy⟩
    · obtain ⟨y, ⟨hy, hyV⟩, hxy⟩ := preperfect_iff_nhds.mp hVp.preperfect x hx W hW
      exact ⟨y, ⟨hy, Or.inr hyV⟩, hxy⟩
  have hT := Conj5Cantor.isTotallyDisconnected_of_composant_independent hP.isClosed
    (fun he ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty
      ((hM.mono (Conj5Carrier.subset_saturation _)) |>.mono he.ge)) (hI.mono hC)
  have hD : U ∪ V ⊆ closure (D.points ∩ (U ∪ V)) := by
    rw [inter_union_distrib_left, closure_union]
    exact union_subset_union hUd hVd
  refine ⟨⟨U ∪ V, ⟨r, Or.inl hrU⟩, hP.isClosed.isCompact, hP, hT, hD,
    hI.mono (union_subset (Q.sub.trans (subset_insert _ _)) hC), hM⟩,
    hC, disjoint_left.mpr (fun x hx ↦ (hsub hx).2), ?_⟩
  exact ⟨r, a, b, Or.inl hrU, fun n ↦ ⟨ha n, Or.inl (haU n)⟩,
    fun n ↦ ⟨hb n, Or.inr (hbV n)⟩, har, hbr⟩

end TopologyByExample.MetricZFC
