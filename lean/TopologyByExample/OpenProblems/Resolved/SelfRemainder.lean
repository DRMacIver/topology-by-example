/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.LexCuts
import TopologyByExample.OpenProblems.Resolved.ClopenSums
import Mathlib.Analysis.Real.Cardinality

/-!
# A homogeneous paracompact non-Lindelöf space homeomorphic to its own remainder

There is a homogeneous, paracompact, nowhere locally compact Tychonoff space which is not Lindelöf
and which is homeomorphic to its remainder in some compactification.

The compactification is a clopen interval in the space of all cuts of the lexicographically ordered
set of sequences of reals, and the space consists of the good cuts in it, which are those that
contain their centres. The reflection interchanges good cuts and the other cuts. Putting a term in
front shows that every clopen interval has a clopen subinterval with the same good cuts up to
homeomorphism, and the decomposition method then shows that the good cuts in any two clopen
intervals are homeomorphic. A point has a base of clopen intervals, and the differences of
consecutive ones are sums of one or two clopen intervals, which gives the homogeneity.

Every set of cuts has a countable cofinal and a countable coinitial subset. Given an open cover, two
points are called equivalent if the interval between them is covered by countably many members. The
classes are open and each of them is covered by countably many members, so the space is paracompact.
A good cut between two sequences with negative first terms splits the sequences with some first
term, and this gives an uncountable partition into open sets.

This settles TBE-OP-2697, a question of A. V. Arhangel'skii and S. Tokgöz.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.SelfRemainder

open LexCuts LexCuts.Cut ClopenSums

/-- The good cuts between `a` and `b`. -/
private def S (a b : Q) : Set Cut := {f | (f a = true ∧ f b = false) ∧ Good f}

private theorem isClopen_box {X : Type} [TopologicalSpace X] {F : X → Cut} (hF : Continuous F)
    (a b : Q) : IsClopen {x | F x a = true ∧ F x b = false} := by
  have h (q : Q) (c : Bool) : IsClopen {x | F x q = c} :=
    (isClopen_discrete {c}).preimage ((continuous_eval q).comp hF)
  exact (h a true).inter (h b false)

