/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Topology.Compactness.Compact
public import TopologyByExample.Theorems.AlexandrovLocallyArcConnected
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# A suspension of continuum many open intervals

Take a bottom point, a top point, and for every real `i` an open spine `(0, 1)` joining them.
A set is open if its trace on every spine is open, if it contains the bottom point only when it
contains an initial segment of every spine and the whole of all but countably many spines, and
if it contains the top point only when it contains a final segment of every spine and the whole
of all but finitely many spines.

* Each spine, closed up by the two poles, is an arc, and the basic neighbourhoods are stars around
  a pole or intervals in a spine; so the space is locally arc connected.
* Two points other than the two poles have disjoint neighbourhoods. A sequence converging to both
  poles either visits one spine infinitely often, and then cannot approach both ends of it, or
  visits each spine finitely often, and then avoids a neighbourhood of the bottom point.
* The top point together with the midpoints of all spines is compact (every neighbourhood of the
  top contains all but finitely many midpoints) but not closed: every neighbourhood of the bottom
  contains whole spines, hence midpoints.

The declarations are in the namespace `TopologyByExample.IntervalSuspension`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.IntervalSuspension

/-- The open unit interval, the interior of a spine. -/
abbrev J : Type := Set.Ioo (0 : ℝ) 1

/-- The points: two poles and the interior points of the spines. -/
inductive Pt : Type
  /-- The bottom pole. -/
  | bot : Pt
  /-- The top pole. -/
  | top : Pt
  /-- The point at height `t` on spine `i`. -/
  | sp (i : ℝ) (t : J) : Pt

/-- The trace of a set on a spine. -/
def tr (U : Set Pt) (i : ℝ) : Set J := {t | Pt.sp i t ∈ U}

/-- The spines not contained in a set. -/
def exc (U : Set Pt) : Set ℝ := {i | ∃ t, Pt.sp i t ∉ U}

/-- The condition on a neighbourhood of the bottom pole. -/
def BotOK (U : Set Pt) : Prop :=
  (∀ i, ∃ ε > 0, ∀ t : J, (t : ℝ) < ε → Pt.sp i t ∈ U) ∧ (exc U).Countable

/-- The condition on a neighbourhood of the top pole. -/
def TopOK (U : Set Pt) : Prop :=
  (∀ i, ∃ ε > 0, ∀ t : J, 1 - ε < (t : ℝ) → Pt.sp i t ∈ U) ∧ (exc U).Finite

theorem excInter (U V : Set Pt) : exc (U ∩ V) ⊆ exc U ∪ exc V := by
  rintro i ⟨t, ht⟩
  by_cases hU : Pt.sp i t ∈ U
  · exact Or.inr ⟨t, fun hV ↦ ht ⟨hU, hV⟩⟩
  · exact Or.inl ⟨t, hU⟩

theorem excMono {U V : Set Pt} (h : U ⊆ V) : exc V ⊆ exc U :=
  fun _ ⟨t, ht⟩ ↦ ⟨t, fun hU ↦ ht (h hU)⟩

theorem excUniv : exc univ = ∅ := eq_empty_of_forall_notMem fun _ ⟨_, ht⟩ ↦ ht trivial

