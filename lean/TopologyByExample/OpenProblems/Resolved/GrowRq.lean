/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GrowState
import Mathlib.Tactic

/-!
# The requirements of the construction

The requirements of a stage form a countable family, their sets of tuples can be made to avoid a
given finite set, and they are satisfied at the stage at which they appear.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.CpGrow

theorem countable_cond (δ : S) : {c : Cond | ∀ e ∈ c, e.1 < δ}.Countable := by
  classical
  have : {c : Cond | ∀ e ∈ c, e.1 < δ} ⊆
      range fun f : Finset (Iio δ × ℚ × ℚ) ↦ f.image fun e ↦ ((e.1 : S), e.2) := by
    intro c hc
    refine ⟨c.attach.image fun e ↦ (⟨e.val.1, hc _ e.property⟩, e.val.2), ?_⟩
    ext e
    simp only [Finset.mem_image, Finset.mem_attach, true_and, Subtype.exists]
    constructor
    · rintro ⟨_, ⟨e', he', rfl⟩, rfl⟩
      exact he'
    · exact fun he ↦ ⟨_, ⟨e, he, rfl⟩, rfl⟩
  exact (countable_range _).mono this

/-- The sets of tuples that occur in the requirements of stage `δ`. -/
def Sets (P : Set Cond) (T : S → Set Q) (p : S → Q) (δ : S) : Set (Σ k : ℕ, Set (Fin k → S)) :=
  ⋃ r ∈ Rq P T p δ, ⋃ A ∈ r.D, (fun a ↦ ⟨r.k, a⟩) '' A

theorem countable_rq (P : Set Cond) (T : S → Set Q) (p : S → Q) (δ : S) :
    (Rq P T p δ).Countable := by
  refine Countable.union ?_ ?_
  · have : {r | ∃ (k : ℕ) (c₀ : Cond) (dd : Finset (Fin k × ℚ × ℚ)), (∀ e ∈ c₀, e.1 < δ) ∧
        r = req1 (T δ) p δ (omSet P δ c₀ dd)} ⊆ ⋃ k : ℕ, ⋃ dd : Finset (Fin k × ℚ × ℚ),
        (fun c₀ ↦ req1 (T δ) p δ (omSet P δ c₀ dd)) '' {c : Cond | ∀ e ∈ c, e.1 < δ} := by
      rintro r ⟨k, c₀, dd, hc, rfl⟩
      exact mem_iUnion₂.2 ⟨k, dd, c₀, hc, rfl⟩
    exact (countable_iUnion fun k ↦ countable_iUnion fun dd ↦
      (countable_cond δ).image _).mono this
  · refine ((to_countable (Iio δ)).image (req2 T p δ)).mono ?_
    rintro r ⟨-, s', hs, rfl⟩
    exact ⟨s', hs, rfl⟩

theorem countable_sets (P : Set Cond) (T : S → Set Q) (p : S → Q) (δ : S) :
    (Sets P T p δ).Countable := by
  refine (countable_rq P T p δ).biUnion fun r hr ↦ ?_
  rcases hr with ⟨k, c₀, dd, hc, rfl⟩ | ⟨hc, s', hs, rfl⟩
  · exact (countable_singleton _).biUnion fun A hA ↦ by
      obtain rfl := hA
      exact (countable_range _).image _
  · refine ((to_countable _).image _).biUnion fun A hA ↦ ?_
    obtain ⟨n, -, rfl⟩ := hA
    exact ((to_countable _).image _).image _

theorem mem_sets {P : Set Cond} {T : S → Set Q} {p : S → Q} {δ : S} {r : Req}
    (hr : r ∈ Rq P T p δ) {A : Set (Set (Fin r.k → S))} (hA : A ∈ r.D) {a : Set (Fin r.k → S)}
    (ha : a ∈ A) : (⟨r.k, a⟩ : Σ k : ℕ, Set (Fin k → S)) ∈ Sets P T p δ :=
  mem_iUnion₂.2 ⟨r, hr, mem_iUnion₂.2 ⟨A, hA, a, ha, rfl⟩⟩

