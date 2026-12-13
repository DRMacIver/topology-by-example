/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpVol4

/-!
# A space with growing square blocks and an optional convergent sequence

At the distinguished point, a neighborhood omits at most a bounded number of points
from each sufficiently late block, and only finitely many points of the extra summand.
The minimum of the row maxima of a continuous function converges to its value at the
distinguished point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0644

open Filter Set Topology OpenProblems OpenProblems.TkachukCpVol4


/-- The square at stage `n`. -/
abbrev Grid (n : ℕ) := Fin (n + 1) × Fin (n + 1)

/-- Take `B` empty for the first example and countably infinite for the second. -/
inductive Pt (B : Type)
  | tip
  | cell (n : ℕ) (q : Grid n)
  | extra (b : B)

open Pt

variable {B : Type}

/-- A neighborhood has eventually uniformly bounded omissions. -/
def IsLarge (s : Set (Pt B)) : Prop :=
  (∃ M : ℕ, ∀ᶠ n in atTop, ∃ F : Finset (Grid n), F.card ≤ M ∧
    ∀ q ∉ F, cell n q ∈ s) ∧ (∀ᶠ b in cofinite, extra b ∈ s)

theorem IsLarge.mono {s t : Set (Pt B)} (hs : IsLarge s) (hst : s ⊆ t) : IsLarge t := by
  obtain ⟨⟨M, hM⟩, he⟩ := hs
  refine ⟨⟨M, ?_⟩, he.mono fun _ h => hst h⟩
  filter_upwards [hM] with n hn
  obtain ⟨F, hF, hf⟩ := hn
  exact ⟨F, hF, fun q h => hst (hf q h)⟩

theorem IsLarge.inter {s t : Set (Pt B)} (hs : IsLarge s) (ht : IsLarge t) :
    IsLarge (s ∩ t) := by
  obtain ⟨⟨M, hM⟩, hm⟩ := hs
  obtain ⟨⟨N, hN⟩, hn⟩ := ht
  refine ⟨⟨M + N, ?_⟩, hm.and hn⟩
  filter_upwards [hM, hN] with n h h'
  obtain ⟨F, hF, hf⟩ := h
  obtain ⟨G, hG, hg⟩ := h'
  refine ⟨F ∪ G, (Finset.card_union_le _ _).trans (Nat.add_le_add hF hG), ?_⟩
  intro q hq
  simp only [Finset.mem_union, not_or] at hq
  exact ⟨hf _ hq.1, hg _ hq.2⟩

instance : TopologicalSpace (Pt B) where
  IsOpen s := tip ∈ s → IsLarge s
  isOpen_univ _ :=
    ⟨⟨0, Eventually.of_forall fun _ => ⟨∅, le_rfl, fun _ _ => trivial⟩⟩,
      Eventually.of_forall fun _ => trivial⟩
  isOpen_inter _ _ hs ht h := IsLarge.inter (hs h.1) (ht h.2)
  isOpen_sUnion S hs h := by
    obtain ⟨s, hsS, hx⟩ := h
    exact (hs s hsS hx).mono (subset_sUnion_of_mem hsS)

theorem pt_open {s : Set (Pt B)} : IsOpen s ↔ (tip ∈ s → IsLarge s) := Iff.rfl

theorem isolated {x : Pt B} (hx : x ≠ tip) : IsOpen ({x} : Set (Pt B)) :=
  pt_open.mpr fun h => False.elim (hx (Eq.symm h))

