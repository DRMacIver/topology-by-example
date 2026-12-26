/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GrowRq
import Mathlib.Tactic

/-!
# The sets of later points

If all stages before `s` satisfy the conditions of the construction, then the set of the
points which are possible at stage `s` has the required properties. At a limit stage it is an
inverse limit.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function Order

namespace TopologyByExample.OpenProblems.Resolved.CpGrow

/-- The truncated points that are possible at stage `s`. -/
def TT (F : S → Set Q) (s : S) : Set Q :=
  {y | tr (Lam s) y = y ∧ y none ∈ Icc (0 : EReal) 1 ∧ ∀ t < s, tr (Lam (succ t)) y ∈ F t}

theorem tr_mem_TT {F : S → Set Q} {s t : S} (h : t ≤ s) {y : Q} (hy : y ∈ TT F s) :
    tr (Lam t) y ∈ TT F t := by
  refine ⟨tr_tr Subset.rfl y, by rw [tr_apply_mem (none_mem_Lam t)]; exact hy.2.1, fun r hr ↦ ?_⟩
  rw [tr_tr (Lam_mono (succ_le_of_lt hr))]
  exact hy.2.2 r (hr.trans_le h)

theorem TT_succ {B : Book} {F : S → Set Q} {p : S → Q} {t : S}
    (h : Stage B (TT F) p t (F t)) : TT F (succ t) = F t := by
  ext y
  constructor
  · intro hy
    have := hy.2.2 t (lt_succ t)
    rwa [hy.1] at this
  · intro hy
    have h1 := h.ext.supp y hy
    have h2 := h.ext.semi.maps y hy
    have h3 : tr (Lam (succ t)) y = y := by
      rw [← h1, tr_tr' (Mid_subset t)]
    refine ⟨h3, by rw [← tr_apply_mem (none_mem_Lam t) y]; exact h2.2.1, fun r hr ↦ ?_⟩
    rcases (le_of_lt_succ hr).lt_or_eq with hr | rfl
    · have := h2.2.2 r hr
      rwa [tr_tr (Lam_mono (succ_le_of_lt hr))] at this
    · rwa [h3]

theorem TT_congr {F F' : S → Set Q} {s : S} (h : ∀ t < s, F t = F' t) : TT F s = TT F' s := by
  ext y
  exact and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun t ht ↦ by rw [h t ht]

theorem isCompact_TT {F : S → Set Q} {s : S} (h : ∀ t < s, IsClosed (F t)) :
    IsCompact (TT F s) := by
  refine IsClosed.isCompact ?_
  have : TT F s = {y | tr (Lam s) y = y} ∩ ((fun y : Q ↦ y none) ⁻¹' Icc (0 : EReal) 1 ∩
    {y | ∀ t < s, tr (Lam (succ t)) y ∈ F t}) := rfl
  rw [this]
  refine (isClosed_eq (continuous_tr _) continuous_id).inter
    ((isClosed_Icc.preimage (continuous_apply none)).inter ?_)
  rw [show {y : Q | ∀ t < s, tr (Lam (succ t)) y ∈ F t} =
    ⋂ t, ⋂ (_ : t < s), tr (Lam (succ t)) ⁻¹' F t by ext; simp]
  exact isClosed_iInter fun t ↦ isClosed_iInter fun ht ↦ (h t ht).preimage (continuous_tr _)

theorem semi_self {T : Set Q} {L : Set Ix} (h : ∀ y ∈ T, tr L y = y) : Semi T T (tr L) :=
  (Semi.id T).congr fun y hy ↦ (h y hy).symm

theorem mem_TT_bot {F : S → Set Q} {s : S} (h0 : ¬ ∃ t, t < s) {y : Q} :
    y ∈ TT F s ↔ tr (Lam s) y = y ∧ y none ∈ Icc (0 : EReal) 1 :=
  and_congr_right fun _ ↦ and_iff_left fun t ht ↦ absurd ⟨t, ht⟩ h0

theorem full_zero {B : Book} {F : S → Set Q} {p : S → Q} {s : S} (h0 : ¬ ∃ t, t < s) :
    Full B.P (TT F) p s := by
  have hL (i : Ix) (hi : i ∈ Lam s) : i = none := by
    rcases i with _ | ⟨t, e⟩
    · rfl
    · exact absurd ⟨t, some_mem_Lam.1 hi⟩ h0
  have hle (δ : S) (hδ : δ ≤ s) : δ = s := hδ.eq_of_not_lt fun h ↦ h0 ⟨δ, h⟩
  have hsup : ∀ y ∈ TT F s, tr (Lam s) y = y := fun y hy ↦ hy.1
  let u (a : EReal) : Q := fun i ↦ if i = none then a else 0
  have hu (a : EReal) (ha : a ∈ Icc (0 : EReal) 1) : u a ∈ TT F s := by
    refine (mem_TT_bot h0).2 ⟨funext fun i ↦ ?_, by simpa [u] using ha⟩
    by_cases hi : i ∈ Lam s
    · rw [tr_apply_mem hi]
    · rw [tr_apply_not_mem hi]
      simp [u, show i ≠ none by rintro rfl; exact hi (none_mem_Lam s)]
  have hu' (y : Q) (hy : y ∈ TT F s) : u (y none) = y := by
    rw [← hy.1]
    funext i
    by_cases hi : i ∈ Lam s
    · simp [u, hL i hi]
    · have : i ≠ none := by rintro rfl; exact hi (none_mem_Lam s)
      rw [tr_apply_not_mem hi]
      simp [u, this]
  have huc : Continuous u := continuous_pi fun i ↦ by
    by_cases hi : i = none
    · simpa only [u, hi, ite_true] using! continuous_id
    · simpa only [u, hi, ite_false] using continuous_const
  have hperf : Perf (TT F s) := by
    rintro O hO ⟨y, hy, hyO⟩ e he
    by_contra! hcon
    have h1 : IsOpen {r : ℝ | u r ∈ O} := hO.preimage (huc.comp continuous_coe_real_ereal)
    obtain ⟨r, hr⟩ : ∃ r : ℝ, (r : EReal) = y none := by
      refine ⟨(y none).toReal, EReal.coe_toReal ?_ ?_⟩
      · exact fun h ↦ absurd (h ▸ hy.2.1.2) (by simp [← EReal.coe_one])
      · exact fun h ↦ absurd (h ▸ hy.2.1.1) (by simp [← EReal.coe_zero])
    have hr1 : r ∈ Icc (0 : ℝ) 1 := by
      have := hy.2.1
      rw [← hr] at this
      exact ⟨by exact_mod_cast this.1, by exact_mod_cast this.2⟩
    have hrO : u r ∈ O := by rwa [hr, hu' y hy]
    have h2 : ({r : ℝ | u r ∈ O} ∩ Ioo 0 1).Nonempty := by
      have : r ∈ closure (Ioo (0 : ℝ) 1) := by rwa [closure_Ioo zero_ne_one]
      exact mem_closure_iff.1 this _ h1 hrO
    have h3 : ({r : ℝ | u r ∈ O} ∩ Ioo 0 1).Infinite := by
      obtain ⟨x, hx⟩ := h2
      exact infinite_of_mem_nhds x ((h1.inter isOpen_Ioo).mem_nhds hx)
    refine h3 ((he.preimage (f := fun r : ℝ ↦ u r) ?_).subset fun x hx ↦ ?_)
    · intro a _ b _ hab
      have := congrFun hab none
      simpa [u] using this
    · refine hcon _ ⟨hu _ ⟨?_, ?_⟩, hx.1⟩
      · exact_mod_cast hx.2.1.le
      · exact_mod_cast hx.2.2.le
  have hse : ∀ δ ≤ s, Semi (TT F s) (TT F δ) (tr (Lam δ)) := by
    intro δ hδ
    obtain rfl := hle δ hδ
    exact semi_self hsup
  refine ⟨⟨u 0, hu 0 ⟨le_rfl, zero_le_one⟩⟩, isCompact_TT fun t ht ↦ absurd ⟨t, ht⟩ h0, hsup, hse,
    fun i hi ↦ ?_, hperf, ?_⟩
  · obtain rfl := hL i hi
    intro O hO hT
    refine ⟨O, hO, Subset.rfl, hT, fun x hx hxi ↦ ?_⟩
    rcases hxi with h | h
    · exact absurd (h ▸ hx.1.2.1.2) (by simp [← EReal.coe_one])
    · exact absurd (h ▸ hx.1.2.1.1) (by simp [← EReal.coe_zero])
  · intro δ hδ r hr y hy hyU
    obtain rfl := hle δ hδ
    refine Rq.base hperf (fun t ht ↦ (hle t ht).symm ▸ hsup) hse hr (fun j ↦ ?_) hyU
    rcases hy j with h | ⟨b, h1, h2, -⟩
    · exact h
    · exact absurd h2 h1.not_gt

theorem full_succ {B : Book} {F : S → Set Q} {p : S → Q} {t : S}
    (h : Stage B (TT F) p t (F t)) (hf : ∀ r ≤ t, Full B.P (TT F) p r) :
    Full B.P (TT F) p (succ t) := by
  have hT := TT_succ h
  have hf' := hf t le_rfl
  have hsup : ∀ y ∈ TT F (succ t), tr (Lam (succ t)) y = y := fun y hy ↦ hy.1
  have hse : ∀ δ ≤ succ t, Semi (TT F (succ t)) (TT F δ) (tr (Lam δ)) := by
    intro δ hδ
    rcases hδ.lt_or_eq with hδ | rfl
    · have hδ' := le_of_lt_succ hδ
      rw [hT]
      exact ((hf'.semi δ hδ').comp h.ext.semi).congr fun y _ ↦ tr_tr (Lam_mono hδ') y
    · exact semi_self hsup
  have hperf : Perf (TT F (succ t)) := (hse t (le_succ t)).perf hf'.perf
  refine ⟨?_, hT ▸ h.ext.compact, hsup, hse, fun i hi ↦ ?_, hperf, ?_⟩
  · obtain ⟨u, hu⟩ := hf'.nonempty
    obtain ⟨y, hy, -⟩ := (hse t (le_succ t)).onto u hu
    exact ⟨y, hy⟩
  · rw [Lam_succ] at hi
    rcases hi with rfl | rfl | hi
    · intro O hO hne
      refine ⟨O, hO, Subset.rfl, hne, fun x hx hxi ↦ ?_⟩
      have : x (cc t) = 0 := by
        rw [← h.ext.supp x (hT ▸ hx.1)]
        exact tr_apply_not_mem (by simp [Mid, some_mem_Lam]) x
      rcases hxi with h | h <;> simp [this] at h
    · exact hT ▸ h.ext.fin
    · refine ((hf'.fin i hi).preimage (hse t (le_succ t)) (continuous_tr _)).mono fun y hy ↦ ?_
      simpa only [inft, mem_preimage, mem_ofPred_eq, tr_apply_mem hi] using hy
  · intro δ hδ r hr y hy hyU
    rcases hδ.lt_or_eq with hδ | rfl
    · refine h.inv δ (le_of_lt_succ hδ) r hr y (fun j ↦ ?_) hyU
      rcases hy j with h | ⟨b, h1, h2, h3⟩
      · exact Or.inl (hT ▸ h)
      · exact Or.inr ⟨b, h1, mem_Iic.2 (le_of_lt_succ h2), h3⟩
    · refine Rq.base hperf (fun r hr y hy ↦ hy.1) hse hr (fun j ↦ ?_) hyU
      rcases hy j with h | ⟨b, h1, h2, -⟩
      · exact h
      · exact absurd h2 h1.not_gt

theorem onto_limit {B : Book} {F : S → Set Q} {p : S → Q} {s : S} (hs : IsLim s)
    (hf : ∀ r < s, Full B.P (TT F) p r) {δ : S} (hδ : δ < s) {u : Q} (hu : u ∈ TT F δ) :
    ∃ y ∈ TT F s, tr (Lam δ) y = u := by
  let K (t : Ico δ s) : Set Q := {y | tr (Lam s) y = y ∧ tr (Lam t) y ∈ TT F t ∧ tr (Lam δ) y = u}
  have hK (t : Ico δ s) : IsClosed (K t) :=
    (isClosed_eq (continuous_tr _) continuous_id).inter
      (((hf t t.property.2).compact.isClosed.preimage (continuous_tr _)).inter
        (isClosed_eq (continuous_tr _) continuous_const))
  have : Nonempty (Ico δ s) := ⟨⟨δ, le_rfl, hδ⟩⟩
  have hmono (a b : Ico δ s) (hab : a ≤ b) : K b ⊆ K a := fun y hy ↦ by
    have := tr_mem_TT (Subtype.coe_le_coe.2 hab) hy.2.1
    rw [tr_tr (Lam_mono (Subtype.coe_le_coe.2 hab))] at this
    exact ⟨hy.1, this, hy.2.2⟩
  have hne (t : Ico δ s) : (K t).Nonempty := by
    obtain ⟨y, hy, rfl⟩ := ((hf t t.property.2).semi δ t.property.1).onto u hu
    exact ⟨y, by rw [← hy.1, tr_tr' (Lam_mono t.property.2.le)], by rwa [hy.1], rfl⟩
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K
    (fun a b ↦ ⟨max a b, hmono _ _ (le_max_left a b), hmono _ _ (le_max_right a b)⟩)
    hne (fun t ↦ (hK t).isCompact) hK
  have h := mem_iInter.1 hy
  refine ⟨y, ⟨(h ⟨δ, le_rfl, hδ⟩).1, ?_, fun t ht ↦ ?_⟩, (h ⟨δ, le_rfl, hδ⟩).2.2⟩
  · have := (h ⟨δ, le_rfl, hδ⟩).2.1.2.1
    rwa [tr_apply_mem (none_mem_Lam _)] at this
  · obtain ⟨t', h1, h2⟩ := hs.2 _ (max_lt hδ ht)
    have := (h ⟨t', (le_max_left _ _).trans h2.le, h1⟩).2.1.2.2 t ((le_max_right _ _).trans_lt h2)
    rwa [tr_tr (Lam_mono (succ_le_of_lt ((le_max_right _ _).trans_lt h2)))] at this

theorem full_limit {B : Book} {F : S → Set Q} {p : S → Q} {s : S} (hs : IsLim s)
    (hcl : ∀ t < s, IsClosed (F t)) (hf : ∀ r < s, Full B.P (TT F) p r)
    (hp : ∀ b < s, ∀ t ≤ b, tr (Lam t) (p b) ∈ TT F t) :
    Full B.P (TT F) p s := by
  have hsup : ∀ y ∈ TT F s, tr (Lam s) y = y := fun y hy ↦ hy.1
  have hse : ∀ δ ≤ s, Semi (TT F s) (TT F δ) (tr (Lam δ)) := by
    intro δ hδ
    rcases hδ.lt_or_eq with hδ | rfl
    · refine ⟨fun y hy ↦ tr_mem_TT hδ.le hy, fun u hu ↦ onto_limit hs hf hδ hu, ?_⟩
      rintro O hO ⟨y, hy, hyO⟩
      obtain ⟨t, h1, h2, n, h3, h4⟩ := exists_bas_limit hs.2 (y := y) hO (by rwa [hsup y hy]) hδ
      obtain ⟨G, hG, hGT, h5⟩ := ((hf t h2).semi δ h1).semi _ (isOpen_bas t n)
        ⟨tr (Lam t) y, tr_mem_TT h2.le hy, (tr_mem_bas le_rfl).2 h3⟩
      refine ⟨G, hG, hGT, fun u hu ↦ ?_⟩
      obtain ⟨w, ⟨hw, hwn⟩, rfl⟩ := h5 u hu
      obtain ⟨y', hy', rfl⟩ := onto_limit hs hf h2 hw
      refine ⟨y', ⟨hy', ?_⟩, (tr_tr (Lam_mono h1) y').symm⟩
      rw [← hsup y' hy']
      exact h4 y' ((tr_mem_bas le_rfl).1 hwn)
    · exact semi_self hsup
  obtain ⟨t₀, h₀⟩ := hs.1
  have hperf : Perf (TT F s) := (hse t₀ h₀.le).perf (hf t₀ h₀).perf
  refine ⟨?_, isCompact_TT hcl, hsup, hse, fun i hi ↦ ?_, hperf, ?_⟩
  · obtain ⟨u, hu⟩ := (hf t₀ h₀).nonempty
    obtain ⟨y, hy, -⟩ := (hse t₀ h₀.le).onto u hu
    exact ⟨y, hy⟩
  · obtain ⟨t, ht, hit⟩ : ∃ t < s, i ∈ Lam t := by
      rcases i with _ | ⟨r, e⟩
      · exact ⟨t₀, h₀, none_mem_Lam _⟩
      · obtain ⟨t, h1, h2⟩ := hs.2 r (some_mem_Lam.1 hi)
        exact ⟨t, h1, some_mem_Lam.2 h2⟩
    refine (((hf t ht).fin i hit).preimage (hse t ht.le) (continuous_tr _)).mono fun y hy ↦ ?_
    simpa only [inft, mem_preimage, mem_ofPred_eq, tr_apply_mem hit] using hy
  · intro δ hδ r hr y hy hyU
    rcases hδ.lt_or_eq with hδ | rfl
    · refine Pres.limit hs hδ fun t h1 h2 ↦ (hf t h2).inv δ h1 r hr _ (fun j ↦ ?_)
        ((Rq.u_iff hr fun j ↦ tr_tr (Lam_mono h1) (y j)).2 hyU)
      rcases hy j with h | ⟨b, h3, h4, h5⟩
      · exact Or.inl (tr_mem_TT h2.le h)
      · rw [h5, tr_tr (Lam_mono h2.le)]
        rcases lt_or_ge b t with hbt | hbt
        · exact Or.inr ⟨b, h3, hbt, rfl⟩
        · exact Or.inl (hp b h4 t hbt)
    · refine Rq.base hperf (fun r hr y hy ↦ hy.1) hse hr (fun j ↦ ?_) hyU
      rcases hy j with h | ⟨b, h1, h2, -⟩
      · exact h
      · exact absurd h2 h1.not_gt

theorem Stage.pt_mem {B : Book} {F : S → Set Q} {p : S → Q} {b : S}
    (h : Stage B (TT F) p b (F b)) {t : S} (ht : t ≤ b) : tr (Lam t) (p b) ∈ TT F t := by
  have h1 := h.ext.semi.maps _ h.pt
  rw [tr_tr (Lam_subset_Mid b)] at h1
  have h2 := tr_mem_TT ht h1
  rwa [tr_tr (Lam_mono ht)] at h2

/-- If the stages before `s` satisfy the conditions, then `TT F s` has the required properties. -/
theorem full_of_stage {B : Book} {F : S → Set Q} {p : S → Q} {s : S}
    (h : ∀ t < s, Stage B (TT F) p t (F t)) : Full B.P (TT F) p s := by
  induction s using WellFoundedLT.induction with
  | ind s ih =>
    have hf (r : S) (hr : r < s) : Full B.P (TT F) p r := ih r hr fun t ht ↦ h t (ht.trans hr)
    by_cases h0 : ∃ t, t < s
    · by_cases h1 : ∀ t < s, ∃ t' < s, t < t'
      · exact full_limit ⟨h0, h1⟩ (fun t ht ↦ (h t ht).ext.compact.isClosed) hf
          fun b hb t ht ↦ (h b hb).pt_mem ht
      · push Not at h1
        obtain ⟨t, ht, ht'⟩ := h1
        obtain rfl : s = succ t := le_antisymm
          (le_of_not_gt fun hlt ↦ (lt_succ t).not_ge (ht' _ hlt)) (succ_le_of_lt ht)
        exact full_succ (h t ht) fun r hr ↦ hf r (hr.trans_lt ht)
    · exact full_zero h0

end TopologyByExample.OpenProblems.Resolved.CpGrow