instance : TopologicalSpace Pt where
  IsOpen U := (∀ i, IsOpen (tr U i)) ∧ (Pt.bot ∈ U → BotOK U) ∧ (Pt.top ∈ U → TopOK U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ,
    fun _ ↦ ⟨fun _ ↦ ⟨1, one_pos, fun _ _ ↦ trivial⟩, by rw [excUniv]; exact countable_empty⟩,
    fun _ ↦ ⟨fun _ ↦ ⟨1, one_pos, fun _ _ ↦ trivial⟩, by rw [excUniv]; exact finite_empty⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun i ↦ (hU.1 i).inter (hV.1 i), fun hb ↦ ?_, fun ht ↦ ?_⟩
    · obtain ⟨hU1, hU2⟩ := hU.2.1 hb.1
      obtain ⟨hV1, hV2⟩ := hV.2.1 hb.2
      refine ⟨fun i ↦ ?_, (hU2.union hV2).mono (excInter U V)⟩
      obtain ⟨a, ha, hA⟩ := hU1 i
      obtain ⟨b, hb, hB⟩ := hV1 i
      exact ⟨min a b, lt_min ha hb, fun t h ↦
        ⟨hA t (h.trans_le (min_le_left _ _)), hB t (h.trans_le (min_le_right _ _))⟩⟩
    · obtain ⟨hU1, hU2⟩ := hU.2.2 ht.1
      obtain ⟨hV1, hV2⟩ := hV.2.2 ht.2
      refine ⟨fun i ↦ ?_, (hU2.union hV2).subset (excInter U V)⟩
      obtain ⟨a, ha, hA⟩ := hU1 i
      obtain ⟨b, hb, hB⟩ := hV1 i
      refine ⟨min a b, lt_min ha hb, fun t h ↦ ⟨hA t ?_, hB t ?_⟩⟩
      · linarith [min_le_left a b]
      · linarith [min_le_right a b]
  isOpen_sUnion F hF := by
    refine ⟨fun i ↦ ?_, fun hb ↦ ?_, fun ht ↦ ?_⟩
    · have : tr (⋃₀ F) i = ⋃ U ∈ F, tr U i := by ext t; simp [tr]
      rw [this]
      exact isOpen_biUnion fun U hU ↦ (hF U hU).1 i
    · obtain ⟨U, hUF, hbU⟩ := mem_sUnion.1 hb
      obtain ⟨h1, h2⟩ := (hF U hUF).2.1 hbU
      refine ⟨fun i ↦ ?_, h2.mono (excMono (subset_sUnion_of_mem hUF))⟩
      obtain ⟨a, ha, hA⟩ := h1 i
      exact ⟨a, ha, fun t h ↦ mem_sUnion.2 ⟨U, hUF, hA t h⟩⟩
    · obtain ⟨U, hUF, htU⟩ := mem_sUnion.1 ht
      obtain ⟨h1, h2⟩ := (hF U hUF).2.2 htU
      refine ⟨fun i ↦ ?_, h2.subset (excMono (subset_sUnion_of_mem hUF))⟩
      obtain ⟨a, ha, hA⟩ := h1 i
      exact ⟨a, ha, fun t h ↦ mem_sUnion.2 ⟨U, hUF, hA t h⟩⟩

theorem isOpenIff {U : Set Pt} :
    IsOpen U ↔ (∀ i, IsOpen (tr U i)) ∧ (Pt.bot ∈ U → BotOK U) ∧ (Pt.top ∈ U → TopOK U) :=
  Iff.rfl

/-- A set given by its membership conditions at the poles and on the spines. -/
def pred (b c : Prop) (f : ℝ → J → Prop) : Pt → Prop
  | .bot => b
  | .top => c
  | .sp i t => f i t

/-- The set with prescribed membership at the poles and on the spines. -/
def mkSet (b c : Prop) (f : ℝ → J → Prop) : Set Pt := {p | pred b c f p}

theorem isOpenMkSet {b c : Prop} {f : ℝ → J → Prop} (h1 : ∀ i, IsOpen {t | f i t})
    (h2 : b → (∀ i, ∃ ε > 0, ∀ t : J, (t : ℝ) < ε → f i t) ∧ {i | ∃ t, ¬ f i t}.Countable)
    (h3 : c → (∀ i, ∃ ε > 0, ∀ t : J, 1 - ε < (t : ℝ) → f i t) ∧ {i | ∃ t, ¬ f i t}.Finite) :
    IsOpen (mkSet b c f) :=
  ⟨h1, h2, h3⟩

theorem isOpenSpineLt (i : ℝ) (a : ℝ) (k : ℝ) :
    IsOpen {t : J | k ≠ i ∨ (t : ℝ) < a} := by
  by_cases h : k = i
  · simpa [h] using isOpen_lt continuous_subtypeVal continuous_const
  · simp [h]

theorem isOpenSpineGt (i : ℝ) (a : ℝ) (k : ℝ) :
    IsOpen {t : J | k ≠ i ∨ a < (t : ℝ)} := by
  by_cases h : k = i
  · simpa [h] using isOpen_lt continuous_const continuous_subtypeVal
  · simp [h]

theorem isOpenOnSpine (i : ℝ) (P : ℝ → Prop) (hP : IsOpen {x | P x}) (k : ℝ) :
    IsOpen {t : J | k = i ∧ P t} := by
  by_cases h : k = i
  · simpa [h] using hP.preimage continuous_subtypeVal
  · simp [h]

/-! ### Separation -/

theorem notTendstoOfDisjoint {u : ℕ → Pt} {a b : Pt} {U V : Set Pt} (hU : IsOpen U)
    (hV : IsOpen V) (ha : a ∈ U) (hb : b ∈ V) (hd : ∀ p, p ∈ U → p ∈ V → False)
    (hua : Tendsto u atTop (𝓝 a)) (hub : Tendsto u atTop (𝓝 b)) : False := by
  obtain ⟨n, hn1, hn2⟩ := ((hua.eventually (hU.mem_nhds ha)).and
    (hub.eventually (hV.mem_nhds hb))).exists
  exact hd _ hn1 hn2

/-- Two distinct points that are not the two poles are separated by disjoint open sets. -/
theorem separated (a b : Pt) (hab : a ≠ b) (h1 : ¬ (a = .bot ∧ b = .top))
    (h2 : ¬ (a = .top ∧ b = .bot)) : ∃ U V : Set Pt, IsOpen U ∧ IsOpen V ∧ a ∈ U ∧ b ∈ V ∧
      ∀ p, p ∈ U → p ∈ V → False := by
  -- a spine point against a pole
  have spBot (i : ℝ) (s : J) : ∃ U V : Set Pt, IsOpen U ∧ IsOpen V ∧ Pt.sp i s ∈ U ∧
      Pt.bot ∈ V ∧ ∀ p, p ∈ U → p ∈ V → False := by
    refine ⟨mkSet False False (fun k t ↦ k = i ∧ (s : ℝ) / 2 < t),
      mkSet True False (fun k t ↦ k ≠ i ∨ (t : ℝ) < (s : ℝ) / 2),
      isOpenMkSet (fun k ↦ isOpenOnSpine i _ (isOpen_lt continuous_const continuous_id) k)
        False.elim False.elim,
      isOpenMkSet (fun k ↦ isOpenSpineLt i _ k) (fun _ ↦ ⟨fun k ↦ ⟨(s : ℝ) / 2,
        half_pos s.property.1, fun _ h ↦ Or.inr h⟩, (countable_singleton i).mono fun k ⟨t, ht⟩ ↦ by
          by_contra hk; exact ht (Or.inl hk)⟩) False.elim,
      ⟨rfl, half_lt_self s.property.1⟩, trivial, fun p hU hV ↦ ?_⟩
    cases p with
    | bot => exact hU
    | top => exact hU
    | sp k t =>
      obtain ⟨rfl, ht⟩ := hU
      rcases hV with hV | hV
      · exact hV rfl
      · linarith
  have spTop (i : ℝ) (s : J) : ∃ U V : Set Pt, IsOpen U ∧ IsOpen V ∧ Pt.sp i s ∈ U ∧
      Pt.top ∈ V ∧ ∀ p, p ∈ U → p ∈ V → False := by
    have hs := s.property
    refine ⟨mkSet False False (fun k t ↦ k = i ∧ (t : ℝ) < (1 + s) / 2),
      mkSet False True (fun k t ↦ k ≠ i ∨ (1 + s) / 2 < (t : ℝ)),
      isOpenMkSet (fun k ↦ isOpenOnSpine i _ (isOpen_lt continuous_id continuous_const) k)
        False.elim False.elim,
      isOpenMkSet (fun k ↦ isOpenSpineGt i _ k) False.elim (fun _ ↦ ⟨fun k ↦ ⟨(1 - s) / 2,
        by linarith [hs.2], fun t h ↦ Or.inr (by linarith)⟩,
        (finite_singleton i).subset fun k ⟨t, ht⟩ ↦ by
          by_contra hk; exact ht (Or.inl hk)⟩),
      ⟨rfl, by linarith [hs.2]⟩, trivial, fun p hU hV ↦ ?_⟩
    cases p with
    | bot => exact hU
    | top => exact hU
    | sp k t =>
      obtain ⟨rfl, ht⟩ := hU
      rcases hV with hV | hV
      · exact hV rfl
      · linarith
  have spSp (i j : ℝ) (s r : J) (hne : Pt.sp i s ≠ Pt.sp j r) : ∃ U V : Set Pt, IsOpen U ∧
      IsOpen V ∧ Pt.sp i s ∈ U ∧ Pt.sp j r ∈ V ∧ ∀ p, p ∈ U → p ∈ V → False := by
    by_cases hij : i = j
    · subst hij
      have hsr : (s : ℝ) ≠ r := fun h ↦ hne (by rw [Subtype.ext h])
      rcases hsr.lt_or_gt with h | h
      · refine ⟨mkSet False False (fun k t ↦ k = i ∧ (t : ℝ) < (s + r) / 2),
          mkSet False False (fun k t ↦ k = i ∧ (s + r) / 2 < (t : ℝ)),
          isOpenMkSet (fun k ↦ isOpenOnSpine i _ (isOpen_lt continuous_id continuous_const) k)
            False.elim False.elim,
          isOpenMkSet (fun k ↦ isOpenOnSpine i _ (isOpen_lt continuous_const continuous_id) k)
            False.elim False.elim, ⟨rfl, by linarith⟩, ⟨rfl, by linarith⟩, fun p hU hV ↦ ?_⟩
        cases p with
        | bot => exact hU
        | top => exact hU
        | sp k t => exact absurd (hU.2.trans hV.2) (lt_irrefl _)
      · refine ⟨mkSet False False (fun k t ↦ k = i ∧ (s + r) / 2 < (t : ℝ)),
          mkSet False False (fun k t ↦ k = i ∧ (t : ℝ) < (s + r) / 2),
          isOpenMkSet (fun k ↦ isOpenOnSpine i _ (isOpen_lt continuous_const continuous_id) k)
            False.elim False.elim,
          isOpenMkSet (fun k ↦ isOpenOnSpine i _ (isOpen_lt continuous_id continuous_const) k)
            False.elim False.elim, ⟨rfl, by linarith⟩, ⟨rfl, by linarith⟩, fun p hU hV ↦ ?_⟩
        cases p with
        | bot => exact hU
        | top => exact hU
        | sp k t => exact absurd (hU.2.trans hV.2) (lt_irrefl _)
    · refine ⟨mkSet False False (fun k _ ↦ k = i), mkSet False False (fun k _ ↦ k = j),
        isOpenMkSet (fun _ ↦ isOpen_const) False.elim False.elim,
        isOpenMkSet (fun _ ↦ isOpen_const) False.elim False.elim, rfl, rfl, fun p hU hV ↦ ?_⟩
      cases p with
      | bot => exact hU
      | top => exact hU
      | sp k t => exact hij (hU.symm.trans hV)
  have flipSep {a b : Pt} (h : ∃ U V : Set Pt, IsOpen U ∧ IsOpen V ∧ a ∈ U ∧ b ∈ V ∧
      ∀ p, p ∈ U → p ∈ V → False) : ∃ U V : Set Pt, IsOpen U ∧ IsOpen V ∧ b ∈ U ∧ a ∈ V ∧
      ∀ p, p ∈ U → p ∈ V → False := by
    obtain ⟨U, V, hU, hV, ha, hb, hd⟩ := h
    exact ⟨V, U, hV, hU, hb, ha, fun p h1 h2 ↦ hd p h2 h1⟩
  cases a with
  | bot =>
    cases b with
    | bot => exact absurd rfl hab
    | top => exact absurd ⟨rfl, rfl⟩ h1
    | sp j r => exact flipSep (spBot j r)
  | top =>
    cases b with
    | bot => exact absurd ⟨rfl, rfl⟩ h2
    | top => exact absurd rfl hab
    | sp j r => exact flipSep (spTop j r)
  | sp i s =>
    cases b with
    | bot => exact spBot i s
    | top => exact spTop i s
    | sp j r => exact spSp i j s r hab

/-- The complement of the bottom pole is open. -/
theorem isOpenNeBot : IsOpen (mkSet False True fun _ _ ↦ True) :=
  isOpenMkSet (fun _ ↦ isOpen_univ) False.elim fun _ ↦
    ⟨fun _ ↦ ⟨1, one_pos, fun _ _ ↦ trivial⟩,
      (finite_empty).subset fun _ ⟨_, ht⟩ ↦ ht trivial⟩

/-- The height of a spine point on spine `k`, with a default elsewhere. -/
noncomputable def height (k : ℝ) : Pt → J
  | .sp i t => if i = k then t else ⟨1 / 2, by norm_num, by norm_num⟩
  | _ => ⟨1 / 2, by norm_num, by norm_num⟩

/-- No sequence converges to both poles. -/
theorem notBotTop {u : ℕ → Pt} (hb : Tendsto u atTop (𝓝 .bot))
    (ht : Tendsto u atTop (𝓝 .top)) : False := by
  by_cases hfreq : ∃ i, ∃ᶠ n in atTop, ∃ t, u n = .sp i t
  · obtain ⟨i, hi⟩ := hfreq
    have hB : IsOpen (mkSet True False fun k t ↦ k ≠ i ∨ (t : ℝ) < 1 / 2) :=
      isOpenMkSet (fun k ↦ isOpenSpineLt i _ k) (fun _ ↦ ⟨fun _ ↦ ⟨1 / 2, by norm_num,
        fun _ h ↦ Or.inr h⟩, (countable_singleton i).mono fun k ⟨t, ht⟩ ↦ by
          by_contra hk; exact ht (Or.inl hk)⟩) False.elim
    have hT : IsOpen (mkSet False True fun k t ↦ k ≠ i ∨ 1 / 2 < (t : ℝ)) :=
      isOpenMkSet (fun k ↦ isOpenSpineGt i _ k) False.elim (fun _ ↦ ⟨fun _ ↦ ⟨1 / 2,
        by norm_num, fun _ h ↦ Or.inr (by linarith)⟩, (finite_singleton i).subset
          fun k ⟨t, ht⟩ ↦ by by_contra hk; exact ht (Or.inl hk)⟩)
    obtain ⟨n, ⟨t, htn⟩, hn1, hn2⟩ := (hi.and_eventually ((hb.eventually (hB.mem_nhds trivial)).and
      (ht.eventually (hT.mem_nhds trivial)))).exists
    rw [htn] at hn1 hn2
    rcases hn1 with h | h
    · exact h rfl
    rcases hn2 with h' | h'
    · exact h' rfl
    linarith
  push Not at hfreq
  have hfin (k : ℝ) : {t : J | Pt.sp k t ∈ range u}.Finite := by
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hfreq k)
    refine ((finite_lt_nat N).image fun n ↦ height k (u n)).subset ?_
    rintro t ⟨n, hn⟩
    refine ⟨n, ?_, ?_⟩
    · by_contra h
      exact hN n (not_lt.1 h) t hn
    · simp [hn, height]
  have hB : IsOpen (mkSet True False fun k t ↦ Pt.sp k t ∉ range u) := by
    refine isOpenMkSet (fun k ↦ (hfin k).isClosed.isOpen_compl) (fun _ ↦ ⟨fun k ↦ ?_, ?_⟩)
      False.elim
    · have hc : IsOpen (Subtype.val '' {t : J | Pt.sp k t ∈ range u})ᶜ :=
        ((hfin k).image _).isClosed.isOpen_compl
      have h0 : (0 : ℝ) ∈ (Subtype.val '' {t : J | Pt.sp k t ∈ range u})ᶜ :=
        fun ⟨t, _, ht⟩ ↦ (ne_of_gt t.property.1) ht
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hc 0 h0
      refine ⟨ε, hε, fun t htε htu ↦ hball ?_ ⟨t, htu, rfl⟩⟩
      rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos t.property.1]
      exact htε
    · refine (countable_range fun n ↦ match u n with | .sp i _ => i | _ => 0).mono ?_
      rintro k ⟨t, ht⟩
      obtain ⟨n, hn⟩ := not_not.1 ht
      exact ⟨n, by simp [hn]⟩
  obtain ⟨n, hn1, hn2⟩ := ((hb.eventually (hB.mem_nhds trivial)).and
    (ht.eventually (isOpenNeBot.mem_nhds trivial))).exists
  cases hu : u n with
  | bot => rw [hu] at hn2; exact hn2
  | top => rw [hu] at hn1; exact hn1
  | sp k t => rw [hu] at hn1; exact hn1 ⟨n, hu⟩

