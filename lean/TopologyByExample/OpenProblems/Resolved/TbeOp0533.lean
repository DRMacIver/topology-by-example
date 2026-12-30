/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.Axioms.Independence.Constructibility
import TopologyByExample.OpenProblems.Resolved.KurepaGuessing

/-!
# A covering tree with no countable branch cover

Under constructibility, use the space of Alan Dow, *A new Lindelöf space with points
Gδ*, Theorem 1.3. Short nodes are retained unless guessed, and each full branch is
replaced by a Cantor fibre. A point outside the fibre is labelled by the first club
cut at which its prefix fails. Complements of binary cones give Tall's covering tree
directly.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0533

open Set Order Topology Filter
open scoped Cardinal
open OmegaOne

private abbrev W := OmegaOne
private abbrev B := Set W
private abbrev K := ℕ → Bool

private structure Guess where
  G : W → Set B
  count : ∀ i, (G i).Countable
  C : B → Set W
  club : ∀ A, IsClub (C A)
  good : ∀ A, ∀ i ∈ C A, A ∩ Iio i ∈ G i

private inductive Pt (D : Guess)
  | low (i : W) (A : B) (hi : ⊥ < i) (ha : A ⊆ Iio i) (hg : A ∉ D.G i)
  | high (A : B) (z : K)

open Pt

variable {D : Guess}

private def bits : Pt D → B
  | low _ A _ _ _ => A
  | high A _ => A

private def live (j : W) : Pt D → Prop
  | low i _ _ _ _ => j < i
  | high _ _ => True

private theorem anti {x : Pt D} {i j : W} (h : i ≤ j) (hx : live j x) : live i x := by
  cases x with
  | low => exact h.trans_lt hx
  | high => trivial

private def cone (A : B) (i : W) : Set (Pt D) :=
  {x | live i x ∧ ∀ j ≤ i, j ∈ bits x ↔ j ∈ A}

private theorem sub {A : B} {i j : W} (h : i ≤ j) :
    cone (D := D) A j ⊆ cone A i :=
  fun _ hx ↦ ⟨anti h hx.1, fun k hk ↦ hx.2 k (hk.trans h)⟩

private theorem transfer {A T : B} {i : W} (h : ∀ j ≤ i, j ∈ A ↔ j ∈ T) :
    cone (D := D) A i ⊆ cone T i :=
  fun _ hx ↦ ⟨hx.1, fun j hj ↦ (hx.2 j hj).trans (h j hj)⟩

private def fits (A : B) (i : W) (x : Pt D) := ∀ j < i, x ∈ cone A j

private def stop (A : B) (i : W) : Set (Pt D) :=
  {x | fits A i x → ¬ live i x}

private theorem high_mem (A : B) (z : K) (i : W) :
    high (D := D) A z ∈ cone A i := ⟨trivial, fun _ _ ↦ Iff.rfl⟩

private theorem low_mem {A : B} {i : W} {hi ha} {hg : A ∉ D.G i} :
    fits A i (low (D := D) i A hi ha hg) :=
  fun _ hj ↦ ⟨hj, fun _ _ ↦ Iff.rfl⟩

private def code : W ↪ K := by
  have hc : Cardinal.mk W = ℵ₁ := by
    change Cardinal.mk (Ordinal.omega 1).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  apply Classical.choice
  rw [← Cardinal.le_def, hc, Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat,
    Cardinal.lift_id, Cardinal.lift_id]
  exact Cardinal.aleph_one_le_iff.mpr Cardinal.aleph0_lt_continuum

private def fails (A : B) (x : Pt D) := {i ∈ D.C A | ¬ fits A i x}

private def colour (A : B) (x : Pt D) : K := by
  classical
  exact if (fails A x).Nonempty then code (sInf (fails A x)) else
    match x with
    | low .. => default
    | high _ z => z

private theorem same_colour (A : B) (z : K) :
    colour A (high (D := D) A z) = z := by
  have h : ¬ (fails A (high (D := D) A z)).Nonempty :=
    fun ⟨_, _, hn⟩ ↦ hn fun i _ ↦ high_mem _ _ _
  simp [colour, h]