instance : T1Space (Pt B) := by
  constructor
  intro x
  apply isOpen_compl_iff.mp
  apply pt_open.mpr
  intro _
  constructor
  · refine ⟨0, ?_⟩
    cases x with
    | cell k q =>
      filter_upwards [eventually_gt_atTop k] with n hn
      exact ⟨∅, le_rfl, fun _ _ => by simp [hn.ne']⟩
    | _ => exact Eventually.of_forall fun _ => ⟨∅, le_rfl, fun _ _ => by simp⟩
  · apply eventually_cofinite.mpr
    cases x <;> simp

instance : CompletelyRegularSpace (Pt B) := by
  constructor
  intro x K hK hx
  have h : ∃ A : Set (Pt B), IsClopen A ∧ x ∉ A ∧ K ⊆ A := by
    by_cases he : x = tip
    · exact ⟨K, ⟨hK, pt_open.mpr fun hm => False.elim (hx (he ▸ hm))⟩, hx, Subset.rfl⟩
    · refine ⟨{x}ᶜ, (show IsClopen {x} from ⟨isClosed_singleton, isolated he⟩).compl,
        by simp, ?_⟩
      rintro _ hy rfl
      exact hx hy
  obtain ⟨A, hA, ha, hsub⟩ := h
  exact ⟨A.indicator (fun _ => 1), hA.continuous_indicator continuous_const,
    indicator_of_notMem ha _, fun _ hy => indicator_of_mem (hsub hy) _⟩

instance : T35Space (Pt B) := ⟨⟩

/-- Aggregate a block by the least of the row maxima. -/
def score (f : Pt B → ℝ) (n : ℕ) : ℝ :=
  Finset.univ.inf' Finset.univ_nonempty fun i : Fin (n + 1) =>
    Finset.univ.sup' Finset.univ_nonempty fun j : Fin (n + 1) => f (cell n (i,j))

theorem continuous_score (n : ℕ) : Continuous (fun f : Pt B → ℝ => score f n) := by
  unfold score
  apply Continuous.finset_inf'_apply
  intro i _
  apply Continuous.finset_sup'_apply
  intro j _
  exact continuous_apply _

theorem score_add {D : Type} (f : Pt B → ℝ) (g : Pt D → ℝ) (n : ℕ) (r : ℝ)
    (h : ∀ q, g (cell n q) = f (cell n q) + r) : score g n = score f n + r := by
  unfold score
  simp only [h, ← Finset.sup'_add]
  exact (map_finset_inf' (OrderIso.addRight r) _ _).symm

private theorem free_line {n : ℕ} {F : Finset (Grid n)} (hF : F.card ≤ n)
    (p : Grid n → Fin (n + 1)) : ∃ i, ∀ q ∈ F, p q ≠ i := by
  have h : (F.image p).card < (Finset.univ : Finset (Fin (n + 1))).card := by
    rw [Finset.card_univ, Fintype.card_fin]
    exact Nat.lt_succ_of_le (Finset.card_image_le.trans hF)
  obtain ⟨i, _, hi⟩ := Finset.exists_mem_notMem_of_card_lt_card h
  exact ⟨i, fun q hq he => hi (Finset.mem_image.mpr ⟨q, hq, he⟩)⟩

/-- One full row and one full column suffice to control the aggregate from both sides. -/
theorem score_tendsto {f : Pt B → ℝ} (hf : Continuous f) :
    Tendsto (score f) atTop (𝓝 (f tip)) := by
  rw [tendsto_order]
  constructor
  · intro a ha
    obtain ⟨M, hM⟩ := (pt_open.mp (isOpen_Ioi.preimage hf) ha).1
    filter_upwards [hM, eventually_ge_atTop M] with n hn hMn
    obtain ⟨F, hF, h⟩ := hn
    obtain ⟨j, hj⟩ := free_line (hF.trans hMn) Prod.snd
    apply (Finset.lt_inf'_iff _).mpr
    intro i _
    apply (Finset.lt_sup'_iff _).mpr
    exact ⟨j, Finset.mem_univ _, h (i,j) (fun hi => hj _ hi rfl)⟩
  · intro a ha
    obtain ⟨M, hM⟩ := (pt_open.mp (isOpen_Iio.preimage hf) ha).1
    filter_upwards [hM, eventually_ge_atTop M] with n hn hMn
    obtain ⟨F, hF, h⟩ := hn
    obtain ⟨i, hi⟩ := free_line (hF.trans hMn) Prod.fst
    apply (Finset.inf'_lt_iff _).mpr
    refine ⟨i, Finset.mem_univ _, (Finset.sup'_lt_iff _).mpr ?_⟩
    exact fun j _ => h (i,j) (fun hj => hi _ hj rfl)

/-- Continuity at the only possible nonisolated point gives convergence on the
extra summand along the cofinite filter. -/
theorem extra_tendsto {f : Pt B → ℝ} (hf : Continuous f) :
    Tendsto (fun b => f (extra b)) cofinite (𝓝 (f tip)) := by
  intro U hU
  obtain ⟨V, hVU, hV, hv⟩ := mem_nhds_iff.mp hU
  exact ((pt_open.mp (hV.preimage hf) hv).2).mono fun _ h => hVU h

private def dataSeq (f : Pt B → ℝ) : ℕ ⊕ B → ℝ
  | .inl n => score f n
  | .inr b => f (extra b)

private theorem dataSeq_tendsto {f : Pt B → ℝ} (hf : Continuous f) :
    Tendsto (dataSeq f) cofinite (𝓝 (f tip)) := by
  have hs := score_tendsto hf
  rw [← Nat.cofinite_eq_atTop] at hs
  rw [tendsto_def]
  intro s h
  have h₁ := (mem_cofinite.mp (hs h)).image (Sum.inl : ℕ → ℕ ⊕ B)
  have h₂ := (mem_cofinite.mp (extra_tendsto hf h)).image (Sum.inr : B → ℕ ⊕ B)
  apply mem_cofinite.mpr
  apply (h₁.union h₂).subset
  rintro (n | b) hx
  · exact Or.inl ⟨n, hx, rfl⟩
  · exact Or.inr ⟨b, hx, rfl⟩

variable {D : Type}

private def move (e : ℕ ⊕ D ≃ ℕ ⊕ B) (f : Pt B → ℝ) : Pt D → ℝ
  | tip => f tip
  | cell n q => f (cell n q) + (dataSeq f (e (.inl n)) - score f n)
  | extra b => dataSeq f (e (.inr b))

private theorem move_data (e : ℕ ⊕ D ≃ ℕ ⊕ B) (f : Pt B → ℝ) (i : ℕ ⊕ D) :
    dataSeq (move e f) i = dataSeq f (e i) := by
  cases i with
  | inr => rfl
  | inl n =>
    exact (score_add f (move e f) n (dataSeq f (e (.inl n)) - score f n)
      (fun _ => rfl)).trans (add_sub_cancel _ _)

private theorem move_cancel (e : ℕ ⊕ D ≃ ℕ ⊕ B) (f : Pt B → ℝ) :
    move e.symm (move e f) = f := by
  funext x
  cases x with
  | tip => rfl
  | extra b =>
    change dataSeq (move e f) (e.symm (.inr b)) = _
    rw [move_data, e.apply_symm_apply]
    rfl
  | cell n q =>
    have h : score (move e f) n = dataSeq f (e (.inl n)) := move_data e f (.inl n)
    simp only [move, h, move_data, e.apply_symm_apply]
    rw [show dataSeq f (.inl n) = score f n from rfl]
    ring

private theorem continuous_move (e : ℕ ⊕ D ≃ ℕ ⊕ B) : Continuous (move e) := by
  have hd (i : ℕ ⊕ B) : Continuous (fun f : Pt B → ℝ => dataSeq f i) := by
    cases i with
    | inl n => exact continuous_score n
    | inr b => exact continuous_apply _
  apply continuous_pi
  rintro (_ | ⟨n,q⟩ | b)
  · exact continuous_apply _
  · exact (continuous_apply _).add ((hd _).sub (continuous_score _))
  · exact hd _

private theorem move_preserves (e : ℕ ⊕ D ≃ ℕ ⊕ B) {f : Pt B → ℝ} (hf : Continuous f) :
    Continuous (move e f) := by
  have ht := (dataSeq_tendsto hf).comp e.injective.tendsto_cofinite
  have he : Tendsto (fun b => dataSeq f (e (.inr b))) cofinite (𝓝 (f tip)) :=
    ht.comp Sum.inr_injective.tendsto_cofinite
  have h₁ : Tendsto (fun n => dataSeq f (e (.inl n))) atTop (𝓝 (f tip)) := by
    rw [← Nat.cofinite_eq_atTop]
    exact ht.comp Sum.inl_injective.tendsto_cofinite
  let g : Pt D → ℝ
    | tip => f tip
    | cell n q => f (cell n q)
    | extra b => dataSeq f (e (.inr b))
  let u (n : ℕ) := dataSeq f (e (.inl n)) - score f n
  let r : Pt D → ℝ
    | cell n _ => u n
    | _ => 0
  have hg : Continuous g := by
    refine continuous_def.mpr fun s hs => pt_open.mpr fun hx => ?_
    exact ⟨(pt_open.mp (hs.preimage hf) hx).1, he (hs.mem_nhds hx)⟩
  have hu : Tendsto u atTop (𝓝 0) := by
    simpa only [sub_self] using h₁.sub (score_tendsto hf)
  have hr : Continuous r := by
    refine continuous_def.mpr fun s hs => pt_open.mpr fun hx =>
      ⟨⟨0, ?_⟩, Eventually.of_forall fun _ => hx⟩
    filter_upwards [hu (hs.mem_nhds (show 0 ∈ s from hx))] with n hn
    exact ⟨∅, le_rfl, fun _ _ => hn⟩
  have h : move e f = fun x => g x + r x := by
    funext x
    cases x <;> simp [move, g, r, u]
  rw [h]
  exact hg.add hr

/-- Permutation of all aggregate and extra coordinates in the ambient real product. -/
private def moveHomeo (e : ℕ ⊕ D ≃ ℕ ⊕ B) : (Pt B → ℝ) ≃ₜ (Pt D → ℝ) where
  toFun := move e
  invFun := move e.symm
  left_inv := move_cancel e
  right_inv := move_cancel e.symm
  continuous_toFun := continuous_move e
  continuous_invFun := continuous_move e.symm

/-- The pointwise function spaces are homeomorphic. -/
theorem cp_equivalent : AreTEquivalent (Pt Empty) (Pt ℕ) := by
  let e := Equiv.natSumNatEquivNat.trans (Equiv.sumEmpty ℕ Empty).symm
  refine ⟨(moveHomeo e).subtype (p := Continuous) (q := Continuous) ?_⟩
  intro f
  refine ⟨move_preserves e, fun h => ?_⟩
  have h' : Continuous (move e.symm (move e f)) := move_preserves e.symm h
  rwa [move_cancel] at h'

end TopologyByExample.OpenProblems.Solutions.TbeOp0644