/-- Sequential limits are unique. -/
theorem uniqueSequentialLimitsSpace : UniqueSequentialLimitsSpace Pt := by
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  by_contra hab
  by_cases h1 : a = .bot ∧ b = .top
  · obtain ⟨rfl, rfl⟩ := h1
    exact notBotTop ha hb
  by_cases h2 : a = .top ∧ b = .bot
  · obtain ⟨rfl, rfl⟩ := h2
    exact notBotTop hb ha
  obtain ⟨U, V, hU, hV, haU, hbV, hd⟩ := separated a b hab h1 h2
  exact notTendstoOfDisjoint hU hV haU hbV hd ha hb


/-! ### Arcs -/

/-- Spine `i` parametrised by the real line, sent to the poles outside `(0, 1)`. -/
noncomputable def G (i : ℝ) (t : ℝ) : Pt :=
  if h : t ≤ 0 then .bot else if h' : 1 ≤ t then .top else .sp i ⟨t, not_le.1 h, not_le.1 h'⟩

theorem gLe (i : ℝ) {t : ℝ} (h : t ≤ 0) : G i t = .bot := by simp [G, h]

theorem gGe (i : ℝ) {t : ℝ} (h : 1 ≤ t) : G i t = .top := by
  have h0 : ¬ t ≤ 0 := fun h' ↦ by linarith
  simp [G, h0, h]