private instance : TopologicalSpace (Pt D) where
  IsOpen U :=
    (∀ i A hi ha hg, low i A hi ha hg ∈ U →
      ∃ j < i, cone A j ∩ stop A i ⊆ U) ∧
    (∀ A z, high A z ∈ U →
      ∃ (i : W) (V : Set K), V ∈ 𝓝 z ∧ cone A i ∩ colour A ⁻¹' V ⊆ U)
  isOpen_univ := ⟨fun _ _ hi _ _ _ ↦ ⟨⊥, hi, subset_univ _⟩,
    fun _ _ _ ↦ ⟨⊥, univ, univ_mem, subset_univ _⟩⟩
  isOpen_inter _ _ hu hv := by
    constructor
    · rintro i A hi ha hg ⟨h, g⟩
      obtain ⟨j, hj, hU⟩ := hu.1 i A hi ha hg h
      obtain ⟨k, hk, hV⟩ := hv.1 i A hi ha hg g
      exact ⟨max j k, max_lt hj hk, fun _ hx ↦
        ⟨hU ⟨sub (le_max_left _ _) hx.1, hx.2⟩, hV ⟨sub (le_max_right _ _) hx.1, hx.2⟩⟩⟩
    · rintro A z ⟨h, g⟩
      obtain ⟨j, V, hj, hU⟩ := hu.2 A z h
      obtain ⟨k, W', hk, hV⟩ := hv.2 A z g
      exact ⟨max j k, V ∩ W', inter_mem hj hk, fun _ hx ↦
        ⟨hU ⟨sub (le_max_left _ _) hx.1, hx.2.1⟩, hV ⟨sub (le_max_right _ _) hx.1, hx.2.2⟩⟩⟩
  isOpen_sUnion _ h := by
    constructor
    · rintro i A hi ha hg ⟨U, hU, hx⟩
      obtain ⟨j, hj, ht⟩ := (h U hU).1 i A hi ha hg hx
      exact ⟨j, hj, ht.trans (subset_sUnion_of_mem hU)⟩
    · rintro A z ⟨U, hU, hx⟩
      obtain ⟨i, V, hv, ht⟩ := (h U hU).2 A z hx
      exact ⟨i, V, hv, ht.trans (subset_sUnion_of_mem hU)⟩

private theorem cone_open (A : B) (i : W) : IsOpen (cone (D := D) A i) := by
  constructor
  · exact fun _ _ _ _ _ hx ↦ ⟨i, hx.1, fun _ hy ↦ transfer hx.2 hy.1⟩
  · exact fun _ _ hx ↦ ⟨i, univ, univ_mem, fun _ hy ↦ transfer hx.2 hy.1⟩

private theorem cone_closed (A : B) (i : W) : IsClosed (cone (D := D) A i) := by
  apply isOpen_compl_iff.mp
  constructor
  · intro d T hd hT hg hx
    by_cases h : ∃ j < d, j ≤ i ∧ ¬ (j ∈ T ↔ j ∈ A)
    · obtain ⟨j, hj, hji, ht⟩ := h
      exact ⟨j, hj, fun _ hy hc ↦ ht ((hy.1.2 j le_rfl).symm.trans (hc.2 j hji))⟩
    have he (j : W) (hj : j < d) (hji : j ≤ i) : j ∈ T ↔ j ∈ A :=
      Classical.byContradiction fun he ↦ h ⟨j, hj, hji, he⟩
    have hdi : d ≤ i := le_of_not_gt fun hi ↦ hx ⟨hi, fun j hj ↦ he j (hj.trans_lt hi) hj⟩
    refine ⟨⊥, hd, fun _ hy hc ↦ hy.2 (fun j hj ↦ ?_) (anti hdi hc.1)⟩
    exact ⟨anti (hj.le.trans hdi) hc.1, fun k hk ↦
      (hc.2 k (hk.trans (hj.le.trans hdi))).trans
        (he k (hk.trans_lt hj) (hk.trans (hj.le.trans hdi))).symm⟩
  · intro T z hx
    exact ⟨i, univ, univ_mem, fun _ hy hc ↦ hx ⟨trivial, fun j hj ↦
      (hy.1.2 j hj).symm.trans (hc.2 j hj)⟩⟩

private theorem not_fits_open (A : B) (i : W) :
    IsOpen {x : Pt D | ¬ fits A i x} := by
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨j, hj⟩ := not_forall.mp (show ¬ fits A i x from hx)
  obtain ⟨hji, hj⟩ := not_imp.mp hj
  exact mem_of_superset ((cone_closed A j).isOpen_compl.mem_nhds hj)
    (fun _ hy h ↦ hy (h j hji))

private theorem end_eq {A : B} {i : W} {x : Pt D} (h : fits A i x) (hs : ¬ live i x) :
    ∃ (hi : ⊥ < i) (ha : A ∩ Iio i ⊆ Iio i) (hg : A ∩ Iio i ∉ D.G i),
      x = low i (A ∩ Iio i) hi ha hg := by
  cases x with
  | high => exact (hs trivial).elim
  | low d T hd hT hg =>
    have he : d = i := le_antisymm (not_lt.mp hs)
      (le_of_not_gt fun hj ↦ lt_irrefl d (h d hj).1)
    subst d
    have he : T = A ∩ Iio i := by
      ext j
      exact ⟨fun hj ↦ ⟨((h j (hT hj)).2 j le_rfl).mp hj, hT hj⟩,
        fun hj ↦ ((h j hj.2).2 j le_rfl).mpr hj.1⟩
    subst T
    exact ⟨hd, hT, hg, rfl⟩

private theorem colour_local {A : B} {x : Pt D} (hn : (fails A x).Nonempty) :
    ∀ᶠ y in 𝓝 x, colour A y = colour A x := by
  let d := sInf (fails A x)
  have hd : d ∈ fails A x := csInf_mem hn
  let S := D.C A ∩ Iio d
  have hp (j : W) (hj : j ∈ S) : fits A j x :=
    Classical.byContradiction fun hf ↦ (not_lt.mpr
      (csInf_le (OrderBot.bddBelow _) (show j ∈ fails A x from ⟨hj.1, hf⟩))) hj.2
  have aux : ∀ᶠ y in 𝓝 x, ∀ j ∈ S, fits A j y := by
    rcases S.eq_empty_or_nonempty with hS | hS
    · simp [hS]
    let b := sSup S
    have hb : IsLUB S b := isLUB_csSup hS ⟨d, fun _ hj ↦ (mem_Iio.mp hj.2).le⟩
    have hC : b ∈ D.C A := (D.club A).dirSupClosed inter_subset_left hS
      (by
          intro j hj k hk
          exact ⟨max j k, max_rec' (· ∈ S) hj hk, le_max_left _ _, le_max_right _ _⟩)
      hb
    have hf : fits A b x := by
      intro j hj
      obtain ⟨k, hk, hjk⟩ := (lt_isLUB_iff hb).mp hj
      exact hp k hk j hjk
    have hl : live b x := by
      by_contra he
      obtain ⟨_, _, hg, _⟩ := end_eq hf he
      exact hg (D.good A b hC)
    filter_upwards [(cone_open (bits x) b).mem_nhds
      (show x ∈ cone (bits x) b from ⟨hl, fun _ _ ↦ Iff.rfl⟩)] with y hy j hj k hk
    have hkb : k < b := hk.trans_le (hb.1 hj)
    exact ⟨anti hkb.le hy.1, fun l h ↦
      (hy.2 l (h.trans hkb.le)).trans ((hf k hkb).2 l h)⟩
  filter_upwards [aux, (not_fits_open A d).mem_nhds hd.2] with y hy h
  have hy' : d ∈ fails A y := ⟨hd.1, h⟩
  have he : sInf (fails A y) = d := by
    refine (csInf_le (OrderBot.bddBelow _) hy').antisymm (le_csInf ⟨_, hy'⟩ ?_)
    intro j hj
    exact le_of_not_gt fun hlt ↦ hj.2 (hy j ⟨hj.1, hlt⟩)
  simp [colour, hn, show (fails A y).Nonempty from ⟨_, hy'⟩, he, d]

private theorem high_eq {A : B} {x : Pt D} (h : ¬ (fails A x).Nonempty) :
    ∃ z, x = high A z := by
  have hf (i : W) : x ∈ cone A i := by
    obtain ⟨j, hj, hij⟩ := (D.club A).isCofinal (succ i)
    by_contra hn
    exact h ⟨j, hj, fun hh ↦ hn (hh i ((lt_succ i).trans_le hij))⟩
  cases x with
  | low i => exact (lt_irrefl i (hf i).1).elim
  | high T z =>
    have he : T = A := Set.ext fun i ↦ (hf i).2 i le_rfl
    exact ⟨z, he ▸ rfl⟩

private theorem colour_cont (A : B) : Continuous (colour (D := D) A) := by
  refine continuous_def.mpr fun U hU ↦ ?_
  constructor
  · intro i T hi ha hg hx
    let x := low (D := D) i T hi ha hg
    have hn : (fails A x).Nonempty := by
      by_contra h
      obtain ⟨z, hz⟩ := high_eq h
      unfold x at hz
      cases hz
    obtain ⟨V, hv, ho, hx'⟩ := mem_nhds_iff.mp (colour_local hn)
    obtain ⟨j, hj, hs⟩ := ho.1 i T hi ha hg hx'
    refine ⟨j, hj, fun y hy ↦ ?_⟩
    change colour A y ∈ U
    rw [show colour A y = colour A x from hv (hs hy)]
    exact hx
  · intro T z hx
    by_cases hn : (fails A (high (D := D) T z)).Nonempty
    · obtain ⟨V, hv, ho, hx'⟩ := mem_nhds_iff.mp (colour_local hn)
      obtain ⟨j, W', hj, hs⟩ := ho.2 T z hx'
      refine ⟨j, W', hj, fun y hy ↦ ?_⟩
      change colour A y ∈ U
      rw [show colour A y = colour A (high (D := D) T z) from hv (hs hy)]
      exact hx
    obtain ⟨_, he⟩ := high_eq hn
    cases he
    exact ⟨⊥, U, hU.mem_nhds (by simpa [mem_preimage, same_colour] using hx), inter_subset_right⟩

private theorem colour_fibre (A : B) (z : K) :
    ∃ i, cone (D := D) A i ∩ colour A ⁻¹' {z} = {high A z} := by
  classical
  let i := Function.invFun code z
  refine ⟨i, Set.ext fun x ↦ ⟨fun hx ↦ ?_, ?_⟩⟩
  · have he : colour A x = z := hx.2
    by_cases hn : (fails A x).Nonempty
    · have h : i = sInf (fails A x) := by
        rw [show i = Function.invFun code z from rfl, ← he, colour.eq_def, ite_eq_left hn,
          Function.leftInverse_invFun code.injective _]
      have hi : i ∈ fails A x := h ▸ csInf_mem hn
      exact (hi.2 fun j hj ↦ sub hj.le hx.1).elim
    obtain ⟨w, rfl⟩ := high_eq hn
    rw [same_colour] at he
    exact he ▸ rfl
  · rintro rfl
    exact ⟨high_mem _ _ _, same_colour _ _⟩

private theorem end_stop (A : B) (i : W) :
    stop (D := D) A i =
      (cone (insert i A) i ∪ cone (A \ {i}) i)ᶜ := by
  ext x
  constructor
  · rintro h (hc | hc)
    · exact h (fun j hj ↦ ⟨anti hj.le hc.1, fun k hk ↦ by
        rw [hc.2 k (hk.trans hj.le), mem_insert_iff, or_iff_right (hk.trans_lt hj).ne]⟩) hc.1
    · exact h (fun j hj ↦ ⟨anti hj.le hc.1, fun k hk ↦ by
        rw [hc.2 k (hk.trans hj.le), Set.mem_sdiff, mem_singleton_iff,
          and_iff_left (hk.trans_lt hj).ne]⟩) hc.1
  intro h hf hl
  apply h
  by_cases hi : i ∈ bits x
  · refine Or.inl ⟨hl, fun j hj ↦ ?_⟩
    rcases hj.eq_or_lt with rfl | hj
    · simp [hi]
    rw [mem_insert_iff, or_iff_right hj.ne]
    exact (hf j hj).2 j le_rfl
  refine Or.inr ⟨hl, fun j hj ↦ ?_⟩
  rcases hj.eq_or_lt with rfl | hj
  · simp [hi]
  rw [Set.mem_sdiff, mem_singleton_iff, and_iff_left hj.ne]
  exact (hf j hj).2 j le_rfl

private theorem point_gdelta (x : Pt D) : IsGδ ({x} : Set (Pt D)) := by
  cases x with
  | high A z =>
    obtain ⟨i, he⟩ := colour_fibre (D := D) A z
    rw [← he]
    exact (cone_open _ _).isGδ.inter ((IsGδ.singleton _).preimage (colour_cont _))
  | low i A hi ha hg =>
    have hs : IsOpen (stop (D := D) A i) := by
      rw [end_stop]
      exact ((cone_closed _ _).union (cone_closed _ _)).isOpen_compl
    convert hs.isGδ.inter
      (IsGδ.biInter_of_isOpen (countable_Iio i) fun j _ ↦ cone_open (D := D) A j) using 1
    ext x
    constructor
    · rintro rfl
      exact ⟨fun _ ↦ lt_irrefl _, mem_iInter₂.mpr low_mem⟩
    intro hx
    have hf : fits A i x := mem_iInter₂.mp hx.2
    obtain ⟨_, _, _, he⟩ := end_eq hf (hx.1 hf)
    rw [he, mem_singleton_iff]
    congr 1
    exact inter_eq_left.mpr ha

private instance : T2Space (Pt D) where
  t2 := by
    intro x y hn
    by_cases he : ∀ A i, x ∈ cone A i ↔ y ∈ cone A i
    · cases x with
      | low i A hi ha hg =>
        have hf : fits A i y := fun j hj ↦ (he A j).mp (low_mem j hj)
        have hs : ¬ live i y := fun h ↦ lt_irrefl i
          ((he (bits y) i).mpr ⟨h, fun _ _ ↦ Iff.rfl⟩).1
        obtain ⟨_, _, _, h⟩ := end_eq hf hs
        apply (hn ?_).elim
        rw [h]
        congr 1
        exact (inter_eq_left.mpr ha).symm
      | high A z =>
        have hf : ¬ (fails A y).Nonempty :=
          fun ⟨_, _, h⟩ ↦ h fun j _ ↦ (he A j).mp (high_mem _ _ _)
        obtain ⟨w, rfl⟩ := high_eq hf
        obtain ⟨U, V, hu, hv, hz, hw, hd⟩ := t2_separation
          (show z ≠ w from fun h ↦ hn (h ▸ rfl))
        exact ⟨_, _, hu.preimage (colour_cont A), hv.preimage (colour_cont A),
          by simpa only [mem_preimage, same_colour] using hz,
          by simpa only [mem_preimage, same_colour] using hw, hd.preimage _⟩
    push Not at he
    obtain ⟨A, i, h⟩ := he
    rcases h with ⟨hx,hy⟩ | ⟨hx,hy⟩
    · exact ⟨_, _, cone_open A i, (cone_closed A i).isOpen_compl, hx, hy, disjoint_compl_right⟩
    exact ⟨_, _, (cone_closed A i).isOpen_compl, cone_open A i, hx, hy, disjoint_compl_left⟩


variable {F : Filter (Pt D)}

private theorem fibre_cluster [F.NeBot] (A : B)
    (h : ∀ i, ∀ᶠ x in F, x ∈ cone A i) : ∃ x, ClusterPt x F := by
  obtain ⟨z, -, hz⟩ := isCompact_univ (f := map (colour A) F) (by simp)
  refine ⟨high A z, clusterPt_iff_frequently.mpr fun U hU ↦ ?_⟩
  obtain ⟨O, hu, ho, hx⟩ := mem_nhds_iff.mp hU
  obtain ⟨i, V, hv, hs⟩ := ho.2 A z hx
  have hc : ∃ᶠ x in F, colour A x ∈ V :=
    frequently_map.mp (clusterPt_iff_frequently.mp hz V hv)
  exact ((h i).and_frequently hc).mono fun _ hy ↦ hu (hs hy)

private theorem still_live [CountableInterFilter F] (hn : ∀ x, ¬ ClusterPt x F)
    (A : B) (i : W) (h : ∀ j < i, ∀ᶠ x in F, j ∈ bits x ↔ j ∈ A) :
    ∀ᶠ x in F, fits A i x ∧ live i x := by
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    have := (countable_Iio i).to_subtype
    have hf : ∀ᶠ x in F, fits A i x := by
      have hj (j : Iio i) : ∀ᶠ x in F, x ∈ cone A j.val := by
        filter_upwards [ih j.val j.property (fun k hk ↦ h k (hk.trans j.property)),
          h j.val j.property] with x hx he
        refine ⟨hx.2, fun k hk ↦ ?_⟩
        rcases hk.eq_or_lt with rfl | hlt
        · exact he
        exact (hx.1 k hlt).2 k le_rfl
      filter_upwards [eventually_countable_forall.mpr hj] with x hx k hk
      exact hx ⟨k, hk⟩
    by_cases hlow : ∃ (hi : ⊥ < i) (hg : A ∩ Iio i ∉ D.G i), True
    · obtain ⟨hi, hg, -⟩ := hlow
      let p := low (D := D) i (A ∩ Iio i) hi inter_subset_right hg
      have hne : ∀ᶠ x in F, x ≠ p := not_frequently.mp fun hp ↦
        hn p (clusterPt_iff_frequently.mpr fun U hU ↦ hp.mono fun _ he ↦ he ▸ mem_of_mem_nhds hU)
      filter_upwards [hf, hne] with x hx he
      refine ⟨hx, Classical.byContradiction fun hdead ↦ ?_⟩
      obtain ⟨_, _, _, hex⟩ := end_eq hx hdead
      exact he hex
    filter_upwards [hf] with x hx
    refine ⟨hx, Classical.byContradiction fun hdead ↦ ?_⟩
    obtain ⟨hi, _, hg, _⟩ := end_eq hx hdead
    exact hlow ⟨hi, hg, trivial⟩

private theorem split_filter [F.NeBot] [CountableInterFilter F] (hn : ∀ x, ¬ ClusterPt x F) :
    ∃ (i : W) (A : B), ∀ b : Bool,
      ∃ᶠ x in F, fits A i x ∧ live i x ∧ (i ∈ bits x ↔ b = true) := by
  let A := {i | ∀ᶠ x in F, i ∈ bits x}
  let S : Set W := {i | ¬ ∀ᶠ x in F, i ∈ bits x ↔ i ∈ A}
  have hs : S.Nonempty := by
    by_contra h
    have he (i : W) : ∀ᶠ x in F, i ∈ bits x ↔ i ∈ A :=
      Classical.byContradiction fun h' ↦ h ⟨_, h'⟩
    have ha (i : W) : ∀ᶠ x in F, x ∈ cone A i := by
      filter_upwards [still_live hn A i (fun j _ ↦ he j), he i] with x hx hi
      exact ⟨hx.2, fun j hj ↦ hj.eq_or_lt.elim (fun hji ↦ hji ▸ hi)
        (fun hji ↦ (hx.1 j hji).2 j le_rfl)⟩
    obtain ⟨x, hx⟩ := fibre_cluster A ha
    exact hn x hx
  let i := sInf S
  have hi : i ∈ S := csInf_mem hs
  have hl := still_live hn A i (fun j hj ↦ Classical.byContradiction fun h ↦
    hj.not_ge (csInf_le (OrderBot.bddBelow _) (show j ∈ S from h)))
  have ha : i ∉ A := fun h ↦ hi (Filter.Eventually.mono (show ∀ᶠ x in F, i ∈ bits x from h)
    fun _ hx ↦ iff_of_true hx h)
  refine ⟨i, A, fun b ↦ ?_⟩
  have hf : ∃ᶠ x in F, i ∈ bits x ↔ b = true := by
    cases b
    · simp only [Bool.false_eq_true, iff_false]
      exact fun h ↦ ha (h.mono fun _ hx ↦ not_not.mp hx)
    simpa only [iff_true] using (show ∃ᶠ x in F, i ∈ bits x from
      fun h ↦ hi (h.mono fun _ hx ↦ iff_of_false hx ha))
  exact (hl.and_frequently hf).mono fun _ hx ↦ ⟨hx.1.1, hx.1.2, hx.2⟩

private abbrev Node (F : Filter (Pt D)) := {s : Set (Pt D) // ∃ᶠ x in F, x ∈ s}

private theorem split_node [CountableInterFilter F] (hn : ∀ x, ¬ ClusterPt x F) (s : Node F) :
    ∃ (i : W) (T : Bool → B) (t : Bool → Node F), ∀ b,
      (t b).val ⊆ s.val ∧ (t b).val ⊆ cone (T b) i ∧ (i ∈ T b ↔ b = true) := by
  have : (F ⊓ 𝓟 s.val).NeBot := frequently_mem_iff_neBot.mp s.property
  obtain ⟨i, A, h⟩ := split_filter (F := F ⊓ 𝓟 s.val)
    (fun x hx ↦ hn x (hx.mono inf_le_left))
  let T (b : Bool) : B := {j | (j < i ∧ j ∈ A) ∨ (j = i ∧ b = true)}
  have ht (b : Bool) : ∃ᶠ x in F, x ∈ s.val ∩ cone (T b) i := by
    apply (frequently_inf_principal.mp (h b)).mono
    rintro x ⟨hx, hf, hl, hb⟩
    refine ⟨hx, hl, fun j hj ↦ ?_⟩
    rcases hj.eq_or_lt with rfl | hlt
    · simpa [T] using hb
    simpa [T, hlt, hlt.ne] using (hf j hlt).2 j le_rfl
  exact ⟨i, T, fun b ↦ ⟨_, ht b⟩, fun b ↦
    ⟨inter_subset_left, inter_subset_right, by simp [T]⟩⟩

private theorem nonempty_node (s : Node F) : s.val.Nonempty := s.property.exists

-- The countably many guesses below the supremum of all splitting heights can be
-- avoided one at a time. Siblings of the resulting path approach a retained node.
private theorem bad_path [F.NeBot] [CountableInterFilter F] (hn : ∀ x, ¬ ClusterPt x F) :
    False := by
  classical
  choose i T t ht using split_node hn
  let root : Node F := ⟨univ, (Eventually.of_forall fun _ ↦ trivial).frequently⟩
  let tree (l : List Bool) : Node F := l.foldr (fun b s ↦ t s b) root
  obtain ⟨β, hβ⟩ := bddAbove_of_countable (countable_range fun l ↦ i (tree l))
  obtain ⟨E, hE⟩ := countable_iff_exists_subset_range.mp
    ((countable_Iic β).biUnion fun j _ ↦ D.count j)
  let b (n : ℕ) (s : Node F) : Bool := decide (i s ∉ E n)
  let s : ℕ → Node F := fun n ↦ n.rec root (fun n s ↦ t s (b n s))
  have hr (n : ℕ) : s n ∈ range tree := by
    induction n with
    | zero => exact ⟨[], rfl⟩
    | succ n ih =>
      obtain ⟨l, hl⟩ := ih
      exact ⟨b n (s n) :: l, by change t (tree l) _ = _; rw [hl]⟩
  let a (n : ℕ) := i (s n)
  have hbound (n : ℕ) : a n ≤ β := by
    obtain ⟨l, hl⟩ := hr n
    exact hβ ⟨l, congrArg i hl⟩
  have mono : Antitone fun n ↦ (s n).val :=
    antitone_nat_of_succ_le fun n ↦ (ht (s n) (b n (s n))).1
  let A (n : ℕ) := T (s n) (b n (s n))
  have fixed (n : ℕ) : (s (n + 1)).val ⊆ cone (A n) (a n) := (ht _ _).2.1
  have inc : StrictMono a := by
    apply strictMono_nat_of_lt_succ
    intro n
    by_contra! h
    let u := s (n + 1)
    have eq (c : Bool) : a (n + 1) ∈ A n ↔ c = true := by
      obtain ⟨x, hx⟩ := nonempty_node (t u c)
      obtain ⟨hu, hv, he⟩ := ht u c
      exact ((fixed n (hu hx)).2 _ h).symm.trans (((hv hx).2 _ le_rfl).trans he)
    exact Bool.false_ne_true ((eq false).mp ((eq true).mpr rfl))
  let d := ⨆ n, a n
  have lub : IsLUB (range a) d := isLUB_ciSup ⟨β, by
    rintro _ ⟨n, rfl⟩; exact hbound n⟩
  have hd (n : ℕ) : a n < d :=
    (inc (Nat.lt_succ_self n)).trans_le (lub.1 (mem_range_self n.succ))
  let R : B := {j | j < d ∧ ∃ n, ∀ x ∈ (s n).val, j ∈ bits x}
  have he (n : ℕ) (j : W) (hj : j ≤ a n) : j ∈ A n ↔ j ∈ R := by
    refine ⟨fun h ↦ ⟨hj.trans_lt (hd n), n + 1, fun _ hx ↦
      ((fixed n hx).2 j hj).mpr h⟩, ?_⟩
    rintro ⟨_, m, hm⟩
    obtain ⟨x, hx⟩ := nonempty_node (s (max (n + 1) m))
    exact ((fixed n (mono (le_max_left _ _) hx)).2 j hj).mp
      (hm x (mono (le_max_right _ _) hx))
  have hg : R ∉ D.G d := by
    intro hg
    have hdβ : d ≤ β := by
      apply lub.2
      rintro _ ⟨n, rfl⟩
      exact hbound n
    obtain ⟨n, hn'⟩ := hE (mem_biUnion hdβ hg)
    have hh : a n ∈ R ↔ a n ∉ E n :=
      (he n _ le_rfl).symm.trans (((ht _ _).2.2).trans decide_eq_true_iff)
    rw [hn'] at hh
    exact iff_not_self hh
  let x := low (D := D) d R (bot_le.trans_lt (hd 0)) (fun _ h ↦ h.1) hg
  apply hn x
  refine clusterPt_iff_frequently.mpr fun U hU ↦ ?_
  obtain ⟨O, ho, hop, hx⟩ := mem_nhds_iff.mp hU
  obtain ⟨j, hj, hO⟩ := hop.1 _ _ _ _ _ hx
  obtain ⟨_, ⟨n, rfl⟩, hjn⟩ := (lt_isLUB_iff lub).mp hj
  let c := !(b (n + 1) (s (n + 1)))
  obtain ⟨hsub, hc, hec⟩ := ht (s (n + 1)) c
  apply (t (s (n + 1)) c).property.mono
  intro y hy
  have hfix : y ∈ cone R j := sub hjn.le (transfer (he n) (fixed n (hsub hy)))
  refine ho (hO ⟨hfix, fun hf _ ↦ ?_⟩)
  have e : c = true ↔ b (n + 1) (s (n + 1)) = true :=
    (hec.symm.trans ((hc hy).2 _ le_rfl).symm).trans
      (((hf _ (hd (n + 1))).2 _ le_rfl).trans
        ((he (n + 1) _ le_rfl).symm.trans (ht _ _).2.2))
  unfold c at e
  cases hb : b (n + 1) (s (n + 1)) <;> simp [hb] at e

private instance : LindelofSpace (Pt D) := by
  constructor
  intro F _ _ _
  by_contra! h
  exact bad_path (F := F) fun x ↦ h x (mem_univ _)

private abbrev J := OrdinalCombinatorics.OmegaOne

private abbrev e : W ≃o J := Forcing.spaceOmegaOneEquivComb

private def trace (α : J) (f : Iio α → ℕ) : B := {j | ∃ h : e j < α, f ⟨e j, h⟩ = 1}

private theorem no_branch (D : Guess) :
    ¬ Opit2Ch18To37.TallLindelofGDeltaCoveringTreeBranchCover := by
  classical
  intro H
  let U (α : J) (f : Iio α → ℕ) := {x : Pt D | ¬ fits (trace α f) (e.symm α) x}
  have cov (α β : J) (hαβ : α < β) (f : Iio α → ℕ) :
      ⋃ g ∈ {g : Iio β → ℕ | ∀ γ : Iio α, g ⟨γ.val, lt_trans γ.property hαβ⟩ = f γ},
        U β g = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    let n : ℕ := if e.symm α ∈ bits x then 0 else 1
    let g (j : Iio β) : ℕ := if h : j.val < α then f ⟨_, h⟩ else n
    refine mem_iUnion₂.mpr ⟨g, fun j ↦ dite_eq_left j.property, fun hx ↦ ?_⟩
    have ht : e.symm α ∈ trace β g ↔ n = 1 := by
      simp [trace, g, hαβ]
    have h := ((hx _ (e.symm.strictMono hαβ)).2 _ le_rfl).trans ht
    by_cases hmem : e.symm α ∈ bits x <;> simp [n, hmem] at h
  obtain ⟨α, f, hf⟩ := H (Pt D) inferInstance inferInstance point_gdelta U
    (fun _ _ ↦ not_fits_open _ _) (fun α β h _ ↦ cov α β h)
  let x := high (D := D) (trace α f) default
  have hx := hf.symm.subset (mem_univ x)
  obtain ⟨β, hβ⟩ := mem_iUnion.mp hx
  apply hβ
  intro i hi
  refine ⟨trivial, fun j hj ↦ ?_⟩
  have hjβ : e j < β.val := e.lt_symm_apply.mp (hj.trans_lt hi)
  exact ⟨fun ⟨_, he⟩ ↦ ⟨hjβ, he⟩, fun ⟨h, he⟩ ↦ ⟨h.trans β.property, he⟩⟩

/-- Under the axiom of constructibility Dow's space refutes the branch-cover assertion.
The hypothesis is certified by `Forcing.axLConsistentWithZFC`. -/
public theorem disproved (hL : Forcing.Satisfies (univ : Set ZFSet.{0}) Forcing.axL.{0}) :
    ¬ Opit2Ch18To37.TallLindelofGDeltaCoveringTreeBranchCover := by
  obtain ⟨G, hG, h⟩ := KurepaPairs.exists_pairs hL
  choose C hc hg using h
  exact no_branch ⟨fun i ↦ Prod.fst '' G i, fun i ↦ (hG i).image _, C, hc,
    fun A i hi ↦ ⟨_, hg A i hi, rfl⟩⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp0533