/-- The clopen intervals around a cut form a base. -/
private theorem exists_box {f : Cut} {a b : Q} (ha : f a = true) (hb : f b = false) {U : Set Cut}
    (hU : IsOpen U) (hf : f ∈ U) : ∃ a' b', a ≤ a' ∧ b' ≤ b ∧ f a' = true ∧ f b' = false ∧
      ∀ g : Cut, g a' = true → g b' = false → g ∈ U := by
  classical
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨F, u, h1, h2⟩ := isOpen_pi_iff.mp hV _ hf
  have key (F : Finset Q) : ∃ a' b', a ≤ a' ∧ b' ≤ b ∧ f a' = true ∧ f b' = false ∧
      ∀ g : Cut, g a' = true → g b' = false → ∀ q ∈ F, g q = f q := by
    induction F using Finset.induction_on with
    | empty => exact ⟨a, b, le_rfl, le_rfl, ha, hb, by simp⟩
    | insert q F _ ih =>
      obtain ⟨a', b', h3, h4, h5, h6, h7⟩ := ih
      cases hq : f q with
      | true =>
        refine ⟨max a' q, b', h3.trans (le_max_left _ _), h4, ?_, h6, fun g hg hg' r hr => ?_⟩
        · rcases max_choice a' q with h | h <;> rwa [h]
        · rcases Finset.mem_insert.mp hr with rfl | hr
          · rw [hq]
            exact of_le (le_max_right _ _) hg
          · exact h7 g (of_le (le_max_left _ _) hg) hg' r hr
      | false =>
        refine ⟨a', min b' q, h3, (min_le_left _ _).trans h4, h5, ?_, fun g hg hg' r hr => ?_⟩
        · rcases min_choice b' q with h | h <;> rwa [h]
        · rcases Finset.mem_insert.mp hr with rfl | hr
          · rw [hq]
            exact of_ge (min_le_right _ _) hg'
          · exact h7 g hg (of_ge (min_le_left _ _) hg') r hr
  obtain ⟨a', b', h3, h4, h5, h6, h7⟩ := key F
  refine ⟨a', b', h3, h4, h5, h6, fun g hg hg' => h2 fun q hq => ?_⟩
  change g q ∈ u q
  rw [h7 g hg hg' q hq]
  exact (h1 q hq).2

/-! ### All clopen intervals have homeomorphic sets of good cuts -/

private theorem homeo_cons (d : ℝ) (a b : Q) :
    Nonempty (S a b ≃ₜ S (Q.cons d a) (Q.cons d b)) := by
  refine ⟨⟨⟨fun f => ⟨ins d f.val, ⟨by simpa using f.property.1.1, by simpa using f.property.1.2⟩,
    (good_ins f.property.1.1 f.property.1.2 d).mpr f.property.2⟩,
    fun g => ⟨part d g.val, ⟨g.property.1.1, g.property.1.2⟩, ?_⟩, fun f => ?_, fun g => ?_⟩,
    ?_, ?_⟩⟩
  · rw [← good_ins (f := part d g.val) (a := a) (b := b) g.property.1.1 g.property.1.2 d,
      ins_part g.property.1.1 g.property.1.2]
    exact g.property.2
  · exact Subtype.ext (part_ins d f.val)
  · exact Subtype.ext (ins_part g.property.1.1 g.property.1.2)
  · exact ((continuous_ins d).comp continuous_subtypeVal).subtype_mk _
  · exact ((continuous_part d).comp continuous_subtypeVal).subtype_mk _

private theorem homeo_app (t : List ℝ) (a b : Q) :
    Nonempty (S a b ≃ₜ S (Q.app t a) (Q.app t b)) := by
  induction t with
  | nil => exact ⟨Homeomorph.refl _⟩
  | cons d t ih =>
    obtain ⟨i₁⟩ := ih
    obtain ⟨i₂⟩ := homeo_cons d (Q.app t a) (Q.app t b)
    exact ⟨i₁.trans i₂⟩

private theorem homeo_sub {a b a' b' : Q} (ha : a ≤ a') (hb : b' ≤ b) :
    Nonempty (S a' b' ≃ₜ {f : S a b | f.val a' = true ∧ f.val b' = false}) :=
  ⟨⟨⟨fun f => ⟨⟨f.val, ⟨of_le ha f.property.1.1, of_ge hb f.property.1.2⟩, f.property.2⟩,
    f.property.1⟩, fun f => ⟨f.val.val, f.property, f.val.property.2⟩, fun _ => rfl,
    fun _ => rfl⟩, (continuous_subtypeVal.subtype_mk _).subtype_mk _,
    (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _⟩⟩

private theorem app_lt (t : List ℝ) {a b : Q} (h : a < b) : Q.app t a < Q.app t b := by
  induction t with
  | nil => exact h
  | cons d t ih => exact Q.cons_lt_cons.mpr ih

/-- The good cuts in a clopen interval form a sum of countably many copies of themselves. -/
private theorem homeo_nat {a b : Q} (hab : a < b) : Nonempty (S a b ≃ₜ ℕ × S a b) := by
  obtain ⟨c, hc0, hcb, hmono, hcof, hc⟩ := Q.exists_seq (S := Iio b) (a := a) hab
  replace hc : StrictMono c := by
    refine hc.resolve_right ?_
    rintro ⟨m, hm, hm'⟩
    obtain ⟨q, h1, h2⟩ := exists_between (show m < b from hm)
    exact absurd (hm' q h2) (not_le.mpr h1)
  choose t ht using fun k => Q.exists_app (hc (Nat.lt_succ_self k))
  refine absorb (S := fun k => {f : S a b | f.val (c k) = true ∧ f.val (c (k + 1)) = false})
    (fun k => (isClopen_box continuous_subtypeVal _ _).isOpen) (fun f => ?_) (fun k l f hk hl => ?_)
    (T := fun k => {f : S a b | f.val (Q.app (t k) a) = true ∧ f.val (Q.app (t k) b) = false})
    (fun k => isClopen_box continuous_subtypeVal _ _) (fun k f hf => ?_) fun k => ?_
  · classical
    have h1 : ∃ k, f.val (c k) = false := by
      by_contra! h
      refine not_good_below b ?_
      convert f.property.2 using 1
      ext q
      rw [Bool.eq_iff_iff, below_apply, decide_eq_true_iff]
      constructor
      · intro hq
        obtain ⟨k, hk⟩ := hcof q hq
        exact of_le hk (by simpa using h k)
      · exact fun hq => lt_of hq f.property.1.2
    obtain ⟨m, hm⟩ : ∃ m, Nat.find h1 = m + 1 := Nat.exists_eq_succ_of_ne_zero fun h0 => by
      have := Nat.find_spec h1
      rw [h0, hc0, f.property.1.1] at this
      cases this
    refine ⟨m, by simpa using Nat.find_min h1 (m := m) (by lia), ?_⟩
    rw [← hm]
    exact Nat.find_spec h1
  · have key {k l : ℕ} (hk : f.val (c (k + 1)) = false) (hl : f.val (c l) = true) : l ≤ k :=
      Nat.lt_succ_iff.mp (hc.lt_iff_lt.mp (lt_of hl hk))
    exact le_antisymm (key hl.2 hk.1) (key hk.2 hl.1)
  · exact ⟨of_le (ht k a).1.le hf.1, of_ge (ht k b).2.le hf.2⟩
  · obtain ⟨i₁⟩ := homeo_app (t k) a b
    have h1 : a ≤ c k := hc0 ▸ hmono (Nat.zero_le k)
    obtain ⟨i₂⟩ := homeo_sub (a := a) (b := b) (h1.trans (ht k a).1.le)
      ((ht k b).2.le.trans (le_of_lt (hcb _)))
    exact ⟨i₁.trans i₂⟩

/-- The good cuts in any two clopen intervals are homeomorphic. -/
private theorem homeo {a b u v : Q} (hab : a < b) (huv : u < v) :
    Nonempty (S a b ≃ₜ S u v) := by
  have key {a b u v : Q} (huv : u < v) :
      ∃ T : Set (S u v), IsClopen T ∧ Nonempty (S a b ≃ₜ T) := by
    obtain ⟨t, ht⟩ := Q.exists_app huv
    obtain ⟨i₁⟩ := homeo_app t a b
    obtain ⟨i₂⟩ := homeo_sub (ht a).1.le (ht b).2.le
    exact ⟨_, isClopen_box continuous_subtypeVal _ _, ⟨i₁.trans i₂⟩⟩
  obtain ⟨T, hT, i⟩ := key (a := a) (b := b) huv
  obtain ⟨T', hT', i'⟩ := key (a := u) (b := v) hab
  exact homeomorph_of_clopen (homeo_nat hab) (homeo_nat huv) hT i hT' i'

/-! ### Homogeneity -/

private theorem exists_seq_down {S : Set Q} {b : Q} (hb : b ∈ S) : ∃ f : ℕ → Q, f 0 = b ∧
    (∀ k, f k ∈ S) ∧ Antitone f ∧ (∀ q ∈ S, ∃ k, f k ≤ q) ∧
    (StrictAnti f ∨ ∃ m ∈ S, ∀ q ∈ S, m ≤ q) := by
  obtain ⟨f, h1, h2, h3, h4, h5⟩ := Q.exists_seq (S := {q | Q.neg q ∈ S}) (a := Q.neg b)
    (by simpa using hb)
  refine ⟨fun k => Q.neg (f k), by simp [h1], h2, fun k l h => Q.neg_le_neg.mpr (h3 h),
    fun q hq => ?_, ?_⟩
  · obtain ⟨k, hk⟩ := h4 (Q.neg q) (by simpa using hq)
    exact ⟨k, by simpa using Q.neg_le_neg.mpr hk⟩
  · rcases h5 with h5 | ⟨m, h5, h6⟩
    · exact .inl fun k l h => Q.neg_lt_neg.mpr (h5 h)
    · exact .inr ⟨Q.neg m, h5, fun q hq => by
        simpa using Q.neg_le_neg.mpr (h6 (Q.neg q) (by simpa using hq))⟩

private theorem exists_rings {a b : Q} (hab : a < b) (p : S a b) :
    ∃ j : ℕ → S a b → S a b, Rings (S a b) p (S a b) j := by
  obtain ⟨c, hc0, hc1, hc2, hc3, hc4⟩ := Q.exists_seq (S := {q | p.val q = true}) p.property.1.1
  obtain ⟨d, hd0, hd1, hd2, hd3, hd4⟩ := exists_seq_down (S := {q | p.val q = false})
    p.property.1.2
  have hcd (k l : ℕ) : c k < d l := lt_of (hc1 k) (hd1 l)
  have hstrict (k : ℕ) : c k < c (k + 1) ∨ d (k + 1) < d k := by
    rcases hc4 with hc4 | ⟨m, hm, hm'⟩
    · exact .inl (hc4 k.lt_succ_self)
    rcases hd4 with hd4 | ⟨n, hn, hn'⟩
    · exact .inr (hd4 k.lt_succ_self)
    obtain ⟨q, h1, h2⟩ := exists_between (lt_of hm hn)
    cases hq : p.val q with
    | true => exact absurd (hm' q hq) (not_le.mpr h1)
    | false => exact absurd (hn' q hq) (not_le.mpr h2)
  let U (k : ℕ) : Set (S a b) := {f | f.val (c k) = true ∧ f.val (d k) = false}
  let P (k : ℕ) : Set (S a b) := {f | f.val (c k) = true ∧ f.val (c (k + 1)) = false}
  let N (k : ℕ) : Set (S a b) := {f | f.val (d (k + 1)) = true ∧ f.val (d k) = false}
  have hU (k : ℕ) : P k ∪ N k = U k \ U (k + 1) := by
    ext f
    constructor
    · rintro (⟨h1, h2⟩ | ⟨h1, h2⟩)
      · refine ⟨⟨h1, of_ge (hcd _ _).le h2⟩, fun h => ?_⟩
        have := h2.symm.trans h.1
        cases this
      · refine ⟨⟨of_le (hcd _ _).le h1, h2⟩, fun h => ?_⟩
        have := h.2.symm.trans h1
        cases this
    · rintro ⟨h1, h2⟩
      cases h3 : f.val (c (k + 1)) with
      | false => exact .inl ⟨h1.1, h3⟩
      | true =>
        refine .inr ⟨?_, h1.2⟩
        by_contra h4
        exact h2 ⟨h3, by simpa using h4⟩
  have hsub {u v : Q} (hu : a ≤ u) (hv : v ≤ b) (huv : u ≤ v) :
      (u < v ∧ Nonempty (S a b ≃ₜ {f : S a b | f.val u = true ∧ f.val v = false})) ∨
        {f : S a b | f.val u = true ∧ f.val v = false} = ∅ := by
    rcases huv.lt_or_eq with h | rfl
    · obtain ⟨i₁⟩ := homeo hab h
      obtain ⟨i₂⟩ := homeo_sub hu hv
      exact .inl ⟨h, ⟨i₁.trans i₂⟩⟩
    · refine .inr (eq_empty_of_forall_notMem fun f hf => ?_)
      have := hf.1.symm.trans hf.2
      cases this
  have hne {u v : Q} (hu : a ≤ u) (hv : v ≤ b) (huv : u < v) :
      {f : S a b | f.val u = true ∧ f.val v = false}.Nonempty :=
    ⟨⟨upTo u, ⟨by simpa using hu, by simpa using huv.trans_le hv⟩, good_upTo u⟩,
      by simp, by simpa using huv⟩
  have hac (k : ℕ) : a ≤ c k := hc0 ▸ hc2 (Nat.zero_le k)
  have hdb (k : ℕ) : d k ≤ b := hd0 ▸ hd2 (Nat.zero_le k)
  have hcb (k : ℕ) : c k ≤ b := (hcd k k).le.trans (hdb k)
  have had (k : ℕ) : a ≤ d k := (hac k).trans (hcd k k).le
  have hj (k : ℕ) : ∃ j : S a b → S a b, IsOpenEmbedding j ∧ range j = P k ∪ N k := by
    refine exists_openEmbedding (sum_self (homeo_nat hab))
      (isClopen_box continuous_subtypeVal _ _).isOpen
      (isClopen_box continuous_subtypeVal _ _).isOpen ?_ ?_ ?_ ?_
    · refine disjoint_left.mpr fun f hf hf' => ?_
      have := hf.2.symm.trans (of_le (hcd _ _).le hf'.1)
      cases this
    · rcases hsub (hac k) (hcb (k + 1)) (hc2 k.le_succ) with h | h
      · exact .inr h.2
      · exact .inl h
    · rcases hsub (had (k + 1)) (hdb k) (hd2 k.le_succ) with h | h
      · exact .inr h.2
      · exact .inl h
    · rcases hstrict k with h | h
      · exact .inl (hne (hac k) (hcb (k + 1)) h)
      · exact .inr (hne (had (k + 1)) (hdb k) h)
  choose j hj1 hj2 using hj
  refine ⟨j, rings_of_nested (U := U) (fun k => isClopen_box continuous_subtypeVal _ _) ?_
    (fun k l hkl f hf => ⟨of_le (hc2 hkl) hf.1, of_ge (hd2 hkl) hf.2⟩)
    (fun k => ⟨hc1 k, hd1 k⟩) (fun V hV hpV => ?_) hj1 fun k => (hj2 k).trans (hU k)⟩
  · refine eq_univ_of_forall fun f => ?_
    change f.val (c 0) = true ∧ f.val (d 0) = false
    rw [hc0, hd0]
    exact f.property.1
  · obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hV
    obtain ⟨u, v, -, -, h1, h2, h3⟩ := exists_box p.property.1.1 p.property.1.2 hW hpV
    obtain ⟨k, hk⟩ := hc3 u h1
    obtain ⟨l, hl⟩ := hd3 v h2
    refine ⟨max k l, fun f hf => h3 _ ?_ ?_⟩
    · exact of_le (hk.trans (hc2 (le_max_left _ _))) hf.1
    · exact of_ge ((hd2 (le_max_right _ _)).trans hl) hf.2

private theorem isHomogeneousSpace {a b : Q} (hab : a < b) : IsHomogeneousSpace (S a b) := by
  intro x y
  obtain ⟨j, hj⟩ := exists_rings hab x
  obtain ⟨j', hj'⟩ := exists_rings hab y
  exact exists_homeomorph hj hj'

/-! ### Paracompactness -/

/-- The inclusion of cuts. -/
private def Le (f g : Cut) : Prop := ∀ q, f q = true → g q = true

private theorem le_of {f g : Cut} {q : Q} (hf : f q = false) (hg : g q = true) : Le f g :=
  fun _ hr => of_le (lt_of hr hf).le hg

private theorem Le.total (f g : Cut) : Le f g ∨ Le g f := by
  by_cases h : Le f g
  · exact .inl h
  · unfold Le at h
    push Not at h
    obtain ⟨q, h1, h2⟩ := h
    exact .inr (le_of (by simpa using h2) h1)

private theorem Le.antisymm {f g : Cut} (h : Le f g) (h' : Le g f) : f = g :=
  Cut.ext fun q => Bool.eq_iff_iff.mpr ⟨h q, h' q⟩

private theorem Le.trans {f g h : Cut} (h1 : Le f g) (h2 : Le g h) : Le f h :=
  fun q hq => h2 q (h1 q hq)

/-- Every set of cuts has a countable cofinal subset. -/
private theorem exists_cofinal (𝒮 : Set Cut) :
    ∃ C ⊆ 𝒮, C.Countable ∧ ∀ f ∈ 𝒮, ∃ g ∈ C, Le f g := by
  obtain ⟨D, hD1, hD2, hD3⟩ := Q.exists_cofinal {q | ∃ f ∈ 𝒮, f q = true}
  have h1 (q : D) : ∃ f ∈ 𝒮, f q.val = true := hD1 q.property
  choose g hg hg' using h1
  have := hD2.to_subtype
  refine ⟨range g ∪ {f ∈ 𝒮 | ∀ h ∈ 𝒮, Le h f}, union_subset (range_subset_iff.mpr hg)
    (fun f hf => hf.1), (countable_range g).union (Set.Subsingleton.countable ?_), fun f hf => ?_⟩
  · exact fun f hf h hh => (hh.2 f hf.1).antisymm (hf.2 h hh.1)
  · by_cases h : ∀ h ∈ 𝒮, Le h f
    · exact ⟨f, .inr ⟨hf, h⟩, fun _ => id⟩
    · unfold Le at h
      push Not at h
      obtain ⟨h, h2, q, h3, h4⟩ := h
      obtain ⟨c, hc, hqc⟩ := hD3 q ⟨h, h2, h3⟩
      exact ⟨g ⟨c, hc⟩, .inl ⟨_, rfl⟩, le_of (by simpa using h4) (of_le hqc (hg' ⟨c, hc⟩))⟩

private theorem Le.refl_of {f g : Cut} (h : Le f g) : Le (Cut.refl g) (Cut.refl f) := by
  intro q hq
  by_contra h'
  have h1 : f (Q.neg q) = true := by simpa using h'
  have h2 := h _ h1
  simp [h2] at hq

private theorem exists_coinitial (𝒮 : Set Cut) :
    ∃ C ⊆ 𝒮, C.Countable ∧ ∀ f ∈ 𝒮, ∃ g ∈ C, Le g f := by
  obtain ⟨C, h1, h2, h3⟩ := exists_cofinal (Cut.refl '' 𝒮)
  refine ⟨Cut.refl '' C, ?_, h2.image _, fun f hf => ?_⟩
  · rintro _ ⟨g, hg, rfl⟩
    obtain ⟨f, hf, rfl⟩ := h1 hg
    rwa [refl_refl]
  · obtain ⟨g, hg, h4⟩ := h3 _ (mem_image_of_mem _ hf)
    refine ⟨_, mem_image_of_mem _ hg, ?_⟩
    simpa using h4.refl_of

/-- The set of the cuts between two cuts. -/
private def I {a b : Q} (f g : S a b) : Set (S a b) :=
  {h | Le f.val h.val ∧ Le h.val g.val ∨ Le g.val h.val ∧ Le h.val f.val}

private theorem I_symm {a b : Q} (f g : S a b) : I f g = I g f :=
  ext fun _ => or_comm

private theorem I_subset {a b : Q} (f g h : S a b) : I f h ⊆ I f g ∪ I g h := by
  rintro k (⟨h1, h2⟩ | ⟨h1, h2⟩)
  · rcases Le.total k.val g.val with h3 | h3
    · exact .inl (.inl ⟨h1, h3⟩)
    · exact .inr (.inl ⟨h3, h2⟩)
  · rcases Le.total k.val g.val with h3 | h3
    · exact .inr (.inr ⟨h1, h3⟩)
    · exact .inl (.inr ⟨h3, h2⟩)

private theorem paracompactSpace (a b : Q) : ParacompactSpace (S a b) := by
  classical
  refine ⟨fun ι s hs hcov => ?_⟩
  let V (c : Q × Q) : Set (S a b) := {f | f.val c.1 = true ∧ f.val c.2 = false}
  have hV (c : Q × Q) : IsClopen (V c) := isClopen_box continuous_subtypeVal _ _
  let N : Set (Q × Q) := {c | ∃ i, V c ⊆ s i}
  have hN (f : S a b) : ∃ c ∈ N, f ∈ V c := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ f)
    obtain ⟨W, hW, hWs⟩ := isOpen_induced_iff.mp (hs i)
    rw [← hWs] at hi
    obtain ⟨u, v, -, -, h1, h2, h3⟩ := exists_box f.property.1.1 f.property.1.2 hW hi
    exact ⟨(u, v), ⟨i, fun g hg => hWs ▸ h3 _ hg.1 hg.2⟩, h1, h2⟩
  have hIV {c : Q × Q} {f g : S a b} (hf : f ∈ V c) (hg : g ∈ V c) : I f g ⊆ V c := by
    rintro h (⟨h1, h2⟩ | ⟨h1, h2⟩)
    · refine ⟨h1 _ hf.1, ?_⟩
      by_contra h3
      have := hg.2.symm.trans (h2 _ (by simpa using h3))
      cases this
    · refine ⟨h1 _ hg.1, ?_⟩
      by_contra h3
      have := hf.2.symm.trans (h2 _ (by simpa using h3))
      cases this
  let r : Setoid (S a b) :=
    { r := fun f g => ∃ M ⊆ N, M.Countable ∧ I f g ⊆ ⋃ c ∈ M, V c
      iseqv := by
        refine ⟨fun f => ?_, fun {f g} h => ?_, fun {f g h} h1 h2 => ?_⟩
        · obtain ⟨c, hc, hf⟩ := hN f
          refine ⟨{c}, by simpa using hc, countable_singleton c, ?_⟩
          simpa using hIV hf hf
        · obtain ⟨M, h1, h2, h3⟩ := h
          exact ⟨M, h1, h2, by rwa [I_symm]⟩
        · obtain ⟨M, h3, h4, h5⟩ := h1
          obtain ⟨M', h3', h4', h5'⟩ := h2
          refine ⟨M ∪ M', union_subset h3 h3', h4.union h4', (I_subset f g h).trans ?_⟩
          rw [biUnion_union]
          exact union_subset_union h5 h5' }
  let E (e : Quotient r) : Set (S a b) := {f | Quotient.mk r f = e}
  have hE (e : Quotient r) : IsOpen (E e) := by
    refine isOpen_iff_forall_mem_open.mpr fun f hf => ?_
    obtain ⟨c, hc, hfc⟩ := hN f
    refine ⟨V c, fun g hg => ?_, (hV c).isOpen, hfc⟩
    refine Eq.trans (Quotient.sound ?_) hf
    exact ⟨{c}, by simpa using hc, countable_singleton c, by simpa using hIV hg hfc⟩
  have hM (e : Quotient r) : ∃ m : ℕ → Q × Q, (∀ n, m n ∈ N) ∧ E e ⊆ ⋃ n, V (m n) := by
    obtain ⟨C, hC1, hC2, hC3⟩ := exists_cofinal (Subtype.val '' E e)
    obtain ⟨D, hD1, hD2, hD3⟩ := exists_coinitial (Subtype.val '' E e)
    have h1 (p : C × D) : ∃ M ⊆ N, M.Countable ∧ ∀ f : S a b, Le p.2.val f.val →
        Le f.val p.1.val → f ∈ ⋃ c ∈ M, V c := by
      obtain ⟨g, hg, hg'⟩ := hC1 p.1.property
      obtain ⟨h, hh, hh'⟩ := hD1 p.2.property
      obtain ⟨M, h2, h3, h4⟩ := Quotient.exact (hh.trans hg.symm)
      refine ⟨M, h2, h3, fun f h5 h6 => h4 (.inl ⟨?_, ?_⟩)⟩
      · rwa [hh']
      · rwa [hg']
    choose M h2 h3 h4 using h1
    have := hC2.to_subtype
    have := hD2.to_subtype
    obtain ⟨f₀, hf₀⟩ := Quotient.exists_rep e
    have h5 : E e ⊆ ⋃ c ∈ ⋃ p, M p, V c := by
      intro f hf
      obtain ⟨g, hg, h6⟩ := hC3 _ (mem_image_of_mem _ hf)
      obtain ⟨h, hh, h7⟩ := hD3 _ (mem_image_of_mem _ hf)
      obtain ⟨c, hc, h8⟩ := mem_iUnion₂.mp (h4 (⟨g, hg⟩, ⟨h, hh⟩) f h7 h6)
      exact mem_biUnion (mem_iUnion.mpr ⟨_, hc⟩) h8
    obtain ⟨c, hc, -⟩ := mem_iUnion₂.mp (h5 hf₀)
    obtain ⟨m, hm⟩ := (countable_iUnion h3).exists_eq_range ⟨c, hc⟩
    refine ⟨m, fun n => ?_, ?_⟩
    · have : m n ∈ ⋃ p, M p := hm ▸ mem_range_self n
      obtain ⟨p, hp⟩ := mem_iUnion.mp this
      exact h2 p hp
    · rwa [hm, biUnion_range] at h5
  choose m hm1 hm2 using hM
  let t (i : Quotient r × ℕ) : Set (S a b) :=
    (E i.1 ∩ V (m i.1 i.2)) \ ⋃ k ∈ Iio i.2, V (m i.1 k)
  have ht (i : Quotient r × ℕ) : IsOpen (t i) :=
    ((hE i.1).inter (hV _).isOpen).sdiff ((finite_Iio i.2).isClosed_biUnion fun k _ =>
      (hV _).isClosed)
  have hdisj (i i' : Quotient r × ℕ) (f : S a b) (h : f ∈ t i) (h' : f ∈ t i') : i = i' := by
    obtain ⟨e, n⟩ := i
    obtain ⟨e', n'⟩ := i'
    obtain rfl : e = e' := h.1.1.symm.trans h'.1.1
    rcases lt_trichotomy n n' with h1 | rfl | h1
    · exact (h'.2 (mem_biUnion (show n ∈ Iio n' from h1) h.1.2)).elim
    · rfl
    · exact (h.2 (mem_biUnion (show n' ∈ Iio n from h1) h'.1.2)).elim
  have hcov' (f : S a b) : ∃ i, f ∈ t i := by
    have h1 : ∃ n, f ∈ V (m (Quotient.mk r f) n) := mem_iUnion.mp (hm2 _ rfl)
    refine ⟨(Quotient.mk r f, Nat.find h1), ⟨rfl, Nat.find_spec h1⟩, fun h => ?_⟩
    obtain ⟨k, hk, h2⟩ := mem_iUnion₂.mp h
    exact Nat.find_min h1 hk h2
  refine ⟨Quotient r × ℕ, t, ht, eq_univ_of_forall fun f => mem_iUnion.mpr (hcov' f),
    fun f => ?_, fun i => ?_⟩
  · obtain ⟨i, hi⟩ := hcov' f
    refine ⟨t i, (ht i).mem_nhds hi, (finite_singleton i).subset ?_⟩
    rintro i' ⟨g, hg, hg'⟩
    exact hdisj _ _ g hg hg'
  · obtain ⟨j, hj⟩ := hm1 i.1 i.2
    exact ⟨j, fun f hf => hj hf.1.2⟩

/-! ### The other properties -/

private theorem isNowhereLocallyCompact {a b : Q} :
    QagtPartQ2.IsNowhereLocallyCompact (S a b) := by
  rintro x ⟨U, hU, hx, hc⟩
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨u, v, hu, hv, h1, h2, h3⟩ := exists_box x.property.1.1 x.property.1.2 hW hx
  have huv : u < v := lt_of h1 h2
  have h4 : IsClosed (Subtype.val '' closure (Subtype.val ⁻¹' W : Set (S a b))) :=
    (hc.image continuous_subtypeVal).isClosed
  have h5 : below v ∈ closure (Subtype.val '' closure (Subtype.val ⁻¹' W : Set (S a b))) := by
    refine mem_closure_iff.mpr fun O hO hvO => ?_
    obtain ⟨u', v', -, -, h5, h6, h7⟩ := exists_box (f := below v) (a := u) (b := v)
      (by simpa using huv) (by simp) hO hvO
    have h8 : max u u' < v := max_lt huv (by simpa using h5)
    have h9 : v ≤ v' := by simpa using h6
    refine ⟨upTo (max u u'), h7 _ (by simp) (by simpa using h8.trans_le h9),
      ⟨upTo (max u u'), ⟨by simp [hu], ?_⟩, good_upTo _⟩, subset_closure ?_, rfl⟩
    · simpa using h8.trans_le hv
    · exact h3 _ (by simp) (by simpa using h8)
  rw [h4.closure_eq] at h5
  obtain ⟨f, -, hf⟩ := h5
  exact not_good_below v (hf ▸ f.property.2)

private def zero : Q := fun _ => 0

private theorem not_lindelofSpace : ¬ LindelofSpace
    (S (Q.cons (-2) zero) (Q.cons (-1) zero)) := by
  intro _
  let C (d : ℝ) : Set (S (Q.cons (-2) zero) (Q.cons (-1) zero)) :=
    {f | Split f.val d}
  have hC (d : ℝ) : IsOpen (C d) := by
    have h (q : Q) (c : Bool) :
        IsOpen {f : S (Q.cons (-2) zero) (Q.cons (-1) zero) | f.val q = c} :=
      (isOpen_discrete {c}).preimage ((continuous_eval q).comp continuous_subtypeVal)
    simp only [C, Split, ofPred_and, ofPred_exists]
    exact (isOpen_iUnion fun q => h _ _).inter (isOpen_iUnion fun q => h _ _)
  obtain ⟨T, hT, hTC⟩ := isLindelof_univ.elim_countable_subcover C hC fun f _ =>
    mem_iUnion.mpr (f.property.2.exists_split f.property.1.2 (show (-1 : ℝ) < 0 by norm_num))
  have h1 : Ioo (-2 : ℝ) (-1) ⊆ T := by
    intro d hd
    have h2 : upTo (Q.cons d zero) ∈ S (Q.cons (-2) zero) (Q.cons (-1) zero) := by
      refine ⟨⟨?_, ?_⟩, good_upTo _⟩
      · simpa using (Q.cons_lt_of_lt hd.1 _ _).le
      · simpa using Q.cons_lt_of_lt hd.2 _ _
    obtain ⟨d', hd', h3⟩ := mem_iUnion₂.mp (hTC (mem_univ ⟨_, h2⟩))
    have h4 : Split (upTo (Q.cons d zero)) d := split_upTo (Q.cons d zero)
    rwa [h4.unique h3]
  have h2 := Cardinal.Real.Ioo_countable_iff.mp (hT.mono h1)
  norm_num at h2

private theorem isCompactificationRemainder {a b : Q} (hab : a < b) :
    QagtPartQ2.IsCompactificationRemainder (S a b) (S a b) := by
  let K : Set Cut := {f | f a = true ∧ f b = false}
  have hK : IsClosed K := (isClopen_box continuous_id a b).isClosed
  let e : S a b → K := fun f => ⟨f.val, f.property.1⟩
  have he (k : K) : k ∈ (range e)ᶜ ↔ ¬ Good k.val :=
    not_congr ⟨fun ⟨f, hf⟩ => hf ▸ f.property.2, fun h => ⟨⟨k.val, k.property, h⟩, rfl⟩⟩
  refine ⟨K, inferInstance, e, isCompact_iff_compactSpace.mp hK.isCompact, inferInstance, ?_, ?_,
    ?_⟩
  · exact IsEmbedding.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
      IsEmbedding.subtypeVal
  · intro k
    refine mem_closure_iff.mpr fun O hO hkO => ?_
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hO
    obtain ⟨u, v, hu, hv, h1, h2, h3⟩ := exists_box k.property.1 k.property.2 hW hkO
    have huv : u < v := lt_of h1 h2
    exact ⟨e ⟨upTo u, ⟨by simpa using hu, by simpa using huv.trans_le hv⟩, good_upTo u⟩,
      h3 _ (show upTo u u = true by simp) (show upTo u v = false by simpa using huv),
      mem_range_self _⟩
  · obtain ⟨i⟩ := homeo hab (Q.neg_lt_neg.mpr hab)
    refine ⟨i.trans ⟨⟨fun f => ⟨⟨Cut.refl f.val, ?_, ?_⟩, (he _).mpr ?_⟩,
      fun k => ⟨Cut.refl k.val.val, ⟨?_, ?_⟩, good_refl.mpr ((he _).mp k.property)⟩,
      fun f => ?_, fun k => ?_⟩, ?_, ?_⟩⟩
    · simpa using f.property.1.2
    · simpa using f.property.1.1
    · rw [good_refl, not_not]
      exact f.property.2
    · simpa using k.val.property.2
    · simpa using k.val.property.1
    · exact Subtype.ext (refl_refl _)
    · exact Subtype.ext (Subtype.ext (refl_refl _))
    · exact ((continuous_refl.comp continuous_subtypeVal).subtype_mk _).subtype_mk _
    · exact (continuous_refl.comp (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _

/-- There is a homogeneous paracompact nowhere locally compact Tychonoff space which is not
Lindelöf and which is homeomorphic to its remainder in some compactification. -/
theorem op2697 : QagtPartQ2.ArhangelskiiTokgozHomogeneousParacompactNonLindelofSelfRemainder := by
  have hab : (Q.cons (-2) zero) < Q.cons (-1) zero :=
    Q.cons_lt_of_lt (by norm_num) _ _
  exact ⟨S (Q.cons (-2) zero) (Q.cons (-1) zero), inferInstance, inferInstance,
    isHomogeneousSpace hab, paracompactSpace _ _, not_lindelofSpace, isNowhereLocallyCompact,
    isCompactificationRemainder hab⟩

end TopologyByExample.OpenProblems.Resolved.SelfRemainder