theorem gMem (i : ℝ) {t : ℝ} (h : t ∈ Ioo (0 : ℝ) 1) : G i t = .sp i ⟨t, h⟩ := by
  simp [G, not_le.2 h.1, not_le.2 h.2]

/-- The height of a point. -/
def pos : Pt → ℝ
  | .bot => 0
  | .top => 1
  | .sp _ t => t

/-- The spine of a point (`0` for the poles). -/
def lab : Pt → ℝ
  | .sp i _ => i
  | _ => 0

theorem gPosLab (p : Pt) : G (lab p) (pos p) = p := by
  cases p with
  | bot => exact gLe 0 le_rfl
  | top => exact gGe 0 le_rfl
  | sp i t => exact gMem i t.property

theorem posMem (p : Pt) : pos p ∈ Icc (0 : ℝ) 1 := by
  cases p with
  | bot => exact ⟨le_rfl, zero_le_one⟩
  | top => exact ⟨zero_le_one, le_rfl⟩
  | sp i t => exact ⟨t.property.1.le, t.property.2.le⟩

theorem posG (i : ℝ) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : pos (G i t) = t := by
  rcases eq_or_lt_of_le ht.1 with h | h
  · rw [← h, gLe i le_rfl]; rfl
  rcases eq_or_lt_of_le ht.2 with h' | h'
  · rw [h', gGe i le_rfl]; rfl
  · rw [gMem i ⟨h, h'⟩]; rfl

theorem labG (i : ℝ) {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1) : lab (G i t) = i := by
  rw [gMem i ht]; rfl

theorem continuousG (i : ℝ) : Continuous (G i) := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff_forall_mem_open.2 fun t ht ↦ ?_
  rcases le_or_gt t 0 with h0 | h0
  · rw [mem_preimage, gLe i h0] at ht
    obtain ⟨ε, hε, hA⟩ := (hU.2.1 ht).1 i
    refine ⟨Iio (min ε 1), fun s hs ↦ ?_, isOpen_Iio, lt_of_le_of_lt h0 (lt_min hε one_pos)⟩
    have hs' : s < min ε 1 := hs
    rcases le_or_gt s 0 with hs0 | hs0
    · rw [mem_preimage, gLe i hs0]; exact ht
    · have hs1 : s < 1 := hs'.trans_le (min_le_right _ _)
      rw [mem_preimage, gMem i ⟨hs0, hs1⟩]
      exact hA _ (hs'.trans_le (min_le_left _ _))
  rcases le_or_gt 1 t with h1 | h1
  · rw [mem_preimage, gGe i h1] at ht
    obtain ⟨ε, hε, hA⟩ := (hU.2.2 ht).1 i
    refine ⟨Ioi (max (1 - ε) 0), fun s hs ↦ ?_, isOpen_Ioi,
      max_lt (by linarith) (by linarith)⟩
    have hs' : max (1 - ε) 0 < s := hs
    rcases le_or_gt 1 s with hs1 | hs1
    · rw [mem_preimage, gGe i hs1]; exact ht
    · have hs0 : 0 < s := (le_max_right _ _).trans_lt hs'
      rw [mem_preimage, gMem i ⟨hs0, hs1⟩]
      exact hA _ ((le_max_left _ _).trans_lt hs')
  · rw [mem_preimage, gMem i ⟨h0, h1⟩] at ht
    obtain ⟨W, hW, hWe⟩ := isOpen_induced_iff.1 (hU.1 i)
    have htW : t ∈ W := by
      have : (⟨t, h0, h1⟩ : J) ∈ Subtype.val ⁻¹' W := hWe ▸ ht
      exact this
    refine ⟨W ∩ Ioo 0 1, fun s ⟨hsW, hs⟩ ↦ ?_, hW.inter isOpen_Ioo, htW, h0, h1⟩
    rw [mem_preimage, gMem i hs]
    have : (⟨s, hs⟩ : J) ∈ Subtype.val ⁻¹' W := hsW
    rw [hWe] at this
    exact this

/-- The arc along spine `i` from height `a` to height `b`. -/
noncomputable def seg (i a b : ℝ) : Path (G i a) (G i b) :=
  (Path.segment a b).map (continuousG i)

theorem segMem (i a b : ℝ) (u : unitInterval) : ∃ v ∈ uIcc a b, seg i a b u = G i v := by
  refine ⟨Path.segment a b u, ?_, rfl⟩
  rw [← segment_eq_uIcc, ← Path.range_segment]
  exact mem_range_self u

theorem segInjective (i : ℝ) {a b : ℝ} (ha : a ∈ Icc (0 : ℝ) 1) (hb : b ∈ Icc (0 : ℝ) 1)
    (hab : a ≠ b) : Injective (seg i a b) := by
  intro u w h
  obtain ⟨v, hv, hvu⟩ := segMem i a b u
  obtain ⟨v', hv', hvw⟩ := segMem i a b w
  have hsub : uIcc a b ⊆ Icc (0 : ℝ) 1 := uIcc_subset_Icc ha hb
  apply Path.segment_injective_of_ne hab
  have e1 : seg i a b u = G i (Path.segment a b u) := rfl
  have e2 : seg i a b w = G i (Path.segment a b w) := rfl
  rw [← posG i (hsub (show (Path.segment a b u : ℝ) ∈ uIcc a b by
      rw [← segment_eq_uIcc, ← Path.range_segment]; exact mem_range_self u)),
    ← posG i (hsub (show (Path.segment a b w : ℝ) ∈ uIcc a b by
      rw [← segment_eq_uIcc, ← Path.range_segment]; exact mem_range_self w)),
    ← e1, ← e2, h]

/-- A subspace missing at least one pole is Hausdorff. -/
theorem t2Space_of_notMem_pole {V : Set Pt} (hV : Pt.bot ∉ V ∨ Pt.top ∉ V) : T2Space V := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have h1 : ¬ (x.val = .bot ∧ y.val = .top) := fun ⟨hx, hy⟩ ↦
    hV.elim (fun hb ↦ hb (hx ▸ x.property)) (fun ht ↦ ht (hy ▸ y.property))
  have h2 : ¬ (x.val = .top ∧ y.val = .bot) := fun ⟨hx, hy⟩ ↦
    hV.elim (fun hb ↦ hb (hy ▸ y.property)) (fun ht ↦ ht (hx ▸ x.property))
  obtain ⟨U, W, hU, hW, hxU, hyW, hd⟩ :=
    separated x.val y.val (fun h ↦ hxy (Subtype.ext h)) h1 h2
  exact ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' W, hU.preimage continuous_subtypeVal,
    hW.preimage continuous_subtypeVal, hxU, hyW,
    Set.disjoint_left.2 fun z hzU hzW ↦ hd z.val hzU hzW⟩

/-- A Hausdorff subspace all of whose pairs of distinct points are joined by injective paths inside
`V` is arc connected as a subspace. -/
theorem arcSub {V : Set Pt} [T2Space V] (hV : ∀ x ∈ V, ∀ y ∈ V, x ≠ y →
    ∃ p : Path x y, Injective p ∧ ∀ u, p u ∈ V) : ArcConnectedSpace V := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp, hpV⟩ := hV x x.property y y.property fun h ↦ hxy (Subtype.ext h)
  let q : Path x y :=
    ⟨⟨fun u ↦ ⟨p u, hpV u⟩, p.continuous.subtype_mk _⟩, Subtype.ext p.source, Subtype.ext p.target⟩
  exact ⟨q, (q.continuous.isClosedEmbedding fun u w h ↦ hp (congrArg Subtype.val h)).isEmbedding⟩

/-- Two points on a common spine whose connecting segment lies in `V` are joined by an arc in
`V`. -/
theorem segArc {V : Set Pt} (i : ℝ) {x y : Pt} (hxy : x ≠ y) (hx : G i (pos x) = x)
    (hy : G i (pos y) = y) (hV : ∀ v ∈ uIcc (pos x) (pos y), G i v ∈ V) :
    ∃ p : Path x y, Injective p ∧ ∀ u, p u ∈ V := by
  have hne : pos x ≠ pos y := fun h ↦ hxy (by rw [← hx, ← hy, h])
  refine ⟨(seg i (pos x) (pos y)).cast hx.symm hy.symm,
    segInjective i (posMem x) (posMem y) hne, fun u ↦ ?_⟩
  obtain ⟨v, hv, hvu⟩ := segMem i (pos x) (pos y) u
  change seg i (pos x) (pos y) u ∈ V
  rw [hvu]
  exact hV v hv

/-- A Hausdorff set star-shaped towards a pole (`e = 0` for the bottom, `e = 1` for the top) is
arc connected. -/
theorem starArc {V : Set Pt} [T2Space V] {e : ℝ} (he : e = 0 ∨ e = 1)
    (hstar : ∀ i t, t ∈ Icc (0 : ℝ) 1 → G i t ∈ V → ∀ v ∈ uIcc e t, G i v ∈ V) :
    ArcConnectedSpace V := by
  have hpole (i j : ℝ) : G i e = G j e := by
    rcases he with rfl | rfl
    · rw [gLe i le_rfl, gLe j le_rfl]
    · rw [gGe i le_rfl, gGe j le_rfl]
  have heI : e ∈ Icc (0 : ℝ) 1 := by rcases he with rfl | rfl <;> norm_num
  have hsplit {a b : ℝ} (ha : a ∈ Icc (0 : ℝ) 1) (hb : b ∈ Icc (0 : ℝ) 1) :
      uIcc a b ⊆ uIcc e a ∪ uIcc e b := by
    intro v hv
    rw [mem_uIcc] at hv
    rcases he with rfl | rfl
    · rcases hv with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact Or.inr (mem_uIcc.2 (Or.inl ⟨ha.1.trans h1, h2⟩))
      · exact Or.inl (mem_uIcc.2 (Or.inl ⟨hb.1.trans h1, h2⟩))
    · rcases hv with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact Or.inl (mem_uIcc.2 (Or.inr ⟨h1, h2.trans hb.2⟩))
      · exact Or.inr (mem_uIcc.2 (Or.inr ⟨h1, h2.trans ha.2⟩))
  have hcase (i : ℝ) {x y : Pt} (hxV : x ∈ V) (hyV : y ∈ V) (hxy : x ≠ y)
      (hx : G i (pos x) = x) (hy : G i (pos y) = y) :
      ∃ p : Path x y, Injective p ∧ ∀ u, p u ∈ V :=
    segArc i hxy hx hy fun v hv ↦ by
      rcases hsplit (posMem x) (posMem y) hv with h | h
      · exact hstar i _ (posMem x) (by rw [hx]; exact hxV) v h
      · exact hstar i _ (posMem y) (by rw [hy]; exact hyV) v h
  have isPole (p : Pt) (h : p = .bot ∨ p = .top) (i : ℝ) : G i (pos p) = p := by
    rcases h with rfl | rfl
    · exact gLe i le_rfl
    · exact gGe i le_rfl
  refine arcSub fun x hxV y hyV hxy ↦ ?_
  by_cases hxp : x = .bot ∨ x = .top
  · exact hcase (lab y) hxV hyV hxy (isPole x hxp _) (gPosLab y)
  by_cases hyp : y = .bot ∨ y = .top
  · exact hcase (lab x) hxV hyV hxy (gPosLab x) (isPole y hyp _)
  by_cases hl : lab x = lab y
  · exact hcase (lab x) hxV hyV hxy (gPosLab x) (hl ▸ gPosLab y)
  -- two spine points on different spines: go through the pole
  have hxI : pos x ∈ Ioo (0 : ℝ) 1 := by
    cases x with
    | bot => exact absurd (Or.inl rfl) hxp
    | top => exact absurd (Or.inr rfl) hxp
    | sp i t => exact t.property
  have hyI : pos y ∈ Ioo (0 : ℝ) 1 := by
    cases y with
    | bot => exact absurd (Or.inl rfl) hyp
    | top => exact absurd (Or.inr rfl) hyp
    | sp i t => exact t.property
  have hxe : pos x ≠ e := by rcases he with rfl | rfl <;> [exact hxI.1.ne'; exact hxI.2.ne]
  have hye : e ≠ pos y := by rcases he with rfl | rfl <;> [exact hyI.1.ne; exact hyI.2.ne']
  let p : Path x (G (lab x) e) := (seg (lab x) (pos x) e).cast (gPosLab x).symm rfl
  let q : Path (G (lab x) e) y :=
    (seg (lab y) e (pos y)).cast (hpole (lab x) (lab y)) (gPosLab y).symm
  have hp : Injective p := segInjective _ (posMem x) heI hxe
  have hq : Injective q := segInjective _ heI (posMem y) hye
  -- a point of `p` on spine `lab y`, or a pole, is the pole `G _ e`
  have hmeet : ∀ s t, p s = q t → p s = G (lab x) e := by
    intro s t h
    obtain ⟨v, hv, hvs⟩ := segMem (lab x) (pos x) e s
    obtain ⟨w, hw, hwt⟩ := segMem (lab y) e (pos y) t
    change seg (lab x) (pos x) e s = seg (lab y) e (pos y) t at h
    change seg (lab x) (pos x) e s = G (lab x) e
    rw [hvs] at h ⊢
    rw [hwt] at h
    have hvI : v ∈ Icc (0 : ℝ) 1 := uIcc_subset_Icc (posMem x) heI hv
    have hwI : w ∈ Icc (0 : ℝ) 1 := uIcc_subset_Icc heI (posMem y) hw
    by_cases hvo : v ∈ Ioo (0 : ℝ) 1
    · by_cases hwo : w ∈ Ioo (0 : ℝ) 1
      · have := congrArg lab h
        rw [labG _ hvo, labG _ hwo] at this
        exact absurd this hl
      · have hw01 : w = 0 ∨ w = 1 := by
          rcases eq_or_lt_of_le hwI.1 with h0 | h0
          · exact Or.inl h0.symm
          · exact Or.inr (le_antisymm hwI.2 (not_lt.1 fun h1 ↦ hwo ⟨h0, h1⟩))
        have := congrArg pos h
        rw [posG _ hvI, posG _ hwI] at this
        rcases hw01 with rfl | rfl
        · exact absurd this hvo.1.ne'
        · exact absurd this hvo.2.ne
    · have hv01 : v = e := by
        rw [mem_uIcc] at hv
        rcases he with rfl | rfl
        · rcases hv with ⟨h1, h2⟩ | ⟨h1, h2⟩
          · exact absurd (h1.trans h2) (not_le.2 hxI.1)
          · rcases eq_or_lt_of_le h1 with h0 | h0
            · exact h0.symm
            · exact absurd ⟨h0, h2.trans_lt hxI.2⟩ hvo
        · rcases hv with ⟨h1, h2⟩ | ⟨h1, h2⟩
          · rcases eq_or_lt_of_le h2 with h0 | h0
            · exact h0
            · exact absurd ⟨hxI.1.trans_le h1, h0⟩ hvo
          · exact absurd (h1.trans h2) (not_le.2 hxI.2)
      rw [hv01]
  exact ⟨p.trans q, TopologyByExample.injective_trans hp hq hmeet, fun u ↦ by
    rw [Path.trans_apply]
    split_ifs
    · obtain ⟨v, hv, hvs⟩ := segMem (lab x) (pos x) e ⟨2 * (u : ℝ), _⟩
      change seg _ _ _ _ ∈ V
      rw [hvs]
      exact hstar (lab x) (pos x) (posMem x) ((gPosLab x).symm ▸ hxV) v
        (by rw [uIcc_comm]; exact hv)
    · obtain ⟨v, hv, hvs⟩ := segMem (lab y) e (pos y) ⟨2 * (u : ℝ) - 1, _⟩
      change seg _ _ _ _ ∈ V
      rw [hvs]
      exact hstar (lab y) (pos y) (posMem y) ((gPosLab y).symm ▸ hyV) v hv⟩


/-- The space is locally arc connected. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace Pt := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  cases x with
  | bot =>
    obtain ⟨hε, hcount⟩ := hU.2.1 hx
    choose ε hεpos hεU using hε
    let E := exc U
    refine ⟨mkSet True False fun k t ↦ k ∉ E ∨ (t : ℝ) < ε k, isOpenMkSet
      (fun k ↦ isOpen_const.union (isOpen_lt continuous_subtypeVal continuous_const))
      (fun _ ↦ ⟨fun k ↦ ⟨ε k, hεpos k, fun _ h ↦ Or.inr h⟩, hcount.mono fun k ⟨t, ht⟩ ↦ by
        by_contra hk; exact ht (Or.inl hk)⟩) False.elim, trivial, fun p hp ↦ ?_, ?_⟩
    · cases p with
      | bot => exact hx
      | top => exact hp.elim
      | sp k t =>
        rcases hp with hk | hk
        · by_contra h; exact hk ⟨t, h⟩
        · exact hεU k t hk
    · have : T2Space (mkSet True False fun k t ↦ k ∉ E ∨ (t : ℝ) < ε k) :=
        t2Space_of_notMem_pole (Or.inr False.elim)
      refine starArc (e := 0) (Or.inl rfl) fun i t ht htV v hv ↦ ?_
      rw [mem_uIcc] at hv
      have hv' : 0 ≤ v ∧ v ≤ t := by
        rcases hv with h | h
        · exact h
        · exact ⟨le_trans ht.1 h.1, by linarith [ht.1, h.2]⟩
      rcases le_or_gt v 0 with hv0 | hv0
      · rw [gLe i hv0]; trivial
      rcases le_or_gt 1 t with ht1 | ht1
      · rw [gGe i ht1] at htV; exact htV.elim
      rw [gMem i ⟨hv0, hv'.2.trans_lt ht1⟩]
      rw [gMem i ⟨hv0.trans_le hv'.2, ht1⟩] at htV
      rcases htV with h | h
      · exact Or.inl h
      · exact Or.inr (lt_of_le_of_lt hv'.2 h)
  | top =>
    obtain ⟨hε, hfin⟩ := hU.2.2 hx
    choose ε hεpos hεU using hε
    let E := exc U
    refine ⟨mkSet False True fun k t ↦ k ∉ E ∨ 1 - ε k < (t : ℝ), isOpenMkSet
      (fun k ↦ isOpen_const.union (isOpen_lt continuous_const continuous_subtypeVal))
      False.elim (fun _ ↦ ⟨fun k ↦ ⟨ε k, hεpos k, fun _ h ↦ Or.inr h⟩, hfin.subset
        fun k ⟨t, ht⟩ ↦ by by_contra hk; exact ht (Or.inl hk)⟩), trivial, fun p hp ↦ ?_, ?_⟩
    · cases p with
      | bot => exact hp.elim
      | top => exact hx
      | sp k t =>
        rcases hp with hk | hk
        · by_contra h; exact hk ⟨t, h⟩
        · exact hεU k t hk
    · have : T2Space (mkSet False True fun k t ↦ k ∉ E ∨ 1 - ε k < (t : ℝ)) :=
        t2Space_of_notMem_pole (Or.inl False.elim)
      refine starArc (e := 1) (Or.inr rfl) fun i t ht htV v hv ↦ ?_
      rw [mem_uIcc] at hv
      have hv' : t ≤ v ∧ v ≤ 1 := by
        rcases hv with h | h
        · exact ⟨by linarith [ht.2, h.1], h.2.trans ht.2⟩
        · exact h
      rcases le_or_gt 1 v with hv1 | hv1
      · rw [gGe i hv1]; trivial
      rcases le_or_gt t 0 with ht0 | ht0
      · rw [gLe i ht0] at htV; exact htV.elim
      rw [gMem i ⟨ht0.trans_le hv'.1, hv1⟩]
      rw [gMem i ⟨ht0, hv'.1.trans_lt hv1⟩] at htV
      rcases htV with h | h
      · exact Or.inl h
      · exact Or.inr (lt_of_lt_of_le h hv'.1)
  | sp i s =>
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (hU.1 i) s hx
    refine ⟨mkSet False False fun k t ↦ k = i ∧ dist (t : ℝ) (s : ℝ) < ε, isOpenMkSet
      (fun k ↦ isOpenOnSpine i (fun x ↦ dist x (s : ℝ) < ε) Metric.isOpen_ball k)
      False.elim False.elim, ⟨rfl, by simpa using hε⟩, fun p hp ↦ ?_, ?_⟩
    · cases p with
      | bot => exact hp.elim
      | top => exact hp.elim
      | sp k t =>
        obtain ⟨rfl, ht⟩ := hp
        exact hball ht
    · have : T2Space (mkSet False False fun k t ↦ k = i ∧ dist (t : ℝ) (s : ℝ) < ε) :=
        t2Space_of_notMem_pole (Or.inl False.elim)
      refine arcSub fun x hx y hy hxy ↦ ?_
      have hspine (z : Pt) (hz : z ∈ mkSet False False fun k t ↦ k = i ∧
          dist (t : ℝ) (s : ℝ) < ε) : G i (pos z) = z ∧ pos z ∈ Ioo (0 : ℝ) 1 ∧
          dist (pos z) (s : ℝ) < ε := by
        cases z with
        | bot => exact hz.elim
        | top => exact hz.elim
        | sp k t =>
          obtain ⟨rfl, ht⟩ := hz
          exact ⟨gMem k t.property, t.property, ht⟩
      obtain ⟨hxG, hxI, hxd⟩ := hspine x hx
      obtain ⟨hyG, hyI, hyd⟩ := hspine y hy
      refine segArc i hxy hxG hyG fun v hv ↦ ?_
      rw [Real.dist_eq, abs_lt] at hxd hyd
      have hvI : v ∈ Ioo (0 : ℝ) 1 := by
        rw [mem_uIcc] at hv
        rcases hv with h | h
        · exact ⟨hxI.1.trans_le h.1, h.2.trans_lt hyI.2⟩
        · exact ⟨hyI.1.trans_le h.1, h.2.trans_lt hxI.2⟩
      rw [gMem i hvI]
      refine ⟨rfl, ?_⟩
      change dist v (s : ℝ) < ε
      rw [Real.dist_eq, abs_lt]
      rw [mem_uIcc] at hv
      rcases hv with h | h
      · constructor <;> linarith [h.1, h.2]
      · constructor <;> linarith [h.1, h.2]

/-! ### Not KC -/

/-- The midpoint of spine `i`. -/
noncomputable def mid (i : ℝ) : Pt := .sp i ⟨1 / 2, by norm_num, by norm_num⟩

theorem notKCSpace : ¬ KCSpace Pt := by
  intro hKC
  have hcpt : IsCompact (insert Pt.top (range mid)) := by
    refine Tendsto.isCompact_insert_range_of_cofinite ?_
    refine (nhds_basis_opens Pt.top).tendsto_right_iff.2 fun U ⟨hUt, hU⟩ ↦ ?_
    exact mem_of_superset (hU.2.2 hUt).2.compl_mem_cofinite fun i hi ↦ by
      by_contra h
      exact hi ⟨_, h⟩
  have hcl := (KCSpace.isClosed_of_isCompact _ hcpt).isOpen_compl
  have hbot : Pt.bot ∈ (insert Pt.top (range mid))ᶜ := by
    rintro (h | ⟨i, h⟩) <;> cases h
  obtain ⟨-, hc⟩ := hcl.2.1 hbot
  obtain ⟨i, hi⟩ : ∃ i, i ∉ exc (insert Pt.top (range mid))ᶜ := by
    by_contra h
    push Not at h
    exact not_countable_univ (hc.mono fun i _ ↦ h i)
  exact (not_exists.1 hi ⟨1 / 2, by norm_num, by norm_num⟩) fun h ↦ h (Or.inr ⟨i, rfl⟩)

end TopologyByExample.IntervalSuspension