/-- The sets of tuples can be made to avoid a finite set. -/
theorem Rq.avoid {P : Set Cond} {T : S → Set Q} {p : S → Q} {δ : S}
    (hT : ∀ t < δ, Perf (T t) ∧ ∀ y ∈ T t, tr (Lam t) y = y) {r : Req}
    (hr : r ∈ Rq P T p δ) {A : Set (Set (Fin r.k → S))} (hA : A ∈ r.D) {a : Set (Fin r.k → S)}
    (ha : a ∈ A) (e : Finset S) :
    ∃ a' ∈ A, ∀ z ∈ a', z ∈ a ∧ Injective z ∧ ∀ j, z j ∉ e := by
  classical
  rcases hr with ⟨k, c₀, dd, hc, rfl⟩ | ⟨hc, s', hs, rfl⟩
  · obtain rfl := hA
    obtain ⟨f, rfl⟩ := ha
    refine ⟨_, ⟨f ∪ e.subtype (· ∈ Iio δ), rfl⟩, fun z hz ↦
      ⟨⟨hz.1, fun j b hb ↦ hz.2 j b (Finset.mem_union_left _ hb)⟩, hz.1.1, fun j hj ↦ ?_⟩⟩
    exact hz.2 j ⟨z j, hz.1.2.1 j⟩ (Finset.mem_union_right _ (Finset.mem_subtype.2 hj)) rfl
  · obtain ⟨n, hn, rfl⟩ := hA
    obtain ⟨m, hm, rfl⟩ := ha
    obtain ⟨hp, hsup⟩ := hT s' hs
    have hfin : ((fun b ↦ tr (Lam s') (p b)) '' e).Finite := e.finite_toSet.image _
    obtain ⟨x, hx, hxe⟩ := hp _ (isOpen_bas s' m) hm.1 _ hfin
    obtain ⟨m', h1, h2⟩ := exists_basL (countable_Lam s') (y := x)
      ((isOpen_bas s' m).inter hfin.isClosed.isOpen_compl) (by rw [hsup x hx.1]; exact ⟨hx.2, hxe⟩)
    have h3 : bas s' m' ⊆ bas s' m := fun y hy ↦ (tr_mem_bas le_rfl).1 (h2 y hy).1
    refine ⟨_, ⟨m', ⟨⟨x, hx.1, h1⟩, h3.trans hm.2⟩, rfl⟩, fun z hz ↦
      ⟨⟨hz.1, hz.2.1, h3 hz.2.2⟩, injective_of_subsingleton (α := Fin 1) z, fun j hj ↦ ?_⟩⟩
    have hj0 : j = (0 : Fin 1) := Subsingleton.elim (α := Fin 1) _ _
    exact (h2 _ hz.2.2).2 ⟨z j, hj, by rw [hj0]⟩

/-- Tuples of truncated points at a limit stage depend locally on an earlier stage. -/
theorem exists_tuple_limit {s : S} (hs : IsLim s) {k : ℕ} {y : Fin k → Q} {H : Set (Fin k → Q)}
    (hH : IsOpen H) (hy : (fun j ↦ tr (Lam s) (y j)) ∈ H) {t₀ : S} (h₀ : t₀ < s) :
    ∃ t, t₀ ≤ t ∧ t < s ∧ ∃ H', IsOpen H' ∧ (fun j ↦ tr (Lam t) (y j)) ∈ H' ∧
      ∀ y' : Fin k → Q, (fun j ↦ tr (Lam t) (y' j)) ∈ H' → (fun j ↦ tr (Lam s) (y' j)) ∈ H := by
  classical
  obtain ⟨V, hV, hVs⟩ := isOpen_pi_iff'.1 hH _ hy
  choose t h1 h2 n h3 h4 using fun j ↦ exists_bas_limit hs.2 (hV j).1 (hV j).2 h₀
  have hne : (insert t₀ (Finset.univ.image t)).Nonempty := Finset.insert_nonempty _ _
  have hle (j : Fin k) : t j ≤ (insert t₀ (Finset.univ.image t)).max' hne :=
    Finset.le_max' _ _ (by simp)
  refine ⟨(insert t₀ (Finset.univ.image t)).max' hne, Finset.le_max' _ _ (by simp), ?_,
    {u | ∀ j, u j ∈ bas (t j) (n j)}, ?_, fun j ↦ (tr_mem_bas (hle j)).2 (h3 j),
    fun y' hy' ↦ hVs fun j _ ↦ h4 j _ ((tr_mem_bas (hle j)).1 (hy' j))⟩
  · rw [Finset.max'_lt_iff]
    intro b hb
    rcases Finset.mem_insert.1 hb with rfl | hb
    · exact h₀
    · obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hb
      exact h2 j
  · simp only [ofPred_forall]
    exact isOpen_iInter_of_finite fun j ↦ (isOpen_bas _ _).preimage (continuous_apply j)

/-- A requirement satisfied at earlier stages is satisfied at a limit stage. -/
theorem Pres.limit {p : S → Q} {r : Req} {s : S} (hs : IsLim s) {y : Fin r.k → Q} {t₀ : S}
    (h₀ : t₀ < s) (h : ∀ t, t₀ ≤ t → t < s → Pres p r (Lam t) fun j ↦ tr (Lam t) (y j)) :
    Pres p r (Lam s) y := by
  intro H hH hy
  obtain ⟨t, h1, h2, H', hH', h3, h4⟩ := exists_tuple_limit hs hH hy h₀
  obtain ⟨A, hA, h5⟩ := h t h1 h2 H' hH' (by simpa only [tr_tr Subset.rfl] using h3)
  refine ⟨A, hA, fun a ha ↦ ?_⟩
  obtain ⟨z, hz, h6⟩ := h5 a ha
  exact ⟨z, hz, h4 _ h6⟩

theorem pres_req1 {T : Set Q} {p : S → Q} {δ : S} (hp : Perf T)
    (hsup : ∀ y ∈ T, tr (Lam δ) y = y) {k : ℕ} {Ω : Set (Fin k → S)} {y : Fin k → Q}
    (hy : ∀ j, y j ∈ T) (hU : y ∈ inn T p δ Ω) : Pres p (req1 T p δ Ω) (Lam δ) y := by
  intro H hH hyH
  obtain ⟨O, hO, hyO, hOc⟩ := hU
  refine ⟨_, rfl, ?_⟩
  rintro _ ⟨e, rfl⟩
  obtain ⟨V, hV, hVs⟩ := isOpen_pi_iff'.1 (hO.inter hH) _ ⟨hyO, hyH⟩
  have hfin : ((fun b : Iio δ ↦ tr (Lam δ) (p b)) '' e).Finite := e.finite_toSet.image _
  choose u hu hue using fun j ↦ hp (V j) (hV j).1
    ⟨y j, hy j, by have := (hV j).2; rwa [hsup _ (hy j)] at this⟩ _ hfin
  have hu1 : u ∈ O ∩ H := hVs fun j _ ↦ (hu j).2
  have hW : IsOpen {w : Fin k → Q | ∀ j, w j ∈ ((fun b : Iio δ ↦ tr (Lam δ) (p b)) '' e)ᶜ} := by
    simp only [ofPred_forall]
    exact isOpen_iInter_of_finite fun j ↦ hfin.isClosed.isOpen_compl.preimage (continuous_apply j)
  obtain ⟨_, ⟨h1, h2⟩, z, hz, rfl⟩ := mem_closure_iff.1 (hOc u hu1.1 fun j ↦ (hu j).1) _
    (hH.inter hW) ⟨hu1.2, hue⟩
  exact ⟨z, ⟨hz, fun j b hb hzb ↦ h2 j ⟨b, hb, by simp only [hzb]⟩⟩, h1⟩

theorem pres_req2 {T : S → Set Q} {p : S → Q} {δ s' : S} (hc : Cl T p δ) (hs : s' < δ)
    (hsup : ∀ t ≤ δ, ∀ y ∈ T t, tr (Lam t) y = y) (hse : ∀ t ≤ δ, Semi (T δ) (T t) (tr (Lam t)))
    {y : Fin 1 → Q} (hy : y 0 ∈ T δ) : Pres p (req2 T p δ s') (Lam δ) y := by
  intro H hH hyH
  have hH1 : IsOpen {w : Q | (fun _ ↦ w) ∈ H} := hH.preimage (continuous_pi fun _ ↦ continuous_id)
  have e0 (f : Fin 1 → Q) : (fun _ ↦ f 0) = f := funext fun j ↦ by rw [Subsingleton.elim j 0]
  have key (H' : Set (Fin 1 → Q)) (h : (fun j ↦ tr (Lam δ) (y j)) ∈ H') :
      (fun _ ↦ tr (Lam δ) (y 0)) ∈ H' := by rwa [e0 fun j ↦ tr (Lam δ) (y j)]
  obtain ⟨t, h1, h2, n, h3, h4⟩ := exists_bas_limit hc.1.2 (y := y 0) hH1
    (key H hyH) hs
  obtain ⟨G, hG, ⟨u, hu, huG⟩, h5⟩ := (hse s' hs.le).semi _ (isOpen_bas t n) ⟨y 0, hy, h3⟩
  obtain ⟨n₀, h6, h7⟩ := exists_basL (countable_Lam s') (y := u) hG
    (by rwa [hsup s' hs.le u hu])
  refine ⟨_, ⟨n₀, ⟨u, hu, h6⟩, rfl⟩, ?_⟩
  rintro _ ⟨m, ⟨⟨x, hx, hxm⟩, hmn⟩, rfl⟩
  have hxG : x ∈ G := by
    have := h7 x (hmn hxm)
    rwa [hsup s' hs.le x hx] at this
  obtain ⟨w, ⟨hw, hwn⟩, rfl⟩ := h5 x ⟨hx, hxG⟩
  have hwm : w ∈ bas s' m := (tr_mem_bas le_rfl).1 hxm
  obtain ⟨n₁, h8, h9⟩ := exists_basL (countable_Lam t) (y := w)
    ((isOpen_bas t n).inter (isOpen_bas s' m))
    ⟨(tr_mem_bas le_rfl).2 hwn, (tr_mem_bas h1).2 hwm⟩
  obtain ⟨b, hb1, hb2, hb3⟩ := hc.2 t h2 n₁
    ⟨tr (Lam t) w, (hse t h2.le).maps w hw, (tr_mem_bas le_rfl).2 h8⟩ t h2
  have h10 := h9 _ hb3
  exact ⟨fun _ ↦ b, ⟨h1.trans hb1.le, hb2, (tr_mem_bas h1).1 h10.2⟩,
    h4 _ ((tr_mem_bas le_rfl).1 h10.1)⟩

/-- The requirements of stage `δ` are satisfied at this stage. -/
theorem Rq.base {P : Set Cond} {T : S → Set Q} {p : S → Q} {δ : S} (hp : Perf (T δ))
    (hsup : ∀ t ≤ δ, ∀ y ∈ T t, tr (Lam t) y = y) (hse : ∀ t ≤ δ, Semi (T δ) (T t) (tr (Lam t)))
    {r : Req} (hr : r ∈ Rq P T p δ) {y : Fin r.k → Q} (hy : ∀ j, y j ∈ T δ) (hU : y ∈ r.U) :
    Pres p r (Lam δ) y := by
  rcases hr with ⟨k, c₀, dd, hc, rfl⟩ | ⟨hc, s', hs, rfl⟩
  · exact pres_req1 hp (hsup δ le_rfl) hy hU
  · exact pres_req2 hc hs hsup hse (hy (0 : Fin 1))

theorem inn_iff {T : Set Q} {p : S → Q} {δ : S} {k : ℕ} {Ω : Set (Fin k → S)} {y y' : Fin k → Q}
    (h : ∀ j, tr (Lam δ) (y j) = tr (Lam δ) (y' j)) : y ∈ inn T p δ Ω ↔ y' ∈ inn T p δ Ω := by
  simp only [inn, mem_ofPred_eq, h]

/-- The condition on the tuple in a requirement depends only on the truncated tuple. -/
theorem Rq.u_iff {P : Set Cond} {T : S → Set Q} {p : S → Q} {δ : S} {r : Req}
    (hr : r ∈ Rq P T p δ) {y y' : Fin r.k → Q} (h : ∀ j, tr (Lam δ) (y j) = tr (Lam δ) (y' j)) :
    y ∈ r.U ↔ y' ∈ r.U := by
  rcases hr with ⟨k, c₀, dd, hc, rfl⟩ | ⟨hc, s', hs, rfl⟩
  · exact inn_iff h
  · exact Iff.rfl

/-- The condition on the tuple in a requirement is open. -/
theorem Rq.u_open {P : Set Cond} {T : S → Set Q} {p : S → Q} {δ : S} {r : Req}
    (hr : r ∈ Rq P T p δ) : IsOpen r.U := by
  rcases hr with ⟨k, c₀, dd, hc, rfl⟩ | ⟨hc, s', hs, rfl⟩
  · refine isOpen_iff_mem_nhds.2 fun y hy ↦ ?_
    obtain ⟨O, hO, hyO, h⟩ := hy
    exact mem_of_superset ((hO.preimage (continuous_pi fun j ↦
      (continuous_tr _).comp (continuous_apply j))).mem_nhds hyO) fun y' hy' ↦ ⟨O, hO, hy', h⟩
  · exact isOpen_univ

end TopologyByExample.OpenProblems.Resolved.CpGrow
